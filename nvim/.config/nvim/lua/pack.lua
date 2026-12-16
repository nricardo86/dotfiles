-- Plugin list, managed by the built-in vim.pack (see :help vim.pack)
--   update:  :lua vim.pack.update()          review the changes, then :write to apply
--   remove:  delete it from the list below, restart, :lua vim.pack.del({ "name" })
-- Exact revisions are saved in nvim-pack-lock.json: commit it.

local function gh(repo)
    return "https://github.com/" .. repo
end

-- Build steps. Must be registered before vim.pack.add()
local make_targets = {
    ["LuaSnip"] = { "make", "install_jsregexp" },
    ["telescope-fzf-native.nvim"] = { "make" },
}

vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("pack-build", { clear = true }),
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if kind ~= "install" and kind ~= "update" then
            return
        end

        local cmd = make_targets[name]
        if cmd and vim.fn.executable("make") == 1 then
            local res = vim.system(cmd, { cwd = ev.data.path, text = true }):wait()
            if res.code ~= 0 then
                vim.notify("Build failed for " .. name .. ":\n" .. (res.stderr or ""), vim.log.levels.ERROR)
            end
        elseif name == "nvim-treesitter" then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({
    { src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },
    { src = gh("akinsho/bufferline.nvim"), version = vim.version.range("*") },
    gh("Exafunction/codeium.nvim"),
    gh("stevearc/conform.nvim"),
    gh("j-hui/fidget.nvim"),
    gh("folke/flash.nvim"),
    gh("rafamadriz/friendly-snippets"),
    gh("junegunn/fzf"),
    gh("ibhagwan/fzf-lua"),
    gh("lewis6991/gitsigns.nvim"),
    { src = gh("ThePrimeagen/harpoon"), version = "harpoon2" },
    gh("folke/lazydev.nvim"),
    { src = gh("L3MON4D3/LuaSnip"), version = vim.version.range("2.*") },
    gh("mason-org/mason-lspconfig.nvim"),
    gh("WhoIsSethDaniel/mason-tool-installer.nvim"),
    gh("mason-org/mason.nvim"),
    gh("nvim-mini/mini.ai"),
    gh("nvim-mini/mini.nvim"),
    gh("nvim-mini/mini.pairs"),
    gh("nvim-mini/mini.surround"),
    gh("folke/noice.nvim"),
    gh("MunifTanjim/nui.nvim"),
    gh("terrortylor/nvim-comment"),
    gh("mfussenegger/nvim-lint"),
    gh("neovim/nvim-lspconfig"),
    gh("rcarriga/nvim-notify"),
    { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
    gh("nvim-tree/nvim-web-devicons"),
    gh("stevearc/oil.nvim"),
    gh("nvim-lua/plenary.nvim"),
    gh("folke/snacks.nvim"),
    gh("nvim-telescope/telescope-fzf-native.nvim"),
    gh("nvim-telescope/telescope-ui-select.nvim"),
    { src = gh("nvim-telescope/telescope.nvim"), version = "0.1.x" },
    gh("folke/todo-comments.nvim"),
    gh("folke/tokyonight.nvim"),
    gh("Wansmer/treesj"),
    gh("mbbill/undotree"),
    gh("christoomey/vim-tmux-navigator"),
    gh("folke/which-key.nvim"),
}, { confirm = false })
