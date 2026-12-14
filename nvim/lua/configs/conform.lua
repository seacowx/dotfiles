local options = {
  formatters_by_ft = {
    -- lua = { "stylua" },
    python = { "isort", "black" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  formatters = {
    -- Python
    black = {
        prepend_args = {
            "--fast",
            "--line-length",
            "80",
        },
    },
    isort = {
        prepend_args = {
            "--profile",
            "black",
        },
    },
  },

  format_on_save = function(bufnr)
    if vim.bo[bufnr].filetype == "python" then
      return
    end

    return {
      timeout_ms = 500,
      lsp_fallback = true,
    }
  end,
}

return options
