local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local VehicleService = {}
local Config
local Remote
local Vehicles = {}
local Connections = {}

local function makePart(parent,name,size,cf,color,material,anchored,collide)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.CFrame = cf
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    p.Anchored = anchored == true
    p.CanCollide = collide ~= false
    p.Parent = parent
    return p
end

local function weld(root,part)
    local w = Instance.new("WeldConstraint")
    w.Part0 = root
    w.Part1 = part
    w.Parent = root
end

local function spawnVehicle(player, world)
    local character = player.Character
    local hrp = character and character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local old = Vehicles[player]
    if old and old.Parent then old:Destroy() end
    if Connections[player] then Connections[player]:Disconnect() end

    local car = Instance.new("Model")
    car.Name = "PersonalVehicle_" .. player.UserId
    car:SetAttribute("OwnerUserId",player.UserId)
    car.Parent = world.Folder

    local spawnCFrame = hrp.CFrame * CFrame.new(0,0,-20)
    local chassis = makePart(car,"Chassis",Vector3.new(7,1.4,13),spawnCFrame*CFrame.new(0,2,0),
        Color3.fromRGB(41,103,148),Enum.Material.Metal,false,true)
    car.PrimaryPart = chassis

    local cabin = makePart(car,"Cabin",Vector3.new(5.7,1.9,5.8),chassis.CFrame*CFrame.new(0,1.55,-0.5),
        Color3.fromRGB(35,48,62),Enum.Material.Glass,false,false)
    cabin.Transparency = 0.24
    weld(chassis,cabin)

    for _,side in ipairs({-1,1}) do
        for _,z in ipairs({-4.2,4.2}) do
            local wheel = makePart(car,"Wheel",Vector3.new(1.2,2.2,2.2),
                chassis.CFrame*CFrame.new(side*3.25,-0.25,z)*CFrame.Angles(0,0,math.rad(90)),
                Color3.fromRGB(22,23,25),Enum.Material.Rubber,false,false)
            wheel.Shape = Enum.PartType.Cylinder
            weld(chassis,wheel)
        end
    end

    local seat = Instance.new("VehicleSeat")
    seat.Name = "DriverSeat"
    seat.Size = Vector3.new(2.5,1,2.5)
    seat.CFrame = chassis.CFrame*CFrame.new(0,1.35,0.9)
    seat.Anchored = false
    seat.Parent = car
    weld(chassis,seat)

    local velocity = Instance.new("BodyVelocity")
    velocity.Name = "DriveVelocity"
    velocity.MaxForce = Vector3.new(160000,0,160000)
    velocity.P = 24000
    velocity.Velocity = Vector3.zero
    velocity.Parent = chassis

    local turn = Instance.new("BodyAngularVelocity")
    turn.Name = "DriveTurn"
    turn.MaxTorque = Vector3.new(0,100000,0)
    turn.P = 22000
    turn.AngularVelocity = Vector3.zero
    turn.Parent = chassis

    Vehicles[player] = car
    pcall(function() chassis:SetNetworkOwner(player) end)

    Connections[player] = RunService.Heartbeat:Connect(function()
        if not car.Parent or not seat.Parent then return end
        local occupant = seat.Occupant
        local throttle = occupant and seat.ThrottleFloat or 0
        local steer = occupant and seat.SteerFloat or 0
        local currentY = chassis.AssemblyLinearVelocity.Y
        velocity.Velocity = chassis.CFrame.LookVector*(throttle*Config.VehicleMaxSpeed)+Vector3.new(0,currentY,0)
        turn.AngularVelocity = Vector3.new(0,-steer*(math.abs(throttle)>0.05 and 1.45 or 0.65),0)
    end)

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        task.delay(0.4,function()
            if seat.Parent and humanoid.Parent then seat:Sit(humanoid) end
        end)
    end
end

function VehicleService.Init(config,world,actionRemote)
    Config = config
    Remote = actionRemote

    world.GaragePrompt.Triggered:Connect(function(player)
        spawnVehicle(player,world)
    end)

    Remote.OnServerEvent:Connect(function(player,action)
        if action == "SpawnCar" then
            local character = player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local garage = world.Folder:FindFirstChild("GarageKiosk")
            if root and garage and (root.Position-garage.Position).Magnitude <= 35 then
                spawnVehicle(player,world)
            end
        end
    end)

    Players.PlayerRemoving:Connect(function(player)
        if Connections[player] then Connections[player]:Disconnect() end
        if Vehicles[player] then Vehicles[player]:Destroy() end
        Connections[player],Vehicles[player] = nil,nil
    end)
end

return VehicleService
