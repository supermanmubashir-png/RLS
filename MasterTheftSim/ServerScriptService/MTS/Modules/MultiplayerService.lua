local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local Workspace = game:GetService("Workspace")

local MultiplayerService = {}
local Config
local Crews = {}
local CrewByPlayer = {}
local NextCrewId = 1
local LastPing = {}

local function publishCrew(player,crew)
    player:SetAttribute("MTS_CrewId",crew and crew.Id or 0)
    player:SetAttribute("MTS_CrewName",crew and crew.Name or "")
    player:SetAttribute("MTS_CrewCount",crew and #crew.Members or 0)
end

local function removeFromCrew(player)
    local crew = CrewByPlayer[player]
    if not crew then return end
    for i=#crew.Members,1,-1 do
        if crew.Members[i] == player then table.remove(crew.Members,i) end
    end
    CrewByPlayer[player] = nil
    publishCrew(player,nil)
    if #crew.Members == 0 then
        Crews[crew.Id] = nil
    else
        if crew.Leader == player then crew.Leader = crew.Members[1] end
        for _,member in ipairs(crew.Members) do publishCrew(member,crew) end
    end
end

function MultiplayerService.Init(config,actionRemote)
    Config = config

    actionRemote.OnServerEvent:Connect(function(player,action,targetUserId)
        if action == "CreateCrew" then
            if CrewByPlayer[player] then return end
            local crew = {Id=NextCrewId,Name=player.DisplayName .. "'s Crew",Leader=player,Members={player}}
            NextCrewId += 1
            Crews[crew.Id] = crew
            CrewByPlayer[player] = crew
            publishCrew(player,crew)

        elseif action == "JoinCrew" then
            local target = Players:GetPlayerByUserId(tonumber(targetUserId) or -1)
            local crew = target and CrewByPlayer[target]
            if not crew or CrewByPlayer[player] or #crew.Members >= Config.MaxCrewMembers then return end
            table.insert(crew.Members,player)
            CrewByPlayer[player] = crew
            for _,member in ipairs(crew.Members) do publishCrew(member,crew) end

        elseif action == "LeaveCrew" then
            removeFromCrew(player)

        elseif action == "WorldPing" then
            local now = os.clock()
            if LastPing[player] and now-LastPing[player] < 4 then return end
            LastPing[player] = now
            local character = player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not root then return end
            local point = typeof(targetUserId) == "Vector3" and targetUserId or root.Position
            if (point-root.Position).Magnitude > 100 then return end

            local marker = Instance.new("Part")
            marker.Name = "MTS_WorldPing"
            marker.Shape = Enum.PartType.Ball
            marker.Size = Vector3.new(2.5,2.5,2.5)
            marker.Position = point + Vector3.new(0,3,0)
            marker.Anchored = true
            marker.CanCollide = false
            marker.Material = Enum.Material.Neon
            marker.Color = Color3.fromRGB(78,194,244)
            marker.Parent = Workspace
            Debris:AddItem(marker,6)
        end
    end)

    Players.PlayerRemoving:Connect(function(player)
        removeFromCrew(player)
        LastPing[player] = nil
    end)

    local function updateCount()
        Workspace:SetAttribute("MTS_OnlinePlayers",#Players:GetPlayers())
    end
    Players.PlayerAdded:Connect(updateCount)
    Players.PlayerRemoving:Connect(updateCount)
    updateCount()
end

return MultiplayerService
