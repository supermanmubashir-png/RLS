local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local actionRemote = ReplicatedStorage:WaitForChild("MTS_Remotes"):WaitForChild("Action")
local humanoid
local firstPerson = false
local sprinting = false
local crouching = false
local crewPanel

local function applyCamera()
    if firstPerson then
        player.CameraMode = Enum.CameraMode.LockFirstPerson
    else
        player.CameraMode = Enum.CameraMode.Classic
        player.CameraMinZoomDistance = 6
        player.CameraMaxZoomDistance = 18
    end
end

local function setSprint(value)
    if sprinting == value then return end
    sprinting = value
    if value and crouching then crouching = false; actionRemote:FireServer("Crouch",false) end
    actionRemote:FireServer("Sprint",value)
end

local function setCrouch(value)
    if crouching == value then return end
    crouching = value
    if value and sprinting then setSprint(false) end
    actionRemote:FireServer("Crouch",value)
end

local function toggleCamera()
    firstPerson = not firstPerson
    applyCamera()
end

local function bindCharacter(character)
    humanoid = character:WaitForChild("Humanoid")
    applyCamera()
end
if player.Character then bindCharacter(player.Character) end
player.CharacterAdded:Connect(bindCharacter)

local function round(parent,radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,radius or 12)
    c.Parent = parent
end

local function panel(parent,name,size,position,anchor)
    local frame = Instance.new("Frame")
    frame.Name = name
    frame.Size = size
    frame.Position = position
    frame.AnchorPoint = anchor or Vector2.zero
    frame.BackgroundColor3 = Color3.fromRGB(13,21,29)
    frame.BackgroundTransparency = 0.16
    frame.BorderSizePixel = 0
    frame.Parent = parent
    round(frame,14)
    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(135,162,180)
    outline.Transparency = 0.72
    outline.Parent = frame
    return frame
end

local function label(parent,text,size,position,fontSize,color)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size = size
    l.Position = position
    l.Text = text
    l.Font = Enum.Font.GothamSemibold
    l.TextSize = fontSize or 13
    l.TextColor3 = color or Color3.fromRGB(240,244,247)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextYAlignment = Enum.TextYAlignment.Center
    l.Parent = parent
    return l
end

local gui = Instance.new("ScreenGui")
gui.Name = "MasterTheftHUD"
gui.ResetOnSpawn = false
gui.DisplayOrder = 20
gui.Parent = player:WaitForChild("PlayerGui")

local titlePanel = panel(gui,"TitlePanel",UDim2.fromOffset(270,60),UDim2.fromOffset(16,16))
label(titlePanel,"MASTER THEFT SIM",UDim2.new(1,-20,0,25),UDim2.fromOffset(12,5),16,Color3.fromRGB(246,236,216))
label(titlePanel,"OPEN CITY  •  FREE TO PLAY",UDim2.new(1,-20,0,17),UDim2.fromOffset(12,34),10,Color3.fromRGB(141,177,196))

local moneyPanel = panel(gui,"MoneyPanel",UDim2.fromOffset(154,60),UDim2.new(1,-16,0,16),Vector2.new(1,0))
label(moneyPanel,"CASH",UDim2.new(1,-18,0,16),UDim2.fromOffset(12,5),10,Color3.fromRGB(147,180,197))
local cashLabel = label(moneyPanel,"$1,200",UDim2.new(1,-18,0,27),UDim2.fromOffset(12,25),20,Color3.fromRGB(128,227,165))

local stats = panel(gui,"Stats",UDim2.fromOffset(230,116),UDim2.new(0,16,1,-16),Vector2.new(0,1))
local function makeBar(name,y,color)
    label(stats,name,UDim2.fromOffset(65,18),UDim2.fromOffset(11,y),10,Color3.fromRGB(200,211,221))
    local back = Instance.new("Frame")
    back.Position = UDim2.fromOffset(78,y+3)
    back.Size = UDim2.fromOffset(140,12)
    back.BackgroundColor3 = Color3.fromRGB(50,60,70)
    back.BorderSizePixel = 0
    back.Parent = stats
    round(back,8)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale(1,1)
    fill.BackgroundColor3 = color
    fill.BorderSizePixel = 0
    fill.Parent = back
    round(fill,8)
    return fill
