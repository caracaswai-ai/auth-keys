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

local success, clientId = pcall(function()
	return AnalyticsService:GetClientId()
end)
local deviceID = (success and clientId) or tostring(LocalPlayer.UserId)

-- ==========================================
-- 1. SCREEN GUI INDEPENDIENTE PARA EL CONTADOR (FIJO, NO SE QUITA CON LA TECLA K)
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
		TweenService:Create(btn, TweenInfo.new(0.08), {
			Size = UDim2.new(0, 27, 0, 27)
		}):Play()
	end)
	btn.MouseButton1Up:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Size = UDim2.new(0, 30, 0, 30)
		}):Play()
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

-- Contenedores de pestañas (Visual y Aimbot)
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

local currentTabName = "Visual"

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

	TweenService:Create(stroke, TweenInfo.new(0.18), {
		Transparency = targetStrokeTrans
	}):Play()
end

local visualHovered = false
local aimbotHovered = false

local function refreshTabs()
	local isVisual = (currentTabName == "Visual")
	visualTabFrame.Visible = isVisual
	aimbotTabFrame.Visible = not isVisual

	animateTabButton(visualCatBtn, visualCatStroke, isVisual, visualHovered)
	animateTabButton(aimbotCatBtn, aimbotCatStroke, not isVisual, aimbotHovered)
end

local function selectTab(tabName)
	currentTabName = tabName
	refreshTabs()
end

visualCatBtn.MouseEnter:Connect(function() visualHovered = true; refreshTabs() end)
visualCatBtn.MouseLeave:Connect(function() visualHovered = false; refreshTabs() end)
aimbotCatBtn.MouseEnter:Connect(function() aimbotHovered = true; refreshTabs() end)
aimbotCatBtn.MouseLeave:Connect(function() aimbotHovered = false; refreshTabs() end)

visualCatBtn.MouseButton1Click:Connect(function() selectTab("Visual") end)
aimbotCatBtn.MouseButton1Click:Connect(function() selectTab("Aimbot") end)
refreshTabs()

local function createToggleRow(parent, name, posY)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, -40, 0, 42)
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
	textLabel.Size = UDim2.new(1, -70, 1, 0)
	textLabel.Position = UDim2.new(0, 15, 0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = name
	textLabel.TextColor3 = Color3.fromRGB(220, 220, 230)
	textLabel.Font = Enum.Font.GothamMedium
	textLabel.TextSize = 13
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.Parent = frame

	local switchBg = Instance.new("TextButton")
	switchBg.Size = UDim2.new(0, 44, 0, 22)
	switchBg.Position = UDim2.new(1, -54, 0.5, -11)
	switchBg.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
	switchBg.Text = ""
	switchBg.AutoButtonColor = false
	switchBg.BorderSizePixel = 0
	switchBg.Parent = frame

	local bgCorner = Instance.new("UICorner")
	bgCorner.CornerRadius = UDim.new(1, 0)
	bgCorner.Parent = switchBg

	local circle = Instance.new("Frame")
	circle.Size = UDim2.new(0, 16, 0, 16)
	circle.Position = UDim2.new(0, 3, 0.5, -8)
	circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	circle.BorderSizePixel = 0
	circle.Parent = switchBg

	local circleCorner = Instance.new("UICorner")
	circleCorner.CornerRadius = UDim.new(1, 0)
	circleCorner.Parent = circle

	switchBg.MouseEnter:Connect(function()
		TweenService:Create(rowStroke, TweenInfo.new(0.15), { Transparency = 0.35 }):Play()
		TweenService:Create(circle, TweenInfo.new(0.15), { Size = UDim2.new(0, 17, 0, 17) }):Play()
	end)
	switchBg.MouseLeave:Connect(function()
		TweenService:Create(rowStroke, TweenInfo.new(0.15), { Transparency = 0.85 }):Play()
		TweenService:Create(circle, TweenInfo.new(0.15), { Size = UDim2.new(0, 16, 0, 16) }):Play()
	end)

	return switchBg, circle, frame, rowStroke, textLabel
end

local function pulseControl(btn, baseSize, pressSize, baseColor, flashColor)
	TweenService:Create(btn, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = pressSize,
		BackgroundColor3 = flashColor
	}):Play()
	task.delay(0.08, function()
		if btn and btn.Parent then
			TweenService:Create(btn, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
				Size = baseSize,
				BackgroundColor3 = baseColor
			}):Play()
		end
	end)
