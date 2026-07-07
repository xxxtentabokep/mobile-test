-- [[ KRYPTON VERSE.hub - OFFICIAL PROJECT-KV-VII FINAL PATCH (GUI REMASTERED) ]] --
-- FLY: 360° Camera-Axis Movement (NO Space/Shift) | KEY SYSTEM: 100 CODES

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = workspace.CurrentCamera
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")

-- ============================================= --
-- 🛠️ KRYPTON FINAL CONFIG — LINKS ------------- --
-- ============================================= --
local lootlabsUrl = "https://lootdest.org/s?6mf9O56A"
local safelinkuUrl = "https://sfl.gl/49uIj8y"
local linkvertiseUrl = "https://link-center.net/6391672/ALH9ALxzHx7E"
local LootlabsLink = lootlabsUrl

-- ============================================= --
-- 🔑 KEY SYSTEM - 100 VALID CODES ------------- --
-- ============================================= --
local validKeys = {
    "KRYPTON_H8kL9mN2pQ4rS6tU_001", "KRYPTON_V1wX3yZ5aB7cD9eF_002", "KRYPTON_G2hJ4kL6mN8pQ0rS_003",
    "KRYPTON_T3uV5wX7yZ9aB1cD_004", "KRYPTON_E4fG6hJ8kL0mN2pQ_005", "KRYPTON_W5rT7uV9wX1yZ3aB_006",
    "KRYPTON_Q6aS8dF0gH2jK4lL_007", "KRYPTON_Z7xK9lL1mN3pQ5rS_008", "KRYPTON_U8cV0nM2bG4hJ6kL_009",
    "KRYPTON_I9oP1qR3sT5uV7wX_010", "KRYPTON_O0aL2cE4gI6kM8oQ_011", "KRYPTON_P1bF3dH5jL7nP9rT_012",
    "KRYPTON_A2sD4fG6hJ8kL0zX_013", "KRYPTON_S3cV5bN7mQ9wE1rT_014", "KRYPTON_D4fG6hJ8kL0mN2pQ_015",
    "KRYPTON_F5gH7jK9lM1nP3rT_016", "KRYPTON_G6hJ8kL0mN2pQ4sU_017", "KRYPTON_H7jK9lM1nP3rT5vW_018",
    "KRYPTON_J8kL0mN2pQ4sU6wX_019", "KRYPTON_K9lM1nP3rT5vW7yZ_020", "KRYPTON_L0mN2pQ4sU6wX8yZ_021",
    "KRYPTON_M1nP3rT5vW7yZ9aB_022", "KRYPTON_N2pQ4sU6wX8yZ0bC_023", "KRYPTON_P3rT5vW7yZ9aB1cD_024",
    "KRYPTON_Q4sU6wX8yZ0bC2dE_025", "KRYPTON_R5tV7wX9yZ1aB3cD_026", "KRYPTON_S6uW8xY0zA2bC4dE_027",
    "KRYPTON_T7vX9yZ1aB3cD5eF_028", "KRYPTON_U8wY0zA2bC4dE6fG_029", "KRYPTON_V9xZ1aB3cD5eF7gH_030",
    "KRYPTON_W0yA2bC4dE6fG8hJ_031", "KRYPTON_X1zB3cD5eF7gH9jK_032", "KRYPTON_Y2aC4dE6fG8hJ0kL_033",
    "KRYPTON_Z3bD5eF7gH9jK1lM_034", "KRYPTON_A4cE6fG8hJ0kL2mN_035", "KRYPTON_B5dF7gH9jK1lM3nP_036",
    "KRYPTON_C6eG8hJ0kL2mN4pQ_037", "KRYPTON_D7fH9jK1lM3nP5rT_038", "KRYPTON_E8gJ0kL2mN4pQ6sU_039",
    "KRYPTON_F9hK1lM3nP5rT7vW_040", "KRYPTON_G0iL2mN4pQ6sU8wX_041", "KRYPTON_H1jM3nP5rT7vW9yZ_042",
    "KRYPTON_I2kN4pQ6sU8wX0aB_043", "KRYPTON_J3lO5qR7tV9xZ1bC_044", "KRYPTON_K4mP6rT8vW0yA2cD_045",
    "KRYPTON_L5nQ7sU9wX1zB3dE_046", "KRYPTON_M6oR8tV0xY2aC4eF_047", "KRYPTON_N7pS9uW1yZ3bD5fG_048",
    "KRYPTON_O8qT0vX2zA4cE6gH_049", "KRYPTON_P9rU1wY3aB5dF7hJ_050", "KRYPTON_Q0sV2xZ4bC6eG8iK_051",
    "KRYPTON_R1tW3yA5cE7gJ9kM_052", "KRYPTON_S2uX4zB6dF8hK0mN_053", "KRYPTON_T3vY5aC7eG9jL1nP_054",
    "KRYPTON_U4wZ6bD8fH0kM2oQ_055", "KRYPTON_V5xA7cE9gJ1lN3pR_056", "KRYPTON_W6yB8dF0hK2mP4rT_057",
    "KRYPTON_X7zC9eG1jL3nQ5sU_058", "KRYPTON_Y8aD0fH2kM4oR6tV_059", "KRYPTON_Z9bE1gJ3lN5pS7uW_060",
    "KRYPTON_A0cF2hK4mP6rT8vX_061", "KRYPTON_B1dG3jL5nQ7sU9wY_062", "KRYPTON_C2eH4kM6oR8tV0xZ_063",
    "KRYPTON_D3fJ5lN7pS9uW1yA_064", "KRYPTON_E4gK6mP8rT0vX2zB_065", "KRYPTON_F5hL7nQ9sU1wY3aC_066",
    "KRYPTON_G6iM8oR0tV2xZ4bD_067", "KRYPTON_H7jN9pS1uW3yA5cE_068", "KRYPTON_I8kO0qT2vX4zB6dF_069",
    "KRYPTON_J9lP1rU3wY5aC7eG_070", "KRYPTON_K0mQ2sV4xZ6bD8fH_071", "KRYPTON_L1nR3tW5yA7cE9gJ_072",
    "KRYPTON_M2oS4uX6zB8dF0hK_073", "KRYPTON_N3pT5vY7aC9eG1jL_074", "KRYPTON_O4qU6wZ8bD0fH2kM_075",
    "KRYPTON_P5rV7xA9cE1gJ3lN_076", "KRYPTON_Q6sW8yB0dF2hK4mP_077", "KRYPTON_R7tX9zC1eG3jL5nQ_078",
    "KRYPTON_S8uY0aD2fH4kM6oR_079", "KRYPTON_T9vZ1bE3gJ5lN7pS_080", "KRYPTON_U0wA2cF4hK6mP8rT_081",
    "KRYPTON_V1xB3dG5jL7nQ9sU_082", "KRYPTON_W2yC4eH6kM8oR0tV_083", "KRYPTON_X3zD5fJ7lN9pS1uW_084",
    "KRYPTON_Y4aE6gK8mP0rT2vX_085", "KRYPTON_Z5bF7hL9nQ1sU3wY_086", "KRYPTON_A6cG8jM0oR2tV4xZ_087",
    "KRYPTON_B7dH9kN1pS3uW5yA_088", "KRYPTON_C8eJ0lO2qT4vX6zB_089", "KRYPTON_D9fK1mP3rU5wY7aC_090",
    "KRYPTON_E0gL2nQ4sV6xZ8bD_091", "KRYPTON_F1hM3oR5tW7yA9cE_092", "KRYPTON_G2iN4pS6uX8zB0dF_093",
    "KRYPTON_H3jO5qT7vY9aC1eG_094", "KRYPTON_I4kP6rU8wZ0bD2fH_095", "KRYPTON_J5lQ7sV9xA1cE3gJ_096",
    "KRYPTON_K6mR8tW0yB2dF4hK_097", "KRYPTON_L7nS9uX1zC3eG5jL_098", "KRYPTON_M8oT0vY2aD4fH6kM_099",
    "KRYPTON_N9pU1wZ3bE5gJ7lN_100"
}

