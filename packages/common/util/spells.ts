export type SpellElement = 'air' | 'earth' | 'water' | 'fire';

export interface SpellInfo {
    name: string;
    element: SpellElement;
    level: number; // Magic level that's required.
    mana: number; // Comes on top of what the weapon takes.
    damage: number; // Added to the most damage that the weapon is able to do.
    cooldown: number; // Milliseconds between two attacks, replaces the speed of the weapon.
}

/**
 * Spells that players add to the attacks of their magic weapon. The numbers are those of
 * the project wiki/skills/magic. Walking Wallet isn't included, it's paid for with scrolls
 * that the game doesn't have. The keys are also the names of the projectiles.
 */

export const Spells: { [key: string]: SpellInfo } = {
    breeze: { name: '微风', element: 'air', level: 1, mana: 3, damage: 5, cooldown: 800 },
    pebbleshot: { name: '碎石弹', element: 'earth', level: 7, mana: 5, damage: 9, cooldown: 800 },
    dripbolt: { name: '水滴弹', element: 'water', level: 13, mana: 7, damage: 14, cooldown: 800 },
    heatwave: { name: '热浪', element: 'fire', level: 19, mana: 9, damage: 19, cooldown: 800 },
    gust: { name: '疾风', element: 'air', level: 25, mana: 14, damage: 28, cooldown: 1000 },
    earthfracture: {
        name: '地裂',
        element: 'earth',
        level: 31,
        mana: 17,
        damage: 34,
        cooldown: 1000
    },
    waterslice: {
        name: '水刃斩',
        element: 'water',
        level: 37,
        mana: 20,
        damage: 40,
        cooldown: 1000
    },
    combustion: { name: '燃爆', element: 'fire', level: 43, mana: 23, damage: 46, cooldown: 1000 },
    windblade: { name: '风刃', element: 'air', level: 49, mana: 30, damage: 56, cooldown: 1100 },
    boulderstrike: {
        name: '巨石冲击',
        element: 'earth',
        level: 55,
        mana: 34,
        damage: 62,
        cooldown: 1100
    },
    whirlpool: { name: '漩涡', element: 'water', level: 61, mana: 38, damage: 68, cooldown: 1100 },
    brandedburn: {
        name: '烙印之火',
        element: 'fire',
        level: 67,
        mana: 42,
        damage: 74,
        cooldown: 1100
    },
    gallopinggale: {
        name: '奔腾狂风',
        element: 'air',
        level: 73,
        mana: 50,
        damage: 84,
        cooldown: 1200
    },
    meteorrush: {
        name: '陨石坠',
        element: 'earth',
        level: 79,
        mana: 55,
        damage: 90,
        cooldown: 1200
    },
    risingwave: { name: '巨浪', element: 'water', level: 85, mana: 60, damage: 96, cooldown: 1200 },
    burningblaze: {
        name: '烈焰焚天',
        element: 'fire',
        level: 91,
        mana: 65,
        damage: 102,
        cooldown: 1200
    }
};
