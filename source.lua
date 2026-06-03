getgenv().AutoF = false
getgenv().AntiAFK = false

getgenv().AutoCooldown = false
getgenv().AutoMultiplier = false
getgenv().AutoWalkspeed = false
getgenv().AutoDuration = false

getgenv().AutoWood = false
getgenv().AutoSilver = false
getgenv().AutoGolden = false
getgenv().AutoDiamond = false

getgenv().Noclip = false
getgenv().ChatSpam = false
getgenv().SpamMessage = "Sonion Hub v3 on top!"
getgenv().SpamDelay = 2.0

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local LoadingScreen = Instance.new("ScreenGui")
LoadingScreen.Name = "SonionSplash"
LoadingScreen.Parent = CoreGui
LoadingScreen.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 400, 0, 340)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -170)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = LoadingScreen

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(190, 35, 35)
UIStroke.Thickness = 1.5
UIStroke.Parent = MainFrame

local Logo = Instance.new("ImageLabel")
Logo.Name = "Logo"
Logo.Size = UDim2.new(0, 140, 0, 160)
Logo.Position = UDim2.new(0.5, -70, 0, 15)
Logo.BackgroundTransparency = 1
Logo.Image = "rbxthumb://type=Asset&id=85960861060931&w=420&h=420"
Logo.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Text = "SONION HUB V3"
Title.Font = Enum.Font.Code
Title.TextSize = 22
Title.TextColor3 = Color3.fromRGB(240, 240, 240)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Position = UDim2.new(0, 0, 0, 190)
Title.BackgroundTransparency = 1
Title.Parent = MainFrame

local Status = Instance.new("TextLabel")
Status.Text = "Booting protocols..."
Status.Font = Enum.Font.SourceSansItalic
Status.TextSize = 14
Status.TextColor3 = Color3.fromRGB(150, 150, 150)
Status.Size = UDim2.new(1, 0, 0, 20)
Status.Position = UDim2.new(0, 0, 0, 220)
Status.BackgroundTransparency = 1
Status.Parent = MainFrame

local PercentText = Instance.new("TextLabel")
PercentText.Text = "0%"
PercentText.Font = Enum.Font.Code
PercentText.TextSize = 14
PercentText.TextColor3 = Color3.fromRGB(235, 115, 30)
PercentText.Size = UDim2.new(1, 0, 0, 20)
PercentText.Position = UDim2.new(0, 0, 0, 245)
PercentText.BackgroundTransparency = 1
PercentText.Parent = MainFrame

local BarBackground = Instance.new("Frame")
BarBackground.Size = UDim2.new(0, 300, 0, 6)
BarBackground.Position = UDim2.new(0.5, -150, 0, 275)
BarBackground.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
BarBackground.BorderSizePixel = 0
BarBackground.Parent = MainFrame

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(235, 115, 30)
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBackground

local function runLoadingSequence()
    local stages = {
        {time = 1.0, text = "Streaming assets from Roblox CDNs...", targetPct = 32},
        {time = 0.8, text = "Establishing secure repository links...", targetPct = 58},
        {time = 1.2, text = "Bypassing server firewalls & handshakes...", targetPct = 85},
        {time = 0.5, text = "Finalizing interface compilation...", targetPct = 100}
    }
    
    local currentPct = 0
    for _, stage in ipairs(stages) do
        Status.Text = stage.text
        
        local tweenInfo = TweenInfo.new(stage.time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local tween = TweenService:Create(BarFill, tweenInfo, {Size = UDim2.new(stage.targetPct / 100, 0, 1, 0)})
        tween:Play()
        
        local startTime = os.clock()
        local startPct = currentPct
        while os.clock() - startTime < stage.time do
            local elapsed = os.clock() - startTime
            local progress = math.min(elapsed / stage.time, 1)
            currentPct = math.floor(startPct + (stage.targetPct - startPct) * progress)
            PercentText.Text = tostring(currentPct) .. "%"
            task.wait()
        end
        currentPct = stage.targetPct
        PercentText.Text = tostring(currentPct) .. "%"
    end
    
    task.wait(0.2)
    Status.Text = "Welcome back!"
    
    local fadeInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local fadeTween = TweenService:Create(MainFrame, fadeInfo, {Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0)})
    fadeTween:Play()
    fadeTween.Completed:Wait()
    LoadingScreen:Destroy()
end

runLoadingSequence()

local repo = "https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()

local plr = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Window = Library:CreateWindow({
    Title = "Sonion Hub v3",
    Center = true,
    AutoShow = true,
    TabPadding = 1
})

local Tabs = {
    FarmShop = Window:AddTab("Farm-Shop"),
    Fun = Window:AddTab("Fun Features"),
    Settings = Window:AddTab("Settings"),
    Credits = Window:AddTab("Credits")
}

local LeftColumn = Tabs.FarmShop:AddLeftGroupbox("Main")
local UpgradesColumn = Tabs.FarmShop:AddRightGroupbox("Upgrades")
local CratesColumn = Tabs.FarmShop:AddRightGroupbox("Crates")

