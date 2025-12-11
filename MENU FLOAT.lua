--[[ 
SCRIPT BY gunaprooficial99 — versão completa atualizada
+ Float v1 (R)
+ Float v2 ajustado sem risco de anti-cheat
+ Speed Boost (30)
+ Auto-Interact seguro
+ GUI com RGB
+ FOV 70↔120
+ Tela inicial animada + aviso
+ Version text RGB rápido
]]--

-------------------------
-- FUNÇÃO RGB DO TEXTO --
-------------------------
local function RGBTextFast(TextLabel)
	task.spawn(function()
		while true do
			for i = 0,255,10 do
				TextLabel.TextColor3 = Color3.fromRGB(255, i, 0)
				task.wait()
			end
			for i = 255,0,-10 do
				TextLabel.TextColor3 = Color3.fromRGB(i, 255, 0)
				task.wait()
			end
			for i = 0,255,10 do
				TextLabel.TextColor3 = Color3.fromRGB(0,255,i)
				task.wait()
			end
			for i = 255,0,-10 do
				TextLabel.TextColor3 = Color3.fromRGB(0,i,255)
				task.wait()
			end
		end
	end)
end

local function RGBTextSlow(TextLabel)
	task.spawn(function()
		while true do
			for i = 0,255,3 do
				TextLabel.TextColor3 = Color3.fromRGB(255,i,0)
				task.wait()
			end
			for i = 255,0,-3 do
				TextLabel.TextColor3 = Color3.fromRGB(i,255,0)
				task.wait()
			end
			for i = 0,255,3 do
				TextLabel.TextColor3 = Color3.fromRGB(0,255,i)
				task.wait()
			end
			for i = 255,0,-3 do
				TextLabel.TextColor3 = Color3.fromRGB(0,i,255)
				task.wait()
			end
		end
	end)
end


---------------------
-- CRIAR INTERFACE --
---------------------
local player = game.Players.LocalPlayer
local screen = Instance.new("ScreenGui")
screen.ResetOnSpawn = false
screen.Parent = player.PlayerGui

---------------------
-- TEXTO DE VERSÃO --
---------------------
local version = Instance.new("TextLabel")
version.Size = UDim2.new(0,200,0,20)
version.Position = UDim2.new(1,-210,0,10)
version.BackgroundTransparency = 1
version.Text = "version: demo v0,10 by gunaprooficial99"
version.TextScaled = true
version.Font = Enum.Font.GothamBold
version.Parent = screen
RGBTextFast(version)


---------------------
-- EFEITO DE BLUR --
---------------------
local blur = Instance.new("BlurEffect")
blur.Size = 18
blur.Parent = game.Lighting


---------------------
-- TEXTO INICIAL --
---------------------
local intro = Instance.new("TextLabel")
intro.Size = UDim2.new(1,0,1,0)
intro.BackgroundTransparency = 1
intro.Text = "script by; gunaprooficial99"
intro.TextScaled = true
intro.Font = Enum.Font.GothamBold
intro.Parent = screen
RGBTextSlow(intro)


--------------------------
-- AVISO NO MEIO DA TELA --
--------------------------
local aviso = Instance.new("TextLabel")
aviso.Size = UDim2.new(0.7,0,0.15,0)
aviso.Position = UDim2.new(0.15,0,0.42,0)
aviso.BackgroundColor3 = Color3.fromRGB(0,0,0)
aviso.BackgroundTransparency = 0.3
aviso.Text = "⚠ Script em desenvolvimento — sem anti-cheat"
aviso.TextScaled = true
aviso.Font = Enum.Font.GothamBold
aviso.TextColor3 = Color3.fromRGB(255,255,255)
aviso.Visible = false
aviso.Parent = screen


---------------------
-- GUI PRINCIPAL --
---------------------
local main = Instance.new("Frame")
main.Size = UDim2.new(0,260,0,200)
main.Position = UDim2.new(0.5,-130,0.7,-100)
main.BackgroundColor3 = Color3.fromRGB(0,0,0)
main.BorderSizePixel = 3
main.BorderColor3 = Color3.fromRGB(255,255,255)
main.Visible = false
main.Active = true
main.Draggable = true
main.Parent = screen

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,35)
title.BackgroundTransparency = 1
title.Text = "MENU FLOAT"
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.Parent = main
RGBTextSlow(title)


local btn1 = Instance.new("TextButton")
btn1.Size = UDim2.new(1,-20,0,35)
btn1.Position = UDim2.new(0,10,0,40)
btn1.Text = "FLOAT: OFF"
btn1.BackgroundColor3 = Color3.fromRGB(255,255,255)
btn1.TextColor3 = Color3.fromRGB(0,0,0)
btn1.TextScaled = true
btn1.Font = Enum.Font.GothamBold
btn1.Parent = main

