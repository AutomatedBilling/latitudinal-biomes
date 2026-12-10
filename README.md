# Latitudinal Biomes

A [Factorio](https://www.factorio.com/) 2.1 mod. Nauvis climate follows map north–south: ice toward the poles, desert and scorched rock toward the equator.

Requires [Alien Biomes](https://mods.factorio.com/mod/alien-biomes) (and Alien Biomes Graphics). Does **not** require Space Age. If Space Age is enabled, only Nauvis is affected.

## Climate

Spawn is the middle of a familiar green band.

- **North** (negative Y): wet grassland → tundra → arctic, then ice forever.
- **South** (positive Y): verdant → desert → a double-wide scorched equator → the same sequence reversed to a southern pole.

Desert and scorched bands have no worldgen lakes or trees. Arctic bands have no liquid water; ice and snow can fill the low ground.

Band height is a startup setting. Default is 32 chunks (~1024 tiles). Smaller values make every climate visible in the new-game map preview.

## Settings

Startup settings apply to **new maps**. Existing chunks do not regenerate if you change them later.

| Setting | Default | Notes |
|---------|---------|--------|
| Chunks per latitudinal band | 32 | Vertical size of each climate. |
| Hard climate borders | off | When on, band edges mix over a shorter distance. |

## Dependencies

- `base >= 2.1`
- `alien-biomes >= 0.8.1` (pulls in `alien-biomes-graphics`)

## Credits

**Alien Biomes** (and Alien Biomes Graphics) is [Earendel](https://mods.factorio.com/user/Earendel)’s work. This mod does not include those tiles or claim any credit for them; it only decides **where** they appear on Nauvis.

This mod was made with extensive use of AI.

## Issues and ideas

Check [Issues](https://github.com/AutomatedBilling/latitudinal-biomes/issues) for any known bugs, or file an issue if you have an improvement in mind!
