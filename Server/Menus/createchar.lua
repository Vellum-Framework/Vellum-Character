local config = require("gamemodes.Vellum-Framework.Vellum-Character.config")
local vellumMenu = Vellum.GetAPI("Vellum-Menu")
local allCharacterElementIds, createCharMenu = {}, {}

function createCharMenu.CreateChar(playerData)
    local createMenu
    createMenu = {
        menuid = "Vellum-Character:CreateCharacter",
        enableCloseBtn = true,
        config = {
            title = "Vellum Character",
            width = "50%",
            height = "50%",
            side = "left"
        },

        activepage = {
            {
                elementId = "MainHeader",
                type = "header",
                data = { value = "Create A New Character" }
            },
            --[[Keeping this here temp just for example styling{
                elementId = "TestButton",
                type = "button",
                data = { value = "2", containerDivStyle = "display: flex; justify-content: center; align-items: center;", elementStyle = "width: 30%;" } -- Every element can use the containerDivStyle
            },
            {
                elementId = "ChooseCharGrid",
                type = "grid",
                data = {
                    grids = {}
                }
            }]]
        }
    }


    vellumMenu.Create(playerData.PID, "Vellum-Character", createMenu)

end

return createCharMenu