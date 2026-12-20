return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.sql = nil
      for _, ft in ipairs({ "mysql", "plsql" }) do
        opts.formatters_by_ft[ft] = vim.tbl_filter(function(name)
          return name ~= "sqlfluff"
        end, opts.formatters_by_ft[ft] or {})
      end
    end,
  },
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.sql = {}
      for _, ft in ipairs({ "mysql", "plsql" }) do
        opts.linters_by_ft[ft] = vim.tbl_filter(function(name)
          return name ~= "sqlfluff"
        end, opts.linters_by_ft[ft] or {})
      end
    end,
  },
}
