ESV.Accounts = {}

-- Initialize Accounts
function ESV.Accounts.Init()
    -- Accounts are defined in Config.Accounts
    ESV.Utils.DebugPrint('Accounts system initialized')
end

-- Get Account Info
function ESV.Accounts.Get(accountName)
    for _, account in ipairs(Config.Accounts) do
        if account.name == accountName then
            return account
        end
    end
    return nil
end

-- Get All Accounts
function ESV.Accounts.GetAll()
    return Config.Accounts
end


