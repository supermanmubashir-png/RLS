local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local root = script.Parent
local modules = root:WaitForChild("Modules")

local Config = require(modules:WaitForChild("GameConfig"))
local WorldService = require(modules:WaitForChild("WorldService"))
local PlayerService = require(modules:WaitForChild("PlayerService"))
local VehicleService = require(modules:WaitForChild("VehicleService"))
local ActivityService = require(modules:WaitForChild("ActivityService"))
local PropertyService = require(modules:WaitForChild("PropertyService"))
local MultiplayerService = require(modules:WaitForChild("MultiplayerService"))

local remotes = ReplicatedStorage:FindFirstChild("MTS_Remotes") or Instance.new("Folder")
remotes.Name = "MTS_Remotes"
remotes.Parent = ReplicatedStorage

local actionRemote = remotes:FindFirstChild("Action") or Instance.new("RemoteEvent")
actionRemote.Name = "Action"
actionRemote.Parent = remotes

local world = WorldService.Build(Config)
PlayerService.Init(Config,actionRemote)
VehicleService.Init(Config,world,actionRemote)
ActivityService.Init(Config,world,PlayerService)
PropertyService.Init(Config,world,PlayerService)
MultiplayerService.Init(Config,actionRemote)

print("[MASTER THEFT SIM] Server systems initialized. Free-to-play prototype.")
