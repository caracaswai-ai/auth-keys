-- ==========================================
-- 0. CONFIGURACIÓN Y SERVICIOS
-- ==========================================
local BASE_GITHUB_URL = "https://raw.githubusercontent.com/caracaswai-ai/auth-keys/refs/heads/main/keys.json"

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local AnalyticsService = game:GetService("RbxAnalyticsService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local CoreGui = game:GetService("CoreGui")
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local CONFIG_FOLDER = "01Panel_Configs"
local CONFIG_FILE_NAME = CONFIG_FOLDER .. "/01Panel_X_Jpanel_Config_" .. tostring(LocalPlayer.UserId) .. ".json"

local success, clientId = pcall(function()
	return AnalyticsService:GetClientId()
end)
local deviceID = (success and clientId) or tostring(LocalPlayer.UserId)

local function safeDrawing(className, props)
	local ok, obj = pcall(function()
		return Drawing.new(className)
	end)
	if not ok or not obj then return nil end
	if props then
		for k, v in pairs(props) do
			pcall(function() obj[k] = v end)
		end
	end
	return obj
end

local function safeRemoveDrawing(obj)
	if not obj then return end
	pcall(function()
		if obj.Remove then
			obj:Remove()
		elseif obj.Destroy then
			obj:Destroy()
		end
	end)
end

-- ==========================================
-- 1. SCREEN GUI INDEPENDIENTE PARA EL CONTADOR
-- ==========================================
local counterGui = Instance.new("ScreenGui")
counterGui.Name = "01Counter_Independent"
counterGui.ResetOnSpawn = false
counterGui.DisplayOrder = 999998
counterGui.IgnoreGuiInset = true
counterGui.Enabled = true

local protectedCounter = pcall(function()
	if syn and syn.protect_gui then
		syn.protect_gui(counterGui)
		counterGui.Parent = CoreGui
	elseif protectgui then
		protectgui(counterGui)
		counterGui.Parent = CoreGui
	else
		counterGui.Parent = PlayerGui
	end
end)
if not protectedCounter then
	counterGui.Parent = PlayerGui
end

local topIndicatorFrame = Instance.new("Frame")
topIndicatorFrame.Name = "TopIndicatorFrame"
topIndicatorFrame.Size = UDim2.new(0, 90, 0, 26)
topIndicatorFrame.Position = UDim2.new(0.5, -45, 0, 10)
topIndicatorFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
topIndicatorFrame.BorderSizePixel = 0
topIndicatorFrame.Visible = false
topIndicatorFrame.Parent = counterGui

local topIndCorner = Instance.new("UICorner")
topIndCorner.CornerRadius = UDim.new(0, 6)
topIndCorner.Parent = topIndicatorFrame

local topIndStroke = Instance.new("UIStroke")
topIndStroke.Color = Color3.fromRGB(50, 50, 65)
topIndStroke.Thickness = 1
topIndStroke.Parent = topIndicatorFrame

local iconLabel = Instance.new("TextLabel")
iconLabel.Size = UDim2.new(0, 30, 1, 0)
iconLabel.BackgroundTransparency = 1
iconLabel.Text = "👤"
iconLabel.TextSize = 13
iconLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
iconLabel.Parent = topIndicatorFrame

local countLabel = Instance.new("TextLabel")
countLabel.Name = "CountLabel"
countLabel.Size = UDim2.new(1, -30, 1, 0)
countLabel.Position = UDim2.new(0, 30, 0, 0)
countLabel.BackgroundTransparency = 1
countLabel.Text = "0"
countLabel.Font = Enum.Font.GothamBold
countLabel.TextSize = 12
countLabel.TextColor3 = Color3.fromRGB(255, 100, 200)
countLabel.TextXAlignment = Enum.TextXAlignment.Left
countLabel.Parent = topIndicatorFrame

-- ==========================================
-- 2. SCREEN GUI PRINCIPAL (MENÚ Y KEY SYSTEM)
-- ==========================================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "01Panel_X_Jpanel"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 999999
screenGui.IgnoreGuiInset = true
screenGui.Enabled = true

local protected = pcall(function()
	if syn and syn.protect_gui then
		syn.protect_gui(screenGui)
		screenGui.Parent = CoreGui
	elseif protectgui then
		protectgui(screenGui)
		screenGui.Parent = CoreGui
	else
		screenGui.Parent = PlayerGui
	end
end)
if not protected then
	screenGui.Parent = PlayerGui
end

-- Ventana de Autenticación (Key System)
local keyFrame = Instance.new("Frame")
keyFrame.Name = "KeyFrame"
keyFrame.Size = UDim2.new(0, 380, 0, 200)
keyFrame.Position = UDim2.new(0.5, -190, 0.5, -100)
keyFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
keyFrame.BorderSizePixel = 0
keyFrame.Visible = true
keyFrame.Active = true
keyFrame.Draggable = true
keyFrame.Parent = screenGui

local keyCorner = Instance.new("UICorner")
keyCorner.CornerRadius = UDim.new(0, 8)
keyCorner.Parent = keyFrame

local keyStroke = Instance.new("UIStroke")
keyStroke.Color = Color3.fromRGB(45, 45, 55)
keyStroke.Thickness = 1
keyStroke.Parent = keyFrame

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, -20, 0, 40)
keyTitle.Position = UDim2.new(0, 20, 0, 10)
keyTitle.BackgroundTransparency = 1
keyTitle.Text = "01Panel X Jpanel"
keyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
keyTitle.Font = Enum.Font.GothamBold
keyTitle.TextSize = 16
keyTitle.TextXAlignment = Enum.TextXAlignment.Left
keyTitle.Parent = keyFrame

local keySubtitle = Instance.new("TextLabel")
keySubtitle.Size = UDim2.new(1, -40, 0, 20)
keySubtitle.Position = UDim2.new(0, 20, 0, 35)
keySubtitle.BackgroundTransparency = 1
keySubtitle.Text = "Autenticación requerida para continuar"
keySubtitle.TextColor3 = Color3.fromRGB(140, 140, 160)
keySubtitle.Font = Enum.Font.Gotham
keySubtitle.TextSize = 12
keySubtitle.TextXAlignment = Enum.TextXAlignment.Left
keySubtitle.Parent = keyFrame

local keyBox = Instance.new("TextBox")
keyBox.Name = "KeyBox"
keyBox.Size = UDim2.new(1, -40, 0, 42)
keyBox.Position = UDim2.new(0, 20, 0, 75)
keyBox.PlaceholderText = "Ingresar key"
keyBox.Text = ""
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.PlaceholderColor3 = Color3.fromRGB(110, 110, 130)
keyBox.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
keyBox.BorderSizePixel = 0
keyBox.ClearTextOnFocus = false
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 14
keyBox.Parent = keyFrame

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = keyBox

local boxStroke = Instance.new("UIStroke")
boxStroke.Color = Color3.fromRGB(50, 50, 65)
boxStroke.Thickness = 1
boxStroke.Parent = keyBox

local verifyButton = Instance.new("TextButton")
verifyButton.Name = "VerifyButton"
verifyButton.Size = UDim2.new(1, -40, 0, 42)
verifyButton.Position = UDim2.new(0, 20, 0, 135)
verifyButton.Text = "VERIFICAR"
verifyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
verifyButton.BackgroundColor3 = Color3.fromRGB(190, 20, 120)
verifyButton.BorderSizePixel = 0
verifyButton.Font = Enum.Font.GothamBold
verifyButton.TextSize = 13
verifyButton.Parent = keyFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 6)
btnCorner.Parent = verifyButton

-- ==========================================
-- 3. PANEL PRINCIPAL
-- ==========================================
local PANEL_WIDTH = 590
local PANEL_HEIGHT = 440

local mainPanel = Instance.new("Frame")
mainPanel.Name = "MainPanel"
mainPanel.Size = UDim2.new(0, PANEL_WIDTH, 0, PANEL_HEIGHT)
mainPanel.Position = UDim2.new(0.5, -PANEL_WIDTH / 2, 0.5, -PANEL_HEIGHT / 2)
mainPanel.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
mainPanel.BorderSizePixel = 0
mainPanel.ClipsDescendants = true
mainPanel.Visible = false
mainPanel.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = mainPanel

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(45, 45, 58)
mainStroke.Thickness = 1
mainStroke.Parent = mainPanel

-- Barra superior
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 46)
topBar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
topBar.BorderSizePixel = 0
topBar.Parent = mainPanel

local topBarCorner = Instance.new("UICorner")
topBarCorner.CornerRadius = UDim.new(0, 8)
topBarCorner.Parent = topBar

