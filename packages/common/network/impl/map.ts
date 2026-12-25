import Packet from '../packet';

import { Packets } from '@cz/common/network';
import Utils from '@cz/common/util/utils';

export type MapPacketCallback = (data: string) => void;

export default class MapPacket extends Packet {
    public constructor(data: unknown) {
        super(Packets.Map, undefined, Utils.compress(JSON.stringify(data)));
    }
}
