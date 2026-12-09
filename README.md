# Latitudinal Biomes

Factorio **2.1** data-stage mod. Nauvis climate changes with map **Y** (north = ice, south = desert then scorched rock). Requires [Alien Biomes](https://mods.factorio.com/mod/alien-biomes) (and Alien Biomes Graphics).

Does **not** require Space Age. If Space Age is enabled later, only Nauvis is affected.

Internal climate names vs Alien Biomes tiles: [BIOME_CATALOG.md](./BIOME_CATALOG.md).

## What you should see

Spawn is the middle of a familiar green band. Travel **north** (negative Y): wet → tundra → arctic, then ice forever. Travel **south**: verdant → desert → a double-wide scorched equator → the same sequence reversed to a second pole.

Band width is a startup setting (**Chunks per latitudinal band**). Default **32** (~1024 tiles). Use **4** to see every stripe in the new-game map preview.

## Settings (startup — new map required)

| Setting | Default | Notes |
|---------|---------|--------|
| Chunks per latitudinal band | 32 | Vertical size of each climate. |
| Hard climate borders | on | Sharp stripes. Turn off for a little edge noise. |

## Dependencies

- `base >= 2.1`
- `alien-biomes >= 0.8.1` (pulls `alien-biomes-graphics`)

Tile graphics stay Earendel’s. This mod only decides **where** they appear.

## Known issues (refinement)

- Alien Biomes puddle decals can still stamp tiny pools on dry dirt.
- The “wet” band is moist grassland, not landfill channels (stretch goal).

## Development

This folder is junction-linked from the `factorio_modding` repo into `%APPDATA%\Factorio\mods\`. Plan and playtest logs live in the parent folder.

After worldgen changes: fully restart Factorio and start a **new** map (or use map preview). Old chunks do not regenerate.
