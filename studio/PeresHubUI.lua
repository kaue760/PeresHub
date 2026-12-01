-- PeresHub UI prototype for an experience you own / are authorized to develop.
-- Place as a LocalScript in StarterPlayerScripts or StarterGui.
-- Demo key is cosmetic client-side only; do not use it for real security.
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local player=Players.LocalPlayer
local gui=Instance.new("ScreenGui"); gui.Name="PeresHubUI"; gui.ResetOnSpawn=false; gui.Parent=player:WaitForChild("PlayerGui")
local C={bg=Color3.fromRGB(10,8,17),panel=Color3.fromRGB(17,14,28),card=Color3.fromRGB(26,22,40),purple=Color3.fromRGB(145,45,255),violet=Color3.fromRGB(190,95,255),white=Color3.fromRGB(245,242,255),muted=Color3.fromRGB(175,165,192),green=Color3.fromRGB(45,230,125)}
local function corner(o,r) local x=Instance.new("UICorner"); x.CornerRadius=UDim.new(0,r); x.Parent=o end
local function outline(o,col,thick) local x=Instance.new("UIStroke"); x.Color=col; x.Thickness=thick or 1; x.Transparency=.25; x.Parent=o end
local function label(p,txt,size,col,bold) local x=Instance.new("TextLabel"); x.BackgroundTransparency=1; x.Text=txt; x.TextColor3=col; x.TextSize=size; x.Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham; x.Parent=p; return x end
local function button(p,txt,size) local x=Instance.new("TextButton"); x.Text=txt; x.TextSize=size or 14; x.Font=Enum.Font.GothamBold; x.TextColor3=C.white; x.BackgroundColor3=C.card; x.Parent=p; corner(x,9); return x end
local function panel(p,size,pos) local x=Instance.new("Frame"); x.Size=size; x.Position=pos; x.BackgroundColor3=C.panel; x.Parent=p; corner(x,16); outline(x,C.purple,1.5); return x end
local root=Instance.new("Frame"); root.BackgroundTransparency=1; root.Size=UDim2.fromScale(1,1); root.Parent=gui
local keyPanel=panel(root,UDim2.new(.86,0,.64,0),UDim2.new(.5,0,.5,0)); keyPanel.AnchorPoint=Vector2.new(.5,.5); keyPanel.Size=UDim2.new(.86,0,.64,0)
local limit=Instance.new("UISizeConstraint"); limit.MaxSize=Vector2.new(500,430); limit.MinSize=Vector2.new(310,320); limit.Parent=keyPanel
local crown=label(keyPanel,"♛",54,C.violet,true); crown.Size=UDim2.new(1,0,0,70); crown.Position=UDim2.fromOffset(0,16)
local logo=label(keyPanel,"PERES HUB",30,C.white,true); logo.Size=UDim2.new(1,0,0,40); logo.Position=UDim2.fromOffset(0,80)
local sub=label(keyPanel,"VERIFICAÇÃO DE ACESSO • UI DEMO",12,C.muted,true); sub.Size=UDim2.new(1,0,0,24); sub.Position=UDim2.fromOffset(0,122)
local desc=label(keyPanel,"Digite a chave demonstrativa para abrir o protótipo.",14,C.muted,false); desc.TextWrapped=true; desc.Size=UDim2.new(1,-36,0,42); desc.Position=UDim2.fromOffset(18,157)
local input=Instance.new("TextBox"); input.PlaceholderText="Digite a chave..."; input.Text=""; input.ClearTextOnFocus=false; input.Size=UDim2.new(1,-38,0,44); input.Position=UDim2.fromOffset(19,205); input.BackgroundColor3=C.bg; input.TextColor3=C.white; input.PlaceholderColor3=C.muted; input.Font=Enum.Font.Gotham; input.TextSize=16; input.Parent=keyPanel; corner(input,10); outline(input,C.purple)
local verify=button(keyPanel,"✓   VERIFICAR CHAVE",15); verify.Size=UDim2.new(1,-38,0,44); verify.Position=UDim2.fromOffset(19,260); verify.BackgroundColor3=C.purple
local keymsg=label(keyPanel,"Protótipo: chave de demonstração  PERES-DEMO",11,C.muted,false); keymsg.Size=UDim2.new(1,-30,0,22); keymsg.Position=UDim2.fromOffset(15,310)
local main=panel(root,UDim2.new(.92,0,.78,0),UDim2.new(.5,0,.5,0)); main.AnchorPoint=Vector2.new(.5,.5); main.Visible=false; main.ClipsDescendants=true
local mainLimit=Instance.new("UISizeConstraint"); mainLimit.MaxSize=Vector2.new(900,600); mainLimit.MinSize=Vector2.new(330,380); mainLimit.Parent=main
local side=Instance.new("Frame"); side.Size=UDim2.new(0,142,1,0); side.BackgroundColor3=C.bg; side.Parent=main
local sideLogo=label(side,"♛\nPERES\nHUB",23,C.violet,true); sideLogo.Size=UDim2.new(1,0,0,88); sideLogo.Position=UDim2.fromOffset(0,10)
local sideNav=Instance.new("Frame"); sideNav.BackgroundTransparency=1; sideNav.Position=UDim2.fromOffset(8,105); sideNav.Size=UDim2.new(1,-16,0,245); sideNav.Parent=side
local sideLayout=Instance.new("UIListLayout"); sideLayout.Padding=UDim.new(0,8); sideLayout.Parent=sideNav
local content=Instance.new("Frame"); content.Position=UDim2.new(0,142,0,0); content.Size=UDim2.new(1,-142,1,0); content.BackgroundTransparency=1; content.Parent=main
local head=Instance.new("Frame"); head.Size=UDim2.new(1,0,0,66); head.BackgroundTransparency=1; head.Parent=content
local heading=label(head,"⌂  Home",22,C.white,true); heading.Position=UDim2.fromOffset(16,10); heading.Size=UDim2.new(1,-30,0,28)
local headSub=label(head,"Bem-vindo ao Peres Hub!",12,C.muted,false); headSub.Position=UDim2.fromOffset(18,39); headSub.Size=UDim2.new(1,-30,0,20)
local close=button(head,"×",25); close.Size=UDim2.fromOffset(36,36); close.Position=UDim2.new(1,-44,0,8)
local page=Instance.new("ScrollingFrame"); page.Position=UDim2.fromOffset(12,68); page.Size=UDim2.new(1,-24,1,-112); page.BackgroundTransparency=1; page.BorderSizePixel=0; page.ScrollBarThickness=3; page.Parent=content
local layout=Instance.new("UIGridLayout"); layout.CellSize=UDim2.new(1,-8,0,82); layout.CellPadding=UDim2.fromOffset(8,8); layout.Parent=page
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() page.CanvasSize=UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+8) end)
local footer=label(content,"♛  PERES HUB   •   Protótipo de interface",11,C.violet,true); footer.Position=UDim2.new(0,16,1,-32); footer.Size=UDim2.new(1,-30,0,22)
local reopen=button(root,"♛",22); reopen.Size=UDim2.fromOffset(52,52); reopen.Position=UDim2.new(1,-66,.5,-26); reopen.BackgroundColor3=C.purple; reopen.Visible=false
local currentPage="Home"; local avatarConnections={}
local function clear() for _,o in ipairs(page:GetChildren()) do if o:IsA("Frame") or o:IsA("ViewportFrame") then o:Destroy() end end; for _,c in ipairs(avatarConnections) do c:Disconnect() end; avatarConnections={} end
local function tile(titleText,subText,default)
 local f=Instance.new("Frame"); f.BackgroundColor3=C.card; f.Parent=page; corner(f,12); outline(f,Color3.fromRGB(70,48,100))
 local t=label(f,titleText,14,C.white,true); t.Position=UDim2.fromOffset(12,12); t.Size=UDim2.new(1,-65,0,22); t.TextXAlignment=Enum.TextXAlignment.Left
 local d=label(f,subText,11,C.muted,false); d.Position=UDim2.fromOffset(12,39); d.Size=UDim2.new(1,-65,0,20); d.TextXAlignment=Enum.TextXAlignment.Left
 local tog=button(f,"",12); tog.Size=UDim2.fromOffset(42,24); tog.Position=UDim2.new(1,-54,.5,-12); tog.BackgroundColor3=default and C.purple or Color3.fromRGB(60,55,70)
 local dot=Instance.new("Frame"); dot.Size=UDim2.fromOffset(18,18); dot.Position=default and UDim2.new(1,-21,0,3) or UDim2.fromOffset(3,3); dot.BackgroundColor3=C.white; dot.Parent=tog; corner(dot,10)
 local on=default; tog.MouseButton1Click:Connect(function() on=not on; tog.BackgroundColor3=on and C.purple or Color3.fromRGB(60,55,70); dot.Position=on and UDim2.new(1,-21,0,3) or UDim2.fromOffset(3,3) end)
