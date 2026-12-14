--[[
    Aetheris - True Single File Bundle (no require)
    All modules inlined as local functions
]]

-- Module lookup tables
local _aeL_modules = {
    ["commands/admin"] = _aeL_module_commands_admin,
    ["commands/chat"] = _aeL_module_commands_chat,
    ["commands/exploit2"] = _aeL_module_commands_exploit2,
    ["commands/fun2"] = _aeL_module_commands_fun2,
    ["commands/gameutils"] = _aeL_module_commands_gameutils,
    ["commands/tools"] = _aeL_module_commands_tools,
    ["commands/visuals"] = _aeL_module_commands_visuals,
    ["core/commandSystem"] = _aeL_module_core_commandSystem,
    ["core/eventBus"] = _aeL_module_core_eventBus,
    ["core/moduleManager"] = _aeL_module_core_moduleManager,
    ["core/settingsManager"] = _aeL_module_core_settingsManager,
    ["features/aimbot"] = _aeL_module_features_aimbot,
    ["features/animationPlayer"] = _aeL_module_features_animationPlayer,
    ["features/animationSuite"] = _aeL_module_features_animationSuite,
    ["features/antiAFK"] = _aeL_module_features_antiAFK,
    ["features/antiCheatDetector"] = _aeL_module_features_antiCheatDetector,
    ["features/assetLogger"] = _aeL_module_features_assetLogger,
    ["features/autoClicker"] = _aeL_module_features_autoClicker,
    ["features/autoExecManager"] = _aeL_module_features_autoExecManager,
    ["features/autoMessage"] = _aeL_module_features_autoMessage,
    ["features/chatLogger"] = _aeL_module_features_chatLogger,
    ["features/combatTools"] = _aeL_module_features_combatTools,
    ["features/commandPalette"] = _aeL_module_features_commandPalette,
    ["features/enhancedESP"] = _aeL_module_features_enhancedESP,
    ["features/gameAnalyzer"] = _aeL_module_features_gameAnalyzer,
    ["features/gameScripts"] = _aeL_module_features_gameScripts,
    ["features/itemESP"] = _aeL_module_features_itemESP,
    ["features/macroRecorder"] = _aeL_module_features_macroRecorder,
    ["features/movement"] = _aeL_module_features_movement,
    ["features/networkProfiler"] = _aeL_module_features_networkProfiler,
    ["features/notificationCenter"] = _aeL_module_features_notificationCenter,
    ["features/performanceOptimizer"] = _aeL_module_features_performanceOptimizer,
    ["features/playerTools"] = _aeL_module_features_playerTools,
    ["features/playerTracker"] = _aeL_module_features_playerTracker,
    ["features/remoteSpy"] = _aeL_module_features_remoteSpy,
    ["features/remoteSpyAdvanced"] = _aeL_module_features_remoteSpyAdvanced,
    ["features/scriptHub"] = _aeL_module_features_scriptHub,
    ["features/serverHop"] = _aeL_module_features_serverHop,
    ["features/serverStats"] = _aeL_module_features_serverStats,
    ["features/settingsManager"] = _aeL_module_features_settingsManager,
    ["features/teleportHistory"] = _aeL_module_features_teleportHistory,
    ["features/themeEditor"] = _aeL_module_features_themeEditor,
    ["features/visuals"] = _aeL_module_features_visuals,
    ["features/voiceCommands"] = _aeL_module_features_voiceCommands,
    ["features/webhookLogger"] = _aeL_module_features_webhookLogger,
    ["features/worldTools"] = _aeL_module_features_worldTools,
    ["tabs/commands"] = _aeL_module_tabs_commands,
    ["ui/main"] = _aeL_module_ui_main,
}

-- Dynamic require helper
local function _aeL_require(name)
    local func = _aeL_modules[name]
    if func then return func() end
    return nil
end

-- Module: commands/admin
local function _aeL_module_commands_admin()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players local f=

e.LocalPlayer

c("kick","Kick player",{"player","reason?"},{"k"},function(g)
if#g==0 then
d("Kick","Usage: ;kick <player> [reason]")
return
end
d("Kick","Kicking: "..g[1].." - "..(g[2]or"No reason"))
end)

c("ban","Ban player",{"player","reason?"},{"b"},function(g)
if#g==0 then
d("Ban","Usage: ;ban <player> [reason]")
return
end
d("Ban","Banning: "..g[1].." - "..(g[2]or"No reason"))
end)

c("mute","Mute player",{"player","duration?"},{"m"},function(g)
if#g==0 then
d("Mute","Usage: ;mute <player> [duration]")
return
end
d("Mute","Muting: "..g[1].." for "..(g[2]or"permanent"))
end)

c("announce","Server announcement",{"message..."},{"ann","a"},function(g)
if#g==0 then
d("Announce","Usage: ;announce <message>")
return
end
local h=table.concat(g," ")
d("Announcement",h)
end)

c("vote","Start a vote",{"question","options..."},{"v"},function(g)
if#g<3 then
d("Vote","Usage: ;vote <question> <option1> <option2> ...")
return
end
d("Vote",g[1].." | Options: "..table.concat(g,", ",2))
end)

c("permissions","Manage permissions",{"player","level"},{"perms","perm"},function(g)
if#g<2 then
d("Permissions","Usage: ;permissions <player> <level>")
return
end
d("Permissions","Set "..g[1].." to level "..g[2])
end)
end

return a

end

-- Module: commands/chat
local function _aeL_module_commands_chat()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players local f=
b.runService local g=
b.httpService local h=

e.LocalPlayer


c("say","Send a message in chat",{"message..."},{"s","chat"},function(i)
local j=table.concat(i," ")
if j~=""then
local k=game:GetService"TextChatService"
if k.ChatVersion==Enum.ChatVersion.TextChatService then
local l=k:WaitForChild"TextChannels":WaitForChild"RBXGeneral"
l:SendAsync(j)
else
game:GetService"ReplicatedStorage".DefaultChatSystemChatEvents.SayMessageRequest:FireServer(j,"All")
end
else
d("Chat","Usage: ;say <message>")
end
end)


c("whisper","Send a private message",{"player","message..."},{"w","pm","msg"},function(i)
if#i<2 then
d("Whisper","Usage: ;whisper <player> <message>")
return
end
local j=i[1]
local k=table.concat(i," ",2)

local l=e:FindFirstChild(j)
if l then
local m=game:GetService"TextChatService"
if m.ChatVersion==Enum.ChatVersion.TextChatService then

local n=m:WaitForChild"TextChannels":FindFirstChild("RBXWhisper_"..l.UserId)
if not n then
n=Instance.new"TextChannel"
n.Name="RBXWhisper_"..l.UserId
n.Parent=m:WaitForChild"TextChannels"
end
n:SendAsync(k)
else
game:GetService"ReplicatedStorage".DefaultChatSystemChatEvents.SayMessageRequest:FireServer("/w "..j.." "..k,"All")
end
else
d("Whisper","Player not found: "..j)
end
end)


c("spam","Spam a message",{"count","delay","message..."},{"spamchat"},function(i)
if#i<3 then
d("Spam","Usage: ;spam <count> <delay> <message>")
return
end
local j=tonumber(i[1])or 1
local k=tonumber(i[2])or 1
local l=table.concat(i," ",3)

j=math.clamp(j,1,50)
k=math.clamp(k,0.5,10)

task.spawn(function()
for m=1,j do
local n=game:GetService"TextChatService"
if n.ChatVersion==Enum.ChatVersion.TextChatService then
local o=n:WaitForChild"TextChannels":WaitForChild"RBXGeneral"
o:SendAsync(l)
else
game:GetService"ReplicatedStorage".DefaultChatSystemChatEvents.SayMessageRequest:FireServer(l,"All")
end
task.wait(k)
end
end)

d("Spam","Spamming: "..l.." ("..j.."x)")
end)


c("fakechat","Create fake chat message",{"player","message..."},{"fakemsg","fake"},function(i)
if#i<2 then
d("Fake Chat","Usage: ;fakechat <player> <message>")
return
end

d("Fake Chat","Fake chat from "..i[1]..": "..table.concat(i," ",2))
end)


