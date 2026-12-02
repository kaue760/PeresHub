--[[
 PERES HUB - ROBLOX STUDIO EDITION
 Coloque este arquivo como LocalScript em StarterPlayer > StarterPlayerScripts
 Interface demonstrativa: não altera velocidade, pulo ou qualquer valor de gameplay.
]]
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
if not player then return end
local playerGui = player:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("PeresHub")
if previous then previous:Destroy() end

local COLORS = {
    background = Color3.fromRGB(10, 8, 16),
    panel = Color3.fromRGB(19, 15, 28),
    card = Color3.fromRGB(31, 25, 44),
    cardHover = Color3.fromRGB(43, 34, 60),
    purple = Color3.fromRGB(145, 70, 255),
    purpleLight = Color3.fromRGB(202, 164, 255),
    white = Color3.fromRGB(247, 243, 255),
    muted = Color3.fromRGB(166, 156, 184),
    green = Color3.fromRGB(90, 220, 160),
    red = Color3.fromRGB(255, 105, 125),
}

local state = {
    speedPreview = 16,
    jumpPreview = 50,
    glow = true,
    particles = false,
    compact = false,
    transitions = true,
}

local function create(className, parent, properties)
    local object = Instance.new(className)
    for property, value in pairs(properties or {}) do
        object[property] = value
    end
    object.Parent = parent
    return object
end

local function round(object, radius)
    create("UICorner", object, { CornerRadius = UDim.new(0, radius or 12) })
end

local function outline(object, color, transparency)
    create("UIStroke", object, {
        Color = color or COLORS.purple,
        Transparency = transparency or 0.45,
        Thickness = 1,
    })
end

local function animate(object, properties, duration)
    local tween = TweenService:Create(
        object,
        TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    )
    tween:Play()
    return tween
end

local function label(parent, value, size, color, bold)
    return create("TextLabel", parent, {
        BackgroundTransparency = 1,
        Text = value,
        TextColor3 = color or COLORS.white,
        TextSize = size or 14,
        Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextWrapped = true,
        Size = UDim2.new(1, 0, 0, 24),
    })
end

local gui = create("ScreenGui", playerGui, {
    Name = "PeresHub",
    ResetOnSpawn = false,
    IgnoreGuiInset = false,
    DisplayOrder = 50,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})

local openButton = create("TextButton", gui, {
    Name = "ReopenButton",
    Text = "♛",
    TextSize = 25,
    Font = Enum.Font.GothamBold,
    TextColor3 = COLORS.white,
    BackgroundColor3 = COLORS.panel,
    Size = UDim2.fromOffset(52, 52),
    Position = UDim2.new(0, 14, 0.5, -26),
    Visible = false,
    AutoButtonColor = false,
})
round(openButton, 26)
outline(openButton, COLORS.purple, 0.15)

local panel = create("Frame", gui, {
    Name = "MainPanel",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.new(0.92, 0, 0.78, 0),
    BackgroundColor3 = COLORS.panel,
    ClipsDescendants = true,
})
round(panel, 16)
outline(panel, COLORS.purple, 0.18)
create("UISizeConstraint", panel, {
    MinSize = Vector2.new(290, 300),
    MaxSize = Vector2.new(620, 560),
})

local header = create("Frame", panel, {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 50),
    BackgroundColor3 = COLORS.background,
    BorderSizePixel = 0,
})
local brand = label(header, "♛  PERES HUB", 17, COLORS.white, true)
brand.Position = UDim2.fromOffset(14, 0)
brand.Size = UDim2.new(1, -110, 1, 0)

local closeButton = create("TextButton", header, {
    Text = "×",
    TextSize = 25,
    Font = Enum.Font.Gotham,
    TextColor3 = COLORS.white,
    BackgroundColor3 = COLORS.card,
    Size = UDim2.fromOffset(36, 34),
    Position = UDim2.new(1, -44, 0, 8),
    AutoButtonColor = false,
})
round(closeButton, 9)

local sidebar = create("Frame", panel, {
    Name = "Sidebar",
    Position = UDim2.fromOffset(0, 50),
    Size = UDim2.new(0, 112, 1, -50),
    BackgroundColor3 = COLORS.background,
    BorderSizePixel = 0,
})
local content = create("Frame", panel, {
    Name = "Content",
    Position = UDim2.fromOffset(122, 60),
    Size = UDim2.new(1, -132, 1, -70),
    BackgroundTransparency = 1,
})
local pageTitle = label(content, "Dashboard", 21, COLORS.white, true)
pageTitle.Size = UDim2.new(1, 0, 0, 30)
local pageSubtitle = label(content, "Interface pronta para sua experiência Roblox", 11, COLORS.muted, false)
pageSubtitle.Position = UDim2.fromOffset(0, 30)
pageSubtitle.Size = UDim2.new(1, 0, 0, 24)

