-- term.lua: spawn a command in a new split using whichever host we're under.
--
-- Some TUIs (mddog) need a real terminal pane with the Kitty graphics
-- protocol, which nvim's built-in :terminal can't provide. So shell out to
-- the host multiplexer / terminal and let it own the pane.

local M = {}

-- Which host owns our pane? "tmux" takes precedence over "wezterm", since
-- when nested (nvim -> tmux -> wezterm) the pane we live in is a tmux pane.
---@return "tmux"|"wezterm"|nil
function M.host()
    if vim.env.TMUX and vim.env.TMUX ~= "" then return "tmux" end
    if vim.env.WEZTERM_PANE and vim.env.WEZTERM_PANE ~= "" then return "wezterm" end
    return nil
end

-- Open `argv` (command + args) in a vertical (side-by-side) split on the host.
---@param argv string[]
---@return boolean ok
function M.vsplit(argv)
    local host = M.host()
    local cmd
    if host == "tmux" then
        cmd = { "tmux", "split-window", "-h" }
    elseif host == "wezterm" then
        cmd = { "wezterm", "cli", "split-pane", "--right", "--" }
    else
        vim.notify("term: no supported host (need tmux or WezTerm)", vim.log.levels.WARN)
        return false
    end
    vim.list_extend(cmd, argv)
    vim.fn.jobstart(cmd, { detach = true })
    return true
end

return M