local fixTopBar = Instance.new("Frame")
fixTopBar.Size = UDim2.new(1, 0, 0, 10)
fixTopBar.Position = UDim2.new(0, 0, 1, -10)
fixTopBar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
fixTopBar.BorderSizePixel = 0
fixTopBar.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 220, 1, 0)
titleLabel.Position = UDim2.new(0, 15, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "01Panel X Jpanel"
titleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 14
titleLabel.Parent = topBar

local subTitleLabel = Instance.new("TextLabel")
subTitleLabel.Size = UDim2.new(0, 220, 0, 15)
subTitleLabel.Position = UDim2.new(0, 15, 0, 25)
subTitleLabel.BackgroundTransparency = 1
subTitleLabel.Text = "Key System | 01Hub"
subTitleLabel.TextColor3 = Color3.fromRGB(130, 130, 150)
subTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
subTitleLabel.Font = Enum.Font.Gotham
subTitleLabel.TextSize = 11
subTitleLabel.Parent = topBar

local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0, 8)
closeButton.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
closeButton.BackgroundTransparency = 0.6
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 70, 70)
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 14
closeButton.AutoButtonColor = false
closeButton.Parent = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeButton

local minimizeButton = Instance.new("TextButton")
minimizeButton.Name = "MinimizeButton"
minimizeButton.Size = UDim2.new(0, 30, 0, 30)
minimizeButton.Position = UDim2.new(1, -70, 0, 8)
minimizeButton.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
minimizeButton.BackgroundTransparency = 0.6
minimizeButton.Text = "-"
minimizeButton.TextColor3 = Color3.fromRGB(210, 210, 225)
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.TextSize = 18
minimizeButton.AutoButtonColor = false
minimizeButton.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 6)
minCorner.Parent = minimizeButton

local function attachButtonHover(btn, normalBg, hoverBg, normalText, hoverText)
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundColor3 = hoverBg,
			BackgroundTransparency = 0,
			TextColor3 = hoverText
		}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundColor3 = normalBg,
			BackgroundTransparency = 0.6,
			TextColor3 = normalText
		}):Play()
	end)
	btn.MouseButton1Down:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.08), { Size = UDim2.new(0, 27, 0, 27) }):Play()
	end)
	btn.MouseButton1Up:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 30, 0, 30) }):Play()
	end)
end

attachButtonHover(closeButton, Color3.fromRGB(25, 25, 32), Color3.fromRGB(160, 25, 45), Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 255, 255))
attachButtonHover(minimizeButton, Color3.fromRGB(25, 25, 32), Color3.fromRGB(42, 42, 54), Color3.fromRGB(210, 210, 225), Color3.fromRGB(255, 255, 255))

-- Menú lateral
local sideMenu = Instance.new("Frame")
sideMenu.Size = UDim2.new(0, 180, 1, -46)
sideMenu.Position = UDim2.new(0, 0, 0, 46)
sideMenu.BackgroundColor3 = Color3.fromRGB(13, 13, 16)
sideMenu.BorderSizePixel = 0
sideMenu.Parent = mainPanel

local mainCategoryLabel = Instance.new("TextLabel")
mainCategoryLabel.Size = UDim2.new(1, -20, 0, 25)
mainCategoryLabel.Position = UDim2.new(0, 15, 0, 10)
mainCategoryLabel.BackgroundTransparency = 1
mainCategoryLabel.Text = "MAIN"
mainCategoryLabel.TextColor3 = Color3.fromRGB(100, 100, 120)
mainCategoryLabel.Font = Enum.Font.GothamBold
mainCategoryLabel.TextSize = 11
mainCategoryLabel.TextXAlignment = Enum.TextXAlignment.Left
mainCategoryLabel.Parent = sideMenu

local function createSideTabButton(text, posY)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -16, 0, 38)
	btn.Position = UDim2.new(0, 8, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
	btn.BorderSizePixel = 0
	btn.Text = "    " .. text
	btn.TextColor3 = Color3.fromRGB(160, 160, 180)
	btn.Font = Enum.Font.GothamMedium
	btn.TextSize = 13
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.AutoButtonColor = false
	btn.Parent = sideMenu

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(190, 20, 120)
	stroke.Thickness = 1
	stroke.Transparency = 1
	stroke.Parent = btn

	return btn, stroke
end

local visualCatBtn, visualCatStroke = createSideTabButton("Visual", 40)
local aimbotCatBtn, aimbotCatStroke = createSideTabButton("Aimbot", 84)
local settingCatBtn, settingCatStroke = createSideTabButton("Setting", 128)

local visualTabFrame = Instance.new("Frame")
visualTabFrame.Name = "VisualTab"
visualTabFrame.Size = UDim2.new(1, -180, 1, -46)
visualTabFrame.Position = UDim2.new(0, 180, 0, 46)
visualTabFrame.BackgroundTransparency = 1
visualTabFrame.Visible = true
visualTabFrame.Parent = mainPanel

local aimbotTabFrame = Instance.new("Frame")
aimbotTabFrame.Name = "AimbotTab"
aimbotTabFrame.Size = UDim2.new(1, -180, 1, -46)
aimbotTabFrame.Position = UDim2.new(0, 180, 0, 46)
aimbotTabFrame.BackgroundTransparency = 1
aimbotTabFrame.Visible = false
aimbotTabFrame.Parent = mainPanel

local settingTabFrame = Instance.new("ScrollingFrame")
settingTabFrame.Name = "SettingTab"
settingTabFrame.Size = UDim2.new(1, -180, 1, -46)
settingTabFrame.Position = UDim2.new(0, 180, 0, 46)
settingTabFrame.BackgroundTransparency = 1
settingTabFrame.ScrollBarThickness = 4
settingTabFrame.CanvasSize = UDim2.new(0, 0, 0, 560)
settingTabFrame.Visible = false
settingTabFrame.Parent = mainPanel

local currentTabName = "Visual"
local visualHovered, aimbotHovered, settingHovered = false, false, false

local function animateTabButton(btn, stroke, active, hovered)
	local targetBg = active and Color3.fromRGB(30, 20, 38) or (hovered and Color3.fromRGB(24, 24, 31) or Color3.fromRGB(18, 18, 22))
	local targetText = active and Color3.fromRGB(255, 100, 200) or (hovered and Color3.fromRGB(230, 230, 245) or Color3.fromRGB(160, 160, 180))
	local targetStrokeTrans = active and 0.35 or (hovered and 0.75 or 1)
	local targetX = active and 11 or (hovered and 10 or 8)

	TweenService:Create(btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		BackgroundColor3 = targetBg,
		TextColor3 = targetText,
		Position = UDim2.new(0, targetX, 0, btn.Position.Y.Offset)
	}):Play()
	TweenService:Create(stroke, TweenInfo.new(0.18), { Transparency = targetStrokeTrans }):Play()
end

local function refreshTabs()
	visualTabFrame.Visible = (currentTabName == "Visual")
	aimbotTabFrame.Visible = (currentTabName == "Aimbot")
	settingTabFrame.Visible = (currentTabName == "Setting")
	animateTabButton(visualCatBtn, visualCatStroke, currentTabName == "Visual", visualHovered)
	animateTabButton(aimbotCatBtn, aimbotCatStroke, currentTabName == "Aimbot", aimbotHovered)
	animateTabButton(settingCatBtn, settingCatStroke, currentTabName == "Setting", settingHovered)
end

visualCatBtn.MouseEnter:Connect(function() visualHovered = true; refreshTabs() end)
visualCatBtn.MouseLeave:Connect(function() visualHovered = false; refreshTabs() end)
aimbotCatBtn.MouseEnter:Connect(function() aimbotHovered = true; refreshTabs() end)
aimbotCatBtn.MouseLeave:Connect(function() aimbotHovered = false; refreshTabs() end)
settingCatBtn.MouseEnter:Connect(function() settingHovered = true; refreshTabs() end)
settingCatBtn.MouseLeave:Connect(function() settingHovered = false; refreshTabs() end)

visualCatBtn.MouseButton1Click:Connect(function() currentTabName = "Visual"; refreshTabs() end)
aimbotCatBtn.MouseButton1Click:Connect(function() currentTabName = "Aimbot"; refreshTabs() end)
settingCatBtn.MouseButton1Click:Connect(function() currentTabName = "Setting"; refreshTabs() end)
refreshTabs()

-- ==========================================
-- HOTKEYS Y CONTROLES UI
-- ==========================================
local keybinds = {
	esp = nil,
	box = nil,
	names = nil,
	lines = nil,
	skeleton = nil,
	aimbot = nil,
	wallCheck = nil,
	fov = nil
}
local bindButtons = {}
local listeningBindId = nil
local toggleActions = {}

local function formatKeyCode(keyCode)
	return keyCode and keyCode.Name or "None"
end

local function refreshBindButtonText(bindId)
	local btn = bindButtons[bindId]
	if not btn then return end
	if listeningBindId == bindId then
		btn.Text = "..."
		btn.TextColor3 = Color3.fromRGB(255, 255, 120)
	else
		btn.Text = formatKeyCode(keybinds[bindId])
		btn.TextColor3 = keybinds[bindId] and Color3.fromRGB(255, 100, 200) or Color3.fromRGB(165, 165, 185)
	end
end

