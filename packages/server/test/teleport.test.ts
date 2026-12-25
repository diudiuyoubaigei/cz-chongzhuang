import assert from 'node:assert/strict';
import { beforeEach, describe, it } from 'node:test';

// The entities depend on each other, loading the world first gets them in the right order.
import '../src/game/world';
import Player from '../src/game/entity/character/player/player';

/**
 * A client only finds out that it has been teleported after a while, the movement that it sends until
 * then belongs to the old location. This is about what happens to the player during that time.
 */

describe('movement around a teleport', () => {
    let player: Player, teleports: number[][], kicked: boolean;

    beforeEach(() => {
        teleports = [];
        kicked = false;

        // Only what the movement depends on, the rest of the world isn't necessary.
        player = Object.assign(Object.create(Player.prototype), {
            username: 'tester',
            x: 100,
            y: 100,
            oldX: 100,
            oldY: 100,
            cheatScore: 0,
            lastTeleport: 0,
            lastStep: 0,
            combat: { started: false, stop() {} },
            skills: { stop() {} },
            statistics: { steps: 0 },
            map: { isDoor: () => false, isColliding: () => false },
            world: { cleanCombat() {} },
            isStunned: () => false,
            inCombat: () => false,
            getMovementSpeed: () => 220,
            verifyMovement: () => false,
            resetTalk() {},
            setOrientation() {},
            entities: { get() {} },
            send() {},
            sendToRegions: (packet: { data: { x: number; y: number } }) =>
                teleports.push([packet.data.x, packet.data.y]),
            setPosition(x: number, y: number) {
                player.x = x;
                player.y = y;
            },
            cheatScoreCallback: () => (kicked ||= player.cheatScore > 15)
        });
    });

    function walk(x: number, y: number): void {
        player.handleMovementRequest(x, y, '');
        player.handleMovementStarted(x, y, 220, '');
        player.handleMovementStep(x, y, x + 1, y);
        player.handleMovementStep(x + 1, y, x + 1, y);
        player.handleMovementStop(x + 1, y, '', 0);
    }

    it('stays at the new location when the client is still walking at the old one', () => {
        player.teleport(300, 300);
        walk(100, 100);

        assert.deepEqual([player.x, player.y], [300, 300]);
        assert.equal(player.cheatScore, 0);
    });

    it('can walk at the new location afterwards', () => {
        player.teleport(300, 300);
        walk(100, 100);
        walk(300, 300);

        assert.deepEqual([player.x, player.y], [301, 300]);
        assert.equal(player.cheatScore, 0);
    });

    it('sends the teleport again when the client never got it', (context) => {
        let now = Date.now();

        context.mock.method(Date, 'now', () => now);

        player.teleport(300, 300);
        now += 6000;
        walk(100, 100);

        assert.deepEqual(teleports, [
            [300, 300],
            [300, 300]
        ]);
    });

    it('brings back a client that moved elsewhere by itself and counts it as cheating', () => {
        player.handleMovementRequest(120, 100, '');

        assert.deepEqual([player.x, player.y], [100, 100]);
        assert.deepEqual(teleports, [[100, 100]]);
        assert.equal(player.cheatScore, 1);
    });

    it('lets that player walk again and kicks when it keeps happening', () => {
        for (let i = 0; i < 16; i++) {
            player.handleMovementRequest(120, 100, '');
            walk(player.x, player.y);
        }

        assert.equal(player.x, 116);
        assert.equal(kicked, true);
    });
});
