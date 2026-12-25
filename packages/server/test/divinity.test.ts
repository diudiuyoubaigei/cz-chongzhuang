import '../src/game/world';

import Player from '../src/game/entity/character/player/player';
import Divinity from '../src/game/entity/character/player/divinity';
import Item from '../src/game/entity/objects/item';
import Map from '../src/game/map/map';
import Formulas from '../src/info/formulas';
import altarData from '../data/altars.json';
import dailies from '../data/dailies.json';
import items from '../data/items.json';
import mobs from '../data/mobs.json';
import stores from '../data/stores.json';
import tables from '../data/tables.json';

import fs from 'node:fs';
import assert from 'node:assert/strict';
import { describe, it, mock } from 'node:test';

import { Divinities } from '@kaetram/common/util/divinities';
import { Modules, Opcodes } from '@kaetram/common/network';

import type map from '../data/map/world.json';
import type Character from '../src/game/entity/character/character';
import type { DivinityPacketData } from '@kaetram/common/network/impl/divinity';

interface Slot {
    index: number;
    key: string;
    count: number;
}

/**
 * Creates a player with a level in divinity and some items in their inventory.
 */

function create(level = 1, contents: { [key: string]: number } = {}) {
    let packets: { opcode: Opcodes.Divinity; data: DivinityPacketData }[] = [],
        notifications: string[] = [],
        state = { level, experience: 0, combat: false },
        slots: Slot[] = Object.entries(contents).map(([key, count], index) => ({
            index,
            key,
            count
        })),
        player = Object.create(Player.prototype) as Player;

    slots.push({ index: slots.length, key: '', count: -1 });

    Object.assign(player, {
        dead: false,
        equipment: {},
        inventory: {
            forEachSlot: (callback: (slot: Slot) => void) => {
                for (let slot of slots) callback(slot);
            },
            getItem: ({ key, count }: Slot) => new Item(key, -1, -1, false, count),
            remove: (index: number, count: number) => {
                assert.equal(slots[index].count, count);
                slots[index] = { index, key: '', count: -1 };
            }
        },
        skills: {
            get: (type: Modules.Skills) => {
                assert.equal(type, Modules.Skills.Divinity);

                return {
                    level: state.level,
                    addExperience: (experience: number) => (state.experience += experience)
                };
            }
        },
        inCombat: () => state.combat,
        isMagic: () => false,
        isArcher: () => false,
        notify: (message: string) => notifications.push(message),
        send: (packet: (typeof packets)[number]) => packets.push(packet)
    });

    player.divinity = new Divinity(player);

    return { player, divinity: player.divinity, packets, notifications, state, slots };
}

/** Something that attacks the player. */
function attacker(style: string, type = 'mob', boss = false): Character {
    return {
        boss,
        isMagic: () => style === 'magic',
        isArcher: () => style === 'archery',
        isRanged: () => style !== 'melee',
        isPlayer: () => type === 'player',
        isMob: () => type === 'mob'
    } as unknown as Character;
}

describe('divinity points', () => {
    it('depend on the level and start out full', () => {
        for (let level of [1, 20, 135]) {
            let { divinity } = create(level);

            divinity.load();
            assert.equal(divinity.getPoints(), level * 10);
            assert.equal(divinity.serialize(), undefined);
        }
    });

    it('are kept between sessions', () => {
        let { divinity } = create(5);

        divinity.load(0);
        assert.equal(divinity.getPoints(), 0);
        assert.equal(divinity.serialize(), 0);

        divinity.load(30);
        divinity.toggle('accuracy');
        divinity.drain();
        assert.equal(divinity.serialize(), 29);

        // JSON and the database turn the lack of a number into null.
        divinity.load(null);
        assert.equal(divinity.getPoints(), 50);
    });

    it('never exceed the maximum', () => {
        let { divinity } = create(5);

        divinity.load(20);
        divinity.restore(10);
        assert.equal(divinity.getPoints(), 30);

        divinity.restore(125);
        assert.equal(divinity.getPoints(), 50);
        assert.ok(divinity.isFull());
    });

    it('only decrease while an ability is active', () => {
        let { divinity, packets, notifications } = create(5);

        divinity.load(5);
        divinity.drain();
        assert.equal(packets.length, 0);

        divinity.toggle('strength');
        divinity.drain();
        assert.equal(packets.at(-1)!.data.points, 3);
        assert.equal(packets.at(-1)!.data.active, 'strength');

        // There's one point left, the ability needs two of them.
        divinity.drain();
        assert.equal(packets.at(-1)!.data.points, 1);
        assert.equal(packets.at(-1)!.data.active, '');
        assert.equal(notifications.length, 1);

        divinity.toggle('strength');
        assert.equal(notifications.length, 2);
        assert.equal(divinity.getModifier('strength'), 1);
    });
});

