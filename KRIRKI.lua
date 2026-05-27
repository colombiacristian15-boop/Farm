local ativo = false
local intervalo = 5
local targetPlayerName = ""
local lastDeathPosition = nil
local isMinimized = false

-- // GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KrikriAutoUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 260, 0, 300)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 16)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(80, 80, 120)
UIStroke.Thickness = 1.5
UIStroke.Parent = MainFrame

-- Corona
local CrownButton = Instance.new("TextButton")
CrownButton.Size = UDim2.new(0, 55, 0, 55)
CrownButton.Position = UDim2.new(0.5, -27.5, 0, 20)
CrownButton.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
CrownButton.Text = "👑"
CrownButton.TextScaled = true
CrownButton.TextColor3 = Color3.fromRGB(255, 215, 0)
CrownButton.Font = Enum.Font.GothamBold
CrownButton.Parent = ScreenGui

local CrownCorner = Instance.new("UICorner")
CrownCorner.CornerRadius = UDim.new(1,0)
CrownCorner.Parent = CrownButton

-- Título y demás elementos (igual que antes)
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "AUTO SUICIDE"
Title.TextColor3 = Color3.fromRGB(255, 70, 70)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, 0, 0, 25)
Subtitle.Position = UDim2.new(0, 0, 0, 45)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "KRIKRI_CR"
Subtitle.TextColor3 = Color3.fromRGB(255, 215, 0)
Subtitle.TextScaled = true
Subtitle.Font = Enum.Font.GothamBold
Subtitle.Parent = MainFrame

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -35, 0, 10)
MinimizeButton.BackgroundTransparency = 1
MinimizeButton.Text = "─"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextScaled = true
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Parent = MainFrame

local Watermark = Instance.new("TextLabel")
Watermark.Size = UDim2.new(1, 0, 0, 20)
Watermark.Position = UDim2.new(0, 0, 1, -22)
Watermark.BackgroundTransparency = 1
Watermark.Text = "KRIKRI domina 👑"
Watermark.TextColor3 = Color3.fromRGB(160, 160, 200)
Watermark.TextScaled = true
Watermark.Font = Enum.Font.Gotham
Watermark.Parent = MainFrame

local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0.88, 0, 0, 48)
ToggleButton.Position = UDim2.new(0.06, 0, 0, 85)
ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
ToggleButton.Text = "OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextScaled = true
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Parent = MainFrame

local TargetBox = Instance.new("TextBox")
TargetBox.Size = UDim2.new(0.88, 0, 0, 38)
TargetBox.Position = UDim2.new(0.06, 0, 0, 150)
TargetBox.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
TargetBox.PlaceholderText = "Nombre del jugador"
TargetBox.Text = ""
TargetBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetBox.TextScaled = true
TargetBox.Font = Enum.Font.Gotham
TargetBox.Parent = MainFrame

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0.88, 0, 0, 28)
StatusLabel.Position = UDim2.new(0.06, 0, 0, 205)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Estado: Desactivado"
StatusLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
StatusLabel.TextScaled = true
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Parent = MainFrame

-- ==================== SISTEMA DE ARRASTRE MEJORADO ====================
local UserInputService = game:GetService("UserInputService")

local function makeDraggable(guiObject)
	local dragging = false
	local dragInput = nil
	local dragStart = nil
	local startPos = nil

	guiObject.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = guiObject.Position
			
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	guiObject.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input == dragInput) then
			local delta = input.Position - dragStart
			guiObject.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

-- Aplicar a ambos
makeDraggable(MainFrame)
makeDraggable(CrownButton)

-- ==================== RESTO DE LA GUI ====================
local function centerFrame()
    MainFrame.Position = UDim2.new(0.5, -130, 0.5, -150)
end

local originalSize = MainFrame.Size

MinimizeButton.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        MainFrame.Size = UDim2.new(0, 260, 0, 80)
        ToggleButton.Visible = false
        TargetBox.Visible = false
        StatusLabel.Visible = false
        Watermark.Visible = false
        MinimizeButton.Text = "+"
    else
        MainFrame.Size = originalSize
        ToggleButton.Visible = true
        TargetBox.Visible = true
        StatusLabel.Visible = true
        Watermark.Visible = true
        MinimizeButton.Text = "─"
    end
end)

CrownButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    if MainFrame.Visible then
        centerFrame()
    end
end)

ToggleButton.MouseButton1Click:Connect(function()
    ativo = not ativo
    if ativo then
        ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 170, 110)
        ToggleButton.Text = "ON"
        StatusLabel.Text = "Estado: Activado"
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 140)
    else
        ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
        ToggleButton.Text = "OFF"
        StatusLabel.Text = "Estado: Desactivado"
        StatusLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
    end
end)

TargetBox.FocusLost:Connect(function()
    targetPlayerName = TargetBox.Text
end)

-- ==================== LÓGICA DEL SCRIPT ====================
local function teleportToTarget(char)
    if targetPlayerName == "" then return end
    local target = game.Players:FindFirstChild(targetPlayerName)
    if not target or not target.Character then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local tRoot = target.Character:FindFirstChild("HumanoidRootPart")
    if root and tRoot then
        root.CFrame = tRoot.CFrame * CFrame.new(0, 4, 0)
    end
end

local function saveDeathPosition(char)
    local root = char:FindFirstChild("HumanoidRootPart")
    if root then lastDeathPosition = root.CFrame end
end

local function respawnAtDeathPosition(char)
    if not lastDeathPosition then return end
    task.wait(0.8)
    local root = char:FindFirstChild("HumanoidRootPart")
    if root then root.CFrame = lastDeathPosition end
end

local function ativarPVP()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("RemoteEvent") and string.find(v.Name:lower(), "pvp") then
            pcall(function() v:FireServer() end)
        end
    end
end

local function travarPersonagem(char)
    local hum = char:FindFirstChild("Humanoid")
    if hum then
        hum:ChangeState(Enum.HumanoidStateType.Physics)
        hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
    end
    for _, v in pairs(char:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Velocity = Vector3.zero
            v.RotVelocity = Vector3.zero
        end
    end
end

local function matarSeguro()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        saveDeathPosition(char)
        travarPersonagem(char)
        task.wait(0.7)
        char.Humanoid:TakeDamage(char.Humanoid.MaxHealth)
    end
end

game.Players.LocalPlayer.CharacterAdded:Connect(function(char)
    respawnAtDeathPosition(char)
    task.wait(0.8)
    if ativo then
        teleportToTarget(char)
        task.wait(0.9)
        ativarPVP()
        task.wait(0.9)
        travarPersonagem(char)
        task.wait(0.7)
        matarSeguro()
    end
end)

while true do
    task.wait(intervalo)
    if ativo then
        ativarPVP()
        task.wait(1)
        local char = game.Players.LocalPlayer.Character
        if char then matarSeguro() end
    end
end
