import Skill from '../skill';

import { Modules } from '@cz/common/network';

export default class Crafting extends Skill {
    public constructor() {
        super(Modules.Skills.Crafting);
    }
}
