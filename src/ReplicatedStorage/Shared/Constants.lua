--!strict
-- Shared, non-secret constants. Keep gameplay authority on the server.

local Constants = {
    GAME_NAME = "JUNGLE KING",
    PROJECT_VERSION = "0.1.0",
    SERVER_BOOTSTRAP_MARKER = "JUNGLE_KING_SERVER_OK",
    CLIENT_BOOTSTRAP_MARKER = "JUNGLE_KING_CLIENT_OK",
    ROJO_SYNC_MARKER = "JUNGLE_KING_SYNC_OK",
}

return table.freeze(Constants)
