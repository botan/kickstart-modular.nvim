local runtime_query = table.concat(vim.fn.readfile(vim.env.VIMRUNTIME .. '/queries/markdown/injections.scm'), '\n')

if runtime_query ~= '' then
  vim.treesitter.query.set('markdown', 'injections', runtime_query)
end
