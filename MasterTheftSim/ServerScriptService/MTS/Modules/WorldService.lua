local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local WorldService = {}
local Config

local function makePart(parent, name, size, cf, color, material, anchored, canCollide)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.CFrame = cf
    part.Color = color
    part.Material = material or Enum.Material.SmoothPlastic
    part.Anchored = anchored ~= false
    part.CanCollide = canCollide ~= false
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = parent
    return part
end

local function makeTextSign(parent, name, text, size, cf)
    local sign = makePart(parent, name, size, cf, Color3.fromRGB(22,31,40), Enum.Material.Slate, true, false)
    local gui = Instance.new("SurfaceGui")
    gui.Face = Enum.NormalId.Front
    gui.PixelsPerStud = 35
    gui.Parent = sign
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1,1)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(242,238,225)
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Parent = gui
    return sign
end

local function makePrompt(part, action, object, hold)
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = action
    prompt.ObjectText = object
    prompt.HoldDuration = hold or 0.35
    prompt.MaxActivationDistance = 12
    prompt.RequiresLineOfSight = false
    prompt.Parent = part
    return prompt
end

local function makeBuilding(parent, district, position, index, rng)
    local folder = Instance.new("Folder")
    folder.Name = district.Id .. "_Building_" .. index
    folder.Parent = parent

    local width = rng:NextInteger(32,42)
    local depth = rng:NextInteger(30,40)
    local height = rng:NextInteger(district.HeightMin,district.HeightMax)
    local x,z = position.X,position.Z
    local thickness,doorWidth,doorHeight = 2,8,12
    local wallColor = district.Color
    local material = district.Id == "Industrial" and Enum.Material.Metal or Enum.Material.Concrete

    -- Hollow building shell with a real doorway gap and walk-in floor.
    makePart(folder,"LeftWall",Vector3.new(thickness,height,depth),CFrame.new(x-width/2,height/2,z),wallColor,material)
    makePart(folder,"RightWall",Vector3.new(thickness,height,depth),CFrame.new(x+width/2,height/2,z),wallColor,material)
    makePart(folder,"RearWall",Vector3.new(width,height,thickness),CFrame.new(x,height/2,z-depth/2),wallColor,material)
    makePart(folder,"FrontLeft",Vector3.new((width-doorWidth)/2,height,thickness),CFrame.new(x-(width+doorWidth)/4,height/2,z+depth/2),wallColor,material)
    makePart(folder,"FrontRight",Vector3.new((width-doorWidth)/2,height,thickness),CFrame.new(x+(width+doorWidth)/4,height/2,z+depth/2),wallColor,material)
    makePart(folder,"DoorHeader",Vector3.new(doorWidth,height-doorHeight,thickness),CFrame.new(x,doorHeight+(height-doorHeight)/2,z+depth/2),wallColor,material)
    makePart(folder,"Roof",Vector3.new(width+2,2,depth+2),CFrame.new(x,height+1,z),wallColor,material)
    makePart(folder,"InteriorFloor",Vector3.new(width-2,1,depth-2),CFrame.new(x,0.5,z),Color3.fromRGB(166,158,142),Enum.Material.WoodPlanks)

    local glass = makePart(folder,"UpperFacadeGlass",Vector3.new(width-8,math.max(5,height*0.24),0.3),
        CFrame.new(x,height*0.69,z+depth/2+0.2),Color3.fromRGB(94,151,170),Enum.Material.Glass,true,false)
    glass.Transparency = 0.35

    makePart(folder,"InteriorCounter",Vector3.new(10,3,3),CFrame.new(x,2,z+3),Color3.fromRGB(90,68,49),Enum.Material.Wood)
    makePart(folder,"InteriorLight",Vector3.new(4,0.25,3),CFrame.new(x,math.min(height-3,14),z),
        Color3.fromRGB(255,235,190),Enum.Material.Neon,true,false)

    local name = district.DisplayName .. " • " .. string.format("%02d",index)
    makeTextSign(folder,"BuildingSign",name,Vector3.new(math.min(22,width-4),2.7,0.5),
        CFrame.new(x,math.min(height-4,16),z+depth/2+0.7))
