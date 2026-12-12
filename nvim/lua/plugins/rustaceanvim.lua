return {
  'mrcjkb/rustaceanvim',
  version = '^7.1',
  lazy = false,
  init = function()
    vim.g.rustaceanvim = {
      server = {
        default_settings = {
          ['rust-analyzer'] = {
            cachePriming = { enabled = true },
            check = { command = 'clippy' },
            inlayHints = {
              closureReturnTypeHints = { enable = 'always' },
              parameterHints = { enable = true },
            },
          },
        },
      },
    }
  end,
}
