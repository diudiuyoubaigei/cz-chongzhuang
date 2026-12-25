import Packet from '../packet';

import { Packets } from '@cz/common/network';

import type { EntityDisplayInfo } from '@cz/common/types/entity';

export type UpdatePacketCallback = (info: EntityDisplayInfo[]) => void;

export default class UpdatePacket extends Packet {
    public constructor(data?: EntityDisplayInfo[]) {
        super(Packets.Update, undefined, data);
    }
}
