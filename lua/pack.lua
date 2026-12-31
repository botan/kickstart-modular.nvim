vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('kickstart-pack-build', { clear = true }),
  callback = function(event)
    local data = event.data
    if data.kind ~= 'install' and data.kind ~= 'update' then
      return
    end

    if data.spec.name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
      local result = vim.system({ 'make' }, { cwd = data.path, text = true }):wait()
      if result.code ~= 0 then
        local output = result.stderr ~= '' and result.stderr or result.stdout
        vim.notify('Telescope fzf build failed: ' .. output, vim.log.levels.ERROR)
      end
    elseif data.spec.name == 'nvim-treesitter' then
      vim.cmd.packadd 'nvim-treesitter'
      vim.cmd.TSUpdate()
    end
  end,
})
