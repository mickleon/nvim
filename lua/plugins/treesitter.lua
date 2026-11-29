return {
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("rainbow-delimiters.setup").setup({
        whitelist = { "commonlisp" },
        -- Цвета уровней вложенности; после третьего цикл повторяется.
        highlight = {
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterViolet",
        },
      })
    end,
  },
}
