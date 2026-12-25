import '../src/game/world';
import assert from 'node:assert/strict';
import { describe, it } from 'node:test';
import { setTimeout } from 'node:timers/promises';

import Guilds from '../src/controllers/guilds';
import Skills from '../src/game/entity/character/player/skills';
import Quests from '../src/game/entity/character/player/quests';
import Achievements from '../src/game/entity/character/player/achievements';
import Formulas from '../src/info/formulas';
import Loader from '../src/info/loader';
import mobs from '../data/mobs.json';

import GuildUtil from '@kaetram/common/util/guild';
import { bosses } from '@kaetram/common/util/bestiary';
import { Modules, Opcodes } from '@kaetram/common/network';

import type World from '../src/game/world';
import type Player from '../src/game/entity/character/player/player';
import type { GuildData, GuildPacketData } from '@kaetram/common/network/impl/guild';
import type { GuildProgress } from '@kaetram/common/util/guild';

const NOON = Date.UTC(2026, 11, 25, 12),
    HOUR = 60 * 60 * 1000;

describe('the level of a guild', () => {
    it('goes from 1 to 120 and takes two million', () => {
        assert.equal(GuildUtil.getLevel(0), 1);
        assert.equal(GuildUtil.getLevel(1_999_999), 119);
        assert.equal(GuildUtil.getLevel(2_000_000), 120);
        assert.equal(GuildUtil.getLevel(9_000_000), 120);

        for (let level = 2; level <= 120; level++) {
            let experience = GuildUtil.getExperience(level);

            assert.equal(GuildUtil.getLevel(experience), level);
            assert.equal(GuildUtil.getLevel(experience - 1), level - 1);

            // Every level takes longer than the last one.
            assert.ok(
                experience - GuildUtil.getExperience(level - 1) >
                    GuildUtil.getExperience(level - 1) - GuildUtil.getExperience(level - 2) ||
                    level === 2,
                `level ${level}`
            );
        }
    });
});

describe('what the members contribute', () => {
    let start: GuildProgress = { experience: 0 };

    it('is worth what the wiki says', () => {
        for (let [type, experience] of [
            ['achievement', 40],
            ['quest', 50],
            ['skill', 60],
            ['boss', 150]
        ] as const)
            assert.equal(
                GuildUtil.contribute(start, 'a', type, 'queenant')!.experience,
                experience
            );

        assert.deepEqual(start, { experience: 0 });
    });

    it('is limited for every member until the next day', () => {
        let progress = start,
            count = (username: string, type: 'achievement' | 'quest', now = NOON) => {
                let counted = 0;

                for (let i = 0; i < 20; i++) {
                    let next = GuildUtil.contribute(progress, username, type, '', now);

                    if (!next) continue;

                    progress = next;
                    counted++;
                }

                return counted;
            };

        assert.equal(count('a', 'achievement'), 10);
        assert.equal(count('a', 'quest'), 5);
        assert.equal(count('b', 'quest'), 5);
        assert.equal(progress.experience, 10 * 40 + 10 * 50);

        // The day is over at midnight UTC, no matter where the players are.
        assert.equal(count('a', 'quest', NOON + 11 * HOUR), 0);
        assert.equal(count('a', 'quest', NOON + 12 * HOUR), 5);
    });

    it('stops at 4000 a day for all of them together', () => {
        let progress = start;

        for (let i = 0; i < 100; i++)
            progress = GuildUtil.contribute(progress, `player${i}`, 'skill', '', NOON) || progress;

        assert.equal(progress.experience, 4000);

        // It still counts on another day.
        assert.equal(GuildUtil.contribute(progress, 'a', 'boss', 'queenant', NOON), undefined);

        progress = GuildUtil.contribute(progress, 'a', 'boss', 'queenant', NOON + 24 * HOUR)!;
        assert.equal(progress.experience, 4150);
    });

    it('counts each boss only for the first member that defeats it', () => {
        let progress = GuildUtil.contribute(start, 'a', 'boss', 'queenant')!;

        assert.equal(GuildUtil.contribute(progress, 'b', 'boss', 'queenant'), undefined);

        progress = GuildUtil.contribute(progress, 'b', 'boss', 'ogrelord')!;

        assert.deepEqual(progress.bosses, ['queenant', 'ogrelord']);
        assert.equal(progress.experience, 300);
    });

    it('never goes over the last level', () => {
        assert.equal(
            GuildUtil.contribute({ experience: 1_999_990 }, 'a', 'quest')!.experience,
            2_000_000
        );
    });

    it('knows bosses that exist', () => {
        for (let key of bosses) assert.ok(key in mobs, key);
    });
});

/**
 * The database takes its time, which is what makes simultaneous changes dangerous.
 */

