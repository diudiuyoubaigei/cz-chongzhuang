import '../src/game/world';

import assert from 'node:assert/strict';
import { describe, it } from 'node:test';

import Item from '../src/game/entity/objects/item';
import MobClass from '../src/game/entity/character/mob/mob';
import AutoLoot from '../src/game/entity/character/player/autoloot';
import Collection from '../src/game/entity/character/player/collection';
import Inventory from '../src/game/entity/character/player/containers/impl/inventory';

import AutoLootRules, { MAX_RULES } from '@kaetram/common/util/autoloot';
import { Modules } from '@kaetram/common/network';

import type Mob from '../src/game/entity/character/mob/mob';
import type Player from '../src/game/entity/character/player/player';
import type { ItemDrop } from '@kaetram/common/types/mob';
import type { AutoLootPacket } from '@kaetram/common/network/impl';
import type { AutoLootPacketData } from '@kaetram/common/network/impl/autoloot';
import type { AutoLootSettings, LootInfo, LootRule } from '@kaetram/common/util/autoloot';

function create(settings: Partial<AutoLootSettings> = {}, size = 25) {
    let messages: string[] = [],
        sent: AutoLootPacketData[] = [],
        drops: [string, number][] = [],
        player = {
            username: 'test',
            dead: false,
            isDead: () => player.dead,
            isCheater: () => false,
            inventory: new Inventory(size),
            statistics: { addDrop: (key: string, count: number) => drops.push([key, count]) },
            notify: (message: string) => messages.push(message),
            send: ({ data }: AutoLootPacket) => sent.push(data as AutoLootPacketData)
        } as unknown as Player & { dead: boolean };

    player.collection = new Collection(player);
    player.autoLoot = new AutoLoot(player);
    player.autoLoot.load({ enabled: true, ...settings });

    return { player, messages, sent, drops, autoLoot: player.autoLoot };
}

function getMob(name = '老鼠', boss = false, distance = 1): Mob {
    return {
        key: 'rat',
        name,
        boss,
        miniboss: false,
        getDistance: () => distance
    } as unknown as Mob;
}

function getInfo(key: string, count = 1): LootInfo {
    let { autoLoot } = create();

    return Reflect.get(AutoLoot.prototype, 'getInfo').call(
        autoLoot,
        getMob(),
        getDrop(key, count),
        new Item(key, -1, -1, false, count)
    );
}

let getDrop = (key: string, count = 1, info: Partial<ItemDrop> = {}): ItemDrop => ({
        key,
        count,
        ...info
    }),
    getKeys = (drops: ItemDrop[]) => drops.map(({ key }) => key);

