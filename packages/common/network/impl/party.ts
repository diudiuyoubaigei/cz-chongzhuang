import Packet from '../packet';

import { Packets } from '@kaetram/common/network';

import type { Modules, Opcodes } from '@kaetram/common/network';

export interface PartyMember {
    username: string;
    level: number;
    ready?: boolean; // Only present during a ready check once the member has responded.
}

export interface PartyPacketData {
    username?: string; // Who sent the invite or the chat message.
    message?: string;
    duration?: number; // How long there is to respond to an invite or ready check.

    // An update contains the entire party, no members signifies that the player isn't in one.
    members?: PartyMember[];
    leader?: string;
    sharedExperience?: boolean;
    lootMode?: Modules.LootMode;
}

export type PartyPacketCallback = (opcode: Opcodes.Party, info: PartyPacketData) => void;

export default class PartyPacket extends Packet {
    public constructor(opcode: Opcodes.Party, data?: PartyPacketData) {
        super(Packets.Party, opcode, data);
    }
}
