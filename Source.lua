-- LocalScript en StarterPlayerScripts

local player = game.Players.LocalPlayer
local runService = game:GetService("RunService")
local flying = false
local targetPosition = nil
local speed = 200 -- velocidad de vuelo rápida
local bodyVelocity

-- Crear GUI principal
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Script66GUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Frame movible
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 220, 0, 160)
mainFrame.Position = UDim2.new(0.5, -110, 0.7, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Título "Script 66" en rojo
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.Text = "Script 66"
titleLabel.TextColor3 = Color3.fromRGB(255, 0, 0) -- letras rojas
titleLabel.BackgroundTransparency = 1
titleLabel.TextScaled = true
titleLabel.Parent = mainFrame

-- Botón Guardar posición
local saveButton = Instance.new("TextButton")
saveButton.Size = UDim2.new(0, 180, 0, 50)
saveButton.Position = UDim2.new(0.5, -90, 0, 50)
saveButton.Text = "Guardar Posición"
saveButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
saveButton.TextScaled = true
saveButton.Parent = mainFrame

-- Botón Volar a posición
local flyButton = Instance.new("TextButton")
flyButton.Size = UDim2.new(0, 180, 0, 50)
flyButton.Position = UDim2.new(0.5, -90, 0, 110)
flyButton.Text = "Volar a Posición"
flyButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
flyButton.TextScaled = true
flyButton.Parent = mainFrame

-- Guardar posición actual
saveButton.MouseButton1Click:Connect(function()
    local character = player.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        targetPosition = character.HumanoidRootPart.Position
        saveButton.Text = "Posición Guardada!"
    end
end)

-- Función de vuelo rápido
local function flyToPosition()
    if not targetPosition then return end
    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    local rootPart = character.HumanoidRootPart

    if bodyVelocity then bodyVelocity:Destroy() end
    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    bodyVelocity.Parent = rootPart

    flying = true
    flyButton.Text = "Volando..."
    flyButton.TextColor3 = Color3.fromRGB(255,255,255)
end

flyButton.MouseButton1Click:Connect(flyToPosition)

-- Actualizar vuelo
runService.RenderStepped:Connect(function(delta)
    if flying and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local rootPart = player.Character.HumanoidRootPart
        local direction = (targetPosition - rootPart.Position)
        local distance = direction.Magnitude

        if distance < 2 then
            -- Llegó a la posición
            bodyVelocity:Destroy()
            flying = false
            flyButton.Text = "Insta Steal Complete"
            flyButton.TextColor3 = Color3.fromRGB(0, 255, 0) -- verde
            return
        end

        bodyVelocity.Velocity = direction.Unit * speed
    end
end)