describe('the rules of the auto-loot', () => {
    let info: LootInfo = {
            name: '铁矿石',
            kind: 'material',
            value: 100,
            odds: 50,
            boss: false,
            mob: '岩石守卫',
            isNew: true,
            untradeable: false,
            quest: false
        },
        matches = (rule: Partial<LootRule>) => AutoLootRules.matches({ loot: true, ...rule }, info);

    it('apply when everything about them is true', () => {
        for (let rule of [
            { name: '矿石' },
            { name: '原木、矿石' },
            { name: '原木 铁' },
            { mob: '守卫' },
            { kind: 'material' },
            { minValue: 100 },
            { maxValue: 100 },
            { minValue: 50, maxValue: 200 },
            { odds: 50 },
            { source: 'regular' },
            { flag: 'new' },
            { name: '矿', mob: '岩石', flag: 'new', minValue: 1 }
        ] as Partial<LootRule>[])
            assert.ok(matches(rule), JSON.stringify(rule));
    });

    it('do not apply when one of them is not', () => {
        for (let rule of [
            {},
            { name: '原木' },
            { name: '、 ，' },
            { mob: '老鼠' },
            { kind: 'gear' },
            { minValue: 101 },
            { maxValue: 99 },
            { odds: 51 },
            { source: 'boss' },
            { flag: 'untradeable' },
            { flag: 'quest' },
            { name: '矿石', source: 'boss' }
        ] as Partial<LootRule>[])
            assert.ok(!matches(rule), JSON.stringify(rule));
    });

    it('are read from the top', () => {
        let settings = AutoLootRules.sanitize({
            loot: false,
            rules: [
                { loot: false, minValue: 1000 },
                { loot: true, name: '矿石' },
                { loot: false, kind: 'material' }
            ]
        });

        assert.ok(AutoLootRules.shouldLoot(settings, info));
        assert.ok(!AutoLootRules.shouldLoot(settings, { ...info, value: 1000 }));
        assert.ok(!AutoLootRules.shouldLoot(settings, { ...info, name: '石头' }));

        // Nothing applies to this one.
        let gear: LootInfo = { ...info, name: '剑', kind: 'gear' };

        assert.ok(!AutoLootRules.shouldLoot(settings, gear));
        assert.ok(AutoLootRules.shouldLoot({ ...settings, loot: true }, gear));

        // Quest items don't need a rule, unless the player doesn't want that.
        assert.ok(AutoLootRules.shouldLoot(settings, { ...gear, quest: true }));
        assert.ok(
            !AutoLootRules.shouldLoot({ ...settings, quests: false }, { ...gear, quest: true })
        );
    });

    it('can be described in words', () => {
        assert.equal(AutoLootRules.describe({ loot: true }), '还没有条件');
        assert.equal(
            AutoLootRules.describe({ loot: true, kind: 'gear', minValue: 500, source: 'boss' }),
            '装备，总价 500 以上，Boss掉的'
        );
    });

    it('only keep what makes sense', () => {
        assert.deepEqual(AutoLootRules.sanitize(), AutoLootRules.getDefault());
        assert.deepEqual(AutoLootRules.sanitize(null as never), AutoLootRules.getDefault());

        let rules = [
                null,
                'text',
                { loot: 'yes', name: `  ${'长'.repeat(100)} `, kind: 'constructor', odds: '12.7' },
                { loot: '', minValue: -5, maxValue: Number.NaN, mob: { $gt: '' }, flag: 'quest' },
                { loot: true, maxValue: 1e99, extra: 'text' },
                ...Array.from({ length: 20 }, () => ({ loot: true }))
            ] as unknown as LootRule[],
            settings = AutoLootRules.sanitize({ enabled: 1 as never, rules });

        assert.equal(settings.enabled, true);
        assert.equal(settings.rules.length, MAX_RULES);
        assert.deepEqual(settings.rules.slice(0, 5), [
            { loot: false },
            { loot: false },
            { loot: true, name: '长'.repeat(40), odds: 12 },
            { loot: false, flag: 'quest' },
            { loot: true, maxValue: 1e9 }
        ]);

        // Doing it again doesn't change anything.
        assert.deepEqual(AutoLootRules.sanitize(settings), settings);
        assert.deepEqual(AutoLootRules.sanitize({ rules: {} as never }).rules, []);
    });
});

