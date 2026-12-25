import Packet from '../packet';

import { Packets } from '@cz/common/network';

import type { Opcodes } from '@cz/common/network';

export type CameraPacketCallback = (opcode: Opcodes.Camera) => void;

export default class CameraPacket extends Packet {
    public constructor(opcode: Opcodes.Camera) {
        super(Packets.Camera, opcode);
    }
}
