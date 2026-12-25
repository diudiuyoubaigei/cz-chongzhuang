import rawMobs from '../../../../../data/mobs.json';
import rawItems from '../../../../../data/items.json';

import Bestiary, { BestiaryStage, bosses } from '@kaetram/common/util/bestiary';
import { Opcodes } from '@kaetram/common/network';
import { CollectionPacket } from '@kaetram/common/network/impl';

import type Player from './player';
import type Mob from '../mob/mob';
import type { Stats } from '@kaetram/common/types/item';
import type { MobData, MobDrop, RawMobData } from '@kaetram/common/types/mob';
import type { CollectionData } from '@kaetram/common/types/statistics';
import type {
    BestiaryRecord,
    CombatStyle,
    Difficulty,
    ResearchTask
} from '@kaetram/common/util/bestiary';
import type {
    CollectionDrop,
    CollectionEntry,
    CollectionItem,
    CollectionMonster
} from '@kaetram/common/network/impl/collection';

interface Fight {
    start: number; // Time of the first hit.
    last: number; // Time of the last hit.
}

const mobs = rawMobs as RawMobData,
    // A fight that was interrupted for this long starts over.
    FIGHT_TIMEOUT = 10_000,
    tables: { [key: string]: string } = {
        warriorcrab: '战士蟹',
        ordinary: '常见物品',
        arrows: '箭',
        unusual: '少见物品',
        shards: '碎片',
        vegetables: '蔬菜',
        fruits: '水果',
        mushrooms: '蘑菇',
        manafruits: '法力水果',
        souls1: '灵魂',
        souls2: '灵魂',
        souls3: '灵魂',
        souls4: '灵魂',
        souls5: '灵魂'
    };

// Keys of everything that's placed on the map, collected when somebody asks for it.
let placed: Set<string> | undefined;

/**
 * The record book of a player. It knows what the player has been through with every
 * monster and which items they have ever owned.
 */

export default class Collection {
    private records: { [mob: string]: BestiaryRecord } = {};

    private items: { [key: string]: number } = {};

    // The fights that are going on, only used to find out how long they take.
    private fights: Map<string, Fight> = new Map();

    public constructor(private player: Player) {}

    public load({ records = {}, items = {} }: Partial<CollectionData> = {}): void {
        // Items may have been added while we were waiting for the database.
        this.records = { ...records, ...this.records };
        this.items = { ...this.items, ...items };
    }

    public serialize(): CollectionData {
        return { records: this.records, items: this.items };
    }

    /**
     * Remembers when the player has owned an item for the first time.
     * @param key The key of the item.
     */

    public addItem(key: string): void {
        if (key && !(key in this.items)) this.items[key] = Math.floor(Date.now() / 1000);
    }

    /**
     * @param key The key of the item.
     * @returns Whether the player has ever owned the item.
     */

    public hasItem(key: string): boolean {
        return key in this.items;
    }

    /**
     * Called whenever the player hits a monster.
     * @param mob The monster that got hit.
     * @param damage The amount of damage, nothing if it was a miss.
     */

    public dealDamage(mob: Mob, damage: number): void {
        let now = Date.now(),
            fight = this.fights.get(mob.instance);

        if (!fight || now - fight.last > FIGHT_TIMEOUT) {
            fight = { start: now, last: now };

            this.fights.set(mob.instance, fight);
        }

        fight.last = now;

        if (damage < 1) return;

        let record = this.getRecord(mob.key),
            style = this.getStyle();

        record.dealt += damage;

        if (!record.styles.includes(style)) record.styles.push(style);
    }

    /**
     * Called whenever a monster hits the player.
     */

    public takeDamage(mob: Mob, damage: number): void {
        if (damage > 0) this.getRecord(mob.key).taken += damage;
    }

    /**
     * Called when the player has killed a monster.
     */

    public kill(mob: Mob): void {
        let record = this.getRecord(mob.key),
            fight = this.fights.get(mob.instance);

        record.streak++;
        record.bestStreak = Math.max(record.bestStreak, record.streak);

        if (fight) {
            // Even the fastest kill takes some time.
            let duration = Math.max(Date.now() - fight.start, 1);

            if (!record.fastest || duration < record.fastest) record.fastest = duration;
        }

        this.fights.delete(mob.instance);
    }

    /**
     * Called when the player dies, all of the fights are over then.
     * @param mob The monster that killed the player if it wasn't something else.
     */

    public die(mob?: Mob): void {
        this.fights.clear();

        if (!mob) return;

        let record = this.getRecord(mob.key);

        record.deaths++;
        record.streak = 0;
    }

    /**
     * Called when a monster leaves something for the player.
     * @param mob The monster that dropped the item.
     * @param key The key of the item.
     * @param count How many of them there are.
     */

    public addDrop(mob: Mob, key: string, count = 1): void {
        let { drops } = this.getRecord(mob.key);

        drops[key] = (drops[key] || 0) + count;
    }

    /**
     * Sends an overview of everything that the player has collected.
     */

    public sendList(): void {
        let { statistics, map } = this.player,
            monsters: CollectionMonster[] = [],
            items: CollectionItem[] = [];

        if (!placed) {
            let keys = new Set<string>();

            map.forEachEntity((_position, key) => keys.add(key));

            placed = keys;
        }

        // Monsters that aren't part of the world are only listed if the player has seen them anyway.
        for (let key in mobs)
            if (placed.has(key) || this.isKnown(key)) monsters.push(this.getMonster(key));

        // Weak monsters come first, that's also the order in which players meet them.
        monsters.sort((a, b) => (mobs[a.key].level || 1) - (mobs[b.key].level || 1));

        // The item may have been removed from the game.
        for (let key in this.items)
            if (key in rawItems)
                items.push({ key, name: this.getItemName(key), time: this.items[key] });

        this.player.send(
            new CollectionPacket(Opcodes.Collection.List, {
                monsters,
                items,
                itemCount: Object.keys(rawItems).length,
                statistics: {
                    mobKills: Object.values(statistics.mobKills).reduce((a, b) => a + b, 0),
                    pvpKills: statistics.pvpKills,
                    pvpDeaths: statistics.pvpDeaths,
                    steps: statistics.steps,
                    examined: statistics.mobExamines.length,
                    logins: statistics.loginCount,
                    timePlayed: statistics.getTimePlayed(),
                    resources: statistics.resources
                }
            })
        );
    }

