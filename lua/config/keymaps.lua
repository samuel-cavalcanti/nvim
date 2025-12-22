vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- desable Arrows insert mode
-- vim.keymap.set("i", "<Up>", "<Nop>")
-- vim.keymap.set("i", "<Down>", "<Nop>")
-- vim.keymap.set("i", "<Left>", "<Nop>")
-- vim.keymap.set("i", "<Right>", "<Nop>")


-- disable arrows normal mode
-- vim.keymap.set("n", "<Up>", "<Nop>")
-- vim.keymap.set("n", "<Down>", "<Nop>")
-- vim.keymap.set("n", "<Left>", "<Nop>")
-- vim.keymap.set("n", "<Right>", "<Nop>")

-- Ctrl + s: save the file
vim.keymap.set("n", "<C-s>", "<Esc>:write!<Esc>")
--
-- Pressing Space + p will paste the content without losing it
vim.keymap.set("x", "<leader>p", [["_dP]])


-- moving through window fast
vim.keymap.set("n", "<leader>k", "<C-w>k")
vim.keymap.set("n", "<leader>j", "<C-w>j")
vim.keymap.set("n", "<leader>h", "<C-w>h")
vim.keymap.set("n", "<leader>l", "<C-w>l")

-- map double ESC to exit terminal-mode
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]])

-- closing window
vim.keymap.set("n", "<Esc><Esc>", "ZZ")


vim.api.nvim_create_autocmd('LspAttach', {
        desc = 'LSP actions',
        callback = function(event)
                local opts = { buffer = event.buf }

                -- these will be buffer-local keybindings
                -- because they only work if you have an active language server

                -- vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
                -- vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
                -- vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
                -- vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
                -- vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
                -- vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
                -- vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
                vim.keymap.set('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
                vim.keymap.set({ 'n', 'x' }, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
                vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
        end

})