local function createToggleRow(parent, name, posY, bindId, rowHeight)
	local h = rowHeight or 42
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, -40, 0, h)
	frame.Position = UDim2.new(0, 20, 0, posY)
	frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
	frame.BorderSizePixel = 0
	frame.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = frame

	local rowStroke = Instance.new("UIStroke")
	rowStroke.Color = Color3.fromRGB(65, 55, 80)
	rowStroke.Thickness = 1
	rowStroke.Transparency = 0.85
	rowStroke.Parent = frame

	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1, -135, 1, 0)
	textLabel.Position = UDim2.new(0, 15, 0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = name
	textLabel.TextColor3 = Color3.fromRGB(220, 220, 230)
	textLabel.Font = Enum.Font.GothamMedium
	textLabel.TextSize = 13
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.Parent = frame

	local switchBg, circle, bindBtn
	if bindId then
		bindBtn = Instance.new("TextButton")
		bindBtn.Name = "BindButton_" .. tostring(bindId)
		bindBtn.Size = UDim2.new(0, 56, 0, 22)
		bindBtn.Position = UDim2.new(1, -118, 0.5, -11)
		bindBtn.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
		bindBtn.Text = "None"
		bindBtn.TextColor3 = Color3.fromRGB(165, 165, 185)
		bindBtn.Font = Enum.Font.GothamBold
		bindBtn.TextSize = 11
		bindBtn.AutoButtonColor = false
		bindBtn.BorderSizePixel = 0
		bindBtn.Parent = frame
		Instance.new("UICorner", bindBtn).CornerRadius = UDim.new(0, 5)
		bindButtons[bindId] = bindBtn
		bindBtn.MouseButton1Click:Connect(function()
			local prev = listeningBindId
			listeningBindId = (listeningBindId == bindId) and nil or bindId
			if prev then refreshBindButtonText(prev) end
			refreshBindButtonText(bindId)
		end)
	end

	switchBg = Instance.new("TextButton")
	switchBg.Size = UDim2.new(0, 44, 0, 22)
	switchBg.Position = UDim2.new(1, -54, 0.5, -11)
	switchBg.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
	switchBg.Text = ""
	switchBg.AutoButtonColor = false
	switchBg.BorderSizePixel = 0
	switchBg.Parent = frame
	Instance.new("UICorner", switchBg).CornerRadius = UDim.new(1, 0)

	circle = Instance.new("Frame")
	circle.Size = UDim2.new(0, 16, 0, 16)
	circle.Position = UDim2.new(0, 3, 0.5, -8)
	circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	circle.BorderSizePixel = 0
	circle.Parent = switchBg
	Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)

	return switchBg, circle, frame, rowStroke, textLabel
end

