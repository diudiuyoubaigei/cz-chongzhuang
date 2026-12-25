import '../src/game/world';

import assert from 'node:assert/strict';
import { describe, it, mock } from 'node:test';

import Collection from '../src/game/entity/character/player/collection';
import Statistics from '../src/game/entity/character/player/statistics';

import Bestiary, { BestiaryStage } from '@kaetram/common/util/bestiary';
import { Opcodes } from '@kaetram/common/network';

import type Mob from '../src/game/entity/character/mob/mob';
import type Player from '../src/game/entity/character/player/player';
import type { CollectionPacket } from '@kaetram/common/network/impl';
import type { CollectionPacketData } from '@kaetram/common/network/impl/collection';
import type { StatisticsData } from '@kaetram/common/types/statistics';

const DAY = 24 * 60 * 60 * 1000;

function create() {
    let sent: [Opcodes.Collection, CollectionPacketData][] = [],
        player = {
            style: 'melee',
            isMagic: () => player.style === 'magic',
            isArcher: () => player.style === 'archery',
            isCheater: () => false,
            map: {
                forEachEntity(callback: (position: unknown, key: string) => void) {
                    for (let key of ['rat', 'goblin', 'rat', 'villagegirl']) callback({}, key);
                }
            },
            send: ({ opcode, data }: CollectionPacket) =>
                sent.push([opcode as Opcodes.Collection, data as CollectionPacketData])
        } as unknown as Player & { style: string };

    player.statistics = new Statistics(player);
    player.collection = new Collection(player);

    return { player, collection: player.collection, sent };
}

function getMob(key: string, instance = '1'): Mob {
    return { key, instance } as Mob;
}

/**
 * Kills a monster the way that the handlers of the player and the monster report it.
 */

function kill(player: Player, key: string, times = 1, damage = 10) {
    for (let i = 0; i < times; i++) {
        let mob = getMob(key, `${key}-${i}`);

        player.collection.dealDamage(mob, damage);
        player.statistics.addMobKill(key);
        player.collection.kill(mob);
    }
}