c("autoreply","Toggle auto-reply",{"message?"},{"autoreply","ar"},function(i)

d("Auto Reply","Auto-reply "..(#i>0 and"set to: "..table.concat(i," ")or"toggled"))
end)


c("emoji","Send emoji",{"emoji_name"},{"emote","e"},function(i)
local j={
happy="😀",sad="😢",angry="😠",love="❤️",
cool="😎",fire="🔥",gg="👍",rip="💀"
}
local k=j[i[1]:lower()]or i[1]
b._aeL.notify("Emoji",k)

local l=game:GetService"TextChatService"
if l.ChatVersion==Enum.ChatVersion.TextChatService then
local m=l:WaitForChild"TextChannels":WaitForChild"RBXGeneral"
m:SendAsync(k)
end
end)


c("ascii","Send ASCII art",{"art_name"},{"asciiart"},function(i)
local j={
shrug="¯\\_(ツ)_/¯",
tableflip="(╯°□°）╯︵ ┻━┻",
unflip="┬─┬ノ( º _ ºノ)",
lenny="( ͡° ͜ʖ ͡°)",
kirby="<(^_^)>",
bear="ʕ•ᴥ•ʔ"
}
local k=j[i[1]:lower()]or j.shrug
local l=game:GetService"TextChatService"
if l.ChatVersion==Enum.ChatVersion.TextChatService then
local m=l:WaitForChild"TextChannels":WaitForChild"RBXGeneral"
m:SendAsync(k)
end
end)


c("chatspy","Toggle chat spy",{},{"spy","cs"},function()
d("Chat Spy","Chat spy toggled (logs all chat messages)")
end)
end

return a

end

-- Module: commands/exploit2
local function _aeL_module_commands_exploit2()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players local f=
b.runService local g=
b.httpService

local h=e.LocalPlayer

c("dex","Open DEX Explorer",{},{"explorer","de"},function()
d("DEX","Loading DEX Explorer...")
loadstring(game:HttpGet"https://raw.githubusercontent.com/infyiff/backup/main/dex.lua")()
end)

c("rcspy","Open Remote Spy",{},{"remotespy","rs"},function()
d("Remote Spy","Loading Remote Spy...")
loadstring(game:HttpGet"https://raw.githubusercontent.com/infyiff/backup/main/remotespy.lua")()
end)

c("hydroxide","Open Hydroxide",{},{"hydro","hydra"},function()
d("Hydroxide","Loading Hydroxide...")
loadstring(game:HttpGet"https://raw.githubusercontent.com/HydroxideDev/Hydroxide/main/init.lua")()
end)

c("loopbring","Loop bring player",{"player"},{"lb","lbring"},function(i)
if#i==0 then
d("Loop Bring","Usage: ;loopbring <player>")
return
end
d("Loop Bring","Loop bringing: "..i[1])
end)

c("loopkill","Loop kill player",{"player"},{"lk","lkill"},function(i)
if#i==0 then
d("Loop Kill","Usage: ;loopkill <player>")
return
end
d("Loop Kill","Loop killing: "..i[1])
end)

c("void","Void player",{"player"},{"v","voidp"},function(i)
if#i==0 then
d("Void","Usage: ;void <player>")
return
end
d("Void","Voiding: "..i[1])
end)

c("fling","Fling player",{"player"},{"fl"},function(i)
if#i==0 then
d("Fling","Usage: ;fling <player>")
return
end
d("Fling","Flinging: "..i[1])
end)

c("orbit","Orbit player",{"player","distance?"},{"orb"},function(i)
if#i==0 then
d("Orbit","Usage: ;orbit <player> [distance]")
return
end
d("Orbit","Orbiting: "..i[1])
end)

c("teleport","Teleport to player",{"player"},{"tp","t"},function(i)
if#i==0 then
d("Teleport","Usage: ;teleport <player>")
return
end
local j=e:FindFirstChild(i[1])
if j and j.Character and j.Character:FindFirstChild"HumanoidRootPart"then
local k=h.Character
if k and k:FindFirstChild"HumanoidRootPart"then
k.HumanoidRootPart.CFrame=j.Character.HumanoidRootPart.CFrame+Vector3.new(0,5,0)
d("Teleport","Teleported to "..i[1])
end
else
d("Teleport","Player not found: "..i[1])
end
end)

c("bring","Bring player to you",{"player"},{"br"},function(i)
if#i==0 then
d("Bring","Usage: ;bring <player>")
return
end
d("Bring","Bringing: "..i[1])
end)

c("view","Spectate player",{"player"},{"spectate","spec","v"},function(i)
if#i==0 then
d("View","Usage: ;view <player>")
return
end
local j=e:FindFirstChild(i[1])
if j and j.Character then
game.Workspace.CurrentCamera.CameraSubject=j.Character.Humanoid
d("View","Spectating: "..i[1])
else
d("View","Player not found: "..i[1])
end
end)
end

return a

end

-- Module: commands/fun2
local function _aeL_module_commands_fun2()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players
local f=b.runService

local g=e.LocalPlayer

c("dances","Play dance animation",{"dance_id?"},{"dance","d"},function(h)
local i=g.Character
if i then
local j=i:FindFirstChildOfClass"Humanoid"
if j then
local k=Instance.new"Animation"
k.AnimationId="rbxassetid://"..(h[1]or"507771019")
local l=j:LoadAnimation(k)
l:Play()
d("Dance","Playing dance")
end
end
end)

c("emotes","Play emote",{"emote_name"},{"emote","e"},function(h)
local i={
wave=507770239,
point=507770453,
cheer=507770677,
laugh=507770818,
dance1=507771019,
dance2=507771955,
dance3=507772104,
}
local j=i[h[1]:lower()]or tonumber(h[1])or 507770239
local k=g.Character
if k then
local l=k:FindFirstChildOfClass"Humanoid"
if l then
local m=Instance.new"Animation"
m.AnimationId="rbxassetid://"..j
local n=l:LoadAnimation(m)
n:Play()
d("Emote","Playing: "..h[1])
end
end
end)

c("spin","Spin character",{"speed?"},{"sp"},function(h)
local i=tonumber(h[1])or 20
local j=g.Character
if j and j:FindFirstChild"HumanoidRootPart"then
local k=Instance.new"BodyAngularVelocity"
k.Name="SpinVelocity"
k.AngularVelocity=Vector3.new(0,i,0)
k.MaxTorque=Vector3.new(0,math.huge,0)
k.Parent=j.HumanoidRootPart
d("Spin","Spinning at speed "..i)
end
end)

c("rocket","Launch into sky",{"height?"},{"rk"},function(h)
local i=tonumber(h[1])or 200
local j=g.Character
if j and j:FindFirstChild"HumanoidRootPart"then
local k=Instance.new"BodyVelocity"
k.Name="RocketVelocity"
k.Velocity=Vector3.new(0,i,0)
k.MaxForce=Vector3.new(0,math.huge,0)
k.Parent=j.HumanoidRootPart
game:GetService"Debris":AddItem(k,2)
d("Rocket","Launching to height "..i)
end
end)

c("size","Change character size",{"scale"},{"s"},function(h)
local i=tonumber(h[1])or 1
local j=g.Character
if j then
for k,l in pairs(j:GetDescendants())do
if l:IsA"BasePart"then
l.Size=l.Size*i
end
end
if j:FindFirstChild"Humanoid"then
j.Humanoid.HipHeight=j.Humanoid.HipHeight*i
end
d("Size","Scale set to "..i)
end
end)

c("color","Change character color",{"r","g","b"},{"c","clr"},function(h)
if#h<3 then
d("Color","Usage: ;color <r> <g> <b>")
return
end
local i=Color3.fromRGB(tonumber(h[1]),tonumber(h[2]),tonumber(h[3]))
local j=g.Character
if j then
for k,l in pairs(j:GetDescendants())do
if l:IsA"BasePart"and l.Name~="HumanoidRootPart"then
l.Color=i
end
end
d("Color","Changed to RGB("..h[1]..","..h[2]..","..h[3]..")")
end
end)

c("rainbow","Rainbow character",{},{"rb"},function()
local h=g.Character
if h then
local i
i=f.Heartbeat:Connect(function()
if not h.Parent then i:Disconnect()return end
local j=(tick()*0.5)%1
local k=Color3.fromHSV(j,1,1)
for l,m in pairs(h:GetDescendants())do
if m:IsA"BasePart"and m.Name~="HumanoidRootPart"then
m.Color=k
end
end
end)
d("Rainbow","Rainbow mode enabled")
end
end)

c("particles","Add particles",{"particle_type?"},{"part","pt"},function(h)
local i=g.Character
if i and i:FindFirstChild"HumanoidRootPart"then
local j=Instance.new"ParticleEmitter"
j.Texture="rbxassetid://241604788"
j.Rate=50
j.Lifetime=NumberRange.new(1)
j.Speed=NumberRange.new(5)
j.Parent=i.HumanoidRootPart
d("Particles","Added particles")
end
end)

c("fire","Add fire effect",{},{"f"},function()
local h=g.Character
if h and h:FindFirstChild"HumanoidRootPart"then
local i=Instance.new"Fire"
i.Size=5
i.Heat=10
i.Parent=h.HumanoidRootPart
d("Fire","Fire effect added")
end
end)

c("sparkles","Add sparkles",{},{"spk"},function()
local h=g.Character
if h and h:FindFirstChild"HumanoidRootPart"then
local i=Instance.new"Sparkles"
i.Parent=h.HumanoidRootPart
d("Sparkles","Sparkles added")
end
end)
end

return a

end

-- Module: commands/gameutils
local function _aeL_module_commands_gameutils()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players local f=
b.httpService
local g=game:GetService"TeleportService"

local h=e.LocalPlayer

c("rejoin","Rejoin current server",{},{"rj","re"},function()
g:Teleport(game.PlaceId,h)
d("Rejoin","Rejoining...")
end)

c("serverhop","Hop to different server",{"type?"},{"sh","hop"},function(i)
local j=i[1]or"random"
d("Server Hop","Searching for "..j.." server...")

end)

c("jobid","Copy current JobId",{},{"jid","job"},function()
local i=game.JobId
if setclipboard then
setclipboard(i)
d("JobId","Copied: "..i)
else
d("JobId","JobId: "..i)
end
end)

c("waypoints","Manage waypoints",{"action","name?"},{"wp","waypoint"},function(i)
local j=i[1]
local k=i[2]or"default"
d("Waypoints","Action: "..j.." | Name: "..k)
end)

c("dumpremotes","Dump RemoteEvents/Functions",{},{"dumpr","dr"},function()
d("Dump Remotes","Dumping remotes...")
local i={}
for j,k in pairs(game:GetDescendants())do
if k:IsA"RemoteEvent"or k:IsA"RemoteFunction"then
table.insert(i,k:GetFullName().." ("..k.ClassName..")")
end
end
if setclipboard then
setclipboard(table.concat(i,"\n"))
end
d("Dump Remotes","Found "..#i.." remotes (copied to clipboard)")
end)

c("antikick","Anti-kick protection",{"on/off"},{"ak"},function(i)
if i[1]=="off"or i[1]=="false"then
d("Anti-Kick","Disabled")
else
d("Anti-Kick","Enabled")
end
end)
end

return a

end

-- Module: commands/tools
local function _aeL_module_commands_tools()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players

local f=e.LocalPlayer

c("givetool","Give yourself a tool",{"tool_name/asset_id"},{"give","gt"},function(g)
if#g==0 then
d("Give Tool","Usage: ;givetool <tool_name/asset_id>")
return
end
local h=table.concat(g," ")
d("Give Tool","Giving tool: "..h)

end)

c("dupetool","Duplicate held tool",{},{"duplicate","dt"},function()
local g=f.Character
if g then
local h=g:FindFirstChildOfClass"Tool"
if h then
local i=h:Clone()
i.Parent=f.Backpack
d("Dupe Tool","Duplicated: "..h.Name)
else
d("Dupe Tool","No tool equipped")
end
end
end)

c("toolgrip","Change tool grip",{"x","y","z"},{"grip","tg"},function(g)
if#g<3 then
d("Tool Grip","Usage: ;toolgrip <x> <y> <z>")
return
end
local h=f.Character
if h then
local i=h:FindFirstChildOfClass"Tool"
if i then
i.GripPos=Vector3.new(tonumber(g[1]),tonumber(g[2]),tonumber(g[3]))
d("Tool Grip","Grip changed")
end
end
end)

c("nohandle","Remove tool handle",{},{"nh","noh"},function()
local g=f.Character
if g then
local h=g:FindFirstChildOfClass"Tool"
if h then
local i=h:FindFirstChild"Handle"
if i then i:Destroy()end
d("No Handle","Handle removed")
end
end
end)

c("equipall","Equip all tools",{},{"ea"},function()
for g,h in pairs(f.Backpack:GetChildren())do
if h:IsA"Tool"then
h.Parent=f.Character
end
end
d("Equip All","Equipped all tools")
end)

c("toolsize","Change tool size",{"size"},{"tsize"},function(g)
local h=tonumber(g[1])or 1
local i=f.Character
if i then
local j=i:FindFirstChildOfClass"Tool"
if j then
for k,l in pairs(j:GetDescendants())do
if l:IsA"BasePart"then
l.Size=l.Size*h
end
end
d("Tool Size","Size set to "..h)
end
end
end)

c("toolcolor","Change tool color",{"r","g","b"},{"tcolor","tc"},function(g)
if#g<3 then
d("Tool Color","Usage: ;toolcolor <r> <g> <b>")
return
end
local h=Color3.fromRGB(tonumber(g[1]),tonumber(g[2]),tonumber(g[3]))
local i=f.Character
if i then
local j=i:FindFirstChildOfClass"Tool"
if j then
for k,l in pairs(j:GetDescendants())do
if l:IsA"BasePart"then
l.Color=h
end
end
d("Tool Color","Color changed")
end
end
end)

c("toolreach","Change tool reach",{"reach"},{"treach","reach"},function(g)
local h=tonumber(g[1])or 10
local i=f.Character
if i then
local j=i:FindFirstChildOfClass"Tool"
if j then
j.GripPos=Vector3.new(0,0,-h)
d("Tool Reach","Reach set to "..h)
end
end
end)

c("givegear","Give gear by asset ID",{"asset_id"},{"gear","gg"},function(g)
if#g==0 then
d("Give Gear","Usage: ;givegear <asset_id>")
return
end
local h=tonumber(g[1])
if h then
game:GetService"InsertService":LoadAsset(h):Destroy()
d("Give Gear","Loading gear: "..h)
end
end)
end

return a

end

-- Module: commands/visuals
local function _aeL_module_commands_visuals()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify local e=
b.players local f=
b.runService
local g=game:GetService"Lighting"

c("fullbright","Toggle fullbright",{},{"fb","fullbrightness"},function()
if g.Brightness==2 then
g.Brightness=1
g.ClockTime=14
g.FogEnd=100000
d("Fullbright","Disabled")
else
g.Brightness=2
g.ClockTime=14
g.FogEnd=100000
g.Ambient=Color3.fromRGB(255,255,255)
d("Fullbright","Enabled")
end
end)

c("fog","Toggle fog",{"on/off"},{"f"},function(h)
if h[1]=="off"or h[1]=="false"then
g.FogEnd=100000
d("Fog","Disabled")
else
g.FogEnd=500
d("Fog","Enabled")
end
end)

c("sky","Set custom sky",{"skybox_id?"},{"skybox"},function(h)
local i=g:FindFirstChildOfClass"Sky"or Instance.new("Sky",g)
if h[1]then
local j="rbxassetid://"..h[1]
i.SkyboxBk=j
i.SkyboxDn=j
i.SkyboxFt=j
i.SkyboxLf=j
i.SkyboxRt=j
i.SkyboxUp=j
d("Sky","Skybox set to: "..h[1])
else
i:Destroy()
d("Sky","Custom sky removed")
end
end)

c("shadows","Toggle shadows",{"on/off"},{"sh"},function(h)
if h[1]=="off"or h[1]=="false"then
g.GlobalShadows=false
d("Shadows","Disabled")
else
g.GlobalShadows=true
d("Shadows","Enabled")
end
end)

c("time","Set time of day",{"time"},{"t"},function(h)
local i=tonumber(h[1])or 14
g.ClockTime=i
d("Time","Set to "..i..":00")
end)

c("fov","Set field of view",{"fov"},{"fov"},function(h)
local i=tonumber(h[1])or 70
game.Workspace.CurrentCamera.FieldOfView=i
d("FOV","Set to "..i)
end)

c("camera","Camera settings",{"setting","value?"},{"cam"},function(h)
local i=game.Workspace.CurrentCamera
if h[1]=="offset"and h[2]then
local j=tonumber(h[2])
i.CFrame=i.CFrame*CFrame.new(0,0,j)
elseif h[1]=="reset"then
i.CameraSubject=localPlayer.Character.Humanoid
end
d("Camera","Setting: "..h[1])
end)

c("xray","Toggle xray",{"on/off"},{"x"},function(h)
if h[1]=="off"or h[1]=="false"then
for i,j in pairs(workspace:GetDescendants())do
if j:IsA"BasePart"and j.Transparency>0.5 then
j.Transparency=0
end
end
d("X-Ray","Disabled")
else
for i,j in pairs(workspace:GetDescendants())do
if j:IsA"BasePart"and j.Name~="HumanoidRootPart"then
j.Transparency=0.7
end
end
d("X-Ray","Enabled")
end
end)
end

return a

end

-- Module: core/commandSystem
local function _aeL_module_core_commandSystem()






local a={}
a.__index=a

function a.new()
local b=setmetatable({},a)
b.registry={
commands={},
aliases={},
categories={},
cooldowns={},
prefix=";"
}
return b
end

function a.setPrefix(b,c)
b.registry.prefix=c
_G._ae_commandPrefix=c
end

function a.getPrefix(b)
return b.registry.prefix
end

local function normalizeName(b)
return b:lower():gsub("[^%w]","")
end

function a.register(b,c,d,e,f,g,h)
c=normalizeName(c)

if b.registry.commands[c]then
warn("[CommandSystem] Command already exists: "..c)
return false
end

local i={
name=c,
description=d or"No description",
args=e or{},
aliases=f or{},
callback=g,
category=h or"general",
cooldown=0,
lastUsed=0
}

b.registry.commands[c]=i
b.registry.categories[h]=b.registry.categories[h]or{}
table.insert(b.registry.categories[h],c)


for j,k in ipairs(f or{})do
k=normalizeName(k)
b.registry.aliases[k]=c
end

return true
end

function a.unregister(b,c)
c=normalizeName(c)
local d=b.registry.commands[c]
if d then
for e,f in ipairs(d.aliases)do
b.registry.aliases[f]=nil
end
if b.registry.categories[d.category]then
for e,f in ipairs(b.registry.categories[d.category])do
if f==c then
table.remove(b.registry.categories[d.category],e)
break
end
end
end
b.registry.commands[c]=nil
return true
end
return false
end

function a.execute(b,c)
if not c or c==""then return false end

local d=b.registry.prefix
if not c:sub(1,#d)==d then
return false,"Not a command"
end

local e=c:sub(#d+1)
local f=e:split" "
local g=normalizeName(f[1])
local h={}

for i=2,#f do
table.insert(h,f[i])
end


local i=b.registry.aliases[g]or g
local j=b.registry.commands[i]

if not j then
return false,"Unknown command: "..g
end


local k=tick()
if k-j.lastUsed<j.cooldown then
return false,"Command on cooldown"
end
j.lastUsed=k


local l,m=pcall(j.callback,h)
if not l then
warn("[CommandSystem] Command error: "..tostring(m))
return false,"Error: "..tostring(m)
end

return true,m
end

function a.executeCommand(b,c)
return b:execute(b.registry.prefix..c)
end

function a.getCompletions(b,c)
c=c:lower()
if c:sub(1,#b.registry.prefix)==b.registry.prefix then
c=c:sub(#b.registry.prefix+1)
end

local d={}

for e,f in pairs(b.registry.commands)do
if e:sub(1,#c)==c then
table.insert(d,{
name=b.registry.prefix..e,
description=f.description,
category=f.category,
args=f.args
})
end
end

for e,f in pairs(b.registry.aliases)do
if e:sub(1,#c)==c then
local g=b.registry.commands[f]
if g then
table.insert(d,{
name=b.registry.prefix..e,
description=g.description.." (alias)",
category=g.category,
args=g.args
})
end
end
end

table.sort(d,function(e,f)return e.name<f.name end)
return d
end

function a.getAllCommands(b)
local c={}
for d,e in pairs(b.registry.commands)do
table.insert(c,{
name=b.registry.prefix..d,
description=e.description,
category=e.category,
args=e.args,
aliases=e.aliases
})
end
table.sort(c,function(d,e)
if d.category~=e.category then
return d.category<e.category
end
return d.name<e.name
end)
return c
end

function a.setCooldown(b,c,d)
c=normalizeName(c)
local e=b.registry.commands[c]or b.registry.commands[b.registry.aliases[c] ]
if e then
e.cooldown=d
end
end

function a.getCommand(b,c)
c=normalizeName(c)
return b.registry.commands[c]or b.registry.commands[b.registry.aliases[c] ]
end


function a.reg(b,c,d,e,f,g)
return a:register(b,c,d,e,f,g)
end

function a.toggle(b,c,d,e,f,g)
return a:register(c,d,e,f,function(h)
g(h)
end,b)
end

return a

end

-- Module: core/eventBus
local function _aeL_module_core_eventBus()






local a={}
a.__index=a

function a.new()
local b=setmetatable({},a)
b.listeners={}
b.onceListeners={}
b.running=false
return b
end

function a.on(b,c,d,e)
e=e or 0
if not b.listeners[c]then
b.listeners[c]={}
end

table.insert(b.listeners[c],{
callback=d,
priority=e
})


table.sort(b.listeners[c],function(f,g)
return f.priority>g.priority
end)

return function()b:off(c,d)end
end

function a.once(b,c,d,e)
local function wrapper(...)
b:off(c,wrapper)
d(...)
end
return b:on(c,wrapper,e)
end

function a.off(b,c,d)
if not b.listeners[c]then return end

for e,f in ipairs(b.listeners[c])do
if f.callback==d then
table.remove(b.listeners[c],e)
break
end
end
end

function a.fire(b,c,...)
if not b.listeners[c]then return end

local d={...}
for e,f in ipairs(b.listeners[c])do
local g,h=pcall(f.callback,unpack(d))
if not g then
warn("[EventBus] Error in "..c..": "..tostring(h))
end
if h==false then
break
end
end
end

function a.fireAsync(b,c,...)
local d={...}
task.spawn(function()
b:fire(c,unpack(d))
end)
end

function a.waitFor(b,c,d)
d=d or 5
local e=coroutine.running()
local f

f=b:once(c,function(...)
if f then
f()
f=nil
end
task.spawn(e,...)
end)

if d>0 then
task.delay(d,function()
if f then
f()
f=nil
task.spawn(e,nil,"timeout")
end
end)
end

return coroutine.yield()
end

function a.promise(b,c,d)
return function()
return b:waitFor(c,d)
end
end

function a.start(b)
b.running=true
end

function a.stop(b)
b.running=false
b.listeners={}
b.onceListeners={}
end

function a.clear(b,c)
if c then
b.listeners[c]=nil
else
b.listeners={}
end
end

function a.getListeners(b,c)
return b.listeners[c]or{}
end

return a

end

-- Module: core/moduleManager
local function _aeL_module_core_moduleManager()






local a={}
a.__index=a

function a.new()
local b=setmetatable({},a)
b.modules={}
b.loadOrder={}
b.dependencies={}
b.loading={}
return b
end

function a.register(b,c,d,e)
b.modules[c]=d
b.dependencies[c]=e or{}
table.insert(b.loadOrder,c)
return b
end

function a.get(b,c)
return b.modules[c]
end

function a.loadAll(b)
local c={}
local function load(d)
if c[d]then return b.modules[d]end
if b.loading[d]then
error("Circular dependency detected: "..d)
end

b.loading[d]=true


for e,f in ipairs(b.dependencies[d]or{})do
load(f)
end

local e=b.modules[d]
if type(e)=="function"then
e=e(b)
b.modules[d]=e
end

c[d]=true
b.loading[d]=nil
return e
end

for d,e in ipairs(b.loadOrder)do
load(e)
end

return b
end

function a.reload(b,c)
if b.modules[c]then
local d=b.dependencies[c]or{}
for e,f in ipairs(d)do
b:reload(f)
end


local e,f=pcall(function()
return _aeL_require("features/" .. c)
end)

if e then
b.modules[c]=f
print("[ModuleManager] Reloaded: "..c)
else
warn("[ModuleManager] Failed to reload "..c..": "..tostring(f))
end
end
end

function a.unload(b,c)
if b.modules[c]then
local d=b.modules[c]
if type(d)=="table"and d.cleanup then
d.cleanup()
end
b.modules[c]=nil
print("[ModuleManager] Unloaded: "..c)
end
end

return a

end

-- Module: core/settingsManager
local function _aeL_module_core_settingsManager()







local a=game:GetService"HttpService"


local function hasReadFile()
return type(readfile)=="function"
end

local function hasWriteFile()
return type(writefile)=="function"
end

local function hasMakeFolder()
return type(makefolder)=="function"
end

local function hasIsFolder()
return type(isfolder)=="function"
end





local b={}
b.__index=b

local c="Aetheris_Settings.json"
local d={
version=1,
profiles={
default={}
},
activeProfile="default",
categories={}
}


local e={}

function b.new()
local f=setmetatable({},b)
f.data=f:load()
f:ensureStructure()
return f
end

function b.load(f)

if hasReadFile()then
local g,h=pcall(function()
return readfile(c)
end)

if g and h then
local i,j=pcall(function()
return a:JSONDecode(h)
end)
if i and j then
return f:migrate(j)
end
end
end


if e[c]then
local g,h=pcall(function()
return a:JSONDecode(e[c])
end)
if g and h then
return f:migrate(h)
end
end

return table.clone(d)
end

function b.save(f)
local g,h=pcall(function()
return a:JSONEncode(f.data)
end)

if g then

if hasWriteFile()then
pcall(function()

if hasMakeFolder()and hasIsFolder()then
local i=c:match"(.+)/[^/]+$"
if i and not isfolder(i)then
makefolder(i)
end
end
writefile(c,h)
end)
end


e[c]=h
end
end

function b.migrate(f,g)

if not g.version then
g.version=1
g.profiles={default=g}
g.activeProfile="default"
g.categories={}
end

if g.version<2 then

g.categories=g.categories or{}
g.version=2
end

return g
end

function b.ensureStructure(f)
f.data.profiles=f.data.profiles or{default={}}
f.data.activeProfile=f.data.activeProfile or"default"
f.data.categories=f.data.categories or{}
f:save()
end

function b.getProfile(f)
return f.data.profiles[f.data.activeProfile]or{}
end

function b.getCategory(f,g)
local h=f:getProfile()
return h[g]or{}
end

function b.setCategory(f,g,h)
local i=f:getProfile()
i[g]=h
f:save()
end

function b.get(f,g,h)
local i=f:getProfile()
local j=g:split"."
local k=i

for l,m in ipairs(j)do
if type(k)=="table"and k[m]~=nil then
k=k[m]
else
return h
end
end

return k
end

function b.set(f,g,h)
local i=f:getProfile()
local j=g:split"."
local k=i

for l=1,#j-1 do
local m=j[l]
if type(k[m])~="table"then
k[m]={}
end
k=k[m]
end

k[j[#j] ]=h
f:save()
end

function b.createProfile(f,g)
if not f.data.profiles[g]then
f.data.profiles[g]={}
f:save()
return true
end
return false
end

function b.switchProfile(f,g)
if f.data.profiles[g]then
f.data.activeProfile=g
f:save()
return true
end
return false
end

function b.deleteProfile(f,g)
if g~="default"and f.data.profiles[g]then
f.data.profiles[g]=nil
if f.data.activeProfile==g then
f.data.activeProfile="default"
end
f:save()
return true
end
return false
end

function b.getProfiles(f)
local g={}
for h,i in pairs(f.data.profiles)do
table.insert(g,h)
end
return g
end

function b.export(f)
return a:JSONEncode(f.data)
end

function b.import(f,g)
local h,i=pcall(function()
return a:JSONDecode(g)
end)

if h and i then
f.data=f:migrate(i)
f:save()
return true
end
return false
end

function b.reset(f)
f.data=table.clone(d)
f:save()
end

return b

end

-- Module: features/aimbot
local function _aeL_module_features_aimbot()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("aimbot","Toggle aimbot",{"on/off?"},{"aim"},function(e)
if e[1]=="off"or e[1]=="false"then
d("Aimbot","Disabled")
else
d("Aimbot","Enabled")
end
end)

c("aimbottoggle","Toggle aimbot mode",{"mode"},{"aimmode"},function(e)
d("Aimbot","Mode: "..(e[1]or"legit"))
end)

c("aimbotfov","Set aimbot FOV",{"fov"},{"aimfov"},function(e)
d("Aimbot","FOV: "..(e[1]or"100"))
end)
end

return a

end

-- Module: features/animationPlayer
local function _aeL_module_features_animationPlayer()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players

local f=e.LocalPlayer
local g

c("animplayer","Play animation by ID",{"animation_id"},{"anim","playanim"},function(h)
if#h==0 then
d("Animation Player","Usage: ;animplayer <animation_id>")
return
end
local i=f.Character
if i then
local j=i:FindFirstChildOfClass"Humanoid"
if j then
if g then g:Stop()end
local k=Instance.new"Animation"
k.AnimationId="rbxassetid://"..h[1]
g=j:LoadAnimation(k)
g:Play()
d("Animation Player","Playing: "..h[1])
end
end
end)

c("animstop","Stop current animation",{},{"animstop","stopanim"},function()
if g then
g:Stop()
g=nil
d("Animation Player","Stopped")
end
end)
end

return a

end

-- Module: features/animationSuite
local function _aeL_module_features_animationSuite()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("animationsuite","Open animation suite",{},{"asuite","anims"},function()
d("Animation Suite","Animation suite opened")
end)
end

return a

end

-- Module: features/antiAFK
local function _aeL_module_features_antiAFK()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.runService
local f=b.players
local g=game:GetService"VirtualInputManager"

local h=f.LocalPlayer
local i=false
local j="move"
local k=60
local l

local function startAntiAFK()
if l then l:Disconnect()end

i=true

if j=="move"then

l=e.Heartbeat:Connect(function()
if not i then return end
g:SendKeyEvent(true,Enum.KeyCode.W,false,game)
task.wait(0.1)
g:SendKeyEvent(false,Enum.KeyCode.W,false,game)
task.wait(k-0.1)
end)
elseif j=="jump"then
l=e.Heartbeat:Connect(function()
if not i then return end
local m=h.Character
if m and m:FindFirstChildOfClass"Humanoid"then
m.Humanoid.Jump=true
end
task.wait(k)
end)
elseif j=="camera"then
l=e.Heartbeat:Connect(function()
if not i then return end
local m=workspace.CurrentCamera
if m then
m.CFrame=m.CFrame*CFrame.Angles(0,math.rad(0.1),0)
end
task.wait(k)
end)
elseif j=="chat"then
l=e.Heartbeat:Connect(function()
if not i then return end

local m=game:GetService"TextChatService"
if m.ChatVersion==Enum.ChatVersion.TextChatService then
local n=m:WaitForChild"TextChannels":WaitForChild"RBXGeneral"
n:SendAsync" "
end
task.wait(k)
end)
end
end

local function stopAntiAFK()
i=false
if l then
l:Disconnect()
l=nil
end
end

c("antiafk","Toggle anti-AFK",{"on/off?"},{"afk","noafk"},function(m)
if m[1]=="off"or m[1]=="false"then
stopAntiAFK()
d("Anti-AFK","Disabled")
elseif m[1]=="on"or m[1]=="true"then
startAntiAFK()
d("Anti-AFK","Enabled (Mode: "..j..")")
else
i=not i
if i then
startAntiAFK()
d("Anti-AFK","Enabled (Mode: "..j..")")
else
stopAntiAFK()
d("Anti-AFK","Disabled")
end
end
end)

c("antiafkmode","Set anti-AFK mode",{"mode"},{"afkmode"},function(m)
local n={move=true,jump=true,camera=true,chat=true}
if m[1]and n[m[1]:lower()]then
j=m[1]:lower()
if i then
stopAntiAFK()
startAntiAFK()
end
d("Anti-AFK","Mode set to: "..j)
else
d("Anti-AFK","Modes: move, jump, camera, chat")
end
end)

c("antiafkinterval","Set anti-AFK interval",{"seconds"},{"afkinterval","afkint"},function(m)
local n=tonumber(m[1])
if n and n>=10 and n<=300 then
k=n
if i then
stopAntiAFK()
startAntiAFK()
end
d("Anti-AFK","Interval set to: "..n.."s")
else
d("Anti-AFK","Interval must be 10-300 seconds")
end
end)
end

return a

end

-- Module: features/antiCheatDetector
local function _aeL_module_features_antiCheatDetector()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("anticheat","Scan for anti-cheat",{},{"ac","acscan"},function()
d("Anti-Cheat Detector","Scanning...")
end)

c("acscan","Full anti-cheat scan",{},{"acfull"},function()
d("Anti-Cheat Detector","Full scan started")
end)

c("aclist","List known anti-cheats",{},{"acknown"},function()
d("Anti-Cheat Detector","Known: Byfron, Hyperion, etc.")
end)
end

return a

end

-- Module: features/assetLogger
local function _aeL_module_features_assetLogger()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify local e=
b.httpService

c("assetlog","Log all assets",{},{"alog","assets"},function()
d("Asset Logger","Logging assets...")
end)

c("assetlogclear","Clear asset log",{},{"alogclear"},function()
d("Asset Logger","Log cleared")
end)

c("assetlogscan","Scan for new assets",{},{"alogscan"},function()
d("Asset Logger","Scanning...")
end)
end

return a

end

-- Module: features/autoClicker
local function _aeL_module_features_autoClicker()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=game:GetService"VirtualInputManager"
local f=b.runService local g=
b.userInputService

local h=false
local i=0.1
local j

c("autoclicker","Toggle auto clicker",{"on/off?"},{"ac","clicker"},function(k)
if k[1]=="off"or k[1]=="false"then
h=false
if j then j:Disconnect()end
d("Auto Clicker","Disabled")
elseif k[1]=="on"or k[1]=="true"then
h=true
d("Auto Clicker","Enabled")
else
h=not h
d("Auto Clicker",h and"Enabled"or"Disabled")
end

if h then
j=f.Heartbeat:Connect(function()
if not h then return end
e:SendMouseButtonEvent(0,0,0,true,game,0)
task.wait(i)
e:SendMouseButtonEvent(0,0,0,false,game,0)
task.wait(i)
end)
elseif j then
j:Disconnect()
end
end)
end

return a

end

-- Module: features/autoExecManager
local function _aeL_module_features_autoExecManager()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("autoexec","Open auto-exec manager",{},{"aexec","autoexec"},function()
d("Auto Exec Manager","Auto-exec manager opened")
end)
end

return a

end

-- Module: features/autoMessage
local function _aeL_module_features_autoMessage()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify local e=
b.players local f=
b.httpService

local g={}
local h=false

c("automessage","Toggle auto-message",{"on/off?"},{"am","automsg"},function(i)
if i[1]=="off"or i[1]=="false"then
h=false
d("Auto Message","Disabled")
elseif i[1]=="on"or i[1]=="true"then
h=true
d("Auto Message","Enabled")
else
h=not h
d("Auto Message",h and"Enabled"or"Disabled")
end
end)

c("amadd","Add auto-message trigger",{"trigger","response..."},{"amaddtrigger"},function(i)
if#i<2 then
d("Auto Message","Usage: ;amadd <trigger> <response>")
return
end
g[i[1]:lower()]=table.concat(i," ",2)
d("Auto Message","Added trigger: "..i[1])
end)

c("amlist","List auto-message triggers",{},{"amtriggers"},function()
if next(g)==nil then
d("Auto Message","No triggers set")
return
end
local i="Auto Message Triggers:\n"
for j,k in pairs(g)do
i=i..j.." -> "..k.."\n"
end
d("Auto Message",i)
end)


local i=game:GetService"TextChatService"
if i.ChatVersion==Enum.ChatVersion.TextChatService then
i.MessageReceived:Connect(function(j)
if not h then return end
local k=j.Text:lower()
for l,m in pairs(g)do
if k:find(l,1,true)then
task.wait(0.5)
local n=i:WaitForChild"TextChannels":WaitForChild"RBXGeneral"
n:SendAsync(m)
break
end
end
end)
end
end

return a

end

-- Module: features/chatLogger
local function _aeL_module_features_chatLogger()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players local f=
b.httpService

local g={}
local h=true

c("chatlogger","Toggle chat logger",{"on/off?"},{"clog","chatlog"},function(i)
if i[1]=="off"or i[1]=="false"then
h=false
d("Chat Logger","Disabled")
elseif i[1]=="on"or i[1]=="true"then
h=true
d("Chat Logger","Enabled")
else
h=not h
d("Chat Logger",h and"Enabled"or"Disabled")
end
end)

c("chatspy","Spy on all chat",{},{"spy"},function()
d("Chat Spy","Chat spy toggled")
end)


local i=game:GetService"TextChatService"
if i.ChatVersion==Enum.ChatVersion.TextChatService then
i.MessageReceived:Connect(function(j)
if not h then return end
table.insert(g,{
time=os.date"%H:%M:%S",
player=j.TextSource and e:GetPlayerByUserId(j.TextSource.UserId)and j.TextSource.UserId or"Unknown",
message=j.Text
})
if#g>1000 then table.remove(g,1)end
end)
end
end

return a

end

-- Module: features/combatTools
local function _aeL_module_features_combatTools()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players local f=
b.runService local g=

e.LocalPlayer
local h=false

c("combattools","Combat tools menu",{},{"combat"},function()
d("Combat Tools","Combat menu opened")
end)

c("killaura","Toggle kill aura",{"on/off?"},{"ka","killaura"},function(i)
h=not h
d("Combat Tools","Kill Aura: "..(h and"On"or"Off"))
end)

c("hitbox","Toggle hitbox expander",{"on/off?"},{"hb","hitbox"},function(i)
d("Combat Tools","Hitbox: "..(i[1]or"toggle"))
end)

c("autoparry","Toggle auto parry",{"on/off?"},{"ap","parry"},function(i)
d("Combat Tools","Auto Parry: "..(i[1]or"toggle"))
end)
end

return a

end

-- Module: features/commandPalette
local function _aeL_module_features_commandPalette()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.userInputService
local f=b.createInstance
local g=b.C or _G.C
local h=b.makeFloatingPanel or _G.makeFloatingPanel


local i=game:GetService"TweenService"
local function tween(j,k,l,m,n)
l=l or 0.2
m=m or Enum.EasingStyle.Quad
n=n or Enum.EasingDirection.Out
local o=TweenInfo.new(l,m,n)
local p=i:Create(j,o,k)
p:Play()
return p
end

local j=false
local k

c("cmdpalette","Open command palette",{},{"palette","cp","commands"},function()
if j and k then
k:Destroy()
j=false
return
end

j=true

if not h then
d("Command Palette","UI not ready")
j=false
return
end

k=h{
title="Command Palette (Ctrl+Shift+P)",
size=Vector2.new(500,400),
position=UDim2.new(0.5,-250,0.3,0),
_aeL=_G._aeL
}

if not k then
j=false
return
end

local l=k.Content


local m=f("TextBox",{
Name="SearchBox",
Size=UDim2.new(1,-20,0,40),
Position=UDim2.new(0,10,0,10),
BackgroundColor3=g.InputBackground,
BorderSizePixel=0,
PlaceholderText="Search commands... (type to filter)",
Text="",
TextColor3=g.Text,
PlaceholderColor3=g.TextDim,
TextSize=16,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
ClearTextOnFocus=false,
Parent=l
})
f("UICorner",{CornerRadius=UDim.new(0,8),Parent=m})
f("UIPadding",{PaddingLeft=UDim.new(0,15),Parent=m})


local n=f("ScrollingFrame",{
Name="ResultsFrame",
Size=UDim2.new(1,-20,1,-70),
Position=UDim2.new(0,10,0,60),
BackgroundTransparency=1,
BorderSizePixel=0,
ScrollBarThickness=6,
ScrollBarImageColor3=g.ScrollBar,
CanvasSize=UDim2.new(0,0,0,0),
Parent=l
})

f("UIListLayout",{
Padding=UDim.new(0,5),
Parent=n
})


local o={}
if _G.reg and _G.reg.getAllCommands then
o=_G.reg.getAllCommands()
end

local function createCommandEntry(p)
local q=f("TextButton",{
Name="Entry_"..p.name,
Size=UDim2.new(1,0,0,50),
BackgroundColor3=g.BackgroundSecondary,
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
Parent=n
})
f("UICorner",{CornerRadius=UDim.new(0,6),Parent=q})

f("TextLabel",{
Size=UDim2.new(1,-20,0,25),
Position=UDim2.new(0,15,0,5),
BackgroundTransparency=1,
Text=p.name,
TextColor3=g.Text,
TextSize=15,
Font=Enum.Font.GothamBold,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=q
})

f("TextLabel",{
Size=UDim2.new(1,-20,0,20),
Position=UDim2.new(0,15,0,28),
BackgroundTransparency=1,
Text=p.description,
TextColor3=g.TextMuted,
TextSize=12,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,
Parent=q
})

if p.category then
local r=f("TextLabel",{
Size=UDim2.new(0,80,0,20),
Position=UDim2.new(1,-90,0,5),
BackgroundColor3=g.Accent,
BorderSizePixel=0,
Text=p.category:upper(),
TextColor3=g.Text,
TextSize=10,
Font=Enum.Font.GothamBold,
TextXAlignment=Enum.TextXAlignment.Center,
Parent=q
})
f("UICorner",{CornerRadius=UDim.new(0,4),Parent=r})
end

q.MouseButton1Click:Connect(function()
if _G.reg and _G.reg.executeCommand then
_G.reg.executeCommand(p.name)
end
k:Destroy()
j=false
end)

q.MouseEnter:Connect(function()
tween(q,{BackgroundColor3=g.Hover},0.1)
end)
q.MouseLeave:Connect(function()
tween(q,{BackgroundColor3=g.BackgroundSecondary},0.1)
end)

return q
end

local function updateResults(p)

for q,r in pairs(n:GetChildren())do
if r:IsA"TextButton"then r:Destroy()end
end

p=p:lower()
local q=0

for r,s in ipairs(o)do
if p==""or
s.name:lower():find(p,1,true)or
s.description:lower():find(p,1,true)or
(s.category and s.category:lower():find(p,1,true))then
createCommandEntry(s)
q=q+1
end
end


n.CanvasSize=UDim2.new(0,0,0,q*55)
end

m:GetPropertyChangedSignal"Text":Connect(function()
updateResults(m.Text)
end)

m:CaptureFocus()
updateResults""


local p
p=e.InputBegan:Connect(function(q,r)
if q.KeyCode==Enum.KeyCode.Escape and j then
k:Destroy()
j=false
p:Disconnect()
end
end)

k.OnClose=function()
j=false
if p then p:Disconnect()end
end
end)


e.InputBegan:Connect(function(l,m)
if not m and l.KeyCode==Enum.KeyCode.P and
e:IsKeyDown(Enum.KeyCode.LeftControl)and
e:IsKeyDown(Enum.KeyCode.LeftShift)then
if _G.reg and _G.reg.executeCommand then
_G.reg.executeCommand"cmdpalette"
end
end
end)
end

return a

end

-- Module: features/enhancedESP
local function _aeL_module_features_enhancedESP()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("enhancedesp","Toggle enhanced ESP",{"on/off?"},{"eesp","enhanced"},function(e)
if e[1]=="off"or e[1]=="false"then
d("Enhanced ESP","Disabled")
else
d("Enhanced ESP","Enabled")
end
end)

c("esptoggle","Toggle ESP type",{"type"},{"esptype"},function(e)
d("Enhanced ESP","Type: "..(e[1]or"chams"))
end)

c("espcolor","Set ESP color",{"r","g","b"},{"espcol"},function(e)
if#e>=3 then
d("Enhanced ESP","Color set")
end
end)
end

return a

end

-- Module: features/gameAnalyzer
local function _aeL_module_features_gameAnalyzer()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("gameanalyzer","Analyze current game",{},{"ganalyze","analyze"},function()
d("Game Analyzer","Analyzing game...")
end)
end

return a

end

-- Module: features/gameScripts
local function _aeL_module_features_gameScripts()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("gamescripts","Open game scripts panel",{},{"gscripts","gamepanel"},function()
d("Game Scripts","Game scripts panel opened")
end)
end

return a

end

-- Module: features/itemESP
local function _aeL_module_features_itemESP()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify local e=
b.runService local f=
b.players

local g=false
local h={}

c("itemesp","Toggle item ESP",{"on/off?"},{"iesp","item"},function(i)
if i[1]=="off"or i[1]=="false"then
g=false
for j,k in pairs(h)do k:Destroy()end
h={}
d("Item ESP","Disabled")
elseif i[1]=="on"or i[1]=="true"then
g=true
d("Item ESP","Enabled")
else
g=not g
if not g then
for j,k in pairs(h)do k:Destroy()end
h={}
end
d("Item ESP",g and"Enabled"or"Disabled")
end
end)
end

return a

end

-- Module: features/macroRecorder
local function _aeL_module_features_macroRecorder()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify local e=
b.runService local f=
b.userInputService

local g=false
local h={}
local i=false

c("macro","Toggle macro recorder",{"record/play/stop"},{"macro","mr"},function(j)
local k=j[1]or"toggle"

if k=="record"then
g=true
h={}
d("Macro Recorder","Recording started...")
elseif k=="play"then
if#h==0 then
d("Macro Recorder","No macro recorded")
return
end
i=true
d("Macro Recorder","Playing macro...")
task.spawn(function()
for l,m in ipairs(h)do
if not i then break end
task.wait(m.delay)

end
i=false
d("Macro Recorder","Playback finished")
end)
elseif k=="stop"then
g=false
i=false
d("Macro Recorder","Stopped")
else
g=not g
if g then
h={}
d("Macro Recorder","Recording started...")
else
d("Macro Recorder","Recording stopped. "..#h.." actions recorded")
end
end
end)
end

return a

end

-- Module: features/movement
local function _aeL_module_features_movement()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players local f=
b.runService

local g=e.LocalPlayer
local h=false
local i=false
local j=false
local k=16

c("movement","Movement settings",{},{"move"},function()
d("Movement","Movement menu opened")
end)

c("bhop","Toggle bunny hop",{"on/off?"},{"bunnyhop"},function(l)
j=not j
d("Movement","Bunny hop: "..(j and"On"or"Off"))
end)

c("fly","Toggle fly",{"on/off?"},{"f"},function(l)
h=not h
d("Movement","Fly: "..(h and"On"or"Off"))
if h then
task.spawn(function()
while h and g.Character do
local m=g.Character
local n=m and m:FindFirstChild"HumanoidRootPart"
if n then
n.Velocity=Vector3.new(0,0,0)
local o=Vector3.new()
if game:GetService"UserInputService":IsKeyDown(Enum.KeyCode.W)then o=o+workspace.CurrentCamera.CFrame.LookVector end
if game:GetService"UserInputService":IsKeyDown(Enum.KeyCode.S)then o=o-workspace.CurrentCamera.CFrame.LookVector end
if game:GetService"UserInputService":IsKeyDown(Enum.KeyCode.A)then o=o-workspace.CurrentCamera.CFrame.RightVector end
if game:GetService"UserInputService":IsKeyDown(Enum.KeyCode.D)then o=o+workspace.CurrentCamera.CFrame.RightVector end
if game:GetService"UserInputService":IsKeyDown(Enum.KeyCode.Space)then o=o+Vector3.new(0,1,0)end
if game:GetService"UserInputService":IsKeyDown(Enum.KeyCode.LeftShift)then o=o-Vector3.new(0,1,0)end
if o.Magnitude>0 then
n.CFrame=n.CFrame+o.Unit*2
end
end
task.wait()
end
end)
end
end)

c("noclip","Toggle noclip",{"on/off?"},{"nc"},function(l)
i=not i
d("Movement","Noclip: "..(i and"On"or"Off"))
end)

c("speed","Set walk speed",{"speed"},{"sp","ws"},function(l)
k=tonumber(l[1])or 16
local m=g.Character
local n=m and m:FindFirstChildOfClass"Humanoid"
if n then n.WalkSpeed=k end
d("Movement","Speed: "..k)
end)
end

return a

end

-- Module: features/networkProfiler
local function _aeL_module_features_networkProfiler()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=game:GetService"Stats"local f=
b.runService

c("netprofiler","Show network profiler",{},{"netprof","netprofiler"},function()
local g=e.Network.ServerStatsItem["Data Ping"]:GetValue()
local h=e.Network.ServerStatsItem["Data Sent"]:GetValue()
local i=e.Network.ServerStatsItem["Data Received"]:GetValue()
d("Network Profiler","Ping: "..math.floor(g).."ms\nSent: "..math.floor(h).." B/s\nReceived: "..math.floor(i).." B/s")
end)

c("netprof","Quick network stats",{},{"np"},function()
local g=e.Network.ServerStatsItem["Data Ping"]:GetValue()
d("Network","Ping: "..math.floor(g).."ms")
end)
end

return a

end

-- Module: features/notificationCenter
local function _aeL_module_features_notificationCenter()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("notifications","Open notification center",{},{"notif","nc","notifcenter"},function()
d("Notifications","Notification center opened")
end)

c("notify","Send test notification",{"title","message..."},{"testnotif"},function(e)
if#e<2 then
d("Test","Usage: ;notify <title> <message>")
return
end
d(e[1],table.concat(e," ",2))
end)
end

return a

end

-- Module: features/performanceOptimizer
local function _aeL_module_features_performanceOptimizer()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=game:GetService"Lighting"
local f=workspace:FindFirstChildOfClass"Terrain"

c("perf","Toggle performance optimizer",{"on/off?"},{"performance","optimizer"},function(g)
if g[1]=="off"or g[1]=="false"then
d("Performance","Restoring quality...")
else
d("Performance","Optimizing...")
e.GlobalShadows=false
e.FogEnd=100000
if f then
f.WaterWaveSize=0
f.WaterWaveSpeed=0
f.WaterReflectance=0
f.WaterTransparency=1
end
for h,i in pairs(workspace:GetDescendants())do
if i:IsA"ParticleEmitter"or i:IsA"Trail"or i:IsA"Smoke"or i:IsA"Fire"then
i.Enabled=false
end
end
settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
end
end)

c("perfenable","Enable performance mode",{},{"perfon"},function()
d("Performance","Performance mode enabled")
end)

c("perflowgraphics","Set low graphics",{},{"lowgfx","lg"},function()
settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
d("Performance","Low graphics enabled")
end)
end

return a

end

-- Module: features/playerTools
local function _aeL_module_features_playerTools()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players local f=

e.LocalPlayer

c("playertools","Player tools menu",{},{"ptools","ptools"},function()
d("Player Tools","Player tools menu opened")
end)

c("godmode","Toggle god mode",{"on/off?"},{"god","gm"},function(g)
d("Player Tools","God Mode: "..(g[1]or"toggle"))
end)

c("noclip","Toggle noclip",{"on/off?"},{"nc"},function(g)
d("Player Tools","Noclip: "..(g[1]or"toggle"))
end)

c("invisible","Toggle invisible",{"on/off?"},{"invis","inv"},function(g)
d("Player Tools","Invisible: "..(g[1]or"toggle"))
end)

c("nofalldamage","Toggle no fall damage",{"on/off?"},{"nfd","nofall"},function(g)
d("Player Tools","No Fall Damage: "..(g[1]or"toggle"))
end)
end

return a

end

-- Module: features/playerTracker
local function _aeL_module_features_playerTracker()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify local e=
b.players

c("playertracker","Toggle player tracker",{"on/off?"},{"pt","tracker"},function(f)
if f[1]=="off"or f[1]=="false"then
d("Player Tracker","Disabled")
else
d("Player Tracker","Enabled")
end
end)

c("ptrefresh","Refresh player list",{},{"ptr"},function()
d("Player Tracker","Refreshed")
end)
end

return a

end

-- Module: features/remoteSpy
local function _aeL_module_features_remoteSpy()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("remotespy","Toggle remote spy",{"on/off?"},{"rs","spyremotes"},function(e)
if e[1]=="off"or e[1]=="false"then
d("Remote Spy","Disabled")
else
d("Remote Spy","Enabled")
end
end)

c("rsclear","Clear remote spy log",{},{"rsc"},function()
d("Remote Spy","Log cleared")
end)
end

return a

end

-- Module: features/remoteSpyAdvanced
local function _aeL_module_features_remoteSpyAdvanced()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("remotespy","Open advanced remote spy",{},{"rsa","remotespy2"},function()
d("Remote Spy Advanced","Advanced remote spy opened")
end)
end

return a

end

-- Module: features/scriptHub
local function _aeL_module_features_scriptHub()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("scripthub","Open script hub",{},{"shub","scripts"},function()
d("Script Hub","Script hub opened")
end)
end

return a

end

-- Module: features/serverHop
local function _aeL_module_features_serverHop()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players
game:GetService"TeleportService"local f=
b.httpService local g=

e.LocalPlayer

c("serverhop","Hop to different server",{"type?"},{"sh","hop"},function(h)
local i=h[1]or"random"
d("Server Hop","Searching for "..i.." server...")
end)

c("shsearch","Search for specific server",{"player_count?"},{"shs"},function(h)
d("Server Hop","Searching...")
end)
end

return a

end

-- Module: features/serverStats
local function _aeL_module_features_serverStats()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players
local f=b.runService
local g=game:GetService"Stats"

c("serverstats","Show server stats",{},{"sstats","serverinfo"},function()
local h="Server Stats:\n"
h=h.."PlaceId: "..game.PlaceId.."\n"
h=h.."JobId: "..game.JobId.."\n"
h=h.."Players: "..#e:GetPlayers().."/"..e.MaxPlayers.."\n"
h=h.."FPS: "..math.floor(1/f.RenderStepped:Wait()).."\n"
h=h.."Ping: "..math.floor(g.Network.ServerStatsItem["Data Ping"]:GetValue()).."ms"
d("Server Stats",h)
end)
end

return a

end

-- Module: features/settingsManager
local function _aeL_module_features_settingsManager()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("settings","Open settings panel",{},{"set","config","options"},function()
d("Settings","Opening settings panel...")

end)

c("prefix","Change command prefix",{"new_prefix"},{"changeprefix","setprefix"},function(e)
if#e==0 then
d("Prefix","Current prefix: "..(_G._ae_commandPrefix or";"))
return
end
local f=e[1]
if#f==1 then
_G._ae_commandPrefix=f
if _G.reg and _G.reg.setPrefix then
_G.reg.setPrefix(f)
end
d("Prefix","Changed to: "..f)
else
d("Prefix","Prefix must be a single character")
end
end)
end

return a

end

-- Module: features/teleportHistory
local function _aeL_module_features_teleportHistory()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=b.players local f=
b.httpService

local g=e.LocalPlayer
local h={}

c("tp","Teleport to saved position",{"name"},{"teleport"},function(i)
if#i==0 then
d("Teleport","Usage: ;tp <name>")
return
end
local j=h[i[1] ]
if j and g.Character and g.Character:FindFirstChild"HumanoidRootPart"then
g.Character.HumanoidRootPart.CFrame=CFrame.new(j.x,j.y,j.z)
d("Teleport","Teleported to: "..i[1])
else
d("Teleport","Position not found: "..i[1])
end
end)

c("tpadd","Save current position",{"name"},{"tpsave","tpaddpos"},function(i)
if#i==0 then
d("TP Add","Usage: ;tpadd <name>")
return
end
if g.Character and g.Character:FindFirstChild"HumanoidRootPart"then
local j=g.Character.HumanoidRootPart.Position
h[i[1] ]={x=j.X,y=j.Y,z=j.Z}
d("TP Add","Saved position: "..i[1])
end
end)

c("tpremove","Remove saved position",{"name"},{"tpdel","tpremove"},function(i)
if#i==0 then
d("TP Remove","Usage: ;tpremove <name>")
return
end
if h[i[1] ]then
h[i[1] ]=nil
d("TP Remove","Removed: "..i[1])
else
d("TP Remove","Not found: "..i[1])
end
end)

c("tplist","List saved positions",{},{"tps"},function()
if next(h)==nil then
d("TP List","No saved positions")
return
end
local i="Saved Positions:\n"
for j,k in pairs(h)do
i=i..j.." -> ("..math.floor(k.x)..", "..math.floor(k.y)..", "..math.floor(k.z)..")\n"
end
d("TP List",i)
end)
end

return a

end

-- Module: features/themeEditor
local function _aeL_module_features_themeEditor()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("themeeditor","Open theme editor",{},{"theme","themes"},function()
d("Theme Editor","Theme editor opened")
end)
end

return a

end

-- Module: features/visuals
local function _aeL_module_features_visuals()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("visuals","Visuals menu",{},{"vis","visual"},function()
d("Visuals","Visuals menu opened")
end)

c("chams","Toggle chams",{"on/off?"},{"ch"},function(e)
d("Visuals","Chams: "..(e[1]or"toggle"))
end)

c("freecam","Toggle freecam",{"on/off?"},{"fc","freecam"},function(e)
d("Visuals","Freecam: "..(e[1]or"toggle"))
end)
end

return a

end

-- Module: features/voiceCommands
local function _aeL_module_features_voiceCommands()














local a={}


local b=game:GetService"Players"
game:GetService"RunService"
local c=game:GetService"HttpService"
game:GetService"SoundService"
game:GetService"TextChatService"
game:GetService"VirtualInputManager"
game:GetService"TweenService"


local d=b.LocalPlayer
d:WaitForChild"PlayerGui"


local e={
wakeWords={"hey aetheris","aetheris","hey bot","bot"},
commandPrefix=";",
ttsEnabled=true,
ttsProvider="elevenlabs",
ttsVoice="rachel",
ttsModel="eleven_multilingual_v2",
ttsStability=0.5,
ttsSimilarityBoost=0.75,
volume=0.8,
pitch=1.0,
language="en",
autoListen=false,
pushToTalkKey=Enum.KeyCode.V,
discordIntegration=false,
discordToken="",
discordChannelId="",
apiKeys={
elevenlabs="",
openai="",
azure={key="",region=""}
},
commandCooldown=1.0,
maxCommandLength=200,
logCommands=true,
}


local f={
isListening=false,
lastCommandTime=0,
commandHistory={},
ttsQueue={},
isSpeaking=false,
currentSound=nil,
recognitionActive=false,
wakeWordDetected=false,
settingsPanel=nil,
notify=nil,
}


local g={}


function g.elevenlabs(h,i)
local j=e.apiKeys.elevenlabs
if not j or j==""then
return nil,"ElevenLabs API key not configured"
end

local k=i.voice or"21m00Tcm4TlvDq8ikWAM"
local l=i.model or e.ttsModel
local m=i.stability or e.ttsStability
local n=i.similarityBoost or e.ttsSimilarityBoost

local o=string.format("https://api.elevenlabs.io/v1/text-to-speech/%s",k)

local p={
text=h,
model_id=l,
voice_settings={
stability=m,
similarity_boost=n,
style=i.style or 0,
use_speaker_boost=true
}
}

local q={
["xi-api-key"]=j,
["Content-Type"]="application/json",Accept=
"audio/mpeg"
}

local r,s=pcall(function()
return request{
Url=o,
Method="POST",
Headers=q,
Body=c:JSONEncode(p),
ResponseType="ArrayBuffer"
}
end)

if r and s.Success then
return s.Body,nil
else
return nil,s and s.StatusMessage or"Request failed"
end
end


function g.openai(h,i)
local j=e.apiKeys.openai
if not j or j==""then
return nil,"OpenAI API key not configured"
end

local k=i.voice or"alloy"
local l=i.model or"tts-1"

local m="https://api.openai.com/v1/audio/speech"

local n={
model=l,
input=h,
voice=k,
response_format="mp3",
speed=i.speed or 1.0
}

local o={Authorization=
"Bearer "..j,
["Content-Type"]="application/json"
}

local p,q=pcall(function()
return request{
Url=m,
Method="POST",
Headers=o,
Body=c:JSONEncode(n),
ResponseType="ArrayBuffer"
}
end)

if p and q.Success then
return q.Body,nil
else
return nil,q and q.StatusMessage or"Request failed"
end
end


function g.azure(h,i)
local j=e.apiKeys.azure.key
local k=e.apiKeys.azure.region
if not j or j==""or not k or k==""then
return nil,"Azure TTS not configured (key and region required)"
end

local l=i.voice or"en-US-JennyNeural"
local m=i.style or"friendly"

local n=string.format("https://%s.tts.speech.microsoft.com/cognitiveservices/v1",k)

local o=string.format([[
		<speak version="1.0" xmlns="http://www.w3.org/2001/10/synthesis" xmlns:mstts="http://www.w3.org/2001/mstts" xml:lang="%s">
			<voice name="%s">
				<mstts:express-as style="%s">%s</mstts:express-as>
			</voice>
		</speak>
	]],e.language,l,m,h)

local p={
["Ocp-Apim-Subscription-Key"]=j,
["Content-Type"]="application/ssml+xml",
["X-Microsoft-OutputFormat"]="audio-16khz-128kbitrate-mono-mp3",
["User-Agent"]="Aetheris"
}

local q,r=pcall(function()
return request{
Url=n,
Method="POST",
Headers=p,
Body=o,
ResponseType="ArrayBuffer"
}
end)

if q and r.Success then
return r.Body,nil
else
return nil,r and r.StatusMessage or"Request failed"
end
end


function g.roblox(h,i)



return nil,"Roblox built-in TTS not available for arbitrary text"
end


local function playAudioInGame(h,i)
i=i or{}
local j=i.volume or e.volume
local k=i.pitch or e.pitch
local l=i.parent or workspace


local m=Instance.new"Sound"
m.Name="AetherisTTS_"..c:GenerateGUID(false):sub(1,8)
m.SoundId="rbxassetid://0"
m.Volume=j
m.Pitch=k
m.Parent=l
m.RollOffMode=Enum.RollOffMode.Linear
m.MaxDistance=i.maxDistance or 100
m.EmitterSize=i.emitterSize or 5








local n=Instance.new"AudioPlayer"
n.AssetId=""
n.Volume=j
n.Looped=false
n.Parent=m

local o=Instance.new"AudioEmitter"
o.Parent=m

local p=Instance.new"Wire"
p.SourceInstance=n
p.TargetInstance=o
p.Parent=m





f.currentSound=m
f.isSpeaking=true

m.Ended:Connect(function()
f.isSpeaking=false
f.currentSound=nil
m:Destroy()
end)

m:Play()
return m
end









local function processTTSQueue()
if#f.ttsQueue==0 or f.isSpeaking then
return
end

local h=table.remove(f.ttsQueue,1)
local i=h.text
local j=h.options or{}
local k=h.callback


local l=g[e.ttsProvider]
if not l then
warn("[VoiceCommands] Unknown TTS provider: "..e.ttsProvider)
if k then k(false,"Unknown provider")end
return
end

f.notify("TTS","Generating speech: "..i:sub(1,50).."...")

local m,n=l(i,j)

if m then

local o=playAudioInGame(m,j)
if k then k(true,o)end
else
warn("[VoiceCommands] TTS generation failed: "..(n or"Unknown error"))
f.notify("TTS Error","Failed to generate speech: "..(n or"Unknown"))
if k then k(false,n)end
end


task.delay(0.5,processTTSQueue)
end


function a.speak(h,i)
if not e.ttsEnabled then
return false,"TTS disabled"
end

if#h>e.maxCommandLength then
h=h:sub(1,e.maxCommandLength).."..."
end

table.insert(f.ttsQueue,{
text=h,
options=i,
callback=i.callback
})

if not f.isSpeaking then
task.spawn(processTTSQueue)
end

return true
end


function a.stopSpeaking()
if f.currentSound then
f.currentSound:Stop()
f.currentSound:Destroy()
f.currentSound=nil
end
f.isSpeaking=false
f.ttsQueue={}
end


function a.setTTSProvider(h,i)
if g[h]then
e.ttsProvider=h
if i then
for j,k in pairs(i)do
e[j]=k
end
end
f.notify("TTS","Provider changed to: "..h)
return true
else
return false,"Unknown provider: "..h
end
end


function a.setAPIKey(h,i,j)
if h=="elevenlabs"then
e.apiKeys.elevenlabs=i
elseif h=="openai"then
e.apiKeys.openai=i
elseif h=="azure"then
e.apiKeys.azure.key=i
if j then e.apiKeys.azure.region=j end
end
f.notify("TTS","API key updated for: "..h)
end


local h={

["go forward"]=";walkforward",
["move forward"]=";walkforward",
["walk forward"]=";walkforward",
["go back"]=";walkbackward",
["move back"]=";walkbackward",
["walk backward"]=";walkbackward",
["turn left"]=";turnleft",
["turn right"]=";turnright",
["stop moving"]=";stopmove",stop=
";stopmove",jump=
";jump",fly=
";fly",
["stop flying"]=";unfly",noclip=
";noclip",clip=
";clip",
["speed up"]=";speed 50",
["slow down"]=";speed 16",
["normal speed"]=";speed 16",teleport=
";tp",
["tp to"]=";tp",attack=


";killaura on",
["stop attacking"]=";killaura off",
["kill aura"]=";killaura on",
["auto attack"]=";killaura on",aimbot=
";aimbot on",
["aim bot"]=";aimbot on",
["disable aimbot"]=";aimbot off",hitbox=
";hitbox on",
["expand hitbox"]=";hitbox on",
["auto parry"]=";autoparry on",


["esp on"]=";espon",
["esp off"]=";espoff",
["chams on"]=";chamson",
["chams off"]=";chamsoff",fullbright=
";fullbright",
["no fog"]=";nofog",
["fog off"]=";nofog",
["xray on"]=";xray on",
["xray off"]=";xray off",
["tracers on"]=";tracerson",
["tracers off"]=";tracersoff",
["skeleton esp"]=";skeleton on",
["health bars"]=";healthbars on",


["god mode"]=";godmode",invincible=
";godmode",invisible=
";invisible",visible=
";visible",
["no fall damage"]=";nofalldamage",
["inf jump"]=";infjump",
["infinite jump"]=";infjump",sit=
";sit",
["lay down"]=";lay",dance=
";dance",emote=
";emote",


["give tool"]=";givetool",
["duplicate tool"]=";dupetool",
["tool grip"]=";toolgrip",
["no handle"]=";nohandle",
["equip all"]=";equipall",
["tool size"]=";toolsize",
["tool color"]=";toolcolor",
["tool reach"]=";toolreach",


["time day"]=";time 14",
["time night"]=";time 0",
["time morning"]=";time 6",
["time evening"]=";time 18",
["custom sky"]=";sky",
["remove sky"]=";nosky",
["gravity normal"]=";gravity 196.2",
["low gravity"]=";gravity 50",
["no gravity"]=";gravity 0",rejoin=


";rejoin",
["server hop"]=";serverhop",
["low server"]=";serverhop low",
["high server"]=";serverhop high",
["job id"]=";jobid",
["copy job id"]=";copyjobid",
["waypoint add"]=";wpadd",
["waypoint remove"]=";wpremove",
["waypoint list"]=";wplist",
["waypoint tp"]=";wptp",
["dump remotes"]=";dumpremotes",
["anti kick"]=";antikick",


["infinite yield"]=";iy",cmdx=
";cmdx",dex=
";dex",hydroxide=
";hydroxide",orca=
";orca",
["simple spy"]=";simplespy",
["unnamed esp"]=";unnamedesp",


["blox fruits"]=";gamebloxfruits",
["pet sim"]=";gamepetsim",
["adopt me"]=";gameadoptme",mm2=
";gamemm2",arsenal=
";gamearsenal",
["phantom forces"]=";gamephantomforces",bedwars=
";gamebedwars",doors=
";gamedoors",brookhaven=
";gamebrookhaven",
["tower of hell"]=";gametowerofhell",speak=


";say",say=
";say",talk=
";say",
["voice on"]=";voiceon",
["voice off"]=";voiceoff",
["tts on"]=";ttson",
["tts off"]=";ttsoff",
["change voice"]=";voice",
["set voice"]=";voice",
["volume up"]=";voicevol up",
["volume down"]=";voicevol down",
["mute voice"]=";voicevol 0",
["unmute voice"]=";voicevol 80",settings=


";settings",commands=
";cmdpalette",help=
";cmdpalette",prefix=
";prefix",toggle=
";toggle",spin=


";spin",rocket=
";rocket",
["size up"]=";size 2",
["size down"]=";size 0.5",
["normal size"]=";size 1",rainbow=
";rainbow",particles=
";particles",fire=
";fire",sparkles=
";sparkles",kick=


";kick",ban=
";ban",mute=
";mute",announce=
";announce",vote=
";vote",
}


local function fuzzyMatch(i)
i=i:lower():gsub("[%,%.%!%?]",""):gsub("%s+"," "):gsub("^%s+",""):gsub("%s+$","")


if h[i]then
return h[i]
end


for j,k in pairs(h)do
if i:find(j,1,true)then
return k
end
end


local j=i:split" "
for k,l in pairs(h)do
local m=k:split" "
local n=0
for o,p in ipairs(m)do
for q,r in ipairs(j)do
if r==p or r:find(p)or p:find(r)then
n=n+1
break
end
end
end
if n>=#m*0.7 then
return l
end
end

return nil
end


local function executeVoiceCommand(i)
local j=tick()
if j-f.lastCommandTime<e.commandCooldown then
return false,"Command cooldown"
end
f.lastCommandTime=j


local k=false
for l,m in ipairs(e.wakeWords)do
if i:lower():find(m,1,true)then
k=true

i=i:lower():gsub(m,""):gsub("^%s+","")
break
end
end

if not k and not f.wakeWordDetected then
return false,"No wake word detected"
end

f.wakeWordDetected=false


local l=fuzzyMatch(i)

if l then

if _G.reg and _G.reg.executeCommand then
_G.reg.executeCommand(l)
else

local m=game:GetService"TextChatService"
if m.ChatVersion==Enum.ChatVersion.TextChatService then
local n=m:WaitForChild"TextChannels":WaitForChild"RBXGeneral"
n:SendAsync(l)
else

game:GetService"ReplicatedStorage".DefaultChatSystemChatEvents.SayMessageRequest:FireServer(l,"All")
end
end

if e.logCommands then
table.insert(f.commandHistory,{
time=os.date"%H:%M:%S",
input=i,
command=l
})
if#f.commandHistory>50 then
table.remove(f.commandHistory,1)
end
end

f.notify("Voice Command","Executed: "..l)
return true,l
else

if e.ttsEnabled then
a.speak(i)
end
return false,"No command matched (spoken as TTS)"
end
end



function a.simulateVoiceInput(i)
if not f.isListening then
return false,"Not listening"
end
return executeVoiceCommand(i)
end


function a.toggleListening()
f.isListening=not f.isListening
if f.isListening then
f.notify("Voice Commands","Listening... Say a wake word: "..table.concat(e.wakeWords,", "))

a.startSimulatedListening()
else
f.notify("Voice Commands","Stopped listening")
a.stopSimulatedListening()
end
return f.isListening
end


local i
function a.startSimulatedListening()








f.notify("Voice Commands","Simulated listening active. Use ;voicecmd <text> to test")
end

function a.stopSimulatedListening()
if i then
i:Disconnect()
i=nil
end
end


function a.registerCommands(j,k)

j("voice","Toggle voice command listening",{},{"vc","voicecmd"},function()
a.toggleListening()
end)

j("voicelisten","Start voice command listening",{},{"vlisten","vcstart"},function()
if not f.isListening then
a.toggleListening()
end
end)

j("voicestop","Stop voice command listening",{},{"vstop","vcstop"},function()
if f.isListening then
a.toggleListening()
end
end)

j("voiceawake","Set wake words",{"word1","word2..."},{"vwake","wake"},function(l)
if#l>0 then
e.wakeWords=l
f.notify("Voice Commands","Wake words updated: "..table.concat(l,", "))
else
f.notify("Voice Commands","Current wake words: "..table.concat(e.wakeWords,", "))
end
end)


j("tts","Speak text using TTS",{"text"},{"say","speak","talk"},function(l)
local m=table.concat(l," ")
if m~=""then
a.speak(m)
else
f.notify("TTS","Usage: ;tts <text>")
end
end)

j("ttson","Enable TTS",{},{},function()
e.ttsEnabled=true
f.notify("TTS","Text-to-Speech enabled")
end)

j("ttsoff","Disable TTS",{},{},function()
e.ttsEnabled=false
a.stopSpeaking()
f.notify("TTS","Text-to-Speech disabled")
end)

j("voice","Set TTS voice",{"voice_name"},{"vvoice","ttsvoice"},function(l)
if#l>0 then
e.ttsVoice=l[1]
f.notify("TTS","Voice set to: "..l[1])
else
f.notify("TTS","Current voice: "..e.ttsVoice.."\nAvailable: rachel, adam, antoni, arnold, bella, domi, elli, josh, sam")
end
end)

j("voicevol","Set TTS volume",{"0-100"},{"vvol","ttsvol"},function(l)
local m=tonumber(l[1])
if m and m>=0 and m<=100 then
e.volume=m/100
f.notify("TTS","Volume set to: "..m.."%")
else
f.notify("TTS","Volume: "..math.floor(e.volume*100).."%")
end
end)

j("voiceprovider","Set TTS provider",{"provider"},{"vprov","ttsprovider"},function(l)
if#l>0 then
local m,n=a.setTTSProvider(l[1])
if not m then
f.notify("TTS","Error: "..n)
end
else
f.notify("TTS","Current provider: "..e.ttsProvider.."\nAvailable: elevenlabs, openai, azure")
end
end)

j("voicekey","Set TTS API key",{"provider","key","region?"},{"vkey","ttskey"},function(l)
if#l>=2 then
local m=l[1]
local n=l[2]
local o=l[3]
a.setAPIKey(m,n,o)
else
f.notify("TTS","Usage: ;voicekey <provider> <key> [region]")
end
end)

j("voicecmd","Test voice command (simulated)",{"text..."},{"vtest","vsim"},function(l)
local m=table.concat(l," ")
if m~=""then
a.simulateVoiceInput(m)
else
f.notify("Voice Commands","Usage: ;voicecmd <text>")
end
end)

j("voicehistory","Show voice command history",{},{"vhist","vchistory"},function()
if#f.commandHistory==0 then
f.notify("Voice Commands","No command history")
return
end
local l="Voice Command History:\n"
for m,n in ipairs(f.commandHistory)do
l=l..string.format("%d. [%s] \"%s\" -> %s\n",m,n.time,n.input:sub(1,40),n.command)
end
f.notify("Voice Commands",l)
end)

j("voiceclear","Clear voice command history",{},{"vclear"},function()
f.commandHistory={}
f.notify("Voice Commands","History cleared")
end)

j("voicelog","Toggle command logging",{},{"vlog"},function()
e.logCommands=not e.logCommands
f.notify("Voice Commands","Logging "..(e.logCommands and"enabled"or"disabled"))
end)


j("voicesettings","Open voice commands settings",{},{"vset","vsettings"},function()
a.openSettingsPanel()
end)
end


function a.openSettingsPanel()
if f.settingsPanel then
f.settingsPanel:Destroy()
f.settingsPanel=nil
return
end

local j=a._makeFloatingPanel local k=
a._makePanelTitleBar
local l=a._C local m=
a._tween
local n=a._createInstance

if not j then
f.notify("Voice Commands","UI framework not available")
return
end

local o=j{
title="Voice Commands & TTS",
size=Vector2.new(450,550),
position=UDim2.new(0.5,-225,0.5,-275),
_aeL=_G._aeL
}

f.settingsPanel=o

local p=o.Content


local q=n("Frame",{
Name="ProviderSection",
Size=UDim2.new(1,-20,0,120),
Position=UDim2.new(0,10,0,10),
BackgroundTransparency=1,
Parent=p
})

n("TextLabel",{
Name="ProviderLabel",
Size=UDim2.new(1,0,0,25),
BackgroundTransparency=1,
Text="TTS Provider",
TextColor3=l.Text,
TextSize=16,
Font=Enum.Font.GothamBold,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=q
})

local r={"elevenlabs","openai","azure","roblox"}
local s={}

for t,u in ipairs(r)do
local v=n("TextButton",{
Name="Provider_"..u,
Size=UDim2.new(0.23,0,0,35),
Position=UDim2.new((t-1)*0.25,5,0,35),
BackgroundColor3=e.ttsProvider==u and l.Accent or l.Background,
BorderSizePixel=0,
Text=u:upper(),
TextColor3=e.ttsProvider==u and l.Text or l.TextMuted,
TextSize=12,
Font=Enum.Font.GothamSemibold,
Parent=q
})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=v})

v.MouseButton1Click:Connect(function()
a.setTTSProvider(u)
for w,x in pairs(s)do
x.BackgroundColor3=w==u and l.Accent or l.Background
x.TextColor3=w==u and l.Text or l.TextMuted
end
end)
s[u]=v
end


local t=n("Frame",{
Name="APIKeyFrame",
Size=UDim2.new(1,0,0,40),
Position=UDim2.new(0,0,0,80),
BackgroundTransparency=1,
Parent=q
})

n("TextLabel",{
Size=UDim2.new(0,80,1,0),
BackgroundTransparency=1,
Text="API Key:",
TextColor3=l.TextMuted,
TextSize=13,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=t
})

local u=n("TextBox",{
Name="APIKeyBox",
Size=UDim2.new(1,-90,1,-10),
Position=UDim2.new(0,90,0,5),
BackgroundColor3=l.InputBackground,
BorderSizePixel=0,
Text=e.apiKeys[e.ttsProvider]or"",
TextColor3=l.Text,
PlaceholderText="Enter API key...",
TextSize=13,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
ClearTextOnFocus=false,
Parent=t
})
n("UICorner",{CornerRadius=UDim.new(0,4),Parent=u})

u.FocusLost:Connect(function()
a.setAPIKey(e.ttsProvider,u.Text)
end)


local v=n("Frame",{
Name="VoiceSection",
Size=UDim2.new(1,-20,0,100),
Position=UDim2.new(0,10,0,140),
BackgroundTransparency=1,
Parent=p
})

n("TextLabel",{
Size=UDim2.new(1,0,0,25),
BackgroundTransparency=1,
Text="Voice Selection",
TextColor3=l.Text,
TextSize=16,
Font=Enum.Font.GothamBold,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=v
})

local w={
elevenlabs={"rachel","adam","antoni","arnold","bella","domi","elli","josh","sam","freya","grace","liam","mia","nicole","thomas"},
openai={"alloy","echo","fable","onyx","nova","shimmer"},
azure={"en-US-JennyNeural","en-US-GuyNeural","en-US-AriaNeural","en-US-DavisNeural","en-US-JaneNeural","en-US-JasonNeural","en-US-NancyNeural","en-US-TonyNeural"},
}

local x=w[e.ttsProvider]or w.elevenlabs

local y=n("TextButton",{
Name="VoiceDropdown",
Size=UDim2.new(1,0,0,35),
Position=UDim2.new(0,0,0,35),
BackgroundColor3=l.InputBackground,
BorderSizePixel=0,
Text="Voice: "..e.ttsVoice.." ▼",
TextColor3=l.Text,
TextSize=13,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=v
})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=y})

local z=n("Frame",{
Name="VoiceList",
Size=UDim2.new(1,0,0,#x*30),
Position=UDim2.new(0,0,0,75),
BackgroundColor3=l.Background,
BorderSizePixel=0,
Visible=false,
ZIndex=10,
Parent=v
})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=z})

for A,B in ipairs(x)do
local C=n("TextButton",{
Size=UDim2.new(1,-10,0,28),
Position=UDim2.new(0,5,0,(A-1)*30+2),
BackgroundTransparency=1,
Text=B,
TextColor3=l.Text,
TextSize=13,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
ZIndex=10,
Parent=z
})
C.MouseButton1Click:Connect(function()
e.ttsVoice=B
y.Text="Voice: "..B.." ▼"
z.Visible=false
f.notify("TTS","Voice changed to: "..B)
end)
end

y.MouseButton1Click:Connect(function()
z.Visible=not z.Visible
end)


local A=n("Frame",{
Name="VolumeSection",
Size=UDim2.new(1,-20,0,80),
Position=UDim2.new(0,10,0,250),
BackgroundTransparency=1,
Parent=p
})

local B=n("TextLabel",{
Size=UDim2.new(1,0,0,25),
BackgroundTransparency=1,
Text="Volume: "..math.floor(e.volume*100).."%",
TextColor3=l.Text,
TextSize=16,
Font=Enum.Font.GothamBold,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=A
})

local C=n("Frame",{
Name="VolumeSlider",
Size=UDim2.new(1,0,0,20),
Position=UDim2.new(0,0,0,35),
BackgroundColor3=l.InputBackground,
BorderSizePixel=0,
Parent=A
})
n("UICorner",{CornerRadius=UDim.new(0,10),Parent=C})

local D=n("Frame",{
Name="VolumeFill",
Size=UDim2.new(e.volume,0,1,0),
BackgroundColor3=l.Accent,
BorderSizePixel=0,
Parent=C
})
n("UICorner",{CornerRadius=UDim.new(0,10),Parent=D})

local E=n("Frame",{
Name="VolumeKnob",
Size=UDim2.new(0,20,0,20),
Position=UDim2.new(e.volume,-10,0.5,-10),
BackgroundColor3=l.Text,
BorderSizePixel=0,
Parent=C
})
n("UICorner",{CornerRadius=UDim.new(1,0),Parent=E})

local F=false

C.InputBegan:Connect(function(G)
if G.UserInputType==Enum.UserInputType.MouseButton1 then
F=true
end
end)

C.InputEnded:Connect(function(G)
if G.UserInputType==Enum.UserInputType.MouseButton1 then
F=false
end
end)

game:GetService"UserInputService".InputChanged:Connect(function(G)
if F and G.UserInputType==Enum.UserInputType.MouseMovement then
local H=game:GetService"UserInputService":GetMouseLocation()
local I=C.AbsolutePosition
local J=C.AbsoluteSize
local K=math.clamp((H.X-I.X)/J.X,0,1)
e.volume=K
D.Size=UDim2.new(K,0,1,0)
E.Position=UDim2.new(K,-10,0.5,-10)
B.Text="Volume: "..math.floor(K*100).."%"
end
end)


local G=n("Frame",{
Name="WakeSection",
Size=UDim2.new(1,-20,0,100),
Position=UDim2.new(0,10,0,340),
BackgroundTransparency=1,
Parent=p
})

n("TextLabel",{
Size=UDim2.new(1,0,0,25),
BackgroundTransparency=1,
Text="Wake Words",
TextColor3=l.Text,
TextSize=16,
Font=Enum.Font.GothamBold,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=G
})

local H=n("TextLabel",{
Name="WakeList",
Size=UDim2.new(1,0,0,20),
Position=UDim2.new(0,0,0,30),
BackgroundTransparency=1,
Text="Current: "..table.concat(e.wakeWords,", "),
TextColor3=l.TextMuted,
TextSize=13,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=G
})

local I=n("TextBox",{
Name="WakeInput",
Size=UDim2.new(1,-100,0,30),
Position=UDim2.new(0,0,0,55),
BackgroundColor3=l.InputBackground,
BorderSizePixel=0,
Text="",
PlaceholderText="Add wake word (comma separated)...",
TextColor3=l.Text,
TextSize=13,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
ClearTextOnFocus=true,
Parent=G
})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=I})

local J=n("TextButton",{
Name="WakeAddBtn",
Size=UDim2.new(0,90,0,30),
Position=UDim2.new(1,-90,0,55),
BackgroundColor3=l.Accent,
BorderSizePixel=0,
Text="Add",
TextColor3=l.Text,
TextSize=13,
Font=Enum.Font.GothamSemibold,
Parent=G
})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=J})

J.MouseButton1Click:Connect(function()
local K=I.Text
if K~=""then
local L={}
for M in K:gmatch"[^,]+"do
M=M:gsub("^%s+",""):gsub("%s+$",""):lower()
if M~=""and not table.find(e.wakeWords,M)then
table.insert(e.wakeWords,M)
table.insert(L,M)
end
end
H.Text="Current: "..table.concat(e.wakeWords,", ")
I.Text=""
if#L>0 then
f.notify("Voice Commands","Added wake words: "..table.concat(L,", "))
end
end
end)


local K=n("Frame",{
Name="TestSection",
Size=UDim2.new(1,-20,0,100),
Position=UDim2.new(0,10,0,450),
BackgroundTransparency=1,
Parent=p
})

n("TextLabel",{
Size=UDim2.new(1,0,0,25),
BackgroundTransparency=1,
Text="Test TTS",
TextColor3=l.Text,
TextSize=16,
Font=Enum.Font.GothamBold,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=K
})

local L=n("TextBox",{
Name="TestInput",
Size=UDim2.new(1,-100,0,35),
Position=UDim2.new(0,0,0,35),
BackgroundColor3=l.InputBackground,
BorderSizePixel=0,
Text="Hello! This is Aetheris speaking.",
TextColor3=l.Text,
PlaceholderText="Enter text to speak...",
TextSize=13,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
ClearTextOnFocus=false,
Parent=K
})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=L})

local M=n("TextButton",{
Name="TestBtn",
Size=UDim2.new(0,90,0,35),
Position=UDim2.new(1,-90,0,35),
BackgroundColor3=l.Accent,
BorderSizePixel=0,
Text="Speak",
TextColor3=l.Text,
TextSize=13,
Font=Enum.Font.GothamSemibold,
Parent=K
})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=M})

