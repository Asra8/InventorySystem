local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = Instance.new("RemoteEvent")
remote.Name = "InventoryRemote"
remote.Parent = ReplicatedStorage

return remote
