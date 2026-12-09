# Biome catalog

Source of truth for code: `prototypes/biome-catalog.lua`.

Internal climates are ours. The **provider** is currently Alien Biomes. If that mod dies, or we ship our own tiles, change the provider mapping — do not rename the internal climates.

## Axes Alien Biomes actually uses

| Axis | Range | What it selects |
|------|--------|-----------------|
| `temperature` | about -50 to 150 | Frozen below 0; dirt/sand/grass 0–100; volcanic above 100 |
| `moisture` | 0–1 | Sand &lt; 0.4; dirt ~0.4–0.6; grass &gt; 0.6 |
| `aux` | 0–1 | Color. Low = tan / green / orange. High = purple / red / blue |

Tile names: `{family}-{color}-{variant}`, e.g. `mineral-tan-sand-2`, `vegetation-green-grass-1`, `volcanic-orange-heat-1`, `frozen-snow-3`.

## Internal → Alien Biomes

| Internal | Intent | T / moisture / aux | AB family | Typical tiles |
|----------|--------|--------------------|-----------|----------------|
| `arctic` | Ice, little vegetation | -12 / 0.55 / 0.35 | frozen | `frozen-snow-*` (ice 5–9 in old lake beds) |
| `tundra` | Cold grass, many trees | 8 / 0.75 / 0.25 | vegetation | `vegetation-green-grass-*`, turquoise |
| `wet` | Very moist green (channels later) | 28 / 0.95 / 0.30 | vegetation | `vegetation-green-grass-*` |
| `default` | Classic Factorio start | 38 / 0.72 / 0.35 | vegetation | `vegetation-green-grass-*` |
| `verdant` | Colorful, full of life | 68 / 0.88 / 0.82 | vegetation | yellow / orange / red / purple grass |
| `desert` | Sand, no trees or lakes | 78 / 0.18 / 0.12 | mineral **sand** | `mineral-tan-sand-*`, `mineral-cream-sand-*` |
| `mercurial` | Scorched rock | 128 / 0.08 / 0.20 | volcanic | `volcanic-orange-heat-*` |

**Desert gotcha (playtest):** If `aux` is left to Alien Biomes’ noise, the same dry band can roll `mineral-purple-sand-*` and look nothing like a desert. We now **pin aux** per climate.

**Swap path:** add another table (e.g. `vanilla = { tiles = ... }`) and a `provider` switch. Map gen should keep reading internal climate names only.
