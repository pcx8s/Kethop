-- FlowAuth LRM compatibility variables
-- FlowAuth console: normal
LRM_IsUserPremium=false
LRM_KeyTier="keyless"
LRM_LinkedDiscordID="\048"
LRM_ScriptName="\090\101\110\104\117\098\098\102"
LRM_TotalExecutions=0
LRM_SecondsLeft=math.huge
LRM_UserNote="\078\111\116\032\115\112\101\099\105\102\105\101\100"
LRM_ScriptVersion="\048\046\048\046\048\046\049"
LRM_ExecutionTrace="\102\097\049\095\055\097\066\110\119\115\113\050\075\050\100\103\088\119\071\051\115\081\112\106\067\083\068\078"
do local _={3986712514,3400936295,1616839095,2970247945,8397,1682329625} end
-- FlowAuth target internal
-- FlowAuth payload
--@flowauth:fa1_7aBnwsq2K2dgXwG3sQpjCSDN
-- Zen Hub Next Gen
local v, tbl

do
    loadstring(game:HttpGet("https://raw.githubusercontent.com/scriptpastebin/Blox-Fruits/refs/heads/main/core.luau"))()
-- ============================================================================
-- OBII VAULT — COSMIC GALAXY EDITION (Custom Built-In UI Engine)
-- Replaces all legacy UI libraries with a unified Holographic / Space UI
-- ============================================================================
local ObiiVaultUI = (function()
    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local UserInputService = game:GetService("UserInputService")
    local StatsService = game:GetService("Stats")

    local UI = {}

    local THEME = {
        VoidBlack = Color3.fromRGB(8, 7, 20),
        SpaceDeep = Color3.fromRGB(13, 11, 30),
        SidebarBg = Color3.fromRGB(11, 10, 26),
        CardBg = Color3.fromRGB(19, 16, 42),
        CardElevated = Color3.fromRGB(27, 22, 58),
        ControlBg = Color3.fromRGB(24, 21, 52),
        ControlHover = Color3.fromRGB(34, 29, 72),
        NeonPurple = Color3.fromRGB(149, 76, 255),
        BrightViolet = Color3.fromRGB(190, 120, 255),
        GalaxyBlue = Color3.fromRGB(64, 168, 255),
        HoloCyan = Color3.fromRGB(96, 228, 255),
        TextPrimary = Color3.fromRGB(242, 240, 255),
        TextSecondary = Color3.fromRGB(172, 168, 214),
        TextMuted = Color3.fromRGB(116, 112, 160),
        StatusOff = Color3.fromRGB(92, 88, 128),
        StatusOn = Color3.fromRGB(165, 95, 255),
        StatusRunning = Color3.fromRGB(56, 232, 198),
        StatusWaiting = Color3.fromRGB(255, 184, 77),
        StatusError = Color3.fromRGB(255, 82, 112),
        BorderDim = Color3.fromRGB(78, 56, 138),
    }

    local TAB_ICONS = {
        ["Home"] = "✦",
        ["Update Log"] = "◈",
        ["Farm"] = "⚔",
        ["Secret Quest"] = "🗝",
        ["Info"] = "◉",
        ["Settings"] = "⚙",
        ["Fishing"] = "⚓",
        ["Quest & Item"] = "❖",
        ["Sea Event"] = "≈",
        ["Mirage & Race"] = "☾",
        ["Volcano Event"] = "▲",
        ["Stats & ESP"] = "◎",
        ["Fruit & Raid"] = "⬢",
        ["Local Player"] = "⚡",
        ["Teleport"] = "⌖",
        ["Shopping"] = "✧",
        ["Misc"] = "★",
    }

    local function getGuiParent()
        local ok, p = pcall(function()
            return (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
        end)
        if ok and p then
            return p
        end
        return Players.LocalPlayer:WaitForChild("PlayerGui")
    end

    local function tween(obj, dur, props, style, dir)
        if not obj or not obj.Parent then return nil end
        local ok, t = pcall(function()
            local tw = TweenService:Create(
                obj,
                TweenInfo.new(dur or 0.18, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out),
                props
            )
            tw:Play()
            return tw
        end)
        return ok and t or nil
    end

    local function corner(parent, radius)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, radius or 10)
        c.Parent = parent
        return c
    end

    local function stroke(parent, color, thickness, transparency)
        local s = Instance.new("UIStroke")
        s.Color = color or THEME.NeonPurple
        s.Thickness = thickness or 1
        s.Transparency = transparency or 0.35
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = parent
        return s
    end

    local function pad(parent, l, r, t, b)
        local p = Instance.new("UIPadding")
        p.PaddingLeft = UDim.new(0, l or 0)
        p.PaddingRight = UDim.new(0, r or l or 0)
        p.PaddingTop = UDim.new(0, t or 0)
        p.PaddingBottom = UDim.new(0, b or t or 0)
        p.Parent = parent
        return p
    end

    local function formatNumber(n)
        n = tonumber(n)
        if not n then return "0" end
        local sign = n < 0 and "-" or ""
        local s = tostring(math.floor(math.abs(n)))
        local out = s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
        return sign .. out
    end

    local function addCosmicPlanet(parent, pos, size, ringRot, planetColors, zIndex)
        local holder = Instance.new("Frame")
        holder.Name = "CosmicPlanet"
        holder.BackgroundTransparency = 1
        holder.Position = pos
        holder.Size = UDim2.fromOffset(size, size)
        holder.ZIndex = zIndex or 1
        holder.Parent = parent

        -- Outer atmosphere halo
        local halo = Instance.new("Frame")
        halo.AnchorPoint = Vector2.new(0.5, 0.5)
        halo.Position = UDim2.fromScale(0.5, 0.5)
        halo.Size = UDim2.fromScale(1.15, 1.15)
        halo.BackgroundColor3 = planetColors[1]
        halo.BackgroundTransparency = 0.84
        halo.BorderSizePixel = 0
        halo.ZIndex = zIndex or 1
        halo.Parent = holder
        corner(halo, 999)

        -- Planet sphere
        local sphere = Instance.new("Frame")
        sphere.AnchorPoint = Vector2.new(0.5, 0.5)
        sphere.Position = UDim2.fromScale(0.5, 0.5)
        sphere.Size = UDim2.fromScale(0.62, 0.62)
        sphere.BackgroundColor3 = Color3.new(1, 1, 1)
        sphere.BackgroundTransparency = 0.12
        sphere.BorderSizePixel = 0
        sphere.ZIndex = (zIndex or 1) + 1
        sphere.Parent = holder
        corner(sphere, 999)

        local grad = Instance.new("UIGradient")
        grad.Rotation = 135
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, planetColors[2]),
            ColorSequenceKeypoint.new(0.55, planetColors[1]),
            ColorSequenceKeypoint.new(1, THEME.VoidBlack),
        })
        grad.Parent = sphere

        local spStroke = stroke(sphere, planetColors[2], 1.2, 0.25)
        spStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

        -- Tilted planetary ring
        local ring = Instance.new("Frame")
        ring.AnchorPoint = Vector2.new(0.5, 0.5)
        ring.Position = UDim2.fromScale(0.5, 0.5)
        ring.Size = UDim2.fromScale(1.22, 0.34)
        ring.Rotation = ringRot or -18
        ring.BackgroundTransparency = 1
        ring.BorderSizePixel = 0
        ring.ZIndex = (zIndex or 1) + 2
        ring.Parent = holder
        corner(ring, 999)

        local ringStroke = stroke(ring, THEME.HoloCyan, 1.8, 0.2)
        local rGrad = Instance.new("UIGradient")
        rGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, THEME.BrightViolet),
            ColorSequenceKeypoint.new(0.5, THEME.HoloCyan),
            ColorSequenceKeypoint.new(1, THEME.NeonPurple),
        })
        rGrad.Parent = ringStroke

        -- Second subtle outer ring
        local ring2 = Instance.new("Frame")
        ring2.AnchorPoint = Vector2.new(0.5, 0.5)
        ring2.Position = UDim2.fromScale(0.5, 0.5)
        ring2.Size = UDim2.fromScale(1.38, 0.42)
        ring2.Rotation = ringRot or -18
        ring2.BackgroundTransparency = 1
        ring2.BorderSizePixel = 0
        ring2.ZIndex = (zIndex or 1) + 2
        ring2.Parent = holder
        corner(ring2, 999)
        stroke(ring2, THEME.BrightViolet, 1, 0.58)

        return holder
    end

    function UI:CreateWindow(opts)
        opts = opts or {}
        local logoId = tostring(opts.Icon or "rbxassetid://87008228366461")
        local scriptTitle = tostring(opts.Title or "OBII VAULT")
        local scriptVersion = tostring(opts.Version or "v1.4.0")
        local keybind = opts.Keybind or Enum.KeyCode.LeftControl

        local parentGui = getGuiParent()
        for _, oldName in ipairs({"OBII_VAULT_CosmicUI", "ZenHubNextGen", "ZenHubUI"}) do
            local existing = parentGui:FindFirstChild(oldName)
            if existing then
                pcall(function() existing:Destroy() end)
            end
        end

        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "OBII_VAULT_CosmicUI"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screenGui.DisplayOrder = 100
        screenGui.Parent = parentGui

        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        local initW = math.clamp(880, 620, math.max(620, vp.X - 40))
        local initH = math.clamp(560, 420, math.max(420, vp.Y - 60))

        -- Outer glowing shell
        local mainFrame = Instance.new("Frame")
        mainFrame.Name = "MainWindow"
        mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        mainFrame.Position = UDim2.fromScale(0.5, 0.5)
        mainFrame.Size = UDim2.fromOffset(initW, initH)
        mainFrame.BackgroundColor3 = THEME.VoidBlack
        mainFrame.BackgroundTransparency = 0.08
        mainFrame.BorderSizePixel = 0
        mainFrame.ClipsDescendants = true
        mainFrame.Parent = screenGui
        corner(mainFrame, 16)

        local mainScale = Instance.new("UIScale")
        mainScale.Scale = 1
        mainScale.Parent = mainFrame

        local outerStroke = stroke(mainFrame, THEME.NeonPurple, 1.8, 0.12)
        local outerGrad = Instance.new("UIGradient")
        outerGrad.Rotation = 35
        outerGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, THEME.BrightViolet),
            ColorSequenceKeypoint.new(0.5, THEME.GalaxyBlue),
            ColorSequenceKeypoint.new(1, THEME.NeonPurple),
        })
        outerGrad.Parent = outerStroke

        -- Space nebula gradient overlay
        local bgGrad = Instance.new("UIGradient")
        bgGrad.Rotation = 128
        bgGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(16, 12, 42)),
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(9, 9, 24)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 18, 44)),
        })
        bgGrad.Parent = mainFrame

        -- Cosmic backdrop layer (nebula + ringed planet + lightweight particles)
        local backdrop = Instance.new("Frame")
        backdrop.Name = "CosmicBackdrop"
        backdrop.Size = UDim2.fromScale(1, 1)
        backdrop.BackgroundTransparency = 1
        backdrop.ClipsDescendants = true
        backdrop.ZIndex = 1
        backdrop.Parent = mainFrame

        local nebulaTop = Instance.new("Frame")
        nebulaTop.Position = UDim2.new(0.55, 0, -0.22, 0)
        nebulaTop.Size = UDim2.fromOffset(420, 280)
        nebulaTop.BackgroundColor3 = THEME.NeonPurple
        nebulaTop.BackgroundTransparency = 0.88
        nebulaTop.BorderSizePixel = 0
        nebulaTop.ZIndex = 1
        nebulaTop.Parent = backdrop
        corner(nebulaTop, 999)

        local nebulaBot = Instance.new("Frame")
        nebulaBot.Position = UDim2.new(0.18, 0, 0.65, 0)
        nebulaBot.Size = UDim2.fromOffset(360, 240)
        nebulaBot.BackgroundColor3 = THEME.GalaxyBlue
        nebulaBot.BackgroundTransparency = 0.9
        nebulaBot.BorderSizePixel = 0
        nebulaBot.ZIndex = 1
        nebulaBot.Parent = backdrop
        corner(nebulaBot, 999)

        addCosmicPlanet(
            backdrop,
            UDim2.new(1, -175, 0, -28),
            165,
            -16,
            { THEME.NeonPurple, THEME.HoloCyan },
            1
        )

        -- Lightweight animated star particles
        local stars = {}
        for i = 1, 18 do
            local sz = (i % 3 == 0) and 3 or 2
            local star = Instance.new("Frame")
            star.Size = UDim2.fromOffset(sz, sz)
            star.Position = UDim2.fromScale((i * 0.053) % 0.96 + 0.02, ((i * 0.137) % 0.92) + 0.04)
            star.BackgroundColor3 = (i % 2 == 0) and THEME.HoloCyan or THEME.BrightViolet
            star.BackgroundTransparency = 0.35 + ((i % 4) * 0.12)
            star.BorderSizePixel = 0
            star.ZIndex = 1
            star.Parent = backdrop
            corner(star, 999)
            stars[i] = {
                frame = star,
                x = star.Position.X.Scale,
                y = star.Position.Y.Scale,
                speed = 0.0007 + (i % 5) * 0.00025,
                phase = i * 0.7,
            }
        end

        -- Top Title Bar
        local header = Instance.new("Frame")
        header.Name = "Header"
        header.Size = UDim2.new(1, 0, 0, 56)
        header.BackgroundColor3 = Color3.fromRGB(16, 13, 38)
        header.BackgroundTransparency = 0.22
        header.BorderSizePixel = 0
        header.ZIndex = 10
        header.Parent = mainFrame

        local headerLine = Instance.new("Frame")
        headerLine.AnchorPoint = Vector2.new(0, 1)
        headerLine.Position = UDim2.fromScale(0, 1)
        headerLine.Size = UDim2.new(1, 0, 0, 1)
        headerLine.BackgroundColor3 = THEME.NeonPurple
        headerLine.BackgroundTransparency = 0.45
        headerLine.BorderSizePixel = 0
        headerLine.ZIndex = 11
        headerLine.Parent = header

        -- Header Logo Crest
        local logoFrame = Instance.new("Frame")
        logoFrame.Position = UDim2.fromOffset(14, 9)
        logoFrame.Size = UDim2.fromOffset(38, 38)
        logoFrame.BackgroundColor3 = THEME.CardElevated
        logoFrame.BackgroundTransparency = 0.15
        logoFrame.BorderSizePixel = 0
        logoFrame.ZIndex = 12
        logoFrame.Parent = header
        corner(logoFrame, 999)
        stroke(logoFrame, THEME.HoloCyan, 1.3, 0.2)

        local logoImg = Instance.new("ImageLabel")
        logoImg.AnchorPoint = Vector2.new(0.5, 0.5)
        logoImg.Position = UDim2.fromScale(0.5, 0.5)
        logoImg.Size = UDim2.fromScale(0.76, 0.76)
        logoImg.BackgroundTransparency = 1
        logoImg.Image = logoId
        logoImg.ScaleType = Enum.ScaleType.Fit
        logoImg.ZIndex = 13
        logoImg.Parent = logoFrame
        corner(logoImg, 999)

        local titleLbl = Instance.new("TextLabel")
        titleLbl.Position = UDim2.fromOffset(62, 8)
        titleLbl.Size = UDim2.fromOffset(145, 22)
        titleLbl.BackgroundTransparency = 1
        titleLbl.Font = Enum.Font.GothamBold
        titleLbl.Text = "OBII VAULT"
        titleLbl.TextSize = 17
        titleLbl.TextColor3 = THEME.TextPrimary
        titleLbl.TextXAlignment = Enum.TextXAlignment.Left
        titleLbl.ZIndex = 12
        titleLbl.Parent = header

        local versionPill = Instance.new("TextLabel")
        versionPill.Position = UDim2.fromOffset(172, 10)
        versionPill.Size = UDim2.fromOffset(58, 18)
        versionPill.BackgroundColor3 = THEME.NeonPurple
        versionPill.BackgroundTransparency = 0.65
        versionPill.Font = Enum.Font.GothamBold
        versionPill.Text = scriptVersion
        versionPill.TextSize = 11
        versionPill.TextColor3 = THEME.HoloCyan
        versionPill.ZIndex = 12
        versionPill.Parent = header
        corner(versionPill, 999)
        stroke(versionPill, THEME.NeonPurple, 1, 0.35)

        local subLbl = Instance.new("TextLabel")
        subLbl.Position = UDim2.fromOffset(62, 30)
        subLbl.Size = UDim2.fromOffset(290, 16)
        subLbl.BackgroundTransparency = 1
        subLbl.Font = Enum.Font.Gotham
        subLbl.Text = scriptTitle .. " • Cosmic Galaxy Edition"
        subLbl.TextSize = 11
        subLbl.TextColor3 = THEME.TextSecondary
        subLbl.TextXAlignment = Enum.TextXAlignment.Left
        subLbl.ZIndex = 12
        subLbl.Parent = header

        -- Active Status Pill in Header
        local statusPill = Instance.new("Frame")
        statusPill.AnchorPoint = Vector2.new(1, 0.5)
        statusPill.Position = UDim2.new(1, -92, 0.5, 0)
        statusPill.Size = UDim2.fromOffset(132, 26)
        statusPill.BackgroundColor3 = THEME.CardBg
        statusPill.BackgroundTransparency = 0.18
        statusPill.BorderSizePixel = 0
        statusPill.ZIndex = 12
        statusPill.Parent = header
        corner(statusPill, 999)
        stroke(statusPill, THEME.StatusRunning, 1, 0.4)

        local statusDot = Instance.new("Frame")
        statusDot.AnchorPoint = Vector2.new(0, 0.5)
        statusDot.Position = UDim2.new(0, 10, 0.5, 0)
        statusDot.Size = UDim2.fromOffset(8, 8)
        statusDot.BackgroundColor3 = THEME.StatusRunning
        statusDot.BorderSizePixel = 0
        statusDot.ZIndex = 13
        statusDot.Parent = statusPill
        corner(statusDot, 999)

        local statusTextLbl = Instance.new("TextLabel")
        statusTextLbl.Position = UDim2.fromOffset(24, 0)
        statusTextLbl.Size = UDim2.new(1, -30, 1, 0)
        statusTextLbl.BackgroundTransparency = 1
        statusTextLbl.Font = Enum.Font.GothamSemibold
        statusTextLbl.Text = "ONLINE • 0 Active"
        statusTextLbl.TextSize = 11
        statusTextLbl.TextColor3 = THEME.TextPrimary
        statusTextLbl.TextXAlignment = Enum.TextXAlignment.Left
        statusTextLbl.ZIndex = 13
        statusTextLbl.Parent = statusPill

        local function makeHeaderBtn(text, xOffset, hoverColor)
            local b = Instance.new("TextButton")
            b.AnchorPoint = Vector2.new(1, 0.5)
            b.Position = UDim2.new(1, xOffset, 0.5, 0)
            b.Size = UDim2.fromOffset(30, 30)
            b.BackgroundColor3 = THEME.CardElevated
            b.BackgroundTransparency = 0.25
            b.BorderSizePixel = 0
            b.Font = Enum.Font.GothamBold
            b.Text = text
            b.TextSize = 14
            b.TextColor3 = THEME.TextPrimary
            b.AutoButtonColor = false
            b.ZIndex = 13
            b.Parent = header
            corner(b, 8)
            stroke(b, THEME.BorderDim, 1, 0.35)
            b.MouseEnter:Connect(function()
                tween(b, 0.14, { BackgroundColor3 = hoverColor, BackgroundTransparency = 0.1 })
            end)
            b.MouseLeave:Connect(function()
                tween(b, 0.14, { BackgroundColor3 = THEME.CardElevated, BackgroundTransparency = 0.25 })
            end)
            return b
        end

        local minBtn = makeHeaderBtn("—", -48, THEME.NeonPurple)
        local closeBtn = makeHeaderBtn("✕", -12, THEME.StatusError)

        -- Body Container (Sidebar + Main Content)
        local body = Instance.new("Frame")
        body.Name = "Body"
        body.Position = UDim2.fromOffset(0, 56)
        body.Size = UDim2.new(1, 0, 1, -56)
        body.BackgroundTransparency = 1
        body.ZIndex = 5
        body.Parent = mainFrame

        -- Left Sidebar
        local sidebar = Instance.new("Frame")
        sidebar.Name = "Sidebar"
        sidebar.Size = UDim2.new(0, 208, 1, 0)
        sidebar.BackgroundColor3 = THEME.SidebarBg
        sidebar.BackgroundTransparency = 0.24
        sidebar.BorderSizePixel = 0
        sidebar.ZIndex = 6
        sidebar.Parent = body

        local sideDivider = Instance.new("Frame")
        sideDivider.AnchorPoint = Vector2.new(1, 0)
        sideDivider.Position = UDim2.fromScale(1, 0)
        sideDivider.Size = UDim2.new(0, 1, 1, 0)
        sideDivider.BackgroundColor3 = THEME.NeonPurple
        sideDivider.BackgroundTransparency = 0.55
        sideDivider.BorderSizePixel = 0
        sideDivider.ZIndex = 7
        sideDivider.Parent = sidebar

        local tabScroll = Instance.new("ScrollingFrame")
        tabScroll.Name = "TabList"
        tabScroll.Position = UDim2.fromOffset(0, 8)
        tabScroll.Size = UDim2.new(1, 0, 1, -52)
        tabScroll.BackgroundTransparency = 1
        tabScroll.BorderSizePixel = 0
        tabScroll.ScrollBarThickness = 3
        tabScroll.ScrollBarImageColor3 = THEME.NeonPurple
        tabScroll.ScrollBarImageTransparency = 0.45
        tabScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        tabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
        tabScroll.ZIndex = 7
        tabScroll.Parent = sidebar
        pad(tabScroll, 10, 10, 4, 8)

        local tabListLayout = Instance.new("UIListLayout")
        tabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        tabListLayout.Padding = UDim.new(0, 5)
        tabListLayout.Parent = tabScroll

        -- Sidebar Bottom Brand Footer
        local sideFooter = Instance.new("Frame")
        sideFooter.AnchorPoint = Vector2.new(0, 1)
        sideFooter.Position = UDim2.new(0, 10, 1, -8)
        sideFooter.Size = UDim2.new(1, -20, 0, 34)
        sideFooter.BackgroundColor3 = THEME.CardBg
        sideFooter.BackgroundTransparency = 0.28
        sideFooter.BorderSizePixel = 0
        sideFooter.ZIndex = 7
        sideFooter.Parent = sidebar
        corner(sideFooter, 10)
        stroke(sideFooter, THEME.BorderDim, 1, 0.45)

        local sideFooterLbl = Instance.new("TextLabel")
        sideFooterLbl.Size = UDim2.fromScale(1, 1)
        sideFooterLbl.BackgroundTransparency = 1
        sideFooterLbl.Font = Enum.Font.GothamSemibold
        sideFooterLbl.Text = "✦ OBII VAULT • " .. scriptVersion
        sideFooterLbl.TextSize = 11
        sideFooterLbl.TextColor3 = THEME.BrightViolet
        sideFooterLbl.ZIndex = 8
        sideFooterLbl.Parent = sideFooter

        -- Right Main Content Area
        local contentArea = Instance.new("Frame")
        contentArea.Name = "ContentArea"
        contentArea.Position = UDim2.fromOffset(208, 0)
        contentArea.Size = UDim2.new(1, -208, 1, 0)
        contentArea.BackgroundTransparency = 1
        contentArea.ClipsDescendants = true
        contentArea.ZIndex = 6
        contentArea.Parent = body

        -- Content Tab Banner Header
        local tabBanner = Instance.new("Frame")
        tabBanner.Name = "TabBanner"
        tabBanner.Position = UDim2.fromOffset(14, 10)
        tabBanner.Size = UDim2.new(1, -28, 0, 48)
        tabBanner.BackgroundColor3 = THEME.CardBg
        tabBanner.BackgroundTransparency = 0.25
        tabBanner.BorderSizePixel = 0
        tabBanner.ZIndex = 7
        tabBanner.Parent = contentArea
        corner(tabBanner, 12)
        stroke(tabBanner, THEME.NeonPurple, 1, 0.42)

        local bannerIcon = Instance.new("TextLabel")
        bannerIcon.Position = UDim2.fromOffset(12, 8)
        bannerIcon.Size = UDim2.fromOffset(32, 32)
        bannerIcon.BackgroundColor3 = THEME.NeonPurple
        bannerIcon.BackgroundTransparency = 0.72
        bannerIcon.Font = Enum.Font.GothamBold
        bannerIcon.Text = "✦"
        bannerIcon.TextSize = 16
        bannerIcon.TextColor3 = THEME.HoloCyan
        bannerIcon.ZIndex = 8
        bannerIcon.Parent = tabBanner
        corner(bannerIcon, 9)
        stroke(bannerIcon, THEME.HoloCyan, 1, 0.5)

        local bannerTitle = Instance.new("TextLabel")
        bannerTitle.Position = UDim2.fromOffset(54, 6)
        bannerTitle.Size = UDim2.new(1, -180, 0, 20)
        bannerTitle.BackgroundTransparency = 1
        bannerTitle.Font = Enum.Font.GothamBold
        bannerTitle.Text = "Home"
        bannerTitle.TextSize = 15
        bannerTitle.TextColor3 = THEME.TextPrimary
        bannerTitle.TextXAlignment = Enum.TextXAlignment.Left
        bannerTitle.ZIndex = 8
        bannerTitle.Parent = tabBanner

        local bannerSub = Instance.new("TextLabel")
        bannerSub.Position = UDim2.fromOffset(54, 26)
        bannerSub.Size = UDim2.new(1, -180, 0, 15)
        bannerSub.BackgroundTransparency = 1
        bannerSub.Font = Enum.Font.Gotham
        bannerSub.Text = "Cosmic Command Overview"
        bannerSub.TextSize = 11
        bannerSub.TextColor3 = THEME.TextSecondary
        bannerSub.TextXAlignment = Enum.TextXAlignment.Left
        bannerSub.ZIndex = 8
        bannerSub.Parent = tabBanner

        local pageContainer = Instance.new("Frame")
        pageContainer.Name = "Pages"
        pageContainer.Position = UDim2.fromOffset(0, 64)
        pageContainer.Size = UDim2.new(1, 0, 1, -64)
        pageContainer.BackgroundTransparency = 1
        pageContainer.ClipsDescendants = true
        pageContainer.ZIndex = 6
        pageContainer.Parent = contentArea

        -- Bottom-Right Resize Grip
        local resizeGrip = Instance.new("TextButton")
        resizeGrip.Name = "ResizeGrip"
        resizeGrip.AnchorPoint = Vector2.new(1, 1)
        resizeGrip.Position = UDim2.new(1, -4, 1, -4)
        resizeGrip.Size = UDim2.fromOffset(18, 18)
        resizeGrip.BackgroundTransparency = 1
        resizeGrip.Font = Enum.Font.GothamBold
        resizeGrip.Text = "◢"
        resizeGrip.TextSize = 12
        resizeGrip.TextColor3 = THEME.BrightViolet
        resizeGrip.TextTransparency = 0.35
        resizeGrip.ZIndex = 20
        resizeGrip.Parent = mainFrame

        -- Floating Minimized Logo Orb
        local floatBtn = Instance.new("TextButton")
        floatBtn.Name = "FloatingOrb"
        floatBtn.Position = UDim2.new(0, 24, 0.5, -30)
        floatBtn.Size = UDim2.fromOffset(58, 58)
        floatBtn.BackgroundColor3 = THEME.SpaceDeep
        floatBtn.BackgroundTransparency = 0.08
        floatBtn.Text = ""
        floatBtn.AutoButtonColor = false
        floatBtn.Visible = false
        floatBtn.ZIndex = 40
        floatBtn.Parent = screenGui
        corner(floatBtn, 999)

        local floatStroke = stroke(floatBtn, THEME.NeonPurple, 2, 0.1)
        local floatGrad = Instance.new("UIGradient")
        floatGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, THEME.BrightViolet),
            ColorSequenceKeypoint.new(0.5, THEME.HoloCyan),
            ColorSequenceKeypoint.new(1, THEME.NeonPurple),
        })
        floatGrad.Parent = floatStroke

        local floatRing = Instance.new("Frame")
        floatRing.AnchorPoint = Vector2.new(0.5, 0.5)
        floatRing.Position = UDim2.fromScale(0.5, 0.5)
        floatRing.Size = UDim2.fromScale(1.18, 0.36)
        floatRing.Rotation = -18
        floatRing.BackgroundTransparency = 1
        floatRing.ZIndex = 41
        floatRing.Parent = floatBtn
        corner(floatRing, 999)
        stroke(floatRing, THEME.HoloCyan, 1.4, 0.25)

        local floatImg = Instance.new("ImageLabel")
        floatImg.AnchorPoint = Vector2.new(0.5, 0.5)
        floatImg.Position = UDim2.fromScale(0.5, 0.5)
        floatImg.Size = UDim2.fromScale(0.76, 0.76)
        floatImg.BackgroundTransparency = 1
        floatImg.Image = logoId
        floatImg.ScaleType = Enum.ScaleType.Fit
        floatImg.ZIndex = 42
        floatImg.Parent = floatBtn
        corner(floatImg, 999)

        -- Notification Stack (Bottom Right)
        local notifyHolder = Instance.new("Frame")
        notifyHolder.Name = "Notifications"
        notifyHolder.AnchorPoint = Vector2.new(1, 1)
        notifyHolder.Position = UDim2.new(1, -16, 1, -16)
        notifyHolder.Size = UDim2.fromOffset(310, 420)
        notifyHolder.BackgroundTransparency = 1
        notifyHolder.ZIndex = 60
        notifyHolder.Parent = screenGui

        local notifyLayout = Instance.new("UIListLayout")
        notifyLayout.SortOrder = Enum.SortOrder.LayoutOrder
        notifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        notifyLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
        notifyLayout.Padding = UDim.new(0, 8)
        notifyLayout.Parent = notifyHolder

        -- Window State
        local windowState = {
            tabs = {},
            activeTab = nil,
            tabOrder = 0,
            activeToggleCount = 0,
            minimized = false,
            visible = true,
            targetScale = 1,
            toggles = {},
        }

        local function refreshActiveCounter()
            local count = 0
            for _, t in ipairs(windowState.toggles) do
                if t.Value == true then
                    count = count + 1
                end
            end
            windowState.activeToggleCount = count
            statusTextLbl.Text = string.format("ONLINE • %d Active", count)
        end

        -- Dragging for Main Window
        do
            local dragging = false
            local dragStart, startPos
            header.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    dragStart = input.Position
                    startPos = mainFrame.Position
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local delta = input.Position - dragStart
                    mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)
        end

        -- Resizing for Main Window
        do
            local resizing = false
            local resizeStart, startSize
            resizeGrip.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    resizing = true
                    resizeStart = input.Position
                    startSize = mainFrame.Size
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local delta = input.Position - resizeStart
                    local s = math.max(0.5, mainScale.Scale)
                    local newW = math.clamp(startSize.X.Offset + delta.X / s, 620, 1180)
                    local newH = math.clamp(startSize.Y.Offset + delta.Y / s, 400, 820)
                    mainFrame.Size = UDim2.fromOffset(newW, newH)
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    resizing = false
                end
            end)
        end

        -- Drag + Click for Floating Logo Orb
        do
            local dragging = false
            local dragStart, startPos
            local moved = false
            floatBtn.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    moved = false
                    dragStart = input.Position
                    startPos = floatBtn.Position
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local delta = input.Position - dragStart
                    if delta.Magnitude > 6 then
                        moved = true
                    end
                    floatBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    dragging = false
                    if not moved then
                        -- Restore main UI
                        windowState.minimized = false
                        windowState.visible = true
                        floatBtn.Visible = false
                        mainFrame.Visible = true
                        mainScale.Scale = windowState.targetScale * 0.92
                        tween(mainScale, 0.2, { Scale = windowState.targetScale }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    end
                end
            end)
        end

        -- Lightweight particle animation loop (pauses when hidden)
        task.spawn(function()
            local t = 0
            while screenGui and screenGui.Parent do
                if mainFrame.Visible then
                    t = t + 0.06
                    for _, st in ipairs(stars) do
                        st.y = st.y - st.speed
                        if st.y < 0.02 then
                            st.y = 0.98
                        end
                        st.frame.Position = UDim2.fromScale(st.x, st.y)
                        st.frame.BackgroundTransparency = 0.45 + 0.35 * math.sin(t * 2.2 + st.phase)
                    end
                    task.wait(0.06)
                else
                    task.wait(0.25)
                end
            end
        end)

        -- Public Window API
        local Win = {
            ScreenGui = screenGui,
            MainFrame = mainFrame,
            State = windowState,
        }

        function Win:Notify(nOpts)
            if _G.DisblesNotify == true or _G.DisableNotify == true then return end
            nOpts = nOpts or {}
            local nTitle = tostring(nOpts.Title or "OBII VAULT")
            local nContent = tostring(nOpts.Content or nOpts.Text or "")
            local dur = tonumber(nOpts.Duration) or 4.5

            local card = Instance.new("Frame")
            card.Size = UDim2.new(1, 0, 0, 74)
            card.BackgroundColor3 = THEME.SpaceDeep
            card.BackgroundTransparency = 0.08
            card.BorderSizePixel = 0
            card.ClipsDescendants = true
            card.ZIndex = 61
            card.Parent = notifyHolder
            corner(card, 12)
            stroke(card, THEME.NeonPurple, 1.3, 0.2)

            local icon = Instance.new("ImageLabel")
            icon.Position = UDim2.fromOffset(10, 12)
            icon.Size = UDim2.fromOffset(34, 34)
            icon.BackgroundTransparency = 1
            icon.Image = tostring(nOpts.Image or logoId)
            icon.ZIndex = 62
            icon.Parent = card
            corner(icon, 8)

            local tLbl = Instance.new("TextLabel")
            tLbl.Position = UDim2.fromOffset(52, 9)
            tLbl.Size = UDim2.new(1, -62, 0, 18)
            tLbl.BackgroundTransparency = 1
            tLbl.Font = Enum.Font.GothamBold
            tLbl.Text = nTitle
            tLbl.TextSize = 13
            tLbl.TextColor3 = THEME.HoloCyan
            tLbl.TextXAlignment = Enum.TextXAlignment.Left
            tLbl.TextTruncate = Enum.TextTruncate.AtEnd
            tLbl.ZIndex = 62
            tLbl.Parent = card

            local cLbl = Instance.new("TextLabel")
            cLbl.Position = UDim2.fromOffset(52, 27)
            cLbl.Size = UDim2.new(1, -62, 0, 36)
            cLbl.BackgroundTransparency = 1
            cLbl.Font = Enum.Font.Gotham
            cLbl.Text = nContent
            cLbl.TextSize = 11
            cLbl.TextWrapped = true
            cLbl.TextColor3 = THEME.TextPrimary
            cLbl.TextXAlignment = Enum.TextXAlignment.Left
            cLbl.TextYAlignment = Enum.TextYAlignment.Top
            cLbl.ZIndex = 62
            cLbl.Parent = card

            local bar = Instance.new("Frame")
            bar.AnchorPoint = Vector2.new(0, 1)
            bar.Position = UDim2.fromScale(0, 1)
            bar.Size = UDim2.new(1, 0, 0, 2)
            bar.BackgroundColor3 = THEME.HoloCyan
            bar.BorderSizePixel = 0
            bar.ZIndex = 63
            bar.Parent = card

            tween(bar, dur, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
            task.delay(dur, function()
                if card and card.Parent then
                    tween(card, 0.2, { BackgroundTransparency = 1 })
                    task.wait(0.22)
                    pcall(function() card:Destroy() end)
                end
            end)
        end

        local function setMinimized(state)
            windowState.minimized = state
            windowState.visible = not state
            if state then
                tween(mainScale, 0.16, { Scale = windowState.targetScale * 0.92 })
                task.delay(0.15, function()
                    if windowState.minimized then
                        mainFrame.Visible = false
                        floatBtn.Visible = true
                    end
                end)
            else
                floatBtn.Visible = false
                mainFrame.Visible = true
                mainScale.Scale = windowState.targetScale * 0.92
                tween(mainScale, 0.2, { Scale = windowState.targetScale }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            end
        end

        minBtn.MouseButton1Click:Connect(function()
            setMinimized(true)
        end)

        closeBtn.MouseButton1Click:Connect(function()
            windowState.visible = false
            windowState.minimized = false
            mainFrame.Visible = false
            floatBtn.Visible = false
            Win:Notify({
                Title = "OBII VAULT",
                Content = "Menu hidden. Press LeftControl to reopen.",
                Duration = 4,
            })
        end)

        UserInputService.InputBegan:Connect(function(input, gp)
            if not gp and input.KeyCode == keybind then
                if mainFrame.Visible then
                    setMinimized(true)
                else
                    setMinimized(false)
                end
            end
        end)

        function Win:SetUIScale(scale)
            scale = tonumber(scale) or 1
            windowState.targetScale = scale
            if mainFrame.Visible then
                tween(mainScale, 0.18, { Scale = scale })
            else
                mainScale.Scale = scale
            end
        end

        function Win:SetToggleButton(enabled)
            if enabled == false then
                floatBtn.Visible = false
            end
        end

        function Win:SetToggleButtonIcon(icon)
            if type(icon) == "string" and icon ~= "" then
                floatImg.Image = icon
            end
        end

        function Win:SelectTab(tabObj)
            if not tabObj or windowState.activeTab == tabObj then return end
            windowState.activeTab = tabObj

            for _, t in ipairs(windowState.tabs) do
                local isTarget = (t == tabObj)
                t.Page.Visible = isTarget
                if isTarget then
                    tween(t.Btn, 0.16, { BackgroundColor3 = THEME.NeonPurple, BackgroundTransparency = 0.65 })
                    tween(t.BtnStroke, 0.16, { Transparency = 0.15 })
                    tween(t.ActiveBar, 0.16, { BackgroundTransparency = 0, Size = UDim2.new(0, 3, 0, 20) })
                    t.BtnLabel.TextColor3 = THEME.TextPrimary
                    t.BtnIcon.TextColor3 = THEME.HoloCyan
                    t.PagePad.PaddingTop = UDim.new(0, 16)
                    tween(t.PagePad, 0.18, { PaddingTop = UDim.new(0, 6) })
                else
                    tween(t.Btn, 0.16, { BackgroundColor3 = THEME.CardBg, BackgroundTransparency = 0.65 })
                    tween(t.BtnStroke, 0.16, { Transparency = 0.78 })
                    tween(t.ActiveBar, 0.16, { BackgroundTransparency = 1, Size = UDim2.new(0, 3, 0, 8) })
                    t.BtnLabel.TextColor3 = THEME.TextSecondary
                    t.BtnIcon.TextColor3 = THEME.TextMuted
                end
            end

            bannerIcon.Text = tabObj.Glyph
            bannerTitle.Text = tabObj.Title
            bannerSub.Text = tabObj.Subtitle or ("OBII VAULT • " .. tabObj.Title)
        end

        function Win:MakeTab(tOpts)
            tOpts = tOpts or {}
            local rawTitle = tostring(tOpts.Title or tOpts.Name or "Tab")
            local cleanTitle = rawTitle:gsub("^Tab ", "")
            local aliasMap = {
                ["Farming"] = "Farm",
                ["Setting"] = "Settings",
                ["Info And Status"] = "Info",
                ["Quest And Item"] = "Quest & Item",
                ["Mirage And Race"] = "Mirage & Race",
                ["Stats And Esp"] = "Stats & ESP",
                ["Fruit And Raid"] = "Fruit & Raid",
                ["Miscellaneous"] = "Misc",
            }
            local displayTitle = aliasMap[cleanTitle] or cleanTitle
            local glyph = TAB_ICONS[displayTitle] or "✦"

            windowState.tabOrder = windowState.tabOrder + 1

            -- Sidebar Tab Button
            local btn = Instance.new("TextButton")
            btn.Name = "Tab_" .. displayTitle
            btn.LayoutOrder = windowState.tabOrder
            btn.Size = UDim2.new(1, 0, 0, 34)
            btn.BackgroundColor3 = THEME.CardBg
            btn.BackgroundTransparency = 0.65
            btn.BorderSizePixel = 0
            btn.Text = ""
            btn.AutoButtonColor = false
            btn.ZIndex = 8
            btn.Parent = tabScroll
            corner(btn, 9)

            local btnStroke = stroke(btn, THEME.NeonPurple, 1, 0.78)

            local activeBar = Instance.new("Frame")
            activeBar.AnchorPoint = Vector2.new(0, 0.5)
            activeBar.Position = UDim2.new(0, 3, 0.5, 0)
            activeBar.Size = UDim2.new(0, 3, 0, 8)
            activeBar.BackgroundColor3 = THEME.HoloCyan
            activeBar.BackgroundTransparency = 1
            activeBar.BorderSizePixel = 0
            activeBar.ZIndex = 9
            activeBar.Parent = btn
            corner(activeBar, 99)

            local btnIcon = Instance.new("TextLabel")
            btnIcon.Position = UDim2.fromOffset(11, 0)
            btnIcon.Size = UDim2.new(0, 22, 1, 0)
            btnIcon.BackgroundTransparency = 1
            btnIcon.Font = Enum.Font.GothamBold
            btnIcon.Text = glyph
            btnIcon.TextSize = 13
            btnIcon.TextColor3 = THEME.TextMuted
            btnIcon.ZIndex = 9
            btnIcon.Parent = btn

            local btnLabel = Instance.new("TextLabel")
            btnLabel.Position = UDim2.fromOffset(35, 0)
            btnLabel.Size = UDim2.new(1, -42, 1, 0)
            btnLabel.BackgroundTransparency = 1
            btnLabel.Font = Enum.Font.GothamSemibold
            btnLabel.Text = displayTitle
            btnLabel.TextSize = 12
            btnLabel.TextColor3 = THEME.TextSecondary
            btnLabel.TextXAlignment = Enum.TextXAlignment.Left
            btnLabel.TextTruncate = Enum.TextTruncate.AtEnd
            btnLabel.ZIndex = 9
            btnLabel.Parent = btn

            -- Dedicated Isolated Scrolling Page
            local page = Instance.new("ScrollingFrame")
            page.Name = "Page_" .. displayTitle
            page.Size = UDim2.fromScale(1, 1)
            page.BackgroundTransparency = 1
            page.BorderSizePixel = 0
            page.Visible = false
            page.ScrollBarThickness = 4
            page.ScrollBarImageColor3 = THEME.NeonPurple
            page.ScrollBarImageTransparency = 0.35
            page.AutomaticCanvasSize = Enum.AutomaticSize.Y
            page.CanvasSize = UDim2.new(0, 0, 0, 0)
            page.ZIndex = 7
            page.Parent = pageContainer

            local pagePad = pad(page, 14, 14, 6, 16)
            local pageLayout = Instance.new("UIListLayout")
            pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
            pageLayout.Padding = UDim.new(0, 10)
            pageLayout.Parent = page

            local tabObj = {
                Title = displayTitle,
                Subtitle = tOpts.Subtitle,
                Glyph = glyph,
                Btn = btn,
                BtnStroke = btnStroke,
                ActiveBar = activeBar,
                BtnIcon = btnIcon,
                BtnLabel = btnLabel,
                Page = page,
                PagePad = pagePad,
                Raw = page,
            }

            btn.MouseEnter:Connect(function()
                if windowState.activeTab ~= tabObj then
                    tween(btn, 0.12, { BackgroundTransparency = 0.4 })
                end
            end)
            btn.MouseLeave:Connect(function()
                if windowState.activeTab ~= tabObj then
                    tween(btn, 0.12, { BackgroundTransparency = 0.65 })
                end
            end)
            btn.MouseButton1Click:Connect(function()
                Win:SelectTab(tabObj)
            end)

            table.insert(windowState.tabs, tabObj)
            if #windowState.tabs == 1 then
                Win:SelectTab(tabObj)
            end

            -- Section / Control Builder inside this isolated tab
            local currentContainer = nil
            local sectionOrder = 0

            local function getContainer()
                if not currentContainer then
                    tabObj:AddSection(displayTitle)
                end
                return currentContainer
            end

            function tabObj:AddSection(secTitle)
                if type(secTitle) == "table" then
                    secTitle = secTitle.Name or secTitle.Title or displayTitle
                end
                secTitle = tostring(secTitle or displayTitle)
                sectionOrder = sectionOrder + 1

                local card = Instance.new("Frame")
                card.Name = "Section_" .. secTitle
                card.LayoutOrder = sectionOrder
                card.Size = UDim2.new(1, 0, 0, 0)
                card.AutomaticSize = Enum.AutomaticSize.Y
                card.BackgroundColor3 = THEME.CardBg
                card.BackgroundTransparency = 0.22
                card.BorderSizePixel = 0
                card.ZIndex = 8
                card.Parent = page
                corner(card, 12)
                stroke(card, THEME.BorderDim, 1, 0.35)

                local cardLayout = Instance.new("UIListLayout")
                cardLayout.SortOrder = Enum.SortOrder.LayoutOrder
                cardLayout.Padding = UDim.new(0, 6)
                cardLayout.Parent = card
                pad(card, 12, 12, 10, 12)

                local secHead = Instance.new("TextButton")
                secHead.Name = "SectionHeader"
                secHead.LayoutOrder = 0
                secHead.Size = UDim2.new(1, 0, 0, 26)
                secHead.BackgroundTransparency = 1
                secHead.Text = ""
                secHead.AutoButtonColor = false
                secHead.ZIndex = 9
                secHead.Parent = card

                local accent = Instance.new("Frame")
                accent.AnchorPoint = Vector2.new(0, 0.5)
                accent.Position = UDim2.new(0, 0, 0.5, 0)
                accent.Size = UDim2.fromOffset(3, 16)
                accent.BackgroundColor3 = THEME.HoloCyan
                accent.BorderSizePixel = 0
                accent.ZIndex = 10
                accent.Parent = secHead
                corner(accent, 99)

                local secLbl = Instance.new("TextLabel")
                secLbl.Position = UDim2.fromOffset(10, 0)
                secLbl.Size = UDim2.new(1, -34, 1, 0)
                secLbl.BackgroundTransparency = 1
                secLbl.Font = Enum.Font.GothamBold
                secLbl.Text = secTitle
                secLbl.TextSize = 13
                secLbl.TextColor3 = THEME.BrightViolet
                secLbl.TextXAlignment = Enum.TextXAlignment.Left
                secLbl.ZIndex = 10
                secLbl.Parent = secHead

                local chevron = Instance.new("TextLabel")
                chevron.AnchorPoint = Vector2.new(1, 0.5)
                chevron.Position = UDim2.new(1, -2, 0.5, 0)
                chevron.Size = UDim2.fromOffset(20, 20)
                chevron.BackgroundTransparency = 1
                chevron.Font = Enum.Font.GothamBold
                chevron.Text = "▾"
                chevron.TextSize = 12
                chevron.TextColor3 = THEME.TextSecondary
                chevron.ZIndex = 10
                chevron.Parent = secHead

                local itemsBox = Instance.new("Frame")
                itemsBox.Name = "Items"
                itemsBox.LayoutOrder = 1
                itemsBox.Size = UDim2.new(1, 0, 0, 0)
                itemsBox.AutomaticSize = Enum.AutomaticSize.Y
                itemsBox.BackgroundTransparency = 1
                itemsBox.ZIndex = 9
                itemsBox.Parent = card

                local itemsLayout = Instance.new("UIListLayout")
                itemsLayout.SortOrder = Enum.SortOrder.LayoutOrder
                itemsLayout.Padding = UDim.new(0, 6)
                itemsLayout.Parent = itemsBox

                local collapsed = false
                secHead.MouseButton1Click:Connect(function()
                    collapsed = not collapsed
                    itemsBox.Visible = not collapsed
                    chevron.Text = collapsed and "▸" or "▾"
                end)

                currentContainer = {
                    Box = itemsBox,
                    Count = 0,
                }
                return currentContainer
            end

            function tabObj:AddParagraph(a, b)
                local pOpts
                if type(a) == "table" then
                    pOpts = a
                else
                    pOpts = { Name = tostring(a or ""), Content = tostring(b or "") }
                end
                local c = getContainer()
                c.Count = c.Count + 1

                local row = Instance.new("Frame")
                row.LayoutOrder = c.Count
                row.Size = UDim2.new(1, 0, 0, 0)
                row.AutomaticSize = Enum.AutomaticSize.Y
                row.BackgroundColor3 = THEME.ControlBg
                row.BackgroundTransparency = 0.25
                row.BorderSizePixel = 0
                row.ZIndex = 10
                row.Parent = c.Box
                corner(row, 9)
                stroke(row, THEME.BorderDim, 1, 0.55)
                pad(row, 11, 11, 8, 8)

                local rl = Instance.new("UIListLayout")
                rl.SortOrder = Enum.SortOrder.LayoutOrder
                rl.Padding = UDim.new(0, 2)
                rl.Parent = row

                local title = tostring(pOpts.Title or pOpts.Name or "Status")
                local bodyText = tostring(pOpts.Content or pOpts.Desc or pOpts.Description or "")

                local tLbl = Instance.new("TextLabel")
                tLbl.LayoutOrder = 1
                tLbl.Size = UDim2.new(1, 0, 0, 0)
                tLbl.AutomaticSize = Enum.AutomaticSize.Y
                tLbl.BackgroundTransparency = 1
                tLbl.Font = Enum.Font.GothamSemibold
                tLbl.Text = title
                tLbl.TextSize = 12
                tLbl.TextWrapped = true
                tLbl.TextColor3 = THEME.HoloCyan
                tLbl.TextXAlignment = Enum.TextXAlignment.Left
                tLbl.ZIndex = 11
                tLbl.Parent = row

                local dLbl = Instance.new("TextLabel")
                dLbl.LayoutOrder = 2
                dLbl.Size = UDim2.new(1, 0, 0, 0)
                dLbl.AutomaticSize = Enum.AutomaticSize.Y
                dLbl.BackgroundTransparency = 1
                dLbl.Font = Enum.Font.Gotham
                dLbl.Text = bodyText
                dLbl.TextSize = 11
                dLbl.TextWrapped = true
                dLbl.Visible = bodyText ~= ""
                dLbl.TextColor3 = THEME.TextSecondary
                dLbl.TextXAlignment = Enum.TextXAlignment.Left
                dLbl.ZIndex = 11
                dLbl.Parent = row

                local api = {}
                function api:Set(text)
                    local s = tostring(text or "")
                    dLbl.Text = s
                    dLbl.Visible = s ~= ""
                end
                function api:SetDesc(text)
                    api:Set(text)
                end
                function api:SetTitle(text)
                    tLbl.Text = tostring(text or "")
                end
                return api
            end

            function tabObj:AddToggle(tOpts2)
                tOpts2 = tOpts2 or {}
                local c = getContainer()
                c.Count = c.Count + 1

                local name = tostring(tOpts2.Name or tOpts2.Title or "Toggle")
                local desc = tostring(tOpts2.Description or tOpts2.Desc or "")
                local state = tOpts2.Default == true
                local cb = tOpts2.Callback

                local row = Instance.new("TextButton")
                row.LayoutOrder = c.Count
                row.Size = UDim2.new(1, 0, 0, 0)
                row.AutomaticSize = Enum.AutomaticSize.Y
                row.BackgroundColor3 = THEME.ControlBg
                row.BackgroundTransparency = 0.2
                row.BorderSizePixel = 0
                row.Text = ""
                row.AutoButtonColor = false
                row.ZIndex = 10
                row.Parent = c.Box
                corner(row, 9)
                local rowStroke = stroke(row, THEME.BorderDim, 1, 0.5)
                pad(row, 11, 11, 8, 8)

                local leftCol = Instance.new("Frame")
                leftCol.Size = UDim2.new(1, -132, 0, 0)
                leftCol.AutomaticSize = Enum.AutomaticSize.Y
                leftCol.BackgroundTransparency = 1
                leftCol.ZIndex = 11
                leftCol.Parent = row

                local ll = Instance.new("UIListLayout")
                ll.SortOrder = Enum.SortOrder.LayoutOrder
                ll.Padding = UDim.new(0, 2)
                ll.Parent = leftCol

                local nameLbl = Instance.new("TextLabel")
                nameLbl.LayoutOrder = 1
                nameLbl.Size = UDim2.new(1, 0, 0, 18)
                nameLbl.BackgroundTransparency = 1
                nameLbl.Font = Enum.Font.GothamSemibold
                nameLbl.Text = name
                nameLbl.TextSize = 12
                nameLbl.TextColor3 = THEME.TextPrimary
                nameLbl.TextXAlignment = Enum.TextXAlignment.Left
                nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
                nameLbl.ZIndex = 11
                nameLbl.Parent = leftCol

                local descLbl = Instance.new("TextLabel")
                descLbl.LayoutOrder = 2
                descLbl.Size = UDim2.new(1, 0, 0, 0)
                descLbl.AutomaticSize = Enum.AutomaticSize.Y
                descLbl.BackgroundTransparency = 1
                descLbl.Font = Enum.Font.Gotham
                descLbl.Text = desc
                descLbl.TextSize = 11
                descLbl.TextWrapped = true
                descLbl.Visible = desc ~= ""
                descLbl.TextColor3 = THEME.TextSecondary
                descLbl.TextXAlignment = Enum.TextXAlignment.Left
                descLbl.ZIndex = 11
                descLbl.Parent = leftCol

                -- Status Badge (OFF / ON / RUNNING / WAITING / ERROR)
                local badge = Instance.new("TextLabel")
                badge.AnchorPoint = Vector2.new(1, 0.5)
                badge.Position = UDim2.new(1, -54, 0.5, 0)
                badge.Size = UDim2.fromOffset(66, 20)
                badge.BackgroundColor3 = THEME.StatusOff
                badge.BackgroundTransparency = 0.72
                badge.Font = Enum.Font.GothamBold
                badge.Text = state and "ON" or "OFF"
                badge.TextSize = 10
                badge.TextColor3 = state and THEME.BrightViolet or THEME.TextMuted
                badge.ZIndex = 11
                badge.Parent = row
                corner(badge, 999)
                local badgeStroke = stroke(badge, THEME.StatusOff, 1, 0.45)

                -- Toggle Switch Pill
                local track = Instance.new("Frame")
                track.AnchorPoint = Vector2.new(1, 0.5)
                track.Position = UDim2.new(1, -2, 0.5, 0)
                track.Size = UDim2.fromOffset(44, 22)
                track.BackgroundColor3 = state and THEME.NeonPurple or Color3.fromRGB(36, 33, 66)
                track.BorderSizePixel = 0
                track.ZIndex = 11
                track.Parent = row
                corner(track, 999)
                local trackStroke = stroke(track, state and THEME.BrightViolet or THEME.BorderDim, 1, 0.25)

                local knob = Instance.new("Frame")
                knob.AnchorPoint = Vector2.new(0, 0.5)
                knob.Position = state and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
                knob.Size = UDim2.fromOffset(16, 16)
                knob.BackgroundColor3 = Color3.fromRGB(248, 246, 255)
                knob.BorderSizePixel = 0
                knob.ZIndex = 12
                knob.Parent = track
                corner(knob, 999)

                local api = { Value = state, Status = state and "ON" or "OFF" }
                table.insert(windowState.toggles, api)

                local function applyBadge(statusStr)
                    local st = tostring(statusStr or (api.Value and "ON" or "OFF")):upper()
                    api.Status = st
                    badge.Text = st
                    local col = THEME.StatusOff
                    if st == "ON" then col = THEME.StatusOn
                    elseif st == "RUNNING" then col = THEME.StatusRunning
                    elseif st == "WAITING" then col = THEME.StatusWaiting
                    elseif st == "ERROR" then col = THEME.StatusError
                    end
                    badge.BackgroundColor3 = col
                    badge.TextColor3 = (st == "OFF") and THEME.TextMuted or col
                    badgeStroke.Color = col
                end

                local function updateVisual(val)
                    api.Value = val == true
                    if api.Value then
                        tween(track, 0.16, { BackgroundColor3 = THEME.NeonPurple })
                        tween(trackStroke, 0.16, { Color = THEME.HoloCyan })
                        tween(knob, 0.16, { Position = UDim2.new(1, -19, 0.5, 0) })
                        tween(rowStroke, 0.16, { Color = THEME.NeonPurple, Transparency = 0.2 })
                        if api.Status == "OFF" then applyBadge("ON") end
                    else
                        tween(track, 0.16, { BackgroundColor3 = Color3.fromRGB(36, 33, 66) })
                        tween(trackStroke, 0.16, { Color = THEME.BorderDim })
                        tween(knob, 0.16, { Position = UDim2.new(0, 3, 0.5, 0) })
                        tween(rowStroke, 0.16, { Color = THEME.BorderDim, Transparency = 0.5 })
                        applyBadge("OFF")
                    end
                    refreshActiveCounter()
                end

                local function runCallback(val)
                    if type(cb) ~= "function" then return end
                    task.spawn(function()
                        local ok, err = pcall(cb, val)
                        if not ok then
                            applyBadge("ERROR")
                            warn("[OBII VAULT][Toggle:" .. name .. "] " .. tostring(err))
                        end
                    end)
                end

                function api:Set(val, silent)
                    local b = val == true
                    local changed = (b ~= api.Value)
                    updateVisual(b)
                    if changed and not silent then
                        runCallback(b)
                    end
                end
                function api:SetValue(val, silent) api:Set(val, silent) end
                function api:SetStage(val, silent) api:Set(val, silent) end
                function api:Update(val, silent) api:Set(val, silent) end
                function api:GetValue() return api.Value end
                function api:SetStatus(st) applyBadge(st) end
                function api:SetDesc(text)
                    local s = tostring(text or "")
                    descLbl.Text = s
                    descLbl.Visible = s ~= ""
                end

                row.MouseEnter:Connect(function()
                    tween(row, 0.12, { BackgroundColor3 = THEME.ControlHover })
                end)
                row.MouseLeave:Connect(function()
                    tween(row, 0.12, { BackgroundColor3 = THEME.ControlBg })
                end)
                row.MouseButton1Click:Connect(function()
                    api:Set(not api.Value, false)
                end)

                -- Initialize default state
                if state then
                    refreshActiveCounter()
                    runCallback(true)
                end

                return api
            end

            function tabObj:AddButton(bOpts)
                bOpts = bOpts or {}
                local c = getContainer()
                c.Count = c.Count + 1

                local name = tostring(bOpts.Name or bOpts.Title or "Button")
                local desc = tostring(bOpts.Description or bOpts.Desc or "")
                local cb = bOpts.Callback

                local btn = Instance.new("TextButton")
                btn.LayoutOrder = c.Count
                btn.Size = UDim2.new(1, 0, 0, 0)
                btn.AutomaticSize = Enum.AutomaticSize.Y
                btn.BackgroundColor3 = THEME.ControlBg
                btn.BackgroundTransparency = 0.15
                btn.BorderSizePixel = 0
                btn.Text = ""
                btn.AutoButtonColor = false
                btn.ZIndex = 10
                btn.Parent = c.Box
                corner(btn, 9)
                local bStroke = stroke(btn, THEME.NeonPurple, 1, 0.45)
                pad(btn, 11, 11, 8, 8)

                local leftCol = Instance.new("Frame")
                leftCol.Size = UDim2.new(1, -64, 0, 0)
                leftCol.AutomaticSize = Enum.AutomaticSize.Y
                leftCol.BackgroundTransparency = 1
                leftCol.ZIndex = 11
                leftCol.Parent = btn

                local ll = Instance.new("UIListLayout")
                ll.SortOrder = Enum.SortOrder.LayoutOrder
                ll.Padding = UDim.new(0, 2)
                ll.Parent = leftCol

                local nameLbl = Instance.new("TextLabel")
                nameLbl.LayoutOrder = 1
                nameLbl.Size = UDim2.new(1, 0, 0, 18)
                nameLbl.BackgroundTransparency = 1
                nameLbl.Font = Enum.Font.GothamSemibold
                nameLbl.Text = name
                nameLbl.TextSize = 12
                nameLbl.TextColor3 = THEME.TextPrimary
                nameLbl.TextXAlignment = Enum.TextXAlignment.Left
                nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
                nameLbl.ZIndex = 11
                nameLbl.Parent = leftCol

                local descLbl = Instance.new("TextLabel")
                descLbl.LayoutOrder = 2
                descLbl.Size = UDim2.new(1, 0, 0, 0)
                descLbl.AutomaticSize = Enum.AutomaticSize.Y
                descLbl.BackgroundTransparency = 1
                descLbl.Font = Enum.Font.Gotham
                descLbl.Text = desc
                descLbl.TextSize = 11
                descLbl.TextWrapped = true
                descLbl.Visible = desc ~= ""
                descLbl.TextColor3 = THEME.TextSecondary
                descLbl.TextXAlignment = Enum.TextXAlignment.Left
                descLbl.ZIndex = 11
                descLbl.Parent = leftCol

                local actionPill = Instance.new("TextLabel")
                actionPill.AnchorPoint = Vector2.new(1, 0.5)
                actionPill.Position = UDim2.new(1, -2, 0.5, 0)
                actionPill.Size = UDim2.fromOffset(54, 22)
                actionPill.BackgroundColor3 = THEME.NeonPurple
                actionPill.BackgroundTransparency = 0.65
                actionPill.Font = Enum.Font.GothamBold
                actionPill.Text = "RUN ▸"
                actionPill.TextSize = 10
                actionPill.TextColor3 = THEME.HoloCyan
                actionPill.ZIndex = 11
                actionPill.Parent = btn
                corner(actionPill, 7)
                stroke(actionPill, THEME.NeonPurple, 1, 0.3)

                btn.MouseEnter:Connect(function()
                    tween(btn, 0.12, { BackgroundColor3 = THEME.ControlHover })
                    tween(bStroke, 0.12, { Transparency = 0.15, Color = THEME.HoloCyan })
                end)
                btn.MouseLeave:Connect(function()
                    tween(btn, 0.12, { BackgroundColor3 = THEME.ControlBg })
                    tween(bStroke, 0.12, { Transparency = 0.45, Color = THEME.NeonPurple })
                end)
                btn.MouseButton1Click:Connect(function()
                    tween(actionPill, 0.08, { BackgroundTransparency = 0.25 })
                    task.delay(0.12, function()
                        tween(actionPill, 0.14, { BackgroundTransparency = 0.65 })
                    end)
                    if type(cb) == "function" then
                        task.spawn(function()
                            local ok, err = pcall(cb)
                            if not ok then
                                warn("[OBII VAULT][Button:" .. name .. "] " .. tostring(err))
                            end
                        end)
                    end
                end)

                local api = {}
                function api:SetTitle(t) nameLbl.Text = tostring(t or "") end
                function api:SetDesc(t)
                    local s = tostring(t or "")
                    descLbl.Text = s
                    descLbl.Visible = s ~= ""
                end
                return api
            end

            function tabObj:AddSlider(sOpts)
                sOpts = sOpts or {}
                local c = getContainer()
                c.Count = c.Count + 1

                local name = tostring(sOpts.Name or sOpts.Title or "Slider")
                local desc = tostring(sOpts.Description or sOpts.Desc or "")
                local minV = tonumber(sOpts.Min) or 0
                local maxV = tonumber(sOpts.Max) or 100
                if maxV <= minV then maxV = minV + 1 end
                local step = tonumber(sOpts.Increment) or 1
                local defV = tonumber(sOpts.Default) or minV
                local cb = sOpts.Callback

                local function snap(val)
                    val = math.clamp(val, minV, maxV)
                    if step > 0 then
                        val = minV + math.floor(((val - minV) / step) + 0.5) * step
                        val = math.clamp(val, minV, maxV)
                    end
                    if step >= 1 then
                        val = math.floor(val + 0.5)
                    else
                        val = math.floor(val * 100 + 0.5) / 100
                    end
                    return val
                end

                local curV = snap(defV)

                local box = Instance.new("Frame")
                box.LayoutOrder = c.Count
                box.Size = UDim2.new(1, 0, 0, 0)
                box.AutomaticSize = Enum.AutomaticSize.Y
                box.BackgroundColor3 = THEME.ControlBg
                box.BackgroundTransparency = 0.2
                box.BorderSizePixel = 0
                box.ZIndex = 10
                box.Parent = c.Box
                corner(box, 9)
                stroke(box, THEME.BorderDim, 1, 0.5)
                pad(box, 11, 11, 8, 10)

                local bl = Instance.new("UIListLayout")
                bl.SortOrder = Enum.SortOrder.LayoutOrder
                bl.Padding = UDim.new(0, 6)
                bl.Parent = box

                local topRow = Instance.new("Frame")
                topRow.LayoutOrder = 1
                topRow.Size = UDim2.new(1, 0, 0, 20)
                topRow.BackgroundTransparency = 1
                topRow.ZIndex = 11
                topRow.Parent = box

                local nameLbl = Instance.new("TextLabel")
                nameLbl.Size = UDim2.new(1, -68, 1, 0)
                nameLbl.BackgroundTransparency = 1
                nameLbl.Font = Enum.Font.GothamSemibold
                nameLbl.Text = name
                nameLbl.TextSize = 12
                nameLbl.TextColor3 = THEME.TextPrimary
                nameLbl.TextXAlignment = Enum.TextXAlignment.Left
                nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
                nameLbl.ZIndex = 11
                nameLbl.Parent = topRow

                local valBox = Instance.new("TextBox")
                valBox.AnchorPoint = Vector2.new(1, 0.5)
                valBox.Position = UDim2.new(1, 0, 0.5, 0)
                valBox.Size = UDim2.fromOffset(58, 20)
                valBox.BackgroundColor3 = THEME.SpaceDeep
                valBox.BackgroundTransparency = 0.15
                valBox.Font = Enum.Font.GothamBold
                valBox.Text = tostring(curV)
                valBox.TextSize = 11
                valBox.TextColor3 = THEME.HoloCyan
                valBox.ClearTextOnFocus = false
                valBox.ZIndex = 11
                valBox.Parent = topRow
                corner(valBox, 6)
                stroke(valBox, THEME.NeonPurple, 1, 0.4)

                local descLbl = Instance.new("TextLabel")
                descLbl.LayoutOrder = 2
                descLbl.Size = UDim2.new(1, 0, 0, 0)
                descLbl.AutomaticSize = Enum.AutomaticSize.Y
                descLbl.BackgroundTransparency = 1
                descLbl.Font = Enum.Font.Gotham
                descLbl.Text = desc
                descLbl.TextSize = 11
                descLbl.TextWrapped = true
                descLbl.Visible = desc ~= ""
                descLbl.TextColor3 = THEME.TextSecondary
                descLbl.TextXAlignment = Enum.TextXAlignment.Left
                descLbl.ZIndex = 11
                descLbl.Parent = box

                local barHit = Instance.new("TextButton")
                barHit.LayoutOrder = 3
                barHit.Size = UDim2.new(1, 0, 0, 18)
                barHit.BackgroundTransparency = 1
                barHit.Text = ""
                barHit.AutoButtonColor = false
                barHit.ZIndex = 11
                barHit.Parent = box

                local track = Instance.new("Frame")
                track.AnchorPoint = Vector2.new(0, 0.5)
                track.Position = UDim2.new(0, 0, 0.5, 0)
                track.Size = UDim2.new(1, 0, 0, 6)
                track.BackgroundColor3 = Color3.fromRGB(36, 32, 68)
                track.BorderSizePixel = 0
                track.ZIndex = 11
                track.Parent = barHit
                corner(track, 999)

                local fill = Instance.new("Frame")
                fill.Size = UDim2.new((curV - minV) / (maxV - minV), 0, 1, 0)
                fill.BackgroundColor3 = THEME.NeonPurple
                fill.BorderSizePixel = 0
                fill.ZIndex = 12
                fill.Parent = track
                corner(fill, 999)

                local fGrad = Instance.new("UIGradient")
                fGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, THEME.NeonPurple),
                    ColorSequenceKeypoint.new(1, THEME.HoloCyan),
                })
                fGrad.Parent = fill

                local knob = Instance.new("Frame")
                knob.AnchorPoint = Vector2.new(0.5, 0.5)
                knob.Position = UDim2.new((curV - minV) / (maxV - minV), 0, 0.5, 0)
                knob.Size = UDim2.fromOffset(14, 14)
                knob.BackgroundColor3 = THEME.TextPrimary
                knob.BorderSizePixel = 0
                knob.ZIndex = 13
                knob.Parent = track
                corner(knob, 999)
                stroke(knob, THEME.HoloCyan, 1.5, 0.1)

                local api = { Value = curV }

                local function setSlider(val, silent)
                    val = snap(tonumber(val) or curV)
                    curV = val
                    api.Value = val
                    local pct = (val - minV) / (maxV - minV)
                    fill.Size = UDim2.new(pct, 0, 1, 0)
                    knob.Position = UDim2.new(pct, 0, 0.5, 0)
                    valBox.Text = tostring(val)
                    if not silent and type(cb) == "function" then
                        task.spawn(function()
                            pcall(cb, val)
                        end)
                    end
                end

                local sliding = false
                local function updateFromX(x)
                    local absPos = track.AbsolutePosition.X
                    local absSize = math.max(1, track.AbsoluteSize.X)
                    local pct = math.clamp((x - absPos) / absSize, 0, 1)
                    setSlider(minV + pct * (maxV - minV), false)
                end

                barHit.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        sliding = true
                        updateFromX(input.Position.X)
                    end
                end)
                UserInputService.InputChanged:Connect(function(input)
                    if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        updateFromX(input.Position.X)
                    end
                end)
                UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        sliding = false
                    end
                end)

                valBox.FocusLost:Connect(function()
                    local num = tonumber(valBox.Text)
                    if num then
                        setSlider(num, false)
                    else
                        valBox.Text = tostring(curV)
                    end
                end)

                function api:Set(val, silent) setSlider(val, silent) end
                function api:SetValue(val, silent) setSlider(val, silent) end
                function api:GetValue() return curV end
                function api:SetDesc(t)
                    local s = tostring(t or "")
                    descLbl.Text = s
                    descLbl.Visible = s ~= ""
                end

                if sOpts.Default ~= nil and type(cb) == "function" then
                    task.spawn(function() pcall(cb, curV) end)
                end

                return api
            end

            function tabObj:AddDropdown(dOpts)
                dOpts = dOpts or {}
                local c = getContainer()
                c.Count = c.Count + 1

                local name = tostring(dOpts.Name or dOpts.Title or "Dropdown")
                local desc = tostring(dOpts.Description or dOpts.Desc or "")
                local isMulti = (dOpts.Multi == true) or (dOpts.MultiSelect == true)
                local cb = dOpts.Callback

                local optionsList = {}
                local function loadOptions(src)
                    optionsList = {}
                    if type(src) == "table" then
                        if #src > 0 then
                            for _, item in ipairs(src) do
                                table.insert(optionsList, tostring(item))
                            end
                        else
                            for k, _ in pairs(src) do
                                table.insert(optionsList, tostring(k))
                            end
                            table.sort(optionsList)
                        end
                    end
                end
                loadOptions(dOpts.Options or dOpts.Values or {})

                local selectedSingle = nil
                local selectedMulti = {}

                if isMulti then
                    if type(dOpts.Default) == "table" then
                        for k, val in pairs(dOpts.Default) do
                            if type(k) == "number" then
                                selectedMulti[tostring(val)] = true
                            elseif val == true then
                                selectedMulti[tostring(k)] = true
                            end
                        end
                    end
                else
                    if dOpts.Default ~= nil and type(dOpts.Default) ~= "table" then
                        selectedSingle = tostring(dOpts.Default)
                    end
                end

                local box = Instance.new("Frame")
                box.LayoutOrder = c.Count
                box.Size = UDim2.new(1, 0, 0, 0)
                box.AutomaticSize = Enum.AutomaticSize.Y
                box.BackgroundColor3 = THEME.ControlBg
                box.BackgroundTransparency = 0.2
                box.BorderSizePixel = 0
                box.ClipsDescendants = true
                box.ZIndex = 10
                box.Parent = c.Box
                corner(box, 9)
                local boxStroke = stroke(box, THEME.BorderDim, 1, 0.5)
                pad(box, 11, 11, 8, 8)

                local bl = Instance.new("UIListLayout")
                bl.SortOrder = Enum.SortOrder.LayoutOrder
                bl.Padding = UDim.new(0, 6)
                bl.Parent = box

                local headBtn = Instance.new("TextButton")
                headBtn.LayoutOrder = 1
                headBtn.Size = UDim2.new(1, 0, 0, 24)
                headBtn.BackgroundTransparency = 1
                headBtn.Text = ""
                headBtn.AutoButtonColor = false
                headBtn.ZIndex = 11
                headBtn.Parent = box

                local nameLbl = Instance.new("TextLabel")
                nameLbl.Size = UDim2.new(0.48, 0, 1, 0)
                nameLbl.BackgroundTransparency = 1
                nameLbl.Font = Enum.Font.GothamSemibold
                nameLbl.Text = name
                nameLbl.TextSize = 12
                nameLbl.TextColor3 = THEME.TextPrimary
                nameLbl.TextXAlignment = Enum.TextXAlignment.Left
                nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
                nameLbl.ZIndex = 11
                nameLbl.Parent = headBtn

                local valuePill = Instance.new("Frame")
                valuePill.AnchorPoint = Vector2.new(1, 0.5)
                valuePill.Position = UDim2.new(1, 0, 0.5, 0)
                valuePill.Size = UDim2.new(0.5, -4, 0, 24)
                valuePill.BackgroundColor3 = THEME.SpaceDeep
                valuePill.BackgroundTransparency = 0.15
                valuePill.BorderSizePixel = 0
                valuePill.ZIndex = 11
                valuePill.Parent = headBtn
                corner(valuePill, 7)
                stroke(valuePill, THEME.NeonPurple, 1, 0.45)

                local valueLbl = Instance.new("TextLabel")
                valueLbl.Position = UDim2.fromOffset(8, 0)
                valueLbl.Size = UDim2.new(1, -26, 1, 0)
                valueLbl.BackgroundTransparency = 1
                valueLbl.Font = Enum.Font.Gotham
                valueLbl.Text = "Select..."
                valueLbl.TextSize = 11
                valueLbl.TextColor3 = THEME.HoloCyan
                valueLbl.TextXAlignment = Enum.TextXAlignment.Left
                valueLbl.TextTruncate = Enum.TextTruncate.AtEnd
                valueLbl.ZIndex = 12
                valueLbl.Parent = valuePill

                local arrowLbl = Instance.new("TextLabel")
                arrowLbl.AnchorPoint = Vector2.new(1, 0.5)
                arrowLbl.Position = UDim2.new(1, -6, 0.5, 0)
                arrowLbl.Size = UDim2.fromOffset(14, 14)
                arrowLbl.BackgroundTransparency = 1
                arrowLbl.Font = Enum.Font.GothamBold
                arrowLbl.Text = "▾"
                arrowLbl.TextSize = 11
                arrowLbl.TextColor3 = THEME.TextSecondary
                arrowLbl.ZIndex = 12
                arrowLbl.Parent = valuePill

                local descLbl = Instance.new("TextLabel")
                descLbl.LayoutOrder = 2
                descLbl.Size = UDim2.new(1, 0, 0, 0)
                descLbl.AutomaticSize = Enum.AutomaticSize.Y
                descLbl.BackgroundTransparency = 1
                descLbl.Font = Enum.Font.Gotham
                descLbl.Text = desc
                descLbl.TextSize = 11
                descLbl.TextWrapped = true
                descLbl.Visible = desc ~= ""
                descLbl.TextColor3 = THEME.TextSecondary
                descLbl.TextXAlignment = Enum.TextXAlignment.Left
                descLbl.ZIndex = 11
                descLbl.Parent = box

                -- Expandable drawer
                local drawer = Instance.new("Frame")
                drawer.LayoutOrder = 3
                drawer.Size = UDim2.new(1, 0, 0, 0)
                drawer.BackgroundColor3 = THEME.SpaceDeep
                drawer.BackgroundTransparency = 0.12
                drawer.BorderSizePixel = 0
                drawer.Visible = false
                drawer.ClipsDescendants = true
                drawer.ZIndex = 11
                drawer.Parent = box
                corner(drawer, 8)
                stroke(drawer, THEME.NeonPurple, 1, 0.5)

                local searchBox = Instance.new("TextBox")
                searchBox.Position = UDim2.fromOffset(6, 6)
                searchBox.Size = UDim2.new(1, -12, 0, 24)
                searchBox.BackgroundColor3 = THEME.CardBg
                searchBox.BackgroundTransparency = 0.15
                searchBox.Font = Enum.Font.Gotham
                searchBox.PlaceholderText = "Search..."
                searchBox.PlaceholderColor3 = THEME.TextMuted
                searchBox.Text = ""
                searchBox.TextSize = 11
                searchBox.TextColor3 = THEME.TextPrimary
                searchBox.Visible = false
                searchBox.ZIndex = 12
                searchBox.Parent = drawer
                corner(searchBox, 6)
                pad(searchBox, 8, 8, 0, 0)
                stroke(searchBox, THEME.BorderDim, 1, 0.45)

                local optScroll = Instance.new("ScrollingFrame")
                optScroll.Position = UDim2.fromOffset(0, 4)
                optScroll.Size = UDim2.new(1, 0, 1, -8)
                optScroll.BackgroundTransparency = 1
                optScroll.BorderSizePixel = 0
                optScroll.ScrollBarThickness = 3
                optScroll.ScrollBarImageColor3 = THEME.HoloCyan
                optScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
                optScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                optScroll.ZIndex = 12
                optScroll.Parent = drawer
                pad(optScroll, 6, 6, 2, 4)

                local optLayout = Instance.new("UIListLayout")
                optLayout.SortOrder = Enum.SortOrder.LayoutOrder
                optLayout.Padding = UDim.new(0, 4)
                optLayout.Parent = optScroll

                local isOpen = false
                local optButtons = {}

                local function getMultiArray()
                    local arr = {}
                    for _, opt in ipairs(optionsList) do
                        if selectedMulti[opt] then
                            table.insert(arr, opt)
                        end
                    end
                    return arr
                end

                local function updateValueLabel()
                    if isMulti then
                        local arr = getMultiArray()
                        if #arr == 0 then
                            valueLbl.Text = "None"
                        elseif #arr <= 4 then
                            valueLbl.Text = table.concat(arr, ", ")
                        else
                            valueLbl.Text = tostring(#arr) .. " selected"
                        end
                    else
                        valueLbl.Text = selectedSingle or "Select..."
                    end
                end

                local function updateOptionVisuals()
                    for optName, entry in pairs(optButtons) do
                        local active = isMulti and (selectedMulti[optName] == true) or (selectedSingle == optName)
                        entry.Btn.BackgroundColor3 = active and THEME.NeonPurple or THEME.CardBg
                        entry.Btn.BackgroundTransparency = active and 0.62 or 0.35
                        entry.Label.TextColor3 = active and THEME.TextPrimary or THEME.TextSecondary
                        entry.Check.Text = active and "✓" or ""
                    end
                end

                local function rebuildOptions(filter)
                    for _, child in ipairs(optScroll:GetChildren()) do
                        if child:IsA("TextButton") then
                            child:Destroy()
                        end
                    end
                    optButtons = {}
                    local q = string.lower(tostring(filter or ""))
                    local showSearch = (#optionsList > 7)
                    searchBox.Visible = showSearch
                    optScroll.Position = UDim2.fromOffset(0, showSearch and 34 or 4)
                    optScroll.Size = UDim2.new(1, 0, 1, showSearch and -38 or -8)

                    local idx = 0
                    for _, opt in ipairs(optionsList) do
                        if q == "" or string.find(string.lower(opt), q, 1, true) then
                            idx = idx + 1
                            local ob = Instance.new("TextButton")
                            ob.LayoutOrder = idx
                            ob.Size = UDim2.new(1, 0, 0, 26)
                            ob.BackgroundColor3 = THEME.CardBg
                            ob.BackgroundTransparency = 0.35
                            ob.BorderSizePixel = 0
                            ob.Text = ""
                            ob.AutoButtonColor = false
                            ob.ZIndex = 13
                            ob.Parent = optScroll
                            corner(ob, 6)

                            local oLbl = Instance.new("TextLabel")
                            oLbl.Position = UDim2.fromOffset(8, 0)
                            oLbl.Size = UDim2.new(1, -28, 1, 0)
                            oLbl.BackgroundTransparency = 1
                            oLbl.Font = Enum.Font.GothamSemibold
                            oLbl.Text = opt
                            oLbl.TextSize = 11
                            oLbl.TextColor3 = THEME.TextSecondary
                            oLbl.TextXAlignment = Enum.TextXAlignment.Left
                            oLbl.TextTruncate = Enum.TextTruncate.AtEnd
                            oLbl.ZIndex = 14
                            oLbl.Parent = ob

                            local chk = Instance.new("TextLabel")
                            chk.AnchorPoint = Vector2.new(1, 0.5)
                            chk.Position = UDim2.new(1, -6, 0.5, 0)
                            chk.Size = UDim2.fromOffset(16, 16)
                            chk.BackgroundTransparency = 1
                            chk.Font = Enum.Font.GothamBold
                            chk.Text = ""
                            chk.TextSize = 12
                            chk.TextColor3 = THEME.HoloCyan
                            chk.ZIndex = 14
                            chk.Parent = ob

                            optButtons[opt] = { Btn = ob, Label = oLbl, Check = chk }

                            ob.MouseButton1Click:Connect(function()
                                if isMulti then
                                    selectedMulti[opt] = not selectedMulti[opt]
                                    updateValueLabel()
                                    updateOptionVisuals()
                                    if type(cb) == "function" then
                                        local arr = getMultiArray()
                                        task.spawn(function() pcall(cb, arr) end)
                                    end
                                else
                                    selectedSingle = opt
                                    updateValueLabel()
                                    updateOptionVisuals()
                                    if type(cb) == "function" then
                                        task.spawn(function() pcall(cb, opt) end)
                                    end
                                    -- Close drawer smoothly
                                    isOpen = false
                                    arrowLbl.Text = "▾"
                                    tween(boxStroke, 0.14, { Transparency = 0.5, Color = THEME.BorderDim })
                                    tween(drawer, 0.16, { Size = UDim2.new(1, 0, 0, 0) })
                                    task.delay(0.16, function()
                                        if not isOpen then drawer.Visible = false end
                                    end)
                                end
                            end)
                        end
                    end
                    updateOptionVisuals()
                end

                local function toggleDrawer()
                    isOpen = not isOpen
                    arrowLbl.Text = isOpen and "▴" or "▾"
                    if isOpen then
                        if not explicitlyRefreshed and type(rawOptionsSource) == "table" then
                            loadOptions(rawOptionsSource)
                        end
                        rebuildOptions(searchBox.Text)
                        local showSearch = (#optionsList > 7)
                        local targetH = math.min(185, (#optionsList * 30) + (showSearch and 44 or 14))
                        targetH = math.max(targetH, 48)
                        drawer.Visible = true
                        tween(boxStroke, 0.16, { Transparency = 0.15, Color = THEME.HoloCyan })
                        tween(drawer, 0.18, { Size = UDim2.new(1, 0, 0, targetH) })
                    else
                        tween(boxStroke, 0.14, { Transparency = 0.5, Color = THEME.BorderDim })
                        tween(drawer, 0.16, { Size = UDim2.new(1, 0, 0, 0) })
                        task.delay(0.16, function()
                            if not isOpen then drawer.Visible = false end
                        end)
                    end
                end

                headBtn.MouseButton1Click:Connect(toggleDrawer)
                searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                    if isOpen then
                        rebuildOptions(searchBox.Text)
                    end
                end)

                local api = {}
                function api:Refresh(newList, keepSelection)
                    loadOptions(newList)
                    if not keepSelection then
                        selectedSingle = nil
                        selectedMulti = {}
                    end
                    updateValueLabel()
                    if isOpen then
                        rebuildOptions(searchBox.Text)
                    end
                end
                function api:Set(val, silent)
                    if isMulti then
                        selectedMulti = {}
                        if type(val) == "table" then
                            for k, v2 in pairs(val) do
                                if type(k) == "number" then selectedMulti[tostring(v2)] = true
                                elseif v2 == true then selectedMulti[tostring(k)] = true end
                            end
                        end
                        updateValueLabel()
                        updateOptionVisuals()
                        if not silent and type(cb) == "function" then
                            local arr = getMultiArray()
                            task.spawn(function() pcall(cb, arr) end)
                        end
                    else
                        selectedSingle = (val ~= nil) and tostring(val) or nil
                        updateValueLabel()
                        updateOptionVisuals()
                        if not silent and selectedSingle and type(cb) == "function" then
                            task.spawn(function() pcall(cb, selectedSingle) end)
                        end
                    end
                end
                function api:SetValue(val, silent) api:Set(val, silent) end
                function api:Select(val) api:Set(val, false) end
                function api:GetValue()
                    return isMulti and getMultiArray() or selectedSingle
                end
                function api:SetDesc(t)
                    local s = tostring(t or "")
                    descLbl.Text = s
                    descLbl.Visible = s ~= ""
                end

                updateValueLabel()
                if isMulti then
                    if type(dOpts.Default) == "table" and type(cb) == "function" then
                        local arr = getMultiArray()
                        task.spawn(function() pcall(cb, arr) end)
                    end
                elseif selectedSingle ~= nil and type(cb) == "function" then
                    task.spawn(function() pcall(cb, selectedSingle) end)
                end

                return api
            end

            function tabObj:AddTextBox(tbOpts)
                tbOpts = tbOpts or {}
                local c = getContainer()
                c.Count = c.Count + 1

                local name = tostring(tbOpts.Name or tbOpts.Title or "Input")
                local placeholder = tostring(tbOpts.Placeholder or tbOpts.PlaceholderText or "Enter value...")
                local clearOnFocus = tbOpts.ClearOnFocus == true
                local cb = tbOpts.Callback

                local box = Instance.new("Frame")
                box.LayoutOrder = c.Count
                box.Size = UDim2.new(1, 0, 0, 54)
                box.BackgroundColor3 = THEME.ControlBg
                box.BackgroundTransparency = 0.2
                box.BorderSizePixel = 0
                box.ZIndex = 10
                box.Parent = c.Box
                corner(box, 9)
                stroke(box, THEME.BorderDim, 1, 0.5)
                pad(box, 11, 11, 7, 7)

                local nameLbl = Instance.new("TextLabel")
                nameLbl.Size = UDim2.new(1, 0, 0, 16)
                nameLbl.BackgroundTransparency = 1
                nameLbl.Font = Enum.Font.GothamSemibold
                nameLbl.Text = name
                nameLbl.TextSize = 11
                nameLbl.TextColor3 = THEME.TextSecondary
                nameLbl.TextXAlignment = Enum.TextXAlignment.Left
                nameLbl.ZIndex = 11
                nameLbl.Parent = box

                local input = Instance.new("TextBox")
                input.Position = UDim2.fromOffset(0, 18)
                input.Size = UDim2.new(1, 0, 0, 22)
                input.BackgroundColor3 = THEME.SpaceDeep
                input.BackgroundTransparency = 0.1
                input.Font = Enum.Font.Gotham
                input.PlaceholderText = placeholder
                input.PlaceholderColor3 = THEME.TextMuted
                input.Text = tostring(tbOpts.Default or "")
                input.TextSize = 12
                input.TextColor3 = THEME.TextPrimary
                input.ClearTextOnFocus = clearOnFocus
                input.TextXAlignment = Enum.TextXAlignment.Left
                input.ZIndex = 11
                input.Parent = box
                corner(input, 6)
                pad(input, 8, 8, 0, 0)
                local inStroke = stroke(input, THEME.BorderDim, 1, 0.45)

                input.Focused:Connect(function()
                    tween(inStroke, 0.12, { Color = THEME.HoloCyan, Transparency = 0.15 })
                end)
                input.FocusLost:Connect(function()
                    tween(inStroke, 0.12, { Color = THEME.BorderDim, Transparency = 0.45 })
                    if type(cb) == "function" then
                        task.spawn(function() pcall(cb, input.Text) end)
                    end
                end)

                local api = {}
                function api:Set(v2) input.Text = tostring(v2 or "") end
                function api:SetValue(v2) api:Set(v2) end
                function api:GetValue() return input.Text end
                function api:SetDesc() end
                return api
            end

            return tabObj
        end

        -- Dedicated Cosmic Galaxy HOME Dashboard Builder
        function Win:BuildHomeDashboard(homeTab)
            local page = homeTab.Page
            local lp = Players.LocalPlayer

            -- Hero Card
            local hero = Instance.new("Frame")
            hero.LayoutOrder = 1
            hero.Size = UDim2.new(1, 0, 0, 118)
            hero.BackgroundColor3 = THEME.CardBg
            hero.BackgroundTransparency = 0.16
            hero.BorderSizePixel = 0
            hero.ClipsDescendants = true
            hero.ZIndex = 8
            hero.Parent = page
            corner(hero, 14)
            stroke(hero, THEME.NeonPurple, 1.4, 0.22)

            local heroGrad = Instance.new("UIGradient")
            heroGrad.Rotation = 15
            heroGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 26, 98)),
                ColorSequenceKeypoint.new(0.6, Color3.fromRGB(20, 17, 46)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 42, 74)),
            })
            heroGrad.Parent = hero

            addCosmicPlanet(hero, UDim2.new(1, -110, 0, -14), 110, -20, { THEME.NeonPurple, THEME.HoloCyan }, 8)

            local avatarFrame = Instance.new("Frame")
            avatarFrame.Position = UDim2.fromOffset(16, 19)
            avatarFrame.Size = UDim2.fromOffset(78, 78)
            avatarFrame.BackgroundColor3 = THEME.SpaceDeep
            avatarFrame.BorderSizePixel = 0
            avatarFrame.ZIndex = 10
            avatarFrame.Parent = hero
            corner(avatarFrame, 999)
            stroke(avatarFrame, THEME.HoloCyan, 2, 0.15)

            local avatarImg = Instance.new("ImageLabel")
            avatarImg.Size = UDim2.fromScale(1, 1)
            avatarImg.BackgroundTransparency = 1
            avatarImg.Image = logoId
            avatarImg.ZIndex = 11
            avatarImg.Parent = avatarFrame
            corner(avatarImg, 999)

            task.spawn(function()
                local ok, thumb = pcall(function()
                    return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
                end)
                if ok and type(thumb) == "string" and thumb ~= "" then
                    avatarImg.Image = thumb
                end
            end)

            local hTitle = Instance.new("TextLabel")
            hTitle.Position = UDim2.fromOffset(108, 18)
            hTitle.Size = UDim2.new(1, -210, 0, 24)
            hTitle.BackgroundTransparency = 1
            hTitle.Font = Enum.Font.GothamBold
            hTitle.Text = "OBII VAULT • COSMIC GALAXY"
            hTitle.TextSize = 17
            hTitle.TextColor3 = THEME.TextPrimary
            hTitle.TextXAlignment = Enum.TextXAlignment.Left
            hTitle.ZIndex = 10
            hTitle.Parent = hero

            local hPlayer = Instance.new("TextLabel")
            hPlayer.Position = UDim2.fromOffset(108, 44)
            hPlayer.Size = UDim2.new(1, -210, 0, 18)
            hPlayer.BackgroundTransparency = 1
            hPlayer.Font = Enum.Font.GothamSemibold
            hPlayer.Text = string.format("Commander: %s (@%s)", tostring(lp.DisplayName), tostring(lp.Name))
            hPlayer.TextSize = 12
            hPlayer.TextColor3 = THEME.HoloCyan
            hPlayer.TextXAlignment = Enum.TextXAlignment.Left
            hPlayer.ZIndex = 10
            hPlayer.Parent = hero

            local hStatus = Instance.new("TextLabel")
            hStatus.Position = UDim2.fromOffset(108, 66)
            hStatus.Size = UDim2.new(1, -210, 0, 18)
            hStatus.BackgroundTransparency = 1
            hStatus.Font = Enum.Font.Gotham
            hStatus.Text = "Version: " .. scriptVersion .. "  •  Status: Active & Ready"
            hStatus.TextSize = 11
            hStatus.TextColor3 = THEME.TextSecondary
            hStatus.TextXAlignment = Enum.TextXAlignment.Left
            hStatus.ZIndex = 10
            hStatus.Parent = hero

            local hNote = Instance.new("TextLabel")
            hNote.Position = UDim2.fromOffset(108, 86)
            hNote.Size = UDim2.new(1, -210, 0, 16)
            hNote.BackgroundTransparency = 1
            hNote.Font = Enum.Font.Gotham
            hNote.Text = "Select any module from the left sidebar to configure automation."
            hNote.TextSize = 11
            hNote.TextColor3 = THEME.TextMuted
            hNote.TextXAlignment = Enum.TextXAlignment.Left
            hNote.ZIndex = 10
            hNote.Parent = hero

            -- Player Telemetry Section
            homeTab:AddSection("Player Telemetry")
            local pLevel = homeTab:AddParagraph("Level", "Loading...")
            local pHealth = homeTab:AddParagraph("Health", "Loading...")
            local pEnergy = homeTab:AddParagraph("Energy", "Loading...")
            local pBeli = homeTab:AddParagraph("Beli", "Loading...")
            local pFrag = homeTab:AddParagraph("Fragments", "Loading...")

            -- Server & Script Telemetry Section
            homeTab:AddSection("Server & Script Status")
            local sWorld = homeTab:AddParagraph("Current Sea", "Detecting...")
            local sPlayers = homeTab:AddParagraph("Server Population", "Loading...")
            local sPing = homeTab:AddParagraph("Network Ping", "Measuring...")
            local sScript = homeTab:AddParagraph("Script Engine", "OBII VAULT " .. scriptVersion .. " • Online")

            homeTab:AddButton({
                Name = "Copy Server Job ID",
                Description = "Job ID: " .. tostring(game.JobId),
                Callback = function()
                    if type(setclipboard) == "function" then
                        pcall(setclipboard, tostring(game.JobId))
                    end
                    Win:Notify({ Title = "OBII VAULT", Content = "Server Job ID copied to clipboard.", Duration = 3 })
                end,
            })

            task.spawn(function()
                local seaName = (game.PlaceId == 2753915549 and "First Sea (Sea 1)")
                    or (game.PlaceId == 4442272183 and "Second Sea (Sea 2)")
                    or (game.PlaceId == 7449423635 and "Third Sea (Sea 3)")
                    or ("PlaceId: " .. tostring(game.PlaceId))
                sWorld:Set(seaName)

                while screenGui and screenGui.Parent do
                    pcall(function()
                        local data = lp:FindFirstChild("Data")
                        if data then
                            local lvl = data:FindFirstChild("Level")
                            local beli = data:FindFirstChild("Beli")
                            local frag = data:FindFirstChild("Fragments")
                            pLevel:Set("Lv. " .. formatNumber(lvl and lvl.Value or 0))
                            pBeli:Set("$" .. formatNumber(beli and beli.Value or 0))
                            pFrag:Set("ƒ " .. formatNumber(frag and frag.Value or 0))
                        end

                        local char = lp.Character
                        local hum = char and char:FindFirstChildOfClass("Humanoid")
                        if hum then
                            local hpPct = hum.MaxHealth > 0 and math.floor((hum.Health / hum.MaxHealth) * 100 + 0.5) or 0
                            pHealth:Set(string.format("%s / %s (%d%%)", formatNumber(hum.Health), formatNumber(hum.MaxHealth), hpPct))
                        else
                            pHealth:Set("Respawning...")
                        end

                        local enObj = (char and char:FindFirstChild("Energy")) or (data and data:FindFirstChild("Energy"))
                        if enObj and enObj:IsA("ValueBase") then
                            local maxAttr = enObj:GetAttribute("MaxValue") or enObj:FindFirstChild("MaxValue")
                            local maxVal = (type(maxAttr) == "number" and maxAttr) or (typeof(maxAttr) == "Instance" and maxAttr.Value)
                            if maxVal and maxVal > 0 then
                                pEnergy:Set(string.format("%s / %s", formatNumber(enObj.Value), formatNumber(maxVal)))
                            else
                                pEnergy:Set(formatNumber(enObj.Value))
                            end
                        else
                            pEnergy:Set("N/A")
                        end

                        local pCount = #Players:GetPlayers()
                        local maxP = Players.MaxPlayers
                        sPlayers:Set(string.format("%d / %d Players", pCount, maxP))

                        local pingText = "Unavailable"
                        local okPing, pingVal = pcall(function()
                            return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue()
                        end)
                        if okPing and type(pingVal) == "number" then
                            pingText = string.format("%d ms", math.floor(pingVal + 0.5))
                        end
                        sPing:Set(pingText)

                        sScript:Set(string.format("Online • %d Active Module(s)", windowState.activeToggleCount))
                    end)
                    task.wait(0.8)
                end
            end)
        end

        return Win
    end

    return UI
end)()

    local LOGO = "rbxassetid://87008228366461"

    v = ObiiVaultUI:CreateWindow({
        Title = "Zen Hub",
        Version = "v1.4.0",
        Icon = LOGO,
        Keybind = Enum.KeyCode.LeftControl,
    })

    pcall(function()
        v:SetToggleButton(true)
        v:SetToggleButtonIcon(LOGO)
    end)

    tbl = {}
    -- Exact 17-tab sidebar order for OBII VAULT — Cosmic Galaxy Edition
    tbl.Home = v:MakeTab({Title = "Home", Subtitle = "Player Telemetry, Server Status & Script Overview"})
    tbl.UpdateLog = v:MakeTab({Title = "Update Log", Subtitle = "Version History & Recent Improvements"})
    tbl.Main = v:MakeTab({Title = "Farm", Subtitle = "Level, Raid, Chest, Berry, Mob, Boss & Mastery Automation"})
    tbl.SecretQuest = v:MakeTab({Title = "Secret Quest", Subtitle = "First Sea Hidden Quests & Progression Tracker"})
    tbl.Info = v:MakeTab({Title = "Info", Subtitle = "Live World Events, Timezone & Community"})
    tbl.Settings = v:MakeTab({Title = "Settings", Subtitle = "Combat Assist, Performance & Security Settings"})
    tbl.Fish = v:MakeTab({Title = "Fishing", Subtitle = "Rod, Bait, Auto Fishing & Quests"})
    tbl.Quests = v:MakeTab({Title = "Quest & Item", Subtitle = "Sea Quests, Legendary Swords, CDK & Fighting Styles"})
    tbl.SeaEvent = v:MakeTab({Title = "Sea Event", Subtitle = "Sail Boats, Sea Beasts, Leviathan & Frozen Dimension"})
    tbl.Race = v:MakeTab({Title = "Mirage & Race", Subtitle = "Mirage Island, Full Moon, Kitsune & Race V4 Trials"})
    tbl.Prehistoric = v:MakeTab({Title = "Volcano Event", Subtitle = "Dragon Dojo, Draco Trials & Prehistoric Island"})
    tbl.Esp = v:MakeTab({Title = "Stats & ESP", Subtitle = "Auto Stat Allocation & World/Player ESP"})
    tbl.Raids = v:MakeTab({Title = "Fruit & Raid", Subtitle = "Fruit Sniper, Stock, Awakening & Dungeon Raids"})
    tbl.Combat = v:MakeTab({Title = "Local Player", Subtitle = "PvP Aimbot, Mobility & Character Enhancements"})
    tbl.Travel = v:MakeTab({Title = "Teleport", Subtitle = "Worlds, Islands, Portals & NPC Travel"})
    tbl.Shop = v:MakeTab({Title = "Shopping", Subtitle = "Weapons, Accessories, Fighting Styles & Fragment Shop"})
    tbl.Misc = v:MakeTab({Title = "Misc", Subtitle = "Server Utilities, Graphics & Discord Webhooks"})

    pcall(function()
        v:BuildHomeDashboard(tbl.Home)
    end)

    tbl.Info:AddSection("Status Server")
    local v2 = tbl.Info:AddParagraph("Time Zone", "")
    local v3 = tbl.Info:AddParagraph("Game Time", "")

    UpdateOS = function()
        local v4 = os.date("*t")
        local n = v4.hour % 24
        local str = n < 12 and "AM" or "PM"
        local str2 = string.format("%02i:%02i:%02i %s", (n - 1) % 12 + 1, v4.min, v4.sec, str)
        local str3 = string.format("%02d/%02d/%04d", v4.day, v4.month, v4.year)
        local LocalizationService = game:GetService("LocalizationService")
        local Players = game:GetService("Players")
        local localPlayer = Players.LocalPlayer
        local countryRegionCode

        if getgenv().countryRegionCode then
            countryRegionCode = getgenv().countryRegionCode
        else
            local ok, countryRegionCode2 = pcall(function()
                return LocalizationService:GetCountryRegionForPlayerAsync(localPlayer)
            end)

            countryRegionCode = countryRegionCode2

            if ok then
                getgenv().countryRegionCode = countryRegionCode2
            else
                getgenv().countryRegionCode = "Unknown"
            end
        end

        v2:SetDesc(str3 .. " - " .. str2 .. " [ " .. countryRegionCode .. " ]")
    end

    spawn(function()
        while true do
            UpdateOS()
            wait(1)
        end
    end)

    UpdateGameTime = function()
        local n = math.floor(workspace.DistributedGameTime + 0.5)
        local n2 = math.floor(n / 3600) % 24
        local n3 = math.floor(n / 60) % 60
        local n4 = math.floor(n / 1) % 60
        v3:SetDesc(n2 .. " Hour (h) " .. n3 .. " Minute (m) " .. n4 .. " Second (s)")
    end

    spawn(function()
        while true do
            UpdateGameTime()
            wait(1)
        end
    end)

    local v4 = tbl.Info:AddParagraph("Mirage Island", "Status: ")
    local str = ""

    spawn(function()
        pcall(function()
            while true do
                wait(1)
                local flag = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") ~= nil
                local status = flag and "✅" or "❌"

                if status ~= str then
                    v4:SetDesc("Status: " .. status)
                    str = status
                end
            end
        end)
    end)

    local v5 = tbl.Info:AddParagraph("Kitsune Island", "Status: ")
    local str2 = ""

    spawn(function()
        while task.wait(1) do
            pcall(function()
                local kitsuneIsland = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland")
                local status = kitsuneIsland and "✅" or "❌"

                if status ~= str2 then
                    v5:SetDesc("Status: " .. status)
                    str2 = status
                end
            end)
        end
    end)

    local v6 = tbl.Info:AddParagraph("Prehistoric Island", "Status: ")
    local str3 = ""

    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local prehistoricIsland = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island")
                local status = prehistoricIsland and "✅" or "❌"

                if status ~= str3 then
                    v6:SetDesc("Status: " .. status)
                    str3 = status
                end
            end)
        end
    end)

    local v7 = tbl.Info:AddParagraph("Frozen Dimension", "Status: ")
    local str4 = ""

    spawn(function()
        while wait(1) do
            pcall(function()
                local frozenDimension = game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension")
                local status = frozenDimension and "✅" or "❌"

                if status ~= str4 then
                    v7:SetDesc("Status: " .. status)
                    str4 = status
                end
            end)
        end
    end)

    local v8 = tbl.Info:AddParagraph("Cake Prince", "")

    spawn(function()
        while wait(1) do
            local ok, result = pcall(function()
                return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
            end)

            local str5 = "Cake Prince: ✅"

            if ok and type(result) == "string" and string.len(result) >= 86 then
                str5 = "Killed: " .. string.sub(result, 39, 41)
            end

            v8:SetDesc(str5)
        end
    end)

    local v9 = tbl.Info:AddParagraph("Rip Indra", "Status: ")
    local str5 = ""

    spawn(function()
        while wait(1) do
            pcall(function()
                local ripIndraTrueForm = game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form")
                local status = (ripIndraTrueForm or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra")) and "✅" or "❌"

                if status ~= str5 then
                    v9:SetDesc("Status: " .. status)
                    str5 = status
                end
            end)
        end
    end)

    local v10 = tbl.Info:AddParagraph("Dough King", "Status: ")
    local str6 = ""

    spawn(function()
        while wait(1) do
            pcall(function()
                local doughKing = game:GetService("ReplicatedStorage"):FindFirstChild("Dough King")
                local status = (doughKing or game:GetService("Workspace").Enemies:FindFirstChild("Dough King")) and "✅" or "❌"

                if status ~= str6 then
                    v10:SetDesc("Status: " .. status)
                    str6 = status
                end
            end)
        end
    end)

    local v11 = tbl.Info:AddParagraph("Full Moon", "")

    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local moonTextureId = game:GetService("Lighting").Sky.MoonTextureId
                local str7 = "Moon: 0/5"

                if moonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
                    str7 = "Moon: 5/5 (Full Moon) ✅"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
                    str7 = "Moon: 4/5"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
                    str7 = "Moon: 3/5"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
                    str7 = "Moon: 2/5"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
                    str7 = "Moon: 1/5"
                end

                v11:SetDesc(str7)
            end)
        end
    end)

    local v12 = tbl.Info:AddParagraph("Legendary Sword", "Status: ")

    spawn(function()
        while wait(5) do
            pcall(function()
                local tbl2 = {}

                for i, v13 in ipairs({"Shizu", "Saishi", "Oroshi"}) do
                    if GetWP(v13) then
                        table.insert(tbl2, v13 .. " ✅")
                    end
                end

                local setDesc = v12.SetDesc
                local str7 = #tbl2 > 0 and table.concat(tbl2, ", ") or "Not Found"
                setDesc(v12, str7)
            end)
        end
    end)

    local Bone_ = tbl.Info:AddParagraph("Bone", "")

    spawn(function()
        while wait(1) do
            pcall(function()
                local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
                Bone_:SetDesc("You Have: " .. tostring(response) .. " Bones")
            end)
        end
    end)

    local rfSubmarineWorkerSpeak = replicated.Modules.Net["RF/SubmarineWorkerSpeak"]

    tbl.Main:AddSection("Farm Settings")

    local v13 = tbl.Main:AddDropdown({
        Name = "Select Weapon",
        Options = {"Melee", "Sword", "Blox Fruit", "Gun"},
        Default = "Melee",
        Callback = function(chooseWP)
            _G.ChooseWP = chooseWP
        end,
    })

    WeaponDropdown = v13

    tbl.Main:AddDropdown({
        Name = "UI Scale",
        Options = {"Small", "Normal", "Big"},
        Default = "Normal",
        Callback = function(arg)
            v:SetUIScale(({Small = 0.8, Normal = 1, Big = 1.2})[arg])
        end,
    })

    tbl.Main:AddSection("Level Farming")

    local v14 = tbl.Main:AddToggle({
        Name = "Auto Farm Level",
        Description = "",
        Default = false,
        Callback = function(level)
            _G.Level = level

            if not level then
                alreadyTeleported = false
                teleporting = false
            end
        end,
    })

    FarmLevel = v14

    local v15 = tbl.Main:AddToggle({
        Name = "Auto Farm Nearest",
        Description = "",
        Default = false,
        Callback = function(autoFarmNear)
            _G.AutoFarmNear = autoFarmNear
        end,
    })

    ClosetMons = v15

    tbl.Main:AddSection("Raid Farming")

    local v16 = tbl.Main:AddToggle({
        Name = "Auto Factory Raid",
        Description = "",
        Default = false,
        Callback = function(autoFactory)
            _G.AutoFactory = autoFactory
        end,
    })

    FactoryRaids = v16

    local v17 = tbl.Main:AddToggle({
        Name = "Auto Pirate Raid",
        Description = "",
        Default = false,
        Callback = function(autoRaidCastle)
            _G.AutoRaidCastle = autoRaidCastle
        end,
    })

    CastleRaids = v17

    local v18 = tbl.Main:AddToggle({
        Name = "Auto Farm Ectoplasm",
        Description = "",
        Default = false,
        Callback = function(autoEctoplasm)
            _G.AutoEctoplasm = autoEctoplasm
        end,
    })

    Ecto = v18
    tbl.Main:AddSection("Chest Farming")

    local v19 = tbl.Main:AddToggle({
        Name = "Auto Farm Chest",
        Description = "",
        Default = false,
        Callback = function(autoFarmChest)
            _G.AutoFarmChest = autoFarmChest
        end,
    })

    ChestTW = v19

    local v20 = tbl.Main:AddToggle({
        Name = "Auto Chest Bypass",
        Description = "",
        Default = false,
        Callback = function(autoChestBP)
            _G.AutoChestBP = autoChestBP

            if autoChestBP then
                local localPlayer = game:GetService("Players").LocalPlayer
                local flag = false
                local tbl2 = {}
                local flag2 = true

                local function fn()
                    if not localPlayer.Character then
                        localPlayer.CharacterAdded:Wait()
                    end

                    localPlayer.Character:WaitForChild("HumanoidRootPart")
                    return localPlayer.Character
                end

                local function fn2()
                    if flag2 then
                        flag2 = false

                        for k, descendant in pairs(game:GetDescendants()) do
                            if descendant.Name:find("Chest") and descendant.ClassName == "Part" then
                                table.insert(tbl2, descendant)
                            end
                        end
                    end

                    local tbl3 = {}

                    for k, v20 in pairs(tbl2) do
                        if v20:FindFirstChild("TouchInterest") then
                            table.insert(tbl3, v20)
                        end
                    end

                    local lowerTorso = fn().LowerTorso

                    table.sort(tbl3, function(arg, arg2)
                        local flag3 = (lowerTorso.Position - arg.Position).Magnitude < (lowerTorso.Position - arg2.Position).Magnitude
                        return flag3
                    end)

                    return tbl3
                end

                local function fn3()
                    if flag then
                        return
                    end
                    flag = true

                    task.spawn(function()
                        while _G.AutoChestBP and localPlayer.Character and localPlayer.Character.Parent do
                            local v20 = fn2()

                            if #v20 > 0 then
                                fn().HumanoidRootPart.CFrame = v20[1].CFrame
                            end

                            task.wait(0.1)
                        end

                        flag = false
                    end)
                end

                if _G._ZenChestBypassConn then
                    pcall(function() _G._ZenChestBypassConn:Disconnect() end)
                    _G._ZenChestBypassConn = nil
                end
                _G._ZenChestBypassConn = localPlayer.CharacterAdded:Connect(function()
                    if not _G.AutoChestBP then return end
                    fn()
                    task.wait(0.5)

                    if _G.AutoChestBP then
                        fn3()
                    end
                end)

                fn3()
            else
                if _G._ZenChestBypassConn then
                    pcall(function() _G._ZenChestBypassConn:Disconnect() end)
                    _G._ZenChestBypassConn = nil
                end
            end
        end,
    })

    ChestBP = v20

    local v21 = tbl.Main:AddToggle({
        Name = "Stop Items",
        Description = "",
        Default = true,
        Callback = function(stopWhenChalice)
            _G.StopWhenChalice = stopWhenChalice
        end,
    })

    StopI = v21
    tbl.Main:AddSection("Berry Farming")

    local v22 = tbl.Main:AddToggle({
        Name = "Auto Farm Berry",
        Description = "",
        Default = false,
        Callback = function(autoBerry)
            _G.AutoBerry = autoBerry
        end,
    })

    Berry = v22

    local v23 = tbl.Main:AddToggle({
        Name = "Auto Farm Berry + Hop",
        Description = "",
        Default = false,
        Callback = function(autoBerryH)
            _G.AutoBerryH = autoBerryH
        end,
    })

    BerryH = v23
    tbl.Main:AddSection("Mob Farming")

    if World1 then
        tbl.Main:AddDropdown({
            Name = "Select Mob",
            Default = Bandit,
            Options = {
                "Bandit",
                "Monkey",
                "Gorilla",
                "Pirate",
                "Brute",
                "Desert Bandit",
                "Desert Officer",
                "Snow Bandit",
                "Snowman",
                "Chief Petty Officer",
                "Sky Bandit",
                "Dark Master",
                "Toga Warrior",
                "Gladiator",
                "Military Soldier",
                "Military Spy",
                "Fishman Warrior",
                "Fishman Commando",
                "God's Guard",
                "Shanda",
                "Royal Squad",
                "Royal Soldier",
                "Galley Pirate",
                "Galley Captain",
            },
            Callback = function(selectMob)
                getgenv().SelectMob = selectMob
            end,
        })
    end

    if World2 then
        tbl.Main:AddDropdown({
            Name = "Select Mob",
            Default = Raider,
            Options = {
                "Raider",
                "Mercenary",
                "Swan Pirate",
                "Factory Staff",
                "Marine Lieutenant",
                "Marine Captain",
                "Zombie",
                "Vampire",
                "Snow Trooper",
                "Winter Warrior",
                "Lab Subordinate",
                "Horned Warrior",
                "Magma Ninja",
                "Lava Pirate",
                "Ship Deckhand",
                "Ship Engineer",
                "Ship Steward",
                "Ship Officer",
                "Arctic Warrior",
                "Snow Lurker",
                "Sea Soldier",
                "Water Fighter",
            },
            Callback = function(selectMob)
                getgenv().SelectMob = selectMob
            end,
        })
    end

    if World3 then
        tbl.Main:AddDropdown({
            Name = "Select Mob",
            Options = {
                "Pirate Millionaire",
                "Dragon Crew Warrior",
                "Dragon Crew Archer",
                "Female Islander",
                "Giant Islander",
                "Marine Commodore",
                "Marine Rear Admiral",
                "Fishman Raider",
                "Fishman Captain",
                "Forest Pirate",
                "Mythological Pirate",
                "Jungle Pirate",
                "Musketeer Pirate",
                "Reborn Skeleton",
                "Living Zombie",
                "Demonic Soul",
                "Posessed Mummy",
                "Peanut Scout",
                "Peanut President",
                "Ice Cream Chef",
                "Ice Cream Commander",
                "Cookie Crafter",
                "Cake Guard",
                "Baking Staff",
                "Head Baker",
                "Cocoa Warrior",
                "Chocolate Bar Battler",
                "Sweet Thief",
                "Candy Rebel",
                "Candy Pirate",
                "Snow Demon",
                "Isle Outlaw",
                "Island Boy",
                "Sun-kissed Warrior",
                "Isle Champion",
            },
            Callback = function(selectMob)
                getgenv().SelectMob = selectMob
            end,
        })
    end

    tbl.Main:AddToggle({
        Name = "Auto Kill Mob",
        Default = false,
        Callback = function(autoKillMob)
            _G.AutoKillMob = autoKillMob
        end,
    })

    tbl.Main:AddSection("Island Farming")

    tbl.Main:AddDropdown({
        Name = "Select Island",
        Options = (function()
            local tbl2 = {}
            local v24 = pairs
            local island = Core.Island
            local tbl3 = island or {}

            for k in v24(tbl3) do
                table.insert(tbl2, k)
            end

            table.sort(tbl2)
            return tbl2
        end)(),
        Callback = function(selectIsland)
            _G.SelectIsland = selectIsland
        end,
    })

    rfSubmarineWorkerSpeak = Core.Island

    tbl.Main:AddToggle({
        Name = "Auto Farm All Island",
        Default = false,
        Callback = function(autoFarmIsland)
            _G.AutoFarmIsland = autoFarmIsland
        end,
    })

    tbl.Main:AddSection("Elite Hunter")
    local v24 = tbl.Main:AddParagraph("Elites Process", "")

    spawn(function()
        while wait(Sec) do
            pcall(function()
                local response = replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
                local setDesc = v24.SetDesc
                local v25 = tostring
                local n = response or 0
                setDesc(v24, "Elite Progress : " .. v25(n))
            end)
        end
    end)

    local v25 = tbl.Main:AddParagraph("Elite Spawn", "Status: ")

    spawn(function()
        local str7 = ""

        while wait(1) do
            local diablo = game:GetService("ReplicatedStorage"):FindFirstChild("Diablo")
            local str8 = (diablo or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "✅" or "❌"

            local ok, result = pcall(function()
                return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
            end)

            local v26 = tostring
            local n = ok and result or 0
            local v27 = v26(n)

            if str8 ~= str7 then
                v25:SetDesc("Status: " .. str8 .. " | Killed: " .. v27)
                str7 = str8
            end
        end
    end)

    local v26 = tbl.Main:AddToggle({
        Name = "Auto Farm Elite",
        Description = "",
        Default = false,
        Callback = function(farmEliteHunt)
            _G.FarmEliteHunt = farmEliteHunt
        end,
    })

    EliteQ = v26

    local v27 = tbl.Main:AddToggle({
        Name = "Auto Farm Elite + Hop",
        Description = "",
        Default = false,
        Callback = function(farmEliteH)
            _G.FarmEliteH = farmEliteH
        end,
    })

    EliteH = v27
    tbl.Main:AddSection("Rip Indra")

    tbl.Main:AddToggle({
        Name = "Auto Attack Rip Indra",
        Description = "",
        Default = false,
        Callback = function(autoRipIngay)
            _G.AutoRipIngay = autoRipIngay
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Unlocked Haki",
        Description = "",
        Default = false,
        Callback = function(autoUnHaki)
            _G.AutoUnHaki = autoUnHaki
        end,
    })

    tbl.Main:AddSection("Cake Prince & Dough King")
    local v28 = tbl.Main:AddParagraph("Cake Princes", "")

    spawn(function()
        while wait(0.2) do
            pcall(function()
                local v29 = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

                if v29 then
                    local setDesc = v28.SetDesc
                    local n = 500 - tonumber(v29)
                    local killed = n or 0
                    setDesc(v28, "Killed : " .. killed)
                end
            end)
        end
    end)

    local v29 = tbl.Main:AddToggle({
        Name = "Auto Farm Cake Prince",
        Description = "",
        Default = false,
        Callback = function(autoCakePrince)
            _G.Auto_Cake_Prince = autoCakePrince
        end,
    })

    Cake = v29

    local v30 = tbl.Main:AddToggle({
        Name = "Accept Quests",
        Description = "",
        Default = false,
        Callback = function(acceptQuestC)
            _G.AcceptQuestC = acceptQuestC
        end,
    })

    CakeQ = v30

    local v31 = tbl.Main:AddToggle({
        Name = "Auto Summon Cake Prince",
        Description = "",
        Default = false,
        Callback = function(autoSpawnCP)
            _G.AutoSpawnCP = autoSpawnCP
        end,
    })

    CakeSM = v31

    tbl.Main:AddToggle({
        Name = "Auto Dough King [Fully]",
        Default = false,
        Callback = function(autoDoughKing)
            _G.AutoDoughKing = autoDoughKing
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Farm Dough King",
        Default = false,
        Callback = function(autoAttackDoughKing)
            _G.AutoAttackDoughKing = autoAttackDoughKing
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Farm Dough King + Hop",
        Default = false,
        Callback = function(autoHopDough)
            _G.AutoHop_Dough = autoHopDough
        end,
    })

    tbl.Main:AddSection("Bone Farming")
    local Bones = tbl.Main:AddParagraph("Bones", "")

    spawn(function()
        while wait(1) do
            pcall(function()
                local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
                Bones:SetDesc("Bones : " .. tostring(response))
            end)
        end
    end)

    tbl.Main:AddToggle({
        Name = "Auto Farm Bone",
        Description = "",
        Default = false,
        Callback = function(autoFarmBone)
            _G.AutoFarm_Bone = autoFarmBone
        end,
    })

    local v32 = tbl.Main:AddToggle({
        Name = "Accept Quests",
        Description = "",
        Default = false,
        Callback = function(acceptQuestB)
            _G.AcceptQuestB = acceptQuestB
        end,
    })

    BoneQ = v32

    tbl.Main:AddToggle({
        Name = "Auto Soul Reaper",
        Description = "",
        Default = false,
        Callback = function(autoHytHallow)
            _G.AutoHytHallow = autoHytHallow
        end,
    })

    local v33 = tbl.Main:AddToggle({
        Name = "Auto Random Bones",
        Description = "",
        Default = false,
        Callback = function(autoRandomBone)
            _G.Auto_Random_Bone = autoRandomBone
        end,
    })

    RanBone = v33

    local v34 = tbl.Main:AddToggle({
        Name = "Auto Try Luck Gravestone",
        Description = "",
        Default = false,
        Callback = function(tryLucky)
            _G.TryLucky = tryLucky
        end,
    })

    Lucky = v34

    local v35 = tbl.Main:AddToggle({
        Name = "Auto Pray Gravestone",
        Description = "",
        Default = false,
        Callback = function(praying)
            _G.Praying = praying
        end,
    })

    Pray = v35
    tbl.Main:AddSection("Tyrant of the Skies")
    local v36 = tbl.Main:AddParagraph("Boss Spawn", "")

    spawn(function()
        pcall(function()
            while wait(1) do
                if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                    v36:SetDesc("✅")
                else
                    v36:SetDesc("❌")
                end
            end
        end)
    end)

    local v37 = tbl.Main:AddParagraph("Check Status Eyes", "")

    task.spawn(function()
        local flag = false

        while task.wait(1) do
            local ok, result, result2 = pcall(Check_Eye)

            if ok then
                v37:SetDesc("Eyes: " .. result .. "/4")

                if result2 and not flag then
                    flag = true
                elseif not result2 then
                    flag = false
                end
            end
        end
    end)

    local v38 = tbl.Main:AddToggle({
        Name = "Auto Farm Boss TOTS",
        Description = "",
        Default = false,
        Callback = function(farmTyrant)
            _G.FarmTyrant = farmTyrant
        end,
    })

    FarmTyrant = v38

    local v39 = tbl.Main:AddToggle({
        Name = "Auto Summon Boss",
        Description = "",
        Default = false,
        Callback = function(farmPhaBinh)
            _G.FarmPhaBinh = farmPhaBinh
        end,
    })

    FarmPhaBinh = v39
    tbl.Main:AddSection("Material Farming")

    local v40 = tbl.Main:AddDropdown({
        Name = "Choose Material",
        Description = "",
        Options = MaterialList,
        Callback = function(selectMaterial)
            getgenv().SelectMaterial = selectMaterial
        end,
    })

    Test = v40

    local v41 = tbl.Main:AddToggle({
        Name = "Auto Farm Materials",
        Description = "",
        Default = false,
        Callback = function(autoMaterial)
            getgenv().AutoMaterial = autoMaterial
        end,
    })

    Toggle = v41
    tbl.Main:AddSection("Boss Farming")

    local v42 = tbl.Main:AddDropdown({
        Name = "Select Boss",
        Description = "",
        Options = BossList,
        Callback = function(findBoss)
            _G.FindBoss = findBoss
        end,
    })

    BossDropdown = v42

    local v43 = tbl.Main:AddToggle({
        Name = "Auto Farm Boss",
        Description = "",
        Default = false,
        Callback = function(farmBoss)
            _G.FarmBoss = farmBoss
        end,
    })

    FarmBoss = v43

    local v44 = tbl.Main:AddToggle({
        Name = "Accept Quests",
        Description = "",
        Default = true,
        Callback = function(acceptQuestBoss)
            _G.AcceptQuestBoss = acceptQuestBoss
        end,
    })

    BossQ = v44

    local v45 = tbl.Main:AddToggle({
        Name = "Auto Farm All Boss",
        Default = false,
        Callback = function(autoFarmAllBoss)
            _G.AutoFarmAllBoss = autoFarmAllBoss
        end,
    })

    FarmAllBoss = v45
    tbl.Main:AddSection("Mastery Farming")

    tbl.Main:AddDropdown({
        Name = "Choose Island",
        Description = "",
        Options = {"Cake", "Bone"},
        Default = Bone,
        Callback = function(arg)
            SelectIsland = arg
        end,
    })

    tbl.Main:AddSlider({
        Title = "NPC Health % Switch to Weapon",
        Description = "Switches to mastery weapon moves when NPC HP drops below this percent",
        Min = 10,
        Max = 95,
        Default = 70,
        Callback = function(masteryHealthPct)
            _G.MasteryHealthPct = masteryHealthPct
        end,
    })

    tbl.Main:AddDropdown({
        Name = "Select Skills to Use",
        Description = "Select which skills to spam (locked skills are auto-skipped)",
        Options = {"Z", "X", "C", "V", "F", "Y"},
        Default = {"Z", "X", "C", "V", "F"},
        MultiSelect = true,
        Callback = function(selectedMasterySkills)
            _G.SelectedMasterySkills = selectedMasterySkills
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Mastery Fruits",
        Description = "",
        Default = false,
        Callback = function(farmMasteryDev)
            _G.FarmMastery_Dev = farmMasteryDev
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Mastery Gun",
        Description = "",
        Default = false,
        Callback = function(farmMasteryG)
            _G.FarmMastery_G = farmMasteryG
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Mastery All Sword",
        Description = "",
        Default = false,
        Callback = function(farmMasteryS)
            _G.FarmMastery_S = farmMasteryS
        end,
    })

    require(game.ReplicatedStorage.EventConfig.MagnetEvent26)
    tbl.Main:AddSection("Magnet Token")
    local v46 = tbl.Main:AddParagraph("Magnet Event Status", "Loading...")
    local Status = tbl.Main:AddParagraph("Status", "Status : Idle")

    SetMagnetStatus = function(status)
        if Status and Status.SetDesc then
            pcall(function()
                Status:SetDesc("Status : " .. status)
            end)
        end
    end

    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local now = os.time()
                local v47 = os.date("*t", now)
                local min = v47.min
                local sec = v47.sec
                local flag = min >= 0 and min < 10
                local flag2 = false

                for k, child in pairs(workspace.Enemies:GetChildren()) do
                    if child:IsA("Model") and (child:GetAttribute("MagnetEnemy") == true or string.find(string.lower(child.Name), "magnetized")) then
                        flag2 = true
                        break
                    end
                end

                local str7

                if flag2 then
                    local n = (10 - min) * 60 - sec
                    local n2 = n

                    if n < 0 then
                        n2 = 0
                    end

                    local n3 = math.floor(n2 / 60)
                    str7 = string.format("%s ACTIVE - Time Left: %02d:%02d (✅ Enemies Found)", "🟢", n3, n2 % 60)
                elseif flag then
                    local n = (10 - min) * 60 - sec
                    local n2 = n

                    if n < 0 then
                        n2 = 0
                    end

                    local n3 = math.floor(n2 / 60)
                    str7 = string.format("%s ACTIVE - Time Left: %02d:%02d", "🟢", n3, n2 % 60)
                else
                    local n = (60 - min) * 60 - sec
                    local n2 = n

                    if n <= 0 then
                        n2 = 0
                    end

                    local n3 = math.floor(n2 / 60)
                    str7 = string.format("%s INACTIVE - Next Event: %02d:%02d", "🔴", n3, n2 % 60)
                end

                v46:SetDesc(str7)
            end)
        end
    end)

    local v47 = _G
    local magnetEventSpawnIndex = _G.MagnetEventSpawnIndex
    local magnetEventSpawnIndex2 = magnetEventSpawnIndex or 1
    v47.MagnetEventSpawnIndex = magnetEventSpawnIndex2

    local magnetTokenToggle
    magnetTokenToggle = tbl.Main:AddToggle({
        Name = "Auto Farm Magnet Token",
        Default = false,
        Callback = function(autoMagnetToken)
            _G.AutoMagnetToken = autoMagnetToken
            local v48 = SetMagnetStatus
            local str7 = autoMagnetToken and "Starting..." or "Idle"
            v48(str7)

            if magnetTokenToggle and magnetTokenToggle.SetStatus then
                magnetTokenToggle:SetStatus(autoMagnetToken and "WAITING" or "OFF")
            end

            if not autoMagnetToken then
                _G.MagnetEventSpawnIndex = 1
            end
        end,
    })

    local oldSetMagnetStatus = SetMagnetStatus
    SetMagnetStatus = function(status)
        oldSetMagnetStatus(status)
        if magnetTokenToggle and magnetTokenToggle.SetStatus and _G.AutoMagnetToken then
            local low = string.lower(tostring(status or ""))
            if low:find("error", 1, true) then
                magnetTokenToggle:SetStatus("ERROR")
            elseif low:find("wait", 1, true) or low:find("idle", 1, true) or low:find("inactive", 1, true) then
                magnetTokenToggle:SetStatus("WAITING")
            else
                magnetTokenToggle:SetStatus("RUNNING")
            end
        end
    end

    tbl.Settings:AddSection("Settings / Configure")

    local v48 = tbl.Settings:AddToggle({
        Name = "Fast Attack",
        Description = "",
        Default = true,
        Callback = function(seriality)
            _G.Seriality = seriality
        end,
    })

    Initialize = v48

    local v49 = tbl.Settings:AddToggle({
        Name = "Bring Mobs",
        Description = "",
        Default = true,
        Callback = function(arg)
            _B = arg
        end,
    })

    Bringmob = v49

    tbl.Settings:AddToggle({
        Name = "Auto Hop Server with time",
        Default = false,
        Callback = function(autoHopServer)
            _G.AutoHopServer = autoHopServer

            if not autoHopServer then
                _G.HopTimer = nil
            end
        end,
    })

    tbl.Settings:AddSlider({
        Name = "Hop Delay (Minutes)",
        Min = 5,
        Max = 120,
        Default = 30,
        Increment = 1,
        Callback = function(arg)
            _G.HopDelay = arg * 60
        end,
    })

    tbl.Settings:AddToggle({
        Name = "Auto Set Spawn Point",
        Default = false,
        Callback = function(set)
            getgenv().Set = set

            if set then
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
                end)
            end
        end,
    })

    local v50 = tbl.Settings:AddToggle({
        Name = "Auto Turn on Buso",
        Description = "",
        Default = true,
        Callback = function(arg)
            Boud = arg
        end,
    })

    BusuAura = v50

    tbl.Settings:AddToggle({
        Name = "Auto Haki Observation",
        Default = false,
        Callback = function(observation)
            getgenv().Observation = observation
        end,
    })

    local v51 = tbl.Settings:AddToggle({
        Name = "Auto Turn on Race V3",
        Description = "",
        Default = false,
        Flag = "AutoTurnonRaceV3",
        Callback = function(raceClickAutov3)
            _G.RaceClickAutov3 = raceClickAutov3
        end,
    })

    RaceV3Aura = v51

    local v52 = tbl.Settings:AddToggle({
        Name = "Auto Turn on Race V4",
        Description = "",
        Default = false,
        Callback = function(raceClickAutov4)
            _G.RaceClickAutov4 = raceClickAutov4
        end,
    })

    RaceV4Aura = v52

    local v53 = tbl.Settings:AddToggle({
        Name = "Auto Turn on Spin  xyz",
        Description = "",
        Default = false,
        Callback = function(arg)
            RandomCFrame = arg
        end,
    })

    RandomAround = v53

    local v54 = tbl.Settings:AddToggle({
        Name = "Safe Mode",
        Description = "",
        Default = false,
        Callback = function(safemode)
            _G.Safemode = safemode
        end,
    })

    SafeModes = v54

    local v55 = tbl.Settings:AddToggle({
        Name = "Remove Hit VFX",
        Description = "Removes slash and sword visual effects for better visibility",
        Default = false,
        Callback = function(destroyHit)
            _G.DestroyHit = destroyHit
        end,
    })

    DisableHitVFX = v55
    rfSubmarineWorkerSpeak = {"SlashHit", "CurvedRing", "SwordSlash", "SlashTail"}

    local v56 = tbl.Settings:AddToggle({
        Name = "Remove Death & Respawned VFX",
        Description = "",
        Default = false,
        Callback = function(arg)
            RDeath = arg
        end,
    })

    RmvVFX = v56

    local v57 = tbl.Settings:AddToggle({
        Name = "Disable Notify",
        Description = "",
        Default = false,
        Callback = function(arg)
            RemoveDamage = arg
        end,
    })

    DisblesNotify = v57

    tbl.Settings:AddToggle({
        Name = "Anti AFK",
        Default = true,
        Callback = function(arg)
            if arg then
                local VirtualUser = game:GetService("VirtualUser")

                repeat
                    wait()
                until game:IsLoaded()

                game:GetService("Players").LocalPlayer.Idled:Connect(function()
                    VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                    wait(1)
                    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                end)
            end
        end,
    })

    tbl.Settings:AddToggle({
        Name = "Auto Anti - Admin Join Server",
        Description = "",
        Default = true,
        Callback = function(hopServerAdmin)
            getgenv().HopServerAdmin = hopServerAdmin
        end,
    })

    tbl.Settings:AddToggle({
        Name = "No Clip",
        Default = false,
        Callback = function(noClip)
            getgenv().NoClip = noClip
        end,
    })

    tbl.Esp:AddSection("Stats Upgrade")

    local v58 = tbl.Esp:AddSlider({
        Name = "Stats Value",
        Description = "",
        Default = 10,
        Min = 0,
        Max = 1000,
        Rounding = 1,
        Callback = function(arg)
            pSats = arg
        end,
    })

    StatusSelect = v58

    local v59 = tbl.Esp:AddToggle({
        Name = "Auto Melee",
        Description = "",
        Default = false,
        Callback = function(autoMelee)
            _G.Auto_Melee = autoMelee
        end,
    })

    StatsUpg = v59

    local v60 = tbl.Esp:AddToggle({
        Name = "Auto Swords",
        Description = "",
        Default = false,
        Callback = function(autoSword)
            _G.Auto_Sword = autoSword
        end,
    })

    StatsUpg = v60

    local v61 = tbl.Esp:AddToggle({
        Name = "Auto Gun",
        Description = "",
        Default = false,
        Callback = function(autoGun)
            _G.Auto_Gun = autoGun
        end,
    })

    StatsUpg = v61

    local v62 = tbl.Esp:AddToggle({
        Name = "Auto Blox Fruit",
        Description = "",
        Default = false,
        Callback = function(autoDevilFruit)
            _G.Auto_DevilFruit = autoDevilFruit
        end,
    })

    StatsUpg = v62

    local v63 = tbl.Esp:AddToggle({
        Name = "Auto Defense",
        Description = "",
        Default = false,
        Callback = function(autoDefense)
            _G.Auto_Defense = autoDefense
        end,
    })

    StatsUpg = v63
    tbl.Fish:AddSection("Fishing")

    tbl.Fish:AddDropdown({
        Name = "Select Fishing Rod",
        Description = "",
        Options = {
            "Fishing Rod",
            "Gold Rod",
            "Shark Rod",
            "Shell Rod",
            "Treasure Rod",
        },
        Default = "Fishing Rod",
        Callback = function(selectedRod)
            _G.SelectedRod = selectedRod
        end,
    })

    local v64 = tbl.Fish:AddDropdown({
        Name = "Select Bait",
        Description = "",
        Options = {
            "Basic Bait",
            "Kelp Bait",
            "Good Bait",
            "Abyssal Bait",
            "Frozen Bait",
            "Epic Bait",
            "Carnivore Bait",
        },
        Default = "Basic Bait",
        Callback = function(selectedBait)
            _G.SelectedBait = selectedBait

            if _G.AutoBuyBait then
                pcall(function()
                    Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
                end)
            end
        end,
    })

    BaitDropdown = v64

    local v65 = tbl.Fish:AddToggle({
        Name = "Auto Buy Bait",
        Description = "",
        Default = false,
        Callback = function(autoBuyBait)
            _G.AutoBuyBait = autoBuyBait

            if autoBuyBait then
                pcall(function()
                    Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
                end)
            end
        end,
    })

    BuyBaitToggle = v65

    local v66 = tbl.Fish:AddToggle({
        Name = "Auto Fishing",
        Description = "",
        Default = false,
        Callback = function(autoFishing)
            _G.AutoFishing = autoFishing
        end,
    })

    FishingToggle = v66

    local v67 = tbl.Fish:AddToggle({
        Name = "Auto Quest Fishing",
        Description = "",
        Default = false,
        Callback = function(autoFishingQuest)
            _G.AutoFishingQuest = autoFishingQuest
        end,
    })

    FishingQ = v67

    local v68 = tbl.Fish:AddToggle({
        Name = "Auto Complete Quest",
        Description = "",
        Default = false,
        Callback = function(autoQuestComplete)
            _G.AutoQuestComplete = autoQuestComplete

            if autoQuestComplete then
                pcall(function()
                    Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
                end)
            end
        end,
    })

    QuestToggle = v68

    local v69 = tbl.Fish:AddToggle({
        Name = "Auto Sell Fish",
        Description = "",
        Default = false,
        Callback = function(autoSellFish)
            _G.AutoSellFish = autoSellFish

            if autoSellFish then
                pcall(function()
                    Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
                end)
            end
        end,
    })

    SellFishToggle = v69

    local v70 = tbl.Fish:AddToggle({
        Name = "Auto Spam Skill Z",
        Description = "",
        Default = false,
        Callback = function(autoSkillZ)
            _G.AutoSkillZ = autoSkillZ
        end,
    })

    SpamSkillZ = v70

    tbl.Quests:AddSection("Sea Quest")

    local v71 = tbl.Quests:AddToggle({
        Name = "Auto Quest Sea 2",
        Description = "",
        Default = false,
        Callback = function(travelDres)
            _G.TravelDres = travelDres
        end,
    })

    TravelDress = v71

    local v72 = tbl.Quests:AddToggle({
        Name = "Auto Quest Sea 3",
        Description = "",
        Default = false,
        Callback = function(autoZou)
            _G.AutoZou = autoZou
        end,
    })

    Zou = v72
    tbl.Quests:AddSection("Tushita + Yama")

    local v73 = tbl.Quests:AddToggle({
        Name = "Auto Tushita Sword",
        Description = "",
        Default = false,
        Callback = function(autoTushita)
            _G.ZenAutoTushita = autoTushita
        end,
    })

    Q = v73

    local v74 = tbl.Quests:AddToggle({
        Name = "Auto Yama Sword",
        Description = "",
        Default = false,
        Callback = function(autoYama)
            _G.ZenAutoYama = autoYama
        end,
    })

    Q = v74
    tbl.Quests:AddSection("Skull Guitars / Misc")
    local v75 = tbl.Quests:AddParagraph("Skull Guitar Quests", "")

    spawn(function()
        while wait(0.2) do
            pcall(function()
                if Quest1 == true then
                    v75:SetDesc("Quest Number : Quest1")
                elseif Quest2 == true then
                    v75:SetDesc("Quest Number : Quest2")
                elseif Quest3 == true then
                    v75:SetDesc("Quest Number : Quest3")
                elseif Quest4 == true then
                    v75:SetDesc("Quest Number : Quest4")
                elseif GetWP("Skull Guitar") then
                    v75:SetDesc("Quest Number : Collect!!")
                else
                    v75:SetDesc("Quest Number : No Quest!!")
                end
            end)
        end
    end)

    tbl.Quests:AddToggle({
        Name = "Auto Skull Guitar",
        Description = "",
        Default = false,
        Callback = function(autoSoulGuitar)
            _G.Auto_Soul_Guitar = autoSoulGuitar
        end,
    })

    tbl.Quests:AddToggle({
        Name = "Auto Farm Material Skull Guitar",
        Description = "",
        Default = false,
        Callback = function(autoMatSoul)
            _G.AutoMatSoul = autoMatSoul
        end,
    })

    tbl.Quests:AddSection("Cursed Dual Katana")
    local v76 = tbl.Quests:AddParagraph("Number Cursed dual katana quests", "Quest Numbers :")

    spawn(function()
        while wait(0.2) do
            if _G.ZenCDKState ~= nil then
                v76:SetDesc("Quest Numbers : " .. tostring(_G.ZenCDKState))
            elseif QuestYama_1 == true then
                v76:SetDesc("Quest Numbers : yama quest 1")
            elseif QuestYama_2 == true then
                v76:SetDesc("Quest Numbers : yama quest 2")
            elseif QuestYama_3 == true then
                v76:SetDesc("Quest Numbers : yama quest 3")
            elseif QuestTushita_1 == true then
                v76:SetDesc("Quest Numbers : tushita quest 1")
            elseif QuestTushita_2 == true then
                v76:SetDesc("Quest Numbers : tushita quest 2")
            elseif GetWP("Cursed Dual Katana") then
                v76:SetDesc("Quest Numbers : CDK done!!")
            end
        end
    end)

    local v77 = tbl.Quests:AddToggle({
        Name = "Auto Get CDK [ Last Quest ]",
        Description = "",
        Default = false,
        Callback = function(cdk)
            _G.ZenCDK = cdk
        end,
    })

    Q = v77

    local v78 = tbl.Quests:AddToggle({
        Name = "Auto Yama CDK",
        Description = "",
        Default = false,
        Callback = function(cdkYm)
            _G.ZenCDK_YM = cdkYm
        end,
    })

    Q = v78

    local v79 = tbl.Quests:AddToggle({
        Name = "Auto Tushita CDK",
        Description = "",
        Default = false,
        Callback = function(cdkTs)
            _G.ZenCDK_TS = cdkTs
        end,
    })

    Q = v79
    tbl.Quests:AddSection("True Triple Katana Sword")

    tbl.Quests:AddButton({
        Name = "Buy Legendary Sword",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3")
        end,
    })

    tbl.Quests:AddButton({
        Name = "Buy True Triple Katana Sword",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
        end,
    })

    local v80 = tbl.Quests:AddToggle({
        Name = "Tween to Legendary Sword Dealer",
        Description = "",
        Default = false,
        Callback = function(tpLgS)
            _G.Tp_LgS = tpLgS
        end,
    })

    Q = v80
    tbl.Quests:AddSection("Pole / God Enal's")

    local v81 = tbl.Quests:AddToggle({
        Name = "Auto Pole V1",
        Description = "",
        Default = false,
        Callback = function(autoPole)
            _G.AutoPole = autoPole
        end,
    })

    Q = v81

    local v82 = tbl.Quests:AddToggle({
        Name = "Auto Pole V2 [Beta]",
        Description = "",
        Default = false,
        Callback = function(autoPoleV2)
            _G.AutoPoleV2 = autoPoleV2
        end,
    })

    Q = v82

    tbl.Quests:AddToggle({
        Name = "Auto Saw Sword",
        Description = "",
        Default = false,
        Callback = function(autoSaw)
            _G.AutoSaw = autoSaw
        end,
    })

    local v83 = tbl.Quests:AddToggle({
        Name = "Auto Saber Sword",
        Description = "",
        Default = false,
        Callback = function(autoSaber)
            _G.AutoSaber = autoSaber
        end,
    })

    Q = v83

    local v84 = tbl.Quests:AddToggle({
        Name = "Auto Cybrog",
        Description = "",
        Default = false,
        Callback = function(autoColShad)
            _G.AutoColShad = autoColShad
        end,
    })

    Q = v84

    local v85 = tbl.Quests:AddToggle({
        Name = "Auto Usoap's Hat",
        Description = "",
        Default = false,
        Callback = function(autoGetUsoap)
            _G.AutoGetUsoap = autoGetUsoap
        end,
    })

    Q = v85

    local v86 = tbl.Quests:AddToggle({
        Name = "Auto Bisento V2",
        Description = "",
        Default = false,
        Callback = function(greybeard)
            _G.Greybeard = greybeard
        end,
    })

    Q = v86

    local v87 = tbl.Quests:AddToggle({
        Name = "Auto Warden Sword",
        Description = "",
        Default = false,
        Callback = function(wardenBoss)
            _G.WardenBoss = wardenBoss
        end,
    })

    Q = v87

    local v88 = tbl.Quests:AddToggle({
        Name = "Auto Marine Coat",
        Description = "",
        Default = false,
        Callback = function(marinesCoat)
            _G.MarinesCoat = marinesCoat
        end,
    })

    Q = v88

    local v89 = tbl.Quests:AddToggle({
        Name = "Auto Swan Coat",
        Description = "",
        Default = false,
        Callback = function(swanCoat)
            _G.SwanCoat = swanCoat
        end,
    })

    Q = v89
    tbl.Quests:AddSection("Rengoku Sword")

    local v90 = tbl.Quests:AddToggle({
        Name = "Auto Rengoku Sword",
        Description = "",
        Default = false,
        Callback = function(iceBossRen)
            _G.IceBossRen = iceBossRen
        end,
    })

    Q = v90

    local v91 = tbl.Quests:AddToggle({
        Name = "Auto Key Rengoku",
        Description = "",
        Default = false,
        Callback = function(keysRen)
            _G.KeysRen = keysRen
        end,
    })

    Q = v91

    local v92 = tbl.Quests:AddToggle({
        Name = "Auto Dragon Trident",
        Description = "",
        Default = false,
        Callback = function(autoTridentW2)
            _G.AutoTridentW2 = autoTridentW2
        end,
    })

    Q = v92

    local v93 = tbl.Quests:AddToggle({
        Name = "Auto Long Sword",
        Description = "",
        Default = false,
        Callback = function(longsWord)
            _G.LongsWord = longsWord
        end,
    })

    Q = v93

    local v94 = tbl.Quests:AddToggle({
        Name = "Auto Black Spikey",
        Description = "",
        Default = false,
        Callback = function(blackSpikey)
            _G.BlackSpikey = blackSpikey
        end,
    })

    Q = v94

    local v95 = tbl.Quests:AddToggle({
        Name = "Auto Dark Blade V3",
        Description = "",
        Default = false,
        Callback = function(darkBladev3)
            _G.DarkBladev3 = darkBladev3
        end,
    })

    Q = v95

    local v96 = tbl.Quests:AddToggle({
        Name = "Auto Midnight Blade",
        Description = "",
        Default = false,
        Callback = function(autoEcBoss)
            _G.AutoEcBoss = autoEcBoss
        end,
    })

    Q = v96

    local v97 = tbl.Quests:AddToggle({
        Name = "Auto Darkbeard",
        Description = "",
        Default = false,
        Callback = function(autoDefDarkCoat)
            _G.Auto_Def_DarkCoat = autoDefDarkCoat
        end,
    })

    Q = v97

    local v98 = tbl.Quests:AddToggle({
        Name = "Auto Unlocked DonSwan",
        Description = "",
        Default = false,
        Callback = function(autoDonAcces)
            _G.Auto_DonAcces = autoDonAcces
        end,
    })

    Q = v98

    local v99 = tbl.Quests:AddToggle({
        Name = "Auto Swan Glasses",
        Description = "",
        Default = false,
        Callback = function(autoSwanGG)
            _G.Auto_SwanGG = autoSwanGG
        end,
    })

    Q = v99
    tbl.Quests:AddSection("Cavender + Twin Hooks + Bigmom")

    local v100 = tbl.Quests:AddToggle({
        Name = "Auto Bigmom",
        Description = "",
        Default = false,
        Callback = function(autoBigmom)
            _G.AutoBigmom = autoBigmom
        end,
    })

    Q = v100

    local v101 = tbl.Quests:AddToggle({
        Name = "Auto Canvendish Sword",
        Description = "",
        Default = false,
        Callback = function(autoCavender)
            _G.Auto_Cavender = autoCavender
        end,
    })

    Q = v101

    local v102 = tbl.Quests:AddToggle({
        Name = "Auto Twin Hooks",
        Description = "",
        Default = false,
        Callback = function(twinHook)
            _G.TwinHook = twinHook
        end,
    })

    Q = v102

    local v103 = tbl.Quests:AddToggle({
        Name = "Auto Serpent Bow",
        Description = "",
        Default = false,
        Callback = function(autoSerpentBow)
            _G.AutoSerpentBow = autoSerpentBow
        end,
    })

    Q = v103

    local v104 = tbl.Quests:AddToggle({
        Name = "Auto Lei Accessory",
        Description = "",
        Default = false,
        Callback = function(autoKilo)
            _G.AutoKilo = autoKilo
        end,
    })

    Q = v104
    tbl.Quests:AddSection("Buso/Aura Colours")

    local v105 = tbl.Quests:AddToggle({
        Name = "Auto Teleport Barista Cousin",
        Description = "",
        Default = false,
        Callback = function(tpMasterA)
            _G.Tp_MasterA = tpMasterA
        end,
    })

    Q = v105

    tbl.Quests:AddButton({
        Name = "Buy Buso Colors",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
        end,
    })

    local v106 = tbl.Quests:AddToggle({
        Name = "Auto Rainbow Colors",
        Description = "",
        Default = false,
        Callback = function(autoRainbowHaki)
            _G.Auto_Rainbow_Haki = autoRainbowHaki
        end,
    })

    Q = v106

    local v107 = tbl.Quests:AddToggle({
        Name = "Accept Rainbow Quest Faster",
        Description = "",
        Default = false,
        Callback = function(getQFast)
            _G.GetQFast = getQFast
        end,
    })

    Q = v107
    tbl.Quests:AddSection("Instinct / Observation")

    local v108 = tbl.Quests:AddToggle({
        Name = "Auto Farm Observation",
        Description = "",
        Default = false,
        Callback = function(obsFarm)
            _G.obsFarm = obsFarm
        end,
    })

    Q = v108

    local v109 = tbl.Quests:AddToggle({
        Name = "Auto Observation V2",
        Description = "",
        Default = false,
        Callback = function(autoKenVTWO)
            _G.AutoKenVTWO = autoKenVTWO
        end,
    })

    Q = v109

    local v110 = tbl.Quests:AddToggle({
        Name = "Auto Done Bartilo Quest",
        Description = "",
        Default = false,
        Callback = function(bartiloQuest)
            _G.Bartilo_Quest = bartiloQuest
        end,
    })

    Bartilo = v110

    local v111 = tbl.Quests:AddToggle({
        Name = "Auto Done Citizen Quest",
        Description = "",
        Default = false,
        Callback = function(citizenQuest)
            _G.CitizenQuest = citizenQuest
        end,
    })

    CitizenQ = v111

    local v112 = tbl.Quests:AddToggle({
        Name = "Auto Training Dummy",
        Description = "",
        Default = false,
        Callback = function(dummyMan)
            _G.DummyMan = dummyMan
        end,
    })

    Q = v112
    tbl.Quests:AddSection("Fighting Melee Styles")

    local v113 = tbl.Quests:AddToggle({
        Name = "Auto Superhuman",
        Description = "",
        Default = false,
        Callback = function(autoSuperHuman)
            _G.Auto_SuperHuman = autoSuperHuman
        end,
    })

    SuperHuman = v113

    local v114 = tbl.Quests:AddToggle({
        Name = "Auto DeathStep",
        Description = "",
        Default = false,
        Callback = function(autoDeathStep)
            _G.AutoDeathStep = autoDeathStep
        end,
    })

    DeathStep = v114

    local v115 = tbl.Quests:AddToggle({
        Name = "Auto Sharkman Karate",
        Description = "",
        Default = false,
        Callback = function(autoSharkManKarate)
            _G.Auto_SharkMan_Karate = autoSharkManKarate
        end,
    })

    SharkManV2 = v115

    local v116 = tbl.Quests:AddToggle({
        Name = "Auto ElectricClaw",
        Description = "",
        Default = false,
        Callback = function(autoElectricClaw)
            _G.Auto_Electric_Claw = autoElectricClaw
        end,
    })

    ElectricClaw = v116

    local v117 = tbl.Quests:AddToggle({
        Name = "Auto DragonTalon",
        Description = "",
        Default = false,
        Callback = function(autoDragonTalon)
            _G.AutoDragonTalon = autoDragonTalon
        end,
    })

    DragonTalon = v117

    local v118 = tbl.Quests:AddToggle({
        Name = "Auto Godhuman",
        Description = "",
        Default = false,
        Callback = function(autoGodHuman)
            _G.Auto_God_Human = autoGodHuman
        end,
    })

    Godhuman = v118

    local v119 = tbl.Quests:AddToggle({
        Name = "Auto SanguineArt",
        Description = "",
        Default = false,
        Callback = function(snaguine)
            _G.Snaguine = snaguine
        end,
    })

    SanguineArt = v119
    tbl.Race:AddSection("Mystic Island / Full Moon")
    local v120 = tbl.Race:AddParagraph("FullMoon Status", "")
    local v121 = tbl.Race:AddParagraph("Mirage Island Status", "")

    spawn(function()
        while wait(0.2) do
            if not workspace.Map:FindFirstChild("MysticIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
                v121:SetDesc("Mirage Island : False")
            else
                v121:SetDesc("Mirage Island : True")
            end
        end
    end)

    spawn(function()
        while wait(0.2) do
            pcall(function()
                local v122 = Getmoon()

                if v122 == "http://www.roblox.com/asset/?id=9709135895" then
                    v120:SetDesc("Moon : 0 / 8")
                elseif v122 == "http://www.roblox.com/asset/?id=9709139597" then
                    v120:SetDesc("Moon : 1 / 8")
                elseif v122 == "http://www.roblox.com/asset/?id=9709143733" then
                    v120:SetDesc("Moon : 2 / 8")
                elseif v122 == "http://www.roblox.com/asset/?id=9709149052" then
                    v120:SetDesc("Moon : 3 / 8 [ Next Night ]")
                elseif v122 == "http://www.roblox.com/asset/?id=9709149431" then
                    v120:SetDesc("Moon : 4 / 8 [ Full Moon ]")
                elseif v122 == "http://www.roblox.com/asset/?id=9709149680" then
                    v120:SetDesc("Moon : 5 / 8 [ Last Night ]")
                elseif v122 == "http://www.roblox.com/asset/?id=9709150086" then
                    v120:SetDesc("Moon : 6 / 8")
                elseif v122 == "http://www.roblox.com/asset/?id=9709150401" then
                    v120:SetDesc("Moon : 7 / 8")
                end
            end)
        end
    end)

    tbl.Race:AddToggle({
        Name = "Auto Find Mirage Island",
        Description = "",
        Default = false,
        Callback = function(findMirage)
            _G.ZenSea_FindMirage = findMirage
        end,
    })

    tbl.Race:AddToggle({
        Name = "Esp Mirage Island",
        Description = "",
        Value = false,
        Callback = function(arg)
            MirageIslandESP = arg

            if MirageIslandESP then
                task.spawn(function()
                    while MirageIslandESP do
                        if UpdateIslandMirageESP then
                            UpdateIslandMirageESP()
                        end

                        task.wait(1)
                    end
                end)
            elseif UpdateIslandMirageESP then
                UpdateIslandMirageESP()
            end
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Tween To Mirage Island",
        Description = "",
        Default = false,
        Callback = function(autoMysticIsland)
            _G.AutoMysticIsland = autoMysticIsland
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Tween To Highest Point",
        Description = "",
        Default = false,
        Callback = function(highestMirage)
            _G.HighestMirage = highestMirage
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Collect Gear",
        Description = "",
        Default = false,
        Callback = function(tpgear)
            _G.TPGEAR = tpgear
        end,
    })

    tbl.Race:AddToggle({
        Name = "Change Transparency can see",
        Description = "",
        Default = false,
        Callback = function(can)
            _G.can = can
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Tween Advanced Fruit Dealer",
        Description = "",
        Default = false,
        Callback = function(addealer)
            _G.Addealer = addealer
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Collect Mirage Chest",
        Description = "",
        Default = false,
        Callback = function(farmChestM)
            _G.FarmChestM = farmChestM
        end,
    })

    tbl.Race:AddButton({
        Name = "Talk With Stone",
        Description = "",
        Callback = function()
            replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Begin")
            replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
            replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Teleport")
            replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Continue")
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Look At Moon",
        Description = "",
        Default = false,
        Callback = function(arg)
            LookM = arg
        end,
    })

    tbl.Race:AddToggle({
        Name = "Look Moon + Auto V3",
        Description = "",
        Default = false,
        Callback = function(arg)
            LookMV3 = arg
        end,
    })

    tbl.Race:AddSection("Upgrade Races V2 And V3")

    local v122 = tbl.Race:AddToggle({
        Name = "Auto Upgrade Mink",
        Description = "",
        Default = false,
        Callback = function(autoMink)
            _G.Auto_Mink = autoMink
        end,
    })

    RaceMink = v122

    local v123 = tbl.Race:AddToggle({
        Name = "Auto Upgrade Human",
        Description = "",
        Default = false,
        Callback = function(autoHuman)
            _G.Auto_Human = autoHuman
        end,
    })

    RaceHuman = v123

    local v124 = tbl.Race:AddToggle({
        Name = "Auto Upgrade Angel",
        Description = "",
        Default = false,
        Callback = function(autoSkypiea)
            _G.Auto_Skypiea = autoSkypiea
        end,
    })

    RaceSky = v124

    local v125 = tbl.Race:AddToggle({
        Name = "Auto Upgrade FishMan",
        Description = "",
        Default = false,
        Callback = function(autoFish)
            _G.Auto_Fish = autoFish
        end,
    })

    RaceFish = v125
    tbl.Race:AddSection("Trials Quest V4")
    local v126 = tbl.Race:AddParagraph("Tiers V4 Status", "")

    spawn(function()
        pcall(function()
            while wait(0.2) do
                v126:SetDesc("Tiers - V4 :  " .. plr.Data.Race.C.Value)
            end
        end)
    end)

    local v127 = tbl.Race:AddToggle({
        Name = "Auto Pull Lever",
        Description = "",
        Default = false,
        Callback = function(lver)
            _G.Lver = lver
        end,
    })

    PullLv = v127

    local v128 = tbl.Race:AddToggle({
        Name = "Auto Train V4",
        Description = "",
        Default = false,
        Callback = function(acientOne)
            _G.AcientOne = acientOne
        end,
    })

    Train = v128

    tbl.Race:AddButton({
        Name = "Teleport to Temple of Time",
        Description = "",
        Callback = function()
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart then
                humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
            end

            if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
                local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

                if mapStash and mapStash:FindFirstChild("Temple of Time") then
                    mapStash["Temple of Time"].Parent = workspace.Map
                end
            end
        end,
    })

    tbl.Race:AddButton({
        Name = "Teleport to Ancient One",
        Description = "",
        Callback = function()
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart then
                humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
            end

            if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
                local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

                if mapStash and mapStash:FindFirstChild("Temple of Time") then
                    mapStash["Temple of Time"].Parent = workspace.Map
                end
            end

            task.wait(2)
            tween(CFrame.new(28981.552734375, 14888.4267578125, -120.245849609375))
        end,
    })

    tbl.Race:AddButton({
        Name = "Teleport to Ancient Clock",
        Description = "",
        Callback = function()
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
            local cframe = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
            local cframe2 = CFrame.new(29549, 15069, -88)

            if humanoidRootPart then
                humanoidRootPart.CFrame = cframe
            end

            task.delay(2, function()
                _tp(cframe2)
            end)

            if not workspace.Map:FindFirstChild("Temple of Time") and World3 then
                local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

                if mapStash and mapStash:FindFirstChild("Temple of Time") then
                    mapStash["Temple of Time"].Parent = workspace.Map
                end
            end
        end,
    })

    local v129 = tbl.Race:AddToggle({
        Name = "Auto Teleport to Race Doors",
        Description = "",
        Default = false,
        Callback = function(tpDoor)
            _G.TPDoor = tpDoor
        end,
    })

    Doors = v129

    local v130 = tbl.Race:AddToggle({
        Name = "Auto Complete Trial Race",
        Description = "",
        Default = false,
        Callback = function(completeTrials)
            _G.Complete_Trials = completeTrials
        end,
    })

    Trials = v130

    local v131 = tbl.Race:AddToggle({
        Name = "Auto Kill Player After Trial",
        Description = "",
        Default = false,
        Callback = function(defeating)
            _G.Defeating = defeating
        end,
    })

    AutoKill = v131
    tbl.Prehistoric:AddSection("Dojo Quest")

    tbl.Prehistoric:AddButton({
        Title = "Teleport To Dragon Dojo",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5661.5322265625, 1013.0907592773438, -334.9649963378906))
            _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
        end,
    })

    local v132 = tbl.Prehistoric:AddToggle({
        Name = "Auto Dojo Trainer",
        Description = "",
        Default = false,
        Callback = function(dojoo)
            _G.Dojoo = dojoo
        end,
    })

    DojoQ = v132

    local v133 = tbl.Prehistoric:AddToggle({
        Name = "Auto Dragon Hunter",
        Description = "",
        Default = false,
        Callback = function(farmBlazeEM)
            _G.FarmBlazeEM = farmBlazeEM
        end,
    })

    BlazeEM = v133
    tbl.Prehistoric:AddSection("Drago Trial")

    local v134 = tbl.Prehistoric:AddToggle({
        Name = "Tween To Upgrade Droco Trial",
        Description = "",
        Default = false,
        Callback = function(upgDrago)
            _G.UPGDrago = upgDrago
        end,
    })

    Toggle = v134

    local v135 = tbl.Prehistoric:AddToggle({
        Name = "Auto Drago (V1)",
        Description = "",
        Default = false,
        Callback = function(dragoV1)
            _G.DragoV1 = dragoV1
        end,
    })

    Toggle = v135

    local v136 = tbl.Prehistoric:AddToggle({
        Name = "Auto Drago (V2)",
        Description = "",
        Default = false,
        Callback = function(autoFireFlowers)
            _G.AutoFireFlowers = autoFireFlowers
        end,
    })

    fireflower = v136

    local v137 = tbl.Prehistoric:AddToggle({
        Name = "Auto Drago (V3)",
        Description = "",
        Default = false,
        Callback = function(dragoV3)
            _G.DragoV3 = dragoV3
        end,
    })

    Toggle = v137

    local v138 = tbl.Prehistoric:AddToggle({
        Name = "Auto Relic Drago Trial [Beta]",
        Description = "",
        Default = false,
        Callback = function(relic123)
            _G.Relic123 = relic123
        end,
    })

    Toggle = v138

    local v139 = tbl.Prehistoric:AddToggle({
        Name = "Auto Train Drago v4",
        Description = "",
        Default = false,
        Callback = function(trainDrago)
            _G.TrainDrago = trainDrago
        end,
    })

    Toggle = v139

    local v140 = tbl.Prehistoric:AddToggle({
        Name = "Tween to Drago Trials",
        Description = "",
        Default = false,
        Callback = function(tpDragoPrehis)
            _G.TpDrago_Prehis = tpDragoPrehis
        end,
    })

    dragoTpVolcano = v140

    local v141 = tbl.Prehistoric:AddToggle({
        Name = "Swap Drago Race",
        Description = "",
        Default = false,
        Callback = function(buyDrago)
            _G.BuyDrago = buyDrago
        end,
    })

    bdrago = v141

    local v142 = tbl.Prehistoric:AddToggle({
        Name = "Upgrade Dragon Talon With Uzoth",
        Description = "",
        Default = false,
        Callback = function(dtUzoth)
            _G.DT_Uzoth = dtUzoth
        end,
    })

    UpTalon = v142
    tbl.Prehistoric:AddSection("Volcanic Crafting")

    tbl.Prehistoric:AddButton({
        Name = "Craft Dragonheart",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "Dragonheart"}))
        end,
    })

    tbl.Prehistoric:AddButton({
        Name = "Craft Dragonstorm",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "Dragonstorm"}))
        end,
    })

    tbl.Prehistoric:AddButton({
        Name = "Craft Dino Hood",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "DinoHood"}))
        end,
    })

    tbl.Prehistoric:AddButton({
        Name = "Craft T-Rex Skull",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "TRexSkull"}))
        end,
    })

    tbl.Prehistoric:AddSection("Prehistoric Island")
    local v143 = tbl.Prehistoric:AddParagraph("Prehistoric Island Status", "")

    spawn(function()
        while wait(0.2) do
            if not workspace.Map:FindFirstChild("PrehistoricIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
                v143:SetDesc("Prehistoric Island : False")
            else
                v143:SetDesc("Prehistoric Island : True")
            end
        end
    end)

    tbl.Prehistoric:AddButton({
        Name = "Craft Volcanic Magnet",
        Callback = function()
            game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]:InvokeServer("PossibleHardcode", "Volcanic Magnet")
        end,
    })

    tbl.Prehistoric:AddToggle({
        Name = "Craft Volcanic Magnet",
        Default = false,
        Callback = function(autoCraftVolcanic)
            getgenv().AutoCraftVolcanic = autoCraftVolcanic
        end,
    })

    tbl.Prehistoric:AddToggle({
        Name = "Auto Find Prehistoric Island",
        Description = "",
        Default = false,
        Callback = function(prehisFind)
            _G.ZenSea_Prehis_Find = prehisFind
        end,
    })

    tbl.Prehistoric:AddToggle({
        Name = "Auto Start Prehistoric Event",
        Default = false,
        Callback = function(autoStartPrehistoric)
            _G.AutoStartPrehistoric = autoStartPrehistoric
        end,
    })

    tbl.Prehistoric:AddToggle({
        Name = "Auto Patch Prehistoric Event",
        Description = "",
        Default = false,
        Callback = function(prehisSkills)
            _G.Prehis_Skills = prehisSkills
            PrehisUser.Skills = prehisSkills
        end,
    })

    local v144 = tbl.Prehistoric:AddToggle({
        Name = "Kill Aura",
        Description = "",
        Default = false,
        Callback = function(killAuraFull)
            _G.KillAuraFull = killAuraFull
        end,
    })

    Kaura = v144

    local v145 = tbl.Prehistoric:AddToggle({
        Name = "Auto Collect Dino Bones",
        Description = "",
        Default = false,
        Callback = function(prehisDb)
            _G.Prehis_DB = prehisDb
        end,
    })

    Vocan = v145

    local v146 = tbl.Prehistoric:AddToggle({
        Name = "Auto Collect Dragon Eggs",
        Description = "",
        Default = false,
        Callback = function(prehisDe)
            _G.Prehis_DE = prehisDe
            PrehisUser.DE = prehisDe
        end,
    })

    Vocan = v146

    local v147 = tbl.Prehistoric:AddToggle({
        Name = "Auto Reset When Complete Volcano",
        Description = "",
        Default = false,
        Callback = function(resetPH)
            _G.ResetPH = resetPH
        end,
    })

    Toggle = v147
    ListSeaBoat = ListSeaBoat or { "Dinghy", "PirateSloop", "PirateBrigade", "PirateGrandBrigade", "MarineSloop", "MarineBrigade", "MarineGrandBrigade", "Beast Hunter", "Lantern", "Guardian", "Grand Brigade", "Sloop", "The Sentinel" }
    ListSeaZone = ListSeaZone or { "Level 1", "Level 2", "Level 3", "Level 4", "Level 5", "Level 6", "Infinite" }

    tbl.SeaEvent:AddSection("Sea Event / Setting Sail")
    local seaStatusPara = tbl.SeaEvent:AddParagraph("Auto Sea Status", "Idle")
    spawn(function()
        while wait(0.5) do
            pcall(function()
                seaStatusPara:SetDesc(tostring(_G.ZenSeaState or "Idle"))
            end)
        end
    end)


    tbl.SeaEvent:AddButton({
        Name = "Remove Lighting Effect",
        Callback = function()
            game:GetService("Lighting").BaseAtmosphere:Destroy()
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Ship Speed Modifier",
        Default = false,
        Callback = function(speedBoat)
            getgenv().SpeedBoat = speedBoat
        end,
    })

    game:GetService("RunService").RenderStepped:Connect(function()
        if getgenv().SpeedBoat then
            local localPlayer = game:GetService("Players").LocalPlayer

            if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character.Humanoid.Sit then
                for k, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
                    local vehicleSeat = child:FindFirstChildWhichIsA("VehicleSeat")

                    if vehicleSeat then
                        vehicleSeat.MaxSpeed = SetSpeedBoat
                    end
                end
            end
        end
    end)

    tbl.SeaEvent:AddSlider({
        Name = "Ship Speed",
        Min = 0,
        Max = 1000,
        Increment = 1,
        Default = 300,
        Callback = function(arg)
            SetSpeedBoat = arg
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Press W",
        Default = false,
        Callback = function(autoPressW)
            getgenv().AutoPressW = autoPressW
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "No Clip Ship",
        Default = false,
        Callback = function(noClipShip)
            getgenv().NoClipShip = noClipShip
        end,
    })

    tbl.SeaEvent:AddSection("Crafting Items")

    tbl.SeaEvent:AddButton({
        Name = "Craft SharkTooth",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "SharkTooth"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft TerrorJaw",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "TerrorJaw"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft SharkAnchor",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "SharkAnchor"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft LeviathanCrown",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanCrown"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft LeviathanShield",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanShield"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft LeviathanBoat",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanBoat"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft LegendaryScroll",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LegendaryScroll"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft MythicalScroll",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "MythicalScroll"}))
        end,
    })

    tbl.SeaEvent:AddSection("Choose Sea Event")

    local v148 = tbl.SeaEvent:AddDropdown({
        Name = "Select Boats",
        Options = ListSeaBoat,
        Callback = function(selectedBoat)
            _G.SelectedBoat = selectedBoat
        end,
    })

    Q = v148

    tbl.SeaEvent:AddButton({
        Name = "Buy Boats",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
        end,
    })

    local v149 = tbl.SeaEvent:AddDropdown({
        Name = "Select Sea Level",
        Options = ListSeaZone,
        Callback = function(dangerSc)
            _G.DangerSc = dangerSc
        end,
    })

    Q = v149

    local v150 = tbl.SeaEvent:AddToggle({
        Name = "Auto Sail Boat",
        Description = "",
        Default = false,
        Callback = function(sailBoats)
            _G.ZenSea_SailBoats = sailBoats
        end,
    })

    Q = v150
    tbl.SeaEvent:AddSection("Entity Sea Event")

    tbl.SeaEvent:AddToggle({
        Name = "Auto Shark",
        Description = "",
        Default = false,
        Callback = function(shark)
            _G.ZenSea_Shark = shark
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Piranha",
        Description = "",
        Default = false,
        Callback = function(piranha)
            _G.ZenSea_Piranha = piranha
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Terror Shark",
        Description = "",
        Default = false,
        Callback = function(terrorShark)
            _G.ZenSea_TerrorShark = terrorShark
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Fish Crew Member",
        Description = "",
        Default = false,
        Callback = function(mobCrew)
            _G.ZenSea_MobCrew = mobCrew
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Haunted Crew Member",
        Description = "",
        Default = false,
        Callback = function(hcm)
            _G.ZenSea_HCM = hcm
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Attack PirateGrandBrigade",
        Description = "",
        Default = false,
        Callback = function(pgb)
            _G.ZenSea_PGB = pgb
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Attack Fish Boat",
        Description = "",
        Default = false,
        Callback = function(fishBoat)
            _G.ZenSea_FishBoat = fishBoat
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Attack Sea Beast",
        Description = "",
        Default = false,
        Callback = function(seaBeast1)
            _G.ZenSea_SeaBeast1 = seaBeast1
        end,
    })

    tbl.SeaEvent:AddSection("Kitsune Island / Event")
    local v151 = tbl.SeaEvent:AddParagraph("Kitsune Island Status", "")

    spawn(function()
        while wait(0.2) do
            if not workspace.Map:FindFirstChild("KitsuneIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
                v151:SetDesc("Kitsune Island : False")
            else
                v151:SetDesc("Kitsune Island : True")
            end
        end
    end)

    tbl.SeaEvent:AddToggle({
        Name = "Auto Find Kitsune Island",
        Description = "",
        Default = false,
        Callback = function(autofindKitIs)
            _G.ZenSea_AutofindKitIs = autofindKitIs
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Teleport to Shrine Actived",
        Description = "",
        Default = false,
        Callback = function(tweenShrine)
            _G.ZenSea_tweenShrine = tweenShrine
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Collect Azure Ember",
        Description = "",
        Default = false,
        Callback = function(collectEmber)
            _G.ZenSea_Collect_Ember = collectEmber
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Trade Azure Ember",
        Description = "",
        Default = false,
        Callback = function(tradeEmber)
            _G.ZenSea_Trade_Ember = tradeEmber
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Trade Items Azure",
        Description = "",
        Callback = function()
            replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Talk with kitsune statue",
        Description = "",
        Callback = function()
            replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
        end,
    })

    tbl.SeaEvent:AddSection("Frozen Dimension Event")
    local v152 = tbl.SeaEvent:AddParagraph("FrozenDimension Status", "")

    spawn(function()
        pcall(function()
            while wait(0.2) do
                if workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
                    v152:SetDesc("Frozen Dimension : True")
                else
                    v152:SetDesc("Frozen Dimension : False")
                end
            end
        end)
    end)

    local v153 = tbl.SeaEvent:AddParagraph("Spy Status", "")

    spawn(function()
        while wait(0.2) do
            pcall(function()
                local v154 = string.match(replicated.Remotes.CommF_:InvokeServer("InfoLeviathan", "1"), "%d+")

                if v154 then
                    v153:SetDesc("Spy Leviathan : " .. tostring(v154))

                    if tonumber(v154) == 5 then
                        v153:SetDesc("Spy Leviathan : Already Done!!")
                    end
                end
            end)
        end
    end)

    tbl.SeaEvent:AddButton({
        Name = "Buy Spy",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Teleport Frozen Dimension",
        Description = "",
        Default = false,
        Callback = function(frozenTP)
            _G.ZenSea_FrozenTP = frozenTP
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Drive To Hydra Island",
        Description = "",
        Default = false,
        Callback = function(sailBoatHydra)
            _G.ZenSea_SailBoat_Hydra = sailBoatHydra
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Attack Leviathan",
        Description = "",
        Default = false,
        Callback = function(leviathan1)
            _G.ZenSea_Leviathan1 = leviathan1
        end,
    })

    tbl.Esp:AddSection("Esp")

    tbl.Esp:AddToggle({
        Name = "Esp Berry",
        Description = "",
        Default = false,
        Callback = function(arg)
            BerryEsp = arg

            if arg then
                task.spawn(function()
                    while BerryEsp do
                        berriesEsp()
                        task.wait()
                    end
                end)
            else
                for i, child in ipairs(workspace:GetChildren()) do
                    if child:IsA("Part") and child.Name:match("BerryEspPart_.*") then
                        child:Destroy()
                    end
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Player",
        Description = "",
        Default = false,
        Callback = function(arg)
            PlayerEsp = arg

            if arg then
                task.spawn(function()
                    while PlayerEsp do
                        EspPly()
                        task.wait()
                    end
                end)
            else
                local v154 = next
                local children, v155 = game.Players:GetChildren()

                for k, v156 in v154, children, v155 do
                    pcall(function()
                        if not isnil(v156.Character) and not isnil(v156.Character.Head) and v156.Character.Head:FindFirstChild("NameEsp" .. Number) then
                            v156.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Chest",
        Description = "",
        Default = false,
        Callback = function(arg)
            ChestESP = arg

            if arg then
                task.spawn(function()
                    while ChestESP do
                        ChestEsp()
                        task.wait()
                    end
                end)
            else
                for i, v154 in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
                    local chestEspAttachment = v154:FindFirstChild("ChestEspAttachment")

                    if chestEspAttachment then
                        chestEspAttachment:Destroy()
                    end
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Fruit",
        Description = "",
        Default = false,
        Callback = function(arg)
            DevilFruitESP = arg

            if arg then
                task.spawn(function()
                    while DevilFruitESP do
                        DevEsp()
                        task.wait()
                    end
                end)
            else
                local v154 = next
                local children, v155 = workspace:GetChildren()

                for k, v156 in v154, children, v155 do
                    pcall(function()
                        if v156:FindFirstChild("Handle") and v156.Handle:FindFirstChild("NameEsp" .. Number) then
                            v156.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Island",
        Description = "",
        Default = false,
        Callback = function(arg)
            IslandESP = arg

            if arg then
                task.spawn(function()
                    while IslandESP do
                        LocationEsp()
                        task.wait()
                    end
                end)
            else
                local v154 = next
                local children, v155 = workspace._WorldOrigin.Locations:GetChildren()

                for k, v156 in v154, children, v155 do
                    pcall(function()
                        if v156:FindFirstChild("NameEsp") then
                            v156:FindFirstChild("NameEsp"):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Flower",
        Description = "",
        Default = false,
        Callback = function(arg)
            FlowerESP = arg

            if arg then
                task.spawn(function()
                    while FlowerESP do
                        flowerEsp()
                        task.wait()
                    end
                end)
            else
                for k, child in pairs(workspace:GetChildren()) do
                    pcall(function()
                        if (child.Name == "Flower2" or child.Name == "Flower1") and child:FindFirstChild("NameEsp" .. Number) then
                            child:FindFirstChild("NameEsp" .. Number):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Legendary Sword",
        Description = "",
        Default = false,
        Callback = function(arg)
            LegenS = arg

            if arg then
                task.spawn(function()
                    while LegenS do
                        LegenSword()
                        task.wait()
                    end
                end)
            elseif workspace:FindFirstChild("Lgd") then
                workspace:FindFirstChild("Lgd"):Destroy()
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Haki Color",
        Description = "",
        Default = false,
        Callback = function(arg)
            ColorEsp = arg

            if arg then
                task.spawn(function()
                    while ColorEsp do
                        HakiClorEsp()
                        task.wait()
                    end
                end)
            elseif workspace:FindFirstChild("Gay") then
                workspace:FindFirstChild("Gay"):Destroy()
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Gear",
        Description = "",
        Default = false,
        Callback = function(arg)
            ESPGear = arg

            if arg then
                task.spawn(function()
                    while ESPGear do
                        gearEsp()
                        task.wait()
                    end
                end)
            else
                local mysticIsland = workspace.Map:FindFirstChild("MysticIsland")
                local v154 = pairs
                local descendants = mysticIsland and mysticIsland:GetDescendants() or {}

                for k, descendant in v154(descendants) do
                    pcall(function()
                        if descendant:FindFirstChild("NameEsp") then
                            descendant:FindFirstChild("NameEsp"):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp SeaEvent Island",
        Description = "",
        Default = false,
        Callback = function(arg)
            EspEventIsland = arg

            if arg then
                task.spawn(function()
                    while EspEventIsland do
                        EventIslandEsp()
                        task.wait()
                    end
                end)
            else
                for k, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
                    pcall(function()
                        if child:FindFirstChild("NameEsp") then
                            child:FindFirstChild("NameEsp"):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Advanced Dealer",
        Description = "",
        Default = false,
        Callback = function(arg)
            advanEsp = arg

            if arg then
                task.spawn(function()
                    while advanEsp do
                        AdvanFruitEsp()
                        task.wait()
                    end
                end)
            elseif workspace:FindFirstChild("Adv") then
                workspace:FindFirstChild("Adv"):Destroy()
            end
        end,
    })

    tbl.Raids:AddSection("Fruits Options")
    local v154 = tbl.Raids:AddParagraph("Stock Fruit", "Loading...")

    task.spawn(function()
        while task.wait(60) do
            pcall(function()
                v154:SetDesc(getFruitStock())
            end)
        end
    end)

    pcall(function()
        v154:SetDesc(getFruitStock())
    end)

    local v155 = tbl.Raids:AddToggle({
        Name = "Auto Random Fruit",
        Description = "",
        Default = false,
        Callback = function(randomAuto)
            _G.Random_Auto = randomAuto
            _G.RandomFruitCooldown = nil
        end,
    })

    RandomFF = v155

    local v156 = tbl.Raids:AddToggle({
        Name = "Auto Drop Fruit",
        Description = "",
        Default = false,
        Callback = function(dropFruit)
            _G.DropFruit = dropFruit
        end,
    })

    DropF = v156

    local v157 = tbl.Raids:AddToggle({
        Name = "Auto Store Fruit",
        Description = "",
        Default = false,
        Callback = function(storeF)
            _G.StoreF = storeF
        end,
    })

    StoredF = v157

    local v158 = tbl.Raids:AddToggle({
        Name = "Auto Tween to Fruit",
        Description = "",
        Default = false,
        Callback = function(twFruits)
            _G.TwFruits = twFruits
        end,
    })

    TwF = v158

    local v159 = tbl.Raids:AddToggle({
        Name = "Auto Collect Fruit",
        Description = "",
        Default = false,
        Callback = function(instanceF)
            _G.InstanceF = instanceF
        end,
    })

    BringF = v159

    tbl.Raids:AddDropdown({
        Name = "Select Fruit Shop",
        Options = {
            "Rocket-Rocket",
            "Spin-Spin",
            "Blade-Blade",
            "Spring-Spring",
            "Bomb-Bomb",
            "Smoke-Smoke",
            "Spike-Spike",
            "Flame-Flame",
            "Ice-Ice",
            "Sand-Sand",
            "Dark-Dark",
            "Eagle-Eagle",
            "Diamond-Diamond",
            "Light-Light",
            "Rubber-Rubber",
            "Ghost-Ghost",
            "Magma-Magma",
            "Quake-Quake",
            "Buddha-Buddha",
            "Love-Love",
            "Creation-Creation",
            "Spider-Spider",
            "Sound-Sound",
            "Phoenix-Phoenix",
            "Portal-Portal",
            "Lightning-Lightning",
            "Pain-Pain",
            "Blizzard-Blizzard",
            "Gravity-Gravity",
            "T-Rex-T-Rex",
            "Mammoth-Mammoth",
            "Dough-Dough",
            "Shadow-Shadow",
            "Venom-Venom",
            "Gas-Gas",
            "Control-Control",
            "Spirit-Spirit",
            "Leopard-Leopard",
            "Yeti-Yeti",
            "Kitsune-Kitsune",
            "Dragon-Dragon",
        },
        Callback = function(selectFruit)
            getgenv().SelectFruit = selectFruit
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Buy Fruit Shop",
        Default = false,
        Callback = function(autoBuyFruitSniper)
            getgenv().AutoBuyFruitSniper = autoBuyFruitSniper
        end,
    })

    tbl.Raids:AddSection("Dungeon Event / Raiding")

    DungeonTables = {
        "Flame",
        "Ice",
        "Quake",
        "Light",
        "Dark",
        "String",
        "Rumble",
        "Magma",
        "Human: Buddha",
        "Sand",
        "Bird: Phoenix",
        "Dough",
    }

    local v160 = tbl.Raids:AddDropdown({
        Name = "Select Chip",
        Description = "",
        Options = DungeonTables,
        Callback = function(selectChip)
            _G.SelectChip = selectChip
        end,
    })

    Q = v160

    local v161 = tbl.Raids:AddToggle({
        Name = "Auto Select Dungeon Chip",
        Description = "",
        Default = false,
        Callback = function(autoSelectDungeon)
            _G.AutoSelectDungeon = autoSelectDungeon
        end,
    })

    Q = v161

    tbl.Raids:AddToggle({
        Name = "Get Fruit In Inventory Below 1M",
        Default = false,
        Callback = function(autoGetFruit)
            getgenv().AutoGetFruit = autoGetFruit
        end,
    })

    tbl.Raids:AddButton({
        Name = "Buy Dungeon Chips [Beli]",
        Description = "",
        Callback = function()
            if not GetBP("Special Microchip") then
                replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
            end
        end,
    })

    tbl.Raids:AddButton({
        Name = "Buy Dungeon Chips [Devil Fruit]",
        Description = "",
        Callback = function()
            if GetBP("Special Microchip") then
                return
            end
            local tbl2 = {}
            local v162 = next
            local response, v163 = replicated:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

            for k, v164 in v162, response, v163 do
                if v164.Price <= 490000 then
                    table.insert(tbl2, v164.Name)
                end
            end

            local v164, v165, v166 = pairs(tbl2)
            local v167 = v166
            local v168 = v164
            local v169 = v165

            while true do
                local v170, v171 = v168(v169, v167)
                if v170 == nil then
                    break
                end

                for k in pairs(DungeonTables) do
                    if not GetBP("Special Microchip") then
                        replicated.Remotes.CommF_:InvokeServer("LoadFruit", tostring(v171))
                        replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
                    end
                end

                v167 = v170
            end
        end,
    })

    local v162 = tbl.Raids:AddToggle({
        Name = "Auto Buy Chip [Beli]",
        Description = "",
        Default = false,
        Callback = function(autoChipBeli)
            _G.AutoChipBeli = autoChipBeli
        end,
    })

    AutoChipBeli = v162

    local v163 = tbl.Raids:AddToggle({
        Name = "Auto Buy Chip [Devil Fruit]",
        Description = "",
        Default = false,
        Callback = function(autoChipFruit)
            _G.AutoChipFruit = autoChipFruit
        end,
    })

    AutoChipFruit = v163

    local v164 = tbl.Raids:AddToggle({
        Name = "Auto Start Raid",
        Description = "",
        Default = false,
        Callback = function(autoStartRaid)
            _G.Auto_StartRaid = autoStartRaid
        end,
    })

    StartR = v164

    local v165 = tbl.Raids:AddToggle({
        Name = "Auto Raid + Next Island",
        Description = "",
        Default = false,
        Callback = function(raiding)
            _G.Raiding = raiding
        end,
    })

    Raiding = v165

    local v166 = tbl.Raids:AddToggle({
        Name = "Kill Aura (Island 4 & 5)",
        Description = "",
        Default = false,
        Callback = function(killAuraRaid)
            _G.KillAuraRaid = killAuraRaid
        end,
    })

    KillAuraRaid = v166

    tbl.Raids:AddToggle({
        Name = "Auto Awakening",
        Description = "",
        Default = false,
        Callback = function(autoAwakener)
            _G.Auto_Awakener = autoAwakener
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Teleport To Lab",
        Default = false,
        Callback = function(tpLab)
            _G.TpLab = tpLab

            while _G.TpLab do
                wait()

                if _G.TpLab then
                    if World2 and _G.TpLab then
                        _tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
                    elseif World3 and _G.TpLab then
                        _tp(CFrame.new(-5046, 314, -2960))
                    end
                end
            end
        end,
    })

    tbl.Raids:AddSection("Items Law/Order Sword")

    tbl.Raids:AddButton({
        Name = "Buy Microchip Law",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
        end,
    })

    tbl.Raids:AddButton({
        Name = "Start Law Raids",
        Description = "",
        Callback = function()
            fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Buy Microchip Law",
        Description = "",
        Default = false,
        Callback = function(autoBuyMicrochipLaw)
            getgenv().AutoBuyMicrochipLaw = autoBuyMicrochipLaw
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Start Law Raids",
        Description = "",
        Default = false,
        Callback = function(autoStartLawRaids)
            getgenv().AutoStartLawRaids = autoStartLawRaids
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Kill Law",
        Description = "",
        Default = false,
        Callback = function(autoLawKak)
            _G.AutoLawKak = autoLawKak
        end,
    })

    tbl.Raids:AddSection("Raids Dungeons")

    tbl.Raids:AddToggle({
        Name = "Auto Farm Dungeon",
        Description = "",
        Default = false,
        Callback = function(autoFarmDungeon)
            _G.AutoFarmDungeon = autoFarmDungeon
        end,
    })

    tbl.Raids:AddToggle({
        Name = "TP Exit (1)",
        Default = false,
        Callback = function(tpFloor1)
            _G.TPFloor1 = tpFloor1
        end,
    })

    tbl.Raids:AddToggle({
        Name = "TP Exit (2)",
        Default = false,
        Callback = function(tpFloor2)
            _G.TPFloor2 = tpFloor2
        end,
    })

    tbl.Raids:AddToggle({
        Name = "TP Exit (3)",
        Default = false,
        Callback = function(tpFloor3)
            _G.TPFloor3 = tpFloor3
        end,
    })

    tbl.Raids:AddToggle({
        Name = "TP Exit (4)",
        Default = false,
        Callback = function(tpFloor4)
            _G.TPFloor4 = tpFloor4
        end,
    })

    tbl.Combat:AddSection("Combat / AimBot")
end

local v2 = tbl.Combat:AddParagraph("All Players On Server", "")

spawn(function()
    while wait(Sec) do
        pcall(function()
            local n = #game:GetService("Players"):GetPlayers()

            if n == 12 then
                v2:SetDesc("All Players : " .. n .. " / 12 [Max]")
            else
                v2:SetDesc("All Players : " .. n .. " / 12")
            end
        end)
    end
end)

local v3 = tbl.Combat:AddParagraph("Aimbot Status", "")

Checking_AimStatus = function()
    if _G.AimCam then
        return "Aimbot Camera"
    end

    if not _G.AimbotGun then
        return ""
    end
    return "Aimbot Guns"
end

spawn(function()
    while wait(0.2) do
        pcall(function()
            if _G.AimMethod then
                if not _G.AimCam and not _G.AimbotGun then
                    v3:SetDesc("Aimbot - Skills : True")
                else
                    v3:SetDesc("Aimbot - " .. Checking_AimStatus() .. " : True")
                end
            else
                v3:SetDesc("Aimbot - Skills : False")
            end
        end)
    end
end)

tbl.Combat:AddDropdown({
    Name = "Select Players",
    Description = "",
    Options = PlrList,
    Callback = function(playersList)
        _G.PlayersList = playersList
    end,
})

tbl.Combat:AddToggle({
    Name = "Teleport To Select Players",
    Description = "",
    Default = false,
    Callback = function(tpPly)
        _G.TpPly = tpPly
    end,
})

tbl.Combat:AddToggle({
    Name = "Spectate Select Players",
    Description = "",
    Default = false,
    Callback = function(arg)
        SpectatePlys = arg
    end,
})

tbl.Combat:AddDropdown({
    Name = "Select Aim Method",
    Description = "",
    Options = {"Aim Player", "Nearest Aim"},
    Callback = function(arg)
        ABmethod = arg
    end,
})

tbl.Combat:AddToggle({
    Name = "Aimbot Method Skills",
    Description = "",
    Default = false,
    Callback = function(aimMethod)
        _G.AimMethod = aimMethod
    end,
})

tbl.Combat:AddToggle({
    Name = "Aimbot Camera Closet Players",
    Description = "",
    Default = false,
    Callback = function(aimCam)
        _G.AimCam = aimCam
    end,
})

tbl.Combat:AddSection("Quests Players")

tbl.Combat:AddButton({
    Name = "Get player quests",
    Description = "",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
        end)
    end,
})

tbl.Combat:AddToggle({
    Name = "Auto Get PlayerQuest",
    Description = "",
    Default = false,
    Callback = function(autoReceivePlayerQuest)
        _G.AutoReceivePlayerQuest = autoReceivePlayerQuest
    end,
})

tbl.Combat:AddToggle({
    Name = "Auto Kill Player Quest",
    Default = false,
    Callback = function(autoPlayerHunter)
        _G.AutoPlayerHunter = autoPlayerHunter

        if not autoPlayerHunter then
            Useskill = false
        end
    end,
})

tbl.Combat:AddToggle({
    Name = "Auto Enable PvP",
    Description = "",
    Default = false,
    Callback = function(autoPvP)
        _G.AutoPvP = autoPvP
    end,
})

tbl.Combat:AddToggle({
    Name = "Auto Safe Mode",
    Default = false,
    Callback = function(safeMode)
        _G.SafeMode = safeMode
    end,
})

tbl.Combat:AddSection("LocalPlayer Settings")

tbl.Combat:AddToggle({
    Name = "Enable Fly",
    Default = false,
    Callback = function(arg)
        toggleFly(arg)
    end,
})

tbl.Combat:AddSlider({
    Name = "Speed Fly Mode",
    Min = 10,
    Max = 200,
    Default = 50,
    Callback = function(arg)
        updateFlySpeed(arg)
    end,
})

tbl.Combat:AddToggle({
    Name = "Dash No Cooldown",
    Default = false,
    Callback = function(dodgeNoCD)
        getgenv().DodgeNoCD = dodgeNoCD
    end,
})

tbl.Combat:AddToggle({
    Name = "Instance Mink V3 [ INF ]",
    Description = "",
    Default = false,
    Callback = function(arg)
        InfAblities = arg
    end,
})

tbl.Combat:AddToggle({
    Name = "Instance Energy [ INF ]",
    Description = "",
    Default = false,
    Callback = function(arg)
        infEnergy = arg

        if arg then
            getInfinity_Ability("Energy", infEnergy)
        end
    end,
})

tbl.Combat:AddToggle({
    Name = "Instance Soru [ INF ]",
    Description = "",
    Default = false,
    Callback = function(infSoru)
        _G.InfSoru = infSoru

        if infSoru then
            getInfinity_Ability("Soru", _G.InfSoru)
        end
    end,
})

tbl.Combat:AddToggle({
    Name = "Instance Observation Range [ INF ]",
    Description = "",
    Default = false,
    Callback = function(infiniteObRange)
        _G.InfiniteObRange = infiniteObRange

        if infiniteObRange then
            getInfinity_Ability("Observation", _G.InfiniteObRange)
        end
    end,
})

tbl.Combat:AddToggle({
    Name = "Ignore Same Teams",
    Description = "",
    Default = false,
    Callback = function(noAimTeam)
        _G.NoAimTeam = noAimTeam
    end,
})

tbl.Combat:AddToggle({
    Name = "Accept Allies",
    Description = "",
    Default = false,
    Callback = function(acceptAlly)
        _G.AcceptAlly = acceptAlly
    end,
})

tbl.Travel:AddSection("Travel - Worlds")

tbl.Travel:AddButton({
    Name = "Travel East Blue (World 1)",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("TravelMain")
    end,
})

tbl.Travel:AddButton({
    Name = "Travel Dressrosa (World 2)",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
    end,
})

tbl.Travel:AddButton({
    Name = "Travel Zou (World 3)",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("TravelZou")
    end,
})

tbl.Travel:AddSection("Travel - Island")
Location = {}

for k, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
    table.insert(Location, child.Name)
end

local v4 = tbl.Travel:AddDropdown({
    Name = "Select Travelling",
    Description = "",
    Options = Location,
    Callback = function(island)
        _G.Island = island
    end,
})

Travelllll = v4

local v5 = tbl.Travel:AddToggle({
    Name = "Auto Travel",
    Description = "",
    Default = false,
    Callback = function(teleport)
        local v5, v6, v7, v8, v9, v10, n
        n = 1

        while true do
            if n == 1 then
                _G.Teleport = teleport

                if teleport then
                    n = 2
                else
                    n = 6
                end
            elseif n == 2 then
                v5, v6, v7 = pairs(workspace._WorldOrigin.Locations:GetChildren())
                v8 = v7
                n = 3
            elseif n == 3 then
                v9, v10 = v5(v6, v8)

                if v9 == nil then
                    n = 6
                else
                    n = 4
                end
            elseif n == 4 then
                v8 = v9

                if v10.Name == _G.Island then
                    n = 5
                else
                    n = 3
                end
            elseif n == 5 then
                wait()
                _tp(v10.CFrame * CFrame.new(0, 30, 0))

                if _G.Teleport and Root.CFrame ~= v10.CFrame then
                    n = 5
                else
                    n = 3
                end
            elseif n == 6 then
                return
            end
        end
    end,
})

GoIsland = v5
tbl.Travel:AddSection("Travel - Portal")

if World1 then
    Location_Portal = {"Sky", "UnderWater"}
elseif World2 then
    Location_Portal = {"SwanRoom", "Cursed Ship"}
elseif World3 then
    Location_Portal = {
        "Castle On The Sea",
        "Mansion Cafe",
        "Hydra Teleport",
        "Canvendish Room",
        "Temple of Time",
    }
end

local v6 = tbl.Travel:AddDropdown({
    Name = "Select Portal",
    Options = Location_Portal,
    Callback = function(islandPt)
        _G.Island_PT = islandPt
    end,
})

PortalTP = v6

tbl.Travel:AddButton({
    Name = "requestEntrance",
    Description = "",
    Callback = function()
        if _G.Island_PT == "Sky" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-7894, 5547, -380))
        elseif _G.Island_PT == "UnderWater" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819))
        elseif _G.Island_PT == "SwanRoom" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(2285, 15, 905))
        elseif _G.Island_PT == "Cursed Ship" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923, 126, 32852))
        elseif _G.Island_PT == "Castle On The Sea" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197, -1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
        elseif _G.Island_PT == "Mansion Cafe" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
        elseif _G.Island_PT == "Hydra Teleport" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))
        elseif _G.Island_PT == "Canvendish Room" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
        elseif _G.Island_PT == "Temple of Time" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28310.0234, 14895.1123, 109.456741, -0.469690144, -2.85620132e-08, -0.882831335, -3.23509219e-08, 1, -1.51411736e-08, 0.882831335, 2.14487486e-08, -0.469690144))
        end
    end,
})

tbl.Travel:AddSection("Travel - NPCs")

for k, child in pairs(replicated.NPCs:GetChildren()) do
    table.insert(NPCList, child.Name)
end

local v7 = tbl.Travel:AddDropdown({
    Name = "Select NPCs",
    Options = NPCList,
    Callback = function(arg)
        NPClist = arg
    end,
})

NPCsPos = v7

local v8 = tbl.Travel:AddToggle({
    Name = "Auto Tween to NPC",
    Description = "",
    Default = false,
    Callback = function(tpNpc)
        _G.TPNpc = tpNpc
    end,
})

GoNPCs = v8
tbl.Shop:AddSection("Shop Options")

tbl.Shop:AddButton({
    Name = "Buy Buso",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Geppo",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Soru",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Ken",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
    end,
})

tbl.Shop:AddSection("Fighting - Style")

tbl.Shop:AddButton({
    Name = "Buy Black Leg",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Electro",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyElectro")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Fishman Karate",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy DragonClaw",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Superhuman",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Death Step",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Sharkman Karate",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy ElectricClaw",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy DragonTalon",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Godhuman",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy SanguineArt",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
    end,
})

tbl.Shop:AddSection("Accessory")

tbl.Shop:AddButton({
    Name = "Buy Tomoe Ring",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Black Cape",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Swordsman Hat",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Bizarre Rifle",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Ghoul Mask",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
    end,
})

tbl.Shop:AddSection("Weapon World1")

tbl.Shop:AddButton({
    Name = "Buy Cutlass",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Katana",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Iron Mace",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Duel Katana",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Triple Katana",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Pipe",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Dual-Headed Blade",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Bisento",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Soul Cane",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Slingshot",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Musket",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Dual Flintlock",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Flintlock",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Refined Flintlock",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Cannon",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Kabucha",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
    end,
})

tbl.Shop:AddSection("Fragments shop")

tbl.Shop:AddButton({
    Name = "Buy Refund Stats",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Reroll Race",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Ghoul Race",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Cyborg Race (2.5k)",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Draco Race",
    Callback = function()
        _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
        local vector = Vector3.new(5814.42724609375, 1208.3267822265625, 884.5785522460938)
        local character = player.Character
        local result = character or player.CharacterAdded:Wait()

        repeat
            wait()
        until (result.HumanoidRootPart.Position - vector).Magnitude < 1

        game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({{NPC = "Dragon Wizard", Command = "DragonRace"}}))
    end,
})

tbl.Misc:AddSection("Server - Function")

tbl.Misc:AddButton({
    Name = "Redeem All Codes",
    Description = "",
    Callback = function()
        local tbl2 = {
            "LIGHTNINGABUSE",
            "1LOSTADMIN",
            "ADMINFIGHT",
            "GIFTING_HOURS",
            "NOMOREHACK",
            "BANEXPLOIT",
            "WildDares",
            "BossBuild",
            "GetPranked",
            "EARN_FRUITS",
            "SUB2GAMERROBOT_RESET1",
            "KITT_RESET",
            "Bignews",
            "CHANDLER",
            "Fudd10",
            "fudd10_v2",
            "Sub2UncleKizaru",
            "FIGHT4FRUIT",
            "kittgaming",
            "TRIPLEABUSE",
            "Sub2CaptainMaui",
            "Sub2Fer999",
            "Enyu_is_Pro",
            "Magicbus",
            "JCWK",
            "Starcodeheo",
            "Bluxxy",
            "SUB2GAMERROBOT_EXP1",
            "Sub2NoobMaster123",
            "Sub2Daigrock",
            "Axiore",
            "TantaiGaming",
            "StrawHatMaine",
            "Sub2OfficialNoobie",
            "TheGreatAce",
            "JULYUPDATE_RESET",
            "ADMINHACKED",
            "SEATROLLING",
            "24NOADMIN",
            "ADMIN_TROLL",
            "NEWTROLL",
            "SECRET_ADMIN",
            "staffbattle",
            "NOEXPLOIT",
            "NOOB2ADMIN",
            "CODESLIDE",
            "fruitconcepts",
            "krazydares",
        }

        local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
        local redeem = remotes:FindFirstChild("Redeem")
        if not redeem then
            return
        end

        for i, v9 in ipairs(tbl2) do
            task.wait(0)

            pcall(function()
                if redeem.InvokeServer then
                    redeem:InvokeServer(v9)
                else
                    redeem:FireServer(v9)
                end
            end)
        end
    end,
})

tbl.Misc:AddButton({
    Name = "Rejoin Server",
    Description = "",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
    end,
})

tbl.Misc:AddButton({
    Name = "Hop Server",
    Description = "",
    Callback = function()
        task.spawn(function()
            local HttpService = game:GetService("HttpService")
            local TeleportService = game:GetService("TeleportService")
            local placeId = game.PlaceId
            local Players = game:GetService("Players")

            local ok, result = pcall(function()
                local response = game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100")
                return HttpService:JSONDecode(response).data
            end)

            if ok and result then
                local id = nil

                for k, v9 in pairs(result) do
                    if v9.playing < v9.maxPlayers then
                        id = v9.id
                    end
                end

                if id then
                    pcall(function()
                        TeleportService:TeleportToPlaceInstance(placeId, id, Players.LocalPlayer)
                    end)
                end
            end
        end)
    end,
})

tbl.Misc:AddButton({
    Name = "Hop to Lowest Players",
    Description = "",
    Callback = function()
        game:GetService("HttpService")
        local TeleportService = game:GetService("TeleportService")
        local placeId = game.PlaceId
        local str = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"
        local nextPageCursor = nil
        local v9, v10

        repeat
            v9 = ListServers(nextPageCursor)
            v10 = v9.data[1]
            nextPageCursor = v9.nextPageCursor
        until v10

        TeleportService:TeleportToPlaceInstance(placeId, v10.id, plr)
    end,
})

tbl.Misc:AddButton({
    Name = "Hop to Lowest Pings Server",
    Description = "",
    Callback = function()
        game:GetService("HttpService")
        local TeleportService = game:GetService("TeleportService")
        local Stats = game:GetService("Stats")
        local placeId = game.PlaceId
        local v9 = fetchServersData(placeId, 100)
        if not v9 then
            return
        end
        local v10 = v9[1]

        for k, v11 in pairs(v9) do
            if v11.ping < v10.ping and v11.playing < v11.maxPlayers then
                v10 = v11
            end
        end

        task.wait(0.5)
        local valueString = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()

        if tonumber(valueString:match("(%d+)")) >= 100 then
            TeleportService:TeleportToPlaceInstance(placeId, v10.id)
        end
    end,
})

tbl.Misc:AddTextBox({
    Name = "Input Job Id",
    Placeholder = "Job ID",
    ClearOnFocus = true,
    Callback = function(job)
        getgenv().Job = job
    end,
})

tbl.Misc:AddButton({
    Name = "Teleport [Job ID]",
    Callback = function()
        if getgenv().Job and getgenv().Job ~= "" then
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, getgenv().Job, game.Players.LocalPlayer)
        end
    end,
})

tbl.Misc:AddButton({
    Name = "Copy JobID",
    Description = "",
    Callback = function()
        setclipboard(tostring(game.JobId))
    end,
})

tbl.Misc:AddSection("Player Gui / Others")

tbl.Misc:AddButton({
    Name = "Open Awakenings Expert",
    Description = "",
    Callback = function()
        plr.PlayerGui.Main.AwakeningToggler.Visible = true
    end,
})

tbl.Misc:AddButton({
    Name = "Open Title Selection",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("getTitles", true)
        plr.PlayerGui.Main.Titles.Visible = true
    end,
})

local v9 = tbl.Misc:AddToggle({
    Name = "Disable Chat GUI",
    Description = "",
    Default = false,
    Callback = function(rechat)
        _G.Rechat = rechat

        if _G.Rechat == true then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
        elseif _G.chat == false then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
        end
    end,
})

DisbleChat = v9

local v10 = tbl.Misc:AddToggle({
    Name = "Disable Leader Board GUI",
    Description = "",
    Default = false,
    Callback = function(arg)
        ReLeader = arg

        if ReLeader == true then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        elseif ReLeader == false then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
        end
    end,
})

DisbleLeaderB = v10

tbl.Misc:AddButton({
    Name = "Set Pirate Team",
    Description = "",
    Callback = function()
        Pirates()
    end,
})

tbl.Misc:AddButton({
    Name = "Set Marine Team",
    Description = "",
    Callback = function()
        Marines()
    end,
})

local v11 = tbl.Misc:AddToggle({
    Name = "Unlock All Portals",
    Description = "",
    Default = false,
    Callback = function(portalUnLock)
        _G.PortalUnLock = portalUnLock
    end,
})

UnPortal = v11
tbl.Misc:AddSection("Graphics / Haki Stats")

HakiSt = {
    "State 0",
    "State 1",
    "State 2",
    "State 3",
    "State 4",
    "State 5",
}

local v12 = tbl.Misc:AddDropdown({
    Name = "Select Haki States",
    Options = HakiSt,
    Callback = function(selectStateHaki)
        _G.SelectStateHaki = selectStateHaki
    end,
})

HakiStat = v12

tbl.Misc:AddButton({
    Name = "ChangeBusoStage",
    Description = "",
    Callback = function()
        if _G.SelectStateHaki == "State 0" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 0)
        elseif _G.SelectStateHaki == "State 1" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 1)
        elseif _G.SelectStateHaki == "State 2" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 2)
        elseif _G.SelectStateHaki == "State 3" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 3)
        elseif _G.SelectStateHaki == "State 4" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 4)
        elseif _G.SelectStateHaki == "State 5" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 5)
        end
    end,
})

local v13 = tbl.Misc:AddToggle({
    Name = "Turn on RTX Mode",
    Description = "",
    Default = false,
    Callback = function(rtxMode)
        _G.RTXMode = rtxMode
        local lighting = game.Lighting
        local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", lighting)
        local colorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", lighting)
        OldAmbient = lighting.Ambient
        OldBrightness = lighting.Brightness
        OldColorShift_Top = lighting.ColorShift_Top
        OldBrightnessc = colorCorrectionEffect.Brightness
        OldContrastc = colorCorrectionEffect.Contrast
        OldTintColorc = colorCorrectionEffect.TintColor
        OldTintColore = colorCorrectionEffect2.TintColor
        if not _G.RTXMode then
            return
        end

        while _G.RTXMode do
            wait()
            lighting.Ambient = Color3.fromRGB(33, 33, 33)
            lighting.Brightness = 0.3
            colorCorrectionEffect.Brightness = 0.176
            colorCorrectionEffect.Contrast = 0.39
            colorCorrectionEffect.TintColor = Color3.fromRGB(217, 145, 57)
            game.Lighting.FogEnd = 999

            if not plr.Character.HumanoidRootPart:FindFirstChild("PointLight") then
                local pointLight = Instance.new("PointLight")
                pointLight.Parent = plr.Character.HumanoidRootPart
                pointLight.Range = 15
                pointLight.Color = Color3.fromRGB(217, 145, 57)
            end

            if not _G.RTXMode then
                lighting.Ambient = OldAmbient
                lighting.Brightness = OldBrightness
                lighting.ColorShift_Top = OldColorShift_Top
                colorCorrectionEffect.Contrast = OldContrastc
                colorCorrectionEffect.Brightness = OldBrightnessc
                colorCorrectionEffect.TintColor = OldTintColorc
                colorCorrectionEffect2.TintColor = OldTintColore
                game.Lighting.FogEnd = 2500
                plr.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
            end
        end
    end,
})

rtxM = v13

tbl.Misc:AddButton({
    Name = "Turn on Fast Mode",
    Description = "",
    Callback = function()
        local v14 = next
        local descendants, v15 = workspace:GetDescendants()

        for k, v16 in v14, descendants, v15 do
            if table.find(Past, v16.ClassName) then
                v16.Material = "Plastic"
            end
        end
    end,
})

tbl.Misc:AddButton({
    Name = "Turn on Low CPU",
    Description = "",
    Callback = function()
        LowCpu()
    end,
})

tbl.Misc:AddButton({
    Name = "Turn on increase Boats",
    Description = "",
    Callback = function()
        for k, descendant in pairs(workspace.Boats:GetDescendants()) do
            if table.find(ListSeaBoat, descendant.Name) and tostring(descendant.Owner.Value) == tostring(plr.Name) then
                descendant.VehicleSeat.MaxSpeed = 350
                descendant.VehicleSeat.Torque = 0.2
                descendant.VehicleSeat.TurnSpeed = 5
                descendant.VehicleSeat.HeadsUpDisplay = true
            end
        end
    end,
})

tbl.Misc:AddButton({
    Name = "Remove Sky Fog",
    Description = "",
    Callback = function()
        if Lighting:FindFirstChild("LightingLayers") then
            Lighting.LightingLayers:Destroy()
        end

        if Lighting:FindFirstChild("SeaTerrorCC") then
            Lighting.SeaTerrorCC:Destroy()
        end

        if Lighting:FindFirstChild("FantasySky") then
            Lighting.FantasySky:Destroy()
        end
    end,
})

tbl.Misc:AddSection("Configure - God")

tbl.Misc:AddButton({
    Name = "Rain Fruits (Client)",
    Description = "",
    Callback = function()
        for k, child in pairs(game:GetObjects("rbxassetid://14759368201")[1]:GetChildren()) do
            child.Parent = game.Workspace.Map
            child:MoveTo(plr.Character.PrimaryPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50)))

            if child.Fruit:FindFirstChild("AnimationController") then
                child.Fruit:FindFirstChild("AnimationController"):LoadAnimation(child.Fruit:FindFirstChild("Idle")):Play()
            end

            child.Handle.Touched:Connect(function(hit)
                if hit.Parent == plr.Character then
                    child.Parent = plr.Backpack
                    plr.Character.Humanoid:EquipTool(child)
                end
            end)
        end
    end,
})

local v14 = tbl.Misc:AddToggle({
    Name = "Turn on Full Bright",
    Description = "",
    Default = false,
    Callback = function(arg)
        bright = arg

        if arg == true then
            Lighting.Ambient = Color3.new(1, 1, 1)
            Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
            Lighting.ColorShift_Top = Color3.new(1, 1, 1)
        else
            Lighting.Ambient = Color3.new(0, 0, 0)
            Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
            Lighting.ColorShift_Top = Color3.new(0, 0, 0)
        end
    end,
})

briggt1 = v14

local v15 = tbl.Misc:AddDropdown({
    Name = "Select Time",
    Description = "",
    Options = {"Day", "Night"},
    Default = Day,
    Callback = function(selectDN)
        _G.SelectDN = selectDN
    end,
})

DayN = v15

local v16 = tbl.Misc:AddToggle({
    Name = "Turn on Time",
    Description = "",
    Default = false,
    Callback = function(daylightN)
        _G.daylightN = daylightN
    end,
})

dayornight = v16

local v17 = tbl.Misc:AddToggle({
    Name = "Turn on Walk on Water",
    Description = "",
    Default = true,
    Callback = function(walkWaterPart)
        _G.WalkWater_Part = walkWaterPart

        if _G.WalkWater_Part then
            game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
        else
            game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
        end
    end,
})

walkWater = v17

local v18 = tbl.Misc:AddToggle({
    Name = "Turn on Ice Walk",
    Description = "",
    Default = false,
    Callback = function(walkWater_)
        _G.WalkWater = walkWater_
    end,
})

iceWalk = v18

-- Discord community: live server info (Info tab) + join prompt after execution
local function ZenDiscordInit(UI)
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local TweenService = game:GetService("TweenService")

    local INVITE_CODE = "zen-hub-official-1189265387217490051"
    local INVITE_URL = "https://discord.gg/" .. INVITE_CODE
    local GUILD_ID = INVITE_CODE:match("(%d+)$")
    local LOGO = "rbxassetid://87008228366461"

    local env = (type(getgenv) == "function" and getgenv()) or _G
    env.ZenDiscordInvite = INVITE_URL

    local info = nil

    local function httpGet(url)
        local ok, body = pcall(function() return game:HttpGet(url) end)
        if ok and type(body) == "string" and body ~= "" then
            return body
        end
        local fn = http_request or request or HttpPost or (syn and syn.request)
        if type(fn) == "function" then
            local ok2, res = pcall(fn, { Url = url, Method = "GET" })
            if ok2 and type(res) == "table" and type(res.Body) == "string" and res.Body ~= "" then
                return res.Body
            end
        end
        return nil
    end

    local function decode(body)
        if type(body) ~= "string" then return nil end
        local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
        if ok and type(data) == "table" then return data end
        return nil
    end

    local function fetchInfo()
        local data = decode(httpGet("https://discord.com/api/v9/invites/" .. INVITE_CODE .. "?with_counts=true&with_expiration=true"))
        if data and type(data.guild) == "table" then
            return {
                name = data.guild.name,
                members = data.approximate_member_count,
                online = data.approximate_presence_count,
            }
        end
        if GUILD_ID then
            local widget = decode(httpGet("https://discord.com/api/guilds/" .. GUILD_ID .. "/widget.json"))
            if widget and widget.name then
                return { name = widget.name, online = widget.presence_count }
            end
        end
        return nil
    end

    local function fmt(n)
        n = tonumber(n)
        if not n then return "N/A" end
        local s = tostring(math.floor(n))
        local out = s:reverse():gsub("(%d%d%d)", "%1,"):reverse()
        return (out:gsub("^,", ""))
    end

    local function setDesc(obj, text)
        if type(obj) ~= "table" then return end
        pcall(function() obj:SetDesc(text) end)
    end

    local function notify(msg)
        pcall(function()
            v:Notify({
                Title = "OBII VAULT",
                Content = msg,
                Image = LOGO,
                Duration = 6,
            })
        end)
    end

    local function copyInvite()
        if type(setclipboard) == "function" then
            return (pcall(setclipboard, INVITE_URL))
        end
        return false
    end

    local function joinDiscord()
        local opened = false
        local fn = http_request or request or HttpPost or (syn and syn.request)
        if type(fn) == "function" then
            local ok, res = pcall(fn, {
                Url = "http://127.0.0.1:6463/rpc?v=1",
                Method = "POST",
                Headers = {
                    ["Content-Type"] = "application/json",
                    ["Origin"] = "https://discord.com",
                },
                Body = HttpService:JSONEncode({
                    cmd = "INVITE_BROWSER",
                    args = { code = INVITE_CODE },
                    nonce = HttpService:GenerateGUID(false),
                }),
            })
            opened = ok and type(res) == "table" and (res.StatusCode == nil or res.StatusCode == 200)
        end
        if opened then
            notify("Opening Discord to join the server...")
        elseif copyInvite() then
            notify("Invite copied to clipboard: " .. INVITE_URL)
        else
            notify("Join us at " .. INVITE_URL)
        end
    end

    -- Info tab sub category
    UI:AddSection("Our Communities")
    local NamePara = UI:AddParagraph("Discord Server", "Loading...")
    local OnlinePara = UI:AddParagraph("Online Now", "Loading...")
    local MembersPara = UI:AddParagraph("Total Members", "Loading...")
    UI:AddParagraph("Invite Link", INVITE_URL)

    local promptStatus -- label inside the join prompt, set when it is shown

    local function applyInfo()
        if info then
            setDesc(NamePara, tostring(info.name or "Zen Hub"))
            setDesc(OnlinePara, "🟢 " .. fmt(info.online) .. " online")
            setDesc(MembersPara, info.members and (fmt(info.members) .. " members") or "N/A")
            if promptStatus and promptStatus.Parent then
                promptStatus.Text = "🟢 " .. fmt(info.online) .. " online"
                    .. (info.members and ("  •  " .. fmt(info.members) .. " members") or "")
            end
        else
            setDesc(NamePara, "Zen Hub")
            setDesc(OnlinePara, "Could not load live info right now")
            setDesc(MembersPara, "N/A")
        end
    end

    local function refresh()
        local result = fetchInfo()
        if result then info = result end
        applyInfo()
    end

    UI:AddButton({
        Name = "Join Our Discord",
        Callback = joinDiscord,
    })
    UI:AddButton({
        Name = "Copy Invite Link",
        Callback = function()
            if copyInvite() then
                notify("Invite copied to clipboard")
            else
                notify("Clipboard not supported. Invite: " .. INVITE_URL)
            end
        end,
    })
    UI:AddButton({
        Name = "Refresh Server Info",
        Callback = function()
            task.spawn(function()
                refresh()
                notify("Discord server info refreshed")
            end)
        end,
    })

    -- Join prompt shown after the script is executed
    local function showPrompt()
        local gui = Instance.new("ScreenGui")
        gui.Name = "ZenHubDiscordPrompt"
        gui.ResetOnSpawn = false
        gui.DisplayOrder = 1000
        gui.IgnoreGuiInset = true
        local okParent = pcall(function()
            gui.Parent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
        end)
        if not okParent or not gui.Parent then
            gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
        end

        local frame = Instance.new("Frame")
        frame.AnchorPoint = Vector2.new(0.5, 0.5)
        frame.Size = UDim2.fromOffset(340, 170)
        frame.Position = UDim2.new(0.5, 0, 0.5, -60)
        frame.BackgroundColor3 = Color3.fromRGB(13, 11, 30)
        frame.BackgroundTransparency = 0.06
        frame.BorderSizePixel = 0
        frame.Parent = gui
        Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)
        local stroke = Instance.new("UIStroke", frame)
        stroke.Color = Color3.fromRGB(149, 76, 255)
        stroke.Thickness = 1.6

        local function label(text, y, h, size, color, font)
            local l = Instance.new("TextLabel")
            l.BackgroundTransparency = 1
            l.Position = UDim2.fromOffset(16, y)
            l.Size = UDim2.new(1, -32, 0, h)
            l.Font = font or Enum.Font.Gotham
            l.Text = text
            l.TextSize = size
            l.TextColor3 = color
            l.TextWrapped = true
            l.TextXAlignment = Enum.TextXAlignment.Left
            l.TextYAlignment = Enum.TextYAlignment.Top
            l.Parent = frame
            return l
        end

        label("OBII VAULT • Join Discord", 12, 24, 17, Color3.fromRGB(242, 240, 255), Enum.Font.GothamBold)
        label("Get updates, support and the latest Zen Hub news with our community.", 40, 40, 13, Color3.fromRGB(180, 184, 200))
        promptStatus = label("Loading server info...", 84, 18, 12, Color3.fromRGB(120, 220, 160), Enum.Font.GothamMedium)
        applyInfo()

        local function button(text, x, color)
            local b = Instance.new("TextButton")
            b.AnchorPoint = Vector2.new(0, 1)
            b.Position = UDim2.new(x, x == 0 and 16 or 6, 1, -14)
            b.Size = UDim2.new(0.5, -22, 0, 38)
            b.BackgroundColor3 = color
            b.BorderSizePixel = 0
            b.Font = Enum.Font.GothamBold
            b.Text = text
            b.TextSize = 14
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.AutoButtonColor = true
            b.Parent = frame
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
            return b
        end

        local yes = button("Yes", 0, Color3.fromRGB(67, 181, 129))
        local no = button("Hell nah", 0.5, Color3.fromRGB(237, 66, 69))

        local closed = false
        local function close()
            if closed then return end
            closed = true
            promptStatus = nil
            pcall(function()
                TweenService:Create(frame, TweenInfo.new(0.25), { Position = UDim2.new(0.5, 0, 0.5, -90) }):Play()
            end)
            task.delay(0.28, function() gui:Destroy() end)
        end

        yes.MouseButton1Click:Connect(function()
            close()
            joinDiscord()
        end)
        no.MouseButton1Click:Connect(function()
            close()
            notify("No worries! You can join anytime from the Info tab.")
        end)

        frame.Position = UDim2.new(0.5, 0, 0.5, -90)
        pcall(function()
            TweenService:Create(frame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0.5, -60) }):Play()
        end)
    end

    task.spawn(function()
        if not game:IsLoaded() then game.Loaded:Wait() end
        task.wait(2)
        pcall(showPrompt)
    end)

    refresh()
    while task.wait(60) do
        pcall(refresh)
    end
end

task.spawn(function()
    local ok, err = pcall(ZenDiscordInit, tbl.Info)
    if not ok then warn("[ZenHub][Discord] failed to start: " .. tostring(err)) end
end)

-- Update Log tab (shows what changed in each script version)
local function ZenUpdateLogInit(UI)
    local SCRIPT_VERSION = "1.4.0"
    local VERSION_FILE = "ZenHubNextGen_last_version.txt"
    local LOGO = "rbxassetid://87008228366461"

    -- Newest first. To publish an update: add a new entry on top and bump SCRIPT_VERSION above.
    local LOG = {
        {
            version = "1.4.0",
            date = "2026-12-03 (Thursday)",
            Improved = {
                "Update Log tab now sits right below the Home tab",
                "Secret Quest tab now sits right below the Farming tab",
            },
        },
        {
            version = "1.3.0",
            date = "2026-11-28",
            Added = {
                "Built-in sea event automation: Auto Sail Boat (by sea level), auto boat purchase and boarding",
                "Auto attack for Shark, Piranha, Terror Shark, Fish Crew, Haunted Crew, Pirate Grand Brigade, Fish Boat and Sea Beast",
                "Auto Attack Leviathan, Auto Teleport Frozen Dimension and Auto Drive back to port",
                "Auto Find Kitsune, Mirage and Prehistoric Island, plus Kitsune shrine teleport, Azure Ember collect and trade",
                "Auto Sea Status line in the Sea Event tab",
            },
            Fixed = {
                "Sea event toggles did nothing because their logic lived in an outdated remote file",
                "Boat and sea level dropdowns now have built-in lists so they always load",
            },
        },
        {
            version = "1.2.0",
            date = "2026-11-28",
            Added = {
                "Built-in Cursed Dual Katana automation: Auto Get CDK, Auto Yama CDK and Auto Tushita CDK now run inside the script",
                "Auto Yama Sword (Elite Hunter x30 + sealed katana) and Auto Tushita Sword (Chalice, rip_indra, torches, Longma)",
                "Live CDK step shown in the Cursed Dual Katana section of the Quests tab",
            },
            Fixed = {
                "CDK, Yama and Tushita toggles did nothing because their logic lived in an outdated remote file",
            },
        },
        {
            version = "1.1.0",
            date = "2026-11-28",
            Added = {
                "Secret Quest tab: Auto Secret Quest with status, automation, settings, quest selection and one sub category per island",
                "Discord webhooks (Misc tab): Mirage Island, Full Moon, Kitsune Island, Fruit Spawned and Boss Spawned with per-event toggles",
                "Our Communities (Info tab): live Discord online/member counts with Join, Copy Invite and Refresh buttons",
                "Join Discord prompt after execution with Yes / Hell nah buttons",
                "Your Time & Date (Info tab): local time, date, day, timezone, UTC time and session time",
                "Update Log tab",
            },
            Improved = {
                "Webhooks only post when something changes, so servers are no longer spammed",
                "Boss webhook now sends only when a boss is actually found",
            },
            Fixed = {
                "Webhook script syntax error caused by an unclosed loop",
                "Full Moon icons now match the correct moon phase",
            },
        },
    }

    local function setDesc(obj, text)
        if type(obj) ~= "table" then return end
        pcall(function() obj:SetDesc(text) end)
    end

    local function readLast()
        if type(isfile) == "function" and type(readfile) == "function" then
            local ok, exists = pcall(isfile, VERSION_FILE)
            if ok and exists then
                local ok2, text = pcall(readfile, VERSION_FILE)
                if ok2 and type(text) == "string" then
                    return (text:gsub("%s+", ""))
                end
            end
        end
        return nil
    end

    local function writeLast()
        if type(writefile) == "function" then
            pcall(writefile, VERSION_FILE, SCRIPT_VERSION)
        end
    end

    local lastSeen = readLast()
    local updated = lastSeen ~= SCRIPT_VERSION

    UI:AddSection("Update Log")
    local latest = LOG[1]
    UI:AddParagraph("Current Version", "v" .. SCRIPT_VERSION .. (latest and ("  |  Updated " .. latest.date) or ""))
    local statusText
    if lastSeen == nil then
        statusText = "Welcome! Check the sections below to see what is included."
    elseif updated then
        statusText = "Updated from v" .. lastSeen .. " to v" .. SCRIPT_VERSION .. ". See what is new below."
    else
        statusText = "You are on the latest version."
    end
    UI:AddParagraph("Status", statusText)

    local function bullets(list)
        local lines = {}
        for _, item in ipairs(list) do
            lines[#lines + 1] = "• " .. item
        end
        return table.concat(lines, "\n")
    end

    for index, entry in ipairs(LOG) do
        local title = "v" .. entry.version .. " - " .. entry.date
        if index == 1 then title = title .. " (Latest)" end
        UI:AddSection(title)
        for _, category in ipairs({ "Added", "Improved", "Fixed", "Removed" }) do
            local list = entry[category]
            if type(list) == "table" and #list > 0 then
                UI:AddParagraph(category, bullets(list))
            end
        end
    end

    if updated then
        task.spawn(function()
            task.wait(4)
            pcall(function()
                v:Notify({
                    Title = "OBII VAULT Updated",
                    Content = (lastSeen and ("Updated to v" .. SCRIPT_VERSION) or ("Welcome to v" .. SCRIPT_VERSION)) .. ". Check the Update Log tab to see what's new.",
                    Image = LOGO,
                    Duration = 8,
                })
            end)
        end)
        writeLast()
    end
end

task.spawn(function()
    local ok, err = pcall(ZenUpdateLogInit, tbl.UpdateLog)
    if not ok then warn("[ZenHub][UpdateLog] failed to start: " .. tostring(err)) end
end)

-- Your time & date (Info tab sub category)
local function ZenTimeInit(UI)
    local DAYS = { "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" }
    local MONTHS = { "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December" }
    local startTime = os.time()

    local function setDesc(obj, text)
        if type(obj) ~= "table" then return end
        pcall(function() obj:SetDesc(text) end)
    end

    local function clock12(t)
        local suffix = t.hour < 12 and "AM" or "PM"
        return string.format("%02d:%02d:%02d %s", (t.hour - 1) % 12 + 1, t.min, t.sec, suffix)
    end

    local function utcOffsetText(now)
        local lt, ut = os.date("*t", now), os.date("!*t", now)
        local dayDiff = lt.yday - ut.yday
        if dayDiff > 1 then dayDiff = -1 elseif dayDiff < -1 then dayDiff = 1 end
        local minutes = dayDiff * 1440 + (lt.hour - ut.hour) * 60 + (lt.min - ut.min)
        local sign = minutes < 0 and "-" or "+"
        minutes = math.abs(minutes)
        return string.format("UTC%s%02d:%02d", sign, math.floor(minutes / 60), minutes % 60)
    end

    UI:AddSection("Your Time & Date")
    local TimePara = UI:AddParagraph("Local Time", "")
    local DatePara = UI:AddParagraph("Date", "")
    local DayPara = UI:AddParagraph("Day", "")
    local ZonePara = UI:AddParagraph("Timezone", "")
    local UtcPara = UI:AddParagraph("UTC Time", "")
    local SessionPara = UI:AddParagraph("Session Time", "")

    local last = {}
    local function put(key, para, text)
        if last[key] ~= text then
            last[key] = text
            setDesc(para, text)
        end
    end

    local function update()
        local now = os.time()
        local lt = os.date("*t", now)
        local ut = os.date("!*t", now)

        put("time", TimePara, clock12(lt))
        put("date", DatePara, string.format("%s %d, %d", MONTHS[lt.month], lt.day, lt.year))
        put("day", DayPara, string.format("%s  |  Day %d of the year  |  Week %s", DAYS[lt.wday], lt.yday, tostring(os.date("%W", now))))
        put("zone", ZonePara, utcOffsetText(now))
        put("utc", UtcPara, string.format("%02d/%02d/%04d  %02d:%02d:%02d", ut.day, ut.month, ut.year, ut.hour, ut.min, ut.sec))

        local s = math.max(0, now - startTime)
        put("session", SessionPara, string.format("%dh %dm %ds", math.floor(s / 3600), math.floor(s / 60) % 60, s % 60))
    end

    pcall(update)
    while task.wait(1) do
        pcall(update)
    end
end

task.spawn(function()
    local ok, err = pcall(ZenTimeInit, tbl.Info)
    if not ok then warn("[ZenHub][Time] failed to start: " .. tostring(err)) end
end)

-- Discord webhooks (Mirage / Full Moon / Kitsune / Fruit / Boss) - from webhooks_updated.lua
local function ZenWebhooksInit(UI)
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local Lighting = game:GetService("Lighting")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")

    local NameHub = "Zen Hub"
    local avatar = "https://media.discordapp.net/attachments/1191417841157689426/1191692762672803870/ZenHub.png?ex=65f96bdf&is=65e6f6df&hm=944e2f3e35798b1a59598736d940c36dd3682d68a57d3ce81ae1e804f3b5d6de&format=webp&quality=lossless&width=441&height=441&"
    local env = (type(getgenv) == "function" and getgenv()) or _G

    -- getgenv(). Url Webhook
    env.WebhookMirageIsland = "https://discord.com/api/webhooks/1192098702421143682/wHF-PTFX2pHksRpCDz_YOlxZKh4mtPL413OlmFaC-DsAV0sEt1DA5uYfIWUi2Vu-CJOW" -- url mirage island webhook
    env.WebhookFullMoon = "https://discord.com/api/webhooks/1192098284525854760/CL0jUG1Pv7JWnj4Lyj5LmBzs0DitpUx17W7YWCnitfzyaMN_i5273g0GZvM_go-xbXZc" -- Url Full Moon Webhook
    env.KitsuneIslandWebhook = "https://discord.com/api/webhooks/1192099417759678535/7Y9aVzGk1DA1zEk6Dp-4rq-Er733yR-stPuf-FNyb0RiAsv6S42QL0DDGcXfoxEWP4fx" -- Url Kitsune Webhook
    env.FruitSpawned = "https://discord.com/api/webhooks/1214957295855992914/tQMLUBEUM8CTmk6kK6H7_Ray71jOHiHizyfKlYCRJ0aD4-wyY05rlNi_VgW1QyXIYdrn" -- Url Fruit Spawned Webhook
    env.BossSpawned = "https://discord.com/api/webhooks/1214957596860096592/UDfhSpl5uuEId3BnymSeQBW8vbAJ64GztiBxzkdfVMun8A2ohGIgd7yMH5-Qof4Xpnfe" -- Url Boss Spawned webhook

    local PlaceId = game.PlaceId
    local W3 = PlaceId == 7449423635
    local WorldCheck = (PlaceId == 2753915549 and "World: 1")
        or (PlaceId == 4442272183 and "World: 2")
        or (PlaceId == 7449423635 and "World: 3")
        or "World: ?"

    local bossNames = {"The Gorilla King", "The Saw", "Yeti", "Mob Boss", "Vice Admiral", "Saber Expert", "Warden", "Magma General", "Fishman Lord", "Sky Warlord", "Lightning God", "Cyborg", "Ice Admiral", "Diamond", "Jeremy", "Orbitus", "Don Swan", "Smoke Admiral", "Awakened Ice Admiral", "Tide Keeper", "rip_indra", "Stone", "Hydra Leader", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Longma", "Cursed Skeleton Boss", "Cake Queen", "Greybeard", "Darkbeard", "Order", "Cursed Captain", "Cake Prince", "Dough King", "Soul Reaper", "Leviathan", "Terrorshark", "Tyrant of the Skies", "The Great Pumpkin", "Unbound Werewolf"}

    local MoonTextures = {
        [8] = "http://www.roblox.com/asset/?id=9709149431", -- full moon
        [7] = "http://www.roblox.com/asset/?id=9709149052",
        [6] = "http://www.roblox.com/asset/?id=9709143733",
        [5] = "http://www.roblox.com/asset/?id=9709150401",
        [4] = "http://www.roblox.com/asset/?id=9709135895",
        [3] = "http://www.roblox.com/asset/?id=9709139597",
        [2] = "http://www.roblox.com/asset/?id=9709150086",
        [1] = "http://www.roblox.com/asset/?id=9709149680",
    }
    local MoonIcons = { [8] = "🌕", [7] = "🌖", [6] = "🌗", [5] = "🌘", [4] = "🌑", [3] = "🌒", [2] = "🌓", [1] = "🌔" }

    local Enabled = {
        Master = true,
        Mirage = true,
        Moon = true,
        Kitsune = true,
        Fruit = true,
        Boss = true,
    }
    local lastSig = {}

    local function sendRequest(payload)
        local fn = http_request or request or HttpPost or (syn and syn.request)
        if type(fn) ~= "function" then
            return false
        end
        local ok = pcall(fn, payload)
        return ok
    end

    local function joinServerText()
        return 'game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,'
            .. "'" .. tostring(game.JobId) .. "'" .. ")"
    end

    local function post(url, title, extraFields)
        if type(url) ~= "string" or url == "" then
            return false
        end
        local fields = {
            { name = "[👥] Players Active", value = "```" .. tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers) .. "```" },
            { name = "[📃] JobID", value = "```" .. tostring(game.JobId) .. "```" },
            { name = "[📁] Join Server", value = "```" .. joinServerText() .. "```" },
        }
        for _, field in ipairs(extraFields or {}) do
            fields[#fields + 1] = field
        end
        local data = {
            username = NameHub,
            content = "",
            avatar_url = avatar,
            embeds = {
                {
                    description = "**__" .. title .. "__**",
                    color = tonumber(0x0000FF),
                    type = "rich",
                    fields = fields,
                    footer = { text = "Zen Hub | Webhook" },
                    timestamp = DateTime.now():ToIsoDate(),
                },
            },
        }
        return sendRequest({
            Url = url,
            Body = HttpService:JSONEncode(data),
            Method = "POST",
            Headers = { ["content-type"] = "application/json" },
        })
    end

    local function location(name)
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local locations = origin and origin:FindFirstChild("Locations")
        return locations and locations:FindFirstChild(name)
    end

    -- Each check returns a signature string while its condition is true (nil otherwise).
    -- A webhook is posted only when the signature changes, so servers are not spammed.
    local Checks = {}

    Checks.Mirage = function()
        if not (W3 and location("Mirage Island")) then return nil end
        return "on", function()
            return post(env.WebhookMirageIsland, "Mirage Webhook", {
                { name = "[🌴] Mirage Check", value = "```🟢```", inline = true },
            })
        end
    end

    Checks.Kitsune = function()
        if not (W3 and location("Kitsune Island")) then return nil end
        return "on", function()
            return post(env.KitsuneIslandWebhook, "Kitsune Webhook", {
                { name = "[🦊] Kitsune Check", value = "```🟢```", inline = true },
            })
        end
    end

    Checks.Moon = function()
        if not W3 then return nil end
        local sky = Lighting:FindFirstChild("Sky")
        local texture = sky and sky.MoonTextureId
        if not texture then return nil end
        local phase
        for index, id in pairs(MoonTextures) do
            if texture == id then phase = index end
        end
        if phase ~= 8 and phase ~= 7 then return nil end -- only announce 7/8 and full moon
        return tostring(phase), function()
            local percent = phase / 8 * 100
            return post(env.WebhookFullMoon, "Moon", {
                { name = "[🕑] Moon Check", value = "```" .. tostring(percent) .. "% : " .. MoonIcons[phase] .. "```", inline = true },
            })
        end
    end

    Checks.Fruit = function()
        local names = {}
        for _, child in ipairs(workspace:GetChildren()) do
            if child:IsA("Tool") and string.find(child.Name, "Fruit", 1, true) then
                names[#names + 1] = child.Name
            end
        end
        if #names == 0 then return nil end
        table.sort(names)
        local list = table.concat(names, ", ")
        return list, function()
            return post(env.FruitSpawned, "Fruit Spawned", {
                { name = "[🌎] World", value = "```" .. WorldCheck .. "```" },
                { name = "[🍈] Fruit Spawned ", value = "```" .. list .. "```", inline = true },
            })
        end
    end

    Checks.Boss = function()
        local found = {}
        for _, child in ipairs(ReplicatedStorage:GetChildren()) do
            for _, bossName in ipairs(bossNames) do
                if string.find(child.Name, bossName, 1, true) then
                    found[#found + 1] = child.Name
                    break
                end
            end
        end
        if #found == 0 then return nil end
        table.sort(found)
        local list = table.concat(found, ", ")
        return list, function()
            return post(env.BossSpawned, "Boss Spawned", {
                { name = "[🌎] World", value = "```" .. WorldCheck .. "```" },
                { name = "[👹] Boss Check", value = "```" .. list .. "```", inline = true },
            })
        end
    end

    local order = { "Mirage", "Moon", "Kitsune", "Fruit", "Boss" }

    local function runChecks()
        for _, key in ipairs(order) do
            if Enabled[key] then
                local ok, sig, send = pcall(Checks[key])
                if ok and sig ~= nil and send then
                    if lastSig[key] ~= sig then
                        lastSig[key] = sig
                        pcall(send)
                    end
                elseif ok then
                    lastSig[key] = nil -- condition ended; allow a future announcement
                end
            end
        end
    end

    -- Zen Hub UI (Misc tab sub category)
    UI:AddSection("Discord Webhooks")
    UI:AddToggle({
        Name = "Send Server Webhooks",
        Description = "Post Mirage, Moon, Kitsune, Fruit and Boss finds to Discord",
        Default = Enabled.Master,
        Callback = function(value) Enabled.Master = value == true end,
    })
    local function eventToggle(name, key)
        UI:AddToggle({
            Name = name,
            Description = "",
            Default = Enabled[key],
            Callback = function(value) Enabled[key] = value == true end,
        })
    end
    eventToggle("Webhook: Mirage Island", "Mirage")
    eventToggle("Webhook: Full Moon", "Moon")
    eventToggle("Webhook: Kitsune Island", "Kitsune")
    eventToggle("Webhook: Fruit Spawned", "Fruit")
    eventToggle("Webhook: Boss Spawned", "Boss")
    UI:AddButton({
        Name = "Resend Webhooks Now",
        Callback = function()
            table.clear(lastSig)
            if Enabled.Master then pcall(runChecks) end
        end,
    })

    task.wait(3)
    while task.wait(5) do
        if Enabled.Master then
            pcall(runChecks)
        end
    end
end

task.spawn(function()
    local ok, err = pcall(ZenWebhooksInit, tbl.Misc)
    if not ok then warn("[ZenHub][Webhooks] failed to start: " .. tostring(err)) end
end)

-- Secret Quest tab (First Sea secret quest automation)
local function SecretQuestInit(UI)
-- First Sea Secret Quest Automation
-- Standalone build: automatic progression, manual quest ordering, progress tracking,
-- prerequisite handling, movement support, and saved settings.
-- Set SCRIPT_URL below to the published raw URL to enable reloads after server hops.

local sharedEnv = (type(getgenv) == "function" and getgenv()) or _G
local currentJobId = tostring(game.JobId)

if sharedEnv.SecretQuestJobLock == currentJobId then
    warn("[SecretQuest] An instance is already running in this server.")
    return
end

sharedEnv.SecretQuestJobLock = currentJobId
sharedEnv.SecretQuestLoaded = true
sharedEnv.SecretQuestJobId = currentJobId

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")

local localPlayer = Players.LocalPlayer
local CommF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")

getgc = getgc or function() return {} end
islclosure = islclosure or function() return false end
getupvalues = getupvalues or (debug and debug.getupvalues) or function() return {} end
getconnections = getconnections or function() return {} end

-- Runtime and saved preferences
local Runtime = {
    Version = "1.0.0",
    Enabled = false,
    Mode = "IDLE",
    Step = "Idle",
    Status = "Ready",
    LastNotice = "",
    CurrentTween = nil,
    TweenGoal = nil,
    LastMeaningfulProgress = tick(),
    LastSoftRecovery = 0,
    LastSignature = "",
    FinaleLastRequest = 0,
    XMark = { treeSince = nil, hits = 0, lastHit = 0 },
}

local SETTINGS_DIR = "SecretQuest"
local SETTINGS_FILE = SETTINGS_DIR .. "/settings_" .. tostring(localPlayer.UserId) .. ".json"
local DEFAULT_TWEEN_SPEED = 200
local SCRIPT_URL = "" -- Set a raw script URL to enable automatic reload after server hops.
local autoExecSetFile

local Settings = {
    ["Auto Secret Quest"] = false,
    ["Select Weapon"] = "Melee",
    ["Select Team"] = "Marines",
    ["Tween Speed"] = DEFAULT_TWEEN_SPEED,
    ["Use Portal Fruit Teleport"] = false,
    ["Hidden Hop Dead Hour"] = true,
    ["Select Bait"] = "Basic Bait",
    ["Anti AFK"] = true,
    ["Auto Turn On Buso"] = true,
    ["Auto Turn On Observation"] = true,
    ["Auto Turn On V3"] = true,
    ["Auto Turn On V4"] = true,
}

local Config = {
    Weapon = Settings["Select Weapon"],
    Raid = { Enabled = false },
}

local function loadSettings()
    if type(isfile) ~= "function" or type(readfile) ~= "function" then
        return
    end

    pcall(function()
        if not isfile(SETTINGS_FILE) then
            return
        end

        local saved = HttpService:JSONDecode(readfile(SETTINGS_FILE))
        if type(saved) ~= "table" then
            return
        end

        for key, value in pairs(saved) do
            if Settings[key] ~= nil then
                Settings[key] = value
            end
        end
    end)

    if Settings["Select Weapon"] ~= "Sword" then
        Settings["Select Weapon"] = "Melee"
    end
    if Settings["Select Team"] ~= "Pirates" then
        Settings["Select Team"] = "Marines"
    end
    Settings["Tween Speed"] = DEFAULT_TWEEN_SPEED
    Config.Weapon = Settings["Select Weapon"]
end

loadSettings()

local function getQueueOnTeleport()
    local g = (type(getgenv) == "function" and getgenv()) or _G
    return (g and rawget(g, "queue_on_teleport"))
        or (syn and syn.queue_on_teleport)
        or queueonteleport
        or (fluxus and fluxus.queue_on_teleport)
end

autoExecSetFile = function(enabled)
    if not enabled then
        Runtime.AutoExecQueuedJob = nil
        return true
    end

    if type(SCRIPT_URL) ~= "string" or SCRIPT_URL == "" then
        return false
    end
    if Runtime.AutoExecQueuedJob == tostring(game.JobId) then
        return true
    end

    local queue = getQueueOnTeleport()
    if type(queue) ~= "function" then
        return false
    end

    local loader = "task.spawn(function() "
        .. "repeat task.wait(0.5) until game:IsLoaded(); "
        .. "local ok, err = pcall(function() "
        .. "local source = game:HttpGet(" .. string.format("%q", SCRIPT_URL) .. "); "
        .. "local fn, compileError = loadstring(source); "
        .. "if not fn then error(compileError or 'Unable to compile script') end; "
        .. "fn() end); "
        .. "if not ok then warn('[SecretQuest] Reload failed: ' .. tostring(err)) end; "
        .. "end)"

    local ok = pcall(queue, loader)
    if ok then
        Runtime.AutoExecQueuedJob = tostring(game.JobId)
    end
    return ok
end

SaveSettings = function(key, value)
    Settings[key] = value

    pcall(function()
        if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(SETTINGS_DIR) then
            makefolder(SETTINGS_DIR)
        end
        if type(writefile) == "function" then
            writefile(SETTINGS_FILE, HttpService:JSONEncode(Settings))
        end
    end)

    if key == "Auto Secret Quest" then
        pcall(autoExecSetFile, value == true)
    end
end

if Settings["Auto Secret Quest"] then
    pcall(autoExecSetFile, true)
end

QuestLog = function(scope, text)
    print(("[SecretQuest/%s] %s"):format(tostring(scope), tostring(text)))
end

QuestNotify = function(title, text, kind, opts)
    Runtime.LastNotice = tostring(text or "")
    print(("[SecretQuest][%s][%s] %s"):format(tostring(kind or "info"), tostring(title or "AutoQuest"), tostring(text or "")))
end

FormatMagnetTime = function(seconds)
    seconds = math.max(0, math.floor(tonumber(seconds) or 0))
    local m = math.floor(seconds / 60)
    local s = seconds % 60
    return string.format("%02d:%02d", m, s)
end

local teamSelectionAttempted = false
-- Team selection
local function EnsureSelectedTeam(force)
    local current = localPlayer and localPlayer.Team and localPlayer.Team.Name or nil
    if current == "Pirates" or current == "Marines" then
        return true
    end
    if teamSelectionAttempted and not force then
        return false
    end

    teamSelectionAttempted = true
    local ok = pcall(function()
        CommF:InvokeServer("SetTeam", Settings["Select Team"])
    end)
    return ok
end

task.spawn(function()
    task.wait(0.5)
    while true do
        EnsureSelectedTeam(false)
        task.wait(2)
    end
end)

-- Character movement and travel
local tbl3 = { LastCall = 0 }
local TweenManager = { PauseUntil = 0 }
local MOVE_PROXY_NAME = "SecretQuest_OptimizedTweenPart"
local MoveState = {
    Tween = nil,
    Goal = nil,
    Proxy = nil,
    Active = false,
    Hold = false,
    HoldCFrame = nil,
    HoldWasAnchored = nil,
    Token = 0,
    Root = nil,
}

local function getCharacter()
    local c = localPlayer.Character or localPlayer.CharacterAdded:Wait()
    local hrp = c:WaitForChild("HumanoidRootPart")
    local hum = c:FindFirstChildOfClass("Humanoid") or c:WaitForChild("Humanoid")
    return c, hrp, hum
end

local function getTweenProxy()
    local p = workspace:FindFirstChild(MOVE_PROXY_NAME)
    if p and p:IsA("BasePart") then
        MoveState.Proxy = p
        return p
    end
    p = Instance.new("Part")
    p.Name = MOVE_PROXY_NAME
    p.Size = Vector3.one
    p.Anchored = true
    p.CanCollide = false
    p.CanTouch = false
    p.CanQuery = false
    p.CastShadow = false
    p.Massless = true
    p.Transparency = 1
    p.Parent = workspace
    MoveState.Proxy = p
    return p
end

local HiddenDescendantCache = setmetatable({}, {__mode = "k"})

local function HiddenGetDescendantsCached(root, copyArray)
    if not root then
        return {}
    end
    local entry = HiddenDescendantCache[root]
    if not entry then
        entry = {dirty = true, items = {}}
        HiddenDescendantCache[root] = entry
        pcall(function() root.DescendantAdded:Connect(function() entry.dirty = true end) end)
        pcall(function() root.DescendantRemoving:Connect(function() entry.dirty = true end) end)
    end
    if entry.dirty then
        local ok, descendants = pcall(root.GetDescendants, root)
        entry.items = ok and descendants or {}
        entry.dirty = false
    end
    return copyArray and table.clone(entry.items) or entry.items
end

local function addFloatForce(hrp)
    if not hrp then
        return
    end
    local force = hrp:FindFirstChild("FloatForce")
    if not force then
        force = Instance.new("BodyVelocity")
        force.Name = "FloatForce"
        force.Velocity = Vector3.zero
        force.MaxForce = Vector3.new(100000,100000,100000)
        force.P = 10000
        force.Parent = hrp
    else
        if force.Velocity.Magnitude > 0.01 then
            force.Velocity = Vector3.zero
        end
        local wantedForce = Vector3.new(100000,100000,100000)
        if force.MaxForce ~= wantedForce then
            force.MaxForce = wantedForce
        end
    end
end

local function removeFloatForce()
    local c = localPlayer.Character
    local hrp = c and c:FindFirstChild("HumanoidRootPart")
    if hrp then
        local force = hrp:FindFirstChild("FloatForce")
        if force then pcall(function() force:Destroy() end) end
        pcall(function()
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
        end)
    end
end

local NoclipCharacter = nil
local NoclipDescendantConnection = nil
local NoclipLastScan = 0
local NoclipScanInterval = 0.75
local NoclipOriginalCollision = setmetatable({}, {__mode = "k"})

local function disableNoclipPart(part)
    if not part or not part:IsA("BasePart") then
        return
    end
    if NoclipOriginalCollision[part] == nil then
        NoclipOriginalCollision[part] = part.CanCollide
    end
    if part.CanCollide then
        part.CanCollide = false
    end
end

local function clearCharacterNoclip()
    if NoclipDescendantConnection then
        pcall(function() NoclipDescendantConnection:Disconnect() end)
        NoclipDescendantConnection = nil
    end
    for part, original in pairs(NoclipOriginalCollision) do
        if part and part.Parent and original ~= nil then
            pcall(function() part.CanCollide = original end)
        end
    end
    table.clear(NoclipOriginalCollision)
    NoclipCharacter = nil
    NoclipLastScan = 0
end

local function setCharacterNoclip(character)
    if not character then
        return
    end
    if NoclipCharacter ~= character then
        clearCharacterNoclip()
        NoclipCharacter = character
        NoclipLastScan = 0
        NoclipDescendantConnection = character.DescendantAdded:Connect(function(part)
            task.defer(disableNoclipPart, part)
        end)
    end
    local now = os.clock()
    if now - NoclipLastScan < NoclipScanInterval then
        return
    end
    NoclipLastScan = now
    for _,part in ipairs(character:GetDescendants()) do
        disableNoclipPart(part)
    end
end

local function stopMove(keepForce)
    MoveState.Token += 1

    local tw = MoveState.Tween
    local holdRoot = MoveState.Root
    local wasHolding = MoveState.Hold
    local previousAnchored = MoveState.HoldWasAnchored

    if wasHolding and holdRoot and holdRoot.Parent then
        pcall(function()
            holdRoot.Anchored = previousAnchored == true
            holdRoot.AssemblyLinearVelocity = Vector3.zero
            holdRoot.AssemblyAngularVelocity = Vector3.zero
        end)
    end

    MoveState.Tween = nil
    Runtime.CurrentTween = nil
    Runtime.TweenGoal = nil
    MoveState.Active = false
    MoveState.Hold = false
    MoveState.HoldCFrame = nil
    MoveState.HoldWasAnchored = nil
    MoveState.Root = nil

    if tw then
        pcall(function()
            tw:Cancel()
            tw:Destroy()
        end)
    end

    if not keepForce then
        removeFloatForce()
    end
end

local function cancelTween()
    stopMove(false)
end

TweenManager.CancelTweenOnly = cancelTween
TweenManager.CancelCurrent = cancelTween
StopTweenNow = cancelTween

local function beginPositionHold(cf)
    stopMove(true)
    local c, hrp, hum = getCharacter()
    if not hrp or not hum or hum.Health <= 0 then
        removeFloatForce()
        return false
    end

    MoveState.Token += 1
    MoveState.Active = true
    MoveState.Hold = true
    MoveState.HoldCFrame = cf or hrp.CFrame
    MoveState.HoldWasAnchored = hrp.Anchored
    MoveState.Root = hrp

    setCharacterNoclip(c)
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    hrp.CFrame = MoveState.HoldCFrame
    hrp.Anchored = true
    return true
end

local function releasePositionHold()
    if MoveState.Hold then
        stopMove(false)
    end
end

RunService.Stepped:Connect(function()
    if not MoveState.Active then
        if Settings["Auto Secret Quest"] then
            local c = localPlayer.Character
            if c then
                setCharacterNoclip(c)
            end
        end
        return
    end

    local c = localPlayer.Character
    local hrp = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 or (MoveState.Root and MoveState.Root ~= hrp) then
        stopMove(false)
        return
    end

    setCharacterNoclip(c)

    if hrp.AssemblyLinearVelocity.Magnitude > 0.01 then
        hrp.AssemblyLinearVelocity = Vector3.zero
    end
    if hrp.AssemblyAngularVelocity.Magnitude > 0.01 then
        hrp.AssemblyAngularVelocity = Vector3.zero
    end

    if MoveState.Hold and MoveState.HoldCFrame then

        if not hrp.Anchored then
            hrp.Anchored = true
        end
        hrp.CFrame = MoveState.HoldCFrame
    elseif MoveState.Proxy and MoveState.Proxy.Parent then
        addFloatForce(hrp)
        hrp.CFrame = MoveState.Proxy.CFrame
    end
end)

local PORTAL_SEA1_POINTS = {
    Colosseum = Vector3.new(-2143.4133, 152.07433, -3025.5461),
    Desert = Vector3.new(1330.683, 103.55368, 4489.306),
    Fountain = Vector3.new(5420.3364, 431.04068, 4396.387),
    Jungle = Vector3.new(-1340.2195, 136.02054, -101.374214),
    ["Marine Fortress"] = Vector3.new(-5180.2383, 281.34344, 4383.0317),
    ["Middle Town"] = Vector3.new(-703.1675, 9.5518875, 1575.1864),
    ["Pirate Village"] = Vector3.new(-807.6621, 27.802052, 4119.3013),
    Prison = Vector3.new(5270.5693, 163.50847, 844.7282),
    Sky = Vector3.new(-4808.769, 721.32635, -2668.8179),
    Snow = Vector3.new(1394.464, 39.044888, -1321.639),
    ["Starter Island"] = Vector3.new(1038.2997, 112.136505, 1287.8345),
    ["Starter Marine"] = Vector3.new(-3096.5193, 231.44356, 2087.5193),
    Underwater = Vector3.new(61147.977, 20.57084, 1366.0984),
    ["Upper Sky"] = Vector3.new(-7950.0366, 5815.6846, -1968.3374),
    Volcano = Vector3.new(-5513.9785, 64.494316, 8577.4),
}

local function getPortalTool()
    local character = localPlayer.Character
    return (character and character:FindFirstChild("Portal-Portal"))
        or localPlayer.Backpack:FindFirstChild("Portal-Portal")
end

local function isPortalFruitReady()
    local data = localPlayer:FindFirstChild("Data")
    local devilFruit = data and data:FindFirstChild("DevilFruit")
    if not devilFruit or devilFruit.Value ~= "Portal-Portal" then
        return false
    end

    local tool = getPortalTool()
    if not tool then
        return false
    end

    local level = tool:FindFirstChild("Level")
    if level and tonumber(level.Value) and tonumber(level.Value) <= 200 then
        return false
    end

    local character = localPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid and tool.Parent ~= character then
        pcall(function() humanoid:EquipTool(tool) end)
        return false
    end

    local main = localPlayer.PlayerGui:FindFirstChild("Main")
    local skills = main and main:FindFirstChild("Skills")
    local fruitSkills = skills and skills:FindFirstChild("Portal-Portal")
    local cSkill = fruitSkills and fruitSkills:FindFirstChild("C")
    if not cSkill or not cSkill:IsA("Frame") then
        return false
    end

    local title = cSkill:FindFirstChild("Title")
    local cooldown = cSkill:FindFirstChild("Cooldown")
    if not title or not title:IsA("TextLabel") then
        return false
    end
    if title.TextColor3 ~= Color3.new(1,1,1) then
        return false
    end

    if cooldown and cooldown:IsA("GuiObject") then
        local sz = cooldown.Size
        if sz ~= UDim2.new(0,0,1,-1) and sz ~= UDim2.new(1,0,1,-1) then
            return false
        end
    end
    return true
end

local function activatePortalGateway(destination)
    local tool = getPortalTool()
    local character = localPlayer.Character
    local hrp = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not tool or not humanoid or not hrp then
        return false
    end

    beginPositionHold(hrp.CFrame)

    if tool.Parent ~= character then
        pcall(function() humanoid:EquipTool(tool) end)
        task.wait(0.15)
    end

    local main = localPlayer.PlayerGui:FindFirstChild("Main")
    local gateway = main and main:FindFirstChild("Gateway")
    if not gateway then
        releasePositionHold()
        return false
    end

    pcall(function()
        VirtualInputManager:SendKeyEvent(true,"C",false,game)
        task.wait(0.03)
        VirtualInputManager:SendKeyEvent(false,"C",false,game)
    end)

    local deadline = tick()+3
    while not gateway.Visible and tick()<deadline do
        task.wait(0.05)
    end
    if not gateway.Visible then
        releasePositionHold()
        return false
    end

    local mainContent = gateway:FindFirstChild("MainContent")
    local scrolling = mainContent and mainContent:FindFirstChild("ScrollingFrame")
    local button = scrolling and scrolling:FindFirstChild(tostring(destination))
    if not button or not button:IsA("GuiButton") then
        releasePositionHold()
        return false
    end

    local fired = false
    if type(getconnections)=="function" then
        for _,connection in pairs(getconnections(button.MouseButton1Click)) do
            if connection.Function then
                local ok = pcall(connection.Function)
                fired = fired or ok
            end
        end
    end
    if not fired and type(firesignal)=="function" then
        fired = pcall(firesignal,button.MouseButton1Click)
    end

    if not fired then
        releasePositionHold()
        return false
    end

    Runtime.Status = "Portal C locked - waiting for teleport"
    local waitStart = tick()
    local sawTeleporting = false

    while tick() - waitStart < 2.25 do
        if localPlayer:HasTag("Teleporting") then
            sawTeleporting = true
            break
        end

        local currentCharacter = localPlayer.Character
        local currentRoot = currentCharacter and currentCharacter:FindFirstChild("HumanoidRootPart")
        if not currentRoot or currentRoot ~= MoveState.Root then
            break
        end

        task.wait(0.03)
    end

    releasePositionHold()

    if sawTeleporting then
        Runtime.Status = "Portal C teleporting"
    else
        Runtime.Status = "Portal C selection sent"
    end

    return true
end

local function portalFruitTravel(goal,distance)
    if not Settings["Use Portal Fruit Teleport"] or distance<3000 then
        return false
    end
    if tick()<(Runtime.PortalRetryAfter or 0) then
        return false
    end
    if not isPortalFruitReady() then
        return false
    end

    local bestName,bestPoint,bestDistance
    for name,point in pairs(PORTAL_SEA1_POINTS) do
        local d=(goal.Position-point).Magnitude
        if d<=3000 and (not bestDistance or d<bestDistance) then
            bestName,bestPoint,bestDistance=name,point,d
        end
    end
    if not bestName then
        return false
    end

    cancelTween()
    Runtime.Status="Portal C → "..bestName
    local ok=activatePortalGateway(bestName)
    if not ok then
        Runtime.PortalRetryAfter=tick()+3
        return false
    end

    local deadline=tick()+5
    while tick()<deadline do
        task.wait(0.15)
        local c=localPlayer.Character
        local hrp=c and c:FindFirstChild("HumanoidRootPart")
        if hrp and (hrp.Position-bestPoint).Magnitude<500 then
            hrp.AssemblyLinearVelocity=Vector3.zero
            hrp.AssemblyAngularVelocity=Vector3.zero
            Runtime.Status="Portal arrived: "..bestName
            return true
        end
    end

    Runtime.PortalRetryAfter=tick()+4
    Runtime.Status="Portal timeout; fallback Tween"
    return false
end

local function startProxyTween(goal,speed)
    local c,hrp,hum=getCharacter()
    if not hrp or not hum or hum.Health<=0 then
        return false
    end

    local dist=(hrp.Position-goal.Position).Magnitude
    if dist<=5 then
        stopMove(true)
        hrp.CFrame=goal
        hrp.AssemblyLinearVelocity=Vector3.zero
        hrp.AssemblyAngularVelocity=Vector3.zero
        removeFloatForce()
        return true
    end

    if MoveState.Active and not MoveState.Hold and MoveState.Goal and MoveState.Tween
        and (MoveState.Goal.Position-goal.Position).Magnitude<3 then
        return true
    end

    stopMove(true)
    local proxy=getTweenProxy()
    proxy.CFrame=hrp.CFrame

    local token=MoveState.Token+1
    MoveState.Token=token
    MoveState.Active=true
    MoveState.Hold=false
    MoveState.HoldCFrame=nil
    MoveState.Goal=goal
    MoveState.Root=hrp

    addFloatForce(hrp)
    setCharacterNoclip(c)

    local actualSpeed=math.clamp(tonumber(speed) or DEFAULT_TWEEN_SPEED,30,220)
    local duration=math.max(dist/actualSpeed,0.05)
    local tw=TweenService:Create(proxy,TweenInfo.new(duration,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{CFrame=goal})
    MoveState.Tween=tw
    Runtime.CurrentTween=tw
    Runtime.TweenGoal=goal
    tbl3.LastCall=tick()

    tw.Completed:Connect(function(playback)
        if MoveState.Token~=token or MoveState.Tween~=tw then
            return
        end
        local cc=localPlayer.Character
        local root=cc and cc:FindFirstChild("HumanoidRootPart")
        if root and playback==Enum.PlaybackState.Completed then
            root.CFrame=goal
            root.AssemblyLinearVelocity=Vector3.zero
            root.AssemblyAngularVelocity=Vector3.zero
        end
        MoveState.Tween=nil
        Runtime.CurrentTween=nil
        Runtime.TweenGoal=nil
        MoveState.Active=false
        MoveState.Goal=nil
        MoveState.Root=nil
        removeFloatForce()
        pcall(function() tw:Destroy() end)
    end)

    tw:Play()
    return true
end

ToTarget=function(goal,speed)
    if typeof(goal)~="CFrame" then
        return false
    end
    if Runtime.HopInProgress then
        return false
    end
    if tick()<(TweenManager.PauseUntil or 0) then
        return false
    end
    local c,hrp,hum=getCharacter()
    if hum.Health<=0 then
        return false
    end

    if hum.Sit then
        hum.Sit=false
        task.wait()
    end

    local rawDist=(hrp.Position-goal.Position).Magnitude
    if portalFruitTravel(goal,rawDist) then
        return true
    end

    local hereUnder=hrp.Position.X>30000
    local goalUnder=goal.Position.X>30000
    if goalUnder and not hereUnder then
        local stand=Vector3.new(4050,6,-1815)
        if (hrp.Position-stand).Magnitude<=12 then
            cancelTween()
            pcall(function()
                CommF:InvokeServer("requestEntrance",Vector3.new(61163.85,11.6796875,1819.7842))
            end)
            task.wait(1)
            return true
        end
        goal=CFrame.new(stand)
    elseif hereUnder and not goalUnder then
        local stand=Vector3.new(61170,1,1952)
        if (hrp.Position-stand).Magnitude<=12 then
            cancelTween()
            pcall(function()
                CommF:InvokeServer("requestEntrance",Vector3.new(3864.6885,6.74402,-1926.2141))
            end)
            task.wait(1)
            return true
        end
        goal=CFrame.new(stand)
    end

    Runtime.Status="Stable tween "..math.floor((hrp.Position-goal.Position).Magnitude).." studs"
    return startProxyTween(goal,speed)
end

Runtime.WaterWalkOriginalSize = Runtime.WaterWalkOriginalSize or nil

local function ApplyWalkOnWater()
    pcall(function()
        local map = workspace:FindFirstChild("Map")
        local water = map and map:FindFirstChild("WaterBase-Plane")
        if water and water:IsA("BasePart") then
            Runtime.WaterWalkOriginalSize = Runtime.WaterWalkOriginalSize or water.Size
            local targetSize = Vector3.new(1000, 112, 1000)
            if water.Size ~= targetSize then
                water.Size = targetSize
            end
        end
    end)
end

task.spawn(function()
    while true do
        ApplyWalkOnWater()
        task.wait(0.2)
    end
end)

-- Inventory, equipment, and combat support
local WeaponCache = {}
NameWeapon = function(kind, returnTool)
    local activeFruit = ""
    if kind == "Blox Fruit" then pcall(function() activeFruit = tostring(localPlayer.Data.DevilFruit.Value) end) end

    local function normalizeToolName(value)
        return string.lower((tostring(value or ""):gsub("[%s%-]+", "")))
    end

    local function matches(tool)
        if not tool:IsA("Tool") then
            return false
        end
        if kind ~= "Blox Fruit" then
            return tool.ToolTip == kind
        end
        if tool:FindFirstChild("EatRemote") then
            return false
        end
        if tool.ToolTip == "Blox Fruit" then
            return true
        end
        local toolName = normalizeToolName(tool.Name)
        local fruitName = normalizeToolName(activeFruit)
        return activeFruit ~= "" and (toolName == fruitName or fruitName:sub(1, #toolName) == toolName or toolName:sub(1, #fruitName) == fruitName)
    end

    local function scan(container)
        if not container then
            return nil
        end
        for _, tool in ipairs(container:GetChildren()) do
            if matches(tool) then
                return tool
            end
        end
    end
    local tool = scan(localPlayer.Character) or scan(localPlayer:FindFirstChild("Backpack"))
    if tool then
        return returnTool and tool or tool.Name
    end
    return nil
end

local function equipTool(tool)
    if not tool then
        return nil
    end
    local c, _, hum = getCharacter()
    if tool.Parent ~= c then
        pcall(hum.EquipTool, hum, tool)
        task.wait(0.12)
    end
    return tool
end

local ItemReplicationService, ItemConfig
pcall(function()
    ItemReplicationService = require(ReplicatedStorage:WaitForChild("ItemReplicationService"))
    ItemConfig = require(ReplicatedStorage:WaitForChild("ItemConfig"))
end)

SecretQuestGetStoredFruitKeys = function()
    if not ItemReplicationService or not ItemConfig then
        return nil, "inventory_replication_unavailable"
    end
    local ok, stored = pcall(function()
        local out = {}
        local keys = ItemReplicationService.KEYS
        for _, item in ItemReplicationService:GetItems(keys.QUANTITY) do
            if item.Value and item.Value > 0 then
                local okConfig, cfg = pcall(function() return ItemConfig.match(item.ItemId):unwrap() end)
                if okConfig and cfg and cfg.Display and cfg.Display.Category == "Blox Fruit" then
                    local storageKey = cfg.Index and cfg.Index.StorageKey
                    local name = storageKey or cfg.Display.Name or ("ItemId_" .. tostring(item.ItemId))
                    out[tostring(name)] = (out[tostring(name)] or 0) + item.Value
                end
            end
        end
        return out
    end)
    if not ok then
        return nil, "inventory_replication_read_failed"
    end
    return stored
end

GetInventoryItems = function()
    local out = {}
    if ItemReplicationService and ItemConfig then
        local ok = pcall(function()
            local KEYS = ItemReplicationService.KEYS
            for _,it in ItemReplicationService:GetItems(KEYS.QUANTITY) do
                if it.Value and it.Value > 0 then
                    local ok2, cfg = pcall(function() return ItemConfig.match(it.ItemId):unwrap() end)
                    if ok2 and cfg and cfg.Display then
                        local cat = cfg.Display.Category
                        local storage = cfg.Index and cfg.Index.StorageKey
                        local name = cat == "Blox Fruit" and (storage or cfg.Display.Name or ("ItemId_"..it.ItemId)) or (cfg.Display.Name or storage or ("ItemId_"..it.ItemId))
                        local mastery = ItemReplicationService:ReadItem(KEYS.MASTERY, it.ItemId, it.NetworkedUID) or 0
                        table.insert(out, {Name=name,
                            Type=cat,
                            Count=it.Value,
                            Mastery=mastery,
                            ItemId=it.ItemId,
                            UID=it.NetworkedUID
                        })
                    end
                end
            end
        end)
        if ok then
            return out
        end
    end

    for _,container in ipairs({localPlayer.Backpack, localPlayer.Character}) do
        if container then
            for _,tool in ipairs(container:GetChildren()) do
                if tool:IsA("Tool") then
                    table.insert(out, {Name=tool.Name, Type=tool.ToolTip, Count=1})
                end
            end
        end
    end
    return out
end

TakeFruitInventory = function()
    for _,it in ipairs(GetInventoryItems()) do
        if it.Type == "Blox Fruit" then
            return it.Name
        end
    end
end

SizePart = function(model)
    local root = model and model:FindFirstChild("HumanoidRootPart")
    if root then
        pcall(function()
            root.CanCollide = false
            root.Size = Vector3.new(28,28,28)
            root.Transparency = 1
        end)
    end
end
BringMob = function() end

UsedualFlock = function()
    local wanted = Settings["Select Weapon"] == "Sword" and "Sword" or "Melee"
    local tool = NameWeapon(wanted, true)
    if not tool then
        for _,it in ipairs(GetInventoryItems()) do
            if it.Type == wanted then
                pcall(function() CommF:InvokeServer("LoadItem", it.Name) end)
                task.wait(0.25)
                tool = NameWeapon(wanted, true)
                if tool then
                    break
                end
            end
        end
    end
    return equipTool(tool)
end

local Net
pcall(function() Net = require(ReplicatedStorage.Modules.Net) end)
local RegisterAttack = ReplicatedStorage.Modules.Net:FindFirstChild("RE/RegisterAttack")
local RegisterHit
pcall(function() RegisterHit = Net and Net:RemoteEvent("RegisterHit", true) end)

local function SecretQuestEquipSelectedCombatWeapon(category)
    local tool = EquipHiddenWeapon(category or Settings["Select Weapon"], false)
    if not tool and category ~= "Melee" then
        tool = EquipHiddenWeapon("Melee", false)
    end
    if tool then
        return equipTool(tool), "equipped"
    end
    return nil, "weapon_not_available"
end

local function SecretQuestQueueBasicAttack(target)
    if not target or not target.Parent then
        return false, "target_missing"
    end
    local env = (type(getgenv) == "function" and getgenv()) or _G
    if env and type(env.ClickM1) == "function" then
        env.ClickM1(target)
        return true, "basic_attack_queued"
    end
    return false, "basic_attack_handler_unavailable"
end

getgenv().ClickM1 = function(target)
    local tool = UsedualFlock()
    if tool then pcall(function() tool:Activate() end) end
    local root = target and target:FindFirstChild("HumanoidRootPart")
    if root and RegisterAttack and RegisterHit then
        pcall(function() RegisterAttack:FireServer(0.3) end)
        pcall(function() RegisterHit:FireServer(root, {{target, root}}) end)
    elseif type(mouse1click) == "function" then
        pcall(mouse1click)
    end
end

DetectRod = function()
    local c = localPlayer.Character
    local rodData = c and c:FindFirstChild("FishingRodData", true)
    if rodData then
        return rodData.Parent
    end
    for _,tool in ipairs(localPlayer.Backpack:GetChildren()) do
        if tool:FindFirstChild("FishingRodData") then
            return tool
        end
    end
end

local FishingRequest = ReplicatedStorage:FindFirstChild("FishReplicated") and ReplicatedStorage.FishReplicated:FindFirstChild("FishingRequest")
local FishingRemote
pcall(function() FishingRemote = Net and Net:RemoteEvent("FishingRemote", true) end)
local fishingListenerInstalled = false
RunFishingCycle = function()
    local c, hrp = getCharacter()
    local rod = DetectRod()
    if not rod or not FishingRequest then
        return
    end
    if rod.Parent == localPlayer.Backpack then equipTool(rod); task.wait(0.4); return end
    local state = rod:GetAttribute("ServerState")
    if not fishingListenerInstalled and FishingRemote then
        fishingListenerInstalled = true
        FishingRemote.OnClientEvent:Connect(function(plr, action)
            if plr == localPlayer and action == "SpawnFishOnBob" and Settings["Auto Secret Quest"] then
                task.spawn(function()
                    task.wait(0.2)
                    pcall(function() FishingRequest:InvokeServer("Catching", true, {fastBite=true}) end)
                    task.wait(1.7)
                    pcall(function() FishingRequest:InvokeServer("Catch",1,1,1) end)
                    pcall(function() FishingRequest:InvokeServer("Catch",1,0,1) end)
                end)
            end
        end)
    end
    if not state or state == "ReeledIn" then
        pcall(function() FishingRequest:InvokeServer("StartCasting") end)
        task.wait(0.35)
        local water = HiddenEvent and HiddenEvent.fishWater or (hrp.Position + hrp.CFrame.LookVector * 60)
        pcall(function() FishingRequest:InvokeServer("CastLineAtLocation", water, 98, true) end)
    elseif state == "Biting" then
        pcall(function() FishingRequest:InvokeServer("Catching", true, {fastBite=true}) end)
    end
end

local ActionHandlers = setmetatable({}, {__mode="k"})

local function FindActionHandler(scriptName, constant)
    local c = localPlayer.Character
    local scriptObj = c and c:FindFirstChild(scriptName)
    if not scriptObj then
        return nil
    end
    if ActionHandlers[scriptObj] then
        return ActionHandlers[scriptObj]
    end
    for _,fn in ipairs(getgc(false)) do
        if type(fn)=="function" and islclosure(fn) then
            local ok, env = pcall(getfenv, fn)
            if ok and type(env)=="table" and rawget(env,"script")==scriptObj then
                local ok2, constants = pcall(debug.getconstants, fn)
                if ok2 then
                    for _,v in ipairs(constants) do
                        if v == constant then ActionHandlers[scriptObj]=fn; return fn end
                    end
                end
            end
        end
    end
end

local function PressGameAction(action, scriptName, constant)
    local fn = FindActionHandler(scriptName, constant)
    if not fn then
        return false
    end
    return pcall(fn, action, Enum.UserInputState.Begin, {UserInputState=Enum.UserInputState.Begin,
        UserInputType=Enum.UserInputType.Keyboard,
        KeyCode=Enum.KeyCode.Unknown
    })
end

local function HasBusoOn()
    local c=localPlayer.Character
    if not c then
        return false
    end
    return c:FindFirstChild("HasBuso") ~= nil or c:FindFirstChild("_BusoLayer1", true) ~= nil
end

local function ObservationOn()
    local blur = Lighting:FindFirstChild("Blur")
    return blur and blur.Enabled or false
end

local function TurnOnV3()
    local c=localPlayer.Character
    local transformed=c and c:FindFirstChild("RaceTransformed")
    if transformed and transformed.Value then
        return
    end
    local ce=ReplicatedStorage.Remotes:FindFirstChild("CommE")
    if ce then pcall(function() ce:FireServer("ActivateAbility") end) end
end

local function TurnOnV4()
    local c=localPlayer.Character
    local energy=c and c:FindFirstChild("RaceEnergy")
    local transformed=c and c:FindFirstChild("RaceTransformed")
    if not energy or energy.Value < 1 or not transformed or transformed.Value then
        return
    end
    local awakening=(c and c:FindFirstChild("Awakening")) or localPlayer.Backpack:FindFirstChild("Awakening")
    if awakening and awakening:FindFirstChild("RemoteFunction") then pcall(function() awakening.RemoteFunction:InvokeServer(true) end) end
end

localPlayer.Idled:Connect(function()
    if not Settings["Anti AFK"] then
        return
    end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.zero)
    end)
end)

    -- Secret quest task engine
HiddenEvent = {
        progress = {},
        checked = 0,
        current = nil,
        step = "Idle",
        handlers = {},
        skipped = {},
        lastNotify = {},
    }

    GetHiddenProgress = function(arg)
        local flag

        if arg then
            flag = arg
        else
            local checked = HiddenEvent.checked
            flag = os.clock() - checked > 15
        end

        if flag then
            HiddenEvent.checked = os.clock()

            local ok, result = pcall(function()
                return ReplicatedStorage.Modules.Net["RF/RequestBonusMomentReplication"]:InvokeServer({ Type = "GetMomentProgress" })
            end)

            if ok and type(result) == "table" and type(result.Data) == "table" then
                ReportHiddenDone(HiddenEvent.progress, result.Data)
                HiddenEvent.progress = result.Data
            end
        end

        return HiddenEvent.progress
    end

    ReportHiddenDone = function(arg, arg2)
        local done = 0

        for k, v6 in pairs(arg2) do
            if type(v6) == "table" and v6.Completed then
                done += 1
                local flag = type(arg) == "table" and arg[k]

                if type(flag) == "table" and not flag.Completed then
                    HiddenNotify((tostring(k):match("([^/]+)$") or tostring(k)) .. " completed", "done" .. tostring(k), "reward", { SubContent = done .. "/39 secret quests", Duration = 8 })
end
            end
        end

        HiddenEvent.done = done
    end

    HiddenNotify = function(arg, key, arg2, arg3)
        key = key or arg
        if os.clock() - (HiddenEvent.lastNotify[key] or 0) < 20 then
            return
        end
        HiddenEvent.lastNotify[key] = os.clock()
        local tbl9 = arg3 or {}
        tbl9.Key = key
        QuestNotify("Hidden Event", arg, arg2 or "info", tbl9)
    end

    SetHiddenStep = function(step)
        if step ~= HiddenEvent.step then
            local stepShape = tostring(step):gsub("%d+", "#")

            if stepShape ~= HiddenEvent.stepShape then
                HiddenEvent.stepShape = stepShape
                QuestLog("Hidden", step)
            end
        end

        HiddenEvent.step = step
    end

    HiddenModules = setmetatable({}, { __index = function(arg, arg2)
        local handlers = {
            Controller = function()
                return require(ReplicatedStorage.Controllers.BonusMomentsController)
            end,
            Guide = function()
                return require(ReplicatedStorage.BonusMomentsGuide)
            end,
            Map = function()
                return require(ReplicatedStorage.Definitions.Map)
            end,
            NpcList = function()
                return require(ReplicatedStorage.NPCManager.NPCList)
            end,
            Dialogues = function()
                return require(ReplicatedStorage.DialoguesList)
            end,
            RegisterAttack = function()
                return ReplicatedStorage.Modules.Net:WaitForChild("RE/RegisterAttack")
            end,
            RegisterHit = function()
                return require(ReplicatedStorage.Modules.Net):RemoteEvent("RegisterHit", true)
            end,
        }

        local v6 = handlers[arg2] and handlers[arg2]()
        rawset(arg, arg2, v6)
        return v6
    end })

    GetHiddenIsland = function(arg)
        HiddenEvent.islands = HiddenEvent.islands or {}

        if HiddenEvent.islands[arg] == nil then
            local v6 = HiddenModules.Map.findCurrentMap()
            local v7 = pairs
            local islands = v6 and v6.Islands or {}

            for _, island in v7(islands) do
                if island.Index.Key == arg then
                    HiddenEvent.islands[arg] = island
                end
            end
        end

        return HiddenEvent.islands[arg]
    end

    GetHiddenMoment = function(arg)
        return HiddenModules.Controller:GetLoadedMoments()[arg]
    end

    GetHiddenQuestDefinition = function(name)
        for _, quest in ipairs(HiddenQuests or {}) do
            if quest.Name == name then
                return quest
            end
        end
        return nil
    end

    IsHiddenTaskLockValid = function(progress)
        local name = HiddenEvent.taskLock
        if not name then
            return false
        end

        local quest = GetHiddenQuestDefinition(name)
        if not quest then
            HiddenEvent.taskLock = nil
            HiddenEvent.taskLockSince = nil
            return false
        end

        local key = "Sea1/" .. quest.Island .. "/" .. quest.Name
        if progress and progress[key] == true then
            HiddenEvent.taskLock = nil
            HiddenEvent.taskLockSince = nil
            return false
        end

        local moment = GetHiddenMoment(name)

        if moment and moment.Active ~= false then
            HiddenEvent.taskLockSince = HiddenEvent.taskLockSince or tick()
            return true
        end

        if tick() - (HiddenEvent.taskLockSince or tick()) <= 15 then
            return true
        end

        HiddenEvent.taskLock = nil
        HiddenEvent.taskLockSince = nil
        return false
    end

    LockHiddenTask = function(name)
        if not name then
            return
        end
        if HiddenEvent.taskLock ~= name then
            HiddenEvent.taskLock = name
            HiddenEvent.taskLockSince = tick()
            print("[SecretQuest][Priority] LOCK " .. tostring(name))
        end
    end

    UnlockHiddenTask = function(name, reason)
        if HiddenEvent.taskLock == name then
            print("[SecretQuest][Priority] UNLOCK " .. tostring(name) .. (reason and (" | " .. tostring(reason)) or ""))
            HiddenEvent.taskLock = nil
            HiddenEvent.taskLockSince = nil
        end
    end

    HiddenRelease = function()
        local anchored = HiddenEvent.anchored

        if anchored and anchored.Parent then
            anchored.Anchored = false
        end

        HiddenEvent.anchored = nil
    end

    HiddenMove = function(arg)
        HiddenRelease()

        if Settings["Auto Secret Quest"] then
            ToTarget(arg)
        end
    end

    HiddenGoTo = function(arg, arg2)
        if localPlayer:DistanceFromCharacter(arg) <= (arg2 or 8) then
            return true
        end
        HiddenMove(CFrame.new(arg))
        return false
    end

    HiddenGoToIsland = function(arg)
        local v6 = GetHiddenIsland(arg)
        if not v6 then
            return
        end
        SetHiddenStep("Travel to " .. arg)
        local position = v6.TeleportPoints[1].Position
        local v7 = nil

        for _, child in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
            if child.Name == v6.Reference.Location then
                local magnitude = (child.Position - v6.World.Position).Magnitude

                if not v7 or magnitude < v7 then
                    position = child.Position
                    v7 = magnitude
                end
            end
        end

        return HiddenGoTo(position + Vector3.new(0, 30, 0), 150)
    end

    HiddenHold = function(arg)
        local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return
        end

        if (humanoidRootPart.Position - arg.Position).Magnitude > 3 then
            HiddenMove(arg)
            return
        end

        if HiddenEvent.anchored ~= humanoidRootPart then
            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
            humanoidRootPart.Anchored = true
            HiddenEvent.anchored = humanoidRootPart
        end

        HiddenEvent.holdTime = tick()
        TweenHoldUntil = tick() + 1
    end

    SweepHiddenTrigger = function(arg, arg2, arg3)
        HiddenRelease()
        local character = localPlayer.Character
        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
        character = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoidRootPart or not character then
            return
        end
        HiddenEvent.walking = true
        local floatForce = humanoidRootPart:FindFirstChild("FloatForce")
        local maxForce = floatForce and floatForce.MaxForce

        if floatForce then
            floatForce.MaxForce = Vector3.zero
        end

        for k in pairs(NoclipChanged) do
            if k.Parent then
                k.CanCollide = true
            end
        end

        table.clear(NoclipChanged)
        humanoidRootPart.CFrame = CFrame.new(arg2)
        humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
        task.wait(0.4)
        character:MoveTo(arg3)
        local now = tick()

        while true do
            task.wait(0.1)
            tbl3.LastCall = tick()
            TweenHoldUntil = tick() + 1
            if not ((humanoidRootPart.Position - arg3).Magnitude < 6 or tick() - now > 6 or not humanoidRootPart.Parent) then
                continue
            end
            break
        end

        if floatForce and floatForce.Parent then
            floatForce.MaxForce = maxForce
        end

        HiddenEvent.walking = false
    end

    HiddenDialoguePriority = {
        "not this time",
        "help hasan",
        "return the hat",
        "you're welcome",
        "hand over",
        "claim",
        "reward",
        "i'll get it",
        "accept",
        "let's go",
        "start",
        "yes",
        "sure",
        "okay",
        "go on",
        "continue",
        "so go get it back",
    }

    HiddenDialogueAvoid = {
        "walk away",
        "leave",
        "nevermind",
        "never mind",
        "not now",
        "maybe later",
        "no thanks",
        "no, ",
        "cancel",
        "skip",
        "bye",
        "goodbye",
        "forget it",
        "i'll pass",
        "decline",
        "quit",
        "exit",
        "stop",
    }

    PickHiddenDialogue = function(arg)
        local DialogueController = require(ReplicatedStorage.DialogueController)
        if not DialogueController.Active then
            return false
        end
        local ok, result = pcall(DialogueController.getActiveDialogue)
        ok = ok and result and result._pageStack and result._pageStack[#result._pageStack]
        if not ok then
            return false
        end
        local options2 = ok._options or {}
        if #options2 == 0 then
            pcall(DialogueController.advance)
            return false
        end
        local v6 = ipairs
        arg = arg or {}

        for _, v7 in v6(arg) do
            for _, v8 in ipairs(options2) do
                if string.find(string.lower(type(v8._text) == "table" and table.concat(v8._text, " ") or tostring(v8._text)), string.lower(v7), 1, true) then
                    pcall(DialogueController.select, v8)
                    return true
                end
            end
        end

        return false
    end

    AutoHiddenDialogue = function()
        if tick() < (HiddenEvent.talking or 0) then
            HiddenEvent.strayDialogue = nil
            return
        end

        if PickHiddenDialogue(HiddenDialoguePriority) then
            HiddenEvent.strayDialogue = nil
            return
        end
        local DialogueController = require(ReplicatedStorage.DialogueController)
        local ok, result = pcall(DialogueController.getActiveDialogue)
        local pageStack = DialogueController.Active and ok and result and result._pageStack and result._pageStack[#result._pageStack]

        if pageStack then
            pageStack = #(pageStack._options or {}) > 0
        end

        if pageStack then
            pageStack = tick() > (HiddenEvent.dialogueBusy or 0)
        end

        if pageStack then
            HiddenEvent.strayDialogue = HiddenEvent.strayDialogue or tick()
            local strayDialogue = HiddenEvent.strayDialogue

            if tick() - strayDialogue > 1.5 then
                HiddenEvent.strayDialogue = nil
                pcall(DialogueController.close)
            end
        else
            HiddenEvent.strayDialogue = nil
        end
    end

    HiddenDialogueLoop = function()
        while true do
            if Settings["Auto Secret Quest"] then
                pcall(AutoHiddenDialogue)
                task.wait(0.4)
            else
                task.wait(0.5)
            end
        end
    end

    HiddenMaterialMobs = {
        ["Yeti Fur"] = { mobs = { "Snow Bandit", "Snowman" }, center = Vector3.new(1350, 60, -1300) },
        Leather = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
        ["Scrap Metal"] = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
        ["Magma Ore"] = { mobs = { "Military Soldier", "Military Spy" }, center = Vector3.new(-5300, 20, 8500) },
        ["Angel Wings"] = { mobs = { "Shanda" }, center = Vector3.new(-7783, 5576, -519) },
        ["Fish Tail"] = { mobs = { "Fishman Warrior", "Fishman Commando" }, center = Vector3.new(61000, 23, 1300) },
    }

    CountHiddenMaterial = function(arg)
        local v6, v7, v8 = ipairs(GetInventoryItems() or {})
        local n = 0

        for _, v9 in v6, v7, v8 do
            if tostring(v9.Name) == arg then
                n = tonumber(v9.Count) or tonumber(v9.Amount) or 1
            end
        end

        return n
    end

    FarmHiddenMaterial = function(arg, arg2)
        local v6 = HiddenMaterialMobs[arg]
        if not v6 then
            return
        end
        arg2 = arg2 or 1
        local now = tick()
        local now2 = tick()
        local str2

        while true do

            local center = v6.center
            if arg == "Angel Wings" then
                pcall(function()
                    local spawnFolder = ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
                    local marker = spawnFolder and spawnFolder:FindFirstChild("Shanda")
                    if marker then
                        center = marker:GetPivot().Position
                    end
                end)
            end
            local v7 = FindHiddenEnemy(v6.mobs, center, 1500)

            if not v7 then
                HiddenGoTo(center, 120)
                str2 = "Look for " .. v6.mobs[1] .. " to farm " .. arg
                task.wait(0.2)
            else
                str2 = "Farm " .. arg .. " from " .. v7.Name
                HiddenEvent.stallGrace = tick() + 20
                SizePart(v7)
                BringMob(v7)
                UsedualFlock()
                HiddenMove(GetHiddenFarmCFrame(v7))
                getgenv().ClickM1(v7, true)
                task.wait()
            end

            local flag

            if tick() - now2 > 4 then
                local now3 = tick()

                if not (arg2 <= CountHiddenMaterial(arg)) then
                    now2 = now3
                    flag = tick() - now > 45 or not Settings["Auto Secret Quest"]

                    if flag then
                        break
                    else
                        continue
                    end
                end
            else
                flag = tick() - now > 45 or not Settings["Auto Secret Quest"]

                if flag then
                    break
                else
                    continue
                end
            end

            break
        end

        return str2
    end

    FindHiddenWaterSpot = function()
        local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return
        end
        local GetWaterHeightAtLocation = require(ReplicatedStorage.Util.GetWaterHeightAtLocation)
        local raycastParams = RaycastParams.new()
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        raycastParams.FilterDescendantsInstances = { localPlayer.Character, workspace.Characters, workspace.Enemies }

        local function fn(arg)
            local ok, result = pcall(GetWaterHeightAtLocation, arg)
            return ok and tonumber(result)
        end

        local function fn2(arg, arg2)
            local hit = workspace:Raycast(Vector3.new(arg.X, arg2 + 200, arg.Z), Vector3.new(0, -500, 0), raycastParams)
            return hit and hit.Position or nil
        end

        for i_ = 15, 400, 15 do
            for i_2 = 0, 11 do
                local v6 = math.rad(i_2 * 30)
                local sin = math.sin
                local vector = Vector3.new(math.cos(v6), 0, sin(v6))
                local n = humanoidRootPart.Position + vector * i_
                local v7 = fn(n)

                if v7 then
                    local v8 = fn2(n, v7)

                    if v8 and v8.Y >= v7 - 1 then
                        local n3 = n + vector * 14
                        local v9 = fn(n3)
                        local v10 = v9 and fn2(n3, v9)
                        if v9 and (not v10 or v10.Y < v9 - 2) then
                            return Vector3.new(v8.X, v8.Y + 3, v8.Z), Vector3.new(n3.X, v9, n3.Z)
                        end
                    end
                end
            end
        end
    end

    TalkFishermanDialogue = function(arg, arg2, arg3)
        local DialogueController = require(ReplicatedStorage.DialogueController)
        HiddenEvent.dialogueBusy = tick() + (arg3 or 20) + 4
        pcall(DialogueController.close)
        task.wait(0.4)
        local fisherman = HiddenModules.NpcList.List.Fisherman
        if not fisherman then
            return false
        end
        local ok, result = pcall(fisherman.DialogueCallback)
        if not ok or not result then
            return false
        end
        task.spawn(pcall, DialogueController.start, result)
        local now = tick()
        local n = 1

        while true do
            task.wait(0.4)
            local ok2, result2 = pcall(DialogueController.getActiveDialogue)
            local pageStack = ok2 and result2 and result2._pageStack and result2._pageStack[#result2._pageStack]

            if pageStack then
                local options2 = pageStack._options or {}

                if #options2 == 0 then
                    pcall(DialogueController.advance)
                else
                    local v6 = nil

                    for _, v7 in ipairs(options2) do
                        local v8 = string.lower(type(v7._text) == "table" and table.concat(v7._text, " ") or tostring(v7._text))
                        local v9 = ipairs
                        local tbl9 = arg or {}

                        for _, v10 in v9(tbl9) do
                            if not v6 and string.find(v8, string.lower(v10), 1, true) then
                                v6 = v7
                            end
                        end
                    end

                    pcall(DialogueController.select, v6 or options2[1])
                    n += 1
                end
            end

            local flag = arg2 and arg2() or n > 6

            if not flag then
                flag = tick() - now > (arg3 or 15)
            end

            if not flag then
                continue
            end
            break
        end

        task.wait(0.5)
        pcall(DialogueController.close)
        return arg2 and arg2() or true
    end

    GoToFisherman = function()
        local fisherman = workspace.NPCs:FindFirstChild("Fisherman")
        fisherman = fisherman and fisherman:GetPivot().Position or Vector3.new(1065, 6, -1083)
        if localPlayer:DistanceFromCharacter(fisherman) <= 12 then
            return true
        end

        if Settings["Auto Secret Quest"] then
            return HiddenSettle(fisherman + Vector3.new(0, 1.5, 4), 10)
        end
        ToTarget(CFrame.new(fisherman + Vector3.new(0, 1.5, 4)))
        return false
    end

    CountFishingBait = function(arg)
        local v6 = ipairs
        local tbl9 = GetInventoryItems() or {}

        for _, v7 in v6(tbl9) do
            if tostring(v7.Name) == arg then
                return tonumber(v7.Count) or tonumber(v7.Amount) or 1
            end
        end

        return 0
    end

    BuyHiddenFishingGear = function(arg)
        local selectBait = arg or Settings["Select Bait"] or "Basic Bait"
        if DetectRod() and CountFishingBait(selectBait) > 0 then
            return true
        end

        if not GoToFisherman() then
            return false
        end

        if tick() - (HiddenEvent.rodAsked or 0) < 20 then
            return DetectRod() ~= nil
        end
        HiddenEvent.rodAsked = tick()

        if not DetectRod() then
            TalkFishermanDialogue({ "Thanks" }, function()
                return DetectRod() ~= nil
            end, 15)
        end

        if DetectRod() and CountFishingBait(selectBait) <= 0 then
            local v6 = CountFishingBait(selectBait)

            TalkFishermanDialogue({ "Bait", selectBait, "Craft", "Buy", "Confirm", "Yes" }, function()
                return CountFishingBait(selectBait) > v6
            end, 20)
        end

        return DetectRod() ~= nil
    end

    RunHiddenFishing = function()
        if not DetectRod() then
            if not BuyHiddenFishingGear() then
                HiddenNotify("Getting a Fishing Rod from the Fisherman for Chef's Kiss", "chefrod", "start")
                return "Get a Fishing Rod from the Fisherman"
            end
            DetectRod()
        end

        local selectBait = Settings["Select Bait"] or "Basic Bait"
        local fishingData = localPlayer.Data:FindFirstChild("FishingData")
        fishingData = fishingData and fishingData:GetAttribute("SelectedBait")

        if not fishingData or fishingData == "None" then
            if CountFishingBait(selectBait) > 0 then
                CommF:InvokeServer("LoadItem", selectBait, { "Usables" })
                task.wait(0.5)
            elseif not BuyHiddenFishingGear(selectBait) then
                return "Buy fishing bait from the Fisherman"
            end
        end

        local fishSpot = HiddenEvent.fishSpot

        if fishSpot then
            fishSpot = tick() - (HiddenEvent.fishSpotAt or 0) > 120
        end

        if fishSpot then
            HiddenEvent.fishSpot = nil
        end

        if not HiddenEvent.fishSpot then
            local v6 = HiddenEvent
            local v7 = HiddenEvent
            local v8, v9 = FindHiddenWaterSpot()
            v6.fishSpot = v8
            v7.fishWater = v9
            HiddenEvent.fishSpotAt = tick()
        end

        local fishSpot2 = HiddenEvent.fishSpot
        if not fishSpot2 then
            return "Looking for a shore to fish from"
        end

        if localPlayer:DistanceFromCharacter(fishSpot2) > 10 then
            HiddenMove(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
            return "Go to the shore to fish"
        end
        HiddenHold(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
        pcall(RunFishingCycle)
        task.wait(0.4)
        return "Fishing at the shore for Chef's Kiss"
    end

    GetHiddenFishCount = function()
        local tbl9 = {}

        for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
            tbl9[child.Name] = true
        end

        local v6, v7, v8 = ipairs(GetInventoryItems() or {})
        local n = 0

        for _, v9 in v6, v7, v8 do
            if tbl9[tostring(v9.Name)] then
                n += tonumber(v9.Count) or 1
            end
        end

        return n
    end

    PrepareHiddenChef = function(arg)
        if arg["Sea1/Pirate Village/Chef's Kiss"] == true then
            return
        end

        if CountHiddenMaterial("Yeti Fur") < 1 then
            HiddenEvent.current = "Chef's Kiss"
            HiddenEvent.prepUntil = tick() + 60
            SetHiddenStep(FarmHiddenMaterial("Yeti Fur", 1) or "Farm Yeti Fur for Chef's Kiss")
            return true
        end

        if GetHiddenFishCount() < 1 then
            HiddenEvent.current = "Chef's Kiss"
            HiddenEvent.prepUntil = tick() + 60
            SetHiddenStep(RunHiddenFishing() or "Fishing for Chef's Kiss")
            return true
        end

        HiddenEvent.prepUntil = nil
    end

    GatherChefIngredients = function()
        local text = HiddenEvent.chefMissing and HiddenEvent.chefMissing.text or ""
        local v6 = string.lower(text)

        for k in pairs(HiddenMaterialMobs) do
            if string.find(text, k, 1, true) and CountHiddenMaterial(k) < 1 then
                local v7 = FarmHiddenMaterial(k)
                if v7 then
                    return v7
                end
            end
        end

        local flag = string.find(v6, "fish", 1, true) ~= nil

        if not flag then
            for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
                if string.find(text, child.Name, 1, true) then
                    flag = true
                    break
                end
            end
        end

        if flag then
            local v7 = RunHiddenFishing()
            if v7 then
                return v7
            end
        end

        if string.find(v6, "material", 1, true) or string.find(v6, "ingredient", 1, true) then
            for k in pairs(HiddenMaterialMobs) do
                if CountHiddenMaterial(k) > 0 then
                    return
                end
            end

            local v7 = FarmHiddenMaterial("Yeti Fur", 1)
            if v7 then
                return v7
            end
        end
    end

    ResetHiddenMomentFlag = function(arg, arg2, arg3)
        for _, v6 in pairs(getgc()) do
            if type(v6) == "function" and islclosure(v6) and debug.info(v6, "n") == arg2 and string.find(tostring(debug.info(v6, "s")), arg, 1, true) then
                local ok, result = pcall(debug.getupvalues, v6)

                if ok and type(result[arg3]) == "boolean" then
                    pcall(debug.setupvalue, v6, arg3, false)
                end
            end
        end
    end

    TalkHiddenQuestNpc = function(arg, arg2)
        pcall(function()
            local v6 = HiddenModules.NpcList.List[arg].DialogueCallback()

            if type(v6) == "table" and type(v6.Get) == "function" then
                v6:Get()
            end
        end)

        task.wait(0.6)
        local v6 = GetHiddenDialogueKey(arg)

        if v6 then
            pcall(HiddenModules.Guide.interactQuestGiver, v6)
        end

        return RunHiddenDialogue(arg2, 10)
    end

    RunHiddenDialogue = function(arg, arg2)
        local DialogueController = require(ReplicatedStorage.DialogueController)
        local now = tick()
        HiddenEvent.dialogueBusy = tick() + (arg2 or 12) + 2
        local flag = false

        while true do
            task.wait(0.3)
            HiddenEvent.stallGrace = tick() + 20

            if PickHiddenDialogue(arg) then
                flag = true
            end

            local flag2 = flag and not DialogueController.Active

            if not flag2 then
                flag2 = tick() - now > (arg2 or 12)
            end

            if not flag2 then
                continue
            end
            break
        end

        if flag and DialogueController.Active then
            task.wait(1)
            pcall(DialogueController.close)
        end

        return flag
    end

    HiddenSettle = function(arg, arg2)
        if not HiddenGoTo(arg, arg2) then
            HiddenEvent.arrived = nil
            return false
        end
        HiddenHold(CFrame.new(arg))
        HiddenEvent.arrived = HiddenEvent.arrived or tick()

        if not game:GetService("CollectionService"):HasTag(localPlayer, "Teleporting") then
            HiddenEvent.teleportTag = nil
        else
            HiddenEvent.teleportTag = HiddenEvent.teleportTag or tick()
        end

        local arrived = HiddenEvent.arrived
        local flag = tick() - arrived > 1.5

        if flag then
            flag = not HiddenEvent.teleportTag

            if not flag then
                local teleportTag = HiddenEvent.teleportTag
                flag = tick() - teleportTag > 6
            end
        end

        return flag
    end

    ListenHiddenMoment = function(arg, arg2)
        return ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg3, arg4, ...)
            if arg3 == arg then
                arg2(arg4, ...)
            end
        end)
    end

    HitHiddenPart = function(arg)
        if localPlayer:DistanceFromCharacter(arg.Position) > 12 then
            HiddenMove(arg.CFrame * CFrame.new(0, 0, 6))
            return
        end
        HiddenHold(localPlayer.Character.HumanoidRootPart.CFrame)
        EquipHiddenWeapon("Melee")

        if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
            HiddenEvent.lastHit = os.clock()
            HiddenModules.RegisterAttack:FireServer(0.3)
            HiddenModules.RegisterHit:FireServer(arg)
        end
    end

    IsHiddenEnemyMine = function(arg)
        local attribute = arg:GetAttribute("LocalEnemy")
        if attribute and attribute ~= localPlayer.Name then
            return false
        end
        local num = tonumber(arg:GetAttribute("BossEngagedWith"))
        if num and num ~= localPlayer.UserId and not arg:GetAttribute("BossIndicatorAwakened") then
            return false
        end
        return true
    end

    IsHiddenTarget = function(arg)
        local humanoid = arg and arg.Parent and arg:FindFirstChildWhichIsA("Humanoid")
        return humanoid ~= nil and humanoid.Health > 0 and arg:FindFirstChild("HumanoidRootPart") ~= nil and IsHiddenEnemyMine(arg)
    end

    FindHiddenEnemyNear = function(arg, arg2)
        local huge = math.huge
        local v6 = nil

        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if IsHiddenTarget(child) and (child:GetPivot().Position - arg).Magnitude <= arg2 then
                local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

                if v7 < huge then
                    huge = v7
                    v6 = child
                end
            end
        end

        return v6
    end

    FindHiddenEnemy = function(arg, arg2, arg3)
        local huge = math.huge
        local v6 = nil

        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if table.find(arg, child.Name) and IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
                local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

                if v7 < huge then
                    huge = v7
                    v6 = child
                end
            end
        end

        return v6
    end

    HiddenDodge = { untilTime = 0, target = nil, animations = {}, connection = nil, watching = false }
    IsHiddenDodging = function()return HiddenDodge.target~=nil and tick()<HiddenDodge.untilTime;end
    TriggerHiddenDodge = function(c)if HiddenDodge.target then HiddenDodge.untilTime=math.max(HiddenDodge.untilTime,tick()+math.clamp(c,0.3,8));end;end

    IsHiddenBoss = function(arg)
        if arg:GetAttribute("BossIndicatorAwakened") then
            return true
        end
        local v6 = ipairs
        local tbl9 = HiddenQuests or {}

        for _, v7 in v6(tbl9) do
            if v7.BossNames and table.find(v7.BossNames, arg.Name) then
                return true
            end
        end

        return false
    end

    OnHiddenEnemyAnimation = function(track)
        if track.Looped then
            return
        end

        local animationId = track.Animation and track.Animation.AnimationId or ""
        local now = tick()
        local record = HiddenDodge.animations[animationId]

        if not record or now - record.since > 20 then
            record = {count = 0, since = now}
            HiddenDodge.animations[animationId] = record
        end

        record.count += 1
        if record.count > 4 then
            return
        end

        task.wait(0.05)
        if track.IsPlaying and track.Length >= 0.9 then
            TriggerHiddenDodge(track.Length / math.max(track.Speed, 0.1) + 0.3)
        end
    end

    OnHiddenEnemySkill = function(object)
        if not HiddenDodge.target then
            return
        end
        if not object:IsA("BodyGyro") and not object:IsA("BodyPosition")
            and not string.find(object.Name, "KiBlast", 1, true) then
            return
        end

        local model = object.Parent
        while model and model.Parent ~= workspace.Enemies do
            model = model.Parent
        end

        local root = model and model:FindFirstChild("HumanoidRootPart")
        if not root then
            return
        end
        if model ~= HiddenDodge.target and localPlayer:DistanceFromCharacter(root.Position) > 70 then
            return
        end

        local startedAt = tick()
        TriggerHiddenDodge(1)
        while object.Parent and HiddenDodge.target and tick() - startedAt < 8 do
            TriggerHiddenDodge(0.5)
            task.wait(0.2)
        end
    end

    WatchHiddenEnemy = function(target)
        if HiddenDodge.target == target then
            return
        end
        StopHiddenDodge()
        HiddenDodge.target = target
        local humanoid = target:FindFirstChildOfClass("Humanoid")

        if humanoid then
            humanoid = humanoid:FindFirstChildOfClass("Animator") or humanoid
        end

        if humanoid then
            HiddenDodge.connection = humanoid.AnimationPlayed:Connect(OnHiddenEnemyAnimation)
        end

        if not HiddenDodge.watching then
            HiddenDodge.watching = true
            workspace.Enemies.DescendantAdded:Connect(OnHiddenEnemySkill)
        end
    end

    StopHiddenDodge = function()
        if HiddenDodge.connection then
            HiddenDodge.connection:Disconnect()
            HiddenDodge.connection = nil
        end

        table.clear(HiddenDodge.animations)
        HiddenDodge.target = nil
        HiddenDodge.untilTime = 0
    end
GetHiddenFarmCFrame = function(character)
    local root = character.HumanoidRootPart
    local useFruit = Settings["Select Weapon"] == "Blox Fruit"
    local height = HiddenEvent.farmHeight or (useFruit and (getgenv().YPosFruit or 20) or 20)
    local verticalOffset = height

    if IsHiddenDodging() then
        verticalOffset = verticalOffset + (IsHiddenBoss(character) and 40 or 25)
    end

    local horizontalOffset = useFruit and -7 or 7
    return root.CFrame * CFrame.new(horizontalOffset, verticalOffset, 0)
end

    KillHiddenEnemy = function(fighting)
        local now = tick()
        local v6 = IsHiddenBoss(fighting)
        local n = v6 and 180 or 45
        HiddenEvent.fighting = fighting
        WatchHiddenEnemy(fighting)

        while true do
            task.wait()

            if not fighting:FindFirstChild("HumanoidRootPart") then
                break
            else
                SizePart(fighting)

                if not v6 then
                    BringMob(fighting)
                end

                UsedualFlock()
                local humanoidRootPart = fighting:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart then
                    local cFrame = humanoidRootPart.CFrame
                    getgenv().AimPos = cFrame
                end

                HiddenMove(GetHiddenFarmCFrame(fighting))
                getgenv().ClickM1(fighting, true)
                local manualNoLongerAllowsCurrent = HiddenEvent.manualAllowedTasks ~= nil
                    and not HiddenEvent.manualAllowedTasks[HiddenEvent.current]
                if not (not IsHiddenTarget(fighting) or not Settings["Auto Secret Quest"] or manualNoLongerAllowsCurrent or tick() - now > n) then
                    continue
                end
                break
            end
        end

        HiddenEvent.fighting = nil
        StopHiddenDodge()
    end

    GetHiddenDialogueKey = function(arg)
        local v6 = HiddenModules.NpcList.List[arg]
        local tbl9 = {}
        local fn = nil

        fn = function(arg2, arg3)
            if type(arg2) ~= "function" or tbl9[arg2] or arg3 > 3 then
                return nil
            end
            tbl9[arg2] = true
            local ok, result = pcall(debug.getconstants, arg2)
            local v7 = ipairs
            local tbl10 = ok and result or {}

            for _, v8 in v7(tbl10) do
                if type(v8) == "string" and rawget(HiddenModules.Dialogues, v8) ~= nil then
                    return v8
                end
            end

            local ok2, result2 = pcall(debug.getupvalues, arg2)
            local v8 = pairs
            result2 = ok2 and result2 or {}

            for _, v9 in v8(result2) do
                local flag = fn(v9, arg3 + 1) or type(v9) == "table" and fn(rawget(v9, "original"), arg3 + 1)
                if flag then
                    return flag
                end
            end
        end

        return fn(v6 and v6.DialogueCallback, 0)
    end

    FindHiddenNpc = function(arg, arg2)
        for _, v6 in ipairs({ workspace.NPCs, ReplicatedStorage.NPCs }) do
            for _, child in ipairs(v6:GetChildren()) do
                if child:IsA("Model") and (child:GetPivot().Position - arg).Magnitude <= arg2 then
                    return child
                end
            end
        end
    end

    ClaimHiddenReward = function()
        local v6 = HiddenModules.Guide.getRewardTracker()
        local target = v6 and v6.Options and v6.Options.Target
        HiddenEvent.rewardSeen = HiddenEvent.rewardSeen or {}

        if typeof(target) == "Vector3" then
            HiddenEvent.rewardSeen[tostring(target)] = { position = target, time = tick() }
        end

        local rewardLock = HiddenEvent.rewardLock
        local v7 = rewardLock and HiddenEvent.rewardSeen[tostring(rewardLock)]
        local flag = not v7
        local flag2

        if flag then
            flag2 = flag
        else
            local time_ = v7.time
            flag2 = tick() - time_ > 8
        end

        if not flag2 then
            flag2 = tick() < (HiddenEvent.skipped["Reward:" .. tostring(rewardLock)] or 0)
        end

        if flag2 then
            local v8 = nil
            rewardLock = nil

            for k, v9 in pairs(HiddenEvent.rewardSeen) do
                local v10 = localPlayer:DistanceFromCharacter(v9.position)
                local time_ = v9.time
                local flag3 = tick() - time_ <= 8

                if flag3 then
                    flag3 = tick() >= (HiddenEvent.skipped["Reward:" .. k] or 0)
                end

                if flag3 and (not v8 or v10 < v8) then
                    rewardLock = v9.position
                    v8 = v10
                end
            end

            HiddenEvent.rewardLock = rewardLock
        end

        if typeof(rewardLock) ~= "Vector3" then
            return false
        end
        local reward = tostring(rewardLock)
        local v8 = FindHiddenNpc(rewardLock, 15)
        HiddenEvent.current = "Claim Reward"
        SetHiddenStep("Talk to " .. (v8 and v8.Name or "the quest giver") .. " for reward")
        if not v8 then
            HiddenGoTo(rewardLock + Vector3.new(0, 5, 0), 20)
            return true
        end

        if HiddenSettle(rewardLock + Vector3.new(0, 1.5, 4), 10) then
            HiddenEvent.dialogueBusy = tick() + 12

            pcall(function()
                local v9 = HiddenModules.NpcList.List[v8.Name].DialogueCallback()

                if type(v9) == "table" and type(v9.Get) == "function" then
                    v9:Get()
                end
            end)

            task.wait(1)
            local v9 = HiddenModules.Guide.getRewardTracker()
            local v10 = GetHiddenDialogueKey(v8.Name)

            if v10 and v9 and v9.Options and v9.Options.Target == rewardLock then
                HiddenModules.Guide.interactQuestGiver(v10)
            end

            HiddenEvent.checked = 0
            HiddenEvent.rewardSeen[tostring(rewardLock)] = nil
            HiddenEvent.rewardLock = nil
            local flag3 = false

            for i_ = 1, 8 do
                task.wait(0.5)
                local v11 = HiddenModules.Guide.getRewardTracker()
                flag3 = flag3 or v11 and v11.Options and v11.Options.Target == rewardLock
            end

            if flag3 then
                HiddenEvent.skipped["Reward:" .. reward] = tick() + 300
                HiddenNotify("Could not claim the reward from " .. v8.Name .. ", retry later", nil, "warning")
            else
                HiddenNotify("Claimed reward from " .. v8.Name, nil, "reward")
            end
        end

        return true
    end

    EquipHiddenWeapon = function(arg, allowAutoBuy)
        local character = localPlayer.Character
        local v6 = NameWeapon(arg, true)

        if arg == "Blox Fruit" then

            if not v6 then
                if os.clock() - (HiddenEvent.fruitEquipAttempt or 0) >= 0.75 then
                    HiddenEvent.fruitEquipAttempt = os.clock()
                    local resolvedTool = nil
                    pcall(function()
                        local methods = FunctionsHandler and FunctionsHandler.LocalPlayerController and FunctionsHandler.LocalPlayerController.Methods
                        if methods and methods.EquipTool then
                            resolvedTool = methods.EquipTool:Call("Blox Fruit")
                        end
                    end)
                    if typeof(resolvedTool) == "Instance" and resolvedTool:IsA("Tool") then
                        v6 = resolvedTool
                    end
                end
                if not v6 then
                    task.wait(0.12)
                    v6 = NameWeapon(arg, true)
                end
            end
            local deadline = os.clock() + 0.45
            while not v6 and os.clock() < deadline do
                task.wait(0.08)
                v6 = NameWeapon(arg, true)
            end
        else
            local flag = not v6 and os.clock() - (HiddenEvent.loadedWeapon or 0) > 5
            if flag then
                HiddenEvent.loadedWeapon = os.clock()
                for _, v7 in ipairs(GetInventoryItems()) do
                    if v7.Type == arg then
                        CommF:InvokeServer("LoadItem", v7.Name)
                        task.wait(0.5)
                        v6 = NameWeapon(arg, true)
                        break
                    end
                end
            end
        end

        local flag2 = not v6 and arg == "Gun" and allowAutoBuy ~= false

        if flag2 then
            flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
        end

        if flag2 then
            HiddenEvent.boughtGun = os.clock()
            QuestNotify("Hidden Event", "No gun in backpack or inventory, buying a Slingshot for the quest", "info", { Key = "hiddenbuygun" })

            pcall(function()
                CommF:InvokeServer("BuyItem", "Slingshot")
            end)

            task.wait(1)

            for _, v7 in ipairs(GetInventoryItems()) do
                if v7.Type == "Gun" then
                    CommF:InvokeServer("LoadItem", v7.Name)
                    task.wait(0.5)
                    break
                end
            end

            v6 = NameWeapon(arg, true)
        end

        if v6 and v6.Parent ~= character then
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if humanoid then pcall(function() humanoid:EquipTool(v6) end) end
        end

        return v6
    end

    GetHiddenState = function(arg, arg2)
        HiddenEvent.states = HiddenEvent.states or {}
        local tbl9 = HiddenEvent.states[arg]

        if not tbl9 then
            tbl9 = {}
            HiddenEvent.states[arg] = tbl9

            ListenHiddenMoment(arg, function(arg3, ...)
                local v6 = tbl9
                local v7 = table.pack(...)
                local v8 = arg2
                v7.n = 3 + v7.n - 1
                table.move(v7, 1, v7.n, 3, v7)
                v7[1] = v6
                v7[2] = arg3
                v8(table.unpack(v7, 1, v7.n))
            end)
        end

        return tbl9
    end

    FindTaggedPartNear = function(arg, arg2)
        for _, v6 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
            if (v6.Position - arg).Magnitude <= arg2 then
                return v6
            end
        end
    end

    GetPrisonLocation = function(arg)
        local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
        bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(arg, true)
        return bonusMomentLocations and bonusMomentLocations:GetPivot().Position
    end

    FindHiddenEnemyMatch = function(arg, arg2, arg3)
        local huge = math.huge
        local v6 = nil

        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
                for _, v7 in ipairs(arg) do
                    if string.find(child.Name, v7, 1, true) then
                        local v8 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

                        if v8 < huge then
                            huge = v8
                            v6 = child
                        end

                        break
                    end
                end
            end
        end

        return v6
    end

    FindHiddenPromptNear = function(arg, arg2, arg3)
        local v6, v7, v8 = ipairs(arg)
        local v9 = nil
        local v10 = nil

        for _, v11 in v6, v7, v8 do
            for _, descendant in ipairs(HiddenGetDescendantsCached(v11)) do
                if descendant:IsA("ProximityPrompt") and descendant.Enabled then
                    local parent = descendant.Parent
                    local worldPosition = parent:IsA("Attachment") and parent.WorldPosition or parent:IsA("BasePart") and parent.Position or parent:IsA("Model") and parent:GetPivot().Position
                    local magnitude = worldPosition and (worldPosition - arg2).Magnitude

                    if magnitude and magnitude <= arg3 and (not v9 or magnitude < v9) then
                        v9 = magnitude
                        v10 = descendant
                    end
                end
            end
        end

        return v10
    end

    HoldHiddenPrompt = function(arg)
        if not pcall(function()
            arg:InputHoldBegin()
            task.wait(arg.HoldDuration + 0.35)
            arg:InputHoldEnd()
        end) and fireproximityprompt then
            pcall(fireproximityprompt, arg, arg.HoldDuration + 0.35)
        end
    end

    FindTaggedPartIn = function(arg)
        if not arg then
            return nil
        end
        local v6 = nil
        local v7 = nil

        for _, v8 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
            if v8:IsDescendantOf(arg) then
                local v9 = localPlayer:DistanceFromCharacter(v8.Position)

                if not v6 or v9 < v6 then
                    v6 = v9
                    v7 = v8
                end
            end
        end

        return v7
    end

    GetNpcPosition = function(arg)
        local v6 = workspace.NPCs:FindFirstChild(arg) or ReplicatedStorage.NPCs:FindFirstChild(arg)
        if v6 then
            return v6:GetPivot().Position
        end
        local v7 = require(ReplicatedStorage.NPCManager).getNPCsByName(arg)[1]
        local instance = v7 and v7._modelState and v7._modelState._instance
        return instance and instance:GetPivot().Position
    end

    HoistHiddenFlag = function(arg, arg2)
        local humanoidRootPart = localPlayer.Character.HumanoidRootPart
        local tbl9 = {}
        local flag = false

        local v6 = ListenHiddenMoment("Fortress Flagpole", function(arg3, arg4, arg5, arg6)
            if arg3 == "Shell" and typeof(arg4) == "Vector3" then
                table.insert(tbl9, { position = arg4, time = tick() + (arg5 or 1.4), radius = arg6 or 9 })
            elseif arg3 == "Completed" then
                flag = true
            end
        end)

        arg:FireServer("Hoist")
        local now = tick()
        local v7 = arg2

        while Settings["Auto Secret Quest"] and not flag and tick() - now < 100 and humanoidRootPart.Parent do
            task.wait(0.05)
            local flag2 = false

            for _, v8 in ipairs(tbl9) do
                local vector = Vector3.new(v7.X - v8.position.X, 0, v7.Z - v8.position.Z)

                if not flag2 then
                    local n = v8.time + 0.5
                    flag2 = tick() < n and vector.Magnitude < v8.radius + 4
                end
            end

            if flag2 then
                local v8 = nil

                for i_ = 0, 330, 30 do
                    for _, v9 in ipairs({ 2, 7, 12, 15 }) do
                        local n = arg2 + Vector3.new(math.cos(math.rad(i_)) * v9, 0, math.sin(math.rad(i_)) * v9)
                        local v10, v11, v12 = ipairs(tbl9)
                        local huge = math.huge

                        for _, v13 in v10, v11, v12 do
                            local n3 = v13.time + 0.5

                            if tick() < n3 then
                                local radius = v13.radius
                                huge = math.min(huge, Vector3.new(n.X - v13.position.X, 0, n.Z - v13.position.Z).Magnitude - radius)
                            end
                        end

                        if not v8 or huge > v8 then
                            v8 = huge
                            v7 = n
                        end
                    end
                end
            end

            if (humanoidRootPart.Position - v7).Magnitude > 1.5 then
                humanoidRootPart.CFrame = CFrame.new(v7)
            end

            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero

            for i_ = #tbl9, 1, -1 do
                if tbl9[i_].time + 1.5 < tick() then
                    table.remove(tbl9, i_)
                end
            end
        end

        v6:Disconnect()
        HiddenEvent.checked = 0
    end

    TalkHiddenNpc = function(arg, arg2)
        local DialogueController = require(ReplicatedStorage.DialogueController)
        HiddenEvent.talking = tick() + 25

        local function fn()
            local v6 = DialogueController.getActiveDialogue()
            return v6 and v6._pageStack[#v6._pageStack]
        end

        pcall(DialogueController.close)
        task.wait(0.3)
        task.spawn(pcall, DialogueController.start, HiddenModules.NpcList.List[arg].DialogueCallback())
        local now = tick()
        local n = 0

        while true do
            if tick() - now < 20 and n < #arg2 then
                task.wait(0.4)
                local v6 = fn()

                if v6 then
                    local options2 = v6._options or {}

                    if #options2 == 0 then
                        pcall(DialogueController.advance)
                        continue
                    else
                        local v7 = nil

                        for _, v8 in ipairs(options2) do
                            if table.concat(v8._text or {}, " ") == arg2[n + 1] then
                                v7 = v8
                            end
                        end

                        if v7 then
                            n += 1
                            DialogueController.select(v7)
                            task.wait(1)
                            continue
                        end
                    end
                else
                    continue
                end
            end

            break
        end

        task.wait(1)
        pcall(DialogueController.close)
        return n == #arg2
    end

    RunHiddenTempleIntel = function(arg)
        local v6 = GetHiddenState("Temple Intel", function(arg2, arg3, arg4, arg5)
            if arg3 == "Reveal" then
                arg2.revealed = tick()
                arg2.solved = arg5 == true
            elseif arg3 == "Storm" then
                arg2.storm = arg4 == true
            elseif arg3 == "Clear" or arg3 == "Dropped" then
                arg2.storm = false
                arg2.solved = false
                arg2.carrying = false
            end
        end)

        if not rawget(arg, "HiddenGuard") then
            local fireServer = arg.FireServer
            arg.HiddenGuard = true

            arg.FireServer = function(arg2, arg3, ...)
                if arg3 == "Struck" then
                    return
                end
                local v7 = table.pack(...)
                local v8 = fireServer
                v7.n = 3 + v7.n - 1
                table.move(v7, 1, v7.n, 3, v7)
                v7[1] = arg2
                v7[2] = arg3
                return v8(table.unpack(v7, 1, v7.n))
            end
        end

        if v6.carrying or v6.storm then
            local v7 = GetNpcPosition("Sky Quest Giver 2")

            if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
                TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "Hand over the Intel" })
                HiddenEvent.checked = 0
                v6.carrying = false
            end

            return "Bring the Intel back to Sky Quest Giver 2"
        end

        local flag = not v6.revealed

        if not flag then
            local revealed = v6.revealed
            flag = tick() - revealed > 6
        end

        if flag then
            if HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
                local arrived = HiddenEvent.arrived

                if tick() - arrived > 9 then
                    HiddenEvent.arrived = nil
                    local v7 = GetNpcPosition("Sky Quest Giver 2")
                    local now = tick()

                    while Settings["Auto Secret Quest"] and tick() - now < 60 do
                        task.wait(0.3)
                        if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
                            TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "I'll get it" })
                            return "Accept The old temple quest"
                        end
                    end

                    return "Accept The old temple quest"
                end
            end

            return "Enter the old temple"
        end

        if not HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
            HiddenEvent.stallGrace = tick() + 5
            return "Go back into the old temple"
        end

        if not v6.solved then
            arg:FireServer("Solved")
            task.wait(2)
            return "Turn the coils"
        end

        if arg:InvokeServer("TakeIntel") == true then
            v6.carrying = true
            HiddenNotify("Took the Intel, running back", nil, "found")
        end

        return "Take the Intel"
    end

    RunHiddenLookout = function(arg)
        local response = arg:InvokeServer("StartAttempt")
        if type(response) ~= "table" or type(response.Token) ~= "string" or type(response.Manifest) ~= "table" then
            return "Captain is not ready for lookout duty", true
        end
        local response2

        while Settings["Auto Secret Quest"] do
            local str2 = "/4: watching " .. #response.Manifest .. " ships"
            SetHiddenStep("Lookout round " .. tostring(response.Round) .. str2)
            local now = tick()

            while true do
                response2 = arg:InvokeServer("ObservationFinished", response.Token)
                local v6 = nil

                if type(response2) ~= "table" then
                    response2 = v6
                    break
                else
                    if response2.Ready == false then
                        task.wait(math.clamp(tonumber(response2.RetryAfter) or 1, 0.2, 5))
                        response2 = nil
                        if not (tick() - now > 120) then
                            continue
                        end
                    end

                    break
                end
            end

            if not response2 then
                arg:InvokeServer("AbortAttempt", response.Token)
                return "Lookout observation failed, retrying", true
            end
            local n = 0

            for _, v6 in ipairs(response.Manifest) do
                if v6.Boat == response2.TargetBoat and v6.FlagColor == response2.TargetFlagColor then
                    n += 1
                end
            end

            local response3 = arg:InvokeServer("SubmitAnswer", response.Token, n)
            if type(response3) ~= "table" then
                return "Lookout answer was rejected", true
            end

            if response3.Correct ~= true then
                if type(response3.FinaleToken) == "string" then
                    arg:InvokeServer("FinishFinale", response3.FinaleToken)
                end

                HiddenNotify("Lookout miscounted (" .. n .. " " .. tostring(response2.TargetFlagColor) .. " " .. tostring(response2.TargetBoat) .. "), retrying", nil, "warning")
                return "Lookout miscount, retrying"
            end

            if type(response3.NextRound) == "table" and type(response3.NextRound.Token) == "string" then
                response = response3.NextRound
                task.wait(1.25)
                continue
            end

            if type(response3.FinaleToken) == "string" then
                arg:InvokeServer("FinishFinale", response3.FinaleToken)
            end

            HiddenModules.Guide.interactQuestGiver("TravelDressrosa")
            HiddenEvent.checked = 0
            HiddenNotify("Lookout duty complete", nil, "success")
            return "Lookout duty complete"
        end

        return "Lookout stopped"
    end

    BuildHiddenSnowman = function(arg)
        if not HiddenSettle(Vector3.new(1300, 60, -1450), 40) then
            return "Go to the Frozen Village square"
        end
        local tbl9 = {}
        local flag = false

        local Snowman = ListenHiddenMoment("Snowman", function(arg2, arg3)
            if arg2 == "Setup" and type(arg3) == "table" then
                for k, v6 in pairs(arg3) do
                    tbl9[k] = v6
                end
            elseif arg2 == "Alive" then
                flag = true
            end
        end)

        arg:FireServer("Init")
        task.wait(3)
        if not next(tbl9) then
            Snowman:Disconnect()
            return "Waiting for snow piles on Frozen Village", true
        end
        local humanoidRootPart = localPlayer.Character.HumanoidRootPart
        local snowmanBallRemote = ReplicatedStorage.Remotes.SnowmanBallRemote
        local snowmanStackRemote = ReplicatedStorage.Remotes.SnowmanStackRemote
        local tbl10 = {}
        local tbl11 = {}
        HiddenEvent.snowSequence = (HiddenEvent.snowSequence or 0) + 1000

        local function fn()
            local v6 = HiddenEvent
            v6.snowSequence = v6.snowSequence + 1
            local tbl12 = {}

            for _, v7 in ipairs(tbl10) do
                table.insert(tbl12, { i = v7.i, c = v7.c, d = v7.d })
            end

            snowmanBallRemote:FireServer(HiddenEvent.snowSequence, tbl12)
        end

        local function fn2(arg2)
            local now = tick()
            HiddenEvent.arrived = nil

            while Settings["Auto Secret Quest"] and tick() - now < 60 do
                task.wait(0.1)
                fn()
                if HiddenSettle(arg2, 8) then
                    return true
                end
            end
        end

        local n = 0
        local cframe = nil

        for k, v6 in pairs(tbl9) do
            if not (not Settings["Auto Secret Quest"] or not fn2(v6.Position + Vector3.new(0, 3, 0))) then
                SetHiddenStep("Roll snowball " .. n + 1 .. "/3")
                arg:FireServer("GrabSnowball", k)
                n += 1
                local tbl12 = { i = n, c = humanoidRootPart.CFrame, d = 5 }
                table.insert(tbl10, tbl12)
                local n3 = humanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
                local vector = n3.Magnitude < 0.1 and Vector3.new(0, 0, -1) or n3.Unit

                for i_ = 3.5, 315, 3.5 do
                    task.wait(0.066666666666666666)
                    tbl12.d = math.clamp(i_ / 300, 0, 1) * 10 + 5
                    tbl12.c = CFrame.new(humanoidRootPart.Position + vector * (tbl12.d / 2 + 2.5))
                    fn()
                end

                if not cframe then
                    cframe = CFrame.new(tbl12.c.Position - Vector3.new(0, tbl12.d / 2, 0))
                else
                    SetHiddenStep("Stack snowball " .. n .. "/3")
                    fn2(cframe.Position + Vector3.new(0, 3, 12))
                    tbl12.c = CFrame.new(cframe.Position + Vector3.new(0, 7.5, 0))
                    fn()
                    task.wait(0.2)
                    table.insert(tbl11, 15)

                    if #tbl11 == 1 then
                        table.insert(tbl11, 15)
                    end

                    tbl10 = {}
                    fn()
                    snowmanStackRemote:FireServer(tbl11, cframe)
                end

                task.wait(1)
                continue
            end

            break
        end

        local now = tick()

        while true do
            task.wait(0.5)
            if not (flag or tick() - now > 8) then
                continue
            end
            break
        end

        Snowman:Disconnect()

        if flag then
            task.wait(2)
            arg:FireServer("Finished")
            HiddenEvent.checked = 0
            HiddenNotify("Snowman is alive again", nil, "found")
            return "Snowman built"
        end

        tbl10 = {}
        fn()
        return "Snowman failed, retrying", true
    end

    FaceHiddenTarget = function(arg)
        local humanoidRootPart = localPlayer.Character.HumanoidRootPart
        humanoidRootPart.CFrame = CFrame.lookAt(humanoidRootPart.Position, Vector3.new(arg.X, humanoidRootPart.Position.Y, arg.Z))
        workspace.CurrentCamera.CFrame = CFrame.lookAt(humanoidRootPart.Position + Vector3.new(0, 2, 0), arg)
    end

    GetHiddenFruitM1 = function()
        local v6 = NameWeapon("Blox Fruit")
        local character = localPlayer.Character

        if v6 then
            v6 = character and character:FindFirstChild(v6) or localPlayer.Backpack:FindFirstChild(v6)
        end

        return v6
    end

    NotifyHiddenFruitM1 = function(arg)
        if os.clock() - (HiddenEvent.fruitNotified or -300) < 300 then
            return
        end
        HiddenEvent.fruitNotified = os.clock()
        local value = localPlayer.Data.DevilFruit.Value
        QuestNotify("Hidden Event", (value == "" and "You have no Blox Fruit" or value .. " has no M1 attack") .. ", please eat a Blox Fruit that has M1 (left click) for " .. arg, "warning", { Duration = 10 })
    end

    FindHiddenFruitTool = function()
        for _, v6 in ipairs({ localPlayer.Backpack, localPlayer.Character }) do
            for _, child in ipairs(v6:GetChildren()) do
                if child:IsA("Tool") and child:FindFirstChild("EatRemote") then
                    return child
                end
            end
        end
    end

    EnsureHiddenFruit = function(arg)
        if GetHiddenFruitM1() then
            return true
        end

        if localPlayer.Data.DevilFruit.Value ~= "" then
            return false, "your eaten fruit has no M1 attack"
        end
        local v6 = FindHiddenFruitTool()

        if not v6 then
            local v7 = TakeFruitInventory()
            if not v7 then
                return false, "no Blox Fruit in backpack or inventory, skipping this quest"
            end
            QuestNotify("Hidden Event", "Loading " .. v7 .. " from inventory to eat for " .. tostring(arg), "info", { Key = "hiddenloadfruit" })
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", v7)
            local now = tick()

            while true do
                task.wait(0.3)
                v6 = FindHiddenFruitTool()
                if not (v6 or tick() - now > 4) then
                    continue
                end
                break
            end

            if not v6 then
                return false, "could not load a Blox Fruit from inventory, skipping this quest"
            end
        end

        pcall(function()
            localPlayer.Character.Humanoid:EquipTool(v6)
        end)

        task.wait(0.4)
        local eatRemote = v6:FindFirstChild("EatRemote")

        if eatRemote then
            pcall(function()
                eatRemote:InvokeServer("Eat")
            end)
        end

        local now = tick()

        while true do
            task.wait(0.3)
            if not (localPlayer.Data.DevilFruit.Value ~= "" or tick() - now > 4) then
                continue
            end
            break
        end

        if localPlayer.Data.DevilFruit.Value == "" then
            return false, "could not eat the Blox Fruit, skipping this quest"
        end
        QuestNotify("Hidden Event", "Ate " .. tostring(localPlayer.Data.DevilFruit.Value) .. " for " .. tostring(arg), "success", { Key = "hiddenatefruit" })
        task.wait(1.5)
        if not GetHiddenFruitM1() then
            return false, "the eaten fruit has no M1 attack"
        end
        return true
    end

    UseHiddenSkillAt = function(arg, fastMode)
        local fruitTool = EquipHiddenWeapon("Blox Fruit", false)
        if not fruitTool then
            return false, "no_active_blox_fruit_tool_found"
        end
        local fruitName = ""
        pcall(function() fruitName = tostring(localPlayer.Data.DevilFruit.Value) end)
        if fruitName == "" then
            return false, "no_eaten_blox_fruit"
        end
        local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
        local mainGui = playerGui and playerGui:FindFirstChild("Main")
        local skillsRoot = mainGui and mainGui:FindFirstChild("Skills")
        local skills = skillsRoot and skillsRoot:FindFirstChild(fruitName)
        if skillsRoot and not skills then

            local function normalizeFruit(value)
                return string.lower((tostring(value or ""):gsub("[%s%-]+", "")))
            end
            local activeKey = normalizeFruit(fruitName)
            for _, candidate in ipairs(skillsRoot:GetChildren()) do
                local key = normalizeFruit(candidate.Name)
                if key == activeKey or key:sub(1, #activeKey) == activeKey or activeKey:sub(1, #key) == key then
                    skills = candidate
                    break
                end
            end
        end
        local v6 = nil
        local hasSkillControls = false

        for _, v7 in ipairs({ "Z", "X", "C", "V" }) do
            local v8 = skills and skills:FindFirstChild(v7)
            if v8 then
                hasSkillControls = true
                local title = v8:FindFirstChild("Title")
                local cooldown = v8:FindFirstChild("Cooldown")
                if (not title or not title:IsA("TextLabel") or title.TextColor3.R > 0.9) and (not cooldown or cooldown.Size.X.Scale <= 0) then
                    v6 = v7
                    break
                end
            end
        end

        if not v6 and not hasSkillControls then
            HiddenEvent.skillIndex = (HiddenEvent.skillIndex or 0) % 4 + 1
            v6 = ({ "Z", "X", "C", "V" })[HiddenEvent.skillIndex]
        end

        if not v6 then
            task.wait(fastMode and 0.12 or 0.5)
            return true, "skills_on_cooldown"
        end
        FaceHiddenTarget(arg.Position)

        pcall(function()
            VirtualInputManager:SendKeyEvent(true, v6, false, game)
        end)

        task.wait(0.1)

        pcall(function()
            VirtualInputManager:SendKeyEvent(false, v6, false, game)
        end)

        task.wait(fastMode and 0.12 or 1.5)
        return true, "skill_cast"
    end

    UseHiddenFruitM1At = function(targetRoot, fastMode)
        if not targetRoot or not targetRoot.Parent then
            return false, "target_root_missing"
        end
        local targetModel = targetRoot.Parent
        local raidState = _G.TiroState
        if not (Config and Config.Weapon == "Blox Fruit" and Config.Raid and Config.Raid.Enabled == true
            and raidState and raidState.RaidPhase == "active" and raidState.RaidHasStarted == true
            and tonumber(raidState.RaidIslandIndex) == 5 and raidState.RaidCurrentTarget == targetModel) then
            return false, "fruit_m1_outside_active_island5_raid"
        end

        local fruitTool = EquipHiddenWeapon("Blox Fruit", false)
        if not fruitTool then
            return false, "no_active_blox_fruit_tool_found"
        end
        local character = localPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid or not character then
            return false, "character_not_ready"
        end
        if fruitTool.Parent ~= character then
            pcall(function() humanoid:EquipTool(fruitTool) end)
            task.wait(0.08)
        end
        if fruitTool.Parent ~= character then
            return false, "active_fruit_tool_not_equipped"
        end

        local remote = fruitTool:FindFirstChild("LeftClickRemote")
        if not remote then
            return false, "fruit_left_click_remote_missing"
        end
        if not remote:IsA("RemoteEvent") then
            return false, "fruit_left_click_remote_not_event"
        end
        local characterRoot = character:FindFirstChild("HumanoidRootPart")
        if not characterRoot then
            return false, "character_root_missing"
        end
        if not targetRoot.Parent then
            return false, "target_disappeared_before_m1"
        end
        local delta = targetRoot.Position - characterRoot.Position
        if delta.Magnitude <= 0.001 then
            return false, "target_direction_zero"
        end
        pcall(function() FaceHiddenTarget(targetRoot.Position) end)

        local ok, err = pcall(function() remote:FireServer(delta.Unit, 1) end)
        if not ok then
            return false, "fruit_left_click_remote_error:" .. tostring(err)
        end
        return true, "fruit_left_click_remote_sent"
    end

    ShootHiddenGunAt = function(arg, allowAutoBuy, fastMode)
        local Gun = EquipHiddenWeapon("Gun", allowAutoBuy)
        if not Gun then
            return false, "no_owned_gun_found"
        end
        FaceHiddenTarget(arg.Position)
        task.wait(fastMode and 0.015 or 0.1)
        local camera = workspace.CurrentCamera
        if not camera then
            return false, "camera_unavailable"
        end
        local point = camera:WorldToViewportPoint(arg.Position)
        local shootGun
        pcall(function() shootGun = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9] end)

        local shotSent = false
        if type(shootGun) == "function" and debug.info(shootGun, "n") == "shootGun" and Gun.Parent == localPlayer.Character then
            local guiInset = game:GetService("GuiService"):GetGuiInset()
            local ok = pcall(shootGun, Gun, {
                UserInputType = Enum.UserInputType.Touch,
                Position = Vector3.new(point.X - guiInset.X, point.Y - guiInset.Y, 0),
            })
            shotSent = ok
        end
        if not shotSent then
            local ok = pcall(function() Gun:Activate() end)
            if not ok then
                return false, "gun_activation_failed"
            end
        end

        task.wait(fastMode and 0.12 or 1.2)
        return true, shotSent and "gun_shot_touch" or "gun_activated_without_mouse"
    end

    SecretQuestCombatWeaponAttack = function(targetRoot, fastMode, weaponChoice)
        if not targetRoot or not targetRoot.Parent then
            return false, "target_root_missing"
        end
        local selected = weaponChoice or (Config and Config.Weapon) or Settings["Select Weapon"] or "Melee"
        if selected == "Use Sword" then
            selected = "Sword"
        end
        local sharedEnv = type(getgenv) == "function" and getgenv() or nil
        local equipFn = (sharedEnv and sharedEnv.SecretQuestEquipSelectedCombatWeapon) or SecretQuestEquipSelectedCombatWeapon
        local equipped, equipDetail
        if type(equipFn) == "function" then
            equipped, equipDetail = equipFn(selected)
        end
        if not equipped then
            return false, equipDetail or "weapon_not_equipped"
        end

        if selected == "Blox Fruit" then

            local raidState = _G.TiroState
            local raidEnabled = Config and Config.Raid and Config.Raid.Enabled == true
            local activeRaid = raidEnabled and raidState and raidState.RaidPhase == "active" and raidState.RaidHasStarted == true
            if activeRaid and tonumber(raidState.RaidIslandIndex) == 5 then
                if raidState.RaidCurrentTarget ~= targetRoot.Parent then
                    return false, "fruit_m1_restricted_to_selected_island5_target"
                end
                return UseHiddenFruitM1At(targetRoot, fastMode)
            end
            if raidEnabled and not activeRaid then
                return false, "raid_not_active_for_fruit_m1"
            end
            return true, "fruit_m1_delegated_to_global_v1_02_worker"
        elseif selected == "Gun" then
            return ShootHiddenGunAt(targetRoot, false, fastMode)
        end

        local queueFn = (sharedEnv and sharedEnv.SecretQuestQueueBasicAttack) or SecretQuestQueueBasicAttack
        if type(queueFn) == "function" then
            return queueFn(targetRoot.Parent)
        end
        return false, "basic_attack_controller_unavailable"
    end

    pcall(function()
        local sharedEnv = type(getgenv) == "function" and getgenv() or nil
        if sharedEnv then
            sharedEnv.SecretQuestEquipSelectedCombatWeapon = SecretQuestEquipSelectedCombatWeapon
            sharedEnv.SecretQuestQueueBasicAttack = SecretQuestQueueBasicAttack
            sharedEnv.EquipHiddenWeapon = EquipHiddenWeapon
            sharedEnv.NameWeapon = NameWeapon
            sharedEnv.SecretQuestCombatWeaponAttack = SecretQuestCombatWeaponAttack
        end
    end)

    GetHiddenRaidHint = function()
        local flag = not HiddenEvent.hint

        if not flag then
            local time_ = HiddenEvent.hint.time
            flag = tick() - time_ > 20
        end

        if flag then
            local ok, result = pcall(function()
                return ReplicatedStorage.Modules.Net["RF/RequestNextRaidHint"]:InvokeServer()
            end)

            HiddenEvent.hint = { time = tick(), data = ok and type(result) == "table" and result or {} }

            if HiddenEvent.hint.data.Island and tonumber(HiddenEvent.hint.data.Seconds) then
                HiddenEvent.expectedBoss = {
                    key = os.date("!%Y%m%d%H", os.time() + tonumber(HiddenEvent.hint.data.Seconds) + 5),
                    hint = HiddenEvent.hint.data,
                }
            end
        end

        local expectedBoss = HiddenEvent.expectedBoss
        if not HiddenEvent.hint.data.Island and expectedBoss and expectedBoss.key == os.date("!%Y%m%d%H") and os.date("!*t").min < 8 then
            return { Island = expectedBoss.hint.Island, Boss = expectedBoss.hint.Boss, State = "Triggered", Seconds = 0 }
        end
        return HiddenEvent.hint.data
    end

    FindHiddenBoss = function(arg, arg2)
        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            local position = child:GetPivot().Position

            if IsHiddenTarget(child) and ((position - arg2).Magnitude < 1500 or localPlayer:DistanceFromCharacter(position) < 1500) then
                for _, v6 in ipairs(arg) do
                    if string.find(child.Name, v6, 1, true) then
                        return child
                    end
                end
            end
        end
    end

    GetChargedClouds = function()
        return GetHiddenState("Electric Fighting Teacher", function(arg, arg2, arg3, arg4)
            if arg2 == "Charge" and typeof(arg3) == "Instance" then
                arg[arg3] = arg[arg3] or {}

                if typeof(arg4) == "Instance" and not table.find(arg[arg3], arg4) then
                    table.insert(arg[arg3], arg4)
                end
            elseif arg2 == "Split" and typeof(arg3) == "Instance" and type(arg4) == "table" then
                arg[arg3] = arg[arg3] or {}

                for _, v6 in ipairs(arg4) do
                    table.insert(arg[arg3], v6)
                end
            elseif arg2 == "Break" and typeof(arg3) == "Instance" then
                arg[arg3] = nil
            end
        end)
    end

    HitChargedCloud = function()
        for k, v6 in pairs(GetChargedClouds()) do
            local M1HitRegistry = nil

            for _, v7 in ipairs(v6) do
                if v7.Parent and v7:HasTag("M1HitRegistry") then
                    M1HitRegistry = v7
                    break
                else
                    M1HitRegistry = nil
                end
            end

            M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k
            if M1HitRegistry then
                HitHiddenPart(M1HitRegistry)
                return true
            end
            GetChargedClouds()[k] = nil
        end
    end

    local function SecretQuestSendMobileTouchTap(x, y, holdDuration)
        local input = game:GetService("VirtualInputManager")
        if not input or type(input.SendTouchEvent) ~= "function" then
            return false, "touch_input_unavailable"
        end
        local touchId = 0
        local pressOK = pcall(function()
            input:SendTouchEvent(touchId, Enum.UserInputState.Begin.Value, x, y)
        end)
        if not pressOK then
            return false, "touch_press_failed"
        end
        task.wait(math.max(0.01, tonumber(holdDuration) or 0.04))
        local releaseOK = pcall(function()
            input:SendTouchEvent(touchId, Enum.UserInputState.End.Value, x, y)
        end)
        if not releaseOK then
            return false, "touch_release_failed"
        end
        return true, "touch_tap_sent"
    end

    PlayHiddenBellTune = function(arg, arg2)
        for i_, note in ipairs(arg.notes) do
            local str2 = tostring(note)
            local n = arg.start + (i_ - 1) * arg.beat
            local v6 = workspace
            local n3 = n + arg.good

            if v6:GetServerTimeNow() <= n3 then
                if str2 == "Fruit" and not GetHiddenFruitM1() then
                    pcall(EnsureHiddenFruit, "Echoes Through the Clouds")
                end

                local v7 = EquipHiddenWeapon(str2 == "Fruit" and "Blox Fruit" or str2)

                while true do
                    task.wait()

                    if v7 and v7.Parent ~= localPlayer.Character then
                        pcall(localPlayer.Character.Humanoid.EquipTool, localPlayer.Character.Humanoid, v7)
                    end

                    if not (workspace:GetServerTimeNow() >= n - 0.08 or not Settings["Auto Secret Quest"]) then
                        continue
                    end
                    break
                end

                FaceHiddenTarget(arg2.Position)

                if str2 == "Gun" and v7 then
                    local v8 = workspace.CurrentCamera:WorldToViewportPoint(arg2.Position)
                    local v9 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]

                    if type(v9) == "function" and v7.Parent == localPlayer.Character then
                        local guiInset = game:GetService("GuiService"):GetGuiInset()

                        pcall(v9, v7, {
                            UserInputType = Enum.UserInputType.Touch,
                            Position = Vector3.new(v8.X - guiInset.X, v8.Y - guiInset.Y, 0),
                        })
                    else
                        local touchSent = SecretQuestSendMobileTouchTap(v8.X, v8.Y, 0.035)
                        if not touchSent then pcall(function() v7:Activate() end) end
                    end
                elseif str2 == "Fruit" and v7 then
                    pcall(function()
                        VirtualInputManager:SendKeyEvent(true, "Z", false, game)
                    end)

                    pcall(function()
                        VirtualInputManager:SendKeyEvent(false, "Z", false, game)
                    end)
                elseif str2 == "Fruit" then
                    NotifyHiddenFruitM1("Echoes Through the Clouds")
                end

                if str2 ~= "Gun" then
                    HiddenModules.RegisterAttack:FireServer(0.3)
                    HiddenModules.RegisterHit:FireServer(arg2)
                end
            end
        end

        HiddenEvent.bellQuiet = tick() + 6
        task.wait(1)
    end

    FindHiddenRaidShip = function(arg)
        local v6 = nil
        local v7

        local function fn(arg2)
            for _, child in ipairs(arg2:GetChildren()) do
                if child:IsA("Model") and child ~= workspace.Map then
                    local v8 = string.lower(child.Name)

                    if string.find(v8, "ship", 1, true) or string.find(v8, "brigade", 1, true) or string.find(v8, "galleon", 1, true) or string.find(v8, "boat", 1, true) then
                        local ok, result = pcall(function()
                            return child:GetPivot().Position
                        end)

                        if ok then
                            local magnitude = (result - arg).Magnitude

                            if magnitude < 2500 and (not v7 or magnitude < v7) then
                                v6 = child
                                v7 = magnitude
                            end
                        end
                    end
                end
            end
        end

        fn(workspace)
        fn(workspace.Map)
        fn(workspace.Enemies)
        return v6
    end

    ListHiddenRaidShips = function(arg)
        local tbl9 = {}

        local function fn(arg2)
            for _, child in ipairs(arg2:GetChildren()) do
                if child:IsA("Model") and child ~= workspace.Map then
                    local v6 = string.lower(child.Name)

                    if string.find(v6, "brigade", 1, true) or string.find(v6, "ship", 1, true) or string.find(v6, "galleon", 1, true) then
                        local ok, result = pcall(function()
                            return child:GetPivot().Position
                        end)

                        if ok and (result - arg).Magnitude < 3000 then
                            table.insert(tbl9, { model = child, pos = result, dist = (result - arg).Magnitude })
                        end
                    end
                end
            end
        end

        fn(workspace.Enemies)
        fn(workspace)
        fn(workspace.Map)

        table.sort(tbl9, function(arg2, arg3)
            return arg2.dist < arg3.dist
        end)

        return tbl9
    end

    ListenHiddenRaidChat = function()
        if HiddenEvent.raidChat then
            return
        end
        local tbl9 = {}

        for _, descendant in ipairs(ReplicatedStorage:GetDescendants()) do
            if (descendant:IsA("RemoteEvent") or descendant:IsA("UnreliableRemoteEvent")) and string.find(descendant.Name, "Chat", 1, true) then
                table.insert(tbl9, descendant)
            end
        end

        if #tbl9 == 0 then
            return
        end
        HiddenEvent.raidChat = true

        local function fn(...)
            local str2 = ""

            local function fn2(arg)
                if type(arg) == "string" then
                    str2 ..= " " .. arg
                elseif type(arg) == "table" then
                    for _, v6 in pairs(arg) do
                        if type(v6) == "string" then
                            str2 ..= " " .. v6
                        end
                    end
                end
            end

            for _, v6 in ipairs({ ... }) do
                fn2(v6)
            end

            str2 = string.lower(str2)

            if string.find(str2, "pirate sails", 1, true) or string.find(str2, "fleet will be", 1, true) or string.find(str2, "lookouts have spotted", 1, true) then
                HiddenEvent.raidWarn = tick()
                HiddenNotify("Pirate fleet spotted, manning the fortress cannons", "raidwarn" .. math.floor(tick() / 60), "found")
            end
        end

        for _, v6 in ipairs(tbl9) do
            v6.OnClientEvent:Connect(fn)
        end
    end

    GetCannonAimState = function(arg)
        if HiddenEvent.cannonState and HiddenEvent.cannonState.seat == arg then
            return HiddenEvent.cannonState
        end

        if tick() - (HiddenEvent.cannonScanAt or 0) < 3 then
            return nil
        end
        HiddenEvent.cannonScanAt = tick()

        for _, v6 in pairs(getgc(true)) do
            if type(v6) == "table" and rawget(v6, "targetYaw") ~= nil and rawget(v6, "seat") == arg then
                HiddenEvent.cannonState = v6
                return v6
            end
        end
    end

    SetCannonAim = function(arg, arg2)
        local center = arg.center
        local position = arg.seat.Position
        local vector = Vector3.new(arg2.X - center.X, 0, arg2.Z - center.Z)
        if vector.Magnitude < 40 then
            return
        end
        local vector2 = Vector3.new(arg2.X - position.X, 0, arg2.Z - position.Z)
        local restForward = vector2.Magnitude <= 0.01 and arg.restForward or vector2.Unit
        local n = math.clamp(arg2.Y - position.Y, -300, 60)
        local n3 = position + restForward * math.clamp(vector2.Magnitude, 8, 700) + Vector3.new(0, n, 0)
        local restForward2 = arg.restForward
        local targetYaw = (math.atan2(vector.Unit.X, vector.Unit.Z) - math.atan2(restForward2.X, restForward2.Z) + 3.1415926535897931) % 6.2831853071795862 - 3.1415926535897931
        local n4 = math.max(Vector3.new(n3.X - position.X, 0, n3.Z - position.Z).Magnitude, 8) / 180
        local targetPitch = math.clamp(math.atan2((n3.Y - position.Y + 2.25 + 0.5 * workspace.Gravity * n4 * n4) / n4, 180), 0, 1.1344640137963142)
        arg.targetYaw = targetYaw
        arg.targetPitch = targetPitch
        arg.yaw = targetYaw
        arg.pitch = targetPitch
        arg.yawVel = 0
        local model = arg.model
        local parent

        if model then
            parent = model
        else
            parent = arg.seat and arg.seat.Parent
        end

        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        remotes = remotes and remotes:FindFirstChild("MarineBusterAim")
        local flag = parent and remotes

        if flag then
            flag = tick() - (HiddenEvent.cannonRelay or 0) > 0.05
        end

        if flag then
            HiddenEvent.cannonRelay = tick()

            pcall(function()
                remotes:FireServer(parent, targetYaw, targetPitch)
            end)
        end
    end

    AimHiddenCannon = function(cannonTarget)
        local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
        local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
        local seatPart = humanoid and humanoid.SeatPart

        if not seatPart or seatPart.Parent.Name ~= "MarineBusterCannon" then
            local v6 = ipairs
            bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
            local v7 = nil
            seatPart = nil

            for _, bonusMomentLocation in v6(bonusMomentLocations) do
                local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")
                local flag

                if seat then
                    flag = not seat.Occupant or seat.Occupant.Parent == localPlayer.Character
                else
                    flag = seat
                end

                if flag then
                    local magnitude = (seat.Position - cannonTarget).Magnitude

                    if not v7 or magnitude < v7 then
                        v7 = magnitude
                        seatPart = seat
                    end
                end
            end

            if not seatPart then
                return false
            end

            if localPlayer:DistanceFromCharacter(seatPart.Position) > 10 then
                HiddenMove(seatPart.CFrame * CFrame.new(0, 4, 0))
                return true
            end
            HiddenRelease()
            TweenManager.CancelTweenOnly()
            localPlayer.Character.HumanoidRootPart.CFrame = seatPart.CFrame * CFrame.new(0, 2, 0)
            task.wait(0.2)
            seatPart:Sit(humanoid)
            task.wait(0.6)
            HiddenEvent.cannonState = nil
        end

        local v6 = GetCannonAimState(seatPart)
        if not v6 then
            return false
        end
        HiddenEvent.cannonTarget = cannonTarget

        if not HiddenEvent.cannonLoop then
            HiddenEvent.cannonLoop = game:GetService("RunService").RenderStepped:Connect(function(...) end)
        end

        pcall(SetCannonAim, v6, cannonTarget)
        task.wait(0.2)
        return true
    end

    FireHiddenCannon = function(arg)
        local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
        local v6 = ipairs
        bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
        local v7 = nil
        local v8 = nil

        for _, bonusMomentLocation in v6(bonusMomentLocations) do
            local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")

            if seat and (not seat.Occupant or seat.Occupant.Parent == localPlayer.Character) then
                local magnitude = (seat.Position - arg).Magnitude

                if not v7 or magnitude < v7 then
                    v7 = magnitude
                    v8 = seat
                end
            end
        end

        if not v8 then
            return false
        end
        local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid.SeatPart ~= v8 then
            if localPlayer:DistanceFromCharacter(v8.Position) > 8 then
                HiddenMove(v8.CFrame * CFrame.new(0, 3, 0))
                return true
            end
            HiddenRelease()
            TweenManager.CancelTweenOnly()
            localPlayer.Character.HumanoidRootPart.CFrame = v8.CFrame * CFrame.new(0, 2, 0)
            task.wait(0.2)
            v8:Sit(humanoid)
            task.wait(0.5)
        end

        local currentCamera = workspace.CurrentCamera
        currentCamera.CFrame = CFrame.lookAt(v8.Position + Vector3.new(0, 12, 0) + (v8.Position - arg).Unit * 10, arg)
        task.wait(0.1)
        local v9, v10 = currentCamera:WorldToViewportPoint(arg)

        if not v10 then
            return false
        end
        local touchSent = SecretQuestSendMobileTouchTap(v9.X, v9.Y, 0.05)
        if not touchSent then
            return false
        end

        task.wait(0.6)
        return true
    end

    ShootHiddenCannon = function(arg)
        local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        humanoid = humanoid and humanoid.SeatPart
        if not humanoid or humanoid.Parent.Name ~= "MarineBusterCannon" then
            return false
        end

        if tick() - (HiddenEvent.cannonShot or 0) < 1.2 then
            return true
        end
        local currentCamera = workspace.CurrentCamera
        local v6, v7 = currentCamera:WorldToViewportPoint(arg)

        if not v7 then
            currentCamera.CFrame = CFrame.lookAt(humanoid.Position + Vector3.new(0, 10, 0) + (humanoid.Position - arg).Unit * 8, arg)
            task.wait(0.12)
            v6, v7 = currentCamera:WorldToViewportPoint(arg)
        end

        if not v7 then
            return false
        end
        local touchSent = SecretQuestSendMobileTouchTap(v6.X, v6.Y, 0.06)
        if not touchSent then
            return false
        end
        HiddenEvent.cannonShot = tick()
        return true
    end

    LeaveHiddenCannon = function()
        local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid and humanoid.SeatPart and humanoid.SeatPart.Parent.Name == "MarineBusterCannon" then
            humanoid.Sit = false
            humanoid.Jump = true
        end
    end

    AttackHiddenSpot = function(arg)
        if localPlayer:DistanceFromCharacter(arg.Position) > 10 then
            HiddenMove(arg.CFrame * CFrame.new(0, 4, 4))
            return
        end
        HiddenHold(arg.CFrame * CFrame.new(0, 4, 4))
        EquipHiddenWeapon("Melee")

        if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
            HiddenEvent.lastHit = os.clock()
            HiddenModules.RegisterAttack:FireServer(0.3)
            HiddenModules.RegisterHit:FireServer(arg)
        end
    end

    RunMagmaOreCave = function()
        local magmaCave = workspace.Map:FindFirstChild("MagmaCave")
        local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not magmaCave or not humanoidRootPart then
            return
        end
        local bonusMomentLocations = magmaCave:FindFirstChild("BonusMoment_Locations")
        bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChildWhichIsA("BasePart")
        if not bonusMomentLocations or (humanoidRootPart.Position - bonusMomentLocations.Position).Magnitude > 1500 then
            return
        end

        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if child.Name == "Magma Drill" and IsHiddenTarget(child) then
                KillHiddenEnemy(child)
                HiddenEvent.checked = 0
                return "Destroy the Magma Drill"
            end
        end
    end

    FindAwakenedBoss = function(arg, arg2)
        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
                local flag = true

                if arg2 then
                    flag = false

                    for _, v6 in ipairs(arg2) do
                        if string.find(child.Name, v6, 1, true) then
                            flag = true
                        end
                    end
                end

                if flag and (not arg or (child:GetPivot().Position - arg).Magnitude < 3000) then
                    return child
                end
            end
        end
    end

    HitHiddenTriggers = function(arg, arg2)
        local v6 = nil
        local v7 = nil

        for _, v8 in ipairs(arg) do
            local descendants = HiddenGetDescendantsCached(v8, true)
            table.insert(descendants, v8)

            for _, descendant in ipairs(descendants) do
                if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") and (arg2 or descendant.Transparency < 1) then
                    local v9 = localPlayer:DistanceFromCharacter(descendant.Position)

                    if not v6 or v9 < v6 then
                        v6 = v9
                        v7 = descendant
                    end
                end
            end
        end

        if v7 then
            HitHiddenPart(v7)
            return true
        end
    end

    GetHiddenBossHour = function()
        local v6 = os.date("!%Y%m%d%H")

        if not HiddenEvent.bossHour or HiddenEvent.bossHour.key ~= v6 then
            HiddenEvent.bossHour = { key = v6, checked = {}, active = nil }
            local expectedBoss = HiddenEvent.expectedBoss

            if expectedBoss and expectedBoss.key == v6 then
                for _, v7 in ipairs(HiddenQuests) do
                    if v7.BossNames and not IsHiddenBossHinted(expectedBoss.hint, v7.HintIsland, v7.BossNames) then
                        HiddenEvent.bossHour.checked[v7.Name] = true
                    end
                end
            end
        end

        return HiddenEvent.bossHour
    end

    IsHiddenBossHinted = function(arg, arg2, arg3)
        if not arg.Island then
            return false
        end

        if table.find(arg3, arg.Boss) then
            return true
        end

        for _, v6 in ipairs(HiddenQuests) do
            if v6.BossNames and table.find(v6.BossNames, arg.Boss) then
                return false
            end
        end

        return arg.Island == arg2
    end

    IsHiddenHourUseful = function(arg)
        local v6 = GetHiddenRaidHint()
        if not v6 or not v6.Island or not v6.Boss then
            return true
        end

        for _, v7 in ipairs(HiddenQuests) do
            if arg["Sea1/" .. v7.Island .. "/" .. v7.Name] ~= true then
                if v7.BossNames then
                    if IsHiddenBossHinted(v6, v7.HintIsland or v7.Island, v7.BossNames) then
                        return true
                    end
                    continue
                end

                if v6.Island == (v7.HintIsland or v7.Island) then
                    return true
                end
            end
        end

        return false
    end

    GetActiveAwakenedBossInfo = function(progress)
        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
                local neededQuest = nil

                for _, quest in ipairs(HiddenQuests) do
                    local key = "Sea1/" .. quest.Island .. "/" .. quest.Name
                    if progress[key] ~= true and quest.BossNames then
                        for _, bossName in ipairs(quest.BossNames) do
                            if string.find(child.Name, bossName, 1, true) then
                                neededQuest = quest.Name
                                break
                            end
                        end
                    end
                    if neededQuest then
                        break
                    end
                end

                return {
                    Name = child.Name,
                    Needed = neededQuest ~= nil,
                    Quest = neededQuest,
                }
            end
        end

        return nil
    end

    DescribeAwakenedSituation = function(progress, hint)
        local parts = {}
        local active = GetActiveAwakenedBossInfo(progress)

        if active then
            table.insert(parts,
                "ACTIVE=" .. tostring(active.Name)
                .. " Needed=" .. (active.Needed and "YES" or "NO")
                .. (active.Quest and (" -> " .. active.Quest) or "")
            )
        else
            table.insert(parts, "ACTIVE=none")
        end

        if type(hint) == "table" and (hint.Boss or hint.Island) then
            local neededQuest = nil
            for _, quest in ipairs(HiddenQuests) do
                local key = "Sea1/" .. quest.Island .. "/" .. quest.Name
                if progress[key] ~= true and quest.BossNames
                    and IsHiddenBossHinted(hint, quest.HintIsland or quest.Island, quest.BossNames)
                then
                    neededQuest = quest.Name
                    break
                end
            end

            table.insert(parts,
                "HINT=" .. tostring(hint.Boss or "?")
                .. "@" .. tostring(hint.Island or "?")
                .. " State=" .. tostring(hint.State or "?")
                .. " T=" .. tostring(math.floor(tonumber(hint.Seconds) or 0))
                .. "s Needed=" .. (neededQuest and "YES" or "NO")
                .. (neededQuest and (" -> " .. neededQuest) or "")
            )
        else
            table.insert(parts, "HINT=none")
        end

        return table.concat(parts, " | ")
    end

    LogAwakenedSituation = function(progress, hint, force)
        local desc = DescribeAwakenedSituation(progress, hint)
        if force or Runtime.LastAwakenedSituation ~= desc then
            Runtime.LastAwakenedSituation = desc
            print("[SecretQuest][Awakened] " .. desc)
        end
        return desc
    end

    ListHiddenServers = function()
        local tbl9 = {}

        local ok, result = pcall(function()
            return ReplicatedStorage.__ServerBrowser:InvokeServer(1)
        end)

        if ok and type(result) == "table" then
            for k in pairs(result) do
                if type(k) == "string" then
                    tbl9[k] = true
                end
            end
        end

        return tbl9
    end

    QueueHiddenReload = function()
        return autoExecSetFile and autoExecSetFile(true) or false
    end

    HopHiddenServer = function()
        HiddenEvent.hopped = HiddenEvent.hopped or {}
        QueueHiddenReload()
        local v6 = ListHiddenServers()

        for i_ = 1, 2 do
            for k in pairs(v6) do
                if k ~= game.JobId and not HiddenEvent.hopped[k] then
                    HiddenEvent.hopped[k] = true
                    HiddenNotify("Dead boss hour, switching server", "hop" .. k, "travel")

                    local function fn()
                        ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", k)
                    end

                    pcall(fn)
                    return true
                end
            end

            HiddenEvent.hopped = {}
        end

        return false
    end

    RunChefsKiss = function(arg)
        local chefMissing = HiddenEvent.chefMissing
        local flag

        if chefMissing then
            local time_ = HiddenEvent.chefMissing.time
            flag = tick() - time_ < 300
        else
            flag = chefMissing
        end

        if flag then
            local v6 = GatherChefIngredients(arg)
            if v6 then
                return v6
            end
            HiddenEvent.chefMissing = nil
            HiddenEvent.cooked = 0
        end

        local cauldronMoment = workspace.Map.Pirate:FindFirstChild("Cauldron_Moment")

        if cauldronMoment then
            cauldronMoment = cauldronMoment:FindFirstChild("Cauldron") or cauldronMoment:FindFirstChildWhichIsA("BasePart", true)
        end

        local flag2 = not cauldronMoment

        if not flag2 then
            flag2 = tick() - (HiddenEvent.cooked or 0) <= 15
        end

        if flag2 then
            return
        end

        if not HiddenSettle(cauldronMoment:GetPivot().Position + Vector3.new(0, 3, 6), 10) then
            return "Go to the tavern cauldron"
        end
        HiddenEvent.cooked = tick()
        local response = arg:InvokeServer("OpenCauldron")
        if type(response) ~= "table" then
            return "Waiting for the cauldron to open"
        end
        local tbl9 = {}
        local v6 = ipairs
        local slots = response.Slots or {}

        for _, slot in v6(slots) do
            if not response.Placed[slot] then
                local v7 = pairs
                local owned = response.Owned and response.Owned[slot] or {}
                local flag3 = nil

                for k, v8 in v7(owned) do
                    if not (v8 > 0) then
                        flag3 = nil
                    else
                        local response2 = arg:InvokeServer("Insert", k)

                        if type(response2) == "table" then
                            flag3 = true
                            response = response2
                            break
                        else
                            flag3 = nil
                        end
                    end
                end

                if not flag3 then
                    table.insert(tbl9, tostring(response.Examples and response.Examples[slot] and response.Examples[slot][1] or slot))
                end
            end
        end

        if #tbl9 > 0 then
            arg:FireServer("CloseCauldron")
            HiddenNotify("Chef's Kiss needs: " .. table.concat(tbl9, ", "), "chefmissing", "warning")
            HiddenEvent.chefMissing = {time = tick(),
                text = "Chef's Kiss needs " .. table.concat(tbl9, ", "),
                needs = response.Slots
            }
            return HiddenEvent.chefMissing.text, true
        end

        local response2 = arg:InvokeServer("Cook")
        arg:FireServer("CloseCauldron")
        HiddenEvent.awakened = HiddenEvent.awakened or {}

        if response2 == "Cooked" then
            HiddenEvent.awakened["Chef's Kiss"] = tick()
            HiddenNotify("Chef's Kiss: recipe cooked, the Chef is awakening", "chefcooked", "success")
        end

        return "Cook the Chef's recipe"
    end

    CreateBossQuest = function(arg, active, arg2, arg3, arg4, arg5)
        return {
            Island = arg,
            Name = active,
            HintIsland = arg2,
            BossNames = arg3,
            RetryDelay = 300,
            Precheck = function(arg6)
                local v6 = GetHiddenBossHour()
                local flag = IsHiddenBossHinted(arg6, arg2, arg3) or v6.active == active
                local flag2

                if flag then
                    flag2 = flag
                else
                    flag2 = tick() - ((HiddenEvent.announced or {})[active] or 0) < 400
                end

                if flag2 then
                    return true
                end

                if v6.active then
                    return false, "awakened boss is on " .. tostring(v6.active) .. " this hour"
                end
                return false, "waiting for the XX:50 boss hint"
            end,
            Run = function(arg6)
                local v6 = GetHiddenIsland(arg)
                local position = v6 and v6.World.Position or localPlayer.Character:GetPivot().Position
                FindHiddenBoss(arg3, position)
                HiddenEvent.awakened = HiddenEvent.awakened or {}
                local v7 = FindAwakenedBoss(position, arg3)

                if v7 then
                    GetHiddenBossHour().active = active
                    HiddenEvent.bossFight = { quest = active, time = tick() }
                    KillHiddenEnemy(v7)
                    HiddenEvent.checked = 0
                    return "Defeat the awakened " .. v7.Name
                end

                local v8 = GetHiddenBossHour()
                local v9 = GetHiddenRaidHint()
                local v10 = IsHiddenBossHinted(v9, arg2, arg3)

                if arg6.Active and not v10 and os.date("!*t").min >= 12 then
                    v8.checked[active] = true
                    v8.active = nil
                    return arg3[1] .. " window passed this hour, wait for XX:50 hint", true
                end
if arg6.Active then
                    v8.active = active

                    if arg4 then
                        local v11, v12 = arg4(arg6)
                        if v11 then
                            return v11, v12
                        end
                    end

                    return "Waiting for " .. arg3[1] .. " to awaken"
                end

                if v8.active == active then
                    v8.active = nil
                end

                if v10 then
                    local num = tonumber(v9.Seconds)
                    local flag = arg5

                    if arg5 then
                        flag = v9.State == "Triggered"

                        if not flag then
                            flag = (num or math.huge) <= 0
                        end
                    end

                    if flag then
                        local v11, v12 = arg5(arg6)
                        if v11 then
                            return v11, v12
                        end
                    end

                    return arg3[1] .. " stirs on " .. arg .. (num and " in ~" .. FormatMagnetTime(num) or " soon"), (num or 0) > 180
                end

                v8.checked[active] = true
                return "No awakened " .. arg3[1] .. " this hour", true
            end,
        }
    end

    do
        local tbl9 = {}

        local Jungle = CreateBossQuest("Jungle", "Banana Tree", "Jungle", { "Gorilla King" }, function()
            local v6 = GetHiddenState("Banana Tree", function(arg, arg2, arg3)
                if arg2 == "Availability" then
                    arg.tree = typeof(arg3) == "Instance" and arg3 or nil
                elseif arg2 == "Reset" or arg2 == "Finale" then
                    arg.tree = nil
                end
            end)

            if HitHiddenTriggers({ v6.tree and v6.tree.Parent and v6.tree or workspace.Map.Jungle:FindFirstChild("BananaTrees") }) then
                return "Shake the banana tree"
            end
        end)

        local v6 = CreateBossQuest("Frozen Village", "Frozen Defense", "Frozen Village", { "Yeti" }, function()
            local bonusMomentLocations = workspace.Map.Ice:FindFirstChild("BonusMoment_Locations")
            local v6 = ipairs
            local descendants = HiddenGetDescendantsCached(bonusMomentLocations)
            local v7 = nil
            local v8 = nil

            for _, descendant in v6(descendants) do
                local attribute = descendant:GetAttribute("FrozenDefenseRockPresent")
                local isBasePart = descendant:IsA("BasePart") and descendant or descendant:IsA("Model") and (descendant.PrimaryPart or descendant:FindFirstChildWhichIsA("BasePart", true))

                if attribute ~= nil and attribute ~= false and isBasePart then
                    local v9 = localPlayer:DistanceFromCharacter(isBasePart.Position)

                    if not v7 or v9 < v7 then
                        v7 = v9
                        v8 = isBasePart
                    end
                end
            end

            if v8 then
                AttackHiddenSpot(v8)
                return "Break the cursed ice rocks"
            end

            if HitHiddenTriggers({ bonusMomentLocations }) then
                return "Break the cursed ice rocks"
            end
            local bossFight = HiddenEvent.bossFight
            local flag = bossFight and bossFight.quest == "Frozen Defense"

            if flag then
                local time_ = bossFight.time
                flag = tick() - time_ < 240
            end

            if flag then
                local position = GetHiddenIsland("Frozen Village")
                position = position and position.World.Position

                for _, child in ipairs(workspace.NPCs:GetChildren()) do
                    if string.find(string.lower(child.Name), "villager", 1, true) and position and (child:GetPivot().Position - position).Magnitude < 900 then
                        if not HiddenSettle(child:GetPivot().Position + Vector3.new(0, 2, 4), 8) then
                            return "Go to " .. child.Name
                        end
                        TalkHiddenQuestNpc(child.Name, { "Yeti", "thank", "reward", "done" })
                        HiddenEvent.bossFight = nil
                        return "Report the Yeti to " .. child.Name
                    end
                end
            end
        end)

        local v7 = CreateBossQuest("Magma Village", "One Last Eruption", "Magma Village", { "Magma Admiral", "Magma General" }, function(arg)
            local v7 = GetHiddenState("One Last Eruption", function(arg2, arg3, spots)
                if arg3 == "Setup" and type(spots) == "table" then
                    arg2.spots = spots
                    arg2.destroyed = {}
                elseif arg3 == "Destroyed" and arg2.destroyed then
                    arg2.destroyed[spots] = true
                end
            end)

            if not v7.spots then
                if tick() - (v7.asked or 0) > 5 then
                    v7.asked = tick()
                    arg:FireServer("Init")
                end

                return "Waiting for the lava fissures"
            end

            local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
            local v8 = nil
            local v9 = nil

            for k, spot in pairs(v7.spots) do
                if not v7.destroyed[k] then
                    local v10 = localPlayer:DistanceFromCharacter(spot.Position)

                    if not v8 or v10 < v8 then
                        v8 = v10
                        v9 = spot
                    end
                end
            end

            if not v9 then
                return
            end

            if v8 > 10 then
                HiddenMove(v9 * CFrame.new(0, 4, 3))
                return "Go to the next lava fissure"
            end
            local v10 = ipairs
            bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
            local v11 = nil
            local v12 = nil

            for _, bonusMomentLocation in v10(bonusMomentLocations) do
                if bonusMomentLocation.Name == "Volcano Fissure" and bonusMomentLocation:IsA("BasePart") then
                    local magnitude = (bonusMomentLocation.Position - v9.Position).Magnitude

                    if not v11 or magnitude < v11 then
                        v11 = magnitude
                        v12 = bonusMomentLocation
                    end
                end
            end

            HiddenHold(v9 * CFrame.new(0, 4, 3))
            EquipHiddenWeapon("Melee")
            HiddenModules.RegisterAttack:FireServer(0.3)
            local v13 = nil
            local v14 = nil

            for _, child in ipairs(workspace:GetChildren()) do
                if child.Name == "MagmaFissure" and child:IsA("Model") then
                    local ok, result = pcall(child.GetPivot, child)
                    ok = ok and (result.Position - v9.Position).Magnitude

                    if ok and (not v13 or ok < v13) then
                        v13 = ok
                        v14 = child
                    end
                end
            end

            if v14 and v13 < 25 then
                local flag = false

                for _, descendant in ipairs(HiddenGetDescendantsCached(v14)) do
                    if descendant:IsA("BasePart") then
                        HiddenModules.RegisterHit:FireServer(descendant)
                        flag = true
                    end
                end

                if not flag then
                    HiddenModules.RegisterHit:FireServer(v14)
                end
            elseif v12 then
                HiddenModules.RegisterHit:FireServer(v12)
            end

            pcall(getgenv().ClickM1)
            task.wait(0.35)
            return "Break the lava fissures"
        end)

        local Fountain = CreateBossQuest("Fountain", "Fountain Wire Repair", "Fountain City", { "Cyborg" }, function()
            if HitHiddenTriggers({ workspace._WorldOrigin:FindFirstChild("FountainWireNodes") }, true) then
                return "Repair the sparking wires"
            end
        end)

        local v8 = CreateBossQuest("Marine Fortress", "Fortress Under Fire", "Marine Fortress", { "Vice Admiral" }, function()
            local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
            bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("MainBase")
            if not bonusMomentLocations then
                return
            end
            local y = nil
            local v8 = nil

            for _, descendant in ipairs(HiddenGetDescendantsCached(bonusMomentLocations)) do
                if descendant:IsA("BasePart") and descendant.Transparency < 1 and (descendant:HasTag("M1HitRegistry") or descendant.Name:find("Target")) then
                    if not y or descendant.Position.Y > y then
                        y = descendant.Position.Y
                        v8 = descendant
                    end
                end
            end

            local boundingBox, v9 = bonusMomentLocations:GetBoundingBox()
            if FireHiddenCannon(v8 and v8.Position or boundingBox.Position + Vector3.new(0, v9.Y / 4, 0)) then
                return "Shell the fortress building with the cannon"
            end
        end)

        local SkyArea2 = CreateBossQuest("SkyArea2", "The Tyrant Awakens", "Upper Skylands", {"Wysper",
            "Sky Warlord",
            "Tyrant"
        }, function()
            local skyArea2 = workspace.Map:FindFirstChild("SkyArea2")
            local v9 = HitHiddenTriggers
            local tbl10 = {}
            local tyrantClouds = skyArea2 and skyArea2:FindFirstChild("TyrantClouds")
            skyArea2 = skyArea2 and skyArea2:FindFirstChild("BonusMoment_Locations")
            tbl10[1] = tyrantClouds
            tbl10[2] = skyArea2
            if v9(tbl10) then
                return "Break the dark clouds"
            end
        end)

        local SkyArea22 = CreateBossQuest("SkyArea2", "Echoes Through the Clouds", "Upper Skylands", { "Thunder God", "Lightning God" }, function()
            local v9 = GetHiddenState("Echoes Through the Clouds", function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
                if arg2 == "Listen" and type(arg3) == "table" and type(arg4) == "number" and type(arg5) == "number" then
                    arg.round = { notes = arg3, start = arg4, beat = arg5, good = tonumber(arg7) or 0.7 }
                    arg.listen = tick()
                elseif arg2 == "Finale" or arg2 == "Witness" or arg2 == "SetActive" then
                    arg.round = nil
                end
            end)

            local goldenBell = workspace.Map:FindFirstChild("SkyArea2") and workspace.Map.SkyArea2:FindFirstChild("Golden Bell")

            if goldenBell then
                goldenBell = goldenBell:FindFirstChild("Bell", true) or goldenBell:FindFirstChildWhichIsA("BasePart", true)
            end

            if not goldenBell then
                return
            end

            if not HiddenSettle(goldenBell.Position + Vector3.new(0, 2, 7), 10) then
                return "Go to the Golden Bell"
            end
            local round = v9.round
            local flag

            if round then
                local n = round.start + #round.notes * round.beat
                flag = workspace:GetServerTimeNow() < n
            else
                flag = round
            end

            if flag then
                v9.round = nil
                PlayHiddenBellTune(round, goldenBell)
                return "Play the bell tune (" .. #round.notes .. " notes)"
            end

            local flag2 = tick() < (HiddenEvent.bellQuiet or 0)

            if not flag2 then
                flag2 = tick() - (v9.listen or 0) < 12
            end

            if flag2 then
                return "Listen to the bell"
            end
            EquipHiddenWeapon("Melee")
            HiddenModules.RegisterAttack:FireServer(0.3)
            HiddenModules.RegisterHit:FireServer(goldenBell)
            task.wait(1)
            return "Ring the Golden Bell"
        end)

        local v9 = CreateBossQuest("Underwater City", "Pearl of the Deep", "Underwater City", { "Fishman Lord" }, function(arg)
            if not HiddenEvent.clamListener then
                HiddenEvent.clamListener = ListenHiddenMoment("Pearl of the Deep", function(arg2, arg3)
                    if arg2 == "ClamRespawned" and HiddenEvent.openedClams then
                        HiddenEvent.openedClams[arg3] = nil
                    elseif arg2 == "SetActive" or arg2 == "Loaded" then
                        HiddenEvent.openedClams = {}
                    end
                end)
            end

            HiddenEvent.openedClams = HiddenEvent.openedClams or {}
            if os.date("!*t").min >= 45 then
                return "Saving the clams for the XX:00 Fishman Lord window", true
            end
            local position = localPlayer.Character:GetPivot().Position

            for _, child in ipairs(workspace.Enemies:GetChildren()) do
                if IsHiddenTarget(child) and string.find(child.Name, "Mimic") and (child:GetPivot().Position - position).Magnitude < 300 then
                    KillHiddenEnemy(child)
                    return "Defeat the mimic clam"
                end
            end

            local v9 = nil
            local v10 = nil

            for _, v11 in ipairs(game:GetService("CollectionService"):GetTagged("PearlClam")) do
                local isBasePart = v11:IsA("BasePart") and v11 or v11:FindFirstChildWhichIsA("BasePart", true)

                if isBasePart and v11:IsDescendantOf(workspace) and not HiddenEvent.openedClams[v11] then
                    local v12 = localPlayer:DistanceFromCharacter(isBasePart.Position)

                    if not v9 or v12 < v9 then
                        v9 = v12
                        v10 = v11
                    end
                end
            end

            if not v10 then
                local v11 = FindHiddenBoss({ "Fishman Lord" }, position)
                if v11 then
                    KillHiddenEnemy(v11)
                    return "Defeat Fishman Lord while the clams refill"
                end
                return "Waiting for the clams to reappear", true
            end

            if HiddenSettle((v10:IsA("BasePart") and v10 or v10:FindFirstChildWhichIsA("BasePart", true)).CFrame * Vector3.new(0, 0, -3.5) + Vector3.new(0, 2, 0), 9) then
                local response = arg:InvokeServer("OpenClam", v10)
                HiddenEvent.openedClams[v10] = tick()
                HiddenEvent.arrived = nil

                if response == "Black" then
                    task.wait(1.5)

                    for i_ = 1, 5 do
                        if arg:InvokeServer("ClaimPearl") == true then
                            HiddenEvent.awakened["Pearl of the Deep"] = tick()
                            HiddenNotify("Found the black pearl, the Fishman Lord awakens", nil, "found")
                            break
                        else
                            task.wait(1)
                        end
                    end
                end
            end

            return "Search the clams for the black pearl"
        end)

        local v10 = CreateBossQuest("Pirate Village", "Chef's Kiss", "Pirate Village", { "Chef" }, RunChefsKiss, RunChefsKiss)

        local Prison = CreateBossQuest("Prison", "Lever Jailbreak", "Prison", { "Warden" }, function(arg)
            local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
            bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("Levers")
            if not bonusMomentLocations then
                return
            end
            local tbl10 = {}

            for _, child in ipairs(bonusMomentLocations:GetChildren()) do
                local lever = child:FindFirstChild("Lever")

                if lever then
                    table.insert(tbl10, lever)
                end
            end

            table.sort(tbl10, function(arg2, arg3)
                if math.abs(arg2.Position.X - arg3.Position.X) <= 0.001 then
                    return arg2.Position.Z < arg3.Position.Z
                end
                return arg2.Position.X < arg3.Position.X
            end)

            local leverPuzzle = HiddenEvent.leverPuzzle or { known = {}, pulled = 0, wrong = {} }
            HiddenEvent.leverPuzzle = leverPuzzle
            local v11

            if leverPuzzle.pulled < #leverPuzzle.known then
                v11 = leverPuzzle.known[leverPuzzle.pulled + 1]
            else
                local tbl11 = { 2, 3, 4, 1 }

                for i_ = 1, #tbl10 do
                    if not table.find(tbl11, i_) then
                        table.insert(tbl11, i_)
                    end
                end

                v11 = tbl11[#leverPuzzle.known + 1]
                local flag = v11 and v11 <= #tbl10 and not table.find(leverPuzzle.known, v11) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11]
                local v12 = nil

                if not flag then
                    v11 = v12
                end

                for _, v13 in ipairs(tbl11) do
                    if not v11 then
                        if v13 <= #tbl10 and not table.find(leverPuzzle.known, v13) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v13] then
                            v11 = v13
                        end

                        continue
                    end

                    break
                end
            end

            if not v11 then
                HiddenEvent.leverPuzzle = nil
                return
            end
            local vector = Vector3.zero

            for _, v12 in ipairs(tbl10) do
                vector += v12.Position / #tbl10
            end

            HiddenEvent.stallGrace = tick() + 5

            if HiddenSettle(vector + Vector3.new(0, 3, 8), 12) then
                local response = arg:InvokeServer("Pull", v11)
                local result = type(response) == "table" and response.Result or response

                if result == "Accepted" then
                    if leverPuzzle.pulled == #leverPuzzle.known then
                        table.insert(leverPuzzle.known, v11)
                    end

                    leverPuzzle.pulled = leverPuzzle.pulled + 1
                elseif result == "Solved" then
                    HiddenEvent.leverPuzzle = nil
                elseif result == "Reset" then
                    if leverPuzzle.pulled == #leverPuzzle.known then
                        leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11] = true
                    end

                    leverPuzzle.pulled = 0
                end

                task.wait(0.4)
            end

            return "Solve the lever puzzle (" .. #leverPuzzle.known .. "/" .. #tbl10 .. ")"
        end)

        tbl9[1] = Jungle
        tbl9[2] = v6
        tbl9[3] = v7
        tbl9[4] = Fountain
        tbl9[5] = v8
        tbl9[6] = SkyArea2
        tbl9[7] = SkyArea22
        tbl9[8] = v9
        tbl9[9] = v10
        tbl9[10] = Prison

        tbl9[11] = {
            Island = "Prison",
            Name = "Escape from Alcatraz",
            Run = function(arg)
                local prisoners = arg.MiscData and arg.MiscData.Prisoners
                prisoners = type(prisoners) == "table" and prisoners or {}
                local prisonerKey = HiddenEvent.prisonerKey
                local v11 = prisonerKey and prisoners[prisonerKey]

                if not v11 or typeof(v11.Model) ~= "Instance" or not v11.Model.Parent then
                    local v12 = nil
                    prisonerKey = nil
                    v11 = nil

                    for k, prisoner in pairs(prisoners) do
                        local model = prisoner.Model

                        if typeof(model) == "Instance" and model.Parent then
                            local v13 = localPlayer:DistanceFromCharacter(model:GetPivot().Position)

                            if not v12 or v13 < v12 then
                                v12 = v13
                                prisonerKey = k
                                v11 = prisoner
                            end
                        end
                    end

                    HiddenEvent.prisonerKey = prisonerKey
                end

                if not v11 then
                    return "Waiting for prisoners to escape", true
                end
                local model = v11.Model
                local flag = HiddenEvent.provoked == model

                if flag then
                    flag = tick() - (HiddenEvent.provokedAt or 0) > 25
                end

                if flag then
                    HiddenEvent.provoked = nil
                end

                if HiddenEvent.provoked ~= model then
                    local n = model:GetPivot() * CFrame.new(0, 1.5, 6)

                    if localPlayer:DistanceFromCharacter(model:GetPivot().Position) > 12 then
                        HiddenMove(n)
                    else
                        HiddenHold(n)
                        HiddenEvent.provokeTry = HiddenEvent.provokeTry or {}

                        if tick() - (HiddenEvent.provokeTry[prisonerKey] or 0) > 1.5 then
                            HiddenEvent.provokeTry[prisonerKey] = tick()
                            arg:InvokeServer("Provoke", prisonerKey)
                            local v12 = HiddenEvent
                            local v13 = HiddenEvent
                            local now = tick()
                            v12.provoked = model
                            v13.provokedAt = now
                        end
                    end

                    return "Confront the escaping prisoner (" .. tostring(prisonerKey) .. ")"
                end

                HiddenEvent.stallGrace = tick() + 5
                local humanoidRootPart = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart

                if humanoidRootPart then
                    HitHiddenPart(humanoidRootPart)

                    if model:FindFirstChildOfClass("Humanoid") then
                        SizePart(model)
                        pcall(BringMob, model)
                        UsedualFlock()
                        local cFrame = humanoidRootPart.CFrame
                        getgenv().AimPos = cFrame
                        HiddenMove(GetHiddenFarmCFrame(model))
                        getgenv().ClickM1(model, true)
                    end
                end

                return "Catch the prisoner (" .. tostring(prisonerKey) .. ")"
            end,
        }

        tbl9[12] = {
            Island = "Prison",
            Name = "Don Megalo",
            Run = function(arg)
                local v11 = GetHiddenState("Don Megalo", function(arg2, arg3, stage)
                    if arg3 == "Stage" then
                        arg2.stage = stage
                    elseif arg3 == "GateUnlocked" then
                        arg2.gateOpen = true
                    end
                end)

                if tick() - (v11.initialized or 0) > 30 then
                    v11.initialized = tick()
                    arg:FireServer("Init")
                    task.wait(1)
                end

                local v12 = FindHiddenEnemyMatch({ "Megalo Guard", "Bouncer" }, Vector3.new(5277, 5, 743), 900)
                if v12 then
                    KillHiddenEnemy(v12)
                    return "Defeat " .. v12.Name
                end
                local SharkCape = GetPrisonLocation("SharkCape")

                if SharkCape and v11.gateOpen then
                    if HiddenSettle(SharkCape + Vector3.new(0, 1.5, 3), 8) then
                        arg:FireServer("BouncerReady")
                        local v13 = FindHiddenPromptNear({ workspace.Map.Prison, workspace._WorldOrigin }, SharkCape, 25)

                        if v13 then
                            HoldHiddenPrompt(v13)
                        end

                        if arg:InvokeServer("TakeCape") == true then
                            arg:InvokeServer("ClaimCape")
                            HiddenEvent.checked = 0
                        end

                        task.wait(1)
                    end

                    return "Hold to steal Don Megalo's coat"
                end

                local MegaloGate = GetPrisonLocation("MegaloGate")

                if MegaloGate and not v11.gateOpen then
                    local Key = GetPrisonLocation("Key")

                    if Key and not v11.hasKey then
                        if HiddenSettle(Key + Vector3.new(0, 3, 3), 8) then
                            v11.hasKey = arg:InvokeServer("TakeKey") == true
                            task.wait(1)
                        end

                        return "Find the cell key"
                    end

                    if HiddenSettle(MegaloGate + Vector3.new(0, 3, 4), 8) then
                        v11.gateOpen = arg:InvokeServer("Unlock") == true
                        task.wait(1)
                    end

                    return "Unlock the tower gate"
                end

                return "Waiting for Don Megalo's tower", true
            end,
        }

        tbl9[13] = {
            Island = "Magma Village",
            Name = "Magma Ore Extraction",
            RetryDelay = 600,
            NoMoment = function()
                return RunMagmaOreCave()
            end,
            Run = function(arg)
                local v11 = RunMagmaOreCave()
                if v11 then
                    return v11
                end
                local magmaOreExtraction = HiddenEvent.announced and HiddenEvent.announced["Magma Ore Extraction"]
                local flag = not arg.Active

                if flag then
                    flag = not (magmaOreExtraction and tick() - magmaOreExtraction < 900)
                end

                if flag then
                    return "Waiting for the drilling at Magma Village", true
                end
                local backArea = workspace.Map.Magma:FindFirstChild("BackArea")
                backArea = backArea and backArea:FindFirstChild("Elevator")
                backArea = backArea and backArea:FindFirstChild("Part")
                if not backArea then
                    return "Waiting for the drilling at Magma Village", true
                end
                local humanoidRootPart = localPlayer.Character.HumanoidRootPart

                if HiddenGoTo(backArea.Position + Vector3.new(0, 4, 0), 6) then
                    HiddenHold(CFrame.new(backArea.Position + Vector3.new(0, 4, 0)))
                    pcall(firetouchinterest, humanoidRootPart, backArea, 0)
                    task.wait(0.2)
                    pcall(firetouchinterest, humanoidRootPart, backArea, 1)
                    task.wait(3)
                end

                return "Take the mine elevator"
            end,
        }

        tbl9[14] = {
            Island = "Frozen Village",
            Name = "Snowman",
            Run = function(arg)
                return BuildHiddenSnowman(arg)
            end,
        }

        tbl9[15] = {
            Island = "Marine Fortress",
            Name = "Battle Plans",
            RetryDelay = 300,
            Run = function(arg)
                ListenHiddenRaidChat()

                local v11 = GetHiddenState("Battle Plans", function(arg2, arg3)
                    if arg3 == "RaidStart" then
                        arg2.raid = tick()
                        arg2.failed = nil
                    elseif arg3 == "Failed" then
                        arg2.raid = nil
                        arg2.failed = tick()
                    end
                end)

                local position = workspace.Map.MarineBase:GetPivot().Position
                local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
                bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("PirateShip_Spawn")
                bonusMomentLocations = bonusMomentLocations and bonusMomentLocations.Position or position
                local v12 = ListHiddenRaidShips(bonusMomentLocations)
                local battlePlans = (HiddenEvent.announced or {})["Battle Plans"]
                local raidWarn = HiddenEvent.raidWarn

                if raidWarn then
                    local raidWarn2 = HiddenEvent.raidWarn
                    raidWarn = tick() - raidWarn2 < 900
                end

                raidWarn = raidWarn or battlePlans and tick() - battlePlans < 900
                local raid = v11.raid

                if raid then
                    local raid2 = v11.raid
                    raid = tick() - raid2 < 900
                end

                if not arg.Active and not raid and not raidWarn and #v12 == 0 then
                    LeaveHiddenCannon()
                    return "Waiting for pirates to raid the Marine Fortress", true
                end
                HiddenEvent.stallGrace = tick() + 60
                local v13 = v12[1]

                if v13 and v13.model.Parent then
                    local model = v13.model
                    if not AimHiddenCannon(v13.pos) then
                        return "Boarding the fortress cannon"
                    end

                    if ShootHiddenCannon(v13.pos) then
                        return "Shelling " .. model.Name .. " (" .. #v12 .. " ships left)"
                    end
                    return "Aiming the cannon at " .. model.Name
                end

                if AimHiddenCannon(bonusMomentLocations + Vector3.new(0, 20, 0)) then
                    return "Manning the cannon, waiting for the pirate fleet"
                end
                return "Go to the fortress cannon"
            end,
        }

        tbl9[16] = {
            Island = "Colosseum",
            Name = "Crowd Favorite",
            RetryDelay = 600,
            Run = function()
                local v11 = GetHiddenState("Crowd Favorite", function(arg, arg2, target, fill)
                    if arg2 == "ShowTarget" then
                        arg.target = target
                    elseif arg2 == "Hit" then
                        arg.fill = fill
                    elseif arg2 == "SetActive" then
                        arg.active = target == true
                    end
                end)

                local target = v11.target or workspace:FindFirstChild("Ring")
                local v12 = ipairs
                local descendants = target and target.Parent and HiddenGetDescendantsCached(target) or {}
                local v13 = nil

                for _, descendant in v12(descendants) do
                    if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
                        v13 = descendant
                        break
                    else
                        v13 = nil
                    end
                end

                if not v13 then
                    return "Waiting for a Colosseum target", true
                end
                HitHiddenPart(v13)
                if v11.active then
                    return "Crowd show: " .. math.floor((tonumber(v11.fill) or 0) * 100) .. "%"
                end
                return "Hit the ring to start the show"
            end,
        }

        tbl9[17] = {
            Island = "SkyArea2",
            Name = "Temple Intel",
            Run = function(arg)
                return RunHiddenTempleIntel(arg)
            end,
        }

        tbl9[18] = {
            Island = "Pirate Village",
            Name = "Tavern Brawl",
            RetryDelay = 600,
            Run = function(arg)
                local v11 = GetHiddenState("Tavern Brawl", function(arg2, arg3, arg4)
                    if arg3 == "SetAvailable" then
                        arg2.available = arg4 == true
                    elseif arg3 == "BreachStart" then
                        arg2.stage = "breach"
                    elseif arg3 == "DoorsBurst" then
                        arg2.stage = "inside"
                    elseif arg3 == "FightStart" then
                        arg2.stage = "fight"
                    elseif arg3 == "GangUpStart" then
                        arg2.stage = "gang"
                    elseif arg3 == "BrawlersDefeated" then
                        arg2.stage = "defeated"
                    elseif arg3 == "ResetProgress" then
                        arg2.stage = nil
                        arg2.sent = {}
                    end
                end)

                local tavernNEW = workspace.Map.Pirate:FindFirstChild("TavernNEW", true)
                tavernNEW = tavernNEW and tavernNEW:FindFirstChild("TavernDoor", true)
                local position = tavernNEW and tavernNEW:GetPivot().Position or Vector3.new(-1121, 14, 4121)

                if v11.stage == "defeated" then
                    local tavernOwner = workspace.Terrain:FindFirstChild("Tavern Owner")

                    if HiddenSettle(tavernOwner and (tavernOwner:GetPivot() * CFrame.new(0, 0, -4)).Position or position, 6) then
                        arg:FireServer("ClaimReward")
                        arg:FireServer("ExitTavern")
                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Take the brew from the Bartender"
                end

                v11.sent = v11.sent or {}

                if v11.stage and not v11.sent[v11.stage] then
                    v11.sent[v11.stage] = true

                    if v11.stage == "gang" then
                        arg:FireServer("BeginGangUp")
                    elseif v11.stage == "fight" or v11.stage == "inside" then
                        arg:FireServer("BeginFight")
                    elseif v11.stage == "breach" then
                        arg:FireServer("TakeBreachSpot")
                        task.wait(0.6)
                        arg:FireServer("DoorsKicked")
                    end

                    task.wait(1)
                    return "Start the tavern brawl (" .. v11.stage .. ")"
                end

                for _, child in ipairs(workspace.Enemies:GetChildren()) do
                    if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 120 and string.find(child.Name, "Tavern") then
                        KillHiddenEnemy(child)
                        return "Beat up the tavern punks"
                    end
                end

                if v11.stage == "gang" or v11.stage == "fight" or v11.stage == "inside" or v11.stage == "breach" then
                    if tick() - (v11.resent or 0) > 15 then
                        v11.resent = tick()
                        v11.sent[v11.stage] = nil
                    end

                    return "Waiting for the brawlers"
                end

                if not v11.available and not arg.Active then
                    return "Waiting for the tavern brawl (strange winds)", true
                end

                if HiddenSettle(position + Vector3.new(0, 3, 6), 10) then
                    arg:FireServer("Breach")
                    task.wait(2)
                end

                return "Breach the shaking tavern door"
            end,
        }

        tbl9[19] = {
            Island = "Fountain",
            Name = "Sewer Gangs",
            RetryDelay = 600,
            Precheck = function()
                local clockTime = game:GetService("Lighting").ClockTime
                if clockTime >= 18 or clockTime < 6 then
                    return true
                end
                return false, "waiting for night time"
            end,
            Run = function(arg)
                local v11 = GetHiddenState("Sewer Gangs", function(arg2, arg3, arg4)
                    if arg3 == "TreasureReady" and typeof(arg4) == "CFrame" then
                        arg2.chest = arg4.Position
                    end
                end)

                if v11.chest then
                    if HiddenSettle(v11.chest + Vector3.new(0, 3, 0), 5) then
                        if arg:InvokeServer("ClaimTreasure") == true then
                            v11.chest = nil
                            HiddenEvent.checked = 0
                        end

                        task.wait(1)
                    end

                    return "Claim the gang's treasure"
                end

                local sewerSystem = workspace.Map:FindFirstChild("SewerSystem")

                if sewerSystem and (localPlayer:GetAttribute("CurrentLocation") == "Sewers" or localPlayer.Character:GetPivot().Position.Y < -300) then
                    local position = localPlayer.Character:GetPivot().Position

                    for _, child in ipairs(workspace.Enemies:GetChildren()) do
                        if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 700 then
                            KillHiddenEnemy(child)
                            return "Fight Megalo's sewer gang"
                        end
                    end

                    if HitHiddenTriggers({ sewerSystem:FindFirstChild("BreakableWalls", true) }) then
                        return "Break through the sewer walls"
                    end
                    local sewerEnemyRooms = sewerSystem:FindFirstChild("SewerEnemyRooms", true)
                    HiddenEvent.sewerRoom = (HiddenEvent.sewerRoom or 0) % math.max(#(sewerEnemyRooms and sewerEnemyRooms:GetChildren() or {}), 1) + 1
                    local v12

                    if sewerEnemyRooms then
                        local sewerRoom = HiddenEvent.sewerRoom
                        v12 = sewerEnemyRooms:GetChildren()[sewerRoom]
                    else
                        v12 = sewerEnemyRooms
                    end

                    if v12 then
                        HiddenGoTo(v12:GetPivot().Position + Vector3.new(0, 5, 0), 20)
                        task.wait(2)
                    end

                    return "Search the sewers"
                end

                local cranes = workspace.Map.Fountain:FindFirstChild("Cranes")
                local sewerEntrancePrompt = cranes and cranes:FindFirstChild("SewerEntrancePrompt", true)
                cranes = cranes and cranes:FindFirstChild("CraneBonus")
                local sewerEntrance = workspace.Map.Fountain:FindFirstChild("SewerEntrance")

                if cranes and sewerEntrance and cranes:GetAttribute("SewerEntranceLifted") then
                    HiddenMove(CFrame.new(sewerEntrance.Position + Vector3.new(0, 1, 0)))
                    local humanoidRootPart = localPlayer.Character.HumanoidRootPart

                    pcall(function()
                        firetouchinterest(humanoidRootPart, sewerEntrance, 0)
                        firetouchinterest(humanoidRootPart, sewerEntrance, 1)
                    end)

                    task.wait(8)
                    return "Drop into the sewer entrance"
                end

                if sewerEntrancePrompt and sewerEntrancePrompt.Enabled then
                    if HiddenSettle(sewerEntrancePrompt.Parent.WorldPosition + Vector3.new(0, 3, 0), 6) then
                        HoldHiddenPrompt(sewerEntrancePrompt)
                        local now = tick()

                        while true do
                            task.wait(0.3)
                            if not (cranes and cranes:GetAttribute("SewerEntranceLifted") or tick() - now > 5) then
                                continue
                            end
                            break
                        end
task.wait(2.6)
                    end

                    return "Lift the crane over the sewer"
                end

                return "The sewers only open at night", true
            end,
        }

        tbl9[20] = {
            Island = "Jungle",
            Name = "The Thieving Monkey",
            RetryDelay = 600,
            Run = function(arg)
                local v11 = GetHiddenState("The Thieving Monkey", function(arg2, arg3, footprints, arg4)
                    if arg3 == "Footprints" then
                        footprints = type(footprints) == "table" and footprints or nil
                        arg2.footprints = footprints
                    elseif arg3 == "HatState" then
                        arg2.ownsHat = footprints == true

                        if arg2.ownsHat then
                            arg2.pickup = nil
                        end
                    elseif arg3 == "HatDropped" then
                        local position = typeof(footprints) == "CFrame" and footprints.Position
                        local flag

                        if position then
                            flag = position
                        else
                            flag = typeof(footprints) == "Vector3" and footprints
                        end

                        arg2.pickup = flag or typeof(arg4) == "CFrame" and arg4.Position or typeof(arg4) == "Vector3" and arg4 or nil
                        arg2.dropped = tick()
                    elseif arg3 == "ClearHatPickup" then
                        arg2.pickup = nil
                    elseif arg3 == "MonkeyFalling" then
                        arg2.monkey = typeof(footprints) == "Instance" and footprints or arg2.monkey
                        arg2.landed = tick()
                    elseif arg3 == "MonkeyLanded" then
                        arg2.landed = tick()
                    elseif arg3 == "MonkeyRetreat" or arg3 == "MonkeyDefeated" then
                        arg2.landed = nil
                    end
                end)

                local flag = not v11.landed and not v11.pickup

                if flag then
                    flag = tick() - (v11.initialized or 0) > 30
                end

                if flag then
                    v11.initialized = tick()
                    arg:FireServer("Initialize")
                    task.wait(1)
                end

                if v11.ownsHat or localPlayer.Backpack:FindFirstChild("Adventurer's Hat") or localPlayer.Character:FindFirstChild("Adventurer's Hat") then
                    v11.pickup = nil

                    if HiddenSettle((GetNpcPosition("Adventurer") or Vector3.new(-1680, 48, 175)) + Vector3.new(0, 1.5, 4), 8) then
                        arg:FireServer("ReturnHat")
                        task.wait(1)

                        if not arg.Completed then
                            pcall(TalkHiddenNpc, "Adventurer", { "Return the hat", "You're welcome." })
                        end

                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Return the hat to the Adventurer"
                end

                local adventurerSHat = workspace._WorldOrigin:FindFirstChild("Adventurer's Hat")
                local handle = adventurerSHat and adventurerSHat:FindFirstChild("Handle")

                if handle then
                    v11.pickup = v11.pickup or handle.Position
                end

                if v11.pickup then
                    local position = handle and handle.Position or v11.pickup

                    if HiddenGoTo(position + Vector3.new(0, 2, 0), 8) then
                        HiddenHold(CFrame.new(position + Vector3.new(0, 2, 0)))
                        handle = handle and handle:FindFirstChildOfClass("ProximityPrompt")

                        if handle and handle.Enabled then
                            pcall(fireproximityprompt, handle)
                        else
                            arg:FireServer("ClaimHat")
                        end

                        task.wait(1)
                    end

                    local flag2 = not adventurerSHat

                    if flag2 then
                        flag2 = tick() - (v11.dropped or 0) > 20
                    end

                    if flag2 then
                        v11.pickup = nil
                    end

                    return "Pick up the Adventurer's Hat"
                end

                local v12 = nil

                for _, child in ipairs(workspace.Enemies:GetChildren()) do
                    local flag2 = child.Name == "Monkey"

                    if flag2 then
                        local name_ = localPlayer.Name
                        flag2 = child:GetAttribute("LocalEnemy") == name_
                    end

                    if flag2 then
                        v12 = child
                        break
                    else
                        v12 = nil
                    end
                end

                local humanoidRootPart = v12 and v12:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart and v11.landed then
                    HiddenEvent.stallGrace = tick() + 5

                    if HiddenGoTo(humanoidRootPart.Position + Vector3.new(0, 2, 4), 12) then
                        HiddenHold(humanoidRootPart.CFrame * CFrame.new(0, 2, 4))
                        EquipHiddenWeapon("Melee")

                        if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
                            HiddenEvent.lastHit = os.clock()
                            HiddenModules.RegisterAttack:FireServer(0.3)
                            HiddenModules.RegisterHit:FireServer(humanoidRootPart, { { v12, humanoidRootPart } })
                        end
                    end

                    return "Catch the thieving monkey"
                end

                if not v11.footprints then
                    return "Waiting for the monkey to steal the hat", true
                end
                local vector = Vector3.zero
                local n = 0

                for _, footprint in pairs(v11.footprints) do
                    if typeof(footprint) == "CFrame" then
                        vector += footprint.Position
                        n += 1
                    end
                end

                local position = n > 0 and vector / n or localPlayer.Character:GetPivot().Position
                local v13 = nil
                local v14 = nil

                for _, v15 in ipairs(game:GetService("CollectionService"):GetTagged("ValidMonkeyTree")) do
                    local magnitude = (v15:GetPivot().Position - position).Magnitude

                    if not v13 or magnitude < v13 then
                        v13 = magnitude
                        v14 = v15
                    end
                end

                local v15 = ipairs
                local descendants = v14 and HiddenGetDescendantsCached(v14) or {}
                local v16 = nil

                for _, descendant in v15(descendants) do
                    if descendant.Name == "Leaves" and descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
                        if not v16 or (descendant.Position - position).Magnitude < (v16.Position - position).Magnitude then
                            v16 = descendant
                        end
                    end
                end

                if v16 then
                    if HiddenGoTo(v16.Position + Vector3.new(0, 0, 6), 10) then
                        HiddenHold(CFrame.new(v16.Position + Vector3.new(0, 0, 6)))
                        HitHiddenPart(v16)
                    end

                    return "Follow the footprints and shake the tree"
                end

                if v14 and HitHiddenTriggers({ v14 }) then
                    return "Follow the footprints and shake the tree"
                end
                return "Follow the monkey footprints", true
            end,
        }

        tbl9[21] = {
            Island = "Underwater City",
            Name = "Fishman Karate",
            Run = function(arg)
                if arg:InvokeServer("Initialize") == true then
                    arg:InvokeServer("Complete")
                    HiddenEvent.checked = 0
                    task.wait(2)
                    return "Bend the light for the Water Kung Fu Teacher"
                end

                return "Waiting for the sealed door", true
            end,
        }

        tbl9[22] = {
            Island = "Underwater City",
            Name = "Beyond the Bubble",
            Run = function(arg)
                local v11 = FindHiddenEnemy({ "Evil Wraith" }, Vector3.new(61696, 532, -1420), 400)
                if v11 then
                    KillHiddenEnemy(v11)
                    return "Clear the evil from the cavern"
                end
                local v12 = game:GetService("CollectionService"):GetTagged("CursedChest")[1]

                if v12 then
                    local isBasePart = v12:IsA("BasePart") and v12 or v12:FindFirstChildWhichIsA("BasePart", true)

                    if isBasePart and HiddenSettle(isBasePart.Position + Vector3.new(0, 3, 0), 9) then
                        arg:InvokeServer("OpenChest")
                        HiddenEvent.checked = 0
                        task.wait(2)
                    end

                    return "Open the cursed chest"
                end

                HiddenGoTo(Vector3.new(61696, 532, -1420), 30)
                return "Ride the bubble to the cavern", localPlayer:DistanceFromCharacter(Vector3.new(61696, 532, -1420)) < 40
            end,
        }

        tbl9[23] = {
            Island = "Magma Village",
            Name = "Evil Slimes",
            Run = function()
                local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
                bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("SlimeGeyser")
                if not bonusMomentLocations then
                    return "Waiting for the slime geyser", true
                end
                local position = bonusMomentLocations:GetPivot().Position
                local v11 = nil

                for _, child in ipairs(workspace.Enemies:GetChildren()) do
                    if string.find(child.Name, "Slime") and IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 400 then
                        v11 = child
                        break
                    else
                        v11 = nil
                    end
                end

                if v11 then
                    KillHiddenEnemy(v11)
                    return "Defeat the Evil Slimes"
                end
                local tbl10 = {}

                for _, descendant in ipairs(HiddenGetDescendantsCached(bonusMomentLocations)) do
                    if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
                        table.insert(tbl10, descendant)
                    end
                end

                if #tbl10 == 0 then
                    return "Waiting for the slime geyser", true
                end

                table.sort(tbl10, function(arg, arg2)
                    return localPlayer:DistanceFromCharacter(arg.Position) < localPlayer:DistanceFromCharacter(arg2.Position)
                end)

                HitHiddenPart(tbl10[1])
                return "Smash the strange geyser"
            end,
        }

        tbl9[24] = {
            Island = "Sky",
            Name = "Unexpected Guest",
            RetryDelay = 600,
            Run = function(arg)
                local v11 = GetHiddenState("Unexpected Guest", function(arg2, arg3)
                    if arg3 == "Cleared" then
                        arg2.cleared = true
                    elseif arg3 == "VaultGuards" or arg3 == "ArchOpen" then
                        arg2.guards = true
                    elseif arg3 == "AmbushCleared" then
                        arg2.ambushCleared = true
                    elseif arg3 == "VaultOpened" then
                        arg2.vaultOpened = true
                    elseif arg3 == "DoorSealed" or arg3 == "Occupants" then
                        arg2.cleared = nil
                        arg2.guards = nil
                        arg2.ambushCleared = nil
                        arg2.vaultOpened = nil
                    end
                end)

                local skyCastle = workspace.Map.Sky:FindFirstChild("SkyCastle")
                if not skyCastle or not arg.Active then
                    return "Waiting for strangers at the castle", true
                end
                local skyInterior = skyCastle:FindFirstChild("SkyInterior")
                local vault = skyInterior and skyInterior:FindFirstChild("Vault")

                if v11.vaultOpened then
                    local angelicVaultChest = workspace:FindFirstChild("AngelicVaultChest")
                    angelicVaultChest = angelicVaultChest and angelicVaultChest:GetPivot().Position or vault and vault:GetPivot().Position

                    if angelicVaultChest and HiddenSettle(angelicVaultChest + Vector3.new(0, 3, 5), 10) then
                        arg:InvokeServer("TakeChest")
                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Take the vault treasure"
                end

                local position = skyCastle:GetPivot().Position

                for _, child in ipairs(workspace.Enemies:GetChildren()) do
                    if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 350 then
                        KillHiddenEnemy(child)
                        return "Clear out the castle intruders"
                    end
                end

                if v11.code and v11.ambushCleared and vault then
                    if HiddenSettle(vault:GetPivot().Position + Vector3.new(0, 3, 6), 12) then
                        arg:InvokeServer("VaultCodes")
                        arg:InvokeServer("TryCode", v11.code)
                        task.wait(1.5)
                    end

                    return "Open the Angelic Vault (" .. v11.code .. ")"
                end

                skyInterior = skyInterior and skyInterior:FindFirstChild("Letter")

                if skyInterior and not v11.code then
                    if HiddenSettle(skyInterior.Position + Vector3.new(0, 3, 3), 8) then
                        local response = arg:InvokeServer("ReadLetter")
                        v11.code = type(response) == "string" and response or nil
                        task.wait(1)
                    end

                    return "Read the crumpled letter"
                end

                if v11.code and not v11.guards then
                    arg:FireServer("CutsceneDone")
                    arg:FireServer("GuardsOut")
                    task.wait(2)
                    return "Wait for the vault guards"
                end

                local secretDoor = skyCastle:FindFirstChild("SecretDoor")

                if secretDoor and v11.cleared then
                    local n = 0
                    local v12 = nil

                    for _, descendant in ipairs(HiddenGetDescendantsCached(secretDoor)) do
                        if descendant:IsA("BasePart") and descendant.Size.X * descendant.Size.Y * descendant.Size.Z > n then
                            n = descendant.Size.X * descendant.Size.Y * descendant.Size.Z
                            v12 = descendant
                        end
                    end

                    if v12 and HiddenSettle(v12.Position + Vector3.new(0, 0, 4), 10) then
                        arg:FireServer("BreakDoor")
                        task.wait(1.5)
                    end

                    return "Break the secret door"
                end

                HiddenGoTo(position + Vector3.new(0, 20, 0), 60)
                return "Search the castle", true
            end,
        }

        tbl9[25] = {
            Island = "Sky",
            Name = "The Clown's Jewels",
            RetryDelay = 600,
            Run = function(arg)
                local v11 = GetHiddenState("The Clown's Jewels", function(arg2, arg3, arg4, arg5)
                    if arg3 == "CloudStruck" then
                        arg2.chest = typeof(arg5) == "CFrame" and arg5.Position or nil
                        arg2.provoked = nil
                        arg2.ready = nil
                    elseif arg3 == "Restore" then
                        arg2.chest = typeof(arg4) == "CFrame" and arg4.Position or arg2.chest
                    elseif arg3 == "ChestReady" then
                        arg2.ready = typeof(arg4) == "CFrame" and arg4.Position or nil
                    elseif arg3 == "Reset" or arg3 == "Setup" then
                        arg2.chest = nil
                        arg2.ready = nil
                        arg2.provoked = nil
                    end
                end)

                if v11.ready then
                    if HiddenGoTo(v11.ready + Vector3.new(0, 3, 0), 4) then
                        arg:FireServer("Collect")
                        v11.ready = nil
                        HiddenEvent.checked = 0
                        task.wait(1)
                    end

                    return "Collect the Skylands treasure"
                end

                for _, v12 in ipairs(game:GetService("CollectionService"):GetTagged("ClownJewelsGuard")) do
                    local name_ = localPlayer.Name
                    if v12:GetAttribute("LocalEnemy") == name_ and IsHiddenTarget(v12) then
                        KillHiddenEnemy(v12)
                        return "Defeat the Sky Bandits"
                    end
                end

                if v11.chest and localPlayer:DistanceFromCharacter(v11.chest) <= 25 then
                    if workspace:FindFirstChild("ClownJewelsLockedChest") or workspace:FindFirstChild("ClownJewelsChest") then
                        v11.missing = nil
                    else
                        v11.missing = v11.missing or tick()
                        local missing = v11.missing

                        if tick() - missing > 8 then
                            v11.chest = nil
                            v11.missing = nil
                            v11.provoked = nil
                        end
                    end
                end

                if v11.chest then
                    local flag = HiddenSettle(v11.chest + Vector3.new(0, 3, 6), 12)

                    if flag then
                        flag = tick() - (v11.provoked or 0) > 15
                    end

                    if flag then
                        v11.provoked = tick()
                        arg:FireServer("Provoke")
                        task.wait(1)
                        arg:FireServer("BeginFight")
                    end

                    return "Claim the chained chest"
                end

                if not arg.Active then
                    return "The treasure clouds are quiet", true
                end
                local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
                local v12 = FindTaggedPartIn(persistentParts and persistentParts:FindFirstChild("ClownJewelsClouds"))
                if v12 then
                    HitHiddenPart(v12)
                    return "Break the treasure cloud"
                end
                return "Waiting for the treasure cloud", true
            end,
        }

        tbl9[26] = {
            Island = "Sky",
            Name = "Electric Fighting Teacher",
            Run = function()
                local v11 = GetChargedClouds()
                local electro = HiddenEvent.electro
                local flag = not electro
                local flag2

                if flag then
                    flag2 = flag
                else
                    local time_ = electro.time
                    flag2 = tick() - time_ > 5
                end

                if flag2 then
                    electro = { time = tick(), state = CommF:InvokeServer("ElectroQuestState") }
                    HiddenEvent.electro = electro
                end

                local vector = GetNpcPosition("Mad Scientist") or Vector3.new(-4628.9, 12, -355.7)

                if electro.state == 4 then
                    if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
                        if CommF:InvokeServer("DeliverLightningBolt") ~= 1 then
                            CommF:InvokeServer("BuyElectro")
                        end

                        HiddenEvent.electro = nil
                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Bring the Lightning Bolt to the Mad Scientist"
                end

                if electro.state ~= 1 and electro.state ~= 2 then
                    if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
                        CommF:InvokeServer("AcceptElectroQuest")
                        HiddenEvent.electro = nil
                        task.wait(1)
                    end

                    return "Ask the Mad Scientist about Electric"
                end

                for k, v12 in pairs(v11) do
                    local M1HitRegistry = nil

                    for _, v13 in ipairs(v12) do
                        if v13.Parent and v13:HasTag("M1HitRegistry") then
                            M1HitRegistry = v13
                            break
                        else
                            M1HitRegistry = nil
                        end
                    end

                    M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k

                    if M1HitRegistry then
                        HitHiddenPart(M1HitRegistry)
                        HiddenEvent.electro.time = tick() - 4
                        return "Strike the charged storm cloud"
                    end

                    v11[k] = nil
                end

                HiddenGoTo(Vector3.new(-5025, 820, -640), 200)
                return "Look for a charged storm cloud", true
            end,
        }

        tbl9[27] = {
            Island = "Fountain",
            Name = "Fountain Pipe Repair",
            Run = function(arg)
                local fountainPipeRepairState = arg.MiscData._fountainPipeRepairState
                local fountainPipeNodes = workspace._WorldOrigin:FindFirstChild("FountainPipeNodes")
                if not fountainPipeRepairState or not fountainPipeNodes or not fountainPipeRepairState.pipes then
                    return "Waiting for the fountain pipes", true
                end

                if not fountainPipeRepairState.fullyRepaired then
                    for _, child in ipairs(fountainPipeNodes:GetChildren()) do
                        local attribute = child:GetAttribute("FountainPipeRepairId")
                        local v11 = attribute and fountainPipeRepairState.pipes[attribute]
                        if v11 and v11.currentSteps ~= 0 then
                            HitHiddenPart(child)
                            return "Rotate " .. attribute .. " (" .. fountainPipeRepairState.repairedCount .. "/" .. fountainPipeRepairState.totalPipes .. ")"
                        end
                    end

                    return "Waiting for the water to flow", true
                end

                local boat = fountainPipeRepairState.boat
                boat = boat and boat:FindFirstChild("FakeVehicleSeat")

                if boat and HiddenSettle(boat.Position + Vector3.new(0, 3, 0), 5) then
                    arg:InvokeServer("TurnIn")
                    HiddenEvent.checked = 0
                    task.wait(3)
                end

                return "Launch the stuck ship"
            end,
        }

        tbl9[28] = {
            Island = "Colosseum",
            Name = "King's Apprentice",
            Run = function(arg)
                local vector = GetNpcPosition("Colosseum Emperor") or Vector3.new(-1846.5, 90, -3333.6)
                local kingSApprentice = workspace:FindFirstChild("King's Apprentice")

                if arg.Progress == 1 then
                    if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
                        arg:FireServer("Report")
                        task.wait(1.5)
                        HiddenEvent.checked = 0
                    end

                    return "Report to the Emperor"
                end

                local v11 = kingSApprentice and FindHiddenEnemy({"Gladiator",
                    "Upgraded Gladiator",
                    "Supreme Gladiator"
                }, kingSApprentice.StartMatchHitbox.Position, 250)
                if v11 then
                    KillHiddenEnemy(v11)
                    return "Defeat the gladiator waves"
                end

                if not arg.Active then
                    if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
                        arg:FireServer("Interact")
                        task.wait(1.5)
                    end

                    return "Accept the Emperor's challenge"
                end

                if kingSApprentice and HiddenSettle(kingSApprentice.StartMatchHitbox.Position + Vector3.new(0, 3, 0), 6) then
                    if tick() - (HiddenEvent.matchStarted or 0) > 20 then
                        HiddenEvent.matchStarted = tick()
                        arg:FireServer("StartMatch")
                    end
                end

                return "Step into the arena"
            end,
        }

        tbl9[29] = {
            Island = "Colosseum",
            Name = "Legendary Creator Statues",
            RetryDelay = 1800,
            Precheck = function()
                if not GetHiddenFruitM1() then
                    local v11, v12 = EnsureHiddenFruit("Legendary Creator Statues")
                    if not v11 then
                        NotifyHiddenFruitM1("Legendary Creator Statues")
                        return false, v12 or "needs an eaten Blox Fruit with M1 for the Fruit statue"
                    end
                end

                return true
            end,
            Run = function()
                local podiumModels = workspace.Map.Colosseum:FindFirstChild("PodiumModels")
                if not podiumModels then
                    return "Waiting for the statues", true
                end

                local v11 = GetHiddenState("Legendary Creator Statues", function(arg, arg2, arg3)
                    if typeof(arg3) == "Instance" then
                        arg3 = arg3.Name
                    end

                    if arg2 == "PodiumLit" then
                        arg[arg3] = true
                    elseif arg2 == "PodiumHit" then
                        arg.seen = arg.seen or {}
                        arg.seen[arg3] = (arg.seen[arg3] or 0) + 1
                    elseif arg2 == "PodiumWrong" or arg2 == "Loaded" or arg2 == "Completed" then
                        for _, v11 in ipairs({ "Melee", "Sword", "Fruit", "Gun" }) do
                            arg[v11] = nil
                        end

                        arg.seen = nil
                        arg.tries = nil
                    end
                end)

                for _, v12 in ipairs({ "Sword", "Fruit", "Melee", "Gun" }) do
                    local podiumTouchBox = podiumModels:FindFirstChild(v12)
                    podiumTouchBox = podiumTouchBox and podiumTouchBox:FindFirstChild("PodiumTouchBox")

                    if podiumTouchBox and not v11[v12] then
                        if localPlayer:DistanceFromCharacter(podiumTouchBox.Position) > 12 then
                            HiddenMove(podiumTouchBox.CFrame * CFrame.new(0, 3, 9))
                        else
                            if not HiddenSettle((podiumTouchBox.CFrame * CFrame.new(0, 3, 6)).Position, 10) then
                                return "Go to the " .. v12 .. " statue"
                            end

                            if v12 == "Fruit" then
                                if not GetHiddenFruitM1() then
                                    EnsureHiddenFruit("the Fruit statue")
                                end

                                if not GetHiddenFruitM1() or not EquipHiddenWeapon("Blox Fruit") then
                                    NotifyHiddenFruitM1("the Fruit statue")
                                    HiddenEvent.skipped["Legendary Creator Statues"] = tick() + 1800
                                    return "Need a Blox Fruit with M1 for the Fruit statue", true
                                end

                                UseHiddenSkillAt(podiumTouchBox)
                            elseif v12 == "Gun" then
                                if not ShootHiddenGunAt(podiumTouchBox) then
                                    return "Getting a gun for the Gun statue"
                                end
                            else
                                if not EquipHiddenWeapon(v12) then
                                    return "Need a " .. v12 .. " weapon", true
                                end

                                if os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
                                    HiddenEvent.lastHit = os.clock()
                                    HiddenModules.RegisterAttack:FireServer(0.3)
                                    HiddenModules.RegisterHit:FireServer(podiumTouchBox)
                                    v11.tries = v11.tries or {}
                                    v11.tries[v12] = (v11.tries[v12] or 0) + 1
                                    local flag = v11.tries[v12] >= 10

                                    if flag then
                                        flag = not (v11.seen and v11.seen[v12])
                                    end

                                    if flag then
                                        v11[v12] = true
                                    end
                                end
                            end
                        end

                        return "Power the " .. v12 .. " statue"
                    end
                end

                HiddenEvent.checked = 0
                return "Waiting for the statues to answer", true
            end,
        }

        tbl9[30] = {
            Island = "Marine Fortress",
            Name = "Fortress Flagpole",
            Run = function(arg)
                local v11 = GetHiddenState("Fortress Flagpole", function(arg2, arg3, arg4, arg5, arg6, arg7)
                    if arg3 == "Setup" then
                        arg2.flag = typeof(arg4) == "CFrame" and arg4.Position or arg2.flag
                        arg2.rope = typeof(arg5) == "CFrame" and arg5.Position or arg2.rope
                        arg2.hasRope = arg7 == true
                        arg2.time = tick()
                    elseif arg3 == "Started" then
                        arg2.rope = typeof(arg4) == "CFrame" and arg4.Position or arg2.rope
                    elseif arg3 == "RopeTaken" then
                        arg2.hasRope = true
                    end
                end)

                local flag = not v11.time

                if not flag then
                    local time_ = v11.time
                    flag = tick() - time_ > 20
                end

                if flag then
                    v11.time = tick()
                    arg:FireServer("Init")
                    task.wait(1.5)
                    return "Check the flagpole"
                end

                if v11.hasRope and v11.flag then
                    if HiddenSettle(v11.flag + Vector3.new(0, 3, 0), 3) then
                        SetHiddenStep("Raise the flag and dodge the cannons")
                        HoistHiddenFlag(arg, v11.flag + Vector3.new(0, 3, 0))
                        v11.time = nil
                    end

                    return "Raise the flag and dodge the cannons"
                end

                if not arg.Active or not v11.rope then
                    local Parlus = GetNpcPosition("Parlus")

                    if Parlus and HiddenSettle(Parlus + Vector3.new(0, 1.5, 3), 8) then
                        arg:FireServer("Start")
                        task.wait(1.5)
                    end

                    return "Talk to Parlus"
                end

                if HiddenSettle(v11.rope + Vector3.new(0, 3, 0), 6) then
                    arg:FireServer("TakeRope")
                    task.wait(1.5)
                    v11.time = nil
                end

                return "Take the hidden rope"
            end,
        }

        tbl9[31] = {
            Island = "Frozen Village",
            Name = "Breaking the Ice",
            Run = function()
                local iceberg = workspace:FindFirstChild("Iceberg")
                iceberg = iceberg and iceberg:FindFirstChild("IceRock")
                if not iceberg then
                    return "Waiting for the frozen teacher", true
                end
                HitHiddenPart(iceberg)
                return "Break the ice around the Ability Teacher"
            end,
        }

        tbl9[32] = {
            Island = "Middle Town",
            Name = "Early Access",
            RetryDelay = 600,
            Run = function(arg)
                local earlyAccess = HiddenEvent.earlyAccess
                local flag = not earlyAccess

                if not flag then
                    local time_ = earlyAccess.time
                    flag = tick() - time_ > 8
                end

                if flag then
                    earlyAccess = {
                        time = tick(),
                        available = arg:InvokeServer("IsAvailable") == true,
                        stage = arg:InvokeServer("GetState"),
                    }

                    HiddenEvent.earlyAccess = earlyAccess
                end

                local n = tonumber(earlyAccess.stage) or 0

                local function fn(arg2, ...)
                    if not HiddenSettle(arg2, 8) then
                        return
                    end

                    for _, v11 in ipairs({ ... }) do
                        local response, v12 = arg:InvokeServer(v11)

                        if type(v12) == "number" then
                            earlyAccess.stage = v12
                        end

                        task.wait(0.5)
                    end

                    earlyAccess.time = 0
                end

                local robotmegaSuperfan = workspace.NPCs:FindFirstChild("robotmega superfan")
                robotmegaSuperfan = robotmegaSuperfan and robotmegaSuperfan:GetPivot().Position + Vector3.new(0, 1.5, 3) or Vector3.new(-1044.5, 26, 1683)

                if n == 0 then
                    if not earlyAccess.available then
                        return "DevBros are not visiting Middle Town now", true
                    end
                    fn(robotmegaSuperfan, "InteractQuestGiver", "AcceptQuest")
                    return "Talk to robotmega superfan"
                end

                if n == 1 then
                    local earlyAccessBonusMomentAssets = workspace._WorldOrigin:FindFirstChild("EarlyAccessBonusMomentAssets")
                    earlyAccessBonusMomentAssets = earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets:FindFirstChild("KeySpot")
                    fn(earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets.Position + Vector3.new(0, 3, 0) or Vector3.new(-1052, 13, 1781), "CollectKey")
                    return "Find the Rear Door Key"
                end

                if n == 2 then
                    fn(Vector3.new(-1091.8, 14, 1806), "InteractMansionDoor")
                    return "Open the rear door"
                end

                if n == 3 then
                    HiddenEvent.infiltration = HiddenEvent.infiltration or tick()
                    local infiltration = HiddenEvent.infiltration

                    if tick() - infiltration > 9 then
                        HiddenEvent.infiltration = nil
                        fn(localPlayer.Character:GetPivot().Position, "FinishInfiltration")
                    end

                    return "Sneak into the dev room"
                end

                if n == 4 then
                    fn(robotmegaSuperfan, "InteractQuestGiver", "ClaimReward")
                    return "Report to robotmega superfan"
                end
                return "Waiting for Early Access", true
            end,
        }

        tbl9[33] = {
            Island = "Middle Town",
            Name = "Lookout",
            RetryDelay = 1200,
            Run = function(arg)
                local lookout = HiddenEvent.lookout
                local flag = not lookout

                if not flag then
                    local time_ = lookout.time
                    flag = tick() - time_ > 10
                end

                if flag then
                    local response = arg:InvokeServer("GetProgress")
                    lookout = { time = tick(), progress = type(response) == "table" and response or nil }
                    HiddenEvent.lookout = lookout
                end

                local progress = lookout.progress
                if not progress then
                    return "Waiting for Experienced Captain", true
                end

                if progress.Unlocked then
                    local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")
                    if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
                        HiddenEvent.lookout = nil
                        return RunHiddenLookout(arg)
                    end
                    return "Go to the Experienced Captain for lookout duty"
                end

                if (progress.SecondsRemaining or 0) > 0 then
                    local time_ = lookout.time
                    local n = progress.SecondsRemaining - tick() - time_

                    if n > 300 then
                        HiddenEvent.retryOverride = HiddenEvent.retryOverride or {}
                        HiddenEvent.retryOverride.Lookout = n - 60
                    end

                    return "Captain needs time (" .. FormatMagnetTime(math.max(0, n)) .. ")", n > 300
                end

                local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")

                if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
                    arg:InvokeServer("AdvanceIntroduction")
                    HiddenEvent.lookout = nil
                    task.wait(1)
                end

                return "Talk to Experienced Captain (" .. (progress.IntroVisits or 0) .. "/3)"
            end,
        }

        tbl9[34] = {
            Island = "Middle Town",
            Name = "X Marks The Spot",
            Run = function(arg)
                local v11 = GetHiddenState("X Marks The Spot", function(arg2, arg3, stage, arg4, arg5, arg6, arg7)
                    if arg3 == "State" then
                        arg2.stage = stage
                        arg2.target = typeof(arg4) == "CFrame" and arg4.Position or nil
                        arg2.piece = typeof(arg7) == "CFrame" and arg7.Position or nil
                    elseif arg3 == "Setup" or arg3 == "MapDropped" then
                        stage = arg3 == "Setup" and stage or arg4
                        arg2.pickup = typeof(stage) == "CFrame" and stage.Position or arg2.pickup
                    end
                end)

                local flag = not v11.stage

                if not flag then
                    flag = tick() - (v11.initialized or 0) > 60
                end

                if flag then
                    v11.initialized = tick()
                    arg:FireServer("Initialize")
                    task.wait(1.5)
                    return "Read treasure map state"
                end

                if v11.stage == "Tree" then
                    local v12 = FindTaggedPartIn(workspace.Map:FindFirstChild("Town"))

                    if v12 then
                        HitHiddenPart(v12)
                    end

                    return "Shake the tree for the map"
                end
if v11.stage == "Pickup" and v11.pickup then
                    if HiddenSettle(v11.pickup + Vector3.new(0, 2, 0), 6) then
                        arg:FireServer("PickupMap")
                        task.wait(1.5)
                    end

                    return "Pick up Treasure Map"
                end

                if v11.stage == "Map" and v11.piece then
                    if HiddenSettle(v11.piece + Vector3.new(0, 2, 0), 6) then
                        arg:FireServer("CollectCheckpoint")
                        task.wait(1.5)
                    end

                    return "Collect broken map piece"
                end

                if v11.stage == "Dig" and v11.target then
                    local v12 = FindTaggedPartNear(v11.target, 4)

                    if v12 then
                        HitHiddenPart(v12)
                    else
                        HiddenGoTo(v11.target + Vector3.new(0, 3, 5), 6)
                    end

                    return "Dig at the X"
                end

                if v11.stage == "Chest" then
                    local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
                    persistentParts = persistentParts and persistentParts:FindFirstChild("Buried Treasure")
                    local openPrompt = persistentParts and persistentParts:FindFirstChild("OpenPrompt", true)

                    if openPrompt and HiddenSettle(openPrompt.Parent.Position + Vector3.new(0, 2, 3), 6) then
                        fireproximityprompt(openPrompt)
                        task.wait(1.5)
                    end

                    return "Open Buried Treasure"
                end

                if v11.stage == "Enemies" then
                    local v12 = FindHiddenEnemy({ "Desert Skeleton" }, v11.target or localPlayer.Character:GetPivot().Position, 300)

                    if v12 then
                        KillHiddenEnemy(v12)
                    end

                    return "Defeat treasure guards"
                end

                return "Waiting for treasure", true
            end,
        }

        tbl9[35] = {
            Island = "Pirate Village",
            Name = "Windmill Maintenance",
            Run = function()
                local windmillRig = workspace.Map.Pirate:FindFirstChild("WindmillRig")
                windmillRig = windmillRig and windmillRig:FindFirstChild("Windmill_rig")
                if not windmillRig then
                    return "Waiting for windmill", true
                end

                if not EquipHiddenWeapon("Sword") then
                    return "Need a sword to cut the ropes", true
                end

                if not HiddenEvent.windmill then
                    HiddenEvent.windmill = { cut = {} }

                    HiddenEvent.windmill.connection = ListenHiddenMoment("Windmill Maintenance", function(arg, arg2)
                        if arg == "RopeCut" then
                            HiddenEvent.windmill.cut[arg2] = true
                        end
                    end)
                end

                for i_ = 1, 5 do
                    local v11 = windmillRig:FindFirstChild("Rope" .. i_ .. "A")

                    if v11 and not HiddenEvent.windmill.cut["Rope" .. i_] and v11.Transparency < 1 then
                        if localPlayer:DistanceFromCharacter(v11.Position) > 12 then
                            HiddenMove(v11.CFrame * CFrame.new(0, 0, 5))
                        elseif os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
                            HiddenEvent.lastHit = os.clock()
                            HiddenModules.RegisterAttack:FireServer(0.3)
                            HiddenModules.RegisterHit:FireServer(v11)
                        end

                        return "Cut windmill rope " .. i_ .. "/5"
                    end
                end

                return "Waiting for windmill to spin", true
            end,
        }

        tbl9[36] = {
            Island = "Jungle",
            Name = "Zipline Repair",
            Run = function(arg)
                local zipline = HiddenEvent.zipline
                local flag = not zipline

                if not flag then
                    local time_ = zipline.time
                    flag = tick() - time_ > 30
                end

                if flag then
                    local v11 = nil

                    v11 = ListenHiddenMoment("Zipline Repair", function(arg2, arg3, arg4, arg5, arg6, arg7, arg8)
                        if arg2 == "Setup" and typeof(arg3) == "CFrame" then
                            HiddenEvent.zipline = { time = tick(), pickup = arg3.Position, target = arg7, source = arg8 }
                            v11:Disconnect()
                        end
                    end)

                    arg:FireServer("Initialize")
                    task.wait(2)

                    if v11.Connected then
                        v11:Disconnect()
                    end

                    return "Locate grappling hook"
                end

                local character = localPlayer.Character
                local grapplingHook = character:FindFirstChild("Grappling Hook") or localPlayer.Backpack:FindFirstChild("Grappling Hook")

                if not grapplingHook then
                    if HiddenSettle(zipline.pickup + Vector3.new(0, 2, 0), 6) then
                        arg:FireServer("PickupTool")
                        task.wait(1.5)
                    end

                    return "Pick up grappling hook"
                end

                if HiddenSettle(zipline.source + Vector3.new(0, 4, 0), 6) then
                    if grapplingHook.Parent ~= character then
                        character.Humanoid:EquipTool(grapplingHook)
                        task.wait(0.5)
                    end

                    local position = character.HumanoidRootPart.Position
                    local target = zipline.target
                    local v11 = require(ReplicatedStorage.Util.Trajectory).getArcAim(position, target)
                    arg:InvokeServer("Throw", "Grappling Hook", v11)
                    HiddenEvent.checked = 0
                    task.wait(2)
                end

                return "Throw hook to the zipline"
            end,
        }

        tbl9[37] = {
            Island = "Desert",
            Name = "Archaeologist's Tablet",
            Run = function()
                local archaeologistSTablet = workspace:FindFirstChild("Archaeologist's Tablet")
                if not archaeologistSTablet then
                    return "Waiting for tablet", true
                end

                for _, child in ipairs(archaeologistSTablet.Pillars:GetChildren()) do
                    local attribute = child:GetAttribute("NumHits") or 0
                    if attribute < 3 then
                        HitHiddenPart(child:FindFirstChild("SandLayer" .. attribute + 1) or child.SandLayer3)
                        return "Clear sand " .. child.Name .. " (" .. attribute .. "/3)"
                    end
                end

                return "Waiting for completion", true
            end,
        }

        tbl9[38] = {
            Island = "Desert",
            Name = "Rescue Hasan",
            RetryDelay = 600,
            Run = function(arg)
                local hasan = workspace.NPCs:FindFirstChild("Hasan")
                local position = hasan and hasan:GetPivot().Position or Vector3.new(1308, 23, 4492)

                if (arg.Progress or 0) >= 1 then
                    hasan = hasan and HiddenSettle(position + Vector3.new(0, 1.5, 4), 10)

                    if hasan then
                        arg:FireServer("Interact")
                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Talk to Hasan"
                end

                local v11 = FindHiddenEnemy({ "Desert Skeleton" }, Vector3.new(1300, 15, 4460), 250)

                if v11 then
                    HiddenEvent.farmHeight = 25
                    KillHiddenEnemy(v11)
                    HiddenEvent.farmHeight = nil
                    HiddenEvent.hasanTries = 0
                    HiddenEvent.waveStarted = tick()
                    return "Kill Desert Skeleton"
                end

                local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
                rescueHasan = rescueHasan and rescueHasan:FindFirstChild("CutsceneTrigger")
                if not rescueHasan then
                    return "Waiting for the pyramid scene", true
                end

                if tick() - (HiddenEvent.hasanHelped or 0) < 90 then
                    HiddenEvent.stallGrace = tick() + 20
                    return "Waiting for Hasan's skeletons to come out of the coffins"
                end
                local flag = (HiddenEvent.hasanTries or 0) >= 2
                local flag2

                if flag then
                    flag2 = (HiddenEvent.hasanTries or 0) < 4
                else
                    flag2 = flag
                end

                if flag2 and hasan then
                    if HiddenSettle(position + Vector3.new(0, 1.5, 4), 10) then
                        arg:FireServer("Interact")
                        HiddenEvent.checked = 0
                        HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
                        task.wait(1.5)
                    end

                    return "Talk to Hasan to claim the reward"
                end

                if (HiddenEvent.hasanTries or 0) >= 4 then
                    HiddenEvent.hasanTries = 0
                    HiddenEvent.skipped["Rescue Hasan"] = tick() + 600
                    HiddenEvent.waiting["Rescue Hasan"] = "Hasan's intro did not start"
                    HiddenEvent.current = nil
                    return "Hasan's intro did not start, trying again later", true
                end

                if not HiddenEvent.hasanEntering then
                    if not HiddenSettle(rescueHasan.Position + Vector3.new(0, 5, 38), 8) then
                        return "Go to the pyramid entrance"
                    end
                    HiddenRelease()
                    StopTweenNow()
                    task.wait(1.5)
                    HiddenEvent.hasanEntering = tick()
                    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(rescueHasan.Position + Vector3.new(0, 4, 0))
                end

                HiddenEvent.stallGrace = tick() + 30
                local v12 = RunHiddenDialogue({ "Help Hasan" }, 14)
                HiddenEvent.hasanEntering = nil

                if v12 then
                    HiddenEvent.hasanHelped = tick()
                    HiddenEvent.hasanTries = 0
                    return "Help Hasan"
                end

                HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
                return "Walk into the pyramid again"
            end,
        }

        tbl9[39] = {
            Island = "Desert",
            Name = "Prickly Harvest",
            Requires = "Sea1/Desert/Rescue Hasan",
            RetryDelay = 900,
            Run = function(arg)
                local desertMerchant = workspace.NPCs:FindFirstChild("Desert Merchant")
                local flag = arg:InvokeServer("TurnInReady") == true

                if flag or not HiddenEvent.cactusStarted then
                    if desertMerchant and HiddenSettle(desertMerchant:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
                        local response = arg:InvokeServer("Interact")
                        HiddenEvent.cactusStarted = response == "StartQuest" or response == "InProgress"
                        if response == "Unavailable" then
                            return "Cacti not blooming yet", true
                        end
                    end

                    return flag and "Turn in Cactus Petals" or "Talk to Desert Merchant"
                end

                local huge = math.huge
                local v11 = nil

                for _, child in ipairs(workspace.Map.Desert.Cacti:GetChildren()) do
                    local trunk = child:FindFirstChild("Trunk")

                    if trunk and trunk:HasTag("M1HitRegistry") then
                        local v12 = localPlayer:DistanceFromCharacter(trunk.Position)

                        if v12 < huge then
                            huge = v12
                            v11 = trunk
                        end
                    end
                end

                if v11 then
                    HitHiddenPart(v11)
                    return "Harvest cactus"
                end
                return "Waiting for cacti", true
            end,
        }

        HiddenQuests = tbl9
    end

    HiddenAnnouncements = {
        { "pirate sails", "Battle Plans" },
        { "drilling", "Magma Ore Extraction" },
        { "bananas", "Banana Tree" },
        { "curious smell", "Chef's Kiss" },
        { "rumbling echoes", "One Last Eruption" },
        { "dark energy", "Frozen Defense" },
        { "alarm has sounded", "Fortress Under Fire" },
        { "bell shimmers", "Echoes Through the Clouds" },
        { "skyland castle", "Unexpected Guest" },
        { "sewer", "Sewer Gangs" },
        { "clouds", "The Clown's Jewels" },
        { "cell", "Lever Jailbreak" },
        { "tavern", "Tavern Brawl" },
        { "snow heavily", "Snowman" },
        { "stands are filling", "Crowd Favorite" },
        { "crowd wants a show", "Crowd Favorite" },
        { "storm brews", "The Tyrant Awakens" },
        { "invaded skylands", "Unexpected Guest" },
        { "water is stirring", "Pearl of the Deep" },
        { "fishman lord has risen", "Pearl of the Deep" },
        { "junkyard", "Fountain Wire Repair" },
        { "magnetized", "Fountain Wire Repair" },
        { "military weaponry", "Fortress Under Fire" },
        { "loud drilling", "Magma Ore Extraction" },
        { "overflowing with bananas", "Banana Tree" },
        { "pirate sails", "Battle Plans" },
        { "fleet will be", "Battle Plans" },
        { "lookouts have spotted", "Battle Plans" },
        { "roar of excitement", "Crowd Favorite" },
        { "light of a full moon", "Sewer Gangs" },
        { "secret cloud", "The Clown's Jewels" },
        { "skylands castle", "Unexpected Guest" },
    }

    HiddenAnnounceDriven = {}

    for _, v6 in ipairs(HiddenAnnouncements) do
        HiddenAnnounceDriven[v6[2]] = true
    end

    HiddenRemoteChecks = {
        ["Crowd Favorite"] = function()
            return workspace:FindFirstChild("Ring") ~= nil
        end,
        ["Archaeologist's Tablet"] = function()
            return workspace:FindFirstChild("Archaeologist's Tablet") ~= nil
        end,
        ["Breaking the Ice"] = function()
            local iceberg = workspace:FindFirstChild("Iceberg")
            return iceberg ~= nil and iceberg:FindFirstChild("IceRock") ~= nil
        end,
        ["Rescue Hasan"] = function()
            local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
            return rescueHasan ~= nil and rescueHasan:FindFirstChild("CutsceneTrigger") ~= nil
        end,
        ["Battle Plans"] = function()
            local v6 = GetHiddenIsland("Marine Fortress")
            return v6 ~= nil and #ListHiddenRaidShips(v6.World.Position) > 0
        end,
    }

    for _, v6 in ipairs(HiddenQuests) do
        if v6.BossNames and not HiddenRemoteChecks[v6.Name] then
            local bossNames = v6.BossNames

            HiddenRemoteChecks[v6.Name] = function()
                return FindAwakenedBoss(nil, bossNames) ~= nil
            end
        end
    end

    SweepHiddenRemote = function(arg)
        if tick() - (HiddenEvent.remoteSweep or 0) < 5 then
            return
        end
        HiddenEvent.remoteSweep = tick()
        HiddenEvent.remoteSeen = HiddenEvent.remoteSeen or {}

        for _, v6 in ipairs(HiddenQuests) do
            local v7 = HiddenRemoteChecks[v6.Name]

            if v7 and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true then
                local ok, result = pcall(v7)

                if ok and result then
                    if not HiddenEvent.remoteSeen[v6.Name] then
                        HiddenEvent.remoteSeen[v6.Name] = true
                        HiddenEvent.skipped[v6.Name] = nil
                        HiddenEvent.announced = HiddenEvent.announced or {}
                        HiddenEvent.announced[v6.Name] = tick()
                        HiddenNotify(v6.Name .. " is up (seen from afar), heading there", v6.Name .. "remote", "found")
                    end
                else
                    HiddenEvent.remoteSeen[v6.Name] = nil
                end
            end
        end
    end

    HiddenPresenceQuests = {
        ["Battle Plans"] = "Marine Fortress",
        ["Magma Ore Extraction"] = "Magma Village",
        ["Crowd Favorite"] = "Colosseum",
        ["Unexpected Guest"] = "Sky",
        ["The Clown's Jewels"] = "Sky",
        Snowman = "Frozen Village",
        ["Prickly Harvest"] = "Desert",
        ["The Thieving Monkey"] = "Jungle",
        ["Tavern Brawl"] = "Pirate Village",
        ["Sewer Gangs"] = "Fountain",
    }

    NearestHiddenSpawn = function(arg)
        local playerSpawns = workspace._WorldOrigin:FindFirstChild("PlayerSpawns")
        local v6, v7, v8 = ipairs(HiddenGetDescendantsCached(playerSpawns))
        local v9 = nil
        local v10 = nil

        for _, v11 in v6, v7, v8 do
            if v11:IsA("BasePart") then
                local magnitude = (v11.Position - arg).Magnitude

                if not v9 or magnitude < v9 then
                    v9 = magnitude
                    v10 = v11
                end
            end
        end

        return v10 and v10.Position + Vector3.new(0, 4, 0), v9
    end

    PickHiddenParkSpot = function(arg)
        local tbl9 = {}

        for _, v6 in ipairs(HiddenQuests) do
            local island = HiddenPresenceQuests[v6.Name] and v6.Island

            if island and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true and (not v6.Requires or arg[v6.Requires] == true) and not table.find(tbl9, island) then
                table.insert(tbl9, island)
            end
        end

        local park = HiddenEvent.park
        local flag

        if park then
            flag = not table.find(tbl9, park.island)

            if not flag then
                local since = park.since
                flag = tick() - since > 900
            end
        else
            flag = park
        end

        if flag then
            local n = (table.find(tbl9, park.island) or 0) % math.max(#tbl9, 1) + 1
            park = tbl9[n] and { island = tbl9[n], since = tick() } or nil
        elseif not park and #tbl9 > 0 then
            park = { island = tbl9[1], since = tick() }
        end

        HiddenEvent.park = park

        if park then
            local v6 = GetHiddenIsland(park.island)

            if v6 then
                local v7, v8 = NearestHiddenSpawn(v6.World.Position)
                if v7 and v8 < 2500 then
                    return v7
                end
                return v6.TeleportPoints[1].Position + Vector3.new(0, 4, 0)
            end
        end

        return NearestHiddenSpawn(localPlayer.Character:GetPivot().Position) or Vector3.new(-826, 30, 1613)
    end

    HiddenSkipFile = "Quest Hub/hidden_skip.json"

    SaveHiddenSkip = function()
        if type(writefile) ~= "function" then
            return
        end
        local tbl9 = { user = localPlayer.UserId, skips = {} }

        for k, v6 in pairs(HiddenEvent.skipped) do
            if type(k) == "string" and not k:find("^Reward:") and v6 > tick() then
                local floor = math.floor
                tbl9.skips[k] = os.time() + floor(v6 - tick())
            end
        end

        pcall(function()
            writefile(HiddenSkipFile, game:GetService("HttpService"):JSONEncode(tbl9))
        end)
    end

    LoadHiddenSkip = function()
        if HiddenEvent.skipLoaded then
            return
        end
        HiddenEvent.skipLoaded = true

        pcall(function()
            if type(isfile) == "function" and isfile(HiddenSkipFile) then
                local data = game:GetService("HttpService"):JSONDecode(readfile(HiddenSkipFile))

                if data.user == localPlayer.UserId then
                    local v6 = pairs
                    local skips = data.skips or {}

                    for k, skip in v6(skips) do
                        local n = skip - os.time()

                        if n > 0 and not HiddenEvent.skipped[k] then
                            HiddenEvent.skipped[k] = tick() + n
                        end
                    end
                end
            end
        end)
    end

    HiddenRetryDelay = function(arg)
        local retryOverride = HiddenEvent.retryOverride and HiddenEvent.retryOverride[arg.Name]
        if retryOverride then
            HiddenEvent.retryOverride[arg.Name] = nil
            return math.max(retryOverride, 120)
        end
        local retryDelay = arg.RetryDelay or 420
        if HiddenAnnounceDriven[arg.Name] then
            return math.max(retryDelay, 3600)
        end
        return retryDelay
    end

    OnHiddenAnnouncement = function(arg)
        local v6 = string.lower(tostring(arg))

        for _, v7 in ipairs(HiddenAnnouncements) do
            if string.find(v6, v7[1], 1, true) then
                HiddenEvent.announced = HiddenEvent.announced or {}
                HiddenEvent.announced[v7[2]] = tick()
                HiddenEvent.skipped[v7[2]] = nil
            end
        end
    end

    WatchHiddenAnnouncements = function()
        if HiddenEvent.watching then
            return
        end
        HiddenEvent.watching = true
        HiddenEvent.momentEvent = {}

        ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg)
            HiddenEvent.momentEvent[tostring(arg)] = tick()
        end)

        local notifications = localPlayer.PlayerGui:WaitForChild("Notifications", 10)

        if notifications then
            notifications.DescendantAdded:Connect(function(descendant)
                if descendant:IsA("TextLabel") then
                    task.wait(0.1)
                    OnHiddenAnnouncement(descendant.Text)
                end
            end)
        end

        pcall(function()
            game:GetService("TextChatService").MessageReceived:Connect(function(arg)
                if not arg.TextSource then
                    OnHiddenAnnouncement(arg.Text)
                end
            end)
        end)
    end

    CheckHiddenStall = function()
        local current = HiddenEvent.current
        local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not current or not humanoidRootPart then
            HiddenEvent.stall = nil
            return
        end
        local stall = HiddenEvent.stall
        local position = humanoidRootPart.Position
        local parent = not stall or stall.quest ~= current or stall.step ~= HiddenEvent.step or (position - stall.position).Magnitude > 25 or HiddenEvent.fighting and HiddenEvent.fighting.Parent

        if not parent then
            parent = tick() < (HiddenEvent.stallGrace or 0)
        end

        local flag

        if parent then
            flag = parent
        else
            flag = tick() - (HiddenEvent.momentEvent and HiddenEvent.momentEvent[current] or 0) < 20
        end

        local flag2

        if flag then
            flag2 = flag
        else
            flag2 = tick() - (HiddenEvent.announced and HiddenEvent.announced[current] or 0) < 420
        end

        if flag2 then
            HiddenEvent.stall = { quest = current, step = HiddenEvent.step, position = position, time = tick() }
            return
        end

        if os.date("!*t").min < 8 and string.find(tostring(HiddenEvent.step), "awaken", 1, true) then
            return
        end
        local time_ = stall.time
        if tick() - time_ < 60 then
            return
        end
        HiddenEvent.stall = nil
        HiddenEvent.skipped[current] = tick() + 120
        HiddenEvent.current = nil
        HiddenEvent.arrived = nil
        HiddenEvent.islandArrived = nil
        HiddenEvent.waitingSince = nil
        LeaveHiddenCannon()
        pcall(require(ReplicatedStorage.DialogueController).close)
        HiddenNotify(current .. " got stuck on \"" .. tostring(stall.step) .. "\", trying another quest", current .. "stall", "warning")
    end

    AutoHiddenEvent = function()
        WatchHiddenAnnouncements()
        LoadHiddenSkip()
        local v6 = GetHiddenProgress()
        IsHiddenTaskLockValid(v6)
        SweepHiddenRemote(v6)
        if ClaimHiddenReward() then
            HiddenEvent.deadHourIdleSince = nil
            return
        end
        local v7 = GetHiddenRaidHint()
        local awakenedDesc = LogAwakenedSituation(v6, v7, false)
        local flag = v7.State == "Arming" or v7.State == "Armed" or v7.State == "Triggered"

        if not flag then
            flag = (tonumber(v7.Seconds) or math.huge) < 300
        end

        local flag2 = v7.State ~= "Triggered"

        if flag2 then
            flag2 = (tonumber(v7.Seconds) or 0) > 180
        end

        local tbl9 = {}
        local tbl10 = {}
        local tbl11 = {}

        for k, v8 in pairs(v6) do
            local flag3 = v8 == true and string.match(k, "^Sea1/([^/]+)/")

            if flag3 then
                tbl11[flag3] = (tbl11[flag3] or 0) + 1
            end
        end

        for _, v8 in ipairs(HiddenQuests) do
            if not HiddenEvent.manualAllowedTasks or HiddenEvent.manualAllowedTasks[v8.Name] then
            local active = GetHiddenMoment(v8.Name)

            local lockedPriority = HiddenEvent.taskLock == v8.Name
            local flag3 = v8.Name == "Rescue Hasan" and active

            if lockedPriority then
                tbl10[v8] = -10
                HiddenEvent.skipped[v8.Name] = nil
            elseif flag3 then
                flag3 = tick() - (HiddenEvent.hasanHelped or 0) < 150
            end

            if flag3 then
                tbl10[v8] = -2
                HiddenEvent.skipped[v8.Name] = nil
            else
                local hintIsland = v8.HintIsland

                if hintIsland then
                    active = active and active.Active

                    if active then
                        local name_ = v8.Name
                        hintIsland = not GetHiddenBossHour().checked[name_]
                    else
                        hintIsland = active
                    end

                    hintIsland = hintIsland or flag and not flag2 and IsHiddenBossHinted(v7, v8.HintIsland, v8.BossNames)
                end

                if hintIsland then
                    tbl10[v8] = -1
                    HiddenEvent.skipped[v8.Name] = nil
                elseif tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) < 600 then
                    tbl10[v8] = -0.5
                elseif v8.Name == HiddenEvent.current then
                    tbl10[v8] = 0
                else
                    local n = GetHiddenIsland(v8.Island)
                    n = n and localPlayer:DistanceFromCharacter(n.World.Position) or 1000000

                    if v8.Island == HiddenEvent.currentIsland then
                        n *= 0.0001
                    end

                    tbl10[v8] = 1 + math.max(n - (tbl11[v8.Island] or 0) * 4000, 0)
                end
            end

            table.insert(tbl9, v8)
            end
        end

        table.sort(tbl9, function(arg, arg2)
            return tbl10[arg] < tbl10[arg2]
        end)

        if HiddenEvent.manualAllowedTasks then
            local filtered = {}
            for _, quest in ipairs(tbl9) do
                if HiddenEvent.manualAllowedTasks[quest.Name] then
                    filtered[#filtered + 1] = quest
                end
            end
            tbl9 = filtered
            table.sort(tbl9, function(a, b)
                local ar = HiddenEvent.manualOrderRanks and HiddenEvent.manualOrderRanks[a.Name]
                local br = HiddenEvent.manualOrderRanks and HiddenEvent.manualOrderRanks[b.Name]
                if ar ~= nil and br ~= nil and ar ~= br then
                    return ar < br
                end
                if ar ~= nil then
                    return true
                end
                if br ~= nil then
                    return false
                end
                return tostring(a.Name) < tostring(b.Name)
            end)
        end

        HiddenEvent.waiting = HiddenEvent.waiting or {}
        local n = 0

        for _, v8 in ipairs(tbl9) do
            local str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name

            if v6[str2] ~= true then
                n += 1
            end

            local flag3 = v6[str2] ~= true and (not v8.Requires or v6[v8.Requires] == true)

            if flag3 then
                flag3 = tick() >= (HiddenEvent.skipped[v8.Name] or 0)
            end

            if flag3 then
                flag3 = not (tick() < (HiddenEvent.prepUntil or 0) and tbl10[v8] >= 1)
            end

            if flag3 then
                local v9 = GetHiddenMoment(v8.Name)
                local v10 = HiddenRemoteChecks[v8.Name]
                local flag4 = v10 and HiddenPresenceQuests[v8.Name] and not v8.HintIsland and not v9

                if flag4 then
                    flag4 = tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) > 900
                end

                if flag4 then
                    local flag5 = v8.Name == "Rescue Hasan"

                    if flag5 then
                        flag5 = tick() - (HiddenEvent.hasanHelped or 0) < 150
                    end

                    flag4 = not flag5
                end

                local flag5 = true
                local awakenedBossQuests = nil

                if flag4 then
                    local ok, result = pcall(v10)
                    ok = ok and not result
                    awakenedBossQuests = nil

                    if ok then
                        flag5 = false
                        awakenedBossQuests = "not up yet (checked from afar)"
                    end
                end

                if flag5 and v8.Precheck and (not v9 or v8.HintIsland and not v9.Active) then
                    flag5, awakenedBossQuests = v8.Precheck(v7)
                end

                if not flag5 then
                    if HiddenEvent.waiting[v8.Name] ~= awakenedBossQuests then
                        if v8.HintIsland then
                            HiddenNotify("Awakened boss quests: " .. awakenedBossQuests, "bosshint", "found")
                        else
                            HiddenNotify(v8.Name .. ": " .. awakenedBossQuests, v8.Name .. awakenedBossQuests)
                        end
                    end

                    HiddenEvent.waiting[v8.Name] = awakenedBossQuests
                    HiddenEvent.skipped[v8.Name] = tick() + 30
                    continue
                end

                if v9 and v9.Active ~= false then
                    LockHiddenTask(v8.Name)
                end

                if HiddenEvent.current ~= v8.Name then
                    HiddenEvent.current = v8.Name
                    HiddenEvent.currentIsland = v8.Island
                    HiddenEvent.waitingSince = nil
                    HiddenEvent.arrived = nil
                    HiddenEvent.islandArrived = nil
                    HiddenNotify("Start " .. v8.Name .. " (" .. v8.Island .. ")", v8.Name, "start")
                end

                HiddenEvent.idleSince = nil
                HiddenEvent.deadHourIdleSince = nil
                local flag6 = not v9

                if flag6 and v8.BossNames then
                    for _, child in ipairs(workspace.Enemies:GetChildren()) do
                        if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
                            for _, bossName in ipairs(v8.BossNames) do
                                if string.find(child.Name, bossName, 1, true) and localPlayer:DistanceFromCharacter(child:GetPivot().Position) < 2500 then
                                    print("[SecretQuest][Awakened] MATCH -> stay and fight " .. child.Name .. " for " .. v8.Name)
                                    SetHiddenStep("Defeat the awakened " .. child.Name)
                                    KillHiddenEnemy(child)
                                    HiddenEvent.checked = 0
                                    return
                                end
                            end
                        end
                    end
                end

                if flag6 and v8.NoMoment then
                    local v11 = v8.NoMoment()
                    if v11 then
                        SetHiddenStep(v11)
                        return
                    end
                end

                if flag6 then
                    if HiddenGoToIsland(v8.Island) then
                        HiddenEvent.islandArrived = HiddenEvent.islandArrived or tick()
                        local islandArrived = HiddenEvent.islandArrived

                        if tick() - islandArrived > 8 then
                            HiddenEvent.islandArrived = nil

                            if v8.HintIsland then
                                local name_ = v8.Name
                                GetHiddenBossHour().checked[name_] = true
                            end

                            HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
                            SaveHiddenSkip()
                            HiddenEvent.waiting[v8.Name] = v8.Name .. " is not happening on " .. v8.Island
                            UnlockHiddenTask(v8.Name, "moment not loaded")
                            HiddenEvent.current = nil
                            HiddenNotify(HiddenEvent.waiting[v8.Name] .. " yet, checking again later", v8.Name .. "notloaded", "warning")
                        end
                    else
                        HiddenEvent.islandArrived = nil
                    end

                    return
                end

                HiddenEvent.islandArrived = nil
                local v11, v12 = v8.Run(v9)
                SetHiddenStep(v11 or "Working")

                if v9 and v9.Active ~= false and not v12 then
                    LockHiddenTask(v8.Name)
                end

                if v12 then
                    HiddenEvent.waitingSince = HiddenEvent.waitingSince or tick()
                    local announced = HiddenEvent.announced and HiddenEvent.announced[v8.Name]
                    local waitingSince = HiddenEvent.waitingSince
                    local n3 = tick() - waitingSince
                    announced = announced and tick() - announced < 420

                    if announced then
                        announced = v9 and v9.Active and 420 or 60
                    end

                    if (announced or 6) < n3 then
                        HiddenEvent.waiting[v8.Name] = v11
                        HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
                        SaveHiddenSkip()
                        UnlockHiddenTask(v8.Name, "scheduler switched task")
                        HiddenEvent.current = nil
                        local name_ = v8.Name
                        HiddenNotify(v8.Name .. ": " .. tostring(v11) .. ", switching to another quest", name_ .. tostring(v11), "warning")
                    end
                else
                    HiddenEvent.waiting[v8.Name] = nil
                    HiddenEvent.waitingSince = nil
                end

                return
            end
        end

        HiddenEvent.current = nil

        if n == 0 then
            SetHiddenStep("All 39 secrets are complete")
            SaveSettings("Auto Secret Quest", false)

            if getgenv().ToggleSecretQuest and getgenv().ToggleSecretQuest.SetStage then
                getgenv().ToggleSecretQuest:SetStage(false)
            end

            HiddenNotify("All 39 secret quests are done, turning off", "secretalldone", "success")
            return
        end

        HiddenEvent.idleSince = HiddenEvent.idleSince or tick()

        if tick() - (HiddenEvent.idleNotified or 0) > 300 then
            HiddenEvent.idleNotified = tick()
            HiddenNotify("No secret quest is available right now (" .. n .. " left), checking again soon", "idle", "warning")
        end

        local tbl12 = {}

        for k in pairs(HiddenEvent.waiting) do
            local str2 = nil

            for _, v8 in ipairs(HiddenQuests) do
                if v8.Name == k then
                    str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name
                end
            end

            if str2 and v6[str2] ~= true then
                table.insert(tbl12, k)
            end
        end

        local v8 = nil

        for _, v9 in pairs(HiddenEvent.skipped) do
            if v9 > tick() and (not v8 or v9 < v8) then
                v8 = v9
            end
        end
if PrepareHiddenChef(v6) then
            return
        end
        local min = os.date("!*t").min
        local deadHour = Settings["Hidden Hop Dead Hour"] ~= false and min >= 50 and min <= 58

        local neededHintQuest = FindNeededAwakenedQuest(v6, v7)
        if neededHintQuest then
            HiddenEvent.deadHourIdleSince = nil
            HiddenEvent.hopAt = nil
        end

        if deadHour and not neededHintQuest and not IsHiddenTaskLockValid(v6) then
            HiddenEvent.deadHourIdleSince = HiddenEvent.deadHourIdleSince or tick()
            local deadIdle = tick() - HiddenEvent.deadHourIdleSince

            if deadIdle >= 10 and tick() - (HiddenEvent.hopAt or 0) >= 10 then
                HiddenEvent.hopAt = tick()
                HiddenEvent.deadHourIdleSince = nil

                print("[SecretQuest][Dead Hour] " .. awakenedDesc .. " | no actionable hidden task -> HOP")
                if HopHiddenServer("Dead-hour scan clear; searching another public server") then
                    SetHiddenStep("No hidden task here; hopping for awakened boss / secrets")
                    return
                end
            end
        else
            HiddenEvent.deadHourIdleSince = nil
        end

        local park = HiddenEvent.park
        local flag4 = Settings["Hidden Hop Dead Hour"] ~= false and park
        local flag5

        if flag4 then
            flag5 = tick() - (HiddenEvent.idleSince or tick()) > 1200
        else
            flag5 = flag4
        end

        flag5 = flag5 and min >= 5 and min < 45

        if flag5 then
            flag5 = tick() - (HiddenEvent.hopAt or 0) > 1200
        end

        if flag5 then
            HiddenEvent.hopAt = tick()
            if HopHiddenServer() then
                SetHiddenStep("Nothing triggered on " .. park.island .. " for 20 min, switching server")
                return
            end
        end

        if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local v9 = PickHiddenParkSpot(v6)
            HiddenEvent.idlePark = v9

            if HiddenGoTo(v9, 60) then
                HiddenHold(CFrame.new(v9))
            end
        end

        if neededHintQuest then
            SetHiddenStep("Dead-hour | " .. awakenedDesc .. " | NEEDED=YES -> STAY / NO HOP | " .. n .. " left")
        elseif deadHour and HiddenEvent.deadHourIdleSince then
            local hopIn = math.max(0, math.ceil(10 - (tick() - HiddenEvent.deadHourIdleSince)))
            SetHiddenStep("Dead-hour | " .. awakenedDesc .. " | hop " .. hopIn .. "s | " .. n .. " left")
        else
            SetHiddenStep("Waiting " .. n .. " quests" .. (v8 and " (next check in " .. math.ceil(v8 - tick()) .. "s)" or "") .. ": " .. table.concat(tbl12, ", "))
        end
    end

-- Quest progress tracking
local function IsSecretProgressComplete(value)
    if value == true then
        return true
    end
    if type(value) == "table" and value.Completed == true then
        return true
    end
    return false
end

local function NormalizeSecretProgressName(value)
    return tostring(value or ""):lower():gsub("[^%w]", "")
end

local function SecretQuestAutoSCProgressSea()
    local id = game.PlaceId
    if id == 2753915549 or id == 85211729168715 then
        return 1
    end
    if id == 4442272183 or id == 79091703265657 then
        return 2
    end
    if id == 7449423635 or id == 7449925015 or id == 100117331123089 then
        return 3
    end
    return 0
end

GetHiddenProgress = function(force)

    local now = os.clock()
    local sea = SecretQuestAutoSCProgressSea()
    HiddenEvent.progressScanBySea = HiddenEvent.progressScanBySea or {}
    local scanned = HiddenEvent.progressScanBySea[sea] == true
    local minRetry = (HiddenEvent.progressLastAttempt and now - HiddenEvent.progressLastAttempt < 2.5) or false
    local refresh = false
    if not scanned then
        refresh = not minRetry and (not HiddenEvent.progressLastAttempt or now - HiddenEvent.progressLastAttempt >= 12)
    elseif sea == 1 and (force == true or (tonumber(HiddenEvent.checked) or 0) <= 0) then
        refresh = not minRetry
    elseif (HiddenEvent.progressLastError or "") ~= "" and now - (HiddenEvent.progressLastAttempt or 0) >= 15 then
        refresh = true
    end
    if refresh then
        HiddenEvent.checked = now
        HiddenEvent.progressLastAttempt = now
        local ok, result = pcall(function()
            return ReplicatedStorage.Modules.Net["RF/RequestBonusMomentReplication"]:InvokeServer({Type="GetMomentProgress"})
        end)
        if ok and type(result) == "table" and type(result.Data) == "table" then
            local previous = type(HiddenEvent.progress) == "table" and HiddenEvent.progress or {}
            local normalized = {}
            local newlyCompleted = false
            for k, value in pairs(result.Data) do
                local done = IsSecretProgressComplete(value) or IsSecretProgressComplete(previous[k])
                normalized[k] = done
                if done and not IsSecretProgressComplete(previous[k]) and tostring(k):sub(1, 5) == "Sea1/" then
                    newlyCompleted = true
                end
            end

            for k, value in pairs(previous) do
                if IsSecretProgressComplete(value) then
                    normalized[k] = true
                end
            end
            HiddenEvent.progress = normalized
            HiddenEvent.progressVersion = (HiddenEvent.progressVersion or 0) + 1
            HiddenEvent.progressScanBySea[sea] = true
            HiddenEvent.progressScannedSea = sea
            HiddenEvent.progressLastError = nil
            HiddenEvent.progressLastSuccess = now
            if newlyCompleted then
                local env = type(getgenv) == "function" and getgenv() or _G
                local callback = env and env.SecretQuestOnSecretProgressChanged
                if type(callback) == "function" then
                    task.defer(callback)
                end
            end
        else
            HiddenEvent.progressLastError = ok and "The server returned no progress data" or tostring(result)
        end
    elseif HiddenEvent.progressLastError and not scanned and now - (HiddenEvent.progressLastAttempt or 0) >= 15 then
        HiddenEvent.checked = 0
    end
    return HiddenEvent.progress or {}
end

local cachedSecretProgressTable = nil
local cachedSecretProgressVersion = -1
local cachedSecretProgressDone = 0

local function CountSecretDone(progress)

    progress = type(progress) == "table" and progress or {}
    local version = tonumber(HiddenEvent.progressVersion) or 0
    if progress == cachedSecretProgressTable and version == cachedSecretProgressVersion then
        return cachedSecretProgressDone
    end

    local completedNames = {}
    for progressKey, value in pairs(progress) do
        if IsSecretProgressComplete(value) then
            local keyText = tostring(progressKey)
            if keyText:sub(1, 5) == "Sea1/" then
                local leaf = keyText:match("([^/]+)$") or keyText
                completedNames[NormalizeSecretProgressName(leaf)] = true
            end
        end
    end

    local n, seen = 0, {}
    for _, quest in ipairs(HiddenQuests or {}) do
        if type(quest) == "table" and type(quest.Name) == "string" and quest.Name ~= "" then
            local normalizedName = NormalizeSecretProgressName(quest.Name)
            if not seen[normalizedName] then
                seen[normalizedName] = true
                local key = "Sea1/" .. tostring(quest.Island or "") .. "/" .. quest.Name
                if IsSecretProgressComplete(progress[key]) or completedNames[normalizedName] then
                    n += 1
                end
            end
        end
    end

    cachedSecretProgressTable = progress
    cachedSecretProgressVersion = version
    cachedSecretProgressDone = math.min(n, 39)
    return cachedSecretProgressDone
end

QueueHiddenReload = function()
    return autoExecSetFile and autoExecSetFile(true) or false
end

HopHiddenServer = function(reason)
    if Runtime.HopInProgress then
        return true
    end

    Runtime.HopInProgress = true
    Runtime.Status = reason or "Server hopping"

    cancelTween()
    pcall(HiddenRelease)
    HiddenEvent.fighting = nil
    HiddenEvent.arrived = nil
    HiddenEvent.islandArrived = nil
    HiddenEvent.waitingSince = nil
    Runtime.TweenGoal = nil

    QueueHiddenReload()

    HiddenEvent.hopped = HiddenEvent.hopped or {}
    _G.JumpHistory = _G.JumpHistory or {}

    local startJobId = game.JobId

    local function SeenServer(id)
        return HiddenEvent.hopped[id] or table.find(_G.JumpHistory, id) ~= nil
    end

    local function RememberServer(id)
        HiddenEvent.hopped[id] = true
        table.insert(_G.JumpHistory, id)
        if #_G.JumpHistory > 100 then
            table.remove(_G.JumpHistory, 1)
        end
    end

    local function GetPublicServers(cursor)
        local url =
            "https://games.roblox.com/v1/games/"
            .. tostring(game.PlaceId)
            .. "/servers/Public?sortOrder=Desc&excludeFullGames=true&limit=100"

        if cursor and cursor ~= "" then
            url = url .. "&cursor=" .. HttpService:UrlEncode(cursor)
        end

        local ok, result = pcall(function()
            return HttpService:JSONDecode(game:HttpGet(url))
        end)

        if ok and type(result) == "table" and type(result.data) == "table" then
            return result
        end
        return nil
    end

    local function FindPublicServer(data)
        if type(data) ~= "table" then
            return nil
        end

        for _, server in ipairs(data) do
            if type(server) == "table" and server.id then
                local id = tostring(server.id)
                local playing = tonumber(server.playing) or 0
                local maxPlayers = tonumber(server.maxPlayers) or 12

                if id ~= tostring(startJobId)
                    and not SeenServer(id)
                    and playing < maxPlayers
                then
                    return id
                end
            end
        end

        return nil
    end

    local function PickNextPublicServer()
        local page = GetPublicServers()
        if not page then
            return nil
        end

        local id = FindPublicServer(page.data)
        if id then
            return id
        end

        local cursor = page.nextPageCursor
        for _ = 1, 3 do
            if not cursor then
                break
            end
            page = GetPublicServers(cursor)
            if not page then
                break
            end

            id = FindPublicServer(page.data)
            if id then
                return id
            end
            cursor = page.nextPageCursor
        end

        return nil
    end

    task.spawn(function()
        local attempts = 0

        while Runtime.HopInProgress and game.JobId == startJobId and attempts < 8 do
            attempts += 1

            local targetId = PickNextPublicServer()

            if not targetId then

                HiddenEvent.hopped = {}
                _G.JumpHistory = {}
                targetId = PickNextPublicServer()
            end

            if not targetId then
                Runtime.Status = "Hop: no public server found; retrying"
                task.wait(1.5)
                continue
            end

            RememberServer(targetId)
            Runtime.Status = ("Hop public server %d/8"):format(attempts)
            print("[SecretQuest] public hop ->", targetId, reason or "")

            local sent = pcall(function()
                local serverBrowser = ReplicatedStorage:FindFirstChild("__ServerBrowser")
                if serverBrowser then

                    serverBrowser:InvokeServer("teleport", targetId)
                else
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, targetId, localPlayer)
                end
            end)

            if not sent then
                Runtime.Status = "Hop request failed; trying another public server"
            end

            local deadline = os.clock() + 4
            while Runtime.HopInProgress
                and game.JobId == startJobId
                and os.clock() < deadline
            do
                task.wait(0.1)
            end

            if game.JobId ~= startJobId then
                Runtime.HopInProgress = false
                return
            end

            Runtime.Status = "Hop did not leave server; trying next public server"
            task.wait(0.75)
        end

        if game.JobId == startJobId then
            Runtime.HopInProgress = false
            Runtime.Status = "Server hop failed after public-server retries"
        end
    end)

    return true
end

local function FindQuest(name)
    for _,q in ipairs(HiddenQuests or {}) do if q.Name==name then return q end end
end
local XMarkQuest = FindQuest("X Marks The Spot")
local EarlyAccessQuest = FindQuest("Early Access")

local function hasTreasureMapTool()
    local c=localPlayer.Character
    return localPlayer.Backpack:FindFirstChild("Treasure Map") ~= nil or (c and c:FindFirstChild("Treasure Map") ~= nil)
end

local function findTreeM1()
    local map=workspace:FindFirstChild("Map")
    local town=map and map:FindFirstChild("Town")
    local tree=town and town:FindFirstChild("Tree")
    if not tree then
        return nil
    end
    local best,dist
    local _,hrp=getCharacter()
    for _,p in ipairs(CollectionService:GetTagged("M1HitRegistry")) do
        if p:IsA("BasePart") and p:IsDescendantOf(tree) then
            local d=(p.Position-hrp.Position).Magnitude
            if not dist or d<dist then
                best,dist=p,d
            end
        end
    end
    return best, tree
end

if XMarkQuest then
    XMarkQuest.Run = function(moment)
        Runtime.Mode="SECRET"
        Runtime.Step="XMark"
        if not moment then
            Runtime.XMark.treeSince=nil
            return "Waiting for X Marks The Spot moment", true
        end
        local state = moment.MiscData and moment.MiscData._xMarksTheSpotState
        if not state then
            if tick()-(Runtime.XMark.initAt or 0)>2 then
                Runtime.XMark.initAt=tick(); pcall(function() moment:FireServer("Initialize") end)
            end
            return "Initialize treasure map state"
        end
        local stage=tostring(state.stage or "Tree")
        Runtime.Step=stage

        if stage=="Tree" then
            local part,tree=findTreeM1()
            if not tree then Runtime.XMark.treeSince=nil; return "Waiting for Middle Town tree to stream", true end
            if not part then
                Runtime.XMark.treeSince=Runtime.XMark.treeSince or tick()
                local elapsed=tick()-Runtime.XMark.treeSince
                Runtime.Status=("XMark Tree scan %.1f/6s"):format(math.min(elapsed,6))
                if elapsed>=6 then
                    Runtime.XMark.treeSince=nil
                    HopHiddenServer("XMark tree unavailable after 6s")
                end
                return "Scanning XMark tree target", false
            end
            Runtime.XMark.treeSince=nil
            if localPlayer:DistanceFromCharacter(part.Position)>11 then
                HiddenMove(part.CFrame*CFrame.new(0,0,6));
                return "Go to XMark tree"
            end
            HiddenHold(localPlayer.Character.HumanoidRootPart.CFrame)
            EquipHiddenWeapon("Melee")
            if os.clock()-Runtime.XMark.lastHit>=0.35 then
                Runtime.XMark.lastHit=os.clock();
                Runtime.XMark.hits+=1
                pcall(function() HiddenModules.RegisterAttack:FireServer(0.3) end)
                pcall(function() HiddenModules.RegisterHit:FireServer(part) end)
                local melee=NameWeapon("Melee",true); if melee then pcall(function() melee:Activate() end) end
                if Runtime.XMark.hits>=10 then
                    Runtime.XMark.hits=0
                    pcall(function() moment:FireServer("Initialize") end)
                end
            end
            if hasTreasureMapTool() then return "Treasure Map obtained; waiting for state" end
            return "Shake XMark tree until Treasure Map drops"
        end

        Runtime.XMark.hits=0
        if stage=="Pickup" then
            if state.pickupCFrame then
                if HiddenSettle(state.pickupCFrame.Position+Vector3.new(0,2,0),6) then
                    pcall(function() moment:FireServer("PickupMap") end); task.wait(0.4)
                end
                return "Pick up Treasure Map"
            end
            return "Waiting for Treasure Map drop"
        elseif stage=="Map" then
            if state.mapPieceCFrame then
                if HiddenSettle(state.mapPieceCFrame.Position+Vector3.new(0,2,0),6) then
                    pcall(function() moment:FireServer("CollectCheckpoint") end); task.wait(0.35)
                end
                return "Collect broken map piece #"..tostring((state.checkpointIndex or 0)+1)
            end
            return "Waiting for next map piece"
        elseif stage=="Dig" then
            if state.targetCFrame then
                local target = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PersistentParts") and workspace._WorldOrigin.PersistentParts:FindFirstChild("X Marks The Spot")
                target = (target and target:IsA("BasePart") and target) or FindTaggedPartNear(state.targetCFrame.Position,10)
                if target then HitHiddenPart(target) else HiddenGoTo(state.targetCFrame.Position+Vector3.new(0,3,5),6) end
                return "Dig at the X "..tostring(state.hits or 0).."/3"
            end
            return "Waiting for dig location"
        elseif stage=="Chest" then
            local persistent=workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PersistentParts")
            local chest=persistent and persistent:FindFirstChild("Buried Treasure")
            local prompt=chest and chest:FindFirstChildWhichIsA("ProximityPrompt",true)
            if prompt and HiddenSettle(prompt.Parent.Position+Vector3.new(0,2,3),6) then
                pcall(function() fireproximityprompt(prompt) end); task.wait(0.5)
            end
            return "Open Buried Treasure"
        elseif stage=="Enemies" then
            local enemy=FindHiddenEnemy({"Desert Skeleton"}, state.targetCFrame and state.targetCFrame.Position or localPlayer.Character:GetPivot().Position,300)
            if enemy then
                KillHiddenEnemy(enemy)
            end
            return "Defeat treasure guards with "..Settings["Select Weapon"]
        elseif stage=="Completing" then
            return "Completing X Marks The Spot"
        end
        return "XMark stage: "..stage
    end
end

local BonusMomentRF = ReplicatedStorage.Remotes:WaitForChild("BonusMomentsRemoteFunction")
local EarlyAccessProxy = {}

function EarlyAccessProxy:InvokeServer(...)
    return BonusMomentRF:InvokeServer("Early Access", ...)
end

local function TryEarlyAccessP0(progress)
    if not EarlyAccessQuest then
        return false
    end
    if progress["Sea1/Middle Town/Early Access"]==true then
        return false
    end
    HiddenEvent.earlyAccess = HiddenEvent.earlyAccess or {time=0}
    local cache=HiddenEvent.earlyAccess
    if tick()-(cache.time or 0)>3 then
        cache.time=tick()
        local ok1,available=pcall(function() return EarlyAccessProxy:InvokeServer("IsAvailable") end)
        local ok2,stage=pcall(function() return EarlyAccessProxy:InvokeServer("GetState") end)
        if ok1 then
            cache.available=available==true
        end
        if ok2 and tonumber(stage) then
            cache.stage=tonumber(stage)
        end
    end
    local stage=tonumber(cache.stage) or 0
    if not cache.available and stage<=0 then
        return false
    end
    HiddenEvent.current="Early Access"
    HiddenEvent.currentIsland="Middle Town"
    Runtime.Mode="P0 EARLY ACCESS"
    Runtime.Step="Stage "..stage
    local text,waiting=EarlyAccessQuest.Run(EarlyAccessProxy)
    SetHiddenStep(text or "Early Access")
    Runtime.Status=text or "Early Access"
    return true
end

local WorldTeleporterRF
pcall(function() WorldTeleporterRF=require(ReplicatedStorage.Modules.Net):RemoteFunction("WorldTeleporter") end)

local function RunFinale()
    Runtime.Mode="FINALE"
    Runtime.Step="Gateway"
    HiddenEvent.current="The Finale"
    SetHiddenStep("Complete the World Teleporter map")
    local data=localPlayer:FindFirstChild("Data")
    local level=data and data:FindFirstChild("Level")
    if localPlayer:GetAttribute("CompletedMap")==true or (level and level.Value>=3000) then
        Runtime.Mode="COMPLETE";
        Runtime.Step="40/40";
        Runtime.Status="Level 3000 reached"
        SaveSettings("Auto Secret Quest",false);
        Runtime.Enabled=false;
        cancelTween()
        return true
    end
    local tp=CollectionService:GetTagged("WORLD_TELEPORTER")[1]
    if not tp then Runtime.Status="Waiting for Middle Town World Teleporter"; HiddenGoToIsland("Middle Town"); return true end
    local anchor=tp:FindFirstChild("Smokes") or tp:FindFirstChildWhichIsA("BasePart",true)
    if anchor and localPlayer:DistanceFromCharacter(anchor.Position)>20 then
        HiddenMove(CFrame.new(anchor.Position+Vector3.new(0,3,0)));
        Runtime.Status="Going to The Finale gateway";
        return true
    end
    if localPlayer:GetAttribute("UnlockedGateways")~=true then
        Runtime.Status="Gateway prerequisite not replicated yet (UnlockedGateways=false)";
        return true
    end
    if WorldTeleporterRF and tick()-Runtime.FinaleLastRequest>3 then
        Runtime.FinaleLastRequest=tick()
        Runtime.Status="Sending CompleteMap"
        pcall(function() WorldTeleporterRF:InvokeServer({Type="GetLocations"}) end)
        local ok,res=pcall(function() return WorldTeleporterRF:InvokeServer({Type="CompleteMap"}) end)
        if ok and type(res)=="table" and res.ErrMessage then
            Runtime.Status="Finale: "..tostring(res.ErrMessage)
        end
        HiddenEvent.checked=0
    end
    return true
end

FindNeededAwakenedQuest = function(progress, hint)
    if type(hint) ~= "table" or not hint.Boss or not hint.Island then
        return nil
    end

    for _, quest in ipairs(HiddenQuests or {}) do
        local key = "Sea1/" .. quest.Island .. "/" .. quest.Name
        if progress[key] ~= true and quest.BossNames
            and IsHiddenBossHinted(hint, quest.HintIsland or quest.Island, quest.BossNames)
        then
            return quest
        end
    end

    return nil
end

local function HasMatchingActiveAwakenedBoss(quest)
    if not quest or not quest.BossNames then
        return false
    end

    for _, enemy in ipairs(workspace.Enemies:GetChildren()) do
        if enemy:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(enemy) then
            for _, bossName in ipairs(quest.BossNames) do
                if string.find(enemy.Name, bossName, 1, true) then
                    return true
                end
            end
        end
    end

    return false
end

local function TryNeededAwakenedHold(progress)

    if IsHiddenTaskLockValid(progress) then
        return false
    end

    local minute = os.date("!*t").min
    if minute < 50 or minute > 58 then
        HiddenEvent.neededBossHold = nil
        return false
    end

    local hint = GetHiddenRaidHint()
    local quest = FindNeededAwakenedQuest(progress, hint)

    if not quest then
        HiddenEvent.neededBossHold = nil
        return false
    end

    if HasMatchingActiveAwakenedBoss(quest) then
        HiddenEvent.neededBossHold = nil
        HiddenEvent.deadHourIdleSince = nil
        return false
    end

    HiddenEvent.neededBossHold = quest.Name
    HiddenEvent.deadHourIdleSince = nil
    HiddenEvent.hopAt = nil
    HiddenEvent.current = quest.Name
    HiddenEvent.currentIsland = quest.Island

    local boss = tostring(hint.Boss or "?")
    local state = tostring(hint.State or "?")
    local seconds = math.max(0, math.floor(tonumber(hint.Seconds) or 0))

    Runtime.Mode = "BOSS HOLD"
    Runtime.Step = quest.Name
    Runtime.Status =
        "Needed awakened " .. boss
        .. " | " .. state
        .. " | " .. seconds .. "s"
        .. " | staying in server"

    SetHiddenStep(
        "Needed=YES " .. boss
        .. " -> " .. quest.Name
        .. " | WAIT " .. seconds .. "s | NO HOP"
    )

    local logKey = boss .. "|" .. state .. "|" .. tostring(math.floor(seconds / 10))
    if Runtime.LastNeededBossHoldLog ~= logKey then
        Runtime.LastNeededBossHoldLog = logKey
        print(
            "[SecretQuest][Awakened] NEEDED HOLD -> "
            .. boss .. "@" .. tostring(hint.Island)
            .. " State=" .. state
            .. " T=" .. seconds .. "s"
            .. " -> " .. quest.Name
            .. " | STAY SERVER / NO HOP"
        )
    end

    if HiddenGoToIsland(quest.Island) then
        local island = GetHiddenIsland(quest.Island)
        local world = island and island.World
        if world then
            HiddenHold(world.CFrame * CFrame.new(0, 30, 0))
        end
    end

    return true
end

local function BuildManualSelection(progress)
    local queue = HiddenEvent.manualSelectionOrder
    if type(queue) ~= "table" or #queue == 0 then
        return nil, nil
    end
    local byName = {}
    for _, quest in ipairs(HiddenQuests or {}) do
        if type(quest) == "table" and type(quest.Name) == "string" then
            byName[quest.Name] = quest
        end
    end
    local allowed, ranks = {}, {}

    local function addTaskAndPrerequisites(name, rank, visiting)
        local quest = byName[name]
        if not quest then
            return
        end
        local key = "Sea1/" .. tostring(quest.Island) .. "/" .. tostring(quest.Name)
        if progress and progress[key] == true then
            return
        end
        if visiting[name] then
            return
        end
        visiting[name] = true
        if quest.Requires and (not progress or progress[quest.Requires] ~= true) then
            local requiredName = tostring(quest.Requires):match("([^/]+)$")
            if requiredName then
                addTaskAndPrerequisites(requiredName, rank - 0.01, visiting)
            end
        end
        visiting[name] = nil
        allowed[name] = true
        if ranks[name] == nil or rank < ranks[name] then
            ranks[name] = rank
        end
    end
    for index, name in ipairs(queue) do
        if name ~= "The Finale" then
            addTaskAndPrerequisites(name, index, {})
        end
    end
    return allowed, ranks
end

local BaseAutoHiddenEvent=AutoHiddenEvent
AutoHiddenEvent=function()
    local progress=GetHiddenProgress()
    local done=CountSecretDone(progress)
    local manualQueue = HiddenEvent.manualSelectionOrder
    local manualMode = type(manualQueue) == "table" and #manualQueue > 0
    local manualChosen = HiddenEvent.manualSelectedSet or {}

    if done>=39 then
        if manualMode and not manualChosen["The Finale"] then
            HiddenEvent.current = nil
            Runtime.Mode="SECRET"
            Runtime.Status="39/39 secrets complete; select The Finale to finish"
            SetHiddenStep("The Finale is not selected")
            return
        end
        return RunFinale()
    end

    if manualMode then
        local allowed, ranks = BuildManualSelection(progress)
        HiddenEvent.manualAllowedTasks = allowed or {}
        HiddenEvent.manualOrderRanks = ranks or {}
        if not next(HiddenEvent.manualAllowedTasks) then
            HiddenEvent.current = nil
            Runtime.Mode="SECRET"
            Runtime.Status="Selected secret quests are complete (or only The Finale is selected)"
            SetHiddenStep("Waiting for a selected task")
            return
        end
    else
        HiddenEvent.manualAllowedTasks = nil
        HiddenEvent.manualOrderRanks = nil
    end

    if (not manualMode or HiddenEvent.manualAllowedTasks["Early Access"]) and TryEarlyAccessP0(progress) then
        return
    end
    if not manualMode and TryNeededAwakenedHold(progress) then
        return
    end

    Runtime.Mode="SECRET"
    Runtime.Step="Task"
    return BaseAutoHiddenEvent()
end

local function waitingStep(step)
    step=string.lower(tostring(step or ""))
    return step:find("waiting",1,true) or step:find("stirs on",1,true) or step:find("needs time",1,true) or step:find("xx:",1,true) or step:find("saving the",1,true) or step:find("not up",1,true)
end
CheckHiddenStall=function()
    local progress=GetHiddenProgress()
    local done=CountSecretDone(progress)
    local sig=table.concat({tostring(done),tostring(HiddenEvent.current),tostring(HiddenEvent.step),tostring(Runtime.Step)},"|")
    if sig~=Runtime.LastSignature then Runtime.LastSignature=sig; Runtime.LastMeaningfulProgress=tick(); Runtime.LastSoftRecovery=tick(); return end
    if waitingStep(HiddenEvent.step) then Runtime.LastMeaningfulProgress=tick(); Runtime.LastSoftRecovery=tick(); return end
    local idle=tick()-Runtime.LastMeaningfulProgress
    if idle>=60 and tick()-Runtime.LastSoftRecovery>=60 then
        Runtime.LastSoftRecovery=tick();
        Runtime.Status="Soft recovery: retry current action"
        HiddenEvent.arrived=nil;
        HiddenEvent.islandArrived=nil;
        HiddenEvent.waitingSince=nil;
        pcall(HiddenRelease);
        cancelTween()
    end
    if idle>=600 then
        Runtime.LastMeaningfulProgress=tick();
        Runtime.Status="Hard stuck 10m: hopping server"
        HopHiddenServer("10 minute hard-stuck recovery")
    end
end

-- Checklist data and manual selection
local function normalizeQuestName(value)
    return tostring(value or ""):lower():gsub("[^%w]", "")
end

local islandOrder = {
    ["Middle Town"] = 1,
    ["Jungle"] = 2,
    ["Pirate Village"] = 3,
    ["Desert"] = 4,
    ["Frozen Village"] = 5,
    ["Marine Fortress"] = 6,
    ["Lower Skylands"] = 7,
    ["Prison"] = 8,
    ["Colosseum"] = 9,
    ["Magma Village"] = 10,
    ["Underwater City"] = 11,
    ["Upper Skylands"] = 12,
    ["Fountain City"] = 13,
}

local islandAliases = {
    Fountain = "Fountain City",
    SkyArea2 = "Upper Skylands",
    SkyArea22 = "Upper Skylands",
    SkyArea1 = "Lower Skylands",
    Sky = "Upper Skylands",
    Snow = "Frozen Village",
    Underwater = "Underwater City",
    Volcano = "Magma Village",
}

local function getQuestRows()
    local rows, seen = {}, {}

    for _, quest in ipairs(HiddenQuests or {}) do
        if type(quest) == "table" and type(quest.Name) == "string" and quest.Name ~= "" then
            local key = normalizeQuestName(quest.Name)
            if not seen[key] then
                seen[key] = true
                local island = tostring(quest.Island or quest.HintIsland or "Other")
                island = islandAliases[island] or island
                rows[#rows + 1] = {
                    name = quest.Name,
                    island = island,
                    definition = quest,
                }
            end
        end
    end

    table.sort(rows, function(a, b)
        local aOrder = islandOrder[a.island] or 99
        local bOrder = islandOrder[b.island] or 99
        if aOrder ~= bOrder then
            return aOrder < bOrder
        end
        if a.island ~= b.island then
            return a.island < b.island
        end
        return a.name < b.name
    end)

    rows[#rows + 1] = {name = "The Finale", island = "Finale", finale = true}
    return rows
end

local QuestRows = getQuestRows()

local function isQuestComplete(row, progress)
    if row.finale then
        local data = localPlayer:FindFirstChild("Data")
        local level = data and data:FindFirstChild("Level")
        return localPlayer:GetAttribute("CompletedMap") == true
            or (level and tonumber(level.Value) and level.Value >= 3000) or false
    end

    local definition = row.definition
    local exactKey = "Sea1/" .. tostring(definition.Island or "") .. "/" .. tostring(definition.Name or row.name)
    local exactValue = progress[exactKey]
    if exactValue == true or (type(exactValue) == "table" and exactValue.Completed == true) then
        return true
    end

    local target = normalizeQuestName(row.name)
    for key, value in pairs(progress or {}) do
        if tostring(key):sub(1, 5) == "Sea1/" then
            local leaf = tostring(key):match("([^/]+)$") or tostring(key)
            if normalizeQuestName(leaf) == target then
                if value == true or (type(value) == "table" and value.Completed == true) then
                    return true
                end
            end
        end
    end
    return false
end

local function applyManualSelection(orderList)
    local selectedOrder, selectedSet, seen = {}, {}, {}
    local available = {}

    for _, row in ipairs(QuestRows) do
        available[row.name] = true
    end

    for _, name in ipairs(orderList or {}) do
        if type(name) == "string" and available[name] and not seen[name] then
            seen[name] = true
            selectedOrder[#selectedOrder + 1] = name
            selectedSet[name] = true
        end
    end

    HiddenEvent.manualSelectionOrder = selectedOrder
    HiddenEvent.manualSelectedSet = selectedSet

    local manualMode = #selectedOrder > 0
    local allowed, ranks = BuildManualSelection(GetHiddenProgress())
    HiddenEvent.manualAllowedTasks = manualMode and (allowed or {}) or nil
    HiddenEvent.manualOrderRanks = manualMode and (ranks or {}) or nil

    if HiddenEvent.current and manualMode
        and not (HiddenEvent.manualAllowedTasks and HiddenEvent.manualAllowedTasks[HiddenEvent.current]) then
        HiddenEvent.current = nil
        HiddenEvent.fighting = nil
        HiddenEvent.arrived = nil
        HiddenEvent.islandArrived = nil
        HiddenEvent.waitingSince = nil
        pcall(cancelTween)
        pcall(HiddenRelease)
        pcall(UnlockHiddenTask, HiddenEvent.taskLock, "selection changed")
    end

    return #selectedOrder
end

local function toggleQuestSelection(name)
    local orderList = table.clone(HiddenEvent.manualSelectionOrder or {})
    local index = table.find(orderList, name)
    if index then
        table.remove(orderList, index)
    else
        orderList[#orderList + 1] = name
    end
    applyManualSelection(orderList)
end

local function setAutomationEnabled(enabled)
    enabled = enabled == true
    if enabled and SecretQuestAutoSCProgressSea() ~= 1 then
        Settings["Auto Secret Quest"] = false
        Runtime.Enabled = false
        Runtime.Status = "Auto Secret Quest is available in the First Sea only"
        QuestNotify("Secret Quest", Runtime.Status, "warning")
        return false
    end

    SaveSettings("Auto Secret Quest", enabled)
    Runtime.Enabled = enabled

    if enabled then
        Runtime.LastMeaningfulProgress = tick()
        Runtime.Status = "Starting quest automation"
    else
        pcall(cancelTween)
        pcall(HiddenRelease)
        pcall(clearCharacterNoclip)
        HiddenEvent.current = nil
        SetHiddenStep("Idle")
        Runtime.Mode = "IDLE"
        Runtime.Status = "Stopped"
        local env = type(getgenv) == "function" and getgenv()
        if env then
            env.SecretQuestBusy = false
        end
    end

    return true
end


-- ===== Cursed Dual Katana / Tushita / Yama automation (Quests tab toggles) =====
do
    local YAMA_STATES = { ["Start Yama"] = true, ["Pain Quest"] = true, ["Haze Quest"] = true, ["Hell Quest"] = true, ["Burn Yama Scroll"] = true }
    local TUSHITA_STATES = { ["Start Tushita"] = true, ["Boat Quest"] = true, ["Raid Quest"] = true, ["Heavenly Quest"] = true, ["Burn Tushita Scroll"] = true }
    local EVIL_START = Vector3.new(-12391.56, 600.24, -6500.53)
    local GOOD_START = Vector3.new(-12391.07, 600.24, -6599.23)
    local BOAT_DEALERS = {
        CFrame.new(-4602, 16, -2881),
        CFrame.new(-6126, 16, -2250),
        CFrame.new(3911, 7, -2582),
        CFrame.new(-426, 11, 5301),
    }
    local ELITES = { "Urban", "Deandre", "Diablo" }
    local lastThrottle = {}
    local boatIndex = 1
    local progressCache = { time = 0, evil = -2, good = -2, finished = false }

    local function say(text)
        _G.ZenCDKState = text
    end

    local function throttled(key, seconds)
        local now = tick()
        if now - (lastThrottle[key] or 0) >= seconds then
            lastThrottle[key] = now
            return true
        end
        return false
    end

    local function comm(...)
        local args = table.pack(...)
        local ok, result = pcall(function()
            return CommF:InvokeServer(table.unpack(args, 1, args.n))
        end)
        if ok then return result end
        return nil
    end

    local function commMulti(...)
        local args = table.pack(...)
        local packed = table.pack(pcall(function()
            return CommF:InvokeServer(table.unpack(args, 1, args.n))
        end))
        if packed[1] then
            return table.unpack(packed, 2, packed.n)
        end
        return nil
    end

    local function myRoot()
        local c = localPlayer.Character
        return c and c:FindFirstChild("HumanoidRootPart")
    end

    local function dist(pos)
        return localPlayer:DistanceFromCharacter(pos)
    end

    local function hasTool(name)
        local c = localPlayer.Character
        local bp = localPlayer:FindFirstChild("Backpack")
        return (c and c:FindFirstChild(name)) or (bp and bp:FindFirstChild(name)) or nil
    end

    local function equipByName(name)
        local tool = hasTool(name)
        local c = localPlayer.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if tool and hum and tool.Parent ~= c then
            pcall(hum.EquipTool, hum, tool)
        end
        return tool
    end

    local function loadSword(name)
        if not hasTool(name) then
            comm("LoadItem", name)
            task.wait(0.3)
        end
    end

    local function owns(name)
        if hasTool(name) then return true end
        if throttled("own_" .. name, 6) then
            comm("LoadItem", name)
            task.wait(0.4)
        end
        return hasTool(name) ~= nil
    end

    local function closeDialogue()
        pcall(function()
            require(game:GetService("ReplicatedStorage").DialogueController)._Close:Fire()
        end)
    end

    local function usePrompt(prompt)
        if not prompt then return end
        pcall(function() prompt.HoldDuration = 0 end)
        if fireproximityprompt then
            pcall(fireproximityprompt, prompt)
        end
    end

    local function ensureHaki()
        pcall(function()
            if not HasBusoOn() then
                comm("Buso")
            end
        end)
    end

    local function enemyAlive(model)
        local hum = model and model:FindFirstChildOfClass("Humanoid")
        return hum ~= nil and hum.Health > 0 and model:FindFirstChild("HumanoidRootPart") ~= nil
    end

    local function findEnemy(names, within, origin)
        local best, bestDist = nil, math.huge
        for _, model in ipairs(workspace.Enemies:GetChildren()) do
            if model:IsA("Model") and enemyAlive(model) then
                for _, name in ipairs(names) do
                    if model.Name == name or string.find(model.Name, name, 1, true) then
                        local pos = model.HumanoidRootPart.Position
                        if not within or (pos - origin).Magnitude <= within then
                            local d = dist(pos)
                            if d < bestDist then
                                best, bestDist = model, d
                            end
                        end
                        break
                    end
                end
            end
        end
        return best
    end

    local function nearestEnemy(range)
        local root = myRoot()
        if not root then return nil end
        local best, bestDist = nil, range
        for _, model in ipairs(workspace.Enemies:GetChildren()) do
            if model:IsA("Model") and enemyAlive(model) then
                local d = (model.HumanoidRootPart.Position - root.Position).Magnitude
                if d <= bestDist then
                    best, bestDist = model, d
                end
            end
        end
        return best
    end

    local function fight(enemy)
        if not enemyAlive(enemy) then return false end
        ensureHaki()
        pcall(function() EquipHiddenWeapon(Settings["Select Weapon"] or "Melee") end)
        pcall(SizePart, enemy)
        pcall(BringMob, enemy)
        local root = enemy.HumanoidRootPart
        pcall(function() getgenv().AimPos = root.CFrame end)
        ToTarget(GetHiddenFarmCFrame(enemy))
        pcall(getgenv().ClickM1, enemy, true)
        return true
    end

    local function spawnPosition(name)
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local spawns = origin and origin:FindFirstChild("EnemySpawns")
        if not spawns then return nil end
        local best, bestDist = nil, math.huge
        for _, spawn in ipairs(spawns:GetChildren()) do
            if string.find(spawn.Name, name, 1, true) and spawn:IsA("BasePart") then
                local d = dist(spawn.Position)
                if d < bestDist then
                    best, bestDist = spawn.Position, d
                end
            end
        end
        return best
    end

    local function questText()
        local ok, text = pcall(function()
            return localPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
        end)
        return ok and tostring(text) or ""
    end

    local function verifyQuest(name)
        return string.find(questText(), name, 1, true) ~= nil
    end

    local function cursedFolder()
        local map = workspace:FindFirstChild("Map")
        local turtle = map and map:FindFirstChild("Turtle")
        return turtle and turtle:FindFirstChild("Cursed")
    end

    local function startTrial(side)
        if throttled("trial_" .. side, 10) then
            comm("CDKQuest", "StartTrial", side)
        end
    end

    local function usePedestal(pedestalName, side, fallback)
        local cursed = cursedFolder()
        local pedestal = cursed and cursed:FindFirstChild(pedestalName)
        if pedestal then
            if dist(pedestal.Position) <= 12 then
                usePrompt(pedestal:FindFirstChildOfClass("ProximityPrompt"))
                comm("CDKQuest", "StartTrial", side)
                closeDialogue()
                task.wait(0.5)
            else
                ToTarget(pedestal.CFrame)
            end
        else
            comm("CDKQuest", "StartTrial", side)
            ToTarget(CFrame.new(fallback))
        end
    end

    -- Quest state, derived from the CDKQuest progress remote
    local function refreshProgress()
        if tick() - progressCache.time < 1 then return end
        local data = comm("CDKQuest", "Progress")
        if type(data) == "table" then
            progressCache.evil = data.Evil or -2
            progressCache.good = data.Good or -2
            progressCache.finished = data.Finished == true
            progressCache.valid = true
        else
            progressCache.valid = false
        end
        progressCache.time = tick()
    end

    local function cdkState(prefer)
        refreshProgress()
        if not progressCache.valid then return "None" end
        local evil, good = progressCache.evil, progressCache.good
        if progressCache.finished or (evil == 4 and good == 4) then return "Alucard Boss" end
        if good == 0 or good == -3 then return "Boat Quest" end
        if good == 1 or good == -4 then return "Raid Quest" end
        if good == 2 or good == -5 then return "Heavenly Quest" end
        if good == 3 then return "Burn Tushita Scroll" end
        if evil == 0 or evil == -3 then return "Pain Quest" end
        if evil == 1 or evil == -4 then return "Haze Quest" end
        if evil == 2 or evil == -5 then return "Hell Quest" end
        if evil == 3 then return "Burn Yama Scroll" end
        if good == -2 and evil == -2 then
            if prefer == "Yama" then return "Start Yama" end
            if prefer == "Tushita" then return "Start Tushita" end
            return hasTool("Tushita") and "Start Tushita" or "Start Yama"
        end
        if good == -2 then return "Start Tushita" end
        if evil == -2 then return "Start Yama" end
        return "None"
    end

    -- Haze quest helpers
    local function hazeTarget()
        local quest = localPlayer:FindFirstChild("QuestHaze")
        if not quest then return nil end
        local best, bestDist = nil, math.huge
        for _, entry in ipairs(quest:GetChildren()) do
            if entry.Value > 0 then
                for _, model in ipairs(workspace.Enemies:GetChildren()) do
                    if model:IsA("Model") and string.find(model.Name, entry.Name, 1, true)
                        and enemyAlive(model) and model:FindFirstChild("HazeESP") then
                        local d = dist(model.HumanoidRootPart.Position)
                        if d < bestDist then
                            best, bestDist = model, d
                        end
                    end
                end
            end
        end
        return best
    end

    local function hazeSpawn()
        local quest = localPlayer:FindFirstChild("QuestHaze")
        if not quest then return nil end
        local best, bestDist = nil, math.huge
        for _, entry in ipairs(quest:GetChildren()) do
            if entry.Value > 0 then
                local pos = spawnPosition(entry.Name)
                if pos and dist(pos) < bestDist then
                    best, bestDist = pos, dist(pos)
                end
            end
        end
        return best
    end

    -- Hell / Heavenly dimension trials
    local function dimensionTrial(cfg)
        loadSword(cfg.sword)
        startTrial(cfg.side)

        local origin = workspace:FindFirstChild("_WorldOrigin")
        local locations = origin and origin:FindFirstChild("Locations")
        local locPart = locations and locations:FindFirstChild(cfg.location)
        local map = workspace:FindFirstChild("Map")
        local dimension = map and map:FindFirstChild(cfg.mapName)
        local exit = dimension and dimension:FindFirstChild("Exit")

        local inside = (locPart and dist(locPart.Position) <= 1000) or (exit and dist(exit.Position) <= 1000)
        if inside then
            say(cfg.label .. ": inside the dimension")
            if exit and exit.BrickColor == BrickColor.new(cfg.exitColor) then
                if dist(exit.Position) <= 25 then
                    local root = myRoot()
                    if root then
                        pcall(function()
                            firetouchinterest(root, exit, 0)
                            firetouchinterest(root, exit, 1)
                        end)
                    end
                end
                ToTarget(exit.CFrame)
                return
            end
            local near = nearestEnemy(150)
            if near then
                fight(near)
            elseif dimension then
                for _, child in ipairs(dimension:GetChildren()) do
                    if child:IsA("MeshPart") and string.find(child.Name, "Torch", 1, true) then
                        local prompt = child:FindFirstChildOfClass("ProximityPrompt")
                        if prompt and prompt.Enabled then
                            if dist(child.Position) > 15 then
                                ToTarget(child.CFrame)
                                task.wait(0.2)
                            end
                            usePrompt(prompt)
                            task.wait(0.4)
                            break
                        end
                    end
                end
            end
            return
        end

        local boss = findEnemy({ cfg.boss })
        if boss then
            say(cfg.label .. ": killing " .. cfg.boss)
            fight(boss)
            return
        end
        cfg.outside()
    end

    local function hellOutside()
        local bones, _, canBuy = commMulti("Bones", "Check")
        if hasTool("Hallow Essence") then
            say("Hell Quest: summoning Soul Reaper")
            equipByName("Hallow Essence")
            ToTarget(CFrame.new(-8932, 142, 6063))
        elseif canBuy and tonumber(canBuy) and canBuy > 0 and tonumber(bones) and bones >= 50 then
            say("Hell Quest: buying Hallow Essence")
            if dist(Vector3.new(-8934, 142, 6036)) <= 50 then
                comm("Bones", "Buy", 1, 1)
            else
                ToTarget(CFrame.new(-8934, 142, 6036))
            end
        else
            say("Hell Quest: need 50 Bones or a Hallow Essence")
        end
    end

    local function heavenOutside()
        say("Heavenly Quest: waiting for Cake Queen")
        local pos = spawnPosition("Cake Queen")
        if pos then
            ToTarget(CFrame.new(pos + Vector3.new(0, 20, 0)))
        end
    end

    local HELL = { side = "Evil", sword = "Yama", location = "Hell Dimension", mapName = "HellDimension", exitColor = "Olivine", boss = "Soul Reaper", label = "Hell Quest", outside = hellOutside }
    local HEAVEN = { side = "Good", sword = "Tushita", location = "Heavenly Dimension", mapName = "HeavenlyDimension", exitColor = "Cloudy grey", boss = "Cake Queen", label = "Heavenly Quest", outside = heavenOutside }

    local Handlers = {}

    Handlers["Start Yama"] = function()
        say("Starting Yama trial")
        loadSword("Yama")
        usePedestal("Pedestal2", "Evil", EVIL_START)
    end

    Handlers["Pain Quest"] = function()
        say("Pain Quest: killing pirates")
        loadSword("Yama")
        startTrial("Evil")
        local enemy = findEnemy({ "Forest Pirate", "Jungle Pirate", "Pirate Millionaire" })
        if enemy then
            fight(enemy)
        else
            ToTarget(CFrame.new(-13234, 520, -6800))
        end
    end

    Handlers["Haze Quest"] = function()
        say("Haze Quest: killing haze mobs")
        loadSword("Yama")
        if not localPlayer:FindFirstChild("QuestHaze") then
            comm("CDKQuest", "StartTrial", "Evil")
            task.wait(1)
            return
        end
        local target = hazeTarget()
        if target then
            fight(target)
        else
            local pos = hazeSpawn()
            ToTarget(CFrame.new((pos or EVIL_START) + Vector3.new(0, 20, 0)))
        end
    end

    Handlers["Hell Quest"] = function() dimensionTrial(HELL) end

    Handlers["Burn Yama Scroll"] = function()
        say("Burning Yama scroll")
        usePedestal("Pedestal2", "Evil", EVIL_START)
    end

    Handlers["Start Tushita"] = function()
        say("Starting Tushita trial")
        loadSword("Tushita")
        usePedestal("Pedestal1", "Good", GOOD_START)
    end

    Handlers["Boat Quest"] = function()
        say("Boat Quest: Luxury Boat Dealer")
        loadSword("Tushita")
        startTrial("Good")
        local target = BOAT_DEALERS[boatIndex] or BOAT_DEALERS[1]
        local npcs = workspace:FindFirstChild("NPCs")
        local dealer = npcs and npcs:FindFirstChild("Luxury Boat Dealer")
        if dist(target.Position) > 15 then
            ToTarget(target)
            if dealer and dist(dealer:GetPivot().Position) <= 25 then
                comm("CDKQuest", "BoatQuest", dealer, "Check")
                comm("CDKQuest", "BoatQuest", dealer)
                comm("CDKQuest", "BoatQuest", dealer, "Pardon me...")
                closeDialogue()
            end
        else
            if dealer then
                comm("CDKQuest", "BoatQuest", dealer, "Check")
                comm("CDKQuest", "BoatQuest", dealer)
                comm("CDKQuest", "BoatQuest", dealer, "Pardon me...")
                closeDialogue()
            end
            task.wait(1.5)
            boatIndex = boatIndex % #BOAT_DEALERS + 1
        end
    end

    Handlers["Raid Quest"] = function()
        say("Raid Quest: killing pirate raid")
        loadSword("Tushita")
        startTrial("Good")
        local origin = Vector3.new(-5542, 314, -2971)
        local target
        for _, model in ipairs(workspace.Enemies:GetChildren()) do
            if model:IsA("Model") and enemyAlive(model)
                and (model.HumanoidRootPart.Position - origin).Magnitude <= 1200
                and not string.find(model.Name:lower(), "indra", 1, true)
                and not string.find(model.Name, "Boss", 1, true)
                and model.Name ~= "Blank Buddy" then
                target = model
                break
            end
        end
        if target then
            fight(target)
        else
            ToTarget(CFrame.new(-5542, 330, -2971))
        end
    end

    Handlers["Heavenly Quest"] = function() dimensionTrial(HEAVEN) end

    Handlers["Burn Tushita Scroll"] = function()
        say("Burning Tushita scroll")
        usePedestal("Pedestal1", "Good", GOOD_START)
    end

    Handlers["Alucard Boss"] = function()
        say("Final quest: Alucard")
        local cursed = cursedFolder()
        if not cursed then
            ToTarget(CFrame.new(-12389, 601, -6548))
            return
        end
        local gem = cursed:FindFirstChild("PlacedGem")
        if gem and gem.Transparency == 0 then
            local boss = findEnemy({ "Cursed Skeleton Boss" })
            if boss then
                fight(boss)
            else
                ToTarget(CFrame.new(-12341.67, 603.35, -6550.61))
            end
            return
        end
        local pedestal = cursed:FindFirstChild("Pedestal3")
        local prompt = pedestal and pedestal:FindFirstChildOfClass("ProximityPrompt")
        if prompt then
            if dist(pedestal.Position) <= 12 then
                usePrompt(prompt)
                closeDialogue()
            else
                ToTarget(pedestal.CFrame)
            end
        else
            comm("CDKQuest", "Alucard")
            ToTarget(CFrame.new(-12356.77, 600.24, -6551.03))
        end
    end

    -- Elite Hunter (needed for Yama sword and Tushita's chalice route)
    local function currentElite()
        for _, name in ipairs(ELITES) do
            if workspace.Enemies:FindFirstChild(name) or game:GetService("ReplicatedStorage"):FindFirstChild(name) then
                return name
            end
        end
        for _, name in ipairs(ELITES) do
            if verifyQuest(name) then return name end
        end
        return nil
    end

    local function eliteStep(reason)
        local name = currentElite()
        if not name then
            say(reason .. ": waiting for an Elite Hunter boss")
            if throttled("elite_ask", 15) then comm("EliteHunter") end
            return false
        end
        if not verifyQuest(name) then
            if throttled("elite_quest", 3) then
                comm("AbandonQuest")
                task.wait(0.1)
                comm("EliteHunter")
            end
            return true
        end
        local enemy = workspace.Enemies:FindFirstChild(name)
        if enemy and enemyAlive(enemy) then
            say(reason .. ": fighting " .. name)
            fight(enemy)
        else
            say(reason .. ": waiting for " .. name .. " to spawn")
        end
        return true
    end

    local function autoYamaSword()
        if owns("Yama") then
            say("Yama sword already owned")
            return
        end
        local progress = tonumber(comm("EliteHunter", "Progress")) or 0
        if progress < 30 then
            eliteStep("Yama sword (" .. progress .. "/30 elites)")
            return
        end
        say("Yama sword: opening the sealed katana")
        local map = workspace:FindFirstChild("Map")
        local waterfall = map and map:FindFirstChild("Waterfall")
        local sealed = waterfall and waterfall:FindFirstChild("SealedKatana")
        local hitbox = sealed and sealed:FindFirstChild("Hitbox")
        if hitbox then
            if dist(hitbox.Position) > 10 then
                ToTarget(hitbox.CFrame * CFrame.new(0, 3, 0))
            else
                local click = hitbox:FindFirstChildWhichIsA("ClickDetector", true)
                if click and fireclickdetector then pcall(fireclickdetector, click) end
            end
        else
            ToTarget(CFrame.new(5289, 1005, 393))
        end
    end

    local function autoTushitaSword()
        if owns("Tushita") then
            say("Tushita sword already owned")
            return
        end
        local progress = comm("TushitaProgress")
        if type(progress) ~= "table" then
            progress = { Torches = { false, false, false, false, false } }
        end
        if progress.OpenedDoor then
            say("Tushita sword: killing Longma")
            local longma = findEnemy({ "Longma" })
            if longma then
                fight(longma)
            else
                ToTarget(CFrame.new(-10237, 339, 8758))
            end
            return
        end
        local rs = game:GetService("ReplicatedStorage")
        if workspace.Enemies:FindFirstChild("rip_indra True Form") or rs:FindFirstChild("rip_indra True Form") or hasTool("Holy Torch") then
            if not hasTool("Holy Torch") then
                say("Tushita sword: defeat rip_indra for the Holy Torch")
                local indra = findEnemy({ "rip_indra True Form" })
                if indra then
                    fight(indra)
                else
                    ToTarget(CFrame.new(5713, 19, 255))
                end
                return
            end
            say("Tushita sword: lighting torches")
            equipByName("Holy Torch")
            for index, lit in ipairs(progress.Torches or {}) do
                if not lit then
                    comm("TushitaProgress", "Torch", index)
                end
            end
            return
        end
        if hasTool("God's Chalice") then
            say("Tushita sword: summoning rip_indra")
            equipByName("God's Chalice")
            ToTarget(CFrame.new(-5561, 314, -2663))
            return
        end
        eliteStep("Tushita sword (find the Chalice)")
    end

    local function wanted(state)
        if _G.ZenCDK then return true end
        if _G.ZenCDK_YM and YAMA_STATES[state] then return true end
        if _G.ZenCDK_TS and TUSHITA_STATES[state] then return true end
        return false
    end

    task.spawn(function()
        while task.wait(0.15) do
            local ok, err = pcall(function()
                if Settings["Auto Secret Quest"] == true then return end
                if _G.ZenCDK or _G.ZenCDK_YM or _G.ZenCDK_TS then
                    local prefer
                    if not _G.ZenCDK then
                        if _G.ZenCDK_YM and not _G.ZenCDK_TS then prefer = "Yama" end
                        if _G.ZenCDK_TS and not _G.ZenCDK_YM then prefer = "Tushita" end
                    end
                    local state = cdkState(prefer)
                    if state == "None" then
                        say("Waiting for quest data")
                    elseif wanted(state) then
                        Handlers[state]()
                    else
                        say(state .. " (not selected)")
                    end
                elseif _G.ZenAutoYama then
                    autoYamaSword()
                elseif _G.ZenAutoTushita then
                    autoTushitaSword()
                else
                    _G.ZenCDKState = nil
                end
            end)
            if not ok then
                warn("[ZenHub][CDK] " .. tostring(err))
                task.wait(1)
            end
        end
    end)
end

-- ===== Sea events automation (Sea Event tab / Kitsune / Frozen Dimension / island finders) =====
do
    local ZONES = {
        ["Level 1"] = Vector3.new(-21998.375, 30, -682.309),
        ["Level 2"] = Vector3.new(-26779.5215, 30, -822.858),
        ["Level 3"] = Vector3.new(-31171.957, 30, -2256.9377),
        ["Level 4"] = Vector3.new(-34054.6875, 30, -2560.1201),
        ["Level 5"] = Vector3.new(-38887.5547, 30, -2162.9902),
        ["Level 6"] = Vector3.new(-44541.7617, 30, -1244.8584),
        ["Infinite"] = Vector3.new(-10000000, 31, 37016.25),
    }
    local FAR_SEA = ZONES["Infinite"]
    local TIKI_OUTPOST = Vector3.new(-16892, 37, 384)
    local BOAT_DEALER = {
        Sea2 = Vector3.new(-5330, 5, -714),
        Sea3 = Vector3.new(-16927.451, 9.086, 433.864),
    }

    local boatState = { active = false, stop = false }
    local lastThrottle = {}

    local function say(text)
        _G.ZenSeaState = text
    end

    local function throttled(key, seconds)
        local now = tick()
        if now - (lastThrottle[key] or 0) >= seconds then
            lastThrottle[key] = now
            return true
        end
        return false
    end

    local function comm(...)
        local args = table.pack(...)
        local ok, result = pcall(function()
            return CommF:InvokeServer(table.unpack(args, 1, args.n))
        end)
        if ok then return result end
        return nil
    end

    local function myHum()
        local c = localPlayer.Character
        return c and c:FindFirstChildOfClass("Humanoid")
    end

    local function dist(pos)
        return localPlayer:DistanceFromCharacter(pos)
    end

    local function seaName()
        return workspace:GetAttribute("MAP")
    end

    local function locationPart(name)
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local locations = origin and origin:FindFirstChild("Locations")
        return locations and locations:FindFirstChild(name)
    end

    local function mapChild(name)
        local map = workspace:FindFirstChild("Map")
        return map and map:FindFirstChild(name)
    end

    local function ensureHaki()
        pcall(function()
            if not HasBusoOn() then
                comm("Buso")
            end
        end)
    end

    local function standUp()
        local hum = myHum()
        if hum and hum.Sit then
            hum.Sit = false
            task.wait(0.05)
        end
    end

    -- Boats --------------------------------------------------------------
    local function getBoat()
        local boats = workspace:FindFirstChild("Boats")
        if not boats then return nil end
        for _, boat in ipairs(boats:GetChildren()) do
            local owner = boat:FindFirstChild("Owner")
            if owner and tostring(owner.Value) == localPlayer.Name then
                return boat
            end
        end
        return nil
    end

    local function stopBoat()
        boatState.stop = true
    end

    local function ensureBoat()
        local boat = getBoat()
        if boat then return boat end
        stopBoat()
        local dealer = BOAT_DEALER[seaName()]
        if not dealer then
            say("Boats are only available in Sea 2 and Sea 3")
            return nil
        end
        if dist(dealer) <= 12 then
            say("Buying a boat")
            local default = seaName() == "Sea3" and "Beast Hunter" or "PirateBrigade"
            comm("BuyBoat", _G.SelectedBoat or default)
            task.wait(1)
        else
            say("Going to the boat dealer")
            ToTarget(CFrame.new(dealer))
        end
        return nil
    end

    local function sailTo(target)
        local boat = ensureBoat()
        if not boat then return false end
        local seat = boat:FindFirstChildWhichIsA("VehicleSeat", true)
        local hum = myHum()
        if not seat or not hum then return false end
        if not hum.Sit then
            stopBoat()
            say("Boarding the boat")
            ToTarget(seat.CFrame * CFrame.new(0, 3, 0))
            return false
        end
        if boatState.active then return true end

        local y = tonumber(getgenv().BoatPosY) or 31
        local goal = Vector3.new(target.X, y, target.Z)
        local start = Vector3.new(seat.Position.X, y, seat.Position.Z)
        local total = (goal - start).Magnitude
        if total <= 25 then return true end

        boatState.active = true
        boatState.stop = false
        local velocity = Instance.new("BodyVelocity")
        velocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        velocity.Velocity = Vector3.zero
        velocity.P = 1e9
        velocity.Parent = seat

        task.spawn(function()
            local speed = math.clamp(tonumber(getgenv().SetSpeedBoat or SetSpeedBoat) or 230, 20, 300)
            local travelled = 0
            local last = tick()
            while not boatState.stop and hum.Health > 0 and hum.Sit and seat.Parent do
                local now = tick()
                travelled = travelled + speed * (now - last)
                last = now
                local alpha = math.clamp(travelled / total, 0, 1)
                local pos = start:Lerp(goal, alpha)
                local rotation = seat.CFrame - seat.CFrame.Position
                seat.CFrame = CFrame.new(pos) * rotation
                velocity.Velocity = (goal - pos).Magnitude > 0.1 and (goal - pos).Unit * speed or Vector3.zero
                if alpha >= 1 then break end
                task.wait()
            end
            pcall(function() velocity:Destroy() end)
            boatState.active = false
            boatState.stop = false
        end)
        return true
    end

    -- Islands ------------------------------------------------------------
    local ISLANDS = {
        Kitsune = function() return mapChild("KitsuneIsland") or locationPart("Kitsune Island") end,
        Mirage = function() return mapChild("MysticIsland") or locationPart("Mirage Island") end,
        Prehistoric = function() return mapChild("PrehistoricIsland") or locationPart("Prehistoric Island") end,
    }

    local function findIsland(kind)
        if ISLANDS[kind]() then
            stopBoat()
            standUp()
            say(kind .. " Island found")
            return true
        end
        say("Sailing to find " .. kind .. " Island")
        sailTo(FAR_SEA)
        return true
    end

    -- Sea event targets --------------------------------------------------
    local KINDS = {
        { flag = "ZenSea_Shark", names = { "Shark" }, exclude = { "Terror" }, folder = "Enemies", style = "mob" },
        { flag = "ZenSea_Piranha", names = { "Piranha" }, folder = "Enemies", style = "mob" },
        { flag = "ZenSea_TerrorShark", names = { "Terrorshark", "Terror Shark", "TerrorShark" }, folder = "Enemies", style = "terror" },
        { flag = "ZenSea_MobCrew", names = { "Fish Crew Member" }, folder = "Enemies", style = "mob" },
        { flag = "ZenSea_HCM", names = { "Haunted Crew Member" }, folder = "Enemies", style = "mob" },
        { flag = "ZenSea_PGB", names = { "PirateGrandBrigade", "Pirate Grand Brigade", "PirateBrigade", "Pirate Brigade", "Ghost Ship" }, folder = "Enemies", style = "boat" },
        { flag = "ZenSea_FishBoat", names = { "FishBoat" }, folder = "Enemies", style = "boat" },
        { flag = "ZenSea_SeaBeast1", names = { "SeaBeast", "Sea Beast" }, folder = "SeaBeasts", style = "beast" },
    }

    local function rootOf(model)
        return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Engine") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
    end

    local function isAlive(model, style)
        if not model or not model.Parent then return false end
        local hum = model:FindFirstChildOfClass("Humanoid")
        if hum then return hum.Health > 0 end
        local health = model:FindFirstChild("Health")
        if health and health:IsA("ValueBase") and type(health.Value) == "number" and health.Value <= 0 then return false end
        if model:GetAttribute("Dead") == true or model:GetAttribute("Sunk") == true then return false end
        if style == "boat" then
            local part = rootOf(model)
            if part and part.Position.Y < -15 then return false end
        end
        return true
    end

    local function nameMatches(kind, name)
        for _, exclude in ipairs(kind.exclude or {}) do
            if string.find(name, exclude, 1, true) then return false end
        end
        for _, pattern in ipairs(kind.names) do
            if string.find(name, pattern, 1, true) then return true end
        end
        return false
    end

    local function findSeaTarget()
        local best, bestKind, bestRoot, bestDist = nil, nil, nil, 1500
        for _, kind in ipairs(KINDS) do
            if _G[kind.flag] then
                local folder = workspace:FindFirstChild(kind.folder)
                if folder then
                    for _, model in ipairs(folder:GetChildren()) do
                        if model:IsA("Model") and nameMatches(kind, model.Name) and isAlive(model, kind.style) then
                            local root = rootOf(model)
                            if root then
                                local d = dist(root.Position)
                                if d < bestDist then
                                    best, bestKind, bestRoot, bestDist = model, kind, root, d
                                end
                            end
                        end
                    end
                end
            end
        end
        return best, bestKind, bestRoot
    end

    local function attack(model, root, preferRanged)
        if preferRanged then
            local ok, result = pcall(UseHiddenSkillAt, root, true)
            if ok and result then return end
            local ok2, result2 = pcall(SecretQuestCombatWeaponAttack, root, true, "Gun")
            if ok2 and result2 then return end
        end
        pcall(function() EquipHiddenWeapon(Settings["Select Weapon"] or "Melee") end)
        pcall(function() getgenv().AimPos = root.CFrame end)
        pcall(getgenv().ClickM1, model, true)
    end

    local function seaEventStep()
        local model, kind, root = findSeaTarget()
        if not model then return false end
        stopBoat()
        standUp()
        ensureHaki()
        say("Fighting " .. model.Name)
        if kind.style == "beast" then
            local water = mapChild("WaterBase-Plane")
            local waterY = water and water.Position.Y or 0
            ToTarget(CFrame.new(root.Position.X, waterY + 250, root.Position.Z))
            attack(model, root, true)
        elseif kind.style == "boat" then
            ToTarget(root.CFrame * CFrame.new(0, 25, 0))
            attack(model, root, true)
        elseif kind.style == "terror" then
            if root.Position.Y > -3 then
                ToTarget(root.CFrame * CFrame.new(0, 250, 0))
                attack(model, root, true)
            else
                ToTarget(root.CFrame * CFrame.new(0, 40, 0))
                attack(model, root, false)
            end
        else
            ToTarget(root.CFrame * CFrame.new(0, 20, 0))
            attack(model, root, false)
        end
        return true
    end

    local function leviathanStep()
        local beasts = workspace:FindFirstChild("SeaBeasts")
        if not beasts then return false end
        for _, child in ipairs(beasts:GetChildren()) do
            local part = child.Name == "Leviathan Segment" and child:FindFirstChild("HumanoidRootPart")
            if part then
                stopBoat()
                standUp()
                ensureHaki()
                say("Fighting Leviathan")
                ToTarget(part.CFrame * CFrame.new(0, 21, 0))
                if dist(part.Position) < 150 then attack(child, part, true) end
                return true
            end
        end
        for _, child in ipairs(beasts:GetChildren()) do
            local head = child.Name == "Leviathan" and child:FindFirstChild("Head")
            if head then
                stopBoat()
                standUp()
                ensureHaki()
                say("Fighting Leviathan")
                ToTarget(CFrame.new(head.Position.X, 60, head.Position.Z))
                if dist(head.Position) < 150 then attack(child, head, true) end
                return true
            end
        end
        return false
    end

    local function anyEntityOn()
        for _, kind in ipairs(KINDS) do
            if _G[kind.flag] then return true end
        end
        return false
    end

    local function netRemote(name)
        local modules = game:GetService("ReplicatedStorage"):FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        return net and net:FindFirstChild(name)
    end

    local function step()
        if anyEntityOn() and seaEventStep() then return end
        if _G.ZenSea_Leviathan1 and leviathanStep() then return end

        if _G.ZenSea_tweenShrine then
            local loc = locationPart("Kitsune Island")
            if loc then
                stopBoat()
                standUp()
                say("Teleporting to the Kitsune shrine")
                ToTarget(loc.CFrame * CFrame.new(0, 300, 0))
                return
            end
        end

        if _G.ZenSea_Collect_Ember then
            local template = workspace:FindFirstChild("EmberTemplate")
            local part = template and template:FindFirstChild("Part")
            if part then
                standUp()
                say("Collecting Azure Ember")
                ToTarget(part.CFrame)
                return
            end
        end

        if _G.ZenSea_Trade_Ember and throttled("trade_ember", 3) then
            say("Trading Azure Embers")
            local remote = netRemote("RF/KitsuneStatuePray")
            if remote then pcall(function() remote:InvokeServer() end) end
        end

        if _G.ZenSea_AutofindKitIs and not ISLANDS.Kitsune() then return findIsland("Kitsune") end
        if _G.ZenSea_FindMirage and not ISLANDS.Mirage() then return findIsland("Mirage") end
        if _G.ZenSea_Prehis_Find and not ISLANDS.Prehistoric() then return findIsland("Prehistoric") end
        if _G.ZenSea_AutofindKitIs then findIsland("Kitsune") end
        if _G.ZenSea_FindMirage then findIsland("Mirage") end
        if _G.ZenSea_Prehis_Find then findIsland("Prehistoric") end

        if _G.ZenSea_FrozenTP then
            local loc = locationPart("Frozen Dimension")
            if loc then
                stopBoat()
                standUp()
                say("Teleporting to the Frozen Dimension")
                ToTarget(loc.CFrame * CFrame.new(0, 30, 0))
                return
            end
            say("Frozen Dimension has not spawned")
        end

        if _G.ZenSea_SailBoat_Hydra then
            local hydra = locationPart("Hydra Island")
            say("Driving the boat back to port")
            sailTo(hydra and hydra.Position or TIKI_OUTPOST)
            return
        end

        if _G.ZenSea_SailBoats then
            local zone = ZONES[_G.DangerSc or "Level 6"] or ZONES["Level 6"]
            say("Sailing to " .. tostring(_G.DangerSc or "Level 6"))
            sailTo(zone)
            return
        end
    end

    local function anyOn()
        for _, key in ipairs({ "ZenSea_Leviathan1", "ZenSea_tweenShrine", "ZenSea_Collect_Ember", "ZenSea_Trade_Ember", "ZenSea_AutofindKitIs", "ZenSea_FindMirage", "ZenSea_Prehis_Find", "ZenSea_FrozenTP", "ZenSea_SailBoat_Hydra", "ZenSea_SailBoats" }) do
            if _G[key] then return true end
        end
        return anyEntityOn()
    end

    task.spawn(function()
        while task.wait(0.15) do
            local ok, err = pcall(function()
                if Settings["Auto Secret Quest"] == true then return end
                if anyOn() then
                    step()
                else
                    if boatState.active then stopBoat() end
                    _G.ZenSeaState = nil
                end
            end)
            if not ok then
                warn("[ZenHub][Sea] " .. tostring(err))
                task.wait(1)
            end
        end
    end)
end

-- ===== Zen Hub UI (Secret Quest tab) =====
local function totalProgress()
    local done = CountSecretDone(GetHiddenProgress())
    local data = localPlayer:FindFirstChild("Data")
    local level = data and data:FindFirstChild("Level")
    if localPlayer:GetAttribute("CompletedMap") == true or (level and tonumber(level.Value) and level.Value >= 3000) then
        return 40
    end
    return math.min(done, 39)
end

local function setObj(obj, value)
    if type(obj) ~= "table" then return end
    for _, method in ipairs({"Set", "SetValue", "Update"}) do
        local fn = obj[method]
        if type(fn) == "function" then
            if pcall(fn, obj, value) then return end
        end
    end
end

local function setDesc(obj, text)
    if type(obj) ~= "table" then return end
    pcall(function() obj:SetDesc(text) end)
end

-- Sub category 1: live status
UI:AddSection("Secret Quest Status")
local ProgressPara = UI:AddParagraph("Progress", "00 / 40")
local CurrentPara = UI:AddParagraph("Current Quest", "No active quest")
local StepPara = UI:AddParagraph("Current Step", "Waiting for a task")
local StatusPara = UI:AddParagraph("Status", "Ready")

-- Sub category 2: automation controls
UI:AddSection("Auto Secret Quest")
local AutoToggle
AutoToggle = UI:AddToggle({
    Name = "Auto Secret Quest",
    Description = "",
    Default = Settings["Auto Secret Quest"] == true,
    Callback = function(value)
        value = value == true
        if value == (Settings["Auto Secret Quest"] == true) then return end
        if not setAutomationEnabled(value) and value then
            task.defer(setObj, AutoToggle, false)
        end
    end,
})
if type(getgenv) == "function" then
    getgenv().ToggleSecretQuest = AutoToggle
end

UI:AddDropdown({
    Name = "Select Weapon",
    Options = {"Melee", "Sword"},
    Default = Settings["Select Weapon"],
    Callback = function(value)
        if value == "Melee" or value == "Sword" then
            SaveSettings("Select Weapon", value)
            Config.Weapon = value
        end
    end,
})

UI:AddDropdown({
    Name = "Select Team",
    Options = {"Marines", "Pirates"},
    Default = Settings["Select Team"],
    Callback = function(value)
        if value == "Marines" or value == "Pirates" then
            local changed = Settings["Select Team"] ~= value
            SaveSettings("Select Team", value)
            if changed then EnsureSelectedTeam(true) end
        end
    end,
})

-- Sub category 3: travel & abilities
UI:AddSection("Secret Quest Settings")
local function settingToggle(name, key, desc)
    UI:AddToggle({
        Name = name,
        Description = desc or "",
        Default = Settings[key] == true,
        Callback = function(value)
            SaveSettings(key, value == true)
        end,
    })
end
settingToggle("Portal Travel", "Use Portal Fruit Teleport", "Use Portal C for distant quest locations")
settingToggle("Anti AFK", "Anti AFK", "Keep the session active while automation runs")
settingToggle("Auto Turn On Buso", "Auto Turn On Buso")
settingToggle("Auto Turn On Observation", "Auto Turn On Observation")
settingToggle("Auto Turn On V3", "Auto Turn On V3")
settingToggle("Auto Turn On V4", "Auto Turn On V4")

-- Sub category 4: quest order controls
UI:AddSection("Secret Quest Selection")
local SelectionPara = UI:AddParagraph("Selection", "Automatic mode is active. Select quests below to create a custom order.")
UI:AddButton({
    Name = "Select All Quests",
    Callback = function()
        local all = {}
        for _, row in ipairs(QuestRows) do
            all[#all + 1] = row.name
        end
        applyManualSelection(all)
    end,
})
UI:AddButton({
    Name = "Clear Selection (Automatic Mode)",
    Callback = function()
        applyManualSelection({})
    end,
})

-- Sub categories 5+: one per island with a toggle per quest
local QuestRowControls = {}
local lastIsland
for _, row in ipairs(QuestRows) do
    if row.island ~= lastIsland then
        lastIsland = row.island
        UI:AddSection("Secret Quest - " .. tostring(row.island))
    end
    local controls = { name = row.name, definition = row }
    controls.toggle = UI:AddToggle({
        Name = row.name,
        Description = "",
        Default = false,
        Callback = function(value)
            value = value == true
            local queued = (HiddenEvent.manualSelectedSet or {})[row.name] == true
            if controls.done then
                if value then task.defer(setObj, controls.toggle, false) end
                return
            end
            if queued ~= value then
                toggleQuestSelection(row.name)
            end
        end,
    })
    QuestRowControls[#QuestRowControls + 1] = controls
end

local function refreshQuestRows()
    local progress = GetHiddenProgress()
    local selected = HiddenEvent.manualSelectedSet or {}

    for _, controls in ipairs(QuestRowControls) do
        local completed = isQuestComplete(controls.definition, progress)
        local queued = selected[controls.name] == true
        controls.done = completed
        local shown = (not completed) and queued
        if controls.shown ~= shown then
            controls.shown = shown
            setObj(controls.toggle, shown)
        end
        local desc = completed and "DONE" or (queued and "QUEUED" or "")
        if controls.desc ~= desc then
            controls.desc = desc
            setDesc(controls.toggle, desc)
        end
    end

    local count = #(HiddenEvent.manualSelectionOrder or {})
    setDesc(SelectionPara, count > 0
        and (tostring(count) .. " quest(s) queued in selection order. Prerequisites are added automatically.")
        or "Automatic mode is active. Select quests below to create a custom order.")
end

local function refreshInterface()
    local progress = totalProgress()
    setDesc(ProgressPara, string.format("%02d / 40", progress))
    setDesc(CurrentPara, tostring(HiddenEvent.current or (progress >= 39 and "The Finale" or "No active quest")))
    setDesc(StepPara, tostring(HiddenEvent.step or Runtime.Step or "Waiting for a task"))
    setDesc(StatusPara, tostring(Runtime.Status or "Ready") .. "  |  Mode: " .. tostring(Runtime.Mode or "IDLE"))
    if AutoToggle and AutoToggle.SetStatus then
        if not Settings["Auto Secret Quest"] then
            AutoToggle:SetStatus("OFF")
        else
            local st = tostring(Runtime.Status or "")
            if st:sub(1, 5) == "ERROR" then
                AutoToggle:SetStatus("ERROR")
            elseif st:find("Waiting", 1, true) or st:find("No secret quest", 1, true) or Runtime.Mode == "IDLE" then
                AutoToggle:SetStatus("WAITING")
            else
                AutoToggle:SetStatus("RUNNING")
            end
        end
    end
    pcall(refreshQuestRows)
end

pcall(refreshInterface)
task.spawn(function()
    while task.wait(1.25) do
        pcall(refreshInterface)
    end
end)


-- Supporting abilities used by quest tasks
task.spawn(function()
    while task.wait(1) do
        if Settings["Auto Secret Quest"] then
            if Settings["Auto Turn On Buso"] and not HasBusoOn() then pcall(function() CommF:InvokeServer("Buso") end) end
            if Settings["Auto Turn On Observation"] and not ObservationOn() then pcall(function() PressGameAction("BoundActionKen","Observation","KenDisabled") end) end
            if Settings["Auto Turn On V3"] then
                pcall(TurnOnV3)
            end
            if Settings["Auto Turn On V4"] then
                pcall(TurnOnV4)
            end
        end
    end
end)

-- Quest scheduler
task.spawn(HiddenDialogueLoop)
task.spawn(function()
    while task.wait(0.50) do
        Runtime.Enabled=Settings["Auto Secret Quest"]
        if Runtime.Enabled then
            local ok,err=pcall(AutoHiddenEvent)
            if not ok then Runtime.Status="ERROR: "..tostring(err):sub(1,130); warn("[SecretQuest]",err) end
            pcall(CheckHiddenStall)
            local manualQueue = HiddenEvent.manualSelectionOrder
            local manualMode = type(manualQueue) == "table" and #manualQueue > 0
            local statusText = tostring(Runtime.Status or "")
            local waitingForManualChoice = manualMode and not HiddenEvent.current and (
                statusText:find("Selected secret quests are complete", 1, true)
                or statusText:find("39/39 secrets complete; select The Finale", 1, true))
            local env = type(getgenv) == "function" and getgenv()
            if env then
                env.SecretQuestBusy = Runtime.Enabled == true and not waitingForManualChoice
            end
            local anchored=HiddenEvent.anchored
            if anchored and tick()-(HiddenEvent.holdTime or 0)>0.7 then
                pcall(HiddenRelease)
            end
        elseif NoclipCharacter then
            local env = type(getgenv) == "function" and getgenv()
            if env then
                env.SecretQuestBusy = false
            end
            pcall(clearCharacterNoclip)
        else
            local env = type(getgenv) == "function" and getgenv()
            if env then
                env.SecretQuestBusy = false
            end
        end
    end
end)


local OldSetHiddenStep=SetHiddenStep
SetHiddenStep=function(step)
    OldSetHiddenStep(step)
    Runtime.Status=tostring(step or "Working")
    if Runtime.Mode=="SECRET" and (not Runtime.Step or Runtime.Step=="Idle" or Runtime.Step=="XMark") then
        Runtime.Step="Task"
    end
end

print("[SecretQuest] loaded",Runtime.Version,"team=",Settings["Select Team"],"weapon=",Settings["Select Weapon"],"tween=",Settings["Tween Speed"],"portalC=",Settings["Use Portal Fruit Teleport"],"auto=",Settings["Auto Secret Quest"])
QuestNotify("Secret Quest", "Ready. Progress target: 40/40.", "success")

end

task.spawn(function()
    local ok, err = pcall(SecretQuestInit, tbl.SecretQuest)
    if not ok then warn("[ZenHub][SecretQuest] failed to start: " .. tostring(err)) end
end)

v:Notify({
    Title = "OBII VAULT • Cosmic Galaxy",
    Content = "OBII VAULT (Zen Hub v1.4.0) loaded successfully!",
    Image = "rbxassetid://87008228366461",
    Duration = 5,
})
