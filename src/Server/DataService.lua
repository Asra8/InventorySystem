local DataService = {}

local DataStoreService = game:GetService("DataStoreService")
local store = DataStoreService:GetDataStore("Inventory_v1")

function DataService:Load(userId: number)
    local success, data = pcall(function()
        return store:GetAsync(userId)
    end)

    if success then
        return data
    end

    return nil
end

function DataService:Save(userId: number, data)
    pcall(function()
        store:SetAsync(userId, data)
    end)
end

return DataService