end
local healthFill = makeBar("HEALTH",10,Color3.fromRGB(88,209,136))
local staminaFill = makeBar("STAMINA",45,Color3.fromRGB(82,172,244))
local armorFill = makeBar("ARMOR",80,Color3.fromRGB(185,197,218))

local missionPanel = panel(gui,"Mission",UDim2.fromOffset(310,66),UDim2.new(0.5,0,0,15),Vector2.new(0.5,0))
label(missionPanel,"CURRENT ACTIVITY",UDim2.new(1,-20,0,15),UDim2.fromOffset(12,5),10,Color3.fromRGB(145,179,198))
local missionLabel = label(missionPanel,"Visit City Services to start a courier activity",
    UDim2.new(1,-20,0,35),UDim2.fromOffset(12,25),12,Color3.fromRGB(242,240,230))
missionLabel.TextWrapped = true

local noticeLabel = label(gui,"",UDim2.fromOffset(360,28),UDim2.new(0.5,-180,1,-158),12,Color3.fromRGB(255,232,178))
noticeLabel.TextXAlignment = Enum.TextXAlignment.Center

local touch = Instance.new("Frame")
touch.Name = "TouchControls"
touch.BackgroundTransparency = 1
touch.Size = UDim2.fromOffset(212,164)
touch.Position = UDim2.new(1,-14,1,-184)
touch.AnchorPoint = Vector2.new(1,0)
touch.Visible = UserInputService.TouchEnabled
touch.Parent = gui

