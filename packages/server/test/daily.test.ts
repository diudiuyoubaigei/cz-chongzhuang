import '../src/game/world';

import Daily from '../src/game/entity/character/player/daily';
import data from '../data/dailies.json';

import assert from 'node:assert/strict';
import { describe, it, mock } from 'node:test';

import { Opcodes } from '@kaetram/common/network';

import type Item from '../src/game/entity/objects/item';
import type Player from '../src/game/entity/character/player/player';
import type { DailyPacketData } from '@kaetram/common/network/impl/daily';

/**
 * Creates a daily quest for a player that only exists as much as the quest requires them to.
 */

function create(level = 1, slots = 100, canUseBank = true) {
    let packets: { opcode: Opcodes.Daily; data: DailyPacketData }[] = [],
        bank: { [key: string]: number } = {},
        inventory: { [key: string]: number } = {},
        popups: string[] = [],
        messages: string[] = [],
        player = {
            level,
            bank: {
                getEmptySlots: () => slots,
                add: ({ key, count }: Item) => (bank[key] = (bank[key] || 0) + count)
            },
            inventory: {
                getEmptySlots: () => slots,
                add: ({ key, count }: Item) => (inventory[key] = (inventory[key] || 0) + count)
            },
            canUseBank: () => canUseBank,
            popup: (title: string) => popups.push(title),
            notify: (message: string) => messages.push(message),
            send: (packet: { opcode: Opcodes.Daily; data: DailyPacketData }) => packets.push(packet)
        },
        daily = new Daily(player as unknown as Player);

    return { daily, player, packets, bank, inventory, popups, messages };
}

/** Kills everything that's necessary for the task. */
function finish(daily: Daily): void {
    let { mob, count, progress } = daily.serialize()!;

    for (let i = progress; i < count; i++) daily.kill(mob);
}

/** Collects the tiers that players of a level receive. */
function getTiers(level: number, amount = 2000): { [tier: string]: number } {
    let { daily } = create(level),
        tiers: { [tier: string]: number } = {};

    for (let i = 0; i < amount; i++) {
        daily.open();
        finish(daily);

        let { tier } = daily.serialize()!;

        tiers[tier] = (tiers[tier] || 0) + 1 / amount;

        daily.claim();
    }

    return tiers;
}

