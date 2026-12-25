import Packet from '../packet';

import { Packets } from '@cz/common/network';

import type { HitData } from '@cz/common/types/info';
import type { Opcodes } from '@cz/common/network';

export interface CombatPacketData {
    instance: string; // The entity the combat packet revolves around.
    target: string; // Instance of the targeted entity.
    hit: HitData;
}

export type CombatPacketCallback = (opcode: Opcodes.Combat, info: CombatPacketData) => void;

export default class CombatPacket extends Packet {
    public constructor(opcode: Opcodes.Combat, data: CombatPacketData) {
        super(Packets.Combat, opcode, data);
    }
}
