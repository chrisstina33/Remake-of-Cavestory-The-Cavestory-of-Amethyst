local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local camera = Workspace.CurrentCamera

-- Wait for the menu camera part to exist (with timeout to avoid hanging forever)
local menuCameraPart = Workspace:WaitForChild("MenuFolder", 10)
	and Workspace.MenuFolder:WaitForChild("MenuCamera", 10)
	and Workspace.MenuFolder.MenuCamera:WaitForChild("Model", 10)
	and Workspace.MenuFolder.MenuCamera.Model:WaitForChild("MenuCameraPart", 10)

-- Guard: if the camera part wasn't found, skip menu camera setup
if not menuCameraPart then
	return
end

local connection

-- Clean up the RenderStepped connection and reset camera
local function cleanup()
	if connection then
		connection:Disconnect()
		connection = nil
	end
	-- Reset camera to normal when menu is closed
	camera.CameraType = Enum.CameraType.Custom
end

-- Set camera to scriptable mode and position it
local function setupMenuCamera()
	camera.CameraType = Enum.CameraType.Scriptable
	camera.CFrame = menuCameraPart.CFrame
end

-- Setup camera immediately (unless the game has already started)
if not script.Parent:GetAttribute("GameStarted") then
	setupMenuCamera()
else
	-- Game already started before this script ran; nothing to do
	return
end

-- Keep camera locked in position (prevents any camera movement)
-- Also check for the "GameStarted" attribute set by the Play button
connection = RunService.RenderStepped:Connect(function()
	if script.Parent:GetAttribute("GameStarted") then
		cleanup()
		return
	end
	if camera.CameraType == Enum.CameraType.Scriptable then
		camera.CFrame = menuCameraPart.CFrame
	end
end)

-- Clean up when the GUI is removed
script.Parent.AncestryChanged:Connect(function(_, parent)
	if not parent then
		cleanup()
	end
end)

