import '../src/game/world';

import assert from 'node:assert/strict';
import { describe, it, mock } from 'node:test';

import Item from '../src/game/entity/objects/item';
import Tree from '../src/game/entity/objects/resource/impl/tree';
import PlayerClass from '../src/game/entity/character/player/player';
import Handler from '../src/game/entity/character/player/handler';
import Equipments from '../src/game/entity/character/player/equipments';
import Lumberjacking from '../src/game/entity/character/player/skill/impl/lumberjacking';
import Mining from '../src/game/entity/character/player/skill/impl/mining';
import Inventory from '../src/game/entity/character/player/containers/impl/inventory';

import { Modules } from '@kaetram/common/network';

import type Player from '../src/game/entity/character/player/player';
import type { AnimationPacket } from '@kaetram/common/network/impl';

const { Axe, Pickaxe, FishingRod, Weapon, Shield } = Modules.Equipment;

function create(strength = 1, size = 25) {
    let messages: string[] = [],
        animations: (string | undefined)[] = [],
        lumberjacking = new Lumberjacking(),
        mining = new Mining(),
        player = Object.assign(Object.create(PlayerClass.prototype), {
            username: 'test',
            inventory: new Inventory(size),
            skills: {
                get: () => ({ type: Modules.Skills.Strength, level: strength }),
                getLumberjacking: () => lumberjacking,
                getMining: () => mining,
                stop: mock.fn(() => {
                    lumberjacking.stop();
                    mining.stop();
                })
            },
            statistics: { handleSkill: () => {} },
            quests: { canCutTreesInTutorial: () => true },
            notify: (message: string) => messages.push(message),
            sendToRegion: ({ data }: AnimationPacket) =>
                animations.push((data as { tool?: string }).tool),
            send: () => {},
            sync: mock.fn(),
            getLastAttackStyle: () => Modules.AttackStyle.None
        }) as Player,
        find = (key: string) => player.inventory.findIndex((slot) => slot.key === key);

    player.equipment = new Equipments(player);

    lumberjacking.level = 1;
    mining.level = 1;

    let handler = Object.assign(Object.create(Handler.prototype), { player });

    player.equipment.onEquip((equipment) =>
        Reflect.get(Handler.prototype, 'handleEquip').call(handler, equipment)
    );
    player.equipment.onUnequip((type) =>
        Reflect.get(Handler.prototype, 'handleUnequip').call(handler, type)
    );

    return {
        player,
        handler,
        messages,
        animations,
        find,
        carry(...keys: string[]) {
            for (let key of keys) player.inventory.add(new Item(key, -1, -1, false, 1));
        },
        select: (key: string) =>
            player.handleContainerSelect(
                Modules.ContainerType.Inventory,
                undefined!,
                find(key),
                undefined!
            ),
        worn: (type: Modules.Equipment) => player.equipment.get(type).key
    };
}

function getTree(): Tree {
    let tree = new Tree('oak', 0, 0);

    // It never falls during the test.
    tree.data = { levelRequirement: 1, experience: 1, difficulty: 1e9, item: 'logs' };

    return tree;
}