end

local function createStepperRow(parent, name, posY, initialText, onMinus, onPlus)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, -40, 0, 42)
	frame.Position = UDim2.new(0, 20, 0, posY)
	frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
	frame.BorderSizePixel = 0
	frame.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = frame

	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(0.50, -10, 1, 0)
	textLabel.Position = UDim2.new(0, 15, 0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = name
	textLabel.TextColor3 = Color3.fromRGB(220, 220, 230)
	textLabel.Font = Enum.Font.GothamMedium
	textLabel.TextSize = 13
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.Parent = frame

	local minusBaseSize = UDim2.new(0, 28, 0, 26)
	local minusPressSize = UDim2.new(0, 24, 0, 23)
	local minusBaseColor = Color3.fromRGB(38, 38, 48)

	local minusBtn = Instance.new("TextButton")
	minusBtn.Size = minusBaseSize
	minusBtn.Position = UDim2.new(1, -112, 0.5, -13)
	minusBtn.BackgroundColor3 = minusBaseColor
	minusBtn.Text = "-"
	minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	minusBtn.Font = Enum.Font.GothamBold
	minusBtn.TextSize = 15
	minusBtn.BorderSizePixel = 0
	minusBtn.AutoButtonColor = false
	minusBtn.Parent = frame

	local minusCorner = Instance.new("UICorner")
	minusCorner.CornerRadius = UDim.new(0, 5)
	minusCorner.Parent = minusBtn

	local valueLabel = Instance.new("TextLabel")
	valueLabel.Size = UDim2.new(0, 46, 0, 26)
	valueLabel.Position = UDim2.new(1, -80, 0.5, -13)
	valueLabel.BackgroundTransparency = 1
	valueLabel.Text = initialText
	valueLabel.TextColor3 = Color3.fromRGB(255, 100, 200)
	valueLabel.Font = Enum.Font.GothamBold
	valueLabel.TextSize = 12
	valueLabel.Parent = frame

	local plusBaseSize = UDim2.new(0, 28, 0, 26)
	local plusPressSize = UDim2.new(0, 24, 0, 23)
	local plusBaseColor = Color3.fromRGB(190, 20, 120)

	local plusBtn = Instance.new("TextButton")
	plusBtn.Size = plusBaseSize
	plusBtn.Position = UDim2.new(1, -34, 0.5, -13)
	plusBtn.BackgroundColor3 = plusBaseColor
	plusBtn.Text = "+"
	plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	plusBtn.Font = Enum.Font.GothamBold
	plusBtn.TextSize = 15
	plusBtn.BorderSizePixel = 0
	plusBtn.AutoButtonColor = false
	plusBtn.Parent = frame

	local plusCorner = Instance.new("UICorner")
	plusCorner.CornerRadius = UDim.new(0, 5)
	plusCorner.Parent = plusBtn

	minusBtn.MouseEnter:Connect(function()
		TweenService:Create(minusBtn, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(55, 55, 70) }):Play()
	end)
	minusBtn.MouseLeave:Connect(function()
		TweenService:Create(minusBtn, TweenInfo.new(0.14), { BackgroundColor3 = minusBaseColor }):Play()
	end)

	plusBtn.MouseEnter:Connect(function()
		TweenService:Create(plusBtn, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(225, 35, 145) }):Play()
	end)
	plusBtn.MouseLeave:Connect(function()
		TweenService:Create(plusBtn, TweenInfo.new(0.14), { BackgroundColor3 = plusBaseColor }):Play()
	end)

	minusBtn.MouseButton1Click:Connect(function()
		pulseControl(minusBtn, minusBaseSize, minusPressSize, Color3.fromRGB(55, 55, 70), Color3.fromRGB(120, 50, 100))
		onMinus(valueLabel)
		TweenService:Create(valueLabel, TweenInfo.new(0.12), { TextColor3 = Color3.fromRGB(255, 255, 255) }):Play()
		task.delay(0.12, function()
			if valueLabel and valueLabel.Parent then
				TweenService:Create(valueLabel, TweenInfo.new(0.18), { TextColor3 = Color3.fromRGB(255, 100, 200) }):Play()
			end
		end)
	end)

	plusBtn.MouseButton1Click:Connect(function()
		pulseControl(plusBtn, plusBaseSize, plusPressSize, Color3.fromRGB(225, 35, 145), Color3.fromRGB(255, 90, 180))
		onPlus(valueLabel)
		TweenService:Create(valueLabel, TweenInfo.new(0.12), { TextColor3 = Color3.fromRGB(255, 255, 255) }):Play()
		task.delay(0.12, function()
			if valueLabel and valueLabel.Parent then
				TweenService:Create(valueLabel, TweenInfo.new(0.18), { TextColor3 = Color3.fromRGB(255, 100, 200) }):Play()
			end
		end)
	end)

	return valueLabel