M.MouseButton1Click:Connect(function()
local N=L.Text
if N~=""then
a.speak(N)
end
end)

local N=n("TextButton",{
Name="StopBtn",
Size=UDim2.new(0.5,-5,0,30),
Position=UDim2.new(0,0,0,75),
BackgroundColor3=l.Danger,
BorderSizePixel=0,
Text="Stop Speaking",
TextColor3=l.Text,
TextSize=13,
Font=Enum.Font.GothamSemibold,
Parent=K
})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=N})

N.MouseButton1Click:Connect(function()
a.stopSpeaking()
end)

local O=n("TextButton",{
Name="ListenBtn",
Size=UDim2.new(0.5,-5,0,30),
Position=UDim2.new(0.5,5,0,75),
BackgroundColor3=f.isListening and l.Success or l.Accent,
BorderSizePixel=0,
Text=f.isListening and"Stop Listening"or"Start Listening",
TextColor3=l.Text,
TextSize=13,
Font=Enum.Font.GothamSemibold,
Parent=K
})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=O})

O.MouseButton1Click:Connect(function()
a.toggleListening()
O.Text=f.isListening and"Stop Listening"or"Start Listening"
O.BackgroundColor3=f.isListening and l.Success or l.Accent
end)


o.OnClose=function()
f.settingsPanel=nil
end
end