end

local function addStreetLight(parent, position)
    makePart(parent,"LampPost",Vector3.new(0.65,13,0.65),CFrame.new(position+Vector3.new(0,6.5,0)),
        Color3.fromRGB(54,60,66),Enum.Material.Metal)
    local lamp = makePart(parent,"Lamp",Vector3.new(2.5,0.4,2),CFrame.new(position+Vector3.new(0,13,0)),
        Color3.fromRGB(255,228,185),Enum.Material.Neon,true,false)
    local light = Instance.new("PointLight")
    light.Color = Color3.fromRGB(255,220,175)
    light.Brightness = 1
    light.Range = 25
    light.Parent = lamp
end

local function applyLighting()
    Lighting.ClockTime = 16.2
    Lighting.Brightness = 2
    Lighting.GlobalShadows = true
    Lighting.Ambient = Color3.fromRGB(95,106,123)
    Lighting.OutdoorAmbient = Color3.fromRGB(135,145,158)
    Lighting.FogColor = Color3.fromRGB(173,190,205)
    Lighting.FogStart = 500
    Lighting.FogEnd = 1400
    pcall(function() Lighting.Technology = Enum.Technology.Future end)

    local atmosphere = Lighting:FindFirstChild("MTS_Atmosphere") or Instance.new("Atmosphere")
    atmosphere.Name = "MTS_Atmosphere"
    atmosphere.Density = 0.22
    atmosphere.Offset = 0.12
    atmosphere.Color = Color3.fromRGB(195,211,228)
    atmosphere.Decay = Color3.fromRGB(100,117,139)
    atmosphere.Haze = 1
    atmosphere.Parent = Lighting

    local color = Lighting:FindFirstChild("MTS_Color") or Instance.new("ColorCorrectionEffect")
    color.Name = "MTS_Color"
    color.Contrast = 0.1
    color.Saturation = 0.08
    color.TintColor = Color3.fromRGB(255,246,233)
    color.Parent = Lighting
end

