vim.g.mapleader = " "

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- filter which-key warnings
local orig_notify = vim.notify
vim.notify = function(msg, level, opts)
    if msg:match("which%-key") and level == vim.log.levels.WARN then
        return
    end
    orig_notify(msg, level, opts)
end
require("safegergis.lazy_init")
require("safegergis.set")
require("safegergis.remap")
