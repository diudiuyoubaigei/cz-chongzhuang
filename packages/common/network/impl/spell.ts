import Packet from '../packet';

import { Packets } from '@kaetram/common/network';

export interface SpellPacketData {
    key: string; // The spell that the player's attacks use, empty if there is none.
}

export type SpellPacketCallback = (info: SpellPacketData) => void;

export default class SpellPacket extends Packet {
    public constructor(data: SpellPacketData) {
        super(Packets.Spell, undefined, data);
    }
}
