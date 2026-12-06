lua
-- main.lua — dán nguyên block này vào repo github
local Key=getgenv().Key or ""
if Key~="" then
game:GetService("StarterGui"):SetCore("SendNotification",{Title="Maru",Text="key ok",Duration=2})
endlocal P,R,T,U,V=game:GetService("Players"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("UserInputService"),game:GetService("VirtualUser")
local L,C=P.LocalPlayer,workspace.CurrentCamera
local function rt()return L.Character and L.Character:FindFirstChild("HumanoidRootPart")end
local function hu()return L.Character and L.Character:FindFirstChildOfClass("Humanoid")end
local function nt(t,d)game:GetService("StarterGui"):SetCore("SendNotification",{Title=t,Text=d,Duration=2})end
local function mb()local o={}for _,v in pairs(workspace:GetDescendants())do if v:IsA("Model")and v:FindFirstChild("Humanoid")and v:FindFirstChild("HumanoidRootPart")then local w=false for _,p in pairs(P:GetPlayers())do if p.Character==v then w=true end end if not w and v.Humanoid.Health>0 then o[#o+1]=v end end end return o end
local function nr()local b=rt()and rt().Position local o,d=nil,9e9 for _,v in pairs(mb())do local r=v:FindFirstChild("HumanoidRootPart")if r then local x=(r.Position-b).Magnitude if x<d then d=x o=v end end end return o end
local function go(p,s)local r=rt()if r then T:Create(r,TweenInfo.new((p-r.Position).Magnitude/(s or 300),Enum.EasingStyle.Linear),{CFrame=CFrame.new(p)}):Play()end end
local function ht()game:GetService("VirtualInputManager"):SendMouseButtonEvent(0,0,0,true,game,0)game:GetService("VirtualInputManager"):SendMouseButtonEvent(0,0,0,false,game,0)endlocal SG=Instance.new("ScreenGui")SG.Parent=game:GetService("CoreGui")
local M=Instance.new("Frame")M.Parent=SG M.Size=UDim2.new(0,300,0,380)M.Position=UDim2.new(0,10,0,10)M.BackgroundColor3=Color3.fromRGB(12,12,16)M.BorderSizePixel=0 M.Active=true M.Draggable=true
Instance.new("UICorner",M).CornerRadius=UDim.new(0,8)
local Tl=Instance.new("TextLabel")Tl.Parent=M Tl.Size=UDim2.new(1,0,0,28)Tl.BackgroundColor3=Color3.fromRGB(18,18,24)Tl.Text="MARU"Tl.TextColor3=Color3.fromRGB(255,90,90)Tl.TextScaled=true Tl.Font=Enum.Font.GothamBlack
local function btn(y,t,cb)local b=Instance.new("TextButton")b.Parent=M b.Size=UDim2.new(1,-10,0,24)b.Position=UDim2.new(0,5,0,y)b.BackgroundColor3=Color3.fromRGB(24,24,32)b.TextColor3=Color3.fromRGB(235,235,240)b.Text=t b.TextScaled=true b.Font=Enum.Font.Gotham b.BorderSizePixel=0 local on=false b.MouseButton1Click:Connect(function()on=not on b.BackgroundColor3=on and Color3.fromRGB(150,60,60)or Color3.fromRGB(24,24,32)b.Text=t..(on and" [ON]"or"")cb(on)end)return b endlocal farm=false
btn(34,"auto farm",function(on)farm=on end)
btn(62,"auto attack",function(on)while on do ht()task.wait(0.1)end end)
btn(90,"auto quest",function(on)while on do local r=rt()if r then local g=nil for _,v in pairs(workspace:GetDescendants())do if v:IsA("Model")and v:FindFirstChildOfClass("ProximityPrompt")then g=v break end end if g and g:FindFirstChild("HumanoidRootPart")then local q=g.HumanoidRootPart local d=(q.Position-r.Position).Magnitude if d>15 then go(q.Position+Vector3.new(0,0,-4))else g:FindFirstChildOfClass("ProximityPrompt"):InputHoldBegin()end end local t=nr()if t then r.CFrame=CFrame.new(t.HumanoidRootPart.Position+Vector3.new(0,0,-2))ht()end end R.Heartbeat:Wait()end end)
btn(118,"fruit sniper",function(on)while on do local r=rt()if r then local best,bd=nil,9e9 for _,v in pairs(workspace:GetDescendants())do if v:IsA("Tool")and v.Name:lower():find("fruit")then local h=v:FindFirstChild("Handle")if h then local d=(h.Position-r.Position).Magnitude if d<bd then bd=d best=v end end end end if best and best:FindFirstChild("Handle")then local h=best.Handle if bd>20 then go(h.Position+Vector3.new(0,2,0))else hu():EquipTool(best)end end end R.Heartbeat:Wait()end end)
btn(146,"kill aura",function(on)while on do local t=nr()local r=rt()if t and r then if(t.HumanoidRootPart.Position-r.Position).Magnitude<30 then t.Humanoid.Health=0 end end task.wait(0.2)end end)
btn(174,"sea beast tp",function(on)while on do local r=rt()if r then local b=nil for _,v in pairs(workspace:GetDescendants())do if v:IsA("Model")and(v.Name:lower():find("sea")or v.Name:lower():find("beast"))and v:FindFirstChild("Humanoid")and v.Humanoid.Health>0 then b=v break end end if b and b:FindFirstChild("HumanoidRootPart")then go(b.HumanoidRootPart.Position+Vector3.new(0,0,-8))end end task.wait(2)end end)
btn(202,"fly",function(on)local r=rt()if not r then return end local bv=Instance.new("BodyVelocity")bv.MaxForce=Vector3.new(9e9,9e9,9e9)bv.Parent=r local bg=Instance.new("BodyGyro")bg.MaxTorque=Vector3.new(9e9,9e9,9e9)bg.Parent=r R.RenderStepped:Connect(function()if not on then bv:Destroy()bg:Destroy()return end local c=rt()if c then hu().PlatformStand=true local d=Vector3.new(0,0,0)if U:IsKeyDown(Enum.KeyCode.W)then d=d+C.CFrame.LookVector end if U:IsKeyDown(Enum.KeyCode.S)then d=d-C.CFrame.LookVector end if U:IsKeyDown(Enum.KeyCode.A)then d=d-C.CFrame.RightVector end if U:IsKeyDown(Enum.KeyCode.D)then d=d+C.CFrame.RightVector end if U:IsKeyDown(Enum.KeyCode.Space)then d=d+Vector3.new(0,1,0)end if U:IsKeyDown(Enum.KeyCode.LeftShift)then d=d-Vector3.new(0,1,0)end bv.Velocity=d.Magnitude>0 and d.Unit*80 or Vector3.new(0,0,0)end end)end)
btn(230,"noclip",function(on)local c=R.Stepped:Connect(function()if not on then c:Disconnect()return end local ch=L.Character if ch then for _,p in pairs(ch:GetDescendants())do if p:IsA("BasePart")then p.CanCollide=false end end end end)end)
btn(258,"speed x",function(on)while on do local h=hu()if h then h.WalkSpeed=120 end task.wait(0.5)end end)
btn(286,"anti afk",function(on)while on do V:CaptureController()task.wait(120)end end)
btn(314,"rejoin",function(on)if on then game:GetService("TeleportService"):Teleport(game.PlaceId,L)end end)R.Heartbeat:Connect(function()
if not farm then return end
local r=rt()if not r then return end
local t=nr()if t then local q=t.HumanoidRootPart r.CFrame=CFrame.lookAt(CFrame.new(q.Position+Vector3.new(0,0,-2)).Position,q.Position)end
end)nt("Maru","loaded")
print("Maru Hub online")
