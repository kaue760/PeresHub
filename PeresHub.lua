-- PeresHub | Roblox Studio LocalScript (authorized experience only)
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local player=Players.LocalPlayer
local gui=Instance.new("ScreenGui"); gui.Name="PeresHub"; gui.ResetOnSpawn=false; gui.Parent=player:WaitForChild("PlayerGui")
local panel=Instance.new("Frame"); panel.Size=UDim2.fromOffset(300,250); panel.Position=UDim2.new(.5,-150,.5,-125); panel.BackgroundColor3=Color3.fromRGB(18,16,28); panel.Parent=gui
Instance.new("UICorner",panel).CornerRadius=UDim.new(0,14)
local stroke=Instance.new("UIStroke",panel); stroke.Color=Color3.fromRGB(145,65,255)
local title=Instance.new("TextLabel"); title.Size=UDim2.new(1,0,0,48); title.BackgroundTransparency=1; title.Text="PERES HUB"; title.TextColor3=Color3.new(1,1,1); title.Font=Enum.Font.GothamBold; title.TextSize=20; title.Parent=panel
local status=Instance.new("TextLabel"); status.Position=UDim2.fromOffset(15,55); status.Size=UDim2.new(1,-30,0,50); status.BackgroundTransparency=1; status.Text="Studio UI demo • authorized places"; status.TextWrapped=true; status.TextColor3=Color3.fromRGB(210,205,225); status.Font=Enum.Font.Gotham; status.TextSize=14; status.Parent=panel
local fps=Instance.new("TextLabel"); fps.Position=UDim2.fromOffset(15,115); fps.Size=UDim2.new(1,-30,0,45); fps.BackgroundColor3=Color3.fromRGB(30,26,43); fps.Text="FPS: --"; fps.TextColor3=Color3.new(1,1,1); fps.Font=Enum.Font.GothamBold; fps.TextSize=18; fps.Parent=panel; Instance.new("UICorner",fps).CornerRadius=UDim.new(0,8)
local close=Instance.new("TextButton"); close.Position=UDim2.new(1,-42,0,7); close.Size=UDim2.fromOffset(34,34); close.Text="×"; close.TextColor3=Color3.new(1,1,1); close.BackgroundColor3=Color3.fromRGB(42,35,60); close.Parent=panel; Instance.new("UICorner",close).CornerRadius=UDim.new(0,8)
local reopen=Instance.new("TextButton"); reopen.Position=UDim2.new(1,-60,.5,-25); reopen.Size=UDim2.fromOffset(50,50); reopen.Text="P"; reopen.TextColor3=Color3.new(1,1,1); reopen.BackgroundColor3=Color3.fromRGB(145,65,255); reopen.Visible=false; reopen.Parent=gui; Instance.new("UICorner",reopen).CornerRadius=UDim.new(1,0)
close.MouseButton1Click:Connect(function() panel.Visible=false; reopen.Visible=true end); reopen.MouseButton1Click:Connect(function() panel.Visible=true; reopen.Visible=false end)
local count,elapsed=0,0
RunService.RenderStepped:Connect(function(dt) count+=1; elapsed+=dt; if elapsed>=1 then fps.Text="FPS: "..math.floor(count/elapsed+.5); count,elapsed=0,0 end end)
