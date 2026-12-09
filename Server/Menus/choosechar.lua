local config = require("gamemodes.Vellum-Framework.Vellum-Character.config")
local allCharacterElementIds, chooseCharMenu = {}, {}

function chooseCharMenu.ChooseCharMenu(pid, steamid)
    local vellumMenu = Vellum.GetAPI("Vellum-Menu")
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
                    --[[Keeping this here temp just for example styling{
                        elementId = "TestButton",
                        type = "button",
                        data = { value = "2", containerDivStyle = "display: flex; justify-content: center; align-items: center;", elementStyle = "width: 30%;" } -- Every element can use the containerDivStyle
                    },]]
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
                    table.insert(chooseMenu.activepage[2].data.grids, {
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
                    table.insert(allCharacterElementIds, "CreateCharacterBtn" .. ind)
                    ind = ind + 1
                end
            else
                for k, v in rows do
                    table.insert(chooseMenu.activepage[2].data.grids, {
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
                                elementId = "DeleteChar" .. k,
                                type = "button",
                                data = { value = "Delete" }
                            },
                            {
                                elementId = "ChooseChar" .. k,
                                type = "button",
                                data = { value = "Choose" }
                            }
                        }
                    })
                    table.insert(allCharacterElementIds, "CreateCharacterBtn" .. k)
                end

                if #rows < config.maxCharacters then
                    local emptySlots = #rows - config.maxCharacters
                    local empSlotIndex = emptySlots
                    while emptySlots > 0 do
                        table.insert(chooseMenu.activepage[2].data.grids, {
                            elements = {
                                {
                                    elementId = "CreateChar" .. empSlotIndex,
                                    type = "header",
                                    data = { value = "Character Slot " .. empSlotIndex }
                                },
                                {
                                    elementId = "EmptyCharacterSlot" .. empSlotIndex,
                                    type = "text",
                                    data = { value = "No character found for this slot." }
                                },
                                {
                                    elementId = "CreateCharacterBtn" .. empSlotIndex,
                                    type = "button",
                                    data = { value = "Create Character" }
                                }
                            }
                        })

                        emptySlots = emptySlots - 1
                        empSlotIndex = empSlotIndex + 1
                    end
                end
            end
        end
        vellumMenu.Create(pid, "Vellum-Character", chooseMenu)
    end)
end

return chooseCharMenu