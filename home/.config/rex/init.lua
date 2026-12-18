-- Rex config

-- leader key
local leader = "ctrl+cmd+"

-- Panes — focus
rex.bind(leader .. "o", "pane.focus_next")
rex.bind(leader .. "shift+o", "pane.focus_previous")
rex.bind(leader .. "enter", "pane.zoom")

-- Panes — resize
rex.bind(leader .. "up", "pane.resize", { direction = "up" })
rex.bind(leader .. "down", "pane.resize", { direction = "down" })
rex.bind(leader .. "left", "pane.resize", { direction = "left" })
rex.bind(leader .. "right", "pane.resize", { direction = "right" })

-- Panes — balance
rex.bind(leader .. "=", "pane.balance")

-- Copy mode
rex.bind(leader .. "y", "pane.copy_mode.enter")

-- Tabs — reorder
rex.bind(leader .. "shift+,", "client.tab.move", { direction = "backward" })
rex.bind(leader .. "shift+.", "client.tab.move", { direction = "forward" })

-- Tabs — rename (ctrl+cmd)
rex.bind(leader .. "l", "client.tab.rename")


-- Sessions (ctrl+cmd)
rex.bind(leader .. "s", "session.switch")
rex.bind(leader .. "space", "session.switch")
rex.bind(leader .. "c", "session.new")
rex.bind(leader .. "n", "session.next")
rex.bind(leader .. "p", "session.previous")
rex.bind(leader .. "r", "session.rename")

-- Switch to Nth session
rex.action{
    name = "jump_session",
    title = "Jump to Session by Index",
    run = function(ctx, args)
        local res = rex.call("session.list")
        local s = res and res.sessions and res.sessions[args.index]
        if s then
            rex.client.queue("session.select", { session_id = s.session_id })
        end
    end,
}
for i = 1, 9 do
    rex.bind(leader .. i, "jump_session", { index = i })
end

-- Sessions — focus history (ctrl+cmd, browser-style back/forward)
rex.bind(leader .. "b", "client.navigate.back")
rex.bind(leader .. "shift+b", "client.navigate.forward")

-- Config reload
rex.bind("cmd+r", "client.config.reload")