local FunMovement = Tabs.Fun:AddLeftGroupbox("Movement Perks")
local FunVisuals = Tabs.Fun:AddRightGroupbox("Visual & Physics")
local FunChat = Tabs.Fun:AddRightGroupbox("Chat Utilities")

local SettingsBox = Tabs.Settings:AddLeftGroupbox("Menu Settings")
local CreditsBox = Tabs.Credits:AddLeftGroupbox("Project Leads")
local ShoutoutBox = Tabs.Credits:AddLeftGroupbox("Support The Hub")

local function interactWithFrameButton(parentFrame, buttonTextKeyword)
    if not parentFrame then return end
    for _, child in ipairs(parentFrame:GetChildren()) do
        if child:IsA("GuiButton") and (not buttonTextKeyword or string.find(string.lower(child.Text), buttonTextKeyword) or string.find(string.lower(child.Name), buttonTextKeyword)) then
            for _, conn in ipairs(getconnections(child.MouseButton1Click)) do conn:Fire() end
            for _, conn in ipairs(getconnections(child.MouseButton1Down)) do conn:Fire() end
            for _, conn in ipairs(getconnections(child.Activated)) do conn:Fire() end
        end
    end
end

task.spawn(function()
    while true do
        local player = game:GetService("Players").LocalPlayer
        if player and player:FindFirstChild("PlayerGui") then
            for _, obj in ipairs(player.PlayerGui:GetDescendants()) do
                if obj:IsA("TextLabel") or obj:IsA("TextButton") then
                    local text = string.lower(obj.Text)
                    
                    if getgenv().AutoCooldown and string.find(text, "cooldown") then
                        interactWithFrameButton(obj.Parent, "buy")
                    elseif getgenv().AutoMultiplier and string.find(text, "multiplier") then
                        interactWithFrameButton(obj.Parent, "buy")
                    elseif getgenv().AutoWalkspeed and string.find(text, "walkspeed") then
                        interactWithFrameButton(obj.Parent, "buy")
                    elseif getgenv().AutoDuration and string.find(text, "duration") then
                        interactWithFrameButton(obj.Parent, "buy")
                    elseif getgenv().AutoWood and string.find(text, "wood") then
                        interactWithFrameButton(obj.Parent, nil)
                    elseif getgenv().AutoSilver and string.find(text, "silver") then
                        interactWithFrameButton(obj.Parent, nil)
                    elseif getgenv().AutoGolden and (string.find(text, "golden") or string.find(text, "gold")) then
                        interactWithFrameButton(obj.Parent, nil)
                    elseif getgenv().AutoDiamond and string.find(text, "diamond") then
                        interactWithFrameButton(obj.Parent, nil)
                    end
                end
            end
        end
        task.wait(0.7)
    end
end)

task.spawn(function()
    while true do
        if getgenv().AutoF then
            local player = game:GetService("Players").LocalPlayer
            if player and player:FindFirstChild("PlayerGui") then
                for _, obj in ipairs(player.PlayerGui:GetDescendants()) do
                    if obj:IsA("GuiButton") then
                        local isFButton = false
                        
                        if obj:IsA("TextButton") and string.lower(obj.Text) == "f" then
                            isFButton = true
                        elseif obj:FindFirstChildOfClass("TextLabel") and string.lower(obj:FindFirstChildOfClass("TextLabel").Text) == "f" then
                            isFButton = true
                        elseif string.lower(obj.Name) == "f" then
                            isFButton = true
                        end
                        
                        if isFButton then
                            for _, conn in ipairs(getconnections(obj.MouseButton1Click)) do conn:Fire() end
                            for _, conn in ipairs(getconnections(obj.MouseButton1Down)) do conn:Fire() end
                            for _, conn in ipairs(getconnections(obj.Activated)) do conn:Fire() end
                        end
                    end
                end
            end
        end
        task.wait(0.5)
    end
end)

local vu = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    if getgenv().AntiAFK then
        vu:CaptureController()
        vu:ClickButton2(Vector2.new(0,0))
    end
end)

UIS.JumpRequest:Connect(function()
    if Toggles.InfJump and Toggles.InfJump.Value then
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState("Jumping") end
    end
end)

RunService.Stepped:Connect(function()
    if getgenv().Noclip and plr.Character then
        for _, part in ipairs(plr.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

task.spawn(function()
    while true do
        if getgenv().ChatSpam then
            local legacyRemote = game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents") and game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")
            local textChatService = game:GetService("TextChatService")
            
            if legacyRemote then
                legacyRemote:FireServer(getgenv().SpamMessage, "All")
            elseif textChatService and textChatService.ChatVersion == Enum.ChatVersion.TextChatService then
                local generalChannel = textChatService:FindFirstChild("TextChannels") and textChatService.TextChannels:FindFirstChild("RBXGeneral")
                if generalChannel then
                    generalChannel:SendAsync(getgenv().SpamMessage)
                end
            end
        end
        task.wait(getgenv().SpamDelay)
    end
end)

task.spawn(function()
    while true do
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        
        if hum and Toggles.SpeedMod and Toggles.SpeedMod.Value then hum.WalkSpeed = Options.SpeedSlider.Value end
        if hum and Toggles.JumpMod and Toggles.JumpMod.Value then hum.JumpPower = Options.JumpSlider.Value end
        if hrp and Toggles.SpinBot and Toggles.SpinBot.Value then
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(Options.SpinSpeed.Value), 0)
        end
        task.wait(0.01)
    end
end)