describe('the toolbelt', () => {
    it('is where a tool goes when it is equipped', () => {
        let { player, carry, select, worn, find } = create(10);

        carry('coppersword', 'bronzeaxe', 'bronzepickaxe', 'fishingpole', 'ironaxe');

        for (let key of ['coppersword', 'bronzeaxe', 'bronzepickaxe', 'fishingpole']) select(key);

        assert.equal(worn(Weapon), 'coppersword');
        assert.equal(worn(Axe), 'bronzeaxe');
        assert.equal(worn(Pickaxe), 'bronzepickaxe');
        assert.equal(worn(FishingRod), 'fishingpole');

        // The next axe takes the place of the first one.
        select('ironaxe');
        assert.equal(worn(Axe), 'ironaxe');
        assert.notEqual(find('bronzeaxe'), -1);

        player.handleWield(find('bronzeaxe'));
        assert.equal(worn(Weapon), 'bronzeaxe');
        assert.notEqual(find('coppersword'), -1);

        // Only tools can be held like that.
        player.handleWield(find('coppersword'));
        player.handleWield(999);
        player.handleWield(NaN);
        assert.equal(worn(Weapon), 'bronzeaxe');
    });

    it('needs space in the inventory to take a tool off', () => {
        let { player, carry, select, worn, find } = create(1, 2);

        carry('bronzeaxe');
        select('bronzeaxe');
        carry('coppersword', 'coppersword');

        player.equipment.unequip(Axe);
        assert.equal(worn(Axe), 'bronzeaxe');

        player.inventory.remove(0);
        player.equipment.unequip(Axe);
        assert.equal(worn(Axe), '');
        assert.notEqual(find('bronzeaxe'), -1);
    });

    it('has the same requirements as holding the tool', () => {
        let { player, carry, select, worn, messages, find } = create(9);

        carry('ironaxe');
        select('ironaxe');
        player.handleWield(find('ironaxe'));

        assert.equal(worn(Axe) + worn(Weapon), '');
        assert.equal(messages.length, 2);
    });

    it('does not help in a fight, and nobody else sees it', () => {
        let { player, carry, select } = create();

        carry('bronzeaxe');
        select('bronzeaxe');

        let { totalAttackStats, totalDefenseStats, totalBonuses } = player.equipment;

        for (let stats of [totalAttackStats, totalDefenseStats, totalBonuses])
            assert.deepEqual([...new Set(Object.values(stats))], [0]);

        assert.deepEqual(player.equipment.serializeAppearance(), []);
        assert.equal((player.sync as never as ReturnType<typeof mock.fn>).mock.callCount(), 0);
    });

    it('is still there after logging in again', () => {
        let { player, carry, select } = create(),
            other = create();

        carry('bronzepickaxe');
        select('bronzepickaxe');

        other.player.equipment.load(player.equipment.serialize().equipments);

        assert.equal(other.worn(Pickaxe), 'bronzepickaxe');
        assert.equal(other.player.equipment.getTool(Pickaxe)!.level, 1);

        // Those that played before there was one just have empty slots.
        let old = create(),
            { equipments } = player.equipment.serialize();

        old.player.equipment.load(equipments.slice(0, Axe));
        assert.equal(old.worn(Pickaxe), '');
    });

    it('is used for gathering when the hand has something else', (t) => {
        (t.mock.timers.enable as (options: object) => void)({ apis: ['setInterval'] });

        let { player, carry, select, worn, animations, messages } = create(20),
            tree = getTree(),
            swing = () => {
                player.skills.getLumberjacking().cut(player, tree);
                t.mock.timers.tick(1000);

                return animations.pop();
            };

        assert.equal(swing(), undefined);
        assert.match(messages.pop()!, /MUST_EQUIP_AXE/);

        // The best one in the inventory goes onto the belt.
        carry('coppersword', 'bronzeaxe', 'goldaxe', 'ironaxe');
        select('coppersword');
        assert.equal(swing(), 'goldaxe');
        assert.equal(worn(Axe), 'goldaxe');
        assert.equal(worn(Weapon), 'coppersword');

        // The one in the hand comes first.
        player.handleWield(player.inventory.findIndex(({ key }) => key === 'ironaxe'));
        animations.length = 0;
        player.skills.getLumberjacking().cut(player, tree);
        t.mock.timers.tick(1000);
        assert.deepEqual(animations, [undefined]);
        assert.deepEqual(player.equipment.getTool(Axe), { level: 1 });

        // Taking it off stops the player.
        player.equipment.unequip(Weapon);
        t.mock.timers.tick(3000);
        assert.equal(animations.length, 1);
        assert.deepEqual(player.equipment.getTool(Axe), { level: 5, key: 'goldaxe' });

        player.skills.stop();
    });

    it('does not take a tool that the player cannot use', () => {
        let { player, carry, worn, messages } = create(10);

        carry('goldaxe', 'cobaltaxe');
        assert.equal(player.equipment.getTool(Axe), undefined);
        assert.match(messages.join(','), /level=15/);
        assert.equal(messages.length, 1);

        carry('ironaxe');
        player.equipment.getTool(Axe);
        assert.equal(worn(Axe), 'ironaxe');
    });

    it('is put away during a fight', (t) => {
        (t.mock.timers.enable as (options: object) => void)({ apis: ['setInterval'] });

        let { player, carry, animations, handler } = create();

        Object.assign(player, {
            isDead: () => false,
            addAttacker: () => {},
            isMagic: () => false,
            isArcher: () => false
        });

        carry('bronzeaxe');

        for (let [name, ...args] of [
            ['handleHit', 1, { isMob: () => false }],
            ['handleAttack']
        ] as [string, ...unknown[]][]) {
            player.skills.getLumberjacking().cut(player, getTree());
            t.mock.timers.tick(2000);
            assert.equal(animations.length, 2, name);

            Reflect.get(Handler.prototype, name).call(handler, ...args);
            t.mock.timers.tick(2000);
            assert.equal(animations.length, 2, name);

            animations.length = 0;
        }
    });

    it('does not get in the way of a shield', () => {
        let { carry, select, worn } = create();

        carry('woodenshield', 'bronzeaxe');
        select('woodenshield');
        select('bronzeaxe');

        assert.notEqual(worn(Shield), '');
        assert.equal(worn(Axe), 'bronzeaxe');
    });
});
