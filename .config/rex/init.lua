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

local function code_folder(home)
  local file = io.open(home .. "/.config/rex/code-folder")
  local named = file and file:read("*l")
  if file then file:close() end
  named = named and named:match("^%s*(.-)%s*$"):gsub("^~", home)
  for _, folder in ipairs({ named or "", home .. "/repos" }) do
    local found = folder ~= "" and io.open(folder .. "/.")
    if found then found:close() return folder end
  end
  return home
end

rex.action{
  name  = "new_agent",
  title = "New Agent",
  args  = { request = "string?", command = "string?" },
  run   = function(ctx, args)
    local terminal = "com.superlogical.terminal"
    local pane = rex.block.call(terminal, "process", { block_id = ctx.block_id }) or {}
    local request, why = args.request, nil
    if request == nil then
      request, why = rex.ui.input{ title = "New chat", placeholder = "What should it do?", confirm = "Start" }
    end
    if why == "cancelled" or why == "timeout" then return end
    if request == nil then error("No text box: " .. tostring(why), 0) end
    local command = { args.command or "claude" }
    if request:match("%S") then command = { command[1], "--", request } end
    local home, cwd = os.getenv("HOME"), (pane.foreground or {}).cwd
    if home and (cwd == nil or cwd:gsub("/$", "") == home) then cwd = code_folder(home) end
    local _, err = rex.session.new_window{
      layout = rex.layout.block{
        flavor  = terminal .. ".shell",
        options = { command = command, cwd = cwd, interactive = true },
      },
    }
    if err ~= nil then error(err, 0) end
  end,
}
rex.bind("ctrl+a>a", "new_agent")
