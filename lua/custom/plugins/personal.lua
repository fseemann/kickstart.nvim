vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.softtabstop = 4

vim.pack.add {
  'https://github.com/tpope/vim-fugitive',
  'https://github.com/github/copilot.vim',
  'https://github.com/stevearc/oil.nvim',
  'https://github.com/jake-stewart/multicursor.nvim',
}

require('oil').setup { view_options = { show_hidden = true } }

local mc = require 'multicursor-nvim'
local set = vim.keymap.set

mc.setup()

set({ 'n', 'x' }, '<M-j>', function() mc.matchAddCursor(1) end)
set({ 'n', 'x' }, '<M-k>', function() mc.matchAddCursor(-1) end)

set('n', '<c-leftmouse>', mc.handleMouse, { desc = 'Add to multicursor' })
set('n', '<c-leftdrag>', mc.handleMouseDrag, { desc = 'Drag for multicursor' })
set('n', '<c-leftrelease>', mc.handleMouseRelease)
set({ 'n', 'x' }, '<c-q>', mc.toggleCursor, { desc = 'Toggle cursors' })

mc.addKeymapLayer(function(layerSet)
  layerSet('n', '<esc>', function()
    if not mc.cursorsEnabled() then
      mc.enableCursors()
    else
      mc.clearCursors()
    end
  end)
end)

local hl = vim.api.nvim_set_hl
hl(0, 'MultiCursorCursor', { reverse = true })
hl(0, 'MultiCursorVisual', { link = 'Visual' })
hl(0, 'MultiCursorSign', { link = 'SignColumn' })
hl(0, 'MultiCursorMatchPreview', { link = 'Search' })
hl(0, 'MultiCursorDisabledCursor', { reverse = true })
hl(0, 'MultiCursorDisabledVisual', { link = 'Visual' })
hl(0, 'MultiCursorDisabledSign', { link = 'SignColumn' })
