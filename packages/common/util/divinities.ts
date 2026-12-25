import { Modules } from '../network';

export type DivinityStat = 'accuracy' | 'strength' | 'defense' | 'archery' | 'magic';
export type DivinityProtection = 'melee' | 'archery' | 'magic';

export interface DivinityInfo {
    name: string;
    description: string;
    icon: Modules.Skills; // The picture of a skill that represents it.
    level: number; // Divinity level that's required.
    drain: number; // Points that it takes every three seconds.

    modifiers?: { [stat in DivinityStat]?: number };
    protection?: DivinityProtection;
    regeneration?: number; // Multiplier for the hit points that the player receives outside of combat.
}

/**
 * Abilities that players switch on and off, only one of them can be active at a time. The levels,
 * costs, and effects are those of the project wiki/skills/divinity. Death's grace isn't
 * included since players don't lose their equipment upon dying.
 */

export const Divinities: { [key: string]: DivinityInfo } = {
    accuracy: {
        name: '精准祝佑',
        description: '近战精准 +10%',
        icon: Modules.Skills.Accuracy,
        level: 1,
        drain: 1,
        modifiers: { accuracy: 1.1 }
    },
    strength: {
        name: '力量祝佑',
        description: '近战伤害 +10%',
        icon: Modules.Skills.Strength,
        level: 5,
        drain: 2,
        modifiers: { strength: 1.1 }
    },
    defense: {
        name: '防御祝佑',
        description: '防御 +10%',
        icon: Modules.Skills.Defense,
        level: 5,
        drain: 2,
        modifiers: { defense: 1.1 }
    },
    archery: {
        name: '弓术祝佑',
        description: '弓箭的精准和伤害 +10%',
        icon: Modules.Skills.Archery,
        level: 10,
        drain: 3,
        modifiers: { archery: 1.1 }
    },
    magic: {
        name: '魔法祝佑',
        description: '魔法的精准和伤害 +10%',
        icon: Modules.Skills.Magic,
        level: 12,
        drain: 3,
        modifiers: { magic: 1.1 }
    },
    superaccuracy: {
        name: '超级精准',
        description: '近战精准 +20%',
        icon: Modules.Skills.Accuracy,
        level: 20,
        drain: 4,
        modifiers: { accuracy: 1.2 }
    },
    superstrength: {
        name: '超级力量',
        description: '近战伤害 +20%',
        icon: Modules.Skills.Strength,
        level: 25,
        drain: 5,
        modifiers: { strength: 1.2 }
    },
    superdefense: {
        name: '超级防御',
        description: '防御 +20%',
        icon: Modules.Skills.Defense,
        level: 25,
        drain: 5,
        modifiers: { defense: 1.2 }
    },
    superarchery: {
        name: '超级弓术',
        description: '弓箭的精准和伤害 +20%',
        icon: Modules.Skills.Archery,
        level: 30,
        drain: 6,
        modifiers: { archery: 1.2 }
    },
    supermagic: {
        name: '超级魔法',
        description: '魔法的精准和伤害 +20%',
        icon: Modules.Skills.Magic,
        level: 32,
        drain: 6,
        modifiers: { magic: 1.2 }
    },
    protectmelee: {
        name: '近战庇护',
        description: '受到的近战伤害：普通怪 -90%，Boss -80%，玩家 -50%',
        icon: Modules.Skills.Defense,
        level: 43,
        drain: 14,
        protection: 'melee'
    },
    protectarchery: {
        name: '弓箭庇护',
        description: '受到的弓箭伤害：普通怪 -90%，Boss -80%，玩家 -50%',
        icon: Modules.Skills.Archery,
        level: 45,
        drain: 14,
        protection: 'archery'
    },
    protectmagic: {
        name: '魔法庇护',
        description: '受到的魔法伤害：普通怪 -90%，Boss -80%，玩家 -50%',
        icon: Modules.Skills.Magic,
        level: 47,
        drain: 14,
        protection: 'magic'
    },
    regeneration: {
        name: '快速回复',
        description: '脱战后回血速度变成 2 倍',
        icon: Modules.Skills.Health,
        level: 50,
        drain: 8,
        regeneration: 2
    },
    superregeneration: {
        name: '超级回复',
        description: '脱战后回血速度变成 3 倍',
        icon: Modules.Skills.Health,
        level: 57,
        drain: 12,
        regeneration: 3
    },
    warrior: {
        name: '战士祝福',
        description: '近战的精准、伤害和防御 +30%',
        icon: Modules.Skills.Strength,
        level: 64,
        drain: 20,
        modifiers: { accuracy: 1.3, strength: 1.3, defense: 1.3 }
    },
    ranger: {
        name: '游侠祝福',
        description: '弓箭的精准、伤害和防御 +30%',
        icon: Modules.Skills.Archery,
        level: 70,
        drain: 20,
        modifiers: { archery: 1.3, defense: 1.3 }
    },
    sorcerer: {
        name: '术士祝福',
        description: '魔法的精准、伤害和防御 +30%',
        icon: Modules.Skills.Magic,
        level: 76,
        drain: 20,
        modifiers: { magic: 1.3, defense: 1.3 }
    }
};
