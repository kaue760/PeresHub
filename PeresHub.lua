-- PERES HUB | UI-only demonstration
-- Safe UI demo: no gameplay modification, no character manipulation, no exploit features.
local TweenService=game:GetService("TweenService")
local Players=game:GetService("Players")
local player=Players.LocalPlayer
local gui=Instance.new("ScreenGui");gui.Name="PeresHubDemo";gui.ResetOnSpawn=false;gui.Parent=player:WaitForChild("PlayerGui")
local C={bg=Color3.fromRGB(10,8,16),panel=Color3.fromRGB(20,15,30),card=Color3.fromRGB(32,25,46),purple=Color3.fromRGB(154,65,255),light=Color3.fromRGB(212,170,255),white=Color3.fromRGB(245,240,255),muted=Color3.fromRGB(160,150,175)}
local function make(p,c,props)local o=Instance.new(c);for k,v in pairs(props)do o[k]=v end;o.Parent=p;return o end
local function round(o,r)local x=Instance.new("UICorner");x.CornerRadius=UDim.new(0,r);x.Parent=o end
local function outline(o,col)local x=Instance.new("UIStroke");x.Color=col;x.Transparency=.25;x.Parent=o end
local function tw(o,p,d)TweenService:Create(o,TweenInfo.new(d or .25,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),p):Play()end
local function label(p,t,s,col,bold)return make(p,"TextLabel",{BackgroundTransparency=1,Text=t,TextSize=s,TextColor3=col,Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,Size=UDim2.new(1,0,0,28)})end
local function btn(p,t)local b=make(p,"TextButton",{Text=t,TextSize=14,Font=Enum.Font.GothamBold,TextColor3=C.white,BackgroundColor3=C.card,AutoButtonColor=false,Size=UDim2.new(1,0,0,42)});round(b,10);return b end
local window=make(gui,"Frame",{Size=UDim2.new(.88,0,.72,0),Position=UDim2.new(.5,0,.54,0),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=C.panel,Visible=false});round(window,18);outline(window,C.purple)
local sidebar=make(window,"Frame",{Size=UDim2.new(0,145,1,0),BackgroundColor3=C.bg});round(sidebar,18)
label(sidebar,"♛ PERES HUB",16,C.light,true).Position=UDim2.new(0,12,0,18)
local content=make(window,"Frame",{Position=UDim2.new(0,155,0,12),Size=UDim2.new(1,-167,1,-24),BackgroundTransparency=1})
local title=label(content,"Home",24,C.white,true);title.Size=UDim2.new(1,0,0,34)
local subtitle=label(content,"Interface demonstration",12,C.muted,false);subtitle.Position=UDim2.new(0,0,0,34)
local close=btn(window,"×");close.Size=UDim2.new(0,38,0,36);close.Position=UDim2.new(1,-45,0,6)
local nav={"⌂ Home","♟ Player","◉ Visual","✦ Misc","⚙ Settings"};local navbtn={}
for i,n in ipairs(nav)do local b=btn(sidebar,n);b.Position=UDim2.new(0,10,0,76+(i-1)*48);b.Size=UDim2.new(1,-20,0,40);b.TextXAlignment=Enum.TextXAlignment.Left;navbtn[i]=b end
local function panel(y,h)local f=make(content,"Frame",{Position=UDim2.new(0,0,0,y),Size=UDim2.new(1,0,0,h),BackgroundColor3=C.card});round(f,12);outline(f,Color3.fromRGB(70,45,95));return f end
local function toggle(y,caption,detail,initial)
 local f=panel(y,58);label(f,caption,14,C.white,true).Position=UDim2.new(0,12,0,4);local d=label(f,detail,11,C.muted,false);d.Position=UDim2.new(0,12,0,29);d.Size=UDim2.new(.72,0,0,20)
 local on=initial;local b=make(f,"TextButton",{Text="",Size=UDim2.new(0,42,0,26),Position=UDim2.new(1,-54,0,16),BackgroundColor3=on and C.purple or Color3.fromRGB(70,65,80)});round(b,14);local k=make(b,"Frame",{Size=UDim2.new(0,18,0,18),Position=on and UDim2.new(1,-22,0,4)or UDim2.new(0,4,0,4),BackgroundColor3=C.white});round(k,10)
 b.Activated:Connect(function()on=not on;tw(b,{BackgroundColor3=on and C.purple or Color3.fromRGB(70,65,80)});tw(k,{Position=on and UDim2.new(1,-22,0,4)or UDim2.new(0,4,0,4)})end)
end
local function slider(y,caption,min,max,default)
 local f=panel(y,78);label(f,caption,14,C.white,true).Position=UDim2.new(0,12,0,4);local val=label(f,tostring(default),13,C.light,true);val.Position=UDim2.new(1,-50,0,4);val.Size=UDim2.new(0,40,0,25);val.TextXAlignment=Enum.TextXAlignment.Right
 local bar=make(f,"Frame",{Position=UDim2.new(0,12,0,47),Size=UDim2.new(1,-24,0,7),BackgroundColor3=Color3.fromRGB(70,60,85)});round(bar,5);local pct=(default-min)/(max-min);local fill=make(bar,"Frame",{Size=UDim2.new(pct,0,1,0),BackgroundColor3=C.purple});round(fill,5)
 local knob=make(bar,"TextButton",{Text="",Size=UDim2.new(0,18,0,18),Position=UDim2.new(pct,-9,.5,-9),BackgroundColor3=C.white});round(knob,9)
 local dragging=false;local function update(x)local p=math.clamp((x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1);local v=math.floor(min+p*(max-min));fill.Size=UDim2.new(p,0,1,0);knob.Position=UDim2.new(p,-9,.5,-9);val.Text=tostring(v)end
 knob.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true end end);knob.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end end)
 bar.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then update(i.Position.X)end end)
 local input=game:GetService("UserInputService");input.InputChanged:Connect(function(i)if dragging and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then update(i.Position.X)end end)
