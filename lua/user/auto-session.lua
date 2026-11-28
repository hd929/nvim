local status_ok, auto_session = pcall(require, "auto-session")
if not status_ok then
  return
end

auto_session.setup {
  auto_save = true,
  auto_restore = true,
  suppressed_dirs = { "~/", "~/Downloads", "/" },
  session_lens = {
    load_on_setup = true,
    previewer = false,
  },
  post_restore_cmds = {
    function()
      vim.schedule(function()
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          local buf = vim.api.nvim_win_get_buf(win)
          if vim.bo[buf].filetype == "markdown" then
            local ok, rm = pcall(require, "render-markdown")
            if ok then
              rm.render { buf = buf, win = win, force = true }
            end
          end
        end
      end)
    end,
  },
}
