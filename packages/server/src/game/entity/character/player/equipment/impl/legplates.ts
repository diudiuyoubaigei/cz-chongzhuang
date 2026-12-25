import Equipment from '../equipment';

import { Modules } from '@cz/common/network';

import type { Enchantments } from '@cz/common/types/item';
import type Item from '../../../../objects/item';

export default class Legplates extends Equipment {
    public constructor(key = '', count = -1, enchantments: Enchantments = {}) {
        super(Modules.Equipment.Legplates, key, count, enchantments);
    }

    /**
     * Override function that adds the equipment's power level.
     */

    public override update(item: Item): void {
        super.update(item);

        this.movementModifier = item.movementModifier;
    }
}
