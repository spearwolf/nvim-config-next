-- Neovide-artiger Cursor-Schweif fürs Terminal. Neovide animiert selbst (siehe
-- neovide_cursor_vfx_mode in init.lua), dort bleibt das Plugin aus.
if vim.g.neovide then
  return
end

require("smear_cursor").setup({
  smear_between_buffers = true,
  smear_between_neighbor_lines = true,
  smear_insert_mode = true,
  -- "Faster smear"-Preset aus dem README: der Cursor kommt schneller an, der Schweif bleibt
  stiffness = 0.8,
  trailing_stiffness = 0.6,
  stiffness_insert_mode = 0.7,
  trailing_stiffness_insert_mode = 0.7,
  damping = 0.95,
  damping_insert_mode = 0.95,
  distance_stop_animating = 0.5,
})