end
local function avatarTile()
 local f=Instance.new("Frame"); f.BackgroundColor3=C.card; f.Parent=page; corner(f,12); outline(f,C.purple)
 local ttl=label(f,"Seu personagem",15,C.white,true); ttl.Position=UDim2.fromOffset(12,10); ttl.Size=UDim2.new(1,-20,0,25)
 local viewport=Instance.new("ViewportFrame"); viewport.Position=UDim2.fromOffset(10,40); viewport.Size=UDim2.new(1,-20,1,-50); viewport.BackgroundColor3=C.bg; viewport.Parent=f; corner(viewport,10)
 local world=Instance.new("WorldModel"); world.Parent=viewport; local camera=Instance.new("Camera"); camera.Parent=viewport; viewport.CurrentCamera=camera
 local char=player.Character or player.CharacterAdded:Wait(); char.Archivable=true; local clone=char:Clone(); clone.Parent=world
 for _,obj in ipairs(clone:GetDescendants()) do if obj:IsA("Script") or obj:IsA("LocalScript") then obj:Destroy() end end
 local pivot=clone:GetPivot(); clone:PivotTo(CFrame.new(0,0,0)); camera.CFrame=CFrame.new(Vector3.new(0,2.5,7),Vector3.new(0,1.5,0))
 table.insert(avatarConnections,RunService.RenderStepped:Connect(function(dt) if clone.Parent then clone:PivotTo(clone:GetPivot()*CFrame.Angles(0,dt*.45,0)) end end))
