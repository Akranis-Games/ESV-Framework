ESV.Identity = {}

-- Open Character Creation
function ESV.Identity.Open()
    ESV.UI.Open('identity', {})
end

-- Check if player has character
CreateThread(function()
    Wait(5000)
    local playerData = ESV.Player.Get()
    if playerData and (not playerData.firstname or not playerData.lastname) then
        ESV.Identity.Open()
    end
end)

RegisterNetEvent('esv:identity:created', function()
    ESV.UI.Close('identity')
end)


