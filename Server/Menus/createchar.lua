local config = require("gamemodes.Vellum-Framework.Vellum-Character.config")
local allCharacterElementIds, createCharMenu = {}, {}

function createCharMenu.CreateChar(playerData)
    local vellumMenu = Vellum.GetAPI("Vellum-Menu")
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
            {
                elementId = "FirstNameInput",
                type = "input",
                data = {
                    value = "",
                    placeholder = "Enter Characters First Name"
                }
            },
            {
                elementId = "LastNameInput",
                type = "input",
                data = {
                    value = "",
                    placeholder = "Enter Characters Last Name"
                }
            },
            {
                elementId = "ConfirmCharBaseInfo",
                type = "button",
                data = { value = "Confirm" }

            }
        }
    }


    vellumMenu.Create(playerData.PID, "Vellum-Character", createMenu)

end

return createCharMenu