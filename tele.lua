
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Teleport Gunung",
   LoadingTitle = "Teleport GUI",
   LoadingSubtitle = "Support Delta",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "TeleportGunung",
      FileName = "Config"
   },
   KeySystem = false
})

local Tab = Window:CreateTab("Teleport", 4483362458)

-- Lokasi tujuan teleport (ubah sesuai posisi map gunung kamu)
local Teleports = {
    ["Basecamp"] = Vector3.new(762.3900756835938, 288.1059265136719, -532.2638549804688),
    ["Pos 1"] = Vector3.new(-66.947998046875, 475.7669677734375, 381.5645751953125),
    ["Pos 2"] = Vector3.new(342.5939636230469, 582.0591430664062, 816.9420776367188),
    ["Pos 3"] = Vector3.new(834.8446655273438, 814.19482421875, 565.7534790039062),
    ["Pos 4"] = Vector3.new(792.2291870117188, 519.296875, -366.519775390625),
    ["Summit"] = Vector3.new(186.8004913330078, 578.624755859375, 721.1326904296875),
    ["Secret Cave"] = Vector3.new(186.8004913330078, 578.624755859375, 721.1326904296875),
}

-- Fungsi teleport
local function teleportTo(location)
    local plr = game.Players.LocalPlayer
    if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
        plr.Character.HumanoidRootPart.CFrame = CFrame.new(location)
    end
end

-- Bikin button teleport
for name, pos in pairs(Teleports) do
    Tab:CreateButton({
        Name = "Teleport ke " .. name,
        Callback = function()
            teleportTo(pos)
        end,
    })
end

Rayfield:Notify({
   Title = "Teleport GUI",
   Content = "Script berhasil dimuat!",
   Duration = 5
})