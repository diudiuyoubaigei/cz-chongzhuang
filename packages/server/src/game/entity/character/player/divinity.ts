import { Divinities } from '@kaetram/common/util/divinities';
import { Modules, Opcodes } from '@kaetram/common/network';
import { DivinityPacket } from '@kaetram/common/network/impl';

import type Player from './player';
import type Slot from './containers/slot';
import type Character from '../character';
import type { DivinityOffering } from '@kaetram/common/network/impl/divinity';
import type { DivinityInfo, DivinityStat } from '@kaetram/common/util/divinities';

/**
 * The divinity points of a player and the ability that they're being spent on. Points
 * don't come back on their own, players have to visit an altar or drink a potion.
 */

export default class Divinity {
    // The maximum isn't known until the skills are loaded, so infinite stands for all of the points.
    private points = Number.POSITIVE_INFINITY;

    // Key of the ability that is switched on, empty if there is none.
    private active = '';

    public constructor(private player: Player) {}

    /**
     * @param points The points that the player had left, nothing for those who play for the first time.
     */

    public load(points?: number | null): void {
        this.points = points ?? Number.POSITIVE_INFINITY;
    }

    public serialize(): number | undefined {
        return Number.isFinite(this.points) ? this.points : undefined;
    }

    /**
     * Switches an ability on, or off if it is active already. Since there's
     * only one at a time, it replaces the one that has been active until now.
     * @param key The key of the ability.
     */

    public toggle(key: string): void {
        if (this.player.dead || !Object.hasOwn(Divinities, key)) return;

        if (key === this.active) return this.stop();

        let { name, level, drain } = Divinities[key];

        if (this.getLevel() < level)
            return this.player.notify(`神性达到 ${level} 级才能用${name}。`);

        if (this.getPoints() < drain)
            return this.player.notify('神性点数不够了，去祭坛或者喝神性药水补一补。');

        this.active = key;
        this.sync();
    }

    /**
     * Switches off whichever ability is active.
     */

    public stop(): void {
        if (!this.active) return;

        this.active = '';
        this.sync();
    }

    /**
     * Takes the points for the active ability, called every three seconds.
     */

    public drain(): void {
        let info = this.getActive();

        if (!info) return;

        this.points = Math.max(this.getPoints() - info.drain, 0);

        if (this.points < info.drain) {
            this.player.notify(`神性点数用完了，${info.name}停了。`);
            this.active = '';
        }

        this.sync();
    }

    /**
     * Gives points back to the player.
     * @param amount How many points, all of them by default.
     */

    public restore(amount = Number.POSITIVE_INFINITY): void {
        this.points = Math.min(this.getPoints() + amount, this.getMaxPoints());

        this.sync();
    }

    /**
     * Visiting an altar gives all the points back. The menu shows what can be offered.
     */

    public openAltar(): void {
        if (this.player.inCombat()) return this.player.notify('战斗中不能祈祷，先脱离战斗。');

        if (!this.isFull()) {
            this.restore();
            this.player.notify('你在祭坛前祈祷，神性点数补满了。');
        }

        this.updateAltar();
    }

    /**
     * Offers items at an altar in exchange for experience.
     * @param index The slot in the inventory, or everything that's worth something if there is none.
     */

    public offer(index?: number): void {
        if (this.player.inCombat()) return this.player.notify('战斗中不能献祭，先脱离战斗。');

        let offerings = this.getOfferings().filter(
                (offering) => index === undefined || offering.index === index
            ),
            experience = 0;

        // Either there's nothing to offer or the slot has something else in it.
        if (offerings.length === 0) return this.updateAltar();

        for (let offering of offerings) {
            this.player.inventory.remove(offering.index, offering.count);

            experience += offering.experience;
        }

        this.player.skills.get(Modules.Skills.Divinity).addExperience(experience);

        this.updateAltar();
    }

    /**
     * Sends the menu of the altar with everything that the player is able to offer.
     */

    private updateAltar(): void {
        this.player.send(
            new DivinityPacket(Opcodes.Divinity.Altar, { offerings: this.getOfferings() })
        );
    }

    /**
     * Lets the client know about the points and the active ability.
     */

    public sync(): void {
        this.player.send(
            new DivinityPacket(Opcodes.Divinity.Sync, {
                points: this.getPoints(),
                maxPoints: this.getMaxPoints(),
                active: this.active
            })
        );
    }

    /**
     * @param stat The stat that is used in a fight.
     * @returns The multiplier for the stat, 1 if the active ability doesn't affect it.
     */

    public getModifier(stat: DivinityStat): number {
        return this.getActive()?.modifiers?.[stat] ?? 1;
    }

    /**
     * @returns The multiplier for hit points that are regenerated outside of combat.
     */

    public getRegeneration(): number {
        return this.getActive()?.regeneration ?? 1;
    }

    /**
     * @param attacker The character that is attacking the player.
     * @returns The multiplier for the damage of the attacker.
     */

    public getProtection(attacker: Character): number {
        let protection = this.getActive()?.protection,
            style = attacker.isMagic() ? 'magic' : attacker.isRanged() ? 'archery' : 'melee';

        if (protection !== style) return 1;

        let { PROTECTION_PLAYER, PROTECTION_BOSS, PROTECTION_MOB } = Modules.Constants;

        if (attacker.isPlayer()) return PROTECTION_PLAYER;

        return attacker.isMob() && attacker.boss ? PROTECTION_BOSS : PROTECTION_MOB;
    }

    private getActive(): DivinityInfo | undefined {
        return this.active ? Divinities[this.active] : undefined;
    }

    /**
     * @returns The items in the inventory that are worth experience.
     */

    private getOfferings(): DivinityOffering[] {
        let offerings: DivinityOffering[] = [];

        this.player.inventory.forEachSlot((slot: Slot) => {
            if (!slot.key) return;

            let { key, name, count, divinity } = this.player.inventory.getItem(slot);

            if (!divinity) return;

            offerings.push({ index: slot.index, key, name, count, experience: divinity * count });
        });

        return offerings;
    }

    private getLevel(): number {
        return this.player.skills.get(Modules.Skills.Divinity).level;
    }

    public getPoints(): number {
        return Math.min(this.points, this.getMaxPoints());
    }

    public getMaxPoints(): number {
        return this.getLevel() * Modules.Constants.DIVINITY_POINTS;
    }

    public isFull(): boolean {
        return this.getPoints() === this.getMaxPoints();
    }
}
