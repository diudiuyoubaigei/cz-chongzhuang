import Packet from '../packet';

import { Packets } from '@kaetram/common/network';

/**
 * Tells players about their own game mode. The client asks the player
 * to choose one if it receives `Modules.Constants.MODE_UNDECIDED`.
 */

export interface ModePacketData {
    mode: number; // Combination of `Modules.GameModes`.
}

export type ModePacketCallback = (data: ModePacketData) => void;

export default class ModePacket extends Packet {
    public constructor(data: ModePacketData) {
        super(Packets.Mode, undefined, data);
    }
}
