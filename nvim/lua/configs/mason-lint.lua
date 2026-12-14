local lint = package.loaded["lint"] or require("lint")

-- List of linters to ignore during install
local ignore_install = {}

-- Helper function to find if value is in table.
local function table_contains(table, value)
    for _, v in ipairs(table) do
        if v == value then
            return true
        end
    end
    return false
end

-- Build a list of linters to install minus the ignored list.
local all_linters = {}
for _, v in pairs(lint.linters_by_ft or {}) do
    if type(v) == "string" then
        if not table_contains(ignore_install, v) then
            table.insert(all_linters, v)
        end
    elseif type(v) == "table" then
        for _, linter in ipairs(v) do
            if type(linter) == "string" and not table_contains(ignore_install, linter) then
                table.insert(all_linters, linter)
            end
        end
    end
end

-- Filter out linters without a Mason mapping to avoid nil identifiers.
local mapping = require("mason-nvim-lint.mapping").nvimlint_to_package
local installable_linters = {}

for _, linter in ipairs(all_linters) do
    if mapping[linter] and not table_contains(installable_linters, linter) then
        table.insert(installable_linters, linter)
    end
end

require("mason-nvim-lint").setup({
    ensure_installed = installable_linters,
    automatic_installation = false,
})
