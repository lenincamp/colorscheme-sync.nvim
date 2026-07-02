local alacritty = require("colorscheme-sync.adapters.alacritty")
local common = require("colorscheme-sync.adapters.common")

local M = {}

local COLORS_SECTION = "colors"

function M.sync(ctx)
  local colors = alacritty.terminal_primary_colors(ctx)
  local path = ctx.config and ctx.config.rio_config_path
    or vim.fn.expand("~/.config/rio/config.toml")
  local content = common.read_text_file(path)
  if type(content) ~= "string" then return end

  local updated, changed = alacritty.replace_primary_values(content, colors, COLORS_SECTION)
  if changed then
    pcall(common.write_text_file_if_changed, path, updated)
  end
end

return M
