ESV.Jobs = {}

-- Register Job
function ESV.Jobs.Register(job)
    ESV.Database.Insert('INSERT INTO jobs (name, label) VALUES (?, ?) ON DUPLICATE KEY UPDATE label = ?', {
        job.name,
        job.label,
        job.label
    })
    
    -- Register job grades
    if job.grades then
        for grade, gradeData in pairs(job.grades) do
            ESV.Database.Insert('INSERT INTO job_grades (job_name, grade, name, label, salary, skin_male, skin_female) VALUES (?, ?, ?, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE name = ?, label = ?, salary = ?, skin_male = ?, skin_female = ?', {
                job.name,
                grade,
                gradeData.name,
                gradeData.label,
                gradeData.salary,
                json.encode(gradeData.skin_male or {}),
                json.encode(gradeData.skin_female or {}),
                gradeData.name,
                gradeData.label,
                gradeData.salary,
                json.encode(gradeData.skin_male or {}),
                json.encode(gradeData.skin_female or {})
            })
        end
    end
end

-- Get Job
function ESV.Jobs.Get(jobName)
    local result = ESV.Database.AsyncQuery('SELECT * FROM jobs WHERE name = ?', {jobName})
    if result and #result > 0 then
        local job = result[1]
        
        -- Get grades
        local gradesResult = ESV.Database.AsyncQuery('SELECT * FROM job_grades WHERE job_name = ? ORDER BY grade ASC', {jobName})
        job.grades = {}
        for _, grade in ipairs(gradesResult or {}) do
            grade.skin_male = json.decode(grade.skin_male or '{}')
            grade.skin_female = json.decode(grade.skin_female or '{}')
            job.grades[grade.grade] = grade
        end
        
        return job
    end
    return nil
end

-- Get All Jobs
function ESV.Jobs.GetAll()
    local result = ESV.Database.AsyncQuery('SELECT * FROM jobs', {})
    local jobs = {}
    
    for _, job in ipairs(result or {}) do
        jobs[job.name] = ESV.Jobs.Get(job.name)
    end
    
    return jobs
end

-- Get Job Grade
function ESV.Jobs.GetGrade(jobName, grade)
    local job = ESV.Jobs.Get(jobName)
    if job and job.grades and job.grades[grade] then
        return job.grades[grade]
    end
    return nil
end