describe('the collection log', () => {
    it('hides monsters that the player has not come across', () => {
        let { player, collection, sent } = create();

        kill(player, 'rat');

        collection.sendList();

        let [opcode, { monsters }] = sent[0],
            [rat, goblin] = monsters!;

        assert.equal(opcode, Opcodes.Collection.List);

        // NPCs aren't monsters, and nobody could ever meet those that aren't in the world.
        assert.deepEqual(
            monsters!.map(({ key }) => key),
            ['rat', 'goblin']
        );
        assert.ok(rat.name);
        assert.equal(rat.kills, 1);
        assert.equal(goblin.name, '');

        collection.sendEntry('goblin');
        collection.sendEntry('nonsense');
        collection.sendEntry('constructor');
        collection.sendEntry(undefined!);

        assert.equal(sent.length, 1);

        // Examining it is enough.
        player.statistics.addMobExamine('goblin');
        collection.sendEntry('goblin');

        assert.equal(sent.length, 2);
        assert.equal(sent[1][1].entry!.key, 'goblin');
    });

    it('reveals more with every stage', () => {
        let { player, collection } = create(),
            { kills, damage } = Bestiary.getDifficulty(1);

        kill(player, 'goblin', kills * 0.2);

        // One of the two tasks is enough.
        let entry = collection.getEntry('goblin');

        assert.equal(entry.stage, BestiaryStage.Stats);
        assert.ok(entry.hitPoints);
        assert.equal(entry.drops, undefined);
        assert.equal(entry.tasks[0].type, 'kills');

        kill(player, 'goblin', kills);
        assert.equal(collection.getEntry('goblin').stage, BestiaryStage.Stats);

        collection.takeDamage(getMob('goblin'), damage);

        entry = collection.getEntry('goblin');

        assert.equal(entry.stage, BestiaryStage.Rates);
        assert.ok(entry.drops!.length > 0);
        assert.ok(entry.drops!.every(({ chance }) => chance! > 0 && chance! <= 100));
        assert.deepEqual(entry.tasks, []);
        assert.ok(entry.tables!.every(Boolean));
    });

    it('keeps the records of the fights', () => {
        let { player, collection } = create(),
            now = mock.method(Date, 'now', () => 1_000_000),
            rat = getMob('rat');

        // Nothing but misses isn't a way of fighting.
        collection.dealDamage(rat, 0);
        assert.deepEqual(collection.getEntry('rat').record.styles, []);

        now.mock.mockImplementation(() => 1_004_000);
        collection.dealDamage(rat, 12);
        player.style = 'magic';
        collection.dealDamage(rat, 3);
        collection.kill(rat);

        let { record } = collection.getEntry('rat');

        assert.equal(record.dealt, 15);
        assert.equal(record.fastest, 4000);
        assert.deepEqual(record.styles, ['melee', 'magic']);

        // Running away and coming back later starts the clock again.
        collection.dealDamage(rat, 1);
        now.mock.mockImplementation(() => 1_100_000);
        collection.dealDamage(rat, 1);
        now.mock.mockImplementation(() => 1_102_000);
        collection.kill(rat);

        assert.equal(record.fastest, 2000);
        assert.equal(record.bestStreak, 2);

        collection.die(rat);

        assert.equal(record.streak, 0);
        assert.equal(record.bestStreak, 2);
        assert.equal(record.deaths, 1);

        // Falling into something isn't the fault of any monster.
        collection.die();
        assert.equal(record.deaths, 1);

        now.mock.restore();
    });

    it('can describe every monster', async () => {
        let { default: mobs } = await import('../data/mobs.json'),
            { player, collection } = create();

        for (let key of Object.keys(mobs)) {
            player.statistics.mobKills[key] = 1000;
            collection.takeDamage(getMob(key), 10_000);

            for (let style of ['melee', 'archery', 'magic']) {
                player.style = style;
                collection.dealDamage(getMob(key), 1);
            }

            for (let i = 0; i < 20; i++) collection.kill(getMob(key));

            let entry = collection.getEntry(key);

            assert.equal(entry.stage, BestiaryStage.Rates, key);
            assert.ok(entry.name, key);
            assert.ok(entry.tables!.every(Boolean), key);

            // Only one of the drops falls at a time.
            let total = entry.drops!.reduce((sum, { chance }) => sum + chance!, 0);

            assert.ok(total <= 100.001, `${key} ${total}`);
        }

        collection.sendList();
    });

    it('knows what the monsters dropped', () => {
        let { player, collection, sent } = create(),
            goblin = getMob('goblin');

        kill(player, 'goblin');

        collection.addDrop(goblin, 'gold', 5);
        collection.addDrop(goblin, 'gold', 3);
        collection.addDrop(goblin, 'removeditem', 1);

        let { others } = collection.getEntry('goblin');

        assert.deepEqual(
            others.map(({ key, count }) => [key, count]),
            [['gold', 8]]
        );

        collection.sendList();
        assert.equal(sent[0][1].monsters![1].complete, false);
    });

    it('survives saving and loading', () => {
        let { player, collection } = create(),
            now = mock.method(Date, 'now', () => 1_700_000_000_000);

        kill(player, 'rat', 3);
        collection.addItem('apple');

        now.mock.mockImplementation(() => 1_700_000_500_000);
        collection.addItem('apple');
        collection.addItem('');
        collection.addItem('bead');

        let data = JSON.parse(JSON.stringify(player.statistics.serialize())) as StatisticsData,
            other = create();

        // The inventory may be there before the statistics.
        now.mock.mockImplementation(() => 1_700_001_000_000);
        other.collection.addItem('apple');
        other.collection.addItem('flask');
        other.player.statistics.load(data);

        assert.deepEqual(other.collection.serialize(), {
            records: data.collection!.records,
            items: { apple: 1_700_000_000, bead: 1_700_000_500, flask: 1_700_001_000 }
        });

        now.mock.restore();
    });

    it('works for players from before it existed', () => {
        let { player, collection } = create();

        player.statistics.load({
            mobKills: { rat: 30 },
            loginCount: 4
        } as unknown as StatisticsData);

        assert.equal(collection.getEntry('rat').stage, BestiaryStage.Stats);
    });
});

describe('the time that a player has spent in the game', () => {
    it('does not grow when the player is saved more often', () => {
        let now = mock.method(Date, 'now', () => 1_700_000_000_000),
            { player } = create();

        player.statistics.load({
            totalTimePlayed: DAY,
            averageTimePlayed: DAY,
            loginCount: 1
        } as StatisticsData);

        now.mock.mockImplementation(() => 1_700_000_060_000);
        player.statistics.serialize();
        player.statistics.serialize();

        let { totalTimePlayed, averageTimePlayed, loginCount } = player.statistics.serialize();

        assert.equal(totalTimePlayed, DAY + 60_000);
        assert.equal(averageTimePlayed, (DAY + 60_000) / 2);
        assert.equal(loginCount, 2);

        now.mock.restore();
    });

    it('starts over when the stored time is impossible', () => {
        let { player } = create();

        player.statistics.load({
            totalTimePlayed: 1.7e12 * 40,
            averageTimePlayed: 1.7e12
        } as StatisticsData);

        assert.ok(player.statistics.getTimePlayed() < 1000);
        assert.ok(player.statistics.getAverageTimePlayed() < 1000);
    });
});
