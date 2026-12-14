(function(...)

local a
pcall(function()if type(getgenv)=="function"then a=getgenv()end end)
if rawget(_G,"_nv_session")or(type(a)=="table"and rawget(a,"_nv_session"))then
pcall(function()
game:GetService"StarterGui":SetCore("SendNotification",{Title="Novoline",Text="Already running in this session",Duration=3})
end)
return
end
_G._nv_session=true
if type(a)=="table"then a._nv_session=true end

local b={bootAt=os.clock()}
function b.discard(c)
if typeof(c)~="Instance"then return end
pcall(function()
if c:IsA"GuiObject"then c.Visible=false elseif c:IsA"LayerCollector"then c.Enabled=false end
game:GetService"Debris":AddItem(c,0)
end)
end


local c=function(c)
for d,e in c do
return d,e
end
return nil
end

local d=function(d)
local e=table.create(8)
local f=0
for g in d do
f+=1
e[f]=g
end
for g=1,f do
d[e[g] ]=nil
end
end

local function feelPresses(e,f)
if f~="TextButton"and f~="ImageButton"then return end
e.MouseButton1Down:Connect(function()
local g=_G._nv_haptic
if g then g("tap",e)end
end)
end
local e=function(e,f)
local g=Instance.new(e)
feelPresses(g,e)
if f==nil then
return g
end
local h=f.Parent
for i,j in f do
if i=="Icon"then
if _G._nv_setIcon then
_G._nv_setIcon(g,j)
else
b.iconQueue=b.iconQueue or{}
b.iconQueue[g]=j
end
elseif i~="Parent"and type(i)=="string"then
g[i]=j
end
end
if h~=nil then
g.Parent=h
end
return g
end

do
require"./ui/styles"{
_nvL=b,
createInstance=e,
}
end

do
local f=(type(getgenv)=="function"and getgenv())or nil
local g=f and rawget(f,"_nv_safeWrite")
local h=g and rawget(f,"_nv_rawWrite")or writefile
if type(h)=="function"then
local i,j,k,l=delfile,isfile,readfile,getcustomasset
local m={}
local n={}
local function safeWrite(o,p,...)
if type(o)=="string"and type(j)=="function"then
local q,r=pcall(j,o)
if q and r then
if type(p)=="string"and#p<4000000 and type(k)=="function"then
local s,t=pcall(k,o)
if s and t==p then return end
end
if type(i)=="function"then pcall(i,o)end
end
m[o]=nil
end
return h(o,p,...)
end
local function cachedAsset(o,...)
local p=type(o)=="string"and m[o]
if p then return p end
local q=l(o,...)
if type(o)=="string"and type(q)=="string"and q~=""then m[o]=q;n[q]=o end
return q
end
_G._nv_assetFile=function(o)return type(o)=="string"and n[o]or nil end
writefile=safeWrite
if type(l)=="function"then getcustomasset=cachedAsset end
if f then
pcall(function()
f._nv_rawWrite=h
f._nv_safeWrite=safeWrite
f._nv_assetFile=_G._nv_assetFile
f.writefile=safeWrite
if type(l)=="function"then f.getcustomasset=cachedAsset end
end)
end
end
end

local function _nvN(f)
if type(f)=="number"then return f end
local g=tonumber(f)
if type(g)=="number"then return g end
return 0
end

;(function()
local f=string.char(95,78,86,76,95,88)
if _G[f]then return end
_G[f]=true
local g=false
pcall(function()
g=game:GetAttribute(f)and true or false
end)
if g then _G[f]=nil;return end
pcall(function()game:SetAttribute(f,true)end)
end)()

do
require"./core/loader"{
_nvL=b,
createInstance=e,
}
end

local f=loadstring or load
local g=game.HttpGet

local function _nv_env()
local h=_G
pcall(function()
if type(getgenv)=="function"then
local i=getgenv()
if type(i)=="table"then h=i end
end
end)
return h
end
local h=_nv_env()
local i=rawget(h,"request")or rawget(h,"http_request")

do
require"./core/http"{
_nvL=b,
_request=i,
}
end


do
require"./core/socketThrottle"{
_genv=h,
_nvN=_nvN,
}
end

if not game:IsLoaded()then game.Loaded:Wait()end

;(function()
local j=_nv_env()
local function running()
return type(j.nametags_client)=="table"or(type(shared)=="table"and type(shared.nametags_client)=="table")
end
if running()or rawget(j,"_nv_tags")then return end
j._nv_tags=true
local k="https://ugh.rawth.net/client.lua"
local l=4
local m=1.2
local function fetchClient()
if type(_G._nv_installWsThrottle)=="function"then
pcall(_G._nv_installWsThrottle)
end
local n=b._nvHttpGet(k,{minLen=32,expect="lua",retries=2,retryDelay=0.8})
if type(n)~="string"then return nil end
return f(n)
end
task.spawn(function()
task.wait(math.max(0,5-(os.clock()-b.bootAt)))
local n=os.clock()+10
while not b.settingsLoaded and os.clock()<n do task.wait(0.2)end
local o
for p=1,l do
if running()then return end
local q,r=pcall(fetchClient)
o=q and type(r)=="function"and r or nil
if o then break end
if p<l then
task.wait(m)
end
end
if o and not running()then
pcall(o)
else
j._nv_tags=nil
end
end)
end)()


if _G._nv_ls_setstage then _G._nv_ls_setstage("Loading resources..",0.32)elseif _G._nv_ls_status then _G._nv_ls_status.Text="Loading resources.."end
local j=game:GetService"TweenService"
local k=game:GetService"Players"
local l=game:GetService"RunService"
local m=game:GetService"UserInputService"
b.marketplaceService=game:GetService"MarketplaceService"
b.lp=k.LocalPlayer
if not b.lp then
pcall(function()
b.lp=k.LocalPlayerAdded:Wait()
end)
end
do
local n
local o
local function holder()
if not n then n=e"Part"end
return n
end
local function mintRef(p)
local q,r=pcall(function()
local q=holder()
q:SetAttribute("r",p)
return q:GetAttribute"r"
end)
if q and typeof(r)=="InstanceHandle"then return r end
return nil
end
_G._nv_setRepRoot=function(p,q)
if not p or typeof(sethiddenproperty)~="function"then return false end
if o==nil then
o=false
if typeof(gethiddenproperty)=="function"then
local r,s=pcall(gethiddenproperty,holder(),"PhysicsRepRootRef")
if r and typeof(s)=="InstanceHandle"then o=s end
end
end
if o then
local r=o
if q then r=mintRef(q)end
if r and pcall(sethiddenproperty,p,"PhysicsRepRootRef",r)then return true end
end
return(pcall(sethiddenproperty,p,"PhysicsRepRootPart",q))
end
end
function b.getClientPingMs()
local n,o=pcall(function()
return math.floor(b.lp:GetNetworkPing()*1000)
end)
if n then return o end
n,o=pcall(function()
return math.floor(game:GetService"Stats".Network.ServerStatsItem["Data Ping"]:GetValue())
end)
return n and o or 0
end
b.gui=b.lp:WaitForChild"PlayerGui"
local n=b.lp:GetMouse()
local o=m.TouchEnabled and not m.KeyboardEnabled

local p={
PANEL=Color3.fromRGB(23,23,23),
STROKE=Color3.fromRGB(55,55,55),
ACCENT=Color3.fromRGB(226,226,226),
TEXT=Color3.fromRGB(244,244,244),
DIM=Color3.fromRGB(160,160,160),
ACTION=Color3.fromRGB(238,238,238),
DANGER=Color3.fromRGB(239,68,68),
BG=Color3.fromRGB(18,18,18),
CARD=Color3.fromRGB(30,30,30),
ELEVATED=Color3.fromRGB(40,40,40),
OVERLAY=Color3.fromRGB(15,15,15),
SHINE=Color3.fromRGB(255,255,255),
DIV=Color3.fromRGB(44,44,44),
SUB=Color3.fromRGB(205,205,205),
TIME=Color3.fromRGB(190,190,190),
GLOW=Color3.fromRGB(110,110,110),
}

function _G._nv_addBlendedShine(q,r,s)
if not q then return end
local t=q:FindFirstChild"SurfaceShine"
if t then return t end
local u=r or 10
local v=e("Frame",{
Name="SurfaceShine",
Size=UDim2.fromScale(1,1),
BackgroundColor3=p.SHINE,
BackgroundTransparency=0.88,
BorderSizePixel=0,
ZIndex=s or(q.ZIndex+1),
Active=false,
})
pcall(function()v.Interactable=false end)
pcall(function()v.Parent=q end)
pcall(function()
e("UICorner",{Parent=v,CornerRadius=UDim.new(0,u)})
end)
pcall(function()
e("UIGradient",{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.22),
NumberSequenceKeypoint.new(0.42,0.58),
NumberSequenceKeypoint.new(0.78,0.92),
NumberSequenceKeypoint.new(1,1),
},
Parent=v,
})
end)
return v
end


local function _nv_accentColorSequence()
local q=p.ACCENT or Color3.fromRGB(32,186,168)
local r=q:Lerp(Color3.new(0,0,0),0.22)
return ColorSequence.new{
ColorSequenceKeypoint.new(0,q),
ColorSequenceKeypoint.new(1,r),
}
end

function _G._nv_addColorGradient(q,r,s)
if not q then return end
local t=q:FindFirstChild"ColorGradient"
if t then
pcall(function()
local u=t:FindFirstChildOfClass"UIGradient"
if u then u.Color=_nv_accentColorSequence()end
end)
return t
end
local u=r or 10
local v=e("Frame",{
Name="ColorGradient",
Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=1,
BorderSizePixel=0,
ZIndex=s or(q.ZIndex+1),
Active=false,
})
pcall(function()v.Interactable=false end)
pcall(function()v.Parent=q end)
pcall(function()
e("UICorner",{Parent=v,CornerRadius=UDim.new(0,u)})
end)
pcall(function()
e("UIGradient",{
Rotation=90,
Offset=Vector2.new(0,0.5),
Color=_nv_accentColorSequence(),
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.22),
NumberSequenceKeypoint.new(0.42,0.58),
NumberSequenceKeypoint.new(0.78,0.92),
NumberSequenceKeypoint.new(1,1),
},
Parent=v,
})
end)
pcall(function()
local w=_G._nvColorGradients
if type(w)~="table"then
w={}
_G._nvColorGradients=w
end
w[#w+1]=v
end)
return v
end


function _G._nv_addBlueCornerGlow(q,r,s,t)
if not q then return end
local u=e("Frame",{
Name="BlueCornerGlow",
Size=UDim2.fromScale(1,1),
BackgroundColor3=p.ACCENT,
BackgroundTransparency=0.78,
BorderSizePixel=0,
ZIndex=s or q.ZIndex,
Active=false,
Visible=_G._nvThemeName~="Modern",
Parent=q,
})
e("UICorner",{CornerRadius=UDim.new(0,r or 14),Parent=u})
e("UIGradient",{
Rotation=t or 35,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.35),
NumberSequenceKeypoint.new(0.18,0.72),
NumberSequenceKeypoint.new(0.48,0.94),
NumberSequenceKeypoint.new(0.72,1),
NumberSequenceKeypoint.new(1,1),
},
Parent=u,
})
do
local v=_G._nvCornerGlows
if type(v)~="table"then
v={}
_G._nvCornerGlows=v
end
v[#v+1]=u
end
return u
end

function _G._nv_syncPageGlow(q,r,s,t)
if not q then return end
local u=q:FindFirstChild"PageGlow"
local v=q:FindFirstChild"PageGlow2"
if _G._nvThemeName~="Modern"then
if u then u:Destroy()end
if v then v:Destroy()end
return
end
local function paint(w,x,y)
if not w then
w=e("Frame",{Name=(x<0)and"PageGlow"or"PageGlow2",Size=UDim2.fromScale(1,1),BorderSizePixel=0,Active=false,Parent=q})
e("UICorner",{CornerRadius=UDim.new(0,r or 14),Parent=w})
e("UIGradient",{Parent=w})
end
w.BackgroundColor3=p.ACCENT
w.BackgroundTransparency=y
w.ZIndex=s or q.ZIndex
w.Visible=true
local z=w:FindFirstChildOfClass"UIGradient"
if z then
z.Rotation=x
z.Color=ColorSequence.new(p.ACCENT,Color3.fromRGB(16,16,18))
z.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.22),
NumberSequenceKeypoint.new(0.24,0.58),
NumberSequenceKeypoint.new(0.52,0.90),
NumberSequenceKeypoint.new(1,1),
}
end
return w
end
paint(u,t or-35,0.55)
paint(v,145,0.78)
end


function _G._nv_refreshPageGlows()
local q=_G._nvPageGlowHosts
if type(q)~="table"then return end
for r=#q,1,-1 do
local s=q[r]
if not(s and s.p and s.p.Parent)then
table.remove(q,r)
else
_G._nv_syncPageGlow(s.p,s.r,s.z,s.rot)
end
end
end

local q=Enum.Font.GothamSemibold


do
require"./core/hiddenGui"{
_nvL=b,
}
end