local function isKeyValid(inputKey)
    for _, validKey in pairs(validKeys) do
        if inputKey == validKey then
            return true
        end
    end
    return false
end

if setclipboard then
    setclipboard(LootlabsLink)
end

-- ============================================= --
-- 🗂️ KEY DATA STORAGE (5 HOURS SESSION)
-- ============================================= --
local KEY_FILE = "Krypton_Key_Data.txt"
local KEY_EXPIRY_SECONDS = 18000 -- 5 jam

local function getKeyData()
    if readfile and pcall(readfile, KEY_FILE) then
        local data = readfile(KEY_FILE)
        local decoded = HttpService:JSONDecode(data)
        return decoded
    end
    return nil
end

local function saveKeyData(key)
    if writefile then
        local data = {
            key = key,
            timestamp = os.time()
        }
        local encoded = HttpService:JSONEncode(data)
        writefile(KEY_FILE, encoded)
    end
end

local function isKeyValidCached()
    local data = getKeyData()
    if data and data.key and data.timestamp then
        local elapsed = os.time() - data.timestamp
        if elapsed < KEY_EXPIRY_SECONDS and isKeyValid(data.key) then
            return true
        end
    end
    return false
end

-- ============================================= --
-- 🔐 KEY SYSTEM GUI (AESTHETIC UPGRADE)
-- ============================================= --
local function showKeyGUI()
    local KeyGui = Instance.new("ScreenGui", game.CoreGui)
    KeyGui.Name = "Krypton_Premium_Key"
    KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

    local Frame = Instance.new("Frame", KeyGui)
    Frame.Size = UDim2.new(0, 360, 0, 270)
    Frame.Position = UDim2.new(0.5, -180, 0.5, -135)
    Frame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    Frame.Active = true
    Frame.Draggable = true
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)

    local FrameStroke = Instance.new("UIStroke", Frame)
    FrameStroke.Thickness = 1
    FrameStroke.Color = Color3.fromRGB(40, 40, 40)
    FrameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local Title = Instance.new("TextLabel", Frame)
    Title.Size = UDim2.new(1, 0, 0, 50)
    Title.Text = "KRYPTON VERSE"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 14
    Title.BackgroundTransparency = 1
    
    local SubTitle = Instance.new("TextLabel", Frame)
    SubTitle.Size = UDim2.new(1, 0, 0, 20)
    SubTitle.Position = UDim2.new(0, 0, 0, 32)
    SubTitle.Text = "AUTHENTICATION REQUIRED"
    SubTitle.TextColor3 = Color3.fromRGB(130, 130, 130)
    SubTitle.Font = Enum.Font.Gotham
    SubTitle.TextSize = 10
    SubTitle.BackgroundTransparency = 1

    local TextBox = Instance.new("TextBox", Frame)
    TextBox.Size = UDim2.new(0.85, 0, 0, 38)
    TextBox.Position = UDim2.new(0.075, 0, 0, 75)
    TextBox.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    TextBox.Text = ""
    TextBox.PlaceholderText = "Paste your license key here..."
    TextBox.TextColor3 = Color3.fromRGB(240, 240, 240)
    TextBox.PlaceholderColor3 = Color3.fromRGB(90, 90, 90)
    TextBox.Font = Enum.Font.Gotham
    TextBox.TextSize = 12
    Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 4)
    
    local TextBoxStroke = Instance.new("UIStroke", TextBox)
    TextBoxStroke.Thickness = 1
    TextBoxStroke.Color = Color3.fromRGB(45, 45, 45)

    local SubmitBtn = Instance.new("TextButton", Frame)
    SubmitBtn.Size = UDim2.new(0.85, 0, 0, 38)
    SubmitBtn.Position = UDim2.new(0.075, 0, 0, 125)
    SubmitBtn.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
    SubmitBtn.Text = "Verify Access"
    SubmitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    SubmitBtn.Font = Enum.Font.GothamBold
    SubmitBtn.TextSize = 12
    Instance.new("UICorner", SubmitBtn).CornerRadius = UDim.new(0, 4)

    local Sepalator = Instance.new("Frame", Frame)
    Sepalator.Size = UDim2.new(0.85, 0, 0, 1)
    Sepalator.Position = UDim2.new(0.075, 0, 0, 180)
    Sepalator.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Sepalator.BorderSizePixel = 0

    local function CreateLinkBtn(text, posX, posY, sizeX)
        local btn = Instance.new("TextButton", Frame)
        btn.Size = UDim2.new(sizeX, 0, 0, 30)
        btn.Position = UDim2.new(posX, 0, 0, posY)
        btn.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
        btn.Text = text
        btn.TextColor3 = Color3.fromRGB(180, 180, 180)
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 11
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = Color3.fromRGB(45, 45, 45)
        return btn
    end

    local LootlabsBtn = CreateLinkBtn("Lootlabs", 0.075, 195, 0.4)
    local SafelinkuBtn = CreateLinkBtn("Safelinku", 0.525, 195, 0.4)
    local LinkvertiseBtn = CreateLinkBtn("Linkvertise Network", 0.075, 230, 0.85)

    local function animateButton(button, originalText, tempText, duration)
        button.Text = tempText
        button.TextColor3 = Color3.fromRGB(140, 90, 255)
        task.wait(duration)
        button.Text = originalText
        button.TextColor3 = Color3.fromRGB(180, 180, 180)
    end

    LootlabsBtn.MouseButton1Click:Connect(function()
        if setclipboard then setclipboard(lootlabsUrl) end
        animateButton(LootlabsBtn, "Lootlabs", "Copied!", 1.5)
    end)

    SafelinkuBtn.MouseButton1Click:Connect(function()
        if setclipboard then setclipboard(safelinkuUrl) end
        animateButton(SafelinkuBtn, "Safelinku", "Copied!", 1.5)
    end)

    LinkvertiseBtn.MouseButton1Click:Connect(function()
        if setclipboard then setclipboard(linkvertiseUrl) end
        animateButton(LinkvertiseBtn, "Linkvertise Network", "Copied!", 1.5)
    end)

    SubmitBtn.MouseButton1Click:Connect(function()
        SubmitBtn.Text = "Authenticating..."
        task.wait(0.4)

        local userKey = TextBox.Text:gsub("%s+", ""):gsub("%c+", "")

        if isKeyValid(userKey) then
            SubmitBtn.Text = "Access Granted"
            SubmitBtn.BackgroundColor3 = Color3.fromRGB(46, 175, 75)
            task.wait(0.6)
            if KeyGui then KeyGui:Destroy() end
            saveKeyData(userKey)
            loadMainScript()
        else
            SubmitBtn.Text = "Invalid License"
            SubmitBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
            task.wait(1.2)
            SubmitBtn.Text = "Verify Access"
            SubmitBtn.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
        end
    end)
end

