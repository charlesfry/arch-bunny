-- Remap keys for blink.cmp autocompletion plugin
return {
  {
    "saghen/blink.cmp",
    opts = {
      -- inline ghost text counts toward the cursor column, so its length
      -- changing as you type drags the nowrap view left and right
      completion = { ghost_text = { enabled = false } },
      keymap = {
        ["<CR>"] = {
          function(cmp)
            cmp.cancel()
            return false
          end,
          "fallback_to_mappings",
        },
        ["<Tab>"] = { "accept", "fallback" },
        ["<S-Tab>"] = { "select_next", "fallback" },
        ["<C-Tab>"] = { "select_prev", "fallback" },

        ["<Down>"] = { "select_next", "fallback" },
        ["<Up>"] = { "select_prev", "fallback" },
      },
    },
  },
}
