local Players = game:GetService("Players")

local InventoryService = require(script.Parent.InventoryService)
local DataService = require(script.Parent.DataService)

Players.PlayerAdded:Connect(function(player)
    InventoryService:Create(player)

    local saved = DataService:Load(player.UserId)

    if saved then
        for name, item in pairs(saved.Items or {}) do
            InventoryService:Add(player, name, item.Amount)
        end
    end
end)

Players.PlayerRemoving:Connect(function(player)
    local inv = InventoryService:Get(player)

    if inv then
        DataService:Save(player.UserId, inv)
    end

    InventoryService:Clear(player)
end)