describe('divinity abilities', () => {
    it('require a level', () => {
        for (let key in Divinities) {
            let { level } = Divinities[key],
                { divinity, state, packets } = create(level);

            divinity.load();
            state.level = level - 1;
            divinity.toggle(key);
            assert.equal(packets.length, 0, key);

            state.level = level;
            divinity.toggle(key);
            assert.equal(packets.at(-1)?.data.active, key);
        }
    });

    it('replace each other and are switched off by using them again', () => {
        let { divinity, packets } = create(76);

        divinity.toggle('warrior');
        assert.equal(divinity.getModifier('accuracy'), 1.3);
        assert.equal(divinity.getModifier('strength'), 1.3);
        assert.equal(divinity.getModifier('defense'), 1.3);
        assert.equal(divinity.getModifier('magic'), 1);

        divinity.toggle('sorcerer');
        assert.equal(divinity.getModifier('strength'), 1);
        assert.equal(divinity.getModifier('magic'), 1.3);

        divinity.toggle('sorcerer');
        assert.equal(divinity.getModifier('magic'), 1);
        assert.equal(packets.at(-1)!.data.active, '');
    });

    it('ignore anything that does not exist', () => {
        let { player, divinity, packets } = create(135);

        for (let key of ['', 'undefined', 'constructor', '__proto__', 'toString'])
            divinity.toggle(key);

        player.dead = true;
        divinity.toggle('accuracy');

        assert.equal(packets.length, 0);
    });

    it('protect from a single attack style', () => {
        let { player, divinity } = create(50);

        for (let style of ['melee', 'archery', 'magic']) {
            divinity.toggle(`protect${style}`);

            assert.equal(player.getProtection(attacker(style)), 0.1);
            assert.equal(player.getProtection(attacker(style, 'mob', true)), 0.2);
            assert.equal(player.getProtection(attacker(style, 'player')), 0.5);

            for (let other of ['melee', 'archery', 'magic'])
                if (other !== style) assert.equal(player.getProtection(attacker(other)), 1);
        }
    });

    it('depend on the weapon of the player', () => {
        let { player, divinity } = create(76);

        divinity.toggle('ranger');
        assert.equal(player.getAccuracyModifier(), 1);
        assert.equal(player.getDamageModifier(), 1);
        assert.equal(player.getDefenseModifier(), 1.3);

        player.isArcher = () => true;
        assert.equal(player.getAccuracyModifier(), 1.3);
        assert.equal(player.getDamageModifier(), 1.3);

        player.isArcher = () => false;
        player.isMagic = () => true;
        assert.equal(player.getDamageModifier(), 1);

        divinity.toggle('sorcerer');
        assert.equal(player.getDamageModifier(), 1.3);
    });

    it('change the damage', () => {
        // A character with regular stats, only the multipliers are different.
        let stats = { crush: 5, slash: 10, stab: 5, magic: 0, archery: 0 },
            fighter = (modifiers: { [name: string]: () => number } = {}) =>
                ({
                    getAccuracyBonus: () => 20,
                    getAccuracyLevel: () => 130,
                    getDefenseLevel: () => 60,
                    getDamageBonus: () => 40,
                    getSkillDamageLevel: () => 60,
                    getAttackStats: () => stats,
                    getDefenseStats: () => stats,
                    getAttackStyle: () => Modules.AttackStyle.None,
                    getDamageReduction: () => 1,
                    getAccuracyModifier: () => 1,
                    getSpellDamage: () => 0,
                    getDamageModifier: () => 1,
                    getDefenseModifier: () => 1,
                    getProtection: () => 1,
                    isPlayer: () => true,
                    isArcher: () => false,
                    isMagic: () => false,
                    status: { has: () => false },
                    hitPoints: { getHitPoints: () => 10_000 },
                    ...modifiers
                }) as unknown as Character,
            average = (attacker: Character, target: Character) => {
                // Every one of them has the same luck, so that only the multipliers make a difference.
                let total = 0,
                    seed = 1,
                    random = mock.method(Math, 'random', () => {
                        seed = (seed * 48_271) % 2_147_483_647;

                        return seed / 2_147_483_647;
                    });

                for (let i = 0; i < 40_000; i++) total += Formulas.getDamage(attacker, target);

                random.mock.restore();

                return total / 40_000;
            },
            regular = average(fighter(), fighter());

        assert.equal(
            Formulas.getMaxDamage(fighter({ getDamageModifier: () => 1.2 })),
            Formulas.getMaxDamage(fighter()) * 1.2
        );

        let accuracy = average(fighter({ getAccuracyModifier: () => 1.3 }), fighter()) / regular,
            damage = average(fighter({ getDamageModifier: () => 1.3 }), fighter()) / regular,
            defense = average(fighter(), fighter({ getDefenseModifier: () => 1.3 })) / regular,
            protection = average(fighter(), fighter({ getProtection: () => 0.1 })) / regular;

        assert.ok(accuracy > 1.01, `accuracy ${accuracy}`);
        assert.ok(damage > 1.2, `damage ${damage}`);
        assert.ok(defense < 0.98, `defense ${defense}`);
        assert.ok(protection < 0.15, `protection ${protection}`);
    });
});

