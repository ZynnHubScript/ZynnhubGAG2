-- ZynnHub Modern Loading Screen
-- Grow a Garden 2 Inspired Theme
-- Duration like previous version, stops at 96.2%

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

pcall(function()
    if game:GetService("CoreGui"):FindFirstChild("ZynnHubLoading") then
        game:GetService("CoreGui"):FindFirstChild("ZynnHubLoading"):Destroy()
    end
end)

pcall(function()
    if LocalPlayer.PlayerGui:FindFirstChild("ZynnHubLoading") then
        LocalPlayer.PlayerGui:FindFirstChild("ZynnHubLoading"):Destroy()
    end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZynnHubLoading"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999999
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = game:GetService("CoreGui")
elseif gethui then
    ScreenGui.Parent = gethui()
elseif get_hidden_gui then
    ScreenGui.Parent = get_hidden_gui()
else
    ScreenGui.Parent = game:GetService("CoreGui")
end

local Background = Instance.new("Frame")
Background.Size = UDim2.new(1, 0, 1, 0)
Background.BackgroundColor3 = Color3.fromRGB(8, 24, 15)
Background.BorderSizePixel = 0
Background.Parent = ScreenGui

local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 24, 15)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(16, 55, 30)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 18, 12))
})
Gradient.Rotation = 35
Gradient.Parent = Background

local function createCircle(size, position, color, transparency)
    local Circle = Instance.new("Frame")
    Circle.Size = size
    Circle.Position = position
    Circle.BackgroundColor3 = color
    Circle.BackgroundTransparency = transparency
    Circle.BorderSizePixel = 0
    Circle.Parent = Background

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(1, 0)
    Corner.Parent = Circle

    return Circle
end

local Circle1 = createCircle(
    UDim2.new(0, 280, 0, 280),
    UDim2.new(0.08, 0, 0.15, 0),
    Color3.fromRGB(80, 255, 120),
    0.85
)

local Circle2 = createCircle(
    UDim2.new(0, 360, 0, 360),
    UDim2.new(0.72, 0, 0.55, 0),
    Color3.fromRGB(255, 220, 90),
    0.9
)

local Circle3 = createCircle(
    UDim2.new(0, 180, 0, 180),
    UDim2.new(0.62, 0, 0.12, 0),
    Color3.fromRGB(120, 255, 170),
    0.88
)

task.spawn(function()
    while ScreenGui.Parent do
        TweenService:Create(Circle1, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Position = UDim2.new(0.1, 0, 0.18, 0)
        }):Play()

        TweenService:Create(Circle2, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Position = UDim2.new(0.7, 0, 0.52, 0)
        }):Play()

        task.wait(3)

        TweenService:Create(Circle1, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Position = UDim2.new(0.07, 0, 0.13, 0)
        }):Play()

        TweenService:Create(Circle2, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Position = UDim2.new(0.74, 0, 0.57, 0)
        }):Play()

        task.wait(3)
    end
end)

local Card = Instance.new("Frame")
Card.Size = UDim2.new(0, 430, 0, 260)
Card.Position = UDim2.new(0.5, -215, 0.5, -130)
Card.BackgroundColor3 = Color3.fromRGB(18, 42, 28)
Card.BackgroundTransparency = 0.08
Card.BorderSizePixel = 0
Card.Parent = Background

local CardCorner = Instance.new("UICorner")
CardCorner.CornerRadius = UDim.new(0, 28)
CardCorner.Parent = Card

local CardStroke = Instance.new("UIStroke")
CardStroke.Color = Color3.fromRGB(110, 255, 140)
CardStroke.Thickness = 1.5
CardStroke.Transparency = 0.45
CardStroke.Parent = Card

local CardGradient = Instance.new("UIGradient")
CardGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 55, 34)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 30, 22))
})
CardGradient.Rotation = 90
CardGradient.Parent = Card

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(0, 82, 0, 82)
Logo.Position = UDim2.new(0.5, -41, 0, -41)
Logo.BackgroundColor3 = Color3.fromRGB(95, 255, 130)
Logo.Text = "🌱"
Logo.TextSize = 42
Logo.Font = Enum.Font.GothamBold
Logo.TextColor3 = Color3.fromRGB(255, 255, 255)
Logo.BorderSizePixel = 0
Logo.Parent = Card

local LogoCorner = Instance.new("UICorner")
LogoCorner.CornerRadius = UDim.new(1, 0)
LogoCorner.Parent = Logo

