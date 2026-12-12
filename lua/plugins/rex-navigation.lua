return {
  "smart-splits-nvim/smart-splits.nvim",
  opts = function(_, opts)
    if not vim.env.REX_BLOCK or vim.env.TMUX or vim.fn.executable "rex" ~= 1 then return end

    opts.mux = opts.mux or {}
    opts.mux.backend = {
      name = "Rex",
      protocol_version = "3.0.0",
      detect = function() return vim.env.REX_BLOCK ~= nil end,
      move = function(direction, options)
        local command = { "rex", "--autostart=false", "--timeout=500ms", "focus", direction }
        if options and options.at_edge == "wrap" then table.insert(command, "--wrap") end
        return vim.system(command):wait(750).code == 0
      end,
    }
  end,
}
