import '../src/game/world';

import Player from '../src/game/entity/character/player/player';
import Mob from '../src/game/entity/character/mob/mob';
import Quests from '../src/game/entity/character/player/quests';
import Trade from '../src/game/entity/character/player/trade';
import Parties from '../src/controllers/parties';
import Item from '../src/game/entity/objects/item';

import assert from 'node:assert/strict';
import { describe, it } from 'node:test';

import { Modules, Packets } from '@kaetram/common/network';

let { None, Ironman, Ultimate, Pacifist, Hardcore } = Modules.GameModes,
    undecided = Modules.Constants.MODE_UNDECIDED;

/**
 * Creates a player with only the parts that depend on the game mode.
 */

function create(mode: number, username = 'player') {
    let notifications: string[] = [],
        packets: Packets[] = [],
        player = Object.create(Player.prototype) as Player;

    Object.assign(player, {
        mode,
        username,
        instance: username,
        isGuest: false,
        partyInvites: true,
        friends: { hasBlocked: () => false },
        quests: { isTutorialFinished: () => true, skipFights() {} },
        inventory: { size: 25 },
        sync() {},
        save() {},
        inCombat: () => false,
        inMinigame: () => false,
        isHollowAdmin: () => false,
        isCheater: () => false,
        isPlayer: () => true,
        getDistance: () => 1,
        notify: (message: string) => notifications.push(message),
        send: (packet: { id: Packets }) => packets.push(packet.id)
    });

    player.trade = new Trade(player);

    return { player, notifications, packets };
}

describe('choosing a game mode', () => {
    it('asks players that have not decided yet', () => {
        let { player, packets } = create(undecided);

        player.askMode();
        assert.deepEqual(packets, [Packets.Mode]);

        for (let mode of [None, Ironman, Ironman | Hardcore]) {
            let { player, packets } = create(mode);

            player.askMode();
            assert.equal(packets.length, 0);
        }
    });

    it('waits for the end of the tutorial', () => {
        let { player, packets } = create(undecided);

        player.quests.isTutorialFinished = () => false;

        player.askMode();
        player.chooseMode(Ironman);

        assert.equal(packets.length, 0);
        assert.equal(player.mode, undecided);
    });

    it('is permanent', () => {
        let { player } = create(undecided);

        player.chooseMode(Ironman | Ultimate);
        assert.equal(player.mode, Ironman | Ultimate);

        player.chooseMode(None);
        assert.equal(player.mode, Ironman | Ultimate);

        let regular = create(undecided).player;

        regular.chooseMode(None);
        regular.chooseMode(Ironman);
        assert.equal(regular.mode, None);
    });

    it('refuses combinations that do not exist', () => {
        for (let mode of [Ultimate, Pacifist, Hardcore, 16, 17, -1, 1.5, NaN, '1', undefined]) {
            let { player } = create(undecided);

            player.chooseMode(mode as number);
            assert.equal(player.mode, undecided, `accepted ${mode}`);
        }
    });

    it('does not ask guests, they are not saved', () => {
        let { player, packets } = create(undecided);

        player.isGuest = true;
        player.askMode();

        assert.equal(packets.length, 0);
        assert.equal(player.isSelfReliant(), false);
    });
});

