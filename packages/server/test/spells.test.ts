import '../src/game/world';

import Player from '../src/game/entity/character/player/player';
import Handler from '../src/game/entity/character/player/handler';
import Formulas from '../src/info/formulas';
import sprites from '../../client/data/sprites.json';

import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { describe, it } from 'node:test';

import { Spells } from '@kaetram/common/util/spells';
import { Modules } from '@kaetram/common/network';

import type { SpellPacketData } from '@kaetram/common/network/impl/spell';

/**
 * Creates a player that only exists as much as spells require them to.
 * @param level The magic level of the player.
 * @param points How much mana the player has.
 * @param magic Whether the player holds a staff, it's a sword otherwise.
 */

function create(level = 100, points = 1000, magic = true) {
    let messages: string[] = [],
        packets: string[] = [],
        loops = { count: 0 },
        weapon = {
            manaCost: magic ? 6 : 0,
            attackRate: 1000,
            projectileName: 'greenbolt',
            attackStyle: Modules.AttackStyle.LongRange,
            isMagic: () => magic,
            isArcher: () => false
        },
        player = Object.create(Player.prototype) as Player;

    Object.assign(player, {
        spell: '',
        skills: { get: () => ({ level }), stop: () => {} },
        mana: {
            getMana: () => points,
            decrement: (amount: number) => (points -= amount)
        },
        equipment: { getWeapon: () => weapon, totalBonuses: { magic: 30 } },
        quests: { isTutorialFinished: () => true },
        status: { has: () => false },
        divinity: { getModifier: () => 1 },
        combat: { updateLoop: () => loops.count++ },
        notify: (message: string) => messages.push(message),
        send: ({ data }: { data: SpellPacketData }) => packets.push(data.key)
    });

    player.isMagic = () => magic;
    player.isArcher = () => false;
    player.getDamageBonus = () => 30;
    player.getSkillDamageLevel = () => level;

    let attack = (): void => Reflect.get(Handler.prototype, 'handleAttack').call({ player });

    return { player, messages, packets, loops, attack, getMana: () => points };
}

describe('spells', () => {
    it('has a projectile and a picture for each of them', () => {
        let ids = new Set(sprites.map(({ id }) => id));

        assert.equal(Object.keys(Spells).length, 16);

        for (let key in Spells) {
            assert.ok(ids.has(`projectiles/${key}`), key);

            // The tests run from the directory of the server.
            for (let image of [`sprites/projectiles/${key}`, `interface/spells/${key}`])
                assert.ok(fs.existsSync(path.resolve(`../client/public/img/${image}.png`)), image);
        }
    });

    it('requires a magic level and switches off when picked again', () => {
        let { player, messages, packets, loops } = create(25);

        player.selectSpell('windblade');
        assert.equal(player.spell, '');
        assert.equal(messages.length, 1);

        player.selectSpell('gust');
        player.selectSpell('breeze');
        assert.equal(player.spell, 'breeze');

        player.selectSpell('breeze');
        assert.equal(player.spell, '');
        assert.deepEqual(packets, ['gust', 'breeze', '']);
        assert.equal(loops.count, 3);
    });

    it('ignores spells that do not exist', () => {
        let { player, packets } = create();

        for (let key of ['', 'constructor', '__proto__', undefined, null, {}, 5])
            player.selectSpell(key as string);

        assert.equal(player.spell, '');
        assert.deepEqual(packets, []);
    });

    it('adds damage and changes the speed and the projectile', () => {
        let { player } = create(),
            damage = Formulas.getMaxDamage(player);

        player.selectSpell('gallopinggale');

        // A third of the bonus of the weapon comes on top.
        assert.equal(Formulas.getMaxDamage(player), damage + 84 + 10);
        assert.equal(player.getAttackRate(), 1200);
        assert.equal(player.getProjectileName(), 'gallopinggale');

        player.selectSpell('gallopinggale');

        assert.equal(Formulas.getMaxDamage(player), damage);
        assert.equal(player.getAttackRate(), 1000);
        assert.equal(player.getProjectileName(), 'greenbolt');
    });

    it('takes mana until there is only enough for the weapon', () => {
        let { player, attack, getMana, messages } = create(100, 50);

        player.selectSpell('gust');

        attack();
        attack();
        assert.equal(getMana(), 50 - 2 * (14 + 6));
        assert.deepEqual(messages, []);

        // Not enough for the spell anymore, the player is told once.
        assert.equal(player.getSpell(), undefined);
        assert.equal(player.getProjectileName(), 'greenbolt');

        attack();
        assert.equal(getMana(), 4);
        assert.equal(messages.length, 1);
        assert.match(messages[0], /疾风/);
    });

    it('does nothing for those who fight without magic', () => {
        let { player, messages, attack, getMana } = create(100, 1000, false),
            damage = Formulas.getMaxDamage(player);

        player.selectSpell('gust');
        attack();

        assert.equal(messages.length, 1);
        assert.equal(player.getSpell(), undefined);
        assert.equal(Formulas.getMaxDamage(player), damage);
        assert.equal(player.getAttackRate(), 1000);
        assert.equal(getMana(), 1000);
    });
});
