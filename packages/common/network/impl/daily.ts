import Packet from '../packet';

import { Packets } from '@kaetram/common/network';

import type { Opcodes } from '@kaetram/common/network';

export interface DailyReward {
    key: string;
    name: string;
    count: [number, number]; // The least and the most that can be received.
    chance: number; // Percentage.
}

export interface DailyPacketData {
    tier: string;
    mob: string;
    level: number;
    count: number;
    progress: number;
    notify: boolean;
    rewards: DailyReward[];

    // What the player got for the previous task, only present after claiming it.
    received?: { name: string; count: number }[];
}

export type DailyPacketCallback = (opcode: Opcodes.Daily, info: DailyPacketData) => void;

export default class DailyPacket extends Packet {
    public constructor(opcode: Opcodes.Daily, data: DailyPacketData) {
        super(Packets.Daily, opcode, data);
    }
}