LeftColumn:AddToggle("AutoFClicker", { Text = "Auto Click 'F' Buttons", Default = false, Callback = function(Value) getgenv().AutoF = Value end })
LeftColumn:AddToggle("AntiAFKClicker", { Text = "Enable Anti-AFK", Default = false, Callback = function(Value) getgenv().AntiAFK = Value end })

UpgradesColumn:AddToggle("AutoCooldownToggle", { Text = "Auto Upgrade Cooldown", Default = false, Callback = function(Value) getgenv().AutoCooldown = Value end })
UpgradesColumn:AddToggle("AutoMultiplierToggle", { Text = "Auto Upgrade Multiplier", Default = false, Callback = function(Value) getgenv().AutoMultiplier = Value end })
UpgradesColumn:AddToggle("AutoWalkspeedToggle", { Text = "Auto Upgrade Walkspeed", Default = false, Callback = function(Value) getgenv().AutoWalkspeed = Value end })
UpgradesColumn:AddToggle("AutoDurationToggle", { Text = "Auto Upgrade Duration", Default = false, Callback = function(Value) getgenv().AutoDuration = Value end })

CratesColumn:AddToggle("AutoWoodToggle", { Text = "Auto Open Wood Crates", Default = false, Callback = function(Value) getgenv().AutoWood = Value end })
CratesColumn:AddToggle("AutoSilverToggle", { Text = "Auto Open Silver Crates", Default = false, Callback = function(Value) getgenv().AutoSilver = Value end })
CratesColumn:AddToggle("AutoGoldenToggle", { Text = "Auto Open Golden Crates", Default = false, Callback = function(Value) getgenv().AutoGolden = Value end })
CratesColumn:AddToggle("AutoDiamondToggle", { Text = "Auto Open Diamond Crates", Default = false, Callback = function(Value) getgenv().AutoDiamond = Value end })

FunMovement:AddToggle("SpeedMod", { Text = "Enable Speed Hack", Default = false })
FunMovement:AddSlider("SpeedSlider", { Text = "WalkSpeed Value", Default = 16, Min = 16, Max = 250, Rounding = 0 })
FunMovement:AddDivider()
FunMovement:AddToggle("JumpMod", { Text = "Enable Jump Mod", Default = false })
FunMovement:AddSlider("JumpSlider", { Text = "JumpPower Value", Default = 50, Min = 50, Max = 500, Rounding = 0 })
FunMovement:AddDivider()
FunMovement:AddToggle("InfJump", { Text = "Infinite Jump Air-Walk", Default = false })
FunMovement:AddToggle("NoclipMod", { Text = "Noclip (Phase Through Walls)", Default = false, Callback = function(Value) getgenv().Noclip = Value end })

FunVisuals:AddToggle("SpinBot", { Text = "Enable Spin-Bot", Default = false })
FunVisuals:AddSlider("SpinSpeed", { Text = "Spin Rotation Speed", Default = 15, Min = 5, Max = 100, Rounding = 0 })
FunVisuals:AddDivider()
FunVisuals:AddSlider("FOVSlider", { Text = "Field of View (FOV)", Default = 70, Min = 30, Max = 120, Rounding = 0, Callback = function(Value) workspace.CurrentCamera.FieldOfView = Value end })

FunChat:AddToggle("EnableChatSpam", { Text = "Enable Chat Spammer", Default = false, Callback = function(Value) getgenv().ChatSpam = Value end })
FunChat:AddInput("SpamTextInput", { Text = "Spam Message Content", Default = "Sonion Hub v3 on top!", Placeholder = "Enter text to spam...", Callback = function(Value) getgenv().SpamMessage = Value end })
FunChat:AddSlider("SpamDelaySlider", { Text = "Spam Interval (Seconds)", Default = 2, Min = 0.5, Max = 10, Rounding = 1, Callback = function(Value) getgenv().SpamDelay = Value end })

SettingsBox:AddButton("Unload Script", function() Library:Unload() end)
SettingsBox:AddLabel("Menu toggle keybind"):AddKeyPicker("MenuBind", { Default = "RightShift", NoUI = true, Text = "Menu bind" })
Library.ToggleKeybind = Options.MenuBind

CreditsBox:AddLabel("Discord: huhpluh")
CreditsBox:AddLabel("ScriptBlox: dvrxn32")

ShoutoutBox:AddLabel("IF U ARE LIKING THIS SCRIPT")
ShoutoutBox:AddLabel("CONSIDER LIKING IT ON SCRIPT BLOX!")

Library.AccentColor = Color3.fromRGB(235, 115, 30)
Library.OutlineColor = Color3.fromRGB(190, 35, 35)
Library.MainColor = Color3.fromRGB(22, 22, 22)
Library.BackgroundColor = Color3.fromRGB(14, 14, 14)
Library.FontColor = Color3.fromRGB(245, 245, 245)

Library:UpdateColors()
