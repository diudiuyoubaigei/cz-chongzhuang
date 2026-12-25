import { LampPacket } from '@kaetram/common/network/impl';

import type { Plugin } from '.';
import type { ItemData } from '@kaetram/common/types/item';
import type Player from '@kaetram/server/src/game/entity/character/player/player';

/**
 * Lamps grant experience in a skill of the player's choice. Using one only asks for
 * the skill, it's `player.useLamp` that takes the lamp away once the player has decided.
 */

export default class ExperienceLamp implements Plugin {
    private experience: number;

    public constructor(data: ItemData) {
        this.experience = data.lamp || 0;
    }

    public onUse(player: Player): boolean {
        player.send(new LampPacket({ experience: this.experience }));

        return true;
    }
}
