return {
    "smoka7/hop.nvim",
    opts = {},
    keys = {
        {
            "<leader>ew", vim.cmd.HopWord
        },
        {
            "<leader>ee", function()
            require("hop").hint_words({
                hint_position = require("hop.hint").HintPosition.END
            })
        end
        },
        {
            "<leader>ep", vim.cmd.HopPattern
        }
    },
}
