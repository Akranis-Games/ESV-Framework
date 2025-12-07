ESV.AdminNoclip = {}
ESV.AdminNoclip.Enabled = false

RegisterCommand('noclip', function()
    if ESV.Admin.IsAdmin then
        ESV.AdminNoclip.Enabled = not ESV.AdminNoclip.Enabled
    end
end)