local function createStepperRow(parent, name, posY, initialText, onMinus, onPlus, rowHeight)
	local h = rowHeight or 36
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, -40, 0, h)
	frame.Position = UDim2.new(0, 20, 0, posY)
	frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
	frame.BorderSizePixel = 0
	frame.Parent = parent
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(0.46, -10, 1, 0)
	textLabel.Position = UDim2.new(0, 15, 0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = name
	textLabel.TextColor3 = Color3.fromRGB(220, 220, 230)
	textLabel.Font = Enum.Font.GothamMedium
	textLabel.TextSize = 13
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.Parent = frame

	local minusBtn = Instance.new("TextButton")
	minusBtn.Size = UDim2.new(0, 28, 0, 24)
	minusBtn.Position = UDim2.new(1, -124, 0.5, -12)
	minusBtn.BackgroundColor3 = Color3.fromRGB(38, 38, 48)
	minusBtn.Text = "-"
	minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	minusBtn.Font = Enum.Font.GothamBold
	minusBtn.TextSize = 15
	minusBtn.BorderSizePixel = 0
	minusBtn.Parent = frame
	Instance.new("UICorner", minusBtn).CornerRadius = UDim.new(0, 5)

	local valueLabel = Instance.new("TextLabel")
	valueLabel.Size = UDim2.new(0, 58, 0, 24)
	valueLabel.Position = UDim2.new(1, -94, 0.5, -12)
	valueLabel.BackgroundTransparency = 1
	valueLabel.Text = initialText
	valueLabel.TextColor3 = Color3.fromRGB(255, 100, 200)
	valueLabel.Font = Enum.Font.GothamBold
	valueLabel.TextSize = 12
	valueLabel.Parent = frame

	local plusBtn = Instance.new("TextButton")
	plusBtn.Size = UDim2.new(0, 28, 0, 24)
	plusBtn.Position = UDim2.new(1, -34, 0.5, -12)
	plusBtn.BackgroundColor3 = Color3.fromRGB(190, 20, 120)
	plusBtn.Text = "+"
	plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	plusBtn.Font = Enum.Font.GothamBold
	plusBtn.TextSize = 15
	plusBtn.BorderSizePixel = 0
	plusBtn.Parent = frame
	Instance.new("UICorner", plusBtn).CornerRadius = UDim.new(0, 5)

	minusBtn.MouseButton1Click:Connect(function() onMinus(valueLabel) end)
	plusBtn.MouseButton1Click:Connect(function() onPlus(valueLabel) end)
	return valueLabel
end

local function createSelectorRow(parent, name, posY, options, currentIndex, onChange, rowHeight)
	local h = rowHeight or 36
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, -40, 0, h)
	frame.Position = UDim2.new(0, 20, 0, posY)
	frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
	frame.BorderSizePixel = 0
	frame.Parent = parent
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(0.45, -10, 1, 0)
	textLabel.Position = UDim2.new(0, 15, 0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = name
	textLabel.TextColor3 = Color3.fromRGB(220, 220, 230)
	textLabel.Font = Enum.Font.GothamMedium
	textLabel.TextSize = 13
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.Parent = frame

	local selectorBtn = Instance.new("TextButton")
	selectorBtn.Size = UDim2.new(0, 146, 0, 26)
	selectorBtn.Position = UDim2.new(1, -154, 0.5, -13)
	selectorBtn.BackgroundColor3 = Color3.fromRGB(38, 26, 44)
	selectorBtn.Text = options[currentIndex] .. " ▾"
	selectorBtn.TextColor3 = Color3.fromRGB(255, 100, 200)
	selectorBtn.Font = Enum.Font.GothamBold
	selectorBtn.TextSize = 12
	selectorBtn.BorderSizePixel = 0
	selectorBtn.Parent = frame
	Instance.new("UICorner", selectorBtn).CornerRadius = UDim.new(0, 6)

	local idx = currentIndex
	local function setOptionByValue(value)
		for i, opt in ipairs(options) do
			if opt == value then
				idx = i
				selectorBtn.Text = opt .. " ▾"
				onChange(opt)
				return
			end
		end
		idx = 1
		selectorBtn.Text = options[1] .. " ▾"
		onChange(options[1])
	end

	selectorBtn.MouseButton1Click:Connect(function()
		idx = (idx % #options) + 1
		local chosen = options[idx]
		selectorBtn.Text = chosen .. " ▾"
		onChange(chosen)
	end)

	return selectorBtn, setOptionByValue
end

-- Límites de distancia (100 a 10000)
local DISTANCE_MIN = 100
local DISTANCE_MAX = 10000
local DISTANCE_STEP = 100
local espMaxDistance = 5000
local aimbotMaxDistance = 2500

-- Opciones de Visual
local espToggle, espCircle, espRow, espStroke, espLabel = createToggleRow(visualTabFrame, "ESP (Highlight)", 16, "esp", 40)
local boxToggle, boxCircle, boxRow, boxStroke, boxLabel = createToggleRow(visualTabFrame, "Box", 62, "box", 40)
local namesToggle, namesCircle, namesRow, namesStroke, namesLabel = createToggleRow(visualTabFrame, "Names", 108, "names", 40)
local linesToggle, linesCircle, linesRow, linesStroke, linesLabel = createToggleRow(visualTabFrame, "Lines", 154, "lines", 40)
local skeletonToggle, skeletonCircle, skeletonRow, skeletonStroke, skeletonLabel = createToggleRow(visualTabFrame, "Skeleton (Ultra Thin)", 200, "skeleton", 40)

local espDistValueLabel = createStepperRow(visualTabFrame, "ESP Distance", 248, tostring(espMaxDistance),
	function(lbl)
		espMaxDistance = math.clamp(espMaxDistance - DISTANCE_STEP, DISTANCE_MIN, DISTANCE_MAX)
		lbl.Text = tostring(espMaxDistance)
	end,
	function(lbl)
		espMaxDistance = math.clamp(espMaxDistance + DISTANCE_STEP, DISTANCE_MIN, DISTANCE_MAX)
		lbl.Text = tostring(espMaxDistance)
	end, 36)

-- Estado y opciones de Aimbot
local aimbotActive = false
local showFovActive = false
local wallCheckActive = false
local fovRadius = 120
local fovTransparency = 0.00
local smoothness = 0.20
local clickModes = { "Click Derecho", "Click Izquierdo", "Ambos" }
local selectedClickMode = "Click Derecho"

local aimbotToggle, aimbotCircle, aimbotRow, aimbotStroke, aimbotLabel = createToggleRow(aimbotTabFrame, "Cursor Aimbot", 14, "aimbot", 36)
local wallCheckToggle, wallCheckCircle, wallRow, wallStroke, wallLabel = createToggleRow(aimbotTabFrame, "Wall Check", 56, "wallCheck", 36)
local fovToggle, fovCircleToggle, fovRow, fovStroke, fovLabel = createToggleRow(aimbotTabFrame, "Show FOV", 98, "fov", 36)

local _, setClickModeOption = createSelectorRow(aimbotTabFrame, "Aimbot Click", 140, clickModes, 1, function(chosen)
	selectedClickMode = chosen
end, 36)

local fovValueLabel = createStepperRow(aimbotTabFrame, "FOV Size", 182, tostring(fovRadius),
	function(lbl) fovRadius = math.clamp(fovRadius - 15, 20, 600); lbl.Text = tostring(fovRadius) end,
	function(lbl) fovRadius = math.clamp(fovRadius + 15, 20, 600); lbl.Text = tostring(fovRadius) end, 36)

local fovTransparencyValueLabel = createStepperRow(aimbotTabFrame, "FOV Transparency", 224, string.format("%.2f", fovTransparency),
	function(lbl) fovTransparency = math.clamp(fovTransparency - 0.05, 0.00, 1.00); lbl.Text = string.format("%.2f", fovTransparency) end,
	function(lbl) fovTransparency = math.clamp(fovTransparency + 0.05, 0.00, 1.00); lbl.Text = string.format("%.2f", fovTransparency) end, 36)

local smoothnessValueLabel = createStepperRow(aimbotTabFrame, "Smoothness", 266, string.format("%.2f", smoothness),
	function(lbl) smoothness = math.clamp(smoothness - 0.05, 0.05, 1.00); lbl.Text = string.format("%.2f", smoothness) end,
	function(lbl) smoothness = math.clamp(smoothness + 0.05, 0.05, 1.00); lbl.Text = string.format("%.2f", smoothness) end, 36)

local aimbotDistValueLabel = createStepperRow(aimbotTabFrame, "Aimbot Distance", 308, tostring(aimbotMaxDistance),
	function(lbl)
		aimbotMaxDistance = math.clamp(aimbotMaxDistance - DISTANCE_STEP, DISTANCE_MIN, DISTANCE_MAX)
		lbl.Text = tostring(aimbotMaxDistance)
	end,
	function(lbl)
		aimbotMaxDistance = math.clamp(aimbotMaxDistance + DISTANCE_STEP, DISTANCE_MIN, DISTANCE_MAX)
		lbl.Text = tostring(aimbotMaxDistance)
	end, 36)

local fovCircle = safeDrawing("Circle", {
	Visible = false,
	Thickness = 1.5,
	NumSides = 64,
	Radius = fovRadius,
	Transparency = 1 - fovTransparency,
	Filled = false,
	Color = Color3.fromRGB(255, 100, 200)
})

-- Drag & Drop
local function makeDraggable(topbarObject, targetObject)
	local dragging = false
	local dragInput, dragStart, startPos
	topbarObject.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = targetObject.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	topbarObject.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			targetObject.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end
makeDraggable(keyFrame, keyFrame)
makeDraggable(topBar, mainPanel)

-- ==========================================
-- 4. WHITELIST + ESP, BOX, NAMES, LINES, SKELETON Y AIMBOT
-- ==========================================
local espActive = false
local boxActive = false
local namesActive = false
local linesActive = false
local skeletonActive = false

local whitelistFriends = true
local whitelistUserIds = {}
local friendIdsCache = {}

task.spawn(function()
	pcall(function()
		local pages = Players:GetFriendsAsync(LocalPlayer.UserId)
		while true do
			for _, item in ipairs(pages:GetCurrentPage()) do
				friendIdsCache[tonumber(item.Id)] = true
			end
			if pages.IsFinished then break end
			pages:AdvanceToNextPageAsync()
		end
	end)
end)

local function isWhitelisted(player)
	if not player then return false end
	if whitelistFriends and friendIdsCache[player.UserId] then
		return true
	end
	return whitelistUserIds[player.UserId] == true
end

local lineDrawings = {}
local boxDrawings = {}
local nameDrawings = {}
local skeletonDrawings = {}
local charConnections = {}
local connection
local lockedTargetPlayer = nil

-- Skeleton fino y compatible con ejecutores
local SKELETON_THICKNESS = 1
local SKELETON_TRANSPARENCY = 0.65

local R15_BONES = {
	{ "Head", "UpperTorso" },
	{ "UpperTorso", "LowerTorso" },
	{ "UpperTorso", "LeftUpperArm" },
	{ "LeftUpperArm", "LeftLowerArm" },
	{ "LeftLowerArm", "LeftHand" },
	{ "UpperTorso", "RightUpperArm" },
	{ "RightUpperArm", "RightLowerArm" },
	{ "RightLowerArm", "RightHand" },
	{ "LowerTorso", "LeftUpperLeg" },
	{ "LeftUpperLeg", "LeftLowerLeg" },
	{ "LeftLowerLeg", "LeftFoot" },
	{ "LowerTorso", "RightUpperLeg" },
	{ "RightUpperLeg", "RightLowerLeg" },
	{ "RightLowerLeg", "RightFoot" },
}

local R6_BONES = {
	{ "Head", "Torso" },
	{ "Torso", "Left Arm" },
	{ "Torso", "Right Arm" },
	{ "Torso", "Left Leg" },
	{ "Torso", "Right Leg" },
}

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude

local function hasLineOfSight(char, headPart)
	if not Camera or not headPart then return false end
	local origin = Camera.CFrame.Position
	local direction = headPart.Position - origin
	local rayResult = workspace:Raycast(origin, direction, raycastParams)
	if not rayResult then return true end
	return rayResult.Instance:IsDescendantOf(char)
end

local function isAimClickHeld()
	local rightHeld = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
	local leftHeld = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
	if selectedClickMode == "Click Derecho" then return rightHeld
	elseif selectedClickMode == "Click Izquierdo" then return leftHeld
	elseif selectedClickMode == "Ambos" then return rightHeld or leftHeld end
	return false
end

local function moveCursorToward(targetScreenPos, alpha)
	local mousePos = UserInputService:GetMouseLocation()
	local deltaX = (targetScreenPos.X - mousePos.X) * alpha
	local deltaY = (targetScreenPos.Y - mousePos.Y) * alpha
	if math.abs(deltaX) < 0.1 and math.abs(deltaY) < 0.1 then return end
	if mousemoverel then mousemoverel(deltaX, deltaY)
	elseif Input and Input.MoveMouse then Input.MoveMouse(deltaX, deltaY) end
end

local function getPlayerAimTarget(player, localCharacter, localRoot)
	if not player or player == LocalPlayer or not Players:FindFirstChild(player.Name) then
		return nil
	end
	if isWhitelisted(player) then return nil end
	local char = player.Character
	if not char or char == localCharacter then return nil end

	local humanoid = char:FindFirstChildOfClass("Humanoid")
	local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
	local targetRoot = char:FindFirstChild("HumanoidRootPart") or head
	if not humanoid or humanoid.Health <= 0 or not head then return nil end

	if localRoot and targetRoot then
		if (localRoot.Position - targetRoot.Position).Magnitude > aimbotMaxDistance then
			return nil
		end
	end
	if wallCheckActive and not hasLineOfSight(char, head) then return nil end

	local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
	if not onScreen or screenPos.Z <= 0 then return nil end
	return Vector2.new(screenPos.X, screenPos.Y)
end

local function getLockedOrClosestTarget(localCharacter)
	local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")

	if lockedTargetPlayer then
		local lockedPos = getPlayerAimTarget(lockedTargetPlayer, localCharacter, localRoot)
		if lockedPos then
			return lockedPos
		end
		lockedTargetPlayer = nil
	end

	local mousePos = UserInputService:GetMouseLocation()
	local closestPlayer = nil
	local closestPos = nil
	local shortestDist = fovRadius

	for _, player in ipairs(Players:GetPlayers()) do
		local screenPos = getPlayerAimTarget(player, localCharacter, localRoot)
		if screenPos then
			local dist = (screenPos - mousePos).Magnitude
			if dist <= shortestDist then
				shortestDist = dist
				closestPlayer = player
				closestPos = screenPos
			end
		end
	end

	lockedTargetPlayer = closestPlayer
	return closestPos
end

local function cleanupHighlight(char)
	if char then
		local h = char:FindFirstChild("PermanentESP")
		if h then h:Destroy() end
	end
end

local function cleanupSkeleton(player)
	local lines = skeletonDrawings[player]
	if lines then
		for _, ln in ipairs(lines) do
			safeRemoveDrawing(ln)
		end
		skeletonDrawings[player] = nil
	end
end

local function hideSkeleton(player)
	local lines = skeletonDrawings[player]
	if lines then
		for _, ln in ipairs(lines) do
			pcall(function() ln.Visible = false end)
		end
	end
end

local function cleanupPlayerVisuals(player)
	if lockedTargetPlayer == player then
		lockedTargetPlayer = nil
	end
	safeRemoveDrawing(lineDrawings[player]); lineDrawings[player] = nil
	safeRemoveDrawing(boxDrawings[player]); boxDrawings[player] = nil
	safeRemoveDrawing(nameDrawings[player]); nameDrawings[player] = nil
	cleanupSkeleton(player)
	if player and player.Character then
		cleanupHighlight(player.Character)
	end
end

local function cleanupAllDrawings()
	lockedTargetPlayer = nil
	local seen = {}
	for player in pairs(lineDrawings) do seen[player] = true end
	for player in pairs(boxDrawings) do seen[player] = true end
	for player in pairs(nameDrawings) do seen[player] = true end
	for player in pairs(skeletonDrawings) do seen[player] = true end
	for _, plr in ipairs(Players:GetPlayers()) do seen[plr] = true end
	for player in pairs(seen) do
		cleanupPlayerVisuals(player)
	end
end

local function ensureSkeletonLines(player, count)
	local lines = skeletonDrawings[player]
	if not lines then
		lines = {}
		skeletonDrawings[player] = lines
	end
	for i = 1, count do
		if not lines[i] then
			lines[i] = safeDrawing("Line", {
				Visible = false,
				Thickness = SKELETON_THICKNESS,
				Transparency = SKELETON_TRANSPARENCY
			})
		end
	end
	for i = count + 1, #lines do
		safeRemoveDrawing(lines[i])
		lines[i] = nil
	end
	return lines
end

local function resolveBonePart(char, boneName)
	local direct = char:FindFirstChild(boneName)
	if direct and direct:IsA("BasePart") then
		return direct
	end
	if boneName == "UpperTorso" or boneName == "LowerTorso" then
		local torso = char:FindFirstChild("Torso")
		if torso and torso:IsA("BasePart") then return torso end
	end
	return nil
end

local function renderSkeleton(player, char, humanoid, color)
	local isR6 = (humanoid and humanoid.RigType == Enum.HumanoidRigType.R6)
		or (char:FindFirstChild("Torso") ~= nil and char:FindFirstChild("UpperTorso") == nil)
	local bones = isR6 and R6_BONES or R15_BONES
	local lines = ensureSkeletonLines(player, #bones)
	local vp = Camera.ViewportSize

	for i, bone in ipairs(bones) do
		local ln = lines[i]
		if ln then
			local p0 = resolveBonePart(char, bone[1])
			local p1 = resolveBonePart(char, bone[2])
			local visible = false

			if p0 and p1 then
				local pos0 = Camera:WorldToViewportPoint(p0.Position)
				local pos1 = Camera:WorldToViewportPoint(p1.Position)
				if pos0.Z > 0 and pos1.Z > 0 then
					local x0 = math.clamp(pos0.X, -200, vp.X + 200)
					local y0 = math.clamp(pos0.Y, -200, vp.Y + 200)
					local x1 = math.clamp(pos1.X, -200, vp.X + 200)
					local y1 = math.clamp(pos1.Y, -200, vp.Y + 200)
					pcall(function()
						ln.From = Vector2.new(x0, y0)
						ln.To = Vector2.new(x1, y1)
						ln.Color = color
						ln.Transparency = SKELETON_TRANSPARENCY
						ln.Thickness = SKELETON_THICKNESS
						ln.Visible = true
					end)
					visible = true
				end
			end

			if not visible then
				pcall(function() ln.Visible = false end)
			end
		end
	end
end

local function getCharacterBoxBounds(char, humanoid, rootPart, head)
	local anchor = rootPart or head
	if not anchor then return nil end

	local hipHeight = (humanoid and humanoid.HipHeight > 0) and humanoid.HipHeight or 2
	local headTopWorld = head
		and (head.Position + Vector3.new(0, (head.Size.Y * 0.5) + 0.45, 0))
		or (anchor.Position + Vector3.new(0, hipHeight + 1.5, 0))
	local feetWorld = anchor.Position - Vector3.new(0, hipHeight + 1.05, 0)

	local topScreen, topOn = Camera:WorldToViewportPoint(headTopWorld)
	local bottomScreen, bottomOn = Camera:WorldToViewportPoint(feetWorld)
	if topScreen.Z <= 0 and bottomScreen.Z <= 0 then
		return nil
	end
	if not (topOn or bottomOn) then
		return nil
	end

	local rootScreen = Camera:WorldToViewportPoint(anchor.Position)
	local centerX = (topScreen.Z > 0 and bottomScreen.Z > 0)
		and ((topScreen.X + bottomScreen.X) * 0.5)
		or rootScreen.X

	local topY = (topScreen.Z > 0) and topScreen.Y or (bottomScreen.Y - 40)
	local bottomY = (bottomScreen.Z > 0) and bottomScreen.Y or (topScreen.Y + 40)
	if bottomY < topY then
		topY, bottomY = bottomY, topY
	end

	local height = math.clamp(bottomY - topY, 12, 600)
	local width = math.clamp(height * 0.58, 8, 360)
	local leftX = centerX - (width * 0.5)

	return leftX, topY, width, height, centerX
end

local function updateFeatures()
	Camera = workspace.CurrentCamera
	if not Camera then return end

	local activePlayers = {}
	local localCharacter = LocalPlayer.Character
	local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")
	raycastParams.FilterDescendantsInstances = localCharacter and {localCharacter} or {}

	local playersWithLinesCount = 0

	for _, player in ipairs(Players:GetPlayers()) do
		if player == LocalPlayer or isWhitelisted(player) then
			cleanupPlayerVisuals(player)
			continue
		end

		local char = player.Character
		if not char then
			cleanupPlayerVisuals(player)
			continue
		end

		local humanoid = char:FindFirstChildOfClass("Humanoid")
		local rootPart = char:FindFirstChild("HumanoidRootPart")
		local head = char:FindFirstChild("Head")

		local dist = (localRoot and rootPart) and (localRoot.Position - rootPart.Position).Magnitude or math.huge
		local inRange = dist <= espMaxDistance
		local isAlive = (humanoid ~= nil) and (humanoid.Health > 0) and inRange
		activePlayers[player] = true

		local isBehindWall = (head and isAlive) and (not hasLineOfSight(char, head)) or false
		local accentColor = isBehindWall and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
		local skeletonColor = isBehindWall and Color3.fromRGB(120, 255, 160) or Color3.fromRGB(255, 120, 185)

		-- 1. ESP Highlight
		local highlight = char:FindFirstChild("PermanentESP")
		if espActive and isAlive then
			if not highlight then
				highlight = Instance.new("Highlight")
				highlight.Name = "PermanentESP"
				highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
				highlight.OutlineTransparency = 0
				highlight.Parent = char
			end
			highlight.FillColor = accentColor
			highlight.FillTransparency = isBehindWall and 0.5 or 0.4
		elseif highlight then
			highlight:Destroy()
		end

		local leftX, topY, boxW, boxH, centerX
		if (boxActive or namesActive) and isAlive then
			leftX, topY, boxW, boxH, centerX = getCharacterBoxBounds(char, humanoid, rootPart, head)
		end

		-- 2. Box 2D (envolviendo al personaje completo de pies a cabeza)
		if boxActive and isAlive and leftX then
			if not boxDrawings[player] then
				boxDrawings[player] = safeDrawing("Square", {
					Visible = false,
					Thickness = 1,
					Filled = false
				})
			end
			local sq = boxDrawings[player]
			if sq then
				sq.Thickness = 1
				sq.Size = Vector2.new(boxW, boxH)
				sq.Position = Vector2.new(leftX, topY)
				sq.Color = accentColor
				sq.Visible = true
			end
		elseif boxDrawings[player] then
			boxDrawings[player].Visible = false
		end

		-- 3. Names + Distancia
		if namesActive and isAlive and centerX then
			if not nameDrawings[player] then
				nameDrawings[player] = safeDrawing("Text", {
					Visible = false,
					Center = true,
					Outline = true,
					Size = 10,
					Color = Color3.fromRGB(255, 255, 255)
				})
			end
			local txt = nameDrawings[player]
			if txt then
				local baseName = (player.DisplayName ~= "" and player.DisplayName) or player.Name
				if #baseName > 10 then
					baseName = string.sub(baseName, 1, 10)
				end
				local distText = (dist < math.huge) and string.format(" (%dm)", math.floor(dist + 0.5)) or ""
				txt.Text = baseName .. distText
				txt.Size = 10
				txt.Position = Vector2.new(centerX, topY - 12)
				txt.Color = isBehindWall and Color3.fromRGB(160, 255, 175) or Color3.fromRGB(255, 220, 235)
				txt.Visible = true
			end
		elseif nameDrawings[player] then
			nameDrawings[player].Visible = false
		end

		-- 4. Lines
		if linesActive and isAlive and head then
			local headPos, onScreen = Camera:WorldToViewportPoint(head.Position)
			if not lineDrawings[player] then
				lineDrawings[player] = safeDrawing("Line", { Visible = false, Thickness = 1.5 })
			end
			local line = lineDrawings[player]
			if line and onScreen and headPos.Z > 0 then
				line.From = Vector2.new(Camera.ViewportSize.X / 2, 0)
				line.To = Vector2.new(headPos.X, headPos.Y)
				line.Color = accentColor
				line.Visible = true
				playersWithLinesCount += 1
			elseif line then
				line.Visible = false
			end
		elseif lineDrawings[player] then
			lineDrawings[player].Visible = false
		end

		-- 5. Skeleton (fino y fijo al personaje)
		if skeletonActive and isAlive then
			renderSkeleton(player, char, humanoid, skeletonColor)
		else
			hideSkeleton(player)
		end
	end

	-- 6. Aimbot + FOV (fijo mientras se mantenga presionada la tecla)
	if aimbotActive and fovCircle then
		fovCircle.Position = UserInputService:GetMouseLocation()
		fovCircle.Radius = fovRadius
		fovCircle.Transparency = 1 - fovTransparency
		fovCircle.Visible = showFovActive and (fovTransparency < 1.00)
		if isAimClickHeld() then
			local targetPos = getLockedOrClosestTarget(localCharacter)
			if targetPos then moveCursorToward(targetPos, smoothness) end
		else
			lockedTargetPlayer = nil
		end
	else
		lockedTargetPlayer = nil
		if fovCircle then fovCircle.Visible = false end
	end

	topIndicatorFrame.Visible = linesActive
	if linesActive then
		countLabel.Text = tostring(playersWithLinesCount)
	end

	for player in pairs(lineDrawings) do
		if not activePlayers[player] or not Players:FindFirstChild(player.Name) then
			cleanupPlayerVisuals(player)
		end
	end
	for player in pairs(skeletonDrawings) do
		if not activePlayers[player] or not Players:FindFirstChild(player.Name) then
			cleanupPlayerVisuals(player)
		end
	end
end

local function checkConnection()
	if espActive or boxActive or namesActive or linesActive or skeletonActive or aimbotActive then
		if not connection then
			connection = RunService.RenderStepped:Connect(updateFeatures)
		end
	else
		if connection then
			connection:Disconnect()
			connection = nil
		end
		topIndicatorFrame.Visible = false
		if fovCircle then fovCircle.Visible = false end
		cleanupAllDrawings()
	end
end

local function setSwitchVisual(btn, circle, row, stroke, label, active)
	TweenService:Create(btn, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		BackgroundColor3 = active and Color3.fromRGB(210, 30, 140) or Color3.fromRGB(45, 45, 55)
	}):Play()
	TweenService:Create(circle, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = active and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
	}):Play()
	if row then TweenService:Create(row, TweenInfo.new(0.2), { BackgroundColor3 = active and Color3.fromRGB(27, 22, 34) or Color3.fromRGB(22, 22, 28) }):Play() end
	if stroke then TweenService:Create(stroke, TweenInfo.new(0.2), { Color = active and Color3.fromRGB(210, 30, 140) or Color3.fromRGB(65, 55, 80), Transparency = active and 0.55 or 0.85 }):Play() end
	if label then TweenService:Create(label, TweenInfo.new(0.2), { TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 220, 230) }):Play() end
