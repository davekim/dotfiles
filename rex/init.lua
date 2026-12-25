-- Rex config, ported from tmux.conf. Linked to ~/.config/rex/init.lua.
-- Check with `rex config check`, apply with `rex config reload` or prefix+r.
-- Keys are written unshifted: "shift+." is ">", "shift+," is "<".

local prefix = "ctrl+a"

local function bind(key, action, args)
  rex.bind(prefix .. ">" .. key, action, args)
end

-- same action with or without ctrl held, as in tmux.conf
local function bind_both(key, action, args)
  bind(key, action, args)
  bind("ctrl+" .. key, action, args)
end

-- send a literal prefix to the terminal
bind("a", "pane.send_key", { key = prefix })

-- split panes like vim
bind_both("s", "pane.split", { direction = "down" })
bind_both("v", "pane.split", { direction = "right" })

-- move around panes with hjkl
bind_both("h", "pane.focus.left")
bind_both("j", "pane.focus.down")
bind_both("k", "pane.focus.up")
bind_both("l", "pane.focus.right")

-- resize panes like vim (amount is a percentage of the split)
bind("shift+,", "pane.resize", { direction = "left", amount = 10 })
bind("shift+.", "pane.resize", { direction = "right", amount = 10 })
bind("-", "pane.resize", { direction = "down", amount = 10 })
bind("shift+=", "pane.resize", { direction = "up", amount = 10 })
bind("=", "pane.balance")

-- sessions
bind("shift+c", "session.new")
bind("shift+l", "session.switch")

-- tabs (tmux windows)
bind("c", "client.tab.new")
bind("shift+x", "client.tab.close")

-- tmux defaults
bind("n", "client.tab.next")
bind("p", "client.tab.previous")
bind("z", "pane.zoom")
bind("x", "pane.close")
bind(",", "client.tab.rename")
bind("[", "pane.copy_mode.enter")
for i = 1, 9 do
  bind(tostring(i), "client.tab.goto", { index = i })
end

bind("shift+;", "client.palette.toggle")
bind("r", "client.config.reload")
