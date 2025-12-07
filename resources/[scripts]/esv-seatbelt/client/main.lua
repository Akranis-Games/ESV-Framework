ESV.Seatbelt = {}
ESV.Seatbelt.Buckled = false

RegisterCommand('seatbelt', function()
    ESV.Seatbelt.Buckled = not ESV.Seatbelt.Buckled
end)

RegisterKeyMapping('seatbelt', 'Anschnallen', 'keyboard', Config.Seatbelt.key)


