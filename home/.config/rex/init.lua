-- Rex config — migrated from tmux, Ghostty and WezTerm.

-- ctrl+cmd: the shared pane-control chord (from WezTerm/Ghostty).
local cc = "ctrl+cmd+"

-- Panes — zoom & focus (ctrl+cmd, from WezTerm)
rex.bind(cc .. "enter", "pane.zoom")
rex.bind("cmd+o", "pane.focus_previous")
rex.bind("shift+cmd+o", "pane.focus_next")
rex.bind(cc .. "k", "pane.focus", { direction = "up" })
rex.bind(cc .. "j", "pane.focus", { direction = "down" })
rex.bind(cc .. "h", "pane.focus", { direction = "left" })
rex.bind(cc .. "l", "pane.focus", { direction = "right" })

-- Panes — resize (ctrl+cmd + arrows)
rex.bind(cc .. "up", "pane.resize", { direction = "up" })
rex.bind(cc .. "down", "pane.resize", { direction = "down" })
rex.bind(cc .. "left", "pane.resize", { direction = "left" })
rex.bind(cc .. "right", "pane.resize", { direction = "right" })

-- Panes — balance (ctrl+cmd+=, from Ghostty)
rex.bind(cc .. "=", "pane.balance")

-- Copy mode (ctrl+cmd+y, from WezTerm)
rex.bind(cc .. "y", "pane.copy_mode.enter")

-- Tabs — reorder (ctrl+shift+cmd, from WezTerm)
rex.bind("ctrl+shift+cmd+,", "client.tab.move", { direction = "backward" })
rex.bind("ctrl+shift+cmd+.", "client.tab.move", { direction = "forward" })

-- Config reload (cmd+r, from WezTerm)
rex.bind("cmd+r", "client.config.reload")
