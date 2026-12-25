import Packet from '../packet';

import { Packets } from '@cz/common/network';

import type { Modules } from '@cz/common/network';

export type ResourcePacketData = {
    instance: string;
    state: Modules.ResourceState;
};

export type ResourcePacketCallback = (data: ResourcePacketData) => void;

export default class ResourcePacket extends Packet {
    public constructor(data: ResourcePacketData) {
        super(Packets.Resource, undefined, data);
    }
}