function create() {
    let stored = {
            identifier: 'guild',
            name: 'Guild',
            experience: 100,
            members: [{ username: 'a' }, { username: 'b' }]
        } as GuildData,
        packets: [string, GuildPacketData][] = [],
        contributed: string[] = [],
        world = {
            database: {
                loader: {
                    loadGuild: async (identifier: string) => {
                        let found = identifier === 'guild' && structuredClone(stored);

                        await setTimeout(5);

                        return found || undefined;
                    }
                },
                creator: {
                    saveGuildProgress: async (_identifier: string, progress: GuildProgress) => {
                        await setTimeout(5);
                        Object.assign(stored, progress);
                    }
                }
            },
            client: { relay: () => {} },
            getPlayerByName: (username: string) => ({
                send: ({ opcode, data }: { opcode: number; data: GuildPacketData }) =>
                    opcode === Opcodes.Guild.Experience && packets.push([username, data])
            })
        } as unknown as World,
        guilds = new Guilds(world),
        player = (username: string, guild = 'guild') =>
            ({
                username,
                guild,
                world: { guilds },
                popup: () => {},
                send: () => {},
                sync: () => {},
                save: () => {},
                updateRegion: () => {},
                updateEntities: () => {}
            }) as unknown as Player;

    return { stored, packets, guilds, player, contributed };
}

describe('guilds in the world', () => {
    it('add up what happens at the same time and tell everybody', async () => {
        let { stored, packets, guilds, player } = create();

        await Promise.all([
            guilds.contribute(player('a'), 'quest'),
            guilds.contribute(player('a'), 'achievement'),
            guilds.contribute(player('b'), 'boss', 'queenant')
        ]);

        assert.equal(stored.experience, 100 + 50 + 40 + 150);
        assert.equal(packets.length, 6);
        assert.deepEqual(packets[1], [
            'b',
            {
                experience: 150,
                contribution: { type: 'quest', username: 'a', experience: 50 }
            }
        ]);
    });

    it('ignore players that are not in them', async () => {
        let { stored, guilds, player } = create();

        await guilds.contribute(player('a', ''), 'quest');
        await guilds.contribute(player('a', 'disbanded'), 'quest');
        await guilds.contribute(player('stranger'), 'quest');

        assert.equal(stored.experience, 100);
    });

    it('go on after the database had a problem', async () => {
        let { stored, guilds, player } = create(),
            { loader } = Reflect.get(guilds, 'database'),
            { loadGuild } = loader;

        loader.loadGuild = () => Promise.reject(new Error('expected by the test'));
        await guilds.contribute(player('a'), 'quest');

        loader.loadGuild = loadGuild;
        await guilds.contribute(player('a'), 'quest');

        assert.equal(stored.experience, 150);
    });

    it('get something for the levels 50, 75, and 99 of a skill', () => {
        // Fills in the experience that the levels take.
        new Loader();

        let { player } = create(),
            contributed: string[] = [],
            member = player('a');

        member.world.guilds.contribute = async (_player, type) => void contributed.push(type);
        member.quests = { isTutorialFinished: () => true } as Player['quests'];

        let skills = new Skills(member),
            train = (skill: Modules.Skills, level: number) => {
                contributed.length = 0;

                skills
                    .get(skill)
                    .addExperience(Formulas.LevelExp[level - 1] - skills.get(skill).experience);

                assert.equal(skills.get(skill).level, level);

                return contributed.length;
            };

        skills.sync = () => {};

        // The levels that a player logs in with aren't new.
        skills.load([{ type: Modules.Skills.Fishing, experience: 1_000_000 }]);
        assert.deepEqual(contributed, []);

        assert.equal(train(Modules.Skills.Mining, 49), 0);
        assert.equal(train(Modules.Skills.Mining, 50), 1);
        assert.equal(train(Modules.Skills.Mining, 74), 0);

        // A lamp can skip a few levels.
        assert.equal(train(Modules.Skills.Mining, 100), 2);
        assert.equal(train(Modules.Skills.Loitering, 100), 0);
    });

    it('get something for quests and achievements, but not for loading them', () => {
        let { player } = create(),
            contributed: string[] = [],
            member = player('a');

        member.world.guilds.contribute = async (_player, type) => void contributed.push(type);
        member.skills = { stop: () => {}, get: () => {} } as unknown as Player['skills'];
        member.abilities = { add: () => {} } as unknown as Player['abilities'];
        member.inventory = { add: () => 1 } as unknown as Player['inventory'];

        let quests = new Quests(member),
            achievements = new Achievements(member),
            [, first, second] = Object.keys(Reflect.get(quests, 'quests')),
            [one, two] = Object.keys(Reflect.get(achievements, 'achievements'));

        quests.load([{ key: first, stage: 9999, subStage: 0, completedSubStages: [] }]);
        achievements.load([{ key: one, stage: 9999 }]);
        assert.deepEqual(contributed, []);

        quests.get(second).setStage(9999, 0, true, true);
        assert.deepEqual(contributed, ['quest']);

        achievements.get(one).finish();
        achievements.get(two).finish();
        achievements.get(two).finish();
        assert.deepEqual(contributed, ['quest', 'achievement']);
    });
});
