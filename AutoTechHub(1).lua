--[[
    AUTO TECH HUB
    Safe Roblox Studio UI template.

    IMPORTANT:
    This is a UI framework for a Roblox experience you own or are authorized
    to develop. It does not automate The Strongest Battlegrounds, invoke
    hidden remotes, bypass anti-cheat, or execute game exploits.

    Place this LocalScript in StarterPlayer > StarterPlayerScripts.
    Connect the callbacks in onTechSelected() to mechanics in YOUR OWN game.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("AutoTechHub")
if old then old:Destroy() end

local COLORS = {
    bg = Color3.fromRGB(10, 13, 22),
    panel = Color3.fromRGB(18, 23, 36),
    panel2 = Color3.fromRGB(24, 31, 47),
    cyan = Color3.fromRGB(0, 210, 255),
    blue = Color3.fromRGB(55, 125, 255),
    white = Color3.fromRGB(238, 245, 255),
    muted = Color3.fromRGB(139, 153, 177),
    green = Color3.fromRGB(70, 220, 150),
    red = Color3.fromRGB(255, 95, 110),
}

local characterTechs = {
    ["The Strongest Hero"] = {
        {name = "Consecutive Punches", detail = "Connect this button to your own game's move handler."},
        {name = "Shove", detail = "Connect this button to your own game's move handler."},
        {name = "Lethal Whirlwind Stream", detail = "Connect this button to your own game's move handler."},
        {name = "Table Flip", detail = "Connect this button to your own game's move handler."},
    },
    ["Hero Hunter"] = {
        {name = "Flowing Water", detail = "Connect this button to your own game's move handler."},
        {name = "Lateral Split", detail = "Connect this button to your own game's move handler."},
        {name = "Hunter's Grasp", detail = "Connect this button to your own game's move handler."},
        {name = "Rising Fist", detail = "Connect this button to your own game's move handler."},
    },
    ["Destructive Cyborg"] = {
        {name = "Machine Gun Blows", detail = "Connect this button to your own game's move handler."},
        {name = "Ignition Burst", detail = "Connect this button to your own game's move handler."},
        {name = "Blitz Shot", detail = "Connect this button to your own game's move handler."},
        {name = "Jet Dive", detail = "Connect this button to your own game's move handler."},
    },
    ["Deadly Ninja"] = {
        {name = "Flash Strike", detail = "Connect this button to your own game's move handler."},
        {name = "Whirlwind Kick", detail = "Connect this button to your own game's move handler."},
        {name = "Split Second Counter", detail = "Connect this button to your own game's move handler."},
        {name = "Explosive Shuriken", detail = "Connect this button to your own game's move handler."},
    },
    ["Brutal Demon"] = {
        {name = "Crushing Pull", detail = "Connect this button to your own game's move handler."},
        {name = "Stampede", detail = "Connect this button to your own game's move handler."},
        {name = "Hammer Punch", detail = "Connect this button to your own game's move handler."},
        {name = "Earth Splitting Strike", detail = "Connect this button to your own game's move handler."},
    },
    ["Blade Master"] = {
        {name = "Quick Slice", detail = "Connect this button to your own game's move handler."},
        {name = "Atmos Cleave", detail = "Connect this button to your own game's move handler."},
        {name = "Sunrise", detail = "Connect this button to your own game's move handler."},
        {name = "Prey's Peril", detail = "Connect this button to your own game's move handler."},
    },
    ["Wild Psychic"] = {
        {name = "Crushing Pull", detail = "Connect this button to your own game's move handler."},
        {name = "Windstorm Fury", detail = "Connect this button to your own game's move handler."},
        {name = "Stone Coffin", detail = "Connect this button to your own game's move handler."},
        {name = "Earthquake", detail = "Connect this button to your own game's move handler."},
    },
    ["Martial Artist"] = {
        {name = "Divergent Fist", detail = "Connect this button to your own game's move handler."},
        {name = "Homerun", detail = "Connect this button to your own game's move handler."},
        {name = "Dropkick", detail = "Connect this button to your own game's move handler."},
        {name = "Grand Fissure", detail = "Connect this button to your own game's move handler."},
    },
}

local gui = Instance.new("ScreenGui")
gui.Name = "AutoTechHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local scale = Instance.new("UIScale")
scale.Scale = 1
scale.Parent = gui

local function updateScale()
    local camera = workspace.CurrentCamera
    if camera then
        local width = camera.ViewportSize.X
        scale.Scale = math.clamp(width / 1050, 0.72, 1)
    end
end
updateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

local function create(className, props, parent)
    local obj = Instance.new(className)
    for key, value in pairs(props or {}) do obj[key] = value end
    obj.Parent = parent
    return obj
end

local main = create("Frame", {
    Name = "Main", Size = UDim2.fromOffset(760, 500),
    Position = UDim2.new(0.5, -380, 0.5, -250),
    BackgroundColor3 = COLORS.bg, BorderSizePixel = 0,
}, gui)
create("UICorner", {CornerRadius = UDim.new(0, 16)}, main)
create("UIStroke", {Color = COLORS.cyan, Thickness = 1.5, Transparency = 0.18}, main)

local top = create("Frame", {
    Size = UDim2.new(1, 0, 0, 64), BackgroundColor3 = COLORS.panel,
    BorderSizePixel = 0,
}, main)
create("UICorner", {CornerRadius = UDim.new(0, 16)}, top)
create("Frame", {
    Size = UDim2.new(1, 0, 0, 18), Position = UDim2.new(0, 0, 1, -18),
    BackgroundColor3 = COLORS.panel, BorderSizePixel = 0,
}, top)

create("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(20, 8),
    Size = UDim2.fromOffset(310, 27), Font = Enum.Font.GothamBlack,
    Text = "AUTO TECH HUB", TextColor3 = COLORS.white, TextSize = 22,
    TextXAlignment = Enum.TextXAlignment.Left,
}, top)
create("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(21, 35),
    Size = UDim2.fromOffset(360, 18), Font = Enum.Font.Gotham,
    Text = "CHARACTER MOVE CONTROL CENTER", TextColor3 = COLORS.cyan,
    TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
}, top)

