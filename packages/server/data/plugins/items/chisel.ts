import { Modules } from '@cz/common/network';

import type { Plugin } from '.';
import type Player from '@cz/server/src/game/entity/character/player/player';

export default class Chisel implements Plugin {
    public onUse(player: Player): boolean {
        if (player.inCombat()) {
            player.notify(`战斗中不能打开制作菜单。`);
            return false;
        }

        player.world.crafting.open(player, Modules.Skills.Chiseling);

        return true;
    }
}
