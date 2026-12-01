-- PERES HUB | Authorized Roblox Studio test UI
-- Install as a LocalScript in StarterPlayerScripts (your own experience).
-- Demo key only: client-side validation is NOT security.
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local RunService=game:GetService("RunService")
local player=Players.LocalPlayer
local gui=Instance.new("ScreenGui"); gui.Name="PeresHub";gui.ResetOnSpawn=false;gui.IgnoreGuiInset=true;gui.Parent=player:WaitForChild("PlayerGui")
local C={bg=Color3.fromRGB(9,7,16),panel=Color3.fromRGB(15,12,25),card=Color3.fromRGB(25,20,38),purple=Color3.fromRGB(155,42,255),purple2=Color3.fromRGB(190,95,255),white=Color3.fromRGB(245,242,255),muted=Color3.fromRGB(166,155,184),green=Color3.fromRGB(40,230,130)}
local function corner(o,r) local c=Instance.new("UICorner");c.CornerRadius=UDim.new(0,r);c.Parent=o end
local function stroke(o,col,t) local s=Instance.new("UIStroke");s.Color=col;s.Thickness=t or 1;s.Transparency=.2;s.Parent=o end
local function tween(o,props,d) TweenService:Create(o,TweenInfo.new(d or .25,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),props):Play() end
local function make(parent,cls,props) local o=Instance.new(cls);for k,v in pairs(props) do o[k]=v end;o.Parent=parent;return o end
local function label(parent,text,size,color,bold) return make(parent,"TextLabel",{BackgroundTransparency=1,Text=text,TextSize=size,TextColor3=color,Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,Size=UDim2.new(1,0,0,30),Parent=parent}) end
local function button(parent,text,size) local b=make(parent,"TextButton",{Text=text,TextSize=size or 15,Font=Enum.Font.GothamBold,TextColor3=C.white,BackgroundColor3=C.card,AutoButtonColor=false,Size=UDim2.new(1,0,0,44)});corner(b,10);return b end
local main=make(gui,"Frame",{Size=UDim2.fromScale(.84,.76),Position=UDim2.fromScale(.5,.54),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=C.panel,Visible=false});corner(main,20);stroke(main,C.purple,2)
local scale=make(main,"UIScale",{Scale=1})
local side=make(main,"Frame",{Size=UDim2.new(0,168,1,0),BackgroundColor3=C.bg});corner(side,18)
label(side,"♛  PERES HUB",16,C.purple2,true).Position=UDim2.new(0,16,0,18)
local content=make(main,"Frame",{Position=UDim2.new(0,178,0,12),Size=UDim2.new(1,-190,1,-24),BackgroundTransparency=1})
local close=button(main,"×",24);close.Size=UDim2.new(0,48,0,44);close.Position=UDim2.new(1,-58,0,10)
local navNames={"⌂   Home","♟   Player","◉   Visual","⚙   Misc","☷   Settings"}
local navBtns={}
for i,n in ipairs(navNames) do local b=button(side,n,14);b.Position=UDim2.new(0,12,0,100+(i-1)*52);b.Size=UDim2.new(1,-24,0,42);b.TextXAlignment=Enum.TextXAlignment.Left;navBtns[i]=b end
local pageTitle=label(content,"Home",25,C.white,true);pageTitle.Size=UDim2.new(1,0,0,38)
local sub=label(content,"Bem-vindo ao Peres Hub",13,C.muted,false);sub.Position=UDim2.new(0,0,0,38)
local pages={}
local function clearPage() for _,v in ipairs(content:GetChildren()) do if v~=pageTitle and v~=sub then v:Destroy() end end end
local function card(parent,y,h) local f=make(parent,"Frame",{Position=UDim2.new(0,0,0,y),Size=UDim2.new(1,0,0,h),BackgroundColor3=C.card});corner(f,14);stroke(f,Color3.fromRGB(55,38,80),1);return f end
local function switch(parent,y,title,desc,initial,callback)
 local f=card(parent,y,64);local t=label(f,title,15,C.white,true);t.Position=UDim2.new(0,14,0,6);t.Size=UDim2.new(.7,0,0,24)
 local d=label(f,desc,11,C.muted,false);d.Position=UDim2.new(0,14,0,32);d.Size=UDim2.new(.72,0,0,20)
 local b=make(f,"TextButton",{Position=UDim2.new(1,-58,0,18),Size=UDim2.new(0,44,0,28),Text="",BackgroundColor3=initial and C.purple or Color3.fromRGB(65,58,76),AutoButtonColor=false});corner(b,15)
 local knob=make(b,"Frame",{Position=initial and UDim2.new(1,-24,0,4) or UDim2.new(0,4,0,4),Size=UDim2.new(0,20,0,20),BackgroundColor3=C.white});corner(knob,10)
 local state=initial; b.Activated:Connect(function() state=not state;tween(b,{BackgroundColor3=state and C.purple or Color3.fromRGB(65,58,76)});tween(knob,{Position=state and UDim2.new(1,-24,0,4) or UDim2.new(0,4,0,4)});callback(state) end)
 return f
