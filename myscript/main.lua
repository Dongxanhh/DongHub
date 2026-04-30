local LocalizationService = game:GetService("LocalizationService")
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "DongxanhHub | Beta0.1 Menu",
   LoadingTitle = "Loading DongxanhHub...",
   LoadingSubtitle = "by Dong",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "DongHubConfig",
      FileName = "MainHub"
   },
   KeySystem = false
})

local MainTab = Window:CreateTab("BatTu", 4483362458)

_G.BatTu = false
MainTab:CreateToggle({
   Name = "Farm Level",
   CurrentValue = false,
   Flag = "Farm LevelToggle", 
   Callback = function(Value)
      _G.Farm Level = Value
      spawn(function()
         while _G.Farm Level)
         end 
      end)
   end,
})

local PlayerTab = Window:CreateTab("Người Chơi", 4483345998)

PlayerTab:CreateSlider({
   Name = "Tốc độ chạy (Speed)",
   Range = {16, 500},
   Increment = 1,
   Suffix = " Speed",
   CurrentValue = 16,
   Flag = "SpeedSlider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

PlayerTab:CreateSlider({
   Name = "Nhảy cao (Jump)",
   Range = {50, 500},
   Increment = 1,
   Suffix = " Power",
   CurrentValue = 50,
   Flag = "JumpSlider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
   end,
})

local MiscTab = Window:CreateTab("Tiện ích", 4483345998)

MiscTab:CreateButton({
   Name = "Đóng Menu (Destroy)",
   Callback = function()
      Rayfield:Destroy()
   end,
})

Rayfield:Notify({
   Title = "DongxanhHub Đã Bật!",
   Content = "Hello Dongxanhdeptrai",
   Duration = 5,
   Image = 4483345998,
})
