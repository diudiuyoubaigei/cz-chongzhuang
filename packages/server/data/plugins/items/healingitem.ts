import { Modules } from '@kaetram/common/network';

import type { Plugin } from '.';
import type { ItemData } from '@kaetram/common/types/item';
import type Player from '@kaetram/server/src/game/entity/character/player/player';

export default class HealingItem implements Plugin {
    private healAmount = 0;
    private healPercent = 0;
    private manaAmount = 0;
    private divinityAmount = 0;

    public constructor(data: ItemData) {
        this.healAmount = data.healAmount || 0;
        this.manaAmount = data.manaAmount || 0;
        this.divinityAmount = data.divinityAmount || 0;
        this.healPercent = (data.healPercent || 0) / 100;
    }

    public onUse(player: Player): boolean {
        if (this.manaAmount) {
            if (player.mana.isFull()) {
                player.notify(`你的法力已经满了。`);
                return false;
            }

            player.heal(this.manaAmount, 'mana');
        }

        if (this.divinityAmount) {
            if (player.divinity.isFull()) {
                player.notify(`你的神性点数已经满了。`);
                return false;
            }

            player.divinity.restore(this.divinityAmount);
        }

        if (this.healAmount || this.healPercent) {
            if (player.hitPoints.isFull()) {
                player.notify(`你的生命已经满了。`);
                return false;
            }

            if (this.healPercent) {
                player.heal(player.hitPoints.getMaxHitPoints() * this.healPercent, 'hitpoints');
                return true;
            }

            player.heal(this.healAmount, 'hitpoints');

            // Apply eating experience to the player.
            player.skills
                .get(Modules.Skills.Eating)
                .addExperience(Math.floor(this.healAmount / 10));
        }

        return true;
    }
}
