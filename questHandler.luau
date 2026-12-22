local player = game:GetService("Players").LocalPlayer
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local questActive = false
local quests = Workspace:WaitForChild("Quests", 10)
local questObjects = Workspace:WaitForChild("QuestObjects", 10)
local questUI = script.Parent:FindFirstChild("questUI")
local textUI = script.Parent:FindFirstChild("textUI")
local lanternUI = script.Parent:FindFirstChild("lanternUI")

-- Guard: if essential objects are missing, stop here
if not quests or not questObjects or not questUI or not textUI then
	warn("[questHandler] Missing required quest objects or UI elements. Script stopped.")
	return
end

local cavemanQuest = quests:FindFirstChild("cavemanQuest")
if not cavemanQuest or not cavemanQuest:FindFirstChild("ProximityPrompt") then
	warn("[questHandler] cavemanQuest part or ProximityPrompt not found. Script stopped.")
	return
end
cavemanQuest = cavemanQuest.ProximityPrompt

local cavemanQuestCompleted = false
local amethystCollected = false
local amethystEggsCollected = 0
local AMETHYST_EGGS_REQUIRED = 3

-- Make sure ScreenGuis are enabled
questUI.Enabled = true
textUI.Enabled = true
if lanternUI then lanternUI.Enabled = true end

-- Start with questFrame hidden until quest is active
local questFrame = questUI:FindFirstChild("questFrame")
if questFrame then questFrame.Visible = false end

-- Start with textUI hidden until dialogue triggers
local textBox = textUI:FindFirstChild("textBox")
if textBox then textUI.Enabled = false end

-- Start with lantern message hidden
local lanternMessage = lanternUI and lanternUI:FindFirstChild("lanternMessage")
if lanternMessage then lanternMessage.Visible = false end

-- ============================================================
-- Function to collect an egg (shared by Touched and ClickDetector)
-- ============================================================
local function collectEgg(egg)
	if not egg or egg:GetAttribute("Collected") then return end
	egg:SetAttribute("Collected", true)
	egg:Destroy()
	amethystEggsCollected = amethystEggsCollected + 1

	if questFrame then
		questFrame.questDescription.Text = "Eggs collected: " .. amethystEggsCollected .. "/" .. AMETHYST_EGGS_REQUIRED
	end

	if amethystEggsCollected >= AMETHYST_EGGS_REQUIRED then
		cavemanQuestCompleted = true
		if questFrame then
			questFrame.questName.Text = "Amethyst eggs collected!"
			questFrame.questDescription.Text = "Return to the caveman!"
		end
	end
end

-- ============================================================
-- Connect both Touched AND ClickDetector for each egg
-- ============================================================
for _, egg in ipairs(questObjects:FindFirstChild("cavemanQuest") and questObjects.cavemanQuest:GetChildren() or {}) do
	if egg.Name == "Amethyst Egg" and egg:IsA("BasePart") then
		-- Touched event (walk into egg)
		egg.Touched:Connect(function(hit)
			local character = hit.Parent
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if humanoid and humanoid.Parent == player.Character then
				collectEgg(egg)
			end
		end)

		-- ClickDetector (click egg) - backup for unreliable Touched on anchored parts
		local clickDetector = egg:FindFirstChildOfClass("ClickDetector")
		if clickDetector then
			clickDetector.MouseClick:Connect(function()
				collectEgg(egg)
			end)
		end
	end
end

-- ============================================================
-- Helper: open/close the Custom Inventory from this script
-- ============================================================
local function getInventoryElements()
	local playerGui = player:FindFirstChild("PlayerGui")
	if not playerGui then return nil, nil, nil end
	local customInv = playerGui:FindFirstChild("Custom Inventory", true)
	if not customInv then return nil, nil, nil end
	local inv = customInv:FindFirstChild("Inventory")
	local openBtn = customInv:FindFirstChild("openButton")
	local openBtnInfo = openBtn and openBtn:FindFirstChild("info")
	return inv, openBtn, openBtnInfo