local scroll = create("ScrollingFrame", content, {
    Name = "PageContent",
    Position = UDim2.fromOffset(0, 62),
    Size = UDim2.new(1, 0, 1, -62),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = COLORS.purple,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(),
})
create("UIListLayout", scroll, {
    Padding = UDim.new(0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
})
create("UIPadding", scroll, {
    PaddingBottom = UDim.new(0, 10),
    PaddingRight = UDim.new(0, 5),
})

local tabs = {
    { "⌂", "Home" },
    { "♟", "Player" },
    { "◈", "Visual" },
    { "✦", "Tools" },
    { "⚙", "Settings" },
}
local tabButtons = {}
local activeTab = 1

local function makeCard(height)
    local card = create("Frame", scroll, {
        Size = UDim2.new(1, -4, 0, height),
        BackgroundColor3 = COLORS.card,
        BorderSizePixel = 0,
    })
    round(card, 12)
    outline(card, COLORS.cardHover, 0.5)
    return card
end

local function addCardText(card, title, description)
    local titleLabel = label(card, title, 14, COLORS.white, true)
    titleLabel.Position = UDim2.fromOffset(12, 7)
    local descriptionLabel = label(card, description or "", 11, COLORS.muted, false)
    descriptionLabel.Position = UDim2.fromOffset(12, 31)
    descriptionLabel.Size = UDim2.new(1, -24, 0, 24)
end

local function clearPage()
    for _, child in ipairs(scroll:GetChildren()) do
        if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
    scroll.CanvasPosition = Vector2.zero
end

local function addSwitch(title, description, key)
    local card = makeCard(64)
    addCardText(card, title, description)
    local enabled = state[key]
    local switch = create("TextButton", card, {
        Text = "",
        BackgroundColor3 = enabled and COLORS.purple or COLORS.cardHover,
        Size = UDim2.fromOffset(46, 26),
        Position = UDim2.new(1, -58, 0, 19),
        AutoButtonColor = false,
    })
    round(switch, 14)
    local knob = create("Frame", switch, {
        Size = UDim2.fromOffset(18, 18),
        Position = enabled and UDim2.new(1, -22, 0, 4) or UDim2.fromOffset(4, 4),
        BackgroundColor3 = COLORS.white,
    })
    round(knob, 10)
    switch.Activated:Connect(function()
        state[key] = not state[key]
        enabled = state[key]
        animate(switch, { BackgroundColor3 = enabled and COLORS.purple or COLORS.cardHover })
        animate(knob, {
            Position = enabled and UDim2.new(1, -22, 0, 4) or UDim2.fromOffset(4, 4),
        })
    end)
end

local activeSlider = nil
local function addSlider(title, key, minimum, maximum)
    local card = makeCard(84)
    local titleLabel = label(card, title, 14, COLORS.white, true)
    titleLabel.Position = UDim2.fromOffset(12, 7)
    local valueLabel = label(card, tostring(state[key]), 13, COLORS.purpleLight, true)
    valueLabel.Position = UDim2.new(1, -58, 0, 6)
    valueLabel.Size = UDim2.fromOffset(46, 24)
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right

    local bar = create("Frame", card, {
        Position = UDim2.new(0, 12, 0, 54),
        Size = UDim2.new(1, -24, 0, 6),
        BackgroundColor3 = COLORS.cardHover,
        BorderSizePixel = 0,
    })
    round(bar, 5)
    local ratio = math.clamp((state[key] - minimum) / (maximum - minimum), 0, 1)
    local fill = create("Frame", bar, {
        Size = UDim2.new(ratio, 0, 1, 0),
        BackgroundColor3 = COLORS.purple,
        BorderSizePixel = 0,
    })
    round(fill, 5)
    local knob = create("Frame", bar, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(ratio, 0, 0.5, 0),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = COLORS.white,
    })
    round(knob, 10)

    local function updateFromX(x)
        local width = math.max(bar.AbsoluteSize.X, 1)
        local progress = math.clamp((x - bar.AbsolutePosition.X) / width, 0, 1)
        local value = math.floor(minimum + progress * (maximum - minimum) + 0.5)
        state[key] = value
        valueLabel.Text = tostring(value)
        fill.Size = UDim2.new(progress, 0, 1, 0)
        knob.Position = UDim2.new(progress, 0, 0.5, 0)
    end

    local function begin(input)
        activeSlider = updateFromX
        updateFromX(input.Position.X)
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            begin(input)
        end
    end)
    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            begin(input)
        end
    end)
end

UserInputService.InputChanged:Connect(function(input)
    if activeSlider and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        activeSlider(input.Position.X)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        activeSlider = nil
    end
end)

local function notify(message)
    local toast = create("TextLabel", gui, {
        Text = message,
        TextColor3 = COLORS.white,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        BackgroundColor3 = COLORS.cardHover,
        Size = UDim2.new(0.8, 0, 0, 44),
        Position = UDim2.new(0.1, 0, 0, 18),
        ZIndex = 20,
    })
    round(toast, 12)
    outline(toast, COLORS.purple, 0.2)
    task.delay(2.2, function()
        if toast.Parent then
            animate(toast, { BackgroundTransparency = 1, TextTransparency = 1 }, 0.25)
            task.wait(0.3)
            toast:Destroy()
        end
    end)
end

