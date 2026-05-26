local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remote = ReplicatedStorage:WaitForChild("InventoryRemote")

local InventoryClient = {}

function InventoryClient:RequestInventory()
    remote:FireServer("Get")
end

function InventoryClient:AddItem(name, amount)
    remote:FireServer("Add", name, amount)
end

function InventoryClient:RemoveItem(name, amount)
    remote:FireServer("Remove", name, amount)
end

remote.OnClientEvent:Connect(function(action, data)
    if action == "Sync" then
        print("Inventory updated:", data)
    end
end)

return InventoryClient