describe('daily quests', () => {
    it('gives a task at the questboard and keeps it until it is done', () => {
        let { daily, packets } = create();

        // Kills don't count without having a task.
        daily.kill('rat');
        assert.equal(daily.serialize(), undefined);

        daily.open();

        let task = { ...daily.serialize()! };

        daily.open();

        assert.deepEqual(daily.serialize(), task);
        assert.equal(packets.length, 2);
        assert.equal(packets[1].opcode, Opcodes.Daily.Open);
        assert.equal(packets[1].data.progress, 0);
        assert.equal(packets[1].data.rewards.length, 7);
    });

    it('only counts the right monster, and no more than necessary', () => {
        let { daily, popups } = create();

        daily.open();

        let task = daily.serialize()!;

        daily.kill(task.mob === 'rat' ? 'crab' : 'rat');
        assert.equal(task.progress, 0);

        finish(daily);
        daily.kill(task.mob);

        assert.equal(task.progress, task.count);
        assert.equal(popups.length, 1);
    });

    it('does not tell the player about finishing if they do not want to know', () => {
        let { daily, popups } = create();

        daily.open();
        daily.setNotify(false);
        finish(daily);

        assert.equal(popups.length, 0);

        // The choice is kept for the next task.
        daily.claim();
        assert.equal(daily.serialize()!.notify, false);
    });

    it('only pays for finished tasks, and only once', () => {
        let { daily, bank, packets } = create();

        daily.claim();
        daily.open();
        daily.claim();
        assert.deepEqual(bank, {});

        finish(daily);
        daily.claim();

        let received = { ...bank },
            { opcode, data } = packets.at(-1)!;

        assert.ok(received.spirit >= 30 && received.spirit <= 90);
        assert.equal(opcode, Opcodes.Daily.Claim);
        assert.equal(data.received!.length, Object.keys(received).length);
        assert.equal(data.progress, 0);

        daily.claim();
        assert.deepEqual(bank, received);
    });

    it('needs seven free slots in the bank', () => {
        let { daily, bank, messages } = create(1, 6);

        daily.open();
        finish(daily);
        daily.claim();

        assert.deepEqual(bank, {});
        assert.equal(messages.length, 1);
        assert.equal(daily.serialize()!.progress, daily.serialize()!.count);
    });

    it('gives players without a bank what fits into their inventory', () => {
        for (let i = 0; i < 20; i++) {
            let { daily, bank, inventory } = create(1, 2, false);

            daily.open();
            finish(daily);
            daily.claim();

            assert.deepEqual(bank, {});
            assert.ok(inventory.spirit >= 30);
            assert.ok(Object.keys(inventory).every((key) => ['spirit', 'essence'].includes(key)));
        }
    });

    it('replaces tasks on the next day unless the player has started', () => {
        // One minute before midnight in China.
        let now = Date.UTC(2026, 0, 1, 15, 59),
            clock = mock.method(Date, 'now', () => now);

        try {
            let { daily } = create();

            daily.open();

            let first = daily.serialize()!;

            now = Date.UTC(2026, 0, 1, 16, 1);
            daily.open();

            let second = daily.serialize()!;

            assert.notEqual(second, first);

            daily.kill(second.mob);
            now = Date.UTC(2026, 0, 3, 16, 1);
            daily.open();

            assert.equal(daily.serialize(), second);
        } finally {
            clock.mock.restore();
        }
    });

    it('does not send players to monsters that are far above their level', () => {
        let { daily } = create(1),
            seen = new Set<string>();

        for (let i = 0; i < 300; i++) {
            daily.open();
            seen.add(daily.serialize()!.mob);
            finish(daily);

            let previous = daily.serialize()!.mob;

            daily.claim();

            assert.notEqual(daily.serialize()!.mob, previous);
        }

        assert.deepEqual([...seen].sort(), ['bat', 'crab', 'rat']);
    });

    it('chooses the tier by level', () => {
        assert.deepEqual(Object.keys(getTiers(1, 50)), ['beginner']);
        assert.deepEqual(Object.keys(getTiers(49, 50)), ['beginner']);
        assert.deepEqual(Object.keys(getTiers(50, 50)), ['intermediate']);
        assert.deepEqual(Object.keys(getTiers(99, 50)), ['intermediate']);
        assert.deepEqual(Object.keys(getTiers(149, 50)), ['advanced']);

        let past150 = getTiers(150),
            past200 = getTiers(200);

        assert.ok(Math.abs(past150.advanced - 0.5) < 0.06 && !past150.master);
        assert.ok(Math.abs(past200.advanced - 0.25) < 0.06);
        assert.ok(Math.abs(past200.elite - 0.65) < 0.06);
        assert.ok(Math.abs(past200.master - 0.1) < 0.05);
    });

    it('has monsters for players of every level', () => {
        for (let level of [1, 25, 50, 75, 100, 125, 150, 199, 200, 500]) {
            let { daily } = create(level);

            for (let i = 0; i < 50; i++) {
                daily.open();
                assert.ok(daily.serialize()!.mob, `no monster for level ${level}`);
                finish(daily);
                daily.claim();
            }
        }
    });

    it('ignores a saved task that no longer exists', () => {
        let { daily } = create(),
            task = { count: 5, progress: 1, day: 0, notify: true };

        daily.load({ ...task, tier: 'beginner', mob: 'unicorn' });
        assert.equal(daily.serialize(), undefined);

        daily.load({ ...task, tier: 'beginner', mob: 'rat' });
        assert.equal(daily.serialize()!.progress, 1);
    });

    it('guarantees the first reward of every tier', () => {
        for (let { rewards } of Object.values(data.tiers)) {
            assert.equal(rewards.length, 7);
            assert.equal(rewards[0].chance, 100);
        }
    });
});
