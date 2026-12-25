/**
 * What a guild gets experience for. The values are those of the project wiki/mechanics/guilds.
 */

export type ContributionType = 'achievement' | 'quest' | 'skill' | 'boss';

export interface Contribution {
    type: ContributionType;
    username: string;
    experience: number;
}

/** What the members have contributed on a single day, it starts over at midnight UTC. */
export interface GuildDay {
    day: number;
    experience: number;
    members: { username: string; achievement: number; quest: number }[];
}

/** The part of a guild that changes when a member contributes something. */
export interface GuildProgress {
    experience: number;
    today?: GuildDay;
    bosses?: string[]; // Keys of the bosses that the guild has defeated.
}

const MAX_LEVEL = 120,
    MAX_EXPERIENCE = 2_000_000, // What the last level takes.
    DAILY_EXPERIENCE = 4000,
    DAY = 24 * 60 * 60 * 1000,
    rewards = { achievement: 40, quest: 50, skill: 60, boss: 150 },
    // How often a single member counts every day.
    limits = { achievement: 10, quest: 5 };

export default {
    MAX_LEVEL,
    MAX_EXPERIENCE,
    DAILY_EXPERIENCE,

    /** The levels of a skill that the guild gets experience for. */
    skillLevels: [50, 75, 99],

    /**
     * The wiki only tells how much the last level takes. The first levels are quick,
     * and every level takes a little more than the one before.
     * @param level The level that we want to reach.
     * @returns The total amount of experience that it takes.
     */

    getExperience(level: number): number {
        return Math.ceil(MAX_EXPERIENCE * ((level - 1) / (MAX_LEVEL - 1)) ** 2);
    },

    /**
     * @param experience The total amount of experience that a guild has.
     * @returns The level of the guild.
     */

    getLevel(experience: number): number {
        let level = 1;

        while (level < MAX_LEVEL && experience >= this.getExperience(level + 1)) level++;

        return level;
    },

    /**
     * Adds something that a member has achieved to the progress of their guild.
     * @param progress The progress of the guild, it isn't changed.
     * @param username The member who has achieved something.
     * @param type What the member has achieved.
     * @param key The boss that was defeated if it's about that.
     * @param now The current time in milliseconds.
     * @returns The new progress, or nothing if it doesn't count.
     */

    contribute(
        progress: GuildProgress,
        username: string,
        type: ContributionType,
        key = '',
        now = Date.now()
    ): GuildProgress | undefined {
        let day = Math.floor(now / DAY),
            today =
                progress.today?.day === day
                    ? structuredClone(progress.today)
                    : { day, experience: 0, members: [] },
            bosses = progress.bosses || [],
            reward = Math.min(rewards[type], DAILY_EXPERIENCE - today.experience);

        if (reward < 1) return;

        // Only the first time that anyone in the guild defeats it.
        if (type === 'boss') {
            if (bosses.includes(key)) return;

            bosses = [...bosses, key];
        }

        if (type === 'achievement' || type === 'quest') {
            let member = today.members.find((member) => member.username === username);

            if (!member) {
                member = { username, achievement: 0, quest: 0 };

                today.members.push(member);
            }

            if (member[type] >= limits[type]) return;

            member[type]++;
        }

        today.experience += reward;

        return {
            experience: Math.min(progress.experience + reward, MAX_EXPERIENCE),
            today,
            bosses
        };
    }
};