local btn2 = Instance.new("TextButton")
btn2.Size = UDim2.new(1,-20,0,35)
btn2.Position = UDim2.new(0,10,0,80)
btn2.Text = "FLOAT v2: OFF"
btn2.BackgroundColor3 = Color3.fromRGB(255,255,255)
btn2.TextColor3 = Color3.fromRGB(0,0,0)
btn2.TextScaled = true
btn2.Font = Enum.Font.GothamBold
btn2.Parent = main

local fovbtn = Instance.new("TextButton")
fovbtn.Size = UDim2.new(1,-20,0,35)
fovbtn.Position = UDim2.new(0,10,0,120)
fovbtn.Text = "FOV: 70"
fovbtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
fovbtn.TextColor3 = Color3.fromRGB(0,0,0)
fovbtn.TextScaled = true
fovbtn.Font = Enum.Font.GothamBold
fovbtn.Parent = main

local speedbtn = Instance.new("TextButton")
speedbtn.Size = UDim2.new(1,-20,0,35)
speedbtn.Position = UDim2.new(0,10,0,160)
speedbtn.Text = "SPEED BOOST: OFF"
speedbtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
speedbtn.TextColor3 = Color3.fromRGB(0,0,0)
speedbtn.TextScaled = true
speedbtn.Font = Enum.Font.GothamBold
speedbtn.Parent = main


---------------------
-- ANIMAÇÃO INICIAL --
---------------------
task.spawn(function()

	task.wait(5)

	for i = 0,1,0.02 do
		intro.Position = intro.Position:Lerp(UDim2.new(0,0,-1,0), i)
		task.wait()
	end

	aviso.Visible = true
	task.wait(3)

	for a = 0,1,0.05 do
		aviso.BackgroundTransparency = a
		aviso.TextTransparency = a
		if blur then blur.Size = 18 - (a*18) end
		task.wait(0.03)
	end

	intro:Destroy()
	aviso:Destroy()
	if blur then blur:Destroy() end

	main.Visible = true
end)


---------------------------
-- VARIÁVEIS DO SISTEMA --
---------------------------
local UIS = game:GetService("UserInputService")
local float1 = false
local float2 = false
local boost = false
local cam = workspace.CurrentCamera
local fallSlow = -2.5 -- queda lenta sem mexer na gravidade (seguro)



---------------------
-- TOGGLES --
---------------------
local function ToggleFloat1()
	float1 = not float1
	if float1 then float2 = false end
	btn1.Text = float1 and "FLOAT: ON" or "FLOAT: OFF"
	btn2.Text = "FLOAT v2: OFF"
end

local function ToggleFloat2()
	float2 = not float2
	if float2 then float1 = false end
	btn2.Text = float2 and "FLOAT v2: ON" or "FLOAT v2: OFF"
	btn1.Text = "FLOAT: OFF"
end

local fovState = false
local function ToggleFOV()
	fovState = not fovState
	if fovState then
		cam.FieldOfView = 120
		fovbtn.Text = "FOV: 120"
	else
		cam.FieldOfView = 70
		fovbtn.Text = "FOV: 70"
	end
end

local function ToggleBoost()
	boost = not boost
	speedbtn.Text = boost and "SPEED BOOST: ON" or "SPEED BOOST: OFF"
end

btn1.MouseButton1Click:Connect(ToggleFloat1)
btn2.MouseButton1Click:Connect(ToggleFloat2)
fovbtn.MouseButton1Click:Connect(ToggleFOV)
speedbtn.MouseButton1Click:Connect(ToggleBoost)

UIS.InputBegan:Connect(function(i,g)
	if g then return end
	if i.KeyCode == Enum.KeyCode.R then ToggleFloat1() end
	if i.KeyCode == Enum.KeyCode.F then ToggleFloat2() end
end)


---------------------------
-- AUTO INTERACT SEGURO --
---------------------------
task.spawn(function()
	while true do
		task.wait(0.15)
		local char = player.Character
		if not char then continue end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hrp then continue end

		for _,v in pairs(workspace:GetDescendants()) do
			if v:IsA("ProximityPrompt") and v.Enabled then
				if (v.Parent.Position - hrp.Position).Magnitude < v.MaxActivationDistance then
					fireproximityprompt(v)
				end
			end
		end
	end
end)


---------------------------
-- LOOP DE FLOATS --
---------------------------
task.spawn(function()
	while true do
		task.wait()

		local char = player.Character
		if not char then continue end

		local humanoid = char:FindFirstChildOfClass("Humanoid")
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not humanoid or not hrp then continue end

		humanoid.WalkSpeed = boost and 30 or 16

		-- FLOAT V1 sobe (normal)
		if float1 then
			hrp.Velocity = Vector3.new(hrp.Velocity.X, 15, hrp.Velocity.Z)
		end

		-- FLOAT V2 queda lenta SEM mexer na gravidade
		if float2 then
			if hrp.Velocity.Y < fallSlow then
				hrp.Velocity = Vector3.new(hrp.Velocity.X, fallSlow, hrp.Velocity.Z)
			end
		end
	end
end)