end

local function createSelectorRow(parent, name, posY, options, currentIndex, onChange)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, -40, 0, 42)
	frame.Position = UDim2.new(0, 20, 0, posY)
	frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
	frame.BorderSizePixel = 0
	frame.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = frame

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
	selectorBtn.Size = UDim2.new(0, 146, 0, 28)
	selectorBtn.Position = UDim2.new(1, -154, 0.5, -14)
	selectorBtn.BackgroundColor3 = Color3.fromRGB(38, 26, 44)
	selectorBtn.Text = options[currentIndex] .. " ▾"
	selectorBtn.TextColor3 = Color3.fromRGB(255, 100, 200)
	selectorBtn.Font = Enum.Font.GothamBold
	selectorBtn.TextSize = 12
	selectorBtn.BorderSizePixel = 0
	selectorBtn.AutoButtonColor = false
	selectorBtn.Parent = frame

	local selCorner = Instance.new("UICorner")
	selCorner.CornerRadius = UDim.new(0, 6)
	selCorner.Parent = selectorBtn

	local selStroke = Instance.new("UIStroke")
	selStroke.Color = Color3.fromRGB(190, 20, 120)
	selStroke.Thickness = 1
	selStroke.Parent = selectorBtn

	selectorBtn.MouseEnter:Connect(function()
		TweenService:Create(selectorBtn, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(54, 34, 62) }):Play()
		TweenService:Create(selStroke, TweenInfo.new(0.14), { Thickness = 1.5 }):Play()
	end)
	selectorBtn.MouseLeave:Connect(function()
		TweenService:Create(selectorBtn, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(38, 26, 44) }):Play()
		TweenService:Create(selStroke, TweenInfo.new(0.14), { Thickness = 1 }):Play()
	end)

	local idx = currentIndex
	selectorBtn.MouseButton1Click:Connect(function()
		idx = (idx % #options) + 1
		local chosen = options[idx]
		selectorBtn.Text = chosen .. " ▾"
		TweenService:Create(selectorBtn, TweenInfo.new(0.08), { BackgroundColor3 = Color3.fromRGB(190, 20, 120), TextColor3 = Color3.fromRGB(255, 255, 255) }):Play()
		task.delay(0.1, function()
			if selectorBtn and selectorBtn.Parent then
				TweenService:Create(selectorBtn, TweenInfo.new(0.16), { BackgroundColor3 = Color3.fromRGB(54, 34, 62), TextColor3 = Color3.fromRGB(255, 100, 200) }):Play()
			end
		end)
		onChange(chosen)
	end)

	return selectorBtn
end

-- Opciones de Visual
local espToggle, espCircle, espRow, espStroke, espLabel = createToggleRow(visualTabFrame, "ESP", 20)
local linesToggle, linesCircle, linesRow, linesStroke, linesLabel = createToggleRow(visualTabFrame, "Lines", 72)
local healthToggle, healthCircle, healthRow, healthStroke, healthLabel = createToggleRow(visualTabFrame, "Health", 124)

-- Estado y opciones de Aimbot
local aimbotActive = false
local showFovActive = true
local wallCheckActive = true
local fovRadius = 120       -- Radio en píxeles (20 a 600)
local smoothness = 0.20     -- Suavidad (0.05 = muy suave, 1.00 = instantáneo)
local clickModes = { "Click Derecho", "Click Izquierdo", "Ambos" }
local selectedClickMode = "Click Derecho"

local aimbotToggle, aimbotCircle, aimbotRow, aimbotStroke, aimbotLabel = createToggleRow(aimbotTabFrame, "Cursor Aimbot", 20)
local wallCheckToggle, wallCheckCircle, wallRow, wallStroke, wallLabel = createToggleRow(aimbotTabFrame, "Wall Check", 72)
local fovToggle, fovCircleToggle, fovRow, fovStroke, fovLabel = createToggleRow(aimbotTabFrame, "Show FOV", 124)

createSelectorRow(aimbotTabFrame, "Aimbot Click", 176, clickModes, 1, function(chosen)
	selectedClickMode = chosen
end)

createStepperRow(aimbotTabFrame, "FOV Size", 228, tostring(fovRadius),
	function(lbl)
		fovRadius = math.clamp(fovRadius - 15, 20, 600)
		lbl.Text = tostring(fovRadius)
	end,
	function(lbl)
		fovRadius = math.clamp(fovRadius + 15, 20, 600)
		lbl.Text = tostring(fovRadius)
	end
)

createStepperRow(aimbotTabFrame, "Smoothness", 280, string.format("%.2f", smoothness),
	function(lbl)
		smoothness = math.clamp(smoothness - 0.05, 0.05, 1.00)
		lbl.Text = string.format("%.2f", smoothness)
	end,
	function(lbl)
		smoothness = math.clamp(smoothness + 0.05, 0.05, 1.00)
		lbl.Text = string.format("%.2f", smoothness)
	end
)

-- Círculo visual de FOV alrededor del cursor
local fovCircle = Drawing.new("Circle")
fovCircle.Visible = false
fovCircle.Thickness = 1.5
fovCircle.NumSides = 64
fovCircle.Radius = fovRadius
fovCircle.Filled = false
fovCircle.Color = Color3.fromRGB(255, 100, 200)

-- ==========================================
-- 3.1 SISTEMA DE ARRASTRE (DRAG & DROP)
-- ==========================================
local function makeDraggable(topbarObject, targetObject)
	local dragging = false
	local dragInput, dragStart, startPos

	topbarObject.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = targetObject.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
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
			targetObject.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

makeDraggable(keyFrame, keyFrame)
makeDraggable(topBar, mainPanel)

-- ==========================================
-- 4. LÓGICA ESP, LINES, HEALTH Y CURSOR AIMBOT + WALL CHECK
-- ==========================================
local espActive = false
local linesActive = false
local healthActive = false
local drawings = {}
local healthConnections = {}
local connection
local MAX_DISTANCE = 500

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude

local function hasLineOfSight(char, headPart)
	if not Camera or not headPart then
		return false
	end
	local origin = Camera.CFrame.Position
	local direction = headPart.Position - origin
	local rayResult = workspace:Raycast(origin, direction, raycastParams)
	if not rayResult then
		return true
	end
	return rayResult.Instance:IsDescendantOf(char)
end

local function isAimClickHeld()
	local rightHeld = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
	local leftHeld = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)

	if selectedClickMode == "Click Derecho" then
		return rightHeld
	elseif selectedClickMode == "Click Izquierdo" then
		return leftHeld
	elseif selectedClickMode == "Ambos" then
		return rightHeld or leftHeld
	end
	return false
