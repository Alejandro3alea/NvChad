require "core"

local custom_init_path = vim.api.nvim_get_runtime_file("lua/custom/init.lua", false)[1]

if custom_init_path then
    dofile(custom_init_path)
end

require("core.utils").load_mappings()

local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

-- bootstrap lazy.nvim!
if not vim.loop.fs_stat(lazypath) then
    require("core.bootstrap").gen_chadrc_template()
    require("core.bootstrap").lazy(lazypath)
end

dofile(vim.g.base46_cache .. "defaults")
vim.opt.rtp:prepend(lazypath)
require "plugins"

-- Rainbow Delimiters
local rainbow_delimiters = require 'rainbow-delimiters'

---@type rainbow_delimiters.config
vim.g.rainbow_delimiters = {
    strategy = {
        [''] = rainbow_delimiters.strategy['global'],
        vim = rainbow_delimiters.strategy['local'],
    },
    query = {
        [''] = 'rainbow-delimiters',
        lua = 'rainbow-blocks',
    },
    priority = {
        [''] = 110,
        lua = 210,
    },
    highlight = {
        'RainbowDelimiterYellow',
        'RainbowDelimiterViolet',
        'RainbowDelimiterBlue',
        'RainbowDelimiterYellow',
        'RainbowDelimiterViolet',
        'RainbowDelimiterBlue',
        'RainbowDelimiterRed',
    },
}

-- Comments
vim.cmd('autocmd FileType * set formatoptions-=cro')

-- VSCode Dark+ rainbow delimiter colors
vim.cmd("highlight RainbowDelimiterYellow  guifg=#ffc912 ctermfg=White")
vim.cmd("highlight RainbowDelimiterViolet  guifg=#d26ad6 ctermfg=White")
vim.cmd("highlight RainbowDelimiterBlue  guifg=#179efe ctermfg=White")


-- Telescope
vim.api.nvim_set_hl(0, "TelescopeSelectionCaret", { fg = "#ff79c6" })

-- filetypes
vim.filetype.add({
    extension = {
        rs = "rust",
    },
})

-- Saving CMake File
vim.api.nvim_create_autocmd("BufWritePost", {
    group = vim.api.nvim_create_augroup("CMakeSaver", { clear = true }),
    pattern = "CMakeLists.txt",
    callback = function()
        vim.cmd("CMakeGenerate -D CMAKE_EXPORT_COMPILE_COMMANDS=ON")
    end,
})

vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "✘",
            [vim.diagnostic.severity.WARN]  = "▲",
            [vim.diagnostic.severity.HINT]  = "⚑",
            [vim.diagnostic.severity.INFO]  = "»",
        },
    },
})

local original_notify = vim.notify
vim.notify = function(msg, level, opts)
    if msg:find("str_utfindex") then return end
    original_notify(msg, level, opts)
end

vim.schedule(function()
    require("base46").load_all_highlights()
end)
