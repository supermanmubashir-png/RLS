local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")

local PlayerService = {}
local Config
local Profiles = {}
local Store
local accumulator = 0

local function makeLeaderstats(player, profile)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local cash = Instance.new("IntValue")
    cash.Name = "Cash"
    cash.Value = profile.Cash
    cash.Parent = leaderstats

    local level = Instance.new("IntValue")
    level.Name = "Level"
    level.Value = profile.Level
    level.Parent = leaderstats
end

local function publish(player, profile)
    player:SetAttribute("MTS_Cash", profile.Cash)
    player:SetAttribute("MTS_Level", profile.Level)
    player:SetAttribute("MTS_Stamina", profile.Stamina)
    player:SetAttribute("MTS_Armor", profile.Armor)
    player:SetAttribute("MTS_Health", profile.Health or 100)
    local stats = player:FindFirstChild("leaderstats")
    if stats then
        local cash = stats:FindFirstChild("Cash")
        local level = stats:FindFirstChild("Level")
        if cash then cash.Value = profile.Cash end
        if level then level.Value = profile.Level end
    end
end

local function loadProfile(player)
    local profile = {
        Cash = Config.StartingCash,
        Level = Config.StartingLevel,
        Armor = 100,
        Stamina = Config.StaminaMax,
        Health = 100,
        OwnedProperties = {},
    }

    local ok, data = pcall(function()
        return Store:GetAsync("user_" .. player.UserId)
    end)
    if ok and type(data) == "table" then
        profile.Cash = math.max(0, math.floor(tonumber(data.Cash) or profile.Cash))
        profile.Level = math.max(1, math.floor(tonumber(data.Level) or profile.Level))
        if type(data.OwnedProperties) == "table" then
            profile.OwnedProperties = data.OwnedProperties
        end
    elseif not ok then
        warn("[MTS] Profile load failed for " .. player.Name .. "; using a session profile.")
    end

    Profiles[player] = profile
    makeLeaderstats(player, profile)
    publish(player, profile)

    player.CharacterAdded:Connect(function(character)
        local humanoid = character:WaitForChild("Humanoid",10)
        if humanoid then
            humanoid.MaxHealth = 100
            humanoid.Health = 100
            profile.Health = 100
            humanoid.HealthChanged:Connect(function(value)
                profile.Health = math.floor(value)
                player:SetAttribute("MTS_Health", profile.Health)
            end)
        end
    end)
end

local function saveProfile(player)
    local profile = Profiles[player]
    if not profile then return end
    local payload = {
        Cash = profile.Cash,
        Level = profile.Level,
        OwnedProperties = profile.OwnedProperties,
    }
    local ok, err = pcall(function()
        Store:UpdateAsync("user_" .. player.UserId, function()
            return payload
        end)
    end)
    if not ok then warn("[MTS] Profile save failed: " .. tostring(err)) end
end

function PlayerService.GetProfile(player)
    return Profiles[player]
end

function PlayerService.GetCash(player)
    local profile = Profiles[player]
    return profile and profile.Cash or 0
end

function PlayerService.ChangeCash(player, amount)
    local profile = Profiles[player]
    amount = math.floor(tonumber(amount) or 0)
    if not profile then return false end
    if profile.Cash + amount < 0 then return false end
    profile.Cash += amount
    publish(player, profile)
    return true
end

function PlayerService.AddLevel(player, amount)
    local profile = Profiles[player]
    if not profile then return end
    profile.Level = math.max(1, profile.Level + math.floor(amount or 1))
    publish(player, profile)
end

function PlayerService.Init(config, actionRemote)
    Config = config
    Store = DataStoreService:GetDataStore(config.ProfileStoreName)

    Players.PlayerAdded:Connect(loadProfile)
    Players.PlayerRemoving:Connect(function(player)
        saveProfile(player)
        Profiles[player] = nil
    end)
    for _,player in ipairs(Players:GetPlayers()) do
        if not Profiles[player] then loadProfile(player) end
    end

    actionRemote.OnServerEvent:Connect(function(player, action, value)
        if action == "Sprint" and typeof(value) == "boolean" then
            player:SetAttribute("MTS_Sprinting", value)
            if value then player:SetAttribute("MTS_Crouching", false) end
        elseif action == "Crouch" and typeof(value) == "boolean" then
            player:SetAttribute("MTS_Crouching", value)
            if value then player:SetAttribute("MTS_Sprinting", false) end
        end
    end)

    RunService.Heartbeat:Connect(function(dt)
        accumulator += dt
        if accumulator < 0.1 then return end
        local step = accumulator
        accumulator = 0
        for player,profile in pairs(Profiles) do
            if player.Parent then
                local character = player.Character
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    local moving = humanoid.MoveDirection.Magnitude > 0.05
                    if player:GetAttribute("MTS_Crouching") then
                        humanoid.WalkSpeed = Config.CrouchSpeed
                    elseif player:GetAttribute("MTS_Sprinting") and moving and profile.Stamina > 0 then
                        humanoid.WalkSpeed = Config.SprintSpeed
                        profile.Stamina = math.max(0,profile.Stamina-Config.StaminaDrainPerSecond*step)
                        if profile.Stamina <= 0 then player:SetAttribute("MTS_Sprinting",false) end
                    else
                        humanoid.WalkSpeed = Config.WalkSpeed
                        profile.Stamina = math.min(Config.StaminaMax,profile.Stamina+Config.StaminaRegenPerSecond*step)
                    end
                    profile.Health = math.floor(humanoid.Health)
                    player:SetAttribute("MTS_Stamina",math.floor(profile.Stamina))
                    player:SetAttribute("MTS_Health",profile.Health)
                end
            end
        end
    end)

    task.spawn(function()
        while true do
            task.wait(60)
            for player in pairs(Profiles) do
                if player.Parent then saveProfile(player) end
            end
        end
    end)

    game:BindToClose(function()
        for player in pairs(Profiles) do saveProfile(player) end
        task.wait(2)
    end)
end

return PlayerService
