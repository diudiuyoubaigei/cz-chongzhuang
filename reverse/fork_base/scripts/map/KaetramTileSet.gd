extends TileSet

## Scripted `TileSet` that carries the map bake metadata.
##
## The shipped `res://map/tileset.tres` stores a set of extra properties
## (`map_version`, `map_size`, `map_tile_class`, ...) next to the regular
## tile data.  Stock Godot drops unknown properties on a plain `TileSet`, so
## the official ("Omnia") engine keeps them and `MapParser` reads them back
## through `tile_set_resource.map_*`.
##
## Attaching this script re-declares those properties, which makes the bake
## metadata survive loading in the stock engine as well.

## Version stamp of the baked map.
@export var map_version: int = 0

## Size of the baked map, in tiles.
@export var map_size: Vector2i = Vector2i.ZERO

## Edge length of one map division, in tiles.
@export var map_division_size: int = 0

## Per tile classification bytes.
@export var map_tile_class: PackedByteArray = PackedByteArray()

## Per tile sound indices.
@export var map_tile_sound: PackedByteArray = PackedByteArray()

## Names of the tile sounds.
@export var map_sound_names: PackedStringArray = PackedStringArray()

## Stamp used to detect overlapping tiles.
@export var map_collision_stamp: Vector3i = Vector3i.ZERO

## Emissive light information, keyed by tile identifier.
@export var map_emissive: Dictionary = {}
