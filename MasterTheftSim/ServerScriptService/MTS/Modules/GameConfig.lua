local Config = {}

Config.GameName = "MASTER THEFT SIM"
Config.FreeToPlay = true
Config.StartingCash = 1200
Config.StartingLevel = 1
Config.MaxCrewMembers = 4
Config.StaminaMax = 100
Config.StaminaDrainPerSecond = 19
Config.StaminaRegenPerSecond = 14
Config.WalkSpeed = 16
Config.SprintSpeed = 23
Config.CrouchSpeed = 8
Config.ProfileStoreName = "MTS_Profile_v1"

Config.Districts = {
    {Id="Downtown", DisplayName="Downtown", Center=Vector3.new(-190,0,-190), Color=Color3.fromRGB(105,125,145), HeightMin=44, HeightMax=76},
    {Id="Residential", DisplayName="Residential", Center=Vector3.new(190,0,-190), Color=Color3.fromRGB(190,157,126), HeightMin=18, HeightMax=32},
    {Id="Luxury", DisplayName="Luxury Heights", Center=Vector3.new(-190,0,190), Color=Color3.fromRGB(222,211,185), HeightMin=22, HeightMax=42},
    {Id="Industrial", DisplayName="Industrial Park", Center=Vector3.new(190,0,190), Color=Color3.fromRGB(125,133,132), HeightMin=20, HeightMax=38},
}

Config.PropertyCatalog = {
    {Id="starter_flat", Name="Starter Flat", Price=1800, Position=Vector3.new(230,0,-220)},
    {Id="city_loft", Name="City Loft", Price=4200, Position=Vector3.new(-225,0,-220)},
    {Id="garden_home", Name="Garden Home", Price=6500, Position=Vector3.new(-220,0,220)},
    {Id="workshop_unit", Name="Workshop Unit", Price=5200, Position=Vector3.new(220,0,220)},
}

Config.CourierRoute = {
    Vector3.new(-125,2,-120),
    Vector3.new(130,2,-125),
    Vector3.new(125,2,130),
    Vector3.new(-125,2,125),
}

Config.CourierReward = 500
Config.VehicleMaxSpeed = 58
Config.WorldSize = 820

return Config
