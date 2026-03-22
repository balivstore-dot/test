-- 🍒 Cherry Hub FINAL
-- By Cheerria

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Load Rayfield
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
	Name = "Cherry Hub",
	LoadingTitle = "Cherry Hub",
	LoadingSubtitle = "by Cheerria",
	ConfigurationSaving = {Enabled = false}
})

local Tab = Window:CreateTab("Auto Heal")

local autoHeal = false
local selectedFruit = "Bloodfruit"
local cps = 3

-- Function cari GUI button fruit
local function findFruitButton()
	for _,v in pairs(player.PlayerGui:GetDescendants()) do
		if (v:IsA("ImageButton") or v:IsA("TextButton")) and string.lower(v.Name) == string.lower(selectedFruit) then
			return v
		end
	end
	return nil
end

-- Dropdown
Tab:CreateDropdown({
	Name = "Select Fruit",
	Options = {"Bloodfruit","Lemon","Berry"},
	CurrentOption = "Bloodfruit",
	Callback = function(option)
		selectedFruit = option
	end,
})

-- Slider CPS
Tab:CreateSlider({
	Name = "CPS",
	Range = {1, 10},
	Increment = 1,
	CurrentValue = 3,
	Callback = function(value)
		cps = value
	end,
})

-- Toggle
Tab:CreateToggle({
	Name = "Auto Heal",
	CurrentValue = false,
	Callback = function(value)
		autoHeal = value
	end,
})

-- Auto Heal Loop
task.spawn(function()
	while true do
		task.wait(1 / cps)

		if autoHeal then
			local button = findFruitButton()
			if button then
				pcall(function()
					button:Activate()
					firesignal(button.MouseButton1Click)
				end)
			end
		end
	end
end)

Rayfield:Notify({
	Title = "Cherry Hub Loaded",
	Content = "Auto Heal Ready 🍒",
	Duration = 4
})