import '../src/game/world';

import assert from 'node:assert/strict';
import { describe, it, mock } from 'node:test';

import Player from '../src/game/entity/character/player/player';
import Stamina from '../src/game/entity/character/points/stamina';
import Formulas from '../src/info/formulas';

import { Modules, Opcodes } from '@cz/common/network';

import type { Packets } from '@cz/common/network';

interface Sent {
    id: Packets;
    opcode?: number;
    data?: { running?: boolean; movementSpeed?: number };
}

/**
 * Creates a player with only the parts that are necessary for walking around.
 */

function create(level = 1, stamina = 100) {
    let sent: Sent[] = [],
        experience = 0,
        player = Object.create(Player.prototype);

    Object.assign(player, {
        x: 10,
        y: 10,
        instance: 'player',
        username: 'player',
        running: false,
        moving: true,
        runningSteps: 0,
        movementSpeed: Modules.Defaults.MOVEMENT_SPEED,
        previousSpeed: Modules.Defaults.MOVEMENT_SPEED,
        overrideMovementSpeed: -1,
        lastSpeedChange: 0,
        lastStep: 0,
        lastRegionChange: 0,
        lastTeleport: 0,
        cheatScore: 0,
        combat: { started: false, stop() {} },
        map: { isDoor: () => false },
        entities: { get() {} },
        equipment: { getBoots: () => ({ hasMovementModifier: () => false }) },
        status: { has: () => false },
        statistics: { steps: 0 },
        skills: {
            stop() {},
            get: () => ({ level, addExperience: (amount: number) => (experience += amount) })
        },
        stamina: new Stamina(stamina, Formulas.getMaxStamina(level)),
        isStunned: () => false,
        isCheater: () => false,
        resetTalk() {},
        notify() {},
        setPosition(x: number, y: number) {
            player.x = x;
            player.y = y;
        },
        send: (packet: Sent) => sent.push(packet),
        sendToRegions: (packet: Sent) => sent.push(packet)
    });

    return {
        player: player as Player,
        sent,
        getExperience: () => experience,
        walk(steps: number): void {
            for (let i = 0; i < steps; i++)
                player.handleMovementStep(player.x + 1, player.y, player.x + 2, player.y);
        }
    };
}

describe('athletics', () => {
    it('gives ten experience every thirty steps', () => {
        let { player, walk, getExperience } = create();

        walk(29);
        assert.equal(getExperience(), 0);

        walk(1);
        assert.equal(getExperience(), 10);

        walk(65);
        assert.equal(getExperience(), 30);
        assert.equal(player.statistics.steps, 95);
    });

    it('does not count standing still as a step', () => {
        let { player } = create();

        for (let i = 0; i < 50; i++) player.handleMovementStep(10, 10, 10, 10);

        assert.equal(player.statistics.steps, 0);
    });

    it('increases the stamina and how fast it recovers', () => {
        for (let [level, max, heal] of [
            [1, 102, 2],
            [10, 120, 3],
            [50, 200, 7],
            [99, 298, 11],
            [120, 340, 14]
        ]) {
            assert.equal(Formulas.getMaxStamina(level), max);
            assert.equal(Formulas.getStaminaHeal(level), heal);
        }
    });
});

describe('running', () => {
    it('is faster and costs stamina every other step', () => {
        let { player, walk, sent } = create();

        walk(10);
        assert.equal(player.stamina.getStamina(), 100);

        player.run(true);
        assert.equal(player.movementSpeed, 176);

        // Everyone gets to know the speed, and the player that it worked.
        assert.ok(sent.some(({ data }) => data?.movementSpeed === 176));
        assert.ok(
            sent.some(({ opcode, data }) => opcode === Opcodes.Movement.Run && data?.running)
        );

        walk(10);
        assert.equal(player.stamina.getStamina(), 90);

        player.run(false);
        walk(10);
        assert.equal(player.stamina.getStamina(), 90);
        assert.equal(player.movementSpeed, 220);
    });

    it('stops once there is no stamina left', () => {
        let { player, walk, sent } = create(1, 5);

        player.run(true);
        walk(4);
        assert.equal(player.running, true);
        assert.equal(player.stamina.getStamina(), 1);

        walk(2);
        assert.equal(player.running, false);
        assert.equal(player.movementSpeed, 220);
        assert.equal(sent.at(-1)!.data!.running, false);

        // Exhausted players aren't able to start again, but the client is told.
        player.run(true);
        assert.equal(player.running, false);
        assert.equal(sent.at(-1)!.data!.running, false);
    });

    it('recovers unless the player is running at the moment', () => {
        let { player } = create(50, 100);

        player.recover();
        assert.equal(player.stamina.getStamina(), 107);

        player.run(true);
        player.recover();
        assert.equal(player.stamina.getStamina(), 107);

        // Standing still while in running mode is resting as well.
        player.moving = false;
        player.recover();
        assert.equal(player.stamina.getStamina(), 114);
    });

    it('does not mistake a slow connection for cheating', () => {
        let now = 1_000_000,
            clock = mock.method(Date, 'now', () => now);

        try {
            let { player } = create(1, 3),
                step = (time: number) => {
                    now += time;

                    // The timestamp is relative to the start of the process, so there's no latency.
                    player.handleMovementStep(
                        player.x + 1,
                        player.y,
                        player.x + 2,
                        player.y,
                        performance.now()
                    );
                };

            player.run(true);
            now += 5000;

            // The server stops the player after a few steps, the client continues to run for a while.
            for (let i = 0; i < 12; i++) step(176);

            assert.equal(player.running, false);
            player.handleMovementStarted(player.x, player.y, 176, '');
            assert.equal(player.cheatScore, 0);

            // Eventually the client must have received the packet.
            now += 5000;
            for (let i = 0; i < 5; i++) step(176);
            player.handleMovementStarted(player.x, player.y, 176, '');
            assert.ok(player.cheatScore >= 5);
        } finally {
            clock.mock.restore();
        }
    });
});
