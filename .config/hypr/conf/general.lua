local rose_pine = require("themes.rose-pine")
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 20,
        border_size = 2,
        col = {
            active_border = {
                colors = {
                    rose_pine.rose,
                    rose_pine.pine,
                    rose_pine.love,
                    rose_pine.iris
                },
                angle = 90
            },
            inactive_border = {
                colors = {
                    rose_pine.muted,
                }
            }
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle"
    }
})
