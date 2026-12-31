vim.pack.add {
  { src = 'https://github.com/linux-cultist/venv-selector.nvim', version = 'main' },
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/mfussenegger/nvim-dap-python',
  { src = 'https://github.com/nvim-telescope/telescope.nvim', version = '0.1.x' },
  'https://github.com/nvim-lua/plenary.nvim',
}

require('venv-selector').setup {
  search_venv_managers = true,
  search_workspace = true,
}
vim.keymap.set('n', '<leader>sv', '<Cmd>VenvSelect<CR>')
