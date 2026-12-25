import Character from '../character';

import Utils from '@cz/common/util/utils';
import { Modules } from '@cz/common/network';

import type Player from '../player/player';
import type { PetData } from '@cz/common/types/pet';

export default class Pet extends Character {
    public constructor(
        public owner: Player,
        key: string,
        x = owner.x,
        y = owner.y
    ) {
        super(Utils.createInstance(Modules.EntityType.Pet), owner.world, key, x, y);
    }

    /**
     * Serializes the pet data and includes the owner and the movement speed.
     * @returns A serialized pet data object.
     */

    public override serialize(): PetData {
        return {
            ...super.serialize(),
            owner: this.owner.instance,
            movementSpeed: this.owner.movementSpeed
        };
    }
}