function WorldService.Build(config)
    Config = config
    local old = Workspace:FindFirstChild("MTS_World")
    if old then old:Destroy() end

    local world = Instance.new("Folder")
    world.Name = "MTS_World"
    world.Parent = Workspace

    local roads = Instance.new("Folder")
    roads.Name = "RoadNetwork"
    roads.Parent = world
    local districtsFolder = Instance.new("Folder")
    districtsFolder.Name = "Districts"
    districtsFolder.Parent = world
    local props = Instance.new("Folder")
    props.Name = "CityProps"
    props.Parent = world

    makePart(world,"TerrainBase",Vector3.new(config.WorldSize,4,config.WorldSize),CFrame.new(0,-2,0),
        Color3.fromRGB(82,108,78),Enum.Material.Grass)

    for _,x in ipairs({-305,-95,95,305}) do
        makePart(roads,"NorthSouthRoad",Vector3.new(32,0.3,config.WorldSize),CFrame.new(x,0,0),
            Color3.fromRGB(39,43,49),Enum.Material.Asphalt)
        makePart(roads,"SidewalkWest",Vector3.new(6,0.55,config.WorldSize),CFrame.new(x-19,0.2,0),
            Color3.fromRGB(125,127,128),Enum.Material.Concrete)
        makePart(roads,"SidewalkEast",Vector3.new(6,0.55,config.WorldSize),CFrame.new(x+19,0.2,0),
            Color3.fromRGB(125,127,128),Enum.Material.Concrete)
    end
    for _,z in ipairs({-305,-95,95,305}) do
        makePart(roads,"EastWestRoad",Vector3.new(config.WorldSize,0.3,32),CFrame.new(0,0,z),
            Color3.fromRGB(39,43,49),Enum.Material.Asphalt)
        makePart(roads,"SidewalkNorth",Vector3.new(config.WorldSize,0.55,6),CFrame.new(0,0.2,z-19),
            Color3.fromRGB(125,127,128),Enum.Material.Concrete)
        makePart(roads,"SidewalkSouth",Vector3.new(config.WorldSize,0.55,6),CFrame.new(0,0.2,z+19),
            Color3.fromRGB(125,127,128),Enum.Material.Concrete)
    end

    for _,x in ipairs({-305,-95,95,305}) do
        for z=-380,380,48 do
            makePart(roads,"LaneDash",Vector3.new(0.6,0.12,18),CFrame.new(x,0.24,z),
                Color3.fromRGB(230,218,170),Enum.Material.Neon,true,false)
        end
    end
    for _,z in ipairs({-305,-95,95,305}) do
        for x=-380,380,48 do
            makePart(roads,"LaneDash",Vector3.new(18,0.12,0.6),CFrame.new(x,0.25,z),
                Color3.fromRGB(230,218,170),Enum.Material.Neon,true,false)
        end
    end

    local rng = Random.new(67)
    for _,district in ipairs(config.Districts) do
        local group = Instance.new("Folder")
        group.Name = district.Id
        group.Parent = districtsFolder
        makeTextSign(group,"DistrictSign",district.DisplayName:upper(),Vector3.new(34,8,1),
            CFrame.new(district.Center.X,5,district.Center.Z-88))

        local index = 0
        for row=-1,1 do
            for col=-1,0 do
                index += 1
                local pos = district.Center + Vector3.new(col*54,0,row*54)
                makeBuilding(group,district,pos,index,rng)
            end
        end

        for n=-1,1 do addStreetLight(props,district.Center+Vector3.new(n*55,0,-95)) end
    end

    local plaza = makePart(world,"CentralPlaza",Vector3.new(60,1,60),CFrame.new(0,0.3,0),
        Color3.fromRGB(143,148,145),Enum.Material.Concrete)
    local board = makePart(world,"CityServicesBoard",Vector3.new(12,8,1),CFrame.new(15,4.5,16),
        Color3.fromRGB(25,35,44),Enum.Material.Metal)
    makeTextSign(world,"CityServicesLabel","CITY SERVICES • ACTIVITIES",Vector3.new(15,5,0.5),
        CFrame.new(15,4.5,15.3))
    local activityPrompt = Instance.new("ProximityPrompt")
    activityPrompt.ActionText = "Start city activity"
    activityPrompt.ObjectText = "City Services"
    activityPrompt.HoldDuration = 0.35
    activityPrompt.MaxActivationDistance = 12
    activityPrompt.Parent = board

    local garage = makePart(world,"GarageKiosk",Vector3.new(11,5,8),CFrame.new(-20,2.5,18),
        Color3.fromRGB(42,91,121),Enum.Material.Metal)
    makeTextSign(world,"GarageLabel","CITY GARAGE",Vector3.new(11,4,0.5),CFrame.new(-20,3,13.7))
    local garagePrompt = Instance.new("ProximityPrompt")
    garagePrompt.ActionText = "Spawn your car"
    garagePrompt.ObjectText = "Public Garage"
    garagePrompt.HoldDuration = 0.5
    garagePrompt.MaxActivationDistance = 14
    garagePrompt.Parent = garage

    local spawn = Instance.new("SpawnLocation")
    spawn.Name = "MTS_Spawn"
    spawn.Size = Vector3.new(12,1,12)
    spawn.Position = Vector3.new(0,1,42)
    spawn.Anchored = true
    spawn.Neutral = true
    spawn.Duration = 0
    spawn.Parent = world

    applyLighting()
    task.spawn(function()
        while world.Parent do
            Lighting.ClockTime = (Lighting.ClockTime + 0.003) % 24
            task.wait(1)
        end
    end)

    return {
        Folder = world,
        ActivityPrompt = activityPrompt,
        GaragePrompt = garagePrompt,
    }
end

return WorldService
