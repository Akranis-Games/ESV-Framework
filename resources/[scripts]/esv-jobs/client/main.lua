ESV.Jobs = {}

-- Get Player Job
function ESV.Jobs.GetPlayerJob()
    local playerData = ESV.Player.Get()
    if not playerData then return nil end
    
    return {
        name = playerData.job,
        grade = playerData.job_grade
    }
end

-- Exports
exports('GetPlayerJob', ESV.Jobs.GetPlayerJob)


