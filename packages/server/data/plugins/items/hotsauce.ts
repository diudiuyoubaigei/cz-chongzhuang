import { Modules } from '@kaetram/common/network';

import type { Plugin } from '.';
import type Player from '@kaetram/server/src/game/entity/character/player/player';

export default class HotSauce implements Plugin {
    public onUse(player: Player): boolean {
        if (player.status.has(Modules.Effects.HotSauce)) {
            player.notify(`这东西真不该一瓶接一瓶地喝……`);
            return false;
        }

        player.notify(`你感到一阵肾上腺素狂飙，觉得自己能一直跑下去。`);

        // Update the hot sauce effect.
        player.setRunning(false, true);

        setTimeout(() => {
            player.setRunning(false, false);
            player.notify('辣酱的效果消退了。');
        }, 15_000);

        return true;
    }
}