end

local function applyEspState(s) espActive = (s == true); setSwitchVisual(espToggle, espCircle, espRow, espStroke, espLabel, espActive); checkConnection() end
local function applyBoxState(s) boxActive = (s == true); setSwitchVisual(boxToggle, boxCircle, boxRow, boxStroke, boxLabel, boxActive); checkConnection() end
local function applyNamesState(s) namesActive = (s == true); setSwitchVisual(namesToggle, namesCircle, namesRow, namesStroke, namesLabel, namesActive); checkConnection() end
local function applyLinesState(s) linesActive = (s == true); setSwitchVisual(linesToggle, linesCircle, linesRow, linesStroke, linesLabel, linesActive); checkConnection() end
local function applySkeletonState(s) skeletonActive = (s == true); setSwitchVisual(skeletonToggle, skeletonCircle, skeletonRow, skeletonStroke, skeletonLabel, skeletonActive); checkConnection() end
local function applyAimbotState(s)
	aimbotActive = (s == true)
	if not aimbotActive then lockedTargetPlayer = nil end
	setSwitchVisual(aimbotToggle, aimbotCircle, aimbotRow, aimbotStroke, aimbotLabel, aimbotActive)
	checkConnection()
end
local function applyWallCheckState(s) wallCheckActive = (s == true); setSwitchVisual(wallCheckToggle, wallCheckCircle, wallRow, wallStroke, wallLabel, wallCheckActive) end
local function applyFovState(s) showFovActive = (s == true); setSwitchVisual(fovToggle, fovCircleToggle, fovRow, fovStroke, fovLabel, showFovActive) end