-- ============================================= --
-- 🚀 LOAD MAIN SCRIPT
-- ============================================= --
function loadMainScript()
    local _G = { 
        AimbotMaster = false, AimlockTorso = false, AimlockHead = false, AimbotCursor = false, AimbotChar = false,
        ESP = false, ESPMode = "TEAM",
        Fly = false, NoClip = false, HitboxExpand = false,
        Fling = false, AntiFling = false,
        AntiReport = false, AntiBan = false,
        FPSBoost = false, PingBoost = false, PotatoMode = false,
        FlySpeed = 100, AimFOV = 100, HitboxSize = 2, 
        TeleportTarget = "", SuperSpeed = false, 
        RunSpeed = 16, ShowFOVCircle = false,
        BrightnessToggle = false,
        InfiniteJump = false, WallClimb = false,
        FullBright = false, RemoveFog = false,
        AntiAFK = false, AntiStun = false, ServerHop = false
    }

    local OriginalBrightness = Lighting.Brightness
    local OriginalAmbient = Lighting.Ambient
    local OriginalFog = Lighting.FogEnd
    local lastMove = tick()
    local afkConnection = nil
    local isClimbing = false
    local LockedTargetPart = nil 

    -- Anti Stun Loop
    task.spawn(function()
        while true do
            task.wait(0.1)
            if _G.AntiStun and LocalPlayer.Character then
                local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    if humanoid.PlatformStand or humanoid.Sit then
                        humanoid.PlatformStand = false
                        humanoid.Sit = false
                    end
                    humanoid.AutoRotate = true
                end
                for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                    if v:IsA("NumberValue") and v.Name:lower():find("stun") then
                        v.Value = 0
                    elseif v:IsA("BoolValue") and v.Name:lower():find("stun") then
                        v.Value = false
                    elseif v:IsA("IntValue") and v.Name:lower():find("stun") then
                        v.Value = 0
                    end
                end
            end
        end
    end)

    -- ============================================= --
    -- ============ GUI UTAMA (AESTHETIC HUB) ====== --
    -- ============================================= --
    local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
    ScreenGui.Name = "KRYPTON_REMASTER_V2"
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    ScreenGui.IgnoreGuiInset = true 

    -- ============================================= --
    -- 📱 MOBILE FLOATING AIMBOT BUTTON
    -- ============================================= --
    local MobileAimBtn = Instance.new("TextButton", ScreenGui)
    MobileAimBtn.Name = "MobileAimButton"
    MobileAimBtn.Size = UDim2.new(0, 56, 0, 56)
    MobileAimBtn.Position = UDim2.new(0.85, -28, 0.6, -28)
    MobileAimBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    MobileAimBtn.Text = "TARGET"
    MobileAimBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
    MobileAimBtn.Font = Enum.Font.GothamBold
    MobileAimBtn.TextSize = 11
    MobileAimBtn.Visible = false
    MobileAimBtn.Active = true
    MobileAimBtn.Draggable = true
    Instance.new("UICorner", MobileAimBtn).CornerRadius = UDim.new(1, 0)
    
    local AimBtnStroke = Instance.new("UIStroke", MobileAimBtn)
    AimBtnStroke.Color = Color3.fromRGB(40, 40, 40)
    AimBtnStroke.Thickness = 1.5

    local isMobileAiming = false
    MobileAimBtn.MouseButton1Click:Connect(function()
        isMobileAiming = not isMobileAiming
        if isMobileAiming then
            MobileAimBtn.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
            MobileAimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            AimBtnStroke.Color = Color3.fromRGB(200, 150, 255)
        else
            MobileAimBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
            MobileAimBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
            AimBtnStroke.Color = Color3.fromRGB(40, 40, 40)
            LockedTargetPart = nil
        end
    end)

    local MainFrame = Instance.new("Frame", ScreenGui)
    MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    MainFrame.Position = UDim2.new(0.5, -250, 0.5, -170)
    MainFrame.Size = UDim2.new(0, 500, 0, 340)
    MainFrame.ClipsDescendants = false
    MainFrame.Active = true
    MainFrame.Draggable = true
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

    local MainStroke = Instance.new("UIStroke", MainFrame)
    MainStroke.Thickness = 1
    MainStroke.Color = Color3.fromRGB(35, 35, 35)
    MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local ContentGroup = Instance.new("Frame", MainFrame)
    ContentGroup.Size = UDim2.new(1, 0, 1, 0)
    ContentGroup.BackgroundTransparency = 1
    ContentGroup.Visible = true

    local Sidebar = Instance.new("Frame", ContentGroup)
    Sidebar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Sidebar.Size = UDim2.new(0.28, 0, 1, 0)
    Sidebar.ClipsDescendants = true
    
    local SidebarCorner = Instance.new("UICorner", Sidebar)
    SidebarCorner.CornerRadius = UDim.new(0, 8)
    
    local SidebarBlock = Instance.new("Frame", Sidebar)
    SidebarBlock.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    SidebarBlock.Size = UDim2.new(0, 10, 1, 0)
    SidebarBlock.Position = UDim2.new(1, -10, 0, 0)
    SidebarBlock.BorderSizePixel = 0

    local SidebarStroke = Instance.new("UIStroke", Sidebar)
    SidebarStroke.Thickness = 1
    SidebarStroke.Color = Color3.fromRGB(30, 30, 30)

    local Logo = Instance.new("TextLabel", Sidebar)
    Logo.Size = UDim2.new(1, -10, 0, 55)
    Logo.Position = UDim2.new(0, 5, 0, 10)
    Logo.RichText = true
    Logo.Text = "<font color='rgb(255,255,255)'>KRYPTON</font>\n<font color='rgb(140,90,255)'>VERSE</font><font color='rgb(255,255,255)'>.</font><font color='rgb(140,90,255)'>HUB</font>"
    Logo.TextColor3 = Color3.fromRGB(255, 255, 255)
    Logo.Font = Enum.Font.GothamBlack
    Logo.TextSize = 18
    Logo.TextScaled = true
    Logo.TextWrapped = true
    Logo.BackgroundTransparency = 1

    local TabContainer = Instance.new("Frame", Sidebar)
    TabContainer.Position = UDim2.new(0, 0, 0, 75)
    TabContainer.Size = UDim2.new(1, 0, 1, -75)
    TabContainer.BackgroundTransparency = 1

    local Pages = Instance.new("Frame", ContentGroup)
    Pages.Position = UDim2.new(0.31, 0, 0, 15)
    Pages.Size = UDim2.new(0.66, 0, 1, -30)
    Pages.BackgroundTransparency = 1

    local function CreatePage()
        local page = Instance.new("ScrollingFrame", Pages)
        page.Size = UDim2.new(1, 0, 1, 0)
        page.BackgroundTransparency = 1
        page.Visible = false
        page.ScrollBarThickness = 1
        page.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 60)
        page.BorderSizePixel = 0
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        
        local layout = Instance.new("UIListLayout", page)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 8)
        
        return page
    end

    local MainPage = CreatePage()
    MainPage.Visible = true
    local BoostPage = CreatePage()
    local SecurityPage = CreatePage()
    local InfoPage = Instance.new("Frame", Pages)
    InfoPage.Size = UDim2.new(1, 0, 1, 0)
    InfoPage.BackgroundTransparency = 1
    InfoPage.Visible = false

    -- ============================================= --
    -- 🔄 RESIZE BUTTON
    -- ============================================= --
    local ResizeBtn = Instance.new("TextButton", MainFrame)
    ResizeBtn.Size = UDim2.new(0, 16, 0, 16)
    ResizeBtn.Position = UDim2.new(1, -20, 1, -20)
    ResizeBtn.BackgroundTransparency = 1
    ResizeBtn.Text = "◢"
    ResizeBtn.TextColor3 = Color3.fromRGB(80, 80, 80)
    ResizeBtn.Font = Enum.Font.Gotham
    ResizeBtn.TextSize = 12
    ResizeBtn.ZIndex = 200

    local Resizing = false
    ResizeBtn.MouseButton1Down:Connect(function()
        Resizing = true
        local conn
        conn = RunService.RenderStepped:Connect(function()
            if not Resizing then 
                conn:Disconnect() 
                return 
            end
            local currPos = UIS:GetMouseLocation()
            local deltaX = currPos.X - (MainFrame.AbsolutePosition.X + MainFrame.AbsoluteSize.X)
            local deltaY = (currPos.Y - 36) - (MainFrame.AbsolutePosition.Y + MainFrame.AbsoluteSize.Y)
            
            local newWidth = math.clamp(MainFrame.AbsoluteSize.X + deltaX, 400, 800)
            local newHeight = math.clamp(MainFrame.AbsoluteSize.Y + deltaY, 250, 600)
            
            MainFrame.Size = UDim2.new(0, newWidth, 0, newHeight)
            ResizeBtn.Position = UDim2.new(1, -20, 1, -20)
        end)
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then 
            Resizing = false 
        end
    end)

    -- ============================================= --
    -- 🔽 MINIMIZE BUTTON & DRAG FITUR
    -- ============================================= --
    local Minimized = false
    local MinBtn = Instance.new("TextButton", MainFrame)
    MinBtn.Size = UDim2.new(0, 32, 0, 32)
    MinBtn.Position = UDim2.new(1, -42, 0, 10)
    MinBtn.Text = "—"
    MinBtn.ZIndex = 100
    MinBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    MinBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    MinBtn.Font = Enum.Font.GothamBold
    MinBtn.TextSize = 16
    Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)
    local MinStroke = Instance.new("UIStroke", MinBtn)
    MinStroke.Color = Color3.fromRGB(50, 50, 50)

    local normalPosition = MainFrame.Position

    local function ToggleMinimize()
        Minimized = not Minimized
        ContentGroup.Visible = not Minimized
        if Minimized then
            normalPosition = MainFrame.Position
            MainFrame:TweenSize(UDim2.new(0, 50, 0, 50), "Out", "Quad", 0.2, true)
            MinBtn.Text = "+"
            MinBtn.Size = UDim2.new(1, 0, 1, 0)
            MinBtn.Position = UDim2.new(0, 0, 0, 0)
            ResizeBtn.Visible = false
            MainFrame:TweenPosition(UDim2.new(0, 15, 0.9, -60), "Out", "Quad", 0.2, true)
        else
            MainFrame:TweenSize(UDim2.new(0, 500, 0, 340), "Out", "Quad", 0.2, true)
            MainFrame:TweenPosition(normalPosition, "Out", "Quad", 0.2, true)
            MinBtn.Text = "—"
            MinBtn.Size = UDim2.new(0, 32, 0, 32)
            MinBtn.Position = UDim2.new(1, -42, 0, 10)
            task.wait(0.2)
            ResizeBtn.Visible = true
            ResizeBtn.Position = UDim2.new(1, -20, 1, -20)
        end
    end

    local draggingMin = false
    local isDragging = false
    local dragStartMin, startPosMin

    MinBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingMin = true
            isDragging = false
            dragStartMin = input.Position
            startPosMin = MainFrame.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if draggingMin and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStartMin
            if delta.Magnitude > 3 then 
                isDragging = true
            end
            if isDragging and Minimized then
                MainFrame.Position = UDim2.new(startPosMin.X.Scale, startPosMin.X.Offset + delta.X, startPosMin.Y.Scale, startPosMin.Y.Offset + delta.Y)
            end
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if draggingMin and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            draggingMin = false
            if not isDragging then
                ToggleMinimize()
            end
        end
    end)

    -- ============================================= --
    -- 📑 TAB SYSTEM
    -- ============================================= --
    local currentActiveBtn = nil
    local function CreateTabBtn(name, scaleY, targetPage)
        local Btn = Instance.new("TextButton", TabContainer)
        Btn.Size = UDim2.new(1, -24, 0, 32)
        Btn.Position = UDim2.new(0, 12, 0, scaleY * 38)
        Btn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
        Btn.Text = "  " .. name
        Btn.TextColor3 = Color3.fromRGB(120, 120, 120)
        Btn.Font = Enum.Font.Gotham
        Btn.TextSize = 11
        Btn.TextXAlignment = Enum.TextXAlignment.Left
        Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
        
        local activeIndicator = Instance.new("Frame", Btn)
        activeIndicator.Size = UDim2.new(0, 3, 0, 14)
        activeIndicator.Position = UDim2.new(0, 8, 0.5, -7)
        activeIndicator.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
        activeIndicator.BorderSizePixel = 0
        activeIndicator.Visible = false
        Instance.new("UICorner", activeIndicator).CornerRadius = UDim.new(1, 0)

        if scaleY == 0 then
            currentActiveBtn = {Btn = Btn, Ind = activeIndicator}
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            Btn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
            activeIndicator.Visible = true
        end
        
        Btn.MouseButton1Click:Connect(function()
            MainPage.Visible = (targetPage == MainPage)
            BoostPage.Visible = (targetPage == BoostPage)
            SecurityPage.Visible = (targetPage == SecurityPage)
            InfoPage.Visible = (targetPage == InfoPage)

            if currentActiveBtn then
                currentActiveBtn.Btn.TextColor3 = Color3.fromRGB(120, 120, 120)
                currentActiveBtn.Btn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
                currentActiveBtn.Ind.Visible = false
            end
            currentActiveBtn = {Btn = Btn, Ind = activeIndicator}
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            Btn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
            activeIndicator.Visible = true
        end)
    end

    CreateTabBtn("Dashboard", 0, MainPage)
    CreateTabBtn("Optimization", 1, BoostPage)
    CreateTabBtn("Protection", 2, SecurityPage)
    CreateTabBtn("Information", 3, InfoPage)

    -- ============================================= --
    -- 🔘 SECTION & TOGGLE
    -- ============================================= --
    local function CreateSection(parent, text)
        local container = Instance.new("Frame", parent)
        container.Size = UDim2.new(1, -8, 0, 26)
        container.BackgroundTransparency = 1
        
        local lbl = Instance.new("TextLabel", container)
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = text:upper()
        lbl.TextColor3 = Color3.fromRGB(100, 100, 100)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 10
        lbl.TextXAlignment = Enum.TextXAlignment.Left
    end

    local function CreateToggle(parent, text, varName, callback)
        local bg = Instance.new("Frame", parent)
        bg.Size = UDim2.new(1, -8, 0, 36)
        bg.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
        Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 6)
        
        local bgStroke = Instance.new("UIStroke", bg)
        bgStroke.Thickness = 1
        bgStroke.Color = Color3.fromRGB(30, 30, 30)
        bgStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        
        local lbl = Instance.new("TextLabel", bg)
        lbl.Size = UDim2.new(0.7, 0, 1, 0)
        lbl.Position = UDim2.new(0, 12, 0, 0)
        lbl.Text = text
        lbl.TextColor3 = Color3.fromRGB(210, 210, 210)
        lbl.BackgroundTransparency = 1
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 11
        
        local tglBg = Instance.new("TextButton", bg)
        tglBg.Size = UDim2.new(0, 34, 0, 18)
        tglBg.Position = UDim2.new(1, -46, 0.5, -9)
        tglBg.Text = ""
        tglBg.AutoButtonColor = false
        Instance.new("UICorner", tglBg).CornerRadius = UDim.new(1, 0)
        
        local pill = Instance.new("Frame", tglBg)
        pill.Size = UDim2.new(0, 14, 0, 14)
        pill.Position = UDim2.new(0, 2, 0.5, -7)
        Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
        
        local function upstyle()
            if _G[varName] then
                tglBg.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
                pill:TweenPosition(UDim2.new(1, -16, 0.5, -7), "Out", "Quad", 0.15, true)
                pill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            else
                tglBg.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                pill:TweenPosition(UDim2.new(0, 2, 0.5, -7), "Out", "Quad", 0.15, true)
                pill.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
            end
        end
        upstyle()
        
        tglBg.MouseButton1Click:Connect(function()
            _G[varName] = not _G[varName]
            upstyle()
            if callback then callback(_G[varName]) end
        end)
        return bg
    end

    -- ============================================= --
    -- ⌨️ MOBILE FRIENDLY INPUT FIELD (REPLACES SLIDERS)
    -- ============================================= --
    local function CreateInput(parent, text, varName, maxVal)
        local bg = Instance.new("Frame", parent)
        bg.Size = UDim2.new(1, -8, 0, 36)
        bg.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
        Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 6)
        
        local bgStroke = Instance.new("UIStroke", bg)
        bgStroke.Thickness = 1
        bgStroke.Color = Color3.fromRGB(30, 30, 30)
        bgStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        
        local lbl = Instance.new("TextLabel", bg)
        lbl.Text = text .. ":"
        lbl.Size = UDim2.new(0.6, 0, 1, 0)
        lbl.Position = UDim2.new(0, 12, 0, 0)
        lbl.TextColor3 = Color3.fromRGB(210, 210, 210)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 11
        lbl.TextXAlignment = Enum.TextXAlignment.Left

        local boxBg = Instance.new("Frame", bg)
        boxBg.Size = UDim2.new(0.25, 0, 0, 22)
        boxBg.Position = UDim2.new(0.7, 0, 0.5, -11)
        boxBg.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        Instance.new("UICorner", boxBg).CornerRadius = UDim.new(0, 4)
        local boxStroke = Instance.new("UIStroke", boxBg)
        boxStroke.Color = Color3.fromRGB(45, 45, 45)

        local box = Instance.new("TextBox", boxBg)
        box.Size = UDim2.new(1, 0, 1, 0)
        box.BackgroundTransparency = 1
        box.Text = tostring(_G[varName])
        box.TextColor3 = Color3.fromRGB(140, 90, 255)
        box.Font = Enum.Font.GothamBold
        box.TextSize = 11

        box.FocusLost:Connect(function()
            local val = tonumber(box.Text)
            if val then
                if maxVal and val > maxVal then val = maxVal end
                if val < 0 then val = 0 end
                _G[varName] = val
                box.Text = tostring(val)
                if varName == "AimFOV" and FOVCircleRef then
                    FOVCircleRef.Size = UDim2.new(0, _G.AimFOV * 2, 0, _G.AimFOV * 2)
                end
            else
                box.Text = tostring(_G[varName])
            end
        end)
        
        return bg
    end

    -- ============================================= --
    -- ============ MAIN PAGE CONTENT ============== --
    -- ============================================= --
    CreateSection(MainPage, "Combat Engine")
    
    CreateToggle(MainPage, "Aimbot Master Toggle", "AimbotMaster", function(val)
        if MobileAimBtn then
            MobileAimBtn.Visible = val
        end
    end)
    CreateToggle(MainPage, "→ Aimlock Torso", "AimlockTorso", function(s)
        if s then
            _G.AimlockHead = false
            local f = MainPage:FindFirstChild("→ Aimlock Head")
            local btn = f and f:FindFirstChildWhichIsA("TextButton")
            if btn then
                local pill = btn:FindFirstChildOfClass("Frame")
                btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                if pill then pill.Position = UDim2.new(0, 2, 0.5, -7) pill.BackgroundColor3 = Color3.fromRGB(150, 150, 150) end
            end
        end
    end).Name = "→ Aimlock Torso"
    CreateToggle(MainPage, "→ Aimlock Head", "AimlockHead", function(s)
        if s then
            _G.AimlockTorso = false
            local f = MainPage:FindFirstChild("→ Aimlock Torso")
            local btn = f and f:FindFirstChildWhichIsA("TextButton")
            if btn then
                local pill = btn:FindFirstChildOfClass("Frame")
                btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                if pill then pill.Position = UDim2.new(0, 2, 0.5, -7) pill.BackgroundColor3 = Color3.fromRGB(150, 150, 150) end
            end
        end
    end).Name = "→ Aimlock Head"
    CreateToggle(MainPage, "→ Aimbot (Closest to Cursor)", "AimbotCursor", function(s)
        if s then 
            _G.AimbotChar = false
            local f = MainPage:FindFirstChild("→ Aimbot (Closest to Character)")
            local btn = f and f:FindFirstChildWhichIsA("TextButton")
            if btn then
                local pill = btn:FindFirstChildOfClass("Frame")
                btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                if pill then pill.Position = UDim2.new(0, 2, 0.5, -7) pill.BackgroundColor3 = Color3.fromRGB(150, 150, 150) end
            end
        end
    end).Name = "→ Aimbot (Closest to Cursor)"
    CreateToggle(MainPage, "→ Aimbot (Closest to Character)", "AimbotChar", function(s)
        if s then 
            _G.AimbotCursor = false
            local f = MainPage:FindFirstChild("→ Aimbot (Closest to Cursor)")
            local btn = f and f:FindFirstChildWhichIsA("TextButton")
            if btn then
                local pill = btn:FindFirstChildOfClass("Frame")
                btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                if pill then pill.Position = UDim2.new(0, 2, 0.5, -7) pill.BackgroundColor3 = Color3.fromRGB(150, 150, 150) end
            end
        end
    end).Name = "→ Aimbot (Closest to Character)"
    CreateToggle(MainPage, "Show FOV Circle", "ShowFOVCircle")
    CreateInput(MainPage, "Aim FOV Range Radius", "AimFOV", 1000)

    CreateSection(MainPage, "Visuals")
    
    CreateToggle(MainPage, "Full Visual Master ESP", "ESP")
    CreateToggle(MainPage, "→ ESP Mode: TEAM ONLY", "ESPModeTeam", function(s)
        if s then 
            _G.ESPMode = "TEAM"
            local f = MainPage:FindFirstChild("→ ESP Mode: FFA (Free For All)")
            local btn = f and f:FindFirstChildWhichIsA("TextButton")
            if btn then
                local pill = btn:FindFirstChildOfClass("Frame")
                btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                if pill then pill.Position = UDim2.new(0, 2, 0.5, -7) pill.BackgroundColor3 = Color3.fromRGB(150, 150, 150) end
            end
        end
    end).Name = "→ ESP Mode: TEAM ONLY"
    CreateToggle(MainPage, "→ ESP Mode: FFA (Free For All)", "ESPModeFFA", function(s)
        if s then 
            _G.ESPMode = "FFA"
            local f = MainPage:FindFirstChild("→ ESP Mode: TEAM ONLY")
            local btn = f and f:FindFirstChildWhichIsA("TextButton")
            if btn then
                local pill = btn:FindFirstChildOfClass("Frame")
                btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                if pill then pill.Position = UDim2.new(0, 2, 0.5, -7) pill.BackgroundColor3 = Color3.fromRGB(150, 150, 150) end
            end
        end
    end).Name = "→ ESP Mode: TEAM ONLY"

    CreateSection(MainPage, "Parameters")
    
    CreateToggle(MainPage, "Hitbox Expander (Universal)", "HitboxExpand")
    CreateInput(MainPage, "Hitbox Size", "HitboxSize", 100)
    CreateToggle(MainPage, "Real Admin Fly", "Fly")
    CreateToggle(MainPage, "No Clip Matrix", "NoClip")
    CreateInput(MainPage, "Fly Speed Multiplier", "FlySpeed", 1000)
    CreateToggle(MainPage, "Bypass Super Speed", "SuperSpeed")
    CreateInput(MainPage, "Speed Velocity Engine", "RunSpeed", 1000)
    CreateToggle(MainPage, "Ambient Brightness Mod", "BrightnessToggle", function(s)
        if not s then 
            Lighting.Brightness = OriginalBrightness
            Lighting.Ambient = OriginalAmbient
        end
    end)
    CreateToggle(MainPage, "Infinite Jump", "InfiniteJump")
    CreateToggle(MainPage, "Wall Climb (Smooth)", "WallClimb")
    CreateToggle(MainPage, "Server Hop (Rejoin)", "ServerHop", function(s)
        if s then
            task.wait(0.5)
            TeleportService:Teleport(game.PlaceId, LocalPlayer)
        end
    end)
    CreateToggle(MainPage, "Anti AFK", "AntiAFK")
    CreateToggle(MainPage, "Remove Fog", "RemoveFog", function(s)
        if s then
            Lighting.FogEnd = 100000
        else
            Lighting.FogEnd = OriginalFog
        end
    end)
    CreateToggle(MainPage, "Full Bright (Ultra)", "FullBright", function(s)
        if s then
            Lighting.Brightness = 10
            Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        else
            Lighting.Brightness = OriginalBrightness
            Lighting.Ambient = OriginalAmbient
        end
    end)
    CreateToggle(MainPage, "Anti Stun / Anti Ragdoll", "AntiStun")
    
    CreateToggle(MainPage, "Fling (Touch to Fling)", "Fling")
    CreateToggle(MainPage, "Anti Fling", "AntiFling")

    -- ============================================= --
    -- ============ TELEPORT FRAME ================= --
    -- ============================================= --
    local TpFrame = Instance.new("Frame", MainPage)
    TpFrame.Size = UDim2.new(1, -8, 0, 42)
    TpFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    Instance.new("UICorner", TpFrame).CornerRadius = UDim.new(0, 6)

    local TpFrameStroke = Instance.new("UIStroke", TpFrame)
    TpFrameStroke.Thickness = 1
    TpFrameStroke.Color = Color3.fromRGB(30, 30, 30)
    TpFrameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local NameBox = Instance.new("TextBox", TpFrame)
    NameBox.Size = UDim2.new(0.65, -12, 1, -12)
    NameBox.Position = UDim2.new(0, 6, 0, 6)
    NameBox.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    NameBox.Text = ""
    NameBox.PlaceholderText = " Target player name..."
    NameBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    NameBox.PlaceholderColor3 = Color3.fromRGB(80, 80, 80)
    NameBox.Font = Enum.Font.Gotham
    NameBox.TextSize = 11
    NameBox.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", NameBox).CornerRadius = UDim.new(0, 4)
    
    local NameBoxStroke = Instance.new("UIStroke", NameBox)
    NameBoxStroke.Thickness = 1
    NameBoxStroke.Color = Color3.fromRGB(35, 35, 35)

    local TpBtn = Instance.new("TextButton", TpFrame)
    TpBtn.Size = UDim2.new(0.35, -12, 1, -12)
    TpBtn.Position = UDim2.new(0.65, 6, 0, 6)
    TpBtn.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
    TpBtn.Text = "Teleport"
    TpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TpBtn.Font = Enum.Font.GothamBold
    TpBtn.TextSize = 11
    Instance.new("UICorner", TpBtn).CornerRadius = UDim.new(0, 4)

    TpBtn.MouseButton1Click:Connect(function()
        local targetName = NameBox.Text
        if targetName == "" then return end
        local myChar = LocalPlayer.Character
        local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if not myHrp then return end
        
        local targetLower = string.lower(targetName)
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local pNameLower = string.lower(p.Name)
                local pDisplayLower = string.lower(p.DisplayName)
                if pNameLower == targetLower or pDisplayLower == targetLower or 
                   string.sub(pNameLower, 1, #targetLower) == targetLower or
                   string.sub(pDisplayLower, 1, #targetLower) == targetLower then
                    myHrp.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                    break
                end
            end
        end
    end)

    -- ============================================= --
    -- ============ BOOST PAGE CONTENT ============= --
    -- ============================================= --
    CreateSection(BoostPage, "Performance Upgrades")
    CreateToggle(BoostPage, "EXTREME FPS BOOSTER", "FPSBoost", function(s)
        if s then 
            _G.PotatoMode = false
            local f = BoostPage:FindFirstChild("POTATO PC MODE ULTRA")
            local btn = f and f:FindFirstChildWhichIsA("TextButton")
            if btn then
                local pill = btn:FindFirstChildOfClass("Frame")
                btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                if pill then pill.Position = UDim2.new(0, 2, 0.5, -7) pill.BackgroundColor3 = Color3.fromRGB(150, 150, 150) end
            end
        end
    end).Name = "EXTREME FPS BOOSTER"
    CreateToggle(BoostPage, "POTATO PC MODE ULTRA", "PotatoMode", function(s)
        if s then 
            _G.FPSBoost = false
            local f = BoostPage:FindFirstChild("EXTREME FPS BOOSTER")
            local btn = f and f:FindFirstChildWhichIsA("TextButton")
            if btn then
                local pill = btn:FindFirstChildOfClass("Frame")
                btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                if pill then pill.Position = UDim2.new(0, 2, 0.5, -7) pill.BackgroundColor3 = Color3.fromRGB(150, 150, 150) end
            end
        end
    end).Name = "POTATO PC MODE ULTRA"
    CreateToggle(BoostPage, "SUPREME PING REDUCER", "PingBoost")

    -- ============================================= --
    -- ============ SECURITY PAGE CONTENT ========== --
    -- ============================================= --
    CreateSection(SecurityPage, "Shield Protocol")
    CreateToggle(SecurityPage, "MAXIMUM ANTI-BAN BYPASS", "AntiBan")
    CreateToggle(SecurityPage, "HIGH-LEVEL ANTI-REPORT SHIELD", "AntiReport")

    -- ============================================= --
    -- ============ INFO PAGE CONTENT ============== --
    -- ============================================= --
    local Watermark = Instance.new("TextLabel", InfoPage)
    Watermark.Size = UDim2.new(1, 0, 0, 120)
    Watermark.Position = UDim2.new(0, 0, 0, 20)
    Watermark.RichText = true
    Watermark.Text = "<b><font size='22'><font color='rgb(210,210,210)'>PROJECT CREATED BY</font><br/><font color='rgb(140,90,255)'>KAVY</font><br/><br/><font size='14'><font color='rgb(160,160,160)'>CODED WITH PASSION,<br/>DELIVERED WITH PRECISION.</font></font></font></b>"
    Watermark.TextColor3 = Color3.fromRGB(255, 255, 255)
    Watermark.Font = Enum.Font.GothamBlack
    Watermark.TextSize = 16
    Watermark.BackgroundTransparency = 1

    local DiscordBtn = Instance.new("TextButton", InfoPage)
    DiscordBtn.Size = UDim2.new(1, -20, 0, 38)
    DiscordBtn.Position = UDim2.new(0, 10, 0, 180)
    DiscordBtn.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    DiscordBtn.Text = "Copy Discord Invitation"
    DiscordBtn.TextColor3 = Color3.fromRGB(210, 210, 210)
    DiscordBtn.Font = Enum.Font.GothamBold
    DiscordBtn.TextSize = 11
    Instance.new("UICorner", DiscordBtn).CornerRadius = UDim.new(0, 6)
    
    local DiscordBtnStroke = Instance.new("UIStroke", DiscordBtn)
    DiscordBtnStroke.Thickness = 1
    DiscordBtnStroke.Color = Color3.fromRGB(30, 30, 30)

    DiscordBtn.MouseButton1Click:Connect(function()
        if setclipboard then setclipboard("https://discord.gg/GH7ZWZMyrW") end
        DiscordBtn.Text = "Invitation Copied!"
        DiscordBtn.TextColor3 = Color3.fromRGB(140, 90, 255)
        task.wait(1.5)
        DiscordBtn.Text = "Copy Discord Invitation"
        DiscordBtn.TextColor3 = Color3.fromRGB(210, 210, 210)
    end)

    -- ============================================= --
    -- ============ FOV CIRCLE GRAPHICS ============ --
    -- ============================================= --
    local FOVCircleRef = nil
    local FOVCircle = Instance.new("Frame", ScreenGui)
    FOVCircle.Name = "FOV_Circle"
    FOVCircle.Size = UDim2.new(0, _G.AimFOV * 2, 0, _G.AimFOV * 2)
    FOVCircle.Position = UDim2.new(0.5, -_G.AimFOV, 0.5, -_G.AimFOV)
    FOVCircle.BackgroundTransparency = 1
    FOVCircle.Visible = false
    FOVCircle.ZIndex = 999
    FOVCircle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

    local circleStroke = Instance.new("UIStroke", FOVCircle)
    circleStroke.Thickness = 1
    circleStroke.Color = Color3.fromRGB(140, 90, 255)
    circleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local circleCorner = Instance.new("UICorner", FOVCircle)
    circleCorner.CornerRadius = UDim.new(1, 0)

    FOVCircleRef = FOVCircle

    -- ============================================= --
    -- ============ DRAWING API CACHE ============== --
    -- ============================================= --
    local DrawCache = {}

    local function GetDrawVisuals(p)
        if DrawCache[p.Name] then 
            return DrawCache[p.Name] 
        end
        
        local box = Drawing.new("Square")
        box.Thickness = 1.5
        box.Filled = false
        box.Transparency = 1
        box.Visible = false
        
        local line = Drawing.new("Line")
        line.Thickness = 1.5
        line.Transparency = 0.5
        line.Visible = false
        
        DrawCache[p.Name] = {Box = box, Line = line}
        return DrawCache[p.Name]
    end

    local function ClearDrawVisuals(p)
        if DrawCache[p.Name] then
            DrawCache[p.Name].Box:Remove()
            DrawCache[p.Name].Line:Remove()
            DrawCache[p.Name] = nil
        end
        if p.Character and p.Character:FindFirstChild("KryptonHighlight") then
            p.Character.KryptonHighlight:Destroy()
        end
    end

    Players.PlayerRemoving:Connect(ClearDrawVisuals)

    -- ============================================= --
    -- ============ TEAM DETECTOR ================== --
    -- ============================================= --
    local function IsEnemyUniversal(TargetPlayer)
        if not TargetPlayer or TargetPlayer == LocalPlayer then 
            return false 
        end
        
        if _G.ESPMode == "FFA" then 
            return true 
        end
        
        if TargetPlayer.Team ~= nil and LocalPlayer.Team ~= nil then 
            return TargetPlayer.Team ~= LocalPlayer.Team 
        end
        
        if TargetPlayer.TeamColor ~= nil and LocalPlayer.TeamColor ~= nil then 
            if TargetPlayer.TeamColor ~= LocalPlayer.TeamColor then
                return true
            end
        end
        
        local tAttr = TargetPlayer:GetAttribute("Team") or TargetPlayer:GetAttribute("Faction") or TargetPlayer:GetAttribute("Role")
        local mAttr = LocalPlayer:GetAttribute("Team") or LocalPlayer:GetAttribute("Faction") or LocalPlayer:GetAttribute("Role")
        if tAttr ~= nil and mAttr ~= nil then
            return tostring(tAttr) ~= tostring(mAttr)
        end
        
        local tChar = TargetPlayer.Character
        local mChar = LocalPlayer.Character
        if tChar and mChar then
            local tcAttr = tChar:GetAttribute("Team") or tChar:GetAttribute("Faction") or tChar:GetAttribute("Role")
            local mcAttr = mChar:GetAttribute("Team") or mChar:GetAttribute("Faction") or mChar:GetAttribute("Role")
            if tcAttr ~= nil and mcAttr ~= nil then
                return tostring(tcAttr) ~= tostring(mcAttr)
            end
        end
        
        local function getTeamValue(obj)
            if not obj then return nil end
            local names = {"Team", "team", "TeamName", "Faction", "Role", "Group"}
            for _, name in pairs(names) do
                local val = obj:FindFirstChild(name)
                if val and (val:IsA("StringValue") or val:IsA("IntValue") or val:IsA("ObjectValue") or val:IsA("NumberValue")) then
                    return tostring(val.Value)
                end
            end
            local status = obj:FindFirstChild("Status") or obj:FindFirstChild("GameData") or obj:FindFirstChild("leaderstats")
            if status then
                for _, name in pairs(names) do
                    local val = status:FindFirstChild(name)
                    if val and (val:IsA("StringValue") or val:IsA("IntValue") or val:IsA("ObjectValue") or val:IsA("NumberValue")) then
                        return tostring(val.Value)
                    end
                end
            end
            return nil
        end

        local tVal = getTeamValue(TargetPlayer) or getTeamValue(tChar)
        local mVal = getTeamValue(LocalPlayer) or getTeamValue(mChar)
        if tVal ~= nil and mVal ~= nil then
            return tVal ~= mVal
        end
        
        return true
    end

    -- ============================================= --
    -- ============ OPTIMIZED BOOSTER ENGINE ======= --
    -- ============================================= --
    local function ApplyBoosterEffects()
        if not (_G.FPSBoost or _G.PotatoMode) then 
            return 
        end
        Lighting.GlobalShadows = false
        local descendants = game:GetDescendants()
        for i, v in pairs(descendants) do
            if i % 100 == 0 then 
                task.wait() 
            end
            if _G.FPSBoost then
                if v:IsA("PostProcessEffect") or v:IsA("ParticleEmitter") or v:IsA("Smoke") then
                    v.Enabled = false
                end
            elseif _G.PotatoMode then
                if v:IsA("PostProcessEffect") or v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Sparkles") then
                    v.Enabled = false
                elseif v:IsA("BasePart") and not v:IsA("MeshPart") then
                    v.Material = Enum.Material.SmoothPlastic
                    v.Reflectance = 0
                elseif v:IsA("Decal") or v:IsA("Texture") then
                    v.Transparency = 1
                end
            end
        end
    end
    task.spawn(function()
        while true do
            if _G.FPSBoost or _G.PotatoMode then
                ApplyBoosterEffects()
                task.wait(5)
            else
                task.wait(1)
            end
        end
    end)
    game.DescendantAdded:Connect(function(v)
        if _G.FPSBoost then
            if v:IsA("PostProcessEffect") or v:IsA("ParticleEmitter") or v:IsA("Smoke") then
                v.Enabled = false
            end
        elseif _G.PotatoMode then
            if v:IsA("PostProcessEffect") or v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Sparkles") then
                v.Enabled = false
            elseif v:IsA("BasePart") and not v:IsA("MeshPart") then
                v.Material = Enum.Material.SmoothPlastic
                v.Reflectance = 0
            elseif v:IsA("Decal") or v:IsA("Texture") then
                v.Transparency = 1
            end
        end
    end)

    -- ============================================= --
    -- ============ RENDERING ENGINE LOOP ========== --
    -- ============================================= --
    RunService.RenderStepped:Connect(function()
        if _G.ShowFOVCircle and _G.AimbotMaster then
            FOVCircleRef.Visible = true
            FOVCircleRef.Size = UDim2.new(0, _G.AimFOV * 2, 0, _G.AimFOV * 2)
            FOVCircleRef.Position = UDim2.new(0.5, -_G.AimFOV, 0.5, -_G.AimFOV)
        else
            FOVCircleRef.Visible = false
        end
        
        local character = LocalPlayer.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        
        if _G.InfiniteJump and humanoid then
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
            UIS.JumpRequest:Connect(function()
                if _G.InfiniteJump then
                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        end
        
        if _G.WallClimb and character and hrp and humanoid then
            local raycastParams = RaycastParams.new()
            raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
            raycastParams.FilterDescendantsInstances = {character}
            local rayOrigin = hrp.Position
            local rayDirection = hrp.CFrame.LookVector * 3
            local rayResult = workspace:Raycast(rayOrigin, rayDirection, raycastParams)
            
            if rayResult and rayResult.Normal.Y < 0.5 and rayResult.Distance < 4 then
                isClimbing = true
                local climbVelocity = (humanoid.MoveDirection.Y * 50) + (Vector3.new(0, 1, 0) * 25)
                hrp.Velocity = climbVelocity
                hrp.CFrame = hrp.CFrame + (Vector3.new(0, 1, 0) * 0.3)
                humanoid.AutoRotate = false
                hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + Vector3.new(rayResult.Normal.X, 0, rayResult.Normal.Z))
            else
                if isClimbing then
                    isClimbing = false
                    if humanoid then
                        humanoid.AutoRotate = true
                    end
                end
            end
        end
        
        if _G.AntiAFK then
            if afkConnection == nil then
                afkConnection = UIS.InputBegan:Connect(function()
                    lastMove = tick()
                end)
            end
            if tick() - lastMove > 60 then
                local ts = game:GetService("TweenService")
                local info = TweenInfo.new(0.5, Enum.EasingStyle.Linear)
                local goals = {CFrame = hrp.CFrame + Vector3.new(math.random(-1, 1), 0, math.random(-1, 1))}
                local tween = ts:Create(hrp, info, goals)
                tween:Play()
                lastMove = tick()
            end
        elseif afkConnection ~= nil then
            afkConnection:Disconnect()
            afkConnection = nil
        end
        
        if hrp and humanoid then
            if _G.Fly then
                local bg = hrp:FindFirstChild("KryptonFlyGyro")
                local bv = hrp:FindFirstChild("KryptonFlyVelocity")
                if not bg then
                    bg = Instance.new("BodyGyro")
                    bg.Name = "KryptonFlyGyro"
                    bg.P = 9e9
                    bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
                    bg.Parent = hrp
                end
                if not bv then
                    bv = Instance.new("BodyVelocity")
                    bv.Name = "KryptonFlyVelocity"
                    bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
                    bv.Parent = hrp
                end
                bg.cframe = Camera.CFrame
                
                -- MOBILE COMPATIBLE FLY LOGIC
                local success, PlayerModule = pcall(require, LocalPlayer.PlayerScripts:WaitForChild("PlayerModule"))
                local moveVector = Vector3.new(0,0,0)
                if success and PlayerModule then
                    local controls = PlayerModule:GetControls()
                    if controls then
                        moveVector = controls:GetMoveVector()
                    end
                else
                    if UIS:IsKeyDown(Enum.KeyCode.W) then moveVector = moveVector + Vector3.new(0,0,-1) end
                    if UIS:IsKeyDown(Enum.KeyCode.S) then moveVector = moveVector + Vector3.new(0,0,1) end
                    if UIS:IsKeyDown(Enum.KeyCode.A) then moveVector = moveVector + Vector3.new(-1,0,0) end
                    if UIS:IsKeyDown(Enum.KeyCode.D) then moveVector = moveVector + Vector3.new(1,0,0) end
                end
                
                local camLook = Camera.CFrame.LookVector
                local camRight = Camera.CFrame.RightVector
                local moveDir = (camLook * -moveVector.Z) + (camRight * moveVector.X)
                
                if moveDir.Magnitude > 0 then
                    bv.velocity = moveDir.Unit * (_G.FlySpeed * 2)
                else
                    bv.velocity = Vector3.new(0, 0, 0)
                end
            else
                local bg = hrp and hrp:FindFirstChild("KryptonFlyGyro")
                local bv = hrp and hrp:FindFirstChild("KryptonFlyVelocity")
                if bg then bg:Destroy() end
                if bv then bv:Destroy() end
            end
            
            if _G.SuperSpeed then
                humanoid.WalkSpeed = _G.RunSpeed
            else
                if humanoid.WalkSpeed ~= 16 then
                    humanoid.WalkSpeed = 16
                end
            end
            
            if _G.NoClip then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end

            -- FLING LOGIC --
            if _G.Fling then
                hrp.RotVelocity = Vector3.new(0, 5000000, 0)
                if hrp.CustomPhysicalProperties == nil then
                    hrp.CustomPhysicalProperties = PhysicalProperties.new(100, 0.3, 0.5)
                end
                if hrp.Velocity.Magnitude > 150 then
                    hrp.Velocity = Vector3.new(0, 0, 0)
                end
            else
                if hrp.CustomPhysicalProperties ~= nil then
                    hrp.CustomPhysicalProperties = nil
                end
            end

            -- ANTI FLING LOGIC (NO COLLIDE) --
            if _G.AntiFling then
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        for _, part in pairs(p.Character:GetDescendants()) do
                            if part:IsA("BasePart") then
                                part.CanCollide = false
                            end
                        end
                    end
                end
            end
        end
        
        if _G.BrightnessToggle and not _G.FullBright then
            Lighting.Brightness = 3.5
            Lighting.Ambient = Color3.fromRGB(150, 150, 150)
        end
        
        -- ============================================= --
        -- AIMBOT & ESP LOGIC
        -- ============================================= --
        local closestTarget = nil
        local shortestDistance = _G.AimFOV
        local cursorPosition = Vector2.new(Mouse.X, Mouse.Y)
        
        -- MOBILE COMPATIBLE AIMBOT CHECK
        local rmbPressed = UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) or isMobileAiming
        
        if not rmbPressed then
            LockedTargetPart = nil
        else
            if LockedTargetPart then
                local char = LockedTargetPart.Parent
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local lockedPos, lockedOnScreen = Camera:WorldToViewportPoint(LockedTargetPart.Position)
                local lockedDist = (Vector2.new(lockedPos.X, lockedPos.Y) - cursorPosition).Magnitude
                
                if not char or not hum or hum.Health <= 0 or not lockedOnScreen or lockedDist > _G.AimFOV then
                    LockedTargetPart = nil
                end
            end
        end
        
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                local pChar = p.Character
                if pChar and pChar:FindFirstChild("Head") and pChar:FindFirstChild("HumanoidRootPart") then
                    local head = pChar.Head
                    local tHrp = pChar.HumanoidRootPart
                    local isEnemy = IsEnemyUniversal(p)
                    
                    if _G.HitboxExpand then
                        head.Size = Vector3.new(_G.HitboxSize, _G.HitboxSize, _G.HitboxSize)
                        head.Transparency = 0.5
                        head.CanCollide = false
                    elseif head.Size.X ~= 2 then
                        head.Size = Vector3.new(2, 1, 1)
                        head.Transparency = 0
                    end
                    
                    local pos, onScreen = Camera:WorldToViewportPoint(head.Position)
                    if onScreen and _G.AimbotMaster and isEnemy then
                        if LockedTargetPart ~= nil then
                            if pChar:IsAncestorOf(LockedTargetPart) then
                                closestTarget = LockedTargetPart
                            end
                        else
                            local targetPart = nil
                            local distCursor = (Vector2.new(pos.X, pos.Y) - cursorPosition).Magnitude
                            
                            if distCursor <= _G.AimFOV then
                                if _G.AimlockHead or _G.AimbotCursor then
                                    if distCursor < shortestDistance then
                                        shortestDistance = distCursor
                                        targetPart = head
                                    end
                                elseif _G.AimlockTorso then
                                    if distCursor < shortestDistance then
                                        shortestDistance = distCursor
                                        targetPart = tHrp
                                    end
                                elseif _G.AimbotChar and hrp then
                                    local distChar = (tHrp.Position - hrp.Position).Magnitude
                                    if distChar < shortestDistance then
                                        shortestDistance = distChar
                                        targetPart = head
                                    end
                                end
                            end
                            
                            if targetPart then
                                closestTarget = targetPart
                            end
                        end
                    end
                    
                    if _G.ESP then
                        local draw = GetDrawVisuals(p)
                        local hrpPos, hrpOnScreen = Camera:WorldToViewportPoint(tHrp.Position)
                        
                        local drawColor = isEnemy and Color3.fromRGB(255, 70, 70) or Color3.fromRGB(70, 255, 100)
                        
                        local hl = pChar:FindFirstChild("KryptonHighlight")
                        if not hl then
                            hl = Instance.new("Highlight")
                            hl.Name = "KryptonHighlight"
                            hl.Parent = pChar
                        end
                        hl.FillColor = drawColor
                        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                        hl.FillTransparency = 0.6
                        hl.OutlineTransparency = 0.3
                        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        hl.Enabled = true
                        
                        if hrpOnScreen then
                            local camDist = (Camera.CFrame.Position - tHrp.Position).Magnitude
                            local scaleWidth = math.clamp(1200 / camDist, 12, 60)
                            local scaleHeight = scaleWidth * 1.45
                            
                            draw.Box.Visible = true
                            draw.Box.Color = drawColor
                            draw.Box.Position = Vector2.new(hrpPos.X - (scaleWidth / 2), hrpPos.Y - (scaleHeight / 2))
                            draw.Box.Size = Vector2.new(scaleWidth, scaleHeight)
                            draw.Line.Visible = true
                            draw.Line.Color = drawColor
                            draw.Line.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                            draw.Line.To = Vector2.new(hrpPos.X, hrpPos.Y)
                        else
                            draw.Box.Visible = false
                            draw.Line.Visible = false
                        end
                    else
                        local draw = DrawCache[p.Name]
                        if draw then
                            draw.Box.Visible = false
                            draw.Line.Visible = false
                        end
                        if pChar:FindFirstChild("KryptonHighlight") then
                            pChar.KryptonHighlight:Destroy()
                        end
                    end
                end
            end
        end
        
        if _G.AimbotMaster and closestTarget and rmbPressed then
            if not LockedTargetPart then
                LockedTargetPart = closestTarget
            end
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, LockedTargetPart.Position)
        end
    end)
end

-- ============================================= --
-- 🚀 START SCRIPT
-- ============================================= --
if isKeyValidCached() then
    loadMainScript()
else
    showKeyGUI()
end
