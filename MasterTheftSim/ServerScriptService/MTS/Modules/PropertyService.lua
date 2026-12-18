local PropertyService = {}
local Config
local PlayerService

local function makePropertyMarker(parent,property)
    local marker = Instance.new("Part")
    marker.Name = "Property_" .. property.Id
    marker.Size = Vector3.new(8,4,2)
    marker.Position = property.Position + Vector3.new(0,2,0)
    marker.Anchored = true
    marker.Color = Color3.fromRGB(38,81,106)
    marker.Material = Enum.Material.Metal
    marker.Parent = parent

    local gui = Instance.new("SurfaceGui")
    gui.Face = Enum.NormalId.Front
    gui.Parent = marker
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1,1)
    label.BackgroundTransparency = 1
    label.Text = property.Name .. "\n$" .. property.Price
    label.TextColor3 = Color3.fromRGB(255,248,228)
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Parent = gui

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Purchase property"
    prompt.ObjectText = property.Name
    prompt.HoldDuration = 0.7
    prompt.MaxActivationDistance = 12
    prompt.RequiresLineOfSight = false
    prompt.Parent = marker
    return marker,prompt
end

function PropertyService.Init(config,world,playerService)
    Config = config
    PlayerService = playerService
    local folder = Instance.new("Folder")
    folder.Name = "PropertyListings"
    folder.Parent = world.Folder

    for _,property in ipairs(config.PropertyCatalog) do
        local marker,prompt = makePropertyMarker(folder,property)
        prompt.Triggered:Connect(function(player)
            local profile = PlayerService.GetProfile(player)
            if not profile then return end
            if profile.OwnedProperties[property.Id] then
                player:SetAttribute("MTS_LastNotice","You already own " .. property.Name)
                return
            end
            if not PlayerService.ChangeCash(player,-property.Price) then
                player:SetAttribute("MTS_LastNotice","You need $" .. property.Price .. " to buy this property")
                return
            end

            profile.OwnedProperties[property.Id] = true
            player:SetAttribute("MTS_Owned_" .. property.Id,true)
            player:SetAttribute("MTS_LastNotice","Property purchased: " .. property.Name)
            marker.Color = Color3.fromRGB(55,132,91)
            prompt.ActionText = "Owned"
            prompt.Enabled = false
        end)
    end
end

return PropertyService
