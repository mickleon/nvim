-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Tabs

vim.api.nvim_create_autocmd("FileType", {
  pattern = "make",
  callback = function()
    vim.opt_local.expandtab = false
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "typst", "html", "htmldjango", "xml", "markdown", "sml", "haskell", "lisp" },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
  end,
})

-- Wrap

local function enable_wrap()
  vim.opt_local.wrap = true
  vim.opt_local.linebreak = true
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text", "tex", "typst", "sml" },
  callback = enable_wrap,
})

local wrap_group = vim.api.nvim_create_augroup("wrap_extensionless", { clear = true })
vim.api.nvim_create_autocmd("BufWinEnter", {
  group = wrap_group,
  callback = function()
    local name = vim.api.nvim_buf_get_name(0)
    if vim.bo.buftype == "" and vim.bo.filetype == "" and name ~= "" and vim.fn.fnamemodify(name, ":e") == "" then
      enable_wrap()
    end
  end,
})
-- The startup buffer may already be displayed when VeryLazy loads this file.
vim.api.nvim_exec_autocmds("BufWinEnter", { group = wrap_group, buffer = 0 })

-- Disable conceal im markdown

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "mdx", "quarto" },
  callback = function()
    vim.opt_local.conceallevel = 0
    vim.opt_local.concealcursor = ""
  end,
})

-- Spelling  check

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "tex", "latex", "typst", "text", "markdown" },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "ru,en"
  end,
})

-- Code runner

local repls = {
  sml = { cmd = "sml", load = 'use "%s";' },
  haskell = { cmd = "hugs", load = ":load %s\nmain" },
  lisp = { cmd = "sbcl", load = '(load "%s")' },
  ruby = { cmd = "irb", load = 'source ("%s")' },
}

vim.api.nvim_create_autocmd("FileType", {
  pattern = vim.tbl_keys(repls),
  callback = function(event)
    local repl = repls[event.match]

    local function toggle()
      require("util.cmd-run").toggle(repl.cmd)
    end

    vim.keymap.set("n", "<leader>co", toggle, { buffer = event.buf, desc = "Open REPL" })
    vim.keymap.set("n", "<C-/>", toggle, { buffer = event.buf, desc = "Toggle REPL" })
    vim.keymap.set("n", "<C-_>", toggle, { buffer = event.buf, desc = "which_key_ignore" })
    vim.keymap.set("n", "<leader>ci", function()
      require("util.cmd-run").send(repl.cmd, repl.load:format(vim.fn.expand("%:t")))
    end, { buffer = event.buf, desc = "Run code" })
  end,
})