do
if type(_G._nv_previewCleanup)=="function"then pcall(_G._nv_previewCleanup)end
local r=setmetatable({},{__mode="k"})
local s=h.NovolinePreviewBackdrop==true
local t=true
local u=e("ScreenGui",{Name="NV_PreviewBackdrop",IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=1000000,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
pcall(function()u.ScreenInsets=Enum.ScreenInsets.None end)
u.Parent=b.coreGui
e("Frame",{
Parent=u,
Name="Black",
BackgroundColor3=Color3.new(0,0,0),
BackgroundTransparency=0,
BorderSizePixel=0,
Size=UDim2.fromScale(1,1),
Active=true,
})
local function sync()
u.Enabled=s and t
for v,w in r do
if v.Parent then v.DisplayOrder=s and math.min(2147483647,1000001+w)or w end
end
end
function _G._nv_previewRegister(v)
if not v:IsA"ScreenGui"or v==u then return end
if r[v]==nil then r[v]=v.DisplayOrder end
if s then v.DisplayOrder=math.min(2147483647,1000001+r[v])end
end
function _G._nv_previewVisibility(v)t=v==true;sync()end
function _G._nv_previewCleanup()
s=false;sync()u:Destroy()
end
sync()
end

do
e"Frame"
e"UIStroke"
end
b.buttons={}
local r
local s={}
b.cpGradient=e"UIGradient"
b.cpStroke=e"UIStroke"
b.sliderRegistry={}
b.applyTheme=function()end
b.applyThemeTo=function()end
b.currentThemeName="Modern"
_G._nvThemeName=b.currentThemeName
_G._nvSeedPalette=function(t)
if t=="Dark"then t="Fluent"end
if t~="Modern"then return end
p.BG=Color3.fromRGB(16,16,16)
p.PANEL=Color3.fromRGB(18,18,18)
p.CARD=Color3.fromRGB(28,28,28)
p.ELEVATED=Color3.fromRGB(40,40,40)
p.OVERLAY=Color3.fromRGB(12,12,12)
p.ACCENT=Color3.fromRGB(226,226,226)
p.ACTION=Color3.fromRGB(238,238,238)
p.GLOW=Color3.fromRGB(110,110,110)
end
b.notifEnabled=true
b.welcomeEnabled=true
b.menuWallpaper=""
b.menuWallpaperOpacity=0.5
b.singleTabEnabled=false
b.tabOrder={1,2,3,4,5,6,7}
b.tabHidden={}
b.startTab=0
b.cardHidden={}
b.autoHideNavbar=false
b.placeWindows=false
b.tabDocking=true
b.tabDockCorners={}
b.bgFpsCapEnabled=false
b.unlockFpsEnabled=false
b.musicSource="mp3"
b.spoofEnabled=false
b.spoofFakeName=""
b.spoofFakeDisplay=""
b.spoofVerified=false
b.commandPrefix=";"
b.sidebarKeybind="K"
b.cmdBarKeybind="Semicolon"
b.keybindListening=false
b.isOpen=false
b._sidebarReady=false
b.autoExecEnabled=true
b.hideNametags=false
local t={
spatialShield=false,
antiSpam=true,
spamNotifs=true,
webhookChat=false,
webhookJoin=false,
webhookChatUrl="",
webhookJoinUrl="",
}
local u="V3.6"
b.reloadCustom=function()end
_G._nv_selfThumbs={}
_G._nv_thumbFor=function(v,w,x)
local y=game:GetService"Players".LocalPlayer
local z=v
if y and tonumber(v)==y.UserId and tonumber(_G._nv_charUserId)then z=_G._nv_charUserId end
return"rbxthumb://type="..tostring(w or"AvatarHeadShot").."&id="..tostring(z).."&w="..tostring(x or 150).."&h="..tostring(x or 150)
end
do
local v=setmetatable({},{__mode="k"})
_G._nv_setThumb=function(w,x,y,z)
local A=game:GetService"Players".LocalPlayer
if A and tonumber(x)==A.UserId then
if not _G._nv_selfThumbs[w]then _G._nv_selfThumbs[w]={y,z}end
if not v[w]then
v[w]=true
w.Destroying:Connect(function()_G._nv_selfThumbs[w]=nil end)
end
else
_G._nv_selfThumbs[w]=nil
end
w.Image=_G._nv_thumbFor(x,y,z)
end
end
_G._nv_refreshSelfThumbs=function()
local v=game:GetService"Players".LocalPlayer
if not v then return end
for w,x in _G._nv_selfThumbs do
if w.Parent then w.Image=_G._nv_thumbFor(v.UserId,x[1],x[2])end
end
end

b._nv_binds={}
b._nv_autoexec={}
_G._nv_bindsEnabled=(_G._nv_bindsEnabled~=false)

local v=_G._nv_profileStore or{
path="Novoline/profiles.json",
data={version=1,order={},profiles={}},
defaults={
notifEnabled=true,
welcomeEnabled=true,
singleTabEnabled=false,
autoHideNavbar=false,
placeWindows=false,
tabDocking=true,
tabDockCorners={},
saveWindows=false,
immersiveMusic=true,
haptics=true,
islandReanim=true,
islandToggles=true,
islandTarget=true,
islandValues=true,
islandAlerts=true,
islandFriends=true,
islandVoiceOn=false,
openPanelOnRun=true,
snapCards=true,
islandLyrics=false,
islandLyricsPane=true,
hideRobloxUi=true,
rbxChatDark=0,
rbxTopGlass=0,
rbxLogo=false,
rbxTint=false,
rbxTintA=0.6,
rbxTintB=0.6,
glassBlur=true,
playerArtBlur=false,
uiOpacityMain=0.92,
uiOpacityPop=0.92,
uiOpacityV=2,
commandPrefix=";",
sidebarKeybind="K",
cmdBarKeybind="Semicolon",
spoofEnabled=false,
spoofFakeName="",
charAvatar="",
spoofFakeDisplay="",
spoofVerified=false,
musicSource="mp3",
musicSpotify=false,
musicApple=false,
scHideProtected=true,
autoExecEnabled=true,
bgFpsCapEnabled=false,
unlockFpsEnabled=false,
bindsEnabled=true,
hideNametags=false,
spatialShield=false,
antiSpam=true,
spamNotifs=true,
webhookChat=false,
webhookJoin=false,
webhookChatUrl="",
webhookJoinUrl="",
},
}
_G._nv_profileStore=v

function v.captureSettings(w)
return{
notifEnabled=b.notifEnabled,
welcomeEnabled=b.welcomeEnabled,
singleTabEnabled=b.singleTabEnabled,
autoHideNavbar=b.autoHideNavbar,
placeWindows=b.placeWindows,
tabDocking=b.tabDocking~=false,
tabDockCorners=v:clone(b.tabDockCorners),
saveWindows=_G._nv_saveWindows==true,
immersiveMusic=_G._nv_immersiveMusic~=false,
haptics=_G._nv_haptics~=false,
islandReanim=_G._nv_islandReanim~=false,
islandToggles=_G._nv_islandToggles~=false,
islandTarget=_G._nv_islandTarget~=false,
islandValues=_G._nv_islandValues~=false,
islandAlerts=_G._nv_islandAlerts~=false,
islandFriends=_G._nv_islandFriends~=false,
islandVoiceOn=_G._nv_islandVoice==true,
openPanelOnRun=_G._nv_autoOpenPanels~=false,
snapCards=_G._nv_snapCards~=false,
islandLyrics=_G._nv_islandLyrics==true,
islandLyricsPane=_G._nv_islandLyricsPane~=false,
islandDock=_G._nv_islandDock=="left"and"left"or"top",
hideRobloxUi=_G._nv_hideRobloxUi~=false,
rbxChatDark=tonumber(_G._nv_rbxChatDark)or 0,
rbxTopGlass=tonumber(_G._nv_rbxTopGlass)or 0,
rbxLogo=_G._nv_rbxLogo==true,
rbxTint=_G._nv_rbxTint==true,
rbxTintA=tonumber(_G._nv_rbxTintA)or 0.6,
rbxTintB=tonumber(_G._nv_rbxTintB)or 0.6,
glassBlur=_G._nv_glassBlur~=false,
playerArtBlur=_G._nv_playerArtBlur==true,
tabOrder=b.tabOrder,
tabHidden=b.tabHiddenList and b.tabHiddenList()or{},
startTab=b.startTab,
cardHidden=b.cardHiddenList and b.cardHiddenList()or{},
themeName=_G._nv_themeName or"Default",
themeHex=_G._nv_hexOf and _G._nv_hexOf(_G._nv_themeColor)or"",
themeCustom=_G._nv_hexOf and _G._nv_hexOf(_G._nv_themeCustom)or"",
commandPrefix=b.commandPrefix,
sidebarKeybind=b.sidebarKeybind,
cmdBarKeybind=b.cmdBarKeybind,
spoofEnabled=b.spoofEnabled,
spoofFakeName=b.spoofFakeName,
charAvatar=_G._nv_charName or"",
spoofFakeDisplay=b.spoofFakeDisplay,
spoofVerified=b.spoofVerified,
musicSource=b.musicSource,
musicSpotify=_G._nv_musicSpotify==true,
musicApple=_G._nv_musicApple==true,
scHideProtected=b.scHideProtected~=false,
theme=b.currentThemeName,
autoExecEnabled=b.autoExecEnabled,
bgFpsCapEnabled=b.bgFpsCapEnabled,
unlockFpsEnabled=b.unlockFpsEnabled,
bindsEnabled=(_G._nv_bindsEnabled~=false),
hideNametags=b.hideNametags,
spatialShield=t.spatialShield,
antiSpam=t.antiSpam,
spamNotifs=t.spamNotifs,
webhookChat=t.webhookChat,
webhookJoin=t.webhookJoin,
webhookChatUrl=t.webhookChatUrl,
webhookJoinUrl=t.webhookJoinUrl,
menuWallpaper=b.menuWallpaper,
menuWallpaperOpacity=b.menuWallpaperOpacity,
uiOpacityMain=_G._nv_getUiOpacity and _G._nv_getUiOpacity"main"or 0.92,
uiOpacityPop=_G._nv_getUiOpacity and _G._nv_getUiOpacity"pop"or 0.92,
uiOpacityV=2,
}
end

function v.applySettings(w,x)
local y=(type(x)=="table"and x)or w.defaults
if type(y.notifEnabled)=="boolean"then b.notifEnabled=y.notifEnabled end
if type(y.welcomeEnabled)=="boolean"then b.welcomeEnabled=y.welcomeEnabled end
if type(y.singleTabEnabled)=="boolean"then b.singleTabEnabled=y.singleTabEnabled end
if type(y.autoHideNavbar)=="boolean"then b.autoHideNavbar=y.autoHideNavbar end
if type(y.placeWindows)=="boolean"then b.placeWindows=y.placeWindows end
if type(y.tabDocking)=="boolean"then b.tabDocking=y.tabDocking end
if type(y.tabDockCorners)=="table"then b.tabDockCorners=w:clone(y.tabDockCorners)end
_G._nv_saveWindows=y.saveWindows==true
_G._nv_immersiveMusic=y.immersiveMusic~=false
_G._nv_haptics=y.haptics~=false
_G._nv_islandReanim=y.islandReanim~=false
_G._nv_islandToggles=y.islandToggles~=false
_G._nv_islandTarget=y.islandTarget~=false
_G._nv_islandValues=y.islandValues~=false
_G._nv_islandAlerts=y.islandAlerts~=false
_G._nv_islandFriends=y.islandFriends~=false
_G._nv_islandVoice=y.islandVoiceOn==true
_G._nv_musicSpotify=y.musicSpotify==true
_G._nv_musicApple=y.musicApple==true and not _G._nv_musicSpotify
_G._nv_autoOpenPanels=y.openPanelOnRun~=false
_G._nv_snapCards=y.snapCards~=false
_G._nv_islandLyrics=y.islandLyrics==true
_G._nv_islandLyricsPane=y.islandLyricsPane~=false
_G._nv_islandDock=y.islandDock=="left"and"left"or"top"
_G._nv_hideRobloxUi=y.hideRobloxUi~=false
_G._nv_rbxChatDark=tonumber(y.rbxChatDark)or 0
_G._nv_rbxTopGlass=tonumber(y.rbxTopGlass)or 0
_G._nv_rbxLogo=y.rbxLogo==true
_G._nv_rbxTint=y.rbxTint==true
_G._nv_rbxTintA=tonumber(y.rbxTintA)or 0.6
_G._nv_rbxTintB=tonumber(y.rbxTintB)or 0.6
_G._nv_glassBlur=y.glassBlur~=false
_G._nv_playerArtBlur=y.playerArtBlur==true
if type(y.tabOrder)=="table"and#y.tabOrder==7 then
local z,A={},true
for B,C in y.tabOrder do
if type(C)~="number"or C%1~=0 or C<1 or C>7 or z[C]then A=false break end
z[C]=true
end
if A then b.tabOrder=y.tabOrder end
end
if type(y.tabHidden)=="table"then
b.tabHidden={}
for z,A in y.tabHidden do
if type(A)=="number"and A>=1 and A<=7 and A~=6 then b.tabHidden[A]=true end
end
end
if type(y.startTab)=="number"and y.startTab>=0 and y.startTab<=7 then b.startTab=math.floor(y.startTab)end
if type(y.cardHidden)=="table"then
b.cardHidden={}
for z=1,math.min(#y.cardHidden,64)do
local A=y.cardHidden[z]
if type(A)=="string"and string.match(A,"^[1-57]:[%w_]+$")then b.cardHidden[A]=true end
end
end
if type(y.themeName)=="string"then
_G._nv_themeSaved={name=y.themeName,hex=y.themeHex,custom=y.themeCustom}
if _G._nv_themeLoad then pcall(_G._nv_themeLoad)end
end
if type(y.menuWallpaper)=="string"then b.menuWallpaper=y.menuWallpaper end
if type(y.menuWallpaperOpacity)=="number"then b.menuWallpaperOpacity=math.clamp(y.menuWallpaperOpacity,0,1)end
local z=tonumber(y.uiOpacityV)==2
b.uiOpSaved={
main=z and type(y.uiOpacityMain)=="number"and math.clamp(y.uiOpacityMain,0.35,1)or 0.92,
pop=z and type(y.uiOpacityPop)=="number"and math.clamp(y.uiOpacityPop,0.35,1)or 0.92,
}
if _G._nv_setUiOpacity then
_G._nv_setUiOpacity("main",b.uiOpSaved.main,true)
_G._nv_setUiOpacity("pop",b.uiOpSaved.pop,true)
end
if o then b.autoHideNavbar=false end
pcall(function()
if type(_G._nv_applyAutoHideNavbar)=="function"then
_G._nv_applyAutoHideNavbar(b.autoHideNavbar)
end
end)
if type(y.spoofEnabled)=="boolean"then b.spoofEnabled=y.spoofEnabled end
if type(y.spoofVerified)=="boolean"then b.spoofVerified=y.spoofVerified end
if type(y.commandPrefix)=="string"and y.commandPrefix~=""then b.commandPrefix=y.commandPrefix end
if type(y.sidebarKeybind)=="string"and y.sidebarKeybind~=""then b.sidebarKeybind=y.sidebarKeybind end
if type(y.cmdBarKeybind)=="string"and y.cmdBarKeybind~=""then b.cmdBarKeybind=y.cmdBarKeybind end
if b.cmdBarKeybind=="F6"then b.cmdBarKeybind="Semicolon"end
if type(y.spoofFakeName)=="string"then b.spoofFakeName=y.spoofFakeName end
_G._nv_charName=type(y.charAvatar)=="string"and y.charAvatar or""
if _G._nv_charApply then task.defer(_G._nv_charApply)end
if type(y.spoofFakeDisplay)=="string"then b.spoofFakeDisplay=y.spoofFakeDisplay end
b.scHideProtected=y.scHideProtected~=false
if type(y.autoExecEnabled)=="boolean"then b.autoExecEnabled=y.autoExecEnabled end
if type(y.unlockFpsEnabled)=="boolean"then
b.unlockFpsEnabled=y.unlockFpsEnabled
if _G._nv_applyUnlockFps then _G._nv_applyUnlockFps(b.unlockFpsEnabled)end
end
if type(y.bgFpsCapEnabled)=="boolean"then
b.bgFpsCapEnabled=y.bgFpsCapEnabled
if _G._nv_applyBgFpsCap then _G._nv_applyBgFpsCap(b.bgFpsCapEnabled)end
end
if type(y.bindsEnabled)=="boolean"then _G._nv_bindsEnabled=y.bindsEnabled end
if type(y.hideNametags)=="boolean"then b.hideNametags=y.hideNametags end
if type(y.spatialShield)=="boolean"then t.spatialShield=y.spatialShield end
if type(y.antiSpam)=="boolean"then t.antiSpam=y.antiSpam end
if type(y.spamNotifs)=="boolean"then t.spamNotifs=y.spamNotifs end
if type(y.webhookChat)=="boolean"then t.webhookChat=y.webhookChat end
if type(y.webhookJoin)=="boolean"then t.webhookJoin=y.webhookJoin end
if type(y.webhookChatUrl)=="string"then t.webhookChatUrl=y.webhookChatUrl end
if type(y.webhookJoinUrl)=="string"then t.webhookJoinUrl=y.webhookJoinUrl end
_G._nv_commandPrefix=b.commandPrefix
pcall(function()
_nv_env().tag_show=b.hideNametags and"false"or"true"
end)
end

function v.clone(w,x)
if type(x)~="table"then return x end
local y={}
for z,A in x do y[z]=w:clone(A)end
return y
end

function v.load(w)
pcall(function()
if not(isfile and isfile(w.path))then return end
local x=game:GetService"HttpService"
local y,z=pcall(x.JSONDecode,x,readfile(w.path))
if not(y and type(z)=="table")then return end
if type(z.profiles)~="table"then z.profiles={}end
if type(z.order)~="table"then z.order={}end
if type(z.version)~="number"then z.version=1 end
w.data=z
end)
end

function v.save(w)
pcall(function()
if not isfolder"Novoline"then makefolder"Novoline"end
local x=game:GetService"HttpService"
writefile(w.path,x:JSONEncode(w.data))
end)
end

v:load()

local w=function()
pcall(function()
local w=game:GetService"HttpService"
local x="Novoline/settings.json"
if not isfolder"Novoline"then makefolder"Novoline"end
writefile(x,w:JSONEncode(v:captureSettings()))
end)
end
_G._nv_saveSettings=w
b.loadSettings=function()
pcall(function()
local x="Novoline/settings.json"
if not(isfile and isfile(x))then return end
local y=game:GetService"HttpService"
local z,A=pcall(y.JSONDecode,y,readfile(x))
if not(z and type(A)=="table")then return end
v:applySettings(A)
end)
end
local x={
tabOpen=function()end,
tabClose=function()end,
hover=function()end,
scroll=function()end,
notify=function()end,
}

pcall(b.loadSettings)
b.settingsLoaded=true
pcall(function()
local y
if type(isfile)=="function"and isfile"Novoline/theme.txt"and type(readfile)=="function"then
y=readfile"Novoline/theme.txt":match"^%s*(.-)%s*$"or""
end
if y=="Dark"then y="Fluent"end
local z=false
pcall(function()
z=type(isfile)=="function"and isfile"Novoline/theme_default_modern.txt"
end)
if not z then
y="Modern"
pcall(function()
if type(makefolder)=="function"and not isfolder"Novoline"then makefolder"Novoline"end
if type(writefile)=="function"then
writefile("Novoline/theme.txt","Modern")
writefile("Novoline/theme_default_modern.txt","1")
end
end)
elseif y~="Fluent"and y~="Modern"then
y="Modern"
pcall(function()
if type(writefile)=="function"then writefile("Novoline/theme.txt","Modern")end
end)
end
b.currentThemeName=y
_G._nvThemeName=y
end)
pcall(_G._nvSeedPalette,b.currentThemeName)
if _G._nv_ls_setstage then _G._nv_ls_setstage("Loading resources..",0.58)elseif _G._nv_ls_status then _G._nv_ls_status.Text="Loading resources.."end
_G._nv_commandPrefix=b.commandPrefix

local y={
conn=nil,addedConn=nil,removingConn=nil,reapplyConn=nil,
suppressed={},sounds={},cooldown=0,
told=setmetatable({},{__mode="k"}),
}

function y.announce(z)
local A=os.clock()
if A-(y.told[z]or-99)<20 then return end
y.told[z]=A
task.delay(0.2,function()
local B=game:GetService"Players"
local C
for D,E in B:GetPlayers()do
if E.Character and z:IsDescendantOf(E.Character)then C=E;break end
end
local D=_G._nv_islandAlert
if C==B.LocalPlayer then
if D and _G._nv_islandAlerts~=false then return end
elseif D and D{
kind="shield",
title=z.Volume==0 and"Silenced a loud sound"or"Turned down a loud sound",
sub=C and("From "..C.DisplayName.."'s character")or nil,
source=C and C.DisplayName or nil,
icon="mute",
}then
return
end
if os.clock()>=y.cooldown then
y.cooldown=os.clock()+15
if b.notify then b.notify("Spatial Shield","A high-volume audio is being played ("..z.Name..") and it has been suppressed.")end
end
end)
end

local function startSpatialShield()
if y.conn then return end
local function suppress(z)
local A=z.Volume
if A>0.55 then
y.suppressed[z.SoundId]="S"
z.Volume=0.5
elseif A>0.2 then
y.suppressed[z.SoundId]="S2"
z.Volume=0.1
else
y.suppressed[z.SoundId]="Mute"
z.Volume=0
end
y.announce(z)
end
table.clear(y.sounds)
for z,A in workspace:GetDescendants()do
if A:IsA"Sound"then y.sounds[A]=true end
end
y.addedConn=workspace.DescendantAdded:Connect(function(z)
if z:IsA"Sound"then y.sounds[z]=true end
end)
y.removingConn=workspace.DescendantRemoving:Connect(function(z)
y.sounds[z]=nil
end)
y.conn=game:GetService"RunService".Heartbeat:Connect(function()
if not t.spatialShield then return end
for z in y.sounds do
if z.Parent==nil then
y.sounds[z]=nil
elseif z.Playing and z.PlaybackLoudness*z.Volume>=25 then
suppress(z)
end
end
end)
y.reapplyConn=game.DescendantAdded:Connect(function(z)
if z:IsA"Sound"and y.suppressed[z.SoundId]then
local A=y.suppressed[z.SoundId]
z.Volume=A=="S"and 0.5 or A=="S2"and 0.1 or 0
end
end)
end
local function stopSpatialShield()
if y.conn then y.conn:Disconnect()y.conn=nil end
if y.addedConn then y.addedConn:Disconnect()y.addedConn=nil end
if y.removingConn then y.removingConn:Disconnect()y.removingConn=nil end
if y.reapplyConn then y.reapplyConn:Disconnect()y.reapplyConn=nil end
table.clear(y.sounds)
end
if t.spatialShield then task.defer(startSpatialShield)end

local z={
keywords={
{"blox","pink","robux"},
{"blox","pink","reward"},
{"friend used","blox","robux"},
{"your friend","robux","reward"},
},
lastNotify=0,
hidAt=-99,
senders={},
processedObjs=setmetatable({},{__mode="k"}),
setup=false,
}

function z.isSpam(A,B)
local C=(B or""):lower()
if C==""then return false end
if C:find"blox%.pink"and(C:find"robux"or C:find"reward")then return true end
local D=C:gsub("[%p%c]"," "):gsub("%s+"," ")
local E={}
for F in D:gmatch"%S+"do E[F]=true end
local function hasAll(F)
for G,H in F do if not E[H]then return false end end
return true
end
if hasAll{"blox","pink"}and(E.robux or E.reward)then return true end
for F,G in A.keywords do if hasAll(G)then return true end end
return false
end

function z.remember(A,B)
local C
pcall(function()
local D=game:GetService"Players"
local E=B.TextSource and D:GetPlayerByUserId(B.TextSource.UserId)
if E and E~=D.LocalPlayer then C=E.DisplayName end
end)
if not C then return end
table.insert(A.senders,1,{text=B.Text,name=C,at=os.clock()})
A.senders[9]=nil
end

function z.senderOf(A,B)
if type(B)~="string"then return nil end
local C=os.clock()
for D,E in A.senders do
if C-E.at<5 and B:find(E.text,1,true)then return E.name end
end
return nil
end

function z.notify(A,B,C)
if not t.spamNotifs then return end
local D=os.clock()
if D-A.lastNotify<1 then return end
A.lastNotify=D
task.delay(0.15,function()
local E=A:senderOf(B)
local F=_G._nv_islandAlert
if F and F{
kind="spam",
title=C and"Couldn't find spam to hide"or"Hid a spam message",
sub=E and("From "..E)or nil,
source=E,
icon=C and"eye"or"eyeoff",
}then return end
if C then
b.notify("Chat Spam Not Hidden","Couldn't hide a suspected spam bot message.")
else
b.notify("Chat Spam Blocked","Filtered a suspected spam bot message.")
end
end)
end

function z.destroy(A,B)
if not B or A.processedObjs[B]then return false end
A.processedObjs[B]=true
local C=pcall(function()
local C=B.Parent
if C and C:IsA"Frame"then
A.processedObjs[C]=true
C.Visible=false
else
B.Visible=false
end
end)
if C then A.hidAt=os.clock()end
return C
end

function z.scrub(A)
if not t.antiSpam then return end
local B=game:GetService"CoreGui"
local C={}
local D=B:FindFirstChild"Chat"
local E=B:FindFirstChild"ExperienceChat"
if D then table.insert(C,D)end
if E then table.insert(C,E)end
for F,G in C do
for H,I in G:GetDescendants()do
if(I:IsA"TextLabel"or I:IsA"TextButton"or I:IsA"TextBox")and I.Text and A:isSpam(I.Text)then
if A:destroy(I)then A:notify(I.Text)end
end
end
end
end

function z.setupScrubber(A)
if A.setup then return end
A.setup=true
local B=game:GetService"CoreGui"
local C={}
local function hookChatGui(D)
if not D or C[D]then return end
C[D]=true
D.DescendantAdded:Connect(function(E)
if not t.antiSpam then return end
if E:IsA"TextLabel"or E:IsA"TextButton"or E:IsA"TextBox"then
task.defer(function()
if A:isSpam(E.Text or"")then
if A:destroy(E)then A:notify(E.Text)end
end
end)
end
end)
end
hookChatGui(B:FindFirstChild"Chat")
hookChatGui(B:FindFirstChild"ExperienceChat")
pcall(function()
B.ChildAdded:Connect(function(D)
if D.Name=="Chat"or D.Name=="ExperienceChat"then hookChatGui(D)end
end)
end)
local D=game:FindFirstChildOfClass"TextChatService"
if D then
D.MessageReceived:Connect(function(E)
if not t.antiSpam or not E then return end
if not A:isSpam(E.Text or"")then return end
A:remember(E)
task.spawn(function()A:scrub()end)
local F,G=os.clock(),E.Text
task.delay(1.5,function()
A:scrub()
if t.antiSpam and A.hidAt<F-1 then A:notify(G,true)end
end)
end)
end
end

task.spawn(function()z:setupScrubber()end)

local function sendWebhook(A,B)
if not A or A==""then return end
local C=http_request or httprequest or request or httpRequest
if not C then return end
pcall(C,{
Url=A,
Method="POST",
Headers={["Content-Type"]="application/json"},
Body=game:GetService"HttpService":JSONEncode(B),
})
end

local A={}
local function hookWebhooks()
for B,C in A do pcall(function()C:Disconnect()end)end
A={}
local B=game:GetService"Players"

if t.webhookChat and t.webhookChatUrl~=""then
local function hookPlayerChat(C)
local D=C.Chatted:Connect(function(D)
if not t.webhookChat then return end
sendWebhook(t.webhookChatUrl,{
content=D,
username=C.DisplayName.." (@"..C.Name..")",
avatar_url="https://www.roblox.com/headshot-thumbnail/image?userId="..C.UserId.."&width=420&height=420&format=png",
allowed_mentions={parse={}},
})
end)
table.insert(A,D)
end
for C,D in B:GetPlayers()do hookPlayerChat(D)end
local C=B.PlayerAdded:Connect(hookPlayerChat)
table.insert(A,C)
end

if t.webhookJoin and t.webhookJoinUrl~=""then
local C=B.PlayerAdded:Connect(function(C)
if not t.webhookJoin then return end
sendWebhook(t.webhookJoinUrl,{
content=C.DisplayName.." (@"..C.Name..") joined the server.",
username=C.DisplayName,
avatar_url="https://www.roblox.com/headshot-thumbnail/image?userId="..C.UserId.."&width=420&height=420&format=png",
allowed_mentions={parse={}},
})
end)
local D=B.PlayerRemoving:Connect(function(D)
if not t.webhookJoin then return end
sendWebhook(t.webhookJoinUrl,{
content=D.DisplayName.." (@"..D.Name..") left the server.",
username=D.DisplayName,
avatar_url="https://www.roblox.com/headshot-thumbnail/image?userId="..D.UserId.."&width=420&height=420&format=png",
allowed_mentions={parse={}},
})
end)
table.insert(A,C)
table.insert(A,D)
end
end
hookWebhooks()

pcall(function()
local B=game:GetService"HttpService"
if isfile and isfile"Novoline/binds.json"then
local C,D=pcall(B.JSONDecode,B,readfile"Novoline/binds.json")
if C and type(D)=="table"then b._nv_binds=D end
end
end)

pcall(function()
local B=game:GetService"HttpService"
if isfile and isfile"Novoline/autoexecute.json"then
local C,D=pcall(B.JSONDecode,B,readfile"Novoline/autoexecute.json")
if C and type(D)=="table"then b._nv_autoexec=D end
end
end)

do
local B=queue_on_teleport or queueonteleport
if type(B)=="function"then
local C={104,116,116,112,115,58,47,47,110,111,118,111,108,105,110,101,46,112,114,111}
local D=""for E,F in C do D=D..string.char(F)end
B([[
            do
                local LOCK = "Novoline/.exec_lock"
                local now = os.time()
                local ok, raw = pcall(readfile, LOCK)
                if ok and tonumber(raw) and (now - tonumber(raw)) < 10 then return end
                pcall(function()
                    if not isfolder("Novoline") then makefolder("Novoline") end
                    writefile(LOCK, tostring(now))
                end)
            end
            local ok, data = pcall(function()
                local hs = game:GetService("HttpService")
                return hs:JSONDecode(readfile("Novoline/settings.json"))
            end)
            if ok and type(data) == "table" and data.autoExecEnabled == false then return end
            if not game:IsLoaded() then game.Loaded:Wait() end
            loadstring(game:HttpGet("]]..D..[["))()
        ]])
end
end

_G._nv_propertyTweens=setmetatable({},{__mode="k"})
local B=setmetatable({},{__mode="k"})
function b._nvTextLockState(C)
local D=B[C]
if D~=nil then return D or nil end
local E=C.Parent
if not(E and E:IsA"GuiObject")then
B[C]=false
return nil
end
local function nested(F)
local G=F.Parent
while G and G~=E do
if G:IsA"GuiObject"then
local H=G:FindFirstChildOfClass"UIScale"
if H and H.Name~="TextLock"then return true end
end
G=G.Parent
end
return false
end
local F={}
for G,H in E:GetDescendants()do
if(H:IsA"TextLabel"or H:IsA"TextBox"or(H:IsA"TextButton"and H.Text~=""))and not H.TextScaled and not nested(H)then
if#F>=8 then
B[C]=false
return nil
end
F[#F+1]=H
end
end
if#F==0 then
B[C]=false
return nil
end
D={on=false,list={}}
for G=1,#F do
local H=e("UIScale",{Name="TextLock",Parent=F[G]})
D.list[G]=H
end
B[C]=D
C:GetPropertyChangedSignal"Scale":Connect(function()
local G=B[C]
if not G then return end
local H=1
if G.on then
local I=C.Scale
if I>0.05 and math.abs(I-1)>=0.004 then H=1/I end
end
for I=1,#G.list do
local J=G.list[I]
if J.Parent and math.abs(J.Scale-H)>0.0008 then J.Scale=H end
end
end)
return D
end
local C=game:GetService"TextService"
function _G._nvFitText(D,E,F)
if not(D and D.Parent)or D:GetAttribute"_nvFit"then return end
D:SetAttribute("_nvFit",true)
D.TextScaled=false
E,F=E or D.TextSize,F or 8
local G=false
local function width()
local H,I=1,D.Parent
while I and I:IsA"GuiObject"do
local J=I:FindFirstChildOfClass"UIScale"
if J and J.Name~="TextLock"and J.Scale>0.05 then H*=J.Scale end
I=I.Parent
end
return D.AbsoluteSize.X/H
end
local function apply()
if not D.Parent then return end
local H=D.Parent
while H do
if H.GetAttribute and H:GetAttribute"_nvPlaceHold"then
if not G then
G=true
task.delay(0.08,function()
G=false
apply()
end)
end
return
end
H=H.Parent
end
local I=width()
if I<12 then return end
local J,K,L=D.Font,D.Text,E
if K~=""then
local M,N=pcall(C.GetTextSize,C,K,E,J,Vector2.new(4000,80))
local O=M and N and N.X or 0
if O>I and O>0 then
L=math.max(F,math.floor(E*I/O+0.001))
local P,Q=pcall(C.GetTextSize,C,K,L,J,Vector2.new(4000,80))
local R=P and Q and Q.X or 0
if R>I and L>F then L=math.max(F,math.floor(L*I/R+0.001))end
end
end
if D.TextSize~=L then D.TextSize=L end
end
D:GetPropertyChangedSignal"Text":Connect(function()
G=false
apply()
end)
D:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if G then return end
G=true
task.delay(0.12,function()
G=false
apply()
end)
end)
task.defer(apply)
end
do
require"./ui/fades"{
_nvAny=c,
runService=l,
tweenService=j,
}
end
local function tween(D,E,F)
if not(D and D.Parent)then return end
if F.GroupTransparency~=nil and D:GetAttribute"NvFade"then
local G={}
for H,I in F do
if H~="GroupTransparency"then G[H]=I end
end
local H=_G._nv_frameFade(D,F.GroupTransparency,E)
if not c(G)then return H end
F=G
end
local G=_G._nv_revealBase
local H=G and not _G._nv_revealing and G[D]
if H then
for I in F do
if H[I]~=nil then H[I]=nil end
end
end
if D:IsA"UIScale"and type(F.Scale)=="number"then
local I,J=D.Scale,F.Scale
local K=b._nvTextLockState(D)
if K then
K.on=I>=0.9 and I<=1.12 and J>=0.9 and J<=1.12
if not K.on then
for L=1,#K.list do
local M=K.list[L]
if M.Parent and M.Scale~=1 then M.Scale=1 end
end
end
end
end
local I=_G._nv_propertyTweens[D]
if not I then
I={}
_G._nv_propertyTweens[D]=I
end
local J=_G._nv_tweenMeta
if not J then
J=setmetatable({},{__mode="k"})
_G._nv_tweenMeta=J
end
local K={}
local L={}
for M in F do
local N=I[M]
if N and not K[N]then
K[N]=true
local O=J[N]
local P=N.PlaybackState
if O and(P==Enum.PlaybackState.Playing or P==Enum.PlaybackState.Delayed)then
local Q
for R,S in O.goals do
if F[R]==nil then
Q=Q or{}
Q[R]=S
end
end
if Q then L[#L+1]={O,Q}end
end
pcall(function()N:Cancel()end)
for Q,R in I do
if R==N then I[Q]=nil end
end
end
end
local M
pcall(function()
M=j:Create(D,E,F)
end)
if not M then return end
J[M]={goals=F,info=E,start=os.clock()}
for N in F do I[N]=M end
pcall(function()M:Play()end)
for N=1,#L do
local O,P=L[N][1],L[N][2]
local Q=os.clock()-O.start
local R=math.max(0,O.info.DelayTime-Q)
local S=math.max(0.05,O.info.Time-math.max(0,Q-O.info.DelayTime))
local T=TweenInfo.new(S,O.info.EasingStyle,O.info.EasingDirection,0,false,R)
local U
pcall(function()U=j:Create(D,T,P)end)
if U then
J[U]={goals=P,info=T,start=os.clock()}
for V in P do I[V]=U end
pcall(function()U:Play()end)
end
end
return M
end

do
require"./ui/microKit"{
C=p,
createInstance=e,
tween=tween,
}
end

do
require"./ui/glassSlider"{
createInstance=e,
tween=tween,
userInputService=m,
}
end

local D={
{name="Home",w=420,panelH=440},
{name="Commands",w=420,panelH=320},
{name="Playerlist",w=420,panelH=300},
{name="Music",w=400,panelH=470},
{name="Scripts",w=420,panelH=480},
{name="Settings",w=420,panelH=320},
{name="Plus",w=500,panelH=350},
}

b.activeIndex=0
b._savedTabIndex=1
b.panelOpen=false
do

end

local function tw(E,F,G)
return tween(E,F,G)
end

local E=TweenInfo.new(0.20,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)
do
TweenInfo.new(0.28,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)
TweenInfo.new(0.26,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
TweenInfo.new(0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.In)
end

if _G._nv_ls_setstage then _G._nv_ls_setstage("Loading resources..",0.82)elseif _G._nv_ls_status then _G._nv_ls_status.Text="Loading resources.."end
local F=e("ScreenGui",{Name="GlassCommandBar",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,IgnoreGuiInset=true,DisplayOrder=56})
_G._nv_stealthParent(F)
if not pcall(function()
require"./ui/haptics"{
container=F,
userInputService=m,
}
end)then
_G._nv_haptic,_G._nv_hapticsReset=nil,nil
end

b.navIcons={}




local G=e("ScreenGui",{Name="NV_FAB",IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=99999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
_G._nv_stealthParent(G)
do
local H=_G._nvThemeRoots
if type(H)~="table"then
H={}
_G._nvThemeRoots=H
end
H[#H+1]=G
end

local H,I=118,32
local J=e("Frame",{
Name="MobileToggle",
Size=UDim2.new(0,H,0,I),
AnchorPoint=Vector2.new(0.5,0),
BackgroundColor3=p.CARD,
ZIndex=200,
Active=true,
Visible=false,
Parent=G,
})
e("UICorner",{Parent=J,CornerRadius=UDim.new(1,0)})

local K,L=0,0
function b._fabTop()
local M,N=pcall(function()return game:GetService"GuiService":GetGuiInset()end)
local O=(M and typeof(N)=="Vector2")and N.Y or 36
return math.max(6,math.floor((O-I)/2+0.5))
end
local function _setFabPos(M,N)
local O=workspace.CurrentCamera
local P=O and O.ViewportSize or Vector2.new(800,600)
local Q=H/2+8
K=math.clamp(tonumber(M)or P.X/2,Q,math.max(Q,P.X-Q))
L=b._fabTop()
J.Position=UDim2.new(0,K,0,L)
end
do
local M=workspace.CurrentCamera
local N=M and M.ViewportSize or Vector2.new(800,600)
_setFabPos(N.X/2,0)
end
task.defer(function()
local M=workspace.CurrentCamera
local N=M and M.ViewportSize or Vector2.new(800,600)
_setFabPos(N.X/2,0)
if M then
M:GetPropertyChangedSignal"ViewportSize":Connect(function()
_setFabPos(K,0)
end)
end
end)

local M=e("ImageLabel",{
Parent=J,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,11,0.5,0),
Size=UDim2.new(0,18,0,18),
Image="rbxassetid://137047199953006",
ImageColor3=Color3.fromRGB(255,255,255),
ScaleType=Enum.ScaleType.Fit,
ZIndex=201,
})
do
local N=e("TextLabel",{
Parent=J,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,35,0.5,0),
Size=UDim2.new(1,-46,1,0),
Font=Enum.Font.GothamBold,
TextSize=13,
Text="Novoline",
TextColor3=Color3.fromRGB(255,255,255),
TextXAlignment=Enum.TextXAlignment.Left,
ZIndex=201,
})
M:GetPropertyChangedSignal"ImageColor3":Connect(function()
N.TextColor3=M.ImageColor3
end)
end

do
local N=e("TextButton",{Parent=J,Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",ZIndex=202,AutoButtonColor=false})

local O=false
N.Activated:Connect(function()
if O then O=false;return end
if not b._fabOpenUI then return end
b._fabOpenUI()
end)

local P
local Q=Vector2.zero
local R=Vector2.zero

N.InputBegan:Connect(function(S)
if S.UserInputType~=Enum.UserInputType.Touch
and S.UserInputType~=Enum.UserInputType.MouseButton1 then return end
P=S
O=false
Q=Vector2.new(S.Position.X,S.Position.Y)
R=Vector2.new(K,L)
end)

l.RenderStepped:Connect(function()
if not P then return end
local S=Vector2.new(P.Position.X,P.Position.Y)-Q
if not O and math.abs(S.X)<14 then return end
O=true
_setFabPos(R.X+S.X,0)
end)

m.InputEnded:Connect(function(S)
if S==P then P=nil end
end)
end


do

end
local N=e("ImageLabel",{
Name="Wallpaper",
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
Image="",
ImageColor3=Color3.fromRGB(255,254,254),
ImageTransparency=1,
ScaleType=Enum.ScaleType.Crop,
ZIndex=1,
})

do
e("UIScale",{Parent=F,Scale=1})

end

b._updateScale=function()end

b.shadow=e("ImageLabel",{
Name="Shadow",
BackgroundTransparency=1,
Position=UDim2.new(0,16,0,60),
AnchorPoint=Vector2.new(0,0),
Size=UDim2.new(0,400,0,580),
Image="rbxassetid://6014261993",
ImageColor3=Color3.fromRGB(0,0,0),
ImageTransparency=0.62,
ScaleType=Enum.ScaleType.Slice,
SliceCenter=Rect.new(49,49,450,450),
ZIndex=19,
Visible=false,
Parent=F,
})

b.overlay=e("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundColor3=Color3.fromRGB(0,0,0),
BackgroundTransparency=1,
BorderSizePixel=0,
ZIndex=10,
Visible=false,
Parent=F,
})

local O=e("Frame",{
Name="Main",
AnchorPoint=Vector2.new(0,1),
Size=UDim2.new(0,430,0,610),
Position=UDim2.new(0,16,1,-82),
BackgroundColor3=p.PANEL,
BackgroundTransparency=0,
BorderSizePixel=0,
ClipsDescendants=true,
ZIndex=20,
Visible=false,
Parent=F,
})
e("UICorner",{Parent=O,CornerRadius=UDim.new(0,16)})

do
e("TextButton",{Parent=O,Name="InputSink",Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",ZIndex=1,AutoButtonColor=false})
end

N.Visible=false N.Parent=O

b.grad=e("UIGradient",{
Parent=O,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(24,24,28)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(18,18,22)),
},
Rotation=180,
})

local P


b.closeHomeOverlay=function()end
do

end


b._fabOpenUI=function()
if _G._nvDiscordHoldUi then return end
if b.isOpen then
b.isOpen=false
if _G._nv_setWrapVisible then _G._nv_setWrapVisible(false)end
if _G._nv_playOpenSound then pcall(_G._nv_playOpenSound,true)end
M.ImageColor3=Color3.fromRGB(255,255,255)
else
b.isOpen=true
if _G._nv_setWrapVisible then _G._nv_setWrapVisible(true)end
if _G._nv_playOpenSound then pcall(_G._nv_playOpenSound)end
M.ImageColor3=p.ACCENT
end
end

local Q=false
local R=e("ImageLabel",{
Name="MusicIslandCover",
AnchorPoint=Vector2.new(0,0),
Position=UDim2.new(0,0,0,0),
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image="",
ImageTransparency=1,
ScaleType=Enum.ScaleType.Crop,
ZIndex=3,
Parent=O,
})
e("UICorner",{Parent=R,CornerRadius=UDim.new(0,12)})
local S=e("Frame",{Parent=R,BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,0,1,0),ZIndex=3})
e("UICorner",{Parent=S,CornerRadius=UDim.new(0,12)})
e("UIGradient",{
Parent=S,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.40),NumberSequenceKeypoint.new(0.12,0.62),
NumberSequenceKeypoint.new(0.22,0.78),NumberSequenceKeypoint.new(0.45,0.85),
NumberSequenceKeypoint.new(0.55,0.85),NumberSequenceKeypoint.new(0.78,0.60),
NumberSequenceKeypoint.new(0.87,0.15),NumberSequenceKeypoint.new(1,0.02),
},
Rotation=90,
})


function b.showMusicCover()
if R.Image==""then return end
Q=true
tw(R,TweenInfo.new(0.5,Enum.EasingStyle.Quint),{ImageTransparency=0})
tw(S,TweenInfo.new(0.5,Enum.EasingStyle.Quint),{BackgroundTransparency=0})
end
local function hideMusicCover()
if not Q then return end
Q=false
tw(R,TweenInfo.new(0.4,Enum.EasingStyle.Quint),{ImageTransparency=1})
tw(S,TweenInfo.new(0.35,Enum.EasingStyle.Quint),{BackgroundTransparency=1})
end

function b.shiftBackpack(T)end

local T=e("Frame",{Name="TopBar",Size=UDim2.new(1,0,0,44),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=21,Parent=O})

b._tdiv=e("Frame",{
Parent=T,
Size=UDim2.new(1,-32,0,1),
Position=UDim2.new(0,16,1,-1),
Visible=false,
BackgroundColor3=p.DIV,
BorderSizePixel=0,
BackgroundTransparency=0,
ZIndex=22,
})

r=e("ImageLabel",{
Name="Logo",
BackgroundTransparency=1,
Position=UDim2.new(0,16,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
Size=UDim2.new(0,18,0,18),
Image="rbxassetid://99791678050387",
ImageColor3=p.ACCENT,
ZIndex=22,
Parent=T,
})

b._activeTabLabel=e("TextLabel",{
Parent=T,
Name="ActiveTabLabel",
BackgroundTransparency=1,
Position=UDim2.new(0,40,0,0),
Size=UDim2.new(1,-76,1,0),
Text="Home",
TextColor3=p.TEXT,
TextSize=13,
Font=Enum.Font.GothamMedium,
TextXAlignment=Enum.TextXAlignment.Left,
ZIndex=22,
})

local U=e("TextButton",{
Parent=T,
Name="Close",
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-12,0.5,0),
Size=UDim2.new(0,26,0,26),
BackgroundColor3=p.BG,
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
ZIndex=22,
Visible=o,
Active=o,
})
e("UICorner",{Parent=U,CornerRadius=UDim.new(1,0)})
do
e("UIStroke",{Parent=U,Color=p.STROKE,Thickness=1,Transparency=0.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
end

b._closeIco=e("ImageLabel",{
Parent=U,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Size=UDim2.new(0,12,0,12),
BackgroundTransparency=1,
Icon="dismiss",
ImageColor3=p.DIM,
ScaleType=Enum.ScaleType.Fit,
ZIndex=23,
})

U.MouseEnter:Connect(function()
tw(U,E,{BackgroundColor3=Color3.fromRGB(60,28,28)})
tw(b._closeIco,E,{ImageColor3=p.DANGER})
end)
U.MouseLeave:Connect(function()
tw(U,E,{BackgroundColor3=p.BG})
tw(b._closeIco,E,{ImageColor3=p.DIM})
end)
U.MouseButton1Click:Connect(function()
b.isOpen=false
if _G._nv_setWrapVisible then _G._nv_setWrapVisible(false)end
if o then M.ImageColor3=Color3.fromRGB(255,255,255)end
end)

local V=e("Frame",{Name="ContentArea",BackgroundTransparency=1,Position=UDim2.new(0,0,0,0),Size=UDim2.new(1,0,1,0),ClipsDescendants=true,ZIndex=21})

local W={}
local X={}

local Y=e("ImageLabel",{
Name="GlobalTabBg",
BackgroundColor3=p.PANEL,
BackgroundTransparency=1,
BorderSizePixel=0,
Position=UDim2.new(0,0,0,0),
Size=UDim2.new(1,0,1,0),
ScaleType=Enum.ScaleType.Crop,
ImageTransparency=1,
ZIndex=13,
Visible=false,
})
e("UICorner",{Parent=Y,CornerRadius=UDim.new(0,14)})

local Z=e("Frame",{
Name="GlobalTabOverlay",
BackgroundColor3=p.OVERLAY,
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.new(1,0,1,0),
ZIndex=14,
Visible=false,
})
e("UICorner",{Parent=Z,CornerRadius=UDim.new(0,14)})

do

end

b._homeShownAt=nil
local _={}
local function _nv_createTabFrame(aa,ab)
local ac=e("Frame",{
Name="Content_"..D[aa].name,
BackgroundTransparency=1,
BorderSizePixel=0,
Position=UDim2.new(0,0,0,0),
Size=UDim2.new(1,0,1,0),
ZIndex=22,
ClipsDescendants=true,
Visible=ab,
Parent=V,
})
W[aa]=ac

return ac
end

function b._nv_unloadTab(aa)
local ab=W[aa]
if ab and ab.Parent then
ab.Visible=false
elseif ab then
W[aa]=nil
_[aa]=nil
end
end

function b._nv_unloadOtherTabs(aa)
local ab={}
for ac in W do
if ac~=aa then
ab[#ab+1]=ac
end
end
for ac,ad in ab do
b._nv_unloadTab(ad)
end
end

local function _nv_ensureTabBuilt(aa)
if _[aa]then return true end
local ab=W[aa]
if not ab or not ab.Parent then return false end
if not X[aa]then return false end
_[aa]=true
local ac,ad=pcall(X[aa],ab)
if not ac then
_[aa]=false
warn("Novoline: Tab builder error for "..tostring(D[aa]and D[aa].name)..": "..tostring(ad))
return false
end
task.defer(function()pcall(b.applyThemeTo,ab)end)
task.defer(function()if _G._nv_scrollFadeAll then pcall(_G._nv_scrollFadeAll,ab)end end)
return true
end

_G._nv_tabMotionToken=0
do
function b.showTab(aa,ab)
if aa==1 then b._homeShownAt=b._homeShownAt or os.clock()end
V.Visible=true
_G._nv_tabMotionToken=_nvN(_G._nv_tabMotionToken)+1
local ac=_G._nv_tabMotionToken
local ad=W[aa]
if not W[aa]then
ad=_nv_createTabFrame(aa,ab==false)
else
ad.Position=UDim2.new(0,0,0,0)
ad.Size=UDim2.new(1,0,1,0)
end
if not _[aa]then
if X[aa]then
_nv_ensureTabBuilt(aa)
else
task.spawn(function()
local ae=0
while not X[aa]and ad.Parent and ae<200 do
ae=_nvN(ae)+1
task.wait(0.05)
end
if ad.Parent then _nv_ensureTabBuilt(aa)end
end)
end
end
local ae=false
for af,ag in W do
if ag and ag.Parent and af~=aa and ag.Visible then
if ab==false then
ag.Visible=false
else
ae=true
end
end
end
if ab==false then
ad.Visible=true
ad.Position=UDim2.new(0,0,0,0)
ad.Size=UDim2.new(1,0,1,0)
b._nv_unloadOtherTabs(aa)
else
ad.Visible=false
ad.Position=UDim2.new(0,0,0,0)
ad.Size=UDim2.new(1,0,1,0)
task.delay(ae and 0.06 or 0,function()
if ac~=_G._nv_tabMotionToken or not ad.Parent then return end
for af,ag in W do
if af~=aa and ag and ag.Parent then
ag.Visible=false
ag.Position=UDim2.new(0,0,0,0)
ag.Size=UDim2.new(1,0,1,0)
end
end
ad.Visible=true
ad.Position=UDim2.new(0,0,0,12)
tween(ad,TweenInfo.new(0.34,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(0,0,0,0)})
if _G._nv_cascade then pcall(_G._nv_cascade,ad,{step=0.04})end
b._nv_unloadOtherTabs(aa)
end)
end
Y.Visible=false
Z.Visible=false
if aa==4 then b.showMusicCover()else hideMusicCover()end
if aa==1 and _G._nv_resetHomeLanding then pcall(_G._nv_resetHomeLanding)end
end

do


end

local aa={}

_G._nv_glassParts=setmetatable({},{__mode="k"})
do
require"./ui/glass"{
createInstance=e,
}
end
do
require"./ui/themePresets"{
C=p,
createInstance=e,
tween=tween,
userInputService=m,
}
end
_G._nv_switchLook={
ON=Color3.fromRGB(242,242,244),OFF=Color3.fromRGB(58,58,62),
KNOB_ON=Color3.fromRGB(18,18,20),KNOB_OFF=Color3.new(1,1,1),
TONE=0.4,MOTION=TweenInfo.new(0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
}
_G._nv_switchFills=_G._nv_switchFills or{}
_G._nv_switchAccent=function()
local ab=_G._nv_tintColor
if typeof(ab)~="Color3"then ab=_G._nv_themeColor end
if typeof(ab)~="Color3"then return Color3.new(1,1,1)end
local ac,ad,ae=ab:ToHSV()
return Color3.fromHSV(ac,math.min(ad,0.7),math.max(ae,0.85))
end
_G._nv_repaintSwitches=function(ab)
local ac=_G._nv_switchAccent()
for ad in _G._nv_switchFills do
if ad.Parent then tween(ad,TweenInfo.new(ab or 0.6),{BackgroundColor3=ac})else _G._nv_switchFills[ad]=nil end
end
end
_G._nv_switch=function(ab,ac,ad)
ad=ad or{}
local ae=_G._nv_switchLook
local af,ag,ah,ai,aj,ak=52,26,32,22,44,30
local al=e(ad.clickable and"TextButton"or"Frame")
if ad.clickable then al.Text=""al.AutoButtonColor=false end
al.Name=ad.name or"Switch"
al.AnchorPoint=ad.anchor or Vector2.new(1,0.5)
al.Position=ad.position or UDim2.new(1,-14,0.5,0)
al.Size=UDim2.fromOffset(af,ag)al.BorderSizePixel=0 al.ZIndex=ad.z or 21
al.BackgroundColor3=Color3.new(1,1,1)al.BackgroundTransparency=0.86
al:SetAttribute("NvNoTone",true)
e("UICorner",{Parent=al,CornerRadius=UDim.new(1,0)})
local am=e("Frame",{Parent=al,Name="Fill",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=al.ZIndex})
am:SetAttribute("NvNoTone",true)
_G._nv_switchFills[am]=true
am.Destroying:Connect(function()_G._nv_switchFills[am]=nil end)
e("UICorner",{Parent=am,CornerRadius=UDim.new(1,0)})
local an=e("Frame",{Parent=al,Name="Knob",AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(ah,ai),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=al.ZIndex+1})
an:SetAttribute("NvNoTone",true)
e("UICorner",{Parent=an,CornerRadius=UDim.new(1,0)})
local ao=e("UIStroke",{Parent=an,Name="GlassRim",Color=Color3.new(1,1,1),Thickness=1,Transparency=1})
pcall(function()
e("UIShadow",{Parent=an,Name="KnobShadow",Color=Color3.new(0,0,0),BlurRadius=UDim.new(0,6),Offset=UDim2.fromOffset(0,1),Transparency=0.62})
end)
local ap,aq=ac and true or false,false
local ar,as,at,au=0,0
local av=TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
local aw=TweenInfo.new(0.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
local ax=TweenInfo.new(0.3,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
local ay=TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
local az=TweenInfo.new(0)
local aA,aB=0.82,0.25
local aC=_G._nv_switchAccent
local function knobX(aD)return aD and(af-2-ah/2)or(2+ah/2)end
local function render(aD)
local aE=aq and at~=nil and at.moved==true
local aF={
Size=aE and UDim2.fromOffset(aj,ak)or UDim2.fromOffset(ah,ai),
Position=UDim2.new(0,knobX(ap),0.5,0),
BackgroundTransparency=aE and aA or 0,
}
local aG={BackgroundTransparency=ap and aB or 1}
am.BackgroundColor3=aC()
if aD then
tween(an,aD,aF)
tween(am,aD,aG)
tween(ao,aD,{Transparency=aE and 0.25 or 1})
else
an.Size,an.Position,an.BackgroundTransparency=aF.Size,aF.Position,aF.BackgroundTransparency
am.BackgroundTransparency=aG.BackgroundTransparency
ao.Transparency=aE and 0.25 or 1
end
end
local function settle()
aq=false
am.BackgroundColor3=aC()
tween(an,ax,{Position=UDim2.new(0,knobX(ap),0.5,0)})
tween(an,aw,{Size=UDim2.fromOffset(ah,ai),BackgroundTransparency=0})
tween(ao,aw,{Transparency=1})
tween(am,ay,{BackgroundTransparency=ap and aB or 1})
end
local function travel()
ar+=1
as=os.clock()
settle()
end
local function set(aD,aE)
local aF=(aD and true or false)~=ap
ap=aD and true or false
if aF and aq and _G._nv_haptic then _G._nv_haptic"toggle"end
if aE and aF and not at then
travel()
else
render(aE and ae.MOTION or nil)
end
end
local function hookPress(aD)
if au then return end
au=aD
aD.InputBegan:Connect(function(aE)
if aE.UserInputType==Enum.UserInputType.MouseButton1 or aE.UserInputType==Enum.UserInputType.Touch then
aq=true
ar+=1
at={startX=aE.Position.X,from=ap,moved=false,input=aE}
end
end)
end
local aD=m.InputChanged:Connect(function(aD)
local aE=at
if not(aq and aE)then return end
if aD.UserInputType~=Enum.UserInputType.MouseMovement and aD~=aE.input then return end
local aF=al.AbsoluteSize.X/af
if aF<=0 then aF=1 end
local aG=(aD.Position.X-aE.startX)/aF
if not aE.moved then
if math.abs(aG)<6 then return end
aE.moved=true
aE.blocked=au and pcall(function()au.Interactable=false end)or false
tween(an,av,{Size=UDim2.fromOffset(aj,ak),BackgroundTransparency=aA})
tween(ao,av,{Transparency=0.25})
end
local aH,aI=knobX(false),knobX(true)
local aJ=math.clamp(knobX(aE.from)+aG,aH,aI)
local aK=(aJ-aH)/math.max(1,aI-aH)
tween(an,az,{Position=UDim2.new(0,aJ,0.5,0)})
am.BackgroundColor3=aC()
tween(am,az,{BackgroundTransparency=1-(1-aB)*aK})
aE.goal=aK>0.5
end)
local aE=m.InputEnded:Connect(function(aE)
if not aq then return end
if aE.UserInputType~=Enum.UserInputType.MouseButton1 and aE.UserInputType~=Enum.UserInputType.Touch then return end
local aF=at
at=nil
local aG=os.clock()
if aF and aF.moved then
if aF.blocked and au then
task.defer(function()pcall(function()au.Interactable=true end)end)
if aF.goal~=nil and aF.goal~=ap and getconnections then
for aH,aI in{au.MouseButton1Click,au.Activated}do
local aJ=getconnections(aI)
if#aJ>0 then
for aK,aL in aJ do pcall(function()aL:Fire()end)end
break
end
end
end
end
if as<aG then settle()end
return
end
task.delay(0.25,function()
if as<aG and aq then settle()end
end)
end)
al.Destroying:Connect(function()
aD:Disconnect()
aE:Disconnect()
end)
set(ac,false)
al.Parent=ab
if al:IsA"GuiButton"then
hookPress(al)
else
local aF,aG=ab,0
while aF and aG<3 and not aF:IsA"GuiButton"do aF,aG=aF.Parent,aG+1 end
if aF and aF:IsA"GuiButton"then
hookPress(aF)
else
al.ChildAdded:Connect(function(aH)
if aH:IsA"GuiButton"then hookPress(aH)end
end)
end
end
return set,al,an
end
function _G._nv_glass(ab,ac,ad)
ab.BorderSizePixel=0
local ae=ab:FindFirstChildOfClass"UICorner"or e("UICorner",{Parent=ab})
ae.CornerRadius=UDim.new(0,ac)
local af=ab
if ab:IsA"CanvasGroup"then
ab.BackgroundTransparency=1
af=e("Frame",{Parent=ab,Name="Surface",Size=UDim2.fromScale(1,1),BorderSizePixel=0,ZIndex=2})
e("UICorner",{Parent=af,CornerRadius=UDim.new(0,ac)})
end
af.BackgroundColor3=Color3.new(1,1,1)
af.BackgroundTransparency=0
local ag=ab:IsA"CanvasGroup"and af or ab
local ah=e("UIGradient",{Parent=af,Name="Body",Rotation=90,Color=ColorSequence.new(Color3.fromRGB(8,8,9),Color3.fromRGB(26,26,28))})
local ai=e("UIStroke",{Parent=ag,Name="Rim",ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=Color3.new(1,1,1),Thickness=1})
pcall(function()ai.BorderStrokePosition=Enum.BorderStrokePosition.Inner end)
e("UIGradient",{
Parent=ai,
Rotation=90,
Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0.84),NumberSequenceKeypoint.new(0.5,0.92),NumberSequenceKeypoint.new(1,0.78)},
})
_G._nv_glassParts[ah]=ai
if _G._nv_paintGlass then _G._nv_paintGlass(ah,ai)end
if not ad then
pcall(function()
local aj=e("UIShadow",{
Name="DarkGlow",
Color=Color3.new(0,0,0),
BlurRadius=UDim.new(0,26),
Offset=UDim2.fromOffset(0,10),
Transparency=0.45,
ZIndex=-1,
Parent=ab,
})
if ab:IsA"CanvasGroup"then
local function follow()aj.Transparency=_G._nv_glowT(aj,0.45+0.55*ab.GroupTransparency)end
ab:GetPropertyChangedSignal"GroupTransparency":Connect(follow)
follow()
else
aj.Transparency=_G._nv_glowT(aj,0.45)
end
end)
end
return ai
end
_G._nv_glowT=_G._nv_glowT or function(ab,ac)ab:SetAttribute("NvGlowT",ac)return ac end
_G._nv_glass(J,I/2)
do
require"./ui/icons"{
_nvL=b,
_safeLoadstring=f,
}
require"./ui/commandIcons"{}
end


do

require"./ui/menu"{
C=p,
ICONS=D,
_globalBg=Y,
_globalOv=Z,
_isMobile=o,
_nvAny=c,
_nvClear=d,
_nvL=b,
_nv_createTabFrame=_nv_createTabFrame,
_nv_ensureTabBuilt=_nv_ensureTabBuilt,
_tabBuilt=_,
builders=X,
contentArea=V,
contentFrames=W,
createInstance=e,
hideMusicCover=hideMusicCover,
logo=r,
main=O,
players=k,
runService=l,
saveSettings=w,
tween=tween,
tweenService=j,
userInputService=m,
}

end

do
require"./core/fpsCap"{
_isMobile=o,
_nvL=b,
userInputService=m,
}
end

do
local ab="Novoline/interface_hint.txt"
_G._nv_openHint=function()
local ac=false
pcall(function()
if type(readfile)~="function"or type(isfile)~="function"or not isfile(ab)then return end
local ad=readfile(ab)
ac=type(ad)=="string"and ad~=""
end)
if ac then return end
b.notify("Interface","Press "..tostring(b.sidebarKeybind).." to open the interface.",5)
pcall(function()
if type(writefile)~="function"then return end
if type(isfolder)=="function"and type(makefolder)=="function"and not isfolder"Novoline"then
makefolder"Novoline"
end
writefile(ab,"1")
end)
end
end

m.InputBegan:Connect(function(ab,ac)
if ac then return end
if ab.UserInputType~=Enum.UserInputType.Keyboard then return end
local ad,ae=pcall(function()return Enum.KeyCode[b.sidebarKeybind]end)
if ad and ae and ab.KeyCode==ae then
if _G._nvDiscordHoldUi then return end
if os.clock()-(_G._nv_toggleAt or 0)<0.35 then return end
_G._nv_toggleAt=os.clock()
if not b.isOpen then
b.isOpen=true
if _G._nv_setWrapVisible then _G._nv_setWrapVisible(true)end
if _G._nv_playOpenSound then pcall(_G._nv_playOpenSound)end
if o then M.ImageColor3=p.ACCENT end
else
b.isOpen=false
if _G._nv_setWrapVisible then _G._nv_setWrapVisible(false)end
if _G._nv_playOpenSound then pcall(_G._nv_playOpenSound,true)end
if o then M.ImageColor3=Color3.fromRGB(255,255,255)end
_G._nv_openHint()
end
elseif ab.KeyCode==Enum.KeyCode.Escape and b.isOpen then
if _G._nv_collapsePill and _G._nv_collapsePill()then return end
if(P and P.Visible)then
if(P and P.Visible)then b.closeHomeOverlay()end
else
b.isOpen=false
if _G._nv_setWrapVisible then _G._nv_setWrapVisible(false)end
if o then M.ImageColor3=Color3.fromRGB(255,255,255)end
_G._nv_openHint()
end
end
end)

task.spawn(function()
local ab="prismsoftworks"
local ac="Novoline/discord_invited.txt"

if not(isfile and isfile(ac))then
pcall(function()
if not isfolder"Novoline"then makefolder"Novoline"end
writefile(ac,"1")
local ad=game:GetService"HttpService"
local ae=(syn and syn.request)or(http and http.request)or http_request or request
if ae then
ae{
Url="http://127.0.0.1:6463/rpc?v=1",
Method="POST",
Headers={
["Content-Type"]="application/json",Origin=
"https://discord.com"
},
Body=ad:JSONEncode{
cmd="INVITE_BROWSER",
args={code=ab},
nonce=ad:GenerateGUID(false)
}
}
end
end)
end
end)

local function saveBinds()
pcall(function()
local ab=game:GetService"HttpService"
if not isfolder"Novoline"then makefolder"Novoline"end
writefile("Novoline/binds.json",ab:JSONEncode(b._nv_binds))
end)
end

b.chordSame={
LeftShift={"LeftShift","RightShift"},RightShift={"LeftShift","RightShift"},
LeftControl={"LeftControl","RightControl"},RightControl={"LeftControl","RightControl"},
LeftAlt={"LeftAlt","RightAlt"},RightAlt={"LeftAlt","RightAlt"},
LeftMeta={"LeftMeta","RightMeta","LeftSuper","RightSuper"},RightMeta={"LeftMeta","RightMeta","LeftSuper","RightSuper"},
LeftSuper={"LeftMeta","RightMeta","LeftSuper","RightSuper"},RightSuper={"LeftMeta","RightMeta","LeftSuper","RightSuper"},
}
function b.chordFor(ab)
local ac=b._nv_binds
for ad,ae in m:GetKeysPressed()do
local af=ae.KeyCode.Name
if af~=ab then
for ag,ah in b.chordSame[af]or{af}do
local ai=ac[ah.."+"..ab]or ac[ab.."+"..ah]
if ai then return ai end
end
end
end
return nil
end
function b.sameKey(ab,ac)
if ab==ac then return true end
for ad,ae in b.chordSame[ab]or{}do
if ae==ac then return true end
end
return false
end
function b.keyInChord(ab,ac)
local ad,ae=tostring(ab):match"^(.-)%+(.+)$"
return ad~=nil and(b.sameKey(ad,ac)or b.sameKey(ae,ac))
end
function b.chordMatches(ab,ac)
local ad,ae=tostring(ab):match"^(.-)%+(.+)$"
if not ad then return false end
local af
if b.sameKey(ad,ac)then af=ae elseif b.sameKey(ae,ac)then af=ad else return false end
for ag,ah in m:GetKeysPressed()do
if b.sameKey(af,ah.KeyCode.Name)then return true end
end
return false
end
b.keyWords={
LeftMeta="Cmd",RightMeta="Cmd",LeftSuper="Cmd",RightSuper="Cmd",LeftShift="Shift",RightShift="Shift",
LeftControl="Ctrl",RightControl="Ctrl",LeftAlt="Alt",RightAlt="Alt",Return="Enter",
}
_G._nv_keyLabel=function(ab)
local ac={}
for ad in tostring(ab):gmatch"[^+]+"do ac[#ac+1]=b.keyWords[ad]or ad end
return table.concat(ac," ")
end

local function saveAutoExec()
pcall(function()
local ab=game:GetService"HttpService"
if not isfolder"Novoline"then makefolder"Novoline"end
writefile("Novoline/autoexecute.json",ab:JSONEncode(b._nv_autoexec))
end)
end

m.InputBegan:Connect(function(ab,ac)
if ac then return end
if b.keybindListening then return end
if ab.UserInputType~=Enum.UserInputType.Keyboard then return end
if m:GetFocusedTextBox()then return end
if _G._nv_bindsEnabled==false then return end
local ad=ab.KeyCode.Name
local ae=b.chordFor(ad)or b._nv_binds[ad]
if not ae then return end
task.spawn(function()
if type(_G._nvFireBoundCmd)=="function"then
pcall(_G._nvFireBoundCmd,ae)
elseif _G._nv_execCmd then
pcall(_G._nv_execCmd,ae,false)
end
end)
end)

b.activeIndex=0
V.Visible=false

do
require"./features/artwork"{
_genv=h,
createInstance=e,
sg=F,
}

end

if _G._nv_ls_setstage then _G._nv_ls_setstage"Loading resources.."elseif _G._nv_ls_status then _G._nv_ls_status.Text="Loading resources.."end

_G._nvDiscordHoldUi=false
_G._nv_bootHold=true

b.isOpen=false
b._sidebarReady=true
_G._nv_bootPulse=os.clock()
if o then J.Visible=false end
task.wait()

do

require"./core/account"{
C=p,
_nvL=b,
createInstance=e,
tweenService=j,
}
end

local function _nvMakeSliderSwitch(ab,ac,ad,ae)
ae=type(ae)=="table"and ae or{}
local af,ag=_G._nv_switch(ab,ac,{z=ad or 14,anchor=ae.anchor,position=ae.position,name="SwitchTrack"})
local ah=ac and true or false
return function(ai,aj)
ai=ai and true or false
if ah==ai then return end
ah=ai
af(ai,aj)
end,ag
end

local function makeToggle(ab,ac,ad,ae,af,ag)
local ah=e("Frame",{Parent=ab,BackgroundTransparency=1,Position=UDim2.new(0,0,0,ac),Size=UDim2.new(1,0,0,36),ZIndex=13})

e("TextLabel",{
Parent=ah,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,14,0.5,0),
Size=UDim2.new(0.6,-18,1,0),
Font=q,
TextSize=13,
TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Center,
TextColor3=p.TEXT,
Text=ad,
ZIndex=14,
})

local ai=_nvMakeSliderSwitch(ah,ae,14)

local aj=e("TextButton",{Parent=ah,Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",ZIndex=16})

local ak=e("Frame",{
Parent=ah,
BackgroundColor3=p.DIV,
BorderSizePixel=0,
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,14,1,-1),
Size=UDim2.new(1,-28,0,1),
Visible=false,
BackgroundTransparency=0,
ZIndex=14,
})

local al=ae
aj.MouseButton1Click:Connect(function()
al=not al
ai(al,true)
if af then af(al)end
end)

if af then task.spawn(af,ae)end

return ak
end






function _G._nv_pageHeader(ab,ac,ad)
local ae=type(h.NovolineArtwork)=="table"and h.NovolineArtwork[ac]
local af=ae and _G._nv_mountArtwork(ab,ac,UDim2.fromOffset(0,0),UDim2.new(1,0,0,128),12)
or e("Frame",{Parent=ab})
af.Name="Header";af.BackgroundTransparency=1;af.BorderSizePixel=0
af.Size=UDim2.new(1,0,0,66)af.ZIndex=12
e("TextLabel",{
Parent=af,
Name="Title",
BackgroundTransparency=1,
Position=UDim2.fromOffset(14,9),
Size=UDim2.new(1,-28,0,28),
Font=Enum.Font.GothamBold,
TextSize=23,
TextColor3=p.TEXT,
TextXAlignment=Enum.TextXAlignment.Left,
Text=ac,
ZIndex=14,
})
local ag=e("TextLabel",{
Parent=af,
Name="Subtitle",
BackgroundTransparency=1,
Position=UDim2.fromOffset(14,39),
Size=UDim2.new(1,-28,0,18),
Font=Enum.Font.GothamMedium,
TextSize=12,
TextColor3=p.SUB,
TextXAlignment=Enum.TextXAlignment.Left,
Text=ad or"",
ZIndex=14,
})
return af,ag
end
function _G._nv_pressable(ab,ac)
if not ab:IsA"GuiButton"or ab:GetAttribute"NoPress"or ab:GetAttribute"NvPress"or ab:FindFirstChildOfClass"UIScale"then return end
ab:SetAttribute("NvPress",true)
local ad,ae
local af=false
local function hasText()
if ab:IsA"TextButton"and ab.Text~=""then return true end
for ag,ah in ab:GetDescendants()do
if(ah:IsA"TextLabel"or ah:IsA"TextButton"or ah:IsA"TextBox")and ah.Name~="NvGlyph"and ah.Visible and ah.Text~=""then return true end
end
return false
end
ab.MouseButton1Down:Connect(function()
af=true
if hasText()then
if not ae then
local ag=ab:FindFirstChild"Press"or e("Folder",{Parent=ab,Name="Press"})
ae=e("Frame",{
Parent=ag,
Name="PressTint",
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.fromScale(1,1),
Active=false,
ZIndex=ab.ZIndex,
})
ae:SetAttribute("NvNoTone",true)
local ah=ab:FindFirstChildOfClass"UICorner"
if not ah then
for ai,aj in ab:GetChildren()do
if aj:IsA"GuiObject"and aj.Size.X.Scale==1 and aj.Size.Y.Scale==1 then
ah=aj:FindFirstChildOfClass"UICorner"
if ah then break end
end
end
end
e("UICorner",{Parent=ae,CornerRadius=ah and ah.CornerRadius or UDim.new(0,8)})
end
tween(ae,TweenInfo.new(.08,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=.93})
return
end
ad=ad or e("UIScale",{Parent=ab,Name="PressScale"})
tween(ad,TweenInfo.new(.08,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=ac or(ab.AbsoluteSize.X>200 and.985 or.94)})
end)
local function release()
if not af then return end
af=false
if ae then tween(ae,TweenInfo.new(.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=1})end
if ad then tween(ad,TweenInfo.new(.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1})end
end
ab.MouseButton1Up:Connect(release)ab.MouseLeave:Connect(release)
end
_G._nv_revealBase=_G._nv_revealBase or setmetatable({},{__mode="k"})
b._nvRevealProps={TextLabel="TextTransparency",TextButton="TextTransparency",TextBox="TextTransparency",ImageLabel="ImageTransparency",ImageButton="ImageTransparency"}
b._nvSettle=TweenInfo.new(.36,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
function _G._nv_reveal(ab,ac,ad)
if not(ab and ab.Parent)then return end
local ae=_G._nv_revealBase
local af={}
local function capture(ag)
local ah=ae[ag]
if not ah then
ah={}
local ai=_G._nv_fadeRestValue
local function now(aj)return ai and ai(ag,aj)or ag[aj]end
if ag:IsA"GuiObject"then
local aj=now"BackgroundTransparency"
if aj<1 then ah.BackgroundTransparency=aj end
local ak=b._nvRevealProps[ag.ClassName]
if ak then local al=now(ak)if al<1 then ah[ak]=al end end
elseif ag:IsA"UIStroke"or ag.Name=="ButtonGlow"then
local aj=now"Transparency"
if aj<1 then ah.Transparency=aj end
end
if not c(ah)then return end
ae[ag]=ah
end
for ai in ah do ag[ai]=1 end
af[#af+1]={ag,ah}
end
capture(ab)
for ag,ah in ab:GetDescendants()do capture(ah)end
local ag=ab
if ab:GetAttribute"_nvFade"and ab.Parent and ab.Parent:IsA"CanvasGroup"then ag=ab.Parent end
local ah=ad and ad~=0 and ag:IsA"GuiObject"and(ag:GetAttribute"_nvRevealHome"or ag.Position)
if ah then ag:SetAttribute("_nvRevealHome",ah)ag.Position=ah+UDim2.fromOffset(0,ad)end
task.delay(ac or 0,function()
_G._nv_revealing=true
for ai,aj in af do if aj[1].Parent then pcall(tween,aj[1],b._nvSettle,aj[2])end end
_G._nv_revealing=false
if ah and ag.Parent then tween(ag,b._nvSettle,{Position=ah})end
task.delay(.4,function()
for ai,aj in af do if ae[aj[1] ]==aj[2]then ae[aj[1] ]=nil end end
if ah and ag.Parent and ag:GetAttribute"_nvRevealHome"==ah then ag:SetAttribute("_nvRevealHome",nil)end
if _G._nv_applyUiOpacitySoon then _G._nv_applyUiOpacitySoon()end
end)
end)
end
b._nvChrome={Wallpaper=true,UtilitySurface=true,WpOverlay=true,PanelOverlay=true,BlueCornerGlow=true,ResizeHandle=true,ResizeGrip=true,SurfaceShine=true,Header=false}
b._NV_FADE_PX=36
function _G._nv_scrollFade(ab)
if not(ab and ab:IsA"ScrollingFrame"and ab.Parent)or ab:GetAttribute"_nvFade"then return end
local ac=ab.ScrollingDirection==Enum.ScrollingDirection.X
local ad=ac and ab.AbsoluteSize.X or ab.AbsoluteSize.Y
if ad>0 and ad<60 then return end
ab:SetAttribute("_nvFade",true)
local ae=e("CanvasGroup",{
Name=ab.Name.."Fade",
BackgroundTransparency=1,
BorderSizePixel=0,
AnchorPoint=ab.AnchorPoint,
Position=ab.Position,
Size=ab.Size,
ZIndex=ab.ZIndex,
LayoutOrder=ab.LayoutOrder,
Visible=ab.Visible,
Parent=ab.Parent,
})
ab.AnchorPoint=Vector2.zero;ab.Position=UDim2.new()ab.Size=UDim2.fromScale(1,1)
ab.Parent=ae
local af=e("UIGradient",{Parent=ae,Rotation=ac and 0 or 90})
local function forward(ag,ah)
ab:GetPropertyChangedSignal(ag):Connect(function()
if ab[ag]~=ah then ae[ag]=ab[ag];ab[ag]=ah end
end)
end
forward("Position",UDim2.new())forward("Size",UDim2.fromScale(1,1))forward("AnchorPoint",Vector2.zero)
ab:GetPropertyChangedSignal"Visible":Connect(function()ae.Visible=ab.Visible end)
ab:GetPropertyChangedSignal"ZIndex":Connect(function()ae.ZIndex=ab.ZIndex end)
ab.AncestryChanged:Connect(function()
if ab.Parent==nil then ae:Destroy()
elseif ab.Parent~=ae then ae.Parent=nil end
end)
local function update()
local ag=ac and ab.AbsoluteWindowSize.X or ab.AbsoluteWindowSize.Y
local ah=ac and ab.AbsoluteCanvasSize.X or ab.AbsoluteCanvasSize.Y
local ai=ac and ab.CanvasPosition.X or ab.CanvasPosition.Y
if ag<=0 then return end
local aj=math.max(ai,0)
local ak=math.max(ah-ag-ai,0)
local al=math.min(aj,b._NV_FADE_PX)/ag
local am=math.min(ak,b._NV_FADE_PX)/ag
local an={NumberSequenceKeypoint.new(0,aj>.5 and 1 or 0)}
if al>.002 then an[#an+1]=NumberSequenceKeypoint.new(math.min(al,.45),0)end
if am>.002 then an[#an+1]=NumberSequenceKeypoint.new(math.max(1-am,.55),0)end
an[#an+1]=NumberSequenceKeypoint.new(1,ak>.5 and 1 or 0)
af.Transparency=NumberSequence.new(an)
end
for ag,ah in{"CanvasPosition","AbsoluteWindowSize","AbsoluteCanvasSize"}do
ab:GetPropertyChangedSignal(ah):Connect(update)
end
update()
end
function _G._nv_scrollView(ab)
local ac=ab:FindFirstChild"_nvOrigin"
if not ac then
ac=e("Frame",{Name="_nvOrigin",BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(),Position=UDim2.new(),Parent=ab})
end
local ad=1
local ae=ab
while ae and not ae:IsA"LayerCollector"do
local af=ae:FindFirstChildOfClass"UIScale"
if af and af.Scale>0 then ad*=af.Scale end
ae=ae.Parent
end
local af=math.max(ab.AbsolutePosition.Y-ac.AbsolutePosition.Y,0)/ad
return af,ab.AbsoluteWindowSize.Y/ad,ad,ac
end
function _G._nv_onScrollMoved(ab,ac)local
ad, ae, af, ag=_G._nv_scrollView(ab)
ag:GetPropertyChangedSignal"AbsolutePosition":Connect(ac)
ab:GetPropertyChangedSignal"CanvasPosition":Connect(ac)
ab:GetPropertyChangedSignal"AbsoluteWindowSize":Connect(ac)
end
function _G._nv_scrollFadeAll(ab)
if not ab or ab:GetAttribute"_nvFadeWatch"then return end
ab:SetAttribute("_nvFadeWatch",true)
for ac,af in ab:GetDescendants()do
if af:IsA"ScrollingFrame"then pcall(_G._nv_scrollFade,af)end
end
ab.DescendantAdded:Connect(function(ac)
if ac:IsA"ScrollingFrame"then task.defer(function()pcall(_G._nv_scrollFade,ac)end)end
end)
end
function _G._nv_cascade(ab,ac)
ac=ac or{}
local af=ac.limit or 260
local function under(ag)
local ah=0
local ai,aj={ag},1
while aj>0 do
local ak=ai[aj];aj-=1
for al,am in ak:GetChildren()do
ah+=1
if ah>=af then return false end
aj+=1;ai[aj]=am
end
end
return true
end
local ag={}
for ah,ai in ab:GetChildren()do
if ai:IsA"GuiObject"and ai.Visible and not b._nvChrome[ai.Name]and under(ai)then
ag[#ag+1]=ai
end
end
table.sort(ag,function(ah,ai)
local aj,ak=ah.AbsolutePosition.Y,ai.AbsolutePosition.Y
if math.abs(aj-ak)>4 then return aj<ak end
return ah.AbsolutePosition.X<ai.AbsolutePosition.X
end)
for ah,ai in ag do
_G._nv_reveal(ai,(ac.delay or 0)+math.min((ah-1)*(ac.step or.035),.3),ac.rise)
end
end
function _G._nv_pageSurface(ab,ac)
ab.BorderSizePixel=0;ab.BackgroundColor3=Color3.new(1,1,1)ab.BackgroundTransparency=.965
local af=ab:FindFirstChildOfClass"UICorner"or e("UICorner",{Parent=ab})
af.CornerRadius=UDim.new(0,12)
local ag=ab:FindFirstChildOfClass"UIGradient"if ag then ag:Destroy()end
local ah=ab:FindFirstChildOfClass"UIStroke"or e("UIStroke",{Parent=ab})
ah.Enabled=true;ah.Color=Color3.new(1,1,1)ah.Thickness=1;ah.Transparency=.94;ah.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if ac then
ab.AutoButtonColor=false
_G._nv_pressable(ab)
ab.MouseEnter:Connect(function()
tween(ab,TweenInfo.new(.14),{BackgroundTransparency=.92})
tween(ah,TweenInfo.new(.14),{Transparency=.86})
end)
ab.MouseLeave:Connect(function()
tween(ab,TweenInfo.new(.18),{BackgroundTransparency=.965})
tween(ah,TweenInfo.new(.18),{Transparency=.94})
end)
end
return ah
end
function _G._nv_pageSearch(ab,ac)
ab.ClipsDescendants=false
local af=_G._nv_pageSurface(ab,false)
ab.BackgroundTransparency=.955
ac.AnchorPoint=Vector2.new(ac.AnchorPoint.X,.5)
ac.Position=UDim2.new(ac.Position.X.Scale,ac.Position.X.Offset,.5,0)
ac.Size=UDim2.new(ac.Size.X.Scale,ac.Size.X.Offset,0,22)
ac.TextYAlignment=Enum.TextYAlignment.Center
ac.BorderSizePixel=0;ac.MultiLine=false;ac.TextWrapped=false;ac.TextScaled=false
ac.TextTruncate=Enum.TextTruncate.None;ac.ClipsDescendants=true
ac.Focused:Connect(function()tween(af,TweenInfo.new(.14),{Transparency=.7})end)
ac.FocusLost:Connect(function()tween(af,TweenInfo.new(.18),{Transparency=.94})end)
end

function _G._nv_mountMusicImmersion(ab,ac,af,ag,ah)
local ai=ab.Parent and ab.Parent.Parent
local aj=ai and ai:FindFirstChild"MusicHeaderArtwork"
local ak=aj and aj:FindFirstChild"Artwork"
local al=ak and ak:FindFirstChild"ArtworkEdgeFade"
if not(ak and al)then return end
local am=aj.Size
local an=ak.ImageTransparency
local ao=al.Transparency
local ap
local aq=false
local ar=e("TextButton",{Parent=ac,Name="ToggleImmersive",Text="",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=16,AutoButtonColor=false})
local as=ac:FindFirstChildOfClass"UIStroke"
local function available()
local at=af.Image
return type(at)=="string"and at~=""and not ah(at)
end
local function setActive(at)
at=at==true and available()
if at==aq then return end
aq=at
ar:SetAttribute("Immersive",aq)
if aq then
ap=ak.Image
aj.Size=UDim2.fromScale(1,1)
ak.Image=af.Image
ak.ImageTransparency=.65
al.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,.08),NumberSequenceKeypoint.new(.5,.18),
NumberSequenceKeypoint.new(.8,.5),NumberSequenceKeypoint.new(1,.78),
}
else
aj.Size=am
ak.Image=ap or ak.Image
ak.ImageTransparency=an
al.Transparency=ao
end
if as then tween(as,TweenInfo.new(.18),{Transparency=aq and.5 or.88})end
ag(aq)
end
ar.Activated:Connect(function()
if not aq and not available()then
b.notify("Music","Play a track with cover art to use an immersive background.",3)
return
end
setActive(not aq)
end)
ar.MouseEnter:Connect(function()
if as and available()then tween(as,TweenInfo.new(.14),{Transparency=.35})end
end)
ar.MouseLeave:Connect(function()
if as then tween(as,TweenInfo.new(.18),{Transparency=aq and.5 or.88})end
end)
local at=af:GetPropertyChangedSignal"Image":Connect(function()
ar:SetAttribute("ImmersiveAvailable",available())
if aq then
if available()then ak.Image=af.Image else setActive(false)end
end
end)
ar:SetAttribute("Immersive",false)
ar:SetAttribute("ImmersiveAvailable",available())
ab.Destroying:Connect(function()at:Disconnect()end)
end

function _G._nv_makeRfEdgeFade(ab,ac)
if not ab then return end
ac=ac or{}
local af=e("Frame",{
Name=ac.name or"EdgeFade",
BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=(ac.shown==false)and 1 or 0,
BorderSizePixel=0,
Active=false,
})
pcall(function()af.Interactable=false end)
af.ZIndex=ac.zIndex or 45
af.AnchorPoint=ac.anchor or Vector2.new(1,1)
af.Position=ac.position or UDim2.fromScale(1,1)
af.Size=ac.size or UDim2.new(1,0,0,36)
af.Parent=ab
if ac.radius and ac.radius>0 then
e("UICorner",{Parent=af,CornerRadius=UDim.new(0,ac.radius)})
end
e("UIGradient",{
Name="FadeGradient",
Rotation=ac.rotation or 270,
Offset=Vector2.new(0,0),
Color=ColorSequence.new(p.PANEL),
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.28),
NumberSequenceKeypoint.new(0.42,0.62),
NumberSequenceKeypoint.new(0.78,0.9),
NumberSequenceKeypoint.new(1,1),
},
Parent=af,
})
pcall(function()
local ag=_G._nvEdgeFades
if type(ag)~="table"then
ag={}
_G._nvEdgeFades=ag
end
ag[#ag+1]=af
end)
return af
end

function _G._nv_bindScrollEdgeFades(ab,ac)
if not(ab and ab:IsA"ScrollingFrame")then return end
if _G._nv_scrollFade then
pcall(_G._nv_scrollFade,ab)
return
end
if ab:GetAttribute"nvEdgeFade"then return end
ab:SetAttribute("nvEdgeFade",true)
ac=ac or{}
local af=ac.host or ab.Parent
if not af then return end
local ag=tonumber(ac.top)or 0
local ah=tonumber(ac.height)or 36
local ai=ac.zIndex or 40
local aj=ac.radius
if aj==nil then aj=14 end
local ak=TweenInfo.new(0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)

local al=_G._nv_makeRfEdgeFade(af,{
name="ScrollTopFade",
anchor=Vector2.new(0,0),
position=UDim2.new(0,0,0,ag),
size=UDim2.new(1,0,0,ah),
rotation=90,
radius=0,
zIndex=ai,
shown=false,
})
local am
if ac.bottom~=false then
am=_G._nv_makeRfEdgeFade(af,{
name="ScrollBottomFade",
anchor=Vector2.new(1,1),
position=UDim2.fromScale(1,1),
size=UDim2.new(1,0,0,ah),
rotation=270,
radius=aj,
zIndex=ai,
shown=false,
})
end

local function setFade(an,ao)
if not(an and an.Parent)then return end
tween(an,ak,{BackgroundTransparency=ao and 0 or 1})
end

local function sync()
pcall(function()
local an=ab.AbsoluteWindowSize.Y
local ao=ab.AbsoluteCanvasSize.Y
local ap=ab.CanvasPosition.Y
setFade(al,ap>3)
if am then setFade(am,(ao-an-ap)>3)end
end)
end

ab:GetPropertyChangedSignal"CanvasPosition":Connect(sync)
ab:GetPropertyChangedSignal"AbsoluteCanvasSize":Connect(sync)
ab:GetPropertyChangedSignal"AbsoluteWindowSize":Connect(sync)
task.defer(sync)
return al,am
end


local function makeCard(ab,ac,af)
local ag=e("Frame",{
Parent=ab,
BackgroundColor3=p.CARD,
BackgroundTransparency=0.35,
BorderSizePixel=0,
ClipsDescendants=true,
Position=UDim2.new(0,10,0,ac),
Size=UDim2.new(1,-20,0,af),
ZIndex=12,
})
e("UICorner",{Parent=ag,CornerRadius=UDim.new(0,8)})
local ah=e("UIStroke",{Parent=ag,Color=p.STROKE,Thickness=1,Transparency=0.55,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
pcall(function()ah.LineJoinMode=Enum.LineJoinMode.Round end)
return ag
end

local function makeRow(ab,ac,af,ag,ah)
local ai=e("Frame",{Parent=ab,BackgroundTransparency=1,Position=UDim2.new(0,0,0,ac),Size=UDim2.new(1,0,0,36),ZIndex=13})

e("TextLabel",{
Parent=ai,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,14,0.5,0),
Size=UDim2.new(0.58,-18,1,0),
Font=q,
TextSize=13,
TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Center,
TextTruncate=Enum.TextTruncate.AtEnd,
TextColor3=p.TEXT,
Text=af,
ZIndex=14,
})

local aj=e("TextLabel",{
Parent=ai,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-14,0.5,0),
Size=UDim2.new(0.42,-18,1,0),
Font=q,
TextSize=12,
TextXAlignment=Enum.TextXAlignment.Right,
TextYAlignment=Enum.TextYAlignment.Center,
TextTruncate=Enum.TextTruncate.AtEnd,
TextColor3=p.DIM,
Text=tostring(ag),
ZIndex=14,
})

if ah then
e("Frame",{
Parent=ai,
BackgroundColor3=p.DIV,
BorderSizePixel=0,
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=0,
Position=UDim2.new(0,14,1,0),
Size=UDim2.new(1,-28,0,1),
ZIndex=14,
Visible=false,
})
end

return aj
end

local function makeKeybind(ab,ac,af,ag,ah,ai,aj)
return require"./ui/keybindRow"({
C=p,
_nvL=b,
createInstance=e,
font=q,
saveSettings=w,
sfx=x,
tween=tween,
userInputService=m,
},ab,ac,af,ag,ah,ai,aj)
end

function b.makeScroll(ab,ac,af)
local ag=e("ScrollingFrame",{
Name="Scroll",
Position=UDim2.new(0,0,0,ac),
Size=UDim2.new(1,0,1,-ac),
BackgroundTransparency=1,
ScrollBarThickness=0,
ScrollBarImageColor3=p.ACCENT,
ScrollBarImageTransparency=0.6,
BorderSizePixel=0,
CanvasSize=UDim2.new(0,0,0,0),
})
pcall(function()ag.AutomaticCanvasSize=Enum.AutomaticSize.Y end)
ag.ZIndex=11
ag.Parent=ab
return ag
end

b.sliderRegistry={}




local ab=F

_G._floatingPanelScales={}


local ac=setmetatable({},{__mode="k"})

_G._nv_placeFloatingPanel=function(af)
return require"./ui/panelPlacement"({
_fixedPanels=aa,
_nvL=b,
screen=ab,
},af)
end



function _G._nv_utilitySurface(af)
af.BackgroundTransparency=1
local ag=af:FindFirstChildOfClass'UICorner'or e('UICorner',{Parent=af})
ag.CornerRadius=UDim.new(0,20)
local ah=af:FindFirstChild'UtilitySurface'or e('Frame',{Parent=af})
ah.Name='UtilitySurface';ah.Size=UDim2.fromScale(1,1)
ah.BackgroundColor3=Color3.new(1,1,1)ah.BackgroundTransparency=.06
ah.BorderSizePixel=0;ah.Active=false;ah.ZIndex=af.ZIndex
local ai=ah:FindFirstChildOfClass'UICorner'or e('UICorner',{Parent=ah})
ai.CornerRadius=UDim.new(0,20)
local aj=ah:FindFirstChildOfClass'UIGradient'or e('UIGradient',{Parent=ah})
ah.BackgroundTransparency=0
aj.Rotation=90;aj.Color=ColorSequence.new(Color3.fromRGB(8,8,9),Color3.fromRGB(26,26,28))
ag.CornerRadius=UDim.new(0,28)ai.CornerRadius=UDim.new(0,28)
local ak=af:FindFirstChildOfClass'UIStroke'or ah:FindFirstChildOfClass'UIStroke'or e('UIStroke',{Parent=ah})
ak.Parent=ah
ak.ApplyStrokeMode=Enum.ApplyStrokeMode.Border;ak.Color=Color3.new(1,1,1)ak.Thickness=1;ak.Transparency=0
pcall(function()ak.BorderStrokePosition=Enum.BorderStrokePosition.Inner end)
local al=ak:FindFirstChildOfClass'UIGradient'or e('UIGradient',{Parent=ak})
al.Rotation=90;al.Color=ColorSequence.new(Color3.new(1,1,1))
al.Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,.84),NumberSequenceKeypoint.new(.5,.92),NumberSequenceKeypoint.new(1,.78)}
if _G._nv_glassParts then _G._nv_glassParts[aj]=ak if _G._nv_paintGlass then _G._nv_paintGlass(aj,ak)end end
if not af:FindFirstChild'DarkGlow'then
pcall(function()
local am=e('UIShadow',{
Name='DarkGlow',
Color=Color3.new(0,0,0),
BlurRadius=UDim.new(0,30),
Offset=UDim2.fromOffset(0,12),
Transparency=.45,
ZIndex=-1,
Parent=af,
})
am.Transparency=_G._nv_glowT(am,.45)
end)
end
end

do
require"./ui/opacity"{
_globalBg=Y,
_globalOv=Z,
_nvL=b,
createInstance=e,
saveSettings=w,
}
end

function _G._nv_utilitySlider(af,ag,ah,ai,aj,ak,al)
return require"./ui/slider"({
createInstance=e,
},af,ag,ah,ai,aj,ak,al)
end

do
require"./features/spotify"{
_nvL=b,
}
end

do
require"./features/lyrics"{}
end

do
require"./ui/lyricFlow"{
createInstance=e,
}
end

do
require"./features/appleMusic"{
_nvL=b,
}
end

do
require"./core/configs"{
_nvL=b,
}
end

function _G._nv_mountInlineMusic(af,ag,ah,ai,aj,ak)
return require"./ui/inlineMusic"({
C=p,
createInstance=e,
tween=tween,
},af,ag,ah,ai,aj,ak)
end

function _G._nv_reanimationLayout(af,ag)
return require"./panels/reanimLayout"({
C=p,
_nvL=b,
createInstance=e,
tween=tween,
userInputService=m,
},af,ag)
end

_G._nv_panelZooms=function(af)
for ag,ah in af:GetDescendants()do
if ah:IsA"ScrollingFrame"then
local ai,aj=ah,true
while ai and ai~=af do
if not ai:IsA"GuiObject"or ai.Size.Y.Scale<=0 then aj=false break end
ai=ai.Parent
end
if aj and ai==af then return false end
end
end
return true
end

_G._nv_panelLimits=function(af,ag)
local ah=tonumber(af:GetAttribute"_nvDesignW")or af.Size.X.Offset
local ai=tonumber(af:GetAttribute"_nvDesignH")or af.Size.Y.Offset
local aj,ak=false
for al,am in af:GetDescendants()do
if am:IsA"ScrollingFrame"then
local an,ao,ap=am,true,true
while an and an~=af do
if not an:IsA"GuiObject"or an.Size.Y.Scale<=0 then ao=false break end
if an.Size.X.Scale<=0 then ap=false end
an=an.Parent
end
if ao and an==af then
ak=ak or am
if ap then
local aq,ar=0,0
for as,at in am:GetChildren()do
if at:IsA"GuiObject"then
ar+=1
if at.Size.X.Scale>0 then aq+=1 end
end
end
if ar>0 and aq*2>=ar then aj=true end
end
end
end
end
local al=aj and math.floor(ah*1.5)or ah
local am=math.floor(ai*2.5)
if ak and not ag then
local an=af.AbsoluteSize.Y/math.max(1,af.Size.Y.Offset)
if an<=0 then an=1 end
local ao=math.max(0,ak.AbsoluteCanvasSize.Y-ak.AbsoluteSize.Y)/an
am=math.min(am,math.max(ai,af.Size.Y.Offset+ao))
end
return ah,ai,math.max(ah,al),math.max(ai,am)
end

_G._nv_playPlacedOpen=function(af,ag,ah)
local ai=tonumber(ah.scale)or 1
if ai<=0 then ai=1 end
local aj=math.max(1,tonumber(ah.offsetW)or af.Size.X.Offset)
local ak=math.max(1,tonumber(ah.offsetH)or af.Size.Y.Offset)
af.Size=UDim2.fromOffset(aj,ak)
af:SetAttribute("_nvStretched",true)
af:SetAttribute("_nvPlaceScale",ai)
af:SetAttribute("_nvPlaceHold",true)
local al=af.AnchorPoint
local am=ah.x+al.X*ah.w
local an=ah.y+al.Y*ah.h
local ao=ah.x+ah.w*0.5
local ap=ah.y+ah.h*0.5
af.AnchorPoint=Vector2.new(0.5,0.5)
af.Position=UDim2.fromOffset(ao,ap)
ag.Scale=ai*0.8
local aq={}
for ar,as in af:GetDescendants()do
if(as:IsA"TextLabel"or as:IsA"TextBox"or(as:IsA"TextButton"and as.Text~=""))and not as.TextScaled then
local at=as:FindFirstChild"PlaceLock"
if not(at and at:IsA"UIScale")then
at=e("UIScale",{Name="PlaceLock",Parent=as,Scale=1})
end
aq[#aq+1]=at
end
end
local ar
local function applyLocks()
local as=ag.Scale
if as<0.05 then as=0.05 end
local at=ai/as
for au=1,#aq do
local av=aq[au]
if av.Parent and math.abs(av.Scale-at)>0.0008 then av.Scale=at end
end
end
local function clearLocks()
if ar then ar:Disconnect()ar=nil end
for as=1,#aq do
local at=aq[as]
if at.Parent then at:Destroy()end
end
end
applyLocks()
ar=ag:GetPropertyChangedSignal"Scale":Connect(applyLocks)
af:SetAttribute("NvFade",true)
if _G._nv_frameFade then _G._nv_frameFade(af,1)end
local as=TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
tween(af,as,{GroupTransparency=0})
tween(ag,as,{Scale=ai})
local at=af:GetAttribute"_nvCloseTok"
task.delay(0.52,function()
if ag.Parent and not af:GetAttribute"_nvClosing"then ag.Scale=ai end
applyLocks()
clearLocks()
af:SetAttribute("_nvPlaceHold",nil)
if not af.Parent or af:GetAttribute"_nvClosing"then return end
if af:GetAttribute"_nvCloseTok"~=at then return end
local au=af.AnchorPoint.X~=0.5 or af.AnchorPoint.Y~=0.5
or math.abs(af.Position.X.Offset-ao)>1 or math.abs(af.Position.Y.Offset-ap)>1
if au then return end
af.AnchorPoint=al
af.Position=UDim2.fromOffset(am,an)
end)
end

_G._nv_askPlaceWindow=function(af,ag)
return require"./ui/placeWindowPrompt"({
_nvL=b,
runService=l,
screen=ab,
tween=tween,
tweenService=j,
userInputService=m,
},af,ag)
end

;(function()
return require"./ui/windows"{
tween=tween,
}
end)()

;(function()
return require"./ui/tabDock"{
_nvL=b,
createInstance=e,
tween=tween,
userInputService=m,
}
end)()

local function makeFloatingPanel(af,ag,ah,ai)
return require"./ui/floatingPanel"({
C=p,
_fixedPanels=aa,
_nvFloatCloseRest=ac,
_nvL=b,
createInstance=e,
runService=l,
screen=ab,
tween=tween,
userInputService=m,
},af,ag,ah,ai)
end

local function makePanelTitleBar(af,ag,ah)
return require"./ui/panelTitleBar"({
C=p,
_nvFloatCloseRest=ac,
_nvL=b,
createInstance=e,
tween=tween,
},af,ag,ah)
end

X[1]=function(af)
return require"./tabs/home"({
C=p,
_genv=h,
_nvL=b,
createInstance=e,
players=k,
sg=F,
tween=tween,
},af)
end

if b.wrap and(b.isOpen or b.wrap.Visible)and b.wrap:GetAttribute"Expanded"then
b.setActiveTab(1,false)
end

local function getRootPart(af)
if af and af:FindFirstChildOfClass"Humanoid"then
return af:FindFirstChildOfClass"Humanoid".RootPart
end
return end

_G._nvMove=_G._nvMove or{
noclipOn=false,
noclipConn=nil,
noclipCache={},
infJumpConn=nil,
infJumpStateConn=nil,
infJumpCharConn=nil,
infJumpLandOnly=false,
infJumpLastLand=0,
FLYING=false,
QEfly=true,
iyflyspeed=1,
vehicleflyspeed=1,
flyKeyDown=nil,
flyKeyUp=nil,
_flyControl=nil,
_flyMouseHeld=false,
flyMouseDown=nil,
flyMouseUp=nil,
}
local af=_G._nvMove

do
af.noclipHold=af.noclipHold or{}
af.noclipWas=af.noclipWas or setmetatable({},{__mode="k"})
local function inChar(ag)
local ah=k.LocalPlayer.Character
return ah~=nil and ag.Parent~=nil and ag:IsDescendantOf(ah)
end
local function giveBack(ag)
if not af.noclipWas[ag]then return end
af.noclipWas[ag]=nil
pcall(function()ag.CanCollide=true end)
end
function af.noclipStep()
if not af.noclipOn then return end
for ag,ah in af.noclipCache do
if ah.CanCollide and inChar(ah)then
af.noclipWas[ah]=true
ah.CanCollide=false
end
end
end
function af.noclipRestore()
for ag in af.noclipWas do
if inChar(ag)then pcall(function()ag.CanCollide=true end)end
end
table.clear(af.noclipWas)
end
function af.setNoclip(ag,ah)
af.noclipHold[ag]=ah and true or nil
af.noclipOn=next(af.noclipHold)~=nil
if af.noclipOn then
if not af.noclipConn then af.noclipConn=l.Stepped:Connect(af.noclipStep)end
return
end
if af.noclipConn then af.noclipConn:Disconnect();af.noclipConn=nil end
af.noclipRestore()
end
if af.noclipConn then
af.noclipConn:Disconnect()
af.noclipConn=nil
if af.noclipOn then
if next(af.noclipHold)==nil then af.noclipHold.user=true end
af.noclipConn=l.Stepped:Connect(af.noclipStep)
end
end
local ag={}
local function rebuildNoclipCache(ah)
for ai,aj in ag do aj:Disconnect()end
table.clear(ag)
af.noclipCache={}
table.clear(af.noclipWas)
if not ah then return end
for ai,aj in ah:GetDescendants()do
if aj:IsA"BasePart"then af.noclipCache[#af.noclipCache+1]=aj end
end
ag[1]=ah.DescendantAdded:Connect(function(ai)
if ai:IsA"BasePart"then af.noclipCache[#af.noclipCache+1]=ai end
end)
ag[2]=ah.DescendantRemoving:Connect(function(ai)
if not ai:IsA"BasePart"then return end
giveBack(ai)
local aj=table.find(af.noclipCache,ai)
if aj then table.remove(af.noclipCache,aj)end
end)
end
k.LocalPlayer.CharacterAdded:Connect(rebuildNoclipCache)
if k.LocalPlayer.Character then rebuildNoclipCache(k.LocalPlayer.Character)end
end

b.lp.CharacterAdded:Connect(function()
task.defer(function()
if not F.Parent then
_G._nv_stealthParent(F)
end
if b.panelOpen then
task.wait(0.5)
pcall(b.shiftBackpack,true)
end
end)
end)

;(function()
return require"./features/fly"{
_isMobile=o,
_mv=af,
_nvL=b,
createInstance=e,
getRootPart=getRootPart,
runService=l,
userInputService=m,
}
end)()

do
require"./features/superfly"{
_nvL=b,
createInstance=e,
getRootPart=getRootPart,
runService=l,
}
end

do
require"./features/hatFly"{
_nvL=b,
createInstance=e,
getRootPart=getRootPart,
runService=l,
userInputService=m,
}
end

b.invisRunning=false
b.TurnVisible=function()end

b.fakelagActive=false

b.swimming=false
b.swimConn=nil
b.swimGrav=nil

local ag={}

do
require"./features/freecam"{
_nvL=b,
runService=l,
userInputService=m,
}

end

local ah={target=nil,charConn=nil,camConn=nil}
_G._nv_spec=ah
ah.lock=function()
local ai=ah.target
if not(ai and ai.Character)then return end
workspace.CurrentCamera.CameraSubject=ai.Character:FindFirstChildOfClass"Humanoid"or ai.Character
end
ah.stop=function()
if ah.charConn then ah.charConn:Disconnect()ah.charConn=nil end
if ah.camConn then ah.camConn:Disconnect()ah.camConn=nil end
ah.target=nil
pcall(function()
workspace.CurrentCamera.CameraSubject=b.lp.Character and b.lp.Character:FindFirstChildOfClass"Humanoid"or b.lp.Character
end)
end
ah.retarget=function(ai)
pcall(ah.stop)
ah.target=ai
pcall(ah.lock)
ah.charConn=ai.CharacterAdded:Connect(function()task.wait();pcall(ah.lock)end)
ah.camConn=workspace.CurrentCamera:GetPropertyChangedSignal"CameraSubject":Connect(function()
if ah.target then pcall(ah.lock)end
end)
local aj=_G._nv_profileRuntime
if aj and aj.activeArgs and aj.activeArgs.spectate~=nil then aj:set("spectate",ai.Name)end
end

local ai={
flingActive=false,flingDiedConn=nil,
afConn=nil,
ftpOn=false,ftpConn=nil,
carpetLoop=nil,carpetDied=nil,carpetTrack=nil,carpetAnim=nil,
stalkConn=nil,stalkTarget=nil,
stareConn=nil,stareNearConn=nil,
headstandConn=nil,headstandDied=nil,headstandJumpConn=nil,headstandParts={},
antiAfkConn=nil,antiAfkStored={},
annoyActive=false,
loopWsConn=nil,loopWsCharConn=nil,loopWsVal=nil,
loopJpConn=nil,loopJpCharConn=nil,loopJpVal=nil,
shaderBaseline={},shaderEnabled=false,
}
local aj={}
b.sitWalkOriginals=nil
b.spasmTrack=nil
b.spasmAnim=nil
b.walktoActive=false
local ak=game:GetService"TeleportService"
_G._nv_serverCtx=_G._nv_serverCtx or{}
_G._nv_serverCtx.pid=game.PlaceId
_G._nv_serverCtx.jid=game.JobId

local function stopOrbit()
if aj[1]then aj[1]:Disconnect()aj[1]=nil end
if aj[2]then aj[2]:Disconnect()aj[2]=nil end
if aj[3]then aj[3]:Disconnect()aj[3]=nil end
if aj[4]then aj[4]:Disconnect()aj[4]=nil end
b.orbitTarget=nil
end

ai.fbActive=false
ai.fbTarget=nil
ai.fbHead=nil
ai.fbHeartConn=nil
ai.FB_FOLLOW=-0.7
ai.FB_HEIGHT=0.8
ai.FB_SPEED=0.1
ai.FB_DIST=1.9

ai.fbDisableAnims=function(al)
if not al then return end
pcall(function()
local am=al:FindFirstChild"Animate";if am then am.Disabled=true end
end)
pcall(function()
local am=al:FindFirstChildOfClass"Humanoid"
if am then
for an,ao in am:GetPlayingAnimationTracks()do ao:Stop();ao:Destroy()end
am.PlatformStand=true;am.AutoRotate=false
am:ChangeState(Enum.HumanoidStateType.Physics)
end
end)
workspace.Gravity=0
end
ai.fbEnableAnims=function(al)
if not al then return end
pcall(function()
local am=al:FindFirstChild"Animate";if am then am.Disabled=false end
end)
pcall(function()
local am=al:FindFirstChildOfClass"Humanoid"
if am then
am.PlatformStand=false;am.AutoRotate=true
am:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end)
workspace.Gravity=192.2
end
ai.fbFindNearest=function()
local al,am=math.huge
for an,ao in k:GetPlayers()do
if ao~=b.lp and ao.Character and ao.Character:FindFirstChild"Head"then
local ap=getRootPart(b.lp.Character)
if ap then
local aq=(ap.Position-ao.Character.Head.Position).Magnitude
if aq<al then al=aq am=ao end
end
end
end
if am then ai.fbTarget=am return am.Character.Head end
return nil
end
ai.fbEase=function(al)return-(math.cos(math.pi*al)-1)/2 end
ai.fbStopAnims=function()
if not b.lp.Character then return end
local al=b.lp.Character:FindFirstChildOfClass"Humanoid"
if al then
for am,an in al:GetPlayingAnimationTracks()do an:Stop()end
al.PlatformStand=true al:ChangeState(Enum.HumanoidStateType.Physics)
end
end
ai.fbLoop=function(al)
while ai.fbActive do
if not al or not al:IsDescendantOf(workspace)then
if ai.fbTarget and ai.fbTarget.Character then
al=ai.fbTarget.Character:WaitForChild"Head"
else
al=ai.fbFindNearest()
if not al then task.wait(1)end
end
end
ai.fbDisableAnims(b.lp.Character)
local am=getRootPart(b.lp.Character)
if not am then task.wait(0.1)continue end
if(al.Position-am.Position).Magnitude>10 then
am.CFrame=al.CFrame*CFrame.new(0,ai.FB_HEIGHT,ai.FB_FOLLOW+1)*CFrame.Angles(0,math.rad(180),0)
l.RenderStepped:Wait()
end
local an=math.max(ai.FB_SPEED,0.01)
local ao=ai.FB_DIST
local ap=ai.FB_HEIGHT
local aq=tick()
while(tick()-aq)<an and ai.fbActive do
local ar=al.CFrame*CFrame.new(0,ap,ai.FB_FOLLOW)*CFrame.Angles(0,math.rad(180),0)
local as=al.CFrame*CFrame.new(0,ap,ai.FB_FOLLOW-ao)*CFrame.Angles(0,math.rad(180),0)
am.CFrame=ar:Lerp(as,ai.fbEase(math.min((tick()-aq)/an,1)))
l.RenderStepped:Wait()
end
local ar=tick()
while(tick()-ar)<an and ai.fbActive do
local as=al.CFrame*CFrame.new(0,ap,ai.FB_FOLLOW)*CFrame.Angles(0,math.rad(180),0)
local at=al.CFrame*CFrame.new(0,ap,ai.FB_FOLLOW-ao)*CFrame.Angles(0,math.rad(180),0)
am.CFrame=at:Lerp(as,ai.fbEase(math.min((tick()-ar)/an,1)))
l.RenderStepped:Wait()
end
end
if not ai.bangActive then
ai.fbEnableAnims(b.lp.Character)
end
end

ai.bangActive=false
ai.bangTarget=nil
ai.bangHeartConn=nil
ai.BANG_FOLLOW=1.05
ai.BANG_HEIGHT=0.25
ai.BANG_SPEED=0.1
ai.BANG_DIST=1.9

ai.bangFindNearest=function()
local al,am=math.huge
for an,ao in k:GetPlayers()do
if ao~=b.lp and ao.Character and getRootPart(ao.Character)then
local ap=getRootPart(b.lp.Character)
if ap then
local aq=(ap.Position-getRootPart(ao.Character).Position).Magnitude
if aq<al then al=aq am=ao end
end
end
end
if am then ai.bangTarget=am return getRootPart(am.Character)end
return nil
end

ai.stopBang=function()
ai.bangActive=false
ai.bangTarget=nil
pcall(function()
if ai.bangHeartConn then ai.bangHeartConn:Disconnect()end
end)
ai.bangHeartConn=nil
if not ai.fbActive then
pcall(ai.fbEnableAnims,b.lp.Character)
end
if ai.bangPaint then pcall(ai.bangPaint,false)end
end

ai.bangLoop=function(al)
while ai.bangActive do
local am=false
pcall(function()
am=al and al.Parent and al:IsDescendantOf(workspace)
end)
if not am then
if ai.bangTarget and ai.bangTarget.Character then
al=getRootPart(ai.bangTarget.Character)
else
al=ai.bangFindNearest()
if not al then task.wait(1)end
end
end
pcall(ai.fbDisableAnims,b.lp.Character)
local an=getRootPart(b.lp.Character)
if not an or not al then task.wait(0.1)continue end
pcall(function()
if(al.Position-an.Position).Magnitude>10 then
an.CFrame=al.CFrame*CFrame.new(0,ai.BANG_HEIGHT,ai.BANG_FOLLOW+1)
end
end)
local ao=math.max(ai.BANG_SPEED,0.01)
local ap=ai.BANG_DIST
local aq=ai.BANG_HEIGHT
local ar=ai.BANG_FOLLOW
local as=tick()
while(tick()-as)<ao and ai.bangActive do
pcall(function()
local at=al.CFrame*CFrame.new(0,aq,ar)
local au=al.CFrame*CFrame.new(0,aq,ar+ap)
an.CFrame=at:Lerp(au,ai.fbEase(math.min((tick()-as)/ao,1)))
end)
l.RenderStepped:Wait()
end
local at=tick()
while(tick()-at)<ao and ai.bangActive do
pcall(function()
local au=al.CFrame*CFrame.new(0,aq,ar)
local av=al.CFrame*CFrame.new(0,aq,ar+ap)
an.CFrame=av:Lerp(au,ai.fbEase(math.min((tick()-at)/ao,1)))
end)
l.RenderStepped:Wait()
end
end
if not ai.fbActive then
pcall(ai.fbEnableAnims,b.lp.Character)
end
end

_G._nvFB2={active=false,target=nil,head=nil,hconn=nil,follow=-0.7,height=0.8,speed=0.1,dist=1.9}
_G._nvBG2={active=false,target=nil,root=nil,hconn=nil,follow=1.05,height=0.25,speed=0.1,dist=1.9}
_G._nvHS2=false _G._nvBP2=false
task.spawn(function()
local al=_G._nvFB2
local am=l

local function disableAnims(an)
if not an then return end
pcall(function()local ao=an:FindFirstChild"Animate";if ao then ao.Disabled=true end end)
pcall(function()
local ao=an:FindFirstChildOfClass"Humanoid";if not ao then return end
for ap,aq in ao:GetPlayingAnimationTracks()do aq:Stop();aq:Destroy()end
ao.PlatformStand=true;ao.AutoRotate=false;ao:ChangeState(Enum.HumanoidStateType.Physics)
end)
workspace.Gravity=0
end
local function enableAnims(an)
if not an then return end
pcall(function()local ao=an:FindFirstChild"Animate";if ao then ao.Disabled=false end end)
pcall(function()
local ao=an:FindFirstChildOfClass"Humanoid";if not ao then return end
ao.PlatformStand=false;ao.AutoRotate=true;ao:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
workspace.Gravity=192.2
end
local function findNearest()
local an,ao=math.huge
for ap,aq in k:GetPlayers()do
if aq~=b.lp and aq.Character and aq.Character:FindFirstChild"Head"then
local ar=getRootPart(b.lp.Character)
if ar then local as=(ar.Position-aq.Character.Head.Position).Magnitude;if as<an then an=as;ao=aq end end
end
end
if ao then al.target=ao;return ao.Character.Head end
return end
local function ease(an)return-(math.cos(math.pi*an)-1)/2 end
local function stopAnims()
if not b.lp.Character then return end
local an=b.lp.Character:FindFirstChildOfClass"Humanoid"
if an then for ao,ap in an:GetPlayingAnimationTracks()do ap:Stop()end;an.PlatformStand=true;an:ChangeState(Enum.HumanoidStateType.Physics)end
end
local function fb2Loop(an)
pcall(function()
if al.physConn then al.physConn:Disconnect()end
end)
pcall(function()
if al.followConn then al.followConn:Disconnect()end
end)
al.physConn=nil
al.followConn=nil
local ao=true
local ap=tick()
local aq
al.physConn=am.Heartbeat:Connect(function()
if not al.active then return end
pcall(function()
local ar=getRootPart(b.lp.Character)
local as=al.target and al.target.Character and getRootPart(al.target.Character)
if as and ar and ar.Parent and typeof(sethiddenproperty)=="function"then
_G._nv_setRepRoot(ar,as)
end
end)
end)
al.followConn=am.PreSimulation:Connect(function()
if not al.active then return end
pcall(function()
local ar=an
if not ar or not ar.Parent then
if al.target and al.target.Character then
ar=al.target.Character:FindFirstChild"Head"
else
ar=findNearest()
end
an=ar
end
local as=getRootPart(b.lp.Character)
if not as or not ar then return end
if b.lp.Character~=aq then
aq=b.lp.Character
disableAnims(aq)
end
local at=math.max(al.speed,0.01)
local au=al.height
local av=al.dist
local aw=al.follow
local ax=CFrame.Angles(0,math.rad(180),0)
if(ar.Position-as.Position).Magnitude>10 then
as.CFrame=ar.CFrame*CFrame.new(0,au,aw)*ax
ap=tick()
end
local ay=math.min((tick()-ap)/at,1)
local az=ar.CFrame*CFrame.new(0,au,aw)*ax
local aA=ar.CFrame*CFrame.new(0,au,aw-av)*ax
if ao then
as.CFrame=az:Lerp(aA,ease(ay))
else
as.CFrame=aA:Lerp(az,ease(ay))
end
as.AssemblyLinearVelocity=Vector3.zero
as.AssemblyAngularVelocity=Vector3.zero
if ay>=1 then
ao=not ao
ap=tick()
end
end)
end)
while al.active do
task.wait()
end
pcall(function()
if al.physConn then al.physConn:Disconnect()end
end)
pcall(function()
if al.followConn then al.followConn:Disconnect()end
end)
al.physConn=nil
al.followConn=nil
pcall(function()
local ar=getRootPart(b.lp.Character)
if ar and ar.Parent and typeof(sethiddenproperty)=="function"then
_G._nv_setRepRoot(ar,nil)
end
end)
pcall(enableAnims,b.lp.Character)
end

_G._nvFB2.enableAnims=enableAnims
_G._nvFB2.stopAnims=stopAnims
_G._nvFB2.findNearest=findNearest
_G._nvFB2.loop=fb2Loop
end)

task.spawn(function()
local al=_G._nvBG2
local am=l

local function disableAnims(an)
if not an then return end
pcall(function()local ao=an:FindFirstChild"Animate";if ao then ao.Disabled=true end end)
pcall(function()
local ao=an:FindFirstChildOfClass"Humanoid";if not ao then return end
for ap,aq in ao:GetPlayingAnimationTracks()do aq:Stop();aq:Destroy()end
ao.PlatformStand=true;ao.AutoRotate=false;ao:ChangeState(Enum.HumanoidStateType.Physics)
end)
pcall(function()workspace.Gravity=0 end)
end
local function enableAnims(an)
if not an then return end
pcall(function()local ao=an:FindFirstChild"Animate";if ao then ao.Disabled=false end end)
pcall(function()
local ao=an:FindFirstChildOfClass"Humanoid";if not ao then return end
ao.PlatformStand=false;ao.AutoRotate=true;ao:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
pcall(function()workspace.Gravity=192.2 end)
end
local function findNearest()
local an,ao=math.huge
pcall(function()
for ap,aq in k:GetPlayers()do
if aq~=b.lp and aq.Character and getRootPart(aq.Character)then
local ar=getRootPart(b.lp.Character)
if ar then local as=(ar.Position-getRootPart(aq.Character).Position).Magnitude;if as<an then an=as;ao=aq end end
end
end
end)
if ao then al.target=ao;return getRootPart(ao.Character)end
return end
local function ease(an)return-(math.cos(math.pi*an)-1)/2 end
local function stopAnims()
pcall(function()
if not b.lp.Character then return end
local an=b.lp.Character:FindFirstChildOfClass"Humanoid"
if an then for ao,ap in an:GetPlayingAnimationTracks()do ap:Stop()end;an.PlatformStand=true;an:ChangeState(Enum.HumanoidStateType.Physics)end
end)
end
local function bg2Loop(an)
pcall(function()
if al.physConn then al.physConn:Disconnect()end
end)
pcall(function()
if al.followConn then al.followConn:Disconnect()end
end)
al.physConn=nil
al.followConn=nil
local ao=true
local ap=tick()
local aq
al.physConn=am.Heartbeat:Connect(function()
if not al.active then return end
pcall(function()
local ar=getRootPart(b.lp.Character)
local as=al.target and al.target.Character and getRootPart(al.target.Character)
if not as and an and an.Parent then as=an end
if as and ar and ar.Parent and typeof(sethiddenproperty)=="function"then
_G._nv_setRepRoot(ar,as)
end
end)
end)
al.followConn=am.PreSimulation:Connect(function()
if not al.active then return end
pcall(function()
local ar=al.target and al.target.Character and getRootPart(al.target.Character)
if not ar then
ar=findNearest()
end
local as=getRootPart(b.lp.Character)
if not as or not ar then return end
if b.lp.Character~=aq then
aq=b.lp.Character
disableAnims(aq)
end
local at=math.max(al.speed,0.01)
local au=al.height
local av=al.dist
local aw=al.follow
if(ar.Position-as.Position).Magnitude>10 then
as.CFrame=ar.CFrame*CFrame.new(0,au,aw)
ap=tick()
end
local ax=math.min((tick()-ap)/at,1)
local ay=ar.CFrame*CFrame.new(0,au,aw)
local az=ar.CFrame*CFrame.new(0,au,aw+av)
if ao then
as.CFrame=ay:Lerp(az,ease(ax))
else
as.CFrame=az:Lerp(ay,ease(ax))
end
as.AssemblyLinearVelocity=Vector3.zero
as.AssemblyAngularVelocity=Vector3.zero
if ax>=1 then
ao=not ao
ap=tick()
end
end)
end)
while al.active do
task.wait()
end
pcall(function()
if al.physConn then al.physConn:Disconnect()end
end)
pcall(function()
if al.followConn then al.followConn:Disconnect()end
end)
al.physConn=nil
al.followConn=nil
pcall(function()
local ar=getRootPart(b.lp.Character)
if ar and ar.Parent and typeof(sethiddenproperty)=="function"then
_G._nv_setRepRoot(ar,nil)
end
end)
pcall(enableAnims,b.lp.Character)
end

_G._nvBG2.enableAnims=enableAnims
_G._nvBG2.stopAnims=stopAnims
_G._nvBG2.findNearest=findNearest
_G._nvBG2.loop=bg2Loop
end)

;(function()
return require"./ui/notifications"{
C=p,
_isMobile=o,
_nvL=b,
_nvN=_nvN,
createInstance=e,
players=k,
screen=ab,
sfx=x,
tween=tween,
}
end)()

;(function()
return require"./ui/gameDetection"{
C=p,
_nvL=b,
createInstance=e,
screen=ab,
sfx=x,
tween=tween,
}
end)()

ai._nvDragOwner=nil

_G._nv_csRef=ai
ai.makePanelDraggable=function(al,am,an,ao,ap)
return require"./ui/panelDrag"({
_cs=ai,
runService=l,
userInputService=m,
},al,am,an,ao,ap)
end

ai.fbPanel=nil
ai.bangPanel=nil
ai.vcbPanel=nil
ai.fbpToggleBtn=nil
ai.bangToggleBtn=nil
ai.invisPanel=nil

ai.nvPop=(function()
return require"./ui/nvPop"{
C=p,
createInstance=e,
tween=tween,
}
end)()

;(function()
return require"./panels/facebang"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
players=k,
runService=l,
}
end)()

;(function()
return require"./panels/bang"{
_cs=ai,
_nvL=b,
getRootPart=getRootPart,
runService=l,
}
end)()

;(function()
return require"./panels/vcBypass"{
C=p,
_cs=ai,
_isMobile=o,
_nvFloatCloseRest=ac,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
tween=tween,
}
end)()

;(function()
return require"./panels/invisible"{
C=p,
_cs=ai,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
userInputService=m,
}
end)()

;(function()
return require"./panels/gamepass"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
tween=tween,
}
end)()

;(function()
return require"./panels/serverhop"{
C=p,
_cs=ai,
_nvL=b,
_nvN=_nvN,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
players=k,
tween=tween,
}
end)()



_G._reanimAPI=nil
_G._reanimLoaded=false
_G._reanimPanel=nil
_G._reanimSpeedPanel=nil
_G._touchFlingPanel=nil
_G._espPanel=nil
_G._fakelagPanel=nil
_G._radarPanel=nil
_G._rewindPanel=nil
_G._zipPanel=nil
_G._shadersPanel=nil
_G._ibpPanel=nil

do
local function ensurePanel(al,am)
if al=="_reanimPanel"and _G._reanimPanel~=nil and _G._reanimSpeedPanel==nil then
pcall(function()_G._reanimPanel:Destroy()end)
_G._reanimPanel=nil
end
if _G[al]~=nil then return _G[al]end
local an=am
if type(an)~="function"and type(_G[am])=="function"then
an=_G[am]
end
if type(an)=="function"then
local ao,ap=pcall(an)
if not ao then
warn("Novoline: ensurePanel failed:",al,ap)
if al=="_reanimPanel"then
if _G._reanimPanel then pcall(function()_G._reanimPanel:Destroy()end)end
_G._reanimPanel=nil
_G._reanimSpeedPanel=nil
end
end
end
return _G[al]
end
_G._nvEnsurePanel=ensurePanel
end

_G._nvEffectPanels=_G._nvEffectPanels or{}
_G._nvEffectPanelInternal=false
_G._nvPanelEnable=_G._nvPanelEnable or{}

_G._nvMarkCmdToggle=function(al,am)
local an=_G._nv_profileRuntime
if not(an and an.update)then return end
if am then
pcall(function()an:update(al,{al})end)
else
local ao=an.getInverse and an:getInverse(al)
if ao then
pcall(function()an:update(ao,{ao})end)
elseif an.remove then
pcall(function()an:remove(al)end)
end
end
if _G._nv_syncCmdRowToggles then
task.defer(_G._nv_syncCmdRowToggles)
end
end

_G._nvBindPanelEnable=function(al,am,an,ao)
_G._nvPanelEnable=_G._nvPanelEnable or{}
_G._nvPanelEnable[al]={
ensure=function(ap)
local aq=_G[an]
if type(aq)~="function"then return end
_G._nvEnsurePanel(am,aq)
local ar=_G[am]
if ar and(ap or _G._nv_autoOpenPanels~=false)then ar.Visible=true end
end,
setOn=function(ap,aq)
local ar=_G[ao]
if type(ar)=="function"then
ar(ap,aq~=false)
end
end,
}
end

_G._nv_runWithPanelHint=function(al,am,...)
local an=_G._nvCmdPanels and _G._nvCmdPanels[al]
if not an or _G._nv_autoOpenPanels~=false then return am(...)end
local ao={icon="settings",onClick=function()pcall(an)end}
local ap=_G._nv_notifySeq or 0
local aq=_G._nv_featureBrief and _G._nv_featureBrief[al]
local ar
if type(aq)=="function"then
local as,at=pcall(aq)
if as and type(at)=="string"and at~=""then ar=at end
end
if not ar and type(b._nv_binds)=="table"then
for as,at in b._nv_binds do
if at==al then
ar="Toggle with ".._G._nv_keyLabel(as)
break
end
end
end
_G._nv_notifyAction,_G._nv_notifyBrief=ao,ar
local as=table.pack(pcall(am,...))
_G._nv_notifyAction,_G._nv_notifyBrief=nil,nil
if as[1]and as[2]~=false and(_G._nv_notifySeq or 0)==ap and b.notifEnabled then
local at=al:sub(1,1):upper()..al:sub(2)
_G._nv_notifyAction=ao
pcall(b.notify,at,ar or"Turned on")
_G._nv_notifyAction=nil
end
if not as[1]then error(as[2],0)end
return table.unpack(as,2,as.n)
end

_G._nvApplyPanelEnable=function(al,am)
am=am and true or false
local an=_G._nvPanelEnable and _G._nvPanelEnable[al]
if an then
if an.ensure then pcall(an.ensure)end
if an.setOn then
if am then
pcall(_G._nv_runWithPanelHint,al,an.setOn,am,true)
else
pcall(an.setOn,am,true)
end
end
return true
end
local ao=_G._nvEffectPanels and _G._nvEffectPanels[al]
if ao and ao.setEnabled then
if am and ao.show and _G._nv_autoOpenPanels~=false then pcall(ao.show)end
if am then
pcall(_G._nv_runWithPanelHint,al,ao.setEnabled,am,true)
else
pcall(ao.setEnabled,am,true)
end
return true
end
return false
end

_G._nvInlineToggleDeny={
antikick=true,
texturebp=true,untexturebp=true,
tptool=true,jerk=true,wear=true,copyemote=true,
gravity=true,volume=true,skybox=true,
gamepass=true,chat=true,ugc=true,ugc2=true,
friends=true,automate=true,animbundle=true,reanim=true,
vcbypasser=true,chatedit=true,serverhop=true,
facebang=true,facebang2=true,bang=true,bang2=true,player=true,
speed=true,jump=true,fov=true,hipheight=true,
flyspeed=true,time=true,anim=true,
}

_G._nvCmdIsToggle=function(al)
local am=al
if type(al)=="string"then
local an=_G._nv_profileRuntime
am=an and an.find and an:find(al:lower())
end
if not am or type(am.name)~="string"then return false end
if _G._nvInlineToggleDeny and _G._nvInlineToggleDeny[am.name]then return false end
if am.name~="unlockcam"and type(am.name)=="string"and am.name:sub(1,2)=="un"then return false end
local an=type(am.args)=="string"and am.args or""
if an:find("<p>",1,true)then return false end
if an:find("<t>",1,true)then return false end
if an:find("<n>",1,true)and am.name~="fly"then return false end
local ao=_G._nv_profileRuntime
local ap=ao and ao.getInverse and ao:getInverse(am.name)
if type(ap)~="string"or ap==""then return false end
local aq=_G._nvSkipPanel
if aq and aq[am.name]then
if am.name=="unlockcam"then return true end
if not(_G._nvPanelEnable and _G._nvPanelEnable[am.name])then
return false
end
end
return true
end

local al={}
_G._nvToggleCmd=function(am)
if type(am)~="string"or am==""then return false end
am=am:lower()
if not _G._nvCmdIsToggle(am)then return false end
if al[am]then return true end
al[am]=true
local an=_G._nv_profileRuntime
local ao=an and an.getInverse and an:getInverse(am)
local ap=an and an.activeArgs and an.activeArgs[am]~=nil
if ap then
if type(_G._nv_execCmd)=="function"then
pcall(_G._nv_execCmd,ao,false)
end
if an and an.remove then
pcall(function()an:remove(am)end)
end
else
local aq=type(_G._nvApplyPanelEnable)=="function"and _G._nvApplyPanelEnable(am,true)
if aq then
if an and an.update then
pcall(function()an:update(am,{am})end)
end
elseif type(_G._nv_execCmd)=="function"then
_G._nvEffectPanelInternal=true
pcall(_G._nv_execCmd,am,false)
_G._nvEffectPanelInternal=false
local ar=_G._nvEffectPanels and _G._nvEffectPanels[am]
if ar then
if ar.show then pcall(ar.show)end
if ar.setEnabled then pcall(ar.setEnabled,true,false)end
end
end
end
if _G._nv_syncEffectPanels then task.defer(_G._nv_syncEffectPanels)end
if _G._nv_syncCmdRowToggles then task.defer(_G._nv_syncCmdRowToggles)end
al[am]=nil
return true
end

_G._nvFireBoundCmd=function(am)
if type(am)~="string"or am==""then return end
local an=am:match"^(%S+)"or am
if type(_G._nvToggleCmd)=="function"and _G._nvToggleCmd(an)then return end
if type(_G._nv_execCmd)=="function"then
pcall(_G._nv_execCmd,am,false)
end
end

do
require"./panels/effects"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
tween=tween,
}
end

;(function()
return require"./features/reanimation"{
_nvAny=c,
_nvL=b,
_safeLoadstring=f,
createInstance=e,
}
end)()

_initReanimPanel=function()
return require"./panels/reanim"{
C=p,
_cs=ai,
_nvAny=c,
_nvL=b,
_nvMakeSliderSwitch=_nvMakeSliderSwitch,
_nv_accentColorSequence=_nv_accentColorSequence,
_safeLoadstring=f,
createInstance=e,
font=q,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
runService=l,
sfx=x,
tween=tween,
tweenService=j,
userInputService=m,
}
end
_G._initReanimPanel=_initReanimPanel

_G._nv_popKit=(function()
return require"./ui/popKit"{
C=p,
createInstance=e,
tween=tween,
}
end)()

require"./ui/suggested"{
_nvL=b,
_safeHttpGet=g,
_safeLoadstring=f,
}
require"./ui/updateLog"{
C=p,
_cs=ai,
_nvL=b,
_safeHttpGet=g,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
}

_initTouchFlingPanel=function()
return require"./panels/touchFling"{
_cs=ai,
_nvL=b,
bgWallpaper=N,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
players=k,
runService=l,
}
end
_G._initTouchFlingPanel=_initTouchFlingPanel
if _G._nvBindPanelEnable then
_G._nvBindPanelEnable("touchfling","_touchFlingPanel","_initTouchFlingPanel","_nvTouchFlingSetEnable")
end

_initAsseatPanel=function()
return require"./panels/asseat"{
_cs=ai,
_nvL=b,
createInstance=e,
getRootPart=getRootPart,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
players=k,
runService=l,
userInputService=m,
}
end
_G._initAsseatPanel=_initAsseatPanel
_G._nvPanelEnable=_G._nvPanelEnable or{}
_G._nvPanelEnable.asseat={
ensure=function()
_G._nvEnsurePanel("_asseatPanel",_G._initAsseatPanel or _initAsseatPanel)
if _G._asseatPanel then _G._asseatPanel.Visible=true end
end,
setOn=function(am,an)
local ao=_G._nvAsseat
if ao and ao.setToggle then ao.setToggle(am,an~=false)end
end,
}

_initAsseat2Panel=function()
return require"./panels/asseat2"{
_cs=ai,
_nvL=b,
createInstance=e,
getRootPart=getRootPart,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
players=k,
runService=l,
userInputService=m,
}
end
_G._initAsseat2Panel=_initAsseat2Panel
_G._nvPanelEnable=_G._nvPanelEnable or{}
_G._nvPanelEnable.asseat2={
ensure=function()
_G._nvEnsurePanel("_asseat2Panel",_G._initAsseat2Panel or _initAsseat2Panel)
if _G._asseat2Panel then _G._asseat2Panel.Visible=true end
end,
setOn=function(am,an)
local ao=_G._nvAsseat2
if ao and ao.setToggle then ao.setToggle(am,an~=false)end
end,
}

_initFlyPanel=function()
return require"./panels/fly"{
_cs=ai,
_isMobile=o,
_mv=af,
_nvL=b,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
}
end
_G._initFlyPanel=_initFlyPanel
_G._nvPanelEnable=_G._nvPanelEnable or{}
_G._nvPanelEnable.superfly={
ensure=function()
_G._nvEnsurePanel("_flyPanel",_G._initFlyPanel or _initFlyPanel)
if _G._flyPanel then _G._flyPanel.Visible=true end
end,
setOn=function(am,an)
if _G._flyToggleSet then _G._flyToggleSet(am,an~=false)end
end,
}

_initRaknetPanel=function()
return require"./panels/raknet"{
_cs=ai,
_nvL=b,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
}
end
_G._initRaknetPanel=_initRaknetPanel
if _G._nvBindPanelEnable then
_G._nvBindPanelEnable("raknet","_raknetPanel","_initRaknetPanel","_nvRaknetSetEnable")
end

_G._timestopConns={}

_initTimestopPanel=function()
return require"./panels/timestop"{
_cs=ai,
_nvL=b,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
players=k,
}
end
_G._initTimestopPanel=_initTimestopPanel
if _G._nvBindPanelEnable then
_G._nvBindPanelEnable("timestop","_timestopPanel","_initTimestopPanel","_nvTimestopSetEnable")
end

_initZipPanel=function()
return require"./panels/zip"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
userInputService=m,
}
end
_G._initZipPanel=_initZipPanel

_G._nvEspTeam=_G._nvEspTeam or{
useTeamColor=false,
hidden={},
}
_G._nvEspTeamHidden=function(am)
local an=_G._nvEspTeam
if not(an and am)then return false end
local ao=am.Team
if not ao then return an.hidden.__none==true end
return an.hidden[ao.Name]==true
end
_G._nvEspColor=function(am,an)
local ao=_G._nvEspTeam
if ao and ao.useTeamColor and am then
local ap,aq=pcall(function()return am.TeamColor.Color end)
if ap and typeof(aq)=="Color3"then return aq end
local ar=am.Team
if ar then
ap,aq=pcall(function()return ar.TeamColor.Color end)
if ap and typeof(aq)=="Color3"then return aq end
end
end
return an or p.ACCENT
end
_G._nvEspTeamPing=function()
if _G._visRefresh then pcall(_G._visRefresh)end
end

_G._nvMakeTeamHideDropdown=function(am,an,ao,ap)
return require"./ui/teamDropdown"({
C=p,
createInstance=e,
tween=tween,
},am,an,ao,ap)
end

_G._nvMakeSelectDropdown=function(am,an,ao,ap)
return require"./ui/selectDropdown"({
C=p,
createInstance=e,
tween=tween,
},am,an,ao,ap)
end

_initEspPanel=function()
return require"./panels/esp"{
_cs=ai,
_nvL=b,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
tween=tween,
}
end
_G._initEspPanel=_initEspPanel
if _G._nvBindPanelEnable then
_G._nvBindPanelEnable("esp","_espPanel","_initEspPanel","_nvEspSetEnable")
end

_G._aimbotPanel=nil
_initAimbotPanel=function()
return require"./panels/aimbot"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makeKeybind=makeKeybind,
makePanelTitleBar=makePanelTitleBar,
players=k,
runService=l,
screen=ab,
tween=tween,
userInputService=m,
}
end
_G._initAimbotPanel=_initAimbotPanel

do
require"./features/targetHud"{
_cs=ai,
_nvL=b,
createInstance=e,
screen=ab,
tween=tween,
}
end
if _G._nvBindPanelEnable then
_G._nvBindPanelEnable("aimbot","_aimbotPanel","_initAimbotPanel","_nvAimbotSetEnable")
end

_G._nv_popC=(function()
return require"./ui/panelKit"{
C=p,
createInstance=e,
tween=tween,
}
end)()
_initUGCPanel=function()
return require"./panels/ugc"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
}
end
_G._initUGCPanel=_initUGCPanel

_initFriendsPanel=function()
return require"./panels/friends"{
C=p,
_cs=ai,
_genv=h,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
players=k,
tween=tween,
}
end
_G._initFriendsPanel=_initFriendsPanel

_initAutomatePanel=function()
return require"./panels/automate"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
getRootPart=getRootPart,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
runService=l,
}
end
_G._initAutomatePanel=_initAutomatePanel

_initAnimBundlePanel=function()
return require"./panels/animBundle"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
tween=tween,
}
end
_G._initAnimBundlePanel=_initAnimBundlePanel

_initFakelagPanel=function()
return require"./panels/fakelag"{
_cs=ai,
_nvL=b,
bgWallpaper=N,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
}
end
_G._initFakelagPanel=_initFakelagPanel
if _G._nvBindPanelEnable then
_G._nvBindPanelEnable("fakelag","_fakelagPanel","_initFakelagPanel","_nvFakelagSetEnable")
end

_initRadarPanel=function()
return require"./panels/radar"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
players=k,
runService=l,
screen=ab,
}
end
_G._initRadarPanel=_initRadarPanel
if _G._nvBindPanelEnable then
_G._nvBindPanelEnable("radar","_radarPanel","_initRadarPanel","_nvRadarSetEnable")
end

local function _initSpotifyPanel()
return require"./panels/spotify"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
}
end
_G._initSpotifyPanel=_initSpotifyPanel
_G._nv_openSpotify=function()
local am=_G._nvEnsurePanel and _G._nvEnsurePanel("_spotifyPanel","_initSpotifyPanel")
if am then
if _G._nv_spotifyPanelRefresh then pcall(_G._nv_spotifyPanelRefresh)end
am.Visible=true
end
end

local function _initPlayerPanel()
return require"./panels/player"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
runService=l,
tween=tween,
userInputService=m,
}
end
_G._initPlayerPanel=_initPlayerPanel
_G._nv_openPlayer=function(am)
local an=_G._nvEnsurePanel and _G._nvEnsurePanel("_playerPanel","_initPlayerPanel")
if not an then return end
local ao=an:GetAttribute"_nvClosing"==true
if am==nil then am=not an.Visible or ao end
if am then
if not an.Visible then an.Visible=true end
return
end
if not an.Visible or ao then return end
local ap=_G._nv_panelClosers and _G._nv_panelClosers[an]
if ap then ap()else an.Visible=false end
end


_initRewindPanel=function()
return require"./panels/rewind"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
runService=l,
tween=tween,
userInputService=m,
}
end
_G._initRewindPanel=_initRewindPanel
if _G._nvBindPanelEnable then
_G._nvBindPanelEnable("rewind","_rewindPanel","_initRewindPanel","_nvRewindSetEnable")
end

;(function()
local am={"click_the_player","input","map","picture_to_avatar","vr"}
local an=b.lp:WaitForChild"PlayerGui"

local ao=b.coreGui:FindFirstChild"NovMicUpStorage"
if not ao then
ao=e("Folder",{Name="NovMicUpStorage",Parent=b.coreGui})
end

for ap,aq in an:GetChildren()do
if aq:IsA"Folder"and table.find(am,aq.Name)then
if not ao:FindFirstChild(aq.Name)then
aq:Clone().Parent=ao
end
end
end

an.ChildAdded:Connect(function(ap)
if ap:IsA"Folder"and table.find(am,ap.Name)then
if not ao:FindFirstChild(ap.Name)then
ap:Clone().Parent=ao
end
end
end)

an.ChildRemoved:Connect(function(ap)
if ap:IsA"Folder"and table.find(am,ap.Name)then
local aq=ao:FindFirstChild(ap.Name)
if aq then aq:Clone().Parent=an end
end
end)
end)()


X[2]=function(am)
return require"./tabs/commands"({
C=p,
_cs=ai,
_isMobile=o,
_mv=af,
_nvClear=d,
_nvL=b,
_nvMakeSliderSwitch=_nvMakeSliderSwitch,
_nvN=_nvN,
_nv_env=_nv_env,
_nv_profileStore=v,
_nv_safety=t,
_orbs=aj,
_request=i,
_safeHttpGet=g,
_safeLoadstring=f,
createInstance=e,
font=q,
getRootPart=getRootPart,
hiddenMap=ag,
makeFloatingPanel=makeFloatingPanel,
makePanelTitleBar=makePanelTitleBar,
mouse=n,
players=k,
runService=l,
saveAutoExec=saveAutoExec,
saveBinds=saveBinds,
saveSettings=w,
screen=ab,
sfx=x,
sg=F,
spec=ah,
startSpatialShield=startSpatialShield,
stopOrbit=stopOrbit,
stopSpatialShield=stopSpatialShield,
teleportService=ak,
tween=tween,
tweenService=j,
userInputService=m,
},am)
end

X[3]=(function()
return require"./tabs/playerlist"{
C=p,
_nvL=b,
createInstance=e,
getRootPart=getRootPart,
players=k,
runService=l,
tween=tween,
userInputService=m,
}
end)()

X[4]=function(am)
return require"./tabs/music"({
C=p,
_cs=ai,
_nvL=b,
_request=i,
createInstance=e,
font=q,
hideMusicCover=hideMusicCover,
musicIslandCover=R,
runService=l,
tween=tween,
userInputService=m,
},am)
end

;(function()
return require"./ui/themes"{
C=p,
_nvClear=d,
_nvL=b,
logo=r,
main=O,
screen=ab,
tabWindows=s,
tween=tween,
}
end)()

function buildSettingsPrefixRow(am)
local an=e("Frame",{Parent=am,BackgroundTransparency=1,Position=UDim2.new(0,0,0,0),Size=UDim2.new(1,0,0,36),ZIndex=13})

e("TextLabel",{
Parent=an,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,14,0.5,0),
Size=UDim2.new(0.55,-18,1,0),
Font=q,
TextSize=13,
TextXAlignment=Enum.TextXAlignment.Left,
TextColor3=p.TEXT,
Text="Prefix",
ZIndex=14,
})

local ao=e("Frame",{
Parent=an,
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-14,0.5,0),
Size=UDim2.new(0,52,0,24),
BackgroundColor3=p.CARD,
BackgroundTransparency=0.55,
BorderSizePixel=0,
ZIndex=14,
ClipsDescendants=true,
})
e("UICorner",{Parent=ao,CornerRadius=UDim.new(0,10)})

local ap=e("UIStroke",{Parent=ao,Color=p.STROKE,Thickness=1,Transparency=0.3})

local aq=e("TextBox",{
Parent=ao,
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Font=q,
TextSize=13,
TextXAlignment=Enum.TextXAlignment.Center,
TextColor3=p.SUB,
PlaceholderColor3=p.DIM,
PlaceholderText=";",
Text=b.commandPrefix,
ClearTextOnFocus=true,
MultiLine=false,
ZIndex=15,
})

aq.Focused:Connect(function()
tween(ap,TweenInfo.new(0.15),{Color=p.ACCENT,Transparency=0})
tween(aq,TweenInfo.new(0.15),{TextColor3=p.TEXT})
end)
aq.FocusLost:Connect(function()
tween(ap,TweenInfo.new(0.15),{Color=p.STROKE,Transparency=0.3})
tween(aq,TweenInfo.new(0.15),{TextColor3=p.SUB})
end)

aq:GetPropertyChangedSignal"Text":Connect(function()
local ar=aq.Text
if#ar==0 then return end
local as=ar:sub(-1)
if as:match"[%p]"then
if aq.Text~=as then aq.Text=as end
b.commandPrefix=as
_G._nv_commandPrefix=as
w()
else
aq.Text=b.commandPrefix
end
end)

e("Frame",{
Parent=an,
BackgroundColor3=p.DIV,
BorderSizePixel=0,
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,14,1,-1),
Size=UDim2.new(1,-28,0,1),
Visible=false,
BackgroundTransparency=0,
ZIndex=14,
})
end

