local ok, palette = pcall(require, "theme.current")
if not ok then
    return vim.notify("base16: missing lua/theme/current.lua", vim.log.levels.ERROR)
end

require("mini.icons").setup()
require("mini.statusline").setup()
require("mini.tabline").setup()
require("mini.base16").setup({ palette = palette })