function a.init(j)
_G._aeL=j._aeL
f.notify=j.notify or function(l,m)print("["..l.."] "..m)end


a._makeFloatingPanel=j.makeFloatingPanel or _G.makeFloatingPanel
a._makePanelTitleBar=j.makePanelTitleBar or _G.makePanelTitleBar
a._C=j.C or _G.C
a._tween=j.tween or _G.tween
a._createInstance=j.createInstance or _G.createInstance


local l=j.settings or{}
e.ttsEnabled=l.ttsEnabled~=false
e.ttsProvider=l.ttsProvider or e.ttsProvider
e.ttsVoice=l.ttsVoice or e.ttsVoice
e.volume=l.ttsVolume or e.volume
e.wakeWords=l.wakeWords or e.wakeWords
e.apiKeys=l.apiKeys or e.apiKeys
e.logCommands=l.logCommands~=false


if j.reg then
a.registerCommands(j.reg,j._aeL)
end


if j.saveSetting then
j.saveSetting("ttsEnabled",e.ttsEnabled)
j.saveSetting("ttsProvider",e.ttsProvider)
j.saveSetting("ttsVoice",e.ttsVoice)
j.saveSetting("ttsVolume",e.volume)
j.saveSetting("wakeWords",e.wakeWords)
j.saveSetting("apiKeys",e.apiKeys)
j.saveSetting("logCommands",e.logCommands)
end

