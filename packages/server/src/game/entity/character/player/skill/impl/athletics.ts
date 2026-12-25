import Skill from '../skill';

import { Modules } from '@kaetram/common/network';

/**
 * Athletics is trained by walking. It determines how much stamina
 * the player has for running and how fast they get it back.
 */

export default class Athletics extends Skill {
    public constructor() {
        super(Modules.Skills.Athletics);
    }
}
