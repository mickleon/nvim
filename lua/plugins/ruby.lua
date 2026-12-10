return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        rubocop = { enabled = false },
        ruby_lsp = {
          init_options = { formatter = "none" },
          on_init = function(client)
            local capabilities = client.server_capabilities
            capabilities.documentFormattingProvider = false
            capabilities.documentRangeFormattingProvider = false
            capabilities.documentOnTypeFormattingProvider = false
          end,
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft.ruby = nil
    end,
  },
}
