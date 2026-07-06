local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

local flying = false
local speed = 50
local bv

local function setCharacter(char)
	character = char
	hrp = char:WaitForChild("HumanoidRootPart")
end

player.CharacterAdded:Connect(setCharacter)

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end

	if input.KeyCode == Enum.KeyCode.F then
		flying = not flying

		if flying then
			bv = Instance.new("BodyVelocity")
			bv.MaxForce = Vector3.new(1e9,1e9,1e9)
			bv.Parent = hrp
		else
			if bv then
				bv:Destroy()
				bv = nil
			end
		end
	end

	if input.KeyCode == Enum.KeyCode.X then
		for _,obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("BasePart") and not obj:IsDescendantOf(character) then
				obj.LocalTransparencyModifier =
					(obj.LocalTransparencyModifier == 0) and 0.6 or 0
			end
		end
	end
end)

RunService.RenderStepped:Connect(function()
	if flying and bv then
		local dir = Vector3.zero
		local cam = workspace.CurrentCamera

		if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
