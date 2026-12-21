--[[
    VOID HUB LIMITED · Blox Fruits
    Build 7.2.0 · AbyssLib port
    Designed by Darshith R
    Toggle: RightShift
]]

if not game:IsLoaded() then game.Loaded:Wait() end

-- Load AbyssLib
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/i3wF/Abyss-Lib/main/Abyss%20Lib%20Source.lua"))()
if not Library then
    warn("[VOID HUB] Failed to load AbyssLib")
    return
end

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local StarterGui = game:GetService("StarterGui")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local genv = (getgenv and getgenv()) or _G

-- Unload previous instance
if genv.__VOIDHUB and genv.__VOIDHUB.Unload then
    pcall(genv.__VOIDHUB.Unload)
end

-- Brand info
local BRAND = {
    Name = "VOID HUB",
    Version = "7.2.0",
    Author = "Darshith R",
    Discord = "https://discord.gg/voidhub",
}

-- Configuration
local Config = {
    FruitNamePatterns = { "fruit", "Fruit" },
    ChestFolder = "ChestModels",
    EnemyFolder = "Enemies",
    SpawnsPath = "_WorldOrigin/EnemySpawns",
    FarmToolName = "",
    AttackMethod = "both",
    ToggleKey = Enum.KeyCode.RightShift,
    StoreRetries = 3,
    ScanInterval = 0.45,
}

-- State
local Hub = { Connections = {}, Running = true }
genv.__VOIDHUB = Hub

local Flags = {
    Speed=false, Jump=false, InfJump=false, Noclip=false, Fly=false, WalkWater=false,
    PlayerESP=false, FruitESP=false, ChestESP=false, EnemyESP=false,
    Fullbright=false, WhiteScreen=false, RemoveFog=false,
    AntiAFK=true, AutoClick=false, FastAttack=false,
    AutoFarm=false, ChestFarm=false, AutoQuest=true, SmoothTP=true, NoClipFarm=true,
    BringFruit=false, AutoBuso=false, AutoKen=false,
    FruitSniper=false, AutoHop=false, AutoStore=true, TravelNoclip=true,
}

local Values = {
    Speed=55, Jump=85, FlySpeed=95, ClickDelay=0.08,
    FarmSpeed=320, ChestWait=2.2, AttackDelay=0.10,
    EnemyName="", TweenSpeed=280, FarmRange=1500, FarmSide=5, FarmY=3,
}

local Orig = { Speed = 16, Jump = 50 }
local TravelBusy, SelectedRaidSea = false, "Sea 1"

-- Helper functions (same as original)
local function getChar() return LocalPlayer.Character end
local function getHum() local c=getChar() return c and c:FindFirstChildOfClass("Humanoid") end
local function getRoot() local c=getChar() return c and c:FindFirstChild("HumanoidRootPart") end

-- ============================================
-- ABYSSLIB UI CREATION
-- ============================================

-- Create main window
local Window = Library.Window("VOID HUB | Blox Fruits", Vector2.new(900, 600))

-- Create watermark
local Watermark = Window.Watermark("VOID HUB")

-- ============================================
-- MOVEMENT TAB
-- ============================================
local MovementTab = Window:Tab("Movement")
local MoveSection = MovementTab:Section("Movement", "Left")

MoveSection:Toggle({
    Title = "Speed",
    Callback = function(on)
        Flags.Speed = on
        if on then
            local h = getHum()
            if h then Orig.Speed = h.WalkSpeed end
        else
            local h = getHum()
            if h then h.WalkSpeed = Orig.Speed end
        end
    end
})

MoveSection:Slider({
    Title = "Speed Value",
    Min = 1,
    Max = 500,
    Default = Values.Speed,
    Callback = function(v) Values.Speed = v end
})

MoveSection:Toggle({
    Title = "Jump Power",
    Callback = function(on)
        Flags.Jump = on
        if on then
            local h = getHum()
            if h then Orig.Jump = h.JumpPower end
        else
            local h = getHum()
            if h then h.JumpPower = Orig.Jump end
        end
    end
})

MoveSection:Slider({
    Title = "Jump Value",
    Min = 1,
    Max = 500,
    Default = Values.Jump,
    Callback = function(v) Values.Jump = v end
})

-- ============================================
-- UNLOAD FUNCTION
-- ============================================
function Hub.Unload()
    Hub.Running = false
    TravelBusy = false
    cancelTween()
    clearWaterPart()
    for _, c in ipairs(Hub.Connections) do
        pcall(function() c:Disconnect() end)
    end
    Hub.Connections = {}
    for k in pairs(Flags) do Flags[k] = false end
    stopFly()
    restoreLighting()
    restoreNoclip()
    local hum = getHum()
    if hum then
        hum.WalkSpeed = Orig.Speed
        hum.JumpPower = Orig.Jump
    end
    for inst in pairs(ESP.Objects) do destroyEntry(inst) end
    if espFolder then espFolder:Destroy() end
    if waterFolder then waterFolder:Destroy() end
    Library.SelfDestruct()
    if genv.__VOIDHUB == Hub then genv.__VOIDHUB = nil end
end

-- Notify ready
Window.SendNotification("Normal", "VOID HUB v" .. BRAND.Version .. " ready", 4)
