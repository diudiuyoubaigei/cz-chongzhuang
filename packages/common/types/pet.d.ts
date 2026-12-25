import type { EntityData } from '@cz/common/types/entity';

export interface PetData extends EntityData {
    owner: string;
    movementSpeed: number;
}
