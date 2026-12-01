return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      enabled = false,
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft["markdown"] = {}
    end,
  },
  { "iamcco/markdown-preview.nvim", enabled = false },
  {
    "brianhuster/live-preview.nvim",
    cmd = "LivePreview",
    config = function()
      -- Let each Neovim instance preview its own project on a free port.
      local socket = assert(vim.uv.new_tcp())
      local bound, err = socket:bind("127.0.0.1", 0)
      local address = bound and socket:getsockname()
      socket:close()
      assert(address, err)
      require("livepreview.config").set({ port = address.port })
    end,
    keys = {
      {
        "<leader>cp",
        "<cmd>LivePreview start<cr>",
        ft = "markdown",
        desc = "Markdown Preview",
      },
    },
  },
}
