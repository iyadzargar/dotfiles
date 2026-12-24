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
