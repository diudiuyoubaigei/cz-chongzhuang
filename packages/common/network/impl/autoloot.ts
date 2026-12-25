import Packet from '../packet';

import { Packets } from '@kaetram/common/network';

import type { Opcodes } from '@kaetram/common/network';
import type { AutoLootSettings } from '@kaetram/common/util/autoloot';

/**
 * What happened to an item since the player has logged in.
 */

export interface LootRecord {
    key: string;
    name: string;
    looted: number;
    left: number;
}

export interface AutoLootPacketData {
    settings: AutoLootSettings;
    history: LootRecord[];
}

export type AutoLootPacketCallback = (opcode: Opcodes.AutoLoot, info: AutoLootPacketData) => void;

export default class AutoLootPacket extends Packet {
    public constructor(opcode: Opcodes.AutoLoot, data: AutoLootPacketData) {
        super(Packets.AutoLoot, opcode, data);
    }
}
