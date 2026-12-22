local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")

local env = (type(getgenv) == "function" and getgenv()) or _G
if env.__ANTI_AFK_CONNECTED then
    return
end
env.__ANTI_AFK_CONNECTED = true

task.spawn(function()
    local player = Players.LocalPlayer
    if not player then
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
        player = Players.LocalPlayer
    end

    player.Idled:Connect(function()
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end)
end)