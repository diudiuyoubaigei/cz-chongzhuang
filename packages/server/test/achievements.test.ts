import assert from 'node:assert/strict';
import { describe, it } from 'node:test';

// The entities depend on each other, loading the world first gets them in the right order.
import '../src/game/world';
import Achievements from '../src/game/entity/character/player/achievements';
import mobs from '../data/mobs.json';
import npcs from '../data/npcs.json';

import type NPC from '../src/game/entity/npc/npc';
import type Mob from '../src/game/entity/character/mob/mob';
import type Player from '../src/game/entity/character/player/player';
import type Achievement from '../src/game/entity/character/player/achievement/achievement';

describe('finding the achievement of an entity', () => {
    let entities = [
        ...Object.keys(mobs).map((key) => ({ key, isMob: () => true, isNPC: () => false })),
        ...Object.keys(npcs).map((key) => ({ key, isMob: () => false, isNPC: () => true }))
    ] as unknown as (Mob | NPC)[];

    // What we would get by going through all the achievements for every entity.
    function search(achievements: Achievements, entity: Mob | NPC): Achievement | undefined {
        let result: Achievement | undefined;

        achievements.forEachAchievement((achievement) => {
            if (achievement.isFinished()) return;
            if (entity.isNPC() && !achievement.hasNPC(entity)) return;
            if (entity.isMob() && (!achievement.hasMob(entity) || !achievement.isStarted())) return;

            result = achievement;
        });

        return result;
    }

    for (let [name, getStage] of Object.entries({
        'without any progress': () => 0,
        'with everything started': () => 1,
        'with everything finished': () => 9999,
        'with mixed progress': (index: number) => [0, 1, 9999][index % 3]
    }))
        it(`finds the same one as a search through all of them ${name}`, () => {
            let achievements = new Achievements({} as Player),
                index = 0,
                found = 0;

            achievements.forEachAchievement((achievement) =>
                achievement.setStage(getStage(index++), true)
            );

            for (let entity of entities) {
                let achievement = achievements.getAchievementFromEntity(entity);

                assert.equal(achievement, search(achievements, entity), entity.key);

                if (achievement) found++;
            }

            assert.equal(found > 0, name !== 'with everything finished');
        });
});
