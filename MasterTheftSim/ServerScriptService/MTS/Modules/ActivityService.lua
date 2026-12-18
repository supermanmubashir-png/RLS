local ActivityService = {}
local Config
local PlayerService
local Runs = {}

local function createCheckpoint(parent,index,position)
    local pad = Instance.new("Part")
    pad.Name = "CourierCheckpoint_" .. index
    pad.Size = Vector3.new(8,1,8)
    pad.Position = position
    pad.Anchored = true
    pad.CanCollide = false
    pad.Material = Enum.Material.Neon
    pad.Color = Color3.fromRGB(70,177,218)
    pad.Transparency = 0.22
    pad.Parent = parent

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Check in"
    prompt.ObjectText = "Courier checkpoint " .. index
    prompt.HoldDuration = 0.25
    prompt.MaxActivationDistance = 11
    prompt.RequiresLineOfSight = false
    prompt.Parent = pad
    return pad,prompt
end

local function setMission(player,text,progress,goal,active)
    player:SetAttribute("MTS_MissionText",text)
    player:SetAttribute("MTS_MissionProgress",progress or 0)
    player:SetAttribute("MTS_MissionGoal",goal or 0)
    player:SetAttribute("MTS_MissionActive",active == true)
end

function ActivityService.Init(config,world,playerService)
    Config = config
    PlayerService = playerService

    local routeFolder = Instance.new("Folder")
    routeFolder.Name = "CourierRoute"
    routeFolder.Parent = world.Folder

    local checkpoints = {}
    for index,position in ipairs(config.CourierRoute) do
        local pad,prompt = createCheckpoint(routeFolder,index,position)
        checkpoints[index] = {Part=pad,Prompt=prompt}
    end

    world.ActivityPrompt.Triggered:Connect(function(player)
        if Runs[player] and Runs[player].Active then
            setMission(player,"Courier route already active",Runs[player].Progress,#checkpoints,true)
            return
        end
        Runs[player] = {Active=true,Progress=0,Next=1}
        setMission(player,"Courier run: reach the blue checkpoints",0,#checkpoints,true)
    end)

    for index,checkpoint in ipairs(checkpoints) do
        checkpoint.Prompt.Triggered:Connect(function(player)
            local run = Runs[player]
            if not run or not run.Active or run.Next ~= index then return end
            local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if not root or (root.Position-checkpoint.Part.Position).Magnitude > 14 then return end

            run.Progress += 1
            run.Next += 1
            if run.Progress >= #checkpoints then
                run.Active = false
                PlayerService.ChangeCash(player,config.CourierReward)
                PlayerService.AddLevel(player,1)
                setMission(player,"Courier run complete! Reward: $" .. config.CourierReward,run.Progress,#checkpoints,false)
            else
                setMission(player,"Courier run: reach the next blue checkpoint",run.Progress,#checkpoints,true)
            end
        end)
    end

    game:GetService("Players").PlayerRemoving:Connect(function(player)
        Runs[player] = nil
    end)
end

return ActivityService