describe('altars', () => {
    it('give the points back outside of combat', () => {
        let { divinity, packets, notifications, state } = create(10);

        divinity.load(3);
        state.combat = true;
        divinity.openAltar();
        assert.equal(divinity.getPoints(), 3);
        assert.equal(packets.length, 0);

        state.combat = false;
        divinity.openAltar();
        assert.equal(divinity.getPoints(), 100);
        assert.equal(notifications.length, 2);
        assert.equal(packets.at(-1)!.opcode, Opcodes.Divinity.Altar);
        assert.deepEqual(packets.at(-1)!.data, { offerings: [] });
    });

    it('exchange souls for experience', () => {
        let { divinity, packets, state, slots } = create(1, { soul: 10, flask: 5, ethos: 2 });

        divinity.openAltar();
        assert.deepEqual(
            packets
                .at(-1)!
                .data.offerings!.map(({ index, count, experience }) => [index, count, experience]),
            [
                [0, 10, 80],
                [2, 2, 910]
            ]
        );

        // Neither something else nor an empty slot is worth anything.
        for (let index of [1, 3, 25, -1]) divinity.offer(index);
        assert.equal(state.experience, 0);

        divinity.offer(0);
        assert.equal(state.experience, 80);

        divinity.offer(0);
        assert.equal(state.experience, 80);

        state.combat = true;
        divinity.offer();
        assert.equal(state.experience, 80);

        state.combat = false;
        divinity.offer();
        assert.equal(state.experience, 990);
        assert.deepEqual(
            slots.map(({ key }) => key),
            ['', 'flask', '', '']
        );
    });

    it('are solid, can be reached, and do not cover anything', () => {
        let world = new Map({} as never),
            tiles = new Set(altarData.tiles.flat());

        for (let { x, y } of altarData.altars) {
            for (let column of [-1, 0, 1]) {
                assert.ok(world.isAltar(x + column, y));
                assert.ok(world.isColliding(x + column, y));
            }

            assert.ok(world.isAltar(x, y - 1));
            assert.ok(world.isNearAltar(x, y + 1));
            assert.ok(!world.isNearAltar(x, y + 3));
            assert.ok(!world.isColliding(x, y + 1), `${x}, ${y}`);
        }

        // The map itself must not contain them, or players would interact with a decoration.
        let used = (JSON.parse(fs.readFileSync('data/map/world.json', 'utf8')) as typeof map).data;

        assert.ok(!(used as (number | number[])[]).flat().some((tile) => tiles.has(tile)));
    });
});

describe('souls', () => {
    it('exist wherever players receive them', () => {
        let known = new Set(Object.keys(items)),
            dropTables = new Set(Object.keys(tables)),
            sprites = JSON.parse(fs.readFileSync('../client/data/sprites.json', 'utf8')) as {
                id: string;
            }[],
            ids = new Set(sprites.map(({ id }) => id));

        for (let [name, { drops }] of Object.entries(tables))
            if (name.startsWith('souls')) for (let { key } of drops) assert.ok(known.has(key), key);

        for (let { dropTables: names } of Object.values(mobs) as { dropTables?: string[] }[])
            for (let name of names || []) assert.ok(dropTables.has(name), name);

        for (let { rewards } of Object.values(dailies.tiers))
            for (let { key } of rewards) assert.ok(known.has(key), key);

        assert.ok(stores.startshop.items.some(({ key }) => key === 'divinityflask'));

        for (let [key, item] of Object.entries(items))
            if ('divinity' in item || 'divinityAmount' in item) {
                assert.ok(ids.has(`items/${key}`), key);
                assert.ok(fs.existsSync(`../client/public/img/sprites/items/${key}.png`), key);
            }
    });
});
