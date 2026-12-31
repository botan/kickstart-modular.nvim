vim.pack.add { 'https://github.com/rose-pine/neovim' }

require('rose-pine').setup { styles = { italic = false } }
vim.cmd.colorscheme 'rose-pine'
vim.cmd.hi 'Comment gui=none'
