-- ESV UI Framework Main Client File

print('^2[ESV UI]^7 UI Framework client starting...')

CreateThread(function()
    Wait(1000)
    print('^2[ESV UI]^7 UI Framework client initialized')
end)

-- Exports
exports('Open', ESV.UI.Open)
exports('Close', ESV.UI.Close)
exports('Update', ESV.UI.Update)