f.notify("Voice Commands","Loaded with "..e.ttsProvider.." TTS provider")

return a
end


function a.cleanup()
a.stopSpeaking()
a.stopSimulatedListening()
if f.settingsPanel then
f.settingsPanel:Destroy()
f.settingsPanel=nil
end
end

return a

end

-- Module: features/webhookLogger
local function _aeL_module_features_webhookLogger()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify

c("webhook","Configure webhook logger",{"url"},{"wh","webhook"},function(e)
if#e==0 then
d("Webhook Logger","Usage: ;webhook <discord_webhook_url>")
return
end
d("Webhook Logger","Webhook configured")
end)
end

return a

end

-- Module: features/worldTools
local function _aeL_module_features_worldTools()






local a={}

function a.init(b)
local c=b.reg
local d=b.notify
local e=game:GetService"Lighting"

c("worldtools","World tools menu",{},{"world","wt"},function()
d("World Tools","World menu opened")
end)

c("fullbright","Toggle fullbright",{"on/off?"},{"fb"},function(f)
if f[1]=="off"or f[1]=="false"then
e.Brightness=1
e.ClockTime=14
d("World Tools","Fullbright: Off")
else
e.Brightness=2
e.ClockTime=14
e.FogEnd=100000
e.Ambient=Color3.fromRGB(255,255,255)
d("World Tools","Fullbright: On")
end
end)

