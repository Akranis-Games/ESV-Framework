ESV = ESV or {}

-- Utility Functions
ESV.Utils = {}

function ESV.Utils.GetIdentifier(source, identifierType)
    identifierType = identifierType or Config.Framework.identifier
    
    for _, identifier in ipairs(GetPlayerIdentifiers(source)) do
        if string.find(identifier, identifierType .. ':') then
            return identifier
        end
    end
    
    return nil
end

function ESV.Utils.FormatMoney(amount)
    return string.format("%.2f", amount)
end

function ESV.Utils.TableLength(table)
    local count = 0
    for _ in pairs(table) do
        count = count + 1
    end
    return count
end

function ESV.Utils.DebugPrint(message)
    if Config.Framework.enableDebug then
        print('[ESV DEBUG] ' .. tostring(message))
    end
end


