return {
  "lewis6991/gitsigns.nvim",
  opts = function(_, opts)
    local group = vim.api.nvim_create_augroup("user_gitsigns_refresh", { clear = true })
    local heads = {}
    vim.api.nvim_create_autocmd("User", {
      group = group,
      pattern = "GitSignsUpdate",
      callback = function(event)
        local buf = event.data and event.data.buffer
        if not buf or not vim.api.nvim_buf_is_loaded(buf) then
          return
        end
        local head = vim.b[buf].gitsigns_head
        local previous = heads[buf]
        heads[buf] = head
        if previous and head and head ~= previous then
          vim.schedule(function()
            if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].autoread and not vim.bo[buf].modified then
              vim.cmd.checktime(buf)
            end
          end)
        end
      end,
    })
    vim.api.nvim_create_autocmd("BufUnload", {
      group = group,
      callback = function(event)
        heads[event.buf] = nil
      end,
    })

    -- GitSignsUpdate can be skipped when the new hunks have the same totals.
    -- Redraw after the actual hunk update, not just after status changes.
    require("gitsigns.manager").on_update(function(ctx)
      local buf = ctx.bufnr
      vim.schedule(function()
        if vim.api.nvim_buf_is_loaded(buf) and #vim.fn.win_findbuf(buf) > 0 then
          vim.api.nvim__redraw({ buf = buf, valid = false, statuscolumn = true, flush = true })
        end
      end)
    end)
    return opts
  end,
}
