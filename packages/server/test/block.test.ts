import assert from 'node:assert/strict';
import { beforeEach, describe, it } from 'node:test';

import World from '../src/game/world';
import PlayerClass from '../src/game/entity/character/player/player';
import Friends from '../src/game/entity/character/player/friends';
import Trade from '../src/game/entity/character/player/trade';
import Parties from '../src/controllers/parties';
import Guilds from '../src/controllers/guilds';

import { Modules, Opcodes } from '@kaetram/common/network';

import type { Packets } from '@kaetram/common/network';
import type Player from '../src/game/entity/character/player/player';
import type { FriendsPacketData } from '@kaetram/common/network/impl/friends';

interface Sent {
    id: Packets;
    opcode?: number;
    data: { message?: string; username?: string };
}

interface Details {
    packets: Sent[];
    messages: string[];
    known: string[];
}

describe('blocking players', () => {
    let players: Player[], world: World, alice: Player, bob: Player, carol: Player;

    function createPlayer(username: string): Player {
        let player = Object.assign(Object.create(PlayerClass.prototype), {
            username,
            instance: username,
            x: 10,
            y: 10,
            region: 1,
            rank: Modules.Ranks.None,
            canTalk: true,
            partyInvites: true,
            guild: 'guild',
            packets: [] as Sent[],
            messages: [] as string[],
            world,
            inventory: { size: 25 },
            quests: { isTutorialFinished: () => true },
            database: {
                exists: (name: string, callback: (exists: boolean) => void) =>
                    callback(['alice', 'bob', 'carol'].includes(name))
            },
            isPlayer: () => true,
            isJailed: () => false,
            isMuted: () => false,
            isIronman: () => false,
            isSelfReliant: () => false,
            isHollowAdmin: () => false,
            isCheater: () => false,
            canGlobalChat: () => true,
            inCombat: () => false,
            isDead: () => false,
            notify: (message: string) => player.messages.push(message),
            send: (packet: Sent) => player.packets.push(packet)
        });

        player.friends = new Friends(player);
        player.trade = new Trade(player);

        players.push(player);

        return player;
    }

    let details = (player: Player) => player as unknown as Details,
        /** What the player has read since the last time. */
        read = (player: Player) => {
            let { packets, messages } = details(player),
                texts = [...packets.map(({ data }) => data.message), ...messages].filter(Boolean);

            packets.length = 0;
            messages.length = 0;

            return texts as string[];
        };

    beforeEach(() => {
        players = [];
        world = Object.assign(Object.create(World.prototype), {
            discord: { sendMessage: () => {} },
            client: { send: () => {}, relay: () => {} },
            entities: {
                forEachPlayer: (callback: (player: Player) => void) => {
                    for (let player of players) callback(player);
                }
            },
            map: {
                regions: {
                    forEachSurroundingRegion: (region: number, callback: (id: number) => void) =>
                        callback(region),
                    get: () => world.entities
                }
            },
            isOnline: (name: string) => players.some(({ username }) => username === name),
            getPlayerByName: (name: string) => players.find(({ username }) => username === name)
        });

        alice = createPlayer('alice');
        bob = createPlayer('bob');
        carol = createPlayer('carol');

        alice.friends.block('Bob');
        read(alice);
    });

    it('hides what they say around us and to the whole world', () => {
        bob.chat('hello');
        bob.chat('hello world', true);

        assert.deepEqual(read(alice), []);
        assert.deepEqual(read(carol), ['hello', 'hello world']);

        // They still see themselves and don't notice anything.
        assert.deepEqual(read(bob), ['hello', 'hello world']);

        carol.chat('hi');
        assert.deepEqual(read(alice), ['hi']);

        alice.friends.unblock('bob');
        read(alice);
        bob.chat('again');
        assert.deepEqual(read(alice), ['again']);
    });

    it('hides messages from the game to nobody', () => {
        world.globalMessage('WORLD', 'event');

        for (let player of players) assert.deepEqual(read(player), ['event']);
    });

    it('stops private messages', () => {
        bob.sendMessage('alice', 'psst');

        assert.deepEqual(read(alice), []);
        assert.match(read(bob).join(','), /不接受你的私信/);

        // There's no point in asking somebody whose answer we wouldn't see.
        alice.sendMessage('bob', 'psst');

        assert.deepEqual(read(bob), []);
        assert.match(read(alice).join(','), /取消屏蔽/);

        // Bob is on another server.
        alice.sendMessage('alice', 'psst', 'bob');
        assert.deepEqual(read(alice), []);

        alice.sendMessage('alice', 'psst', 'carol');
        assert.deepEqual(read(alice), ['psst']);
    });

    it('stops trades and invites to parties', () => {
        let parties = new Parties();

        bob.trade.request(alice);
        alice.trade.request(bob);
        parties.invite(bob, alice);
        parties.invite(alice, bob);

        assert.equal(bob.party, undefined);
        assert.equal(alice.party, undefined);
        assert.equal(read(bob).filter((text) => /不接受你的(交易|组队)/.test(text)).length, 2);
        assert.equal(read(alice).filter((text) => /先取消屏蔽/.test(text)).length, 2);
    });

    it('hides what they say in a shared party and guild', async () => {
        let parties = new Parties();

        parties.invite(carol, bob);
        parties.accept(bob, 'carol');
        parties.invite(carol, alice);
        parties.accept(alice, 'carol');

        for (let player of players) read(player);

        parties.chat(bob, 'party');
        assert.deepEqual(read(alice), []);
        assert.deepEqual(read(carol), ['party']);

        let guild = { members: players.map(({ username }) => ({ username })) },
            guilds = Object.assign(Object.create(Guilds.prototype), {
                world,
                database: { loader: { loadGuild: async () => guild } }
            }) as Guilds;

        await guilds.chat(bob, 'guild');
        assert.deepEqual(read(alice), []);
        assert.deepEqual(read(carol), ['guild']);
    });

    it('takes them off the list of friends', () => {
        let changes: [string, boolean][] = [],
            removed: string[] = [];

        alice.friends.onRemove((username) => removed.push(username));
        alice.friends.onBlock((username, blocked) => changes.push([username, blocked]));

        alice.friends.add('carol');
        assert.ok(alice.friends.hasFriend('carol'));

        alice.friends.block('carol');
        assert.ok(!alice.friends.hasFriend('carol'));
        assert.deepEqual(removed, ['carol']);

        alice.friends.add('carol');
        assert.ok(!alice.friends.hasFriend('carol'));

        alice.friends.unblock('CAROL');
        alice.friends.add('carol');
        assert.ok(alice.friends.hasFriend('carol'));

        assert.deepEqual(changes, [
            ['carol', true],
            ['carol', false]
        ]);
    });

    it('ignores nonsense', () => {
        for (let name of ['', ' ', 'alice', 'bob', 'nobody', 'x'.repeat(40), undefined, 5, {}])
            alice.friends.block(name as string);

        assert.deepEqual(alice.friends.getBlocked(), ['bob']);

        for (let name of ['', 'carol', undefined, 5, {}]) alice.friends.unblock(name as string);

        assert.deepEqual(alice.friends.getBlocked(), ['bob']);
    });

    it('is still there after logging in again', () => {
        let sent: FriendsPacketData[] = [],
            other = new Friends(alice);

        other.onLoad(() =>
            sent.push({ list: other.getFriendsList(), blocked: other.getBlocked() })
        );
        other.load(alice.friends.serialize(), alice.friends.getBlocked());

        assert.deepEqual(sent, [{ list: {}, blocked: ['bob'] }]);

        // Players from before there was such a list.
        new Friends(alice).load([]);
    });

    it('has the ids that the client expects', () => {
        assert.deepEqual([Opcodes.Friends.Block, Opcodes.Friends.Unblock], [5, 6]);
    });
});
