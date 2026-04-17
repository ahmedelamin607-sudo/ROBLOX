local npc = script.Parent
local humanoid = npc:WaitForChild("Humanoid")
local rootPart = npc:WaitForChild("HumanoidRootPart")

local function findTarget()
    local players = game.Players:GetPlayers()
    local nearestPlayer = nil
    local shortestDistance = 100 -- Cops only "see" you if you're close

    for _, player in pairs(players) do
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - rootPart.Position).Magnitude
            if distance < shortestDistance then
                nearestPlayer = player
                shortestDistance = distance
            end
        end
    end
    return nearestPlayer
end

while true do
    local target = findTarget()
    if target then
        humanoid:MoveTo(target.Character.HumanoidRootPart.Position)
    end
    task.wait(0.5) -- Updates every half second to save battery
end