local function enforceAllFeaturesOffOnStart()
	applyEspState(false); applyBoxState(false); applyNamesState(false); applyLinesState(false); applySkeletonState(false)
	applyWallCheckState(false); applyFovState(false); applyAimbotState(false)
end

toggleActions.esp = function() applyEspState(not espActive) end
toggleActions.box = function() applyBoxState(not boxActive) end
toggleActions.names = function() applyNamesState(not namesActive) end
toggleActions.lines = function() applyLinesState(not linesActive) end
toggleActions.skeleton = function() applySkeletonState(not skeletonActive) end
toggleActions.aimbot = function() applyAimbotState(not aimbotActive) end
toggleActions.wallCheck = function() applyWallCheckState(not wallCheckActive) end
toggleActions.fov = function() applyFovState(not showFovActive) end

espToggle.MouseButton1Click:Connect(toggleActions.esp)
boxToggle.MouseButton1Click:Connect(toggleActions.box)
namesToggle.MouseButton1Click:Connect(toggleActions.names)
linesToggle.MouseButton1Click:Connect(toggleActions.lines)
skeletonToggle.MouseButton1Click:Connect(toggleActions.skeleton)
aimbotToggle.MouseButton1Click:Connect(toggleActions.aimbot)
wallCheckToggle.MouseButton1Click:Connect(toggleActions.wallCheck)
fovToggle.MouseButton1Click:Connect(toggleActions.fov)

enforceAllFeaturesOffOnStart()

local function hookPlayer(player)
	if charConnections[player] then charConnections[player]:Disconnect() end
	charConnections[player] = player.CharacterRemoving:Connect(function(char)
		if lockedTargetPlayer == player then lockedTargetPlayer = nil end
		cleanupHighlight(char)
		hideSkeleton(player)
	end)
end
for _, plr in ipairs(Players:GetPlayers()) do hookPlayer(plr) end
Players.PlayerAdded:Connect(hookPlayer)
Players.PlayerRemoving:Connect(function(player)
	cleanupPlayerVisuals(player)
	if charConnections[player] then charConnections[player]:Disconnect(); charConnections[player] = nil end
end)

-- ==========================================
-- 4.1 SETTING: SAVE / LOAD / RESET + WHITELIST + PERFIL
-- ==========================================
local savedConfigMemory = nil

local settingHeaderLabel = Instance.new("TextLabel")
settingHeaderLabel.Size = UDim2.new(1, -40, 0, 24)
settingHeaderLabel.Position = UDim2.new(0, 20, 0, 14)
settingHeaderLabel.BackgroundTransparency = 1
settingHeaderLabel.Text = "CONFIGURACIÓN DEL PANEL"
settingHeaderLabel.TextColor3 = Color3.fromRGB(220, 220, 235)
settingHeaderLabel.Font = Enum.Font.GothamBold
settingHeaderLabel.TextSize = 13
settingHeaderLabel.TextXAlignment = Enum.TextXAlignment.Left
settingHeaderLabel.Parent = settingTabFrame

local configStatusLabel = Instance.new("TextLabel")
configStatusLabel.Size = UDim2.new(1, -40, 0, 18)
configStatusLabel.Position = UDim2.new(0, 20, 0, 38)
configStatusLabel.BackgroundTransparency = 1
configStatusLabel.Text = "Estado: Listo (User ID " .. tostring(LocalPlayer.UserId) .. ")"
configStatusLabel.TextColor3 = Color3.fromRGB(150, 150, 175)
configStatusLabel.Font = Enum.Font.Gotham
configStatusLabel.TextSize = 11
configStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
configStatusLabel.Parent = settingTabFrame

local function createConfigActionButton(text, posX, accentColor)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 116, 0, 36)
	btn.Position = UDim2.new(0, posX, 0, 64)
	btn.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(240, 240, 250)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.BorderSizePixel = 0
	btn.Parent = settingTabFrame
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	local stroke = Instance.new("UIStroke", btn)
	stroke.Color = accentColor
	stroke.Thickness = 1
	stroke.Transparency = 0.45
	return btn
end

local loadConfigBtn = createConfigActionButton("Load config", 20, Color3.fromRGB(90, 190, 255))
local saveConfigBtn = createConfigActionButton("Save config", 147, Color3.fromRGB(210, 30, 140))
local resetConfigBtn = createConfigActionButton("Reset config", 274, Color3.fromRGB(235, 80, 95))

