-- Order matters: colorscheme and snacks first, blink.cmp before LSP.
vim.cmd.colorscheme("tokyonight-night")
require("nvim-web-devicons").setup({})
require("plugins.snacks")

require("which-key").setup({
    preset = "helix",
    defaults = {},
    spec = {
        {
            mode = { "n", "x" },
            { "<leader>b", group = "misc" },
            { "<leader>g", group = "Goto" },
            { "<leader>h", group = "git" },
            { "<leader>s", group = "search" },
            { "<leader>v", group = "splits" },
        },
    },
})

vim.keymap.set("n", "<leader>bt", vim.cmd.UndotreeToggle, { desc = "UndotreeToggle" })

require("bufferline").setup({})
vim.keymap.set("n", "<C-n>", ":bn<CR>")
vim.keymap.set("n", "<C-p>", ":bp<CR>")
vim.keymap.set("n", "<C-o>", ":bd<CR>")

require("fzf-lua").setup({})

require("oil").setup({
    columns = { "icon" },
    view_options = {
        show_hidden = true,
    },
})
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open Parent Directory" })

require("nvim_comment").setup({ create_mappings = false })
vim.keymap.set({ "n", "v" }, "<leader>/", ":CommentToggle<CR>", { desc = "Toggle Comment" })

require("plugins.blink")
require("plugins.conform")
-- require("plugins.dap")
require("plugins.flash")
require("plugins.gitsigns")
require("plugins.harpoon")
require("plugins.lint")
require("plugins.mini")
require("plugins.noice")
require("plugins.nvim-lsp")
require("plugins.telescope")
require("plugins.todo-comments")
require("plugins.treesitter")
