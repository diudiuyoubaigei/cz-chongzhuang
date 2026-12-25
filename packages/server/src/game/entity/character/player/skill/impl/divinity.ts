import Skill from '../skill';

import { Modules } from '@kaetram/common/network';

/**
 * Divinity is trained by offering souls at an altar. It determines how many points
 * the player has and which abilities they can spend them on, see `player/divinity.ts`.
 */

export default class DivinitySkill extends Skill {
    public constructor() {
        super(Modules.Skills.Divinity);
    }
}
