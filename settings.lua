data:extend({
  {
    type = "int-setting",
    name = "latitudinal-biomes-chunks-per-band",
    setting_type = "startup",
    default_value = 32,
    minimum_value = 1,
    maximum_value = 256,
    order = "a",
  },
  {
    type = "bool-setting",
    name = "latitudinal-biomes-hard-borders",
    setting_type = "startup",
    default_value = false,
    order = "b",
  },
})