describe('ironman', () => {
    it('does not trade in either direction', () => {
        for (let mode of [Ironman, undecided]) {
            let ironman = create(mode, 'ironman'),
                regular = create(None, 'regular');

            ironman.player.trade.request(regular.player);
            regular.player.trade.request(ironman.player);

            assert.equal(ironman.player.trade.lastRequest, '');
            assert.equal(regular.player.trade.lastRequest, '');
        }

        let first = create(None, 'first'),
            second = create(None, 'second');

        first.player.trade.request(second.player);
        assert.equal(first.player.trade.lastRequest, 'second');
    });

    it('does not join or create parties', () => {
        for (let mode of [Ironman, undecided]) {
            let parties = new Parties(),
                ironman = create(mode, 'ironman'),
                regular = create(None, 'regular');

            parties.create(ironman.player);
            parties.invite(ironman.player, regular.player);
            parties.invite(regular.player, ironman.player);

            assert.equal(ironman.player.party, undefined);
            assert.equal(regular.player.party, undefined);
        }
    });

    it('only takes items that do not come from other players', () => {
        let { player } = create(Ironman),
            regular = create(None).player;

        // Their own drops, and those that nobody has touched.
        assert.ok(player.canTakeFrom(player.username));
        assert.ok(player.canTakeFrom(new Item('flask', 1, 1).source));

        // The item doesn't have an owner anymore, but it still came from someone else.
        let item = new Item('flask', 1, 1, true, 1, {}, 'friend');

        item.owner = '';

        assert.equal(player.canTakeFrom(item.source), false);
        assert.equal(create(undecided).player.canTakeFrom(item.source), false);
        assert.ok(regular.canTakeFrom(item.source));
    });

    it('has to deal 98% of the damage for loot', () => {
        let ironman = create(Ironman, 'ironman').player,
            regular = create(None, 'regular').player,
            mob = Object.create(Mob.prototype) as Mob;

        Object.assign(mob, { hitPoints: { getMaxHitPoints: () => 1000 }, damageTable: {} });

        mob.damageTable = { ironman: 980, regular: 20 };
        assert.ok(mob.canLoot(ironman));

        mob.damageTable = { ironman: 979, regular: 21 };
        assert.equal(mob.canLoot(ironman), false);

        mob.damageTable = { ironman: 400, regular: 600 };
        assert.ok(mob.canLoot(regular));
    });
});

describe('variants', () => {
    it('keeps ultimate ironmen away from the bank', () => {
        assert.ok(create(None).player.canUseBank());
        assert.ok(create(Ironman | Pacifist).player.canUseBank());
        assert.equal(create(Ironman | Ultimate).player.canUseBank(), false);

        // The value of undecided players has all bits set.
        assert.ok(create(undecided).player.canUseBank());
    });

    it('does not teach pacifists how to fight', () => {
        for (let [mode, expected] of [
            [Ironman, true],
            [Ironman | Pacifist, false],
            [undecided, true]
        ] as [number, boolean][]) {
            let { player } = create(mode),
                learned = false;

            Object.assign(player, {
                skills: { get: () => ({ addExperience: () => (learned = true) }) },
                world: { getExperiencePerHit: () => 1 },
                equipment: { getWeapon: () => ({ getAttackStyle: () => 0 }) },
                hasManaForAttack: () => true,
                isArcher: () => true,
                isMagic: () => false
            });

            player.handleExperience(100);

            assert.equal(learned, expected);
        }
    });

    it('skips the quests that need fighting', () => {
        let { player } = create(None);

        Object.assign(player, {
            updateRegion() {},
            updateEntities() {},
            pointer: null
        });

        let quests = new Quests(player);

        quests.skipFights();

        for (let key of ['codersglitch', 'codersglitch2', 'evilsanta', 'seaactivities'])
            assert.ok(quests.get(key).isFinished(), key);

        for (let key of ['foresting', 'sorcery', 'desertquest'])
            assert.equal(quests.get(key).isFinished(), false, key);
    });

    it('ends hardcore with the first death, but not the other rules', () => {
        let { player, notifications } = create(Ironman | Ultimate | Hardcore);

        player.loseHardcore();
        assert.equal(player.mode, Ironman | Ultimate);
        assert.equal(notifications.length, 1);

        player.loseHardcore();
        assert.equal(player.mode, Ironman | Ultimate);
        assert.equal(notifications.length, 1);

        // Neither regular players nor those in a minigame are affected.
        let regular = create(None).player,
            minigame = create(Ironman | Hardcore).player;

        minigame.inMinigame = () => true;

        regular.loseHardcore();
        minigame.loseHardcore();

        assert.equal(regular.mode, None);
        assert.equal(minigame.mode, Ironman | Hardcore);
    });
});