local LogoStroke = Instance.new("UIStroke")
LogoStroke.Color = Color3.fromRGB(210, 255, 220)
LogoStroke.Thickness = 2
LogoStroke.Transparency = 0.2
LogoStroke.Parent = Logo

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 35)
Title.Position = UDim2.new(0, 20, 0, 58)
Title.BackgroundTransparency = 1
Title.Text = "ZynnHub Garden"
Title.TextColor3 = Color3.fromRGB(235, 255, 235)
Title.TextSize = 27
Title.Font = Enum.Font.GothamBold
Title.Parent = Card

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -50, 0, 24)
Subtitle.Position = UDim2.new(0, 25, 0, 94)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "Preparing your Grow a Garden experience"
Subtitle.TextColor3 = Color3.fromRGB(170, 220, 180)
Subtitle.TextSize = 14
Subtitle.Font = Enum.Font.Gotham
Subtitle.Parent = Card

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -50, 0, 24)
Status.Position = UDim2.new(0, 25, 0, 135)
Status.BackgroundTransparency = 1
Status.Text = "Loading assets..."
Status.TextColor3 = Color3.fromRGB(210, 255, 215)
Status.TextSize = 13
Status.Font = Enum.Font.GothamMedium
Status.Parent = Card

local ProgressTrack = Instance.new("Frame")
ProgressTrack.Size = UDim2.new(1, -60, 0, 10)
ProgressTrack.Position = UDim2.new(0, 30, 0, 170)
ProgressTrack.BackgroundColor3 = Color3.fromRGB(35, 75, 45)
ProgressTrack.BorderSizePixel = 0
ProgressTrack.Parent = Card

local TrackCorner = Instance.new("UICorner")
TrackCorner.CornerRadius = UDim.new(1, 0)
TrackCorner.Parent = ProgressTrack

local ProgressFill = Instance.new("Frame")
ProgressFill.Size = UDim2.new(0, 0, 1, 0)
ProgressFill.BackgroundColor3 = Color3.fromRGB(110, 255, 130)
ProgressFill.BorderSizePixel = 0
ProgressFill.Parent = ProgressTrack

local FillCorner = Instance.new("UICorner")
FillCorner.CornerRadius = UDim.new(1, 0)
FillCorner.Parent = ProgressFill

local FillGradient = Instance.new("UIGradient")
FillGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(90, 255, 120)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 220, 90))
})
FillGradient.Parent = ProgressFill

local Percent = Instance.new("TextLabel")
Percent.Size = UDim2.new(1, -60, 0, 25)
Percent.Position = UDim2.new(0, 30, 0, 190)
Percent.BackgroundTransparency = 1
Percent.Text = "0%"
Percent.TextColor3 = Color3.fromRGB(185, 255, 190)
Percent.TextSize = 13
Percent.Font = Enum.Font.GothamBold
Percent.Parent = Card

local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, -40, 0, 22)
Footer.Position = UDim2.new(0, 20, 1, -34)
Footer.BackgroundTransparency = 1
Footer.Text = "Made for ZynnHub"
Footer.TextColor3 = Color3.fromRGB(120, 180, 130)
Footer.TextSize = 11
Footer.Font = Enum.Font.Gotham
Footer.Parent = Card

Background.BackgroundTransparency = 1
Card.Size = UDim2.new(0, 390, 0, 230)
Card.BackgroundTransparency = 1

TweenService:Create(Background, TweenInfo.new(0.45), {
    BackgroundTransparency = 0
}):Play()

TweenService:Create(Card, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 430, 0, 260),
    BackgroundTransparency = 0.08
}):Play()

task.spawn(function()
    while ScreenGui.Parent do
        TweenService:Create(Logo, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Size = UDim2.new(0, 88, 0, 88),
            Position = UDim2.new(0.5, -44, 0, -44)
        }):Play()

        task.wait(0.8)

        TweenService:Create(Logo, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Size = UDim2.new(0, 82, 0, 82),
            Position = UDim2.new(0.5, -41, 0, -41)
        }):Play()

        task.wait(0.8)
    end
end)

local progress = 0

local steps = {
    {target = 8, speed = 0.8},
    {target = 18, speed = 1.0},
    {target = 29, speed = 1.2},
    {target = 41, speed = 1.4},
    {target = 55, speed = 1.6},
    {target = 67, speed = 1.4},
    {target = 76, speed = 1.8},
    {target = 84, speed = 2.0},
    {target = 91, speed = 1.8},
    {target = 96.2, speed = 2.5},
}

for _, step in ipairs(steps) do
    while progress < step.target do
        progress = math.min(progress + 0.3, step.target)

        TweenService:Create(ProgressFill, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = UDim2.new(progress / 100, 0, 1, 0)
        }):Play()

        Percent.Text = string.format("%.1f%%", progress)

        if progress < 20 then
            Status.Text = "Loading assets..."
        elseif progress < 40 then
            Status.Text = "Preparing garden..."
        elseif progress < 60 then
            Status.Text = "Growing plants..."
        elseif progress < 80 then
            Status.Text = "Watering flowers..."
        elseif progress < 92 then
            Status.Text = "Opening garden area..."
        else
            Status.Text = "Almost ready..."
        end

        task.wait(step.speed * 0.15)
    end

    task.wait(step.speed)
end

Percent.Text = "96.2%"
Status.Text = "Almost ready..."
print("[ZynnHub] Loading stuck at 96.2%")