-- Whitelist UI
local friendsToggle, friendsCircle, friendsRow, friendsStroke, friendsLabel = createToggleRow(settingTabFrame, "Whitelist Amigos", 116, nil, 38)

local wlInput = Instance.new("TextBox")
wlInput.Size = UDim2.new(1, -154, 0, 34)
wlInput.Position = UDim2.new(0, 20, 0, 164)
wlInput.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
wlInput.PlaceholderText = "UserId o nombre para whitelist"
wlInput.Text = ""
wlInput.TextColor3 = Color3.fromRGB(255, 255, 255)
wlInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 140)
wlInput.Font = Enum.Font.Gotham
wlInput.TextSize = 12
wlInput.ClearTextOnFocus = false
wlInput.Parent = settingTabFrame
Instance.new("UICorner", wlInput).CornerRadius = UDim.new(0, 6)

local wlAddBtn = Instance.new("TextButton")
wlAddBtn.Size = UDim2.new(0, 104, 0, 34)
wlAddBtn.Position = UDim2.new(1, -124, 0, 164)
wlAddBtn.BackgroundColor3 = Color3.fromRGB(190, 20, 120)
wlAddBtn.Text = "+ Agregar"
wlAddBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
wlAddBtn.Font = Enum.Font.GothamBold
wlAddBtn.TextSize = 12
wlAddBtn.Parent = settingTabFrame
Instance.new("UICorner", wlAddBtn).CornerRadius = UDim.new(0, 6)

local wlListLabel = Instance.new("TextLabel")
wlListLabel.Size = UDim2.new(1, -40, 0, 64)
wlListLabel.Position = UDim2.new(0, 20, 0, 206)
wlListLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
wlListLabel.Text = "Whitelist manual: vacía"
wlListLabel.TextColor3 = Color3.fromRGB(185, 185, 205)
wlListLabel.Font = Enum.Font.Gotham
wlListLabel.TextSize = 11
wlListLabel.TextWrapped = true
wlListLabel.TextXAlignment = Enum.TextXAlignment.Left
wlListLabel.TextYAlignment = Enum.TextYAlignment.Top
wlListLabel.Parent = settingTabFrame
Instance.new("UICorner", wlListLabel).CornerRadius = UDim.new(0, 6)

local function refreshWhitelistLabel()
	local parts = {}
	for uid in pairs(whitelistUserIds) do
		table.insert(parts, tostring(uid))
	end
	wlListLabel.Text = #parts > 0 and ("  Whitelist manual: " .. table.concat(parts, ", ")) or "  Whitelist manual: vacía (escribe un ID/nombre para agregar o quitar)"
end
refreshWhitelistLabel()

local function setFriendsWhitelist(state)
	whitelistFriends = (state == true)
	setSwitchVisual(friendsToggle, friendsCircle, friendsRow, friendsStroke, friendsLabel, whitelistFriends)
end
setFriendsWhitelist(true)

friendsToggle.MouseButton1Click:Connect(function()
	setFriendsWhitelist(not whitelistFriends)
end)

wlAddBtn.MouseButton1Click:Connect(function()
	local raw = (wlInput.Text or ""):match("^%s*(.-)%s*$")
	if raw == "" then return end
	local targetId = tonumber(raw)
	if not targetId then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr.Name:lower() == raw:lower() or plr.DisplayName:lower() == raw:lower() then
				targetId = plr.UserId
				break
			end
		end
		if not targetId then
			pcall(function() targetId = Players:GetUserIdFromNameAsync(raw) end)
		end
	end
	if targetId then
		if whitelistUserIds[targetId] then
			whitelistUserIds[targetId] = nil
			configStatusLabel.Text = "Estado: Removido de whitelist (" .. tostring(targetId) .. ")"
		else
			whitelistUserIds[targetId] = true
			configStatusLabel.Text = "Estado: Agregado a whitelist (" .. tostring(targetId) .. ")"
		end
		wlInput.Text = ""
		refreshWhitelistLabel()
	else
		configStatusLabel.Text = "Estado: No se encontró el usuario"
	end
end)

-- Persistencia en disco
local function ensureFolder()
	if type(makefolder) == "function" and type(isfolder) == "function" then
		pcall(function()
			if not isfolder(CONFIG_FOLDER) then makefolder(CONFIG_FOLDER) end
		end)
	end
end

local function serializeCurrentConfig()
	local bindsSerialized = {}
	for k, kc in pairs(keybinds) do bindsSerialized[k] = kc and kc.Name or nil end
	local wlSerialized = {}
	for uid in pairs(whitelistUserIds) do table.insert(wlSerialized, uid) end

	return {
		ownerUserId = LocalPlayer.UserId,
		ownerDeviceId = tostring(deviceID),
		espActive = espActive,
		boxActive = boxActive,
		namesActive = namesActive,
		linesActive = linesActive,
		skeletonActive = skeletonActive,
		espMaxDistance = espMaxDistance,
		aimbotActive = aimbotActive,
		wallCheckActive = wallCheckActive,
		showFovActive = showFovActive,
		fovRadius = fovRadius,
		fovTransparency = fovTransparency,
		smoothness = smoothness,
		aimbotMaxDistance = aimbotMaxDistance,
		selectedClickMode = selectedClickMode,
		whitelistFriends = whitelistFriends,
		whitelistUserIds = wlSerialized,
		keybinds = bindsSerialized
	}
end

local function writeConfigToDisk(cfg)
	if type(writefile) ~= "function" then return false end
	ensureFolder()
	local okEncode, encoded = pcall(function() return HttpService:JSONEncode(cfg) end)
	if not okEncode then return false end
	return pcall(function() writefile(CONFIG_FILE_NAME, encoded) end)
end

local function readConfigFromDisk()
	if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil, false end
	local okExists, exists = pcall(function() return isfile(CONFIG_FILE_NAME) end)
	if not okExists or not exists then return nil, false end
	local okRead, raw = pcall(function() return readfile(CONFIG_FILE_NAME) end)
	if not okRead or type(raw) ~= "string" or raw == "" then return nil, false end
	local okDecode, decoded = pcall(function() return HttpService:JSONDecode(raw) end)
	if not okDecode or type(decoded) ~= "table" then return nil, false end
	return decoded, true
end

local function deleteConfigFromDisk()
	if type(isfile) == "function" and type(delfile) == "function" then
		pcall(function()
			if isfile(CONFIG_FILE_NAME) then delfile(CONFIG_FILE_NAME) end
		end)
	end
end

local function applyConfigData(cfg)
	if type(cfg) ~= "table" then return end
	if tonumber(cfg.ownerUserId) ~= LocalPlayer.UserId then return end

	listeningBindId = nil
	espMaxDistance = math.clamp(tonumber(cfg.espMaxDistance) or 5000, DISTANCE_MIN, DISTANCE_MAX)
	espDistValueLabel.Text = tostring(espMaxDistance)

	aimbotMaxDistance = math.clamp(tonumber(cfg.aimbotMaxDistance) or 2500, DISTANCE_MIN, DISTANCE_MAX)
	aimbotDistValueLabel.Text = tostring(aimbotMaxDistance)

	fovRadius = math.clamp(tonumber(cfg.fovRadius) or 120, 20, 600)
	fovValueLabel.Text = tostring(fovRadius)

	fovTransparency = math.clamp(tonumber(cfg.fovTransparency) or 0.00, 0.00, 1.00)
	fovTransparencyValueLabel.Text = string.format("%.2f", fovTransparency)

	smoothness = math.clamp(tonumber(cfg.smoothness) or 0.20, 0.05, 1.00)
	smoothnessValueLabel.Text = string.format("%.2f", smoothness)

	if type(cfg.selectedClickMode) == "string" then setClickModeOption(cfg.selectedClickMode) end
	setFriendsWhitelist(cfg.whitelistFriends ~= false)

	whitelistUserIds = {}
	if type(cfg.whitelistUserIds) == "table" then
		for _, uid in ipairs(cfg.whitelistUserIds) do
			local num = tonumber(uid)
			if num then whitelistUserIds[num] = true end
		end
	end
	refreshWhitelistLabel()

	for bindId in pairs(keybinds) do
		local kcName = type(cfg.keybinds) == "table" and cfg.keybinds[bindId] or nil
		local resolvedKey = nil
		if type(kcName) == "string" then
			pcall(function()
				local e = Enum.KeyCode[kcName]
				if typeof(e) == "EnumItem" then resolvedKey = e end
			end)
		end
		keybinds[bindId] = resolvedKey
		refreshBindButtonText(bindId)
	end

	applyEspState(cfg.espActive == true)
	applyBoxState(cfg.boxActive == true)
	applyNamesState(cfg.namesActive == true)
	applyLinesState(cfg.linesActive == true)
	applySkeletonState(cfg.skeletonActive == true)
	applyWallCheckState(cfg.wallCheckActive == true)
	applyFovState(cfg.showFovActive == true)
	applyAimbotState(cfg.aimbotActive == true)
end