local close = create("TextButton", {
    Size = UDim2.fromOffset(34, 34), Position = UDim2.new(1, -48, 0, 15),
    BackgroundColor3 = Color3.fromRGB(55, 31, 43), Text = "×",
    TextColor3 = COLORS.red, Font = Enum.Font.GothamBold, TextSize = 23,
    AutoButtonColor = true,
}, top)
create("UICorner", {CornerRadius = UDim.new(0, 9)}, close)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Drag window from header.
do
    local dragging, dragStart, startPos
    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local sidebar = create("Frame", {
    Position = UDim2.fromOffset(14, 78), Size = UDim2.fromOffset(205, 408),
    BackgroundColor3 = COLORS.panel, BorderSizePixel = 0,
}, main)
create("UICorner", {CornerRadius = UDim.new(0, 12)}, sidebar)
create("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 12),
    Size = UDim2.new(1, -28, 0, 20), Text = "CHARACTERS",
    Font = Enum.Font.GothamBold, TextColor3 = COLORS.muted, TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sidebar)

local charScroll = create("ScrollingFrame", {
    Position = UDim2.fromOffset(8, 40), Size = UDim2.new(1, -16, 1, -48),
    BackgroundTransparency = 1, BorderSizePixel = 0,
    ScrollBarThickness = 3, ScrollBarImageColor3 = COLORS.cyan,
    CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, sidebar)
create("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, charScroll)

local content = create("Frame", {
    Position = UDim2.fromOffset(233, 78), Size = UDim2.fromOffset(513, 408),
    BackgroundColor3 = COLORS.panel, BorderSizePixel = 0,
}, main)
create("UICorner", {CornerRadius = UDim.new(0, 12)}, content)

local selectedLabel = create("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(18, 13),
    Size = UDim2.new(1, -36, 0, 26), Text = "SELECT A CHARACTER",
    Font = Enum.Font.GothamBold, TextColor3 = COLORS.white, TextSize = 17,
    TextXAlignment = Enum.TextXAlignment.Left,
}, content)

local status = create("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(18, 40),
    Size = UDim2.new(1, -36, 0, 18),
    Text = "UI TEMPLATE • connect actions in your own Roblox experience",
    Font = Enum.Font.Gotham, TextColor3 = COLORS.muted, TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, content)

local techScroll = create("ScrollingFrame", {
    Position = UDim2.fromOffset(14, 68), Size = UDim2.new(1, -28, 1, -82),
    BackgroundTransparency = 1, BorderSizePixel = 0,
    ScrollBarThickness = 3, ScrollBarImageColor3 = COLORS.cyan,
    CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, content)
create("UIGridLayout", {
    CellSize = UDim2.fromOffset(232, 92), CellPadding = UDim2.fromOffset(10, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, techScroll)

local function onTechSelected(characterName, techName)
    -- SAFE INTEGRATION POINT:
    -- Implement the move in a Roblox experience you own.
    -- Do not call hidden remotes or inject code into someone else's game.
    status.Text = "Selected: " .. techName .. " • add your own-game handler here"
end

local function clearTechCards()
    for _, child in ipairs(techScroll:GetChildren()) do
        if child:IsA("GuiObject") and not child:IsA("UIGridLayout") then child:Destroy() end
    end
end

local function showCharacter(characterName)
    selectedLabel.Text = characterName
    clearTechCards()
    local moves = characterTechs[characterName] or {}
    for _, move in ipairs(moves) do
        local card = create("Frame", {
            BackgroundColor3 = COLORS.panel2, BorderSizePixel = 0,
        }, techScroll)
        create("UICorner", {CornerRadius = UDim.new(0, 10)}, card)
        create("UIStroke", {Color = COLORS.blue, Transparency = 0.72, Thickness = 1}, card)
        create("TextLabel", {
            BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 8),
            Size = UDim2.new(1, -20, 0, 22), Text = move.name,
            Font = Enum.Font.GothamBold, TextColor3 = COLORS.white, TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, card)
        create("TextLabel", {
            BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 31),
            Size = UDim2.new(1, -20, 0, 22), Text = "CUSTOM GAME ACTION",
            Font = Enum.Font.Gotham, TextColor3 = COLORS.muted, TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, card)
        local activate = create("TextButton", {
            Position = UDim2.new(1, -82, 1, -31), Size = UDim2.fromOffset(72, 23),
            BackgroundColor3 = COLORS.blue, Text = "SELECT",
            TextColor3 = COLORS.white, Font = Enum.Font.GothamBold, TextSize = 9,
            AutoButtonColor = true,
        }, card)
        create("UICorner", {CornerRadius = UDim.new(0, 6)}, activate)
        activate.MouseButton1Click:Connect(function()
            onTechSelected(characterName, move.name)
        end)
    end
    if #moves == 0 then
        status.Text = "No move list added for this character yet."
    else
        status.Text = tostring(#moves) .. " move buttons • custom-game integration required"
    end
end

for index, characterName in ipairs({
    "The Strongest Hero", "Hero Hunter", "Destructive Cyborg",
    "Deadly Ninja", "Brutal Demon", "Blade Master", "Wild Psychic",
    "Martial Artist",
}) do
    local button = create("TextButton", {
        Size = UDim2.new(1, -4, 0, 35), BackgroundColor3 = COLORS.panel2,
        Text = characterName, TextColor3 = COLORS.white,
        Font = Enum.Font.GothamMedium, TextSize = 11,
        AutoButtonColor = true, LayoutOrder = index,
    }, charScroll)
    create("UICorner", {CornerRadius = UDim.new(0, 8)}, button)
    button.MouseButton1Click:Connect(function() showCharacter(characterName) end)
end

showCharacter("The Strongest Hero")