describe('the auto-loot', () => {
    it('leaves everything alone until it is turned on', () => {
        let { autoLoot, player } = create({ enabled: false }),
            drops = [getDrop('logs')];

        assert.equal(autoLoot.take(getMob(), drops), drops);
        assert.ok(!player.inventory.hasItem('logs'));

        autoLoot.load({ enabled: true });
        assert.deepEqual(autoLoot.take(getMob(), drops), []);
        assert.ok(player.inventory.hasItem('logs'));
    });

    it('needs the player to be alive and around', () => {
        let { autoLoot, player } = create(),
            { AUTO_LOOT_DISTANCE } = Modules.Constants,
            drops = [getDrop('logs')];

        assert.equal(autoLoot.take(getMob('', false, AUTO_LOOT_DISTANCE + 1), drops), drops);

        player.dead = true;
        assert.equal(autoLoot.take(getMob(), drops), drops);

        player.dead = false;
        assert.deepEqual(autoLoot.take(getMob('', false, AUTO_LOOT_DISTANCE), drops), []);
    });

    it('goes by what the player wants', () => {
        let { autoLoot, player, drops, sent } = create({
                loot: false,
                rules: [
                    { loot: true, kind: 'gold' },
                    { loot: true, source: 'boss' }
                ]
            }),
            all = [getDrop('gold', 50), getDrop('logs', 2), getDrop('ironhelmet')];

        assert.deepEqual(getKeys(autoLoot.take(getMob(), all)), ['logs', 'ironhelmet']);
        assert.equal(player.inventory.count('gold'), 50);
        assert.deepEqual(autoLoot.take(getMob('骷髅王', true), all), []);
        assert.equal(player.inventory.count('gold'), 100);
        assert.ok(player.inventory.hasItem('ironhelmet'));

        assert.deepEqual(drops.map(([key]) => key).sort(), ['gold', 'gold', 'ironhelmet', 'logs']);

        autoLoot.send();
        assert.deepEqual(
            sent[0].history
                .map(({ key, looted, left }) => `${key} ${looted} ${left}`)
                .sort((a, b) => a.localeCompare(b)),
            ['gold 100 0', 'ironhelmet 1 1', 'logs 2 2']
        );
    });

    it('knows what an item is worth and what it is', () => {
        assert.equal(getInfo('gold', 70).value, 70);
        assert.equal(getInfo('gold').kind, 'gold');
        assert.equal(getInfo('bronzeaxe').value, 100);
        assert.equal(getInfo('bronzeaxe').kind, 'gear');
        assert.equal(getInfo('arrow', 5).kind, 'arrow');
        assert.equal(getInfo('apple').kind, 'food');
        assert.equal(getInfo('logs').kind, 'material');
        assert.ok(getInfo('skeletonkingtalisman').untradeable);
        assert.ok(getInfo('logs').isNew);
    });

    it('starts with what matters most when there is not enough space', () => {
        let { autoLoot, player, messages } = create({}, 2);

        player.collection.addItem('ironhelmet');
        player.collection.addItem('goldhelmet');

        let left = autoLoot.take(getMob(), [
            getDrop('ironhelmet', 1, { odds: 1000 }),
            getDrop('goldhelmet', 1, { odds: 10 }),
            getDrop('bronzeaxe', 1, { odds: 5 }),
            getDrop('book', 1, { quest: true })
        ]);

        // The quest item comes first, then the one that's new to the player.
        assert.deepEqual(getKeys(left), ['ironhelmet', 'goldhelmet']);
        assert.ok(player.inventory.hasItem('book') && player.inventory.hasItem('bronzeaxe'));

        // One message is enough for a while.
        autoLoot.take(getMob(), [getDrop('ironhelmet')]);
        assert.equal(messages.length, 1);
        assert.match(messages[0], /背包满了/);
    });

    it('adds to the items that the player already has, as far as they fit', () => {
        let { autoLoot, player } = create({}, 1),
            { maxStackSize } = new Item('arrow', -1, -1);

        player.inventory.add(new Item('arrow', -1, -1, false, maxStackSize - 5));

        assert.deepEqual(
            autoLoot
                .take(getMob(), [getDrop('arrow', 8), getDrop('logs')])
                .map(({ key, count }) => `${key} ${count}`)
                .sort((a, b) => a.localeCompare(b)),
            ['arrow 3', 'logs 1']
        );
        assert.equal(player.inventory.count('arrow'), maxStackSize);
    });

    it('is asked before a monster places anything on the ground', () => {
        let { player } = create({ loot: false, rules: [{ loot: true, kind: 'gold' }] }),
            spawned: string[] = [],
            drops = [getDrop('gold', 10), getDrop('logs')],
            mob = Object.assign(Object.create(MobClass.prototype), getMob(), {
                x: 1,
                y: 1,
                getDrops: () => drops,
                world: { entities: { spawnItem: (key: string) => spawned.push(key) } }
            }) as Mob;

        mob.drop(player);
        assert.deepEqual(spawned, ['logs']);
        assert.equal(player.inventory.count('gold'), 10);

        drops = [getDrop('gold', 10)];
        mob.drop(player);
        assert.deepEqual(spawned, ['logs']);
    });
});