end

local function moveCursorToward(targetScreenPos, alpha)
	local mousePos = UserInputService:GetMouseLocation()
	local deltaX = (targetScreenPos.X - mousePos.X) * alpha
	local deltaY = (targetScreenPos.Y - mousePos.Y) * alpha

	if math.abs(deltaX) < 0.1 and math.abs(deltaY) < 0.1 then
		return
	end

	if mousemoverel then
		mousemoverel(deltaX, deltaY)
	elseif Input and Input.MoveMouse then
		Input.MoveMouse(deltaX, deltaY)
	end
end

local function getClosestTargetInFov(localCharacter)
	local mousePos = UserInputService:GetMouseLocation()
	local closestPos = nil
	local shortestDist = fovRadius

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character then
			local char = player.Character
			if char == localCharacter then continue end

			local humanoid = char:FindFirstChildOfClass("Humanoid")
			local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")

			if humanoid and humanoid.Health > 0 and head then
				if wallCheckActive and not hasLineOfSight(char, head) then
					continue
				end

				local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
				if onScreen and screenPos.Z > 0 then
					local targetVec = Vector2.new(screenPos.X, screenPos.Y)
					local distToCursor = (targetVec - mousePos).Magnitude

					if distToCursor <= shortestDist then
						shortestDist = distToCursor
						closestPos = targetVec
					end
				end
			end
		end
	end

	return closestPos