function buildSettingsSoundThemeRows(am,an)
an=tonumber(an)or 0
local ao=makeRow(am,288+an,"Theme",(b.currentThemeName=="Modern")and"Modern"or"Fluent",false)
local ap=e("TextButton",{Parent=ao.Parent,BackgroundTransparency=1,Size=UDim2.new(1,0,1,0),Text="",ZIndex=15})
ap.MouseButton1Click:Connect(function()
local aq=(b.currentThemeName=="Modern")and"Fluent"or"Modern"
pcall(b.applyTheme,aq)
ao.Text=aq
pcall(function()
if not isfolder"Novoline"then makefolder"Novoline"end
writefile("Novoline/theme.txt",aq)
end)
w()
if x.scroll then x.scroll()end
end)
end

function buildSettingsAkWallpaperSections(am,an)
return require"./tabs/settingsWallpaper"({
C=p,
_nvL=b,
createInstance=e,
font=q,
makeCard=makeCard,
makeRow=makeRow,
sfx=x,
},am,an)
end



X[5]=function(am)
return require"./tabs/scripts"({
C=p,
_genv=h,
_nvL=b,
createInstance=e,
tween=tween,
},am)
end

X[6]=function(am)
return require"./tabs/settings"({
C=p,
_isMobile=o,
_nvL=b,
_nv_env=_nv_env,
_nv_safety=t,
createInstance=e,
font=q,
hookWebhooks=hookWebhooks,
makeCard=makeCard,
makeKeybind=makeKeybind,
makeToggle=makeToggle,
saveSettings=w,
spamGuard=z,
startSpatialShield=startSpatialShield,
stopSpatialShield=stopSpatialShield,
tween=tween,
},am)
end

