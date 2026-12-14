





local a=require"./core/moduleManager"
local b=require"./core/settingsManager"
local c=require"./core/commandSystem"
local d=require"./core/eventBus"


local e=a.new()
local f=b.new()
local g=c.new()
local h=d.new()


local i={
moduleManager=e,
settingsManager=f,
commandSystem=g,
eventBus=h,
notify=function(i,j)
h:fire("notification",{title=i,text=j})
end,
saveSetting=function(i,j)
f:set(i,j)
end,
getSetting=function(i,j)
return f:get(i,j)
end,
}



_G._aeL=i



_nvL=i
NVL=i
nvL=i
nvl=i


_G._nvL=i
_G.NVL=i
_G.nvL=i
_G.nvl=i


if shared then
shared._aeL=i
shared._nvL=i
shared.NVL=i
shared.nvL=i
shared.nvl=i
end


local function getGlobalEnv()
local j,k=pcall(getgenv)
if j and type(k)=="table"then
return k
end
return _G
end

local j=getGlobalEnv()
j._aeL=i
j._nvL=i
j.NVL=i
j.nvL=i
j.nvl=i


print("[Aetheris] Aliases set: _nvL="..tostring(_nvL~=nil).." NVL="..tostring(NVL~=nil).." nvL="..tostring(nvL~=nil).." nvl="..tostring(nvl~=nil))


i._nvL=_nvL
i.NVL=NVL
i.nvL=nvL
i.nvl=nvl


_G._ae_commandPrefix=";"
_G.reg=g.registry


_G.makeFloatingPanel=nil
_G.makePanelTitleBar=nil
_G.C=nil
_G.tween=nil
_G.createInstance=nil


local function createEarlyNotify()
return function(k,l)

h:fire("notification",{title=k,text=l})

print("["..k.."] "..l)
end
end

i.notify=createEarlyNotify()


local function loadFeature(k,l)
local m,n=pcall(function()
return require("./features/"..k)
end)

if m and n and n.init then
local o=setmetatable({
_aeL=i,
notify=i.notify,
saveSetting=i.saveSetting,
reg=g.registry,
settings=f:getCategory(k)or{},
players=game:GetService"Players",
runService=game:GetService"RunService",
httpService=game:GetService"HttpService",
tweenService=game:GetService"TweenService",
userInputService=game:GetService"UserInputService",
replicatedStorage=game:GetService"ReplicatedStorage",
workspace=workspace,
createInstance=function(o,p)
local q=Instance.new(o)
for r,s in pairs(p or{})do
q[r]=s
end
return q
end,
},{__index=_G})

n.init(o)
print("[Aetheris] Loaded feature: "..k)
else
warn("[Aetheris] Failed to load feature: "..k.." - "..tostring(n))
end
end


local k={
"autoMessage",
"teleportHistory",
"itemESP",
"serverStats",
"autoClicker",
"chatLogger",
"antiAFK",
"playerTracker",
"serverHop",
"assetLogger",
"networkProfiler",
"remoteSpy",
"animationPlayer",
"commandPalette",
"settingsManager",
"macroRecorder",
"voiceCommands",
"performanceOptimizer",
"aimbot",
"enhancedESP",
"movement",
"combatTools",
"worldTools",
"visuals",
"playerTools",
"scriptHub",
"animationSuite",
"gameAnalyzer",
"gameScripts",
"themeEditor",
"remoteSpyAdvanced",
"autoExecManager",
"webhookLogger",
"notificationCenter",
"antiCheatDetector",
}

for l,m in ipairs(k)do
loadFeature(m,i)
end


local function loadCommands()
local l={
"chat",
"tools",
"exploit2",
"admin",
"visuals",
"fun2",
"gameutils",
}

for m,n in ipairs(l)do
local o,p=pcall(function()
return require("./commands/"..n)
end)

if o and p and p.init then
p.init{
_aeL=i,
notify=i.notify,
reg=g.registry,
players=game:GetService"Players",
runService=game:GetService"RunService",
httpService=game:GetService"HttpService",
}
print("[Aetheris] Loaded command module: "..n)
else
warn("[Aetheris] Failed to load command module: "..n.." - "..tostring(p))
end
end
end

loadCommands()


local function initUI()
local l,m=pcall(function()
return require"./ui/main"
end)

if l and m and m.init then
m.init(i)
print"[Aetheris] UI initialized"
else
warn("[Aetheris] UI initialization failed: "..tostring(m))
end
end



initUI()


h:start()


i.notify("Aetheris","Loaded successfully! Prefix: ;")


game:GetService"RunService".Heartbeat:Connect(function()

end)



local function useAliases()

return _nvL,NVL,nvL,nvl
end

local l,m,n,o=useAliases()



return i,l,m,n,o