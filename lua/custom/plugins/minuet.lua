return {
  'milanglacier/minuet-ai.nvim',
  event = 'InsertEnter',
  config = function()
    require('minuet').setup {
      provider = 'openai_compatible',
      n_completions = 1,
      context_window = 2048,
      request_timeout = 8,
      throttle = 1500,
      debounce = 600,
      provider_options = {
        openai_compatible = {
          name = 'Apple Foundation Model',
          end_point = 'http://127.0.0.1:11434/v1/chat/completions',
          model = 'apple-foundationmodel',
          api_key = function()
            return 'local'
          end,
          stream = true,
          optional = {
            max_tokens = 96,
            temperature = 0.2,
          },
        },
      },
      virtualtext = {
        auto_trigger_ft = { '*' },
        keymap = { accept = '<C-a>' },
      },
    }
  end,
}