_lighting=game:GetService"Lighting"

;(function()
return require"./features/fakeBan"{
_nvL=b,
createInstance=e,
runService=l,
tweenService=j,
userInputService=m,
}
end)()

;(function()
local am={}


local function _dispatchChat(an)
local ao=(type(_G._nv_commandPrefix)=="string"and _G._nv_commandPrefix~="")
and _G._nv_commandPrefix or b.commandPrefix
if an:sub(1,#ao)~=ao then return end
local ap=an:sub(#ao+1):match"^%s*(.-)%s*$"
if not ap or ap==""then return end
if _G._nv_execCmd then
_G._nv_execCmd(ap,true)
else
table.insert(am,ap)
end
end

task.spawn(function()
while not _G._nv_execCmd do task.wait(0.5)end
for an,ao in am do
pcall(_G._nv_execCmd,ao,true)
end
am={}
end)

local an=false
pcall(function()
local ao=game:GetService"TextChatService"
if ao.ChatVersion==Enum.ChatVersion.TextChatService then
ao.SendingMessage:Connect(function(ap)
_dispatchChat(ap.Text or"")
end)
an=true
end
end)
if not an then
b.lp.Chatted:Connect(_dispatchChat)
end
end)()



pcall(function()
local am
if isfile and isfile"Novoline/theme.txt"then
am=readfile"Novoline/theme.txt":match"^%s*(.-)%s*$"
end
if am=="Dark"then am="Fluent"end
local an=false
pcall(function()
an=isfile and isfile"Novoline/theme_default_modern.txt"
end)
if not an then
am="Modern"
pcall(function()
if type(makefolder)=="function"and not isfolder"Novoline"then makefolder"Novoline"end
if type(writefile)=="function"then
writefile("Novoline/theme.txt","Modern")
writefile("Novoline/theme_default_modern.txt","1")
end
end)
elseif am~="Fluent"and am~="Modern"then
am="Modern"
end
b.currentThemeName=am
_G._nvThemeName=am
end)
pcall(b.applyTheme,b.currentThemeName)
_G._nvAfterBoot(function()
local am="discord.gg/prismsoftworks"

if type(b.xnotify)~="function"then return end
task.wait(_G._nvBoot.firstRun and 5.5 or 9.5)
b.xnotify("Join the Discord","Click to copy "..am,{
persistKey="discord_invite",
onClick=function()
local an=setclipboard or toclipboard
if an then pcall(an,am)end
end,
clickedText="Copied to clipboard!",
})
end)

local function runIntro(am)
return require"./ui/intro"({
C=p,
_isMobile=o,
_nvL=b,
_nv_version=u,
createInstance=e,
players=k,
saveSettings=w,
sg=F,
tween=tween,
userInputService=m,
},am)
end
_G._nv_replayIntro=function()
if _G._nv_introOpen then return end
task.spawn(runIntro,true)
end
b.BOOT_SOUND="rbxassetid://6958727243"
function b.bootFx()
local am=Instance.new"Sound"
am.Name="NovolineBoot"
am.SoundId=b.BOOT_SOUND
am.Volume=1
am.Parent=game:GetService"SoundService"
am:Play()
game:GetService"Debris":AddItem(am,8)
local an=workspace.CurrentCamera
if not an then return end
local ao=an.FieldOfView
local ap=TweenInfo.new(0.7,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
local aq=TweenInfo.new(1.2,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut)
local ar
local function stop()
b.bootZoomStop=nil
if ar then pcall(ar.Cancel,ar)end
end
b.bootZoomStop=stop
ar=tween(an,ap,{FieldOfView=math.max(20,ao-22)})
task.delay(0.9,function()
if b.bootZoomStop~=stop then return end
if an.Parent then ar=tween(an,aq,{FieldOfView=ao})end
task.delay(1.2,function()
if b.bootZoomStop==stop then b.bootZoomStop=nil end
end)
end)
end
task.spawn(function()
local am=os.clock()
while not _G._nv_bootDone and os.clock()-am<20 do
task.wait(0.05)
end
pcall(b.bootFx)
pcall(function()if _G._nv_ls_fade then _G._nv_ls_fade()end end)
runIntro()
end)

;(function()
return require"./tabs/plus"{
C=p,
_nvL=b,
builders=X,
contentFrames=W,
createInstance=e,
font=q,
makeCard=makeCard,
players=k,
runService=l,
tween=tween,
}
end)()

_G._nv_autoexecRun=function(am)
local an=_G._nv_windows
if an and an.runQuiet then
return an.runQuiet(function()return _G._nv_execCmd(am,false)end)
end
return _G._nv_execCmd(am,false)
end

_G._nvAfterBoot(1.2,function()
if#b._nv_autoexec==0 then return end
local am=0
while not _G._nv_execCmd and am<400 do
am=am+1
task.wait(0.05)
end
if not _G._nv_execCmd then return end
local an=table.clone(b._nv_autoexec)
local ao=_G._nv_islandAutoexec and _G._nv_islandAutoexec(an)or nil
for ap,aq in an do
if ao then ao.run(ap,aq)else pcall(_G._nv_autoexecRun,aq)end
task.wait(0.08)
end
if ao then ao.finish()end
end)


do(function()
return require"./decks/music"{
C=p,
_cs=ai,
_nvL=b,
createInstance=e,
tween=tween,
}
end)()end
end

do(function()
return require"./decks/scripts"{
C=p,
_genv=h,
_nvL=b,
createInstance=e,
tween=tween,
}
end)()end

do(function()
return require"./decks/settings"{
C=p,
_isMobile=o,
_nvL=b,
_nv_env=_nv_env,
_nv_safety=t,
createInstance=e,
hookWebhooks=hookWebhooks,
players=k,
saveSettings=w,
spamGuard=z,
startSpatialShield=startSpatialShield,
stopSpatialShield=stopSpatialShield,
tween=tween,
}
end)()end

do(function()
return require"./decks/plus"{
C=p,
_nvL=b,
createInstance=e,
players=k,
tween=tween,
}
end)()end

do(function()
return require"./decks/players"{
C=p,
_nvL=b,
createInstance=e,
tween=tween,
}
end)()end


do(function()
return require"./features/coverColor"{}
end)()end

pcall(function()
require"./ui/hideRobloxUi"{
_nvL=b,
}
end)

pcall(function()
require"./ui/robloxUi"{
_nvL=b,
}
end)

do(function()
return require"./ui/dynamicIsland"{
_nvL=b,
createInstance=e,
tween=tween,
}
end)()end

do(function()
return require"./ui/promo"{
_nvL=b,
createInstance=e,
}
end)()end

do(function()
return require"./features/avatar"{
_nvAny=c,
_nvL=b,
createInstance=e,
saveSettings=w,
}
end)()end

do
require"./core/boot"{
C=p,
_fab=J,
_fabIcon=M,
_genv=h,
_isMobile=o,
_nvL=b,
_nv_createTabFrame=_nv_createTabFrame,
_nv_ensureTabBuilt=_nv_ensureTabBuilt,
contentFrames=W,
createInstance=e,
}
end

end)(...)