end

local function openInventory()
	local inv, openBtn, openBtnInfo = getInventoryElements()
	if inv then inv.Visible = true end
	if openBtn then openBtn.Position = UDim2.new(0.5, 0, 0.5, 0) end
	if openBtnInfo then openBtnInfo.Text = "close inventory" end
end

local function closeInventory()
	local inv, openBtn, openBtnInfo = getInventoryElements()
	if inv then inv.Visible = false end
	if openBtn then openBtn.Position = UDim2.new(0.5, 0, 0.909, 0) end
	if openBtnInfo then openBtnInfo.Text = "open inventory" end
end

-- ============================================================
-- Give lantern to player and set up auto-close on equip
-- ============================================================
local function giveLantern()
	local lanternTemplate = ReplicatedStorage:FindFirstChild("Lantern")
	if not lanternTemplate then
		warn("[questHandler] Lantern tool not found in ReplicatedStorage")
		return
	end

	-- Don't give duplicate lanterns
	local backpack = player:FindFirstChildOfClass("Backpack")
	if backpack and backpack:FindFirstChild("Lantern") then return end
	if player.Character and player.Character:FindFirstChild("Lantern") then return end

	local lantern = lanternTemplate:Clone()
	lantern.Parent = backpack or player.Character

	-- Show the lantern message
	if lanternMessage then lanternMessage.Visible = true end

	-- Auto-open the inventory so player can find the lantern
	openInventory()

	-- Watch for when the player equips the lantern -> close inventory and hide message
	local character = player.Character
	if character then
		local equipConn
		equipConn = character.ChildAdded:Connect(function(child)
			if child:IsA("Tool") and child.Name == "Lantern" then
				task.wait(0.5) -- brief delay so player sees the equip
				closeInventory()
				if lanternMessage then lanternMessage.Visible = false end
				if equipConn then equipConn:Disconnect() end
			end
		end)
	end
end

cavemanQuest.Triggered:Connect(function()
	------------------------------------------------
	-- Stage 1: Start the caveman quest
	------------------------------------------------
	if not questActive and not amethystCollected then
		amethystCollected = true
		questActive = true
		cavemanQuest.Enabled = false
		textUI.Enabled = true
		if textBox then
			textBox.Text = "Please, bring me 3 amethyst eggs, if you can..."
		end
		task.wait(4)
		textUI.Enabled = false
		if questFrame then
			questFrame.questName.Text = "Find 3 amethyst eggs"
			questFrame.questDescription.Text = "Eggs collected: 0/" .. AMETHYST_EGGS_REQUIRED
			questFrame.Visible = true
		end
		-- Make eggs visible and interactable
		local eggFolder = questObjects:FindFirstChild("cavemanQuest")
		if eggFolder then
			for _, egg in ipairs(eggFolder:GetChildren()) do
				egg.Transparency = 0
				egg.CanQuery = true
				egg.CanTouch = true
			end
		end

		-- Give the player a lantern and show the message
		giveLantern()

		cavemanQuest.Enabled = true

	---------------------------------------------------------
	-- Stage 2: Quest completed - player returns to caveman
	---------------------------------------------------------
	elseif cavemanQuestCompleted then
		cavemanQuest.Enabled = false
		textUI.Enabled = true
		if textBox then
			textBox.Text = "Thank you! You can leave the cave and explore the little forest now!"
		end
		task.wait(2)
		textUI.Enabled = false
		questActive = false
		if questFrame then
			questFrame.Visible = false
		end
		local secretExit = Workspace:FindFirstChild("SecretExit")
		if secretExit then
			secretExit:Destroy()
		end

	----------------------------------------------------
	-- Stage 3: Quest in progress, player returns early
	----------------------------------------------------
	else
		cavemanQuest.Enabled = false
		textUI.Enabled = true
		if textBox then
			textBox.Text = "Quest already in progress"
		end
		task.wait(2)
		textUI.Enabled = false
		cavemanQuest.Enabled = true
	end
end)
