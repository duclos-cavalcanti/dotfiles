local vim = vim

-- rex backend (nvim in a Rex block), via the `rex` CLI. Scope = a Rex session:
-- find claude blocks in the *current* session and send to one (or to the block
-- :AgenticRegister pinned). Same interface as agentic.tmux / agentic.wezterm:
-- noun, current_scope, claude_panes, send.
--
-- `rex` inherits nvim's REX_SERVER/REX_BLOCK, so every call targets the right
-- server without -S.
local M = {}

M.noun = "session"

local function run(cmd, stdin)
    local out = vim.fn.system(cmd, stdin)
    if vim.v.shell_error ~= 0 then return nil end
    return out
end

local function decode(out)
    if not out then return nil end
    local ok, v = pcall(vim.json.decode, out)
    return ok and v or nil
end

-- The Rex session nvim's block is in, or nil if nvim isn't inside Rex.
function M.current_scope()
    if (vim.env.REX_BLOCK or "") == "" then return nil end
    local who = decode(run({ "rex", "whoami", "--json" }))
    return who and who.session_id or nil
end

-- Claude blocks within a session (across its windows). Rex has no
-- foreground-command field on `block ls`, so ask each block's `process`
-- method: its `foreground` is the block's foreground process group. claude is a
-- TUI, so it holds the foreground even while running tool subprocesses.
function M.claude_panes(session)
    local list = decode(run({ "rex", "block", "ls", "-s", session, "--json" }))
    if not list or not list.blocks then return {} end

    local targets = {}
    for _, b in ipairs(list.blocks) do
        local id = b.block_id
        local proc = decode(run({ "rex", "block", "call", "-b", id, "process" }))
        local fg = proc and proc.foreground
        if fg and fg.name == "claude" then
            local cwd = fg.cwd or ""
            local name = (cwd ~= "" and vim.fn.fnamemodify(cwd, ":~")) or (b.label or "claude")
            local short = id:gsub("^block:", ""):sub(1, 8)
            table.insert(targets, {
                id = id,
                pane = id,
                scope = session,
                label = string.format("%s  (%s)", name, short),
            })
        end
    end
    return targets
end

function M.send(target, text, press_enter)
    local id = target.pane
    -- `rex send` reads stdin when TEXT is omitted and adds no newline.
    if not run({ "rex", "send", "-b", id }, text) then return end
    if press_enter then
        run({ "rex", "send-key", "-b", id, "enter" })
    end
    run({ "rex", "block", "focus", id })
end

return M
