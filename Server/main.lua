Vellum.Loader.AsyncJobs.RunAsync(function()
    local config = require("gamemodes.Vellum-Framework.Vellum-Character.config")
    local vellumMenu = Vellum.GetAPI("Vellum-Menu")

    local function ChooseCharMenu(pid)
        local chooseMenu = {
            menuid = "Vellum-Character:ChooseCharacter",
            enableCloseBtn = false,
            config = {
                title = "Vellum Character",
                width = "100%",
                height = "100%"
            },

            activepage = {
                {
                    elementId = "MainHeader",
                    type = "header",
                    data = { value = "Choose Your Character" }
                },
                {
                    elementId = "TestButton",
                    type = "Button",
                    -- The action will be the name of the event that will be sent when this button is clicked. NOTE all events from Vellum-Menu will have vellum-menu: in front of them so look for vellum-menu:YourMenuID:YourAction
                    -- So in order to recieve a return from the web you will need to register a listener with Vellum-Core API with the name vellum-menu:YourMenuID:YourAction
                    data = { value = "2", containerDivStyle = "display: flex; justify-content: center; align-items: center;", elementStyle = "width: 30%;", action = "testbtn" }
                }
            }
        }

        vellumMenu.Create(pid, "Vellum-Character", chooseMenu)
    end


    local newPlayersConnected = {}

    Vellum.Net.CreateListener("Vellum-Core:NewPlayerConnected", function (pid, payload)
        table.insert(newPlayersConnected, { pId = pid, load = payload })
        SetPlayerVirtualWorld(pid, 1)
    end)

    -- Because this is a global callback all menus will be using this so you MUST sort for your specific menuId using an if check or you may pick up some other menus event
    Vellum.Net.CreateListener("vellum-menu:callback", function(pid, payload)
        local decodedPayload = JsonDecode(payload)
        if decodedPayload.menuId == "Vellum-Character:ChooseCharacter" then
            Vellum.Print.DumpTable(payload)
        end
    end)

    while true do
        if #newPlayersConnected > 0 then
            -- Run startup sequence for the new players
            for key, value in pairs(newPlayersConnected) do
                ChooseCharMenu(value.pId)
                table.remove(newPlayersConnected, key)
            end
        end
        coroutine.yield()
    end
end)