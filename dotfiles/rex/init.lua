rex.bind("cmd+shift+r", "client.config.reload")
rex.bind("ctrl+shift+h", "pane.copy_mode.enter")

rex.mode("resize", { exclusive = true })
rex.bind("ctrl+shift+r", "client.mode.enter", { name = "resize" })
rex.bind("resize/h", "pane.resize", { direction = "left", amount = 10 })
rex.bind("resize/j", "pane.resize", { direction = "down", amount = 10 })
rex.bind("resize/k", "pane.resize", { direction = "up", amount = 10 })
rex.bind("resize/l", "pane.resize", { direction = "right", amount = 10 })
rex.bind("resize/=", "pane.balance")

rex.action({
    name = "apply_config",
    title = "Apply config",
    run = function()
        rex.client.queue("client.theme.import", {
            path = os.getenv("HOME") .. "/.config/rex/themes/Afterglow",
        })
        local value_actions = {
            { "client.setting.terminal.keyboard.option", "left_sends_alt" },
            { "client.setting.notifications.activity.system_notifications", false },
            { "client.setting.terminal.typography.size", 16 },
            { "client.setting.terminal.advanced_fonts.smoothing", true },
            { "client.setting.terminal.typography.font", "Guguru Sans Code" },
            { "client.setting.terminal.advanced_fonts.fallback_fonts", "Symbols Nerd Font Mono" },
            { "client.setting.interface.toolbar.layout", "left" },
            { "client.setting.interface.toolbar.auto_hide_toolbar", "hidden" },
            { "client.setting.interface.inactive_panes.content_opacity", 100 },
            { "client.setting.interface.inactive_panes.surface_opacity", 100 },
            { "client.setting.interface.active_panes.active_border", true },
            { "client.setting.terminal.selection.copy_on_select", true },
            { "client.setting.terminal.scrolling.smooth", true },
            { "client.setting.notifications.activity.sounds", false },
            { "client.setting.notifications.activity.sound_volume", 0 },
        }
        for _, action in ipairs(value_actions) do
            rex.client.queue(action[1], { value = action[2] })
        end
    end,
})
