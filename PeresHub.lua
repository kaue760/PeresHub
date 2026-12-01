-- PERES HUB | Interface prototype for Roblox Studio / authorized experiences
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local player=Players.LocalPlayer
local gui=Instance.new("ScreenGui"); gui.Name="PeresHub"; gui.ResetOnSpawn=false; gui.Parent=player:WaitForChild("PlayerGui")
local purple=Color3.fromRGB(150,45,255); local dark=Color3.fromRGB(12,10,20); local card=Color3.fromRGB(25,21,37); local muted=Color3.fromRGB(170,160,190)
local function corner(o,r) local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r); c.Parent=o end
local function stroke(o,col,t) local s=Instance.new("UIStroke"); s.Color=col; s.Thickness=t or 1; s.Transparency=.25; s.Parent=o end
local function label(parent,text,size,color,bold) local l=Instance.new("TextLabel"); l.BackgroundTransparency=1; l.Text=text; l.TextSize=size; l.TextColor3=color; l.Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=parent; return l end
local panel=Instance.new("Frame"); panel.Size=UDim2.new(.82,0,.72,0); panel.Position=UDim2.new(.5,0,.5,0); panel.AnchorPoint=Vector2.new(.5,.5); panel.BackgroundColor3=dark; panel.Parent=gui; panel.ClipsDescendants=true; corner(panel,16); stroke(panel,purple,2)
local scale=Instance.new("UISizeConstraint"); scale.MaxSize=Vector2.new(850,560); scale.MinSize=Vector2.new(320,330); scale.Parent=panel
local sidebar=Instance.new("Frame"); sidebar.Size=UDim2.new(0,145,1,0); sidebar.BackgroundColor3=Color3.fromRGB(15,12,24); sidebar.Parent=panel
local brand=label(sidebar,"♛  PERES\n     HUB",22,Color3.new(1,1,1),true); brand.Size=UDim2.new(1,-14,0,70); brand.Position=UDim2.fromOffset(12,10); brand.TextColor3=purple
local nav=Instance.new("Frame"); nav.BackgroundTransparency=1; nav.Position=UDim2.fromOffset(8,92); nav.Size=UDim2.new(1,-16,0,210); nav.Parent=sidebar
local navlist=Instance.new("UIListLayout"); navlist.Padding=UDim.new(0,7); navlist.Parent=nav
local contentFrame=Instance.new("Frame"); contentFrame.Position=UDim2.new(0,145,0,0); contentFrame.Size=UDim2.new(1,-145,1,0); contentFrame.BackgroundTransparency=1; contentFrame.Parent=panel
local top=Instance.new("Frame"); top.Size=UDim2.new(1,0,0,65); top.BackgroundTransparency=1; top.Parent=contentFrame
local pageTitle=label(top,"⌂  Home",23,Color3.new(1,1,1),true); pageTitle.Position=UDim2.fromOffset(18,12); pageTitle.Size=UDim2.new(1,-80,0,30)
local subtitle=label(top,"Bem-vindo ao Peres Hub!",12,muted,false); subtitle.Position=UDim2.fromOffset(20,40); subtitle.Size=UDim2.new(1,-30,0,20)
local close=Instance.new("TextButton"); close.Size=UDim2.fromOffset(34,34); close.Position=UDim2.new(1,-42,0,10); close.Text="×"; close.TextSize=26; close.TextColor3=Color3.new(1,1,1); close.BackgroundColor3=card; close.Parent=top; corner(close,9)
local pages={}; local selected="Home"
local body=Instance.new("ScrollingFrame"); body.Position=UDim2.fromOffset(12,68); body.Size=UDim2.new(1,-24,1,-112); body.BackgroundTransparency=1; body.BorderSizePixel=0; body.ScrollBarThickness=3; body.CanvasSize=UDim2.new(0,0,0,0); body.Parent=contentFrame
local grid=Instance.new("UIGridLayout"); grid.CellSize=UDim2.new(1,-8,0,82); grid.CellPadding=UDim2.fromOffset(8,8); grid.Parent=body
grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() body.CanvasSize=UDim2.new(0,0,0,grid.AbsoluteContentSize.Y+12) end)
local function clearCards() for _,v in ipairs(body:GetChildren()) do if v:IsA("Frame") then v:Destroy() end end end
local function cardRow(titleText,descText,default)
 local c=Instance.new("Frame"); c.BackgroundColor3=card; c.Parent=body; corner(c,12); stroke(c,Color3.fromRGB(65,45,95))
 local t=label(c,titleText,15,Color3.new(1,1,1),true); t.Position=UDim2.fromOffset(12,12); t.Size=UDim2.new(1,-70,0,22)
 local d=label(c,descText,11,muted,false); d.Position=UDim2.fromOffset(12,39); d.Size=UDim2.new(1,-70,0,20)
 local toggle=Instance.new("TextButton"); toggle.Size=UDim2.fromOffset(42,24); toggle.Position=UDim2.new(1,-54,.5,-12); toggle.Text=""; toggle.BackgroundColor3=default and purple or Color3.fromRGB(55,50,65); toggle.Parent=c; corner(toggle,12)
 local dot=Instance.new("Frame"); dot.Size=UDim2.fromOffset(18,18); dot.Position=default and UDim2.new(1,-21,0,3) or UDim2.fromOffset(3,3); dot.BackgroundColor3=Color3.new(1,1,1); dot.Parent=toggle; corner(dot,10)
 local on=default; toggle.MouseButton1Click:Connect(function() on=not on; toggle.BackgroundColor3=on and purple or Color3.fromRGB(55,50,65); dot.Position=on and UDim2.new(1,-21,0,3) or UDim2.fromOffset(3,3) end)
 return c
