import type Entity from '../entity/entity';
import type Effect from '../entity/objects/effect';

/**
 * Grids are used to keep track of the entities in the world and their positions. They are most used
 * when performing AOE attacks but may be used for some debugging purposes. We create a grid the size
 * of the map's width and height, and we store entity positions in there.
 */
export default class Grids {
    // Only positions that have an entity are stored since nearly all of the map is empty.
    private entityGrid: Map<number, { [instance: string]: Entity }> = new Map();

    public constructor(private width: number) {}

    /**
     * Converts a position to the key that we use for storing its entities. Entities that
     * haven't been placed yet are at -1, so we account for one extra row and column.
     * @param x The grid x coordinate.
     * @param y The grid y coordinate.
     * @returns A unique number for the position.
     */

    private getIndex(x: number, y: number): number {
        return (y + 1) * (this.width + 1) + x + 1;
    }

    /**
     * Looks for an effect entity at a specified coordinate.
     * @param x The grid x coordinate.
     * @param y The grid y coordinate.
     * @returns The effect entity at the specified coordinate or undefined if none is found.
     */

    public getEffectAt(x: number, y: number): Effect | undefined {
        let entity: Entity | undefined;

        // Look through all the entities at the specified coordinate and return an effect entity if found.
        this.forEachEntityAt(x, y, (e: Entity) => {
            // Ignore non-effect entities
            if (!e.isEffect()) return;

            entity = e;
        });

        return entity as Effect | undefined;
    }

    /**
     * Updates an entity's position in the grid. Removes its old location from the
     * grid and adds it to the new location.
     * @param entity The entity we are updating.
     */

    public updateEntity(entity: Entity) {
        if (entity.x === entity.oldX && entity.y === entity.oldY) return;

        this.removeFromEntityGrid(entity, entity.oldX, entity.oldY);
        this.addToEntityGrid(entity);
    }

    /**
     * Adds an entity to the entity grid. We use the entity's instance, x,
     * and y coordinates to store it in the grid.
     * @param entity The entity we are adding to the grid.
     */

    public addToEntityGrid(entity: Entity): void {
        let index = this.getIndex(entity.x, entity.y),
            entities = this.entityGrid.get(index);

        if (entities) entities[entity.instance] = entity;
        else this.entityGrid.set(index, { [entity.instance]: entity });
    }

    /**
     * Removes an entity from the entity grid.
     * @param entity The entity we are removing from the grid.
     * @param x The x coordinate of the entity or a specified coordinate.
     * @param y The y coordinate of the entity or a specified coordinate.
     */

    public removeFromEntityGrid(entity: Entity, x = entity.x, y = entity.y): void {
        let index = this.getIndex(x, y),
            entities = this.entityGrid.get(index);

        if (!entities) return;

        delete entities[entity.instance];

        // Get rid of the position once the last entity leaves it.
        if (Object.keys(entities).length === 0) this.entityGrid.delete(index);
    }

    /**
     * Checks if there is an entity at a specified coordinate.
     * @param x The grid x coordinate.
     * @param y The grid y coordinate.
     * @returns Whether or not there is an entity at the specified coordinate.
     */

    public hasEntityAt(x: number, y: number): boolean {
        return this.entityGrid.has(this.getIndex(x, y));
    }

    /**
     * Iterates through each entity at a specified coordinate and returns it.
     * @param x The grid x coordinate.
     * @param y The grid y coordinate.
     * @param callback The entity currently being iterated at the specified coordinate.
     */

    public forEachEntityAt(x: number, y: number, callback: (entity: Entity) => void): void {
        let entities = this.entityGrid.get(this.getIndex(x, y));

        for (let instance in entities) callback(entities[instance]);
    }

    /**
     * Looks through each nearby tile at a specified coordinate and creates a callback for each
     * entity that is found.
     * @param x The grid x coordinate.
     * @param y The grid y coordinate.
     * @param callback The entity currently being iterated at the specified coordinate.
     * @param radius How many tiles away from the specified coordinate we are looking.
     */

    public forEachEntityNear(
        x: number,
        y: number,
        callback: (entity: Entity) => void,
        radius = 1
    ): void {
        for (let i = x - radius; i <= x + radius; i++)
            for (let j = y - radius; j <= y + radius; j++) this.forEachEntityAt(i, j, callback);
    }
}