end

local function cleanupHealth(player)
	if healthConnections[player] then
		healthConnections[player]:Disconnect()
		healthConnections[player] = nil
	end
	if player and player.Character then
		local existingGui = player.Character:FindFirstChild("CustomHealthESP")
		if existingGui then
			existingGui:Destroy()
		end
	end
end

local function updateFeatures()
	local activePlayers = {}
	local localCharacter = LocalPlayer.Character
	local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")

	if localCharacter then
		raycastParams.FilterDescendantsInstances = {localCharacter}
	end

	local playersWithLinesCount = 0

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character then
			local char = player.Character
			local humanoid = char:FindFirstChildOfClass("Humanoid")
			local rootPart = char:FindFirstChild("HumanoidRootPart")
			local head = char:FindFirstChild("Head")

			local inRange = false
			if localRoot and rootPart then
				if (localRoot.Position - rootPart.Position).Magnitude <= MAX_DISTANCE then
					inRange = true
				end
			end

			local isAlive = humanoid and humanoid.Health > 0 and inRange
			activePlayers[player] = true

			local isBehindWall = false
			if head and Camera and isAlive then
				isBehindWall = not hasLineOfSight(char, head)
			end

			-- 1. ESP
			local highlight = char:FindFirstChild("PermanentESP")
			if espActive and isAlive then
				if not highlight then
					highlight = Instance.new("Highlight")
					highlight.Name = "PermanentESP"
					highlight.Adornee = char
					highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
					highlight.OutlineTransparency = 0
					highlight.Parent = char
				end

				if isBehindWall then
					highlight.FillColor = Color3.fromRGB(0, 255, 0)
					highlight.FillTransparency = 0.5
				else
					highlight.FillColor = Color3.fromRGB(255, 0, 0)
					highlight.FillTransparency = 0.4
				end
			else
				if highlight then highlight:Destroy() end
			end

			-- 2. Health
			local bbGui = char:FindFirstChild("CustomHealthESP")
			if healthActive and isAlive then
				if not bbGui and rootPart and humanoid then
					bbGui = Instance.new("BillboardGui")
					bbGui.Name = "CustomHealthESP"
					bbGui.Size = UDim2.new(0, 10, 4.5, 0)
					bbGui.StudsOffset = Vector3.new(2.2, 0, 0)
					bbGui.AlwaysOnTop = true
					bbGui.Adornee = rootPart

					local bgBar = Instance.new("Frame")
					bgBar.Size = UDim2.new(0.5, 0, 1, 0)
					bgBar.Position = UDim2.new(0.25, 0, 0, 0)
					bgBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
					bgBar.BorderSizePixel = 0
					bgBar.Parent = bbGui

					local fillBar = Instance.new("Frame")
					fillBar.Name = "Fill"
					fillBar.Size = UDim2.new(1, 0, humanoid.Health / humanoid.MaxHealth, 0)
					fillBar.Position = UDim2.new(0, 0, 0, 0)
					fillBar.BackgroundColor3 = Color3.fromRGB(50, 255, 100)
					fillBar.BorderSizePixel = 0
					fillBar.Parent = bgBar

					local function updateHealthState()
						if fillBar and humanoid and humanoid.MaxHealth > 0 then
							local healthPercent = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
							fillBar.Size = UDim2.new(1, 0, healthPercent, 0)
							fillBar.BackgroundColor3 = Color3.fromRGB(
								math.clamp(255 * (1 - healthPercent) * 2, 0, 255),
								math.clamp(255 * healthPercent * 2, 0, 255),
								50
							)
						end
					end

					updateHealthState()
					if healthConnections[player] then
						healthConnections[player]:Disconnect()
					end
					healthConnections[player] = humanoid.HealthChanged:Connect(updateHealthState)
					bbGui.Parent = char
				end
			else
				cleanupHealth(player)
			end

			-- 3. Lines
			if linesActive and isAlive and head then
				local headPos, onScreen = Camera:WorldToViewportPoint(head.Position)

				if not drawings[player] then
					local line = Drawing.new("Line")
					line.Visible = false
					line.Thickness = 1.5
					drawings[player] = line
				end

				local line = drawings[player]
				if onScreen then
					line.From = Vector2.new(Camera.ViewportSize.X / 2, 0)
					line.To = Vector2.new(headPos.X, headPos.Y)

					if isBehindWall then
						line.Color = Color3.fromRGB(0, 255, 0)
					else
						line.Color = Color3.fromRGB(255, 0, 0)
					end

					line.Visible = true
					playersWithLinesCount = playersWithLinesCount + 1
				else
					line.Visible = false
				end
			else
				if drawings[player] then
					drawings[player].Visible = false
				end
			end
		end
	end

	-- 4. Cursor Aimbot + FOV Circle + Wall Check
	if aimbotActive then
		local mousePos = UserInputService:GetMouseLocation()
		fovCircle.Position = mousePos
		fovCircle.Radius = fovRadius
		fovCircle.Visible = showFovActive

		if isAimClickHeld() then
			local targetPos = getClosestTargetInFov(localCharacter)
			if targetPos then
				moveCursorToward(targetPos, smoothness)
			end
		end
	else
		fovCircle.Visible = false
	end

	if linesActive then
		topIndicatorFrame.Visible = true
		countLabel.Text = tostring(playersWithLinesCount)
	else
		topIndicatorFrame.Visible = false
	end

	for player, line in pairs(drawings) do
		if not activePlayers[player] or not Players:FindFirstChild(player.Name) then
			if line then line:Remove() end
			drawings[player] = nil
			cleanupHealth(player)
		end
	end
