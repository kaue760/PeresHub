-- PERES HUB | Professional UI showcase (UI-only)
-- This script demonstrates interface behavior and persistent UI state only.
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local UIS=game:GetService("UserInputService")
local player=Players.LocalPlayer
local pg=player:WaitForChild("PlayerGui")
local old=pg:FindFirstChild("PeresHubDemo");if old then old:Destroy()end
local state={speed=16,jump=50,compact=false,glow=true,particles=false,transitions=true,theme=true}
local C={bg=Color3.fromRGB(9,8,14),panel=Color3.fromRGB(17,14,25),card=Color3.fromRGB(27,22,39),card2=Color3.fromRGB(36,29,50),purple=Color3.fromRGB(148,65,255),purple2=Color3.fromRGB(105,42,200),white=Color3.fromRGB(245,242,255),muted=Color3.fromRGB(160,151,179),green=Color3.fromRGB(80,220,155),light=Color3.fromRGB(212,170,255)}
local gui=Instance.new("ScreenGui");gui.Name="PeresHubDemo";gui.ResetOnSpawn=false;gui.IgnoreGuiInset=false;gui.DisplayOrder=999;gui.Parent=pg
local function make(p,cl,props)local o=Instance.new(cl);for k,v in pairs(props)do o[k]=v end;o.Parent=p;return o end
local function corner(o,r)local c=Instance.new("UICorner");c.CornerRadius=UDim.new(0,r);c.Parent=o end
local function stroke(o,col,trans)local s=Instance.new("UIStroke");s.Color=col;s.Transparency=trans or .45;s.Thickness=1;s.Parent=o end
local function tween(o,props,d)local t=TweenService:Create(o,TweenInfo.new(d or .22,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),props);t:Play();return t end
local function text(p,txt,size,color,bold)local return make(p,"TextLabel",{BackgroundTransparency=1,Text=txt,TextSize=size,TextColor3=color,Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,Size=UDim2.new(1,0,0,24),TextWrapped=true})end
local function button(p,txt,h)local b=make(p,"TextButton",{Text=txt,TextSize=13,Font=Enum.Font.GothamSemibold,TextColor3=C.white,BackgroundColor3=C.card2,AutoButtonColor=false,Size=UDim2.new(1,0,0,h or 38)});corner(b,10);return b end
local frame=make(gui,"Frame",{Size=UDim2.new(.92,0,.78,0),Position=UDim2.new(.5,0,.52,0),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=C.panel,Visible=false});corner(frame,16);stroke(frame,C.purple,.18)
local top=make(frame,"Frame",{Size=UDim2.new(1,0,0,48),BackgroundColor3=C.bg});corner(top,16)
text(top,"♛  PERES HUB",16,C.white,true).Position=UDim2.new(0,14,0,9)
local tag=make(top,"TextLabel",{Text="UI SHOWCASE",TextSize=10,Font=Enum.Font.GothamBold,TextColor3=C.light,BackgroundColor3=C.card,Position=UDim2.new(0,145,0,12),Size=UDim2.new(0,90,0,22)});corner(tag,8)
local close=button(top,"×",34);close.Size=UDim2.new(0,36,0,32);close.Position=UDim2.new(1,-43,0,8);close.TextSize=22
local side=make(frame,"Frame",{Position=UDim2.new(0,0,0,48),Size=UDim2.new(0,112,1,-48),BackgroundColor3=C.bg})
local main=make(frame,"Frame",{Position=UDim2.new(0,120,0,58),Size=UDim2.new(1,-130,1,-68),BackgroundTransparency=1})
local heading=text(main,"Dashboard",21,C.white,true);heading.Size=UDim2.new(1,0,0,30)
local sub=text(main,"Welcome back • settings are remembered while navigating",11,C.muted,false);sub.Position=UDim2.new(0,0,0,30);sub.Size=UDim2.new(1,0,0,24)
local scroll=make(main,"ScrollingFrame",{Position=UDim2.new(0,0,0,62),Size=UDim2.new(1,0,1,-62),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=C.purple,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y})
make(scroll,"UIListLayout",{Padding=UDim.new(0,10),SortOrder=Enum.SortOrder.LayoutOrder})
make(scroll,"UIPadding",{PaddingBottom=UDim.new(0,10),PaddingRight=UDim.new(0,5)})
local tabs={{"⌂","Home"},{"♟","Player"},{"◈","Visual"},{"✦","Tools"},{"⚙","Settings"}}
local tabBtns={}
for i,t in ipairs(tabs)do local b=button(side,t[1].."  "..t[2],39);b.Position=UDim2.new(0,8,0,12+(i-1)*47);b.Size=UDim2.new(1,-16,0,39);b.TextXAlignment=Enum.TextXAlignment.Left;tabBtns[i]=b end
local active=1
local function card(h)local f=make(scroll,"Frame",{Size=UDim2.new(1,-4,0,h),BackgroundColor3=C.card});corner(f,12);stroke(f,C.card2,.25);return f end
local function cardTitle(f,txt,detail)local a=text(f,txt,14,C.white,true);a.Position=UDim2.new(0,12,0,7);local d=text(f,detail or "",11,C.muted,false);d.Position=UDim2.new(0,12,0,31);d.Size=UDim2.new(1,-24,0,23);return a,d end
local function switch(name,desc,key)
 local f=card(62);cardTitle(f,name,desc);local on=state[key];local b=make(f,"TextButton",{Text="",BackgroundColor3=on and C.purple or C.card2,Size=UDim2.new(0,44,0,25),Position=UDim2.new(1,-56,0,18)});corner(b,13)
 local knob=make(b,"Frame",{Size=UDim2.new(0,17,0,17),Position=on and UDim2.new(1,-21,0,4)or UDim2.new(0,4,0,4),BackgroundColor3=C.white});corner(knob,9)
 b.Activated:Connect(function()state[key]=not state[key];on=state[key];tween(b,{BackgroundColor3=on and C.purple or C.card2});tween(knob,{Position=on and UDim2.new(1,-21,0,4)or UDim2.new(0,4,0,4)});end)
