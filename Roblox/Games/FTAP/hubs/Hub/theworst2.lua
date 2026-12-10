local players = game:GetService("Players")
local coreGui = game:GetService("CoreGui")
local lighting = game:GetService("Lighting")
local rbxAnalyticsService = game:GetService("RbxAnalyticsService")
local userInputService = game:GetService("UserInputService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local debris = game:GetService("Debris")
local starterGui = game:GetService("StarterGui")
local httpService = game:GetService("HttpService")
local tweenService = game:GetService("TweenService")
local teleportService = game:GetService("TeleportService")
local statsService = game:GetService("Stats")
local runService = game:GetService("RunService")
local textChatService = game:GetService("TextChatService")

local function httpGet(url)
  local ok, res = pcall(function()
    return game:HttpGet(url)
  end)
  if ok and type(res) == "string" and #res > 0 then
    return res
  end
  if request then
    ok, res = pcall(function()
      local r = request({ Url = url, Method = "GET" })
      return r and (r.Body or r.body)
    end)
    if ok and type(res) == "string" and #res > 0 then
      return res
    end
  end
  if syn and syn.request then
    ok, res = pcall(function()
      local r = syn.request({ Url = url, Method = "GET" })
      return r and (r.Body or r.body)
    end)
    if ok and type(res) == "string" and #res > 0 then
      return res
    end
  end
  error("[The Worst] HttpGet failed: " .. tostring(url))
end

local v655 = tick()

print("[The Worst] starting… PlaceId=" .. tostring(game.PlaceId))

-- Original target place; warn but do not hard-exit so you can test
if game.PlaceId ~= 6961824067 then
  warn("[The Worst] PlaceId is " .. tostring(game.PlaceId) .. " (expected 6961824067). Continuing anyway.")
end

while not game:IsLoaded() do
  task.wait()
end

function FromBase64(p310)
  local text28 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

  return string.gsub(p310, "[^" .. text28 .. "=]", ""):gsub(".", function(p311)
    if p311 == "=" then
      return ""
    end

    local text29 = ""
    local v656 = text28:find(p311) - 1

    for i94 = 6, 1, -1 do
      text29 = text29 .. (v656 % 2 ^ i94 - v656 % 2 ^ (i94 - 1) > 0 and "1" or "0")
    end

    return text29
  end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(text30)
    if #text30 ~= 8 then
      return ""
    end

    local total3 = 0

    for i95 = 1, 8 do
      total3 = total3 + (text30:sub(i95, i95) == "1" and 2 ^ (8 - i95) or 0)
    end

    return string.char(total3)
  end)
end

local players2, uis = players, userInputService

local v663 = {
  Players = players2,
  UIS = uis,
  ReplicadedS = replicatedStorage,
  RunS = runService,
  Debris = debris,
  CoreGui = coreGui,
  StarterGui = starterGui,
  Http = httpService,
  TweenS = tweenService,
  ChatS = textChatService,
  TPS = teleportService,
}

local localPlayer, v664, v665

do
  localPlayer = v663.Players.LocalPlayer or v663.Players:GetPropertyChangedSignal("LocalPlayer"):Wait() or v663.Players.LocalPlayer
  if not localPlayer then
    localPlayer = v663.Players.LocalPlayer
  end
  while not localPlayer do
    task.wait()
    localPlayer = v663.Players.LocalPlayer
  end

  if makefolder then
    pcall(makefolder, "m1kp")
    pcall(makefolder, "m1kp/cache")
    pcall(makefolder, "m1kp/version")
    pcall(makefolder, "m1kp/autoload")
  end

  local libSrc
  local okLib, errLib = pcall(function()
    if isfile and isfile("m1kp/cache/orion_lib.lua") then
      libSrc = readfile("m1kp/cache/orion_lib.lua")
    end
    if type(libSrc) ~= "string" or #libSrc < 50 then
      libSrc = httpGet("https://raw.githubusercontent.com/m1kp0/BetterOrion/refs/heads/main/Library.lua")
      if writefile then
        pcall(writefile, "m1kp/cache/orion_lib.lua", libSrc)
      end
    end
  end)
  if not okLib or type(libSrc) ~= "string" or #libSrc < 50 then
    error("[The Worst] Failed to load BetterOrion library: " .. tostring(errLib))
  end

  local okLoad, libOrErr = pcall(function()
    return loadstring(libSrc)()
  end)
  if not okLoad then
    error("[The Worst] BetterOrion loadstring error: " .. tostring(libOrErr))
  end
  v664 = libOrErr
  if type(v664) ~= "table" then
    error("[The Worst] BetterOrion did not return a library table")
  end
  print("[The Worst] BetterOrion loaded")

  local menuToys = v663.ReplicadedS:WaitForChild("MenuToys", 30)
  local characterEvents = v663.ReplicadedS:WaitForChild("CharacterEvents", 30)
  local grabEvents = v663.ReplicadedS:WaitForChild("GrabEvents", 30)
  local playerEvents = v663.ReplicadedS:WaitForChild("PlayerEvents", 30)
  if not (menuToys and characterEvents and grabEvents and playerEvents) then
    error("[The Worst] Missing ReplicatedStorage folders (MenuToys/CharacterEvents/GrabEvents/PlayerEvents). Wrong game?")
  end

  local playerGui = localPlayer:WaitForChild("PlayerGui", 30)
  local menuGui = playerGui and playerGui:WaitForChild("MenuGui", 30)
  local menu = menuGui and menuGui:WaitForChild("Menu", 10)
  local tabContents = menu and menu:WaitForChild("TabContents", 10)
  local toyDestroy = tabContents and tabContents:WaitForChild("ToyDestroy", 10)
  local toyDestroyContents = toyDestroy and toyDestroy:WaitForChild("Contents", 10)
  if not toyDestroyContents then
    warn("[The Worst] ToyDestroy.Contents not found yet — some toy UI hooks may fail")
  end

  v665 = {
    ToysMenu = menuToys,
    CharacterEvents = characterEvents,
    GrabEvents = grabEvents,
    PlayerEvents = playerEvents,
    ToyDestroyContents = toyDestroyContents,
  }
end

local spawnToyRemoteFunction = v665.ToysMenu:WaitForChild("SpawnToyRemoteFunction", 30)
local destroyToy = v665.ToysMenu:WaitForChild("DestroyToy", 30)
local ragdollRemote = v665.CharacterEvents:WaitForChild("RagdollRemote", 30)
local setNetworkOwner = v665.GrabEvents:WaitForChild("SetNetworkOwner", 30)
local struggle = v665.CharacterEvents:WaitForChild("Struggle", 30)
assert(spawnToyRemoteFunction and destroyToy and ragdollRemote and setNetworkOwner and struggle, "[The Worst] Missing core remotes")

local v666 = {
  SpawnToyEvent = spawnToyRemoteFunction,
  DestroyToyEvent = destroyToy,
  RagdollEvent = ragdollRemote,
  SetNetworkOwnerEvent = setNetworkOwner,
  StruggleEvent = struggle,
  ExtendLineEvent = v665.GrabEvents:WaitForChild("ExtendGrabLine"),
  CreateLineEvent = v665.GrabEvents:WaitForChild("CreateGrabLine"),
  DestroyLineEvent = v665.GrabEvents:WaitForChild("DestroyGrabLine"),
  StickyPartEvent = v665.PlayerEvents:WaitForChild("StickyPartEvent"),
  BuyToyEvent = v665.ToysMenu:WaitForChild("BuyToyRemoteFunction"),
  UseFoodEvent = v663.ReplicadedS:WaitForChild("HoldEvents"):WaitForChild("Use"),
  ACEvent = v663.ReplicadedS:WaitForChild("GameCorrectionEvents"):WaitForChild("GameCorrectionsNotify"),
  EndGrabEvent = v665.GrabEvents:WaitForChild("EndGrabEarly"),
}

local v667 = {
  Me = v663.Players.LocalPlayer,
  MyName = localPlayer.Name,
  Mouse = localPlayer:GetMouse(),
  Cam = workspace.CurrentCamera,
  MyToys = workspace:WaitForChild(localPlayer.Name .. "SpawnedInToys"),
  PlayerScripts = localPlayer.PlayerScripts,
  BeamMove = localPlayer.PlayerScripts.CharacterAndBeamMove,
  Menu = localPlayer.PlayerGui.MenuGui.Menu,
  WebhookLaunch = "aHR0cHM6Ly9kaXNjb3JkLmNvbS9hcGkvd2ViaG9va3MvMTQzNjc2ODc4MzIyMTEzMzMxMy96VnBRUFc4bWtlcVdMcHlDVFJ6YzA3SFNOQ3ZwbUU4SDR3NW80OXZ2RWFQbV82dXdGX3Y5bkh3Rlc4NU82MHEyTkRHcw==",
  WebhookKick = "aHR0cHM6Ly9kaXNjb3JkLmNvbS9hcGkvd2ViaG9va3MvMTQzNjc2ODk3MTE5Mjc5NTE0OC9IOVlDQ0trNFJPNFY1amdmQXRUWk1KLVhJVDhCOHVKRlpjRDdoeXBzOHR6WWhuTThlS1ZwT2FKYjdlYzlXWjllbHZTTg==",
}

local v668 = {}

local v669 = {
  mouse1 = Enum.UserInputType.MouseButton1,
  mouse2 = Enum.UserInputType.MouseButton2,
  mouse3 = Enum.UserInputType.MouseButton3,
  mouse_wheel = Enum.UserInputType.MouseWheel,
  mouse_en = v663.UIS.MouseEnabled,
  w = Enum.KeyCode.W,
  a = Enum.KeyCode.A,
  s = Enum.KeyCode.S,
  d = Enum.KeyCode.D,
  space = Enum.KeyCode.Space,
}

local v670 = {
  LineStength = 400,
  LineSpeed = 4,
  LineDistance = 0,
  Blobbed = 0,
  BlobmanSpeed = 50,
  Angle = 0,
  SlideDuration = 1,
  BlobmanDelay = 0,
  LagIntense = 15,
  LagDelay = 0.1,
  FOV = 90,
  Kicks = 0,
  OldFOV = 0,
  PlayerSpeed = 16,
  PlayerJumpPower = 24,
  Gravity = 100,
  ControlSpeed = 2,
  TPDelay = 10,
  LinesPer01Sec = 0,
  Ping = 0,
  FigureRadius = 1,
  FigureRotationSpeed = 0,
  PlayersList = {},
  BlobmanPlayers = {},
  TargetPlayers = {},
  WhitelistPlayers = {},
  AnchoredParts = {},
  PCLDs = {},
  PlayersESP = {},
  FigurePlayers = {},
  BlobbbedName = "",
  SelectedPlayer = "",
  LastAnchored = "",
  SelectedJukeboxButton = "",
  SelectedJukeboxGenre = "",
  SelectedJukeboxSong = "",
  ConfigName = "",
  FigureName = "",
  Jukebox1 = "",
  Jukebox2 = "",
  Prefix = "!",
  Mode = "",
  SelectedHouse = "",
  SelectedPose = "",
  LastTargetName = "",
  LastTarget = "",
  LineOwner = "",
  ThemeName = "",
  Inf = math.huge,
  VectorInf = Vector3.new(math.huge, math.huge, math.huge),
  VectorZero = Vector3.new(0, 0, 0),
  Lerp = 0.15,
  Sensivity = 0.15,
  Max = 85,
  Offset = Vector3.new(0, 1.6, 0),
  ThirdPersonOldValue = false,
  HoldPosX = 0,
  HoldRotX = 0,
  HoldPosY = 0,
  HoldRotY = 0,
  HoldPosZ = -5,
  HoldRotZ = 0,
  LArmPosX = 0,
  LArmRotX = 0,
  LArmPosY = 0,
  LArmRotY = 0,
  LArmPosZ = 0,
  LArmRotZ = 0,
  RArmPosX = 0,
  RArmRotX = 0,
  RArmPosY = 0,
  RArmRotY = 0,
  RArmPosZ = 0,
  RArmRotZ = 0,
  LLegPosX = 0,
  LLegRotX = 0,
  LLegPosY = 0,
  LLegRotY = 0,
  LLegPosZ = 0,
  LLegRotZ = 0,
  RLegPosX = 0,
  RLegRotX = 0,
  RLegPosY = 0,
  RLegRotY = 0,
  RLegPosZ = 0,
  RLegRotZ = 0,
  HeadPosX = 0,
  HeadRotX = 0,
  HeadPosY = 0,
  HeadRotY = 0,
  HeadPosZ = 0,
  HeadRotZ = 0,
}

local v671 = {}
local v672 = {}
local v673 = {}
local v674 = {}
local v675 = {} -- filled when dropdowns are created
local v676 = {}

local v677 = {} -- filled when labels are created

local v678 = {}

if getgenv().LoadedM1KP then
  print("M1KP LOADED")

  pcall(function()
    v671.LockMouse = false
    v671.mouse_lock_conn:Disconnect()

    for _, v679 in pairs(v678) do
      v679:Disconnect()
    end

    for flagName, flagObj in pairs(v664.Flags) do
      if type(flagName) == "string" and flagName:lower():match("_toggle") and flagObj and flagObj.Set then
        pcall(function() flagObj:Set(false) end)
      end
    end
  end)
end

function SendMsg(url, p312, content)
  local headers = { ["Content-Type"] = "application/json" }
  local date = os.date("%H:%M:%S", os.time())
  local v681 = "- **Name:** " .. localPlayer.Name
  local v682 = "- **Display name:** " .. localPlayer.DisplayName
  local v683 = "- **ID:** " .. localPlayer.UserId
  local v684

  if p312 then
    local text31 = string.format(
      "game:GetService'TeleportService':TeleportToPlaceInstance(%s, '%s', game.Players.LocalPlayer)",
      game.PlaceId, game.JobId
    )

    local text32 = string.format([[
```lua
%s```]], text31)

    v684 = {
      embeds = {
        {
          author = {
            name = localPlayer.DisplayName .. " has executed the script",
            url = "https://rblx.name/" .. localPlayer.UserId,
          },
          fields = {
            {
              name = "*Info* ",
              value = string.format([[
%s
%s
%s]], v681, v682, v683),
            },
            { name = "*Join script* ", value = text32 },
            { name = "*Time now* ", value = date },
          },
          type = "rich",
          color = math.random(100, 100000),
        },
      },
    }
  else
    v684 = { content = content }
  end

  return (v27({
    Url = url,
    Method = "POST",
    Headers = headers,
    Body = v663.Http:JSONEncode(v684),
  }))
end

local ok, result = pcall(function()
  task.spawn(function() SendMsg(FromBase64(v667.WebhookLaunch), true) end)
end)

if not ok then
  warn("где ебучий вебхук")
end

local function f92(name, content2, p313)
  v664:MakeNotification({
    Name = name,
    Content = content2,
    Time = p313,
    TextColor = coreGui.BetterOrion:GetChildren()[2].TopBar.WindowName.TextColor3,
    Color = coreGui.BetterOrion:GetChildren()[2].BackgroundColor3,
    Image = "activity",
  })
end

local function getCharacter(p314)
  return p314.Character or p314.CharacterAdded and p314.CharacterAdded:Wait() or nil
end

local function f93(p315)
  local list7 = {}

  local v685 = {
    "Balloons", "Cave", "Cubes", "Drawers", "Farm", "Food", "Furniture", "Glass Boxes",
    "Ladders", "Large Animals", "Lincoln Planks", "Music", "NOT New", "Other", "Pallets",
    "Robloxians", "Rollers",
  }

  for _, v686 in pairs(v663.Players:GetPlayers()) do
    for _, v687 in pairs(workspace[v686.Name .. "SpawnedInToys"]:GetChildren()) do
      if v687:IsA("Model") then
        list7[#list7 + 1] = v687
      end
    end
  end

  if p315 then
    for i96 = 1, 5 do
      for _, v688 in pairs(workspace.PlotItems["Plot" .. i96]:GetChildren()) do
        if v688:IsA("Model") then
          list7[#list7 + 1] = v688
        end
      end
    end
  end

  for _, v689 in pairs(v685) do
    for _, v690 in pairs(workspace[v689]:GetChildren()) do
      if v690.Name ~= "SpawningPlatform" and v690.Name ~= "StandHere" then
        if v690:IsA("Model") then
          list7[#list7 + 1] = v690
        end
      end
    end
  end

  return list7
end

local function getHead(parent)
  return parent:FindFirstChild("Head") or nil
end

local function getHumanoidRootPart(instance3)
  return instance3:FindFirstChild("HumanoidRootPart")
    or instance3:WaitForChild("HumanoidRootPart", 3) or nil
end

local function getHumanoid(parent2)
  return parent2:FindFirstChild("Humanoid") or parent2:WaitForChild("Humanoid", 3) or nil
end

local function makeAlignOrientation(instance4, p316)
  local alignOrientationM1kp = instance4:FindFirstChild("AlignOrientation_m1kp")
    or Instance.new("AlignOrientation")

  alignOrientationM1kp.Name = "AlignOrientation_m1kp"
  alignOrientationM1kp.MaxTorque = 9
  alignOrientationM1kp.Responsiveness = 80
  alignOrientationM1kp.Mode = Enum.OrientationAlignmentMode.OneAttachment
  alignOrientationM1kp.Parent = instance4

  alignOrientationM1kp.Attachment0 = instance4:FindFirstChild("Attachment")
    or Instance.new("Attachment", instance4)

  return alignOrientationM1kp
end

local function getMagnitude(p317, p318)
  if p317 == nil or p318 == nil then
    return
  end

  return (p317.Position - p318.Position).Magnitude
end

local function getTorso(parent3)
  return parent3:FindFirstChild("Torso") or nil
end

local function f94()
  local m1kp = isfolder("m1kp")
  local m1kpConfig = m1kp and isfolder("m1kp/config")
  local m1kpConfig2 = m1kp and listfiles("m1kp/config")
  local list8 = {}

  if m1kp and m1kpConfig2 then
    for i97 = 1, #m1kpConfig2 do
      local gsub4 = m1kpConfig2[i97]:gsub("./m1kp/config/", ""):gsub(".m1kp", "")
      list8[#list8 + 1] = gsub4
    end
  end

  return list8
end

local function makeAlignPosition(instance5, p319)
  local alignPositionM1kp = instance5:FindFirstChild("AlignPosition_m1kp")
    or Instance.new("AlignPosition")

  alignPositionM1kp.Name = "AlignPosition_m1kp"
  alignPositionM1kp.MaxForce = 9
  alignPositionM1kp.Responsiveness = 80
  alignPositionM1kp.Mode = Enum.PositionAlignmentMode.OneAttachment
  alignPositionM1kp.Parent = instance5

  alignPositionM1kp.Attachment0 = instance5:FindFirstChild("Attachment")
    or Instance.new("Attachment", instance5)

  return alignPositionM1kp
end

local function f95()
  local v691

  for i98 = 1, 5 do
    local thisPlotsOwners = workspace.Plots["Plot" .. i98].PlotSign.ThisPlotsOwners

    if #thisPlotsOwners:GetChildren() ~= 0 and thisPlotsOwners.Value
      and thisPlotsOwners.Value.Value == localPlayer.Name then
      v691 = workspace.Plots["Plot" .. i98]
    end
  end

  return v691
end

local function f96(p320, cframe)
  if localPlayer.CanSpawnToy then
    task.spawn(function()
      v666.SpawnToyEvent:InvokeServer(
        p320, cframe * CFrame.new(0, 10, 20), Vector3.new(0, 0, 0)
      )

      v667.MyToys:FindFirstChild(p320)
      local myToys

      repeat
        task.wait()
        myToys = v667.MyToys
      until myToys:FindFirstChild(p320)

      task.wait(0.01)
      return (v667.MyToys:FindFirstChild(p320))
    end)
  end
end

local function getParent()
  if getHumanoid(getCharacter(localPlayer)) then
    local seatPart = localPlayer.Character.Humanoid.SeatPart

    if seatPart then
      if seatPart.Parent.Name == "CreatureBlobman" then
        return seatPart.Parent
      end
    end
  end
end

local function f97(lower)
  if lower == "" then
    return nil
  end

  for _, value6 in ipairs(v663.Players:GetPlayers()) do
    if value6.Name:lower():match(lower) or value6.DisplayName:lower():match(lower) then
      return value6
    end
  end

  return nil
end

local function makeLinearVelocity(instance6, name2, vector, p321)
  if instance6 then
    local findFirstChild = instance6:FindFirstChild(name2) or Instance.new("LinearVelocity")
    findFirstChild.Name = name2
    findFirstChild.Parent = instance6
    findFirstChild.VectorVelocity = vector
    findFirstChild.MaxForce = v670.Inf

    findFirstChild.Attachment0 = instance6:FindFirstChild("Attachment")
      or Instance.new("Attachment", instance6)

    v663.Debris:AddItem(findFirstChild, p321)
  end
end

local function makeSound(p322)
  local sound = Instance.new("Sound")
  sound.SoundId = "rbxassetid://" .. p322
  sound.Parent = players.LocalPlayer:FindFirstChildOfClass("Backpack")
  sound.Volume = 5
  sound:Play()
end

local function f98(p323)
  local list9 = {}

  for _, v692 in pairs(p323) do
    list9[#list9 + 1] = v692
  end

  return list9
end

local function f99(p324)
  if #v670.WhitelistPlayers > 0 then
    for _, value7 in ipairs(v670.WhitelistPlayers) do
      if value7:split(" ")[1] == p324.Name then
        return true
      end
    end
  end

  return false
end

local function f100(p325, cframe2)
  task.spawn(function() v666.SetNetworkOwnerEvent:FireServer(p325, cframe2) end)
end

local function makeLinearVelocity2(p326, position, part1, p327)
  local vector3 = Vector3
  local v693 = position - part1.Position
  local unit = vector3.new(v693.X, 0, v693.Z).Unit
  local magnitude = Vector3.new(v693.X, 0, v693.Z).Magnitude
  local v694 = math
  local root = math.sqrt(magnitude * workspace.Gravity / math.sin(2 * math.rad(45)))
  local v695 = v694.cos(math.rad(45))
  local v696 = math.sin(math.rad(45))

  local instance7 = Instance.new("LinearVelocity", part1)
  instance7.MaxForce = math.huge
  instance7.VectorVelocity = unit * (root * v695) + Vector3.new(0, root * v696, 0)

  instance7.Attachment0 = part1:FindFirstChild(p326 .. "Attachment")
    or Instance.new("Attachment", part1)

  instance7.Attachment0.Name = p326 .. "Attachment"

  v663.Debris:AddItem(instance7, p327)
  return instance7
end

local function getFindFirstChild(p328)
  local v697 = f95()
  local instance8

  if v697 ~= nil then
    instance8 = workspace.PlotItems[v697.Name]
  end

  if instance8 == nil then
    return nil
  end

  return instance8:FindFirstChild(p328)
end

function LoadConfig(p329, p330)
  if not p330 then
    local jsonDecode = v663.Http:JSONDecode(readfile("m1kp/config/" .. tostring(p329) .. ".m1kp"))

    table.foreach(jsonDecode, function(key14, p331)
      if v664.Flags[key14] then
        task.spawn(function() v664.Flags[key14]:Set(p331) end)
      end
    end)
  elseif isfile("m1kp/autoload/" .. p329 .. ".m1kp") then
    local v698 = readfile("m1kp/autoload/" .. p329 .. ".m1kp")

    if v698 ~= "" then
      LoadConfig(v663.Http:JSONDecode(v698):gsub("m1kp/config", ""):gsub(".m1kp", ""), false)
    end
  else
    writefile("m1kp/autoload/" .. p329 .. ".m1kp", "")
  end
end

function SaveConfig(p332)
  local v699 = {}

  for v700, v701 in pairs(v664.Flags) do
    v699[v700] = v701.Value
  end

  local v702 = writefile
  local http = v663.Http
  v702("m1kp/config/" .. p332 .. ".m1kp", tostring(http:JSONEncode(v699)))
end

local function f101(_, p333)
  task.spawn(function()
    local parent4 = getParent()

    if parent4 then
      local blobmanSeatAndOwnerScript = parent4.BlobmanSeatAndOwnerScript

      local findFirstChild2 = parent4:WaitForChild(p333 .. "Detector"):FindFirstChild(p333
        .. "Weld")

      blobmanSeatAndOwnerScript.CreatureDrop:FireServer(findFirstChild2)
    end
  end)
end

local function f102(lineDistance)
  v666.ExtendLineEvent:FireServer(lineDistance)
end

local function f103()
  local m1kp2 = isfolder("m1kp")
  local m1kpFigures = m1kp2 and isfolder("m1kp/figures")
  local m1kpFigures2 = m1kp2 and listfiles("m1kp/figures")
  local list10 = {}

  if m1kp2 and m1kpFigures2 then
    for i99 = 1, #m1kpFigures2 do
      local gsub5 = m1kpFigures2[i99]:gsub("./m1kp/figures/", ""):gsub(".m1kp", "")
      list10[#list10 + 1] = gsub5
    end
  end

  return list10
end

local function f104()
  local huge = math.huge
  local character = getCharacter(localPlayer)
  local v703 = character and getHumanoidRootPart(character)
  local v704, v705 = workspace.Other:GetChildren()
  local v706

  for _, value8 in next, v704, v705 do
    if value8.Name == "Hoop" and getMagnitude(v703, value8.SoundPart) < huge then
      huge = getMagnitude(v703, value8.SoundPart)
      v706 = value8
    end
  end

  return v706
end

function LoadFigure(p334)
  local jsonDecode2 = v663.Http:JSONDecode(readfile("m1kp/figures/" .. tostring(p334) .. ".m1kp"))

  table.foreach(jsonDecode2, function(key15, p335)
    if v664.Flags[key15] then
      task.spawn(function() v664.Flags[key15]:Set(p335) end)
    end
  end)
end

function SaveFigure(p336)
  local v707 = {}

  for v708, v709 in pairs(v664.Flags) do
    if v709.Name:match("position") or v709.Name:match("rotation") then
      v707[v708] = v709.Value
    end
  end

  local v710 = writefile
  local http2 = v663.Http
  v710("m1kp/figures/" .. p336 .. ".m1kp", tostring(http2:JSONEncode(v707)))
end

local function f105(p337)
  task.spawn(function()
    local v711
    ok, v711 = pcall(function() v666.DestroyToyEvent:FireServer(p337) end)
    result = v711

    if not ok then
      warn("Error: " .. result)
    end
  end)
end

local function f106()
  local m1kp3 = isfolder("m1kp")
  local m1kpThemes = m1kp3 and isfolder("m1kp/themes")
  local m1kpThemes2 = m1kp3 and listfiles("m1kp/themes")
  local list11 = {}

  if m1kp3 and m1kpThemes2 then
    for i100 = 1, #m1kpThemes2 do
      local gsub6 = m1kpThemes2[i100]:gsub("./m1kp/themes/", ""):gsub(".m1kp", "")
      list11[#list11 + 1] = gsub6
    end
  end

  return list11
end

local function f107()
  local character2 = getCharacter(localPlayer)
  getHumanoid(character2)
  local humanoidRootPart = getHumanoidRootPart(character2)

  local hitPart, hitPosition = workspace:FindPartOnRay(Ray.new(humanoidRootPart.Position, humanoidRootPart.CFrame.LookVector
    * 2), character2, false, true)

  local v712 = {
    "PlotBarrier", "HumanoidRootPart", "Torso", "Head", "Left Arm", "Right Arm", "Left Leg",
    "Right Leg",
  }

  if hitPart then
    if hitPart.CanCollide and not table.find(v712, hitPart.Name) then
      return true
    end
  end

  return false
end

local function makeTextLabel2(player, text33)
  task.spawn(function()
    while player.Character == nil do
      task.wait()
    end

    task.wait(0.1)

    while player.Character and player.Character:FindFirstChild("HumanoidRootPart") == nil do
      task.wait()
    end

    task.wait(0.1)
    local character3 = getCharacter(player)
    local v713 = character3 and getHumanoidRootPart(character3)
    local v714 = character3 and getHead(character3)

    local espHIGHLIGHT = Instance.new("Highlight")
    espHIGHLIGHT.Adornee = character3
    espHIGHLIGHT.Parent = v713
    espHIGHLIGHT.FillTransparency = 1
    espHIGHLIGHT.Name = "ESP_HIGHLIGHT"

    local espGUI = Instance.new("BillboardGui")
    espGUI.Adornee = v713
    espGUI.Size = UDim2.new(0, 100, 0, 25)
    espGUI.StudsOffset = Vector3.new(0, 3, 0)
    espGUI.AlwaysOnTop = true
    espGUI.LightInfluence = 0
    espGUI.Parent = v713
    espGUI.Name = "ESP_GUI"

    local espNAME = Instance.new("TextLabel")
    espNAME.Size = UDim2.new(1, 0, 1, 0)
    espNAME.BackgroundTransparency = 1
    espNAME.Text = text33
    espNAME.TextColor3 = Color3.new(1, 1, 1)
    espNAME.TextStrokeColor3 = Color3.new(0, 0, 0)
    espNAME.TextStrokeTransparency = 0.5
    espNAME.Font = Enum.Font.GothamBold
    espNAME.TextSize = 8
    espNAME.Parent = espGUI
    espNAME.Name = "ESP_NAME"
  end)
end

local theWorstWindow

function LoadTheme(p338, p339)
  if not isfile("m1kp/autoload/autoload_theme.m1kp") then
    writefile("m1kp/autoload/autoload_theme.m1kp", "")
  end

  if not p339 then
    local jsonDecode3 = v663.Http:JSONDecode(readfile("m1kp/themes/" .. p338 .. ".m1kp"))

    theWorstWindow:SetColor(Color3.fromHex(jsonDecode3.Main))
    theWorstWindow:SetTransparency(jsonDecode3.MainTransparency)
    theWorstWindow:SetStrokeColor(Color3.fromHex(jsonDecode3.Stroke))
    theWorstWindow:SetTextColor(Color3.fromHex(jsonDecode3.Text))
    theWorstWindow:SetIconColor(Color3.fromHex(jsonDecode3.Text))
    theWorstWindow:SetThemeColor("Default", "Main", Color3.fromHex(jsonDecode3.Main))
    theWorstWindow:SetThemeColor("Default", "Elements", Color3.fromHex(jsonDecode3.Elements))

    for _, v715 in pairs(v664.UIElements) do
      v715:SetColor(Color3.fromHex(jsonDecode3.Elements))
      v715:SetStrokeColor(Color3.fromHex(jsonDecode3.Stroke))
      v715:SetTextColor(Color3.fromHex(jsonDecode3.Text))
      v715:SetTransparency(jsonDecode3.ElementsTransparency)
    end

    return
  end

  if readfile("m1kp/autoload/autoload_theme.m1kp") == "" then
    return
  end

  LoadTheme(v663.Http:JSONDecode(readfile("m1kp/autoload/" .. p338 .. ".m1kp")):gsub(
    "m1kp/themes", ""
  ):gsub(
    ".m1kp", ""
  ), false)
end

function SaveTheme(p340)
  local v716 = {}

  for v717, v718 in pairs(v664.Themes.Default) do
    if v21(v718) == "Color3" then
      v716[v717] = Color3.new(v718.R, v718.G, v718.B):ToHex()
    else
      v716[v717] = tostring(v718)
    end
  end

  local v719 = writefile
  local http3 = v663.Http
  v719("m1kp/themes/" .. p340 .. ".m1kp", tostring(http3:JSONEncode(v716)))
end

local function f108()
  local character4 = getCharacter(localPlayer)

  for _, v720 in pairs(character4:GetChildren()) do
    if v720:IsA("BasePart") then
      v720.Anchored = true
    end
  end

  while localPlayer.IsHeld.Value do
    task.wait()
  end

  for _, v721 in pairs(character4:GetChildren()) do
    if v721:IsA("BasePart") then
      v721.Anchored = false
    end
  end
end

local function f109(p341)
  local v722 = tostring(p341)
  return tonumber((string.sub(v722, 1, 4)))
end

local function f110()
  if getParent() then
    getParent().HumanoidCreature:ChangeState("Jumping")
  else
    getHumanoid(getCharacter(localPlayer)):ChangeState("Jumping")
  end
end

local function f111(p342)
  local campfire = v667.MyToys:FindFirstChild("Campfire")
    or f96("Campfire", getHumanoidRootPart(getCharacter(localPlayer)).CFrame)

  if campfire then
    local firePlayerPart = v667.MyToys.Campfire:FindFirstChild("FirePlayerPart")
      or campfire.FirePlayerPart

    firePlayerPart.Size = Vector3.new(7, 7, 7)
    firePlayerPart.Position = p342.Position

    task.wait(0.3)
    firePlayerPart.Position = Vector3.new(0, -200, 0)
    task.wait(0.3)
  end
end

local function f112()
  while v671.AntiBurnEn do
    local v723

    ok, v723 = pcall(function()
      local character5 = getCharacter(localPlayer)

      if not character5 then
        return
      end

      local humanoidRootPart2 = getHumanoidRootPart(character5)

      if humanoidRootPart2 and humanoidRootPart2:FindFirstChild("FireParticleEmitter") then
        local fireExtinguisher = v667.MyToys:FindFirstChild("FireExtinguisher") or f96(
          "FireExtinguisher", humanoidRootPart2.CFrame * CFrame.new(0, 100, 0)
        )

        if fireExtinguisher then
          local extinguishPart = fireExtinguisher.ExtinguishPart

          while humanoidRootPart2:FindFirstChild("FireParticleEmitter") do
            extinguishPart.Position = humanoidRootPart2.Position
            extinguishPart.Size = Vector3.new(100, 100, 100)

            v663.RunS.Heartbeat:Wait()
            extinguishPart.Position = Vector3.new(-1000, 0, 0)
            v663.RunS.Heartbeat:Wait()
          end

          f105(fireExtinguisher)
          task.wait(0.05)
        end
      end
    end)

    result = v723

    if not ok then
      warn("Error: " .. result)
    end

    task.wait(0.01)
  end
end

local function f113()
  local character6 = getCharacter(localPlayer)
  local instance9 = character6 and getHumanoidRootPart(character6)

  if instance9 then
    for _, v724 in pairs(instance9:GetChildren()) do
      if v724:IsA("BasePart") and v724.CanCollide then
        v724.CanCollide = false
      end
    end
  end
end

local f114

local function f115()
  local masslessGrabEn = v671.MasslessGrabEn or v671.BurnGrabEn or v671.KillGrabEn
    or v671.SkyGrabEn or v671.NoclipGrabEn or radioactive_grab_en

  while masslessGrabEn do
    local v725

    ok, v725 = pcall(function()
      local grabParts = workspace:FindFirstChild("GrabParts")

      if grabParts and grabParts.Name == "GrabParts" then
        local part12 = grabParts:FindFirstChild("GrabPart").WeldConstraint.Part1

        if grabParts and part12 then
          if v671.MasslessGrabEn then
            f114(grabParts.DragPart)
          end

          if v671.BurnGrabEn then
            f111(getHead(part12.Parent))
          end

          if v671.KillGrabEn then
            local humanoid = getHumanoid(part12.Parent)

            if humanoid then
              task.wait(0.4)
              humanoid.Health = 0
            end
          end

          if v671.SkyGrabEn then
            makeLinearVelocity(
              getTorso(part12.Parent), "SkyGrabVelocity", Vector3.new(0, 100, 0), 60
            )
          end

          if v671.NoclipGrabEn then
            local parent5 = part12.Parent

            if parent5 and getHumanoidRootPart(part12.Parent) then
              while workspace:FindFirstChild("GrabParts") do
                for _, v726 in pairs(parent5:GetChildren()) do
                  if v726:IsA("BasePart") then
                    v726.CanCollide = false
                  end
                end

                v663.RunS.Heartbeat:Wait()
              end

              for _, v727 in pairs(parent5:GetChildren()) do
                if v727:IsA("BasePart") then
                  v727.CanCollide = true
                end
              end
            end
          end
        end
      end
    end)

    result = v725

    if not ok then
      warn("Error: " .. result)
    end

    task.wait(0.05)
  end
end

function f114(p343)
  p343.AlignOrientation.Responsiveness = 2000
  p343.AlignOrientation.MaxTorque = v670.Inf
  p343.AlignPosition.MaxAxesForce = v670.VectorInf
  p343.AlignPosition.MaxForce = v670.Inf
  p343.AlignPosition.Responsiveness = 2000
end

local function makeLinearVelocity3()
  if v671.SuperLineStrengthEn then
    v678.super_strength_conn = workspace.ChildAdded:Connect(function(child)
      local part13, instance10

      if child.Name == "GrabParts" then
        part13 = child.GrabPart.WeldConstraint.Part1

        if part13 then
          instance10 = Instance.new("LinearVelocity", part13)

          child:GetPropertyChangedSignal("Parent"):Connect(function()
            if not child.Parent then
              if v663.UIS:GetLastInputType() == v669.mouse2 then
                instance10.MaxForce = v670.Inf
                instance10.VectorVelocity = v667.Cam.CFrame.LookVector * v670.LineStength

                instance10.Attachment0 = part13:FindFirstChildOfClass("Attachment")
                  or Instance.new("Attachment", part13)

                v663.Debris:AddItem(instance10, 1)
              else
                instance10:Destroy()
              end
            end
          end)
        end
      end
    end)
  elseif v678.super_strength_conn then
    v678.super_strength_conn:Disconnect()
  end
end

local function f116()
  if v671.InfLineEn then
    v678.inf_line_conn1 = v663.UIS.InputChanged:Connect(function(input)
      if input.UserInputType == v669.mouse_wheel then
        if v671.InfLineEn and input.Position.Z > 0 then
          v670.LineDistance = v670.LineDistance + v670.LineSpeed
          f102(v670.LineDistance)
        elseif v671.InfLineEn and input.Position.Z < 0 then
          v670.LineDistance = v670.LineDistance - v670.LineSpeed
          f102(v670.LineDistance)
        end
      end
    end)

    v678.inf_line_conn2 = workspace.ChildAdded:Connect(function(child2)
      local model = child2.Name == "GrabParts" and child2:IsA("Model")
      local dragPart1

      if model then
        if v671.InfLineEn and v669.mouse_en then
          child2:FindFirstChild("GrabPart")
          child2:FindFirstChild("DragPart")

          dragPart1 = child2.DragPart:Clone()
          dragPart1.Name = "DragPart1"
          dragPart1.AlignPosition.Attachment1 = dragPart1.DragAttach
          dragPart1.Parent = child2

          v670.LineDistance = (dragPart1.Position - v667.Cam.CFrame.Position).Magnitude
          dragPart1.AlignOrientation.Enabled = false
          child2.DragPart.AlignPosition.Enabled = false

          task.spawn(function()
            local v728

            ok, v728 = pcall(function()
              while child2.Parent do
                dragPart1.Position = v667.Cam.CFrame.Position
                  + v667.Cam.CFrame.LookVector * v670.LineDistance

                if v671.MasslessGrabEn then
                  f114(dragPart1)
                end

                v663.RunS.Heartbeat:Wait()
              end

              v670.LineDistance = 0
            end)

            result = v728

            if not ok then
              warn("Error: " .. result)
            end
          end)
        end
      end
    end)
  elseif v678.inf_line_conn1 and v678.inf_line_conn2 then
    v678.inf_line_conn1:Disconnect()
    v678.inf_line_conn1 = nil
    v678.inf_line_conn2:Disconnect()
    v678.inf_line_conn2 = nil
  end
end

local function f117()
  while v671.RagdollMeEn do
    local v729

    ok, v729 = pcall(function()
      local humanoidRootPart3 = getHumanoidRootPart(getCharacter(localPlayer))

      if humanoidRootPart3 then
        v666.RagdollEvent:FireServer(humanoidRootPart3, 0)
      end
    end)

    result = v729

    if not ok then
      warn("Error: " .. result)
    end

    task.wait()
  end
end

local function f118()
  if v671.ThirdPersonEn then
    localPlayer.CameraMode = "Classic"
    localPlayer.CameraMaxZoomDistance = 1000

    tp_conn = v663.RunS.Heartbeat:Connect(function()
      for _, v730 in pairs(players.LocalPlayer.Character:GetChildren()) do
        if (v730:IsA("Part") or v730:IsA("Accessory")) and v730.Name ~= "HumanoidRootPart"
          and v730.Name ~= "FirePlayerPart" and v730.Name ~= "RagdollTouchedHitbox"
          and v730.Parent.Name ~= "TypingKeyboardMyWorld" then
          if v730:IsA("Part") then
            v730.Transparency = 0
          elseif v730:IsA("Accessory") and v730.Name ~= "TypingKeyboardMyWorld" then
            v730.Handle.Transparency = 0
          end
        end
      end
    end)
  else
    pcall(function() tp_conn:Disconnect() end)
    localPlayer.CameraMode = "LockFirstPerson"
    localPlayer.CameraMaxZoomDistance = 0.5
  end
end

local function f119()
  workspace.ChildAdded:Connect(function(child3)
    local character7 = getCharacter(localPlayer)

    if v671.AntiExplosion and child3:IsA("Part")
      and (child3.Position - getHumanoidRootPart(character7).Position).Magnitude <= 18 then
      f108()
    end
  end)
end

local function f120(p344, p345)
  task.spawn(function()
    local findFirstChild3 = v663.Players:FindFirstChild(p344) or p344
    local character8 = getCharacter(localPlayer)
    local v731 = character8 and getHumanoidRootPart(character8)
    local v732 = character8 and getHumanoid(character8)
    local v733 = findFirstChild3 and getCharacter(findFirstChild3)
    local v734 = v733 and getHumanoidRootPart(v733)

    if v731 and v732 and v734 and v734.Position.Y < 2000 then
      v670.BlobbbedName = findFirstChild3.Name

      local creatureBlobman = getParent() or v667.MyToys:FindFirstChild("CreatureBlobman")
        or f96("CreatureBlobman", v734.CFrame)

      if v671.AutoSitEn and not getParent() then
        if v732 and v732.Health ~= 0 and v667.MyToys:FindFirstChild("CreatureBlobman") then
          v667.MyToys:FindFirstChild("CreatureBlobman"):WaitForChild("VehicleSeat"):Sit(v732)
        end
      end

      pcall(function()
        if v731 and v734 and creatureBlobman
          and (v731.Position - v734.Position).Magnitude < 30 then
          v670.BlobbbedName = findFirstChild3.Name
          v670.Blobbed = v670.Blobbed + 1

          v677.BlobbedNameLabel:Set("Blobbed now: " .. v670.BlobbbedName)
          v677.BlobbedLabel:Set("Blobbed people: " .. v670.Blobbed)

          local blobmanSeatAndOwnerScript2 = creatureBlobman.BlobmanSeatAndOwnerScript
          local waitForChild = creatureBlobman:WaitForChild(p345 .. "Detector")
          local findFirstChild4 = waitForChild:FindFirstChild(p345 .. "Weld")

          blobmanSeatAndOwnerScript2.CreatureGrab:FireServer(
            waitForChild, v734, findFirstChild4
          )
        end
      end)
    end
  end)
end

local function f121(name3, p346, p347)
  task.spawn(function()
    local findFirstChild5 = v663.Players:FindFirstChild(name3) or name3
    local character9 = getCharacter(localPlayer)
    local v735 = character9 and getHumanoidRootPart(character9)
    local v736 = character9 and getHumanoid(character9)
    local v737 = findFirstChild5 and getCharacter(findFirstChild5)
    local v738 = v737 and getHumanoidRootPart(v737)
    local v739 = v737 and getHumanoid(v737)
    local v740 = v737 and getTorso(v737)

    if v735 and v736 and v738 and v738.Position.Y < 2000 then
      v670.BlobbbedName = findFirstChild5.Name

      local creatureBlobman2 = getParent() or v667.MyToys:FindFirstChild("CreatureBlobman")
        or f96("CreatureBlobman", v738.CFrame)

      if v671.AutoSitEn and not getParent() then
        if v736 and v736.Health ~= 0 and v667.MyToys:FindFirstChild("CreatureBlobman") then
          v667.MyToys:FindFirstChild("CreatureBlobman"):WaitForChild("VehicleSeat"):Sit(v736)
        end
      end

      pcall(function()
        if v735 and v738 and creatureBlobman2
          and (v735.Position - v738.Position).Magnitude < 30 then
          v670.BlobbbedName = findFirstChild5.Name
          v670.Blobbed = v670.Blobbed + 1

          v677.BlobbedNameLabel:Set("Blobbed now: " .. v670.BlobbbedName)
          v677.BlobbedLabel:Set("Blobbed people: " .. v670.Blobbed)

          local blobmanSeatAndOwnerScript3 = creatureBlobman2.BlobmanSeatAndOwnerScript
          local waitForChild2 = creatureBlobman2:WaitForChild(p346 .. "Detector")
          local findFirstChild6 = waitForChild2:FindFirstChild(p346 .. "Weld")
          local creatureGrab = blobmanSeatAndOwnerScript3.CreatureGrab
          local creatureRelease = blobmanSeatAndOwnerScript3.CreatureRelease
          creatureGrab:FireServer(waitForChild2, v738, findFirstChild6)
          task.wait(0.01)
          creatureRelease:FireServer(findFirstChild6)

          if p347 and isnetworkowner(v738) then
            v739:ChangeState(Enum.HumanoidStateType.Dead)
            task.wait(0.01)
          end

          task.wait(0.01)
        end
      end)
    end
  end)
end

function RagdollSec()
  local humanoidRootPart4 = getHumanoidRootPart(getCharacter(localPlayer))

  if humanoidRootPart4 then
    v666.RagdollEvent:FireServer(humanoidRootPart4, 1)
  end
end

local function makeSky(shader)
  for _, v741 in pairs(lighting:GetChildren()) do
    v741:Destroy()
  end

  lighting.Brightness = 2
  lighting.ExposureCompensation = 0
  lighting.ClockTime = 14
  lighting.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
  lighting.ColorShift_Top = Color3.fromRGB(0, 0, 0)
  lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
  lighting.FogColor = Color3.fromRGB(192, 192, 192)
  lighting.FogEnd = 100000
  lighting.FogStart = 0
  lighting.ShadowSoftness = 0
  lighting.Ambient = Color3.fromRGB(120, 120, 120)

  if shader == "Old" then
    local sky = Instance.new("Sky")
    local instance11 = Instance.new("BloomEffect", lighting)
    local instance12 = Instance.new("BlurEffect", lighting)
    local instance13 = Instance.new("ColorCorrectionEffect", lighting)
    local instance14 = Instance.new("SunRaysEffect", lighting)

    lighting.Brightness = 2.25
    lighting.ExposureCompensation = 0.1
    lighting.ClockTime = 17.55

    sky.StarCount = 5000
    sky.SunAngularSize = 5

    instance11.Intensity = 0.3
    instance11.Size = 10
    instance11.Threshold = 0.8

    instance12.Size = 5

    instance13.Brightness = 0
    instance13.Contrast = 0.1
    instance13.Saturation = 0.25
    instance13.TintColor = Color3.fromRGB(255, 255, 255)

    instance14.Intensity = 0.1
    instance14.Spread = 0.8
  elseif shader == "Purple New" then
    local bloomEffect = Instance.new("BloomEffect")
    bloomEffect.Intensity = 0.1
    bloomEffect.Threshold = 0
    bloomEffect.Size = 100

    local tropic = Instance.new("Sky")
    tropic.Name = "Tropic"
    tropic.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=169210149"
    tropic.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=169210133"
    tropic.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=169210090"
    tropic.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=169210121"
    tropic.StarCount = 100
    tropic.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=169210108"
    tropic.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=169210143"
    tropic.Parent = bloomEffect

    local sky2 = Instance.new("Sky")
    sky2.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=196263782"
    sky2.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky2.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky2.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky2.CelestialBodiesShown = false
    sky2.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=196263643"
    sky2.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky2.Parent = bloomEffect

    bloomEffect.Parent = lighting

    local bloomEffect2 = Instance.new("BloomEffect")
    bloomEffect2.Enabled = false
    bloomEffect2.Intensity = 0.35
    bloomEffect2.Threshold = 0.2
    bloomEffect2.Size = 56

    local tropic2 = Instance.new("Sky")
    tropic2.Name = "Tropic"
    tropic2.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=169210149"
    tropic2.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=169210133"
    tropic2.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=169210090"
    tropic2.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=169210121"
    tropic2.StarCount = 100
    tropic2.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=169210108"
    tropic2.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=169210143"
    tropic2.Parent = bloomEffect2

    local sky3 = Instance.new("Sky")
    sky3.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=196263782"
    sky3.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky3.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky3.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky3.CelestialBodiesShown = false
    sky3.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=196263643"
    sky3.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky3.Parent = bloomEffect2

    bloomEffect2.Parent = lighting

    local blurEffect = Instance.new("BlurEffect")
    blurEffect.Size = 2
    blurEffect.Parent = lighting

    local efecto = Instance.new("BlurEffect")
    efecto.Name = "Efecto"
    efecto.Enabled = false
    efecto.Size = 2
    efecto.Parent = lighting

    local inariTaisha = Instance.new("ColorCorrectionEffect")
    inariTaisha.Name = "Inari taisha"
    inariTaisha.Saturation = 0.05
    inariTaisha.TintColor = Color3.fromRGB(255, 224, 219)
    inariTaisha.Parent = lighting

    local normal = Instance.new("ColorCorrectionEffect")
    normal.Name = "Normal"
    normal.Enabled = false
    normal.Saturation = -0.2
    normal.TintColor = Color3.fromRGB(255, 232, 215)
    normal.Parent = lighting

    local sunRaysEffect = Instance.new("SunRaysEffect")
    sunRaysEffect.Intensity = 0.05
    sunRaysEffect.Parent = lighting

    local sunset = Instance.new("Sky")
    sunset.Name = "Sunset"
    sunset.SkyboxUp = "rbxassetid://323493360"
    sunset.SkyboxLf = "rbxassetid://323494252"
    sunset.SkyboxBk = "rbxassetid://323494035"
    sunset.SkyboxFt = "rbxassetid://323494130"
    sunset.SkyboxDn = "rbxassetid://323494368"
    sunset.SunAngularSize = 14
    sunset.SkyboxRt = "rbxassetid://323494067"
    sunset.Parent = lighting

    local takayama = Instance.new("ColorCorrectionEffect")
    takayama.Name = "Takayama"
    takayama.Enabled = false
    takayama.Saturation = -0.3
    takayama.Contrast = 0.1
    takayama.TintColor = Color3.fromRGB(235, 214, 204)
    takayama.Parent = lighting

    lighting.Brightness = 3.5
    lighting.ColorShift_Bottom = Color3.fromRGB(11, 0, 20)
    lighting.ColorShift_Top = Color3.fromRGB(240, 127, 14)
    lighting.OutdoorAmbient = Color3.fromRGB(34, 0, 49)
    lighting.ClockTime = 6.7
    lighting.FogColor = Color3.fromRGB(94, 76, 106)
    lighting.FogEnd = 1000
    lighting.FogStart = 0
    lighting.ExposureCompensation = 0.24
    lighting.ShadowSoftness = 0
    lighting.Ambient = Color3.fromRGB(59, 33, 27)
  elseif shader == "Fullbright New" then
    local bloomEffect3 = Instance.new("BloomEffect")
    bloomEffect3.Intensity = 0.1
    bloomEffect3.Threshold = 0
    bloomEffect3.Size = 100

    local sky4 = Instance.new("Sky")
    sky4.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=169210149"
    sky4.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=169210133"
    sky4.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=169210090"
    sky4.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=169210121"
    sky4.StarCount = 100
    sky4.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=169210108"
    sky4.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=169210143"
    sky4.Parent = bloomEffect3

    local sky5 = Instance.new("Sky")
    sky5.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=196263782"
    sky5.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky5.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky5.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky5.CelestialBodiesShown = false
    sky5.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=196263643"
    sky5.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky5.Parent = bloomEffect3

    bloomEffect3.Parent = lighting

    local bloomEffect4 = Instance.new("BloomEffect")
    bloomEffect4.Enabled = false
    bloomEffect4.Intensity = 0.35
    bloomEffect4.Threshold = 0.2
    bloomEffect4.Size = 56

    local sky6 = Instance.new("Sky")
    sky6.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=169210149"
    sky6.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=169210133"
    sky6.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=169210090"
    sky6.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=169210121"
    sky6.StarCount = 100
    sky6.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=169210108"
    sky6.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=169210143"
    sky6.Parent = bloomEffect4

    local sky7 = Instance.new("Sky")
    sky7.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=196263782"
    sky7.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky7.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky7.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky7.CelestialBodiesShown = false
    sky7.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=196263643"
    sky7.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky7.Parent = bloomEffect4

    bloomEffect4.Parent = lighting

    local blurEffect2 = Instance.new("BlurEffect")
    blurEffect2.Size = 2
    blurEffect2.Parent = lighting

    local blurEffect3 = Instance.new("BlurEffect")
    blurEffect3.Enabled = false
    blurEffect3.Size = 2
    blurEffect3.Parent = lighting

    local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
    colorCorrectionEffect.Saturation = 0.05
    colorCorrectionEffect.TintColor = Color3.fromRGB(255, 224, 219)
    colorCorrectionEffect.Parent = lighting

    local colorCorrectionEffect2 = Instance.new("ColorCorrectionEffect")
    colorCorrectionEffect2.Enabled = false
    colorCorrectionEffect2.Saturation = -0.2
    colorCorrectionEffect2.TintColor = Color3.fromRGB(255, 232, 215)
    colorCorrectionEffect2.Parent = lighting

    local sunRaysEffect2 = Instance.new("SunRaysEffect")
    sunRaysEffect2.Intensity = 0.05
    sunRaysEffect2.Parent = lighting

    local sky8 = Instance.new("Sky")
    sky8.SkyboxUp = "rbxassetid://323493360"
    sky8.SkyboxLf = "rbxassetid://323494252"
    sky8.SkyboxBk = "rbxassetid://323494035"
    sky8.SkyboxFt = "rbxassetid://323494130"
    sky8.SkyboxDn = "rbxassetid://323494368"
    sky8.SunAngularSize = 14
    sky8.SkyboxRt = "rbxassetid://323494067"
    sky8.Parent = lighting

    local colorCorrectionEffect3 = Instance.new("ColorCorrectionEffect")
    colorCorrectionEffect3.Enabled = false
    colorCorrectionEffect3.Saturation = -0.3
    colorCorrectionEffect3.Contrast = 0.1
    colorCorrectionEffect3.TintColor = Color3.fromRGB(235, 214, 204)
    colorCorrectionEffect3.Parent = lighting

    lighting.Brightness = 2
    lighting.ColorShift_Bottom = Color3.fromRGB(250, 250, 250)
    lighting.ColorShift_Top = Color3.fromRGB(250, 250, 250)
    lighting.OutdoorAmbient = Color3.fromRGB(150, 150, 150)
    lighting.ClockTime = 10
    lighting.FogColor = Color3.fromRGB(20, 20, 20)
    lighting.FogEnd = 10000
    lighting.FogStart = 0
    lighting.ExposureCompensation = 0.5
    lighting.ShadowSoftness = 0
    lighting.Ambient = Color3.fromRGB(50, 50, 50)
  elseif shader == "Desert New" then
    local bloomEffect5 = Instance.new("BloomEffect")
    bloomEffect5.Intensity = 0.1
    bloomEffect5.Threshold = 0
    bloomEffect5.Size = 100

    local sky9 = Instance.new("Sky")
    sky9.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=169210149"
    sky9.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=169210133"
    sky9.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=169210090"
    sky9.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=169210121"
    sky9.StarCount = 100
    sky9.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=169210108"
    sky9.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=169210143"
    sky9.Parent = bloomEffect5

    local sky10 = Instance.new("Sky")
    sky10.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=196263782"
    sky10.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky10.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky10.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky10.CelestialBodiesShown = false
    sky10.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=196263643"
    sky10.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky10.Parent = bloomEffect5

    bloomEffect5.Parent = lighting

    local bloomEffect6 = Instance.new("BloomEffect")
    bloomEffect6.Enabled = false
    bloomEffect6.Intensity = 0.35
    bloomEffect6.Threshold = 0.2
    bloomEffect6.Size = 56

    local sky11 = Instance.new("Sky")
    sky11.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=169210149"
    sky11.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=169210133"
    sky11.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=169210090"
    sky11.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=169210121"
    sky11.StarCount = 100
    sky11.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=169210108"
    sky11.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=169210143"
    sky11.Parent = bloomEffect6

    local sky12 = Instance.new("Sky")
    sky12.SkyboxUp = "serv.Http://www.roblox.com/asset/?id=196263782"
    sky12.SkyboxLf = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky12.SkyboxBk = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky12.SkyboxFt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky12.CelestialBodiesShown = false
    sky12.SkyboxDn = "serv.Http://www.roblox.com/asset/?id=196263643"
    sky12.SkyboxRt = "serv.Http://www.roblox.com/asset/?id=196263721"
    sky12.Parent = bloomEffect6

    bloomEffect6.Parent = lighting

    local blurEffect4 = Instance.new("BlurEffect")
    blurEffect4.Size = 2
    blurEffect4.Parent = lighting

    local blurEffect5 = Instance.new("BlurEffect")
    blurEffect5.Enabled = false
    blurEffect5.Size = 2
    blurEffect5.Parent = lighting

    local colorCorrectionEffect4 = Instance.new("ColorCorrectionEffect")
    colorCorrectionEffect4.Saturation = 0.05
    colorCorrectionEffect4.TintColor = Color3.fromRGB(255, 224, 219)
    colorCorrectionEffect4.Parent = lighting

    local colorCorrectionEffect5 = Instance.new("ColorCorrectionEffect")
    colorCorrectionEffect5.Enabled = false
    colorCorrectionEffect5.Saturation = -0.2
    colorCorrectionEffect5.TintColor = Color3.fromRGB(255, 232, 215)
    colorCorrectionEffect5.Parent = lighting

    local sunRaysEffect3 = Instance.new("SunRaysEffect")
    sunRaysEffect3.Intensity = 0.05
    sunRaysEffect3.Parent = lighting

    local sky13 = Instance.new("Sky")
    sky13.SkyboxUp = "rbxassetid://323493360"
    sky13.SkyboxLf = "rbxassetid://323494252"
    sky13.SkyboxBk = "rbxassetid://323494035"
    sky13.SkyboxFt = "rbxassetid://323494130"
    sky13.SkyboxDn = "rbxassetid://323494368"
    sky13.SunAngularSize = 14
    sky13.SkyboxRt = "rbxassetid://323494067"
    sky13.Parent = lighting

    local colorCorrectionEffect6 = Instance.new("ColorCorrectionEffect")
    colorCorrectionEffect6.Enabled = false
    colorCorrectionEffect6.Saturation = -0.3
    colorCorrectionEffect6.Contrast = 0.1
    colorCorrectionEffect6.TintColor = Color3.fromRGB(235, 214, 204)
    colorCorrectionEffect6.Parent = lighting

    lighting.Brightness = 2.5
    lighting.ColorShift_Bottom = Color3.fromRGB(240, 120, 20)
    lighting.ColorShift_Top = Color3.fromRGB(240, 127, 14)
    lighting.OutdoorAmbient = Color3.fromRGB(100, 50, 10)
    lighting.ClockTime = 7
    lighting.FogColor = Color3.fromRGB(100, 55, 20)
    lighting.FogEnd = 1000
    lighting.FogStart = 0
    lighting.ExposureCompensation = 0.5
    lighting.ShadowSoftness = 0
    lighting.Ambient = Color3.fromRGB(80, 40, 10)
  end
end

local function makeAngularVelocity(raidDecoy)
  local head = raidDecoy:WaitForChild("Head")
  local humanoidRootPart5 = raidDecoy:WaitForChild("HumanoidRootPart")
  raidDecoy.Name = "RaidDecoy"

  while v671.HouseRaidEn do
    if head:FindFirstChild("PartOwner") == nil
      or head:FindFirstChild("PartOwner")
        and head:FindFirstChild("PartOwner").Value ~= localPlayer.Name then
      f100(humanoidRootPart5, humanoidRootPart5.CFrame)
      local v742 = task
      local findFirstChild7 = humanoidRootPart5.FindFirstChild
      v742.wait()

      local raidSpin = findFirstChild7(humanoidRootPart5, "RaidSpin")
        or Instance.new("AngularVelocity", humanoidRootPart5)

      raidSpin.Name = "RaidSpin"
      raidSpin.MaxTorque = math.huge
      raidSpin.AngularVelocity = Vector3.new(100, 100, 100)
      raidSpin.RelativeTo = Enum.ActuatorRelativeTo.World

      raidSpin.Attachment0 = humanoidRootPart5:FindFirstChild("Attachment")
        or Instance.new("Attachment", humanoidRootPart5)
    end

    if head:FindFirstChild("PartOwner")
      and head:FindFirstChild("PartOwner").Value == localPlayer.Name then
      for _, v743 in pairs(workspace.PlotItems[v670.SelectedHouse]:GetChildren()) do
        if v743:IsA("Model") then
          for _, v744 in pairs(v743:GetChildren()) do
            if v744:IsA("BasePart") then
              for _, v745 in pairs(raidDecoy:GetChildren()) do
                if v745.Name == "Head" or v745.Name == "HumanoidRootPart"
                  or v745.Name == "Torso" or v745.Name == "Left Arm"
                  or v745.Name == "Right Arm" or v745.Name == "Left Leg"
                  or v745.Name == "Right Leg" then
                  v745.CFrame = v744.CFrame
                  v745.Velocity = v670.VectorZero
                end
              end
            end
          end
        end

        task.wait(0.1)
      end

      task.wait(0.01)
    end
  end
end

local f122

function f122(p348)
  if not p348 or not localPlayer then
    return false
  end
  local ok, res = pcall(function()
    return localPlayer:IsFriendsWith(p348.UserId)
  end)
  return ok and res == true
end

local function getPlayersList()
  v670.PlayersList = {}
  local okPlayers, list = pcall(function()
    return v663.Players:GetPlayers()
  end)
  if not okPlayers or type(list) ~= "table" then
    return v670.PlayersList
  end
  for _, value9 in ipairs(list) do
    if value9 and value9 ~= localPlayer then
      local label
      local okName, name = pcall(function() return value9.Name end)
      local okDisp, disp = pcall(function() return value9.DisplayName end)
      name = (okName and name) or "?"
      disp = (okDisp and disp) or name
      if f122(value9) then
        label = name .. " (" .. disp .. ") [[FRIEND]]"
      else
        label = name .. " (" .. disp .. ")"
      end
      v670.PlayersList[#v670.PlayersList + 1] = label
    end
  end
  return v670.PlayersList
end

local function f123(name4)
  f120(name4, "Left")
  task.wait(V)
  f120(name4, "Right")
  task.wait()
end

local function f124()
  local flag5 = true

  for _, value10 in ipairs(v663.Players:GetPlayers()) do
    if value10 and value10.Character and value10 ~= localPlayer then
      if not (v671.WhitelistBlobmanEn and f99(value10) or v671.WhitelistBlobmanEn and f122(value10)) then
        local character10 = getCharacter(value10)

        local humanoidRootPart6 = character10
        humanoidRootPart6 = character10 and character10:FindFirstChild("HumanoidRootPart")

        local character11 = getCharacter(localPlayer)

        local humanoidRootPart7 = character11
          and character11:FindFirstChild("HumanoidRootPart")

        local humanoid2 = character10 and character10:FindFirstChild("Humanoid")

        if humanoidRootPart6 and humanoidRootPart7 and humanoid2 and humanoid2.Health ~= 0 then
          if getMagnitude(humanoidRootPart7, humanoidRootPart6) < 30 then
            local v746 = flag5 and "Left" or "Right"
            f121(value10.Name, v746, true)
            flag5 = not flag5
            task.wait(v670.BlobmanDelay / 1000)
          end
        end
      end
    end
  end
end

local function f125()
  local flag6 = true

  for _, value11 in ipairs(v663.Players:GetPlayers()) do
    if value11 and value11.Character and value11 ~= localPlayer then
      if not (v671.WhitelistBlobmanEn and f99(value11) or v671.WhitelistBlobmanEn and f122(value11)) then
        local character12 = getCharacter(value11)

        local humanoidRootPart8 = character12
        humanoidRootPart8 = character12 and character12:FindFirstChild("HumanoidRootPart")

        local character13 = getCharacter(localPlayer)

        local humanoidRootPart9 = character13
          and character13:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart8 and humanoidRootPart9 then
          if getMagnitude(humanoidRootPart9, humanoidRootPart8) < 30 then
            local v747 = flag6 and "Left" or "Right"
            f120(value11.Name, v747)
            flag6 = not flag6
            task.wait(v670.BlobmanDelay / 1000)
          end
        end
      end
    end
  end
end

local function f126()
  local flag7 = true

  for _, value12 in ipairs(v663.Players:GetPlayers()) do
    if value12 and value12.Character and value12 ~= localPlayer then
      if not (v671.WhitelistBlobmanEn and f99(value12) or v671.WhitelistBlobmanEn and f122(value12)) then
        local character14 = getCharacter(value12)

        local humanoidRootPart10 = character14
          and character14:FindFirstChild("HumanoidRootPart")

        local character15 = getCharacter(localPlayer)

        local humanoidRootPart11 = character15
        humanoidRootPart11 = character15 and character15:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart10 and humanoidRootPart11 then
          if getMagnitude(humanoidRootPart11, humanoidRootPart10) < 30 then
            local v748 = flag7 and "Left" or "Right"
            f121(value12.Name, v748, false)
            flag7 = not flag7
            task.wait(v670.BlobmanDelay / 1000)
          end
        end
      end
    end
  end
end

local function f127()
  while v671.DestroyServerEn do
    f125()
    task.wait(v670.BlobmanDelay / 1000)
  end
end

local function f128()
  local flag8 = true

  for _, value13 in ipairs(v663.Players:GetPlayers()) do
    if value13 and value13.Character and value13 ~= localPlayer then
      if not (v671.WhitelistBlobmanEn and f99(value13) or v671.WhitelistBlobmanEn and f122(value13)) then
        local character16 = getCharacter(value13)

        local humanoidRootPart12 = character16
          and character16:FindFirstChild("HumanoidRootPart")

        local character17 = getCharacter(localPlayer)

        local humanoidRootPart13 = character17
          and character17:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart12 and humanoidRootPart13 then
          if getMagnitude(humanoidRootPart13, humanoidRootPart12) < 30 then
            local v749 = flag8 and "Left" or "Right"
            f120(value13.Name, v749)
            task.wait(v670.BlobmanDelay / 1000)
            f101(value13.Name, v749)
            flag8 = not flag8
            task.wait(v670.BlobmanDelay / 1000)

            if getParent() then
              getParent().HumanoidCreature.HipHeight = 20
              getParent().HumanoidCreature.PlatformStand = false
            end
          end
        end
      end
    end
  end
end

local function f129()
  local flag9 = true

  for _, value14 in ipairs(v663.Players:GetPlayers()) do
    if value14 and value14.Character and value14 ~= localPlayer then
      if not (v671.WhitelistBlobmanEn and f99(value14) or v671.WhitelistBlobmanEn and f122(value14)) then
        local character18 = getCharacter(value14)

        local humanoidRootPart14 = character18
        humanoidRootPart14 = character18 and character18:FindFirstChild("HumanoidRootPart")

        local character19 = getCharacter(localPlayer)

        local humanoidRootPart15 = character19
          and character19:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart14 and humanoidRootPart15 then
          if getMagnitude(humanoidRootPart15, humanoidRootPart14) < 30 then
            local v750 = flag9 and "Left" or "Right"
            f120(value14.Name, v750)
            task.wait(v670.BlobmanDelay / 1000)
            f101(value14.Name, v750)
            flag9 = not flag9
            task.wait(v670.BlobmanDelay / 1000)
          end
        end
      end
    end
  end
end

local function f130()
  while v671.KillServerEn do
    f124()
    task.wait(v670.BlobmanDelay / 1000)
  end
end

local function f131()
  while v671.LagServerEn do
    f126()
    task.wait(v670.BlobmanDelay / 1000)
  end
end

local function f132()
  while v671.BringServerEn do
    f129()
    task.wait(v670.BlobmanDelay / 1000)
  end
end

local function f133()
  while v671.KickServerEn do
    f128()
    task.wait(v670.BlobmanDelay / 1000)
  end
end

local function f134(findFirstChild8)
  if workspace:FindFirstChild(findFirstChild8.Name) then
    local character20 = getCharacter(localPlayer)
    local v751 = character20 and getHumanoidRootPart(character20)
    local character21 = getCharacter(findFirstChild8)
    local v752 = character21 and getHumanoidRootPart(character21)
    local v753 = character21 and getHumanoid(character21)
    local instance15 = character21 and getHead(character21)
    local instance16 = character21 and getTorso(character21)

    if instance16 then
      instance16:FindFirstChild("Neck")
    end

    local count6 = 0

    if v751 and v752 and v752.Position.Y < 2000 then
      local position2 = v752.Position
      local cframe3 = v751.CFrame
      task.spawn(f113)

      while count6 < 50
        and v753
        and v753.Health ~= 0
        and v752.Position.Y < 2000
        and workspace:FindFirstChild(findFirstChild8.Name)
        and (instance15:FindFirstChild("PartOwner") == nil
          or instance15:FindFirstChild("PartOwner")
            and instance15:FindFirstChild("PartOwner").Value ~= localPlayer.Name) do
        v751.CFrame = v752.CFrame
          + (v752.Position - position2) * localPlayer:GetNetworkPing() * 100

        v751.Velocity = v670.VectorZero

        f100(v752, v752.CFrame)
        task.wait()
        count6 = count6 + 1
      end

      if instance15:FindFirstChild("PartOwner")
        and instance15:FindFirstChild("PartOwner").Value == localPlayer.Name then
        v753:ChangeState(Enum.HumanoidStateType.Dead)
        task.wait()
        v666.DestroyLineEvent:FireServer(v752)

        v751.CFrame = cframe3
        v751.Velocity = v670.VectorZero

        v752.CFrame = CFrame.new(0, 9000000000, 0)
      end
    end
  end
end

local function f135()
  local grabAuraEn = v671.GrabAuraEn or v671.KillAuraEn or v671.DeleteAuraEn or v671.SkyAuraEn
    or v671.HellAuraEn

  while grabAuraEn do
    for _, v754 in pairs(v663.Players:GetPlayers()) do
      local instance17 = v754
      instance17 = v754 and getCharacter(v754)

      local humanoidRootPart16 = instance17 and instance17:FindFirstChild("HumanoidRootPart")

      local humanoid3 = instance17
      humanoid3 = instance17 and instance17:FindFirstChild("Humanoid")

      local head2 = instance17 and instance17:FindFirstChild("Head")
      local character22 = getCharacter(localPlayer)

      local v755 = character22
      v755 = character22 and getHumanoidRootPart(character22)

      if humanoidRootPart16 and head2 and humanoid3.Health ~= 0 and grabAuraEn
        and v754 ~= localPlayer and getMagnitude(humanoidRootPart16, v755) <= 25 then
        if not (v671.WhitelistBlobmanEn and f99(v754) or v671.WhitelistBlobmanEn and f122(v754)) then
          if v671.GrabAuraEn then
            v666.SetNetworkOwnerEvent:FireServer(
              humanoidRootPart16, humanoidRootPart16.CFrame
            )
          end

          if v671.KillAuraEn then
            f134(v754)
          end

          if v671.SkyAuraEn then
            task.spawn(function()
              v666.SetNetworkOwnerEvent:FireServer(
                humanoidRootPart16, humanoidRootPart16.CFrame
              )
            end)

            task.wait()

            makeLinearVelocity(
              humanoidRootPart16.Parent.Torso, "SkyAuraVelocity", Vector3.new(0, 150, 0), 60
            )
          end

          if v671.DeleteAuraEn then
            task.spawn(function()
              v666.SetNetworkOwnerEvent:FireServer(
                humanoidRootPart16, humanoidRootPart16.CFrame
              )
            end)

            task.wait()

            makeLinearVelocity(
              humanoidRootPart16.Parent.Torso, "KillAuraVelocity", Vector3.new(0, 10000, 0),
              60
            )
          end

          if v671.HellAuraEn then
            task.spawn(function()
              v666.SetNetworkOwnerEvent:FireServer(
                humanoidRootPart16, humanoidRootPart16.CFrame
              )
            end)

            task.wait()

            for _, v756 in pairs(v754.Character:GetChildren()) do
              if v756:IsA("Part") or v756:IsA("BasePart") then
                v756.CanCollide = false
              end
            end

            makeLinearVelocity(
              humanoidRootPart16.Parent.Torso, "HellAuraVelocity", Vector3.new(0, -5, 0), 60
            )
          end
        end
      end
    end

    task.wait()
  end
end

local function f136(text34)
  local split = text34:split(" ")
  local lower2 = split[1]:lower()
  local prefix = v670.Prefix
  local partOwner

  if #split == 2 then
    local v757 = f97(split[2]:lower())

    if v757 then
      local v758 = players[v757.Name]
      local character23 = getCharacter(localPlayer)
      local v759 = character23 and getHumanoidRootPart(character23)
      local character24 = getCharacter(v758)
      local humanoidRootPart17 = getHumanoidRootPart(character24)
      local head3 = getHead(character24)

      if v758 and humanoidRootPart17 and v759 and lower2 == prefix .. "kill" then
        v671.KillPlayerEn = true

        for i101 = 1, 2 do
          f134(v758)
        end

        v671.KillPlayerEn = false
      end

      if v758 and humanoidRootPart17 and v759
        and (lower2 == prefix .. "bring" or lower2 == prefix .. "br") and v759
        and humanoidRootPart17 then
        local cframe4 = v759.CFrame
        local count7 = 0

        local partOwner2 = head3:FindFirstChild("PartOwner")
          and head3:FindFirstChild("PartOwner").Value == localPlayer.Name

        repeat
          task.wait()
          v759.CFrame = humanoidRootPart17.CFrame * CFrame.new(0, 5, 0)
          f100(humanoidRootPart17, humanoidRootPart17.CFrame)
          count7 = count7 + 1

          partOwner = head3:FindFirstChild("PartOwner")
              and head3:FindFirstChild("PartOwner").Value == localPlayer.Name
            or count7 >= 50
        until partOwner

        humanoidRootPart17.CFrame = cframe4 * CFrame.new(0, 0, 2)
        v759.CFrame = cframe4
        v666.DestroyLineEvent:FireServer(humanoidRootPart17)
      end

      if v758 and humanoidRootPart17 and v759
        and (lower2 == prefix .. "lbbring" or lower2 == prefix .. "lbb") then
        for i102 = 1, 5 do
          f120(v758.Name, "Left")
          task.wait(0.15)
        end
      end

      if v758 and humanoidRootPart17 and v759
        and (lower2 == prefix .. "rbbring" or lower2 == prefix .. "rbb") then
        for i103 = 1, 5 do
          f120(v758.Name, "Right")
          task.wait(0.15)
        end
      end

      if v758 and humanoidRootPart17 and v759
        and (lower2 == prefix .. "dbbring" or lower2 == prefix .. "dbb") then
        for i104 = 1, 5 do
          f123(v758.Name)
          task.wait(0.15)
        end
      end

      if v758 and humanoidRootPart17 and v759
        and (lower2 == prefix .. "inputbring" or lower2 == prefix .. "ilb") then
        for i105 = 1, 5 do
          f121(v758.Name, "Left", false)
          task.wait(0.15)
        end
      end

      if v758 and humanoidRootPart17 and v759
        and (lower2 == prefix .. "inputkill" or lower2 == prefix .. "ilk") then
        for i106 = 1, 5 do
          f121(v758.Name, "Left", true)
          task.wait(0.15)
        end
      end

      if v758 and humanoidRootPart17 and v759
        and (lower2 == prefix .. "settarget" or lower2 == prefix .. "st") then
        local name5 = v758.Name
        local displayName = v758.DisplayName

        if not f122(v663.Players:FindFirstChild(name5)) then
          v670.SelectedPlayer = name5 .. " (" .. displayName .. ")"
        else
          v670.SelectedPlayer = name5 .. " (" .. displayName .. ") [[FRIEND]]"
        end

        if not table.find(v670.TargetPlayers, v670.SelectedPlayer) then
          table.insert(v670.TargetPlayers, v670.SelectedPlayer)
          table.insert(v670.BlobmanPlayers, v670.SelectedPlayer)

          v675.BlobbedDropdown:Refresh(f98(v670.BlobmanPlayers), true)
          v675.TargettedDropdown:Refresh(f98(v670.TargetPlayers), true)

          if not table.find(v670.TargetPlayers, v670.SelectedPlayer) then
            table.insert(v670.TargetPlayers, v670.SelectedPlayer)
          end

          if not table.find(v670.BlobmanPlayers, v670.SelectedPlayer) then
            table.insert(v670.BlobmanPlayers, v670.SelectedPlayer)
          end
        end

        v677.BlobmanTargetLabel:Set("Selected player: " .. v670.SelectedPlayer)
        v677.TargetLabel:Set("Selected player: " .. v670.SelectedPlayer)
      end

      if v758 and humanoidRootPart17 and v759 and lower2 == prefix .. "tp" then
        v759.CFrame = humanoidRootPart17.CFrame * CFrame.new(0, 5, 0)
      end

      if v758 and humanoidRootPart17 and v759
        and (lower2 == prefix .. "white" or lower2 == prefix .. "wh") then
        local name6 = v758.Name
        local displayName2 = v758.DisplayName

        if not f122(v663.Players:FindFirstChild(name6)) then
          v670.SelectedPlayer = name6 .. " (" .. displayName2 .. ")"
        else
          v670.SelectedPlayer = name6 .. " (" .. displayName2 .. ") [[FRIEND]]"
        end

        if not table.find(v670.WhitelistPlayers, v670.SelectedPlayer) then
          table.insert(v670.WhitelistPlayers, v670.SelectedPlayer)
          v675.WhitelistDropdown:Refresh(f98(v670.WhitelistPlayers), true)

          if not table.find(v670.WhitelistPlayers, v670.SelectedPlayer) then
            table.insert(v670.WhitelistPlayers, v670.SelectedPlayer)
          end
        end

        v677.WhitelistLabel:Set("Selected player: " .. v670.SelectedPlayer)
      end
    end
  elseif #split == 1 then
    if lower2 == prefix .. "iy" then
      loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
    end

    if lower2 == prefix .. "rj" then
      if #v663.Players:GetPlayers() <= 1 then
        localPlayer:Kick("Rejoining")
        task.wait()
        v663.TPS:Teleport(game.PlaceId, localPlayer)
      else
        v663.TPS:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
      end
    end
  end

  task.wait(0.1)
end

print("[The Worst] building UI…")
do
  local v760 = v664
  local m1kpVersionVersionTxt = (isfile and isfile("m1kp/version/version.txt") and readfile("m1kp/version/version.txt")) or "dev"
  local udim = UDim2.new(0, 500, 0, 350)
  local udim2 = UDim2.new(0, 500, 0, 200)
  local udim3 = UDim2.new(0, 9999, 0, 9999)

  local okWin, winOrErr = pcall(function()
    return v760:MakeWindow({
      Name = "The Worst",
      SubName = "FTAP | " .. m1kpVersionVersionTxt,
      IntroEnabled = false,
      Size = udim,
      MinSize = udim2,
      MaxSize = udim3,
      ShowIcon = true,
      Icon = "accessibility",
      Theme = "Default",
      Transparency = 0.35,
      ElementsTransparency = 0.5,
      ToggleUIKey = Enum.KeyCode.Tab,
    })
  end)
  if not okWin then
    error("[The Worst] MakeWindow failed: " .. tostring(winOrErr))
  end
  theWorstWindow = winOrErr
  print("[The Worst] Window created — press Tab if you do not see it")
  pcall(function()
    local bo = coreGui:FindFirstChild("BetterOrion")
    if not bo then return end
    bo.Enabled = true
    for _, ch in ipairs(bo:GetChildren()) do
      if ch:IsA("GuiObject") then
        ch.Visible = true
      end
    end
  end)
end

do
  -- do NOT hide UI during setup (old script set Visible=false and only re-showed at the very end)
  task.spawn(function()
    pcall(LoadTheme, "autoload_theme", true)
  end)
  local okTab, errTab = pcall(function()
    v668.GrabTab = theWorstWindow:MakeTab({ Name = "Line", Icon = "hand", PremiumOnly = false })
  end)
  if not okTab then
    warn("[The Worst] MakeTab failed: ", errTab)
  else
    print("[The Worst] First tab created")
  end
end

v673.strength_section = v668.GrabTab:AddSection({ Name = "Strength", Side = "Left" })

v673.strength_section:AddToggle({
  Name = "Super strength",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "strength_toggle",
  Callback = function(value15)
    v671.SuperLineStrengthEn = value15
    makeLinearVelocity3()
  end,
})

v673.strength_section:AddSlider({
  Name = "Strength",
  Min = 100,
  Max = 10000,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 50,
  Default = v670.LineStength,
  Flag = "strength_slider",
  Callback = function(value16) v670.LineStength = value16 end,
})

v673.line_section = v668.GrabTab:AddSection({ Name = "Line", Side = "Left" })

v673.line_section:AddToggle({
  Name = "Infinite line",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "infline_toggle",
  Callback = function(value17)
    v671.InfLineEn = value17
    f116()
  end,
})

v673.line_section:AddSlider({
  Name = "Line speed",
  Min = 1,
  Max = 100,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 1,
  Default = v670.LineSpeed,
  Flag = "linespeed_slider",
  Callback = function(value18) v670.LineSpeed = value18 end,
})

v673.grabs_section = v668.GrabTab:AddSection({ Name = "Grabs", Side = "Right" })

v673.grabs_section:AddToggle({
  Name = "Massless Grab",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "masslessgrab_toggle",
  Callback = function(value19)
    v671.MasslessGrabEn = value19
    f115()
  end,
})

v673.grabs_section:AddToggle({
  Name = "Open Grab",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "opengrab_toggle",
  Callback = function(value20)
    v671.OpenGrabEn = value20

    if v671.OpenGrabEn then
      while v671.OpenGrabEn do
        local v761

        ok, v761 = pcall(function()
          local grabParts2 = workspace:FindFirstChild("GrabParts")

          if grabParts2 and grabParts2.Name == "GrabParts" then
            grabParts2.DragPart.AlignOrientation.MaxTorque = 0
          end
        end)

        result = v761
        task.wait(0.01)
      end
    end
  end,
})

v673.grabs_section:AddToggle({
  Name = "Burn Grab",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "burngrab_toggle",
  Callback = function(value21)
    v671.BurnGrabEn = value21

    if v671.BurnGrabEn then
      f115()
    end
  end,
})

v673.grabs_section:AddToggle({
  Name = "Kill Grab",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "killgrab_toggle",
  Callback = function(value22)
    v671.KillGrabEn = value22
    f115()
  end,
})

v673.grabs_section:AddToggle({
  Name = "Sky Grab",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "skygrab_toggle",
  Callback = function(value23)
    v671.SkyGrabEn = value23

    if v671.SkyGrabEn then
      f115()
    else
      if not getgenv().LoadedM1KP then
        return
      end

      for _, v762 in pairs(v663.Players:GetPlayers()) do
        local torso = getCharacter(v762):FindFirstChild("Torso")

        if torso then
          for _, v763 in pairs(torso:GetChildren()) do
            if v763.Name == "SkyGrabVelocity" and v763:IsA("LinearVelocity") then
              v763:Destroy()
            end
          end
        end
      end
    end
  end,
})

v673.grabs_section:AddToggle({
  Name = "Noclip Grab",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "noclipgrab_toggle",
  Callback = function(value24)
    v671.NoclipGrabEn = value24
    f115()
  end,
})

task.wait()

v668.AuraTab = theWorstWindow:MakeTab({
  Name = "Aura",
  Icon = "person-standing",
  PremiumOnly = false,
})

v673.auars_section = v668.AuraTab:AddSection({ Name = "Aura", Side = "Left" })

v673.auars_section:AddToggle({
  Name = "Grab Aura",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "grabaura_toggle",
  Callback = function(value25)
    v671.GrabAuraEn = value25
    f135()
  end,
})

v673.auars_section:AddToggle({
  Name = "Kill Aura",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "killaura_toggle",
  Callback = function(value26)
    v671.KillAuraEn = value26
    f135()
  end,
})

v673.auars_section:AddToggle({
  Name = "Sky Aura",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "skyaura_toggle",
  Callback = function(value27)
    v671.SkyAuraEn = value27
    f135()
  end,
})

v673.auars_section:AddToggle({
  Name = "Delete Aura",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "deleteaura_toggle",
  Callback = function(value28)
    v671.DeleteAuraEn = value28
    f135()
  end,
})

v673.auars_section:AddToggle({
  Name = "Hell Aura",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "hellaura_toggle",
  Callback = function(value29)
    v671.HellAuraEn = value29
    f135()
  end,
})

v673.auars_section:AddToggle({
  Name = "Whitelist friends",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "killaura_toggle",
  Callback = function(value30) v671.WhitelistAuraEn = value30 end,
})

task.wait()

v668.DefenseTab = theWorstWindow:MakeTab({
  Name = "Defense",
  Icon = "shield",
  PremiumOnly = false,
})

v673.defense_section = v668.DefenseTab:AddSection({ Name = "Default", Side = "Left" })

v673.defense_section:AddButton({
  Name = "Delete legs",
  Callback = function()
    if getCharacter(localPlayer) ~= nil then
      task.spawn(function() RagdollSec() end)
      task.wait(0.1)

      local character25 = getCharacter(localPlayer)
      local rightLeg = character25:FindFirstChild("Right Leg")
      local leftLeg = character25:FindFirstChild("Left Leg")

      local clone = rightLeg:Clone()
      clone.Parent = character25
      clone.BallSocketConstraint:Destroy()

      task.wait(0.1)
      rightLeg.CFrame = CFrame.new(0, -59999, 0)
      leftLeg.CFrame = CFrame.new(0, -59999, 0)
      task.wait()

      cup = f96("CupMugBrown", getHumanoidRootPart(getCharacter(localPlayer)).CFrame)
      cup = v667.MyToys:WaitForChild("CupMugBrown")

      f100(getHumanoidRootPart(character25), CFrame.new(cup.Hitbox.Position))
      task.wait()
      f105(cup)

      clone.CFrame = CFrame.new(0, 9999999, 0)
      clone.Massless = true
    end
  end,
})

v673.defense_section:AddToggle({
  Name = "Anti ragdoll",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antiragdoll_toggle",
  Callback = function(value31)
    v671.AntiRagdollEn = value31

    if v671.AntiRagdollEn then
      v678.AntiRagdollConn = v663.RunS.Heartbeat:Connect(function()
        local character26 = getCharacter(localPlayer)
        local instance18 = character26 and getHumanoid(character26)

        if instance18 and character26 and getHumanoidRootPart(character26) then
          if instance18:FindFirstChild("Ragdolled") and instance18.Ragdolled.Value then
            instance18:ChangeState(Enum.HumanoidStateType.GettingUp)

            if character26:FindFirstChild("Left Leg")
              and character26:FindFirstChild("Right Leg") then
              if character26["Left Leg"]:FindFirstChild("BallSocketConstraint")
                and character26["Right Leg"]:FindFirstChild("BallSocketConstraint") then
                character26["Left Leg"].BallSocketConstraint.Parent = lighting
                character26["Right Leg"].BallSocketConstraint.Parent = lighting
              end

              character26["Left Leg"].CFrame = CFrame.new(0, 10000, 0)
              character26["Right Leg"].CFrame = CFrame.new(0, 10000, 0)

              task.wait(0.1)
            end
          elseif character26:FindFirstChild("Left Leg")
            and character26:FindFirstChild("Right Leg") then
            if lighting:FindFirstChild("BallSocketConstraint") then
              lighting.BallSocketConstraint.Parent = character26["Right Leg"]:FindFirstChild("BallSocketConstraint")
                  and character26["Left Leg"]
                or character26["Right Leg"]

              task.wait(0.1)
            end
          end
        end

        task.wait(0.1)
      end)
    elseif v678.AntiRagdollConn then
      v678.AntiRagdollConn:Disconnect()
      v678.AntiRagdollConn = nil
    end
  end,
})

v673.defense_section:AddToggle({
  Name = "Anti Grab - old",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antigrabold_toggle",
  Callback = function(value32)
    v671.OldAntiGrab = value32

    if v671.OldAntiGrab then
      v678.OldAntiGrabConn = v663.RunS.Heartbeat:Connect(function()
        local character27 = getCharacter(localPlayer)
        local v764 = character27 and getHumanoidRootPart(character27)
        local v765 = character27 and getHumanoid(character27)
        local v766 = character27 and getHead(character27)

        if v764 and localPlayer.IsHeld.Value then
          v764.Anchored = true
          v666.StruggleEvent:FireServer()
          task.wait(0.01)
          v764.Anchored = false
        end
      end)
    elseif v678.OldAntiGrabConn then
      v678.OldAntiGrabConn:Disconnect()
      v678.OldAntiGrabConn = nil
    end
  end,
})

v673.defense_section:AddToggle({
  Name = "Anti Grab - new",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antigrabnew_toggle",
  Callback = function(value33)
    v671.NewAntiGrab = value33

    while v671.NewAntiGrab do
      local character28 = getCharacter(localPlayer)
      local v767 = character28 and getHumanoidRootPart(character28)
      local v768 = character28 and getHumanoid(character28)
      local instance19 = character28 and getHead(character28)
      local cframe5

      while v767 and not instance19:FindFirstChild("PartOwner") do
        cframe5 = v767.CFrame
        task.wait(0.5)
      end

      if instance19 and v767 and instance19:FindFirstChild("PartOwner") then
        localPlayer.IsHeld.Value = false

        v666.StruggleEvent:FireServer()
        v666.RagdollEvent:FireServer(v767, 0)

        v768:ChangeState(Enum.HumanoidStateType.GettingUp)
        task.wait(0.1)
        v767.CFrame = cframe5 or v767.CFrame
      end

      task.wait(0.01)
    end
  end,
})

v673.defense_section:AddToggle({
  Name = "Anti explosion",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antiexplosion_toggle",
  Callback = function(value34)
    v671.AntiExplosion = value34
    f119()
  end,
})

v673.defense_section:AddToggle({
  Name = "Lock position",
  Default = false,
  Save = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "lockpos_toggle",
  Callback = function(value35)
    v671.LockPositionEn = value35
    local flag10 = false
    local cframe6

    while v671.LockPositionEn do
      local character29 = getCharacter(localPlayer)
      local v769 = character29 and getHumanoidRootPart(character29)

      if v769 and character29 and getHead(character29) then
        if not flag10 then
          if not cframe6 then
            cframe6 = v769.CFrame
          else
            v769.CFrame = cframe6
            v769.Velocity = Vector3.zero
          end

          task.wait()
        end

        if v663.UIS:IsKeyDown(v669.w) then
          cframe6 = nil
        end

        if v663.UIS:IsKeyDown(v669.a) then
          cframe6 = nil
        end

        if v663.UIS:IsKeyDown(v669.s) then
          cframe6 = nil
        end

        if v663.UIS:IsKeyDown(v669.d) then
          cframe6 = nil
          flag10 = true
        else
          flag10 = false
        end
      end

      task.wait()
    end
  end,
})

v673.defense_section:AddToggle({
  Name = "Gucci",
  Default = false,
  Save = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "gucci_toggle",
  Callback = function(value36)
    v671.AntiGucciEn = value36

    task.spawn(function()
      while v671.AntiGucciEn do
        local character30 = getCharacter(localPlayer)
        local v770 = character30 and getHumanoidRootPart(character30)

        if v770 then
          v666.RagdollEvent:FireServer(v770, 0)
        end

        task.wait(0.001)
      end
    end)

    task.delay(60, function()
      if v671.AntiGucciEn then
        v671.AntiGucciEn = false
        v664.Flags.gucci_toggle:Set(false)
      end
    end)

    while v671.AntiGucciEn do
      local character31 = getCharacter(localPlayer)
      local v771 = character31 and getHumanoidRootPart(character31)
      local v772 = character31 and getHumanoid(character31)
      local parent6 = v772.SeatPart and v772.SeatPart.Parent

      if v772 and v771 and parent6 then
        local cframe7 = v771.CFrame

        repeat
          v772:ChangeState(Enum.HumanoidStateType.Jumping)
          task.wait()
        until parent6.VehicleSeat.Occupant ~= v772

        if parent6.Parent.Parent.Name ~= "PlotItems" then
          local instance20 = Instance.new("BodyPosition", soundpart)
          instance20.MaxForce = v670.VectorInf
          instance20.Position = Vector3.new(0, 10000, 0)
          instance20.D = 100
        end

        task.wait(0.1)

        v771.CFrame = cframe7
        v771.Velocity = v670.VectorZero

        task.wait()
        v671.AntiGucciEn = false
        v664.Flags.gucci_toggle:Set(false)
      end

      task.wait()
    end
  end,
})

v672.gucci = v673.defense_section:AddBind({
  Name = "Blobman gucci",
  Default = "",
  Hold = false,
  Flag = "instagucci_bind",
  Callback = function()
    local character32 = getCharacter(localPlayer)
    local v773 = character32 and getHumanoidRootPart(character32)
    local v774 = character32 and getHumanoid(character32)

    if v773 then
      v671.insta_gucci = true
      task.delay(1, function() v671.insta_gucci = false end)
      f96("CreatureBlobman", v773.CFrame)
    end
  end,
})

v672.tractorgucci = v673.defense_section:AddBind({
  Name = "Tractor gucci",
  Default = "",
  Hold = false,
  Flag = "tractorgucci_bind",
  Callback = function()
    local character33 = getCharacter(localPlayer)
    local v775 = character33 and getHumanoid(character33)
    local v776 = character33 and getHumanoidRootPart(character33)

    if v776 then
      v671.tractor_gucci = true
      task.wait()
      f96("TractorGreen", v776.CFrame)
      task.delay(3, function() v671.tractor_gucci = false end)
    end
  end,
})

v672.traingucci = v673.defense_section:AddBind({
  Name = "Train gucci",
  Default = "",
  Hold = false,
  Flag = "traingucci_bind",
  Callback = function()
    local character34 = getCharacter(localPlayer)
    local v777 = character34 and getHumanoid(character34)
    local v778 = character34 and getHumanoidRootPart(character34)

    if v778 then
      local cframe8 = v778.CFrame

      if not workspace.Map.AlwaysHereTweenedObjects:FindFirstChild("Train") then
        makeSound("96867813755421")
        f92("Train not found", "Use other gucci", 3)
        return
      end

      local seat = workspace.Map.AlwaysHereTweenedObjects.Train.Object.ObjectModel.Seat

      task.spawn(function()
        local v779 = tick() + 3

        while tick() < v779 do
          v666.RagdollEvent:FireServer(v778, 0)
          task.wait()
        end
      end)

      task.wait(0.01)

      repeat
        seat:Sit(v777)
        task.wait()
      until seat.Occupant == v777

      task.wait(0.1)

      repeat
        v777:ChangeState(Enum.HumanoidStateType.Jumping)
        task.wait()
      until seat.Occupant ~= v777

      task.wait(0.02)

      v778.CFrame = cframe8
      v778.Velocity = v670.VectorZero
    end
  end,
})

v673.defense_section:AddButton({
  Name = "Destroy gucci",
  Callback = function()
    local character35 = getCharacter(localPlayer)
    local v780 = character35 and getHumanoid(character35)

    if v780 then
      v780.Sit = true
      task.wait(0.1)
      v780.Sit = false
    end
  end,
})

v673.antiblob_section = v668.DefenseTab:AddSection({ Name = "Anti blobman", Side = "Right" })

v673.antiblob_section:AddToggle({
  Name = "Anti blobman",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antiblobman_toggle",
  Callback = function(value37)
    v671.AntiBlobmanEn = value37

    while v671.AntiBlobmanEn do
      local character36 = getCharacter(localPlayer)
      local instance21 = character36 and getHumanoidRootPart(character36)

      if instance21 then
        if instance21:FindFirstChild("RootAttachment") then
          task.wait(0.5)
          instance21.RootAttachment:Destroy()
        end

        instance21.Massless = false
      end

      task.wait()
    end
  end,
})

v673.antiblob_section:AddToggle({
  Name = "Anti blobman Aura Grab",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antiblobmanaura_toggle",
  Callback = function(value38)
    v671.AntiBlobmanGrabAuraEn = value38

    while v671.AntiBlobmanGrabAuraEn do
      for _, v781 in pairs(v663.Players:GetPlayers()) do
        if v781 and v781.Character then
          local character37 = getCharacter(v781)

          local v782 = character37
          v782 = character37 and getHumanoidRootPart(character37)

          if character37 then
            getHumanoid(character37)
          end

          local character38 = getCharacter(localPlayer)

          local v783 = character38
          v783 = character38 and getHumanoidRootPart(character38)

          if v781 and v781.Name ~= localPlayer.Name then
            local humanoid4 = getHumanoid(character37)

            if v782 and v783 and humanoid4 then
              if humanoid4.SeatPart and humanoid4.SeatPart.Parent
                and humanoid4.SeatPart.Parent.Name ~= nil
                and humanoid4.SeatPart.Parent.Name == "CreatureBlobman" then
                if getMagnitude(v782, v783) <= 19 then
                  f100(v782, v782.CFrame)
                  task.wait()
                end
              end
            end
          end

          task.wait()
        end
      end

      task.wait()
    end
  end,
})

v673.antilagg_section = v668.DefenseTab:AddSection({ Name = "Anti lagg", Side = "Right" })

v673.antilagg_section:AddToggle({
  Name = "Anti lagg",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antilagg_toggle",
  Callback = function(value39)
    v671.AntiLaggEn = value39
    v667.BeamMove.Disabled = v671.AntiLaggEn

    if not v671.AntiLaggEn then
      v678.workspacedescadded = workspace.DescendantAdded:Connect(function(descendant)
        if descendant.Name == "GrabBeam" then
          v670.LinesPer01Sec = v670.LinesPer01Sec + 1
          v670.LineOwner = descendant.Parent.Parent.Parent
        end
      end)
    elseif v678.workspacedescadded then
      v678.workspacedescadded:Disconnect()
      v678.workspacedescadded = nil
    end
  end,
})

v673.antilagg_section:AddToggle({
  Name = "Auto anti lagg",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "autoantilagg_toggle",
  Callback = function(value40)
    v671.AutoAntiLagEn = value40
    local v784 = tick()
    v670.LinesPer01Sec = 0

    while v671.AutoAntiLagEn do
      while not getgenv().LoadedM1KP do
        task.wait(0.1)
        v670.LinesPer01Sec = 0
      end

      if v784 - tick() <= 0.02 and v670.LinesPer01Sec >= 100 then
        if v664.Flags.antilagg_toggle.Value ~= true then
          tick()
          v670.LinesPer01Sec = 0
          v664.Flags.antilagg_toggle:Set(true)
          local pl = v670.LineOwner and v663.Players:GetPlayerFromCharacter(v670.LineOwner)
          local displayName3 = pl and pl.DisplayName or "?"
          local name7 = pl and pl.Name or "?"
          makeSound("96867813755421")

          f92(
            (displayName3 .. " (" .. name7 .. ")") .. " is lagging",
            "Anti lag has been enabled", 5
          )
        end
      end

      v784 = tick()
      v670.LinesPer01Sec = 0
      task.wait()
    end
  end,
})

-- https://leakd.fr
v673.antilagg_section:AddToggle({
  Name = "Anti sticky lag",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antistickylag_toggle",
  Callback = function(value41)
    v671.AntiShurikenLagEn = value41
    v667.PlayerScripts.StickyPartsTouchDetection.Disabled = v671.AntiShurikenLagEn
  end,
})

v673.other_section = v668.DefenseTab:AddSection({ Name = "Other", Side = "Left" })

v673.other_section:AddToggle({
  Name = "Anti Burn",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antiburn_toggle",
  Callback = function(value42)
    v671.AntiBurnEn = value42
    f112()
  end,
})

v673.other_section:AddToggle({
  Name = "Anti void",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antivoid_toggle",
  Callback = function(value43)
    v671.AntiVoidEn = value43

    if v671.AntiVoidEn then
      workspace.FallenPartsDestroyHeight = "nan"
    else
      workspace.FallenPartsDestroyHeight = -100
    end
  end,
})

v673.other_section:AddToggle({
  Name = "Anti kick (ninja shuriken)",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antikick_toggle",
  Callback = function(value44)
    v671.AntiKickEn = value44

    while v671.AntiKickEn do
      local character39 = getCharacter(localPlayer)
      local v785 = character39 and getHumanoidRootPart(character39)

      if v785 and localPlayer.CanSpawnToy.Value then
        local antiKickShuriken = getFindFirstChild("AntiKickShuriken")
          or v667.MyToys:FindFirstChild("AntiKickShuriken")
          or f96("NinjaShuriken", v785.CFrame * CFrame.new(-5, -10, 0))
      end

      task.wait(0.05)
    end
  end,
})

v673.other_section:AddToggle({
  Name = "Anti kick (reset)",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antikickreset_toggle",
  Callback = function(value45)
    v671.AntiKickResetEn = value45

    if v671.AntiKickResetEn then
      v678.antikick_reset_conn = v666.ACEvent.OnClientEvent:Connect(function(p349)
        if p349 == "Flying" then
          local character40 = getCharacter(localPlayer)
          local v786 = character40 and getHumanoid(character40)

          if v786 then
            v786:ChangeState(Enum.HumanoidStateType.Dead)
          end
        end
      end)
    elseif v678.antikick_reset_conn then
      v678.antikick_reset_conn:Disconnect()
      v678.antikick_reset_conn = nil
    end
  end,
})

v673.other_section:AddToggle({
  Name = "Auto sit blobman",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "autositblobman_toggle",
  Callback = function(value46)
    v671.AutoSitBlobmanEn = value46

    while v671.AutoSitBlobmanEn and task.wait() do
      local character41 = getCharacter(localPlayer)
      local v787 = character41 and getHumanoidRootPart(character41)
      local v788 = character41 and getHumanoid(character41)
      local creatureBlobman3 = v667.MyToys:FindFirstChild("CreatureBlobman")

      if not creatureBlobman3 then
        creatureBlobman3 = f96("CreatureBlobman", v787.CFrame)

        v667.MyToys.ChildAdded:Once(function(creatureBlobman4)
          if creatureBlobman4.Name == "CreatureBlobman" then
            creatureBlobman3 = creatureBlobman4
          end
        end)
      end

      creatureBlobman3 = v667.MyToys:WaitForChild("CreatureBlobman", 0.5)

      if creatureBlobman3 then
        local vehicleSeat = creatureBlobman3:FindFirstChild("VehicleSeat")
          or creatureBlobman3:WaitForChild("VehicleSeat", 0.5)

        if vehicleSeat then
          vehicleSeat:Sit(v788)
        end
      end
    end
  end,
})

v673.other_section:AddToggle({
  Name = "Anti input lag",
  Default = false,
  Flag = "anti_input_lag_toggle",
  Callback = function(value47)
    v671.AntiInputLagEn = value47

    while v671.AntiInputLagEn and task.wait() do
      if burger then
        burger:FindFirstChild("HoldPart")
      end

      local character42 = getCharacter(localPlayer)
      local v789 = character42 and getHumanoidRootPart(character42)

      local foodHamburger = v667.MyToys:FindFirstChild("FoodHamburger")
        or v789 and f96("FoodHamburger", v789.CFrame)

      if v789 and foodHamburger and foodHamburger:FindFirstChild("HoldPart")
        and foodHamburger.HoldPart:FindFirstChild("RigidConstraint") then
        local attachment1 = foodHamburger.HoldPart.RigidConstraint.Attachment1
        local holdItemRemoteFunction = foodHamburger.HoldPart.HoldItemRemoteFunction
        local dropItemRemoteFunction = foodHamburger.HoldPart.DropItemRemoteFunction

        if attachment1 ~= nil and attachment1.Parent.Parent.Name ~= localPlayer.Name then
          f105(foodHamburger)
        end

        task.spawn(function()
          holdItemRemoteFunction:InvokeServer(foodHamburger, character42)
        end)

        task.wait(0.05)

        task.spawn(function()
          dropItemRemoteFunction:InvokeServer(
            foodHamburger, v789.CFrame * CFrame.new(0, 10000, 0), Vector3.zero
          )
        end)
      end

      task.wait(0.01)
    end
  end,
})

v673.other_section:AddToggle({
  Name = "Water walk",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "waterwalk_toggle",
  Callback = function(value48) end,
})

v673.rinnegan_section = v668.DefenseTab:AddSection({ Name = "Auto-attacker", Side = "Right" })

v673.rinnegan_section:AddToggle({
  Name = "Rinnegan",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "rinnegan_toggle",
  Callback = function(value49)
    v671.RinneganEn = value49

    while v671.RinneganEn do
      local character43 = getCharacter(localPlayer)
      local v790 = character43 and getHumanoidRootPart(character43)
      local v791 = character43 and getHumanoid(character43)
      local instance22 = character43 and getHead(character43)
      local partOwner3 = instance22 and instance22:FindFirstChild("PartOwner")

      if character43 and v790 and v791 and instance22 and partOwner3 then
        local findFirstChild9 = v663.Players:FindFirstChild(partOwner3.Value)
        local character44 = getCharacter(findFirstChild9)
        local v792 = character44 and getHumanoidRootPart(character44)
        local v793 = character44 and getHumanoid(character44)
        local v794 = character44 and getHead(character44)

        if findFirstChild9 and v792 and v670.Mode == "Kill" then
          f134(findFirstChild9)
        elseif findFirstChild9 and v792 and v670.Mode == "Grab" then
          f100(v792, v792.CFrame)
        elseif findFirstChild9 and v792 and v670.Mode == "Fling" then
          f100(v792, v792.CFrame)
          makeLinearVelocity(v792, "Fling", v794.CFrame.LookVector * -v670.LineStength, 2)
        end
      end

      task.wait()
    end
  end,
})

v673.rinnegan_section:AddDropdown({
  Name = "Attack Mode",
  Default = "",
  Options = { "Grab", "Kill", "Fling" },
  Flag = "rinnegan_mode_dropdown",
  Callback = function(value50) v670.Mode = value50 end,
})

v673.blobman_section = v668.DefenseTab:AddSection({ Name = "Seat", Side = "Right" })

v673.blobman_section:AddToggle({
  Name = "Anti seat reset",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antiseatreset_toggle",
  Callback = function(value51)
    v671.AntiSeatResetEn = value51
    local seatPart2, v795

    while v671.AntiSeatResetEn and task.wait() do
      local character45 = getCharacter(localPlayer)

      if character45 then
        local humanoid5 = getHumanoid(character45)

        if humanoid5 then
          if humanoid5.SeatPart then
            v795 = true
            seatPart2 = humanoid5.SeatPart
          else
            v795 = false
          end

          if localPlayer.IsHeld.Value and v795 then
            while localPlayer.IsHeld.Value and task.wait(0.3) do
              task.wait()
            end

            while humanoid5.SeatPart ~= seatPart2 and task.wait(0.3) do
              seatPart2:Sit(humanoid5)
            end
          end
        end
      end
    end
  end,
})

v673.farm_section = v668.DefenseTab:AddSection({ Name = "Farm", Side = "Right" })

v673.farm_section:AddToggle({
  Name = "Auto save house time",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "autohouse_toggle",
  Callback = function(value52)
    v671.AutoHouseEn = value52
    local character46 = getCharacter(localPlayer)
    local v796 = character46 and getHumanoidRootPart(character46)

    while v671.AutoHouseEn do
      local character47 = getCharacter(localPlayer)
      local v797 = character47 and getHumanoidRootPart(character47)

      for i107 = 1, 5 do
        local plotSign = workspace.Plots["Plot" .. i107]:FindFirstChild("PlotSign")
        local thisPlotsOwners2 = plotSign:FindFirstChild("ThisPlotsOwners")

        local value53 = thisPlotsOwners2
        value53 = thisPlotsOwners2 and thisPlotsOwners2:FindFirstChild("Value")

        local grabParts3 = workspace:FindFirstChild("GrabParts")

        local part14 = grabParts3
        part14 = grabParts3 and grabParts3:FindFirstChild("GrabPart").WeldConstraint.Part1

        if value53 and value53.Value == localPlayer.Name then
          local timeRemainingNum = value53.TimeRemainingNum
          local metal = plotSign.Parent.TeslaCoil.Metal

          if timeRemainingNum.Value <= 15 then
            if part14 then
              local bodyPosition = part14:FindFirstChild("BodyPosition")

              local instance23 = bodyPosition
              instance23 = bodyPosition or Instance.new("BodyPosition", part14)
              instance23.D = 100
              instance23.MaxForce = v670.VectorInf
              instance23.Position = part14.Position
            end

            local cframe9 = v797.CFrame * CFrame.new(0, 5, 0)

            v671.FigureGrabEn = false
            v671.ControlFlyEn = false

            while timeRemainingNum.Value <= 15 do
              local character48 = getCharacter(localPlayer)
              v797 = character48 and getHumanoidRootPart(character48)

              if cframe9 == nil then
                cframe9 = v797.CFrame * CFrame.new(0, 5, 0)
              end

              if v797 then
                v797.CFrame = metal.CFrame * CFrame.new(0, -5, 0)
              end

              task.wait()
            end

            v797.CFrame = cframe9
            v797.Velocity = v670.VectorZero

            v671.FigureGrabEn = true
            v671.ControlFlyEn = true

            if part14 then
              if part14:FindFirstChild("BodyPosition") then
                part14:FindFirstChild("BodyPosition"):Destroy()
                part14.Velocity = v670.VectorZero
              end
            end
          end
        end
      end

      task.wait(0.5)
    end
  end,
})

task.wait()
v668.FunTab = theWorstWindow:MakeTab({ Name = "Fun", Icon = "banana", PremiumOnly = false })
v673.on_grabbed_section = v668.FunTab:AddSection({ Name = "On grabbed", Side = "Left" })

v674.ragdoll_toggle = v673.on_grabbed_section:AddToggle({
  Name = "Ragdoll",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "ragdollflag_toggle",
  Callback = function(value54)
    v671.RagdollMeEn = value54
    f117()
  end,
})

v673.on_grabbed_section:AddToggle({
  Name = "Loop ragdoll",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "loopragdoll_toggle",
  Callback = function(value55)
    v671.LoopRagdollMeEn = value55

    while v671.LoopRagdollMeEn do
      RagdollSec()
      task.wait(1)
    end
  end,
})

v673.funline_section = v668.FunTab:AddSection({ Name = "Server", Side = "Right" })

v673.funline_section:AddToggle({
  Name = "Long line",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "longline_toggle",
  Callback = function(value56)
    v671.LongLineEn = value56

    while v671.LongLineEn do
      f102(999999)
      task.wait(0.01)
    end
  end,
})

v673.funline_section:AddToggle({
  Name = "Invisible line",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "invisibleline_toggle",
  Callback = function(value57)
    v671.InvisLineEn = value57

    while v671.InvisLineEn do
      v666.CreateLineEvent:FireServer()
      task.wait(0.01)
    end
  end,
})

v673.funline_section:AddToggle({
  Name = "Line lag server",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "linelag_toggle",
  Callback = function(value58)
    v671.LineLaggEn = value58
    local humanoidRootPart18 = getHumanoidRootPart(getCharacter(localPlayer))

    while v671.LineLaggEn do
      for i108 = 1, v670.LagIntense do
        v666.CreateLineEvent:FireServer(humanoidRootPart18, humanoidRootPart18.CFrame)
      end

      task.wait(v670.LagDelay)
    end
  end,
})

v673.funline_section:AddToggle({
  Name = "Packet lag server",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "packetlag_toggle",
  Callback = function(value59)
    v671.PacketLaggEn = value59
    getHumanoidRootPart(getCharacter(localPlayer))

    while v671.PacketLaggEn do
      v666.ExtendLineEvent:FireServer(string.rep(
        "Balls Balls Balls Balls Balls", v670.LagIntense * 2
      ))

      task.wait(v670.LagDelay / 10)
    end
  end,
})

v673.funline_section:AddSlider({
  Name = "Lag intensity",
  Min = 50,
  Max = 4000,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 10,
  Default = v670.LagIntense,
  Flag = "lagintense_slider",
  Callback = function(value60) v670.LagIntense = value60 end,
})

v673.funline_section:AddSlider({
  Name = "Lag delay",
  Min = 0,
  Max = 5,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 0.1,
  Default = v670.LagDelay,
  Flag = "lagintense_slider",
  Callback = function(value61) v670.LagDelay = value61 end,
})

v673.other_section = v668.FunTab:AddSection({ Name = "Other", Side = "Left" })

v673.other_section:AddButton({
  Name = "Kill all gucci",
  Callback = function()
    local v798 = f93(true)
    local list12 = {}
    local character49 = getCharacter(localPlayer)
    local v799 = character49 and getHumanoidRootPart(character49)
    local v800 = character49 and getHumanoid(character49)
    local cframe10 = v799 and v799.CFrame

    for _, v801 in pairs(v798) do
      if v801.Name == "CreatureBlobman" or v801.Name:match("Tractor") then
        list12[#list12 + 1] = v801
      end
    end

    for _, v802 in pairs(list12) do
      for i109 = 1, 2 do
        local vehicleSeat2 = v802:FindFirstChild("VehicleSeat")

        if vehicleSeat2 and not vehicleSeat2.Occupant then
          vehicleSeat2:Sit(v800)
          task.wait(0.2)
          v800.Sit = false
          task.wait(0.1)
        end
      end
    end

    task.wait(0.1)

    v799.CFrame = cframe10
    v799.Velocity = v670.VectorZero
  end,
})

v674.thirdp_toggle = v673.other_section:AddToggle({
  Name = "Enable third person",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "thirdperson_toggle",
  Callback = function(value62)
    v671.ThirdPersonEn = value62
    f118()
  end,
})

v673.other_section:AddToggle({
  Name = "Enable shift lock",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "sl_toggle",
  Callback = function(value63)
    v671.ShiftLockEn = value63
    localPlayer.DevEnableMouseLock = v671.ShiftLockEn
  end,
})

v673.other_section:AddToggle({
  Name = "Enable inventory",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "inv_toggle",
  Callback = function(value64)
    v671.InventoryEn = value64
    v663.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, v671.InventoryEn)
  end,
})

v673.other_section:AddToggle({
  Name = "Hand Mode",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "handmode_toggle",
  Callback = function(value65) v671.HandModeEn = value65 end,
})

v673.other_section:AddToggle({
  Name = "Lag all food",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "lagallfood_toggle",
  Callback = function(value66)
    v671.LagAllFood = value66

    for _, v803 in pairs(v663.Players:GetPlayers()) do
      for _, value67 in ipairs(workspace:FindFirstChild(v803.Name
        .. "SpawnedInToys"):GetChildren()) do
        if v671.LagAllFood and (value67.Name:match("Food") or value67.Name:match("Cup")) then
          local character50 = getCharacter(localPlayer)
          local waitForChild3 = value67:WaitForChild("HoldPart", 3)

          local waitForChild4 = waitForChild3
          waitForChild4 = waitForChild3 and waitForChild3:WaitForChild("RigidConstraint", 3)

          local waitForChild5 = waitForChild3
            and waitForChild3:WaitForChild("HoldItemRemoteFunction", 3)

          local waitForChild6 = waitForChild3
            and waitForChild3:WaitForChild("DropItemRemoteFunction", 3)

          if waitForChild3 and waitForChild5 and waitForChild6 and character50 then
            while waitForChild4.Attachment1 == nil
              or waitForChild4.Attachment1 ~= nil
                and waitForChild4.Attachment1.Parent.Parent.Name ~= localPlayer.Name do
              task.spawn(function() waitForChild5:InvokeServer(value67, character50) end)
              task.wait()
            end

            task.wait(0.01)

            for i110 = 1, 2 do
              task.spawn(function()
                pcall(function()
                  waitForChild6:InvokeServer(value67, v670.VectorZero, v670.VectorZero)
                end)
              end)
            end

            value67.Name = "Lagged" .. value67.Name
          end
        end
      end
    end
  end,
})

v673.other_section:AddToggle({
  Name = "Remove all invisibilities",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "rmallinvis_toggle",
  Callback = function(value68)
    v671.RemoveAllInvisEn = value68

    while v671.RemoveAllInvisEn do
      for _, v804 in pairs(v663.Players:GetPlayers()) do
        local instance24 = v804
        instance24 = v804 and getCharacter(v804)

        local humanoidRootPart19 = instance24
          and instance24:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart19 and humanoidRootPart19.Massless then
          humanoidRootPart19.Massless = false
        end

        task.wait()
      end

      task.wait()
    end
  end,
})

v673.tractor_section = v668.FunTab:AddSection({ Name = "Tractor", Side = "Left" })

v672.tractorjump = v673.tractor_section:AddBind({
  Name = "Tractor Jump",
  Default = "",
  Hold = false,
  Flag = "tractorjump_bind",
  Callback = function()
    local seatPart3 = getHumanoid(getCharacter(localPlayer)).SeatPart

    if seatPart3 then
      local parent7 = seatPart3.Parent

      if parent7.Name == "TractorGreen" or parent7.Name == "TractorRed"
        or parent7.Name == "TractorOrange" then
        getHumanoid(getCharacter(localPlayer)).JumpPower = 0
        task.wait(0.05)
        makeLinearVelocity(parent7.Main, "TractorJump", Vector3.new(0, 50, 0), 0.1)
        task.wait(0.1)
        getHumanoid(getCharacter(localPlayer)).JumpPower = 0
        task.wait()
      end
    end
  end,
})

v673.tractor_section:AddToggle({
  Name = "Killer tractor",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "killertractor_toggle",
  Callback = function(value69)
    v671.TractorKillerEn = value69

    while v671.TractorKillerEn do
      local character51 = getCharacter(localPlayer)
      local v805 = character51 and getHumanoidRootPart(character51)
      local v806 = character51 and getHumanoid(character51)
      local seatPart4 = v806 and v806.SeatPart

      if v805 and seatPart4 and seatPart4.Parent:FindFirstChild("MotorArea") then
        for _, v807 in pairs(v663.Players:GetPlayers()) do
          local character52 = getCharacter(v807)

          local v808 = character52
          v808 = character52 and getHumanoidRootPart(character52)

          local v809 = character52
          v809 = character52 and getHumanoid(character52)

          if v807 ~= localPlayer and v808 and v805
            and getMagnitude(seatPart4.Parent.MotorArea, v808) <= 5 then
            f100(v808, v808.CFrame)
            task.wait()
            v809.Health = 0
            task.wait()
            f100(v808, v808.CFrame)
            task.wait()
            v666.DestroyLineEvent:FireServer(v808)
          end
        end
      end

      task.wait(0.01)
    end
  end,
})

v673.tractor_section:AddToggle({
  Name = "Moto tractor",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "mototractor_toggle",
  Callback = function(value70)
    v671.MotoTractorEn = value70

    while v671.MotoTractorEn do
      local seatPart5 = getHumanoid(getCharacter(localPlayer)).SeatPart

      if seatPart5 then
        seatPart5 = seatPart5.Parent
      end

      if seatPart5 and seatPart5:FindFirstChild("MotorArea") then
        seatPart5.Axel1.HingeConstraint.MotorMaxAcceleration = 50000
        seatPart5.Axel2.HingeConstraint.MotorMaxAcceleration = 50000

        seatPart5:GetChildren()[24].CustomPhysicalProperties = PhysicalProperties.new(
          100, 1, 1, 2, 1
        )

        seatPart5:GetChildren()[22].CustomPhysicalProperties = PhysicalProperties.new(
          100, 1, 1, 2, 1
        )

        seatPart5:GetChildren()[54].CustomPhysicalProperties = PhysicalProperties.new(
          30, 1, 1, 2, 1
        )
      end

      task.wait(0.5)
    end
  end,
})

v673.localcharacter_section = v668.FunTab:AddSection({ Name = "Me", Side = "Left" })

v673.localcharacter_section:AddToggle({
  Name = "Basketball silent aim",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "basketball_toggle",
  Callback = function(value71) v671.BasketballSilentAimEn = value71 end,
})

v673.localcharacter_section:AddToggle({
  Name = "Coconuts",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "coconuts_toggle",
  Callback = function(value72)
    v671.CoconutsEn = value72
    local list13 = {}

    local v810 = {
      [1] = CFrame.new(-0.45, 0.25, -0.7),
      [2] = CFrame.new(0.45, 0.25, -0.7),
      [3] = CFrame.new(-0.45, -1, 0.7),
      [4] = CFrame.new(0.45, -1, 0.7),
    }

    while v671.CoconutsEn do
      char = getCharacter(localPlayer)
      hrp = char and getHumanoidRootPart(char)

      for _, v811 in pairs(v667.MyToys:GetChildren()) do
        if v811.Name == "FoodCoconut" then
          list13[#list13 + 1] = v811
        end
      end

      if #list13 ~= 4 and hrp then
        f96("FoodCoconut", hrp.CFrame * CFrame.new(-5, 0, 10), Vector3.new(0, 0, 0))
      end

      for i111 = 1, #list13 do
        local instance25 = list13[i111]
        local waitForChild7 = instance25 and instance25:WaitForChild("SoundPart", 2)
        local waitForChild8 = instance25 and instance25:WaitForChild("HoldPart", 2)

        local waitForChild9 = waitForChild8
          and waitForChild8:WaitForChild("RigidConstraint", 2)

        local partOwner4 = waitForChild7 and waitForChild7:FindFirstChild("PartOwner")

        if hrp and instance25 and waitForChild7 and waitForChild8 and waitForChild9 then
          if partOwner4 and partOwner4.Value == localPlayer.Name then
            waitForChild7.CFrame = hrp.CFrame * v810[i111] * CFrame.new(hrp.Velocity / 100)
            waitForChild7.Velocity = Vector3.new(0, 0, 0)
          end

          if not partOwner4 or partOwner4 and partOwner4.Value ~= localPlayer.Name then
            f100(waitForChild7, waitForChild7.CFrame)
          end

          if waitForChild9.Attachment1 then
            f105(instance25)
          end

          for _, v812 in pairs(instance25:GetChildren()) do
            if v812:IsA("BasePart") and (v812.CanCollide or v812.CanQuery) then
              v812.CanCollide = false
              v812.CanQuery = false
            elseif v812:IsA("BasePart") and v812.Transparency ~= 1 then
              v812.Transparency = 0.7
            end
          end
        end
      end

      list13 = {}
      task.wait(0.001)
    end
  end,
})

v673.clear_section = v668.FunTab:AddSection({ Name = "Clear Map", Side = "Right" })

v673.clear_section:AddButton({
  Name = "Clear Map (toys)",
  Callback = function()
    local list14 = {}
    local v813 = f93(false)
    local character53 = getCharacter(localPlayer)
    local v814 = 0
    local v815 = tick()

    if not character53 then
      return
    end

    if v813 == {} then
      return
    end

    local cframe11 = getHumanoidRootPart(character53).CFrame
    local cframe12 = v667.Cam.CFrame
    local fallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight
    v667.PlayerScripts.StickyPartsTouchDetection.Disabled = true

    local cameraPartM1KP = workspace:FindFirstChild("CameraPartM1KP")
      or Instance.new("Part", workspace)

    cameraPartM1KP.CFrame = CFrame.new(3, 763, -156)
    cameraPartM1KP.Anchored = true
    cameraPartM1KP.Transparency = 1
    cameraPartM1KP.Name = "CameraPartM1KP"

    v667.Cam.CameraSubject = workspace:FindFirstChild("CameraPartM1KP")
    localPlayer.CameraMaxZoomDistance = 0.5

    v667.Cam.CFrame = CFrame.new(
      0.12457823, 566.528442, -260.027649, -0.999988794, 0.00433969125, -0.00192745135, 0,
      0.405909836, 0.91391319, 0.00474847201, 0.913902938, -0.405905247
    )

    v678.clear_connection = v663.RunS.RenderStepped:Connect(function()
      for _, v816 in pairs(character53:GetChildren()) do
        if v816:IsA("Part") and v816.CanCollide then
          v816.CanCollide = false
        end
      end
    end)

    for _, v817 in pairs(v813) do
      if v817.Name ~= "AntiKickShuriken" and v817.Name ~= "RagdollPallet"
        and v817.Name ~= "NinjaShuriken" and v817.Name ~= "NinjaKunai" then
        local humanoidRootPart20 = getHumanoidRootPart((getCharacter(localPlayer)))

        for _, v818 in pairs(v817:GetDescendants()) do
          if v818.Name == "TouchInterest" then
            v818:Destroy()
          end
        end

        task.wait(0.001)
        local head4

        for _, v819 in pairs(v817:GetChildren()) do
          if v819:IsA("BasePart") and v819.CanQuery and v819.Position.Y < 1000
            and v819.Position.Y > -500 then
            if v819.Parent:FindFirstChild("VehicleSeat") ~= nil
              and v819.Parent:FindFirstChild("VehicleSeat").Occupant == nil then
              head4 = v819
              break
            end

            if v819.Parent:FindFirstChild("VehicleSeat") ~= nil
              and v819.Parent:FindFirstChild("VehicleSeat").Occupant ~= nil then
              makeSound("96867813755421")
              f92("Clear Map", "Toy skip (someone seated " .. v817.Name .. ")", 2)
              break
            end

            head4 = v819
            break
          end
        end

        local v820

        if head4 and humanoidRootPart20 then
          if head4.Parent:FindFirstChild("Head") then
            v820 = true
            head4 = head4.Parent.Head
          end

          while v814 < 100
            and head4 ~= nil
            and head4.Parent ~= nil
            and (head4:FindFirstChild("PartOwner") == nil
              or head4:FindFirstChild("PartOwner")
                and head4:FindFirstChild("PartOwner").Value ~= localPlayer.Name) do
            humanoidRootPart20.CFrame = head4.CFrame * CFrame.new(0, -15, 0)
            humanoidRootPart20.Velocity = v670.VectorZero

            if v820 then
              local humanoidRootPart21 = head4.Parent.HumanoidRootPart

              if humanoidRootPart21.CanQuery then
                f100(humanoidRootPart21, humanoidRootPart21.CFrame)
              else
                f100(head4.Parent.SoundPart, head4.Parent.SoundPart.CFrame)
              end
            else
              f100(head4, head4.CFrame)
            end

            v814 = v814 + 1
            task.wait()
          end

          local v821 = head4 ~= nil
          local partOwner5 = v821
          v814 = 0

          if v821 then
            partOwner5 = head4.Parent ~= nil and head4:FindFirstChild("PartOwner")
              and head4:FindFirstChild("PartOwner").Value == localPlayer.Name
          end

          if partOwner5 then
            v814 = 0

            if v671.InstaDeleteToysEn then
              list14[#list14 + 1] = v817
              workspace.FallenPartsDestroyHeight = -1500

              for _, v822 in pairs(v817:GetChildren()) do
                if v822:IsA("BasePart") then
                  v822.CFrame = CFrame.new(0, -1000, 0)
                  v666.DestroyLineEvent:FireServer(v822)
                end
              end
            end
          end
        end
      end
    end

    v667.Cam.CameraSubject = getHumanoid(getCharacter(localPlayer))
    v667.Cam.CFrame = cframe12

    localPlayer.CameraMaxZoomDistance = 10000
    getHumanoidRootPart(character53).CFrame = cframe11
    workspace.FallenPartsDestroyHeight = -1500

    if not v671.InstaDeleteToysEn then
      for _, v823 in pairs(list14) do
        list14[#list14 + 1] = v823

        for _, v824 in pairs(v823:GetChildren()) do
          if v824:IsA("BasePart") then
            v824.CFrame = CFrame.new(0, -1000, 0)
            v666.DestroyLineEvent:FireServer(v824)
          end
        end

        if not v671.MaxSpeedClearToysEn then
          v663.RunS.RenderStepped:Wait()
        end
      end
    end

    v678.clear_connection:Disconnect()
    v678.clear_connection = nil

    v667.PlayerScripts.StickyPartsTouchDetection.Disabled = false
    task.wait(2)
    workspace.FallenPartsDestroyHeight = -100
    task.wait(1.5)
    workspace.FallenPartsDestroyHeight = fallenPartsDestroyHeight
    makeSound("96867813755421")

    f92("Clear Map: " .. f109(tick() - v815) .. "s", "Found " .. #v813 .. [[
 toys
Deleted ]] .. #list14 .. " toys", 5)
  end,
})

v673.clear_section:AddToggle({
  Name = "Max speed delete toys (low fps)",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "maxspeed_toggle",
  Callback = function(value73) v671.MaxSpeedClearToysEn = value73 end,
})

v673.clear_section:AddToggle({
  Name = "Instant delete",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "instadelete_toggle",
  Callback = function(value74) v671.InstaDeleteToysEn = value74 end,
})

v673.raid_houses_section = v668.FunTab:AddSection({ Name = "Raid houses", Side = "Right" })

v677.houses_label = v673.raid_houses_section:AddLabel("Target house: " .. v670.SelectedHouse)

v673.raid_houses_section:AddDropdown({
  Name = "Select house",
  Default = "",
  Options = {
    "Plot1 (Green)", "Plot2 (Pink)", "Plot3 (Purple)", "Plot4 (Blue)", "Plot5 (China)",
  },
  Callback = function(value75)
    local selectedHouse = value75:split(" ")[1]
    v670.SelectedHouse = selectedHouse
    v677.houses_label:Set("Target house: " .. selectedHouse)
  end,
})

v673.raid_houses_section:AddToggle({
  Name = "Raid house",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "raidhouse_toggle",
  Callback = function(value76)
    v671.HouseRaidEn = value76

    if v667.MyToys:FindFirstChild("RaidDecoy") then
      f105("RaidDecoy")
    end

    while v671.HouseRaidEn do
      local character54 = getCharacter(localPlayer)
      local v825 = character54 and getHumanoidRootPart(character54)

      if localPlayer.CanSpawnToy and v825 and not localPlayer.InPlot.Value then
        local raidDecoy2 = v667.MyToys:FindFirstChild("RaidDecoy")
          or f96("YouDecoy", v825.CFrame * CFrame.new(0, -10, 5))
      end

      task.wait(0.3)
    end
  end,
})

task.wait()

v668.HumTab = theWorstWindow:MakeTab({
  Name = "Humanoid",
  Icon = "user-cog",
  PremiumOnly = false,
})

v673.speed_section = v668.HumTab:AddSection({ Name = "WalkSpeed", Side = "Left" })

v676.speed_slider = v673.speed_section:AddSlider({
  Name = "Speed",
  Min = 1,
  Max = 150,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 1,
  Default = v670.PlayerSpeed,
  Flag = "localspeed_slider",
  Callback = function(value77) v670.PlayerSpeed = value77 end,
})

v673.speed_section:AddToggle({
  Name = "Crouch speed",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "plrspeed_toggle",
  Callback = function(value78)
    v671.WalkspeedEn = value78

    if v671.WalkspeedEn then
      local character55 = getCharacter(localPlayer)

      while v671.WalkspeedEn do
        if getCharacter(localPlayer) then
          character55.Humanoid.WalkSpeed = v670.PlayerSpeed
        end

        task.wait()
      end
    else
      getCharacter(localPlayer).Humanoid.WalkSpeed = 16
    end
  end,
})

v673.speed_section:AddButton({
  Name = "Set default speed",
  Callback = function()
    v676.speed_slider:Set(16)
    getCharacter(localPlayer).Humanoid.WalkSpeed = 16
  end,
})

v673.jump_section = v668.HumTab:AddSection({ Name = "JumpPower", Side = "Left" })

v676.jump_slider = v673.jump_section:AddSlider({
  Name = "Power",
  Min = 1,
  Max = 150,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 1,
  Default = v670.PlayerJumpPower,
  Flag = "localjp_slider",
  Callback = function(value79) v670.PlayerJumpPower = value79 end,
})

v673.jump_section:AddToggle({
  Name = "Crouch Jump power",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "plrjp_toggle",
  Callback = function(value80)
    v671.JumppowerEn = value80

    if v671.JumppowerEn then
      local character56 = getCharacter(localPlayer)

      while v671.JumppowerEn do
        if getCharacter(localPlayer) then
          character56.Humanoid.JumpPower = v670.PlayerJumpPower
        end

        task.wait()
      end
    else
      getCharacter(localPlayer).Humanoid.JumpPower = 24
    end
  end,
})

v673.jump_section:AddButton({
  Name = "Set default power",
  Callback = function()
    v676.jump_slider:Set(24)
    getCharacter(localPlayer).Humanoid.JumpPower = 24
  end,
})

v673.modify_section = v668.HumTab:AddSection({ Name = "Walk & Jump modifiers", Side = "Right" })

v673.modify_section:AddToggle({
  Name = "Infinite Jump",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "plrinfjump_toggle",
  Callback = function(value81)
    pcall(function() v678.InfjumpConn:Disconnect() end)
    v671.InfjumpEn = value81

    if v671.InfjumpEn then
      v678.InfjumpConn = v663.UIS.JumpRequest:Connect(f110)
    end
  end,
})

v673.modify_section:AddToggle({
  Name = "Auto wall-climb",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "plrwallclimb_toggle",
  Callback = function(value82)
    v671.WallClimbEn = value82

    while v671.WallClimbEn do
      if v663.UIS:IsKeyDown(v669.w) and f107() then
        f110()
      end

      task.wait()
    end
  end,
})

v673.modify_section:AddToggle({
  Name = "Magnit pallet",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "palletmagnet_toggle",
  Callback = function(value83)
    v671.MagnitPalletEn = value83
    local character57 = getCharacter(localPlayer)
    local instance26 = character57 and getHumanoidRootPart(character57)
    local v826 = character57 and getHumanoid(character57)

    local alignPositionM1kp2 = instance26:FindFirstChild("AlignPosition_m1kp")
      or makeAlignPosition(instance26)

    local alignOrientationM1kp2 = instance26:FindFirstChild("AlignOrientation_m1kp")
      or makeAlignOrientation(instance26)

    alignPositionM1kp2.Enabled = false
    alignOrientationM1kp2.Enabled = false
    local instance27

    if v671.MagnitPalletEn then
      v678.PalletMagnetConn = v663.RunS.Heartbeat:Connect(function()
        local hitPart2, hitPosition2 = workspace:FindPartOnRay(Ray.new(
          instance26.Position, Vector3.new(0, -6, 0)
        ), character57)

        local alignPositionM1kp3 = instance26:FindFirstChild("AlignPosition_m1kp")
        local instance28 = instance26
        local v827 = not alignPositionM1kp3
        alignOrientationM1kp2 = instance28:FindFirstChild("AlignOrientation_m1kp")

        if v827 or not alignOrientationM1kp2 then
          return
        end

        if hitPart2 and hitPart2.Parent and hitPart2.Parent.Name == "PalletLightBrown"
          and v826.FloorMaterial ~= Enum.Material.Air then
          if not instance27 then
            local primaryPart = hitPart2.Parent:FindFirstChild("PrimaryPart") or hitPart2
            instance27 = Instance.new("Attachment", primaryPart)

            if alignPositionM1kp3 then
              alignPositionM1kp3.Attachment1 = instance27
              alignOrientationM1kp2.Attachment1 = instance27
              alignPositionM1kp3.Enabled = true
              alignOrientationM1kp2.Enabled = true
            end
          end

          instance26.AssemblyLinearVelocity = ((hitPart2 and hitPart2.Parent):FindFirstChild("PrimaryPart")
              or hitPart2).AssemblyLinearVelocity
            + Vector3.new(0, 0, 0)
        elseif instance27 ~= nil and alignPositionM1kp3 ~= nil
          and alignOrientationM1kp2 ~= nil then
          alignPositionM1kp3.Enabled = false
          alignOrientationM1kp2.Enabled = false

          instance27:Destroy()
          instance27 = nil
        end
      end)

      v678.PalletMagnetAfterResetConn = localPlayer.CharacterAdded:Connect(function()
        character57 = getCharacter(localPlayer)
        instance26 = getHumanoidRootPart(character57)
        v826 = getHumanoid(character57)

        alignPositionM1kp2 = instance26:FindFirstChild("AlignPosition_m1kp")
          or makeAlignPosition(instance26)

        alignOrientationM1kp2 = instance26:FindFirstChild("AlignOrientation_m1kp")
          or makeAlignOrientation(instance26)

        instance27 = nil
      end)
    else
      if instance27 then
        alignPositionM1kp2.Enabled = false
        alignOrientationM1kp2.Enabled = false

        instance27:Destroy()
        instance27 = nil
      end

      if v678.PalletMagnetConn then
        v678.PalletMagnetConn:Disconnect()
        v678.PalletMagnetConn = nil
      end

      if v678.PalletMagnetAfterResetConn then
        v678.PalletMagnetAfterResetConn:Disconnect()
        v678.PalletMagnetAfterResetConn = nil
      end
    end
  end,
})

v672.palletmagnet = v673.modify_section:AddBind({
  Name = "Toggle magnet",
  Default = "",
  Hold = false,
  Flag = "palletmagnet_bind",
  Callback = function()
    v664.Flags.palletmagnet_toggle:Set(not v664.Flags.palletmagnet_toggle.Value)
    makeSound("96867813755421")

    f92(
      "Pallet magnet " .. (v671.MagnitPalletEn and "enabled" or "disabled"), "PalletMagnet", 5
    )
  end,
})

v673.grav_section = v668.HumTab:AddSection({ Name = "Gravity", Side = "Right" })

v676.grav_slider = v673.grav_section:AddSlider({
  Name = "Gravity",
  Min = 1,
  Max = 150,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 1,
  Default = v670.Gravity,
  Flag = "localgravity_slider",
  Callback = function(value84) v670.Gravity = value84 end,
})

v673.grav_section:AddToggle({
  Name = "Change gravity",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "plrgravity_toggle",
  Callback = function(value85)
    v671.GravityEn = value85

    if v671.GravityEn then
      while v671.GravityEn do
        workspace.Gravity = v670.Gravity
        task.wait()
      end
    else
      workspace.Gravity = 100
    end
  end,
})

v673.grav_section:AddButton({
  Name = "Set default gravity",
  Callback = function()
    v676.grav_slider:Set(100)
    workspace.Gravity = 100
  end,
})

v668.BlobmanTab = theWorstWindow:MakeTab({
  Name = "Blobman",
  Icon = "skull",
  PremiumOnly = false,
})

v673.controls_blob_section = v668.BlobmanTab:AddSection({ Name = "Controls", Side = "Left" })

v673.controls_blob_section:AddToggle({
  Name = "Full control blobman",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "jumpingblob_toggle",
  Callback = function(value86)
    v671.FullControlBlobmanEn = value86

    while v671.FullControlBlobmanEn do
      local parent8 = getParent()

      if parent8 then
        pcall(function()
          getHumanoid(getCharacter(localPlayer)).JumpPower = 0
          parent8.Weight.CustomPhysicalProperties = PhysicalProperties.new(100, 1, 1, 2, 1)
        end)
      end

      task.wait(0.2)
    end
  end,
})

v673.controls_blob_section:AddToggle({
  Name = "Speed blobman",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "speedblob_toggle",
  Callback = function(value87)
    v671.SpeedBlobmanEn = value87

    if localPlayer.Character:FindFirstChild("Humanoid") then
      while v671.SpeedBlobmanEn do
        pcall(function()
          local parent9 = getParent()

          if parent9 then
            parent9.HumanoidCreature.WalkSpeed = v670.BlobmanSpeed
            task.wait()
          else
            parent9.HumanoidCreature.WalkSpeed = 25
            task.wait()
          end
        end)

        task.wait(0.2)
      end
    end
  end,
})

v673.controls_blob_section:AddToggle({
  Name = "Blobman infinite Jump",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "infjump_blob",
  Callback = function(value88)
    v671.InfJumpBlobmanEn = value88
    pcall(function() v671.inf_jump_conn:Disconnect() end)

    v671.inf_jump_conn = v663.UIS.JumpRequest:Connect(function()
      if v671.InfJumpBlobmanEn and getParent() then
        getParent().HumanoidCreature:ChangeState("Jumping")
      end
    end)
  end,
})

v672.blobmanjump = v673.controls_blob_section:AddBind({
  Name = "Blobman Jump bind",
  Default = "",
  Hold = false,
  Flag = "blobmanjump_bind",
  Callback = function()
    if getParent() and v671.FullControlBlobmanEn then
      getParent().HumanoidCreature.Jump = true
    end
  end,
})

v672.standblob = v673.controls_blob_section:AddBind({
  Name = "Stand bind",
  Default = "",
  Hold = false,
  Flag = "stand_bind",
  Callback = function()
    task.wait(0.05)
    local humanoid6 = getHumanoid(getCharacter(localPlayer))

    if humanoid6.SeatPart then
      humanoid6.Sit = false
    end

    humanoid6.JumpPower = 25
  end,
})

v672.anchorblob = v673.controls_blob_section:AddBind({
  Name = "Anchor blobman bind toggle",
  Default = "",
  Hold = false,
  Flag = "anchorblobman_bind",
  Callback = function()
    pcall(function()
      v671.anchor_blob_en = not v671.anchor_blob_en

      if getParent() and v671.anchor_blob_en then
        getParent().VehicleSeat.Anchored = true
      else
        getParent().VehicleSeat.Anchored = false
      end
    end)
  end,
})

v673.controls_blob_section:AddSlider({
  Name = "Blobman speed",
  Min = 1,
  Max = 150,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 10,
  Default = v670.BlobmanSpeed,
  Flag = "blobmanspeed_slider",
  Callback = function(value89) v670.BlobmanSpeed = value89 end,
})

v673.def_blob_section = v668.BlobmanTab:AddSection({ Name = "Defense", Side = "Left" })

v673.def_blob_section:AddToggle({
  Name = "Auto sit blobman",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "autositblob_toggle",
  Callback = function(value90) v671.AutoSitEn = value90 end,
})

v673.def_blob_section:AddToggle({
  Name = "TP Astral",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "tpastral_toggle",
  Callback = function(value91)
    v671.TPAstral = value91

    while v671.TPAstral do
      local humanoidRootPart22 = getHumanoidRootPart((getCharacter(localPlayer)))

      if humanoidRootPart22 then
        humanoidRootPart22.CFrame = CFrame.new(-2343243, -888838, -3233)
        humanoidRootPart22.Velocity = v670.VectorZero

        task.wait(0.1)

        humanoidRootPart22.CFrame = CFrame.new(-2342, -888838, -3233)
        humanoidRootPart22.Velocity = v670.VectorZero

        task.wait(0.1)

        humanoidRootPart22.CFrame = CFrame.new(-2342123, -888838, -323381)
        humanoidRootPart22.Velocity = v670.VectorZero

        task.wait(0.1)

        humanoidRootPart22.CFrame = CFrame.new(-2342, -888838, -88838)
        humanoidRootPart22.Velocity = v670.VectorZero
      end

      task.wait(0.5)
    end
  end,
})

v673.settings_blob_section = v668.BlobmanTab:AddSection({ Name = "Settings", Side = "Left" })

v673.settings_blob_section:AddToggle({
  Name = "Kick notify",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "kicknotify_toggle",
  Callback = function(value92) v671.KickNotifyEn = value92 end,
})

v676.blob_delay_slider = v673.settings_blob_section:AddSlider({
  Name = "Blobman bring delay (milliseconds)",
  Min = 0,
  Max = 1000,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 1,
  Default = v670.BlobmanDelay,
  Flag = "blobmandelay_slider",
  Callback = function(value93) v670.BlobmanDelay = value93 end,
})

v673.server_blob_section = v668.BlobmanTab:AddSection({ Name = "Server", Side = "Right" })

v677.BlobbedLabel = v673.server_blob_section:AddLabel("Blobbed people: 0")
v677.BlobbedNameLabel = v673.server_blob_section:AddLabel("Blobbed now: nil")
v677.BlobmanKicksLabel = v673.server_blob_section:AddLabel("Kicked people: 0")

v673.server_blob_section:AddToggle({
  Name = "Blob destroy server",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "flyall_toggle",
  Callback = function(value94)
    v671.DestroyServerEn = value94
    task.spawn(f127)
  end,
})

v673.server_blob_section:AddToggle({
  Name = "Blob loop bring server",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "bloball_toggle",
  Callback = function(value95)
    v671.BringServerEn = value95
    task.spawn(f132)
  end,
})

v673.server_blob_section:AddToggle({
  Name = "Kick server",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "blobkickall_toggle",
  Callback = function(value96)
    v671.KickServerEn = value96
    task.spawn(f133)
  end,
})

v673.server_blob_section:AddToggle({
  Name = "Lag server",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "bloblagall_toggle",
  Callback = function(value97)
    v671.LagServerEn = value97
    task.spawn(f131)
  end,
})

v673.server_blob_section:AddToggle({
  Name = "Kill server",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "blobkillall_toggle",
  Callback = function(value98)
    v671.KillServerEn = value98
    task.spawn(f130)
  end,
})

v673.server_blob_section:AddToggle({
  Name = "Whitelist friends",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "whitelistblob_toggle",
  Callback = function(value99) v671.WhitelistBlobmanEn = value99 end,
})

v673.list_blob_section = v668.BlobmanTab:AddSection({ Name = "List", Side = "Left" })

v677.BlobmanTargetLabel = v673.list_blob_section:AddLabel("Selected player: nil")

v675.blob_list_dropdown = v673.list_blob_section:AddDropdown({
  Name = "Player list",
  Default = "",
  Options = getPlayersList(),
  Callback = function(value100)
    v670.SelectedPlayer = value100
    v677.BlobmanTargetLabel:Set("Selected player: " .. v670.SelectedPlayer)
  end,
})

v675.BlobbedDropdown = v673.list_blob_section:AddDropdown({
  Name = "Targets list",
  Default = "",
  Options = v670.BlobmanPlayers,
  Callback = function(value101)
    v670.SelectedPlayer = value101
    v677.BlobmanTargetLabel:Set("Selected target: " .. v670.SelectedPlayer)
  end,
})

v672.selecttarget1 = v673.list_blob_section:AddBind({
  Name = "Add target",
  Default = "",
  Hold = false,
  Flag = "stblobtarget_bind",
  Callback = function()
    pcall(function()
      local name8 = v663.Players:GetPlayerFromCharacter(v667.Mouse.target.Parent).Name
      local displayName4 = v663.Players:GetPlayerFromCharacter(v667.Mouse.target.Parent).DisplayName

      if not f122(v663.Players:FindFirstChild(name8)) then
        v670.SelectedPlayer = name8 .. " (" .. displayName4 .. ")"
      else
        v670.SelectedPlayer = name8 .. " (" .. displayName4 .. ") [[FRIEND]]"
      end

      if not table.find(v670.BlobmanPlayers, v670.SelectedPlayer) then
        table.insert(v670.BlobmanPlayers, v670.SelectedPlayer)
        v675.BlobbedDropdown:Refresh(f98(v670.BlobmanPlayers), true)

        if not table.find(v670.BlobmanPlayers, v670.SelectedPlayer) then
          table.insert(v670.BlobmanPlayers, v670.SelectedPlayer)
        end
      end

      v677.BlobmanTargetLabel:Set("Selected player: " .. v670.SelectedPlayer)
    end)
  end,
})

v673.list_blob_section:AddButton({
  Name = "Add player to the loop",
  Callback = function()
    if table.find(v670.BlobmanPlayers, v670.SelectedPlayer) == nil then
      table.insert(v670.BlobmanPlayers, v670.SelectedPlayer)
      v675.BlobbedDropdown:Refresh(f98(v670.BlobmanPlayers), true)

      if not table.find(v670.BlobmanPlayers, v670.SelectedPlayer) then
        table.insert(v670.BlobmanPlayers, v670.SelectedPlayer)
      end
    end
  end,
})

v673.list_blob_section:AddButton({
  Name = "Remove player from loop",
  Callback = function()
    for v828, v829 in pairs(v670.BlobmanPlayers) do
      if v829 == v670.SelectedPlayer then
        table.remove(v670.BlobmanPlayers, v828)
        break
      end
    end

    v675.BlobbedDropdown:Refresh(v670.BlobmanPlayers, true)
  end,
})

v673.list_blob_section:AddButton({
  Name = "Remove all players from loop",
  Callback = function()
    v670.BlobmanPlayers = {}
    v675.BlobbedDropdown:Refresh(v670.BlobmanPlayers, true)
  end,
})

v673.players_blob_section = v668.BlobmanTab:AddSection({ Name = "Players", Side = "Right" })

v673.players_blob_section:AddToggle({
  Name = "Left bring player(s)",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "bringl_toggle",
  Callback = function(value102)
    v671.LeftBringEn = value102

    while v671.LeftBringEn do
      for _, v830 in pairs(v670.BlobmanPlayers) do
        to_blob = v830:split(" ")
        f120(to_blob[1], "Left")
        task.wait(v670.BlobmanDelay / 1000)
      end

      task.wait()
    end
  end,
})

v673.players_blob_section:AddToggle({
  Name = "Right bring player(s)",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "bringr_toggle",
  Callback = function(value103)
    v671.RightBringEn = value103

    while v671.RightBringEn do
      for _, v831 in pairs(v670.BlobmanPlayers) do
        to_blob = v831:split(" ")
        f120(to_blob[1], "Right")
        task.wait(v670.BlobmanDelay / 1000)
      end

      task.wait()
    end
  end,
})

v673.players_blob_section:AddToggle({
  Name = "Dual bring player(s)",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "bringd_toggle",
  Callback = function(value104)
    v671.DualBringEn = value104

    while v671.DualBringEn do
      for _, v832 in pairs(v670.BlobmanPlayers) do
        to_blob = v832:split(" ")
        f123(to_blob[1])
        task.wait(v670.BlobmanDelay / 1000)
      end

      task.wait()
    end
  end,
})

v673.players_blob_section:AddToggle({
  Name = "Destroy player not kick",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "destroyplr_toggle",
  Callback = function(value105)
    v671.DestroyPlayerEn = value105

    while v671.DestroyPlayerEn do
      for _, v833 in pairs(v670.BlobmanPlayers) do
        to_blob = v833:split(" ")
      end

      task.wait(0.01)
    end
  end,
})

v673.players_blob_section:AddToggle({
  Name = "Kick player(s) [Fast bring]",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "kickbring_toggle",
  Callback = function(value106)
    v671.KickPlayerEn = value106

    while v671.KickPlayerEn do
      for _, v834 in pairs(v670.BlobmanPlayers) do
        to_blob = v834:split(" ")

        if v663.Players:FindFirstChild(to_blob[1]) then
          local character58 = getCharacter(v663.Players:FindFirstChild(to_blob[1]))

          local humanoidRootPart23 = character58
          humanoidRootPart23 = character58 and character58:FindFirstChild("HumanoidRootPart")

          local humanoid7 = character58 and character58:FindFirstChild("Humanoid")
          local character59 = getCharacter(localPlayer)

          local v835 = character59
          v835 = character59 and getHumanoidRootPart(character59)

          local cframe13 = v835 and v835.CFrame
          local flag11 = false
          local count8 = 0
          local flag12 = true

          if not (humanoid7 and humanoid7.Health == 0) then
            if v835 and v671.KickPlayerEn and character59 and character58
              and humanoidRootPart23 and humanoid7 and humanoid7.Health >= 1 then
              while flag12 and v835 and v671.KickPlayerEn and character59 and character58
                and humanoidRootPart23 and humanoid7 and humanoid7.Health >= 1
                and count8 <= 20 do
                if not v835 then
                  return
                elseif humanoidRootPart23 then
                  if getMagnitude(v835, humanoidRootPart23) >= 30 and not flag11 then
                    v835.CFrame = humanoidRootPart23.CFrame * CFrame.new(0, 5, 5)
                    v835.Velocity = v670.VectorZero

                    task.wait(0.1)
                    count8 = count8 + 1

                    for i112 = 1, 10 do
                      f121(to_blob[1], "Left")

                      if isnetworkowner(humanoidRootPart23) then
                        humanoidRootPart23.CFrame = cframe13
                        humanoidRootPart23.Velocity = v670.VectorZero
                      end

                      task.wait()
                    end
                  else
                    if cframe13 ~= nil then
                      v835.CFrame = cframe13
                      v835.Velocity = v670.VectorZero
                      cframe13 = nil
                    end

                    while flag12 and v835 and v671.KickPlayerEn and character59
                      and character58 and humanoidRootPart23 and humanoid7
                      and humanoid7.Health >= 1 do
                      f120(to_blob[1], "Left")
                      task.wait()
                      f100(humanoidRootPart23, humanoidRootPart23.CFrame)
                      task.wait()

                      if isnetworkowner(humanoidRootPart23) then
                        humanoidRootPart23.CFrame = v835.CFrame * CFrame.new(0, 15, -5)
                        humanoidRootPart23.Velocity = v670.VectorZero
                      end

                      task.wait(0.02)
                      local v836 = v835
                      flag11 = true

                      if v835 then
                        v836 = humanoidRootPart23
                          and getMagnitude(v835, humanoidRootPart23) >= 30
                      end

                      if v836 then
                        flag12 = false
                        flag11 = false
                      end
                    end
                  end

                  task.wait()
                end
              end
            end
          end
        end
      end

      task.wait()
    end
  end,
})

v673.players_blob_section:AddToggle({
  Name = "Input lag",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "inputlag_toggle",
  Callback = function(value107)
    v671.InputLagEn = value107

    while v671.InputLagEn do
      for _, v837 in pairs(v670.BlobmanPlayers) do
        to_blob = v837:split(" ")

        if v663.Players:FindFirstChild(to_blob[1]) then
          local character60 = getCharacter(v663.Players:FindFirstChild(to_blob[1]))

          local humanoidRootPart24 = character60
            and character60:FindFirstChild("HumanoidRootPart")

          local humanoid8 = character60
          humanoid8 = character60 and character60:FindFirstChild("Humanoid")

          local character61 = getCharacter(localPlayer)

          local v838 = character61
          v838 = character61 and getHumanoidRootPart(character61)

          local cframe14 = v838 and v838.CFrame
          local flag13 = false
          local flag14 = true
          local count9 = 0

          if not (humanoid8 and humanoid8.Health == 0) then
            if v838 and v671.InputLagEn and character61 and character60 and humanoidRootPart24
              and humanoid8 and humanoid8.Health >= 1 then
              while flag14 and v838 and v671.InputLagEn and character61 and character60
                and humanoidRootPart24 and humanoid8 and humanoid8.Health >= 1
                and count9 <= 20 do
                if not v838 then
                  return
                elseif humanoidRootPart24 then
                  if getMagnitude(v838, humanoidRootPart24) >= 30 and not flag13 then
                    v838.CFrame = humanoidRootPart24.CFrame * CFrame.new(0, 5, 5)
                    v838.Velocity = v670.VectorZero

                    task.wait(0.1)
                    count9 = count9 + 1

                    for i113 = 1, 10 do
                      f121(to_blob[1], "Left", false)

                      if isnetworkowner(humanoidRootPart24) then
                        humanoidRootPart24.CFrame = cframe14
                        humanoidRootPart24.Velocity = v670.VectorZero
                      end

                      task.wait()
                    end
                  else
                    if cframe14 ~= nil then
                      v838.CFrame = cframe14
                      v838.Velocity = v670.VectorZero
                      cframe14 = nil
                    end

                    while flag14 and v838 and v671.InputLagEn and character61 and character60
                      and humanoidRootPart24 and humanoid8 and humanoid8.Health >= 1 do
                      f121(to_blob[1], "Left", false)

                      if isnetworkowner(humanoidRootPart24) then
                        humanoidRootPart24.CFrame = v838.CFrame * CFrame.new(0, -5, -5)
                        humanoidRootPart24.Velocity = v670.VectorZero

                        if humanoid8.Ragdolled.Value then
                          for i114 = 1, #limbs do
                            local v839 = character60[limbs[i114]]
                            v839.Velocity = v670.VectorZero
                            v839.RotVelocity = v670.VectorZero
                            v839.CFrame = humanoidRootPart24.CFrame
                          end
                        end
                      end

                      task.wait(0.02)
                      local v840 = v838
                      flag13 = true

                      if v838 then
                        v840 = humanoidRootPart24
                          and getMagnitude(v838, humanoidRootPart24) >= 30
                      end

                      if v840 then
                        flag14 = false
                        flag13 = false
                      end
                    end
                  end

                  task.wait()
                end
              end
            end
          end
        end
      end

      task.wait()
    end
  end,
})

v673.players_blob_section:AddToggle({
  Name = "Input lag lock",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "inputlock_toggle",
  Callback = function(value108)
    v671.InputLockEn = value108

    while v671.InputLockEn do
      for _, v841 in pairs(v670.BlobmanPlayers) do
        to_blob = v841:split(" ")

        if v663.Players:FindFirstChild(to_blob[1]) then
          local character62 = getCharacter(v663.Players:FindFirstChild(to_blob[1]))

          local humanoidRootPart25 = character62
            and character62:FindFirstChild("HumanoidRootPart")

          local humanoid9 = character62
          humanoid9 = character62 and character62:FindFirstChild("Humanoid")

          local character63 = getCharacter(localPlayer)

          local v842 = character63
          v842 = character63 and getHumanoidRootPart(character63)

          local cframe15 = v842 and v842.CFrame
          local v843 = { "Left Leg", "Right Leg", "Left Arm", "Right Arm", "Head" }
          local flag15 = false
          local count10 = 0
          local flag16 = true

          if not (humanoid9 and humanoid9.Health == 0) then
            if v842 and v671.InputLockEn and character63 and character62
              and humanoidRootPart25 and humanoid9 and humanoid9.Health >= 1 then
              while flag16 and v842 and v671.InputLockEn and character63 and character62
                and humanoidRootPart25 and humanoid9 and humanoid9.Health >= 1
                and count10 <= 20 do
                if not v842 then
                  return
                elseif humanoidRootPart25 then
                  if getMagnitude(v842, humanoidRootPart25) >= 30 and not flag15 then
                    v842.CFrame = humanoidRootPart25.CFrame * CFrame.new(0, 5, 5)
                    v842.Velocity = v670.VectorZero

                    task.wait(0.1)
                    count10 = count10 + 1

                    for i115 = 1, 10 do
                      f121(to_blob[1], "Left", false)

                      if isnetworkowner(humanoidRootPart25) then
                        humanoidRootPart25.CFrame = cframe15
                        humanoidRootPart25.Velocity = v670.VectorZero
                      end

                      task.wait()
                    end
                  else
                    if cframe15 ~= nil then
                      v842.CFrame = cframe15
                      v842.Velocity = v670.VectorZero
                      cframe15 = nil
                    end

                    while flag16 and v842 and v671.InputLockEn and character63 and character62
                      and humanoidRootPart25 and humanoid9 and humanoid9.Health >= 1 do
                      f121(to_blob[1], "Left", false)
                      task.wait()
                      f121(to_blob[1], "Right", false)

                      if isnetworkowner(humanoidRootPart25) then
                        humanoidRootPart25.CFrame = v842.CFrame * CFrame.new(0, -5, -5)
                        humanoidRootPart25.Velocity = v670.VectorZero

                        if humanoid9.Ragdolled.Value then
                          for i116 = 1, #v843 do
                            local v844 = character62[v843[i116]]
                            v844.Velocity = v670.VectorZero
                            v844.RotVelocity = v670.VectorZero
                            v844.CFrame = humanoidRootPart25.CFrame
                          end
                        end
                      end

                      task.wait(0.02)
                      local v845 = v842
                      flag15 = true

                      if v842 then
                        v845 = humanoidRootPart25
                          and getMagnitude(v842, humanoidRootPart25) >= 30
                      end

                      if v845 then
                        flag15 = false
                        flag16 = false
                      end
                    end
                  end

                  task.wait()
                end
              end
            end
          end
        end
      end

      task.wait()
    end
  end,
})

v673.players_blob_section:AddToggle({
  Name = "Input lag kill",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "inputkill_toggle",
  Callback = function(value109)
    v671.InputKillEn = value109

    while v671.InputKillEn do
      for _, v846 in pairs(v670.BlobmanPlayers) do
        to_blob = v846:split(" ")

        if v663.Players:FindFirstChild(to_blob[1]) then
          local character64 = getCharacter(v663.Players:FindFirstChild(to_blob[1]))

          local humanoidRootPart26 = character64
            and character64:FindFirstChild("HumanoidRootPart")

          local humanoid10 = character64 and character64:FindFirstChild("Humanoid")
          local character65 = getCharacter(localPlayer)

          local v847 = character65
          v847 = character65 and getHumanoidRootPart(character65)

          local cframe16 = v847 and v847.CFrame
          local flag17 = false
          local count11 = 0

          if not (humanoid10 and humanoid10.Health == 0) then
            if v847 and v671.InputKillEn and character65 and character64
              and humanoidRootPart26 and humanoid10 and humanoid10.Health >= 1 then
              while v847 and v671.InputKillEn and character65 and character64
                and humanoidRootPart26 and humanoid10 and humanoid10.Health >= 1
                and count11 <= 20 do
                if getMagnitude(v847, humanoidRootPart26) >= 30 and not flag17 then
                  v847.CFrame = humanoidRootPart26.CFrame * CFrame.new(0, 5, 5)
                  v847.Velocity = v670.VectorZero

                  f121(to_blob[1], "Left", true)
                  task.wait()
                  count11 = count11 + 1
                else
                  while v847 and v671.InputKillEn and character65 and character64
                    and humanoidRootPart26 and humanoid10 and humanoid10.Health >= 1 do
                    f121(to_blob[1], "Left", true)
                    flag17 = true
                    task.wait()
                  end

                  v847.CFrame = cframe16
                  v847.Velocity = v670.VectorZero

                  cframe16 = nil
                  task.wait()
                end

                task.wait()
              end
            end
          end
        end
      end

      task.wait()
    end
  end,
})

v673.players_blob_section:AddButton({
  Name = "Kick player",
  Callback = function(value110)
    local character66 = getCharacter(localPlayer)
    local v848 = character66 and getHumanoidRootPart(character66)
    local v849 = character66 and getHumanoid(character66)
    local cframe17 = v848 and v848.CFrame

    if not getParent() then
      local autoSitEn = v671.AutoSitEn and f96("CreatureBlobman", CFrame.new(0, 1000, 0))
    end

    task.wait(0.2)
    local waitForChild10 = v667.MyToys:WaitForChild("CreatureBlobman", 5)

    local vehicleSeat3 = waitForChild10
    vehicleSeat3 = waitForChild10 and waitForChild10:WaitForChild("VehicleSeat")

    if v671.AutoSitEn and vehicleSeat3 then
      vehicleSeat3:Sit(v849)
      task.wait(0.2)
    end

    local findFirstChild10 = v663.Players:FindFirstChild(v670.SelectedPlayer:split(" ")[1])

    local v850 = findFirstChild10
    v850 = findFirstChild10 and getCharacter(findFirstChild10)

    local v851 = v850
    v851 = v850 and getHumanoidRootPart(v850)

    if findFirstChild10 and waitForChild10 and v848 and v850 then
      waitForChild10:WaitForChild("HumanoidRootPart", 2).CFrame = v851.CFrame
        * CFrame.new(0, 0, 5)

      task.wait(0.3)
      f100(v851, v851.CFrame)
      task.wait(0.03)
      v851.CFrame = v851.CFrame + Vector3.new(0, 30, 0)
      task.wait()
      v666.DestroyLineEvent:FireServer(v851)
      task.wait(0.025)
      f120(findFirstChild10, "Left")
      task.wait()
      f105(waitForChild10)
      task.wait(0.03)
      v848.CFrame = cframe17
    end
  end,
})

task.wait()

v668.SyncTab = theWorstWindow:MakeTab({
  Name = "Sync",
  Icon = "refresh-cw",
  PremiumOnly = false,
})

v673.jukebox_section = v668.SyncTab:AddSection({ Name = "Jukebox", Side = "Left" })

v673.jukebox_section:AddDropdown({
  Name = "Select Jukebox1",
  Default = "Blue",
  Options = { "Blue", "Orange", "All" },
  Callback = function(value111)
    v670.SelectedJukebox = value111

    if value111 == "All" then
      v670.Jukebox1 = "JukeboxBlue"
      v670.Jukebox2 = "JukeboxOrange"
    else
      v670.Jukebox1 = "Jukebox" .. value111
    end
  end,
})

v673.jukebox_section:AddDropdown({
  Name = "Select button",
  Default = "Blue",
  Options = {
    "Button1 (Shrine)", "Button2 (Projector)", "Button3 (Violin)", "Button4 (Arcade)",
    "Button5 (Banjo)", "Button6 (Couch)", "Button7 (Masks)", "Button8 (Guitar)",
    "Button9 (Carousel)", "Button10 (Random)",
  },
  Callback = function(value112) v670.SelectedJukeboxButton = value112 end,
})

v673.jukebox_section:AddButton({
  Name = "Press the buttons",
  Callback = function()
    for _, value113 in ipairs(f93(true)) do
      local name9 = value113.Name

      if name9 == v670.Jukebox1 or name9 == v670.Jukebox2 then
        local v852 = ""

        if v670.SelectedJukeboxButton then
          v852 = v670.SelectedJukeboxButton:split(" ")[1]
        end

        local findFirstChild11 = value113:FindFirstChild(v852)
        task.spawn(function() f100(findFirstChild11, findFirstChild11.CFrame) end)
      end
    end
  end,
})

v673.jukebox_find_section = v668.SyncTab:AddSection({
  Name = "Find Jukebox1 random song",
  Side = "Left",
})

v673.jukebox_find_section:AddDropdown({
  Name = "Select genre",
  Default = "Blue",
  Options = {
    "Shrine", "Projector", "Violin", "Arcade", "Banjo", "Couch", "Masks", "Guitar",
    "Carousel", "Secret",
  },
  Callback = function(value114) v670.SelectedJukeboxGenre = value114 end,
})

v673.jukebox_find_section:AddDropdown({
  Name = "Select song",
  Default = "Blue",
  Options = { "1/4", "2/4", "3/4", "4/4" },
  Callback = function(value115) v670.SelectedJukeboxSong = value115 end,
})

v673.jukebox_find_section:AddButton({
  Name = "Find song in random",
  Callback = function()
    for _, value116 in ipairs(f93(true)) do
      local name10 = value116.Name

      if name10 == v670.Jukebox1 or name10 == v670.Jukebox2 then
        local genre = value116.Display.SurfaceGui.Genre
        local track = value116.Display.SurfaceGui.Track

        if getMagnitude(value116.Main, getHumanoidRootPart(getCharacter(localPlayer))) <= 19 then
          while genre.Text ~= v670.SelectedJukeboxGenre
            or track.Text ~= v670.SelectedJukeboxSong do
            f100(value116.Button10, value116.Button10.CFrame)
            task.wait(0.1)
          end
        end
      end
    end
  end,
})

v673.boombox_section = v668.SyncTab:AddSection({ Name = "Boombox", Side = "Right" })

v673.boombox_section:AddButton({
  Name = "Press the buttons",
  Callback = function()
    for _, value117 in ipairs(f93(true)) do
      if value117.Name == "Boombox" then
        local button = value117.Button
        task.spawn(function() f100(button, button.CFrame) end)
      end
    end
  end,
})

v673.missile_section = v668.SyncTab:AddSection({ Name = "Missile", Side = "Right" })

v673.missile_section:AddButton({
  Name = "Launch all bomb missiles",
  Callback = function()
    for _, value118 in ipairs(f93(true)) do
      if value118.Name == "BombMissile" then
        local button2 = value118.Button
        task.spawn(function() f100(button2, button2.CFrame) end)
      end
    end
  end,
})

v673.missile_section:AddButton({
  Name = "Launch all fireworks",
  Callback = function()
    for _, value119 in ipairs(f93(true)) do
      if value119.Name == "FireworkMissile" then
        local button3 = value119.Button
        task.spawn(function() f100(button3, button3.CFrame) end)
      end
    end
  end,
})

v673.missile_section:AddButton({
  Name = "Launch all",
  Callback = function()
    for _, value120 in ipairs(f93(true)) do
      if value120.Name == "BombMissile" or value120.Name == "FireworkMissile" then
        local button4 = value120.Button
        task.spawn(function() f100(button4, button4.CFrame) end)
      end
    end
  end,
})

v673.button_section = v668.SyncTab:AddSection({ Name = "Buttons", Side = "Right" })

v673.button_section:AddButton({
  Name = "Press all buttons",
  Callback = function()
    for _, value121 in ipairs(f93(true)) do
      if value121 and value121:FindFirstChild("Button") then
        local button5 = value121.Button
        task.spawn(function() f100(button5, button5.CFrame) end)
      end
    end
  end,
})

task.wait()

v668.BindTab = theWorstWindow:MakeTab({
  Name = "Keybinds",
  Icon = "keyboard",
  PremiumOnly = false,
})

v673.my_section = v668.BindTab:AddSection({ Name = "Me", Side = "Left" })

v672.tpz = v673.my_section:AddBind({
  Name = "TP",
  Default = "",
  Hold = false,
  Flag = "tp_bind",
  Callback = function()
    if getCharacter(localPlayer) then
      local humanoidRootPart27 = getHumanoidRootPart(getCharacter(localPlayer))
      local hit = v667.Mouse.Hit

      if v667.Mouse.target then
        if not v671.SlideTPEn then
          humanoidRootPart27.CFrame = CFrame.new(Vector3.new(hit.x, hit.y + 5, hit.z))
        else
          local new = TweenInfo.new
          local slideDuration = v670.SlideDuration
          local sine = Enum.EasingStyle.Sine
          local v853 = Enum.EasingDirection.In
          local v854 = new(slideDuration / 10, sine, v853, 0, false, 0)
          local new2 = CFrame.new
          local x2 = hit.x
          local y = hit.y
          local z = hit.z
          local cframe18 = new2(x2, y + 5, z)
          v663.TweenS:Create(humanoidRootPart27, v854, { CFrame = cframe18 }):Play()
        end

        if getParent() then
          humanoidRootPart27.CFrame = CFrame.new(Vector3.new(hit.x, hit.y + 10, hit.z))
        end
      end
    end
  end,
})

v673.my_section:AddToggle({
  Name = "Slide TP",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "slidetp_bind",
  Callback = function(value122) v671.SlideTPEn = value122 end,
})

v673.my_section:AddSlider({
  Name = "Slide Duration",
  Min = 1,
  Max = 10,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 0.5,
  Default = v670.SlideDuration,
  Flag = "slidetpduration_slider",
  Callback = function(value123) v670.SlideDuration = value123 end,
})

v672.lockmouse = v673.my_section:AddBind({
  Name = "Lock/unlock Mouse",
  Default = "",
  Hold = false,
  Flag = "unlockmouse_bind",
  Callback = function()
    pcall(function() v671.mouse_lock_conn:Disconnect() end)
    v671.LockMouse = not v671.LockMouse

    if v671.LockMouse then
      v671.mouse_lock_conn = v663.RunS.RenderStepped:Connect(function()
        v663.UIS.MouseBehavior = Enum.MouseBehavior.Default
        v663.UIS.MouseIconEnabled = true
      end)
    else
      v663.UIS.MouseBehavior = Enum.MouseBehavior.LockCenter
      v663.UIS.MouseIconEnabled = false
    end
  end,
})

v672.toggleui = v673.my_section:AddBind({
  Name = "Toggle UI",
  Default = "",
  Hold = false,
  Flag = "toggleui_bind",
  Callback = function()
    if v664.Flags.toggleui_bind.Value ~= v671.UIOpen then
      v671.UIOpen = v664.Flags.toggleui_bind.Value
      theWorstWindow:SetToggleKey(v671.UIOpen)
    end
  end,
})

v672.bring = v673.my_section:AddBind({
  Name = "Bring",
  Default = "",
  Hold = false,
  Flag = "bring_bind",
  Callback = function()
    local character67 = getCharacter(localPlayer)
    local v855 = character67 and getHumanoidRootPart(character67)
    local target = v667.Mouse.target

    local humanoidRootPart28 = v855 and target and target.CollisionGroup == "Items"
      or target.Parent:FindFirstChild("HumanoidRootPart")

    local partOwner6

    if humanoidRootPart28 then
      local cframe19 = v855.CFrame
      local count12 = 0

      if not (target:FindFirstChild("PartOwner")
        and target:FindFirstChild("PartOwner").Value == localPlayer.Name) then
        if target.Parent:FindFirstChild("Head") then
          if target.Parent.Head:FindFirstChild("PartOwner") then
            local v856 = target.Parent.Head:FindFirstChild("PartOwner").Value
              == localPlayer.Name
          end
        end
      end

      repeat
        v855.CFrame = target.CFrame
        f100(target, target.CFrame)
        count12 = count12 + 1
        task.wait()

        local partOwner7 = target:FindFirstChild("PartOwner")
          and target:FindFirstChild("PartOwner").Value == localPlayer.Name

        partOwner6 = partOwner7

        partOwner6 = partOwner7
          or target.Parent:FindFirstChild("Head")
            and target.Parent.Head:FindFirstChild("PartOwner")
            and target.Parent.Head:FindFirstChild("PartOwner").Value == localPlayer.Name
          or count12 >= 50
      until partOwner6

      if count12 < 50 then
        target.CFrame = cframe19 * CFrame.new(0, 0, -2)
        target.Velocity = v670.VectorZero
      end

      v855.CFrame = cframe19
      v855.Velocity = v670.VectorZero

      v666.DestroyLineEvent:FireServer(target)
    end
  end,
})

v672.blobmansit = v673.my_section:AddBind({
  Name = "Sit blobman",
  Default = "",
  Hold = false,
  Flag = "sit_bind",
  Callback = function()
    local character68 = getCharacter(localPlayer)
    local v857 = character68 and getHumanoidRootPart(character68)
    local v858 = character68 and getHumanoid(character68)
    local creatureBlobman5

    if v857 and v858 then
      creatureBlobman5 = v667.MyToys:FindFirstChild("CreatureBlobman")

      if not creatureBlobman5 then
        creatureBlobman5 = f96("CreatureBlobman", v857.CFrame)

        v667.MyToys.ChildAdded:Once(function(creatureBlobman6)
          if creatureBlobman6.Name == "CreatureBlobman" then
            creatureBlobman5 = creatureBlobman6
          end
        end)
      end

      creatureBlobman5 = v667.MyToys:WaitForChild("CreatureBlobman", 1.5)

      if creatureBlobman5 then
        local vehicleSeat4 = creatureBlobman5:FindFirstChild("VehicleSeat")
          or creatureBlobman5:WaitForChild("VehicleSeat", 2)

        if vehicleSeat4 then
          vehicleSeat4:Sit(v858)
        end
      end
    end
  end,
})

v672.vfly = v673.my_section:AddBind({
  Name = "Vehiclefly",
  Default = "",
  Hold = false,
  Flag = "vfly_bind",
  Callback = function()
    v671.VehicleFly = not v671.VehicleFly

    pcall(function()
      v671.fly_conn:Disconnect()
      v671.fly_conn2:Disconnect()

      for _, v859 in pairs(getHumanoidRootPart(getCharacter(localPlayer)):GetChildren()) do
        if v859.Name == "FlyPos" or v859.Name == "FlyGyro" then
          v859:Destroy()
        end
      end
    end)

    local instance29

    if getCharacter(localPlayer) then
      instance29 = getHumanoidRootPart(getCharacter(localPlayer))
      getHumanoid(getCharacter(localPlayer))

      if instance29 then
        if v671.VehicleFly then
          v671.fly_conn = v663.RunS.Heartbeat:Connect(function()
            if v663.UIS:GetFocusedTextBox() then
              return
            end

            local flyPos = instance29:FindFirstChild("FlyPos") or Instance.new("BodyPosition")

            local flyGyro = instance29:FindFirstChild("FlyGyro") or Instance.new("BodyGyro")
            flyGyro.Name = "FlyGyro"
            flyGyro.Parent = instance29
            flyGyro.MaxTorque = v670.VectorInf
            flyGyro.CFrame = v667.Cam.CFrame
            flyGyro.P = 20000

            flyPos.Name = "FlyPos"
            flyPos.Parent = instance29
            flyPos.MaxForce = v670.VectorInf
            flyPos.Position = instance29.Position
            flyPos.P = 20000

            if v663.UIS:IsKeyDown(v669.w) then
              instance29.CFrame = instance29.CFrame * CFrame.new(0, 0, -v670.ControlSpeed)
              flyPos.Position = instance29.Position
            end

            if v663.UIS:IsKeyDown(v669.a) then
              instance29.CFrame = instance29.CFrame * CFrame.new(-v670.ControlSpeed, 0, 0)
              flyPos.Position = instance29.Position
            end

            if v663.UIS:IsKeyDown(v669.s) then
              instance29.CFrame = instance29.CFrame * CFrame.new(0, 0, v670.ControlSpeed)
              flyPos.Position = instance29.Position
            end

            if v663.UIS:IsKeyDown(v669.d) then
              instance29.CFrame = instance29.CFrame * CFrame.new(v670.ControlSpeed, 0, 0)
              flyPos.Position = instance29.Position
            end
          end)

          v671.fly_conn2 = localPlayer.Character.Humanoid.Died:Connect(function()
            pcall(function()
              v671.fly_conn:Disconnect()
              v671.fly_conn2:Disconnect()
              v671.VehicleFly = false
            end)
          end)
        end
      end
    end
  end,
})

v673.my_section:AddSlider({
  Name = "Fly Speed",
  Min = 0,
  Max = 10,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 0.1,
  Default = v670.ControlSpeed,
  Flag = "flyspeed_slider",
  Callback = function(value124) v670.ControlSpeed = value124 end,
})

v673.touch_section = v668.BindTab:AddSection({ Name = "Players - touch", Side = "Right" })

v672.invistouch = v673.touch_section:AddBind({
  Name = "Invisible touch",
  Default = "",
  Hold = false,
  Flag = "invistouch_bind",
  Callback = function()
    if getCharacter(localPlayer) then
      local target2 = v667.Mouse.target

      if target2 then
        f100(target2, target2.CFrame)
      end
    end
  end,
})

v672.autotouch = v673.touch_section:AddBind({
  Name = "Autoclicker touch",
  Default = "",
  Hold = false,
  Flag = "autotouch_bind",
  Callback = function()
    v671.AutoclickTouchEn = not v671.AutoclickTouchEn

    if v671.AutoclickTouchEn then
      v678.autoclicker_conn = v663.RunS.Heartbeat:Connect(function()
        local target3 = v667.Mouse.target
        f100(target3, target3.CFrame)
        task.wait(0.01)
      end)
    elseif v678.autoclicker_conn then
      v678.autoclicker_conn:Disconnect()
    end
  end,
})

v672.breaktouch = v673.touch_section:AddBind({
  Name = "Break touch",
  Default = "",
  Hold = false,
  Flag = "breaktouch_bind",
  Callback = function()
    if getCharacter(localPlayer) then
      local target4 = v667.Mouse.target

      if target4 then
        if not workspace:FindFirstChild("GrabParts") then
          f100(target4, target4.CFrame)
          task.wait(0.1)
        end

        local linearVelocity = makeLinearVelocity(
          target4.Parent.Torso, "BreakTouchVelocity", Vector3.new(0, -100, 0), 60
        )

        task.wait(60)
        linearVelocity:Destroy()
      end
    end
  end,
})

v672.skytouch = v673.touch_section:AddBind({
  Name = "Sky touch",
  Default = "",
  Hold = false,
  Flag = "skytouch_bind",
  Callback = function()
    if getCharacter(localPlayer) then
      local target5 = v667.Mouse.target

      if target5 then
        if not workspace:FindFirstChild("GrabParts") then
          f100(target5, target5.CFrame)
          task.wait(0.1)
        end

        local linearVelocity2 = makeLinearVelocity(
          target5.Parent.Torso, "SkyTouchVelocity", Vector3.new(0, 200, 0), 60
        )

        task.wait(60)
        linearVelocity2:Destroy()
      end
    end
  end,
})

v672.spintouch = v673.touch_section:AddBind({
  Name = "Spin touch",
  Default = "",
  Hold = false,
  Flag = "spintouch_bind",
  Callback = function()
    local spinthrust

    if getCharacter(localPlayer) then
      local target6 = v667.Mouse.target

      if target6 then
        if not workspace:FindFirstChild("GrabParts") then
          f100(target6, target6.CFrame)
          task.wait(0.1)
        end

        spinthrust = target6:FindFirstChild("SPINTHRUST") or Instance.new("BodyThrust")
        spinthrust.Name = "SPINTHRUST"
        spinthrust.Parent = target6
        spinthrust.Force = Vector3.new(100, 0, 100)
        spinthrust.Location = target6.Position

        task.spawn(function()
          task.wait(60)
          spinthrust:Destroy()
        end)
      end
    end
  end,
})

v673.anchor_section = v668.BindTab:AddSection({ Name = "Anchor", Side = "Right" })

v672.anhortouch = v673.anchor_section:AddBind({
  Name = "Anchor touch",
  Default = "",
  Hold = false,
  Flag = "anchortouch_bind",
  Callback = function()
    if getCharacter(localPlayer) then
      local part15

      if workspace:FindFirstChild("GrabParts") then
        part15 = workspace.GrabParts.GrabPart.WeldConstraint.Part1
      end

      if not workspace:FindFirstChild("GrabParts") then
        part15 = v667.Mouse.target
      end

      f100(part15, part15.CFrame)
      task.wait(0.1)
      local anchorPosition = part15:FindFirstChild("AnchorPosition")

      local anchorPosition2 = anchorPosition
      anchorPosition2 = anchorPosition or Instance.new("BodyPosition")

      local anchorGyro = part15:FindFirstChild("AnchorGyro")

      local anchorGyro2 = anchorGyro
      anchorGyro2 = anchorGyro or Instance.new("BodyGyro")
      anchorGyro2.Name = "AnchorGyro"
      anchorGyro2.Parent = part15
      anchorGyro2.CFrame = part15.CFrame
      anchorGyro2.MaxTorque = v670.VectorInf
      anchorGyro2.D = 100

      anchorPosition2.Name = "AnchorPosition"
      anchorPosition2.Parent = part15
      anchorPosition2.Position = part15.Position
      anchorPosition2.D = 100
      anchorPosition2.MaxForce = v670.VectorInf

      v670.LastAnchored = part15
      table.insert(v670.AnchoredParts, part15)
    end
  end,
})

v672.openlastanchor = v673.anchor_section:AddBind({
  Name = "Open last part anchor",
  Default = "",
  Hold = false,
  Flag = "openlastanchor_bind",
  Callback = function() pcall(function() v670.LastAnchored.AnchorGyro:Destroy() end) end,
})

v672.openallanchored = v673.anchor_section:AddBind({
  Name = "Open all anchored parts",
  Default = "",
  Hold = false,
  Flag = "openallanchored_bind",
  Callback = function()
    for _, v860 in pairs(v670.AnchoredParts) do
      pcall(function() v860.AnchorGyro:Destroy() end)
    end
  end,
})

v672.unanchorall = v673.anchor_section:AddBind({
  Name = "Unanchor all anchored parts",
  Default = "",
  Hold = false,
  Flag = "unanchorall_bind",
  Callback = function()
    for v861, v862 in pairs(v670.AnchoredParts) do
      pcall(function()
        v862.AnchorPosition:Destroy()
        v862.AnchorGyro:Destroy()
      end)

      table.remove(v670.AnchoredParts, v861)
      task.wait(0.01)
    end
  end,
})

v673.control_section = v668.BindTab:AddSection({ Name = "Control fly", Side = "Left" })

v672.controlfly = v673.control_section:AddBind({
  Name = "Control fly touch",
  Default = "",
  Hold = false,
  Flag = "controlfly_bind",
  Callback = function()
    v671.ControlFlyEn = not v671.ControlFlyEn
    v667.Cam.CameraSubject = localPlayer.Character.Humanoid
    local instance30, parent10, instance31

    if v671.ControlFlyEn then
      parent10 = v667.Mouse.target.Parent
      local humanoidRootPart29 = parent10 and parent10:FindFirstChild("HumanoidRootPart")
      local humanoid11 = parent10 and parent10:FindFirstChildOfClass("Humanoid")
      local head5 = parent10 and parent10:FindFirstChild("Head")
      instance31 = getCharacter(localPlayer)
      local humanoidRootPart30 = instance31 and instance31:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart30 and humanoidRootPart29 and humanoid11 then
        v667.Cam.CameraSubject = humanoid11

        if v663.Players:FindFirstChild(parent10.Name) then
          makeSound("96867813755421")

          f92(
            "Control fly enabled",
            "controlling " .. v663.Players:GetPlayerFromCharacter(parent10).DisplayName .. "",
            3
          )

          v670.LastTargetName = v663.Players:GetPlayerFromCharacter(parent10).Name
          v670.LastTarget = parent10
        else
          makeSound("96867813755421")
          f92("Control fly enabled", "controlling " .. parent10.Name .. "", 3)
          v670.LastTarget = parent10
        end

        v678.ctrl_conn = v663.RunS.Heartbeat:Connect(function()
          humanoid11.PlatformStand = true

          local controlPosition = humanoidRootPart29:FindFirstChild("ControlPosition")
            or Instance.new("BodyPosition")

          local controlGyro = humanoidRootPart29:FindFirstChild("ControlGyro")
            or Instance.new("BodyGyro")

          local controlPosition2 = humanoidRootPart30:FindFirstChild("ControlPosition")
            or Instance.new("BodyPosition")

          controlPosition.Name = "ControlPosition"
          controlPosition.Parent = humanoidRootPart29
          controlPosition.MaxForce = v670.VectorInf
          controlPosition.Position = humanoidRootPart29.Position
          controlPosition.D = 100

          controlGyro.Name = "ControlGyro"
          controlGyro.Parent = humanoidRootPart29
          controlGyro.MaxTorque = v670.VectorInf
          controlGyro.CFrame = v667.Cam.CFrame
          controlGyro.D = 100

          controlPosition2.Name = "ControlPosition"
          controlPosition2.Parent = humanoidRootPart30
          controlPosition2.MaxForce = v670.VectorInf
          controlPosition2.D = 100

          if v671.ControlFlyEn then
            if humanoidRootPart29
              and head5
              and (head5:FindFirstChild("PartOwner") == nil
                or head5:FindFirstChild("PartOwner")
                  and head5:FindFirstChild("PartOwner").Value ~= localPlayer.Name) then
              humanoidRootPart30.CFrame = humanoidRootPart29.CFrame * CFrame.new(0, -10, 0)
              f100(humanoidRootPart29, humanoidRootPart29.CFrame)
              task.wait()
            end
          end

          if head5:FindFirstChild("PartOwner")
            and head5:FindFirstChild("PartOwner").Value == localPlayer.Name then
            if v663.UIS:IsKeyDown(v669.w) then
              humanoidRootPart29.CFrame = humanoidRootPart29.CFrame
                * CFrame.new(0, 0, -v670.ControlSpeed)

              controlPosition.Position = humanoidRootPart29.Position
            end

            if v663.UIS:IsKeyDown(v669.a) then
              humanoidRootPart29.CFrame = humanoidRootPart29.CFrame
                * CFrame.new(-v670.ControlSpeed, 0, 0)

              controlPosition.Position = humanoidRootPart29.Position
            end

            if v663.UIS:IsKeyDown(v669.s) then
              humanoidRootPart29.CFrame = humanoidRootPart29.CFrame
                * CFrame.new(0, 0, v670.ControlSpeed)

              controlPosition.Position = humanoidRootPart29.Position
            end

            if v663.UIS:IsKeyDown(v669.d) then
              humanoidRootPart29.CFrame = humanoidRootPart29.CFrame
                * CFrame.new(v670.ControlSpeed, 0, 0)

              controlPosition.Position = humanoidRootPart29.Position
            end
          end

          if humanoid11 and humanoid11:FindFirstChild("Ragdolled")
            and humanoid11.Ragdolled.Value then
            for _, v863 in pairs(parent10:GetChildren()) do
              local torso2 = parent10.Torso

              if v863.Name == "Left Arm" then
                v863.CanQuery = false
                v863.CanCollide = false
                v863.CFrame = torso2.CFrame * CFrame.new(-1.5, 0, 0)
              end

              if v863.Name == "Right Arm" then
                v863.CanQuery = false
                v863.CanCollide = false
                v863.CFrame = torso2.CFrame * CFrame.new(1.5, 0, 0)
              end

              if v863.Name == "Left Leg" then
                v863.CanQuery = false
                v863.CanCollide = false
                v863.CFrame = torso2.CFrame * CFrame.new(-0.5, -2, 0)
              end

              if v863.Name == "Right Leg" then
                v863.CanQuery = false
                v863.CanCollide = false
                v863.CFrame = torso2.CFrame * CFrame.new(0.5, -2, 0)
              end

              if v863.Name == "Head" then
                v863.CanQuery = false
                v863.CanCollide = false
                v863.CFrame = torso2.CFrame * CFrame.new(0, 1.5, 0)
              end
            end
          end

          for _, v864 in pairs(instance31:GetChildren()) do
            if v864:IsA("BasePart") then
              v864.CanCollide = false
              v864.CanQuery = false
              v864.Velocity = v670.VectorZero
              v864.RotVelocity = v670.VectorZero
            end
          end

          for _, v865 in pairs(parent10:GetChildren()) do
            if v865:IsA("BasePart") then
              v865.CanCollide = false
              v865.CanQuery = false
              v865.Velocity = v670.VectorZero
              v865.RotVelocity = v670.VectorZero
            end
          end

          if v671.ControlFlyEn then
            if v671.SilentControlEn then
              humanoidRootPart30.CFrame = CFrame.new(
                humanoidRootPart29.Position.X, -20, humanoidRootPart29.Position.Z
              )

              controlPosition2.Position = humanoidRootPart30.Position
            else
              humanoidRootPart30.CFrame = humanoidRootPart29.CFrame * CFrame.new(0, -10, 0)
              controlPosition2.Position = humanoidRootPart30.Position
            end
          end

          if humanoid11 and humanoid11.Health <= 0 then
            v678.ctrl_conn:Disconnect()
            v678.ctrl_conn = nil
            v678.ctrl_conn2:Disconnect()
            v678.ctrl_conn2 = nil
            v678.ctrl_conn3:Disconnect()
            v678.ctrl_conn3 = nil

            v671.ControlFlyEn = false
          end
        end)

        v678.ctrl_conn2 = humanoid11.Died:Connect(function()
          v671.ControlFlyEn = false
          v667.Cam.CameraSubject = getHumanoid(instance31)
          humanoidRootPart30.CFrame = v667.Cam.CFrame
          makeSound("96867813755421")
          f92("Control fly disabled", "Player died", 3)

          for _, v866 in pairs(humanoidRootPart30:GetChildren()) do
            if v866.Name == "ControlPosition" then
              v866:Destroy()
            end
          end

          v678.ctrl_conn:Disconnect()
          v678.ctrl_conn = nil
          v678.ctrl_conn2:Disconnect()
          v678.ctrl_conn2 = nil
          v678.ctrl_conn3:Disconnect()
          v678.ctrl_conn3 = nil
        end)

        v678.ctrl_conn3 = v663.Players.PlayerRemoving:Connect(function(player2)
          if player2.Name == v670.LastTargetName then
            v671.ControlFlyEn = false
            v667.Cam.CameraSubject = getHumanoid(instance31)
            humanoidRootPart30.CFrame = v667.Cam.CFrame
            makeSound("96867813755421")
            f92("Control fly disabled", "Player left", 3)

            for _, v867 in pairs(humanoidRootPart30:GetChildren()) do
              if v867.Name == "ControlPosition" then
                v867:Destroy()
              end
            end

            v678.ctrl_conn:Disconnect()
            v678.ctrl_conn = nil
            v678.ctrl_conn2:Disconnect()
            v678.ctrl_conn2 = nil
            v678.ctrl_conn3:Disconnect()
            v678.ctrl_conn3 = nil
          end
        end)
      else
        v671.ControlFlyEn = false
      end
    elseif v678.ctrl_conn then
      local character69 = getCharacter(localPlayer)
      instance30 = character69 and getHumanoidRootPart(character69)

      for _, v868 in pairs(instance30:GetChildren()) do
        if v868.Name == "ControlPosition" then
          v868:Destroy()
        end
      end

      pcall(function()
        for _, v869 in pairs(v670.LastTarget:GetChildren()) do
          if v869:IsA("Part") and v869.Name ~= "HumanoidRootPart"
            and v869.Name ~= "FirePlayerPart" and v869.Name ~= "RagdollTouchedHitbox"
            and v869.Parent.Name ~= "TypingKeyboardMyWorld"
            and v869.Name ~= "ViewportAdjusterPart" then
            v869.CanCollide = true
            v869.CanQuery = true
          end

          if v869.Name == "HumanoidRootPart" then
            v869:FindFirstChild("ControlPosition"):Destroy()
            v869:FindFirstChild("ControlGyro"):Destroy()
          end
        end

        if instance30 and v670.LastTarget
          and v670.LastTarget:FindFirstChild("HumanoidRootPart") then
          instance30.CFrame = v670.LastTarget.HumanoidRootPart.CFrame
        elseif instance30 then
          instance30.CFrame = v667.Cam.CFrame
        end
      end)

      v670.LastTarget = nil
      v670.LastTargetName = ""

      v671.ControlFlyEn = false

      v678.ctrl_conn:Disconnect()
      v678.ctrl_conn = nil
      v678.ctrl_conn2:Disconnect()
      v678.ctrl_conn2 = nil
      v678.ctrl_conn3:Disconnect()
      v678.ctrl_conn3 = nil
    end
  end,
})

v673.control_section:AddToggle({
  Name = "Silent control",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "ctrl_toggle",
  Callback = function(value125) v671.SilentControlEn = value125 end,
})

v673.delete_limbs_section = v668.BindTab:AddSection({
  Name = "Delete limbs (RagdollEvent player first)",
  Side = "Left",
})

v673.delete_limbs_section:AddParagraph(
  "Как юзать",
  "1. Регдолите игрока/нпс\n2. Удаляете что хотите\n3. Спавните на него любой предмет"
)

v672.deletelarm = v673.delete_limbs_section:AddBind({
  Name = "Delete left arm",
  Default = "",
  Hold = false,
  Flag = "deletelarm_bind",
  Callback = function()
    local parent11 = v667.Mouse.target.Parent
    parent11:FindFirstChild("Left Arm").CFrame = CFrame.new(0, -59900, 0)
  end,
})

v672.deleterarm = v673.delete_limbs_section:AddBind({
  Name = "Delete right arm",
  Default = "",
  Hold = false,
  Flag = "deleterarm_bind",
  Callback = function()
    local parent12 = v667.Mouse.target.Parent
    parent12:FindFirstChild("Right Arm").CFrame = CFrame.new(0, -59900, 0)
  end,
})

v672.deletelleg = v673.delete_limbs_section:AddBind({
  Name = "Delete left leg",
  Default = "",
  Hold = false,
  Flag = "deletelleg_bind",
  Callback = function()
    local parent13 = v667.Mouse.target.Parent
    parent13:FindFirstChild("Left Leg").CFrame = CFrame.new(0, -59900, 0)
  end,
})

v672.deleterleg = v673.delete_limbs_section:AddBind({
  Name = "Delete right leg",
  Default = "",
  Hold = false,
  Flag = "deleterleg_bind",
  Callback = function()
    local parent14 = v667.Mouse.target.Parent
    parent14:FindFirstChild("Right Leg").CFrame = CFrame.new(0, -59900, 0)
  end,
})

v673.reset_binds_section = v668.BindTab:AddSection({
  Name = "Reset all keybinds",
  Side = "Right",
})

v673.reset_binds_section:AddButton({
  Name = "Reset all",
  Callback = function()
    for _, v870 in pairs(v672) do
      v870:Set("")
    end
  end,
})

task.wait()

local okFigureGrab, errFigureGrab = pcall(function()
v668.FigureGrabTab = theWorstWindow:MakeTab({
  Name = "Figure Grab",
  Icon = "boxes",
  PremiumOnly = false,
})

v673.toggle_section = v668.FigureGrabTab:AddSection({ Name = "Toggle", Side = "Left" })

v672.figure = v673.toggle_section:AddBind({
  Name = "Figure Grab",
  Default = "",
  Hold = false,
  Flag = "figure_bind",
  Callback = function()
    local target7 = v667.Mouse.target

    if not target7
      or target7
        and not (target7.Parent and target7.Parent:FindFirstChild("HumanoidRootPart")) then
      v670.FigurePlayers = {}
      v671.FigureGrabEn = false
    end

    if v678.FigureGrabConn then
      v678.FigureGrabConn:Disconnect()
      v678.FigureGrabConn = nil
    end

    local humanoidRootPart31 = target7 and target7.Parent
      and target7.Parent:FindFirstChild("HumanoidRootPart")

    local instance32, v871, torso3, head6, soundPart, v872, v873

    if humanoidRootPart31 or v671.FigureGrabEn then
      v671.FigureGrabEn = true

      if v671.FigureGrabEn then
        v670.LineDistance = 5
        instance32 = getCharacter(localPlayer)
        local parent15 = target7.Parent or nil
        local v874 = parent15 and getHumanoidRootPart(parent15)
        v871 = getHumanoidRootPart(getCharacter(localPlayer))
        torso3 = parent15 and parent15:FindFirstChild("Torso")
        head6 = parent15 and parent15:FindFirstChild("Head")
        soundPart = nil
        v872 = 0
        v873 = { "Left Arm", "Right Arm", "Left Leg", "Right Leg", "Head" }

        if not table.find(v670.FigurePlayers, parent15) then
          v670.FigurePlayers[#v670.FigurePlayers + 1] = parent15
        end

        if v671.AutoRagdollEn then
          soundPart = v667.MyToys:FindFirstChild("RagdollPallet"):WaitForChild("SoundPart")
        end

        if not v871 and torso3 then
          v671.FigureGrabEn = false
          return
        end

        v678.FigureGrabConn = v663.RunS.Heartbeat:Connect(function(delta)
          local cframe20

          if v671.FigureGrabEn then
            if v872 >= 360 then
              v872 = 0
            end

            for i117 = 1, #v670.FigurePlayers do
              local instance33 = v670.FigurePlayers[i117]

              if instance33 and instance33.Parent
                  and v663.Players:GetPlayerFromCharacter(instance33)
                  and v663.Players:GetPlayerFromCharacter(instance33).InPlot.Value == false
                or not v663.Players:GetPlayerFromCharacter(instance33) and instance33
                  and instance33.Parent then
                if not v671.CircleAuraFigureEn then
                  cframe20 = v871.CFrame * CFrame.new(v670.HoldPosX, v670.HoldPosY, v670.HoldPosZ) * CFrame.Angles(
                    math.rad(v670.HoldRotX), math.rad(v670.HoldRotY), math.rad(v670.HoldRotZ)
                  )
                else
                  local v875 = i117 * (math.pi * 2) / #v670.FigurePlayers

                  if v671.RotationAuraFigureEn then
                    v872 = v872 + v670.FigureRotationSpeed / 1000
                    v875 = v875 + v872
                  end

                  local holdPosX = v670.HoldPosX
                  local v876 = math.cos(v875)
                  local figureRadius = v670.FigureRadius
                  local holdPosY = v670.HoldPosY
                  local holdPosZ = v670.HoldPosZ
                  local v877 = math.sin(v875)
                  local figureRadius2 = v670.FigureRadius
                  local position3 = v871.Position

                  local vector2 = Vector3.new(
                    holdPosX + v876 * figureRadius, holdPosY, holdPosZ + v877 * figureRadius2
                  )

                  cframe20 = CFrame.new(position3 + vector2) * CFrame.Angles(
                    math.rad(v670.HoldRotX), math.rad(v670.HoldRotY), math.rad(v670.HoldRotZ)
                  )
                end

                torso3 = instance33.Torso
                head6 = instance33.Head

                if not v671.CircleAuraFigureEn then
                  v666.SetNetworkOwnerEvent:FireServer(torso3, torso3.CFrame)
                end

                if v671.AutoRagdollEn and torso3 then
                  soundPart.Position = torso3.Position
                end

                for i118 = 1, 5 do
                  if head6:FindFirstChild("PartOwner")
                    and head6:FindFirstChild("PartOwner").Value == localPlayer.Name then
                    local findFirstChild12 = instance33:FindFirstChild(v873[i118])
                    torso3.CFrame = cframe20

                    if v671.CircleAuraFigureEn and v671.LookSyncAuraEn then
                      torso3.CFrame = CFrame.lookAt(torso3.Position, v871.Position + Vector3.new(
                        v670.HoldPosX, v670.HoldPosY, v670.HoldPosZ
                      ))
                    end

                    torso3.Velocity = v670.VectorZero

                    if findFirstChild12 and findFirstChild12.Name == "Left Arm" then
                      findFirstChild12.CFrame = torso3.CFrame * CFrame.new(
                        v670.LArmPosX, v670.LArmPosY, v670.LArmPosZ
                      )

                      findFirstChild12.CFrame = findFirstChild12.CFrame * CFrame.Angles(
                        math.rad(v670.LArmRotX), math.rad(v670.LArmRotY),
                        math.rad(v670.LArmRotZ)
                      )

                      findFirstChild12.Velocity = v670.VectorZero
                      findFirstChild12.RotVelocity = v670.VectorZero
                      findFirstChild12.CanCollide = false
                    elseif findFirstChild12 and findFirstChild12.Name == "Right Arm" then
                      findFirstChild12.CFrame = torso3.CFrame * CFrame.new(
                        v670.RArmPosX, v670.RArmPosY, v670.RArmPosZ
                      )

                      findFirstChild12.CFrame = findFirstChild12.CFrame * CFrame.Angles(
                        math.rad(v670.RArmRotX), math.rad(v670.RArmRotY),
                        math.rad(v670.RArmRotZ)
                      )

                      findFirstChild12.Velocity = v670.VectorZero
                      findFirstChild12.RotVelocity = v670.VectorZero
                      findFirstChild12.CanCollide = false
                    elseif findFirstChild12 and findFirstChild12.Name == "Left Leg" then
                      findFirstChild12.CFrame = torso3.CFrame * CFrame.new(
                        v670.LLegPosX, v670.LLegPosY, v670.LLegPosZ
                      )

                      findFirstChild12.CFrame = findFirstChild12.CFrame * CFrame.Angles(
                        math.rad(v670.LLegRotX), math.rad(v670.LLegRotY),
                        math.rad(v670.LLegRotZ)
                      )

                      findFirstChild12.Velocity = v670.VectorZero
                      findFirstChild12.RotVelocity = v670.VectorZero
                      findFirstChild12.CanCollide = false
                    elseif findFirstChild12 and findFirstChild12.Name == "Right Leg" then
                      findFirstChild12.CFrame = torso3.CFrame * CFrame.new(
                        v670.RLegPosX, v670.RLegPosY, v670.RLegPosZ
                      )

                      findFirstChild12.CFrame = findFirstChild12.CFrame * CFrame.Angles(
                        math.rad(v670.RLegRotX), math.rad(v670.RLegRotY),
                        math.rad(v670.RLegRotZ)
                      )

                      findFirstChild12.Velocity = v670.VectorZero
                      findFirstChild12.RotVelocity = v670.VectorZero
                      findFirstChild12.CanCollide = false
                    elseif findFirstChild12 and findFirstChild12.Name == "Head" then
                      findFirstChild12.CFrame = torso3.CFrame * CFrame.new(
                        v670.HeadPosX, v670.HeadPosY, v670.HeadPosZ
                      )

                      findFirstChild12.CFrame = findFirstChild12.CFrame * CFrame.Angles(
                        math.rad(v670.HeadRotX), math.rad(v670.HeadRotY),
                        math.rad(v670.HeadRotZ)
                      )

                      findFirstChild12.Velocity = v670.VectorZero
                      findFirstChild12.RotVelocity = v670.VectorZero
                      findFirstChild12.CanCollide = false
                    end
                  else
                    f100(head6, head6.CFrame)
                  end
                end
              else
                table.remove(v670.FigurePlayers, i117)
              end
            end

            for _, v878 in pairs(instance32:GetChildren()) do
              if v878:IsA("BasePart") and v878.CanCollide then
                v878.CanCollide = false
              end
            end
          end
        end)
      elseif v678.FigureGrabConn then
        v678.FigureGrabConn:Disconnect()
        v678.FigureGrabConn = nil
      end
    end
  end,
})

v673.toggle_section:AddToggle({
  Name = "Auto ragdoll",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "autoragdollfigure_toggle",
  Callback = function(value126)
    v671.AutoRagdollEn = value126

    while v671.AutoRagdollEn do
      local ragdollPallet = v667.MyToys:FindFirstChild("RagdollPallet") or f96(
        "PalletLightBrown", getHumanoidRootPart(getCharacter(localPlayer)).CFrame
      )

      task.wait(0.15)
    end
  end,
})

v673.aurafigure_section = v668.FigureGrabTab:AddSection({ Name = "Aura", Side = "Left" })

v673.aurafigure_section:AddToggle({
  Name = "Grab Aura",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "grabaurafigure_toggle",
  Callback = function(value127)
    v671.GrabAuraFigureEn = value127

    while v671.GrabAuraFigureEn do
      for _, v879 in pairs(v663.Players:GetPlayers()) do
        if v879 and v879.Character and localPlayer.Character and v879 ~= localPlayer
          and not f122(v879) then
          local character70 = getCharacter(v879)

          local v880 = character70
          v880 = character70 and getHumanoidRootPart(character70)

          local character71 = getCharacter(localPlayer)

          local v881 = character71
          v881 = character71 and getHumanoidRootPart(character71)

          if v880 and v881 and getMagnitude(v880, v881) < 20 then
            if not table.find(v670.FigurePlayers, character70) then
              v670.FigurePlayers[#v670.FigurePlayers + 1] = character70
            end
          end
        end
      end

      task.wait(0.01)
    end
  end,
})

v673.aurafigure_section:AddToggle({
  Name = "Circle Aura",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "circleaura_toggle",
  Callback = function(value128) v671.CircleAuraFigureEn = value128 end,
})

v673.aurafigure_section:AddToggle({
  Name = "Aura rotation",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "circleaurarotation_toggle",
  Callback = function(value129) v671.RotationAuraFigureEn = value129 end,
})

v673.aurafigure_section:AddToggle({
  Name = "Look sync",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "looksyncfigure_toggle",
  Callback = function(value130) v671.LookSyncAuraEn = value130 end,
})

v673.aurafigure_section:AddSlider({
  Name = "Circle radius",
  Min = 1,
  Max = 20,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 1,
  Default = v670.HoldPosX,
  Flag = "figurecircleradius_slider",
  Callback = function(value131) v670.FigureRadius = value131 end,
})

v673.aurafigure_section:AddSlider({
  Name = "Rotation speed",
  Min = 2,
  Max = 100,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 2,
  Default = v670.HoldPosX,
  Flag = "figurecircleradius_slider",
  Callback = function(value132) v670.FigureRotationSpeed = value132 end,
})

v673.savefigure_section = v668.FigureGrabTab:AddSection({ Name = "Save figures", "Left" })

v673.savefigure_section:AddDropdown({
  Name = "Figures list",
  Default = "",
  Options = f103(),
  Flag = "figures_dropdown",
  Callback = function(value133) v670.FigureName = value133 end,
})

v673.savefigure_section:AddTextbox({
  Name = "Figure name",
  Default = "",
  TextDisappear = false,
  Callback = function(value134) v670.FigureName = value134:gsub(" ", "_") end,
})

v673.savefigure_section:AddButton({
  Name = "Load figure",
  Callback = function() LoadFigure(v670.FigureName) end,
})

v673.savefigure_section:AddButton({
  Name = "Save figure",
  DoubleTap = true,
  TapDelay = 0.8,
  Callback = function() SaveFigure(v670.FigureName) end,
})

v673.savefigure_section:AddButton({
  Name = "Refresh figures list",
  Callback = function() v664.Flags.figures_dropdown:Refresh(f103(), true) end,
})

v673.hold_pos_section = v668.FigureGrabTab:AddSection({ Name = "Hold position", Side = "Left" })

v673.hold_pos_section:AddSlider({
  Name = "Hold position X",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.HoldPosX,
  Flag = "holdposx_slider",
  Callback = function(value135) v670.HoldPosX = value135 end,
})

v673.hold_pos_section:AddSlider({
  Name = "Hold position Y",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.HoldPosY,
  Flag = "holdposy_slider",
  Callback = function(value136) v670.HoldPosY = value136 end,
})

v673.hold_pos_section:AddSlider({
  Name = "Hold position Z",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 0.5,
  Default = v670.HoldPosZ,
  Flag = "holdposz_slider",
  Callback = function(value137) v670.HoldPosZ = value137 end,
})

v673.hold_rot_section = v668.FigureGrabTab:AddSection({ Name = "Hold rotation", Side = "Left" })

v673.hold_rot_section:AddSlider({
  Name = "Hold rotation X",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.HoldRotX,
  Flag = "holdrotx_slider",
  Callback = function(value138) v670.HoldRotX = value138 end,
})

v673.hold_rot_section:AddSlider({
  Name = "Hold rotation Y",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.HoldRotY,
  Flag = "holdroty_slider",
  Callback = function(value139) v670.HoldRotY = value139 end,
})

v673.hold_rot_section:AddSlider({
  Name = "Hold rotation Z",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 0.5,
  Default = v670.HoldRotZ,
  Flag = "holdrotz_slider",
  Callback = function(value140) v670.HoldRotZ = value140 end,
})

v673.larm_pos_section = v668.FigureGrabTab:AddSection({
  Name = "Left arm position",
  Side = "Right",
})

v673.larm_pos_section:AddSlider({
  Name = "Left arm position X",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.LArmPosX,
  Flag = "larmposx_slider",
  Callback = function(value141) v670.LArmPosX = value141 end,
})

v673.larm_pos_section:AddSlider({
  Name = "Left arm position Y",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.LArmPosY,
  Flag = "larmposy_slider",
  Callback = function(value142) v670.LArmPosY = value142 end,
})

v673.larm_pos_section:AddSlider({
  Name = "Left arm position Z",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 0.5,
  Default = v670.LArmPosZ,
  Flag = "larmposz_slider",
  Callback = function(value143) v670.LArmPosZ = value143 end,
})

v673.rarm_pos_section = v668.FigureGrabTab:AddSection({
  Name = "Right arm position",
  Side = "Right",
})

v673.rarm_pos_section:AddSlider({
  Name = "Right arm position X",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.RArmPosX,
  Flag = "rarmposx_slider",
  Callback = function(value144) v670.RArmPosX = value144 end,
})

v673.rarm_pos_section:AddSlider({
  Name = "Right arm position Y",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.RArmPosY,
  Flag = "rarmposy_slider",
  Callback = function(value145) v670.RArmPosY = value145 end,
})

v673.rarm_pos_section:AddSlider({
  Name = "Right arm position Z",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 0.5,
  Default = v670.RArmPosZ,
  Flag = "rarmposz_slider",
  Callback = function(value146) v670.RArmPosZ = value146 end,
})

v673.lleg_pos_section = v668.FigureGrabTab:AddSection({
  Name = "Left leg position",
  Side = "Right",
})

v673.lleg_pos_section:AddSlider({
  Name = "Left leg position X",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.LLegPosX,
  Flag = "llegposx_slider",
  Callback = function(value147) v670.LLegPosX = value147 end,
})

v673.lleg_pos_section:AddSlider({
  Name = "Left leg position Y",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.LLegPosY,
  Flag = "llegposy_slider",
  Callback = function(value148) v670.LLegPosY = value148 end,
})

v673.lleg_pos_section:AddSlider({
  Name = "Left leg position Z",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 0.5,
  Default = v670.LLegPosZ,
  Flag = "llegposz_slider",
  Callback = function(value149) v670.LLegPosZ = value149 end,
})

v673.rleg_pos_section = v668.FigureGrabTab:AddSection({
  Name = "Right leg position",
  Side = "Right",
})

v673.rleg_pos_section:AddSlider({
  Name = "Right leg position X",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.RLegPosX,
  Flag = "rlegposx_slider",
  Callback = function(value150) v670.RLegPosX = value150 end,
})

v673.rleg_pos_section:AddSlider({
  Name = "Right leg position Y",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.RLegPosY,
  Flag = "rlegposy_slider",
  Callback = function(value151) v670.RLegPosY = value151 end,
})

v673.rleg_pos_section:AddSlider({
  Name = "Right leg position Z",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 0.5,
  Default = v670.RLegPosZ,
  Flag = "rlegposz_slider",
  Callback = function(value152) v670.RLegPosZ = value152 end,
})

v673.head_pos_section = v668.FigureGrabTab:AddSection({
  Name = "Head position",
  Side = "Right",
})

v673.head_pos_section:AddSlider({
  Name = "Head position X",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.HeadPosX,
  Flag = "headposx_slider",
  Callback = function(value153) v670.HeadPosX = value153 end,
})

v673.head_pos_section:AddSlider({
  Name = "Head position Y",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 0.5,
  Default = v670.HeadPosY,
  Flag = "headposy_slider",
  Callback = function(value154) v670.HeadPosY = value154 end,
})

v673.head_pos_section:AddSlider({
  Name = "Head position Z",
  Min = -20,
  Max = 20,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 0.5,
  Default = v670.HeadPosZ,
  Flag = "headposz_slider",
  Callback = function(value155) v670.HeadPosZ = value155 end,
})

v673.larm_rot_section = v668.FigureGrabTab:AddSection({
  Name = "Left arm rotation",
  Side = "Right",
})

v673.larm_rot_section:AddSlider({
  Name = "Left arm rotation X",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.LArmRotX,
  Flag = "larmrotx_slider",
  Callback = function(value156) v670.LArmRotX = value156 end,
})

v673.larm_rot_section:AddSlider({
  Name = "Left arm rotation Y",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.LArmRotY,
  Flag = "larmroty_slider",
  Callback = function(value157) v670.LArmRotY = value157 end,
})

v673.larm_rot_section:AddSlider({
  Name = "Left arm rotation Z",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 1,
  Default = v670.LArmRotZ,
  Flag = "larmrotz_slider",
  Callback = function(value158) v670.LArmRotZ = value158 end,
})

v673.rarm_rot_section = v668.FigureGrabTab:AddSection({
  Name = "Right arm rotation",
  Side = "Right",
})

v673.rarm_rot_section:AddSlider({
  Name = "Right arm rotation X",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.RArmRotX,
  Flag = "rarmrotx_slider",
  Callback = function(value159) v670.RArmRotX = value159 end,
})

v673.rarm_rot_section:AddSlider({
  Name = "Right arm rotation Y",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.RArmRotY,
  Flag = "rarmroty_slider",
  Callback = function(value160) v670.RArmRotY = value160 end,
})

v673.rarm_rot_section:AddSlider({
  Name = "Right arm rotation Z",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 1,
  Default = v670.RArmRotZ,
  Flag = "rarmrotz_slider",
  Callback = function(value161) v670.RArmRotZ = value161 end,
})

v673.lleg_rot_section = v668.FigureGrabTab:AddSection({
  Name = "Left leg rotation",
  Side = "Right",
})

v673.lleg_rot_section:AddSlider({
  Name = "Left leg rotation X",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.LLegRotX,
  Flag = "llegrotx_slider",
  Callback = function(value162) v670.LLegRotX = value162 end,
})

v673.lleg_rot_section:AddSlider({
  Name = "Left leg rotation Y",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.LLegRotY,
  Flag = "llegroty_slider",
  Callback = function(value163) v670.LLegRotY = value163 end,
})

v673.lleg_rot_section:AddSlider({
  Name = "Left leg rotation Z",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 1,
  Default = v670.LLegRotZ,
  Flag = "llegrotz_slider",
  Callback = function(value164) v670.LLegRotZ = value164 end,
})

v673.rleg_rot_section = v668.FigureGrabTab:AddSection({
  Name = "Right leg rotation",
  Side = "Right",
})

v673.rleg_rot_section:AddSlider({
  Name = "Right leg rotation X",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.RLegRotX,
  Flag = "rlegrotx_slider",
  Callback = function(value165) v670.RLegRotX = value165 end,
})

v673.rleg_rot_section:AddSlider({
  Name = "Right leg rotation Y",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.RLegRotY,
  Flag = "rlegroty_slider",
  Callback = function(value166) v670.RLegRotY = value166 end,
})

v673.rleg_rot_section:AddSlider({
  Name = "Right leg rotation Z",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 1,
  Default = v670.RLegRotZ,
  Flag = "rlegrotz_slider",
  Callback = function(value167) v670.RLegRotZ = value167 end,
})

v673.head_rot_section = v668.FigureGrabTab:AddSection({
  Name = "Head rotation",
  Side = "Right",
})

v673.head_rot_section:AddSlider({
  Name = "Head rotation X",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(102, 0, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.HeadRotX,
  Flag = "headrotx_slider",
  Callback = function(value168) v670.HeadRotX = value168 end,
})

v673.head_rot_section:AddSlider({
  Name = "Head rotation Y",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 102, 0),
  ValueName = "",
  Increment = 1,
  Default = v670.HeadRotY,
  Flag = "headroty_slider",
  Callback = function(value169) v670.HeadRotY = value169 end,
})

v673.head_rot_section:AddSlider({
  Name = "Head rotation Z",
  Min = 0,
  Max = 360,
  Color = Color3.fromRGB(0, 0, 102),
  ValueName = "",
  Increment = 1,
  Default = v670.HeadRotZ,
  Flag = "headrotz_slider",
  Callback = function(value170) v670.HeadRotZ = value170 end,
})

task.wait()
end) -- end FigureGrab pcall
if not okFigureGrab then
  warn("[The Worst] Figure Grab tab error (Target still loading): ", errFigureGrab)
end

print("[The Worst] building Target tab…")

v668.TargetTab = theWorstWindow:MakeTab({
  Name = "Target",
  Icon = "user",
  PremiumOnly = false,
})

v673.list_section = v668.TargetTab:AddSection({ Name = "List", Side = "Left" })
v677.TargetLabel = v673.list_section:AddLabel("Selected player: nil")

do
  local opts = {}
  pcall(function() opts = getPlayersList() or {} end)
  if type(opts) ~= "table" then opts = {} end
  v675.target_list_dropdown = v673.list_section:AddDropdown({
    Name = "Player list",
    Default = "",
    Options = opts,
    Callback = function(value171)
      v670.SelectedPlayer = value171
      if v677.TargetLabel then
        pcall(function()
          v677.TargetLabel:Set("Selected player: " .. tostring(v670.SelectedPlayer))
        end)
      end
    end,
  })
end

v675.TargettedDropdown = v673.list_section:AddDropdown({
  Name = "Targets list",
  Default = "",
  Options = v670.TargetPlayers,
  Callback = function(value172)
    v670.SelectedPlayer = value172
v677.TargetLabel:Set("Selected target: " .. v670.SelectedPlayer)
  end,
})

v672.selecttarget2 = v673.list_section:AddBind({
  Name = "Add target",
  Default = "",
  Hold = false,
  Flag = "sttarget_bind",
  Callback = function()
    pcall(function()
      local name11 = v663.Players:GetPlayerFromCharacter(v667.Mouse.target.Parent).Name
      local displayName5 = v663.Players:GetPlayerFromCharacter(v667.Mouse.target.Parent).DisplayName

      if not f122(v663.Players:FindFirstChild(name11)) then
        v670.SelectedPlayer = name11 .. " (" .. displayName5 .. ")"
      else
        v670.SelectedPlayer = name11 .. " (" .. displayName5 .. ") [[FRIEND]]"
      end

      if not table.find(v670.TargetPlayers, v670.SelectedPlayer) then
        table.insert(v670.TargetPlayers, v670.SelectedPlayer)
        v675.TargettedDropdown:Refresh(f98(v670.TargetPlayers), true)

        if not table.find(v670.TargetPlayers, v670.SelectedPlayer) then
          table.insert(v670.TargetPlayers, v670.SelectedPlayer)
        end
      end

      v677.TargetLabel:Set("Selected player: " .. v670.SelectedPlayer)
    end)
  end,
})

v673.list_section:AddButton({
  Name = "Add player to the loop",
  Callback = function()
    if table.find(v670.TargetPlayers, v670.SelectedPlayer) == nil then
      table.insert(v670.TargetPlayers, v670.SelectedPlayer)
      v675.TargettedDropdown:Refresh(f98(v670.TargetPlayers), true)

      if not table.find(v670.TargetPlayers, v670.SelectedPlayer) then
        table.insert(v670.TargetPlayers, v670.SelectedPlayer)
      end
    end
  end,
})

v673.list_section:AddButton({
  Name = "Remove player from loop",
  Callback = function()
    for v882, v883 in pairs(v670.TargetPlayers) do
      if v883 == v670.SelectedPlayer then
        table.remove(v670.TargetPlayers, v882)
        break
      end
    end

v675.TargettedDropdown:Refresh(v670.TargetPlayers, true)
  end,
})

v673.list_section:AddButton({
  Name = "Remove all players from loop",
  Callback = function()
    v670.TargetPlayers = {}
v675.TargettedDropdown:Refresh(v670.TargetPlayers, true)
  end,
})

v673.kill_section = v668.TargetTab:AddSection({ Name = "Kill", Side = "Right" })

v673.kill_section:AddToggle({
  Name = "Kill",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "killka_toggle",
  Callback = function(value173)
    v671.KillPlayerEn = value173

    while v671.KillPlayerEn do
      for _, v884 in pairs(v670.TargetPlayers) do
        to_kill = v884:split(" ")
        local findFirstChild13 = v663.Players:FindFirstChild(to_kill[1])

        local v885 = findFirstChild13
        v885 = findFirstChild13 and getCharacter(findFirstChild13)

        if findFirstChild13 and v885 and getHumanoidRootPart(v885) then
          f134(findFirstChild13)
          task.wait(0.1)
        end
      end

      task.wait()
    end
  end,
})

v673.kill_section:AddToggle({
  Name = "Fling (cake)",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "flingcake_toggle",
  Callback = function(value174)
    v671.FlingPlayerEn = value174

    while v671.FlingPlayerEn do
      local character72 = getCharacter(localPlayer)
      local v886 = character72 and getHumanoidRootPart(character72)

      if not localPlayer.InPlot.Value and v886 then
        local foodCakePink = v667.MyToys:FindFirstChild("FoodCakePink")
          or f96("FoodCakePink", v886.CFrame)
      end

      task.wait()
    end
  end,
})

v673.kill_section:AddToggle({
  Name = "Ragdoll (banana)",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "ragdollbanana_toggle",
  Callback = function(value175)
    v671.RagdollPlayerEn = value175

    while v671.RagdollPlayerEn do
      local character73 = getCharacter(localPlayer)
      local v887 = character73 and getHumanoidRootPart(character73)

      if not localPlayer.InPlot.Value and v887 then
        local foodBanana = v667.MyToys:FindFirstChild("FoodBanana")
          or f96("FoodBanana", v887.CFrame)

        if foodBanana then
          local waitForChild11 = foodBanana and foodBanana:WaitForChild("HoldPart", 1.5)
          local waitForChild12 = foodBanana and foodBanana:WaitForChild("SoundPart", 1.5)

          if foodBanana then
            foodBanana:WaitForChild("Main", 1.5)
          end

          local waitForChild13 = waitForChild11
            and waitForChild11:WaitForChild("HoldItemRemoteFunction", 1.5)

          local waitForChild14 = waitForChild11
            and waitForChild11:WaitForChild("DropItemRemoteFunction", 1.5)

          local attachment12 = waitForChild11
            and waitForChild11:WaitForChild("RigidConstraint", 1.5).Attachment1

          local v888 = not waitForChild12
          local character74 = getCharacter(localPlayer)
          local humanoidRootPart32 = getHumanoidRootPart(character74)

          if v888 or not waitForChild14 then
            return
          end

          waitForChild13:InvokeServer(foodBanana, character74)
          task.wait(0.05)
          v666.UseFoodEvent:FireServer(foodBanana)
          task.wait(3)

          waitForChild14:InvokeServer(
            foodBanana, humanoidRootPart32.CFrame * CFrame.new(-5, 5, -5), v670.VectorZero
          )

          task.wait(0.05)

          while foodBanana and not waitForChild12:FindFirstChild("PartOwner")
            or waitForChild12:FindFirstChild("PartOwner")
              and waitForChild12:FindFirstChild("PartOwner").Value ~= localPlayer.Name do
            f100(waitForChild12, waitForChild12.CFrame)
            task.wait()
          end

          local destroyLineEvent = v666.DestroyLineEvent
          local getChildren = foodBanana.GetChildren
          destroyLineEvent:FireServer(waitForChild12)
          local v889

          for _, v890 in pairs(getChildren(foodBanana)) do
            if v890.Name == "BananaPeel" and v890:FindFirstChild("TouchInterest") then
              v890.Size = Vector3.new(10, 10, 10)
              v890.Transparency = 1
              v890.CanCollide = false

              v889 = v890
              break
            end

            if v890:IsA("BasePart") then
              v890.CanCollide = false
            end
          end

          while foodBanana and waitForChild12 and v889 and v671.RagdollPlayerEn do
            for _, v891 in pairs(v670.TargetPlayers) do
              local findFirstChild14 = v663.Players:FindFirstChild(v891:split(" ")[1])

              local v892 = findFirstChild14
              v892 = findFirstChild14 and getCharacter(findFirstChild14)

              local v893 = v892
              v893 = v892 and getHumanoidRootPart(v892)

              if v892 then
                getHead(v892)
              end

              if v893 then
                waitForChild12.CFrame = v893.CFrame * CFrame.new(0, -5, 10)
                waitForChild12.Velocity = v670.VectorZero

                task.wait()
                v889.Position = v893.Position
                task.wait()
              end

              task.wait()
            end

            if not v667.MyToys:FindFirstChild("FoodBanana") then
              break
            end

            if waitForChild12 and waitForChild12.Parent
              and waitForChild12:FindFirstChild("PartOwner")
              and waitForChild12:FindFirstChild("PartOwner").Value ~= localPlayer.Name then
              f105(waitForChild12.Parent)
            end

            if attachment12 ~= nil and attachment12.Parent.Parent.Name ~= localPlayer.Name then
              f105(waitForChild12.Parent)
            end

            task.wait()
          end
        end
      end

      task.wait()
    end
  end,
})

v673.tp_section = v668.TargetTab:AddSection({ Name = "Loop TP", Side = "Right" })

v673.tp_section:AddToggle({
  Name = "TP to player(s)",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "tpto_toggle",
  Callback = function(value176)
    v671.TPToPlayerEn = value176

    while v671.TPToPlayerEn do
      for _, v894 in pairs(v670.TargetPlayers) do
        v894:split(" ")
        local character75 = getCharacter(localPlayer)
        local v895 = character75 and getHumanoidRootPart(character75)

        if character75 then
          getHumanoid(character75)
        end

        getParent()
        task.wait(v670.TPDelay / 1000)
      end

      task.wait()
    end
  end,
})

v673.tp_section:AddToggle({
  Name = "TP back",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "tpback_toggle",
  Callback = function(value177) v671.TPBackEn = value177 end,
})

v673.tp_section:AddSlider({
  Name = "Delay (milliseconds)",
  Min = 0,
  Max = 1000,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 1,
  Default = 10,
  Flag = "TPDelay",
  Callback = function(value178) v670.TPDelay = value178 end,
})

v673.kick_section = v668.TargetTab:AddSection({ Name = "Other", Side = "Right" })

v673.kick_section:AddToggle({
  Name = "Kick",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "loopkick_toggle",
  Callback = function(value179)
    v671.KickPlayerOwnershipEn = value179

    if not v671.KickPlayerOwnershipEn then
      for _, v896 in pairs(v670.TargetPlayers) do
        local split2 = v896:split(" ")
        local findFirstChild15 = v663.Players:FindFirstChild(split2[1])

        local v897 = findFirstChild15
        v897 = findFirstChild15 and getCharacter(findFirstChild15)

        local instance34 = v897
        instance34 = v897 and getHumanoidRootPart(v897)

        local bodyPosition2 = instance34 and instance34:FindFirstChild("BodyPosition")

        local bodyGyro = instance34
        bodyGyro = instance34 and instance34:FindFirstChild("BodyGyro")

        if instance34 and bodyGyro and bodyPosition2 then
          bodyGyro:Destroy()
          bodyPosition2:Destroy()
        end
      end
    else
      task.spawn(function()
        v664.Flags.autoragdollfigure_toggle:Set(v664.Flags.autoragdollfigure_toggle.Value
          or true)
      end)
    end

    local v898 = {
      "Left Leg", "Right Leg", "Left Arm", "Right Arm", "Head", "HumanoidRootPart",
    }

    while v671.KickPlayerOwnershipEn do
      for v899, v900 in pairs(v670.TargetPlayers) do
        local split3 = v900:split(" ")
        local character76 = getCharacter(localPlayer)

        local v901 = character76
        v901 = character76 and getHumanoidRootPart(character76)

        if character76 then
          getHumanoid(character76)
        end

        local findFirstChild16 = v663.Players:FindFirstChild(split3[1])
        local instance35 = findFirstChild16 and getCharacter(findFirstChild16)

        local humanoidRootPart33 = instance35
          and instance35:FindFirstChild("HumanoidRootPart")

        local humanoid12 = instance35 and instance35:FindFirstChild("Humanoid")
        local head7 = instance35 and instance35:FindFirstChild("Head")

        if instance35 then
          instance35:FindFirstChild("Torso")
        end

        local ragdollPallet2 = v667.MyToys:FindFirstChild("RagdollPallet")

        if findFirstChild16 and v901 and humanoidRootPart33
          and not findFirstChild16.InPlot.Value then
          local v902 = v899 * (math.pi * 2) / #v670.TargetPlayers
          local v903 = v901.Position.X + math.cos(v902) * 7
          local v904 = v901.Position.Z + math.sin(v902) * 7
          local bodyPosition3 = humanoidRootPart33:FindFirstChild("BodyPosition")

          local instance36 = bodyPosition3
          instance36 = bodyPosition3 or Instance.new("BodyPosition", humanoidRootPart33)
          instance36.Position = Vector3.new(v903, v901.Position.Y + 15, v904)
          instance36.MaxForce = v670.VectorInf
          instance36.D = 100

          local bodyGyro2 = humanoidRootPart33:FindFirstChild("BodyGyro")

          local instance37 = bodyGyro2
          instance37 = bodyGyro2 or Instance.new("BodyGyro", humanoidRootPart33)
          instance37.CFrame = v901.CFrame

          if workspace:FindFirstChild(findFirstChild16.Name)
            and workspace[findFirstChild16.Name]:FindFirstChild("GrabParts") then
            local part16 = workspace[findFirstChild16.Name]:FindFirstChild("GrabParts").GrabPart.WeldConstraint.Part1
            local soundPart2 = part16 and part16.Parent:FindFirstChild("SoundPart")

            if soundPart2 then
              f100(soundPart2, soundPart2.CFrame)

              if soundPart2:FindFirstChild("PartOwner")
                and soundPart2:FindFirstChild("PartOwner").Value == localPlayer.Name then
                soundPart2.CFrame = CFrame.new(0, 1000, 0)
              end
            end
          end

          if v671.KickPlayerOwnershipEn and humanoidRootPart33
            and humanoidRootPart33.Position.Y < 2000
            and getMagnitude(v901, humanoidRootPart33) > 20 then
            local cframe21 = v901.CFrame
            v901.CFrame = humanoidRootPart33.CFrame * CFrame.new(0, 0, -7)
            local count13 = 0

            while true do
              if v671.KickPlayerOwnershipEn
                and count13 < 100
                and humanoid12
                and humanoidRootPart33
                and v901
                and humanoid12.Health ~= 0
                and (head7:FindFirstChild("PartOwner") == nil
                  or head7:FindFirstChild("PartOwner")
                    and head7:FindFirstChild("PartOwner").Value ~= localPlayer.Name) then
                v901.CFrame = humanoidRootPart33.CFrame * CFrame.new(0, 0, -7)
                f100(humanoidRootPart33, humanoidRootPart33.CFrame)
                count13 = count13 + 1
                task.wait(0.01)
              else
                break
              end
            end

            task.wait(0.3)
            v901.CFrame = cframe21
            task.wait(0.2)
          end

          if humanoidRootPart33 and humanoidRootPart33.Position.Y < 2000
            and getMagnitude(v901, humanoidRootPart33) <= 20 and humanoid12.Health ~= 0 then
            task.spawn(function()
              for i119 = 1, 3 do
                f100(humanoidRootPart33, humanoidRootPart33.CFrame)
                task.wait()
              end
            end)

            v666.DestroyLineEvent:FireServer(humanoidRootPart33)

            task.wait()

            task.spawn(function()
              f100(humanoidRootPart33, humanoidRootPart33.CFrame)
              task.wait()
            end)

            task.spawn(function()
              local findFirstChild17 = workspace:FindFirstChild(findFirstChild16.Name
                .. "SpawnedInToys")

              if findFirstChild17 and findFirstChild17:FindFirstChild("NinjaKunai") then
                local soundPart3 = findFirstChild17:FindFirstChild("NinjaKunai"):FindFirstChild("SoundPart")

                if soundPart3 then
                  f100(soundPart3, soundPart3.CFrame)

                  if soundPart3:FindFirstChild("PartOwner")
                    and soundPart3:FindFirstChild("PartOwner").Value == localPlayer.Name then
                    soundPart3.CFrame = CFrame.new(0, 1000, 0)
                  end
                end
              end

              for i120 = 1, #v898 do
                local v905 = instance35[v898[i120]]
                v905.CanTouch = false
                v905.CanCollide = false
                v905.Velocity = v670.VectorZero
              end

              if findFirstChild17 and findFirstChild17:FindFirstChild("NinjaShuriken") then
                local soundPart4 = findFirstChild17:FindFirstChild("NinjaShuriken"):FindFirstChild("SoundPart")

                if soundPart4 then
                  f100(soundPart4, soundPart4.CFrame)

                  if soundPart4:FindFirstChild("PartOwner")
                    and soundPart4:FindFirstChild("PartOwner").Value == localPlayer.Name then
                    soundPart4.CFrame = CFrame.new(0, 1000, 0)
                  end
                end
              end

              if ragdollPallet2 and ragdollPallet2:FindFirstChild("SoundPart") then
                ragdollPallet2.SoundPart.Position = humanoidRootPart33.Position
                  or Vector3.new(0, 9500, 0)
              end
            end)
          end
        end
      end

      task.wait()
    end
  end,
})

v673.kick_section:AddToggle({
  Name = "Grab",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "loopgrab_toggle",
  Callback = function(value180)
    v671.GrabPlayerEn = value180

    if v671.GrabPlayerEn then
      task.spawn(function()
        v664.Flags.autoragdollfigure_toggle:Set(v664.Flags.autoragdollfigure_toggle.Value
          or true)
      end)
    end

    if not v671.GrabPlayerEn then
      for _, v906 in pairs(v670.TargetPlayers) do
        local split4 = v906:split(" ")
        local findFirstChild18 = v663.Players:FindFirstChild(split4[1])

        local v907 = findFirstChild18
        v907 = findFirstChild18 and getCharacter(findFirstChild18)

        local instance38 = v907
        instance38 = v907 and getHumanoidRootPart(v907)

        local bodyPosition4 = instance38 and instance38:FindFirstChild("BodyPosition")
        local bodyGyro3 = instance38 and instance38:FindFirstChild("BodyGyro")

        if instance38 and bodyGyro3 and bodyPosition4 then
          bodyGyro3:Destroy()
          bodyPosition4:Destroy()
        end
      end
    end

    while v671.GrabPlayerEn do
      for _, v908 in pairs(v670.TargetPlayers) do
        local split5 = v908:split(" ")
        local character77 = getCharacter(localPlayer)

        local v909 = character77
        v909 = character77 and getHumanoidRootPart(character77)

        local findFirstChild19 = v663.Players:FindFirstChild(split5[1])

        local v910 = findFirstChild19
        v910 = findFirstChild19 and getCharacter(findFirstChild19)

        local instance39 = v910 and getHumanoidRootPart(v910)

        local v911 = v910
        v911 = v910 and getHumanoid(v910)

        local instance40 = v910
        instance40 = v910 and getHead(v910)

        local ragdollPallet3 = v667.MyToys:FindFirstChild("RagdollPallet")

        if findFirstChild19 and v909 and instance39 and not findFirstChild19.InPlot.Value then
          local bodyPosition5 = instance39:FindFirstChild("BodyPosition")

          local instance41 = bodyPosition5
          instance41 = bodyPosition5 or Instance.new("BodyPosition", instance39)
          instance41.Position = v909.Position + Vector3.new(0, 0, -7)
          instance41.MaxForce = v670.VectorInf
          instance41.D = 200

          local bodyGyro4 = instance39:FindFirstChild("BodyGyro")

          local instance42 = bodyGyro4
          instance42 = bodyGyro4 or Instance.new("BodyGyro", instance39)
          instance42.CFrame = v909.CFrame

          if instance39 and instance39.Position.Y < 2000
            and getMagnitude(v909, instance39) > 20 then
            local cframe22 = v909.CFrame

            v909.CFrame = instance39.CFrame * CFrame.new(0, 0, -7)
            v909.Velocity = v670.VectorZero

            local count14 = 0

            while true do
              if v671.GrabPlayerEn
                and count14 < 100
                and v911
                and instance39
                and v909
                and v911.Health ~= 0
                and (instance40:FindFirstChild("PartOwner") == nil
                  or instance40:FindFirstChild("PartOwner")
                    and instance40:FindFirstChild("PartOwner").Value ~= localPlayer.Name) then
                v909.CFrame = instance39.CFrame * CFrame.new(0, 0, -7)
                f100(instance39, instance39.CFrame)
                count14 = count14 + 1
                task.wait(0.01)
              else
                break
              end
            end

            task.wait(0.1)

            v909.CFrame = cframe22
            v909.Velocity = v670.VectorZero

            task.wait(0.01)
          elseif instance39 and instance39.Position.Y < 2000 then
            task.spawn(function()
              for i121 = 1, 3 do
                f100(instance39, instance39.CFrame)
                task.wait()
              end

              if ragdollPallet3 and ragdollPallet3:FindFirstChild("SoundPart") then
                ragdollPallet3.SoundPart.Position = instance39.Position
              end
            end)
          end
        end
      end

      task.wait()
    end
  end,
})

v673.kick_section:AddToggle({
  Name = "Grab anti kick",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "grabantikick_toggle",
  Callback = function(value181)
    v671.GrabAntikickEn = value181

    while v671.GrabAntikickEn do
      for _, v912 in pairs(v670.TargetPlayers) do
        local split6 = v912:split(" ")
        local character78 = getCharacter(localPlayer)

        local v913 = character78
        v913 = character78 and getHumanoidRootPart(character78)

        local findFirstChild20 = v663.Players:FindFirstChild(split6[1])

        local findFirstChild21 = workspace:FindFirstChild(findFirstChild20.Name
          .. "SpawnedInToys")

        if findFirstChild20 and v913 and findFirstChild21 then
          for _, v914 in pairs(findFirstChild21:GetChildren()) do
            if v914:FindFirstChild("StickyPart") and v914:FindFirstChild("SoundPart")
              and getMagnitude(v913, v914:FindFirstChild("SoundPart")) <= 20 then
              f100(v914.SoundPart, v914.SoundPart.CFrame)

              if v914.SoundPart:FindFirstChild("PartOwner")
                and v914.SoundPart:FindFirstChild("PartOwner").Value == localPlayer.Name then
                v914.SoundPart.CFrame = CFrame.new(1000, 1000, 1000)
              end

              task.wait()
            end
          end
        end
      end

      task.wait()
    end
  end,
})

v673.kick_section:AddToggle({
  Name = "Lag food",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "eatfood_toggle",
  Callback = function(value182)
    v671.GrabAntikickEn = value182

    while v671.GrabAntikickEn do
      for _, v915 in pairs(v670.TargetPlayers) do
        local split7 = v915:split(" ")
        local character79 = getCharacter(localPlayer)

        local v916 = character79
        v916 = character79 and getHumanoidRootPart(character79)

        local findFirstChild22 = v663.Players:FindFirstChild(split7[1])

        local findFirstChild23 = findFirstChild22
          and workspace:FindFirstChild(findFirstChild22.Name .. "SpawnedInToys")

        if findFirstChild22 and v916 and findFirstChild23 then
          for _, laggedFoood in pairs(findFirstChild23:GetChildren()) do
            local holdPart = laggedFoood and laggedFoood.Name:match("Food")
              and laggedFoood:FindFirstChild("HoldPart")

            local rigidConstraint = holdPart
            rigidConstraint = holdPart and holdPart:FindFirstChild("RigidConstraint")

            local holdItemRemoteFunction2 = holdPart
              and holdPart:FindFirstChild("HoldItemRemoteFunction")

            local dropItemRemoteFunction2 = holdPart
              and holdPart:FindFirstChild("DropItemRemoteFunction")

            if holdPart and holdItemRemoteFunction2 and dropItemRemoteFunction2
              and character79 then
              while rigidConstraint
                and (rigidConstraint.Attachment1 == nil
                  or rigidConstraint.Attachment1 ~= nil
                    and rigidConstraint.Attachment1.Parent.Parent.Name ~= localPlayer.Name)
                and character79
                and laggedFoood
                and holdItemRemoteFunction2 do
                task.spawn(function()
                  pcall(function()
                    holdItemRemoteFunction2:InvokeServer(laggedFoood, character79)
                  end)
                end)

                task.wait()
              end

              task.wait(0.01)

              if laggedFoood then
                task.spawn(function()
                  pcall(function()
                    dropItemRemoteFunction2:InvokeServer(
                      laggedFoood, v670.VectorZero, v670.VectorZero
                    )
                  end)
                end)

                laggedFoood.Name = "LaggedFoood"
              end
            end
          end
        end
      end

      task.wait()
    end
  end,
})

v673.kick_section:AddToggle({
  Name = "Remove invisibility",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "rminvis_toggle",
  Callback = function(value183)
    v671.RemoveInvisEn = value183

    while v671.RemoveInvisEn do
      for _, v917 in pairs(v670.TargetPlayers) do
        local split8 = v917:split(" ")
        local character80 = getCharacter(localPlayer)

        if character80 then
          getHumanoidRootPart(character80)
        end

        local findFirstChild24 = v663.Players:FindFirstChild(split8[1])

        local v918 = findFirstChild24
        v918 = findFirstChild24 and getCharacter(findFirstChild24)

        local v919 = v918
        v919 = v918 and getHumanoidRootPart(v918)

        if v919 and v919.Massless then
          v919.Massless = false
        end
      end

      task.wait()
    end
  end,
})

task.wait()


print("[The Worst] Target tab content ready")

v668.WhitelistTab = theWorstWindow:MakeTab({
  Name = "Config",
  Icon = "list-checks",
  PremiumOnly = false,
})

v673.whitelist_section = v668.WhitelistTab:AddSection({ Name = "Whitelist", Side = "Right" })
v677.WhitelistLabel = v673.whitelist_section:AddLabel("Selected player: nil")

v675.whitelist_dropdown = v673.whitelist_section:AddDropdown({
  Name = "Player list",
  Default = "",
  Options = getPlayersList(),
  Callback = function(value184)
    v670.SelectedPlayer = value184
    v677.WhitelistLabel:Set("Selected player: " .. v670.SelectedPlayer)
  end,
})

v675.WhitelistDropdown = v673.whitelist_section:AddDropdown({
  Name = "White list",
  Default = "",
  Options = v670.WhitelistPlayers,
  Callback = function(value185)
    v670.SelectedPlayer = value185
    v677.WhitelistLabel:Set("Selected target: " .. v670.SelectedPlayer)
  end,
})

v672.selecttarget3 = v673.whitelist_section:AddBind({
  Name = "Add target",
  Default = "",
  Hold = false,
  Flag = "sttargetwh_bind",
  Callback = function()
    pcall(function()
      local name12 = v663.Players:GetPlayerFromCharacter(v667.Mouse.target.Parent).Name
      local displayName6 = v663.Players:GetPlayerFromCharacter(v667.Mouse.target.Parent).DisplayName

      if not f122(v663.Players:FindFirstChild(name12)) then
        v670.SelectedPlayer = name12 .. " (" .. displayName6 .. ")"
      else
        v670.SelectedPlayer = name12 .. " (" .. displayName6 .. ") [[FRIEND]]"
      end

      if table.find(v670.WhitelistPlayers, v670.SelectedPlayer) == nil then
        table.insert(v670.WhitelistPlayers, v670.SelectedPlayer)
        v675.WhitelistDropdown:Refresh(f98(v670.WhitelistPlayers), true)

        if not table.find(v670.WhitelistPlayers, v670.SelectedPlayer) then
          table.insert(v670.WhitelistPlayers, v670.SelectedPlayer)
        end
      end

      v677.WhitelistLabel:Set("Selected player: " .. v670.SelectedPlayer)
    end)
  end,
})

v673.whitelist_section:AddButton({
  Name = "Add player to the whitelist",
  Callback = function()
    if table.find(v670.WhitelistPlayers, v670.SelectedPlayer) == nil then
      table.insert(v670.WhitelistPlayers, v670.SelectedPlayer)
      v675.WhitelistDropdown:Refresh(f98(v670.WhitelistPlayers), true)

      if not table.find(v670.WhitelistPlayers, v670.SelectedPlayer) then
        table.insert(v670.WhitelistPlayers, v670.SelectedPlayer)
      end
    end
  end,
})

v673.whitelist_section:AddButton({
  Name = "Remove player from whitelist",
  Callback = function()
    for v920, v921 in pairs(v670.WhitelistPlayers) do
      if v921 == v670.SelectedPlayer then
        table.remove(v670.WhitelistPlayers, v920)
        break
      end
    end

    v675.WhitelistDropdown:Refresh(v670.WhitelistPlayers, true)
  end,
})

v673.whitelist_section:AddButton({
  Name = "Remove all players from whitelist",
  Callback = function()
    v670.WhitelistPlayers = {}
    v675.WhitelistDropdown:Refresh(v670.WhitelistPlayers, true)
  end,
})

v673.config_section = v668.WhitelistTab:AddSection({ Name = "Configuration", Side = "Left" })

v673.config_section:AddDropdown({
  Name = "Config list",
  Default = "",
  Options = f94(),
  Flag = "config_dropdown",
  Callback = function(value186) v670.ConfigName = value186 end,
})

v673.config_section:AddTextbox({
  Name = "Config name",
  Default = "",
  TextDisappear = false,
  Callback = function(value187)
    local v922 = f1
    local gsub7 = value187.gsub
    v922("\185", 837930975622)
    v670.ConfigName = gsub7(value187, " ", "_")
  end,
})

v673.config_section:AddButton({
  Name = "Load config",
  Callback = function() LoadConfig(v670.ConfigName, false) end,
})

v673.config_section:AddButton({
  Name = "Save config",
  DoubleTap = true,
  TapDelay = 0.8,
  Callback = function() SaveConfig(v670.ConfigName) end,
})

v673.config_section:AddButton({
  Name = "Refresh config list",
  Callback = function() v664.Flags.config_dropdown:Refresh(f94(), true) end,
})

do
  v673.config_section:AddButton({
    Name = "Autoload config",
    Callback = function()
      task.spawn(function()
        writefile(
          "m1kp/autoload/autoload.m1kp",
          v663.Http:JSONEncode("m1kp/config/" .. v670.ConfigName .. ".m1kp")
        )

        v677.AutoloadLabel:Set("Autoload config: " .. readfile("m1kp/autoload/autoload.m1kp"):gsub(
          "m1kp/config/", ""
        ):gsub(
          ".m1kp", ""
        ))
      end)
    end,
  })

  task.wait()
  local m1kp4 = isfolder("m1kp")
  local gsub8

  if m1kp4 and isfolder("m1kp/autoload") and isfile("m1kp/autoload/autoload.m1kp") then
    gsub8 = readfile("m1kp/autoload/autoload.m1kp"):gsub("m1kp/config/", ""):gsub(".m1kp", "")
  else
    gsub8 = "nil"
  end

  v677.AutoloadLabel = v673.config_section:AddLabel("Autoload config: " .. gsub8)

  v668.VisualTab = theWorstWindow:MakeTab({
    Name = "Visual",
    Icon = "eye",
    PremiumOnly = false,
  })
end

v673.cam_section = v668.VisualTab:AddSection({ Name = "Camera", Side = "Left" })

v673.cam_section:AddDropdown({
  Name = "Shaders",
  Default = "",
  Options = { "Old", "Purple New", "Fullbright New", "Desert New" },
  Flag = "shader_dropdown",
  Callback = function(value188)
    v670.Shader = value188

    if v671.ShaderEn then
      makeSky(v670.Shader)
    else
      for _, v923 in pairs(lighting:GetChildren()) do
        v923:Destroy()
      end

      lighting.Brightness = 2
      lighting.ExposureCompensation = 0
      lighting.ClockTime = 14
      lighting.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
      lighting.ColorShift_Top = Color3.fromRGB(0, 0, 0)
      lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
      lighting.FogColor = Color3.fromRGB(192, 192, 192)
      lighting.FogEnd = 100000
      lighting.FogStart = 0
      lighting.ShadowSoftness = 0
      lighting.Ambient = Color3.fromRGB(120, 120, 120)
    end
  end,
})

v673.cam_section:AddToggle({
  Name = "Shaders",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "shader_toggle",
  Callback = function(value189)
    v671.ShaderEn = value189

    if v671.ShaderEn then
      makeSky(v670.Shader)
    else
      for _, v924 in pairs(lighting:GetChildren()) do
        v924:Destroy()
      end

      lighting.Brightness = 2
      lighting.ExposureCompensation = 0
      lighting.ClockTime = 14
      lighting.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
      lighting.ColorShift_Top = Color3.fromRGB(0, 0, 0)
      lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
      lighting.FogColor = Color3.fromRGB(192, 192, 192)
      lighting.FogEnd = 100000
      lighting.FogStart = 0
      lighting.ShadowSoftness = 0
      lighting.Ambient = Color3.fromRGB(120, 120, 120)
    end
  end,
})

v673.cam_section:AddToggle({
  Name = "Disable blur",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "antiblur_toggle",
  Callback = function(value190) v667.Cam.Blur.Enabled = not value190 end,
})

v673.cam_section:AddToggle({
  Name = "Change FOV",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "fov_toggle",
  Callback = function(value191)
    v671.FOVEn = value191
    v667.Cam.FieldOfView = v671.FOVEn and v670.FOV or 70
  end,
})

v676.fov_slider = v673.cam_section:AddSlider({
  Name = "FOV",
  Min = 1,
  Max = 120,
  Color = Color3.fromRGB(70, 70, 70),
  ValueName = "",
  Increment = 1,
  Default = v670.FOV,
  Flag = "fov_slider",
  Callback = function(value192)
    v670.FOV = v671.FOVEn and value192 or 70
    local fov = v670.FOV
    v663.TweenS:Create(v667.Cam, TweenInfo.new(0.3), { FieldOfView = fov }):Play()
  end,
})

v670.ThirdPersonOldValue = v664.Flags.thirdperson_toggle.Value

v672.zoomIn = v673.cam_section:AddBind({
  Name = "Mouse zoom toggle",
  Default = "",
  Hold = false,
  Flag = "zoom_in_bind",
  Callback = function()
    v671.MouseZoomEn = not v671.MouseZoomEn
    local zero, v925, v926, vector4, vector5, cframe23

    if v671.MouseZoomEn then
      v670.ThirdPersonOldValue = v664.Flags.thirdperson_toggle.Value
      v670.OldFOV = v670.FOV

      localPlayer.CameraMaxZoomDistance = 0.5
      v674.thirdp_toggle:Set(false)
      task.wait(0.2)
      zero = Vector2.zero

      v678.mousezoom_conn = v663.UIS.InputChanged:Connect(function(input2)
        if not workspace:FindFirstChild("GrabParts") and v670.FOV < 121 and v670.FOV > 0 then
          if input2.UserInputType == Enum.UserInputType.MouseWheel and input2.Position.Z > 0 then
            v670.FOV = v670.FOV - 3.5
          elseif input2.UserInputType == Enum.UserInputType.MouseWheel
            and input2.Position.Z < 0 then
            v670.FOV = v670.FOV + 3.5
          end

          if v670.FOV > 50 then
            v670.Sensivity = 0.4
            v670.Lerp = 0.2
          elseif 30 > v670.FOV and v670.FOV < 50 then
            v670.Sensivity = 0.1
            v670.Lerp = 0.1
          elseif 5 > v670.FOV and v670.FOV < 30 then
            v670.Sensivity = 0.05
            v670.Lerp = 0.05
          elseif v670.FOV < 5 then
            v670.Sensivity = 0.01
            v670.Lerp = 0.01
          end

          v676.fov_slider:Set(v670.FOV)
        end

        if input2.UserInputType == Enum.UserInputType.MouseMovement then
          zero = Vector2.new(input2.Delta.X, input2.Delta.Y)
        end
      end)

      v925 = nil
      v926 = getHumanoidRootPart(getCharacter(localPlayer))
      v667.Cam.CameraType = Enum.CameraType.Scriptable
      v663.UIS.MouseBehavior = Enum.MouseBehavior.LockCenter
      local cframe24 = v667.Cam.CFrame
      local lookVector = cframe24.LookVector
      local angle = math.atan2(-lookVector.X, -lookVector.Z)
      local v927 = math.asin(lookVector.Y)
      vector4 = Vector2.new(math.deg(angle), math.deg(v927))
      vector5 = Vector2.new(math.deg(angle), math.deg(v927))
      cframe23 = cframe24

      v678.camerasmoth = v663.RunS.RenderStepped:Connect(function()
        vector4 = Vector2.new(vector4.X - zero.X * v670.Sensivity, math.clamp(
          vector4.Y - zero.Y * v670.Sensivity, -v670.Max, v670.Max
        ))

        zero = Vector2.zero

        vector5 = Vector2.new(
          vector5.X + (vector4.X - vector5.X) * v670.Lerp,
          vector5.Y + (vector4.Y - vector5.Y) * v670.Lerp
        )

        v925 = CFrame.new(v926.Position + v670.Offset)
          * CFrame.Angles(0, math.rad(vector5.X), 0)
          * CFrame.Angles(math.rad(vector5.Y), 0, 0)

        v667.Cam.CFrame = cframe23 and cframe23:Lerp(v925, v670.Lerp) or v925
        cframe23 = v667.Cam.CFrame
      end)
    else
      v667.Cam.CameraType = Enum.CameraType.Custom
      v674.thirdp_toggle:Set(v670.ThirdPersonOldValue)

      v678.mousezoom_conn:Disconnect()
      v678.mousezoom_conn = nil
      v678.camerasmoth:Disconnect()
      v678.camerasmoth = nil

      v670.FOV = v670.OldFOV
      v676.fov_slider:Set(v670.OldFOV)
    end
  end,
})

v673.esp_section = v668.VisualTab:AddSection({ Name = "ESP", Side = "Right" })

v673.esp_section:AddToggle({
  Name = "Players",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "espplr_toggle",
  Callback = function(value193)
    v671.ESPPlayersEn = value193

    if v671.ESPPlayersEn then
      for _, value194 in ipairs(v663.Players:GetPlayers()) do
        v670.PlayersESP[#v670.PlayersESP + 1] = value194
        local character81 = getCharacter(value194)

        if character81 then
          getHumanoidRootPart(character81)
        end

        if character81 then
          makeTextLabel2(
            value194, "| " .. value194.Name .. " (" .. value194.DisplayName .. ") |"
          )
        end
      end
    else
      for _, value195 in ipairs(v670.PlayersESP) do
        if value195.Character then
          for _, v928 in pairs(value195.Character:GetDescendants()) do
            if v928.Name:match("ESP") then
              v928:Destroy()
            end
          end
        end
      end
    end
  end,
})

v673.esp_section:AddToggle({
  Name = "PlayerCharacterLocationDetector",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "esppcld_toggle",
  Callback = function(value196)
    v671.PCLDEspEn = value196

    if v671.PCLDEspEn then
      v670.PCLDs = {}

      for _, v929 in pairs(workspace:GetChildren()) do
        if v929.Name:match("PCLD") or v929.Name == "PlayerCharacterLocationDetector" then
          v670.PCLDs[#v670.PCLDs + 1] = v929
        end
      end

      for _, v930 in pairs(v670.PCLDs) do
        local esp = Instance.new("BoxHandleAdornment")
        esp.Name = "ESP"
        esp.Parent = v930
        esp.Adornee = v930
        esp.AlwaysOnTop = true
        esp.ZIndex = 0
        esp.Size = v930.Size
        esp.Transparency = 0.8
        esp.Color = BrickColor.new("Light grey metallic")

        local espGUI2 = Instance.new("BillboardGui")
        espGUI2.Adornee = v930
        espGUI2.Size = UDim2.new(0, 100, 0, 25)
        espGUI2.StudsOffset = Vector3.new(0, 0, 0)
        espGUI2.AlwaysOnTop = true
        espGUI2.LightInfluence = 0
        espGUI2.Parent = v930
        espGUI2.Name = "ESP_GUI"

        local espNAME2 = Instance.new("TextLabel")
        espNAME2.Size = UDim2.new(1, 0, 1, 0)
        espNAME2.BackgroundTransparency = 1
        espNAME2.Text = v930.Name
        espNAME2.TextColor3 = Color3.new(1, 1, 1)
        espNAME2.TextStrokeColor3 = Color3.new(0, 0, 0)
        espNAME2.TextStrokeTransparency = 0.5
        espNAME2.Font = Enum.Font.GothamBold
        espNAME2.TextSize = 8
        espNAME2.Parent = espGUI2
        espNAME2.Name = "ESP_NAME"
      end
    else
      for _, v931 in pairs(v670.PCLDs) do
        for _, v932 in pairs(v931:GetChildren()) do
          if v932.Name == "ESP" or v932.Name == "ESP_GUI" or v932.Name == "ESP_NAME" then
            v932:Destroy()
          end
        end
      end
    end
  end,
})

v673.aim_section = v668.VisualTab:AddSection({ Name = "Aim", Side = "Right" })

v673.aim_section:AddToggle({
  Name = "Trigger bot",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "triggerbot_toggle",
  Callback = function(value197)
    v671.TriggerEn = value197
    local flag18 = true
    local v933 = 20

    pcall(function()
      if v663.ReplicadedS.GamepassEvents.CheckForGamepass:InvokeServer(20837132) then
        v933 = 29.3
      end
    end)

    local v934, f137

    if v671.TriggerEn then
      v678.NotifierConn = v663.ReplicadedS.GamepassEvents.FurtherReachBoughtNotifier.OnClientEvent:Connect(function()
        v933 = 30
      end)

      function f137()
        local character82 = getCharacter(localPlayer)
        local v935 = character82 and getHumanoidRootPart(character82)

        if not character82 or not v935 then
          return nil
        end

        if workspace:FindFirstChild("GrabParts") then
          return nil
        end

        local position4 = v667.Cam.CFrame.Position
        local lookVector2 = v667.Cam.CFrame.LookVector

        local raycastParams = RaycastParams.new()
        raycastParams.FilterDescendantsInstances = { character82, workspace.Terrain }
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude

        local raycast = workspace:Raycast(position4, lookVector2 * 1000, raycastParams) or workspace:Raycast(
          position4, (lookVector2 - Vector3.new(0, 0.1, 0)).Unit * 1000, raycastParams
        ) or workspace:Raycast(
          position4, (lookVector2 + Vector3.new(0, 0.1, 0)).Unit * 1000, raycastParams
        )

        if not raycast then
          return nil
        end

        local instance43 = raycast.Instance
        local parent16 = instance43.Parent

        if not parent16 or not parent16:FindFirstChild("Humanoid") then
          parent16 = instance43:FindFirstAncestorWhichIsA("Model")

          if not parent16 or not parent16:FindFirstChild("Humanoid")
            or parent16.Humanoid.Health <= 0 then
            return nil
          end
        elseif parent16.Humanoid.Health <= 0 then
          return nil
        end

        if parent16 == character82 then
          return nil
        end

        local humanoidRootPart34 = parent16:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart34 then
          return nil
        elseif getMagnitude(v935, humanoidRootPart34) > v933 then
          return nil
        end

        if getMagnitude(instance43, humanoidRootPart34) > 10 then
          return nil
        end

        return parent16
      end

      v678.RenderConn = v663.RunS.RenderStepped:Connect(function()
        if not v671.TriggerEn or not flag18 or v663.UIS:GetFocusedTextBox() ~= nil then
          return
        end

        local v936 = f137()

        if v936 then
          v934 = v936
        end

        if v934 then
          if getCharacter(localPlayer) and hrp then
            local humanoidRootPart35 = getHumanoidRootPart(v934)

            if humanoidRootPart35 and getMagnitude(hrp, humanoidRootPart35) <= v933 then
              v936 = v934
            else
              v934 = nil
            end
          end
        end

        if v936 then
          flag18 = false

          task.spawn(function()
            task.wait(0.0002)
            local count15 = 0

            if workspace:FindFirstChild("GrabParts") then
            end

            local v937

            repeat
              task.wait(0.01)
              count15 = count15 + 1
              v937 = not workspace:FindFirstChild("GrabParts") or count15 > 20
            until v937

            task.wait(0.3 + count15 * 0.005)
            flag18 = true
            v934 = nil
          end)
        end
      end)
    else
      if v678.RenderConn then
        v678.RenderConn:Disconnect()
      end

      if v678.EventConn then
        v678.EventConn:Disconnect()
      end

      if v678.NotifierConn then
        v678.NotifierConn:Disconnect()
      end
    end
  end,
})

v672.ToggleTriggerbot = v673.aim_section:AddBind({
  Name = "Toggle trigger bot",
  Default = "",
  Hold = false,
  Flag = "toggletrigger_bind",
  Callback = function()
    v664.Flags.triggerbot_toggle:Set(not v664.Flags.triggerbot_toggle.Value)
    makeSound("96867813755421")
    f92("Trigger bot " .. (v671.TriggerEn and "enabled" or "disabled"), "TriggerBot", 5)
  end,
})

task.wait()

v668.AdminTab = theWorstWindow:MakeTab({
  Name = "Admin panel",
  Icon = "crown",
  PremiumOnly = false,
})

v673.admin_toggle_section = v668.AdminTab:AddSection({ Name = "Toggle", Side = "Right" })

v673.admin_toggle_section:AddToggle({
  Name = "Commands",
  Default = false,
  Color = Color3.fromRGB(40, 40, 40),
  Flag = "cmd_toggle",
  Callback = function(value198)
    pcall(function() cmd_conn:Disconnect() end)
    v671.CMDEn = value198
    local textBox

    if v671.CMDEn then
      textBox = v663.CoreGui.ExperienceChat.appLayout.chatInputBar.Background.Container.TextContainer.TextBoxContainer.TextBox

      v678.cmd_conn = textBox.FocusLost:Connect(function(p350)
        if v671.CMDEn and p350 then
          f136(textBox.Text)
        end

        task.wait(1)
      end)
    end
  end,
})

v673.admin_prefix_section = v668.AdminTab:AddSection({ Name = "Commands", Side = "Left" })

v673.admin_prefix_section:AddTextbox({
  Name = "Prefix",
  Default = "!",
  TextDisappear = false,
  Callback = function(value199) v670.Prefix = value199 end,
})

v673.admin_prefix_section:AddDropdown({
  Name = "Commands list",
  Default = "",
  Options = {
    "kill - kill a player", "bring (br) - not blob bring", "lbbring (lbb) - left blob bring",
    "rbbring (rbb) - right blob bring", "dbbring (dbb) - dual blob bring",
    "settarget (st) - set target player", "tp - teleport to the player",
    "iy - load infinite yield", "rj - rejoin", "reveal - reveal users",
    "white (wh) - whitelist a player", "inputlag (il) - input lag player",
    "inputlagkill (ilk) - input kill player",
  },
  Callback = function(value200) print("Just a list") end,
})

task.wait()

v668.UISettingsTab = theWorstWindow:MakeTab({
  Name = "UI Settings",
  Icon = "cog",
  PremiumOnly = false,
})

v673.window_color_settings = v668.UISettingsTab:AddSection({
  Name = "Window color",
  Side = "Left",
})

v673.window_color_settings:AddColorpicker({
  Name = "UI color",
  Default = Color3.fromRGB(100, 100, 100),
  Flag = "uicolor_colorpicker",
  Callback = function(value201)
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetColor(value201)
    theWorstWindow:SetThemeColor("Default", "Main", value201)
  end,
})

v673.window_color_settings:AddButton({
  Name = "Reset UI color",
  DoubleTap = false,
  Callback = function()
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetColor(Color3.fromRGB(100, 100, 100))
    v664.Flags.uicolor_colorpicker:Set(Color3.fromRGB(100, 100, 100))
  end,
})

v673.window_color_settings:AddColorpicker({
  Name = "Elements color",
  Default = Color3.fromRGB(80, 80, 80),
  Flag = "elements_colorpicker",
  Callback = function(value202)
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "Elements", value202)

    for _, value203 in next, v664.UIElements do
      value203:SetColor(value202)
    end
  end,
})

v673.window_color_settings:AddButton({
  Name = "Reset elements color",
  DoubleTap = false,
  Callback = function()
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "Elements", Color3.fromRGB(80, 80, 80))
    v664.Flags.elements_colorpicker:Set(Color3.fromRGB(80, 80, 80))
  end,
})

v673.window_color_settings:AddColorpicker({
  Name = "Stroke color",
  Default = Color3.fromRGB(100, 100, 100),
  Flag = "stroke_colorpicker",
  Callback = function(value204)
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "Stroke", value204)
    theWorstWindow:SetStrokeColor(value204)

    for _, value205 in next, v664.UIElements do
      value205:SetStrokeColor(value204)
    end
  end,
})

v673.window_color_settings:AddButton({
  Name = "Reset stroke color",
  DoubleTap = false,
  Callback = function()
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "Stroke", Color3.fromRGB(80, 80, 80))
    v664.Flags.stroke_colorpicker:Set(Color3.fromRGB(80, 80, 80))
  end,
})

v673.window_color_settings:AddColorpicker({
  Name = "Text color",
  Default = Color3.fromRGB(240, 240, 240),
  Flag = "text_colorpicker",
  Callback = function(value206)
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "Text", value206)
    theWorstWindow:SetTextColor(value206)
    theWorstWindow:SetIconColor(value206)

    for _, value207 in next, v664.UIElements do
      value207:SetTextColor(value206)
    end
  end,
})

v673.window_color_settings:AddButton({
  Name = "Reset text color",
  DoubleTap = false,
  Callback = function()
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "Text", Color3.fromRGB(240, 240, 240))
    v664.Flags.text_colorpicker:Set(Color3.fromRGB(240, 240, 240))
  end,
})

v673.window_transparency_settings = v668.UISettingsTab:AddSection({
  Name = "Window Transparency",
  Side = "Left",
})

v673.window_transparency_settings:AddSlider({
  Name = "UI Transparency",
  Default = 0.3,
  Min = 0,
  Max = 1,
  Increment = 0.01,
  ValueName = "Transparency",
  Flag = "uitransparency_slider",
  Callback = function(value208)
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "MainTransparency", value208)
    theWorstWindow:SetTransparency(value208)
  end,
})

v673.window_transparency_settings:AddButton({
  Name = "Reset Transparency",
  DoubleTap = false,
  Callback = function()
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "MainTransparency", 0.35)
    v664.Flags.uitransparency_slider:Set(0.35)
  end,
})

v673.window_transparency_settings:AddSlider({
  Name = "Elements Transparency",
  Default = 0.5,
  Min = 0,
  Max = 1,
  Increment = 0.01,
  ValueName = "Transparency",
  Flag = "elements_slider",
  Callback = function(value209)
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "ElementsTransparency", value209)

    for _, value210 in next, v664.UIElements do
      value210:SetTransparency(value209)
    end
  end,
})

v673.window_transparency_settings:AddButton({
  Name = "Reset Elements Transparency",
  DoubleTap = false,
  Callback = function()
    if not getgenv().LoadedM1KP then
      return
    end

    theWorstWindow:SetThemeColor("Default", "ElementsTransparency", 0.5)
    v664.Flags.elements_slider:Set(0.5)
  end,
})

v673.config_uisettings = v668.UISettingsTab:AddSection({ Name = "Save themes", Side = "Right" })

v673.config_uisettings:AddDropdown({
  Name = "theme list",
  Default = "",
  Options = f106(),
  Flag = "theme_dropdown",
  Callback = function(value211) v670.ThemeName = value211 end,
})

v673.config_uisettings:AddTextbox({
  Name = "theme name",
  Default = "",
  TextDisappear = false,
  Callback = function(value212)
    local v938 = f1
    local gsub9 = value212.gsub
    v938("\228", 23565021440733)
    v670.ThemeName = gsub9(value212, " ", "_")
  end,
})

v673.config_uisettings:AddButton({
  Name = "Load theme",
  Callback = function() LoadTheme(v670.ThemeName, false) end,
})

v673.config_uisettings:AddButton({
  Name = "Save theme",
  DoubleTap = true,
  TapDelay = 0.8,
  Callback = function() SaveTheme(v670.ThemeName) end,
})

do
  v673.config_uisettings:AddButton({
    Name = "Refresh themes list",
    Callback = function() v664.Flags.theme_dropdown:Refresh(f106(), true) end,
  })

  v673.config_uisettings:AddButton({
    Name = "Autoload theme",
    Callback = function()
      task.spawn(function()
        writefile(
          "m1kp/autoload/autoload_theme.m1kp",
          v663.Http:JSONEncode("m1kp/themes/" .. v670.ThemeName .. ".m1kp")
        )

        v677.AutoloadLabel:Set("Autoload theme: " .. readfile("m1kp/autoload/autoload_theme.m1kp"):gsub(
          "m1kp/themes/", ""
        ):gsub(
          ".m1kp", ""
        ))
      end)
    end,
  })

  task.wait()
  local m1kp5 = isfolder("m1kp")
  local gsub10

  if m1kp5 and isfolder("m1kp/autoload") and isfile("m1kp/autoload/autoload_theme.m1kp") then
    gsub10 = readfile("m1kp/autoload/autoload_theme.m1kp"):gsub("m1kp/themes/", ""):gsub(
      ".m1kp", ""
    )
  else
    gsub10 = "nil"
  end

  v677.AutoloadLabel = v673.config_uisettings:AddLabel("Autoload theme: " .. gsub10)
end

task.spawn(function() LoadConfig("autoload", true) end)

task.spawn(function()
  local m1kpCacheSimpleTpToHousesScriptLua

  if not loaded_teleporter then
    if not isfile("m1kp/cache/simple_tp_to_houses_script.lua") then
      writefile(
        "m1kp/cache/simple_tp_to_houses_script.lua",
        (game:HttpGet("https://raw.githubusercontent.com/m1kp0/FTAP/refs/heads/main/simple_teleport_to_all_houses.lua"))
      )

      m1kpCacheSimpleTpToHousesScriptLua = readfile("m1kp/cache/simple_tp_to_houses_script.lua")
    else
      m1kpCacheSimpleTpToHousesScriptLua = readfile("m1kp/cache/simple_tp_to_houses_script.lua")
    end

    loadstring(m1kpCacheSimpleTpToHousesScriptLua)()
  end

  getgenv().loaded_teleporter = true
end)

v678.PlayerAddedConn = v663.Players.PlayerAdded:Connect(function(player3)
  v675.blob_list_dropdown:Refresh(getPlayersList(), true)
  v675.whitelist_dropdown:Refresh(getPlayersList(), true)
  v675.target_list_dropdown:Refresh(getPlayersList(), true)

  if v671.ESPPlayersEn then
    task.spawn(function()
      repeat
        task.wait()
      until player3.Character

      task.wait(0.1)
      makeTextLabel2(player3, "| " .. player3.Name .. " (" .. player3.DisplayName .. ") |")

      player3.CharacterAdded:Connect(function()
        if v671.ESPPlayersEn then
          makeTextLabel2(
            player3, "| " .. player3.Name .. " (" .. player3.DisplayName .. ") |"
          )
        end
      end)
    end)
  end

  local v939 = player3.Name .. " (" .. player3.DisplayName .. ")"

  if f122(player3) then
    v939 = player3.Name .. " (" .. player3.DisplayName .. ") [[FRIEND]]"
  end

  if table.find(v670.BlobmanPlayers, v939) or table.find(v670.TargetPlayers, v939) then
    v663.ChatS.TextChannels.RBXGeneral:DisplaySystemMessage("Your target "
      .. player3.DisplayName
      .. ' <font color="rgb(0, 255, 0)"><b>has joined</b></font> the experience!')
  end

  workspace:FindFirstChild(player3.Name .. "SpawnedInToys").ChildAdded:Connect(function(child4)
    local food = v671.LagAllFood and (child4.Name:match("Food") or child4.Name:match("Cup"))
    local v940, waitForChild15

    if food then
      v940 = getCharacter(localPlayer)
      local waitForChild16 = child4:WaitForChild("HoldPart", 3)

      local waitForChild17 = waitForChild16
        and waitForChild16:WaitForChild("RigidConstraint", 3)

      local waitForChild18 = waitForChild16
        and waitForChild16:WaitForChild("HoldItemRemoteFunction", 3)

      waitForChild15 = waitForChild16
        and waitForChild16:WaitForChild("DropItemRemoteFunction", 3)

      if waitForChild16 and waitForChild18 and waitForChild15 and v940 then
        while waitForChild17.Attachment1 == nil
          or waitForChild17.Attachment1 ~= nil
            and waitForChild17.Attachment1.Parent.Parent.Name ~= localPlayer.Name do
          task.spawn(function() waitForChild18:InvokeServer(child4, v940) end)
          task.wait()
        end

        task.wait(0.01)

        for i122 = 1, 2 do
          task.spawn(function()
            pcall(function()
              waitForChild15:InvokeServer(child4, v670.VectorZero, v670.VectorZero)
            end)
          end)
        end

        child4.Name = "Lagged" .. child4.Name
      end
    end
  end)
end)

v670.Holes = 0

v678.PlayerRemovingConn = v663.Players.PlayerRemoving:Connect(function(player4)
  v675.blob_list_dropdown:Refresh(getPlayersList(), true)
  v675.whitelist_dropdown:Refresh(getPlayersList(), true)
  v675.target_list_dropdown:Refresh(getPlayersList(), true)

  local v941 = player4.Name .. " (" .. player4.DisplayName .. ")"

  if f122(player4) then
    v941 = player4.Name .. " (" .. player4.DisplayName .. ") [[FRIEND]]"
  end

  if table.find(v670.BlobmanPlayers, v941) or table.find(v670.TargetPlayers, v941) then
    v663.ChatS.TextChannels.RBXGeneral:DisplaySystemMessage("Your target "
      .. player4.DisplayName
      .. ' <font color="rgb(0, 0, 200)"><b>has left</b></font> the experience')
  end

  if v670.Holes >= 1 then
    v670.Holes = v670.Holes - 1
    v670.Kicks = v670.Kicks + 1

    v677.BlobmanKicksLabel:Set("Kicks: " .. v670.Kicks)
    local v942 = player4.DisplayName .. " (" .. player4.Name .. ")"

    if v671.KickNotifyEn then
      makeSound("96867813755421")
      f92("Kicked player " .. v670.Kicks, v942, 5)
    end

    local text35 = string.format(
      "```%s (%s)\nКикнул %s (%s)\nВсего киков: %s```",
      localPlayer.DisplayName, localPlayer.Name, player4.DisplayName, player4.Name, v670.Kicks
    )

    SendMsg(FromBase64(v667.WebhookKick), false, text35)
    task.wait(0.1)
  end
end)

v671.RealHandMode = false

v678.WorkspaceChildAddedConn = workspace.ChildAdded:Connect(function(child5)
  local part17

  if child5.Name == "GrabParts" then
    v671.RealHandMode = false
    pcall(function() v671.hand_moders_conn:Disconnect() end)
    v671.RealHandMode = false

    local character83 = getCharacter(localPlayer)
    character83:FindFirstChild("Right Arm").LocalTransparencyModifier = 1

    getCharacter(localPlayer).CamPart.Attachment.Position = Vector3.new(0, -2, -1)

    if v671.HandModeEn then
      v671.RealHandMode = true
      local character84 = getCharacter(localPlayer)
      local v943 = character84 and getHumanoidRootPart(character84)
      local rightArm = character84 and character84:FindFirstChild("Right Arm")

      v671.hand_moders_conn = v663.RunS.RenderStepped:Connect(function()
        rightArm.Transparency = 0.15
        rightArm.LocalTransparencyModifier = 0.15
      end)

      while v671.RealHandMode and task.wait() do
        character84.CamPart.Attachment.CFrame = CFrame.new(0, 0, 0)

        character84.CamPart.Attachment.WorldCFrame = rightArm.CFrame * CFrame.new(0, -1, 0)
          - v943.Velocity / 100
      end
    end

    if v671.BasketballSilentAimEn then
      part17 = child5.GrabPart.WeldConstraint.Part1

      v671.parent_changed = child5:GetPropertyChangedSignal("Parent"):Connect(function()
        if v671.BasketballSilentAimEn and not child5.Parent
          and v663.UIS:GetLastInputType() == v669.mouse2 then
          local v944 = f104():GetChildren()[2].CFrame * CFrame.new(0, 10, 3)
          makeLinearVelocity2("BasketballVelocity", v944.Position, part17, 0.05)

          while getMagnitude(part17, v944) > 2.5 do
            task.wait()
          end

          part17.Velocity = Vector3.zero

          v671.parent_changed:Disconnect()
          v671.parent_changed = nil
        end
      end)
    end
  end

  if child5.Name:match("PlayerCharacterLocationDetector") or child5.Name:match("PCLD") then
    v670.PCLDs[#v670.PCLDs + 1] = child5

    if v671.PCLDEspEn then
      local esp2 = Instance.new("BoxHandleAdornment")
      esp2.Name = "ESP"
      esp2.Parent = child5
      esp2.Adornee = child5
      esp2.AlwaysOnTop = true
      esp2.ZIndex = 0
      esp2.Size = child5.Size
      esp2.Transparency = 0.8
      esp2.Color = BrickColor.new("Light grey metallic")

      local espGUI3 = Instance.new("BillboardGui")
      espGUI3.Adornee = child5
      espGUI3.Size = UDim2.new(0, 100, 0, 25)
      espGUI3.StudsOffset = Vector3.new(0, 0, 0)
      espGUI3.AlwaysOnTop = true
      espGUI3.LightInfluence = 0
      espGUI3.Parent = child5
      espGUI3.Name = "ESP_GUI"

      local espNAME3 = Instance.new("TextLabel")
      espNAME3.Size = UDim2.new(1, 0, 1, 0)
      espNAME3.BackgroundTransparency = 1
      espNAME3.Text = "PCLD"
      espNAME3.TextColor3 = Color3.new(1, 1, 1)
      espNAME3.TextStrokeColor3 = Color3.new(0, 0, 0)
      espNAME3.TextStrokeTransparency = 0.5
      espNAME3.Font = Enum.Font.GothamBold
      espNAME3.TextSize = 8
      espNAME3.Parent = espGUI3
      espNAME3.Name = "ESP_NAME"
    end

    v670.PCLDs = {}

    for _, v945 in pairs(workspace:GetChildren()) do
      if v945.Name:match("PlayerCharacterLocationDetector") or v945.Name:match("PCLD") then
        v670.PCLDs[#v670.PCLDs + 1] = v945
      end
    end

    task.wait(0.1)
  end

  if child5.Name == "BlackHoleKick" then
    task.wait(2.4)
    v670.Holes = v670.Holes + 1
  end
end)

v678.MyToysChildAddedConn = v667.MyToys.ChildAdded:Connect(function(antiKickShuriken2)
  if v671.AntiKickEn then
    if antiKickShuriken2.Name == "NinjaShuriken"
      and not v667.MyToys:FindFirstChild("AntiKickShuriken") then
      local character85 = getCharacter(localPlayer)
      local instance44 = character85 and getHumanoidRootPart(character85)
      local firePlayerPart2 = instance44 and instance44:FindFirstChild("FirePlayerPart")

      antiKickShuriken2:WaitForChild("SoundPart", 3)
      antiKickShuriken2:WaitForChild("StickyPart", 3)

      local flag19 = false
      antiKickShuriken2.Name = "AntiKickShuriken"

      while v671.AntiKickEn and instance44 ~= nil
        and antiKickShuriken2:FindFirstChild("SoundPart") ~= nil
        and antiKickShuriken2:FindFirstChild("StickyPart") ~= nil do
        if antiKickShuriken2.SoundPart:FindFirstChild("PartOwner") == nil
          or antiKickShuriken2.SoundPart:FindFirstChild("PartOwner")
            and antiKickShuriken2.SoundPart:FindFirstChild("PartOwner").Value
              ~= localPlayer.Name then
          antiKickShuriken2.SoundPart.CanQuery = true
          flag19 = false
          f100(antiKickShuriken2.SoundPart, antiKickShuriken2.SoundPart.CFrame)
          task.wait(0.01)
        elseif antiKickShuriken2:FindFirstChild("StickyPart")
          and antiKickShuriken2:FindFirstChild("StickyPart"):FindFirstChild("StickyWeld")
          and antiKickShuriken2:FindFirstChild("StickyPart"):FindFirstChild("StickyWeld").Part1
            == nil then
          flag19 = false
          local stickyPart = antiKickShuriken2:FindFirstChild("StickyPart")

          v666.StickyPartEvent:FireServer(stickyPart, firePlayerPart2, CFrame.new(0, 0, -0.1)
            * CFrame.Angles(math.rad(90), 0, 0))

          task.wait()
        end

        if antiKickShuriken2:FindFirstChild("SoundPart") and instance44 and antiKickShuriken2
          and getMagnitude(instance44, antiKickShuriken2.SoundPart) > 20 then
          f105(antiKickShuriken2)
          task.wait(0.01)
        end

        if not flag19 then
          for _, value213 in ipairs(antiKickShuriken2:GetChildren()) do
            if (value213:IsA("Part") or value213:IsA("MeshPart"))
              and value213.Name ~= "StickyPart" and value213.Name ~= "SoundPart"
              and value213.Name ~= "Main" then
              value213.CanCollide = false
              value213.Transparency = 0.8
            end

            if value213:IsA("Part") or value213:IsA("MeshPart") then
              value213.CanQuery = false
            end
          end

          flag19 = true
        end

        task.wait()
      end
    end
  end

  if v671.AutoRagdollEn then
    if antiKickShuriken2.Name == "PalletLightBrown"
      and not v667.MyToys:FindFirstChild("RagdollPallet") then
      local soundPart5 = antiKickShuriken2:WaitForChild("SoundPart")
      local main = antiKickShuriken2:WaitForChild("Main")
      local count16 = 0
      antiKickShuriken2.Name = "RagdollPallet"

      while not soundPart5:FindFirstChild("PartOwner") or count16 < 20 do
        f100(soundPart5, soundPart5.CFrame)
        count16 = count16 + 1
        task.wait(0.01)
      end

      local ragdollGrabSpin = Instance.new("AngularVelocity", soundPart5)
      ragdollGrabSpin.Name = "RagdollGrabSpin"
      ragdollGrabSpin.MaxTorque = v670.Inf
      ragdollGrabSpin.AngularVelocity = Vector3.new(5000, 0, 5000)
      ragdollGrabSpin.RelativeTo = Enum.ActuatorRelativeTo.World

      ragdollGrabSpin.Attachment0 = soundPart5:FindFirstChild("Attachment")
        or Instance.new("Attachment", soundPart5)

      local ragdollGrabPosition = Instance.new("BodyPosition", main)
      ragdollGrabPosition.Name = "RagdollGrabPosition"
      ragdollGrabPosition.MaxForce = v670.VectorInf
      ragdollGrabPosition.Position = Vector3.new(0, 10000, 0)
      ragdollGrabPosition.D = 100

      soundPart5.Size = Vector3.new(50, 5, 50)

      for _, v946 in pairs(antiKickShuriken2:GetChildren()) do
        if v946:IsA("BasePart") then
          v946.CanCollide = false
          v946.CanQuery = false
        end

        task.wait(0.01)
      end

      soundPart5.Position = Vector3.new(0, 9500, 0)
    end
  end

  local v947

  if v671.insta_gucci then
    if v671.insta_gucci and antiKickShuriken2.Name == "CreatureBlobman" then
      local humanoidRootPart36 = antiKickShuriken2:WaitForChild("HumanoidRootPart")
      local character86 = getCharacter(localPlayer)

      local v948 = character86
      v948 = character86 and getHumanoid(character86)

      v947 = character86 and getHumanoidRootPart(character86)
      antiKickShuriken2.Name = "GucciBlobman"

      if humanoidRootPart36 then
        task.wait(0.1)
        local cframe25 = v947.CFrame
        antiKickShuriken2:WaitForChild("VehicleSeat", 3):Sit(v948)

        task.spawn(function()
          local v949 = tick() + 3

          while tick() < v949 do
            v666.RagdollEvent:FireServer(v947, 0)
            task.wait()
          end
        end)

        task.wait()

        repeat
          antiKickShuriken2.VehicleSeat:Sit(v948)
          task.wait()
        until antiKickShuriken2.VehicleSeat.Occupant == v948

        task.wait()

        repeat
          v948:ChangeState(Enum.HumanoidStateType.Jumping)
          task.wait()
        until antiKickShuriken2.VehicleSeat.Occupant ~= v948

        local instance45 = Instance.new("BodyPosition", humanoidRootPart36)
        instance45.MaxForce = v670.VectorInf
        instance45.Position = Vector3.new(0, 10000, 0)
        instance45.D = 100

        task.wait()

        v947.CFrame = cframe25
        v947.Velocity = v670.VectorZero
      end
    end
  end

  if v671.HouseRaidEn then
    if antiKickShuriken2.Name == "YouDecoy" then
      makeAngularVelocity(antiKickShuriken2)
    end
  end

  if v671.FlingPlayerEn then
    if antiKickShuriken2.Name == "FoodCakePink" then
      local character87 = getCharacter(localPlayer)

      local v950 = character87
      v950 = character87 and getHumanoidRootPart(character87)

      local soundPart6 = antiKickShuriken2:WaitForChild("SoundPart")
      local hitboxPart = antiKickShuriken2:WaitForChild("HitboxPart")

      while v671.FlingPlayerEn do
        if v950 and hitboxPart:FindFirstChild("PartOwner")
          and hitboxPart:FindFirstChild("PartOwner").Value == localPlayer.Name then
          local bodyPosition6 = soundPart6:FindFirstChild("BodyPosition")

          local instance46 = bodyPosition6
          instance46 = bodyPosition6 or Instance.new("BodyPosition", soundPart6)

          local angularVelocity = soundPart6:FindFirstChild("AngularVelocity")

          local instance47 = angularVelocity
          instance47 = angularVelocity or Instance.new("AngularVelocity", soundPart6)

          instance46.MaxForce = v670.VectorInf
          instance46.P = 100000

          instance47.MaxTorque = v670.Inf
          instance47.AngularVelocity = Vector3.new(9000, 9000, 9000)
          instance47.RelativeTo = Enum.ActuatorRelativeTo.World

          local attachment = soundPart6:FindFirstChild("Attachment")

          local instance48 = attachment
          instance48 = attachment or Instance.new("Attachment", soundPart6)

          local getChildren2 = antiKickShuriken2.GetChildren
          instance47.Attachment0 = instance48

          for _, v951 in pairs(getChildren2(antiKickShuriken2)) do
            if v951:IsA("BasePart") then
              v951.CanCollide = false
            end
          end

          for _, v952 in pairs(v670.TargetPlayers) do
            local character88 = getCharacter((v663.Players:FindFirstChild(v952:split(" ")[1])))

            local v953 = character88
            v953 = character88 and getHumanoidRootPart(character88)

            local v954 = character88
            v954 = character88 and getHead(character88)

            if v953 then
              instance46.Position = v954.Position + Vector3.new(5, 5, 5)
                or Vector3.new(0, 1000, 0)

              task.wait(0.1)

              instance46.Position = v954.Position - Vector3.new(5, 5, 5)
                or Vector3.new(0, 1000, 0)

              task.wait(0.1)

              instance46.Position = v954.Position + Vector3.new(0, 5, 0)
                or Vector3.new(0, 1000, 0)

              task.wait(0.1)

              instance46.Position = v954.Position - Vector3.new(0, 5, 0)
                or Vector3.new(0, 1000, 0)

              task.wait(0.1)

              instance46.Position = v954.Position + Vector3.new(5, 5, 0)
                or Vector3.new(0, 1000, 0)

              task.wait(0.1)

              instance46.Position = v954.Position - Vector3.new(5, 5, 0)
                or Vector3.new(0, 1000, 0)

              task.wait(0.1)

              instance46.Position = v954.Position + Vector3.new(0, 5, 5)
                or Vector3.new(0, 1000, 0)

              task.wait(0.1)

              instance46.Position = v954.Position - Vector3.new(0, 5, 5)
                or Vector3.new(0, 1000, 0)

              task.wait(0.1)
            end
          end
        elseif hitboxPart:FindFirstChild("PartOwner") == nil
          or hitboxPart:FindFirstChild("PartOwner")
            and hitboxPart:FindFirstChild("PartOwner").Value ~= localPlayer.Name then
          if getMagnitude(v950, soundPart6) < 15 then
            f100(hitboxPart, hitboxPart.CFrame)
          else
            f105(antiKickShuriken2)
          end

          task.wait()
        end

        task.wait(0.01)
      end
    end
  end

  local v955

  if v671.tractor_gucci then
    if antiKickShuriken2.Name == "TractorGreen" then
      local soundPart7 = antiKickShuriken2:WaitForChild("SoundPart")
      local character89 = getCharacter(localPlayer)

      local v956 = character89
      v956 = character89 and getHumanoid(character89)

      v955 = character89 and getHumanoidRootPart(character89)

      if soundPart7 then
        task.wait(0.1)
        local cframe26 = v955.CFrame
        antiKickShuriken2:WaitForChild("VehicleSeat", 3):Sit(v956)
        local v957 = antiKickShuriken2:GetChildren()[40]

        task.spawn(function()
          local v958 = tick() + 3

          while tick() < v958 do
            v666.RagdollEvent:FireServer(v955, 0)
            task.wait()
          end
        end)

        task.wait(0.03)

        repeat
          antiKickShuriken2.VehicleSeat:Sit(v956)
          task.wait()
        until antiKickShuriken2.VehicleSeat.Occupant == v956

        task.wait(0.1)

        repeat
          v956:ChangeState(Enum.HumanoidStateType.Jumping)
          task.wait()
        until antiKickShuriken2.VehicleSeat.Occupant ~= v956

        local instance49 = Instance.new("BodyPosition", soundPart7)
        instance49.MaxForce = v670.VectorInf
        instance49.Position = Vector3.new(0, 10000, 0)
        instance49.D = 100

        task.wait()
        v955.CFrame = cframe26
      end
    end
  end
end)

do
  if not v665.ToyDestroyContents then
    warn("[The Worst] ToyDestroyContents missing — skipping menu toy rename hooks")
  else
  v678.MenuChildAddedConn = v665.ToyDestroyContents.ChildAdded:Connect(function(antiKickShuriken3)
    local text36 = ""
    local viewItemButton = antiKickShuriken3.ViewItemButton
    local visible = true

    if v671.AntiKickEn and antiKickShuriken3.Name == "NinjaShuriken"
      and not v665.ToyDestroyContents:FindFirstChild("AntiKickShuriken") then
      antiKickShuriken3.Name = "AntiKickShuriken"
      visible = false
      text36 = "Anti Kick"
    elseif v671.AutoRagdollEn and antiKickShuriken3.Name == "PalletLightBrown"
      and not v665.ToyDestroyContents:FindFirstChild("RagdollPallet") then
      antiKickShuriken3.Name = "RagdollPallet"
      text36 = "Ragdoll Pallet"
      visible = false
    elseif (v671.AntiGucciEn or v671.insta_gucci)
      and antiKickShuriken3.Name == "CreatureBlobman"
      and not v665.ToyDestroyContents:FindFirstChild("GucciBlobman") then
      antiKickShuriken3.Name = "GucciBlobman"
      text36 = "Gucci Blobman"
      visible = false
    elseif v671.HouseRaidEn and antiKickShuriken3.Name == "YouDecoy"
      and not v665.ToyDestroyContents:FindFirstChild("RaidDecoy") then
      antiKickShuriken3.Name = "RaidDecoy"
      text36 = "Raid Houses"
      viewItemButton.ViewportFrame.WorldModel:Destroy()
      visible = false
    elseif v671.FlingPlayerEn and antiKickShuriken3.Name == "FoodCakePink"
      and not v665.ToyDestroyContents:FindFirstChild("FlingCake") then
      antiKickShuriken3.Name = "FlingCake"
      text36 = "Fling Players"
      visible = false
    elseif v671.tractor_gucci and antiKickShuriken3.Name == "TractorGreen"
      and not v665.ToyDestroyContents:FindFirstChild("GucciTractor") then
      antiKickShuriken3.Name = "GucciTractor"
      text36 = "Gucci Tractor"
      visible = false
    elseif v671.AntiInputLagEn and antiKickShuriken3.Name == "FoodHamburger"
      and not v665.ToyDestroyContents:FindFirstChild("AntiInputLag") then
      antiKickShuriken3.Name = "AntiInputLag"
      visible = false
      text36 = "Anti Input"
    elseif v671.RagdollPlayerEn and antiKickShuriken3.Name == "FoodBanana"
      and not v665.ToyDestroyContents:FindFirstChild("RagdollBanana") then
      antiKickShuriken3.Name = "RagdollBanana"
      text36 = "Ragdoll Players"
      visible = false
    end

    viewItemButton.Text = text36
    viewItemButton.TextSize = 24
    viewItemButton.LowResImage.Visible = visible
  end)
  end -- ToyDestroyContents

  for _, v959 in pairs(workspace:GetChildren()) do
    if v959.Name == "PlayerCharacterLocationDetector" or v959.Name:match("PCLD") then
      v670.PCLDs[#v670.PCLDs + 1] = v959
    end
  end

  task.spawn(function()
    while task.wait(0.1) do
      for _, value214 in ipairs(v663.Players:GetPlayers()) do
        task.spawn(function()
          local v960 = value214 and getCharacter(value214)
          local v961 = v960 and getHumanoidRootPart(v960)

          if not v960 and not v961 then
            return
          end

          for _, value215 in ipairs(workspace:GetChildren()) do
            if v961
              and value215.Name == "PlayerCharacterLocationDetector"
              and getMagnitude(v961, value215) <= 1
              and not workspace:FindFirstChild(value214.DisplayName .. " (" .. value214.Name
                .. ") PCLD") then
              if not ((value215.Position - Vector3.new(0, 0, 0)).Magnitude <= 1) then
                value215.Name = value214.DisplayName .. " (" .. value214.Name .. ") PCLD"

                local espGUI4 = value215:FindFirstChild("ESP_GUI")
                  or value215:WaitForChild("ESP_GUI", 1)

                local espNAME4 = espGUI4
                  and (espGUI4:FindFirstChild("ESP_NAME")
                    or espGUI4:WaitForChild("ESP_NAME", 1))

                if espNAME4 then
                  espNAME4.Text = value215.Name
                  task.wait()
                end
              end
            end
          end

          task.wait()
        end)

        task.wait(0.01)
      end
    end
  end)

  for _, v962 in pairs(workspace.PlotItems:GetChildren()) do
    v678.plotchildadded = v962.ChildAdded:Connect(function(antiKickShuriken4)
      if workspace.Plots[v962.Name].PlotSign.ThisPlotsOwners:FindFirstChild("Value")
        and workspace.Plots[v962.Name].PlotSign.ThisPlotsOwners:FindFirstChild("Value").Value
          == localPlayer.Name then
        if v671.AntiKickEn then
          if antiKickShuriken4.Name == "NinjaShuriken"
            and not v962:FindFirstChild("AntiKickShuriken") then
            local character90 = getCharacter(localPlayer)
            local instance50 = character90 and getHumanoidRootPart(character90)
            local firePlayerPart3 = instance50 and instance50:FindFirstChild("FirePlayerPart")

            antiKickShuriken4:WaitForChild("SoundPart")
            antiKickShuriken4:WaitForChild("StickyPart")

            local flag20 = false
            antiKickShuriken4.Name = "AntiKickShuriken"

            while v671.AntiKickEn and instance50 ~= nil
              and antiKickShuriken4:FindFirstChild("SoundPart") ~= nil
              and antiKickShuriken4:FindFirstChild("StickyPart") ~= nil do
              if antiKickShuriken4.SoundPart:FindFirstChild("PartOwner") == nil
                or antiKickShuriken4.SoundPart:FindFirstChild("PartOwner")
                  and antiKickShuriken4.SoundPart:FindFirstChild("PartOwner").Value
                    ~= localPlayer.Name then
                antiKickShuriken4.SoundPart.CanQuery = true
                flag20 = false
                f100(antiKickShuriken4.SoundPart, antiKickShuriken4.SoundPart.CFrame)
                task.wait(0.01)
              elseif antiKickShuriken4:FindFirstChild("StickyPart")
                and antiKickShuriken4:FindFirstChild("StickyPart"):FindFirstChild("StickyWeld")
                and antiKickShuriken4:FindFirstChild("StickyPart"):FindFirstChild("StickyWeld").Part1
                  == nil then
                flag20 = false

                v666.StickyPartEvent:FireServer(antiKickShuriken4:FindFirstChild("StickyPart"), firePlayerPart3, CFrame.new(0, 0, -0.1)
                  * CFrame.Angles(math.rad(90), 0, 0))

                task.wait()
              end

              if instance50 and antiKickShuriken4
                and getMagnitude(instance50, antiKickShuriken4.SoundPart) > 20 then
                f105(antiKickShuriken4)
                task.wait(0.01)
              end

              if not flag20 then
                for _, value216 in ipairs(antiKickShuriken4:GetChildren()) do
                  if (value216:IsA("Part") or value216:IsA("MeshPart"))
                    and value216.Name ~= "StickyPart" and value216.Name ~= "SoundPart"
                    and value216.Name ~= "Main" then
                    value216.CanCollide = false
                    value216.Transparency = 0.8
                  end

                  if value216:IsA("Part") or value216:IsA("MeshPart") then
                    value216.CanQuery = false
                  end
                end

                flag20 = true
              end

              task.wait()
            end
          end
        end
      end
    end)
  end

  for _, value217 in ipairs(v663.Players:GetPlayers()) do
    value217.CharacterAdded:Connect(function()
      if v671.ESPPlayersEn then
        makeTextLabel2(
          value217, "| " .. value217.Name .. " (" .. value217.DisplayName .. ") |"
        )
      end
    end)

    workspace:FindFirstChild(value217.Name .. "SpawnedInToys").ChildAdded:Connect(function(child6)
      local food2 = v671.LagAllFood
        and (child6.Name:match("Food") or child6.Name:match("Cup"))

      local v963, waitForChild19, waitForChild20

      if food2 then
        v963 = getCharacter(localPlayer)
        local waitForChild21 = child6:WaitForChild("HoldPart", 3)

        local waitForChild22 = waitForChild21
          and waitForChild21:WaitForChild("RigidConstraint", 3)

        waitForChild19 = waitForChild21
          and waitForChild21:WaitForChild("HoldItemRemoteFunction", 3)

        waitForChild20 = waitForChild21
          and waitForChild21:WaitForChild("DropItemRemoteFunction", 3)

        if waitForChild21 and waitForChild19 and waitForChild20 and v963 then
          while waitForChild22.Attachment1 == nil
            or waitForChild22.Attachment1 ~= nil
              and waitForChild22.Attachment1.Parent.Parent.Name ~= localPlayer.Name do
            task.spawn(function() waitForChild19:InvokeServer(child6, v963) end)
            task.wait()
          end

          task.wait(0.01)

          for i123 = 1, 2 do
            task.spawn(function()
              pcall(function()
                waitForChild20:InvokeServer(child6, v670.VectorZero, v670.VectorZero)
              end)
            end)
          end

          child6.Name = "Lagged" .. child6.Name
        end
      end
    end)
  end

  local toys, coins, dataPing

  if not getgenv().LoadedM1KP then
    local tweenFrame = localPlayer.PlayerGui.GameCorrectionsGui.TweenFrame
    tweenFrame.BackgroundTransparency = 1
    tweenFrame.NonsenseGrab.BackgroundTransparency = 0.8
    tweenFrame.Flying.BackgroundTransparency = 0.7
    tweenFrame.Flying.BackgroundColor3 = Color3.fromRGB(255, 0, 0)

    v667.Menu.TabBar.BackgroundTransparency = 0.5

    local tabContents = v667.Menu.TabContents
    tabContents.BackgroundTransparency = 1

    local v964 = tabContents.Settings
    v964.BackgroundTransparency = 1
    v964.Contents.BackgroundTransparency = 0.5
    v964.Title.BackgroundTransparency = 0.3
    v964.Title.Position = UDim2.new(0.505, 0, 0, 0)
    v964.Title.Size = UDim2.new(1.01, 0, 0.1, 0)
    v964.Contents.MaterialsFrame.Frame.BackgroundTransparency = 1

    local lineColorsNumbers = v964.Contents.LineFrame.LineColorsNumbers
    lineColorsNumbers.HSV.H.TextBox.BackgroundTransparency = 0.5
    lineColorsNumbers.HSV.S.TextBox.BackgroundTransparency = 0.5
    lineColorsNumbers.HSV.V.TextBox.BackgroundTransparency = 0.5
    lineColorsNumbers.RGB.R.TextBox.BackgroundTransparency = 0.5
    lineColorsNumbers.RGB.G.TextBox.BackgroundTransparency = 0.5
    lineColorsNumbers.RGB.B.TextBox.BackgroundTransparency = 0.5

    local shop = tabContents.Shop
    shop.Contents.BackgroundTransparency = 0.5
    shop.Title.BackgroundTransparency = 0.3
    shop.Title.Position = UDim2.new(0.505, 0, 0, 0)
    shop.Title.Size = UDim2.new(1.01, 0, 0.1, 0)

    local toyDestroy = tabContents.ToyDestroy
    toyDestroy.Contents.BackgroundTransparency = 0.5
    toyDestroy.Title.BackgroundTransparency = 0.3
    toyDestroy.Title.Position = UDim2.new(0.505, 0, 0, 0)
    toyDestroy.Title.Size = UDim2.new(1.01, 0, 0.1, 0)
    toyDestroy.MeterFrame.BackgroundTransparency = 0.5
    toyDestroy.MeterFrame.Meter.BackgroundTransparency = 0.7
    toyDestroy.DropShadow:Destroy()

    local toyShop = tabContents.ToyShop
    toyShop.Contents.BackgroundTransparency = 0.5
    toyShop.Title.BackgroundTransparency = 0.3
    toyShop.Title.Position = UDim2.new(0.505, 0, 0, 0)
    toyShop.Title.Size = UDim2.new(1.01, 0, 0.1, 0)
    toyShop.SortingTabs.BackgroundTransparency = 0.5
    toyShop.SortingTabs.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

    toys = tabContents.Toys
    toys.Contents.BackgroundTransparency = 0.5
    toys.Title.BackgroundTransparency = 0.3
    toys.Title.Position = UDim2.new(0.505, 0, 0, 0)
    toys.Title.Size = UDim2.new(1.01, 0, 0.1, 0)
    toys.SortingTabs.BackgroundTransparency = 0.5
    toys.SortingTabs.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    toys.FavoritesFrame.BackgroundTransparency = 1
    toys.MeterFrame.BackgroundTransparency = 0.5
    toys.MeterFrame.Meter.BackgroundTransparency = 0.7
    toys.DropShadow:Destroy()
    toys.DropShadow:Destroy()

    localPlayer.PlayerGui.MenuGui.TopRight.CoinsFrame.BackgroundTransparency = 0.5

    coins = localPlayer.PlayerGui.MenuGui.TopRight.CoinsFrame.CoinsDisplay.Coins
    coins.TextTransparency = 1
    coins.Size = UDim2.new(0, 0, 0, 0)

    localPlayer.PlayerGui.MenuGui.TopRight.CoinsFrame.CoinsDisplay.CoinImage:Destroy()

    localPlayer.PlayerGui.MenuGui.TopRight.CoinsFrame.CoinsDisplay.Size = UDim2.new(
      0.9, 0, 1, 0
    )

    local m1kpCoinsLabel = coins:Clone()
    m1kpCoinsLabel.Parent = localPlayer.PlayerGui.MenuGui.TopRight.CoinsFrame.CoinsDisplay
    m1kpCoinsLabel.Name = "m1kp_coins_label"
    m1kpCoinsLabel.TextTransparency = 0
    m1kpCoinsLabel.Position = UDim2.new(1, 10, 0, 4)
    m1kpCoinsLabel.Size = UDim2.new(0, 0, 1, 0)

    for _, v965 in pairs(shop.ShopInfoFrameHolder:GetChildren()) do
      if v965:IsA("Frame") then
        v965.BackgroundTransparency = 0.5
        v965.PassBackButton.BackgroundTransparency = 0.5
        v965.PassBuyButton.BackgroundTransparency = 0.5
      end
    end

    for _, v966 in pairs(v667.Menu.TabBar.Tabs:GetChildren()) do
      if v966:IsA("ImageButton") then
        v966.UICorner.CornerRadius = UDim.new(0.2, 0)
      end
    end

    task.spawn(function()
      while task.wait(0.1) do
        toys.Contents.BackgroundTransparency = 0.5
      end
    end)

    dataPing = statsService.Network.ServerStatsItem["Data Ping"]

    v663.RunS.RenderStepped:Connect(function(delta2)
      v670.Ping = dataPing:GetValueString(math.round(2 / delta2)):split(" ")[1]
    end)

    task.spawn(function()
      while task.wait(1) do
        localPlayer.PlayerGui.MenuGui.TopRight.CoinsFrame.CoinsDisplay.m1kp_coins_label.Text = "Coins: "
          .. coins.Text .. "\nFPS: " .. math.round(1 / v663.RunS.RenderStepped:Wait())
          .. "\nPing: " .. math.round(tonumber(v670.Ping))
      end
    end)
  end

  if isfile("m1kp/autoload/autoload.m1kp") then
    print("autoloaded config: " .. readfile("m1kp/autoload/autoload.m1kp"))
  end

  if isfile("m1kp/autoload/autoload_theme.m1kp") then
    print("autoloaded theme: " .. readfile("m1kp/autoload/autoload_theme.m1kp"))
  end

  print("m1kp loaded: " .. f109(tick() - v655) .. "s")
  getgenv().LoadedM1KP = true
end

do
  pcall(function()
    local betterOrion2 = coreGui:FindFirstChild("BetterOrion") or coreGui:WaitForChild("BetterOrion", 5)
    if betterOrion2 then
      betterOrion2.Enabled = true
      for _, ch in ipairs(betterOrion2:GetChildren()) do
        if ch:IsA("GuiObject") then
          ch.Visible = true
        end
      end
    end
  end)

  print("[The Worst] fully loaded — UI should be visible (Toggle key: Tab)")
  pcall(makeSound, "6647897822")
  pcall(f92, "The Worst", "Loaded successfully: " .. tostring(f109(tick() - v655)) .. " seconds", 3)
end
