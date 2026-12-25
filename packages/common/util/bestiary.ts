/**
 * What the collection log keeps about a player and a monster. The amount of
 * kills isn't part of it since the statistics have always kept track of those.
 */

export interface BestiaryRecord {
    deaths: number;
    dealt: number; // Damage that the player has dealt to the monster.
    taken: number; // Damage that the player has taken from the monster.
    fastest: number; // Milliseconds from the first hit to the kill, 0 if there's none yet.
    streak: number; // Kills since the last time the player died to the monster.
    bestStreak: number;
    styles: CombatStyle[]; // Ways of fighting that the player has hit the monster with.
    drops: { [key: string]: number };
}

export type CombatStyle = 'melee' | 'archery' | 'magic';

export interface ResearchTask {
    type: 'kills' | 'styles' | 'taken' | 'drops' | 'streak' | 'swift';
    progress: number;
    target: number;
    done: boolean;
}

export interface Difficulty {
    name: string;
    kills: number;
    damage: number;
    swift: number; // Milliseconds
}

/** Each of the stages reveals more about a monster. */
export enum BestiaryStage {
    Seen,
    Stats,
    Drops,
    Rates
}

/**
 * Not all of them are marked as bosses in the data of the monsters, since that changes the way
 * that they fight and what their name looks like.
 */

export const bosses = [
    'skeletonking',
    'ogrelord',
    'queenant',
    'piratecaptain',
    'santa',
    'forestdragon',
    'miniemperor',
    'hellhound'
];

/**
 * The targets are those of the project wiki/mechanics/collection-log. The monsters of the open
 * source version don't have a difficulty, which is why it depends on their level.
 */

const difficulties: (Difficulty & { level: number })[] = [
    { name: '入门', level: 25, kills: 25, damage: 100, swift: 15_000 },
    { name: '中级', level: 50, kills: 50, damage: 250, swift: 30_000 },
    { name: '高级', level: 90, kills: 100, damage: 500, swift: 60_000 },
    { name: '精英', level: 150, kills: 150, damage: 1000, swift: 120_000 },
    { name: '大师', level: Number.POSITIVE_INFINITY, kills: 200, damage: 2000, swift: 240_000 }
];

export default {
    /**
     * @param level The level of the monster.
     * @param boss Whether it's a boss or a miniboss, these don't have to be killed as often.
     * @returns The targets for researching the monster.
     */

    getDifficulty(level: number, boss = false): Difficulty {
        let { name, kills, damage, swift } = difficulties.find(
            (difficulty) => level < difficulty.level
        )!;

        return { name, kills: boss ? 3 : kills, damage, swift };
    },

    /**
     * Lists what there is to do in order to reach every stage after the first.
     * @param record What the player has done so far.
     * @param kills How often the player has killed the monster.
     * @param difficulty The targets for researching the monster.
     * @param drops Keys of the items that only this monster drops.
     * @returns The tasks for each of the stages, starting with the second.
     */

    getTasks(
        record: BestiaryRecord,
        kills: number,
        difficulty: Difficulty,
        drops: string[]
    ): ResearchTask[][] {
        let found = drops.filter((key) => key in record.drops).length,
            create = (
                type: ResearchTask['type'],
                progress: number,
                target: number
            ): ResearchTask => ({ type, progress, target, done: progress >= target }),
            killTask = (share: number) =>
                create('kills', kills, Math.ceil(difficulty.kills * share)),
            streak = Math.min(Math.max(Math.ceil(difficulty.kills * 0.2), 2), 20),
            stages = [
                [killTask(0.2), create('styles', record.styles.length, 2)],
                [killTask(0.5), create('taken', record.taken, difficulty.damage)],
                [
                    killTask(1),
                    create('streak', record.bestStreak, streak),
                    {
                        type: 'swift' as const,
                        progress: record.fastest,
                        target: difficulty.swift,
                        done: record.fastest > 0 && record.fastest <= difficulty.swift
                    }
                ]
            ];

        // Monsters that have nothing of their own to drop don't ask for it.
        if (drops.length > 0) {
            stages[1].push(create('drops', found, 1));
            stages[2].push(create('drops', found, Math.min(Math.ceil(drops.length / 2), 3)));
        }

        return stages;
    },

    /**
     * One of the tasks of each stage may be left out, but at least one has to be done.
     * @param tasks The tasks for each of the stages.
     * @returns The last stage that the player has reached.
     */

    getStage(tasks: ResearchTask[][]): BestiaryStage {
        let stage = tasks.findIndex(
            (tasks) => tasks.filter(({ done }) => done).length < Math.max(tasks.length - 1, 1)
        );

        return stage === -1 ? BestiaryStage.Rates : stage;
    }
};