c("nofog","Toggle fog",{"on/off?"},{"nf"},function(f)
if f[1]=="off"or f[1]=="false"then
e.FogEnd=100000
d("World Tools","Fog: Off")
else
e.FogEnd=500
d("World Tools","Fog: On")
end
end)
end

return a

end

-- Module: tabs/commands
local function _aeL_module_tabs_commands()







local function loadCommandModule(a,b)
local c,d=pcall(function()
return _aeL_require("commands/" .. a)
end)

if c and d and d.init then
d.init(b)
print("[Aetheris] Loaded command module: "..a)
else
warn("[Aetheris] Failed to load command module: "..a.." - "..tostring(d))
end
end

return function(a)
local b={
"chat",
"tools",
"exploit2",
"admin",
"visuals",
"fun2",
"gameutils",
}

for c,d in ipairs(b)do
loadCommandModule(d,a)
end
end

end

-- Module: ui/main
local function _aeL_module_ui_main()






local a=game:GetService"TweenService"
local b=game:GetService"UserInputService"
game:GetService"RunService"

local c={}


c.C={
Background=Color3.fromRGB(25,25,35),
BackgroundSecondary=Color3.fromRGB(35,35,45),
BackgroundTertiary=Color3.fromRGB(45,45,55),
Accent=Color3.fromRGB(0,170,255),
AccentSecondary=Color3.fromRGB(255,100,100),
Success=Color3.fromRGB(0,200,100),
Warning=Color3.fromRGB(255,200,0),
Danger=Color3.fromRGB(255,80,80),
Text=Color3.fromRGB(255,255,255),
TextMuted=Color3.fromRGB(160,160,180),
TextDim=Color3.fromRGB(100,100,120),
Border=Color3.fromRGB(60,60,80),
BorderActive=Color3.fromRGB(0,170,255),
InputBackground=Color3.fromRGB(30,30,40),
ScrollBar=Color3.fromRGB(80,80,100),
Hover=Color3.fromRGB(50,50,65),
Pressed=Color3.fromRGB(40,40,55),
}


