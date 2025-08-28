local which_key = require "which-key"
local builtin = require('telescope.builtin')

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('user_lsp_attach', { clear = true }),
    callback = function(event)
        local opts = { buffer = event.buf }

        which_key.add({
            { "gd", vim.lsp.buf.definition, desc = "Go to definition", buffer = event.buf },
            { "gl", vim.diagnostic.open_float, desc = "Open diagnostic float", buffer = event.buf },
            { "K", vim.lsp.buf.hover, desc = "Show hover information", buffer = event.buf },
            { "<leader>l", group = "LSP", buffer = event.buf },
            { "<leader>la", vim.lsp.buf.code_action, desc = "Code action", buffer = event.buf },
            { "<leader>lr", vim.lsp.buf.references, desc = "References", buffer = event.buf },
            { "<leader>ln", vim.lsp.buf.rename, desc = "Rename", buffer = event.buf },
            { "<leader>lw", vim.lsp.buf.workspace_symbol, desc = "Workspace symbol", buffer = event.buf },
            { "<leader>ld", vim.diagnostic.open_float, desc = "Open diagnostic float", buffer = event.buf },
            { "[d", vim.diagnostic.goto_next, desc = "Go to next diagnostic", buffer = event.buf },
            { "]d", vim.diagnostic.goto_prev, desc = "Go to previous diagnostic", buffer = event.buf },
        })

        -- vim.keymap.set('n', 'gd', function() vim.lsp.buf.definition() end, opts)
        -- vim.keymap.set('n', 'K', function() vim.lsp.buf.hover() end, opts)
        -- vim.keymap.set('n', '<leader>vws', function() vim.lsp.buf.workspace_symbol() end, opts)
        -- vim.keymap.set('n', '<leader>vd', function() vim.diagnostic.open_float() end, opts)
        -- vim.keymap.set('n', '[d', function() vim.diagnostic.goto_next() end, opts)
        -- vim.keymap.set('n', ']d', function() vim.diagnostic.goto_prev() end, opts)
        -- vim.keymap.set('n', '<leader>lca', function() vim.lsp.buf.code_action() end, opts)
        -- vim.keymap.set('n', '<leader>lrr', function() vim.lsp.buf.references() end, opts)
        -- vim.keymap.set('n', '<leader>lrn', function() vim.lsp.buf.rename() end, opts)
        -- vim.keymap.set('i', '<C-h>', function() vim.lsp.buf.signature_help() end, opts)

        -- https://www.mitchellhanberg.com/modern-format-on-save-in-neovim/
        vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = event.buf,
            callback = function()
                vim.lsp.buf.format { async = false, id = event.data.client_id }
            end

        })
        vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
            callback = function()
                if vim.bo.modified and not vim.bo.readonly and vim.fn.expand("%") ~= "" and vim.bo.buftype == "" then
                    vim.api.nvim_command('silent update')
                end
            end,
        })
    end,
})

which_key.add({
    { "<leader>e", ':NvimTreeToggle<CR>', desc = "Open file explorer" },
    { "<leader>p", "\"_dP", desc = "Paste without overwrite" },
    { "<leader>/", "<Plug>(comment_toggle_linewise_current)", desc = "Toggle comment" },
    { "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], desc = "Search and replace word under cursor" },
    { "<leader>cc", ":ClaudeCode<CR>", desc = 'Open Claude Code' },
    { "<leader>w", ":w<cr>", desc = "Save file" },
    { "J", "mzJ`z", desc = "Join lines and keep cursor position" },
    { "<C-d>", "<C-d>zz", desc = "Half page down and center" },
    { "<C-u>", "<C-u>zz", desc = "Half page up and center" },
    { "n", "nzzzv", desc = "Next search result and center" },
    { "N", "Nzzzv", desc = "Previous search result and center" },
    { "Q", "<nop>", desc = "Disable Ex mode" },
})

-- vim.keymap.set("n", "<leader>e", vim.cmd.Ex)
-- vim.keymap.set("n", "J", "mzJ`z")       -- Keep cursor in same position on line join
-- vim.keymap.set("n", "<C-d>", "<C-d>zz") -- Keep cursor in middle on half page jump down
-- vim.keymap.set("n", "<C-u>", "<C-u>zz") -- Keep cursor in middle on half page jump down
-- vim.keymap.set("n", "n", "nzzzv")       -- Keep searched term in middle
-- vim.keymap.set("n", "N", "Nzzzv")       -- Keep reverse searched term in middle
-- vim.keymap.set("n", "Q", "<nop>")       --- Just undo capital Q support
-- vim.keymap.set("n", "<leader>/", "<Plug>(comment_toggle_linewise_current)")
-- vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
-- vim.keymap.set("n", "<leader>t", ":Today<CR>")

-- Telescope Commandvim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
--   callback = function()
--     if vim.bo.modified and not vim.bo.readonly and vim.fn.expand("%") ~= "" and vim.bo.buftype == "" then
--       vim.api.nvim_command('silent update')
--     end
--   end,
-- })s

which_key.add({
    { "<leader>f", group = "Find" },
    { "<leader>ff", builtin.find_files, desc = "Find files" },
    { "<leader>fg", builtin.git_files, desc = "Find git files" },
    { "<leader>fl", builtin.live_grep, desc = "Live grep" },
    { ";", builtin.buffers, desc = "Find buffers" },
})

-- vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
-- vim.keymap.set('n', '<leader>fg', builtin.git_files, {})
-- vim.keymap.set('n', '<leader>fl', builtin.live_grep, {})
-- vim.keymap.set('n', ';', builtin.buffers, {})



-- Use move command while highlighted to move text
-- vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
-- vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- vim.keymap.set("v", "<leader>/", "<Plug>(comment_toggle_linewise_visual)")

which_key.add({
    { "J", ":m '>+1<CR>gv=gv", desc = "Move selection down", mode = "v" },
    { "K", ":m '<-2<CR>gv=gv", desc = "Move selection up", mode = "v" },
    { "<leader>/", "<Plug>(comment_toggle_linewise_visual)", desc = "Toggle comment", mode = "v" },
})

--- Don't overwrite pastes in visual mode
-- vim.keymap.set("x", "<leader>p", "\"_dP")


-- Format command
-- vim.keymap.set("n", "<leader>f", function()
-- vim.lsp.buf.format()
-- end)

-- insert commands
vim.keymap.set('i', '<Right>', '<Right>', { noremap = true }) -- Make the right arrow behave normally in insert mode
vim.keymap.set('i', 'jj', "<Esc>", { noremap = false })
