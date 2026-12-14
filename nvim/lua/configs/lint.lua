local lint = require("lint")

lint.linters_by_ft = {
    lua = { "luacheck" },
    python = { "flake8" },
}

lint.linters.luacheck.args = {
    unpack(lint.linters.luacheck.args),
    "--globals",
    "love",
    "vim",
}

-- ensure python line-length warning triggers at 120 characters instead of default 79
local flake8 = lint.linters.flake8
flake8.args = vim.tbl_flatten({ flake8.args, { "--max-line-length=120" } })

-- vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
--     callback = function()
--         lint.try_lint()
--     end,
-- })
