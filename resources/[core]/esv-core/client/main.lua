-- ESV Core Framework Main Client File

print('^2[ESV]^7 Core Framework client starting...')

-- Initialize Framework
CreateThread(function()
    Wait(1000)
    print('^2[ESV]^7 Core Framework client initialized')
end)

-- Exports
exports('GetPlayerData', ESV.Player.Get)


