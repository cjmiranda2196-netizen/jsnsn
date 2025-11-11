-- 5HDGB SOURCE CODE

-- 5HDGB KILL ALL

local textButton = script.Parent  -- Assuming the script is a child of the TextButton

-- Function to check the text and set other players' health to 0
local function onClick()
	local player = game.Players.LocalPlayer  -- Get the player who clicked the button
	local players = game.Players:GetPlayers()  -- Get a list of all players

	-- Iterate through all players
	for _, otherPlayer in pairs(players) do
		if otherPlayer ~= player then
			-- Check if the player has a character and humanoid
			local character = otherPlayer.Character
			local humanoid = character and character:FindFirstChild("Humanoid")

			if humanoid then
				humanoid.Health = 0
				print(otherPlayer.Name .. "'s humanoid health set to 0.")
			else
				print(otherPlayer.Name .. " does not have a humanoid.")
			end
		end
	end
end

-- Bind the function to the TextButton's Click event
textButton.MouseButton1Click:Connect(onClick)


-- 5HDGB SET SKY

local Lighting = game:GetService("Lighting")
local button = script.Parent

button.Text = "SET SKY"

button.MouseButton1Click:Connect(function()
	-- Remove old sky
	local oldSky = Lighting:FindFirstChildOfClass("Sky")
	if oldSky then
		oldSky:Destroy()
	end

	-- Create new sky
	local sky = Instance.new("Sky")
	sky.Parent = Lighting

	-- Set skybox textures (change these IDs to your own)
	sky.SkyboxBk = "rbxassetid://107522788096657" 
	sky.SkyboxDn = "rbxassetid://107522788096657"
	sky.SkyboxFt = "rbxassetid://107522788096657"
	sky.SkyboxLf = "rbxassetid://107522788096657"
	sky.SkyboxRt = "rbxassetid://107522788096657"
	sky.SkyboxUp = "rbxassetid://107522788096657"

	print("Sky has been set!")
end)


-- 5HDGB BRING ALL

local Players = game:GetService("Players")
local Workspace = game.Workspace

-- Use the recent Part in Workspace as the bring-to location
local bringPart = Workspace:FindFirstChild("Part")
local bringCFrame

if bringPart then
	bringCFrame = bringPart:GetPivot()
else
	-- Fallback: use a position above the Baseplate
	local baseplate = Workspace:FindFirstChild("Baseplate")
	if baseplate then
		bringCFrame = baseplate.CFrame + Vector3.new(0, 10, 0)
	else
		bringCFrame = CFrame.new(0, 10, 0)
	end
end

script.Parent.MouseButton1Down:Connect(function()
	for _, player in Players:GetPlayers() do
		local character = player.Character
		if character and character.Parent == Workspace then
			character:PivotTo(bringCFrame)
		end
	end
end)


-- 5HDGB KICK PLAYER

local Players = game:GetService("Players")

script.Parent.MouseButton1Down:Connect(function()
    for _, player in Players:GetPlayers() do
        player:Kick("5HDGB WAS HERE NIGGA!")
    end
end)


-- 5HDGB MAP DECAL

local NEW_TEXTURE_ID = "rbxassetid://107522788096657"

-- Remove all Decals from Workspace
local function removeDecals(root)
	for _, v in root:GetChildren() do
		if v:IsA("Decal") then
			v:Destroy()
		elseif v:IsA("BasePart") or v:IsA("Model") then
			removeDecals(v)
		end
	end
end

-- Add new Decals with the specified texture id to all faces of all BaseParts
local function addDecals(root)
	for _, v in root:GetChildren() do
		if v:IsA("BasePart") then
			v.Material = Enum.Material.Plastic
			v.Transparency = 0
			-- Add Decal to all faces
			local faces = {
				Enum.NormalId.Front,
				Enum.NormalId.Back,
				Enum.NormalId.Top,
				Enum.NormalId.Bottom,
				Enum.NormalId.Left,
				Enum.NormalId.Right
			}
			for _, face in faces do
				local decal = Instance.new("Decal")
				decal.Texture = NEW_TEXTURE_ID
				decal.Face = face
				decal.Parent = v
			end
		elseif v:IsA("Model") then
			addDecals(v)
		end
	end
end

script.Parent.MouseButton1Down:Connect(function()
	removeDecals(game.Workspace)
	addDecals(game.Workspace)
end)