end

local function checkConnection()
	if espActive or linesActive or healthActive or aimbotActive then
		if not connection then
			connection = RunService.RenderStepped:Connect(updateFeatures)
		end
	else
		if connection then
			connection:Disconnect()
			connection = nil
			topIndicatorFrame.Visible = false
			fovCircle.Visible = false
			for _, line in pairs(drawings) do
				if line then line:Remove() end
			end
			drawings = {}
			for player in pairs(healthConnections) do
				cleanupHealth(player)
			end
		end
	end
end

local function setSwitchVisual(btn, circle, row, stroke, label, active)
	TweenService:Create(btn, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		BackgroundColor3 = active and Color3.fromRGB(210, 30, 140) or Color3.fromRGB(45, 45, 55)
	}):Play()
	TweenService:Create(circle, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = active and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
	}):Play()
	if row then
		TweenService:Create(row, TweenInfo.new(0.2), {
			BackgroundColor3 = active and Color3.fromRGB(27, 22, 34) or Color3.fromRGB(22, 22, 28)
		}):Play()
	end
	if stroke then
		TweenService:Create(stroke, TweenInfo.new(0.2), {
			Color = active and Color3.fromRGB(210, 30, 140) or Color3.fromRGB(65, 55, 80),
			Transparency = active and 0.55 or 0.85
		}):Play()
	end
	if label then
		TweenService:Create(label, TweenInfo.new(0.2), {
			TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 220, 230)
		}):Play()
	end
