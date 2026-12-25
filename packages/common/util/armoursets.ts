import { Modules } from '@kaetram/common/network';

import type { Light } from '@kaetram/common/types/item';

export interface ArmourSet {
    name: string;
    pieces: string[];
    description: string;

    protection?: { archery?: number; magic?: number }; // How much less damage the player takes.
    thorns?: number; // The share of the damage that is reflected.
    saveArrow?: number; // The chance that an arrow isn't used up.
    immunity?: Modules.Effects;
    light?: Light;
}

/**
 * The bonuses are those of wiki.kaetram.com/mechanics/armour-sets. Some of the pieces (the boots
 * of the copper set for example) don't exist in the open source version, all of those that do
 * exist have to be worn.
 */

const sets: ArmourSet[] = [
    {
        name: '皮革',
        pieces: ['leatherhelmet', 'leatherchest', 'leatherleggings', 'leatherboots'],
        description: '受到的魔法伤害 -0.5%',
        protection: { magic: 0.005 }
    },
    {
        name: '铜',
        pieces: ['copperhelmet', 'copperchestplate', 'copperlegplates'],
        description: '受到的弓术伤害 -0.5%',
        protection: { archery: 0.005 }
    },
    {
        name: '青铜',
        pieces: ['bronzehelmet', 'bronzechestplate', 'bronzelegplates', 'bronzeboots'],
        description: '受到的弓术伤害 -1.5%',
        protection: { archery: 0.015 }
    },
    {
        name: '铁',
        pieces: ['ironhelmet', 'ironchestplate', 'ironlegplates', 'ironboots'],
        description: '受到的弓术伤害 -3%',
        protection: { archery: 0.03 }
    },
    {
        name: '武士',
        pieces: ['samuraihelmet', 'samuraichestplate', 'samurailegplates'],
        description: '射箭有 20% 的机会不消耗箭',
        saveArrow: 0.2
    },
    {
        name: '圣甲虫',
        pieces: ['scarabhelmet', 'scarabchest'],
        description: '挨打时可能反弹 20% 的伤害',
        thorns: 0.2
    },
    {
        name: '哨卫',
        pieces: ['sentinelhelm', 'sentinelchestplate', 'sentinellegplates', 'sentinelboots'],
        description: '不怕冰冻',
        immunity: Modules.Effects.Freezing
    },
    {
        name: '狱卒',
        pieces: [
            'hellkeeperhelm',
            'hellkeeperchestplate',
            'hellkeeperlegplates',
            'hellkeeperboots'
        ],
        description: '不怕恐惧',
        immunity: Modules.Effects.Terror
    },
    {
        name: '紫水晶',
        pieces: ['amethysthelm', 'amethystchestplate', 'amethystlegplates', 'amethystboots'],
        description: '在黑暗中发光',
        light: createLight('rgba(178, 102, 255, ALPHA)')
    },
    {
        name: '红宝石',
        pieces: ['rubyhelm', 'rubychestplate', 'rubylegplates', 'rubyboots'],
        description: '在黑暗中发光',
        light: createLight('rgba(255, 64, 64, ALPHA)')
    }
];

/**
 * As bright as the smallest lantern.
 */

function createLight(colour: string): Light {
    return {
        outer: {
            distance: 180,
            colour: colour.replace('ALPHA', '0.1'),
            flickerSpeed: 300,
            flickerIntensity: 8
        },
        inner: {
            distance: 100,
            colour: colour.replace('ALPHA', '0.2'),
            flickerSpeed: 400,
            flickerIntensity: 4
        }
    };
}

export default {
    sets,

    /**
     * @param keys The keys of the items that a player wears.
     * @returns The set that is complete, there's never more than one since they need the same slots.
     */

    get(keys: string[]): ArmourSet | undefined {
        return sets.find(({ pieces }) => pieces.every((piece) => keys.includes(piece)));
    },

    /**
     * Finds the set that the player has most of, so that they know what's missing.
     * @param keys The keys of the items that a player wears.
     * @returns The set and the number of pieces, or nothing with less than two of them.
     */

    getProgress(keys: string[]): { set: ArmourSet; count: number } | undefined {
        let [best] = sets
            .map((set) => ({
                set,
                count: set.pieces.filter((piece) => keys.includes(piece)).length
            }))
            .sort((a, b) => b.count - a.count);

        return best.count > 1 ? best : undefined;
    }
};
