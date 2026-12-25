import '../src/game/world';
import assert from 'node:assert/strict';
import { describe, it, mock } from 'node:test';

import Item from '../src/game/entity/objects/item';
import PlayerClass from '../src/game/entity/character/player/player';
import Handler from '../src/game/entity/character/player/handler';
import Equipments from '../src/game/entity/character/player/equipments';
import Inventory from '../src/game/entity/character/player/containers/impl/inventory';
import Status from '../src/game/entity/character/effect/status';
import items from '../data/items.json';

import ArmourSets from '@kaetram/common/util/armoursets';
import { Modules } from '@kaetram/common/network';

import type Character from '../src/game/entity/character/character';
import type Player from '../src/game/entity/character/player/player';
import type Hit from '../src/game/entity/character/combat/hit';

const { sets } = ArmourSets,
    { Freezing, Terror, Burning, SnowPotion } = Modules.Effects;

function create() {
    let messages: string[] = [],
        player = Object.assign(Object.create(PlayerClass.prototype), {
            inventory: new Inventory(25),
            status: new Status(),
            divinity: { getProtection: () => 1 },
            skills: { stop: () => {} },
            notify: (message: string) => messages.push(message),
            sync: mock.fn(),
            isDead: () => false,
            addAttacker: mock.fn(),
            hasArrows: () => true,
            isMagic: () => false,
            isArcher: () => true,
            getLastAttackStyle: () => Modules.AttackStyle.None
        }) as Player;

    player.equipment = new Equipments(player);

    return {
        player,
        messages,
        wear(...keys: string[]) {
            for (let key of keys) {
                player.inventory.add(new Item(key, -1, -1, false, 1));

                let index = player.inventory.findIndex((slot) => slot.key === key);

                player.equipment.equip(new Item(key, -1, -1, false, 1), index);
            }
        }
    };
}

let getAttacker = (type: 'archer' | 'mage' | 'warrior') =>
        ({
            isMagic: () => type === 'mage',
            isArcher: () => type === 'archer',
            isMob: () => false,
            hit: mock.fn()
        }) as unknown as Character,
    find = (name: string) => sets.find((set) => set.name === name)!;

describe('armour sets', () => {
    it('are made of items that can be worn at the same time', () => {
        for (let { name, pieces } of sets) {
            let types = pieces.map((key) => {
                assert.ok(key in items, `${name}: ${key}`);

                return new Item(key, -1, -1).getEquipmentType();
            });

            assert.ok(!types.includes(undefined!), name);
            assert.equal(new Set(types).size, pieces.length, name);
        }
    });

    it('only count when they are complete', () => {
        let { player, messages, wear } = create(),
            { pieces } = find('铁');

        wear(...pieces.slice(1));
        assert.equal(player.equipment.set, undefined);
        assert.deepEqual(messages, []);

        wear(pieces[0]);
        assert.equal(player.equipment.set!.name, '铁');
        assert.match(messages.join(','), /铁套装齐了/);

        player.equipment.unequip(Modules.Equipment.Boots);
        assert.equal(player.equipment.set, undefined);
        assert.match(messages.join(','), /不完整/);
    });

    it('are there right after logging in, without a message', () => {
        let { player, messages, wear } = create();

        wear(...find('铁').pieces);
        messages.length = 0;

        let other = create();

        other.player.equipment.load(player.equipment.serialize().equipments);

        assert.equal(other.player.equipment.set!.name, '铁');
        assert.deepEqual(other.messages, []);
    });

    it('lower the damage of one way of fighting', () => {
        let { player, wear } = create();

        wear(...find('铁').pieces);

        assert.equal(player.getProtection(getAttacker('archer')), 0.97);
        assert.equal(player.getProtection(getAttacker('mage')), 1);
        assert.equal(player.getProtection(getAttacker('warrior')), 1);

        wear(...find('皮革').pieces);

        assert.equal(player.equipment.set!.name, '皮革');
        assert.equal(player.getProtection(getAttacker('archer')), 1);
        assert.equal(player.getProtection(getAttacker('mage')), 0.995);
    });

    it('protect from effects', () => {
        let { player, wear } = create(),
            hit = (type: Modules.Hits) => player.addStatusEffect({ type } as Hit);

        hit(Modules.Hits.Freezing);
        hit(Modules.Hits.Terror);
        assert.ok(player.status.has(Freezing) && player.status.has(Terror));

        // It stops as soon as the set is complete.
        wear(...find('哨卫').pieces);
        assert.ok(!player.status.has(Freezing));
        assert.ok(player.status.has(Terror));

        hit(Modules.Hits.Freezing);
        assert.ok(!player.status.has(Freezing));
        assert.ok(!player.isImmune(Burning));

        player.status.remove(Terror);
        wear(...find('狱卒').pieces);
        hit(Modules.Hits.Terror);
        assert.ok(!player.status.has(Terror));
        assert.ok(!player.isImmune(Freezing));

        // The potion still works on its own.
        player.status.add(SnowPotion);
        assert.ok(player.isImmune(Freezing));

        player.status.clear();
    });

    it('reflect damage and save arrows', () => {
        let { player, wear } = create(),
            handler = Object.assign(Object.create(Handler.prototype), { player }),
            handleHit = Reflect.get(Handler.prototype, 'handleHit'),
            handleAttack = Reflect.get(Handler.prototype, 'handleAttack'),
            attacker = getAttacker('warrior'),
            random = mock.method(Math, 'random', () => 0.1),
            arrows = () => player.equipment.getArrows().count;

        handleHit.call(handler, 100, attacker);
        assert.equal((attacker.hit as never as ReturnType<typeof mock.fn>).mock.callCount(), 0);

        wear(...find('圣甲虫').pieces);
        handleHit.call(handler, 100, attacker);
        assert.deepEqual(
            (attacker.hit as never as ReturnType<typeof mock.fn>).mock.calls[0].arguments,
            [20, player]
        );

        player.inventory.add(new Item('arrow', -1, -1, false, 10));
        player.equipment.equip(
            new Item('arrow', -1, -1, false, 10),
            player.inventory.findIndex(({ key }) => key === 'arrow')
        );

        handleAttack.call(handler);
        assert.equal(arrows(), 9);

        wear(...find('武士').pieces);
        handleAttack.call(handler);
        assert.equal(arrows(), 9);

        random.mock.mockImplementation(() => 0.5);
        handleAttack.call(handler);
        assert.equal(arrows(), 8);

        random.mock.restore();
    });

    it('tell how many pieces are missing', () => {
        assert.equal(ArmourSets.getProgress(['ironhelmet', 'coppersword']), undefined);

        let { set, count } = ArmourSets.getProgress(['ironhelmet', 'ironboots', 'coppersword'])!;

        assert.equal(set.name, '铁');
        assert.equal(count, 2);
    });
});

describe('the stats of the equipment', () => {
    it('include archery', () => {
        let { player, wear } = create(),
            bow = Object.entries(items).find(
                ([, item]) =>
                    item.type === 'weaponarcher' &&
                    'attackStats' in item &&
                    (item.attackStats as { archery: number }).archery > 0
            )!,
            { archery } = (bow[1] as unknown as { attackStats: { archery: number } }).attackStats;

        wear(bow[0]);

        assert.equal(player.equipment.totalAttackStats.archery, archery);
    });
});