    /**
     * Sends what the player knows about a monster.
     * @param key The key of the monster.
     */

    public sendEntry(key: string): void {
        if (!Object.hasOwn(mobs, key) || !this.isKnown(key)) return;

        this.player.send(
            new CollectionPacket(Opcodes.Collection.Entry, { entry: this.getEntry(key) })
        );
    }

    /**
     * @param key The key of the monster.
     * @returns Everything that the player has found out about the monster so far.
     */

    public getEntry(key: string): CollectionEntry {
        let data = mobs[key],
            record = this.records[key] || this.createRecord(),
            monster = this.getMonster(key),
            { stage } = monster,
            own = this.getOwnDrops(data),
            stats = data.defenseStats!,
            styles = (Object.keys(stats) as (keyof Stats)[]).sort((a, b) => stats[a] - stats[b]),
            description = data.description || '',
            entry: CollectionEntry = {
                ...monster,
                description: Array.isArray(description) ? description[0] : description,
                difficulty: this.getDifficulty(key).name,
                record,
                weakest: styles[0],
                strongest: styles.at(-1)!,
                tasks: this.getTasks(key)[stage] || [],
                others: Object.keys(record.drops)
                    .filter((item) => item in rawItems && !own.some((drop) => drop.key === item))
                    .map((item) => this.getDrop(item, record))
            };

        if (stage >= BestiaryStage.Stats) {
            entry.level = data.level || 1;
            entry.hitPoints = data.hitPoints || 0;
            entry.defenseStats = stats;
            entry.attackRange = data.attackRange || 1;
            entry.aggressive = !!data.aggressive;
            entry.effects = [
                ...(data.poisonous ? ['中毒'] : []),
                ...(data.freezing ? ['冰冻'] : []),
                ...(data.burning ? ['灼烧'] : [])
            ];
        }

        if (stage >= BestiaryStage.Drops)
            entry.drops = own.map((drop) => this.getDrop(drop.key, record));

        if (stage >= BestiaryStage.Rates) {
            // Only one of the drops is picked, that's why their chances are divided.
            let picks = data.drops?.filter(({ status }) => status !== 'started').length || 1;

            entry.drops = own.map((drop) => ({
                ...this.getDrop(drop.key, record),
                chance: drop.chance / 1000 / picks
            }));

            entry.tables = [...new Set((data.dropTables || []).map((table) => tables[table]))];
        }

        return entry;
    }

    /**
     * @param key The key of the monster.
     * @returns A short version of the entry for the list of all monsters.
     */

    private getMonster(key: string): CollectionMonster {
        if (!this.isKnown(key))
            return { key, name: '', kills: 0, stage: BestiaryStage.Seen, complete: false };

        let kills = this.getKills(key),
            own = this.getOwnDrops(mobs[key]),
            drops = this.records[key]?.drops || {};

        return {
            key,
            name: mobs[key].name,
            kills,
            stage: Bestiary.getStage(this.getTasks(key)),
            complete: own.length > 0 ? own.every((drop) => drop.key in drops) : kills > 0
        };
    }

    private getTasks(key: string): ResearchTask[][] {
        return Bestiary.getTasks(
            this.records[key] || this.createRecord(),
            this.getKills(key),
            this.getDifficulty(key),
            this.getOwnDrops(mobs[key]).map((drop) => drop.key)
        );
    }

    private getDifficulty(key: string): Difficulty {
        let { level = 1, boss, miniboss } = mobs[key];

        return Bestiary.getDifficulty(level, boss || miniboss || bosses.includes(key));
    }

    /**
     * @returns What only this kind of monster drops, apart from what quests ask for.
     */

    private getOwnDrops({ drops = [] }: MobData): MobDrop[] {
        return drops.filter(({ quest }) => !quest);
    }

    private getDrop(key: string, record: BestiaryRecord): CollectionDrop {
        return { key, name: this.getItemName(key), count: record.drops[key] || 0 };
    }

    private getItemName(key: string): string {
        return (rawItems as { [key: string]: { name: string } })[key].name;
    }

    private getKills(key: string): number {
        return this.player.statistics.mobKills[key] || 0;
    }

    /**
     * An entry opens once the player has examined the monster, killed it, or fought against it.
     */

    private isKnown(key: string): boolean {
        return (
            Object.hasOwn(this.records, key) ||
            this.getKills(key) > 0 ||
            this.player.statistics.mobExamines.includes(key)
        );
    }

    private getStyle(): CombatStyle {
        if (this.player.isMagic()) return 'magic';

        return this.player.isArcher() ? 'archery' : 'melee';
    }

    /**
     * @param key The key of a monster.
     * @returns The record for the monster, a new one if there wasn't any.
     */

    private getRecord(key: string): BestiaryRecord {
        return (this.records[key] ||= this.createRecord());
    }

    private createRecord(): BestiaryRecord {
        return {
            deaths: 0,
            dealt: 0,
            taken: 0,
            fastest: 0,
            streak: 0,
            bestStreak: 0,
            styles: [],
            drops: {}
        };
    }
}
