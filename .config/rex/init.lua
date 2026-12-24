-- Rex can't set app settings from this file yet: rex.set doesn't cover them.
-- Until it does, run "Apply App Settings" from the command palette on a new Mac.
-- Import themes/Catppuccin Mocha in Settings > Themes first.
local settings = {
  { "themes.dark.palette", "Catppuccin Mocha" },
  { "terminal.typography.font", "JetBrains Mono" },
  { "terminal.typography.size", 20 },
  { "terminal.cursor.style", "block" },
  { "terminal.cursor.blink", "off" },
  { "terminal.cursor.force", true },
  { "terminal.selection.copy_on_select", true },
}

rex.action({
  name = "apply_app_settings",
  title = "Apply App Settings",
  run = function()
    for _, setting in ipairs(settings) do
      rex.client.queue("client.setting." .. setting[1], { value = setting[2] })
    end
  end,
})

-- Ask for a name when creating a session. Rex picks a random one otherwise.
rex.action({
  name = "new_named_session",
  title = "New Named Session…",
  run = function()
    local name = rex.ui.input({ title = "Session name", confirm = "Create session" })
    if name == nil then
      return
    end

    local session, err = rex.call("session.create", {
      label = name ~= "" and name or nil,
      initial_windows = {
        { layout = rex.layout.block({ flavor = "com.superlogical.terminal.shell" }) },
      },
    })
    if not session then
      rex.log("error", "new_named_session: " .. tostring(err))
      return
    end

    rex.client.queue("session.select", { session_id = session.session_id })
  end,
})

rex.bind("cmd+n", "new_named_session")
