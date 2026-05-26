export type ItemStack = {
    Amount: number
}

export type InventoryData = {
    Items: {[string]: ItemStack},
    MaxSlots: number,
    UsedSlots: number,
}

return {}
