return {
  {
    "nvim-mini/mini.pairs",
    opts = {
      skip_unbalanced = false,
      mappings = {
        ["("] = { register = { bs = false } },
        [")"] = { register = { bs = false } },
        ["["] = { register = { bs = false } },
        ["]"] = { register = { bs = false } },
        ["{"] = { register = { bs = false } },
        ["}"] = { register = { bs = false } },
        ['"'] = { register = { bs = false } },
        ["'"] = { register = { bs = false } },
        ["`"] = false,
      },
    },
  },
}
