import type { BestiaryRecord } from '../util/bestiary';

export interface CollectionData {
    records: { [mob: string]: BestiaryRecord };
    items: { [key: string]: number }; // When the player got the item for the first time, in seconds.
}

export interface StatisticsData {
    pvpKills: number;
    pvpDeaths: number;
    mobKills: { [key: string]: number };
    mobExamines: string[];
    resources: { [key: string]: number };
    drops: { [key: string]: number };
    steps?: number;
    collection?: CollectionData;

    creationTime: number;
    totalTimePlayed: number;
    averageTimePlayed: number;
    lastLogin: number;
    loginCount: number;

    cheater: boolean;
}
