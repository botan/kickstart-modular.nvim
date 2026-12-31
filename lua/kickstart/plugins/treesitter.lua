vim.pack.add { { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' } }

-- Use the plugin's queries when Neovim does not ship one, such as Markdown indentation.
local plugin = vim.pack.get({ 'nvim-treesitter' }, { info = false })[1]
vim.opt.rtp:append(vim.fs.joinpath(plugin.path, 'runtime'))

local treesitter = require 'nvim-treesitter'
local available = treesitter.get_available()
treesitter.install { 'bash', 'html', 'luadoc', 'python', 'r', 'rust' }

local function attach(buf, language)
  if not vim.api.nvim_buf_is_valid(buf) or vim.treesitter.language.get_lang(vim.bo[buf].filetype) ~= language then
    return
  end

  if not vim.treesitter.language.add(language) then
    return
  end

  vim.treesitter.start(buf, language)
  if language == 'ruby' then
    -- Ruby's indentation uses regex syntax highlighting.
    vim.bo[buf].syntax = 'ruby'
  elseif vim.treesitter.query.get(language, 'indents') then
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('kickstart-treesitter', { clear = true }),
  callback = function(event)
    local language = vim.treesitter.language.get_lang(event.match)
    if not language then
      return
    end

    if vim.treesitter.language.add(language) then
      attach(event.buf, language)
    elseif vim.list_contains(available, language) then
      treesitter.install(language):await(function()
        attach(event.buf, language)
      end)
    end
  end,
})

-- vim: ts=2 sts=2 sw=2 et