end
local function show(name)
 currentPage=name; layout.CellSize=UDim2.new(1,-8,0,name=="Player" and 230 or 82); clear(); heading.Text=({Home="⌂  Home",Player="♟  Player",Visual="◉  Visual",Misc="⚙  Misc",Settings="☷  Settings"})[name] or name
 headSub.Text=({Home="Bem-vindo ao Peres Hub!",Player="Prévia 3D do seu avatar",Visual="Controles visuais demonstrativos",Misc="Recursos extras da interface",Settings="Personalize seu painel"})[name] or ""
 if name=="Home" then tile("FPS Counter","Indicador demonstrativo",true); tile("Status","Protótipo • experiência autorizada",true); tile("Interface Premium","Visual do painel",true); tile("Mais Funções","Cartões demonstrativos",false)
 elseif name=="Player" then avatarTile(); tile("Movimento","Controles ilustrativos sem efeito de gameplay",false); tile("Personalização","Opções de exemplo",false)
 elseif name=="Visual" then tile("Remover Efeitos","Controle ilustrativo",false); tile("Melhorar Gráficos","Controle ilustrativo",true); tile("Modo Noturno","Controle ilustrativo",false); tile("Sem Neblina","Controle ilustrativo",true)
 elseif name=="Misc" then tile("Atalho de Interface","Demo",true); tile("Compactar painel","Demo",false)
 else tile("Posição do Menu","Centro (demo)",true); tile("Tema do HUD","Roxo",true); tile("Transparência","Ajuste ilustrativo",true); tile("Atalhos","Ajustes demonstrativos",false) end
end
for _,n in ipairs({"Home","Player","Visual","Misc","Settings"}) do local b=button(sideNav,({Home="⌂",Player="♟",Visual="◉",Misc="⚙",Settings="☷"})[n].."   "..n,14); b.Size=UDim2.new(1,0,0,38); b.TextXAlignment=Enum.TextXAlignment.Left; b.MouseButton1Click:Connect(function() show(n) end) end
verify.MouseButton1Click:Connect(function() if input.Text=="PERES-DEMO" then keyPanel.Visible=false; main.Visible=true; show("Home") else keymsg.Text="Chave inválida. Use PERES-DEMO (demo)."; keymsg.TextColor3=Color3.fromRGB(255,95,95) end end)
close.MouseButton1Click:Connect(function() main.Visible=false; reopen.Visible=true end); reopen.MouseButton1Click:Connect(function() main.Visible=true; reopen.Visible=false end)
