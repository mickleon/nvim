return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        rubocop = { enabled = false },
        ruby_lsp = {
          cmd = function(dispatchers, config)
            return vim.lsp.rpc.start({ "ruby-lsp" }, dispatchers, {
              cwd = config.cmd_cwd or config.root_dir,
              env = { BUNDLE_PATH = vim.fn.expand("~/.local/share/ruby-lsp/bundle") },
            })
          end,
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
