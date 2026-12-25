import Packet from '../packet';

import { Packets } from '@kaetram/common/network';

export interface LampPacketData {
    experience: number; // What the lamp is worth for every level of the skill that the player picks.
}

export type LampPacketCallback = (info: LampPacketData) => void;

export default class LampPacket extends Packet {
    public constructor(data: LampPacketData) {
        super(Packets.Lamp, undefined, data);
    }
}