end
local function showPage(name)
 selected=name; clearCards(); pageTitle.Text=({Home="⌂  Home",Player="♟  Player",Visual="◉  Visual",Misc="⚙  Misc",Settings="☷  Settings"})[name] or name
 subtitle.Text=({Home="Bem-vindo ao Peres Hub!",Player="Visualização de opções de personagem",Visual="Opções visuais de demonstração",Misc="Recursos de interface",Settings="Personalize a interface"})[name] or ""
 if name=="Home" then cardRow("FPS Counter","Exibe a taxa de quadros",true); cardRow("Interface Premium","Tema e acabamento visual",true); cardRow("Status","Protótipo de interface • Studio",true); cardRow("Mais Funções","Controles demonstrativos",false)
 elseif name=="Player" then cardRow("Seu Jogador","Prévia de opções (sem alterar gameplay)",false); cardRow("Velocidade","Controle ilustrativo",false); cardRow("Pulo","Controle ilustrativo",false); cardRow("Avatar Preview","Prévia indisponível neste protótipo",false)
 elseif name=="Visual" then cardRow("Remover Efeitos","Alternância visual de demonstração",false); cardRow("Melhorar Gráficos","Alternância de demonstração",true); cardRow("Modo Noturno","Alternância de demonstração",false); cardRow("Sem Neblina","Alternância de demonstração",true)
 elseif name=="Misc" then cardRow("Interface Compacta","Demonstração",false); cardRow("Atalho de Reabrir","Botão flutuante",true)
 else cardRow("Posição do Menu","Centralizado",true); cardRow("Tema do HUD","Roxo",true); cardRow("Transparência","Ajuste ilustrativo",true); cardRow("Atalhos","Controles demonstrativos",false) end
end
for _,item in ipairs({"Home","Player","Visual","Misc","Settings"}) do local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,0,38); b.Text="  "..({Home="⌂",Player="♟",Visual="◉",Misc="⚙",Settings="☷"})[item].."  "..item; b.TextXAlignment=Enum.TextXAlignment.Left; b.TextSize=14; b.Font=Enum.Font.GothamBold; b.TextColor3=Color3.new(1,1,1); b.BackgroundColor3=card; b.Parent=nav; corner(b,9); b.MouseButton1Click:Connect(function() showPage(item) end) end
local footer=label(contentFrame,"♛ PERES HUB  •  Interface demo",11,purple,true); footer.Position=UDim2.new(0,18,1,-34); footer.Size=UDim2.new(1,-30,0,22)
local reopen=Instance.new("TextButton"); reopen.Size=UDim2.fromOffset(52,52); reopen.Position=UDim2.new(1,-65,.5,-26); reopen.Text="♛"; reopen.TextSize=24; reopen.TextColor3=Color3.new(1,1,1); reopen.BackgroundColor3=purple; reopen.Visible=false; reopen.Parent=gui; corner(reopen,26)
close.MouseButton1Click:Connect(function() panel.Visible=false; reopen.Visible=true end); reopen.MouseButton1Click:Connect(function() panel.Visible=true; reopen.Visible=false end)
showPage("Home")
