-- Point Nauvis at our Y-based climate. Do not replace the global "temperature"
-- prototype, so other planets (if Space Age is enabled later) keep their own expressions.

local nauvis = data.raw.planet and data.raw.planet.nauvis
if not nauvis or not nauvis.map_gen_settings then
  error("latitudinal-biomes: expected data.raw.planet.nauvis.map_gen_settings")
end

local names = nauvis.map_gen_settings.property_expression_names or {}
names.temperature = "lb_temperature"
names.moisture = "lb_moisture"
names.aux = "lb_aux"
names.elevation = "lb_elevation"
nauvis.map_gen_settings.property_expression_names = names

-- Gate tree placement by latitude. Do not delete prototypes (saves / other mods).
for _, tree in pairs(data.raw.tree) do
  local autoplace = tree.autoplace
  if autoplace and type(autoplace.probability_expression) == "string" then
    autoplace.probability_expression = "(" .. autoplace.probability_expression .. ") * lb_tree_multiplier"
  end
end

-- Arctic: do not place liquid water. Low-elevation basins stay, so frozen ice/snow tiles can fill them.
-- Desert/mercurial still use the elevation lift (lb_arid); do not freeze those bands.
local liquid_water_tiles = {
  "water",
  "deepwater",
  "water-shallow",
  "water-mud",
  "water-green",
  "deepwater-green",
}
for _, name in ipairs(liquid_water_tiles) do
  local tile = data.raw.tile[name]
  local autoplace = tile and tile.autoplace
  if autoplace and type(autoplace.probability_expression) == "string" then
    -- Fade liquid water out as lb_frozen rises (400 beats water_base influence 100–200).
    autoplace.probability_expression = "(" .. autoplace.probability_expression .. ") - 400 * lb_frozen"
  end
end