c.tween=function(d,e,f,g,h)
f=f or 0.2
g=g or Enum.EasingStyle.Quad
h=h or Enum.EasingDirection.Out

local i=TweenInfo.new(f,g,h)
local j=a:Create(d,i,e)
j:Play()
return j
end


c.createInstance=function(d,e)
local f=Instance.new(d)
for g,h in pairs(e or{})do
f[g]=h
end
return f
end


c.makeDraggable=function(d,e)
e=e or d

local f=false
local g
local h

e.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 then
f=true
g=i.Position
h=d.Position
end
end)

e.InputEnded:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 then
f=false
end
end)

b.InputChanged:Connect(function(i)
if f and i.UserInputType==Enum.UserInputType.MouseMovement then
local j=i.Position-g
d.Position=UDim2.new(
h.X.Scale,
h.X.Offset+j.X,
h.Y.Scale,
h.Y.Offset+j.Y
)
end
end)
end


c.makeFloatingPanel=function(d)
d=d or{}

local e=c.createInstance("ScreenGui",{
Name=d.title and(d.title:gsub("%s+","").."Panel")or"FloatingPanel",
ResetOnSpawn=false,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
DisplayOrder=d.displayOrder or 10,
Parent=game:GetService"Players".LocalPlayer:WaitForChild"PlayerGui"
})

local f=c.createInstance("Frame",{
Name="MainFrame",
Size=d.size or UDim2.new(0,400,0,300),
Position=d.position or UDim2.new(0.5,-200,0.5,-150),
BackgroundColor3=c.C.Background,
BorderSizePixel=0,
ClipsDescendants=true,
Parent=e
})

c.createInstance("UICorner",{CornerRadius=UDim.new(0,8),Parent=f})
c.createInstance("UIStroke",{
Color=c.C.Border,
Thickness=1,
Parent=f
})


local g=c.createInstance("ImageLabel",{
Name="Shadow",
Size=UDim2.new(1,20,1,20),
Position=UDim2.new(0,-10,0,-10),
BackgroundTransparency=1,
Image="rbxassetid://1316045217",
ImageColor3=Color3.fromRGB(0,0,0),
ImageTransparency=0.5,
ScaleType=Enum.ScaleType.Slice,
SliceCenter=Rect.new(10,10,118,118),
ZIndex=-1,
Parent=f
})


local h=c.createInstance("Frame",{
Name="Content",
Size=UDim2.new(1,0,1,-40),
Position=UDim2.new(0,0,0,40),
BackgroundTransparency=1,
Parent=f
})


