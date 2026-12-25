import assert from 'node:assert/strict';
import { beforeEach, describe, it, mock } from 'node:test';

// The entities depend on each other, loading the world first gets them in the right order.
import '../src/game/world';
import Parties from '../src/controllers/parties';
import Mob from '../src/game/entity/character/mob/mob';
import PlayerClass from '../src/game/entity/character/player/player';

import { Modules, Opcodes } from '@kaetram/common/network';

import type Player from '../src/game/entity/character/player/player';
import type { PartyPacketData } from '@kaetram/common/network/impl/party';

const { Personal, FreeForAll, RoundRobin, Random } = Modules.LootMode;

interface Drop {
    key: string;
    owner: string;
    sharedWith: string[];
    x: number;
}

describe('parties', () => {
    let parties: Parties, leader: Player, second: Player, third: Player;

    // Only contains what a party has to know about its members.
    function createPlayer(username: string, level = 60): Player {
        let player = Object.assign(Object.create(PlayerClass.prototype), {
            username,
            instance: username,
            level,
            x: 100,
            y: 100,
            dead: false,
            partyInvites: true,
            friends: { hasBlocked: () => false },
            lastCombatActivity: Date.now(),
            notifications: [] as string[],
            packets: [] as [Opcodes.Party, PartyPacketData][],
            gained: {} as { [skill: string]: number },
            isPlayer: () => true,
            isDead: () => player.dead,
            inCombat: () => false,
            isMuted: () => false,
            isArcher: () => false,
            isMagic: () => false,
            hasManaForAttack: () => true,
            notify: (message: string) => player.notifications.push(message),
            send: (packet: { opcode: Opcodes.Party; data: PartyPacketData }) =>
                player.packets.push([packet.opcode, packet.data]),
            world: { getExperiencePerHit: () => 2 },
            collection: { addDrop: (_mob: unknown, key: string) => player.logged.push(key) },
            autoLoot: { take: (_mob: unknown, drops: { key: string }[]) => drops },
            logged: [] as string[],
            equipment: { getWeapon: () => ({ attackStyle: Modules.AttackStyle.Slash }) },
            skills: {
                get: (skill: Modules.Skills) => ({
                    addExperience: (experience: number) =>
                        (player.gained[Modules.Skills[skill]] =
                            (player.gained[Modules.Skills[skill]] || 0) + experience)
                })
            }
        });

        return player;
    }

    function join(player: Player, inviter = leader): void {
        parties.invite(inviter, player);
        parties.accept(player, inviter.username);
    }

    let names = (player: Player) => player.party?.members.map((member) => member.username),
        packets = (player: Player, opcode: Opcodes.Party) =>
            (player as unknown as { packets: [Opcodes.Party, PartyPacketData][] }).packets
                .filter(([type]) => type === opcode)
                .map(([, data]) => data),
        lastNotification = (player: Player) =>
            (player as unknown as { notifications: string[] }).notifications.at(-1) || '',
        // The most recent message in the chat of the party.
        lastMessage = () => packets(leader, Opcodes.Party.Chat).at(-1)!.message!,
        participants = () => leader.party!.getParticipants(leader).map((member) => member.username),
        gained = (player: Player) =>
            (player as unknown as { gained: { [skill: string]: number } }).gained;

    beforeEach(() => {
        mock.timers.reset();
        // The types don't know about the current parameters yet.
        (mock.timers.enable as (options: object) => void)({ apis: ['setTimeout'] });

        parties = new Parties();
        leader = createPlayer('leader');
        second = createPlayer('second');
        third = createPlayer('third');
    });

    describe('invites', () => {
        it('opens a party around the player that invites someone', () => {
            parties.invite(leader, second);

            assert.deepEqual(names(leader), ['leader']);
            assert.equal(second.party, undefined);
            assert.equal(packets(second, Opcodes.Party.Invite)[0].username, 'leader');

            parties.accept(second, 'leader');

            assert.deepEqual(names(second), ['leader', 'second']);
            assert.equal(second.party!.leader, leader);
        });

        it('does not go through when the player may not be invited', () => {
            let refused = (change: Partial<Player>, target = second) => {
                Object.assign(target, change);
                parties.invite(leader, target);

                return packets(target, Opcodes.Party.Invite).length === 0;
            };

            assert.ok(refused({ x: 117 }), 'too far away');
            assert.ok(refused({ x: 100, inCombat: () => true }), 'in combat');
            assert.ok(refused({ inCombat: () => false, partyInvites: false }), 'turned off');
            assert.equal(leader.party, undefined);

            parties.create(third);
            assert.ok(refused({}, third), 'already in a party');

            assert.ok(!refused({ partyInvites: true, x: 116 }), 'exactly 16 tiles away');
        });

        it('only lets the leader invite, and the same player once in 30 seconds', (context) => {
            let now = Date.now();

            context.mock.method(Date, 'now', () => now);

            join(second);
            parties.invite(second, third);
            assert.equal(packets(third, Opcodes.Party.Invite).length, 0);

            parties.invite(leader, third);
            parties.decline(third, 'leader');
            assert.match(lastNotification(leader), /拒绝/);

            now += 29_000;
            parties.invite(leader, third);
            assert.equal(packets(third, Opcodes.Party.Invite).length, 1);

            now += 1000;
            parties.invite(leader, third);
            assert.equal(packets(third, Opcodes.Party.Invite).length, 2);
        });

        it('expires after a minute and can only be used once', (context) => {
            let now = Date.now();

            context.mock.method(Date, 'now', () => now);

            parties.invite(leader, second);
            now += 60_001;
            parties.accept(second, 'leader');
            assert.equal(second.party, undefined);

            join(third);
            parties.leave(third);
            parties.accept(third, 'leader');
            assert.equal(third.party, undefined);

            // Nobody can join without an invite.
            parties.accept(createPlayer('stranger'), 'leader');
            assert.deepEqual(names(leader), ['leader']);
        });

        it('stops at 10 members', () => {
            for (let i = 0; i < 12; i++) join(createPlayer(`member${i}`));

            assert.equal(leader.party!.members.length, 10);
        });
    });

    describe('the leader', () => {
        beforeEach(() => {
            join(second);
            join(third);
        });

        it('is replaced by whoever joined first, the party ends with its last member', () => {
            let { party } = leader;

            parties.leave(leader);
            assert.equal(party!.leader, second);
            assert.deepEqual(names(second), ['second', 'third']);
            assert.deepEqual(packets(leader, Opcodes.Party.Update).at(-1), {});

            parties.leave(second);
            parties.leave(third);
            assert.equal(party!.members.length, 0);
        });

        it('is the only one that can kick, promote and change the rules', (context) => {
            let now = Date.now();

            context.mock.method(Date, 'now', () => now);

            parties.kick(second, 'third');
            parties.promote(second, 'second');
            parties.setRules(second, true, Random);
            assert.deepEqual(names(leader), ['leader', 'second', 'third']);
            assert.equal(leader.party!.leader, leader);
            assert.equal(leader.party!.sharedExperience, false);
            assert.equal(leader.party!.lootMode, FreeForAll);

            parties.setRules(leader, true);
            assert.equal(leader.party!.sharedExperience, true);

            now += 1999;
            parties.setRules(leader, undefined, Random);
            assert.equal(leader.party!.lootMode, FreeForAll);

            now += 1;
            parties.setRules(leader, undefined, Random);
            assert.equal(leader.party!.lootMode, Random);
            assert.equal(leader.party!.sharedExperience, true);

            now += 2000;
            parties.setRules(leader, undefined, 42 as Modules.LootMode);
            assert.equal(leader.party!.lootMode, Random);

            parties.kick(leader, 'Third');
            assert.equal(third.party, undefined);

            parties.promote(leader, 'second');
            assert.equal(leader.party!.leader, second);

            // The former leader isn't allowed to do so anymore.
            parties.kick(leader, 'second');
            assert.deepEqual(names(second), ['leader', 'second']);
        });
    });

    describe('ready check', () => {
        beforeEach(() => {
            join(second);
            join(third);
        });

        it('ends as soon as everyone has responded', () => {
            parties.startReadyCheck(second);
            assert.equal(packets(third, Opcodes.Party.Ready).length, 0);

            parties.startReadyCheck(leader);
            assert.equal(packets(third, Opcodes.Party.Ready)[0].duration, 30_000);

            leader.party!.respond(second, true);
            leader.party!.respond(third, true);
            assert.match(lastMessage(), /3 人全部准备好了/);
        });

        it('counts members that do not respond as not ready', () => {
            parties.startReadyCheck(leader);
            leader.party!.respond(second, false);

            mock.timers.tick(29_999);
            assert.doesNotMatch(lastMessage(), /准备好/);

            mock.timers.tick(1);
            assert.match(lastMessage(), /1 人准备好了，2 人还没好：Second、Third/);
        });

        it('does not wait for members that leave', () => {
            parties.startReadyCheck(leader);
            leader.party!.respond(second, true);
            parties.leave(third);

            assert.ok(
                packets(leader, Opcodes.Party.Chat).some(({ message }) =>
                    /2 人全部准备好了/.test(message!)
                )
            );
        });
    });

    describe('sharing a kill', () => {
        beforeEach(() => {
            join(second);
            join(third);
        });

        it('only counts members that take part in the fight', () => {
            assert.deepEqual(participants(), ['leader', 'second', 'third']);

            second.x = 132;
            assert.equal(participants().length, 3, '32 tiles away');
            second.x = 133;
            assert.deepEqual(participants(), ['leader', 'third'], '33 tiles away');
            second.x = 100;

            for (let [level, included] of [
                [39, false],
                [40, true],
                [90, true],
                [91, false]
            ] as [number, boolean][]) {
                second.level = level;
                assert.equal(participants().includes('second'), included, `level ${level}`);
            }

            second.level = 60;
            second.lastCombatActivity = Date.now() - 121_000;
            assert.ok(!participants().includes('second'), 'inactive');

            second.lastCombatActivity = Date.now();
            second.dead = true;
            assert.ok(!participants().includes('second'), 'dead');

            second.dead = false;
            second.minigame = Opcodes.Minigame.TeamWar;
            assert.ok(!participants().includes('second'), 'in a minigame');
        });

        it('keeps the experience to the attacker unless it is shared', () => {
            leader.handleExperience(100);

            assert.deepEqual(gained(leader), { Health: 50, Strength: 150 });
            assert.deepEqual(gained(second), {});
        });

        it('splits the experience and the bonus evenly', () => {
            leader.party!.sharedExperience = true;

            // 200 experience * 1.15 split between 3 members.
            leader.handleExperience(100);

            for (let player of [leader, second, third])
                assert.deepEqual(gained(player), { Health: 20, Strength: 58 });
        });

        it('has a bonus that grows up to 5 members', () => {
            leader.party!.sharedExperience = true;

            let bonus = () => {
                let { members, share } = leader.party!.splitExperience(leader, 100);

                return Math.round(members.length * share);
            };

            assert.equal(bonus(), 115);
            join(createPlayer('fourth'));
            assert.equal(bonus(), 130);
            join(createPlayer('fifth'));
            assert.equal(bonus(), 140);
            join(createPlayer('sixth'));
            assert.equal(bonus(), 140);

            for (let name of ['third', 'fourth', 'fifth', 'sixth']) parties.kick(leader, name);
            assert.equal(bonus(), 100);
            parties.kick(leader, 'second');
            assert.equal(bonus(), 100);
        });

        it('only halves the share of the attacker when they are out of mana', () => {
            leader.party!.sharedExperience = true;
            leader.hasManaForAttack = () => false;
            leader.handleExperience(100);

            assert.deepEqual(gained(leader), { Health: 10, Strength: 29 });
            assert.deepEqual(gained(second), { Health: 20, Strength: 58 });
        });
    });

    describe('drops', () => {
        let drops: Drop[], mob: Mob;

        beforeEach(() => {
            join(second);
            join(third);

            drops = [];
            mob = Object.assign(Object.create(Mob.prototype), {
                x: 100,
                y: 100,
                getDrops: () => [{ key: 'gold', count: 1 }],
                world: {
                    map: { isColliding: (x: number) => x === 101 },
                    entities: {
                        spawnItem: (...info: unknown[]) =>
                            drops.push({
                                key: info[0] as string,
                                x: info[1] as number,
                                owner: info[6] as string,
                                sharedWith: info[7] as string[]
                            }),
                        spawnLootBag(
                            x: number,
                            _y: number,
                            owner: string,
                            items: { key: string }[],
                            sharedWith: string[]
                        ) {
                            if (items.length > 0)
                                drops.push({
                                    key: items.map(({ key }) => key).join(','),
                                    x,
                                    owner,
                                    sharedWith
                                });
                        }
                    }
                }
            });
        });

        function receivers(lootMode: Modules.LootMode, kills: number): string[] {
            leader.party!.lootMode = lootMode;

            for (let i = 0; i < kills; i++) mob.drop(leader);

            assert.ok(drops.every(({ sharedWith }) => sharedWith.length === 0));

            return drops.map(({ owner }) => owner);
        }

        it('can be taken by everyone by default', () => {
            mob.drop(second);

            assert.deepEqual(drops, [
                { key: 'gold', x: 100, owner: 'second', sharedWith: ['leader', 'second', 'third'] }
            ]);
        });

        it('belong to the player with the kill when they are personal', () => {
            assert.deepEqual(receivers(Personal, 2), ['leader', 'leader']);
        });

        it('take turns in the order in which the members joined', () => {
            assert.deepEqual(receivers(RoundRobin, 4), ['leader', 'second', 'third', 'leader']);

            // The collection log knows whose drops these are.
            assert.deepEqual(
                [leader, second, third].map((player) => Reflect.get(player, 'logged').length),
                [2, 1, 1]
            );

            // Whoever isn't there gets skipped, and nobody loses their turn when someone leaves.
            second.x = 500;
            drops = [];
            assert.deepEqual(receivers(RoundRobin, 2), ['third', 'leader']);

            second.x = 100;
            parties.leave(leader);
            leader = second;
            drops = [];
            assert.deepEqual(receivers(RoundRobin, 2), ['second', 'third']);

            assert.match(packets(third, Opcodes.Party.Chat).at(-1)!.message!, /Third/);
        });

        it('go by the auto-loot of whoever they are for', () => {
            // Everything that the second member gets goes straight into their inventory.
            Object.assign(second, { autoLoot: { take: () => [] } });

            assert.deepEqual(receivers(RoundRobin, 3), ['leader', 'third']);

            leader.party!.lootMode = FreeForAll;
            drops = [];
            mob.drop(second);
            assert.deepEqual(drops, []);
        });

        it('are drawn from the members that take part in the fight', () => {
            third.x = 500;

            let result = new Set(receivers(Random, 60));

            assert.deepEqual([...result].sort(), ['leader', 'second']);
        });

        it('that cannot be traded are placed next to the rest for one member', () => {
            mob.getDrops = () => [
                { key: 'gold', count: 1 },
                { key: 'book', count: 1 },
                { key: 'apple', count: 1 }
            ];
            mob.drop(second);

            assert.deepEqual(drops, [
                {
                    key: 'gold,apple',
                    x: 100,
                    owner: 'second',
                    sharedWith: ['leader', 'second', 'third']
                },
                { key: 'book', x: 99, owner: 'second', sharedWith: [] }
            ]);
        });

        it('are not affected without a party', () => {
            mob.drop(createPlayer('stranger'));

            assert.deepEqual(drops, [{ key: 'gold', x: 100, owner: 'stranger', sharedWith: [] }]);
        });
    });
});
