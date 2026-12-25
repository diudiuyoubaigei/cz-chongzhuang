import '../src/game/world';

import LootBag from '../src/game/entity/objects/lootbag';
import Inventory from '../src/game/entity/character/player/containers/impl/inventory';
import Statistics from '../src/game/entity/character/player/statistics';
import Item from '../src/game/entity/objects/item';

import assert from 'node:assert/strict';
import { describe, it } from 'node:test';

import { Modules, Opcodes } from '@kaetram/common/network';

import type World from '../src/game/world';
import type Player from '../src/game/entity/character/player/player';
import type { LootBagPacket } from '@kaetram/common/network/impl';
import type { LootBagPacketData } from '@kaetram/common/network/impl/lootbag';

const drops = ['coppersword', 'apple', 'beryl'];

/**
 * Creates a loot bag that belongs to a player who has it open.
 * @param full How many slots of the inventory are taken by something else.
 */

function create(full = 0) {
    let taken: number[] = [],
        messages: string[] = [],
        closed = 0,
        world = {
            network: {
                sendToSurroundingRegions(_region: number, { opcode, data }: LootBagPacket) {
                    if (opcode === Opcodes.LootBag.Take)
                        taken.push((data as LootBagPacketData).index!);
                    if (opcode === Opcodes.LootBag.Close) closed++;
                }
            }
        },
        bag = new LootBag(
            world as unknown as World,
            5,
            5,
            'owner',
            drops.map((key) => new Item(key, -1, -1, false, 1))
        ),
        inventory = new Inventory(Modules.Constants.INVENTORY_SIZE),
        player = {
            username: 'owner',
            x: 5,
            y: 5,
            activeLootBag: bag.instance,
            inventory,
            statistics: new Statistics({} as Player),
            canTakeFrom: () => true,
            notify: (message: string) => messages.push(message)
        };

    for (let i = 0; i < full; i++) inventory.add(new Item('bead', -1, -1, false, 3));

    return {
        bag,
        inventory,
        taken,
        messages,
        player: player as unknown as Player,
        details: player,
        isClosed: () => closed > 0
    };
}

describe('taking everything from a loot bag', () => {
    it('gives all the items and closes it', () => {
        let { bag, player, inventory, messages, isClosed } = create();

        bag.takeAll(player);

        for (let key of drops) assert.ok(inventory.hasItem(key), key);

        assert.ok(isClosed());
        assert.deepEqual(messages, []);
        assert.deepEqual(player.statistics.drops, { coppersword: 1, apple: 1, beryl: 1 });
    });

    it('leaves what does not fit', () => {
        let { bag, player, inventory, taken, messages, isClosed } = create(23);

        bag.takeAll(player);

        assert.deepEqual(taken, [0, 1]);
        assert.ok(!inventory.hasItem('beryl'));
        assert.equal(messages.length, 1);
        assert.ok(!isClosed());

        // There's space again.
        inventory.remove(0, 3);
        bag.take(player, 2);

        assert.ok(inventory.hasItem('beryl'));
        assert.ok(isClosed());
    });

    it('is only for the owner who stands next to it', () => {
        let { bag, player, details, inventory, isClosed } = create();

        for (let changes of [
            { username: 'thief' },
            { x: 9 },
            { activeLootBag: 'other' },
            { canTakeFrom: () => false }
        ]) {
            let someone = { ...details, ...changes, notifySelfReliant: () => details.notify('') };

            bag.takeAll(someone as unknown as Player);
        }

        for (let key of drops) assert.ok(!inventory.hasItem(key), key);

        bag.takeAll(player);
        assert.ok(isClosed());
    });
});