local function renderPage(index)
    activeTab = index
    clearPage()
    pageTitle.Text = tabs[index][2]
    pageSubtitle.Text = ({
        "Resumo e status da interface",
        "Controles de demonstração (não afetam gameplay)",
        "Preferências visuais da interface",
        "Ferramentas rápidas de demonstração",
        "Personalização do painel",
    })[index]

    for tabIndex, button in ipairs(tabButtons) do
        animate(button, {
            BackgroundColor3 = tabIndex == index and COLORS.purple or COLORS.card,
        }, 0.15)
    end

    if index == 1 then
        local welcome = makeCard(88)
        local title = label(welcome, "PERES HUB", 20, COLORS.purpleLight, true)
        title.Position = UDim2.fromOffset(14, 10)
        local desc = label(welcome, "Bem-vindo ao Peres Hub! • Interface Premium", 12, COLORS.white, false)
        desc.Position = UDim2.fromOffset(14, 43)
        local status = label(welcome, "●  INTERFACE ONLINE", 10, COLORS.green, true)
        status.Position = UDim2.fromOffset(14, 64)

        local features = {
            { "▥  FPS Counter", "Mostra um indicador de FPS (prévia)", "glow" },
            { "☻  Emotes", "Demonstração visual de emotes", "particles" },
            { "➤  Fly Mode", "Opção ilustrativa de interface", "compact" },
            { "ϟ  Performance", "Preferência visual de desempenho", "transitions" },
            { "◇  Interface Premium", "Menu moderno e fluido", "theme" },
        }
        for _, feature in ipairs(features) do
            addSwitch(feature[1], feature[2], feature[3])
        end
        local more = makeCard(64)
        addCardText(more, "★  Mais funções", "Explore as abas Player, Visual e Settings.")
    elseif index == 2 then
        local preview = makeCard(86)
        addCardText(preview, "♟  Player Avatar Preview", "Prévia do personagem e controles da interface.")
        local avatar = makeCard(62)
        addCardText(avatar, "Seu personagem", "Prévia ilustrativa • Os controles abaixo são demonstrações.")
        addSlider("Speed preview (simulado)", "speedPreview", 0, 100)
        addSlider("Jump preview (simulado)", "jumpPreview", 0, 150)
    elseif index == 3 then
        addSwitch("Remover efeitos (prévia)", "Demonstração de preferência visual", "glow")
        addSwitch("Melhorar gráficos (prévia)", "Demonstração de preferência visual", "particles")
        addSwitch("Modo noturno", "Tema escuro da interface", "theme")
        addSwitch("Sem neblina (prévia)", "Apenas uma opção ilustrativa", "compact")
    elseif index == 4 then
        local utility = makeCard(94)
        addCardText(utility, "Ferramentas rápidas", "Teste o sistema de notificações do PeresHub.")
        local action = create("TextButton", utility, {
            Text = "MOSTRAR NOTIFICAÇÃO",
            TextSize = 12,
            Font = Enum.Font.GothamBold,
            TextColor3 = COLORS.white,
            BackgroundColor3 = COLORS.purple,
            Position = UDim2.fromOffset(12, 56),
            Size = UDim2.new(1, -24, 0, 28),
            AutoButtonColor = false,
        })
        round(action, 8)
        action.Activated:Connect(function()
            notify("PeresHub • Tudo certo!")
        end)
    elseif index == 5 then
        addSwitch("Transições animadas", "Ativar animações da interface", "transitions")
        addSwitch("Accent glow", "Preferência visual roxa", "glow")
        addSwitch("Compact UI", "Preferência mantida durante a sessão", "compact")
        local about = makeCard(74)
        addCardText(about, "PERES HUB • v2.1", "Design inspirado no projeto original do Figma.")
    end
end

for index, tab in ipairs(tabs) do
    local button = create("TextButton", sidebar, {
        Text = tab[1] .. "  " .. tab[2],
        TextSize = 12,
        Font = Enum.Font.GothamSemibold,
        TextColor3 = COLORS.white,
        TextXAlignment = Enum.TextXAlignment.Left,
        BackgroundColor3 = COLORS.card,
        Position = UDim2.new(0, 8, 0, 12 + (index - 1) * 47),
        Size = UDim2.new(1, -16, 0, 39),
        AutoButtonColor = false,
    })
    round(button, 9)
    tabButtons[index] = button
    button.Activated:Connect(function()
        renderPage(index)
    end)
end

local function setPanelVisible(visible)
    panel.Visible = visible
    openButton.Visible = not visible
end
closeButton.Activated:Connect(function()
    setPanelVisible(false)
end)
openButton.Activated:Connect(function()
    setPanelVisible(true)
    panel.Position = UDim2.fromScale(0.5, 0.47)
    animate(panel, { Position = UDim2.fromScale(0.5, 0.5) }, 0.22)
end)

-- Arrastar pelo cabeçalho (mouse e toque)
local dragging = false
local dragStart
local panelStart
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        panelStart = panel.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(
            panelStart.X.Scale, panelStart.X.Offset + delta.X,
            panelStart.Y.Scale, panelStart.Y.Offset + delta.Y
        )
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

renderPage(1)
notify("PeresHub carregado!")
