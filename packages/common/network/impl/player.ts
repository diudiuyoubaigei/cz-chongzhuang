import Packet from '../packet';

import { Packets } from '@cz/common/network';

import type { Opcodes, Modules } from '@cz/common/network';
import type { EntityData } from '@cz/common/types/entity';
import type { EquipmentData } from '@cz/common/network/impl/equipment';

export interface PlayerPacketData {
    username: string;
    serverId?: number;
    guild?: string;
}

export interface PlayerData extends EntityData {
    rank: Modules.Ranks;
    pvp: boolean;
    orientation: number;

    experience?: number;
    nextExperience?: number;
    prevExperience?: number;

    mana?: number;
    maxMana?: number;

    stamina?: number;
    maxStamina?: number;

    mode?: number; // Combination of `Modules.GameModes`, left out for regular players.

    equipments: EquipmentData[];
}

export default class PlayerPacket extends Packet {
    public constructor(opcode: Opcodes.Player, data?: PlayerPacketData) {
        super(Packets.Player, opcode, data);
    }
}
