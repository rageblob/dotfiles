-- load custom config files inside `lua/`
-- DO NOT CHANGE THE ORDER HERE
require('init_keymap')
-- require('lazyload')
require('plugins/ui')
require('plugins/filetype_specific_handling')
require('plugins/lsp')
require('plugins/autocomplete')
require('plugins/git')
require('settings')
-- require('plugins/colorschemes')