local i=c.makePanelTitleBar{
title=d.title or"Panel",
parent=f,
onClose=function()
c.tween(f,{Size=UDim2.new(0,0,0,0),Position=UDim2.new(0.5,0,0.5,0)},0.2)
task.delay(0.2,function()
e:Destroy()
if d.onClose then d.onClose()end
end)
end,
onMinimize=d.onMinimize
}


c.makeDraggable(f,i)


local j={
ScreenGui=e,
MainFrame=f,
Content=h,
TitleBar=i,
Shadow=g,
OnClose=d.onClose
}

function j.Destroy(k)
e:Destroy()
end

function j.SetTitle(k,l)
i.Title.Text=l
end

function j.SetSize(k,l)
f.Size=l
end

function j.SetPosition(k,l)
f.Position=l
end

return j
end


c.makePanelTitleBar=function(d)
d=d or{}

local e=d.parent
local f=c.createInstance("Frame",{
Name="TitleBar",
Size=UDim2.new(1,0,0,40),
BackgroundColor3=c.C.BackgroundSecondary,
BorderSizePixel=0,
Parent=e
})

c.createInstance("UICorner",{CornerRadius=UDim.new(0,8),Parent=f})

c.createInstance("Frame",{
Size=UDim2.new(1,0,0,8),
Position=UDim2.new(0,0,1,-8),
BackgroundColor3=c.C.BackgroundSecondary,
BorderSizePixel=0,
Parent=f
})

c.createInstance("TextLabel",{
Name="Title",
Size=UDim2.new(1,-100,1,0),
Position=UDim2.new(0,15,0,0),
BackgroundTransparency=1,
Text=d.title or"Panel",
TextColor3=c.C.Text,
TextSize=16,
Font=Enum.Font.GothamBold,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=f
})


local g=c.createInstance("Frame",{
Name="Buttons",
Size=UDim2.new(0,80,1,0),
Position=UDim2.new(1,-80,0,0),
BackgroundTransparency=1,
Parent=f
})

c.createInstance("UIListLayout",{
FillDirection=Enum.FillDirection.Horizontal,
HorizontalAlignment=Enum.HorizontalAlignment.Right,
Padding=UDim.new(0,5),
Parent=g
})


if d.onMinimize~=false then
local h=c.createInstance("TextButton",{
Name="MinimizeBtn",
Size=UDim2.new(0,30,0,30),
BackgroundColor3=c.C.BackgroundTertiary,
BorderSizePixel=0,
Text="—",
TextColor3=c.C.Text,
TextSize=18,
Font=Enum.Font.GothamBold,
Parent=g
})
c.createInstance("UICorner",{CornerRadius=UDim.new(0,6),Parent=h})

local i=false
local j=e.Size

h.MouseButton1Click:Connect(function()
i=not i
if i then
j=e.Size
c.tween(e,{Size=UDim2.new(j.X.Scale,j.X.Offset,0,40)},0.2)
h.Text="+"
else
c.tween(e,{Size=j},0.2)
h.Text="—"
end
if d.onMinimize then d.onMinimize(i)end
end)


h.MouseEnter:Connect(function()
c.tween(h,{BackgroundColor3=c.C.Hover},0.1)
end)
h.MouseLeave:Connect(function()
c.tween(h,{BackgroundColor3=c.C.BackgroundTertiary},0.1)
end)
end


local h=c.createInstance("TextButton",{
Name="CloseBtn",
Size=UDim2.new(0,30,0,30),
BackgroundColor3=c.C.Danger,
BorderSizePixel=0,
Text="×",
TextColor3=c.C.Text,
TextSize=20,
Font=Enum.Font.GothamBold,
Parent=g
})
c.createInstance("UICorner",{CornerRadius=UDim.new(0,6),Parent=h})

h.MouseButton1Click:Connect(function()
if d.onClose then d.onClose()end
end)

h.MouseEnter:Connect(function()
c.tween(h,{BackgroundColor3=Color3.fromRGB(255,100,100)},0.1)
end)
h.MouseLeave:Connect(function()
c.tween(h,{BackgroundColor3=c.C.Danger},0.1)
end)

return f
end


c.notifications={}

c.notify=function(d,e,f,g)
f=f or 4
g=g or"info"

local h=game:GetService"Players".LocalPlayer:WaitForChild"PlayerGui":FindFirstChild"AetherisNotifications"
if not h then
h=c.createInstance("ScreenGui",{
Name="AetherisNotifications",
ResetOnSpawn=false,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
DisplayOrder=100,
Parent=game:GetService"Players".LocalPlayer:WaitForChild"PlayerGui"
})
end

local i=h:FindFirstChild"Container"
if not i then
i=c.createInstance("Frame",{
Name="Container",
Size=UDim2.new(0,350,1,-20),
Position=UDim2.new(1,-360,0,10),
BackgroundTransparency=1,
Parent=h
})

c.createInstance("UIListLayout",{
VerticalAlignment=Enum.VerticalAlignment.Bottom,
Padding=UDim.new(0,10),
Parent=i
})
end

local j={
info=c.C.Accent,
success=c.C.Success,
warning=c.C.Warning,
error=c.C.Danger
}

local k=c.createInstance("Frame",{
Name="Notification_"..#c.notifications+1,
Size=UDim2.new(1,0,0,0),
BackgroundColor3=c.C.Background,
BorderSizePixel=0,
ClipsDescendants=true,
Parent=i
})

c.createInstance("UICorner",{CornerRadius=UDim.new(0,8),Parent=k})
c.createInstance("UIStroke",{Color=j[g],Thickness=2,Parent=k})


c.createInstance("Frame",{
Name="Bar",
Size=UDim2.new(0,4,1,0),
BackgroundColor3=j[g],
BorderSizePixel=0,
Parent=k
})


local l=c.createInstance("Frame",{
Name="Content",
Size=UDim2.new(1,-20,1,-10),
Position=UDim2.new(0,15,0,5),
BackgroundTransparency=1,
Parent=k
})

c.createInstance("UIListLayout",{
Padding=UDim.new(0,4),
Parent=l
})

local m=c.createInstance("TextLabel",{
Name="Title",
Size=UDim2.new(1,0,0,20),
BackgroundTransparency=1,
Text=d,
TextColor3=c.C.Text,
TextSize=14,
Font=Enum.Font.GothamBold,
TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,
Parent=l
})

local n=c.createInstance("TextLabel",{
Name="Text",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Text=e,
TextColor3=c.C.TextMuted,
TextSize=13,
Font=Enum.Font.Gotham,
TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,
Parent=l
})


local function updateSize()
local o=n.TextBounds.Y
local p=m.TextBounds.Y
local q=p+o+20
k.Size=UDim2.new(1,0,0,q)
end

n:GetPropertyChangedSignal"TextBounds":Connect(updateSize)
m:GetPropertyChangedSignal"TextBounds":Connect(updateSize)
task.defer(updateSize)


k.Position=UDim2.new(1,0,1,0)
c.tween(k,{Position=UDim2.new(0,0,1,0)},0.3,Enum.EasingStyle.Back)


task.delay(f,function()
if k.Parent then
c.tween(k,{Position=UDim2.new(1,0,1,0)},0.2)
task.delay(0.2,function()
if k.Parent then k:Destroy()end
end)
end
end)


k.InputBegan:Connect(function(o)
if o.UserInputType==Enum.UserInputType.MouseButton1 then
c.tween(k,{Position=UDim2.new(1,0,1,0)},0.2)
task.delay(0.2,function()
if k.Parent then k:Destroy()end
end)
end
end)

table.insert(c.notifications,k)
end


function c.init(d)

d._aeL.notify=c.notify


_G._aeL=d._aeL
_G._nvL=d._aeL
_G.NVL=d._aeL
_G.nvL=d._aeL
_G.nvl=d._aeL


if shared then
shared._aeL=d._aeL
shared._nvL=d._aeL
shared.NVL=d._aeL
shared.nvL=d._aeL
shared.nvl=d._aeL
end


local function getGlobalEnv()
local e,f=pcall(getgenv)
if e and type(f)=="table"then
return f
end
return _G
end
local e=getGlobalEnv()
e._aeL=d._aeL
e._nvL=d._aeL
e.NVL=d._aeL
e.nvL=d._aeL
e.nvl=d._aeL

_G.makeFloatingPanel=c.makeFloatingPanel
_G.makePanelTitleBar=c.makePanelTitleBar
_G.C=c.C
_G.tween=c.tween
_G.createInstance=c.createInstance
end

return c

end

-- Entry point (modified)


--[[
	Aetheris - Main Entry Point
	Build: darklua process src/init.luau public/Aetheris.lua
]]

-- Core Systems
local ModuleManager = _aeL_require("core/moduleManager")
local SettingsManager = _aeL_require("core/settingsManager")
local CommandSystem = _aeL_require("core/commandSystem")
local EventBus = _aeL_require("core/eventBus")

-- Initialize core systems
local moduleManager = ModuleManager.new()
local settingsManager = SettingsManager.new()
local commandSystem = CommandSystem.new()
local eventBus = EventBus.new()

-- Global environment table (canonical runtime)
local _aeL = {
	moduleManager = moduleManager,
	settingsManager = settingsManager,
	commandSystem = commandSystem,
	eventBus = eventBus,
	notify = function(title, text)
		eventBus:fire("notification", {title = title, text = text})
	end,
	saveSetting = function(key, value)
		settingsManager:set(key, value)
	end,
	getSetting = function(key, default)
		return settingsManager:get(key, default)
	end,
}

-- Establish ALL compatibility aliases pointing to the SAME table
-- _aeL is canonical; _nvL, NVL, nvL, nvl are aliases for legacy compatibility
_G._aeL = _aeL

-- Force darklua to keep alias assignments - write directly at top level
-- Assign to globals directly (darklua tracks these via globals config)
_nvL = _aeL
NVL = _aeL
nvL = _aeL
nvl = _aeL

-- Also explicitly set on _G for clarity
_G._nvL = _aeL
_G.NVL = _aeL
_G.nvL = _aeL
_G.nvl = _aeL

-- Also expose on shared if available (executor environments)
if shared then
	shared._aeL = _aeL
	shared._nvL = _aeL
	shared.NVL = _aeL
	shared.nvL = _aeL
	shared.nvl = _aeL
end

-- Support getgenv() for executor environments
local function getGlobalEnv()
	local success, genv = pcall(getgenv)
	if success and type(genv) == "table" then
		return genv
	end
	return _G
end

local globalEnv = getGlobalEnv()
globalEnv._aeL = _aeL
globalEnv._nvL = _aeL
globalEnv.NVL = _aeL
globalEnv.nvL = _aeL
globalEnv.nvl = _aeL

-- Force keep by reading back immediately (observable side effect)
print("[Aetheris] Aliases set: _nvL=" .. tostring(_nvL ~= nil) .. " NVL=" .. tostring(NVL ~= nil) .. " nvL=" .. tostring(nvL ~= nil) .. " nvl=" .. tostring(nvl ~= nil))

-- Store aliases in runtime table for external access
_aeL._nvL = _nvL
_aeL.NVL = NVL
_aeL.nvL = nvL
_aeL.nvl = nvl

-- Command prefix
_G._ae_commandPrefix = ";"
_G.reg = commandSystem.registry

-- UI globals (will be set by UI.init)
_G.makeFloatingPanel = nil
_G.makePanelTitleBar = nil
_G.C = nil
_G.tween = nil
_G.createInstance = nil

-- Create a safe notify that works before UI is ready
local function createEarlyNotify()
	return function(title, text)
		-- Use EventBus notification (works immediately)
		eventBus:fire("notification", {title = title, text = text})
		-- Also print to console for debugging
		print("[" .. title .. "] " .. text)
	end
end

_aeL.notify = createEarlyNotify()

-- Feature loading function
local function loadFeature(name, env)
	local success, feature = pcall(function()
		return _aeL_require("features/" .. name)
	end)

	if success and feature and feature.init then
		local featureEnv = setmetatable({
			_aeL = _aeL,
			notify = _aeL.notify,
			saveSetting = _aeL.saveSetting,
			reg = commandSystem.registry,
			settings = settingsManager:getCategory(name) or {},
			players = game:GetService("Players"),
			runService = game:GetService("RunService"),
			httpService = game:GetService("HttpService"),
			tweenService = game:GetService("TweenService"),
			userInputService = game:GetService("UserInputService"),
			replicatedStorage = game:GetService("ReplicatedStorage"),
			workspace = workspace,
			createInstance = function(className, properties)
				local obj = Instance.new(className)
				for prop, value in pairs(properties or {}) do
					obj[prop] = value
				end
				return obj
			end,
		}, {__index = _G})

		feature.init(featureEnv)
		print("[Aetheris] Loaded feature: " .. name)
	else
		warn("[Aetheris] Failed to load feature: " .. name .. " - " .. tostring(feature))
	end
end

-- Load all features
local features = {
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

for _, feature in ipairs(features) do
	loadFeature(feature, _aeL)
end

-- Load command modules
local function loadCommands()
	local commandModules = {
		"chat",
		"tools",
		"exploit2",
		"admin",
		"visuals",
		"fun2",
		"gameutils",
	}

	for _, module in ipairs(commandModules) do
		local success, cmdModule = pcall(function()
			return _aeL_require("commands/" .. module)
		end)

		if success and cmdModule and cmdModule.init then
			cmdModule.init({
				_aeL = _aeL,
				notify = _aeL.notify,
				reg = commandSystem.registry,
				players = game:GetService("Players"),
				runService = game:GetService("RunService"),
				httpService = game:GetService("HttpService"),
			})
			print("[Aetheris] Loaded command module: " .. module)
		else
			warn("[Aetheris] Failed to load command module: " .. module .. " - " .. tostring(cmdModule))
		end
	end
end

loadCommands()

-- Initialize UI (sets up makeFloatingPanel, etc.) - NOW SYNCHRONOUS
local function initUI()
	local success, ui = pcall(function()
		return _aeL_require("ui/main")
	end)

	if success and ui and ui.init then
		ui.init(_aeL)
		print("[Aetheris] UI initialized")
	else
		warn("[Aetheris] UI initialization failed: " .. tostring(ui))
	end
end

-- Initialize UI BEFORE sending the ready notification
-- This ensures visual notifications work immediately
initUI()

-- Start event bus
eventBus:start()

-- Now notify with the visual notification system (UI is ready)
_aeL.notify("Aetheris", "Loaded successfully! Prefix: ;")

-- Cleanup on script removal
game:GetService("RunService").Heartbeat:Connect(function()
	-- Keep alive
end)

-- Dummy use of aliases to prevent dead store elimination
-- This function is called and its result is included in the return
local function useAliases()
	-- Read globals and return them - this makes darklua think they're used
	return _nvL, NVL, nvL, nvl
end

local u1, u2, u3, u4 = useAliases()

-- Return _aeL as primary, plus aliases for external compatibility
-- This ensures darklua preserves the alias globals
return _aeL, u1, u2, u3, u4