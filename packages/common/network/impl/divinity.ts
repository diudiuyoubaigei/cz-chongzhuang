import Packet from '../packet';

import { Packets } from '@kaetram/common/network';

import type { Opcodes } from '@kaetram/common/network';

/**
 * An item in the inventory that can be offered at an altar.
 */

export interface DivinityOffering {
    index: number;
    key: string;
    name: string;
    count: number;
    experience: number; // What the entire stack is worth.
}

export interface DivinityPacketData {
    points?: number;
    maxPoints?: number;
    active?: string; // Key of the ability that's switched on, empty if there is none.
    offerings?: DivinityOffering[]; // Contents of the altar menu.
}

export type DivinityPacketCallback = (opcode: Opcodes.Divinity, info: DivinityPacketData) => void;

export default class DivinityPacket extends Packet {
    public constructor(opcode: Opcodes.Divinity, data: DivinityPacketData) {
        super(Packets.Divinity, opcode, data);
    }
}