end

espToggle.MouseButton1Click:Connect(function()
	espActive = not espActive
	setSwitchVisual(espToggle, espCircle, espRow, espStroke, espLabel, espActive)
	checkConnection()
end)

linesToggle.MouseButton1Click:Connect(function()
	linesActive = not linesActive
	setSwitchVisual(linesToggle, linesCircle, linesRow, linesStroke, linesLabel, linesActive)
	if not linesActive then
		topIndicatorFrame.Visible = false
		for _, line in pairs(drawings) do
			if line then line.Visible = false end
		end
	end
	checkConnection()
end)

healthToggle.MouseButton1Click:Connect(function()
	healthActive = not healthActive
	setSwitchVisual(healthToggle, healthCircle, healthRow, healthStroke, healthLabel, healthActive)
	if not healthActive then
		for player in pairs(healthConnections) do
			cleanupHealth(player)
		end
	end
	checkConnection()
end)

aimbotToggle.MouseButton1Click:Connect(function()
	aimbotActive = not aimbotActive
	setSwitchVisual(aimbotToggle, aimbotCircle, aimbotRow, aimbotStroke, aimbotLabel, aimbotActive)
	if not aimbotActive then
		fovCircle.Visible = false
	end
	checkConnection()
end)

setSwitchVisual(wallCheckToggle, wallCheckCircle, wallRow, wallStroke, wallLabel, wallCheckActive)
wallCheckToggle.MouseButton1Click:Connect(function()
	wallCheckActive = not wallCheckActive
	setSwitchVisual(wallCheckToggle, wallCheckCircle, wallRow, wallStroke, wallLabel, wallCheckActive)
end)

setSwitchVisual(fovToggle, fovCircleToggle, fovRow, fovStroke, fovLabel, showFovActive)
fovToggle.MouseButton1Click:Connect(function()
	showFovActive = not showFovActive
	setSwitchVisual(fovToggle, fovCircleToggle, fovRow, fovStroke, fovLabel, showFovActive)
	fovCircle.Visible = aimbotActive and showFovActive
end)

