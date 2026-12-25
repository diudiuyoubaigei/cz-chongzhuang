import Item from '../../objects/item';

import AutoLootRules from '@kaetram/common/util/autoloot';
import { bosses } from '@kaetram/common/util/bestiary';
import { Modules, Opcodes } from '@kaetram/common/network';
import { AutoLootPacket } from '@kaetram/common/network/impl';

import type Player from './player';
import type Mob from '../mob/mob';
import type { ItemDrop } from '@kaetram/common/types/mob';
import type { LootRecord } from '@kaetram/common/network/impl/autoloot';
import type { AutoLootSettings, LootInfo, LootKind } from '@kaetram/common/util/autoloot';

/**
 * Puts the drops of monsters straight into the inventory, going by the rules of the player.
 */

export default class AutoLoot {
    private settings: AutoLootSettings = AutoLootRules.getDefault();

    // What happened to the drops since the player has logged in.
    private history: Map<string, LootRecord> = new Map();

    private lastNotice = 0; // The last time that we've told the player about their full inventory.

    public constructor(private player: Player) {}

    /**
     * Updates the settings, both from the database and when the player changes them.
     * @param settings Everything that isn't valid is left out.
     */

    public load(settings?: Partial<AutoLootSettings>): void {
        this.settings = AutoLootRules.sanitize(settings);
    }

    public serialize(): AutoLootSettings {
        return this.settings;
    }

    /**
     * Sends the settings and what has happened so far to the player.
     */

    public send(): void {
        this.player.send(
            new AutoLootPacket(Opcodes.AutoLoot.List, {
                settings: this.settings,
                history: [...this.history.values()]
            })
        );
    }

    /**
     * Picks up what the player wants to have out of the drops of a monster.
     * @param mob The monster that has been killed.
     * @param drops What the monster drops.
     * @returns The drops that have to be placed on the ground.
     */

    public take(mob: Mob, drops: ItemDrop[]): ItemDrop[] {
        if (!this.isActive(mob)) return drops;

        let left: ItemDrop[] = [],
            wanted: { drop: ItemDrop; item: Item; info: LootInfo }[] = [],
            isFull = false;

        for (let drop of drops) {
            let item = new Item(drop.key, -1, -1, false, drop.count),
                info = this.getInfo(mob, drop, item);

            if (AutoLootRules.shouldLoot(this.settings, info)) wanted.push({ drop, item, info });
            else {
                left.push(drop);
                this.record(item, 0, drop.count);
            }
        }

        // The inventory may not have enough space for everything, start with what matters most.
        wanted.sort(
            ({ info: a }, { info: b }) =>
                Number(b.quest) - Number(a.quest) ||
                Number(b.isNew) - Number(a.isNew) ||
                b.odds - a.odds ||
                b.value - a.value
        );

        for (let { drop, item } of wanted) {
            let taken = this.player.inventory.canHold(item) ? this.player.inventory.add(item) : 0,
                rest = drop.count - taken;

            if (taken > 0) this.player.statistics.addDrop(drop.key, taken);

            if (rest > 0) {
                left.push({ ...drop, count: rest });
                isFull = true;
            }

            this.record(item, taken, rest);
        }

        if (isFull) this.notifyFull();

        return left;
    }

    /**
     * Same as with items on the ground, there are times when the player can't pick up anything.
     * @param mob The monster that has been killed.
     */

    private isActive(mob: Mob): boolean {
        return (
            this.settings.enabled &&
            !this.player.isDead() &&
            !this.player.isCheater() &&
            mob.getDistance(this.player) <= Modules.Constants.AUTO_LOOT_DISTANCE
        );
    }

    /**
     * @returns What the rules have to know about a drop.
     */

    private getInfo(mob: Mob, { key, count, quest, odds = 1 }: ItemDrop, item: Item): LootInfo {
        return {
            name: item.name,
            kind: this.getKind(item),
            value: (key === 'gold' ? 1 : Math.max(item.price, 0)) * count,
            odds,
            boss: mob.boss || mob.miniboss || bosses.includes(mob.key),
            mob: mob.name,
            isNew: !this.player.collection.hasItem(key),
            untradeable: item.undroppable,
            quest: !!quest
        };
    }

    private getKind(item: Item): LootKind {
        if (item.key === 'gold') return 'gold';
        if (item.edible) return 'food';
        if (item.getEquipmentType() === Modules.Equipment.Arrows) return 'arrow';

        return item.isEquippable() ? 'gear' : 'material';
    }

    private record({ key, name }: Item, looted: number, left: number): void {
        let record = this.history.get(key) || { key, name, looted: 0, left: 0 };

        record.looted += looted;
        record.left += left;

        // The latest ones are at the end.
        this.history.delete(key);
        this.history.set(key, record);
    }

    /**
     * Lets the player know that they've missed something, but not after every single kill.
     */

    private notifyFull(): void {
        if (Date.now() - this.lastNotice < Modules.Constants.AUTO_LOOT_NOTICE) return;

        this.lastNotice = Date.now();

        this.player.notify('背包满了，自动拾取放不下的东西留在地上了。');
    }
}