end
local dragSlider=nil
local function slider(name,key,min,max)
 local f=card(83);text(f,name,14,C.white,true).Position=UDim2.new(0,12,0,7);local value=text(f,tostring(state[key]),13,C.light,true);value.Size=UDim2.new(0,48,0,24);value.Position=UDim2.new(1,-60,0,5);value.TextXAlignment=Enum.TextXAlignment.Right
 local bar=make(f,"Frame",{Position=UDim2.new(0,12,0,51),Size=UDim2.new(1,-24,0,6),BackgroundColor3=C.card2});corner(bar,5)
 local fill=make(bar,"Frame",{Size=UDim2.new((state[key]-min)/(max-min),0,1,0),BackgroundColor3=C.purple});corner(fill,5)
 local knob=make(bar,"TextButton",{Text="",Size=UDim2.new(0,18,0,18),Position=UDim2.new((state[key]-min)/(max-min),-9,.5,-9),BackgroundColor3=C.white});corner(knob,10)
 local function setFromX(x)local p=math.clamp((x-bar.AbsolutePosition.X)/math.max(bar.AbsoluteSize.X,1),0,1);local n=math.floor(min+p*(max-min)+.5);state[key]=n;value.Text=tostring(n);fill.Size=UDim2.new(p,0,1,0);knob.Position=UDim2.new(p,-9,.5,-9)end
 knob.InputBegan:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.Touch or inp.UserInputType==Enum.UserInputType.MouseButton1 then dragSlider={bar=bar,set=setFromX}end end)
 bar.InputBegan:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.Touch or inp.UserInputType==Enum.UserInputType.MouseButton1 then setFromX(inp.Position.X);dragSlider={bar=bar,set=setFromX}end end)
end
UIS.InputChanged:Connect(function(inp)if dragSlider and (inp.UserInputType==Enum.UserInputType.Touch or inp.UserInputType==Enum.UserInputType.MouseMovement)then dragSlider.set(inp.Position.X)end end)
UIS.InputEnded:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.Touch or inp.UserInputType==Enum.UserInputType.MouseButton1 then dragSlider=nil end end)
local function clear()for _,v in ipairs(scroll:GetChildren())do if not v:IsA("UIListLayout")and not v:IsA("UIPadding")then v:Destroy()end end end
local function render(i)
 active=i;clear();heading.Text=tabs[i][2];sub.Text=({"Overview of the demo interface","Values persist when you change tabs","Visual preference switches","Small UI showcase utilities","Customize the demo panel"})[i]
 for j,b in ipairs(tabBtns)do tween(b,{BackgroundColor3=j==i and C.purple or C.card2})end
 if i==1 then
  local f=card(100);text(f,"PERES HUB",19,C.light,true).Position=UDim2.new(0,14,0,12);text(f,"Interface initialized successfully",12,C.white,false).Position=UDim2.new(0,14,0,42);local badge=make(f,"TextLabel",{Text="DEMO",TextSize=10,Font=Enum.Font.GothamBold,TextColor3=C.green,BackgroundColor3=C.bg,Size=UDim2.new(0,64,0,24),Position=UDim2.new(1,-78,0,12)});corner(badge,8)
  local f2=card(80);text(f2,"Your UI settings",14,C.white,true).Position=UDim2.new(0,12,0,10);text(f2,"Speed preview: "..state.speed.."    •    Jump preview: "..state.jump,12,C.light,false).Position=UDim2.new(0,12,0,39)
  switch("Motion","Animated page transitions","transitions")
 elseif i==2 then slider("Speed preview (simulated)","speed",0,100);slider("Jump preview (simulated)","jump",0,150);local f=card(64);text(f,"Preview controls only",13,C.light,true).Position=UDim2.new(0,12,0,8);text(f,"No character or gameplay values are changed.",11,C.muted,false).Position=UDim2.new(0,12,0,32)
 elseif i==3 then switch("Glow effect preview","Visual toggle example","glow");switch("Particle effect preview","Visual toggle example","particles");switch("Dark theme","Theme demonstration","theme")
 elseif i==4 then local f=card(90);text(f,"Quick utility",15,C.white,true).Position=UDim2.new(0,12,0,10);text(f,"Demo action: show a notification.",11,C.muted,false).Position=UDim2.new(0,12,0,35);local b=button(f,"SHOW NOTIFICATION",30);b.Position=UDim2.new(0,12,0,54);b.Size=UDim2.new(1,-24,0,28);b.Activated:Connect(function()local n=make(gui,"TextLabel",{Text="PeresHub • interface demo",TextColor3=C.white,TextSize=13,Font=Enum.Font.GothamBold,BackgroundColor3=C.card2,Size=UDim2.new(0,230,0,42),Position=UDim2.new(.5,-115,0,20)});corner(n,12);stroke(n,C.purple,.2);task.delay(2,function() if n.Parent then tween(n,{BackgroundTransparency=1},.3);task.delay(.35,function() n:Destroy() end)end end)end)
 elseif i==5 then switch("Compact UI preference","Remembered for this session","compact");switch("Accent glow","Visual setting","glow");local f=card(70);text(f,"PeresHub • UI showcase",13,C.light,true).Position=UDim2.new(0,12,0,18);text(f,"Build 1.1 • Demo",11,C.muted,false).Position=UDim2.new(0,12,0,40)
 end