end
local function clear()for _,v in ipairs(content:GetChildren())do if v~=title and v~=subtitle then v:Destroy()end end end
local function page(i)
 clear();title.Text=({"Home","Player","Visual","Misc","Settings"})[i];subtitle.Text=({"Dashboard demo","Sliders are simulated only","Visual UI preferences","Demo tools","Panel options"})[i]
 for j,b in ipairs(navbtn)do tw(b,{BackgroundColor3=j==i and C.purple or C.card})end
 if i==1 then toggle(82,"Status card","Interface active • UI-only demo",true);toggle(150,"Animated transitions","Demo switch",true);local f=panel(218,68);label(f,"PERES HUB",16,C.light,true).Position=UDim2.new(0,12,0,6);label(f,"Version 1.0 • UI showcase",12,C.muted,false).Position=UDim2.new(0,12,0,34)
 elseif i==2 then slider(82,"Speed preview",0,100,16);slider(172,"Jump preview",0,150,50);local f=panel(262,62);label(f,"Simulation only",13,C.light,true).Position=UDim2.new(0,12,0,8);label(f,"These values do not change gameplay.",11,C.muted,false).Position=UDim2.new(0,12,0,32)
 elseif i==3 then toggle(82,"Glow preview","Visual demo switch",true);toggle(150,"Particles preview","Visual demo switch",false);toggle(218,"Dark theme","Theme toggle demo",true)
 elseif i==4 then local f=panel(82,100);label(f,"Demo utilities",15,C.white,true).Position=UDim2.new(0,12,0,8);label(f,"This tab is reserved for safe UI examples.",12,C.muted,false).Position=UDim2.new(0,12,0,42)
 else toggle(82,"Compact layout","UI option demonstration",false);toggle(150,"Purple accent","Current theme",true);local f=panel(218,60);label(f,"PeresHub UI demo",13,C.light,true).Position=UDim2.new(0,12,0,16)end
end
for i,b in ipairs(navbtn)do b.Activated:Connect(function()page(i)end)end
local reopen=make(gui,"TextButton",{Text="♛",TextSize=24,Font=Enum.Font.GothamBold,TextColor3=C.white,BackgroundColor3=C.panel,Size=UDim2.new(0,54,0,54),Position=UDim2.new(0,16,.5,0),Visible=false});round(reopen,27);outline(reopen,C.purple)
local function show()window.Visible=true;reopen.Visible=false;window.Position=UDim2.new(.5,0,-.4,0);tw(window,{Position=UDim2.new(.5,0,.54,0)},.45)end
close.Activated:Connect(function()tw(window,{Position=UDim2.new(.5,0,1.4,0)},.22);task.delay(.24,function()window.Visible=false;reopen.Visible=true;window.Position=UDim2.new(.5,0,.54,0)end)end)
reopen.Activated:Connect(show)
-- draggable panel
local UIS=game:GetService("UserInputService");local drag,origin,start
window.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true;origin=i.Position;start=window.Position end end)
window.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end end)
UIS.InputChanged:Connect(function(i)if drag and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local delta=i.Position-origin;window.Position=UDim2.new(start.X.Scale,start.X.Offset+delta.X,start.Y.Scale,start.Y.Offset+delta.Y)end end)
-- key entry and dissolving-style transition
local key=make(gui,"Frame",{Size=UDim2.new(.75,0,.42,0),Position=UDim2.new(.5,0,.5,0),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=C.panel});round(key,18);outline(key,C.purple)
label(key,"♛ PERES HUB",22,C.light,true).Position=UDim2.new(0,18,0,18);label(key,"KEY VERIFICATION • UI DEMO",13,C.white,true).Position=UDim2.new(0,18,0,55);label(key,"Use the demo key to open the interface.",12,C.muted,false).Position=UDim2.new(0,18,0,85)
local box=make(key,"TextBox",{Position=UDim2.new(0,18,0,125),Size=UDim2.new(1,-36,0,42),BackgroundColor3=C.card,Text="",PlaceholderText="Enter demo key",PlaceholderColor3=C.muted,TextColor3=C.white,Font=Enum.Font.Gotham,TextSize=14});round(box,9);outline(box,C.purple)
local verify=btn(key,"VERIFY KEY");verify.Position=UDim2.new(0,18,0,180);verify.Size=UDim2.new(1,-36,0,42);verify.BackgroundColor3=C.purple
label(key,"DEMO KEY: PERES-DEMO",11,C.muted,true).Position=UDim2.new(0,18,1,-32)
verify.Activated:Connect(function()if box.Text=="PERES-DEMO"then verify.Text="ACCESS GRANTED";tw(key,{Size=UDim2.new(.02,0,.02,0),Rotation=8},.4);task.delay(.42,function()key:Destroy();show();page(1)end)else verify.Text="INVALID KEY";task.delay(.8,function()verify.Text="VERIFY KEY"end)end end)
