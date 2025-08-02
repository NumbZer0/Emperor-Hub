--// Config
local ValidKeys = {
    "9a7e3f0d20a2987fdec1b6cc2",
    "Kaneki",
    "kaneki"
}
local KeyLink = "https://direct-link.net/1377440/Lp3Y5AhLK1ir"
local ExpirationTime = 600 -- 10 minutos

--// Services
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

--// Local storage (Memory)
local LastVerified = nil

--// Função principal da UI
local function createKeyUI()
	if game.CoreGui:FindFirstChild("CustomKeyUI") then
		game.CoreGui.CustomKeyUI:Destroy()
	end

	local gui = Instance.new("ScreenGui", game.CoreGui)
	gui.Name = "CustomKeyUI"
	gui.ResetOnSpawn = false

	local frame = Instance.new("Frame", gui)
	frame.Size = UDim2.new(0, 300, 0, 140)
	frame.Position = UDim2.new(0.5, -150, 0.5, -70)
	frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	frame.BorderSizePixel = 0
	frame.Active = true
	frame.Draggable = true
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

	local close = Instance.new("TextButton", frame)
	close.Size = UDim2.new(0, 25, 0, 25)
	close.Position = UDim2.new(1, -30, 0, 5)
	close.Text = "x"
	close.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
	close.TextColor3 = Color3.new(1,1,1)
	close.Font = Enum.Font.GothamBold
	close.TextSize = 14
	Instance.new("UICorner", close).CornerRadius = UDim.new(1, 0)
	close.MouseButton1Click:Connect(function()
		gui:Destroy()
	end)

	local title = Instance.new("TextLabel", frame)
	title.Size = UDim2.new(1, -40, 0, 30)
	title.Position = UDim2.new(0, 10, 0, 5)
	title.BackgroundTransparency = 1
	title.Text = "Emperor Hub |  Key System"
	title.TextColor3 = Color3.new(1, 1, 1)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 16
	title.TextXAlignment = Enum.TextXAlignment.Left

	local input = Instance.new("TextBox", frame)
	input.Size = UDim2.new(0.9, 0, 0, 30)
	input.Position = UDim2.new(0.05, 0, 0, 45)
	input.PlaceholderText = "Put your Key here"
	input.Text = ""
	input.TextColor3 = Color3.new(0, 0, 0)
	input.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
	input.Font = Enum.Font.Gotham
	input.TextSize = 14
	Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)

	local verify = Instance.new("TextButton", frame)
	verify.Size = UDim2.new(0.43, 0, 0, 28)
	verify.Position = UDim2.new(0.05, 0, 1, -35)
	verify.Text = "Verify"
	verify.Font = Enum.Font.GothamBold
	verify.TextSize = 14
	verify.TextColor3 = Color3.new(1, 1, 1)
	verify.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
	Instance.new("UICorner", verify).CornerRadius = UDim.new(0, 8)

	local getkey = Instance.new("TextButton", frame)
	getkey.Size = UDim2.new(0.43, 0, 0, 28)
	getkey.Position = UDim2.new(0.52, 0, 1, -35)
	getkey.Text = "Get Key"
	getkey.Font = Enum.Font.GothamBold
	getkey.TextSize = 14
	getkey.TextColor3 = Color3.new(1, 1, 1)
	getkey.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
	Instance.new("UICorner", getkey).CornerRadius = UDim.new(0, 8)

	-- Animação RGB nos botões
	local function animateRGB(button)
		local h = 0
		coroutine.wrap(function()
			while button and button.Parent do
				h = (h + 0.01) % 1
				button.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
				task.wait(0.03)
			end
		end)()
	end
	animateRGB(verify)
	animateRGB(getkey)

	getkey.MouseButton1Click:Connect(function()
		setclipboard(KeyLink)
		getkey.Text = "Copied!"
		task.wait(1)
		getkey.Text = "Get Key"
	end)

	verify.MouseButton1Click:Connect(function()
		local inputKey = input.Text
		for _, k in ipairs(ValidKeys) do
			if inputKey == k then
				verify.Text = "good, correct key!"
				LastVerified = os.time()
				task.wait(1)
				gui:Destroy()

				-- Script principal
				loadstring(game:HttpGet("https://raw.githubusercontent.com/NumbZer0/KaiserHub/refs/heads/main/KaiserHub.lua"))()

				-- Expiração
				task.spawn(function()
					while true do
						task.wait(5)
						if LastVerified and (os.time() - LastVerified >= ExpirationTime) then
							warn("Key expired!")
							createKeyUI()
							break
						end
					end
				end)
				return
			end
		end
		verify.Text = "lol, Invalid Key"
		task.wait(1)
		verify.Text = "Verify"
	end)
end

-- Verifica se a Key já expirou
if not LastVerified or (os.time() - LastVerified >= ExpirationTime) then
	createKeyUI()
end
