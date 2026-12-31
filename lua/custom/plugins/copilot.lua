vim.pack.add({ 'https://github.com/zbirenbaum/copilot.lua' }, { load = function() end })

local group = vim.api.nvim_create_augroup('kickstart-copilot', { clear = true })
local function setup()
  vim.cmd.packadd 'copilot.lua'
  require('copilot').setup {
    filetypes = { markdown = true },
    suggestion = { auto_trigger = true, keymap = { accept = '<C-a>' } },
  }
  vim.api.nvim_del_augroup_by_id(group)
end

vim.api.nvim_create_autocmd('InsertEnter', {
  group = group,
  callback = function(event)
    setup()
    vim.api.nvim_exec_autocmds('InsertEnter', { group = 'copilot.suggestion', buffer = event.buf, modeline = false })
  end,
})

vim.api.nvim_create_user_command('Copilot', function(command)
  setup()
  vim.cmd.Copilot {
    args = command.args == '' and {} or { command.args },
    bang = command.bang,
    mods = command.smods,
  }
end, {
  nargs = '?',
  bang = true,
  complete = function(_, line, cursor)
    setup()
    return vim.fn.getcompletion(line:sub(1, cursor), 'cmdline')
  end,
})
