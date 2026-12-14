require("config.lazy")

vim.wo.number = true
vim.wo.numberwidth = 4

vim.bo.tabstop = 2
vim.bo.shiftwidth = 2
vim.bo.softtabstop = 2
vim.bo.expandtab = true
vim.bo.autoindent = true

vim.o.hlsearch = true
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { silent = true })

vim.wo.cursorline = true

vim.wo.list = true
vim.opt.listchars = {
  tab = "» ",
  trail = "·",
  nbsp = "␣",
}

vim.opt.clipboard = "unnamedplus"
vim.bo.undofile = true

-- Setup code folding (nvim-ufo)

vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldcolumn = "1"

vim.keymap.set('n', 'zr', require('ufo').openAllFolds)
vim.keymap.set('n', 'zm', require('ufo').closeAllFolds)
vim.keymap.set('n', 'zp', require('ufo').peekFoldedLinesUnderCursor)

-- Save folds and cursor position for files
-- Thanks to c-y-p-e@github.com
--   https://github.com/kevinhwang91/nvim-ufo/issues/312#issuecomment-3703855304

local augroup                = vim.api.nvim_create_augroup("config.folds", { clear = true })

-- Only save folds and cursor position in view file
vim.opt.viewoptions          = { "folds", "cursor" }
-- Initialize list of manually excluded filetypes (set in corresponding ftplugin)
vim.g.ignored_view_filetypes = {}

-- Save views automatically
vim.api.nvim_create_autocmd("BufWinLeave", {
  group = augroup,
  pattern = "?*",
  desc = "Save view",
  callback = function(args)
    local buftype = vim.api.nvim_get_option_value("buftype", { buf = args.buf })
    local filetype = vim.api.nvim_get_option_value("filetype", { buf = args.buf })
    if buftype == "" and filetype ~= ""                                       -- check if real file buffer
        and not string.match(vim.api.nvim_buf_get_name(args.buf), "^/tmp")    -- check if not a temp file
        and not vim.tbl_contains(vim.g.ignored_view_filetypes, filetype) then -- check if not explicitly excluded
      vim.cmd.mkview({ mods = { emsg_silent = true } })
    end
  end
})

-- Restore views automatically
vim.api.nvim_create_autocmd("BufWinEnter", {
  group = augroup,
  pattern = "?*",
  desc = "Restore view",
  command = "silent! loadview"
})
