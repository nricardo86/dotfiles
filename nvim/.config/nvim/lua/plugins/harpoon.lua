local harpoon = require("harpoon")

-- Save edits made in the menu (reorder/delete lines) when it is closed
harpoon:setup({ settings = { save_on_toggle = true, sync_on_ui_close = true } })

vim.keymap.set("n", "<leader>a", function()
	harpoon:list():add()
end, { desc = "Add current buffer to Harpoon" })
vim.keymap.set("n", "<leader>e", function()
	harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "display harpoon list" })

for i, key in ipairs({ "<C-q>", "<C-w>", "<C-e>", "<C-r>" }) do
	vim.keymap.set("n", key, function()
		harpoon:list():select(i)
	end, { desc = "Harpoon file " .. i })
end
