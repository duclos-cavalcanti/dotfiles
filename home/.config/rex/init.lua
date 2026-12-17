-- Rex config — migrated from tmux, Ghostty and WezTerm.

-- ctrl+cmd: the shared pane-control chord (from WezTerm/Ghostty).
local cc = "ctrl+cmd+"

-- Panes — zoom & focus (ctrl+cmd, from WezTerm)
rex.bind(cc .. "o", "pane.focus_previous")
rex.bind(cc .. "shift+o", "pane.focus_next")

rex.bind(cc .. "enter", "pane.zoom")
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

-- Sessions (ctrl+cmd)
rex.bind(cc .. "s", "session.switch")  -- show/switch open sessions
rex.bind(cc .. "n", "session.new")     -- new session
rex.bind(cc .. "r", "session.rename")  -- rename session

-- Jump to the Nth session by position (ctrl+cmd+1..9). No index action exists,
-- so look up the id from the ordered list and hand it to the client's select.
for i = 1, 9 do
    rex.bind(cc .. i, function()
        local res = rex.call("session.list")
        local s = res and res.sessions and res.sessions[i]
        if s then rex.client.queue("session.select", { session_id = s.session_id }) end
        return true
    end)
end

-- Sessions — focus history (ctrl+cmd, browser-style back/forward)
rex.bind(cc .. "b", "client.navigate.back")
rex.bind(cc .. "shift+b", "client.navigate.forward")

-- Tabs — rename (ctrl+cmd)
rex.bind(cc .. "t", "client.tab.rename")

-- Config reload (cmd+r, from WezTerm)
rex.bind("cmd+r", "client.config.reload")
