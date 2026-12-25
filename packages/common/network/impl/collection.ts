import Packet from '../packet';

import { Packets } from '@kaetram/common/network';

import type { Opcodes } from '@kaetram/common/network';
import type { Stats } from '@kaetram/common/types/item';
import type { BestiaryRecord, BestiaryStage, ResearchTask } from '@kaetram/common/util/bestiary';

export interface CollectionMonster {
    key: string;
    name: string; // Empty if the player hasn't come across it.
    kills: number;
    stage: BestiaryStage;
    complete: boolean; // Whether the player has had all of the monster's own drops.
}

export interface CollectionItem {
    key: string;
    name: string;
    time: number; // When the player got the item for the first time, in seconds.
}

export interface CollectionDrop {
    key: string;
    name: string;
    count: number; // How many the player has had from the monster.
    chance?: number; // In percent, only once the player has reached the last stage.
}

export interface CollectionEntry extends CollectionMonster {
    description: string;
    difficulty: string;
    record: BestiaryRecord;
    weakest: keyof Stats;
    strongest: keyof Stats;
    tasks: ResearchTask[]; // What's left to do for the next stage.

    // Only present once the player has reached the stage for it.
    level?: number;
    hitPoints?: number;
    defenseStats?: Stats;
    attackRange?: number;
    aggressive?: boolean;
    effects?: string[];
    drops?: CollectionDrop[];
    tables?: string[];

    others: CollectionDrop[]; // What else the player has had from the monster.
}

export interface CollectionStatistics {
    mobKills: number;
    pvpKills: number;
    pvpDeaths: number;
    steps: number;
    examined: number;
    logins: number;
    timePlayed: number; // Milliseconds
    resources: { [skill: string]: number };
}

export interface CollectionPacketData {
    monsters?: CollectionMonster[];
    items?: CollectionItem[];
    itemCount?: number; // How many items there are in the game.
    statistics?: CollectionStatistics;
    entry?: CollectionEntry;
}

export type CollectionPacketCallback = (
    opcode: Opcodes.Collection,
    info: CollectionPacketData
) => void;

export default class CollectionPacket extends Packet {
    public constructor(opcode: Opcodes.Collection, data: CollectionPacketData) {
        super(Packets.Collection, opcode, data);
    }
}
