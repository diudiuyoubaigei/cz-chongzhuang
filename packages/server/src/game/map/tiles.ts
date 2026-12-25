import { Modules } from '@kaetram/common/network';

import type { ProcessedMap, RegionTileData, Tile } from '@kaetram/common/types/map';

type TileProperties = Omit<RegionTileData, 'x' | 'y' | 'animation'>;

/**
 * Compact storage for the tiles of the map. There are over a million tiles in the world,
 * but only about thirty thousand different ones. We store every different tile once together
 * with its properties, and for each position we only keep the number of its tile. That's
 * two bytes per position, and a collision check no longer has to search through a list.
 */

export default class Tiles {
    // Every different tile, the first one is used for positions without any tile data.
    private types: TileProperties[] = [{ data: 0 }];

    // The index in `types` for each position on the map.
    private indexes: Uint16Array | Uint32Array;

    private collisions: Set<number>;
    private objects: Set<number>;
    private cursors: { [tileId: number]: string };

    public constructor(map: ProcessedMap) {
        this.collisions = new Set(map.collisions);
        this.objects = new Set(map.objects);
        this.cursors = map.cursors;

        let typeIndexes = new Map<number | string, number>(),
            indexes = new Uint32Array(map.width * map.height);

        for (let [index, tile] of map.data.entries()) {
            // Positions without a tile default to the first type.
            if (!tile || (tile as number[]).length === 0) continue;

            let key = Array.isArray(tile) ? tile.join(',') : tile,
                typeIndex = typeIndexes.get(key);

            if (typeIndex === undefined) {
                typeIndex = this.types.push(this.getProperties(tile)) - 1;

                typeIndexes.set(key, typeIndex);
            }

            indexes[index] = typeIndex;
        }

        // Two bytes are plenty unless the map ends up with a lot more different tiles.
        this.indexes = this.types.length > 0xff_ff ? indexes : Uint16Array.from(indexes);
    }

    /**
     * Extracts the properties of a tile. Since collisions, objects, and cursors all depend on
     * the tile ids, we can do it in a batch here.
     * @param data The raw tile data, can be a tile id or multiple tile ids on top of each other.
     * @returns The tile data alongside whether it's colliding, an object, or has a cursor.
     */

    private getProperties(data: Tile): TileProperties {
        let properties: TileProperties = { data };

        for (let tileId of Array.isArray(data) ? data : [data]) {
            // Remove the tile bitmasks to get the actual tile id.
            tileId = this.getOriginalId(tileId);

            if (this.objects.has(tileId)) {
                properties.o = true;
                properties.c = true;
            } else if (this.collisions.has(tileId)) properties.c = true;

            let cursor = this.cursors[tileId];

            if (cursor) properties.cur = cursor;
        }

        return properties;
    }

    /**
     * Extracts the original tileId from a flipped tile. We are essentially unbitmasking
     * the tileId to get the original tileId.
     * @param tileId The (possibly flipped) tile id we are extracting.
     * @returns The original tile id.
     */

    private getOriginalId(tileId: number): number {
        // Compare the value against the lowest flipped bitflag.
        if (tileId <= (Modules.MapFlags.DIAGONAL_FLAG as number)) return tileId;

        return (
            tileId &
            ~(
                Modules.MapFlags.DIAGONAL_FLAG |
                Modules.MapFlags.VERTICAL_FLAG |
                Modules.MapFlags.HORIZONTAL_FLAG
            )
        );
    }

    /**
     * Grabs the tile at a position alongside its properties.
     * @param index The index of the position (see `coordToIndex` in the map).
     * @returns The tile and its properties, data is 0 if there is no tile.
     */

    public get(index: number): TileProperties {
        return this.types[this.indexes[index] ?? 0];
    }

    /**
     * Checks whether a position has a colliding tile.
     * @param index The index of the position we are checking.
     * @returns Whether it's a collision, positions without a tile are always collisions.
     */

    public isColliding(index: number): boolean {
        let tile = this.get(index);

        return !tile.data || !!tile.c;
    }
}
