import Skill from '../skill';

import { Modules } from '@cz/common/network';

export default class Defense extends Skill {
    public override combat = true;

    public constructor() {
        super(Modules.Skills.Defense);
    }
}
