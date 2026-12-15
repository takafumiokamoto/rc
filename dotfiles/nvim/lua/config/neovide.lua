vim.opt.linespace = -1
vim.keymap.set({ "n", "v" }, "<D-v>", [["+p]], { desc = "Paste from Clipboard" })
vim.keymap.set({ "i", "c" }, "<D-v>", "<C-r>+", { desc = "Paste from Clipboard" })
vim.keymap.set("t", "<D-v>", function()
    vim.api.nvim_paste(vim.fn.getreg("+"), true, -1)
end, { desc = "Paste from Clipboard" })
vim.keymap.set({ "n", "v", "i" }, "<D-a>", "<Esc>ggVG", { desc = "Select All" })
vim.g.neovide_fullscreen = false
local normal_hl = vim.api.nvim_get_hl(0, { name = "Normal" })
local main_color = normal_hl.bg and string.format("#%06x", normal_hl.bg) or "#282c34"
vim.g.neovide_hide_mouse_when_typing = true
vim.g.neovide_title_background_color = main_color
--vim.g.neovide_title_text_color = "white"
vim.g.neovide_title_text_color = main_color
vim.g.neovide_floating_blur_amount_x = 1.0
vim.g.neovide_floating_blur_amount_y = 1.0
vim.g.neovide_input_macos_option_key_is_meta = "only_left"

vim.g.neovide_input_ime = true

vim.g.neovide_padding_top = 0
vim.g.neovide_padding_bottom = 0
vim.g.neovide_padding_right = 0
vim.g.neovide_padding_left = 0
vim.g.neovide_progress_bar_enabled = false
local neovide_animaiton_enable = false
local neovide_animation = function(on)
    if on then
        vim.g.neovide_position_animation_length = 0.15
        vim.g.neovide_cursor_trail_size = 1.0
        vim.g.neovide_cursor_animate_in_insert_mode = true
        vim.g.neovide_cursor_animate_command_line = true
        vim.g.neovide_scroll_animation_far_lines = 1
        vim.g.neovide_cursor_animation_length = 0.15
        vim.g.neovide_cursor_smooth_blink = true
        vim.g.neovide_cursor_vfx_mode = "railgun"
    else
        vim.g.neovide_position_animation_length = 0
        vim.g.neovide_cursor_trail_size = 0
        vim.g.neovide_cursor_animate_in_insert_mode = false
        vim.g.neovide_cursor_animate_command_line = false
        vim.g.neovide_scroll_animation_far_lines = 0
        vim.g.neovide_cursor_animation_length = 0
        vim.g.neovide_cursor_smooth_blink = false
        vim.g.neovide_cursor_vfx_mode = ""
    end
end
neovide_animation(neovide_animaiton_enable)

vim.keymap.set("n", "<leader>na", function()
    neovide_animaiton_enable = not neovide_animaiton_enable
    neovide_animation(neovide_animaiton_enable)
end, { desc = "toggle Neovide Animation" })

vim.g.neovide_scale_factor = 1.0
vim.keymap.set({ "n", "v", "o", "i", "c", "t" }, "<D-=>", function()
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * 1.1
end, { desc = "Zoom In" })
vim.keymap.set({ "n", "v", "o", "i", "c", "t" }, "<D-->", function()
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor / 1.1
end, { desc = "Zoom Out" })
vim.keymap.set({ "n", "v", "o", "i", "c", "t" }, "<D-0>", function()
    vim.g.neovide_scale_factor = 1.0
end, { desc = "Zoom Reset" })
