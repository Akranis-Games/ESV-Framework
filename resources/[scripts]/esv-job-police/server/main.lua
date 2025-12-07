ESV.Police = {}

-- Register Police Job
CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({
        name = 'police',
        label = 'Polizei',
        grades = {
            [0] = {name = 'recruit', label = 'Rekrut', salary = 500},
            [1] = {name = 'officer', label = 'Offizier', salary = 750},
            [2] = {name = 'sergeant', label = 'Sergeant', salary = 1000},
            [3] = {name = 'lieutenant', label = 'Leutnant', salary = 1250},
            [4] = {name = 'captain', label = 'Kapitän', salary = 1500},
            [5] = {name = 'chief', label = 'Chef', salary = 2000}
        }
    })
end)


