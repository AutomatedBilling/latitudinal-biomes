-- Internal climates vs the current tile provider (Alien Biomes).
-- Swap `provider` / `alien_biomes` when we add our own tiles or another mod.
--
-- Alien Biomes places tiles from three axes (see biome-axes.lua / biome-spec.lua):
--   temperature  ~ -50..150   frozen < 0, mineral/vegetation 0..100, volcanic > 100
--   moisture     0..1         sand < 0.4, dirt ~0.4-0.6, grass > 0.6
--   aux          0..1         color: low = tan/green/orange, high = purple/red/blue
--
-- Tile names look like: vegetation-green-grass-1, mineral-tan-sand-2, volcanic-orange-heat-1, frozen-snow-3

local catalog = {
  provider = "alien-biomes",
  provider_mod = "alien-biomes",
}

-- t = y / band_height. Spawn is t = 0, middle of default. Else after last edge = arctic.
catalog.band_edges = {
  { t = -3.5, climate = "arctic" },
  { t = -2.5, climate = "tundra" },
  { t = -1.5, climate = "wet" },
  { t = 0.5, climate = "default" },
  { t = 1.5, climate = "verdant" },
  { t = 2.5, climate = "desert" },
  { t = 4.5, climate = "mercurial" }, -- 2x equatorial width
  { t = 5.5, climate = "desert" },
  { t = 6.5, climate = "verdant" },
  { t = 7.5, climate = "default" },
  { t = 8.5, climate = "wet" },
  { t = 9.5, climate = "tundra" },
  { t = 10.5, climate = "arctic" },
}

catalog.climates = {
  arctic = {
    temperature = -12,
    moisture = 0.55,
    aux = 0.35,
    arid = 0,
    frozen = 1,
    trees = 0.12,
    alien_biomes = {
      family = "frozen",
      tiles = { "frozen-snow-0", "frozen-snow-1", "frozen-snow-2", "frozen-snow-3", "frozen-snow-4" },
      ice_tiles = { "frozen-snow-5", "frozen-snow-6", "frozen-snow-7", "frozen-snow-8", "frozen-snow-9" },
      why = "distribution_temperature 0.00-0.25 of [-50,150] => temp below 0. Liquid water tiles are gated off so ice/snow fill former lakes.",
    },
  },
  tundra = {
    temperature = 8,
    moisture = 0.75,
    aux = 0.25,
    arid = 0,
    frozen = 0,
    trees = 1.6,
    alien_biomes = {
      family = "vegetation",
      tiles = { "vegetation-turquoise-grass-1", "vegetation-green-grass-1", "vegetation-green-grass-2" },
      why = "Just above freeze so not snow; high moisture + low aux => cold green/turquoise grass and trees.",
    },
  },
  wet = {
    temperature = 28,
    moisture = 0.95,
    aux = 0.3,
    arid = 0,
    frozen = 0,
    trees = 1.0,
    alien_biomes = {
      family = "vegetation",
      tiles = { "vegetation-green-grass-1", "vegetation-green-grass-2", "vegetation-green-grass-3" },
      why = "High moisture grass. Water channels are a stretch goal; lakes still come from elevation.",
    },
  },
  default = {
    temperature = 38,
    moisture = 0.72,
    aux = 0.35,
    arid = 0,
    frozen = 0,
    trees = 1.0,
    alien_biomes = {
      family = "vegetation",
      tiles = { "vegetation-green-grass-1", "vegetation-green-grass-2", "vegetation-green-grass-3", "vegetation-green-grass-4" },
      why = "vegetation_a 0.2-0.5 at temp ~20-50, vegetation_b < 0.7, moisture > 0.6 => earth-like green.",
    },
  },
  verdant = {
    temperature = 68,
    moisture = 0.88,
    aux = 0.82,
    arid = 0,
    frozen = 0,
    trees = 1.5,
    alien_biomes = {
      family = "vegetation",
      tiles = {
        "vegetation-yellow-grass-1",
        "vegetation-orange-grass-1",
        "vegetation-red-grass-1",
        "vegetation-violet-grass-1",
        "vegetation-purple-grass-1",
      },
      why = "Warmer vegetation_a (yellow/orange) and high aux (vegetation_b > 0.7) for red/violet/purple.",
    },
  },
  desert = {
    -- Moisture must stay under 0.4 or AB places dirt/grass instead of sand.
    -- Aux must stay under ~0.3 or mineral_b picks purple/red sand instead of tan.
    temperature = 78,
    moisture = 0.18,
    aux = 0.12,
    arid = 1,
    frozen = 0,
    trees = 0,
    alien_biomes = {
      family = "mineral",
      tiles = { "mineral-tan-sand-1", "mineral-tan-sand-2", "mineral-tan-sand-3", "mineral-cream-sand-1", "mineral-cream-sand-2" },
      avoid = { "mineral-purple-sand-*", "mineral-violet-sand-*", "mineral-aubergine-sand-*", "vegetation-*-grass-*" },
      why = "mineral sand variants at moisture 0.0-0.4; low aux => tan/cream, not alien purple.",
    },
  },
  mercurial = {
    temperature = 128,
    moisture = 0.08,
    aux = 0.2,
    arid = 1,
    frozen = 0,
    trees = 0,
    alien_biomes = {
      family = "volcanic",
      tiles = { "volcanic-orange-heat-1", "volcanic-orange-heat-2", "volcanic-orange-heat-3" },
      why = "distribution_temperature 0.75-1.0 => temp 100-150. Low aux => orange volcanic, not blue/purple.",
    },
  },
}

return catalog
