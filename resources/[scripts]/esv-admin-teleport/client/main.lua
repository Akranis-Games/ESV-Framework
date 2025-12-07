ESV.AdminTeleport = {}

RegisterNetEvent('esv:admin:teleport', function(coords)
    SetEntityCoords(PlayerPedId(), coords.x, coords.y, coords.z)
end)


