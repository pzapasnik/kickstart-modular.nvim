return {
  'rcarriga/nvim-notify',
  event = 'VeryLazy',
  config = function()
    local notify = require 'notify'
    notify.setup {
      timeout = 3000, -- ile ms popup jest widoczny
      stages = 'fade', -- animacja: fade, slide, static...
      render = 'default', -- lub "compact", "minimal"
    }
    vim.notify = notify -- wszystkie vim.notify idą przez nvim-notify
  end,
  keys = {
    { '<leader>nh', '<cmd>Notifications<cr>', desc = 'Historia powiadomień' },
    {
      '<leader>nd',
      function()
        require('notify').dismiss { silent = true, pending = true }
      end,
      desc = 'Zamknij powiadomienia',
    },
  },
}
