import Equipment from '../equipment';

import Utils from '@kaetram/common/util/utils';

import type Item from '../../../../objects/item';

/**
 * A slot of the toolbelt. The tools in there are only used for gathering
 * resources, they do not make a difference in a fight.
 */

export default class Tool extends Equipment {
    // How good the tool is at gathering resources.
    public level = -1;

    /**
     * Override for the superclass function that leaves out the stats of the item.
     * @param item The tool that is put onto the belt.
     */

    public override update(item: Item): void {
        super.update(item);

        this.level = item.getToolLevel();
        this.poisonous = false;

        this.attackStats = Utils.getEmptyStats();
        this.defenseStats = Utils.getEmptyStats();
        this.bonuses = Utils.getEmptyBonuses();
    }

    public override empty(): void {
        super.empty();

        this.level = -1;
    }
}