end
local function slider(parent,y,title,min,max,default,callback)
 local f=card(parent,y,82);label(f,title,14,C.white,true).Position=UDim2.new(0,14,0,5)
 local valueText=label(f,tostring(default),13,C.purple2,true);valueText.Position=UDim2.new(1,-70,0,5);valueText.TextXAlignment=Enum.TextXAlignment.Right;valueText.Size=UDim2.new(0,55,0,26)
 local bar=make(f,"Frame",{Position=UDim2.new(0,14,0,48),Size=UDim2.new(1,-28,0,8),BackgroundColor3=Color3.fromRGB(58,48,74)});corner(bar,5)
 local fill=make(bar,"Frame",{Size=UDim2.new((default-min)/(max-min),0,1,0),BackgroundColor3=C.purple});corner(fill,5)
 local knob=make(bar,"TextButton",{Size=UDim2.new(0,22,0,22),Position=UDim2.new((default-min)/(max-min),-11,.5,-11),Text="",BackgroundColor3=C.white,AutoButtonColor=false});corner(knob,12)
 local dragging=false
 local function set(x) local pct=math.clamp((x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1);local v=math.floor(min+pct*(max-min));fill.Size=UDim2.new(pct,0,1,0);knob.Position=UDim2.new(pct,-11,.5,-11);valueText.Text=tostring(v);callback(v) end
 knob.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true end end)
 knob.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end end)
 bar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then set(i.Position.X) end end)
 RunService.RenderStepped:Connect(function() if dragging then local mouse=player:GetMouse();set(mouse.X) end end)
 return f
