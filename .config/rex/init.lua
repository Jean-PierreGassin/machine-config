-- Rex config, migrated from Ghostty (~/.config/ghostty/config) and WezTerm (~/.config/wezterm/wezterm.lua).
-- Where both bound the same key, Ghostty's line was kept.

-- Prefix ctrl+a: pressing it twice sends ctrl+a to the program.
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Splits (ghostty:38-39)
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })

-- Pane focus (ghostty:42-49)
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>left", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>down", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>up", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>right", "pane.focus", { direction = "right" })

-- Zoom and close (ghostty:58-59)
rex.bind("ctrl+a>m", "pane.zoom")
rex.bind("ctrl+a>x", "pane.close")

-- Tabs (ghostty:62-73)
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+a>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+a>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+a>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+a>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+a>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+a>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+a>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+a>9", "client.tab.goto", { index = 9 })

rex.action{
  name  = "new_agent",
  title = "New Agent",
  args  = { command = "string?" },
  run   = function(ctx, args)
    local terminal = "com.superlogical.terminal"
    local pane = rex.block.call(terminal, "process", { block_id = ctx.block_id }) or {}
    local _, err = rex.session.new_window{
      layout = rex.layout.block{
        flavor  = terminal .. ".shell",
        options = { command = { args.command or "claude" }, cwd = (pane.foreground or {}).cwd },
      },
    }
    if err ~= nil then error(err, 0) end
  end,
}
rex.bind("ctrl+a>a", "new_agent")
