Vellum.Loader.AsyncJobs.RunAsync(function()
    local newPlayersConnected = {}
    local chooseCharMenu = require("gamemodes.Vellum-Framework.Vellum-Character.Server.Menus.choosechar")
    local createCharMenu = require("gamemodes.Vellum-Framework.Vellum-Character.Server.Menus.createchar")
    local config = require("gamemodes.Vellum-Framework.Vellum-Character.config")

    Vellum.Net.CreateListener("Vellum-Core:NewPlayerConnected", function (pid, payload)
        table.insert(newPlayersConnected, { pId = pid, load = payload })
        Vellum.Instance.InstancePlayers({ pid })
    end)

    -- Because this is a global callback all menus will be using this so you MUST sort for your specific menuId using an if check or you may pick up some other menus event
    Vellum.Net.CreateListener("vellum-menu:callback", function(pid, payload)
        local decodedPayload = JsonDecode(payload)
        if decodedPayload.menuId == "Vellum-Character:ChooseCharacter" then
            local index = 1
            while index <= config.maxCharacters do
                if decodedPayload.elementId == "CreateCharacterBtn" .. index then
                    createCharMenu.CreateChar(Vellum.Players.GetPlayerInfo(pid))
                end

                index = index + 1
            end
            --Vellum.Print.DumpTable(payload)
        elseif decodedPayload.menuId == "Vellum-Character:CreateCharacter" then
            Vellum.Print.DumpTable(decodedPayload)
            --Vellum.Print.DumpTable(decodedPayload)
            if decodedPayload.closed then
                chooseCharMenu.ChooseCharMenu(Vellum.Players.GetPlayerInfo(pid).PID, Vellum.Players.GetPlayerInfo(pid).SteamID)
            else
                for k, v in ipairs(decodedPayload.activePage) do
                    if v.elementId == "FirstNameInput" then
                        Log(v.data.value)
                    end
                end
            end
        end
    end)

    while true do
        if #newPlayersConnected > 0 then
            -- Run startup sequence for the new players
            for key, value in pairs(newPlayersConnected) do
                chooseCharMenu.ChooseCharMenu(value.pId, value.SteamID)
                table.remove(newPlayersConnected, key)
            end
        end
        coroutine.yield()
    end
end)