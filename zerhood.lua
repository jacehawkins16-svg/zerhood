local TextChatService = game:GetService("TextChatService")
local Players = game:GetService("Players")

-- Settings
local localPlayer = Players.LocalPlayer
local phrases = {"/zerhood for best e-girls", "/zerhood bloo", "Join /zerhood for cam", "Join /zerhood - Best community"}
local chatWaitTime = 3
local teleportWaitTime = 3

-- Function to handle the automated chatting
local function startChatLoop()
    while true do
        task.wait(chatWaitTime)
        
        -- Pick a random phrase
        local selectedPhrase = phrases[math.random(1, #phrases)]
        
        -- Send to the active text channel
        local targetChannel = TextChatService.ChatInputBarConfiguration.TargetTextChannel
        if targetChannel then
            targetChannel:SendAsync(selectedPhrase)
        end
    end
end

-- Function to handle the random teleporting
local function startTeleportLoop()
    while true do
        task.wait(teleportWaitTime)
        
        local allPlayers = Players:GetPlayers()
        local availableTargets = {}

        -- Filter out the local player so you don't teleport to yourself
        for _, p in ipairs(allPlayers) do
            if p ~= localPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                table.insert(availableTargets, p)
            end
        end

        -- Teleport if there are other players in the game
        if #availableTargets > 0 then
            local targetPlayer = availableTargets[math.random(1, #availableTargets)]
            local character = localPlayer.Character
            
            if character and character:FindFirstChild("HumanoidRootPart") then
                -- Teleport to the target player's position
                local targetCFrame = targetPlayer.Character.HumanoidRootPart.CFrame
                character:PivotTo(targetCFrame)
            end
        end
    end
end

-- Start both loops independently
task.spawn(startChatLoop)
task.spawn(startTeleportLoop)
