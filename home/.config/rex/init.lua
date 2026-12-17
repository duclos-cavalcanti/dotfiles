-- Rex config, migrated from tmux, Ghostty and WezTerm.

-- tmux (prefix ctrl+a)
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>enter", "pane.zoom")
rex.bind("ctrl+a>j", "session.switch")
rex.bind("ctrl+a>shift+0", "session.next")
rex.bind("ctrl+a>shift+9", "session.previous")
rex.bind("ctrl+a>r", "client.config.reload")

-- tmux repeatable bindings (bind -r)
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+0", "session.next")
rex.bind("repeat/shift+9", "session.previous")

-- WezTerm (won every key shared with Ghostty)
rex.bind("ctrl+cmd+enter", "pane.zoom")
rex.bind("cmd+o", "pane.focus_previous")
rex.bind("shift+cmd+o", "pane.focus_next")
rex.bind("ctrl+cmd+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+cmd+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+cmd+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+cmd+l", "pane.focus", { direction = "right" })
rex.bind("ctrl+cmd+up", "pane.resize", { direction = "up" })
rex.bind("ctrl+cmd+down", "pane.resize", { direction = "down" })
rex.bind("ctrl+cmd+left", "pane.resize", { direction = "left" })
rex.bind("ctrl+cmd+right", "pane.resize", { direction = "right" })
rex.bind("ctrl+shift+cmd+,", "client.tab.move", { direction = "backward" })
rex.bind("ctrl+shift+cmd+.", "client.tab.move", { direction = "forward" })
rex.bind("cmd+r", "client.config.reload")
rex.bind("ctrl+cmd+y", "pane.copy_mode.enter")

-- Ghostty (only key not shared with WezTerm)
rex.bind("ctrl+cmd+=", "pane.balance")

-- Send ctrl+enter to the program as a plain Enter, instead of the CSI-u /
-- kitty-keyboard escape it would otherwise emit.
rex.bind("ctrl+enter", "pane.send_key", { key = "enter" })

-- Override Rex's default cmd+enter (pane.split.auto) with a no-op: the config
-- layer outranks client defaults, and returning true consumes the key, so the
-- pane no longer splits.
rex.bind("cmd+enter", function() return true end)
