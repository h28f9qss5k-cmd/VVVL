-- Volleyball Legends Auto Hub
-- Auto Dive / Auto Set / Auto Spike
-- Xeno Loader Version

if _G.VL_AUTOHUB_LOADED then return end
_G.VL_AUTOHUB_LOADED = true

local Players = game:GetService("Players")
local lp = Players.LocalPlayer

local function getChar()
    return lp.Character or lp.CharacterAdded:Wait()
end

local AutoDive, AutoSet, AutoSpike = false, false, false

local function getBall()
    for _,v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and v.Name:lower():find("ball") then
            return v
        end
    end
end

local function useTool(char)
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
end

task.spawn(function()
    while task.wait(0.05) do
        local char = getChar()
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChild("Humanoid")
        if not hrp or not hum then continue end

        local ball = getBall()
        if not ball then continue end

        local dist = (ball.Position - hrp.Position).Magnitude
        local y = ball.Position.Y - hrp.Position.Y

        if AutoDive and dist < 14 and y < 2 then
            hum:ChangeState(Enum.HumanoidStateType.Physics)
            useTool(char)
        end

        if AutoSet and dist < 10 and y >= 3 and y < 5 then
            useTool(char)
        end

        if AutoSpike and dist < 9 and y >= 5 then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
            useTool(char)
        end
    end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "VLHub"
gui.Parent = game.CoreGui

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,260,0,210)
frame.Position = UDim2.new(0,30,0.5,-105)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)

local function button(txt,y,cb)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.new(0.9,0,0,40)
    b.Position = UDim2.new(0.05,0,0,y)
    b.Text = txt
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = Color3.fromRGB(60,60,60)
    b.MouseButton1Click:Connect(function()
        cb(b)
    end)
end

button("Auto Dive : OFF",50,function(b)
    AutoDive = not AutoDive
    b.Text = "Auto Dive : "..(AutoDive and "ON" or "OFF")
end)

button("Auto Set : OFF",100,function(b)
    AutoSet = not AutoSet
    b.Text = "Auto Set : "..(AutoSet and "ON" or "OFF")
end)

button("Auto Spike : OFF",150,function(b)
    AutoSpike = not AutoSpike
    b.Text = "Auto Spike : "..(AutoSpike and "ON" or "OFF")
end)
