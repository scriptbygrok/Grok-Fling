local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local enabled = true
local flingForce = 6000

local debounce = {}

local function flingCharacter(character)
    if not character or character == LocalPlayer.Character then return end
    if debounce[character] then return end
    debounce[character] = true
    
    local root = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("LowerTorso") or character:FindFirstChild("Torso")
    if not root then debounce[character] = false return end
    
    local bv = Instance.new("BodyVelocity")
    bv.Name = "FlingVelocity"
    bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    
    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local direction = myRoot and (root.Position - myRoot.Position).Unit or Vector3.new(0,1,0)
    
    bv.Velocity = direction * flingForce + Vector3.new(0, flingForce * 0.7, 0)
    bv.Parent = root
    
    game:GetService("Debris"):AddItem(bv, 0.35)
    
    spawn(function()
        for i = 1, 6 do
            pcall(function()
                if root and root.Parent then
                    root.AssemblyLinearVelocity = root.AssemblyLinearVelocity + Vector3.new(math.random(-40,40), 120, math.random(-40,40))
                end
            end)
            wait(0.04)
        end
    end)
    
    wait(1)
    debounce[character] = false
end

local function setupCharacter(char)
    if not char then return end
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Touched:Connect(function(hit)
                if not enabled then return end
                local hitChar = hit.Parent
                if hitChar and hitChar:FindFirstChildOfClass("Humanoid") and hitChar ~= LocalPlayer.Character then
                    flingCharacter(hitChar)
                end
            end)
        end
    end
end

if LocalPlayer.Character then setupCharacter(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(setupCharacter)

-- ==================== GUI ====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TouchFlingGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 280, 0, 180)
MainFrame.Position = UDim2.new(0.5, -140, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius
