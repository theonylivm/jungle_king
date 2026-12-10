--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local shared = ReplicatedStorage:WaitForChild("Shared")
local Constants = require(shared:WaitForChild("Constants"))

print(("[JUNGLE_KING] Client bootstrap online | Player: %s | %s"):format(
    player.Name,
    Constants.GAME_NAME
))
print(Constants.CLIENT_BOOTSTRAP_MARKER)
