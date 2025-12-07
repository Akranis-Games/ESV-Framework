ESV.Jobs = {}

-- Register default jobs
CreateThread(function()
    Wait(2000)
    
    -- Unemployed is already registered in core
    ESV.Utils.DebugPrint('Jobs system initialized')
end)

-- Get Player Job
function ESV.Jobs.GetPlayerJob(source)
    local player = ESV.Player.Get(source)
    if not player then return nil end
    
    return {
        name = player.job,
        grade = player.job_grade
    }
end

-- Set Player Job
function ESV.Jobs.SetPlayerJob(source, jobName, grade)
    return ESV.Player.SetJob(source, jobName, grade)
end

-- Exports
exports('GetPlayerJob', ESV.Jobs.GetPlayerJob)
exports('SetPlayerJob', ESV.Jobs.SetPlayerJob)