end
local function setPage(i)
 clearPage();pageTitle.Text=({ "Home","Player","Visual","Misc","Settings"})[i];sub.Text=({ "Bem-vindo ao Peres Hub!","Ajustes de personagem no seu jogo","Ajustes de visualização","Ferramentas de teste","Personalize o painel"})[i]
 for j,b in ipairs(navBtns) do tween(b,{BackgroundColor3=j==i and C.purple or C.card}) end
 if i==1 then
 switch(content,86,"FPS display","Indicador visual demonstrativo",true,function() end)
 switch(content,158,"Interface compacta","Demonstração de alternância",false,function() end)
 local st=card(content,230,64);label(st,"Status",15,C.white,true).Position=UDim2.new(0,14,0,6);label(st,"Painel de teste • experiência própria",12,C.green,false).Position=UDim2.new(0,14,0,32)
 elseif i==2 then
 local vp=make(content,"ViewportFrame",{Position=UDim2.new(0,0,0,86),Size=UDim2.new(0,1,0,180),BackgroundColor3=C.card});corner(vp,14);stroke(vp,C.purple,1)
 local world=Instance.new("WorldModel");world.Parent=vp
 local cam=Instance.new("Camera");cam.Parent=vp;vp.CurrentCamera=cam
 local function avatar() local ch=player.Character;if ch then local cl=ch:Clone();for _,obj in ipairs(cl:GetDescendants()) do if obj:IsA("Script") or obj:IsA("LocalScript") then obj:Destroy() end end;cl.Parent=world;cl:PivotTo(CFrame.new());cam.CFrame=CFrame.new(Vector3.new(0,2.2,6),Vector3.new(0,1.3,0)) end end
 avatar()
 local speed=16;local jump=50
 slider(content,280,"Velocidade",8,100,speed,function(v) speed=v;local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid");if h then h.WalkSpeed=v end end)
 slider(content,372,"Pulo",20,150,jump,function(v) jump=v;local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid");if h then h.UseJumpPower=true;h.JumpPower=v end end)
 local reset=button(content,"Restaurar padrão (16 / 50)",14);reset.Position=UDim2.new(0,0,0,464);reset.Activated:Connect(function() speed=16;jump=50;local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid");if h then h.WalkSpeed=16;h.UseJumpPower=true;h.JumpPower=50 end;setPage(2) end)
 elseif i==3 then
 switch(content,86,"Reduzir efeitos","Opção demonstrativa para o teu jogo",false,function() end)
 switch(content,158,"Modo escuro","Opção demonstrativa",false,function() end)
 switch(content,230,"Mostrar partículas","Opção demonstrativa",true,function() end)
 elseif i==4 then
 local c=card(content,86,74);label(c,"Ferramentas de teste",15,C.white,true).Position=UDim2.new(0,14,0,6);label(c,"Este espaço pode receber ferramentas autorizadas do teu jogo.",12,C.muted,false).Position=UDim2.new(0,14,0,34)
 elseif i==5 then
 switch(content,86,"Minimizar ao fechar","Botão de minimizar",true,function() end)
 switch(content,158,"Tema roxo","Tema atual",true,function() end)
 local c=card(content,230,64);label(c,"Interface • Peres Hub v1.0",13,C.purple2,true).Position=UDim2.new(0,14,0,18)
 end
end
for i,b in ipairs(navBtns) do b.Activated:Connect(function() setPage(i) end) end
close.Activated:Connect(function() tween(main,{Position=UDim2.fromScale(.5,1.4),BackgroundTransparency=1},.22);task.wait(.24);main.Visible=false;main.BackgroundTransparency=0;main.Position=UDim2.fromScale(.5,.54) end)
local keyScreen=make(gui,"Frame",{Size=UDim2.fromScale(.34,.46),Position=UDim2.fromScale(.5,.5),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=C.panel});corner(keyScreen,20);stroke(keyScreen,C.purple,2)
label(keyScreen,"♛",36,C.purple2,true).Size=UDim2.new(1,0,0,60)
label(keyScreen,"PERES HUB",26,C.white,true).Position=UDim2.new(0,20,0,60);label(keyScreen,"MOD MENU PREMIUM",12,C.muted,true).Position=UDim2.new(0,20,0,95)
label(keyScreen,"VERIFICAÇÃO DE KEY",16,C.white,true).Position=UDim2.new(0,20,0,135)
label(keyScreen,"Digite a chave demonstrativa para continuar.",12,C.muted,false).Position=UDim2.new(0,20,0,165)
local input=make(keyScreen,"TextBox",{Position=UDim2.new(0,20,0,205),Size=UDim2.new(1,-40,0,42),BackgroundColor3=C.card,Text="",PlaceholderText="Digite a chave...",PlaceholderColor3=C.muted,TextColor3=C.white,Font=Enum.Font.Gotham,TextSize=14});corner(input,10);stroke(input,C.purple,1)
local verify=button(keyScreen,"✓  VERIFICAR KEY",15);verify.Position=UDim2.new(0,20,0,260);verify.Size=UDim2.new(1,-40,0,46);verify.BackgroundColor3=C.purple
label(keyScreen,"PERES HUB • Demo • Acesso de teste",11,C.muted,false).Position=UDim2.new(0,20,1,-36)
verify.Activated:Connect(function()
 if input.Text=="PERES-DEMO-2026" or input.Text=="PERES-DEMO" then
 verify.Text="✓  CHAVE ACEITA";tween(verify,{BackgroundColor3=C.green},.15)
 for _=1,18 do local particle=make(keyScreen,"Frame",{Size=UDim2.new(0,math.random(4,10),0,math.random(4,10)),Position=UDim2.new(math.random(),0,math.random(),0),BackgroundColor3=C.purple2});tween(particle,{Position=UDim2.new(math.random(),0,math.random(),0),BackgroundTransparency=1,Rotation=180},.5);task.delay(.5,function()particle:Destroy()end) end
 tween(keyScreen,{Size=UDim2.fromScale(.01,.01),Rotation=8,BackgroundTransparency=1},.5);task.wait(.52);keyScreen:Destroy()
 main.Visible=true;main.Position=UDim2.fromScale(.5,-.5);main.Size=UDim2.fromScale(.84,.76);tween(main,{Position=UDim2.fromScale(.5,.54)},.55);setPage(1)
 else verify.Text="✕  KEY INVÁLIDA";tween(verify,{BackgroundColor3=Color3.fromRGB(175,45,65)},.2);task.wait(.8);verify.Text="✓  VERIFICAR KEY";tween(verify,{BackgroundColor3=C.purple},.2) end
end)
-- Floating reopen button
local reopen=make(gui,"TextButton",{Text="♛",TextSize=24,Font=Enum.Font.GothamBold,TextColor3=C.white,BackgroundColor3=C.panel,Size=UDim2.new(0,56,0,56),Position=UDim2.new(0,20,0,.45),Visible=false});corner(reopen,28);stroke(reopen,C.purple,2)
reopen.Activated:Connect(function()main.Visible=true;reopen.Visible=false;tween(main,{Position=UDim2.fromScale(.5,.54)},.3)end)
close.Activated:Connect(function()task.delay(.25,function()if not main.Visible then reopen.Visible=true end end)end)
player.CharacterAdded:Connect(function(char) task.wait(.5);local h=char:FindFirstChildOfClass("Humanoid");if h then h.WalkSpeed=16;h.UseJumpPower=true;h.JumpPower=50 end end)