saveConfigBtn.MouseButton1Click:Connect(function()
	local cfg = serializeCurrentConfig()
	savedConfigMemory = cfg
	local okDisk = writeConfigToDisk(cfg)
	configStatusLabel.Text = okDisk
		and ("Estado: Config guardada en disco para " .. tostring(LocalPlayer.UserId) .. " ✔")
		or ("Estado: Guardada en sesión (executor sin writefile) ✔")
	configStatusLabel.TextColor3 = Color3.fromRGB(100, 235, 140)
end)

loadConfigBtn.MouseButton1Click:Connect(function()
	local diskCfg = readConfigFromDisk()
	local cfg = diskCfg or savedConfigMemory
	if not cfg then
		configStatusLabel.Text = "Estado: No tienes configuración guardada"
		configStatusLabel.TextColor3 = Color3.fromRGB(255, 180, 90)
		return
	end
	savedConfigMemory = cfg
	applyConfigData(cfg)
	configStatusLabel.Text = "Estado: Configuración cargada ✔"
	configStatusLabel.TextColor3 = Color3.fromRGB(110, 205, 255)
end)

resetConfigBtn.MouseButton1Click:Connect(function()
	savedConfigMemory = nil
	deleteConfigFromDisk()
	whitelistUserIds = {}
	refreshWhitelistLabel()
	setFriendsWhitelist(true)
	espMaxDistance = 5000; espDistValueLabel.Text = "5000"
	aimbotMaxDistance = 2500; aimbotDistValueLabel.Text = "2500"
	fovRadius = 120; fovValueLabel.Text = "120"
	fovTransparency = 0.00; fovTransparencyValueLabel.Text = "0.00"
	smoothness = 0.20; smoothnessValueLabel.Text = "0.20"
	setClickModeOption("Click Derecho")
	for bindId in pairs(keybinds) do keybinds[bindId] = nil; refreshBindButtonText(bindId) end
	enforceAllFeaturesOffOnStart()
	configStatusLabel.Text = "Estado: Configuración borrada y restablecida"
	configStatusLabel.TextColor3 = Color3.fromRGB(255, 115, 130)
end)

-- Tarjeta de perfil
local userProfileCard = Instance.new("Frame")
userProfileCard.Size = UDim2.new(1, -40, 0, 86)
userProfileCard.Position = UDim2.new(0, 20, 0, 290)
userProfileCard.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
userProfileCard.BorderSizePixel = 0
userProfileCard.Parent = settingTabFrame
Instance.new("UICorner", userProfileCard).CornerRadius = UDim.new(0, 8)

local avatarImage = Instance.new("ImageLabel")
avatarImage.Size = UDim2.new(0, 58, 0, 58)
avatarImage.Position = UDim2.new(0, 14, 0.5, -29)
avatarImage.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
avatarImage.Parent = userProfileCard
Instance.new("UICorner", avatarImage).CornerRadius = UDim.new(1, 0)

local displayNameText = (LocalPlayer.DisplayName ~= "" and LocalPlayer.DisplayName) or LocalPlayer.Name
local userNameLabel = Instance.new("TextLabel")
userNameLabel.Size = UDim2.new(1, -92, 0, 24)
userNameLabel.Position = UDim2.new(0, 82, 0, 16)
userNameLabel.BackgroundTransparency = 1
userNameLabel.Text = displayNameText .. " (@" .. LocalPlayer.Name .. ")"
userNameLabel.TextColor3 = Color3.fromRGB(245, 245, 255)
userNameLabel.Font = Enum.Font.GothamBold
userNameLabel.TextSize = 13
userNameLabel.TextXAlignment = Enum.TextXAlignment.Left
userNameLabel.Parent = userProfileCard

local userIdLabel = Instance.new("TextLabel")
userIdLabel.Size = UDim2.new(1, -92, 0, 20)
userIdLabel.Position = UDim2.new(0, 82, 0, 42)
userIdLabel.BackgroundTransparency = 1
userIdLabel.Text = "User ID: " .. tostring(LocalPlayer.UserId)
userIdLabel.TextColor3 = Color3.fromRGB(255, 100, 200)
userIdLabel.Font = Enum.Font.GothamMedium
userIdLabel.TextSize = 12
userIdLabel.TextXAlignment = Enum.TextXAlignment.Left
userIdLabel.Parent = userProfileCard

task.spawn(function()
	local ok, url = pcall(function()
		return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
	end)
	if ok and url and avatarImage.Parent then avatarImage.Image = url end
end)

-- ==========================================
-- 5. VALIDACIÓN DE KEYS
-- ==========================================
local isVerifyingKey = false
verifyButton.MouseButton1Click:Connect(function()
	if isVerifyingKey then return end
	local enteredKey = (keyBox.Text or ""):match("^%s*(.-)%s*$")
	if enteredKey == "" then
		keyBox.PlaceholderText = "Ingresa una key"
		return
	end

	isVerifyingKey = true
	verifyButton.Text = "VERIFICANDO..."
	local requestUrl = BASE_GITHUB_URL .. "?nocache=" .. tostring(os.clock())

	local okGet, response = pcall(function()
		if request then return request({Url = requestUrl, Method = "GET"}).Body
		elseif syn and syn.request then return syn.request({Url = requestUrl, Method = "GET"}).Body
		else return game:HttpGet(requestUrl) end
	end)

	if not okGet or not response then
		verifyButton.Text = "VERIFICAR"; keyBox.Text = ""; keyBox.PlaceholderText = "Error de red ❌"; isVerifyingKey = false; return
	end

	local okDecode, keysData = pcall(function() return HttpService:JSONDecode(response) end)
	if not okDecode or type(keysData) ~= "table" then
		verifyButton.Text = "VERIFICAR"; keyBox.Text = ""; keyBox.PlaceholderText = "Base de datos corrupta"; isVerifyingKey = false; return
	end

	local keyData = keysData[enteredKey]
	if not keyData then
		verifyButton.Text = "VERIFICAR"; keyBox.Text = ""; keyBox.PlaceholderText = "Key inválida"; isVerifyingKey = false; return
	end

	if type(keyData) == "table" then
		local status = type(keyData.status) == "string" and keyData.status:lower() or ""
		if status == "expired" or (keyData.expirationTime and os.time() >= tonumber(keyData.expirationTime)) then
			verifyButton.Text = "VERIFICAR"; keyBox.Text = ""; keyBox.PlaceholderText = "Key expirada ⏰"; isVerifyingKey = false; return
		end
		if keyData.robloxUserId and LocalPlayer.UserId ~= tonumber(keyData.robloxUserId) then
			verifyButton.Text = "VERIFICAR"; keyBox.Text = ""; keyBox.PlaceholderText = "Key no asignada a este usuario"; isVerifyingKey = false; return
		end
	end

	verifyButton.Text = "¡VERIFICADO!"
	task.wait(0.35)
	enforceAllFeaturesOffOnStart()

	local diskCfg = readConfigFromDisk()
	if diskCfg and tonumber(diskCfg.ownerUserId) == LocalPlayer.UserId then
		savedConfigMemory = diskCfg
		applyConfigData(diskCfg)
		configStatusLabel.Text = "Estado: Config persistida cargada automáticamente ✔"
	end

	keyFrame.Visible = false
	mainPanel.Visible = true
	isVerifyingKey = false
end)

-- ==========================================
-- 6. MINIMIZAR, CERRAR, HOTKEYS Y K
-- ==========================================
local isMinimized = false
minimizeButton.MouseButton1Click:Connect(function()
	isMinimized = not isMinimized
	sideMenu.Visible = not isMinimized
	visualTabFrame.Visible = (not isMinimized) and (currentTabName == "Visual")
	aimbotTabFrame.Visible = (not isMinimized) and (currentTabName == "Aimbot")
	settingTabFrame.Visible = (not isMinimized) and (currentTabName == "Setting")
	TweenService:Create(mainPanel, TweenInfo.new(0.22), {
		Size = isMinimized and UDim2.new(0, PANEL_WIDTH, 0, 46) or UDim2.new(0, PANEL_WIDTH, 0, PANEL_HEIGHT)
	}):Play()
	minimizeButton.Text = isMinimized and "+" or "-"
end)

closeButton.MouseButton1Click:Connect(function()
	listeningBindId = nil
	if connection then connection:Disconnect(); connection = nil end
	for _, conn in pairs(charConnections) do conn:Disconnect() end
	safeRemoveDrawing(fovCircle)
	cleanupAllDrawings()
	counterGui:Destroy()
	screenGui:Destroy()
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if input.UserInputType ~= Enum.UserInputType.Keyboard or input.KeyCode == Enum.KeyCode.Unknown then
		return
	end
	if listeningBindId then
		keybinds[listeningBindId] = (input.KeyCode == Enum.KeyCode.Escape) and nil or input.KeyCode
		local finishedId = listeningBindId
		listeningBindId = nil
		refreshBindButtonText(finishedId)
		return
	end
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.K then
		screenGui.Enabled = not screenGui.Enabled
		return
	end
	for bindId, boundKey in pairs(keybinds) do
		if boundKey and input.KeyCode == boundKey and toggleActions[bindId] then
			toggleActions[bindId]()
		end
	end
end)
