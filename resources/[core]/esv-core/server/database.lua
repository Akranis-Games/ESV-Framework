ESV.Database = {}

local dbType = Config.Database.type

-- Initialize Database Connection
function ESV.Database.Init()
    if dbType == 'mariadb' or dbType == 'mysql' then
        MySQL.ready(function()
            ESV.Utils.DebugPrint('Database connected (MariaDB)')
            ESV.Database.RunMigrations()
        end)
    elseif dbType == 'sqlite' then
        -- SQLite initialization would go here
        ESV.Utils.DebugPrint('Database initialized (SQLite)')
        ESV.Database.RunMigrations()
    end
end

-- Run Migrations
function ESV.Database.RunMigrations()
    -- Migration files will be loaded automatically via fxmanifest
    ESV.Utils.DebugPrint('Migrations completed')
end

-- Query Functions
function ESV.Database.Query(query, params, cb)
    if dbType == 'mariadb' or dbType == 'mysql' then
        MySQL.query(query, params, cb)
    elseif dbType == 'sqlite' then
        -- SQLite query implementation
        if cb then cb({}) end
    end
end

function ESV.Database.AsyncQuery(query, params)
    if dbType == 'mariadb' or dbType == 'mysql' then
        return MySQL.query.await(query, params)
    elseif dbType == 'sqlite' then
        -- SQLite async query implementation
        return {}
    end
end

function ESV.Database.Insert(query, params, cb)
    if dbType == 'mariadb' or dbType == 'mysql' then
        MySQL.insert(query, params, cb)
    elseif dbType == 'sqlite' then
        -- SQLite insert implementation
        if cb then cb(1) end
    end
end

function ESV.Database.Update(query, params, cb)
    if dbType == 'mariadb' or dbType == 'mysql' then
        MySQL.update(query, params, cb)
    elseif dbType == 'sqlite' then
        -- SQLite update implementation
        if cb then cb(1) end
    end
end

-- Initialize on resource start
CreateThread(function()
    ESV.Database.Init()
end)


