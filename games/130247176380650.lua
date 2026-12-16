

window:Popup({
    title = "Popup Title",
    subtitle = "",
    icon = nil,
    content = "Popup message",
    -- boxes = { -- shown instead of content
    -- 	{ title = "Box Title", description = "Box description", icon = nil },
    -- },
    dismissable = true,
    options = {
        { text = "Cancel", style = "neutral" },
        { text = "Confirm", style = "primary", callback = function()
            
        end },
    },
})