local function button(text,pos,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(98,46)
    b.Position = pos
    b.BackgroundColor3 = Color3.fromRGB(22,35,48)
    b.BackgroundTransparency = 0.1
    b.Text = text
    b.TextColor3 = Color3.fromRGB(248,249,250)
    b.TextSize = 11
    b.Font = Enum.Font.GothamBold
    b.Parent = touch
    round(b,12)
    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(148,178,194)
    outline.Transparency = 0.62
    outline.Parent = b
    b.Activated:Connect(callback)
    return b
end
button("SPRINT",UDim2.fromOffset(0,0),function() setSprint(not sprinting) end)
button("CROUCH",UDim2.fromOffset(110,0),function() setCrouch(not crouching) end)
button("CAMERA",UDim2.fromOffset(0,56),toggleCamera)
button("GARAGE",UDim2.fromOffset(110,56),function() actionRemote:FireServer("SpawnCar") end)
button("PING",UDim2.fromOffset(0,112),function() actionRemote:FireServer("WorldPing") end)
button("CREW",UDim2.fromOffset(110,112),function() if crewPanel then crewPanel.Visible = not crewPanel.Visible end end)

-- Crew panel: create a crew, join a player's crew by Roblox user ID, or leave.
crewPanel = panel(gui,"CrewPanel",UDim2.fromOffset(310,220),UDim2.new(0.5,0,0.5,0),Vector2.new(0.5,0.5))
crewPanel.Visible = false
label(crewPanel,"MULTIPLAYER CREW",UDim2.new(1,-24,0,24),UDim2.fromOffset(14,10),14,Color3.fromRGB(246,236,216))

local userIdBox = Instance.new("TextBox")
userIdBox.Name = "CrewLeaderUserId"
userIdBox.Position = UDim2.fromOffset(14,46)
userIdBox.Size = UDim2.new(1,-28,0,38)
userIdBox.BackgroundColor3 = Color3.fromRGB(35,48,60)
userIdBox.TextColor3 = Color3.fromRGB(248,249,250)
userIdBox.PlaceholderColor3 = Color3.fromRGB(171,184,195)
userIdBox.PlaceholderText = "Player User ID to join"
userIdBox.Text = ""
userIdBox.ClearTextOnFocus = false
userIdBox.Font = Enum.Font.Gotham
userIdBox.TextSize = 13
userIdBox.Parent = crewPanel
round(userIdBox,9)

local function crewActionButton(text, x, callback)
    local b = Instance.new("TextButton")
    b.Position = UDim2.fromOffset(x,96)
    b.Size = UDim2.fromOffset(88,38)
    b.BackgroundColor3 = Color3.fromRGB(37,91,116)
    b.TextColor3 = Color3.fromRGB(255,255,255)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.Parent = crewPanel
    round(b,9)
    b.Activated:Connect(callback)
end

crewActionButton("CREATE",14,function()
    actionRemote:FireServer("CreateCrew")
    crewPanel.Visible = false
end)
crewActionButton("JOIN",111,function()
    local userId = tonumber(userIdBox.Text)
    if userId and userId > 0 then
        actionRemote:FireServer("JoinCrew",userId)
        crewPanel.Visible = false
    else
        noticeLabel.Text = "Enter a valid Roblox user ID"
    end
end)
crewActionButton("LEAVE",208,function()
    actionRemote:FireServer("LeaveCrew")
    crewPanel.Visible = false
end)

local closeCrew = Instance.new("TextButton")
closeCrew.Position = UDim2.new(1,-34,0,8)
closeCrew.Size = UDim2.fromOffset(24,24)
closeCrew.BackgroundTransparency = 1
closeCrew.Text = "×"
closeCrew.TextColor3 = Color3.fromRGB(235,240,245)
closeCrew.TextSize = 22
closeCrew.Font = Enum.Font.Gotham
closeCrew.Parent = crewPanel
closeCrew.Activated:Connect(function() crewPanel.Visible = false end)

local function updateFill(fill,value)
    TweenService:Create(fill,TweenInfo.new(0.15),{Size=UDim2.new(math.clamp((tonumber(value) or 0)/100,0,1),0,1,0)}):Play()
end

local function refresh()
    local health = humanoid and humanoid.Health or player:GetAttribute("MTS_Health") or 100
    updateFill(healthFill,health)
    updateFill(staminaFill,player:GetAttribute("MTS_Stamina") or 100)
    updateFill(armorFill,player:GetAttribute("MTS_Armor") or 100)
    cashLabel.Text = "$" .. tostring(player:GetAttribute("MTS_Cash") or 1200)
    missionLabel.Text = player:GetAttribute("MTS_MissionText") or "Visit City Services to start a courier activity"
    local notice = player:GetAttribute("MTS_LastNotice")
    if notice and notice ~= "" then
        noticeLabel.Text = notice
    elseif (player:GetAttribute("MTS_CrewId") or 0) > 0 then
        noticeLabel.Text = "Crew: " .. (player:GetAttribute("MTS_CrewName") or "Group")
    end
end

for _,name in ipairs({"MTS_Cash","MTS_Level","MTS_Stamina","MTS_Armor","MTS_Health","MTS_MissionText","MTS_LastNotice","MTS_CrewId","MTS_CrewName"}) do
    player:GetAttributeChangedSignal(name):Connect(refresh)
end
task.spawn(function()
    while gui.Parent do
        refresh()
        task.wait(0.3)
    end
end)

UserInputService.InputBegan:Connect(function(input,processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then
        setSprint(true)
    elseif input.KeyCode == Enum.KeyCode.C or input.KeyCode == Enum.KeyCode.ButtonB then
        setCrouch(not crouching)
    elseif input.KeyCode == Enum.KeyCode.V or input.KeyCode == Enum.KeyCode.ButtonY then
        toggleCamera()
    elseif input.KeyCode == Enum.KeyCode.G or input.KeyCode == Enum.KeyCode.DPadUp then
        actionRemote:FireServer("WorldPing")
    elseif input.KeyCode == Enum.KeyCode.K or input.KeyCode == Enum.KeyCode.DPadDown then
        crewPanel.Visible = not crewPanel.Visible
    elseif input.KeyCode == Enum.KeyCode.E or input.KeyCode == Enum.KeyCode.ButtonX then
        actionRemote:FireServer("SpawnCar")
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then
        setSprint(false)
    end
end)

print("[MTS] HUD and controls loaded.")
