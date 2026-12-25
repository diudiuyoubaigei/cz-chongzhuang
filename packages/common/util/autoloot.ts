export type LootKind = 'gear' | 'arrow' | 'food' | 'gold' | 'material';
export type LootSource = 'boss' | 'regular';
export type LootFlag = 'new' | 'untradeable' | 'quest';

/**
 * A rule applies to a drop when all of its conditions do. Those that are left out don't matter.
 */

export interface LootRule {
    loot: boolean; // Whether the item is picked up or stays on the ground.

    name?: string; // Words, the name of the item contains one of them.
    kind?: LootKind;
    minValue?: number; // Price of all the items of the drop together.
    maxValue?: number;
    odds?: number; // The chance of the drop is 1 in this number or lower.
    source?: LootSource;
    mob?: string; // Words, the name of the monster contains one of them.
    flag?: LootFlag;
}

export interface AutoLootSettings {
    enabled: boolean;
    quests: boolean; // Always pick up quest items, whatever the rules are.
    loot: boolean; // What happens to items that no rule applies to.
    rules: LootRule[];
}

/**
 * Everything that the rules know about a drop.
 */

export interface LootInfo {
    name: string;
    kind: LootKind;
    value: number;
    odds: number;
    boss: boolean;
    mob: string;
    isNew: boolean;
    untradeable: boolean;
    quest: boolean;
}

export const MAX_RULES = 8;

export const kinds: { [kind in LootKind]: string } = {
        gear: '装备',
        arrow: '箭',
        food: '吃喝',
        gold: '金币',
        material: '材料和其他'
    },
    sources: { [source in LootSource]: string } = { boss: 'Boss', regular: '普通怪' },
    flags: { [flag in LootFlag]: string } = {
        new: '图鉴里没有的',
        untradeable: '不能丢弃的',
        quest: '任务物品'
    };

const MAX_LENGTH = 40,
    MAX_NUMBER = 1_000_000_000;

function getText(text: unknown): string | undefined {
    return (typeof text === 'string' && text.trim().slice(0, MAX_LENGTH)) || undefined;
}

function getNumber(number: unknown): number | undefined {
    let value = Math.floor(Number(number));

    return value > 0 ? Math.min(value, MAX_NUMBER) : undefined;
}

function getOption<Option extends string>(
    options: { [option in Option]: string },
    option: unknown
): Option | undefined {
    return Object.keys(options).find((key) => key === option) as Option | undefined;
}

/**
 * Players separate words however they like to.
 */

function hasWord(text: string, words: string): boolean {
    return words
        .toLowerCase()
        .split(/[\s,;|、，；]+/)
        .some((word) => word && text.toLowerCase().includes(word));
}

export default {
    getDefault(): AutoLootSettings {
        return { enabled: false, quests: true, loot: true, rules: [] };
    },

    /**
     * Brings settings into the right form, they may come from anyone.
     * @param data What we've received from a player or the database.
     * @returns Settings that only contain what we know about.
     */

    sanitize(data?: Partial<AutoLootSettings>): AutoLootSettings {
        let defaults = this.getDefault(),
            rules = Array.isArray(data?.rules) ? data!.rules : [];

        return {
            enabled: !!(data?.enabled ?? defaults.enabled),
            quests: !!(data?.quests ?? defaults.quests),
            loot: !!(data?.loot ?? defaults.loot),
            rules: rules.slice(0, MAX_RULES).map((rule: Partial<LootRule> | null) => {
                let result: LootRule = { loot: !!rule?.loot },
                    conditions: Omit<LootRule, 'loot'> = {
                        name: getText(rule?.name),
                        kind: getOption(kinds, rule?.kind),
                        minValue: getNumber(rule?.minValue),
                        maxValue: getNumber(rule?.maxValue),
                        odds: getNumber(rule?.odds),
                        source: getOption(sources, rule?.source),
                        mob: getText(rule?.mob),
                        flag: getOption(flags, rule?.flag)
                    };

                // Leave out everything that doesn't matter.
                for (let [key, value] of Object.entries(conditions))
                    if (value !== undefined) Object.assign(result, { [key]: value });

                return result;
            })
        };
    },

    /**
     * @returns Whether all the conditions of a rule are true, one without any never applies.
     */

    matches(rule: LootRule, info: LootInfo): boolean {
        let { name, kind, minValue, maxValue, odds, source, mob, flag } = rule,
            results: boolean[] = [];

        if (name) results.push(hasWord(info.name, name));
        if (kind) results.push(info.kind === kind);
        if (minValue) results.push(info.value >= minValue);
        if (maxValue) results.push(info.value <= maxValue);
        if (odds) results.push(info.odds >= odds);
        if (source) results.push(info.boss === (source === 'boss'));
        if (mob) results.push(hasWord(info.mob, mob));
        if (flag === 'new') results.push(info.isNew);
        if (flag === 'untradeable') results.push(info.untradeable);
        if (flag === 'quest') results.push(info.quest);

        return results.length > 0 && results.every(Boolean);
    },

    /**
     * The first rule that applies decides.
     * @returns Whether the item gets picked up.
     */

    shouldLoot({ quests, loot, rules }: AutoLootSettings, info: LootInfo): boolean {
        if (quests && info.quest) return true;

        return rules.find((rule) => this.matches(rule, info))?.loot ?? loot;
    },

    /**
     * @returns The conditions of a rule in words.
     */

    describe({ name, kind, minValue, maxValue, odds, source, mob, flag }: LootRule): string {
        let parts: string[] = [];

        if (flag) parts.push(flags[flag]);
        if (kind) parts.push(kinds[kind]);
        if (name) parts.push(`名字带“${name}”`);
        if (minValue) parts.push(`总价 ${minValue} 以上`);
        if (maxValue) parts.push(`总价 ${maxValue} 以下`);
        if (odds) parts.push(`概率 1/${odds} 以下`);
        if (source) parts.push(`${sources[source]}掉的`);
        if (mob) parts.push(`“${mob}”掉的`);

        return parts.join('，') || '还没有条件';
    }
};
