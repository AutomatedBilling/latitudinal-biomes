-- Latitude is map Y. Negative Y is north. Spawn (y = 0) is the middle of the default band.
-- Climate identity lives in biome-catalog.lua.
-- Band edges share one noisy warp so lakes, ice, and tile climate meander together.
-- Blend *width* is also noisy so some stretches of a front are long and some are tight.

local catalog = require("prototypes/biome-catalog")

local chunks_per_band = settings.startup["latitudinal-biomes-chunks-per-band"].value
local hard_borders = settings.startup["latitudinal-biomes-hard-borders"].value
local H = chunks_per_band * 32
local climates = catalog.climates
local band_edges = catalog.band_edges

-- At 32 chunks/band (H = 1024): ~330 tile mean blend, locally ~165–660 tiles.
-- Hard borders still scales with H (no 16-tile cap) so a leftover "on" setting is playable.
local base_blend_tiles
if hard_borders then
  base_blend_tiles = math.max(64, math.floor(H * 0.14))
else
  base_blend_tiles = math.max(96, math.floor(H * 0.32))
end
local meander_tiles = math.max(48, math.floor(H * 0.18))
local detail_tiles = math.max(24, math.floor(H * 0.05))

local function field_ranges(field)
  local ranges = {}
  local start_t = nil
  local lo = -1e9
  local function consider(t_lo, climate)
    if climates[climate][field] == 1 then
      if not start_t then
        start_t = t_lo
      end
    elseif start_t then
      table.insert(ranges, { from = start_t, to = t_lo })
      start_t = nil
    end
  end
  for _, edge in ipairs(band_edges) do
    consider(lo, edge.climate)
    lo = edge.t
  end
  consider(lo, "arctic")
  if start_t then
    table.insert(ranges, { from = start_t, to = 1e9 })
  end
  return ranges
end

local function soft_range_mask(t_expr, ranges)
  local expr = "0"
  for _, r in ipairs(ranges) do
    local piece = string.format(
      "(clamp((%s - %s) / lb_blend_t, 0, 1) * clamp((%s - %s) / lb_blend_t, 0, 1))",
      t_expr,
      r.from,
      r.to,
      t_expr
    )
    expr = "max(" .. expr .. ", " .. piece .. ")"
  end
  return expr
end

local function interpolating(t_expr, field)
  local segments = {}
  for _, edge in ipairs(band_edges) do
    table.insert(segments, { t_end = edge.t, value = climates[edge.climate][field] })
  end
  table.insert(segments, { t_end = 1e9, value = climates.arctic[field] })

  local expr = tostring(segments[#segments].value)
  for i = #segments - 1, 1, -1 do
    expr = string.format(
      "lerp(%s, %s, clamp(((%s) - (%s) + 0.5 * lb_blend_t) / lb_blend_t, 0, 1))",
      tostring(segments[i].value),
      expr,
      t_expr,
      tostring(segments[i].t_end)
    )
  end
  return expr
end

local t_warp = "lb_t_warp"
local temp_expr = interpolating(t_warp, "temperature")
local moist_expr = interpolating(t_warp, "moisture")
local aux_expr = interpolating(t_warp, "aux")
local arid_expr = soft_range_mask(t_warp, field_ranges("arid"))
local frozen_expr = soft_range_mask(t_warp, field_ranges("frozen"))
local trees_lat = interpolating(t_warp, "trees")
local trees_expr = "(" .. trees_lat .. ") * clamp((distance - 16) / 48, 0, 1)"

data:extend({
  {
    type = "noise-expression",
    name = "lb_band_height",
    expression = tostring(H),
  },
  {
    type = "noise-expression",
    name = "lb_t",
    expression = "y / lb_band_height",
  },
  {
    type = "noise-expression",
    name = "lb_meander",
    expression = "clamp(multioctave_noise{x = x, y = y, persistence = 0.72, seed0 = map_seed, seed1 = 94, octaves = 4, input_scale = 1/640, output_scale = 1}, -1, 1)",
  },
  {
    type = "noise-expression",
    name = "lb_detail",
    expression = "clamp(multioctave_noise{x = x, y = y, persistence = 0.55, seed0 = map_seed, seed1 = 96, octaves = 3, input_scale = 1/96, output_scale = 1}, -1, 1)",
  },
  {
    type = "noise-expression",
    name = "lb_width_noise",
    expression = "clamp(multioctave_noise{x = x, y = y, persistence = 0.7, seed0 = map_seed, seed1 = 95, octaves = 3, input_scale = 1/400, output_scale = 1}, -1, 1)",
  },
  {
    type = "noise-expression",
    name = "lb_t_warp",
    expression = "lb_t + (" .. tostring(meander_tiles) .. " / lb_band_height) * lb_meander + (" .. tostring(detail_tiles) .. " / lb_band_height) * lb_detail",
  },
  {
    type = "noise-expression",
    name = "lb_blend_t",
    -- Mean base_blend_tiles/H; locally 0.5× to 2.0× so some fronts are long, some tight.
    expression = "(" .. tostring(base_blend_tiles) .. " / lb_band_height) * (0.5 + 1.5 * (0.5 + 0.5 * lb_width_noise))",
  },
  {
    type = "noise-expression",
    name = "lb_temperature",
    intended_property = "temperature",
    expression = temp_expr,
  },
  {
    type = "noise-expression",
    name = "lb_moisture",
    intended_property = "moisture",
    expression = moist_expr,
  },
  {
    type = "noise-expression",
    name = "lb_aux",
    intended_property = "aux",
    expression = aux_expr,
  },
  {
    type = "noise-expression",
    name = "lb_arid",
    expression = arid_expr,
  },
  {
    type = "noise-expression",
    name = "lb_frozen",
    expression = frozen_expr,
  },
  {
    type = "noise-expression",
    name = "lb_tree_multiplier",
    expression = trees_expr,
  },
  {
    type = "noise-expression",
    name = "lb_elevation",
    intended_property = "elevation",
    expression = "elevation_nauvis + 80 * lb_arid",
  },
})
