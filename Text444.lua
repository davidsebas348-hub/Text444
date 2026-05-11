--// ROLE HIGHLIGHT TOGGLE
--// TEAM = AZUL
--// ENEMY = ROJO

_G.RoleESP = not _G.RoleESP

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

--// BORRAR SOLO NUESTROS HIGHLIGHTS
local function borrarESP()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then

            local char = plr.Character

            if char then
                local hl = char:FindFirstChild("RoleHighlight")

                if hl then
                    hl:Destroy()
                end
            end
        end
    end
end

--// SI SE APAGA
if not _G.RoleESP then
    borrarESP()
    return
end

local function removeHighlight(char)
    local old = char:FindFirstChild("RoleHighlight")

    if old then
        old:Destroy()
    end
end

local function addHighlight(char, color)

    local hl = Instance.new("Highlight")
    hl.Name = "RoleHighlight"

    hl.FillColor = color
    hl.OutlineColor = color

    hl.FillTransparency = 0.5
    hl.OutlineTransparency = 0

    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    hl.Parent = char
end

task.spawn(function()

    while _G.RoleESP do
        task.wait(1)

        for _, plr in pairs(Players:GetPlayers()) do

            if not _G.RoleESP then
                break
            end

            if plr ~= LocalPlayer then

                local char = plr.Character
                local rol = plr:GetAttribute("Rol")

                if char and rol then

                    removeHighlight(char)

                    if rol == "Team" then

                        addHighlight(
                            char,
                            Color3.fromRGB(0, 170, 255)
                        )

                    elseif rol == "Enemy" then

                        addHighlight(
                            char,
                            Color3.fromRGB(255, 0, 0)
                        )

                    end
                end
            end
        end
    end

    borrarESP()

end)