-- ==========================================
-- 5. VALIDACIÓN DE KEYS CONECTADA A GITHUB
-- ==========================================
verifyButton.MouseButton1Click:Connect(function()
	local enteredKey = (keyBox.Text or ""):match("^%s*(.-)%s*$")

	if enteredKey == "" then
		keyBox.Text = ""
		keyBox.PlaceholderText = "Ingresa una key"
		return
	end

	verifyButton.Text = "VERIFICANDO..."
	local requestUrl = BASE_GITHUB_URL .. "?nocache=" .. tostring(os.clock())

	local successGet, response = pcall(function()
		if request then
			local res = request({Url = requestUrl, Method = "GET"})
			return res.Body
		elseif syn and syn.request then
			local res = syn.request({Url = requestUrl, Method = "GET"})
			return res.Body
		else
			return game:HttpGet(requestUrl)
		end
	end)

	if not successGet or not response then
		verifyButton.Text = "VERIFICAR"
		keyBox.Text = ""
		keyBox.PlaceholderText = "Error de red ❌"
		return
	end

	local successDecode, keysData = pcall(function()
		return HttpService:JSONDecode(response)
	end)

	if not successDecode or type(keysData) ~= "table" then
		verifyButton.Text = "VERIFICAR"
		keyBox.Text = ""
		keyBox.PlaceholderText = "Base de datos corrupta"
		return
	end

	local keyData = keysData[enteredKey]

	if not keyData then
		verifyButton.Text = "VERIFICAR"
		keyBox.Text = ""
		keyBox.PlaceholderText = "Key inválida"
		return
	end

	if type(keyData) ~= "table" then
		verifyButton.Text = "¡VERIFICADO!"
		keyBox.PlaceholderText = "¡Verificado!"
		task.wait(0.4)
		keyFrame.Visible = false
		mainPanel.Visible = true
		return
	end

	local durationDays = keyData.durationDays or 0
	local durationHours = keyData.durationHours or 0
	local durationMinutes = keyData.durationMinutes or 0
	local maxDevices = keyData.maxDevices or 999
	keyData.allowedHWIDs = keyData.allowedHWIDs or {}

	local totalSeconds = (durationDays * 86400) + (durationHours * 3600) + (durationMinutes * 60)

	if totalSeconds > 0 then
		if not keyData.expirationTime then
			keyData.expirationTime = os.time() + totalSeconds
		end

		if os.time() > keyData.expirationTime then
			verifyButton.Text = "VERIFICAR"
			keyBox.Text = ""
			keyBox.PlaceholderText = "Key expirada ⏰"
			return
		end
	end

	local allowedHWIDs = keyData.allowedHWIDs
	local deviceAlreadyRegistered = false

	for _, id in ipairs(allowedHWIDs) do
		if id == deviceID then
			deviceAlreadyRegistered = true
			break
		end
	end

	if not deviceAlreadyRegistered then
		if #allowedHWIDs < maxDevices then
			table.insert(allowedHWIDs, deviceID)
			keyData.allowedHWIDs = allowedHWIDs
		else
			verifyButton.Text = "VERIFICAR"
			keyBox.Text = ""
			keyBox.PlaceholderText = "Límite de dispositivos alcanzado 🚫"
			return
		end
	end

	verifyButton.Text = "¡VERIFICADO!"
	keyBox.PlaceholderText = "¡Verificado!"
	task.wait(0.4)

	keyFrame.Visible = false
	mainPanel.Visible = true
end)

-- ==========================================
-- 6. BOTONES DE MINIMIZAR, CERRAR Y ATAJO K
-- ==========================================
local isMinimized = false
minimizeButton.MouseButton1Click:Connect(function()
	isMinimized = not isMinimized
	sideMenu.Visible = not isMinimized
	visualTabFrame.Visible = (not isMinimized) and (currentTabName == "Visual")
	aimbotTabFrame.Visible = (not isMinimized) and (currentTabName == "Aimbot")

	if isMinimized then
		TweenService:Create(mainPanel, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, PANEL_WIDTH, 0, 46)}):Play()
		minimizeButton.Text = "+"
	else
		TweenService:Create(mainPanel, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, PANEL_WIDTH, 0, PANEL_HEIGHT)}):Play()
		minimizeButton.Text = "-"
	end
end)

closeButton.MouseButton1Click:Connect(function()
	if connection then connection:Disconnect() end
	fovCircle:Remove()
	counterGui:Destroy()
	for _, line in pairs(drawings) do if line then line:Remove() end end
	for player in pairs(healthConnections) do cleanupHealth(player) end
	screenGui:Destroy()
end)

UserInputService.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.K then
		screenGui.Enabled = not screenGui.Enabled
	end
end)
