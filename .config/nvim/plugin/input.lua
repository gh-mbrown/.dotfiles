vim.pack.add({
        { src = _G.git_root .. "nvim-mini/mini.input" },
    },
    {
        confirm = false,
        load = function() end,
    })

local loaded = false
local function load_input()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("mini.input")
    require("mini.input").setup()
end

local function cmd_options()
    local input = require("mini.input")
    return {
        prompt = "Command",
        scope = "editor",
        handlers = {
            highlight = function(state)
                state = (input.gen_highlight.treesitter("vim"))(state) or state
                return input.default_highlight(state) or state
            end,
            view = input.gen_view.floatwin({
                style = "TM",
                adjust_config = function(_, config)
                    local width = math.floor(0.15 * vim.o.columns)
                    config.width = width
                    config.col = math.floor(0.5 * (vim.o.columns - width))
                    return config
                end
            })
        },
        completion = "cmdline"
    }
end

vim.keymap.set("n", ":", function()
    load_input()

    local input = require("mini.input")
    local cmd = input.get(cmd_options())
    if cmd ~= nil then vim.cmd(cmd) end
end)

vim.keymap.set("x", ":", function()
    vim.cmd("normal! \27")
    load_input()

    local input = require("mini.input")
    local cmd = input.get(cmd_options())
    if cmd ~= nil then vim.cmd("'<,'>" .. cmd) end
end)
