--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Constants = require(shared:WaitForChild("Constants"))

print(("[JUNGLE_KING] Server bootstrap online | %s | v%s"):format(
    Constants.GAME_NAME,
    Constants.PROJECT_VERSION
))
print(Constants.SERVER_BOOTSTRAP_MARKER)
print(Constants.ROJO_SYNC_MARKER)