end
for i,b in ipairs(tabBtns)do b.Activated:Connect(function()render(i)end)end
local reopen=make(gui,"TextButton",{Text="♛",TextSize=24,Font=Enum.Font.GothamBold,TextColor3=C.white,BackgroundColor3=C.panel,Size=UDim2.new(0,52,0,52),Position=UDim2.new(0,14,.5,0),Visible=false});corner(reopen,26);stroke(reopen,C.purple,.2)
local function openPanel()frame.Visible=true;reopen.Visible=false;frame.Position=UDim2.new(.5,0,-.5,0);tween(frame,{Position=UDim2.new(.5,0,.52,0)},.35)end
close.Activated:Connect(function()tween(frame,{Position=UDim2.new(.5,0,1.5,0)},.2);task.delay(.22,function() frame.Visible=false;reopen.Visible=true;frame.Position=UDim2.new(.5,0,.52,0) end)end);reopen.Activated:Connect(openPanel)
-- Drag using header only
local dragging,dragStart,startPos=false,nil,nil
top.InputBegan:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.Touch or inp.UserInputType==Enum.UserInputType.MouseButton1 then dragging=true;dragStart=inp.Position;startPos=frame.Position end end)
top.InputEnded:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.Touch or inp.UserInputType==Enum.UserInputType.MouseButton1 then dragging=false end end)
UIS.InputChanged:Connect(function(inp)if dragging and(inp.UserInputType==Enum.UserInputType.Touch or inp.UserInputType==Enum.UserInputType.MouseMovement)then local d=inp.Position-dragStart;frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)end end)
-- Demo verification card
local keyFrame=make(gui,"Frame",{Size=UDim2.new(.8,0,.38,0),Position=UDim2.new(.5,0,.5,0),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=C.panel});corner(keyFrame,16);stroke(keyFrame,C.purple,.15)
text(keyFrame,"♛  PERES HUB",22,C.light,true).Position=UDim2.new(0,16,0,15);text(keyFrame,"UI DEMO • KEY CHECK",13,C.white,true).Position=UDim2.new(0,16,0,50);text(keyFrame,"Enter the sample key to preview the interface.",11,C.muted,false).Position=UDim2.new(0,16,0,76)
local input=make(keyFrame,"TextBox",{Text="",PlaceholderText="Enter key",PlaceholderColor3=C.muted,TextColor3=C.white,TextSize=14,Font=Enum.Font.Gotham,BackgroundColor3=C.card,Size=UDim2.new(1,-32,0,40),Position=UDim2.new(0,16,0,110)});corner(input,9);stroke(input,C.card2,.2)
local verify=button(keyFrame,"UNLOCK DEMO",38);verify.Position=UDim2.new(0,16,0,160);verify.Size=UDim2.new(1,-32,0,38);verify.BackgroundColor3=C.purple
text(keyFrame,"SAMPLE KEY: PERES-DEMO",10,C.muted,true).Position=UDim2.new(0,16,1,-27)
verify.Activated:Connect(function()if input.Text=="PERES-DEMO"then verify.Text="ACCESS OK";tween(keyFrame,{Size=UDim2.new(.02,0,.02,0)},.25);task.delay(.3,function() keyFrame:Destroy();openPanel();render(1) end)else verify.Text="KEY INCORRECT";task.delay(.7,function() verify.Text="UNLOCK DEMO" end)end end)
