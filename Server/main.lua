Vellum.Loader.AsyncJobs.RunAsync(function()
    local config = require("gamemodes.Vellum-Framework.Vellum-Character.config")
    local vellumMenu = Vellum.GetAPI("Vellum-Menu")

    local function ChooseCharMenu(pid, steamid)
        local db = Vellum.Database.GetDBHandle()
        local chooseMenu
        db:Query("SELECT * FROM characters WHERE steam_id = @steamid", { steamid = steamid }, function (rows, err)
            if not err then
                chooseMenu = {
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
                            type = "button",
                            data = { value = "2", containerDivStyle = "display: flex; justify-content: center; align-items: center;", elementStyle = "width: 30%;" }
                        },
                        {
                            elementId = "ChooseCharGrid",
                            type = "grid",
                            data = {
                                grids = {}
                            }
                        }
                    }
                }

                if #rows <= 0 then
                    local ind = 1
                    while ind <= config.maxCharacters do
                        table.insert(chooseMenu.activepage[3].data.grids, {
                            elements = {
                                {
                                    elementId = "CreateChar" .. ind,
                                    type = "header",
                                    data = { value = "Character Slot " .. ind }
                                },
                                {
                                    elementId = "EmptyCharacterSlot" .. ind,
                                    type = "text",
                                    data = { value = "No character found for this slot." }
                                },
                                {
                                    elementId = "CreateCharacterBtn" .. ind,
                                    type = "button",
                                    data = { value = "Create Character" }
                                }
                            }
                        })
                        ind = ind + 1
                    end
                else
                    for k, v in rows do
                        table.insert(chooseMenu.activepage[3].data.grids, {
                            elements = {
                                {
                                    elementId = "ChooseChar" .. k,
                                    type = "header",
                                    data = { value = "Character Slot " .. k }
                                },
                                {
                                    elementId = "Char" + k,
                                    type = "text",
                                    data = { value = rows[k].first_name .. " " .. rows[k].last_name }
                                },
                                {
                                    elementId = "DeleteChar",
                                    type = "button",
                                    data = { value = "Delete" }
                                },
                                {
                                    elementId = "ChooseChar",
                                    type = "button",
                                    data = { value = "Choose" }
                                }
                            }
                        })
                    end
                end
            end
            vellumMenu.Create(pid, "Vellum-Character", chooseMenu)
        end)
    end


    local newPlayersConnected = {}

    Vellum.Net.CreateListener("Vellum-Core:NewPlayerConnected", function (pid, payload)
        table.insert(newPlayersConnected, { pId = pid, load = payload })
        Vellum.Instance.InstancePlayers({ pid })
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
                Log(value.SteamID)
                ChooseCharMenu(value.pId, value.SteamID)
                table.remove(newPlayersConnected, key)
            end
        end
        coroutine.yield()
    end
end)