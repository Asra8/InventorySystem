local ItemDefinitions = require(game.ReplicatedStorage.Shared.ItemDefinitions)

local InventoryService = {}
InventoryService.__index = InventoryService

local inventories = {}

local function createInventory()
    return {
        Items = {},
        MaxSlots = 20,
        UsedSlots = 0,
    }
end

local function countSlots(items)
    local count = 0
    for _, _ in pairs(items) do
        count += 1
    end
    return count
end

function InventoryService:Create(player)
    inventories[player.UserId] = createInventory()
end

function InventoryService:Get(player)
    return inventories[player.UserId]
end

function InventoryService:Add(player, itemName, amount)
    amount = amount or 1

    local inv = self:Get(player)
    local def = ItemDefinitions[itemName]

    if not inv or not def then
        return false
    end

    local item = inv.Items[itemName]

    if not item then
        if inv.UsedSlots >= inv.MaxSlots then
            return false, "Full"
        end

        inv.Items[itemName] = { Amount = amount }
        inv.UsedSlots = countSlots(inv.Items)
        return true
    end

    local newAmount = item.Amount + amount

    if newAmount > def.MaxStack then
        item.Amount = def.MaxStack
        return false, "Stack limit"
    end

    item.Amount = newAmount
    return true
end

function InventoryService:Remove(player, itemName, amount)
    amount = amount or 1

    local inv = self:Get(player)
    if not inv then return false end

    local item = inv.Items[itemName]
    if not item then return false end

    item.Amount -= amount

    if item.Amount <= 0 then
        inv.Items[itemName] = nil
        inv.UsedSlots = countSlots(inv.Items)
    end

    return true
end

function InventoryService:GetAll(player)
    local inv = self:Get(player)
    if not inv then return {} end

    local result = {}

    for name, data in pairs(inv.Items) do
        table.insert(result, {
            Name = name,
            Amount = data.Amount,
            DisplayName = ItemDefinitions[name].DisplayName,
        })
    end

    return result
end

function InventoryService:Clear(player)
    inventories[player.UserId] = nil
end

return InventoryService
