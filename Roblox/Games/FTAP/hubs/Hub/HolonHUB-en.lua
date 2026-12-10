local players = game:GetService("Players")
local coreGui = game:GetService("CoreGui")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local workspace = game:GetService("Workspace")
local debris = game:GetService("Debris")
local httpService = game:GetService("HttpService")
local tweenService = game:GetService("TweenService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local contextActionService = game:GetService("ContextActionService")
local textChatService = game:GetService("TextChatService")
local lighting = game:GetService("Lighting")
local Name = {}
local var = 0
local var2 = 2
local tbl = {}

for i = 1, 256 do
  Name[i] = i
end

while true do
  local remove = table.remove(Name, (math.random(1, #Name)))
  tbl[remove] = string.char(remove - 1)

  if #Name == 0 then
    break
  end
end

local tbl2 = {}

local function fn_()
  if #tbl2 == 0 then
    var = (var * 169 + 24120936731025) % 35184372088832

    while true do
      var2 = var2 * 54 % 257

      if var2 ~= 1 then
        break
      end
    end

    local var3 = var2 % 32
    local val = math.floor(var / 2 ^ (13 - (var2 - var3) / 32)) % 4294967296 / 2 ^ var3
    local val2 = math.floor(val % 1 * 4294967296) + math.floor(val)
    local var4 = val2 % 65536
    local val3 = (val2 - var4) / 65536
    local var5 = var4 % 256
    local var6 = val3 % 256
    tbl2 = { var5, (var4 - var5) / 256, var6, (val3 - var6) / 256 }
  end

  return table.remove(tbl2)
end

local __index = {}
local setmetatable_ = setmetatable({}, { __index = __index, __metatable = nil })

local function parent17_(arg, parent17)
  if not (__index[parent17]) then
    tbl2 = {}
    var = parent17 % 35184372088832
    var2 = parent17 % 255 + 2
    local count_ = string.len(arg)
    __index[parent17] = ""
    local var7 = 38

    for j = 1, count_ do
      var7 = (string.byte(arg, j) + fn_() + var7) % 256
      __index[parent17] = __index[parent17] .. tbl[var7 + 1]
    end
  end

  return parent17
end

local httpRequest = syn and syn.request or http and http.request or http_request
  or fluxus and fluxus.request or request

local grabEvents = replicatedStorage:WaitForChild("GrabEvents")
local setNetworkOwner = grabEvents:WaitForChild("SetNetworkOwner")
local localPlayer = players.LocalPlayer
local currentCamera = workspace.CurrentCamera

local function fn_2(DetailTab2)
  DetailTab2:AddButton({
    Name = "🇯🇵JP版コピー&起動",
    Callback = function()
      setclipboard("loadstring(game:HttpGet(\"https://raw.githubusercontent.com/hololove1021/HolonHUB/refs/heads/main/language/hub-jp.lua\"))()")

      task.spawn(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/hololove1021/HolonHUB/refs/heads/main/language/hub-jp.lua"))()
      end)
    end,
  })

  DetailTab2:AddButton({
    Name = "TikTok",
    Callback = function()
      setclipboard("https://www.tiktok.com/@holon_calm")
      OrionLib:MakeNotification({ Name = "Link", Content = "Copied TikTok link", Time = 3 })
    end,
  })

  DetailTab2:AddButton({
    Name = "Discord",
    Callback = function()
      setclipboard("https://discord.gg/EHBXqgZZYN")

      OrionLib:MakeNotification({
        Name = "Link",
        Content = "Copied Discord invite link",
        Time = 3,
      })
    end,
  })

  DetailTab2:AddButton({
    Name = "YouTube",
    Callback = function()
      setclipboard("https://www.youtube.com/@Holoncalm")
      OrionLib:MakeNotification({ Name = "Link", Content = "Copied YouTube link", Time = 3 })
    end,
  })

  DetailTab2:AddLabel("Author: " .. AuthorName)
  DetailTab2:AddLabel("Roblox ID: " .. RobloxID)
end

AuthorName = "holon_calm"

local function encodeJson(user, msg, mode_, target)
  if DiscordWebhookURL == "" or DiscordWebhookURL:find("YOUR_WEBHOOK") then
    return
  end

  if mode_ == "Global" then
    return
  end

  task.spawn(function()
    local ok, result = pcall(function()
      local payload = {
        user = user,
        msg = msg,
        mode = mode_ or "Global",
        serverId = tostring(game.JobId),
        target = target or "",
      }

      if httpRequest then
        return httpRequest({
          Url = DiscordWebhookURL,
          Method = "POST",
          Headers = { ["Content-Type"] = "application/json" },
          Body = httpService:JSONEncode(payload),
        })
      end

      return httpService:PostAsync(DiscordWebhookURL, httpService:JSONEncode(payload))
    end)

    if not ok then
      warn("Holon HUB Chat Send Error: " .. tostring(result))
    end
  end)
end

RobloxID = "najayou777"
DetailIcon = "rbxassetid://7733964719"
OrionLib = nil
UIElements = {}
targetMainName = localPlayer.Name
targetSubName = localPlayer.Name
superStrengthEnabled = false

local function fn_3()
  local name = localPlayer.Name
  local findFirstChild = workspace:FindFirstChild(name .. "SpawnedInToys")

  if findFirstChild then
    local musicKeyboard = findFirstChild:FindFirstChild("MusicKeyboard")

    if musicKeyboard then
      return musicKeyboard
    end
  end

  local plots = workspace:FindFirstChild("Plots")
  local plotItems = workspace:FindFirstChild("PlotItems")

  if plots and plotItems then
    for _, child in ipairs(plots:GetChildren()) do
      local plotSign = child:FindFirstChild("PlotSign")

      local thisPlotsOwners = plotSign
        and (plotSign:FindFirstChild("ThisPlotsOwners") or plotSign:FindFirstChild("Owner"))

      if thisPlotsOwners then
        local instance_ = thisPlotsOwners:FindFirstChild("Value") or thisPlotsOwners
        local data = instance_:FindFirstChild("Data") or instance_

        if data:IsA("StringValue") and data.Value == name then
          local findFirstChild2 = plotItems:FindFirstChild(child.Name)

          if findFirstChild2 then
            local musicKeyboard = findFirstChild2:FindFirstChild("MusicKeyboard")

            if musicKeyboard then
              return musicKeyboard
            end
          end

          local build = child:FindFirstChild("Build")

          local musicKeyboard = build
          musicKeyboard = build and build:FindFirstChild("MusicKeyboard")

          if musicKeyboard then
            return musicKeyboard
          end
        end
      end
    end
  end

  for _, child_ in ipairs(workspace:GetChildren()) do
    if child_.Name == "MusicKeyboard" and child_:IsA("Model") then
      local owner = child_:FindFirstChild("Owner")

      local partOwner = owner
      partOwner = owner or child_:FindFirstChild("PartOwner")

      if partOwner and partOwner:IsA("StringValue") and partOwner.Value == name then
        return child_
      end
    end
  end

  return nil
end

strengthValue = 400
deathGrabEnabled = false
noclipGrabEnabled = false
perspectiveGrabEnabled = false
perspectiveSpeed = 50
invisibleLineEnabled = false
IncreaseLineExtend = 3
chatEntries = {}
allChatData = {}
isGlobalChatOn = false

local function checkIntegrity()
  local findFirstChild

  if not UIElements.ChatLogPara then
    return
  else
    local name = localPlayer.Name
    local tbl3 = {}

    local var8 = ("<font color=\"rgb(100, 100, 100)\">━━━━━━━━━━━━━━━━━━━━━━━━</font>\n"
        .. "<b>【Mode: <font color=\"rgb(255, 255, 255)\">"
        .. (selectedChatMode == "Server" and "Server" or "Private") .. "</font>】</b>\n")
      .. "<font color=\"rgb(100, 100, 100)\">━━━━━━━━━━━━━━━━━━━━━━━━</font>\n\n"

    for _, item in ipairs(allChatData) do
      local failed = false
      local mode = item.mode or "Global"

      if selectedChatMode == "Server" then
        if mode == "Server" and item.serverId == tostring(game.JobId) then
          failed = true
        end
      elseif selectedChatMode == "Private" then
        if mode == "Private" then
          local user = item.user

          local username = user
          username = user or item.username or ""

          if username:find("@" .. name) and item.target == selectedChatTarget
            or item.target == name and username:find("@" .. selectedChatTarget) then
            failed = true
          end
        end
      end

      if failed then
        table.insert(tbl3, item)
      end
    end

    local var9 = var8
    local count = #tbl3
    v310 = math.max(1, #tbl3 - 50) - 1

    for k = math.max(1, #tbl3 - 50), count do
      local content_ = tbl3[k]
      local user = content_.user or content_.username or content_.Name or "Player"
      local msg = content_.msg

      local content = msg
      content = msg or content_.content or ""

      local str = "rgb(255, 255, 255)"

      if user:find("najayou777") or user:find("najryou777") then
        str = "rgb(255, 215, 0)"
      elseif user:find("@" .. name) then
        str = "rgb(85, 170, 255)"
      end

      var9 = var9 .. string.format([[
<font color="%s">[%s]</font> <font color="%s"><b>%s</b></font>: <font color="%s">%s</font>

]], "rgb(150, 150, 150)", content_.time or "??:??", str, user, "rgb(220, 220, 220)", content)
    end

    findFirstChild = nil

    if UIElements.ChatLogPara.Instance then
      findFirstChild = UIElements.ChatLogPara.Instance:FindFirstChild("Scroll", true)
    end

    if findFirstChild then
      task.spawn(function()
        task.wait(0.05)
        findFirstChild.CanvasPosition = Vector2.new(0, 99999)
      end)
    end

    if #tbl3 == 0 then
      var9 = var9 .. [[
No messages available to display
]]
    end

    UIElements.ChatLogPara:Set(var9)
    return
  end
end

DiscordWebhookURL = "https://script.google.com/macros/s/AKfycbyIvL6_iSp77HH25mvWT8PTcpcAieVhkc0vmf6p_5crcpHTwbc7B_3LKdP4gQdgL4O_/exec"
selectedChatMode = "Server"
selectedChatTarget = ""
chatNotifyEnabled = true
chatTickerEnabled = false
chatTickerQueue = {}
seenChatMessageKeys = {}
hasInitializedChatHistory = false

local function fn_4(item)
  return table.concat({
    tostring(item.time or ""), tostring(item.user or item.username or item.Name or ""),
    tostring(item.msg or item.content or ""), tostring(item.mode or "Global"),
    tostring(item.serverId or ""), tostring(item.target or ""),
  }, "|")
end

HolonLastChatHistoryPayload = HolonLastChatHistoryPayload or nil

local function fn_5(item)
  local name = localPlayer.Name
  local mode = item.mode or "Global"

  if selectedChatMode == "Server" then
    return mode == "Server" and item.serverId == tostring(game.JobId)
  elseif selectedChatMode == "Private" then
    if mode ~= "Private" then
      return false
    else
      local user = item.user or item.username or ""

      return user:find("@" .. name) and item.target == selectedChatTarget
        or item.target == name and user:find("@" .. selectedChatTarget)
    end
  else
    return false
  end
end

function formatChatTickerMessage(item)
  local user = item.user or item.username or item.Name or "Player"
  local gsub = tostring(item.msg or item.content or ""):gsub("[%c\r\n]+", " ")

  if #gsub > 80 then
    gsub = gsub:sub(1, 80) .. "..."
  end

  return string.format("%s : %s", user, gsub)
end

function enqueueChatTickerEntry(item)
  if not (not item or not fn_5(item)) then
    local formatChatTickerMessage_ = formatChatTickerMessage(item)

    if formatChatTickerMessage_ == "" then
      return
    end

    table.insert(chatTickerQueue, formatChatTickerMessage_)
  end
end

function getLatestChatTickerMessage()
  for m = #allChatData, 1, -1 do
    local item = allChatData[m]

    if fn_5(item) then
      return formatChatTickerMessage(item)
    end
  end

  return nil
end

local function fn_6(items)
  if not chatNotifyEnabled or not OrionLib then
    for _, item in ipairs(items) do
      enqueueChatTickerEntry(item)
    end

    return
  end

  for _, item in ipairs(items) do
    enqueueChatTickerEntry(item)
    local user = item.user or item.username or item.Name or "Player"
    local str2 = tostring(item.msg or item.content or "")

    if not user:find("@" .. localPlayer.Name, 1, true) and fn_5(item) then
      OrionLib:MakeNotification({
        Name = "New Chat",
        Content = user .. ": " .. str2:sub(1, 80),
        Time = 4,
      })
    end
  end
end

local function checkHttpService()
  local yourWEBHOOK = DiscordWebhookURL == "" or DiscordWebhookURL:find("YOUR_WEBHOOK")
  local json

  if not yourWEBHOOK then
    local var10

    var10, json = pcall(function()
      if httpRequest then
        return httpRequest({ Url = DiscordWebhookURL .. "?action=getHistory", Method = "GET" }).Body
      end

      return httpService:GetAsync(DiscordWebhookURL .. "?action=getHistory")
    end)

    if var10 and type(json) == "string" and json ~= "" then
      if json == HolonLastChatHistoryPayload then
        return
      end

      local ok, result = pcall(function() return httpService:JSONDecode(json) end)

      if ok and type(result) == "table" then
        HolonLastChatHistoryPayload = json
        local items = {}

        for _, item in ipairs(result) do
          local var11 = fn_4(item)

          if not seenChatMessageKeys[var11] then
            seenChatMessageKeys[var11] = true

            if hasInitializedChatHistory then
              table.insert(items, item)
            end
          end
        end

        if not hasInitializedChatHistory then
          hasInitializedChatHistory = true
        elseif #items > 0 then
          fn_6(items)
        end

        allChatData = result
        checkIntegrity()
      end

      return
    end
  end
end

local pianoEnabled = false
local pianoFollowEnabled = true
local enabled = false
local flag = false
local tbl4 = {}
local holonPianoUI = nil

local function fn_7()
  local parent = holonPianoUI and holonPianoUI.Parent
  local instance, instance2

  if not parent then
    holonPianoUI = Instance.new("ScreenGui")
    holonPianoUI.Name = "HolonPianoUI"
    holonPianoUI.Parent = coreGui
    holonPianoUI.Enabled = enabled
    holonPianoUI.ZIndexBehavior = Enum.ZIndexBehavior.Global
    holonPianoUI.DisplayOrder = 100
    holonPianoUI.ResetOnSpawn = false

    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 1)
    frame.Position = UDim2.new(0.5, 0, 0.95, 0)
    frame.Size = UDim2.new(0, 500, 0, 140)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.BackgroundTransparency = 0.3
    frame.Parent = holonPianoUI

    local instance3 = Instance.new("TextButton", frame)
    instance3.Size = UDim2.new(0, 20, 0, 20)
    instance3.Position = UDim2.new(1, -25, 0, 5)
    instance3.Text = "X"
    instance3.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    instance3.TextColor3 = Color3.new(1, 1, 1)

    instance3.MouseButton1Click:Connect(function()
      stopSong()
      enabled = false
      holonPianoUI.Enabled = false

      if UIElements.PianoManualUIToggle then
        UIElements.PianoManualUIToggle:Set(false)
      end
    end)

    local instance4 = Instance.new("Frame", frame)
    instance4.Size = UDim2.new(1, -40, 0, 25)
    instance4.Position = UDim2.new(0, 10, 0, 5)
    instance4.BackgroundTransparency = 1

    instance = Instance.new("TextButton", instance4)
    instance.Size = UDim2.new(0, 50, 1, 0)
    instance.Text = "Record"
    instance.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    instance.TextColor3 = Color3.new(1, 1, 1)

    instance.MouseButton1Click:Connect(function()
      flag = not flag

      if flag then
        tbl4 = {}
        tick()
        instance.Text = "Stop"
        OrionLib:MakeNotification({ Name = "Record", Content = "Recording started", Time = 2 })
      else
        instance.Text = "Record"
        OrionLib:MakeNotification({ Name = "Record", Content = "Recording stopped", Time = 2 })
      end
    end)

    instance2 = Instance.new("TextBox", instance4)
    instance2.Size = UDim2.new(0, 120, 1, 0)
    instance2.Position = UDim2.new(0, 60, 0, 0)
    instance2.PlaceholderText = "File Name"
    instance2.Text = ""
    instance2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    instance2.TextColor3 = Color3.new(1, 1, 1)

    local instance5 = Instance.new("TextButton", instance4)
    instance5.Size = UDim2.new(0, 50, 1, 0)
    instance5.Position = UDim2.new(0, 190, 0, 0)
    instance5.Text = "Save"
    instance5.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
    instance5.TextColor3 = Color3.new(1, 1, 1)

    instance5.MouseButton1Click:Connect(function()
      if _G.HolonSaveRecording then
        _G.HolonSaveRecording(instance2.Text)
      end
    end)

    local instance6 = Instance.new("Frame", frame)
    instance6.Size = UDim2.new(1, 0, 1, -35)
    instance6.Position = UDim2.new(0, 0, 0, 35)
    instance6.BackgroundTransparency = 1

    local instance7 = Instance.new("Frame", instance6)
    instance7.Size = UDim2.new(1, 0, 1, 0)
    instance7.BackgroundTransparency = 1

    local instance8 = Instance.new("UIListLayout", instance7)
    instance8.FillDirection = Enum.FillDirection.Horizontal
    instance8.SortOrder = Enum.SortOrder.LayoutOrder

    local instance9 = Instance.new("Frame", instance6)
    instance9.Size = UDim2.new(1, 0, 0.6, 0)
    instance9.BackgroundTransparency = 1
    instance9.ZIndex = 2

    local items = {
      "Key1C", "Key1D", "Key1E", "Key1F", "Key1G", "Key1A", "Key1B", "Key2C", "Key2D", "Key2E",
      "Key2F", "Key2G", "Key2A", "Key2B", "Key3C",
    }

    local config = {
      Key1C = "Key1Csharp",
      Key1D = "Key1Dsharp",
      Key1F = "Key1Fsharp",
      Key1G = "Key1Gsharp",
      Key1A = "Key1Asharp",
      Key2C = "Key2Csharp",
      Key2D = "Key2Dsharp",
      Key2F = "Key2Fsharp",
      Key2G = "Key2Gsharp",
      Key2A = "Key2Asharp",
    }

    local Size = 1 / #items

    for _, item in ipairs(items) do
      local Name2 = item

      local instance10 = Instance.new("TextButton", instance7)
      instance10.Name = Name2
      instance10.Size = UDim2.new(Size, -1, 1, 0)
      instance10.BackgroundColor3 = Color3.new(1, 1, 1)
      instance10.BorderColor3 = Color3.new(0, 0, 0)
      instance10.LayoutOrder = _
      instance10.Text = ""
      instance10.MouseButton1Click:Connect(function() task.spawn(pressPianoKey, Name2) end)

      if _G.HolonPianoKeyMapReverse then
        instance10.Text = _G.HolonPianoKeyMapReverse[Name2] or ""
        instance10.TextSize = 14
        instance10.TextColor3 = Color3.new(0, 0, 0)
        instance10.TextYAlignment = Enum.TextYAlignment.Bottom
      end

      if config[Name2] then
        local Name3 = config[Name2]

        local instance11 = Instance.new("TextButton", instance9)
        instance11.Name = Name3
        instance11.AnchorPoint = Vector2.new(0.5, 0)
        instance11.Position = UDim2.new(Size * _, 0, 0, 0)
        instance11.Size = UDim2.new(Size * 0.6, 0, 1, 0)
        instance11.BackgroundColor3 = Color3.new(0, 0, 0)
        instance11.BorderColor3 = Color3.new(0.5, 0.5, 0.5)
        instance11.Text = ""
        instance11.ZIndex = 3
        instance11.MouseButton1Click:Connect(function() task.spawn(pressPianoKey, Name3) end)

        if _G.HolonPianoKeyMapReverse then
          instance11.Text = _G.HolonPianoKeyMapReverse[Name3] or ""
          instance11.TextColor3 = Color3.new(1, 1, 1)
          instance11.TextSize = 12
          instance11.TextYAlignment = Enum.TextYAlignment.Bottom
        end
      end
    end
  end
end

local model_ = nil
local connect = nil
local items = {}

local function checkRunService()
  if not model_ then
    model_ = fn_3()
  end

  if not model_ then
    return
  end

  if connect then
    return
  end

  local findFirstChild = model_:FindFirstChild("Main", true) or model_.PrimaryPart
  local instance, instance13

  if not findFirstChild then
    warn("Holon HUB: PianoのMainパーツが見つかりません")
  else
    print("Holon HUB: Pianoのセットアップを開始:", model_.Name)

    for _, child in ipairs(model_:GetDescendants()) do
      local part = child

      if part:IsA("BasePart") then
        if items[part] == nil then
          items[part] = part.CanCollide
        end

        part.CanCollide = false
        part.CanTouch = false
        part.CanQuery = false
        part.Anchored = false
        part.Massless = true
        part.AssemblyLinearVelocity = Vector3.zero
        part.AssemblyAngularVelocity = Vector3.zero

        pcall(function() part:SetNetworkOwner(localPlayer) end)
      end
    end

    local character = localPlayer.Character

    local humanoidRootPart = character
    humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart then
      local cframe = CFrame.new(0, -1.8, -2.8)
      local cframe2 = CFrame.Angles(0, math.rad(180), 0)
      findFirstChild.CFrame = humanoidRootPart.CFrame * (cframe * cframe2)
    end

    local instance14 = Instance.new("Attachment", findFirstChild)

    instance = Instance.new("AlignPosition", findFirstChild)
    instance.Attachment0 = instance14
    instance.Mode = Enum.PositionAlignmentMode.OneAttachment
    instance.MaxForce = 1000000000
    instance.Responsiveness = 800

    instance13 = Instance.new("AlignOrientation", findFirstChild)
    instance13.Attachment0 = instance14
    instance13.Mode = Enum.OrientationAlignmentMode.OneAttachment
    instance13.MaxTorque = 1000000000
    instance13.Responsiveness = 800

    connect = runService.RenderStepped:Connect(function()
      local character2 = localPlayer.Character
      local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart2 then
        return
      end

      if not model_ or not model_.Parent then
        stopPiano()
      else
        if math.random() < 0.05 then
          pcall(function() findFirstChild:SetNetworkOwner(localPlayer) end)
        end

        local CFrame2 = humanoidRootPart2.CFrame
          * (CFrame.new(0, -1.8, -2.8) * CFrame.Angles(0, math.rad(180), 0))

        instance.Position = CFrame2.Position
        instance13.CFrame = CFrame2
      end
    end)

    print("Holon HUB: Pianoの追従を開始しました")
  end
end

local function fn_8()
  if connect then
    connect:Disconnect()
    connect = nil
  end

  if model_ and model_.Parent then
    local findFirstChild = model_:FindFirstChild("Main", true) or model_.PrimaryPart

    if not findFirstChild then
      return
    end

    for _, child in ipairs(findFirstChild:GetChildren()) do
      if child:IsA("Attachment") or child:IsA("AlignPosition")
        or child:IsA("AlignOrientation") then
        child:Destroy()
      end
    end

    for key, item in pairs(items) do
      if key and key.Parent then
        key.CanCollide = item
      end
    end

    items = {}
    print("Holon HUB: Pianoの追従をStopped")
    return
  end

  for k_, item in pairs(items) do
    if k_ and k_.Parent then
      k_.CanCollide = item
    end
  end

  items = {}
  print("Holon HUB: Pianoの追従をStopped")
end

local flag2 = false

local items5 = {
  ["1"] = "Key1C",
  ["2"] = "Key1D",
  ["3"] = "Key1E",
  ["4"] = "Key1F",
  ["5"] = "Key1G",
  ["6"] = "Key1A",
  ["7"] = "Key1B",
  ["8"] = "Key2C",
  ["9"] = "Key2D",
  ["0"] = "Key2E",
  q = "Key2F",
  w = "Key2G",
  e = "Key2A",
  r = "Key2B",
  t = "Key3C",
  f = "Key1Csharp",
  g = "Key1Dsharp",
  h = "Key1Fsharp",
  j = "Key1Gsharp",
  k = "Key1Asharp",
  l = "Key2Csharp",
  z = "Key2Dsharp",
  x = "Key2Fsharp",
  c = "Key2Gsharp",
  v = "Key2Asharp",
}

_G.HolonPianoKeyMapReverse = {}

for k_2, item in pairs(items5) do
  _G.HolonPianoKeyMapReverse[item] = k_2:upper()
end

local function check()
  return pianoEnabled
end

local function fn_9(key_)
  if not (not check()) then
    local instance = fn_3()

    if instance then
      local findFirstChild = instance:FindFirstChild(key_, true)

      if findFirstChild and findFirstChild:IsA("BasePart") then
        setNetworkOwner:FireServer(findFirstChild, findFirstChild.CFrame)
        task.wait(0.15)
      end

      if flag and check() then
        table.insert(tbl4, { key = key_, time = tick() })
      end
    end
  end
end

local function fn_10()
  flag2 = false
end

local function decodeJson(json)
  local items6

  if not flag2 then
    items6 = nil

    local ok, result = pcall(function()
      if type(json) == "string" then
        return httpService:JSONDecode(json)
      end

      return json
    end)

    if not ok or type(result) ~= "table" then
      warn("JSONデータの読み込みにFailedしました")
      return
    end

    items6 = result
    flag2 = true
    print("演奏を開始します: " .. #items6 .. " 音符")

    task.spawn(function()
      if not model_ then
        model_ = fn_3()
      end

      for _, item in ipairs(items6) do
        if not flag2 then
          break
        else
          local lower_ = tostring(item.key)
          local lower = lower_

          if not string.match(lower_, "^Key") then
            lower = items5[lower_] or lower_
          end

          task.spawn(function() fn_9(lower) end)
          task.wait(item.delay or 0.1)
        end
      end

      flag2 = false
      print("演奏が終了しました")
    end)
  end
end

function _G.HolonSaveRecording(arg2)
  local payload

  if #tbl4 == 0 then
    OrionLib:MakeNotification({ Name = "Save", Content = "No recording data", Time = 3 })
  else
    payload = {}

    for n = 1, #tbl4 do
      local key_2 = tbl4[n]
      local val5 = tbl4[n + 1]
      local delay = 0.1

      if val5 then
        delay = val5.time - key_2.time
      end

      table.insert(payload, { key = key_2.key, delay = delay })
    end

    local str3 = arg2

    if not str3 or str3 == "" then
      local num = 1

      while isfile("FTAP_Notes/Test_" .. num .. ".json") do
        num = num + 1
      end

      str3 = "Test_" .. num
    end

    if not str3:match("%.json$") then
      str3 = str3 .. ".json"
    end

    local ok, result = pcall(function() return httpService:JSONEncode(payload) end)

    if ok then
      writefile("FTAP_Notes/" .. str3, result)
      OrionLib:MakeNotification({ Name = "Save", Content = str3 .. "  saved", Time = 3 })
      flag = false
    else
      warn("JSON Encode Error")
    end
  end
end

local function computeStar()
  local tbl5 = {}

  for i6 = 0, 5 do
    local angle = math.rad(i6 * 144 + 90)
    table.insert(tbl5, Vector2.new(math.cos(angle), math.sin(angle)))
  end

  return tbl5
end

local function computeCircle()
  local tbl6 = {}

  for i7 = 0, 20 do
    local angle = math.rad(i7 * 18)
    table.insert(tbl6, Vector2.new(math.cos(angle), math.sin(angle)))
  end

  return tbl6
end

local function computeMagicCircle()
  local tbl7 = {}

  for i8 = 0, 36 do
    local angle = math.rad(i8 * 10)
    table.insert(tbl7, Vector2.new(math.cos(angle) * 2, math.sin(angle) * 2))
  end

  for i9 = 0, 24 do
    local angle = math.rad(i9 * 15)
    table.insert(tbl7, Vector2.new(math.cos(angle) * 1.5, math.sin(angle) * 1.5))
  end

  for i10 = 0, 18 do
    local angle = math.rad(i10 * 20)
    table.insert(tbl7, Vector2.new(math.cos(angle), math.sin(angle)))
  end

  return tbl7
end

local function computeMagicCircle2()
  local tbl8 = {}

  for i11 = 1, 5 do
    local val6 = 2.5 - i11 * 0.4
    local val7 = 12 + i11 * 4

    for i12 = 0, val7 do
      local angle = math.rad(360 / val7 * i12)
      table.insert(tbl8, Vector2.new(math.cos(angle) * val6, math.sin(angle) * val6))
    end
  end

  return tbl8
end

local config = {
  Alpha = {
    A = {
      Vector2.new(0, 0), Vector2.new(1, 2), Vector2.new(2, 0), Vector2.new(1.5, 1),
      Vector2.new(0.5, 1),
    },
    B = {
      Vector2.new(0, 0), Vector2.new(0, 2), Vector2.new(1.5, 2), Vector2.new(1.5, 1),
      Vector2.new(0, 1), Vector2.new(1.5, 1), Vector2.new(1.5, 0), Vector2.new(0, 0),
    },
    C = { Vector2.new(2, 2), Vector2.new(0, 2), Vector2.new(0, 0), Vector2.new(2, 0) },
    D = {
      Vector2.new(0, 0), Vector2.new(0, 2), Vector2.new(1.5, 1.5), Vector2.new(1.5, 0.5),
      Vector2.new(0, 0),
    },
    E = {
      Vector2.new(2, 2), Vector2.new(0, 2), Vector2.new(0, 1), Vector2.new(1.5, 1),
      Vector2.new(0, 1), Vector2.new(0, 0), Vector2.new(2, 0),
    },
    F = {
      Vector2.new(0, 0), Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(0, 2),
      Vector2.new(0, 1), Vector2.new(1.5, 1),
    },
    G = {
      Vector2.new(2, 2), Vector2.new(0, 2), Vector2.new(0, 0), Vector2.new(2, 0),
      Vector2.new(2, 1), Vector2.new(1, 1),
    },
    H = {
      Vector2.new(0, 2), Vector2.new(0, 0), Vector2.new(0, 1), Vector2.new(2, 1),
      Vector2.new(2, 2), Vector2.new(2, 0),
    },
    I = {
      Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(1, 2), Vector2.new(1, 0),
      Vector2.new(0, 0), Vector2.new(2, 0),
    },
    J = { Vector2.new(0, 0.5), Vector2.new(1, 0), Vector2.new(2, 0.5), Vector2.new(2, 2) },
    K = {
      Vector2.new(0, 2), Vector2.new(0, 0), Vector2.new(0, 1), Vector2.new(2, 2),
      Vector2.new(0, 1), Vector2.new(2, 0),
    },
    L = { Vector2.new(0, 2), Vector2.new(0, 0), Vector2.new(2, 0) },
    M = {
      Vector2.new(0, 0), Vector2.new(0, 2), Vector2.new(1, 1), Vector2.new(2, 2),
      Vector2.new(2, 0),
    },
    N = { Vector2.new(0, 0), Vector2.new(0, 2), Vector2.new(2, 0), Vector2.new(2, 2) },
    O = {
      Vector2.new(0, 0), Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(2, 0),
      Vector2.new(0, 0),
    },
    P = {
      Vector2.new(0, 0), Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(2, 1),
      Vector2.new(0, 1),
    },
    Q = {
      Vector2.new(0, 0), Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(2, 0),
      Vector2.new(0, 0), Vector2.new(1, 0.5), Vector2.new(2, -0.5),
    },
    R = {
      Vector2.new(0, 0), Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(2, 1),
      Vector2.new(0, 1), Vector2.new(2, 0),
    },
    S = {
      Vector2.new(2, 2), Vector2.new(0, 2), Vector2.new(0, 1), Vector2.new(2, 1),
      Vector2.new(2, 0), Vector2.new(0, 0),
    },
    T = { Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(1, 2), Vector2.new(1, 0) },
    U = { Vector2.new(0, 2), Vector2.new(0, 0), Vector2.new(2, 0), Vector2.new(2, 2) },
    V = { Vector2.new(0, 2), Vector2.new(1, 0), Vector2.new(2, 2) },
    W = {
      Vector2.new(0, 2), Vector2.new(0.5, 0), Vector2.new(1, 1), Vector2.new(1.5, 0),
      Vector2.new(2, 2),
    },
    X = {
      Vector2.new(0, 2), Vector2.new(2, 0), Vector2.new(1, 1), Vector2.new(0, 0),
      Vector2.new(2, 2),
    },
    Y = {
      Vector2.new(0, 2), Vector2.new(1, 1), Vector2.new(2, 2), Vector2.new(1, 1),
      Vector2.new(1, 0),
    },
    Z = { Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(0, 0), Vector2.new(2, 0) },
    ["0"] = {
      Vector2.new(0, 0), Vector2.new(2, 0), Vector2.new(2, 2), Vector2.new(0, 2),
      Vector2.new(0, 0), Vector2.new(2, 2),
    },
    ["1"] = { Vector2.new(0.5, 1.5), Vector2.new(1, 2), Vector2.new(1, 0) },
    ["2"] = {
      Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(2, 1), Vector2.new(0, 1),
      Vector2.new(0, 0), Vector2.new(2, 0),
    },
    ["3"] = {
      Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(2, 1), Vector2.new(0.5, 1),
      Vector2.new(2, 1), Vector2.new(2, 0), Vector2.new(0, 0),
    },
    ["4"] = {
      Vector2.new(1.5, 0), Vector2.new(1.5, 2), Vector2.new(0, 0.5), Vector2.new(2, 0.5),
    },
    ["5"] = {
      Vector2.new(2, 2), Vector2.new(0, 2), Vector2.new(0, 1), Vector2.new(2, 1),
      Vector2.new(2, 0), Vector2.new(0, 0),
    },
    ["6"] = {
      Vector2.new(2, 2), Vector2.new(0, 2), Vector2.new(0, 0), Vector2.new(2, 0),
      Vector2.new(2, 1), Vector2.new(0, 1),
    },
    ["7"] = { Vector2.new(0, 2), Vector2.new(2, 2), Vector2.new(0, 0) },
    ["8"] = {
      Vector2.new(1, 1), Vector2.new(2, 2), Vector2.new(0, 2), Vector2.new(2, 0),
      Vector2.new(0, 0), Vector2.new(1, 1),
    },
    ["9"] = {
      Vector2.new(2, 0), Vector2.new(2, 2), Vector2.new(0, 2), Vector2.new(0, 1),
      Vector2.new(2, 1),
    },
    [" "] = { Vector2.new(0, 0), Vector2.new(0, 0) },
  },
  Merkaba = {
    Vector3.new(1, 1, 1), Vector3.new(-1, -1, 1), Vector3.new(-1, 1, -1),
    Vector3.new(1, -1, -1), Vector3.new(1, 1, 1), Vector3.new(-1, -1, -1),
    Vector3.new(1, 1, -1), Vector3.new(1, -1, 1), Vector3.new(-1, 1, 1),
    Vector3.new(-1, -1, -1),
  },
  Star = computeStar(),
  Circle = computeCircle(),
  MagicCircle2 = computeMagicCircle(),
  MagicCircle3 = computeMagicCircle2(),
}

local items7 = {
  Wing = {
    Size = 30,
    Gap = 3,
    Speed = 6,
    Height = 0.5,
    Back = 0,
    Joints = 3,
    V_Angle = 0,
    Tilt = 0,
    Strength = 15,
    RootFixed = true,
    Curve = false,
    CurveAmount = 10,
  },
  Heart = {
    Size = 8,
    Speed = 2,
    Height = 5,
    Back = 2,
  },
  Star = {
    Size = 10,
    Speed = 2,
    Height = 5,
    Back = 0,
  },
  Vortex = {
    Size = 30,
    Speed = 10,
    Height = 20,
    Back = 0,
  },
  Sphere = {
    Size = 30,
    Speed = 30,
    Height = 5,
    Back = 0,
  },
  Rotate = {
    Size = 15,
    Speed = 6,
    Height = 7,
    Back = 0,
    Wave = false,
    WaveSpeed = 2,
    WaveAmp = 2,
    FerrisWheel = false,
  },
  Cat = {
    Size = 26,
    Speed = 30,
    Height = 18,
    Back = 3,
  },
  Pet = {
    Size = 8,
    Speed = 2,
    Height = 4,
    Back = 12,
    Count = 2,
    Joints = 3,
    Gap = 13,
  },
  Text = {
    Size = 10,
    Speed = 5,
    Height = 6,
    Back = 2,
    Content = "HELLO",
    Mirror = false,
  },
  MagicCircle = {
    Size = 12,
    Speed = 2,
    Height = -3,
    Back = 0,
  },
  MagicCircle2 = {
    Size = 15,
    Speed = 1,
    Height = -2,
    Back = 0,
    Layers = 3,
  },
  MagicCircle3 = {
    Size = 20,
    Speed = 0.5,
    Height = 5,
    Back = 0,
    Complexity = 5,
  },
  FloatStone = {
    Size = 10,
    Speed = 2,
    Height = 2,
    Back = 0,
    Chaos = false,
  },
  Merkaba = {
    Size = 8,
    Speed = 2,
    Height = 7,
    Back = 0,
  },
  Cube = {
    Size = 5,
    Speed = 1,
    Height = 5,
    Back = 0,
  },
  Pyramid = {
    Size = 5,
    Speed = 1,
    Height = 5,
    Back = 0,
  },
  MirrorPlayer = {
    Size = 30,
    Speed = 25,
    Height = 15,
    Back = 0,
    Scale = 1,
    EdgeSpacing = 1,
  },
  Beam = {
    Size = 60,
    Speed = 50,
    Height = 0.5,
    Back = 0,
    Count = 8,
  },
  BackGuard = {
    Size = 10,
    Speed = 2,
    Height = 2,
    Back = 15,
  },
  Tornado = {
    Size = 20,
    Speed = 15,
    Height = 0,
    Back = 0,
    Radius = 5,
    TopRadius = 20,
  },
  Gyro = {
    Size = 20,
    Speed = 5,
    Height = 5,
    Back = 0,
    InnerSize = 12,
    CenterType = "Sphere",
  },
  Draw3D = {
    Size = 12,
    Speed = 30,
    Height = 8,
    Back = 0,
    Depth = 18,
    MinDistance = 0.03,
    Wave = 0.4,
    Preview = true,
  },
  Combined = {
    Mode1 = "Wing",
    Mode1Count = 15,
    Mode1Speed = 6,
    Mode1Size = 30,
    Mode1Height = 0,
    Mode1Back = 0,
    Mode1RotX = 0,
    Mode1RotY = -90,
    Mode1RotZ = 0,
    Mode1Item = "Sync with Main",
    Mode2 = "Rotate",
    Mode2Count = 15,
    Mode2Speed = 2,
    Mode2Size = 15,
    Mode2Height = 15,
    Mode2Back = 0,
    Mode2RotX = 0,
    Mode2RotY = -90,
    Mode2RotZ = 0,
    Mode2Item = "Sync with Main",
    Mode3 = "None",
    Mode3Count = 0,
    Mode3Speed = 1,
    Mode3Size = 30,
    Mode3Height = 30,
    Mode3Back = 0,
    Mode3RotX = 0,
    Mode3RotY = 0,
    Mode3RotZ = 0,
    Mode3Item = "Sync with Main",
    Mode4 = "None",
    Mode4Count = 0,
    Mode4Speed = 1,
    Mode4Size = 30,
    Mode4Height = 45,
    Mode4Back = 0,
    Mode4RotX = 0,
    Mode4RotY = 0,
    Mode4RotZ = 0,
    Mode4Item = "Sync with Main",
    Mode5 = "None",
    Mode5Count = 0,
    Mode5Speed = 1,
    Mode5Size = 30,
    Mode5Height = 60,
    Mode5Back = 0,
    Mode5RotX = 0,
    Mode5RotY = 0,
    Mode5RotZ = 0,
    Mode5Item = "Sync with Main",
  },
  AnimSpeed = 1,
  PlotReturn = { Enabled = false, Interval = 30, PlotCFrame = nil },
  GrabMod = {
    Kill = false,
    Noclip = false,
    Spin = false,
    SuperThrow = false,
    ThrowPower = 500,
  },
  Global = {
    MaxToys = 30,
    EffectRotation = Vector3.new(0, 0, 0),
    IndividualRotation = Vector3.new(0, -90, 0),
    MoveDelay = false,
    MoveDelayWeight = 0.05,
  },
}

local function fn_11(items8)
  local tbl9 = {}

  for k_3, item in pairs(items8) do
    tbl9[k_3] = type(item) == "table" and fn_11(item) or item
  end

  return tbl9
end

local selectedItemName = "All Toys"
local items9 = {}
local payload = fn_11(items7)
local useOtherToys = false
local failed = false
local currentMode = "Wing"
local combinedActive = false
local followMethod = "Player"

local g = _G

g.HolonFollowMethodAliases = _G.HolonFollowMethodAliases or {
  player = {
    Player = true,
    Player = true,
    Jugador = true,
    Joueur = true,
    ["اللاعب"] = true,
    ["প্লেয়ার"] = true,
    Spieler = true,
    ["플레이어"] = true,
    ["Игрок"] = true,
    Oyuncu = true,
  },
  fixed = {
    Fixed = true,
    Fixed = true,
    Fijo = true,
    Fixe = true,
    ["ثابت"] = true,
    ["স্থির"] = true,
    Fixiert = true,
    ["고정"] = true,
    ["Фиксированный"] = true,
    Sabit = true,
  },
  look = {
    ["Look Direction"] = true,
    ["Look Direction"] = true,
    ["Direccion de mirada"] = true,
    ["Direction du regard"] = true,
    ["اتجاه النظر"] = true,
    ["দৃষ্টির সামনে"] = true,
    Blickrichtung = true,
    ["시선 방향"] = true,
    ["По направлению взгляда"] = true,
    ["Bakis yonu"] = true,
  },
}

local g2 = _G

g2.HolonAllToysSelectionAliases = _G.HolonAllToysSelectionAliases or {
  ["All Toys"] = true,
  ["All Toys"] = true,
  ["Todos los juguetes"] = true,
  ["Tous les jouets"] = true,
  ["Alle Spielzeuge"] = true,
  ["كل الألعاب"] = true,
  ["সব খেলনা"] = true,
  ["모든 장난감"] = true,
  ["Все игрушки"] = true,
  ["Tum oyuncaklar"] = true,
}

local g3 = _G

g3.HolonSyncWithMainSelectionAliases = _G.HolonSyncWithMainSelectionAliases or {
  ["Sync with Main"] = true,
  ["Sync with Main"] = true,
  ["Sincronizar con principal"] = true,
  ["Synchroniser avec le principal"] = true,
  ["Mit Hauptziel synchronisieren"] = true,
  ["مزامنة مع الرئيسي"] = true,
  ["মূলと同期"] = true,
  ["মূলের সাথে সিঙ্ক"] = true,
  ["메인과 동기화"] = true,
  ["Синхронизировать с основной"] = true,
  ["Ana ile senkronize"] = true,
  ["Startと同期"] = true,
}

local g4 = _G

g4.HolonGetNormalizedFollowMethod = _G.HolonGetNormalizedFollowMethod or function(HolonGetNormalizedFollowMethod)
  local HolonGetNormalizedFollowMethod2 = tostring(HolonGetNormalizedFollowMethod or "")

  if _G.HolonFollowMethodAliases.look[HolonGetNormalizedFollowMethod2] then
    return "look"
  end

  if _G.HolonFollowMethodAliases.fixed[HolonGetNormalizedFollowMethod2] then
    return "fixed"
  end

  return "player"
end

local g5 = _G

g5.HolonIsAllToysSelection = _G.HolonIsAllToysSelection or function(HolonIsAllToysSelection)
  return _G.HolonAllToysSelectionAliases[tostring(HolonIsAllToysSelection or "")] == true
end

local g6 = _G

g6.HolonIsSyncWithMainSelection = _G.HolonIsSyncWithMainSelection or function(HolonIsSyncWithMainSelection)
  return _G.HolonSyncWithMainSelectionAliases[tostring(HolonIsSyncWithMainSelection or "")] == true
end

local g7 = _G

g7.HolonMirrorPlayerCache = _G.HolonMirrorPlayerCache or {
  R6 = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" },
  R15 = {
    "Head", "UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand",
    "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
    "RightUpperLeg", "RightLowerLeg", "RightFoot",
  },
}

local findFirstChild = localPlayer
local findFirstChild8 = localPlayer
local autoWidth = true
local items10 = {}
local vector = Vector3.new(0, 0, 0)
local lowLatencyMode = false
local items11 = {}
local flag3 = false
local trackTarget = false
local trackingSpeed = 16
local flag4 = false
local flight = false
local touchEnabled = userInputService.TouchEnabled

local Parent = {
  Strokes = {},
  SegmentLengths = {},
  TotalLength = 0,
  OverlayGui = nil,
  PreviewFolder = nil,
  PreviewParts = {},
  PreviewConnection = nil,
  InputConnections = {},
  IsCaptureArmed = false,
  IsStrokeActive = false,
  ActiveInput = nil,
  LastStrokePosition = nil,
  ActiveInputType = nil,
  CurrentStrokeIndex = nil,
  LastCommittedScreenPosition = nil,
  Canvas = nil,
  CanvasGuide = nil,
  CanvasDots = {},
  CanvasLines = {},
}

function getDraw3DTargetRoot()
  local character = findFirstChild and findFirstChild.Character
  return character and character:FindFirstChild("HumanoidRootPart") or nil
end

function getDraw3DBaseCFrame()
  local draw3DTargetRoot = getDraw3DTargetRoot()

  if draw3DTargetRoot then
    return draw3DTargetRoot.CFrame * CFrame.new(0, 0, -math.max(4, payload.Draw3D.Depth or 18))
  end

  return CFrame.new()
end

function rebuildDraw3DLengths()
  local total = 0
  Parent.SegmentLengths = {}

  for _, item in ipairs(Parent.Strokes) do
    for i13 = 2, #item do
      local magnitude = (item[i13] - item[i13 - 1]).Magnitude

      Parent.SegmentLengths[#Parent.SegmentLengths + 1] = {
        StrokeIndex = _,
        SegmentIndex = i13 - 1,
        StartDistance = total,
        EndDistance = total + magnitude,
      }

      total = total + magnitude
    end
  end

  Parent.TotalLength = total
end

function getDraw3DPointCount()
  local total = 0

  for _, item in ipairs(Parent.Strokes) do
    total = total + #item
  end

  return total
end

function sampleDraw3DPath(arg3)
  if #Parent.Strokes == 0 then
    return Vector3.zero
  elseif Parent.TotalLength <= 0 then
    for _, item in ipairs(Parent.Strokes) do
      if #item > 0 then
        return item[1]
      end
    end

    return Vector3.zero
  else
    local TotalLength = math.clamp(arg3, 0, 1) * Parent.TotalLength

    for _, item in ipairs(Parent.SegmentLengths) do
      if TotalLength <= item.EndDistance then
        local stroke = Parent.Strokes[item.StrokeIndex]
        local segmentIndex = item.SegmentIndex + 1
        local val8 = (TotalLength - item.StartDistance) / math.max(0.001, item.EndDistance - item.StartDistance)
        local val9 = stroke[math.max(1, segmentIndex - 2)] or stroke[segmentIndex - 1]
        local val10 = stroke[segmentIndex - 1]
        local var12 = stroke[segmentIndex]
        local val11 = stroke[math.min(#stroke, segmentIndex + 1)] or stroke[segmentIndex]
        local val12 = val8 * val8

        return 0.5
          * (2 * val10 + (-val9 + var12) * val8 + (2 * val9 - 5 * val10 + 4 * var12 - val11) * val12
            + (-val9 + 3 * val10 - 3 * var12 + val11) * (val12 * val8))
      end
    end

    for i14 = #Parent.Strokes, 1, -1 do
      local strokes = Parent.Strokes[i14]

      if #strokes > 0 then
        return strokes[#strokes]
      end
    end

    return Vector3.zero
  end
end

function destroyDraw3DPreview()
  if Parent.PreviewConnection then
    Parent.PreviewConnection:Disconnect()
    Parent.PreviewConnection = nil
  end

  for _, item in ipairs(Parent.PreviewParts) do
    if item and item.Parent then
      item:Destroy()
    end
  end

  Parent.PreviewParts = {}

  if Parent.PreviewFolder then
    Parent.PreviewFolder:Destroy()
    Parent.PreviewFolder = nil
  end
end

function clearDraw3DCanvasPreview()
  for _, item in ipairs(Parent.CanvasDots) do
    if item and item.Parent then
      item:Destroy()
    end
  end

  for _, item in ipairs(Parent.CanvasLines) do
    if item and item.Parent then
      item:Destroy()
    end
  end

  Parent.CanvasDots = {}
  Parent.CanvasLines = {}
end

function draw3DPointToCanvas(item, x2_, y2_)
  local min = math.min(x2_, y2_)
  return (x2_ - min) * 0.5 + (item.X + 1) * 0.5 * min, (y2_ - min) * 0.5 + (1 - (item.Y + 1) * 0.5) * min
end

function canvasPositionToDraw3DPoint(LastCommittedScreenPosition, canvas2_)
  local absolutePosition = canvas2_.AbsolutePosition
  local absoluteSize = canvas2_.AbsoluteSize
  local x = absoluteSize.X
  local y = absoluteSize.Y
  local min = math.min(x, y)
  return Vector3.new((math.clamp((LastCommittedScreenPosition.X - absolutePosition.X - (x - min) * 0.5) / min, 0, 1) - 0.5) * 2, (0.5 - math.clamp((LastCommittedScreenPosition.Y - absolutePosition.Y - (y - min) * 0.5) / min, 0, 1)) * 2, 0)
end

function refreshDraw3DCanvasPreview()
  clearDraw3DCanvasPreview()
  local canvas = Parent.Canvas

  if not (not canvas or #Parent.Strokes == 0) then
    local x = canvas.AbsoluteSize.X
    local y = canvas.AbsoluteSize.Y

    if not (x <= 0 or y <= 0) then
      local max = math.max(2, math.floor(6.3))

      for _, item in ipairs(Parent.Strokes) do
        local vector2_ = nil

        for _, item25 in ipairs(item) do
          local var13, var14 = draw3DPointToCanvas(item25, x, y)
          local vector2 = Vector2.new(var13, var14)

          if vector2_ then
            local val13 = math.max(1, math.floor((vector2 - vector2_).Magnitude / max))

            for i15 = 1, val13 do
              local lerp = vector2_:Lerp(vector2, i15 / val13)

              local frame = Instance.new("Frame")
              frame.Size = UDim2.new(0, 14, 0, 14)
              frame.AnchorPoint = Vector2.new(0.5, 0.5)
              frame.Position = UDim2.new(0, lerp.X, 0, lerp.Y)
              frame.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
              frame.BorderSizePixel = 0
              frame.BackgroundTransparency = 0.08
              frame.ZIndex = 53
              frame.Parent = canvas

              Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
              table.insert(Parent.CanvasDots, frame)
            end
          end

          local frame = Instance.new("Frame")
          frame.Size = UDim2.new(0, 14, 0, 14)
          frame.AnchorPoint = Vector2.new(0.5, 0.5)
          frame.Position = UDim2.new(0, var13, 0, var14)
          frame.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
          frame.BorderSizePixel = 0
          frame.BackgroundTransparency = 0.08
          frame.ZIndex = 53
          frame.Parent = canvas

          Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
          table.insert(Parent.CanvasDots, frame)
          vector2_ = vector2
        end
      end
    end
  end
end

function ensureDraw3DPreview()
  if not (Parent.PreviewFolder and Parent.PreviewFolder.Parent) then
    local holonDraw3DPreview = Instance.new("Folder")
    holonDraw3DPreview.Name = "HolonDraw3DPreview"
    holonDraw3DPreview.Parent = workspace

    Parent.PreviewFolder = holonDraw3DPreview
  end
end

function refreshDraw3DPreview()
  destroyDraw3DPreview()

  if #Parent.Strokes == 0 or payload.Draw3D.Preview == false then
    return
  end

  ensureDraw3DPreview()

  for i16 = 1, math.min(math.max(1, #Parent.SegmentLengths * 2), 90) do
    local draw3DPoint = Instance.new("Part")
    draw3DPoint.Name = "Draw3DPoint"
    draw3DPoint.Shape = Enum.PartType.Ball
    draw3DPoint.Size = Vector3.new(0.45, 0.45, 0.45)
    draw3DPoint.Material = Enum.Material.Neon
    draw3DPoint.Color = Color3.fromRGB(0, 255, 255)
    draw3DPoint.Anchored = true
    draw3DPoint.CanCollide = false
    draw3DPoint.CanTouch = false
    draw3DPoint.CanQuery = false
    draw3DPoint.Transparency = 0.15
    draw3DPoint.Parent = Parent.PreviewFolder

    table.insert(Parent.PreviewParts, draw3DPoint)
  end

  Parent.PreviewConnection = runService.RenderStepped:Connect(function()
    local draw3DBaseCFrame = getDraw3DBaseCFrame()
    local size = payload.Draw3D.Size or 1
    local vector3 = Vector3.new(0, payload.Draw3D.Height or 0, payload.Draw3D.Back or 0)

    if #Parent.Strokes == 0 then
      return
    end

    for _, item in ipairs(Parent.PreviewParts) do
      item.Position = draw3DBaseCFrame:PointToWorldSpace(sampleDraw3DPath(#Parent.PreviewParts == 1 and 0
            or (_ - 1) / (#Parent.PreviewParts - 1))
          * size
        + vector3)
    end
  end)
end

local fn_12

function clearDraw3DPath()
  Parent.Strokes = {}
  Parent.LastCommittedScreenPosition = nil

  rebuildDraw3DLengths()
  destroyDraw3DPreview()
  clearDraw3DCanvasPreview()

  if currentMode == "Draw3D" and failed then
    fn_12()

    if UIElements.EffectToggle then
      pcall(function() UIElements.EffectToggle:Set(false) end)
    end
  end
end

function setDraw3DPreviewVisible(Preview)
  payload.Draw3D.Preview = Preview and true or false
  refreshDraw3DPreview()
end

function appendDraw3DPoint(LastCommittedScreenPosition)
  local canvas = Parent.Canvas

  if canvas then
    local absoluteSize = canvas.AbsoluteSize

    if not (absoluteSize.X <= 0 or absoluteSize.Y <= 0) then
      local canvasPositionToDraw3DPoint_ = canvasPositionToDraw3DPoint(LastCommittedScreenPosition, canvas)
      local max = math.max(0.005, payload.Draw3D.MinDistance or 0.03)
      local currentStrokeIndex = Parent.CurrentStrokeIndex
      local strokes = currentStrokeIndex and Parent.Strokes[currentStrokeIndex] or nil

      if not strokes then
        Parent.Strokes[#Parent.Strokes + 1] = {}
        Parent.CurrentStrokeIndex = #Parent.Strokes

        strokes = Parent.Strokes[Parent.CurrentStrokeIndex]
        Parent.LastCommittedScreenPosition = nil
      end

      local from = strokes[#strokes]

      if from then
        local lastCommittedScreenPosition = Parent.LastCommittedScreenPosition

        if lastCommittedScreenPosition
          and (Vector2.new(LastCommittedScreenPosition.X, LastCommittedScreenPosition.Y) - lastCommittedScreenPosition).Magnitude < 4 then
        else
          local magnitude = (canvasPositionToDraw3DPoint_ - from).Magnitude

          if magnitude >= max then
            local val14 = math.max(1, math.floor(magnitude / max))

            for i17 = 1, val14 do
              table.insert(strokes, from:Lerp(canvasPositionToDraw3DPoint_, i17 / val14))
            end

            Parent.LastCommittedScreenPosition = Vector2.new(LastCommittedScreenPosition.X, LastCommittedScreenPosition.Y)
            rebuildDraw3DLengths()
            refreshDraw3DPreview()
            refreshDraw3DCanvasPreview()
          end
        end
      else
        table.insert(strokes, canvasPositionToDraw3DPoint_)
        Parent.LastCommittedScreenPosition = Vector2.new(LastCommittedScreenPosition.X, LastCommittedScreenPosition.Y)
        rebuildDraw3DLengths()
        refreshDraw3DPreview()
        refreshDraw3DCanvasPreview()
      end
    end
  end
end

function setDraw3DCaptureArmed(isCaptureArmed)
  Parent.IsCaptureArmed = isCaptureArmed
  Parent.IsStrokeActive = false
  Parent.ActiveInput = nil
  Parent.ActiveInputType = nil
  Parent.CurrentStrokeIndex = nil
  Parent.LastCommittedScreenPosition = nil
end

function updateDraw3DOverlay()
  if Parent.OverlayGui then
    local panel = Parent.OverlayGui:FindFirstChild("Panel")

    if panel then
      local infoLabel = panel:FindFirstChild("InfoLabel")

      if infoLabel and infoLabel:IsA("TextLabel") then
        infoLabel.Text = string.format(
          "Hold and draw | Preview in front of you | Points: %d", getDraw3DPointCount()
        )
      end
    end
  end
end

function isPointInsideGui(arg4, arg5)
  if not arg4 then
    return false
  else
    local absolutePosition = arg4.AbsolutePosition
    local absoluteSize = arg4.AbsoluteSize

    return arg5.X >= absolutePosition.X and arg5.X <= absolutePosition.X + absoluteSize.X
      and arg5.Y >= absolutePosition.Y and arg5.Y <= absolutePosition.Y + absoluteSize.Y
  end
end

function setDraw3DOverlayVisible(arg6)
  if arg6 then
    ensureDraw3DOverlay()

    if Parent.OverlayGui then
      Parent.OverlayGui.Enabled = true
    end

    updateDraw3DOverlay()
  else
    if Parent.OverlayGui then
      Parent.OverlayGui.Enabled = false
    end

    setDraw3DCaptureArmed(false)
    updateDraw3DOverlay()
  end
end

function ensureDraw3DOverlay()
  local parent = Parent.OverlayGui and Parent.OverlayGui.Parent
  local panel, flag5, position, position2

  if parent then
    Parent.OverlayGui.Enabled = true
    updateDraw3DOverlay()
  else
    local holonDraw3DOverlay = coreGui:FindFirstChild("HolonDraw3DOverlay")

    if holonDraw3DOverlay then
      holonDraw3DOverlay:Destroy()
    end

    local holonDraw3DOverlay2 = Instance.new("ScreenGui")
    holonDraw3DOverlay2.Name = "HolonDraw3DOverlay"
    holonDraw3DOverlay2.ResetOnSpawn = false
    holonDraw3DOverlay2.IgnoreGuiInset = true
    holonDraw3DOverlay2.DisplayOrder = 999999
    holonDraw3DOverlay2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    holonDraw3DOverlay2.Parent = coreGui

    Parent.OverlayGui = holonDraw3DOverlay2

    panel = Instance.new("Frame")
    panel.Name = "Panel"
    panel.Size = UDim2.new(0, touchEnabled and 320 or 360, 0, touchEnabled and 300 or 340)
    panel.Position = UDim2.new(0, touchEnabled and 18 or 32, 0, touchEnabled and 90 or 110)
    panel.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    panel.BackgroundTransparency = 0.18
    panel.BorderSizePixel = 0
    panel.Active = true
    panel.ZIndex = 50
    panel.Parent = holonDraw3DOverlay2

    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)

    local dragHandle = Instance.new("Frame")
    dragHandle.Name = "DragHandle"
    dragHandle.Size = UDim2.new(1, 0, 0, 28)
    dragHandle.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    dragHandle.BorderSizePixel = 0
    dragHandle.ZIndex = 51
    dragHandle.Parent = panel

    Instance.new("UICorner", dragHandle).CornerRadius = UDim.new(0, 12)

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, -50, 0, 24)
    textLabel.Position = UDim2.new(0, 8, 0, 2)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = "3D Drawing Window"
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 16
    textLabel.ZIndex = 52
    textLabel.Parent = panel

    local textButton = Instance.new("TextButton")
    textButton.Size = UDim2.new(0, 28, 0, 22)
    textButton.Position = UDim2.new(1, -34, 0, 3)
    textButton.BackgroundColor3 = Color3.fromRGB(160, 55, 55)
    textButton.Text = "X"
    textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    textButton.Font = Enum.Font.GothamBold
    textButton.TextSize = 14
    textButton.ZIndex = 52
    textButton.Parent = panel

    Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 8)

    local infoLabel = Instance.new("TextLabel")
    infoLabel.Name = "InfoLabel"
    infoLabel.Size = UDim2.new(1, -12, 0, 18)
    infoLabel.Position = UDim2.new(0, 6, 0, 34)
    infoLabel.BackgroundTransparency = 1
    infoLabel.TextColor3 = Color3.fromRGB(180, 220, 255)
    infoLabel.Font = Enum.Font.Gotham
    infoLabel.TextSize = 13
    infoLabel.ZIndex = 52
    infoLabel.Parent = panel

    local canvas = Instance.new("Frame")
    canvas.Name = "Canvas"
    canvas.Size = UDim2.new(1, -16, 0, touchEnabled and 206 or 236)
    canvas.Position = UDim2.new(0, 8, 0, 58)
    canvas.BackgroundColor3 = Color3.fromRGB(12, 18, 24)
    canvas.BorderSizePixel = 0
    canvas.ClipsDescendants = true
    canvas.Active = true
    canvas.ZIndex = 51
    canvas.Parent = panel

    Parent.Canvas = canvas
    Instance.new("UICorner", canvas).CornerRadius = UDim.new(0, 12)

    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = Color3.fromRGB(0, 180, 255)
    uiStroke.Thickness = 1.5
    uiStroke.Transparency = 0.2
    uiStroke.Parent = canvas

    local textLabel2 = Instance.new("TextLabel")
    textLabel2.Size = UDim2.new(1, -12, 0, 20)
    textLabel2.Position = UDim2.new(0, 6, 0, 6)
    textLabel2.BackgroundTransparency = 1
    textLabel2.Text = "Hold and draw"
    textLabel2.TextColor3 = Color3.fromRGB(180, 180, 180)
    textLabel2.Font = Enum.Font.Gotham
    textLabel2.TextSize = 13
    textLabel2.ZIndex = 52
    textLabel2.Parent = canvas

    Parent.CanvasGuide = textLabel2

    local function fn_13(name, text, arg7, arg8)
      local textButton2 = Instance.new("TextButton")
      textButton2.Name = name
      textButton2.Size = UDim2.new(0.32, -6, 0, touchEnabled and 30 or 26)
      textButton2.Position = UDim2.new(0, 6, 0, arg7)
      textButton2.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
      textButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
      textButton2.Font = Enum.Font.GothamBold
      textButton2.TextSize = touchEnabled and 14 or 13
      textButton2.Text = text
      textButton2.ZIndex = 52
      textButton2.Parent = panel

      Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 8)
      textButton2.MouseButton1Click:Connect(arg8)
      return textButton2
    end

    local var15 = fn_13("ClearButton", "Clear", 0, function()
      clearDraw3DPath()
      updateDraw3DOverlay()
    end)

    var15.Size = UDim2.new(0.48, -8, 0, touchEnabled and 30 or 26)
    var15.Position = UDim2.new(0, 6, 1, -34)

    local var16 = fn_13("CloseButtonBottom", "Close", 0, function()
      setDraw3DOverlayVisible(false)

      if UIElements.Draw3DWindowToggle then
        UIElements.Draw3DWindowToggle:Set(false)
      end
    end)

    var16.Size = UDim2.new(0.48, -8, 0, touchEnabled and 30 or 26)
    var16.Position = UDim2.new(0.52, 2, 1, -34)

    textButton.MouseButton1Click:Connect(function()
      setDraw3DOverlayVisible(false)

      if UIElements.Draw3DWindowToggle then
        UIElements.Draw3DWindowToggle:Set(false)
      end
    end)

    flag5 = false
    position = nil
    position2 = nil

    dragHandle.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        flag5 = true
        position = input.Position
        position2 = panel.Position
      end
    end)

    if #Parent.InputConnections == 0 then
      local inputBegan = canvas.InputBegan

      table.insert(Parent.InputConnections, inputBegan:Connect(function(input_)
        if not Parent.OverlayGui or not Parent.OverlayGui.Enabled then
          return
        end

        if input_.UserInputType ~= Enum.UserInputType.MouseButton1
          and input_.UserInputType ~= Enum.UserInputType.Touch then
          return
        end

        setDraw3DCaptureArmed(true)

        Parent.IsStrokeActive = true
        Parent.ActiveInput = input_
        Parent.ActiveInputType = input_.UserInputType
        Parent.LastStrokePosition = input_.Position

        currentMode = "Draw3D"

        if UIElements.ModeDropdown then
          UIElements.ModeDropdown:Set(modeNames.Draw3D)
        end

        appendDraw3DPoint(input_.Position)
        updateDraw3DOverlay()
      end))

      local inputChanged = userInputService.InputChanged

      table.insert(Parent.InputConnections, inputChanged:Connect(function(input, _)
        local var17 = flag5
          and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch)
          and position
          and position2

        local canvas4

        if var17 then
          local OffsetDelta = input.Position - position

          panel.Position = UDim2.new(
            position2.X.Scale, position2.X.Offset + OffsetDelta.X, position2.Y.Scale,
            position2.Y.Offset + OffsetDelta.Y
          )
        elseif not Parent.IsStrokeActive then
        elseif Parent.ActiveInputType == Enum.UserInputType.Touch then
          if input ~= Parent.ActiveInput or input.UserInputType ~= Enum.UserInputType.Touch then
            return
          end

          Parent.LastStrokePosition = input.Position
          canvas4 = Parent.Canvas

          if canvas4 and not isPointInsideGui(Parent.Canvas, Parent.LastStrokePosition) then
            return
          end

          appendDraw3DPoint(Parent.LastStrokePosition)
          updateDraw3DOverlay()
        else
          if Parent.ActiveInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseMovement then
            Parent.LastStrokePosition = input.Position
            canvas4 = Parent.Canvas

            if canvas4 and not isPointInsideGui(Parent.Canvas, Parent.LastStrokePosition) then
              return
            end

            appendDraw3DPoint(Parent.LastStrokePosition)
            updateDraw3DOverlay()
            return
          end
        end
      end))

      local inputEnded = userInputService.InputEnded

      table.insert(Parent.InputConnections, inputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
          or input.UserInputType == Enum.UserInputType.Touch then
          flag5 = false
        end

        if input == Parent.ActiveInput then
          Parent.IsStrokeActive = false
          Parent.ActiveInput = nil
          Parent.ActiveInputType = nil
          Parent.LastStrokePosition = nil
          Parent.IsCaptureArmed = false

          updateDraw3DOverlay()
        end
      end))
    end

    refreshDraw3DCanvasPreview()
    updateDraw3DOverlay()
  end
end

local position_ = 300
local position = 300
local Default = 250
local num2 = 2
local flag6 = false

local items12 = {
  { n = "Low", s = 15 }, { n = "Medium", s = 25 }, { n = "High", s = 40 },
  { n = "Highest", s = 60 }, { n = "Extreme", s = 80 }, { n = "Details", s = 100 },
}

local items13 = {}
local tbl10 = {}
local vector4 = Vector3.new(0, 0, 0)
local vector5 = Vector3.new(0, 0, 0)
local flag7 = false
local count = 0
local showPlayers = true
local Visible = true
local Visible2 = true
local flag8 = true
local flag9 = false
local flag10 = false
local enableMinimap = false

local WindowStartPos = {
  Enabled = false,
  Gui = nil,
  Frame = nil,
  TopBar = nil,
  Viewport = nil,
  WorldModel = nil,
  Camera = nil,
  UpdateConnection = nil,
  InputConnections = {},
  DragInput = nil,
  DragInputType = nil,
  WindowDragging = false,
  WindowDragStart = nil,
  WindowStartPos = nil,
  OrbitYaw = 30,
  OrbitPitch = 28,
  Distance = 22,
  Radius = 35,
  LastRefresh = 0,
}

local data_ = {
  [Enum.Material.Grass] = Color3.fromRGB(75, 120, 60),
  [Enum.Material.Sand] = Color3.fromRGB(200, 180, 130),
  [Enum.Material.Water] = Color3.fromRGB(20, 70, 130),
  [Enum.Material.Rock] = Color3.fromRGB(100, 100, 100),
  [Enum.Material.Basalt] = Color3.fromRGB(50, 50, 50),
  [Enum.Material.Mud] = Color3.fromRGB(90, 70, 50),
  [Enum.Material.WoodPlanks] = Color3.fromRGB(120, 90, 60),
  [Enum.Material.Snow] = Color3.fromRGB(240, 240, 240),
  [Enum.Material.Concrete] = Color3.fromRGB(120, 120, 120),
}

function destroyPlayer3DWindow()
  if WindowStartPos.UpdateConnection then
    WindowStartPos.UpdateConnection:Disconnect()
    WindowStartPos.UpdateConnection = nil
  end

  for _, item in ipairs(WindowStartPos.InputConnections) do
    if item then
      item:Disconnect()
    end
  end

  WindowStartPos.InputConnections = {}

  if WindowStartPos.Gui then
    WindowStartPos.Gui:Destroy()
    WindowStartPos.Gui = nil
  end

  WindowStartPos.Frame = nil
  WindowStartPos.TopBar = nil
  WindowStartPos.Viewport = nil
  WindowStartPos.WorldModel = nil
  WindowStartPos.Camera = nil
  WindowStartPos.DragInput = nil
  WindowStartPos.DragInputType = nil
  WindowStartPos.WindowDragging = false
end

function clearPlayer3DWorld()
  if WindowStartPos.WorldModel then
    WindowStartPos.WorldModel:ClearAllChildren()
  end
end

local function fn_14()
  local entrys = {}
  local workspaces = {}

  for _, child in ipairs(workspace:GetChildren()) do
    if child.Name:match("SpawnedInToys$") then
      table.insert(workspaces, child)
    end
  end

  table.insert(workspaces, workspace)

  for _, item in ipairs(workspaces) do
    for _, child in ipairs(item:GetChildren()) do
      if child.Name == "YouDecoy" and child:IsA("Model") then
        table.insert(entrys, child)
      end
    end
  end

  return entrys
end

function clonePartForPlayer3D(part, arg9, parent, Color, Transparency)
  if not part or not part:IsA("BasePart") then
    return nil
  end

  if part.Name == "HumanoidRootPart" or part.Transparency >= 0.95 then
    return nil
  else
    local clone = part:Clone()

    for _, child in ipairs(clone:GetDescendants()) do
      if child:IsA("Script") or child:IsA("LocalScript") or child:IsA("ModuleScript") then
        child:Destroy()
      elseif child:IsA("Weld") or child:IsA("Motor6D") or child:IsA("WeldConstraint")
        or child:IsA("Constraint") then
        child:Destroy()
      end
    end

    clone.Anchored = true
    clone.CanCollide = false
    clone.CanTouch = false
    clone.CanQuery = false
    clone.Massless = true
    clone.CFrame = arg9:ToObjectSpace(part.CFrame)

    if Color then
      clone.Color = Color
    end

    if Transparency ~= nil then
      clone.Transparency = Transparency
    end

    clone.Parent = parent
    return clone
  end
end

function addPlayer3DWireBox(parent, arg10)
  local val15 = arg10 * 0.5

  for _, range in ipairs({
    { Vector3.new(0, val15.Y, val15.Z), Vector3.new(arg10.X, 0.15, 0.15) },
    { Vector3.new(0, -val15.Y, val15.Z), Vector3.new(arg10.X, 0.15, 0.15) },
    { Vector3.new(0, val15.Y, -val15.Z), Vector3.new(arg10.X, 0.15, 0.15) },
    { Vector3.new(0, -val15.Y, -val15.Z), Vector3.new(arg10.X, 0.15, 0.15) },
    { Vector3.new(val15.X, 0, val15.Z), Vector3.new(0.15, arg10.Y, 0.15) },
    { Vector3.new(-val15.X, 0, val15.Z), Vector3.new(0.15, arg10.Y, 0.15) },
    { Vector3.new(val15.X, 0, -val15.Z), Vector3.new(0.15, arg10.Y, 0.15) },
    { Vector3.new(-val15.X, 0, -val15.Z), Vector3.new(0.15, arg10.Y, 0.15) },
    { Vector3.new(val15.X, val15.Y, 0), Vector3.new(0.15, 0.15, arg10.Z) },
    { Vector3.new(-val15.X, val15.Y, 0), Vector3.new(0.15, 0.15, arg10.Z) },
    { Vector3.new(val15.X, -val15.Y, 0), Vector3.new(0.15, 0.15, arg10.Z) },
    { Vector3.new(-val15.X, -val15.Y, 0), Vector3.new(0.15, 0.15, arg10.Z) },
  }) do
    local player3DWire = Instance.new("Part")
    player3DWire.Name = "Player3DWire"
    player3DWire.Size = range[2]
    player3DWire.CFrame = CFrame.new(range[1])
    player3DWire.Anchored = true
    player3DWire.CanCollide = false
    player3DWire.CanTouch = false
    player3DWire.CanQuery = false
    player3DWire.Material = Enum.Material.Neon
    player3DWire.Color = Color3.fromRGB(0, 220, 255)
    player3DWire.Transparency = 0.15
    player3DWire.Parent = parent
  end
end

function refreshPlayer3DScene()
  if not (not WindowStartPos.WorldModel or not WindowStartPos.Camera or not WindowStartPos.Enabled) then
    local player_ = findFirstChild8 or localPlayer
    local character = player_ and player_.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart then
      clearPlayer3DWorld()
    else
      clearPlayer3DWorld()
      local worldModel = WindowStartPos.WorldModel
      local radius = WindowStartPos.Radius

      local player3DFloor = Instance.new("Part")
      player3DFloor.Name = "Player3DFloor"
      player3DFloor.Size = Vector3.new(radius * 2, 0.2, radius * 2)
      player3DFloor.CFrame = CFrame.new(0, -3, 0)
      player3DFloor.Anchored = true
      player3DFloor.CanCollide = false
      player3DFloor.CanTouch = false
      player3DFloor.CanQuery = false
      player3DFloor.Material = Enum.Material.SmoothPlastic
      player3DFloor.Color = Color3.fromRGB(35, 55, 70)
      player3DFloor.Transparency = 0.15
      player3DFloor.Parent = worldModel

      local targetCharacter = Instance.new("Folder")
      targetCharacter.Name = "TargetCharacter"
      targetCharacter.Parent = worldModel

      for _, child in ipairs(character:GetDescendants()) do
        if child:IsA("BasePart") then
          clonePartForPlayer3D(child, humanoidRootPart.CFrame, targetCharacter, nil, nil)
        end
      end

      addPlayer3DWireBox(worldModel, Vector3.new(radius * 2, 40, radius * 2))

      local player3DFloorBorder = Instance.new("Part")
      player3DFloorBorder.Name = "Player3DFloorBorder"
      player3DFloorBorder.Size = Vector3.new(radius * 2, 0.05, radius * 2)
      player3DFloorBorder.CFrame = CFrame.new(0, -2.88, 0)
      player3DFloorBorder.Anchored = true
      player3DFloorBorder.CanCollide = false
      player3DFloorBorder.CanTouch = false
      player3DFloorBorder.CanQuery = false
      player3DFloorBorder.Material = Enum.Material.SmoothPlastic
      player3DFloorBorder.Color = Color3.fromRGB(55, 75, 92)
      player3DFloorBorder.Transparency = 0.55
      player3DFloorBorder.Parent = worldModel

      local overlapParams = OverlapParams.new()
      overlapParams.FilterType = Enum.RaycastFilterType.Exclude
      overlapParams.FilterDescendantsInstances = { character }

      local vector6 = Vector3.new(radius * 2, 40, radius * 2)

      local getPartBoundsInBox = workspace:GetPartBoundsInBox(
        humanoidRootPart.CFrame, vector6, overlapParams
      )

      local set_ = {}
      local count2 = 0
      local character5 = localPlayer.Character

      for _, item in ipairs(getPartBoundsInBox) do
        if count2 >= 140 then
          break
        else
          local model = item:FindFirstAncestorOfClass("Model")
          local humanoid = model and model:FindFirstChildOfClass("Humanoid")

          if humanoid and model ~= character and not set_[model] then
            set_[model] = true

            local nearbyCharacter = Instance.new("Folder")
            nearbyCharacter.Name = "NearbyCharacter"
            nearbyCharacter.Parent = worldModel

            for _, child in ipairs(model:GetDescendants()) do
              if child:IsA("BasePart") then
                clonePartForPlayer3D(
                  child, humanoidRootPart.CFrame, nearbyCharacter, nil, nil
                )
              end
            end

            count2 = count2 + 1
          elseif not humanoid and not item:IsDescendantOf(character)
            and not (character5 and item:IsDescendantOf(character5)) then
            local size = item.Size
            local var18 = size.Y <= 12

            local var19 = var18
            var19 = var18 and (size.X >= 20 or size.Z >= 20)

            if size.Magnitude <= 180 or var19 then
              clonePartForPlayer3D(
                item, humanoidRootPart.CFrame, worldModel, Color3.fromRGB(90, 210, 140),
                math.clamp(item.Transparency + 0.05, 0, 0.35)
              )

              count2 = count2 + 1
            end
          end
        end
      end

      local rad = math.rad(WindowStartPos.OrbitYaw)
      local rad2 = math.rad(WindowStartPos.OrbitPitch)
      local vector7 = Vector3.new(math.cos(rad2) * math.sin(rad), math.sin(rad2), math.cos(rad2) * math.cos(rad))
      WindowStartPos.Camera.CFrame = CFrame.lookAt(vector7 * WindowStartPos.Distance, Vector3.new(0, 3, 0))
    end
  end
end

function setPlayer3DEnabled(Enabled)
  WindowStartPos.Enabled = Enabled and true or false

  if not WindowStartPos.Enabled then
    destroyPlayer3DWindow()
  else
    destroyPlayer3DWindow()

    local holonPlayer3D = Instance.new("ScreenGui")
    holonPlayer3D.Name = "HolonPlayer3D"
    holonPlayer3D.ResetOnSpawn = false
    holonPlayer3D.IgnoreGuiInset = true
    holonPlayer3D.DisplayOrder = 999998
    holonPlayer3D.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    holonPlayer3D.Parent = coreGui

    WindowStartPos.Gui = holonPlayer3D

    local main = Instance.new("Frame")
    main.Name = "Main"
    main.Size = UDim2.new(0, touchEnabled and 320 or 360, 0, touchEnabled and 320 or 360)
    main.Position = UDim2.new(1, touchEnabled and -340 or -390, 0, touchEnabled and 90 or 110)
    main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    main.BackgroundTransparency = 0.1
    main.BorderSizePixel = 0
    main.Active = true
    main.ZIndex = 60
    main.Parent = holonPlayer3D

    WindowStartPos.Frame = main
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 28)
    frame.BackgroundColor3 = Color3.fromRGB(26, 26, 30)
    frame.BorderSizePixel = 0
    frame.ZIndex = 61
    frame.Parent = main

    WindowStartPos.TopBar = frame
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, -40, 1, 0)
    textLabel.Position = UDim2.new(0, 8, 0, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = "Player 3D"
    textLabel.TextColor3 = Color3.new(1, 1, 1)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 14
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.ZIndex = 62
    textLabel.Parent = frame

    local textButton = Instance.new("TextButton")
    textButton.Size = UDim2.new(0, 24, 0, 20)
    textButton.Position = UDim2.new(1, -30, 0, 4)
    textButton.BackgroundColor3 = Color3.fromRGB(160, 55, 55)
    textButton.Text = "X"
    textButton.TextColor3 = Color3.new(1, 1, 1)
    textButton.Font = Enum.Font.GothamBold
    textButton.TextSize = 12
    textButton.ZIndex = 62
    textButton.Parent = frame

    Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 6)

    local textLabel4 = Instance.new("TextLabel")
    textLabel4.Size = UDim2.new(1, -16, 0, 18)
    textLabel4.Position = UDim2.new(0, 8, 0, 34)
    textLabel4.BackgroundTransparency = 1
    textLabel4.Text = "Drag to rotate / Move with top bar / Center is target"
    textLabel4.TextColor3 = Color3.fromRGB(180, 220, 255)
    textLabel4.Font = Enum.Font.Gotham
    textLabel4.TextSize = 12
    textLabel4.TextXAlignment = Enum.TextXAlignment.Left
    textLabel4.ZIndex = 61
    textLabel4.Parent = main

    local viewport = Instance.new("ViewportFrame")
    viewport.Name = "Viewport"
    viewport.Size = UDim2.new(1, -16, 1, -84)
    viewport.Position = UDim2.new(0, 8, 0, 56)
    viewport.BackgroundColor3 = Color3.fromRGB(18, 28, 40)
    viewport.Ambient = Color3.fromRGB(170, 170, 170)
    viewport.LightColor = Color3.fromRGB(255, 255, 255)
    viewport.LightDirection = Vector3.new(-1, -1, -0.5)
    viewport.BorderSizePixel = 0
    viewport.ZIndex = 61
    viewport.Parent = main

    Instance.new("UICorner", viewport).CornerRadius = UDim.new(0, 12)

    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = Color3.fromRGB(0, 220, 255)
    uiStroke.Thickness = 1.6
    uiStroke.Transparency = 0.12
    uiStroke.Parent = viewport

    local worldModel = Instance.new("WorldModel")
    worldModel.Parent = viewport

    local camera = Instance.new("Camera")
    viewport.CurrentCamera = camera
    camera.Parent = viewport

    WindowStartPos.Viewport = viewport
    WindowStartPos.WorldModel = worldModel
    WindowStartPos.Camera = camera

    local mouseButton1Click = textButton.MouseButton1Click
    table.insert(WindowStartPos.InputConnections, mouseButton1Click:Connect(handlePlayer3DClose))
    local inputBegan = frame.InputBegan
    table.insert(WindowStartPos.InputConnections, inputBegan:Connect(beginPlayer3DWindowDrag))
    local inputBegan3 = viewport.InputBegan
    table.insert(WindowStartPos.InputConnections, inputBegan3:Connect(beginPlayer3DViewportDrag))
    local inputChanged = userInputService.InputChanged
    table.insert(WindowStartPos.InputConnections, inputChanged:Connect(handlePlayer3DInputChanged))
    local inputEnded = userInputService.InputEnded
    table.insert(WindowStartPos.InputConnections, inputEnded:Connect(handlePlayer3DInputEnded))
    WindowStartPos.UpdateConnection = runService.RenderStepped:Connect(updatePlayer3DWindow)
    refreshPlayer3DScene()
  end
end

function handlePlayer3DToggle(Enabled)
  setPlayer3DEnabled(Enabled)
end

function handlePlayer3DClose()
  setPlayer3DEnabled(false)

  if UIElements.Player3DToggle then
    UIElements.Player3DToggle:Set(false)
  end
end

function beginPlayer3DWindowDrag(input)
  if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
    WindowStartPos.WindowDragging = true
    WindowStartPos.WindowDragStart = input.Position
    WindowStartPos.WindowStartPos = WindowStartPos.Frame and WindowStartPos.Frame.Position or nil
  end
end

function beginPlayer3DViewportDrag(input)
  if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
    WindowStartPos.DragInput = input
    WindowStartPos.DragInputType = input.UserInputType
  end
end

function handlePlayer3DInputChanged(OrbitPitchDelta)
  if WindowStartPos.WindowDragging
    and (OrbitPitchDelta.UserInputType == Enum.UserInputType.MouseMovement
      or OrbitPitchDelta.UserInputType == Enum.UserInputType.Touch)
    and WindowStartPos.WindowDragStart
    and WindowStartPos.WindowStartPos
    and WindowStartPos.Frame then
    local WindowDragStart = OrbitPitchDelta.Position - WindowStartPos.WindowDragStart

    WindowStartPos.Frame.Position = UDim2.new(
      WindowStartPos.WindowStartPos.X.Scale, WindowStartPos.WindowStartPos.X.Offset + WindowDragStart.X,
      WindowStartPos.WindowStartPos.Y.Scale, WindowStartPos.WindowStartPos.Y.Offset + WindowDragStart.Y
    )

    return
  end

  if WindowStartPos.DragInputType == Enum.UserInputType.Touch and WindowStartPos.DragInput and OrbitPitchDelta == WindowStartPos.DragInput
    and OrbitPitchDelta.UserInputType == Enum.UserInputType.Touch then
    WindowStartPos.OrbitYaw = WindowStartPos.OrbitYaw - OrbitPitchDelta.Delta.X * 0.35
    WindowStartPos.OrbitPitch = math.clamp(WindowStartPos.OrbitPitch + OrbitPitchDelta.Delta.Y * 0.2, -75, 75)
    refreshPlayer3DScene()
  elseif WindowStartPos.DragInputType == Enum.UserInputType.MouseButton1
    and OrbitPitchDelta.UserInputType == Enum.UserInputType.MouseMovement then
    WindowStartPos.OrbitYaw = WindowStartPos.OrbitYaw - OrbitPitchDelta.Delta.X * 0.35
    WindowStartPos.OrbitPitch = math.clamp(WindowStartPos.OrbitPitch + OrbitPitchDelta.Delta.Y * 0.2, -75, 75)
    refreshPlayer3DScene()
  end
end

function handlePlayer3DInputEnded(input)
  if input == WindowStartPos.DragInput then
    WindowStartPos.DragInput = nil
    WindowStartPos.DragInputType = nil
  end

  if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
    WindowStartPos.WindowDragging = false
  end
end

function updatePlayer3DWindow()
  if WindowStartPos.Enabled then
    local now = tick()

    if now - WindowStartPos.LastRefresh >= 0.08 then
      WindowStartPos.LastRefresh = now
      refreshPlayer3DScene()
    end
  end
end

local connect2, connect3, connect4, findFirstChild9, tiles

local function fn_15()
  if not flag6 then
    local viewportSize = currentCamera.ViewportSize

    if touchEnabled then
      position_ = math.clamp(math.min(viewportSize.X, viewportSize.Y) * 0.45, 120, 160)
    else
      position_ = 300
    end

    position = position_
  end

  if coreGui:FindFirstChild("GoogleMinimap") then
    coreGui.GoogleMinimap:Destroy()
  end

  items13 = {}
  tbl10 = {}

  if connect2 then
    connect2:Disconnect()
  end

  if connect3 then
    connect3:Disconnect()
  end

  if connect4 then
    connect4:Disconnect()
  end

  local items14 = {}
  local flag11 = false
  local flag12 = false
  local lastTime = 0
  local flag13 = false
  local vector8 = Vector3.new(0, 0, 0)
  local val16 = math.max(position_, position) / (Default * 2)

  local function checkIntegrity2()
    local s = items12[num2].s

    for _, item in ipairs(items13) do
      item.Visible = false
    end

    local Size = 1 / s
    local color = Color3.fromRGB(160, 220, 255)
    local num3 = 1

    for i18 = 0, s - 1 do
      for i19 = 0, s - 1 do
        local frame = items13[num3]

        if not frame or not frame.Parent then
          frame = Instance.new("Frame")
          frame.BorderSizePixel = 0
          frame.Parent = tiles

          items13[num3] = frame
        end

        frame.Size = UDim2.new(Size, 0.6, Size, 0.6)
        frame.Position = UDim2.new(i18 * Size, 0, i19 * Size, 0)
        frame.BackgroundColor3 = color
        frame.Visible = true

        num3 = num3 + 1
      end
    end
  end

  local function fn_16(true_)
    local var20 = not true_ and flag7
    local count_3, vector4_, s, val17, raycastParams, currentCamera_

    if not var20 then
      local character = localPlayer.Character
      local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart or not humanoidRootPart.Parent or not character then
        return
      end

      count = count + 1
      count_3 = count
      flag7 = true
      vector4_ = humanoidRootPart.Position + vector5
      vector4 = vector4_
      s = items12[num2].s
      val17 = Default * 2 * 2 / s

      raycastParams = RaycastParams.new()
      raycastParams.FilterType = Enum.RaycastFilterType.Exclude

      currentCamera_ = { character, workspace.CurrentCamera }

      if coreGui:FindFirstChild("RobloxGui") then
        table.insert(currentCamera_, coreGui.RobloxGui)
      end

      task.spawn(function()
        local count_4 = 0

        for i20 = 0, s - 1 do
          for i21 = 0, s - 1 do
            if count_3 ~= count then
              return
            else
              local val18 = items13[i20 * s + i21 + 1]

              if val18 then
                local new = vector4_ + Vector3.new(
                  -Default * 2 + i20 * val17 + val17 / 2, 2000, -Default * 2 + i21 * val17 + val17 / 2
                )

                local FilterDescendantsInstances = { unpack(currentCamera_) }
                local raycast_ = nil

                for i22 = 1, 8 do
                  raycastParams.FilterDescendantsInstances = FilterDescendantsInstances

                  local raycast = workspace:Raycast(
                    new, Vector3.new(0, -100000, 0), raycastParams
                  )

                  if raycast and raycast.Instance:IsA("BasePart")
                    and raycast.Instance.Transparency >= 0.9 then
                    table.insert(FilterDescendantsInstances, raycast.Instance)
                  else
                    raycast_ = raycast
                    break
                  end
                end

                if raycast_ and false then
                  local clamp = math.clamp(
                    0.6 * (1 - (raycast_.Position.Y - vector4_.Y + 50) / 100), 0, 0.6
                  )

                  val18.BackgroundColor3 = Color3.fromHSV(clamp, 0.7, 0.8)
                else
                  val18.BackgroundColor3 = raycast_
                      and (raycast_.Instance:IsA("Terrain")
                          and (data_[raycast_.Material] or Color3.fromRGB(100, 100, 100))
                        or raycast_.Instance.Color)
                    or Color3.fromRGB(160, 220, 255)
                end
              end

              count_4 = count_4 + 1

              if count_4 >= 500 then
                count_4 = 0
                task.wait()
              end
            end
          end
        end

        if count_3 == count then
          flag7 = false
        end
      end)
    end
  end

  local character = localPlayer.Character

  local humanoidRootPart = character
  humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

  vector4 = humanoidRootPart and humanoidRootPart.Position + vector5 or Vector3.new(0, 0, 0)

  local googleMinimap = Instance.new("ScreenGui", coreGui)
  googleMinimap.Name = "GoogleMinimap"

  local instance = Instance.new("Frame", googleMinimap)
  instance.Size = UDim2.new(0, position_, 0, position + 30)
  instance.Position = UDim2.new(0, 50, 0, 0)
  instance.BackgroundColor3 = Color3.fromRGB(160, 220, 255)
  instance.BorderSizePixel = 2
  instance.BorderColor3 = Color3.new(0.5, 0.5, 0.5)
  instance.ClipsDescendants = true
  instance.Active = true

  Instance.new("UICorner", instance).CornerRadius = UDim.new(0, 8)

  tiles = Instance.new("Frame", instance)
  tiles.Name = "Tiles"
  tiles.Size = UDim2.new(2, 0, 2, 0)
  tiles.Position = UDim2.new(-0.5, 0, -0.5, 0)
  tiles.BackgroundTransparency = 1

  local windowDragHandle = Instance.new("Frame", instance)
  windowDragHandle.Name = "WindowDragHandle"
  windowDragHandle.Size = UDim2.new(1, 0, 0, 30)
  windowDragHandle.Position = UDim2.new(0, 0, 1, -30)
  windowDragHandle.BackgroundColor3 = Color3.new(0, 0, 0)
  windowDragHandle.BorderSizePixel = 0
  windowDragHandle.ZIndex = 50

  Instance.new("UICorner", windowDragHandle).CornerRadius = UDim.new(0, 4)

  local instance16 = Instance.new("TextLabel", windowDragHandle)
  instance16.Size = UDim2.new(1, 0, 1, 0)
  instance16.BackgroundTransparency = 1
  instance16.Text = "Drag here to move"
  instance16.TextColor3 = Color3.new(1, 1, 1)
  instance16.Font = Enum.Font.SourceSansBold
  instance16.TextSize = 12
  instance16.ZIndex = 51

  local flag14, position3, position4

  windowDragHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
      or input.UserInputType == Enum.UserInputType.Touch then
      flag14 = true
      position3 = input.Position
      position4 = instance.Position

      input.Changed:Connect(function()
        if input.UserInputState == Enum.UserInputState.End then
          flag14 = false
        end
      end)
    end
  end)

  userInputService.InputChanged:Connect(function(input)
    if flag14
      and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
      local OffsetDelta = input.Position - position3

      instance.Position = UDim2.new(
        position4.X.Scale, position4.X.Offset + OffsetDelta.X, position4.Y.Scale,
        position4.Y.Offset + OffsetDelta.Y
      )
    end
  end)

  local instance17 = Instance.new("Frame", instance)
  instance17.Size = UDim2.new(1, 0, 1, 0)
  instance17.BackgroundTransparency = 1
  instance17.ZIndex = 10

  instance.MouseEnter:Connect(function() flag13 = true end)
  instance.MouseLeave:Connect(function() flag13 = false end)

  local instance18 = Instance.new("TextButton", instance)
  instance18.Size = UDim2.new(0, 80, 0, 25)
  instance18.Position = UDim2.new(1, -85, 0, 5)
  instance18.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
  instance18.TextColor3 = Color3.new(1, 1, 1)
  instance18.ZIndex = 20
  instance18.Font = Enum.Font.SourceSansBold
  instance18.TextSize = 12

  Instance.new("UICorner", instance18).CornerRadius = UDim.new(0, 4)

  local function fn_17()
    if flag8 then
      instance18.Text = "Follow: Self"
    elseif flag9 then
      instance18.Text = "Follow: Target"
    else
      instance18.Text = "Mode: Free"
    end
  end

  fn_17()

  instance18.MouseButton1Click:Connect(function()
    if flag8 then
      flag8 = false
      flag9 = true
    elseif flag9 then
      flag9 = false
      flag8 = false
    else
      flag8 = true
      flag9 = false
    end

    fn_17()

    if flag8 or flag9 then
      vector5 = Vector3.new(0, 0, 0)
      fn_16(true)
    end
  end)

  local instance19 = Instance.new("TextButton", instance)
  instance19.Size = UDim2.new(0, 80, 0, 25)
  instance19.Position = UDim2.new(1, -85, 0, 35)
  instance19.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
  instance19.TextColor3 = Color3.new(1, 1, 1)
  instance19.Text = "Quality: " .. items12[num2].n
  instance19.ZIndex = 20
  instance19.Font = Enum.Font.SourceSansBold
  instance19.TextSize = 12

  Instance.new("UICorner", instance19).CornerRadius = UDim.new(0, 4)

  instance19.MouseButton1Click:Connect(function()
    num2 = num2 % #items12 + 1

    if UIElements.MapQualityDropdown then
      UIElements.MapQualityDropdown:Set(items12[num2].n)
    end

    fn_15()
  end)

  local instance20 = Instance.new("Frame", instance)
  instance20.Size = UDim2.new(0, 20, 0, 20)
  instance20.AnchorPoint = Vector2.new(0.5, 0.5)
  instance20.BackgroundTransparency = 1
  instance20.ZIndex = 100

  local instance21 = Instance.new("ImageLabel", instance20)
  instance21.Size = UDim2.new(1, 0, 1, 0)
  instance21.BackgroundTransparency = 1
  instance21.Image = "rbxassetid://81889066747907"
  instance21.ImageColor3 = Color3.fromRGB(255, 0, 0)
  instance21.ZIndex = 100

  local instance22 = Instance.new("TextLabel", instance20)
  instance22.Size = UDim2.new(0, 150, 0, 15)
  instance22.Position = UDim2.new(0.5, -75, 0, -18)
  instance22.Text = localPlayer.DisplayName .. " (@" .. localPlayer.Name .. ")"
  instance22.TextColor3 = Color3.new(1, 0.3, 0.3)
  instance22.BackgroundTransparency = 1
  instance22.Font = Enum.Font.SourceSansBold
  instance22.TextSize = 11
  instance22.ZIndex = 101

  local instance23 = Instance.new("UIStroke", instance22)
  instance23.Thickness = 1.5
  instance23.Transparency = 0.2
  instance23.Color = Color3.new(0, 0, 0)

  checkIntegrity2()

  connect2 = runService.RenderStepped:Connect(function()
    local character8 = localPlayer.Character
    local humanoidRootPart6 = character8 and character8:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart6 then
      local var21 = humanoidRootPart6

      if flag9 and findFirstChild9 and findFirstChild9.Character then
        local humanoidRootPart7 = findFirstChild9.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart7 then
          var21 = humanoidRootPart7
        end
      end

      if flag8 or flag9 then
        vector5 = Vector3.new(0, 0, 0)
      end

      val16 = math.max(position_, position) / (Default * 2)
      local position_3 = var21.Position + vector5
      local val19 = position_3 - vector4
      tiles.Position = UDim2.new(-0.5, -val19.X * val16, -0.5, -val19.Z * val16)
      instance21.Rotation = -humanoidRootPart6.Orientation.Y
      local position_4 = humanoidRootPart6.Position - position_3

      instance20.Position = UDim2.new(
        0.5 + position_4.X / (Default * 2), 0, 0.5 + position_4.Z / (Default * 2), 0
      )

      instance20.Visible = math.abs(position_4.X) <= Default and math.abs(position_4.Z) <= Default

      if (position_3 - vector4).Magnitude > 25 then
        fn_16()
      end

      instance17.Visible = true

      for _, player in ipairs(players:GetPlayers()) do
        if player ~= localPlayer then
          local character9 = player.Character

          local humanoidRootPart8 = character9

          humanoidRootPart8 = character9
            and player.Character:FindFirstChild("HumanoidRootPart")

          if showPlayers and (not flag10 or (player == findFirstChild9)) and humanoidRootPart8
            and humanoidRootPart8.Parent then
            local position_5 = humanoidRootPart8.Position - position_3

            if math.abs(position_5.X) < Default and math.abs(position_5.Z) < Default then
              local name_ = tbl10[player.Name]

              if not name_ then
                local instance24 = Instance.new("Frame", instance17)
                instance24.Size = UDim2.new(0, 24, 0, 24)
                instance24.BackgroundTransparency = 1
                instance24.AnchorPoint = Vector2.new(0.5, 0.5)

                local instance25 = Instance.new("ImageLabel", instance24)
                instance25.Size = UDim2.new(0, 14, 0, 14)
                instance25.Position = UDim2.new(0.5, 0, 0.5, 0)
                instance25.AnchorPoint = Vector2.new(0.5, 0.5)

                instance25.Image = string.format(
                  "rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48", player.UserId
                )

                instance25.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                instance25.ZIndex = 12

                Instance.new("UICorner", instance25).CornerRadius = UDim.new(1, 0)

                local instance26 = Instance.new("ImageLabel", instance24)
                instance26.Size = UDim2.new(0, 22, 0, 22)
                instance26.Position = UDim2.new(0.5, 0, 0.5, 0)
                instance26.AnchorPoint = Vector2.new(0.5, 0.5)
                instance26.Image = "rbxasset://textures/ui/ArrowUp.png"
                instance26.ImageColor3 = Color3.fromRGB(0, 230, 255)
                instance26.BackgroundTransparency = 1
                instance26.ZIndex = 11

                local instance27 = Instance.new("TextLabel", instance24)
                instance27.Size = UDim2.new(0, 120, 0, 12)
                instance27.Position = UDim2.new(0.5, 0, 0, -14)
                instance27.AnchorPoint = Vector2.new(0.5, 0.5)
                instance27.Text = player.DisplayName .. " (@" .. player.Name .. ")"
                instance27.TextColor3 = Color3.new(1, 1, 1)
                instance27.BackgroundTransparency = 1
                instance27.Font = Enum.Font.SourceSansBold
                instance27.TextSize = 11
                instance27.ZIndex = 13

                local instance28 = Instance.new("UIStroke", instance27)
                instance28.Thickness = 1.2
                instance28.Color = Color3.new(0, 0, 0)
                instance28.Transparency = 0.3

                name_ = {
                  Container = instance24,
                  Triangle = instance26,
                  Icon = instance25,
                  NameLabel = instance27,
                }

                tbl10[player.Name] = name_
              end

              name_.Container.Visible = true
              name_.Icon.Visible = Visible2
              name_.Triangle.Visible = Visible2
              name_.NameLabel.Visible = Visible

              name_.Container.Position = UDim2.new(
                0.5 + position_5.X / (Default * 2), 0, 0.5 + position_5.Z / (Default * 2), 0
              )

              name_.Triangle.Rotation = -humanoidRootPart8.Orientation.Y
            elseif tbl10[player.Name] then
              tbl10[player.Name].Container.Visible = false
            end
          elseif tbl10[player.Name] then
            tbl10[player.Name].Container.Visible = false
          end
        end
      end
    end
  end)

  connect4 = players.PlayerRemoving:Connect(function(player)
    if tbl10[player.Name] then
      tbl10[player.Name].Container:Destroy()
      tbl10[player.Name] = nil
    end
  end)

  local position5

  instance.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
      or input.UserInputType == Enum.UserInputType.Touch then
      flag13 = true
      local position6 = input.Position
      local absolutePosition = instance.AbsolutePosition
      local absoluteSize = instance.AbsoluteSize

      if position6.X >= absolutePosition.X
        and position6.X <= absolutePosition.X + absoluteSize.X
        and position6.Y >= absolutePosition.Y and position6.Y <= absolutePosition.Y + position then
        if input.UserInputType == Enum.UserInputType.Touch then
          items14[input] = input.Position
        end

        flag11 = true
        position5 = input.Position
        vector8 = vector5
        lastTime = tick()
        flag12 = false
      end
    end
  end)

  instance.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
      or input.UserInputType == Enum.UserInputType.Touch then
      if input.UserInputType == Enum.UserInputType.Touch then
        items14[input] = nil
      end

      local var22 = flag12
      flag11 = false

      if not var22 and tick() - lastTime < 0.3 then
        local position7 = input.Position
        local val20 = (position7.X - instance.AbsolutePosition.X) / position_
        local val21 = (position7.Y - instance.AbsolutePosition.Y) / position

        if val20 >= 0 and val20 <= 1 and val21 >= 0 and val21 <= 1 then
          local humanoidRootPart9 = localPlayer.Character
            and localPlayer.Character:FindFirstChild("HumanoidRootPart")

          if not humanoidRootPart9 then
            return
          end

          local var23 = humanoidRootPart9

          if flag9 and findFirstChild9 and findFirstChild9.Character then
            local humanoidRootPart10 = findFirstChild9.Character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart10 then
              var23 = humanoidRootPart10
            end
          end

          local CFrame3 = var23.Position + vector5
            + Vector3.new((val20 - 0.5) * (Default * 2), 500, (val21 - 0.5) * (Default * 2))

          local raycast = workspace:Raycast(CFrame3, Vector3.new(0, -1000, 0))

          humanoidRootPart9.CFrame = CFrame.new(CFrame3.X, raycast and raycast.Position.Y + 5
            or humanoidRootPart9.Position.Y, CFrame3.Z)

          vector5 = Vector3.new(0, 0, 0)
          task.wait(0.2)
          fn_16()
        end
      end

      if input.UserInputType == Enum.UserInputType.Touch then
        flag13 = false
      end
    end
  end)

  local connect5 = userInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
      items14[input] = nil
    end

    if input == position5 then
      flag11 = false
    end
  end)

  local magnitude3_

  connect3 = userInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
      items14[input] = input.Position
      local tbl11 = {}

      for _, item in pairs(items14) do
        table.insert(tbl11, item)
      end

      if #tbl11 == 2 then
        local magnitude = (tbl11[1] - tbl11[2]).Magnitude

        if magnitude3_ then
          Default = math.clamp(Default - (magnitude - magnitude3_) * (Default / 100), 50, 1500)

          if UIElements.MapZoomSlider then
            UIElements.MapZoomSlider:Set(Default)
          end

          fn_16()
        end

        magnitude3_ = magnitude
      elseif #tbl11 == 1 and flag11 then
        local position_6 = input.Position - position5

        if position_6.Magnitude > 5 then
          flag12 = true
        end

        if flag12 then
          flag8 = false
          instance18.Text = "Mode: Free"

          vector5 = vector8 + Vector3.new(
            -position_6.X * (Default * 2 / math.max(position_, position)), 0,
            -position_6.Y * (Default * 2 / math.max(position_, position))
          )
        end
      end

      return
    end

    if flag11 and input.UserInputType == Enum.UserInputType.MouseMovement then
      local position_7 = input.Position - position5

      if position_7.Magnitude > 5 then
        flag12 = true
      end

      if flag12 then
        flag8 = false
        instance18.Text = "Mode: Free"

        vector5 = vector8 + Vector3.new(
          -position_7.X * (Default * 2 / math.max(position_, position)), 0,
          -position_7.Y * (Default * 2 / math.max(position_, position))
        )
      end
    elseif input.UserInputType == Enum.UserInputType.MouseWheel then
      if not flag13 then
        return
      end

      if userInputService:IsKeyDown(Enum.KeyCode.LeftControl)
        or userInputService:IsKeyDown(Enum.KeyCode.RightControl) then
        position_ = math.clamp(position_ + input.Position.Z * 20, 100, 1000)
        position = math.clamp(position + input.Position.Z * 20, 100, 1000)
        instance.Size = UDim2.new(0, position_, 0, position + 30)
      else
        Default = math.clamp(Default - input.Position.Z * 20, 50, 1500)
        fn_16()
      end
    else
    end
  end)

  local connect4_ = connect4

  connect4 = {
    Disconnect = function()
      if connect4_ and connect4_.Disconnect then
        connect4_:Disconnect()
      end

      if connect5 then
        connect5:Disconnect()
      end
    end,
  }

  fn_16(true)
end

local angleDelta = 0
local angle = 0
local var24 = 0
local items15 = {}

local esp = {
  Enabled = false,
  Names = true,
  Tracers = false,
  Hitbox = false,
  HitboxSize = 10,
  ESPColor = Color3.new(1, 0, 0),
  TargetOnly = false,
}

local walkSpeed = 16
local jumpPower = 25
local infiniteJump = false
local useWalkSpeed = false
local useJumpPower = false
local antiExplosion = false
local noclip = false
local antiFire = false
local antiGrab = false
local counterMode = "Repulsion"

_G.AntiLag = false
_G.AntiLoop = false
_G.AntiNetwork = false
_G.AutoAttacker = false
_G.AntiKickToy = false
_G.DeathAura = false
_G.AttractionAura = false
_G.FlingAura = false
_G.FlingStrength = 400
_G.FlingTarget = "Player"
_G.TornadoAura = false
_G.TornadoAuraRange = 60
_G.TornadoAuraRadius = 10
_G.TornadoAuraHeight = 28
_G.TornadoAuraSpeed = 8

local g8 = _G
g8.HolonTornadoAuraParts = _G.HolonTornadoAuraParts or {}

local g9 = _G
g9.HolonTornadoAuraCollisions = _G.HolonTornadoAuraCollisions or {}

_G.HolonAntiNetworkState = {
  toysFolder = nil,
  menuToys = nil,
  spawnRemote = nil,
  holdEvents = nil,
  useRemote = nil,
  burger = nil,
  holdPart = nil,
  holdRemote = nil,
  dropRemote = nil,
  parts = nil,
  nextItemRefresh = 0,
  nextPartRefresh = 0,
  nextOwnerRefresh = 0,
}

function resetAntiNetworkBurgerCache()
  _G.HolonAntiNetworkState.burger = nil
  _G.HolonAntiNetworkState.holdPart = nil
  _G.HolonAntiNetworkState.holdRemote = nil
  _G.HolonAntiNetworkState.dropRemote = nil
  _G.HolonAntiNetworkState.parts = nil
  _G.HolonAntiNetworkState.nextPartRefresh = 0
  _G.HolonAntiNetworkState.nextOwnerRefresh = 0
end

local function fn_18(player)
  local var25 = items15[player]

  if var25 then
    if var25.H then
      pcall(function() var25.H:Destroy() end)
    end

    if var25.B then
      pcall(function() var25.B:Destroy() end)
    end

    if var25.T then
      pcall(function()
        var25.T.Visible = false
        var25.T:Remove()
      end)
    end

    items15[player] = nil
  end
end

function getAntiNetworkStaticRefs()
  if not _G.HolonAntiNetworkState.toysFolder
    or _G.HolonAntiNetworkState.toysFolder.Parent ~= workspace then
    _G.HolonAntiNetworkState.toysFolder = workspace:FindFirstChild(localPlayer.Name
      .. "SpawnedInToys")

    resetAntiNetworkBurgerCache()
  end

  if not _G.HolonAntiNetworkState.menuToys
    or _G.HolonAntiNetworkState.menuToys.Parent ~= replicatedStorage then
    _G.HolonAntiNetworkState.menuToys = replicatedStorage:FindFirstChild("MenuToys")
    local holonAntiNetworkState = _G.HolonAntiNetworkState

    holonAntiNetworkState.spawnRemote = _G.HolonAntiNetworkState.menuToys
        and _G.HolonAntiNetworkState.menuToys:FindFirstChild("SpawnToyRemoteFunction")
      or nil
  elseif not _G.HolonAntiNetworkState.spawnRemote
    or _G.HolonAntiNetworkState.spawnRemote.Parent ~= _G.HolonAntiNetworkState.menuToys then
    local menuToys = _G.HolonAntiNetworkState.menuToys
    _G.HolonAntiNetworkState.spawnRemote = menuToys:FindFirstChild("SpawnToyRemoteFunction")
  end

  if not _G.HolonAntiNetworkState.holdEvents
    or _G.HolonAntiNetworkState.holdEvents.Parent ~= replicatedStorage then
    _G.HolonAntiNetworkState.holdEvents = replicatedStorage:FindFirstChild("HoldEvents")
    local holonAntiNetworkState = _G.HolonAntiNetworkState

    holonAntiNetworkState.useRemote = _G.HolonAntiNetworkState.holdEvents
        and _G.HolonAntiNetworkState.holdEvents:FindFirstChild("Use")
      or nil
  elseif not _G.HolonAntiNetworkState.useRemote
    or _G.HolonAntiNetworkState.useRemote.Parent ~= _G.HolonAntiNetworkState.holdEvents then
    local holdEvents = _G.HolonAntiNetworkState.holdEvents
    _G.HolonAntiNetworkState.useRemote = holdEvents:FindFirstChild("Use")
  end
end

function refreshAntiNetworkBurger(arg11)
  if arg11 < (_G.HolonAntiNetworkState.nextItemRefresh or 0) and _G.HolonAntiNetworkState.burger
    and _G.HolonAntiNetworkState.burger.Parent then
    return _G.HolonAntiNetworkState.burger
  else
    _G.HolonAntiNetworkState.nextItemRefresh = arg11 + 0.2
    getAntiNetworkStaticRefs()
    local toysFolder = _G.HolonAntiNetworkState.toysFolder
    local foodHamburger = toysFolder and toysFolder:FindFirstChild("FoodHamburger") or nil

    if foodHamburger ~= _G.HolonAntiNetworkState.burger then
      resetAntiNetworkBurgerCache()
      _G.HolonAntiNetworkState.burger = foodHamburger
    end

    if foodHamburger
      and (not _G.HolonAntiNetworkState.holdPart
        or _G.HolonAntiNetworkState.holdPart.Parent ~= foodHamburger) then
      _G.HolonAntiNetworkState.holdPart = foodHamburger:FindFirstChild("HoldPart")

      local holonAntiNetworkState = _G.HolonAntiNetworkState

      holonAntiNetworkState.holdRemote = _G.HolonAntiNetworkState.holdPart
          and _G.HolonAntiNetworkState.holdPart:FindFirstChild("HoldItemRemoteFunction")
        or nil

      local holonAntiNetworkState4 = _G.HolonAntiNetworkState

      holonAntiNetworkState4.dropRemote = _G.HolonAntiNetworkState.holdPart
          and _G.HolonAntiNetworkState.holdPart:FindFirstChild("DropItemRemoteFunction")
        or nil
    end

    if foodHamburger
      and (not _G.HolonAntiNetworkState.parts
        or arg11 >= (_G.HolonAntiNetworkState.nextPartRefresh or 0)) then
      local parts_ = {}

      for _, child in ipairs(foodHamburger:GetDescendants()) do
        if child:IsA("BasePart") then
          parts_[#parts_ + 1] = child
        end
      end

      _G.HolonAntiNetworkState.parts = parts_
      _G.HolonAntiNetworkState.nextPartRefresh = arg11 + 0.5
    end

    return _G.HolonAntiNetworkState.burger
  end
end

local cframe, connect6, fn_19

local function checkRunService2()
  fn_12()
  items10 = {}
  var24 = tick()
  local maxToys, SpeedDelta, mode, mode5Count, num4

  if not (not findFirstChild or not findFirstChild.Character) then
    local humanoidRootPart = findFirstChild.Character:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart then
      return
    end

    if not combinedActive and currentMode == "Draw3D" and getDraw3DPointCount() == 0 then
      warn("3D Drawingの線がありません。")

      if OrionLib then
        OrionLib:MakeNotification({
          Name = "3D Drawing",
          Content = "Draw a line first",
          Time = 3,
        })
      end
    else
      local mode5Count_ = {}
      local name = localPlayer.Name

      if combinedActive then
        local mode1Count = payload.Combined.Mode1 ~= "None" and (payload.Combined.Mode1Count or 15) or 0
        local mode2Count = payload.Combined.Mode2 ~= "None" and (payload.Combined.Mode2Count or 15) or 0
        local mode3Count = payload.Combined.Mode3 ~= "None" and (payload.Combined.Mode3Count or 0) or 0
        local mode4Count = payload.Combined.Mode4 ~= "None" and (payload.Combined.Mode4Count or 0) or 0
        local mode5Count2 = payload.Combined.Mode5 ~= "None" and (payload.Combined.Mode5Count or 0) or 0
        maxToys = mode1Count + mode2Count + mode3Count + mode4Count + mode5Count2
      else
        maxToys = payload.Global.MaxToys or 30
      end

      local items16 = {}
      local plots = workspace:FindFirstChild("Plots")
      local plotItems = workspace:FindFirstChild("PlotItems")

      if useOtherToys then
        for _, child in ipairs(workspace:GetChildren()) do
          if child.Name:match("SpawnedInToys$") then
            for _, child_11 in ipairs(child:GetChildren()) do
              table.insert(items16, child_11)
            end
          end
        end
      else
        local findFirstChild10 = workspace:FindFirstChild(name .. "SpawnedInToys")

        if findFirstChild10 then
          for _, child in ipairs(findFirstChild10:GetChildren()) do
            table.insert(items16, child)
          end
        end
      end

      if plots and plotItems then
        for _, child in ipairs(plots:GetChildren()) do
          local plotSign = child:FindFirstChild("PlotSign")

          local thisPlotsOwners = plotSign
            and (plotSign:FindFirstChild("ThisPlotsOwners") or plotSign:FindFirstChild("Owner"))

          if thisPlotsOwners then
            local instance = thisPlotsOwners:FindFirstChild("Value") or thisPlotsOwners
            local data = instance:FindFirstChild("Data") or instance
            local stringValue = data:IsA("StringValue") and data.Value == name

            if stringValue or useOtherToys then
              local findFirstChild11 = plotItems:FindFirstChild(child.Name)

              if findFirstChild11 then
                for _, child_14 in ipairs(findFirstChild11:GetChildren()) do
                  table.insert(items16, child_14)
                end
              end

              if stringValue and not useOtherToys then
                break
              end
            end
          end
        end
      end

      for _, child in ipairs(workspace:GetChildren()) do
        local owner = child:FindFirstChild("Owner")

        local partOwner = owner
        partOwner = owner or child:FindFirstChild("PartOwner")

        if child:IsA("Model") and partOwner and partOwner:IsA("StringValue") then
          if (partOwner.Value == name or useOtherToys) and not table.find(items16, child) then
            table.insert(items16, child)
          end
        end
      end

      if combinedActive then
        for _, item in ipairs({ "Mode1", "Mode2", "Mode3", "Mode4", "Mode5" }) do
          local combined_ = payload.Combined[item]
          local combined = payload.Combined[item .. "Count"] or 0
          local combined_3 = payload.Combined[item .. "Item"] or "Sync with Main"
          local g10 = _G.HolonIsSyncWithMainSelection(combined_3) and selectedItemName or combined_3

          if combined_ ~= "None" and combined > 0 then
            local count3 = 0

            for _, item34 in ipairs(items16) do
              if count3 >= combined then
                break
              end

              if item34:IsA("Model") and item34.PrimaryPart
                and (_G.HolonIsAllToysSelection(g10) or item34.Name == g10) then
                if not table.find(mode5Count_, item34) then
                  table.insert(mode5Count_, item34)
                  count3 = count3 + 1
                end
              end
            end
          end
        end
      else
        for _, item in ipairs(items16) do
          if #mode5Count_ >= maxToys then
            break
          end

          if item:IsA("Model") and item.PrimaryPart
            and (_G.HolonIsAllToysSelection(selectedItemName) or item.Name == selectedItemName) then
            table.insert(mode5Count_, item)
          end
        end
      end

      for _, item in ipairs(mode5Count_) do
        for _, child in ipairs(item:GetDescendants()) do
          local instance = child

          if instance:IsA("BasePart") then
            pcall(function() instance:SetNetworkOwner(localPlayer) end)
          end
        end
      end

      if #mode5Count_ == 0 then
        warn("おもちゃが見つかりませんでした。")
        return
      end

      print("おもちゃを " .. #mode5Count_ .. " 個捕捉しました。 (目標数: " .. maxToys
        .. ")")

      for _, item in ipairs(mode5Count_) do
        local primaryPart = item.PrimaryPart

        for _, child in ipairs(item:GetDescendants()) do
          local instance = child

          if instance:IsA("BasePart") then
            instance.AssemblyLinearVelocity = Vector3.zero
            instance.AssemblyAngularVelocity = Vector3.zero
            pcall(function() instance:SetNetworkOwner(localPlayer) end)
          end
        end

        if humanoidRootPart then
          local wing3_ = nil

          if combinedActive then
            local mode1Count = payload.Combined.Mode1 ~= "None" and (payload.Combined.Mode1Count or 15)
              or 0

            local mode2Count = payload.Combined.Mode2 ~= "None" and (payload.Combined.Mode2Count or 15)
              or 0

            local mode3Count = payload.Combined.Mode3 ~= "None" and (payload.Combined.Mode3Count or 0)
              or 0

            local mode4Count = payload.Combined.Mode4 ~= "None" and (payload.Combined.Mode4Count or 0)
            local num5 = 1
            local mode3CountDelta = mode4Count or 0

            if _ <= mode1Count then
              mode = payload.Combined.Mode1
              SpeedDelta = _
              mode5Count = mode1Count
            elseif _ <= mode1Count + mode2Count then
              num5 = 2
              mode5Count = mode2Count
              SpeedDelta = _ - mode1Count
              mode = payload.Combined.Mode2
            elseif _ <= mode1Count + mode2Count + mode3Count then
              num5 = 3
              mode = payload.Combined.Mode3
              mode5Count = mode3Count
              SpeedDelta = _ - mode1Count - mode2Count
            elseif _ <= mode1Count + mode2Count + mode3Count + mode3CountDelta then
              num5 = 4
              mode = payload.Combined.Mode4
              SpeedDelta = _ - mode1Count - mode2Count - mode3Count
              mode5Count = mode3CountDelta
            else
              num5 = 5
              mode = payload.Combined.Mode5
              SpeedDelta = _ - mode1Count - mode2Count - mode3Count - mode3CountDelta
              mode5Count = payload.Combined.Mode5Count or 0
            end

            if mode ~= "None" then
              local str4 = "Mode" .. num5
              local wing = payload[mode] or payload.Wing

              wing3_ = fn_11(wing)
              wing3_.Speed = payload.Combined[str4 .. "Speed"] or wing.Speed
              wing3_.Size = payload.Combined[str4 .. "Size"] or wing.Size
              wing3_.Height = payload.Combined[str4 .. "Height"] or wing.Height
              wing3_.Back = payload.Combined[str4 .. "Back"] or wing.Back
            end
          else
            SpeedDelta = _
            mode = currentMode
            mode5Count = #mode5Count_
          end

          if mode and mode ~= "None" then
            local var26 = fn_19(mode, SpeedDelta, mode5Count, tick(), wing3_)

            primaryPart.CFrame = (mode == "Draw3D" and getDraw3DBaseCFrame()
              or humanoidRootPart.CFrame):ToWorldSpace(CFrame.new(var26))
          end
        end

        primaryPart.Anchored = false
        pcall(function() primaryPart:SetNetworkOwner(localPlayer) end)

        for _, child in ipairs(item:GetDescendants()) do
          if child:IsA("BasePart") then
            if items11[child] == nil then
              items11[child] = child.CanCollide
            end

            child.CanCollide = false
            child.CanTouch = false
            child.CanQuery = false
          end
        end

        local instance = Instance.new("Attachment", primaryPart)

        local instance30 = Instance.new("AlignPosition", primaryPart)
        instance30.Attachment0 = instance
        instance30.Mode = Enum.PositionAlignmentMode.OneAttachment
        instance30.MaxForce = 1000000000
        instance30.Responsiveness = 800

        local instance31 = Instance.new("AlignOrientation", primaryPart)
        instance31.Attachment0 = instance
        instance31.Mode = Enum.OrientationAlignmentMode.OneAttachment
        instance31.MaxTorque = 1000000000
        instance31.Responsiveness = 800

        table.insert(items10, {
          A0 = instance,
          AP = instance30,
          AO = instance31,
          Part = primaryPart,
        })
      end

      failed = true
      num4 = 0

      connect6 = runService.RenderStepped:Connect(function()
        if lowLatencyMode and findFirstChild ~= localPlayer then
          num4 = num4 + 1

          if num4 % 2 == 0 then
            return
          end
        end

        local character = findFirstChild.Character

        local humanoidRootPart12 = character
          and character:FindFirstChild("HumanoidRootPart")

        local cframe4, mode12, SpeedDelta2, count_5

        if humanoidRootPart12 then
          local now = tick()
          local val22 = now - var24
          var24 = now

          vector = vector:Lerp(
            humanoidRootPart12.AssemblyLinearVelocity, (math.clamp(val22 * 5, 0, 1))
          )

          angleDelta = angleDelta * 0.97
            + (humanoidRootPart12.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude * 0.1
              * 0.030000000000000027

          angle = angle + angleDelta * val22

          if flag3 then
            if not cframe then
              cframe = humanoidRootPart12.CFrame
            end

            cframe4 = cframe
          else
            local g11 = _G.HolonGetNormalizedFollowMethod(followMethod)

            if g11 == "player" then
              cframe4 = humanoidRootPart12.CFrame
              cframe = cframe4
            elseif g11 == "look" then
              local position8 = currentCamera.CFrame.Position
              local lookVector = currentCamera.CFrame.LookVector

              local raycastParams = RaycastParams.new()
              raycastParams.FilterDescendantsInstances = { localPlayer.Character }
              raycastParams.FilterType = Enum.RaycastFilterType.Exclude

              local raycast = workspace:Raycast(position8, lookVector * 1000, raycastParams)

              if raycast then
                cframe4 = CFrame.new(raycast.Position)
                cframe = cframe4
              else
                cframe4 = cframe or currentCamera.CFrame * CFrame.new(0, 0, -20)
              end
            else
              if not cframe then
                cframe = humanoidRootPart12.CFrame
              end

              cframe4 = cframe
            end
          end

          local now3 = tick()
          local effectRotation = payload.Global.EffectRotation or Vector3.zero

          local angles = cframe4 * CFrame.Angles(
            math.rad(effectRotation.X), math.rad(effectRotation.Y), math.rad(effectRotation.Z)
          )

          local individualRotation = payload.Global.IndividualRotation

          local vector9 = individualRotation
          vector9 = individualRotation or Vector3.new(0, -90, 0)

          local mode2Count = nil

          local cframe5 = CFrame.Angles(
            math.rad(vector9.X), math.rad(vector9.Y), math.rad(vector9.Z)
          )

          local mode5Count3 = nil
          local mode1Count = nil
          local mode3Count = nil
          local mode4Count = nil

          if combinedActive then
            mode1Count = payload.Combined.Mode1 ~= "None" and (payload.Combined.Mode1Count or 15) or 0
            mode2Count = payload.Combined.Mode2 ~= "None" and (payload.Combined.Mode2Count or 15) or 0
            mode3Count = payload.Combined.Mode3 ~= "None" and (payload.Combined.Mode3Count or 0) or 0
            mode4Count = payload.Combined.Mode4 ~= "None" and (payload.Combined.Mode4Count or 0) or 0
            mode5Count3 = payload.Combined.Mode5 ~= "None" and (payload.Combined.Mode5Count or 0) or 0
          end

          for _, item in ipairs(items10) do
            local wing3 = nil
            local cframe6 = cframe5

            if combinedActive then
              local num6 = 1

              if _ <= mode1Count then
                mode12 = payload.Combined.Mode1
                SpeedDelta2 = _
                count_5 = mode1Count
              elseif _ <= mode1Count + mode2Count then
                num6 = 2
                mode12 = payload.Combined.Mode2
                SpeedDelta2 = _ - mode1Count
                count_5 = mode2Count
              elseif _ <= mode1Count + mode2Count + mode3Count then
                num6 = 3
                mode12 = payload.Combined.Mode3
                count_5 = mode3Count
                SpeedDelta2 = _ - mode1Count - mode2Count
              elseif _ <= mode1Count + mode2Count + mode3Count + mode4Count then
                num6 = 4
                mode12 = payload.Combined.Mode4
                count_5 = mode4Count
                SpeedDelta2 = _ - mode1Count - mode2Count - mode3Count
              else
                num6 = 5
                mode12 = payload.Combined.Mode5
                count_5 = mode5Count3
                SpeedDelta2 = _ - mode1Count - mode2Count - mode3Count - mode4Count
              end

              if mode12 ~= "None" then
                local str5 = "Mode" .. num6
                local wing = payload[mode12] or payload.Wing

                wing3 = fn_11(wing)
                wing3.Speed = payload.Combined[str5 .. "Speed"] or wing.Speed
                wing3.Size = payload.Combined[str5 .. "Size"] or wing.Size
                wing3.Height = payload.Combined[str5 .. "Height"] or wing.Height
                wing3.Back = payload.Combined[str5 .. "Back"] or wing.Back

                cframe6 = CFrame.Angles(
                  math.rad(payload.Combined[str5 .. "RotX"] or 0),
                  math.rad(payload.Combined[str5 .. "RotY"] or 0),
                  math.rad(payload.Combined[str5 .. "RotZ"] or 0)
                )
              end
            else
              mode12 = currentMode
              SpeedDelta2 = _
              count_5 = #items10
            end

            if mode12 and mode12 ~= "None" then
              local var27, var28 = fn_19(mode12, SpeedDelta2, count_5, now3, wing3)
              local var29 = mode12 == "Draw3D" and getDraw3DBaseCFrame() or angles
              local pointToWorldSpace = var29:PointToWorldSpace(var27)

              if payload.Global.MoveDelay and (mode12 == "Wing" or mode12 == "Pet") then
                local val23 = var28
                val23 = var28 or math.abs(var27.X) * 0.1

                pointToWorldSpace = pointToWorldSpace
                  - vector * (payload.Global.MoveDelayWeight or 0.05) * val23
              end

              if pointToWorldSpace.Y < -85 then
                pointToWorldSpace = Vector3.new(pointToWorldSpace.X, -85, pointToWorldSpace.Z)
              end

              item.AP.Position = pointToWorldSpace

              if mode12 == "BackGuard" then
                item.AO.CFrame = CFrame.lookAt(pointToWorldSpace, var29.Position) * cframe6
              else
                local var30 = mode12 == "Rotate" or mode12 == "MagicCircle" or mode12 == "FloatStone"
                  or mode12 == "Merkaba" or mode12 == "Cube" or mode12 == "Tornado"
                  or mode12 == "Pyramid" or mode12 == "Gyro" or mode12 == "Draw3D"

                if var30 then
                  local Wing = fn_11(wing3 or payload[mode12] or payload.Wing)

                  if (Wing.Speed or 0) == 0 then
                    Wing.Speed = 1
                  end

                  local lookVector = mode12 == "Rotate" and Wing.FerrisWheel
                      and var29.LookVector
                    or nil

                  local pointToWorldSpace2 = var29:PointToWorldSpace(fn_19(
                    mode12, SpeedDelta2, count_5, now3 + 0.05, Wing
                  ))

                  if pointToWorldSpace2.Y < -85 then
                    pointToWorldSpace2 = Vector3.new(
                      pointToWorldSpace2.X, -85, pointToWorldSpace2.Z
                    )
                  end

                  if (pointToWorldSpace - pointToWorldSpace2).Magnitude < 0.001 then
                    item.AO.CFrame = var29 * cframe6
                  else
                    local ao = item.AO

                    ao.CFrame = (lookVector and CFrame.lookAt(
                      pointToWorldSpace, pointToWorldSpace2, lookVector
                    ) or CFrame.lookAt(pointToWorldSpace, pointToWorldSpace2)) * cframe6
                  end
                else
                  item.AO.CFrame = var29 * cframe6
                end
              end
            else
              item.AP.Position = Vector3.new(0, -10000, 0)
            end
          end
        end
      end)
    end
  end
end

function fn_19(arg12, SpeedDelta, arg13, angleDelta2, wing3_3)
  local wing = wing3_3 or payload[arg12] or payload.Wing
  local SpeedDelta4 = (SpeedDelta - 1) / (arg13 > 1 and arg13 - 1 or 1)
  local vector10, vector11, val24, val25, vector12, num7, val26, SpeedDelta5, var31, var32, val27, val28

  if arg12 == "Wing" then
    if combinedActive then
      var32 = SpeedDelta % 2 == 1 and -1 or 1
      val27 = math.ceil(SpeedDelta / 2)
      val28 = math.ceil(arg13 / 2)
    else
      var32 = SpeedDelta % 2 == 1 and -1 or 1
      val27 = math.ceil(SpeedDelta / 2)
      val28 = math.ceil(arg13 / 2)
    end

    local val29 = val28 > 1 and (val27 - 1) / (val28 - 1) or 0
    local Speed = angleDelta2 * wing.Speed

    if wing.Joints > 0 then
      Speed = Speed - val27 * (0.5 / math.max(1, wing.Joints))
    end

    local Strength = math.sin(Speed) * wing.Strength

    if wing.RootFixed then
      Strength = Strength * val29
    end

    local vector13 = Vector3.new((wing.Gap + wing.Size * val29) * var32, Strength, 0)
    local cframe7 = CFrame.Angles(math.rad(wing.Tilt), math.rad(wing.V_Angle * var32), 0)

    if wing.Curve then
      cframe7 = cframe7 * CFrame.Angles(0, 0, math.rad(math.sin(Speed) * (wing.CurveAmount or 10) * val29) * var32)
    end

    return cframe7 * vector13 + Vector3.new(0, wing.Height, wing.Back), val29
  elseif arg12 == "Heart" then
    local Speed = SpeedDelta4 * math.pi * 2 + angleDelta2 * wing.Speed
    local sin = math.sin(Speed)
    local cos = math.cos(Speed)
    local val30 = math.cos(2 * Speed)
    local val31 = math.cos(3 * Speed)
    local val32 = math.cos(4 * Speed)

    return Vector3.new(
      16 * sin ^ 3 * wing.Size * 0.1,
      (13 * cos - 5 * val30 - 2 * val31 - val32) * wing.Size * 0.1 + wing.Height, wing.Back
    )
  elseif arg12 == "Star" then
    local speed_ = (angleDelta2 * wing.Speed * 0.2 + SpeedDelta4) % 1 * 10
    local floor = math.floor(speed_)

    local function computeLerp(arg14)
      local angle8 = math.rad(arg14 * 36 + 90)
      local size = arg14 % 2 == 0 and wing.Size or wing.Size * 0.382
      return Vector2.new(-math.cos(angle8) * size, math.sin(angle8) * size)
    end

    local lerp = computeLerp(floor):Lerp(computeLerp((floor + 1) % 10), speed_ % 1)
    return Vector3.new(lerp.X, lerp.Y + wing.Height, wing.Back)
  elseif arg12 == "Vortex" then
    local Speed = SpeedDelta / arg13 * math.pi * 4 + angleDelta2 * wing.Speed
    local Size = SpeedDelta / arg13 * wing.Size
    return Vector3.new(math.cos(Speed) * Size, wing.Height, math.sin(Speed) * Size + wing.Back)
  else
    if arg12 == "Sphere" then
      local angle9 = math.acos(-1 + 2 * SpeedDelta / arg13)
      local Speed = math.sqrt(arg13 * math.pi) * angle9 + angleDelta2 * wing.Speed
      local cos = math.cos(Speed)
      local sin = math.sin(angle9)
      local sin3 = math.sin(Speed)
      local sin4 = math.sin(angle9)
      local cos3 = math.cos(angle9)

      return Vector3.new(
        wing.Size * cos * sin, wing.Size * sin3 * sin4 + wing.Height,
        wing.Size * cos3 + wing.Back
      )
    end

    if arg12 == "Rotate" or arg12 == "MagicCircle" then
      local star = arg12 == "MagicCircle" and SpeedDelta % 2 == 0 and config.Star or config.Circle
      local speed = wing.Speed
      local var33 = #star
      local val33 = (angleDelta2 * speed * 0.1 + SpeedDelta4) % 1 * var33
      local var34 = val33 % 1
      local item = star[math.floor(val33) % var33 + 1]
      local item40 = star[(math.floor(val33) + 1) % var33 + 1]

      if not item or not item40 then
        return Vector3.zero
      else
        local lerp = item:Lerp(item40, var34)
        local angle10 = angleDelta2 * speed * 0.3
        local val34 = lerp.X * math.cos(angle10) - lerp.Y * math.sin(angle10)
        local HeightDelta = lerp.X * math.sin(angle10) + lerp.Y * math.cos(angle10)
        local SizeDelta = 0

        if wing.Wave then
          SizeDelta = math.sin(angleDelta2 * (wing.WaveSpeed or 2) + SpeedDelta * 0.5) * (wing.WaveAmp or 2)
        end

        if wing.FerrisWheel then
          return Vector3.new(
            val34 * wing.Size, wing.Height + HeightDelta * wing.Size + SizeDelta, wing.Back
          )
        end

        return Vector3.new(
          val34 * wing.Size, wing.Height + SizeDelta, HeightDelta * wing.Size + wing.Back
        )
      end
    elseif arg12 == "MagicCircle2" then
      local MagicCircle = #config.MagicCircle2
      local speed = (angleDelta2 * wing.Speed * 0.05 + SpeedDelta4) % 1 * MagicCircle
      local floor = math.floor(speed)
      local floor3 = math.floor(speed)
      local var35 = speed % 1
      local magicCircle = config.MagicCircle2[floor % MagicCircle + 1]
      local magicCircle22 = config.MagicCircle2[(floor3 + 1) % MagicCircle + 1]

      if not magicCircle or not magicCircle22 then
        return Vector3.zero
      else
        local lerp = magicCircle:Lerp(magicCircle22, var35)
        local speed_3 = angleDelta2 * wing.Speed * 0.2
        local cos = math.cos(speed_3)
        local sin = math.sin(speed_3)
        local sin6 = math.sin(speed_3)
        local cos5 = math.cos(speed_3)
        local HeightDelta = math.sin(angleDelta2 * wing.Speed + SpeedDelta * 0.5)

        return Vector3.new(
          (lerp.X * cos - lerp.Y * sin) * wing.Size, wing.Height + HeightDelta * 0.5,
          (lerp.X * sin6 + lerp.Y * cos5) * wing.Size + wing.Back
        )
      end
    elseif arg12 == "MagicCircle3" then
      local MagicCircle = #config.MagicCircle3
      local speed = (angleDelta2 * wing.Speed * 0.03 + SpeedDelta4) % 1 * MagicCircle
      local floor = math.floor(speed)
      local floor5 = math.floor(speed)
      local var36 = speed % 1
      local magicCircle = config.MagicCircle3[floor % MagicCircle + 1]
      local magicCircle32 = config.MagicCircle3[(floor5 + 1) % MagicCircle + 1]

      if not magicCircle or not magicCircle32 then
        return Vector3.zero
      else
        local lerp = magicCircle:Lerp(magicCircle32, var36)
        local speed_5 = angleDelta2 * wing.Speed * 0.1
        local cos = math.cos(speed_5)
        local sin = math.sin(speed_5)
        local sin8 = math.sin(speed_5)
        local cos7 = math.cos(speed_5)

        return Vector3.new(
          (lerp.X * cos - lerp.Y * sin) * wing.Size, wing.Height,
          (lerp.X * sin8 + lerp.Y * cos7) * wing.Size + wing.Back
        )
      end
    elseif arg12 == "Cat" then
      local size = wing.Size
      local HeightDelta = math.sin(angleDelta2 * (wing.Speed or 1.5)) * 0.35
      local tbl12 = {}

      for i23 = 0, 40 do
        local angle11 = math.rad(i23 / 40 * 360)
        local cos = math.cos(angle11)
        tbl12[#tbl12 + 1] = Vector2.new(cos * size * (0.72 + 0.28 * math.abs(cos)), math.sin(angle11) * size * 0.72)
      end

      local data = {
        Vector2.new(-size * 0.54, size * 0.46), Vector2.new(-size * 0.92, size * 1.2),
        Vector2.new(-size * 0.22, size * 0.76), Vector2.new(-size * 0.54, size * 0.46),
      }

      local data_3 = {
        Vector2.new(size * 0.54, size * 0.46), Vector2.new(size * 0.92, size * 1.2),
        Vector2.new(size * 0.22, size * 0.76), Vector2.new(size * 0.54, size * 0.46),
      }

      local data_4 = {
        { Vector2.new(-size * 0.1, size * 0.08), Vector2.new(-size * 0.92, size * 0.3) },
        { Vector2.new(-size * 0.08, -size * 0.02), Vector2.new(-size * 1, -size * 0.02) },
        { Vector2.new(-size * 0.1, -size * 0.12), Vector2.new(-size * 0.92, -size * 0.34) },
        { Vector2.new(size * 0.1, size * 0.08), Vector2.new(size * 0.92, size * 0.3) },
        { Vector2.new(size * 0.08, -size * 0.02), Vector2.new(size * 1, -size * 0.02) },
        { Vector2.new(size * 0.1, -size * 0.12), Vector2.new(size * 0.92, -size * 0.34) },
      }

      local data_5 = {
        Vector2.new(0, size * 0.08), Vector2.new(-size * 0.16, -size * 0.08),
        Vector2.new(size * 0.16, -size * 0.08), Vector2.new(0, size * 0.08),
      }

      local tbl13 = {}
      local tbl14 = {}

      for i24 = 0, 20 do
        local angle12 = math.rad(i24 / 20 * 360)
        local cos = math.cos(angle12)
        local sin = math.sin(angle12)
        local val35 = 0.72 + 0.28 * math.abs(cos)

        tbl14[#tbl14 + 1] = Vector2.new(
          -size * 0.42 + cos * size * 0.18 * val35, size * 0.22 + sin * size * 0.12
        )

        tbl13[#tbl13 + 1] = Vector2.new(
          size * 0.42 + cos * size * 0.18 * val35, size * 0.22 + sin * size * 0.12
        )
      end

      local data_6 = {
        Vector2.new(-size * 0.42, size * 0.32), Vector2.new(-size * 0.42, size * 0.12),
      }

      local data_7 = {
        Vector2.new(size * 0.42, size * 0.32), Vector2.new(size * 0.42, size * 0.12),
      }

      local data_8 = {
        Vector2.new(0, -size * 0.04), Vector2.new(-size * 0.14, -size * 0.16),
        Vector2.new(-size * 0.28, -size * 0.1),
      }

      local data_9 = {
        Vector2.new(0, -size * 0.04), Vector2.new(size * 0.14, -size * 0.16),
        Vector2.new(size * 0.28, -size * 0.1),
      }

      local val36 = math.max(1, math.floor(arg13 * 0.05))
      local val37 = math.max(1, math.floor(arg13 * 0.025))
      local val38 = math.max(1, math.floor(arg13 * 0.03))
      local val39 = math.max(1, math.floor(arg13 * 0.05))
      local var37 = math.min(arg13 - 9, math.max(1, math.floor(arg13 * 0.035)) * 6)

      if var37 < 6 and arg13 >= 12 then
        var37 = 6
      end

      local val40 = math.max(1, math.floor(var37 / 6))
      local val41 = val40 * 6
      local val42 = val36 * 2
      local val43 = val37 * 2
      local val44 = val38 * 2
      local val45 = math.max(3, arg13 - (val41 + val39 + val44 + val42 + val43))
      local val46 = math.max(1, math.min(math.floor(math.max(2, val45 - 3) / 2), math.max(2, math.floor(val45 * 0.16))))
      local val47 = math.max(1, arg13 - val41 - val39 - val44 - val42 - val43 - val46 * 2)
      local flag15 = true

      if SpeedDelta <= val47 then
        SpeedDelta5 = SpeedDelta
        val26 = tbl12
        var31 = val47
      elseif SpeedDelta <= val47 + val46 then
        val26 = data
        var31 = val46
        SpeedDelta5 = SpeedDelta - val47
      elseif SpeedDelta <= val47 + val46 * 2 then
        val26 = data_3
        SpeedDelta5 = SpeedDelta - val47 - val46
        var31 = val46
      elseif SpeedDelta <= val47 + val46 * 2 + val41 then
        local val48 = SpeedDelta - val47 - val46 * 2
        val26 = data_4[math.min(6, math.ceil(val48 / math.max(1, val40)))]
        SpeedDelta5 = (val48 - 1) % math.max(1, val40) + 1
        var31 = val40
        flag15 = false
      elseif SpeedDelta <= val47 + val46 * 2 + val41 + val36 then
        val26 = tbl14
        SpeedDelta5 = SpeedDelta - val47 - val46 * 2 - val41
        var31 = val36
      elseif SpeedDelta <= val47 + val46 * 2 + val41 + val36 * 2 then
        val26 = tbl13
        SpeedDelta5 = SpeedDelta - val47 - val46 * 2 - val41 - val36
        var31 = val36
      elseif SpeedDelta <= val47 + val46 * 2 + val41 + val42 + val37 then
        val26 = data_6
        flag15 = false
        SpeedDelta5 = SpeedDelta - val47 - val46 * 2 - val41 - val42
        var31 = val37
      elseif SpeedDelta <= val47 + val46 * 2 + val41 + val42 + val37 * 2 then
        val26 = data_7
        var31 = val37
        SpeedDelta5 = SpeedDelta - val47 - val46 * 2 - val41 - val42 - val37
        flag15 = false
      elseif SpeedDelta <= val47 + val46 * 2 + val41 + val42 + val43 + val39 then
        val26 = data_5
        SpeedDelta5 = SpeedDelta - val47 - val46 * 2 - val41 - val42 - val43
        var31 = val39
      elseif SpeedDelta <= val47 + val46 * 2 + val41 + val42 + val43 + val39 + val38 then
        val26 = data_8
        var31 = val38
        SpeedDelta5 = SpeedDelta - val47 - val46 * 2 - val41 - val42 - val43 - val39
        flag15 = false
      else
        val26 = data_9
        SpeedDelta5 = SpeedDelta - val47 - val46 * 2 - val41 - val42 - val43 - val39 - val38
        var31 = val38
        flag15 = false
      end

      local speed = (angleDelta2 * (wing.Speed or 1.5) * 0.12 + (SpeedDelta5 - 1) / math.max(1, var31 - 1)) % 1

      if not flag15 then
        speed = 1 - math.abs(speed * 2 - 1)
      end

      local val49 = speed * math.max(1, #val26 - 1)
      local val50 = math.floor(val49) + 1
      local lerp = (val26[val50] or val26[1]):Lerp(val26[math.min(val50 + 1, #val26)] or val26[#val26], val49 % 1)
      return Vector3.new(lerp.X, lerp.Y + wing.Height + HeightDelta, wing.Back)
    elseif arg12 == "Pet" then
      local count4 = payload.Pet.Count or 2
      local var38 = math.floor(arg13 / count4)

      if var38 < 1 then
        var38 = 1
      end

      local val51 = math.ceil(SpeedDelta / var38)
      local jointsDelta = (SpeedDelta - 1) % var38

      if val51 > count4 then
        return Vector3.new(0, -1000, 0)
      else
        local jointsDelta2 = 0

        if jointsDelta == 0 then
          num7 = 0
        elseif jointsDelta <= math.ceil((var38 - 1) / 2) then
          num7 = 1
          jointsDelta2 = jointsDelta
        else
          num7 = 2
          jointsDelta2 = jointsDelta - math.ceil((var38 - 1) / 2)
        end

        local val52 = math.floor((val51 - 1) / 2)
        local HeightDelta = math.sin(angleDelta2 * wing.Speed)
        local BackDelta = math.cos(angleDelta2 * wing.Speed * 0.5)

        local vector14 = Vector3.new(
          (val51 % 2 == 0 and 1 or -1) * ((wing.Gap or 5) + val52 * 8),
          wing.Height + HeightDelta * 1.2, wing.Back + BackDelta * 1
        )

        if num7 == 0 then
          return vector14
        else
          local speed = math.sin(angleDelta2 * wing.Speed * 3 - jointsDelta2 * 0.3)
          local joints = (wing.Joints or 3) * 0.2

          return vector14 + Vector3.new(
            (num7 == 1 and -1 or 1) * (1 + joints + jointsDelta2 * (wing.Size * 0.1)),
            speed * 2 * (1 + joints), -0.5 + jointsDelta2 * 0.1
          )
        end
      end
    elseif arg12 == "FloatStone" then
      local Speed = angleDelta2 * payload[arg12].Speed
      local size = payload[arg12].Size
      local val53 = math.cos(Speed + SpeedDelta * 1.5)
      local val54 = math.sin(Speed * 0.7 + SpeedDelta)
      local val55 = math.sin(Speed * 1.2 + SpeedDelta * 2.2)

      return Vector3.new(
        val53 * size, val54 * (size * 0.5) + payload[arg12].Height, val55 * size + payload[arg12].Back
      )
    elseif arg12 == "Draw3D" then
      if getDraw3DPointCount() == 0 then
        return Vector3.new(0, -1000, 0)
      else
        local sampleDraw3DPath_ = sampleDraw3DPath(1
          - math.abs((angleDelta2 * (wing.Speed or 0) * 0.04 + SpeedDelta4) % 2 - 1))

        local speed = math.sin(angleDelta2 * math.max(0.1, wing.Speed or 1) + SpeedDelta4 * math.pi * 4)

        return sampleDraw3DPath_ * (wing.Size or 1)
          + Vector3.new(0, (wing.Height or 0) + speed * (wing.Wave or 0), wing.Back or 0)
      end
    elseif arg12 == "Text" then
      local content = payload.Text.Content
      local matches = {}

      for match in content:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
        table.insert(matches, match)
      end

      local count_6 = #matches

      if count_6 == 0 then
        return Vector3.zero
      else
        local val56 = math.max(1, math.floor(arg13 / count_6))
        local val57 = math.clamp(math.ceil(SpeedDelta / val56), 1, count_6)
        local alpha = config.Alpha[matches[val57]:upper()] or config.Alpha[" "]
        local count_7 = #alpha
        local speed = (angleDelta2 * (math.max(1, math.floor(wing.Speed)) * 0.5) + SpeedDelta % val56 * 0.1) % 2
        local val58 = speed < 1 and speed * (count_7 - 1) or (2 - speed) * (count_7 - 1)
        local val59 = math.floor(val58) + 1
        local lerp = alpha[val59]:Lerp(alpha[math.min(val59 + 1, count_7)] or alpha[val59], val58 % 1)
        local size_ = wing.Size * 0.4
        local size = wing.Size * 1.2

        return Vector3.new(
          ((val57 - 1) * size - (count_6 - 1) * size / 2) * -1 + lerp.X * size_ * -1,
          lerp.Y * size_ + wing.Height, -wing.Back
        )
      end
    elseif arg12 == "Merkaba" then
      local Merkaba = #config.Merkaba
      local speed = (angleDelta2 * wing.Speed + SpeedDelta4 * Merkaba) % Merkaba
      local lerp = config.Merkaba[math.floor(speed) + 1]:Lerp(config.Merkaba[math.floor(speed) % Merkaba + 1], speed % 1)

      return CFrame.Angles(angleDelta2, angleDelta2 * 1.5, 0) * (lerp * wing.Size)
        + Vector3.new(0, wing.Height + math.sin(angleDelta2 * 2), wing.Back)
    elseif arg12 == "Cube" then
      local size = wing.Size

      local data = {
        Vector3.new(size, size, size), Vector3.new(-size, size, size),
        Vector3.new(size, -size, size), Vector3.new(-size, -size, size),
        Vector3.new(size, size, -size), Vector3.new(-size, size, -size),
        Vector3.new(size, -size, -size), Vector3.new(-size, -size, -size),
      }

      local data_11 = {
        { data[1], data[2], data[4], data[3] }, { data[5], data[6], data[8], data[7] },
        { data[1], data[5], data[6], data[2] }, { data[3], data[7], data[8], data[4] },
        { data[1], data[5], data[7], data[3] }, { data[2], data[6], data[8], data[4] },
      }

      local val60 = data_11[(SpeedDelta - 1) % #data_11 + 1]
      local speed = angleDelta2 * (wing.Speed * 0.5) + SpeedDelta * 0.25
      local val61 = math.floor(speed) % 4 + 1

      return val60[val61]:Lerp(val60[val61 % 4 + 1], speed % 1)
        + Vector3.new(0, wing.Height, wing.Back)
    elseif arg12 == "Pyramid" then
      local size = wing.Size
      local vector15 = Vector3.new(0, size, 0)
      local vector16 = Vector3.new(-size, -size, size)
      local vector17 = Vector3.new(size, -size, size)
      local vector18 = Vector3.new(size, -size, -size)
      local vector19 = Vector3.new(-size, -size, -size)

      local data = {
        { vector15, vector16, vector17 }, { vector15, vector17, vector18 },
        { vector15, vector18, vector19 }, { vector15, vector19, vector16 },
        { vector16, vector17, vector18, vector19 },
      }

      local val62 = data[(SpeedDelta - 1) % #data + 1]
      local count_8 = #val62
      local speed = angleDelta2 * (wing.Speed * 0.5) + SpeedDelta * 0.25
      local val63 = math.floor(speed) % count_8 + 1

      return val62[val63]:Lerp(val62[val63 % count_8 + 1], speed % 1)
        + Vector3.new(0, wing.Height, wing.Back)
    elseif arg12 == "MirrorPlayer" then
      local character = findFirstChild.Character

      if not character then
        return Vector3.new(0, 0, 0)
      else
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart then
          return Vector3.new(0, 0, 0)
        else
          local humanoid = character:FindFirstChildOfClass("Humanoid")
          local holonMirrorPlayerCache = _G.HolonMirrorPlayerCache

          local r = humanoid and humanoid.RigType == Enum.HumanoidRigType.R15
              and holonMirrorPlayerCache.R15
            or holonMirrorPlayerCache.R6

          local var39 = #r
          local max = math.max(1, arg13)
          local val64 = math.min(var39, math.floor((SpeedDelta - 1) * var39 / max) + 1)
          local val65 = math.floor((val64 - 1) * max / var39) + 1
          local val66 = math.floor(val64 * max / var39)
          local val67 = SpeedDelta - val65 + 1
          local val68 = math.max(1, val66 - val65 + 1)
          local findFirstChild12 = character:FindFirstChild(r[val64])

          if not findFirstChild12 or not findFirstChild12:IsA("BasePart") then
            return Vector3.new(0, -1000, 0)
          else
            local CFrame4 = humanoidRootPart.CFrame:Inverse() * findFirstChild12.CFrame
            local val69 = math.max(0.1, (wing.Size or 20) / 20 * (wing.Scale or 1) * 2)
            local size = findFirstChild12.Size * val69
            local edgeSpacing = math.max(0, (wing.EdgeSpacing or 1) * 0.18 * val69)
            local name = findFirstChild12.Name == "Head"

            local val70 = math.min(size.X, size.Y, size.Z) + math.max(size.X, size.Y, size.Z)
              * 0.2

            local val71 = math.max(0.15, (name and val70 or size.X * 0.5) + edgeSpacing)
            local val72 = math.max(0.15, (name and val70 or size.Y * 0.5) + edgeSpacing)
            local val73 = math.max(0.15, (name and val70 or size.Z * 0.5) + edgeSpacing)
            local val74 = (val67 - 1) % 6 + 1

            local speed = angleDelta2 * math.max(0.05, wing.Speed or 0) * 0.35 + (math.floor((val67 - 1) / 6) + 0.5) / math.max(1, math.ceil(val68 / 6)) * 4
              + val74 * 0.07 + val64 * 0.11

            local floor = math.floor(speed) % 4
            local var40 = speed % 1

            if val74 == 1 then
              vector12 = floor == 0 and Vector3.new(-val71 + val71 * 2 * var40, -val72, val73)
                or floor == 1 and Vector3.new(val71, -val72 + val72 * 2 * var40, val73)
                or floor == 2 and Vector3.new(val71 - val71 * 2 * var40, val72, val73)
                or Vector3.new(-val71, val72 - val72 * 2 * var40, val73)
            elseif val74 == 2 then
              vector12 = floor == 0 and Vector3.new(-val71 + val71 * 2 * var40, -val72, -val73)
                or floor == 1 and Vector3.new(val71, -val72 + val72 * 2 * var40, -val73)
                or floor == 2 and Vector3.new(val71 - val71 * 2 * var40, val72, -val73)
                or Vector3.new(-val71, val72 - val72 * 2 * var40, -val73)
            elseif val74 == 3 then
              vector12 = floor == 0 and Vector3.new(val71, -val72, -val73 + val73 * 2 * var40)
                or floor == 1 and Vector3.new(val71, -val72 + val72 * 2 * var40, val73)
                or floor == 2 and Vector3.new(val71, val72, val73 - val73 * 2 * var40)
                or Vector3.new(val71, val72 - val72 * 2 * var40, -val73)
            elseif val74 == 4 then
              vector12 = floor == 0 and Vector3.new(-val71, -val72, -val73 + val73 * 2 * var40)
                or floor == 1 and Vector3.new(-val71, -val72 + val72 * 2 * var40, val73)
                or floor == 2 and Vector3.new(-val71, val72, val73 - val73 * 2 * var40)
                or Vector3.new(-val71, val72 - val72 * 2 * var40, -val73)
            elseif val74 == 5 then
              vector12 = floor == 0 and Vector3.new(-val71 + val71 * 2 * var40, val72, -val73)
                or floor == 1 and Vector3.new(val71, val72, -val73 + val73 * 2 * var40)
                or floor == 2 and Vector3.new(val71 - val71 * 2 * var40, val72, val73)
                or Vector3.new(-val71, val72, val73 - val73 * 2 * var40)
            else
              vector12 = floor == 0 and Vector3.new(-val71 + val71 * 2 * var40, -val72, -val73)
                or floor == 1 and Vector3.new(val71, -val72, -val73 + val73 * 2 * var40)
                or floor == 2 and Vector3.new(val71 - val71 * 2 * var40, -val72, val73)
                or Vector3.new(-val71, -val72, val73 - val73 * 2 * var40)
            end

            local vector20 = Vector3.new(0, wing.Height or 0, wing.Back or 0)

            return CFrame4.Position * (val69 * (1 + (wing.EdgeSpacing or 1) * 0.08))
              + CFrame4.Rotation * vector12 + vector20
          end
        end
      end
    elseif arg12 == "Beam" then
      local count_9 = SpeedDelta % wing.Count * (math.pi * 2 / wing.Count)
      local size = wing.Size * 0.3
      local cos = math.cos(count_9)
      local sin = math.sin(count_9)
      local speed = math.sin(angleDelta2 * wing.Speed + SpeedDelta / arg13 * math.pi * 2)

      return Vector3.new(
        cos * size, speed * wing.Size + wing.Height, sin * size + wing.Back
      )
    elseif arg12 == "BackGuard" then
      local size = wing.Size
      local angle13 = SpeedDelta * 123.456
      local sin = math.sin(angle13)
      local val75 = math.cos(angle13 * 1.3)
      local BackDelta = math.abs(math.sin(angle13 * 0.7))
      local HeightDelta = math.sin(angleDelta2 * wing.Speed + SpeedDelta * 0.5)

      return Vector3.new(
        (sin * 2 - 1) * size, (val75 * 2 - 1) * (size * 0.3) + wing.Height + HeightDelta * 0.5,
        -(wing.Back + BackDelta * size * 0.5)
      )
    elseif arg12 == "Tornado" then
      local radius = wing.Radius or 5
      local topRadius = wing.TopRadius or 20
      local size = wing.Size
      local SpeedDelta6 = (SpeedDelta - 1) / (arg13 > 1 and arg13 - 1 or 1)
      local val76 = radius + (topRadius - radius) * SpeedDelta6
      local val77 = size * SpeedDelta6

      if wing.Pyramid then
        local speed = angleDelta2 * wing.Speed * 0.2 + SpeedDelta6 * 4
        local floor = math.floor(speed) % 4
        local var41 = speed % 1

        if floor == 0 then
          val24 = -val76 + val76 * 2 * var41
          val25 = val76
        elseif floor == 1 then
          val24 = val76
          val25 = val76 - val76 * 2 * var41
        elseif floor == 2 then
          val25 = -val76
          val24 = val76 - val76 * 2 * var41
        else
          val24 = -val76
          val25 = -val76 + val76 * 2 * var41
        end

        return Vector3.new(val24, val77 + wing.Height, val25 + wing.Back)
      else
        local speed = angleDelta2 * wing.Speed + SpeedDelta6 * math.pi * 4

        return Vector3.new(
          math.cos(speed) * val76, val77 + wing.Height, math.sin(speed) * val76 + wing.Back
        )
      end
    elseif arg12 == "Gyro" then
      local val78 = math.ceil(arg13 * 0.5)
      local val79 = math.ceil(arg13 * 0.8)

      if SpeedDelta <= val78 then
        local size = wing.Size
        local Speed = SpeedDelta / val78 * math.pi * 2 + angleDelta2 * wing.Speed
        vector11 = Vector3.new(math.cos(Speed) * size, math.sin(Speed) * size, 0)
      else
        if SpeedDelta <= val79 then
          local size = wing.Size
          local Speed = (SpeedDelta - val78) / (val79 - val78) * math.pi * 2 + angleDelta2 * wing.Speed
          local val80 = math.cos(Speed) * size
          local sin = math.sin(Speed)
          local rad = math.rad(45)
          vector10 = Vector3.new(-val80 * math.sin(rad), val80 * math.cos(rad), sin * size)
        else
          local speedDelta = SpeedDelta - val79
          local val81 = arg13 - val79
          local val82 = (wing.InnerSize or wing.Size * 0.6) * 0.4
          local centerType = wing.CenterType or "Sphere"

          if centerType == "Sphere" then
            local angle14 = math.acos(-1 + 2 * speedDelta / val81)
            local speed = math.sqrt(val81 * math.pi) * angle14 + angleDelta2 * wing.Speed * 2
            vector10 = Vector3.new(val82 * math.cos(speed) * math.sin(angle14), val82 * math.sin(speed) * math.sin(angle14), val82 * math.cos(angle14))
          elseif centerType == "Cube" then
            local Speed = angleDelta2 * wing.Speed
            vector10 = Vector3.new(math.clamp(math.sin(Speed + speedDelta) * val82 * 1.5, -val82, val82), math.clamp(math.cos(Speed * 1.1 + speedDelta) * val82 * 1.5, -val82, val82), math.clamp(math.sin(Speed * 1.3 + speedDelta) * val82 * 1.5, -val82, val82))
          elseif centerType == "Vertical" then
            local speed = speedDelta / val81 * math.pi * 2 + angleDelta2 * wing.Speed * 4
            vector10 = Vector3.new(math.cos(speed) * val82, math.sin(speed) * val82, 0)
          else
            local val83 = speedDelta * 13.37
            vector10 = Vector3.new(math.sin(angleDelta2 * 2 + val83) * val82, math.cos(angleDelta2 * 2.5 + val83) * val82, math.sin(angleDelta2 * 1.5 + val83) * val82)
          end
        end

        local angle15 = angle
        local cos = math.cos(angle15)
        local sin = math.sin(angle15)
        local sin14 = math.sin(angle15)
        local cos12 = math.cos(angle15)

        vector11 = Vector3.new(
          vector10.X * cos - vector10.Z * sin, vector10.Y,
          vector10.X * sin14 + vector10.Z * cos12
        )
      end

      if not vector11 then
        return Vector3.zero
      end

      return Vector3.new(vector11.X, vector11.Y + wing.Height, vector11.Z + wing.Back)
    else
      return Vector3.zero
    end
  end
end

function fn_12()
  failed = false

  if connect6 then
    connect6:Disconnect()
    connect6 = nil
  end

  angleDelta = 0
  angle = 0

  for _, item in ipairs(items10) do
    pcall(function() item.Part.Anchored = false end)
  end

  items10 = {}

  for k_5, item in pairs(items11) do
    if k_5 and k_5.Parent then
      k_5.CanCollide = item
    end
  end

  items11 = {}
end

local cframe8 = CFrame.new(548, 123, -73)
local cframe9 = CFrame.new(509, 83, -338)
local cframe10 = CFrame.new(255, -7, 449)
local items17

local function Callback()
  local tbl15 = {}

  for _, item in pairs(items17) do
    if item and item.Parent and not item.Occupant then
      table.insert(tbl15, item)
    end
  end

  if #tbl15 == 0 then
    OrionLib:MakeNotification({
      Name = "No Seat",
      Content = "No empty seats available",
      Time = 2,
    })
  else
    local CFrame5 = tbl15[math.random(1, #tbl15)]
    local character = localPlayer.Character

    if character and character:FindFirstChild("Humanoid") then
      character.Humanoid.Sit = false
      task.wait(0.1)
      character.HumanoidRootPart.CFrame = CFrame5.CFrame + Vector3.new(0, 3, 0)
      task.wait(0.1)
      CFrame5:Sit(character.Humanoid)
    end
  end
end

local data = {
  ["Cherry House"] = cframe8,
  ["Light Blue House"] = cframe9,
  ["Purple House"] = cframe10,
  ["Green House"] = CFrame.new(-534, -7, 89),
  ["Pink House"] = CFrame.new(-485, -7, -163),
}

local data_14 = {
  [1] = "Green House",
  [2] = "Pink House",
  [3] = "Purple House",
  [4] = "Light Blue House",
  [5] = "Cherry House",
}

local addParagraph

task.spawn(function()
  while true do
    task.wait(1)

    if payload.PlotReturn.Enabled then
      local character = localPlayer.Character
      local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart then
        local flag16 = false

        pcall(function()
          local plots = workspace:FindFirstChild("Plots")

          if plots then
            for i25 = 1, 5 do
              local findFirstChild13 = plots:FindFirstChild("Plot" .. i25)

              if findFirstChild13 then
                local plotSign = findFirstChild13:FindFirstChild("PlotSign")

                local thisPlotsOwners = plotSign
                  and plotSign:FindFirstChild("ThisPlotsOwners")

                if thisPlotsOwners then
                  local Value = nil
                  local Value2 = 0
                  local Value3 = thisPlotsOwners:FindFirstChild("Value")

                  if Value3 and Value3:IsA("StringValue") then
                    Value = Value3.Value
                    local timeRemainingNum = Value3:FindFirstChild("TimeRemainingNum")

                    if timeRemainingNum then
                      Value2 = timeRemainingNum.Value
                    end
                  elseif thisPlotsOwners:IsA("StringValue") then
                    Value = thisPlotsOwners.Value
                    local timeRemainingNum = thisPlotsOwners:FindFirstChild("TimeRemainingNum")

                    if timeRemainingNum then
                      Value2 = timeRemainingNum.Value
                    end
                  end

                  if Value == localPlayer.Name then
                    flag16 = true
                    local var42 = data_14[i25] or "Unknown"

                    if addParagraph then
                      addParagraph:Set("House: " .. var42 .. "\nTime Left: " .. tostring(Value2)
                        .. "s")
                    end

                    if Value2 <= 20 and Value2 > 0 then
                      local CFrame6 = data[var42]

                      if CFrame6 then
                        flag3 = true
                        local cframe11 = humanoidRootPart.CFrame
                        humanoidRootPart.CFrame = CFrame6

                        while tick() - tick() < 3 do
                          local Value4 = 0

                          if Value3 and Value3:FindFirstChild("TimeRemainingNum") then
                            Value4 = Value3.TimeRemainingNum.Value
                          elseif thisPlotsOwners:FindFirstChild("TimeRemainingNum") then
                            Value4 = thisPlotsOwners.TimeRemainingNum.Value
                          end

                          if Value4 > 20 then
                            break
                          end

                          task.wait(0.1)
                        end

                        humanoidRootPart.CFrame = cframe11
                        flag3 = false
                        task.wait(2)
                      end
                    end

                    break
                  end
                end
              end
            end
          end
        end)

        if not flag16 and addParagraph then
          addParagraph:Set("House not found (please enter a plot)")
        end
      end
    elseif addParagraph then
      addParagraph:Set("Auto reset disabled")
    end
  end
end)

local enableTrainAutomation = false
local tbl16 = {}
local set_2 = {}
items17 = {}
local items18

local function fn_20(false_)
  local character = localPlayer.Character

  if not character or not character:FindFirstChild("HumanoidRootPart") then
    return
  end

  task.spawn(function()
    local item, item45

    for _, item46 in pairs(items18()) do
      if item46.Name == "InstrumentWoodwindOcarina" then
        item45 = item46
      end

      if item46.Name == "FoodMayonnaise" then
        item = item46
      end
    end

    if false_ then
      if not item45 then
        replicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer("InstrumentWoodwindOcarina", character.HumanoidRootPart.CFrame
          * CFrame.new(0, 900, 0), Vector3.zero)
      end

      if not item then
        replicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer("FoodMayonnaise", character.HumanoidRootPart.CFrame
          * CFrame.new(0, 900, 0), Vector3.zero)
      end

      task.wait(1)

      for _, item47 in pairs((items18())) do
        if item47.Name == "InstrumentWoodwindOcarina" then
          item45 = item47
        end

        if item47.Name == "FoodMayonnaise" then
          item = item47
        end
      end

      if item45 then
        item45.RemoteFunction:InvokeServer(item45.Object, character)
        task.wait(0.1)
      end

      if item then
        item.RemoteFunction:InvokeServer(item.Object, character)
        task.wait(0.1)
      end

      pcall(function() replicatedStorage.HoldEvents.Use:FireServer(item45.Object) end)

      if item45 and item45.DropRemoteFunction then
        item45.DropRemoteFunction:InvokeServer(item45.Object, character.HumanoidRootPart.CFrame
          * CFrame.new(0, 900, 0), Vector3.new(0, 900, 0))
      end

      if item and item.DropRemoteFunction then
        item.DropRemoteFunction:InvokeServer(item.Object, character.HumanoidRootPart.CFrame
          * CFrame.new(0, 900, 0), Vector3.new(0, 900, 0))
      end
    else
      if not item45 then
        replicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer("InstrumentWoodwindOcarina", character.HumanoidRootPart.CFrame
          * CFrame.new(0, 900, 0), Vector3.zero)

        task.wait(1)
      end

      for _, item48 in pairs((items18())) do
        if item48.Name == "InstrumentWoodwindOcarina" then
          item45 = item48
        end
      end

      if item45 then
        item45.RemoteFunction:InvokeServer(item45.Object, character)
        task.wait(0.3)

        item45.DropRemoteFunction:InvokeServer(item45.Object, character.HumanoidRootPart.CFrame
          * CFrame.new(0, 900, 0), Vector3.new(0, 900, 0))
      end
    end
  end)
end

function items18()
  local tbl17 = {}

  for _, child in pairs(workspace:GetDescendants()) do
    if child:IsA("RemoteFunction") and child.Name == "HoldItemRemoteFunction" then
      local parent = child.Parent

      if parent and parent.Name == "HoldPart" then
        local parent6 = parent.Parent

        if parent6 then
          table.insert(tbl17, {
            Name = parent6.Name,
            Object = parent6,
            RemoteFunction = child,
            DropRemoteFunction = parent:FindFirstChild("DropItemRemoteFunction"),
          })
        end
      end
    end
  end

  return tbl17
end

local function Callback2()
  local character = localPlayer.Character
  local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

  if humanoidRootPart then
    local tbl18 = {}

    for _, child in pairs(workspace:GetDescendants()) do
      if child.Name:lower():find("train") or child.Name:lower():find("engine") then
        if child:IsA("BasePart") or child:IsA("Model") then
          table.insert(tbl18, child)
        end
      end
    end

    if #tbl18 > 0 then
      local CFrame7 = tbl18[1]

      humanoidRootPart.CFrame = CFrame7:IsA("Model") and CFrame7:GetModelCFrame() or CFrame7.CFrame
        + Vector3.new(0, 5, 0)
    else
      OrionLib:MakeNotification({ Name = "Error", Content = "Train not found", Time = 2 })
    end
  end
end

local function fn_21(child)
  if tbl16[child] then
    return
  end

  tbl16[child] = child:GetPropertyChangedSignal("Occupant"):Connect(function()
    local occupant = child.Occupant
    local connect7

    if occupant then
      local getPlayerFromCharacter = players:GetPlayerFromCharacter(occupant.Parent)

      if getPlayerFromCharacter and getPlayerFromCharacter == localPlayer and enableTrainAutomation then
        local userId = set_2[getPlayerFromCharacter.UserId]
        set_2[getPlayerFromCharacter.UserId] = true
        fn_20(not userId)
      end

      connect7 = nil

      connect7 = occupant:GetPropertyChangedSignal("Sit"):Connect(function()
        if not occupant.Sit then
          if enableTrainAutomation then
            fn_20(false)
          end

          connect7:Disconnect()
        end
      end)
    end
  end)

  table.insert(items17, child)
end

local function fn_22()
  for _, child in pairs(workspace:GetDescendants()) do
    if child:IsA("Seat") and child.Name == "Seat" then
      fn_21(child)
    end
  end
end

players.PlayerRemoving:Connect(fn_18)
local num8 = 0

runService.Heartbeat:Connect(function()
  if not esp.Enabled then
    if next(items15) ~= nil then
      for k_13, _ in pairs(items15) do
        fn_18(k_13)
      end
    end
  else
    local now = tick()

    if now - num8 < 0.1 then
      return
    end

    num8 = now

    for _, player in ipairs(players:GetPlayers()) do
      if player ~= localPlayer then
        local character = player.Character

        local humanoidRootPart = character
        humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

        local humanoid = character
        humanoid = character and character:FindFirstChild("Humanoid")

        local flag17 = false

        if (not esp.TargetOnly
            or esp.TargetOnly and targetSubName ~= "" and player.Name == targetSubName)
          and humanoidRootPart
          and humanoid
          and humanoid.Health > 0 then
          flag17 = true
        end

        local var43 = items15[player] or {}

        if flag17 then
          if not var43.H or var43.H.Parent ~= character then
            var43.H = Instance.new("Highlight")
            var43.H.Parent = character
            var43.H.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
          end

          var43.H.Enabled = true
          var43.H.FillColor = esp.ESPColor

          if not var43.B or var43.B.Parent ~= humanoidRootPart then
            var43.B = Instance.new("BillboardGui")
            var43.B.Parent = humanoidRootPart
            var43.B.Size = UDim2.new(0, 250, 0, 50)
            var43.B.AlwaysOnTop = true
            var43.B.ExtentsOffset = Vector3.new(0, 3, 0)

            local instance = Instance.new("Frame", var43.B)
            instance.Size = UDim2.new(1, 0, 1, 0)
            instance.BackgroundTransparency = 1

            local icon = Instance.new("ImageLabel", instance)
            icon.Name = "Icon"
            icon.Size = UDim2.new(0, 30, 0, 30)
            icon.Position = UDim2.new(0, 0, 0.5, -15)
            icon.BackgroundTransparency = 1

            icon.Image = "https://www.roblox.com/headshot-thumbnail/image?userId="
              .. player.UserId .. "&width=420&height=420&format=png"

            local nameLabel = Instance.new("TextLabel", instance)
            nameLabel.Name = "NameLabel"
            nameLabel.Size = UDim2.new(1, -35, 1, 0)
            nameLabel.Position = UDim2.new(0, 35, 0, 0)
            nameLabel.BackgroundTransparency = 1
            nameLabel.TextXAlignment = Enum.TextXAlignment.Left
            nameLabel.TextStrokeTransparency = 0
            nameLabel.Font = Enum.Font.SourceSansBold
            nameLabel.TextSize = 14

            var43.L = nameLabel
            var43.I = icon
          end

          var43.B.Enabled = esp.Names
          var43.L.Text = player.DisplayName .. " (@" .. player.Name .. ")"
          var43.L.TextColor3 = esp.ESPColor

          if esp.Tracers then
            if not var43.T then
              var43.T = Drawing.new("Line")
              var43.T.Thickness = 1
              var43.T.Transparency = 1
            end

            local screenPoint, onScreen = currentCamera:WorldToViewportPoint(humanoidRootPart.Position)

            var43.T.From = Vector2.new(
              currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y
            )

            var43.T.Color = esp.ESPColor

            if onScreen then
              var43.T.To = Vector2.new(screenPoint.X, screenPoint.Y)
              var43.T.Visible = true
            else
              var43.T.Visible = false
            end
          elseif var43.T then
            var43.T.Visible = false
          end

          if esp.Hitbox then
            humanoidRootPart.Size = Vector3.new(
              esp.HitboxSize, esp.HitboxSize, esp.HitboxSize
            )

            humanoidRootPart.Transparency = 0.5
            humanoidRootPart.Color = esp.ESPColor
            humanoidRootPart.CanCollide = false
          else
            humanoidRootPart.Size = Vector3.new(2, 2, 1)
            humanoidRootPart.Transparency = 1
          end

          items15[player] = var43
        else
          fn_18(player)

          if humanoidRootPart and humanoidRootPart.Parent then
            humanoidRootPart.Size = Vector3.new(2, 2, 1)
            humanoidRootPart.Transparency = 1
          end
        end
      end
    end
  end
end)

userInputService.JumpRequest:Connect(function()
  if infiniteJump and localPlayer.Character then
    local humanoid = localPlayer.Character:FindFirstChild("Humanoid")

    if humanoid then
      humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
  end
end)

runService.Stepped:Connect(function(delta, delta_)
  if not (not (flag4 or useWalkSpeed or useJumpPower or antiFire or antiGrab or noclip)) then
    local character = localPlayer.Character

    if character then
      local humanoid = useWalkSpeed or useJumpPower or antiGrab
          and character:FindFirstChild("Humanoid")
        or nil

      local humanoidRootPart = useWalkSpeed and character:FindFirstChild("HumanoidRootPart")
        or nil

      if flag4 then
        for _, item in ipairs((fn_14())) do
          for _, child in ipairs(item:GetDescendants()) do
            if child:IsA("BasePart") then
              child.CanCollide = false
            end
          end
        end
      end

      if humanoid then
        if useWalkSpeed and humanoidRootPart and humanoid.MoveDirection.Magnitude > 0 then
          local val84 = math.max(0, walkSpeed - 16)

          humanoidRootPart.CFrame = humanoidRootPart.CFrame
            + humanoid.MoveDirection * (val84 * delta_)
        end

        if useJumpPower then
          humanoid.UseJumpPower = true
          humanoid.JumpPower = jumpPower

          if not humanoid.UseJumpPower then
            humanoid.JumpHeight = jumpPower * 0.2
          end
        end
      end

      if antiFire then
        for _, child in ipairs(character:GetDescendants()) do
          if child:IsA("Fire") then
            child:Destroy()
          end
        end
      end

      if antiGrab then
        local head = character:FindFirstChild("Head")
        local isHeld = localPlayer:FindFirstChild("IsHeld")
        local partOwner = head and head:FindFirstChild("PartOwner") or isHeld and isHeld.Value

        local struggle = replicatedStorage:FindFirstChild("CharacterEvents")
          and replicatedStorage.CharacterEvents:FindFirstChild("Struggle")

        if partOwner then
          for _, child in ipairs(character:GetChildren()) do
            if child:IsA("BasePart") then
              child.Anchored = true
            end
          end

          if struggle then
            struggle:FireServer(localPlayer)
          end
        elseif not (antiExplosion and humanoid and humanoid:FindFirstChild("Ragdolled")
          and humanoid.Ragdolled.Value) then
          for _, child in ipairs(character:GetChildren()) do
            if child:IsA("BasePart") then
              child.Anchored = false
            end
          end
        end
      end

      if noclip then
        for _, child in ipairs(character:GetDescendants()) do
          if child:IsA("BasePart") and child.CanCollide then
            child.CanCollide = false
          end
        end
      end
    end
  end
end)

workspace.DescendantAdded:Connect(function(descendant)
  if antiExplosion and descendant:IsA("Explosion") then
    descendant.BlastPressure = 0
    descendant.BlastRadius = 0
    descendant.Visible = false

    task.wait()
    descendant:Destroy()
  end
end)

function setAntiLagEnabled(AntiLag)
  _G.AntiLag = AntiLag

  local g12 = _G

  g12.HolonAntiLag = _G.HolonAntiLag
    or { States = setmetatable({}, { __mode = "k" }), Conns = {} }

  for _, item in ipairs(_G.HolonAntiLag.Conns) do
    item:Disconnect()
  end

  local fn_23

  if AntiLag then
    _G.CrazyLine = false
    _G.RainbowLine = false

    invisibleLineEnabled = false

    if UIElements.LineToggle and UIElements.LineToggle.Set then
      pcall(function() UIElements.LineToggle:Set(false) end)
    end

    if UIElements.RainbowLineToggle and UIElements.RainbowLineToggle.Set then
      pcall(function() UIElements.RainbowLineToggle:Set(false) end)
    end

    if UIElements.InvisibleLineToggle and UIElements.InvisibleLineToggle.Set then
      pcall(function() UIElements.InvisibleLineToggle:Set(false) end)
    end

    for _, player in ipairs(players:GetPlayers()) do
      local humanoidRootPart = player ~= localPlayer and player.Character
        and player.Character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart then
        pcall(function() grabEvents.DestroyGrabLine:FireServer(humanoidRootPart) end)
      end
    end

    function fn_23(instance, false_2)
      if not instance then
        return
      end

      local Enabled = _G.HolonAntiLag.States[instance]

      if false_2 then
        if not Enabled or not instance.Parent then
          return
        end

        pcall(function()
          if Enabled.Enabled ~= nil then
            instance.Enabled = Enabled.Enabled
          end

          if Enabled.Transparency ~= nil then
            instance.Transparency = Enabled.Transparency
          end

          if Enabled.BlastPressure ~= nil then
            instance.BlastPressure = Enabled.BlastPressure
          end

          if Enabled.BlastRadius ~= nil then
            instance.BlastRadius = Enabled.BlastRadius
          end

          if Enabled.Visible ~= nil then
            instance.Visible = Enabled.Visible
          end
        end)

        _G.HolonAntiLag.States[instance] = nil
      else
        if Enabled == nil then
          Enabled = {}
          _G.HolonAntiLag.States[instance] = Enabled
        end

        local particleEmitter = instance:IsA("ParticleEmitter")

        local trail = particleEmitter or instance:IsA("Trail") or instance:IsA("Beam") or instance:IsA("Smoke")
          or instance:IsA("Fire") or instance:IsA("Sparkles")
          or instance:IsA("Highlight") and instance.Name:find("Line")

        if trail then
          if Enabled.Enabled == nil then
            Enabled.Enabled = instance.Enabled
          end

          instance.Enabled = false
        elseif instance:IsA("Explosion") then
          if Enabled.BlastPressure == nil then
            Enabled.BlastPressure = instance.BlastPressure
            Enabled.BlastRadius = instance.BlastRadius
            Enabled.Visible = instance.Visible
          end

          instance.BlastPressure = 0
          instance.BlastRadius = 0
          instance.Visible = false
        elseif instance:IsA("Decal") or instance:IsA("Texture") then
          if Enabled.Transparency == nil then
            Enabled.Transparency = instance.Transparency
          end

          instance.Transparency = 1
        elseif instance:IsA("BloomEffect") or instance:IsA("BlurEffect") or instance:IsA("SunRaysEffect")
          or instance:IsA("ColorCorrectionEffect") or instance:IsA("DepthOfFieldEffect") then
          if Enabled.Enabled == nil then
            Enabled.Enabled = instance.Enabled
          end

          instance.Enabled = false
        end
      end
    end

    for _, item in ipairs({ workspace, lighting }) do
      for _, child in ipairs(item:GetDescendants()) do
        fn_23(child, false)
      end

      local descendantAdded = item.DescendantAdded

      table.insert(
        _G.HolonAntiLag.Conns, descendantAdded:Connect(function(descendant_) fn_23(descendant_, false) end)
      )
    end
  else
    for k_14 in pairs(_G.HolonAntiLag.States) do
      local function fn_24(instance)
        if not instance then
          return
        end

        local Enabled = _G.HolonAntiLag.States[instance]

        if not Enabled or not instance.Parent then
          return
        end

        pcall(function()
          if Enabled.Enabled ~= nil then
            instance.Enabled = Enabled.Enabled
          end

          if Enabled.Transparency ~= nil then
            instance.Transparency = Enabled.Transparency
          end

          if Enabled.BlastPressure ~= nil then
            instance.BlastPressure = Enabled.BlastPressure
          end

          if Enabled.BlastRadius ~= nil then
            instance.BlastRadius = Enabled.BlastRadius
          end

          if Enabled.Visible ~= nil then
            instance.Visible = Enabled.Visible
          end
        end)

        _G.HolonAntiLag.States[instance] = nil
      end

      fn_24(k_14)
    end
  end
end

function setAntiLoopEnabled(AntiLoop)
  _G.AntiLoop = AntiLoop

  if _G.HolonAntiLoopConn then
    _G.HolonAntiLoopConn:Disconnect()
    _G.HolonAntiLoopConn = nil
  end

  if not AntiLoop then
    return
  end

  _G.HolonAntiLoopConn = runService.Heartbeat:Connect(function()
    local character = localPlayer.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if _G.AntiLoop and humanoidRootPart and humanoid and humanoid.Health > 0 then
      humanoidRootPart.CFrame = CFrame.new(515, 82, -346)
      humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
    end
  end)
end

function setAntiNetworkEnabled(AntiNetwork)
  _G.AntiNetwork = AntiNetwork

  if _G.HolonAntiNetworkConn then
    _G.HolonAntiNetworkConn:Disconnect()
    _G.HolonAntiNetworkConn = nil
  end

  if not AntiNetwork then
    return
  end

  _G.HolonAntiNetworkNext = 0
  _G.HolonAntiNetworkState.nextItemRefresh = 0
  _G.HolonAntiNetworkState.nextPartRefresh = 0
  _G.HolonAntiNetworkState.nextOwnerRefresh = 0

  resetAntiNetworkBurgerCache()

  _G.HolonAntiNetworkConn = runService.Heartbeat:Connect(function()
    local character = localPlayer.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
    local antiNetwork = _G.AntiNetwork and character and humanoidRootPart
    local refreshAntiNetworkBurger_, holdRemote, dropRemote, spawnRemote

    if antiNetwork then
      local now = tick()
      refreshAntiNetworkBurger_ = refreshAntiNetworkBurger(now)

      if not refreshAntiNetworkBurger_ and now >= (_G.HolonAntiNetworkNext or 0) then
        spawnRemote = _G.HolonAntiNetworkState.spawnRemote

        if spawnRemote then
          pcall(function()
            spawnRemote:InvokeServer(
              "FoodHamburger", humanoidRootPart.CFrame * CFrame.new(0, 4, -3), Vector3.zero
            )
          end)
        end

        _G.HolonAntiNetworkNext = now + 0.75
        return
      end

      if not refreshAntiNetworkBurger_ then
        return
      end

      if now >= (_G.HolonAntiNetworkState.nextOwnerRefresh or 0) then
        local parts = _G.HolonAntiNetworkState.parts

        if parts then
          for i26 = 1, #parts do
            local part = parts[i26]

            if part and part.Parent then
              setNetworkOwner:FireServer(part, humanoidRootPart.CFrame)
            end
          end
        end

        _G.HolonAntiNetworkState.nextOwnerRefresh = now + 0.12
      end

      if now >= (_G.HolonAntiNetworkNext or 0) then
        holdRemote = _G.HolonAntiNetworkState.holdRemote
        dropRemote = _G.HolonAntiNetworkState.dropRemote

        if holdRemote then
          pcall(function() holdRemote:InvokeServer(refreshAntiNetworkBurger_, character) end)
        end

        if _G.HolonAntiNetworkState.useRemote then
          pcall(function() _G.HolonAntiNetworkState.useRemote:FireServer(refreshAntiNetworkBurger_) end)
        end

        if dropRemote then
          pcall(function()
            dropRemote:InvokeServer(
              refreshAntiNetworkBurger_, humanoidRootPart.CFrame * CFrame.new(0, 6, 0), Vector3.new(0, 6, 0)
            )
          end)
        end

        _G.HolonAntiNetworkNext = now + 0.25
      end
    end
  end)
end

local cframe12, extinguishPart

task.spawn(function()
  while true do
    if not (antiExplosion or antiFire) then
      task.wait(0.5)
    else
      task.wait(0.1)
    end

    local character = localPlayer.Character

    if character then
      if antiExplosion then
        local humanoid = character:FindFirstChild("Humanoid")

        if humanoid then
          local ragdolled = humanoid:FindFirstChild("Ragdolled")

          if ragdolled and ragdolled.Value then
            for _, child in ipairs(character:GetChildren()) do
              if child:IsA("BasePart") then
                child.Anchored = true
              end
            end
          else
            for _, child in ipairs(character:GetChildren()) do
              if child:IsA("BasePart") then
                child.Anchored = false
              end
            end
          end
        end
      end

      if antiFire then
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

        local fireLight = humanoidRootPart
          and (humanoidRootPart:FindFirstChild("FireLight")
            or humanoidRootPart:FindFirstChild("FireParticleEmitter"))

        if not extinguishPart then
          local map = workspace:FindFirstChild("Map")

          local hole = map
          hole = map and map:FindFirstChild("Hole")

          local poisonBigHole = hole
          poisonBigHole = hole and hole:FindFirstChild("PoisonBigHole")

          extinguishPart = poisonBigHole and poisonBigHole:FindFirstChild("ExtinguishPart")

          if extinguishPart then
            cframe12 = extinguishPart.CFrame
          end
        end

        if extinguishPart then
          if fireLight then
            extinguishPart.CFrame = humanoidRootPart.CFrame
          elseif cframe12 then
            extinguishPart.CFrame = cframe12
          end
        end
      end
    end
  end
end)

local function fn_25()
  local localSettings = payload.LocalSettings

  if not localSettings then
    return
  end

  walkSpeed = localSettings.WalkSpeed or walkSpeed
  jumpPower = localSettings.JumpPower or jumpPower
  useWalkSpeed = localSettings.UseWalkSpeed or false
  useJumpPower = localSettings.UseJumpPower or false
  infiniteJump = localSettings.InfiniteJump or false
  noclip = localSettings.Noclip or false
  antiExplosion = localSettings.AntiExplosion or false
  antiFire = localSettings.AntiFire or false
  antiGrab = localSettings.AntiGrab or false
  setAntiLagEnabled(localSettings.AntiLag or false)
  setAntiLoopEnabled(localSettings.AntiLoop or false)
  setAntiNetworkEnabled(localSettings.AntiNetwork or false)

  _G.AntiKickToy = localSettings.AntiKick or false
  _G.AutoAttacker = localSettings.AutoAttacker or false

  counterMode = localSettings.CounterMode or "Repulsion"
  currentMode = localSettings.CurrentMode or currentMode
  combinedActive = localSettings.CombinedActive or false
  followMethod = localSettings.FollowMethod or followMethod
  useOtherToys = localSettings.UseOtherToys or false
  autoWidth = localSettings.AutoWidth or true
  lowLatencyMode = localSettings.LowLatencyMode or false

  if localSettings.Esp then
    esp = localSettings.Esp
  end

  vflyEnabled = localSettings.VFlyEnabled or false
  vflySpeed = localSettings.VFlySpeed or 1
  saEnabled = localSettings.SilentAim or false
  targetMainName = localSettings.TargetMainName or ""
  targetSubName = localSettings.TargetSubName or ""
  selectedItemName = localSettings.SelectedItemName or "All Toys"
  pianoEnabled = localSettings.PianoEnabled or false
  pianoFollowEnabled = localSettings.PianoFollowEnabled or true

  if localSettings.Aura then
    _G.DeathAura = localSettings.Aura.Kill or false
    _G.AttractionAura = localSettings.Aura.Attraction or false
    _G.FlingAura = localSettings.Aura.Fling or false
    _G.FlingStrength = localSettings.Aura.FlingStrength or 400

    local g13 = _G
    g13.FlingTarget = localSettings.Aura.FlingTarget or "Player"

    _G.TornadoAura = localSettings.Aura.Tornado or false
    _G.TornadoAuraRange = 60
    _G.TornadoAuraRadius = localSettings.Aura.TornadoRadius or 10
    _G.TornadoAuraHeight = localSettings.Aura.TornadoHeight or 28
    _G.TornadoAuraSpeed = localSettings.Aura.TornadoSpeed or 8
  end
end

local fn_26

local function fn_27(result)
  if not result then
    return
  end

  fn_26(payload, result)
  fn_25()

  task.spawn(function()
    task.wait(0.5)

    if UIElements then
      local function fn_28(arg15, arg16)
        if arg15 and arg15.Set then
          pcall(function() arg15:Set(arg16) end)
        end
      end

      fn_28(UIElements.WalkSpeedSlider, walkSpeed)
      fn_28(UIElements.WalkSpeedToggle, useWalkSpeed)
      fn_28(UIElements.JumpPowerSlider, jumpPower)
      fn_28(UIElements.AnimSpeedSlider, payload.AnimSpeed * 10)
      fn_28(UIElements.JumpPowerToggle, useJumpPower)
      fn_28(UIElements.NoclipToggle, noclip)
      fn_28(UIElements.InfiniteJumpToggle, infiniteJump)
      fn_28(UIElements.EffectToggle, failed)
      fn_28(UIElements.CombinedToggle, combinedActive)
      fn_28(UIElements.FollowMethodDropdown, followMethod)
      fn_28(UIElements.MapPlayersToggle, showPlayers)
      fn_28(UIElements.MapNamesToggle, Visible)
      fn_28(UIElements.MapIconsToggle, Visible2)
      fn_28(UIElements.SpinGrabToggle, payload.GrabMod.Spin)
      fn_28(UIElements.MapZoomSlider, Default)

      _G.HolonRefreshCombinedSlotEditor()

      fn_28(UIElements.DecoyFollowToggle, trackTarget)
      fn_28(UIElements.DecoySpeedSlider, trackingSpeed)
      fn_28(UIElements.DecoyNoclipToggle, flag4)
      fn_28(UIElements.DecoyFlyToggle, flight)
    end
  end)
end

function fn_26(payload4, items19)
  for k_15, item in pairs(items19) do
    if type(item) == "table" and type(payload4[k_15]) == "table" then
      fn_26(payload4[k_15], item)
    else
      payload4[k_15] = item
    end
  end
end

local function computeOptions()
  local gsubs = {}

  if not isfolder("holon_config") then
    makefolder("holon_config")
  end

  for _, item in ipairs(listfiles("holon_config")) do
    if item:sub(-5) == ".json" then
      local gsub = item:gsub("holon_config\\", ""):gsub("holon_config/", "")
      table.insert(gsubs, gsub)
    end
  end

  if #gsubs == 0 then
    table.insert(gsubs, "No Files")
  end

  return gsubs
end

if not payload.UI then
  payload.UI = {
    Transparency = 0.1,
    BackgroundColor = Color3.fromRGB(25, 25, 25),
    AccentColor = Color3.fromRGB(128, 128, 128),
    BackgroundImage = "",
  }
end

local function checkIntegrity3()
  if not payload.UI then
    payload.UI = {
      Transparency = 0.1,
      BackgroundColor = Color3.fromRGB(25, 25, 25),
      AccentColor = Color3.fromRGB(128, 128, 128),
      BackgroundImage = "",
    }
  end

  local horionUI = coreGui:FindFirstChild("HorionUI")

  if not horionUI then
    horionUI = localPlayer:FindFirstChild("PlayerGui")
      and localPlayer.PlayerGui:FindFirstChild("HorionUI")
  end

  if horionUI then
    local main = horionUI:FindFirstChild("Main")

    if not main then
      for _, child in ipairs(horionUI:GetChildren()) do
        if child:IsA("Frame") and child:FindFirstChild("TopBar") then
          main = child
          break
        end
      end
    end

    if main then
      local backgroundColor = payload.UI.BackgroundColor

      local color = backgroundColor
      color = backgroundColor or Color3.fromRGB(25, 25, 25)

      local transparency = payload.UI.Transparency or 0.1
      local accentColor = payload.UI.AccentColor

      local color3 = accentColor
      color3 = accentColor or Color3.fromRGB(128, 128, 128)

      main.BackgroundColor3 = color
      main.BackgroundTransparency = transparency

      for _, child in ipairs(main:GetDescendants()) do
        if child:IsA("UIStroke") then
          child.Color = color3
        end

        if child:IsA("Frame") and child.Name == "Line" then
          child.BackgroundColor3 = color3
        end

        if child:IsA("Frame") and (child.Name == "SideBar" or child.Name == "TopBar") then
          child.BackgroundColor3 = color
          child.BackgroundTransparency = transparency

          if child.Name == "TopBar" then
            local uiCorner = child:FindFirstChild("UICorner")

            local instance = uiCorner
            instance = uiCorner or Instance.new("UICorner", child)
            instance.CornerRadius = UDim.new(0, 9)
          end
        end

        if child:IsA("TextButton") and child.BackgroundTransparency < 1 then
          child.BackgroundColor3 = color
          child.BackgroundTransparency = transparency
        end
      end

      local uiCorner = main:FindFirstChild("UICorner")

      local instance = uiCorner
      instance = uiCorner or Instance.new("UICorner", main)
      instance.CornerRadius = UDim.new(0, 9)

      local customBG = main:FindFirstChild("CustomBG")

      if payload.UI.BackgroundImage and payload.UI.BackgroundImage ~= "" then
        if not customBG then
          customBG = Instance.new("ImageLabel")
          customBG.Name = "CustomBG"
          customBG.Parent = main
          customBG.Size = UDim2.new(1, 0, 1, 0)
          customBG.Position = UDim2.new(0, 0, 0, 0)
          customBG.ZIndex = 0
          customBG.BackgroundTransparency = 1
        end

        local Image = tostring(payload.UI.BackgroundImage)

        if not Image:match("^rbxassetid://") then
          Image = "rbxassetid://" .. Image
        end

        customBG.Image = Image
        customBG.ImageTransparency = transparency
        customBG.Visible = true
      elseif customBG then
        customBG.Visible = false
      end
    end
  end
end

KeyFileName = "HolonHub_Key.txt"
CorrectKey = "holox"
OrionUrl = "https://raw.githubusercontent.com/hololove1021/HolonHUB/refs/heads/main/important/source/original.txt"
topBarFlowMessages = { "Welcome to Holon HUB", "discord.gg/EHBXqgZZYN" }
centerFlowPixelsPerSecond = 220
topBarFlowPixelsPerSecond = 120
topBarFlowTextSize = 20
topBarFlowHeight = 24
topBarFlowBaseWidth = 420
topBarFlowStartY = 16
topBarFlowLeftInset = 280
topBarFlowRightInset = 100
topBarFlowTravelPadding = 20
topBarFlowExitOffset = 20

function formatPlayerOption(player)
  return player.DisplayName .. " (@" .. player.Name .. ")"
end

function getPList(true_2)
  local playerOptions = {}

  if true_2 then
    table.insert(playerOptions, "None")
  end

  for _, player in ipairs(players:GetPlayers()) do
    table.insert(playerOptions, formatPlayerOption(player))
  end

  return playerOptions
end

function parseSelectedPlayerName(text_)
  if not text_ or text_ == "Please Select" or text_ == "None" or text_ == "..." then
    return ""
  end

  return text_:match("@([^)]+)") or ""
end

function getPlayerDropdownIcon(arg17)
  local parseSelectedPlayerName_ = parseSelectedPlayerName(arg17)
  local findFirstChild14 = parseSelectedPlayerName_ ~= "" and players:FindFirstChild(parseSelectedPlayerName_) or nil

  if not findFirstChild14 then
    return nil
  end

  return string.format(
    "rbxthumb://type=AvatarHeadShot&id=%d&w=100&h=100", findFirstChild14.UserId
  )
end

function withPlayerDropdownStyle(Options)
  Options.Options = Options.Options or getPList(Options.IncludeNone)
  Options.RefreshProvider = Options.RefreshProvider or function() return getPList(Options.IncludeNone) end
  Options.IconProvider = getPlayerDropdownIcon
  Options.OptionIconProvider = getPlayerDropdownIcon
  Options.SelectedIconProvider = getPlayerDropdownIcon
  Options.HeaderHeight = 52
  Options.OptionHeight = 40
  Options.MaxVisibleOptions = 4
  Options.OptionTextSize = 15
  Options.SelectedTextSize = 15
  Options.IconSize = 24

  return Options
end

registeredPlayerDropdowns = registeredPlayerDropdowns or {}

playerDropdownIconRefreshTokens = playerDropdownIconRefreshTokens
  or setmetatable({}, { __mode = "k" })

playerDropdownIconConnections = playerDropdownIconConnections
  or setmetatable({}, { __mode = "k" })

function isPlayerDropdownAlive(alive)
  return alive and alive.Instance and type(alive.Refresh) == "function"
    and type(alive.Set) == "function"
end

local function fn_29(instance)
  if not (not (instance and (instance:IsA("TextLabel") or instance:IsA("TextButton")))) then
    local Text = getPlayerDropdownIcon(instance.Text)
    local holonPlayerOptionIcon = instance:FindFirstChild("HolonPlayerOptionIcon")
    local holonPlayerOptionPadding = instance:FindFirstChild("HolonPlayerOptionPadding")

    if not Text then
      if holonPlayerOptionIcon then
        holonPlayerOptionIcon.Visible = false
      end

      return
    end

    if not holonPlayerOptionPadding then
      local holonPlayerOptionPadding2 = Instance.new("UIPadding")
      holonPlayerOptionPadding2.Name = "HolonPlayerOptionPadding"
      holonPlayerOptionPadding2.PaddingLeft = UDim.new(0, 28)
      holonPlayerOptionPadding2.Parent = instance
    end

    if not holonPlayerOptionIcon then
      holonPlayerOptionIcon = Instance.new("ImageLabel")
      holonPlayerOptionIcon.Name = "HolonPlayerOptionIcon"
      holonPlayerOptionIcon.BackgroundTransparency = 1
      holonPlayerOptionIcon.AnchorPoint = Vector2.new(0, 0.5)
      holonPlayerOptionIcon.Position = UDim2.new(0, 4, 0.5, 0)
      holonPlayerOptionIcon.Size = UDim2.new(0, 20, 0, 20)
      holonPlayerOptionIcon.ZIndex = instance.ZIndex + 1
      holonPlayerOptionIcon.Parent = instance
    end

    holonPlayerOptionIcon.Image = Text
    holonPlayerOptionIcon.Visible = true
  end
end

local function fn_30(arg18)
  local instance = arg18 and arg18.Instance

  if not instance then
    return
  end

  for _, child in ipairs(instance:GetDescendants()) do
    if child:IsA("TextLabel") or child:IsA("TextButton") then
      fn_29(child)
    end
  end
end

function scheduleDropdownPlayerIconRefresh(dropdown_, arg19)
  if not isPlayerDropdownAlive(dropdown_) then
    return
  end

  local val85 = (playerDropdownIconRefreshTokens[dropdown_] or 0) + 1
  playerDropdownIconRefreshTokens[dropdown_] = val85

  task.spawn(function()
    if arg19 and arg19 > 0 then
      task.wait(arg19)
    end

    if playerDropdownIconRefreshTokens[dropdown_] ~= val85 then
      return
    end

    if isPlayerDropdownAlive(dropdown_) then
      pcall(fn_30, dropdown_)
    end
  end)
end

function bindPlayerDropdownIconRefresh(dropdown)
  if not isPlayerDropdownAlive(dropdown) or playerDropdownIconConnections[dropdown] then
    return
  end

  playerDropdownIconConnections[dropdown] = dropdown.Instance.DescendantAdded:Connect(function(descendant)
    if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
      task.defer(fn_29, descendant)
    end
  end)
end

function hookPlayerDropdownMethods(dropdown)
  if not isPlayerDropdownAlive(dropdown) or dropdown._HolonPlayerIconHooksApplied then
    return
  end

  dropdown._HolonPlayerIconHooksApplied = true
  local refresh = dropdown.Refresh

  function dropdown:Refresh(...)
    local args = { refresh(self, ...) }
    scheduleDropdownPlayerIconRefresh(self, 0.03)
    return table.unpack(args)
  end

  local set = dropdown.Set

  function dropdown:Set(...)
    local args = { set(self, ...) }
    scheduleDropdownPlayerIconRefresh(self, 0.03)
    return table.unpack(args)
  end
end

function refreshSinglePlayerDropdown(dropdown)
  local value_, pList

  if not (not isPlayerDropdownAlive(dropdown)) then
    local holonPlayerOptionsProvider = dropdown._HolonPlayerOptionsProvider or getPList
    value_ = dropdown.Value

    local var44
    var44, pList = pcall(holonPlayerOptionsProvider)

    if not var44 or type(pList) ~= "table" then
      pList = getPList()
    end

    local pcall_ = pcall(function() dropdown:Refresh(pList, true) end)

    if value_ and value_ ~= "" and value_ ~= "..." then
      local parseSelectedPlayerName_2 = parseSelectedPlayerName(value_)

      if parseSelectedPlayerName_2 ~= "" then
        local findFirstChild15 = players:FindFirstChild(parseSelectedPlayerName_2)

        if findFirstChild15 then
          value_ = formatPlayerOption(findFirstChild15)
        end
      end

      if pcall_ then
        pcall(function() dropdown:Set(value_) end)
      end
    end

    scheduleDropdownPlayerIconRefresh(dropdown, 0.03)
  end
end

function bindPlayerDropdownOpenRefresh(dropdown)
  if not (not isPlayerDropdownAlive(dropdown) or dropdown._HolonPlayerOpenRefreshConnection) then
    local f = dropdown.Instance and dropdown.Instance:FindFirstChild("F")
    local textButton = f and f:FindFirstChildWhichIsA("TextButton")

    if not textButton then
      return
    end

    dropdown._HolonPlayerOpenRefreshConnection = textButton.MouseButton1Click:Connect(function()
      task.defer(function()
        if type(dropdown.RefreshFromProvider) == "function" then
          pcall(function() dropdown:RefreshFromProvider() end)
          scheduleDropdownPlayerIconRefresh(dropdown, 0.03)
        else
          refreshSinglePlayerDropdown(dropdown)
        end
      end)
    end)
  end
end

function registerPlayerDropdown(dropdown, _HolonPlayerOptionsProvider)
  local _HolonPlayerOptionsProvider2 = _HolonPlayerOptionsProvider or getPList
  dropdown._HolonPlayerOptionsProvider = _HolonPlayerOptionsProvider2
  table.insert(registeredPlayerDropdowns, { dropdown = dropdown, optionsProvider = _HolonPlayerOptionsProvider2 })
  hookPlayerDropdownMethods(dropdown)
  bindPlayerDropdownIconRefresh(dropdown)
  bindPlayerDropdownOpenRefresh(dropdown)
  refreshSinglePlayerDropdown(dropdown)
  return dropdown
end

function refreshRegisteredPlayerDropdowns()
  for i27 = #registeredPlayerDropdowns, 1, -1 do
    local dropdown = registeredPlayerDropdowns[i27].dropdown

    if not isPlayerDropdownAlive(dropdown) then
      local playerDropdownIconConnection = playerDropdownIconConnections[dropdown]

      if playerDropdownIconConnection then
        playerDropdownIconConnection:Disconnect()
        playerDropdownIconConnections[dropdown] = nil
      end

      playerDropdownIconRefreshTokens[dropdown] = nil
      table.remove(registeredPlayerDropdowns, i27)
    else
      refreshSinglePlayerDropdown(dropdown)
    end
  end
end

local g14 = _G
g14.HolonPlayerDropdownRefreshConnections = _G.HolonPlayerDropdownRefreshConnections or {}

for k_16, item in pairs(_G.HolonPlayerDropdownRefreshConnections) do
  local connection = item

  if connection then
    pcall(function() connection:Disconnect() end)
  end

  _G.HolonPlayerDropdownRefreshConnections[k_16] = nil
end

local playerAdded = players.PlayerAdded

_G.HolonPlayerDropdownRefreshConnections.PlayerAdded = playerAdded:Connect(function()
  task.wait(0.2)
  refreshRegisteredPlayerDropdowns()
end)

local playerRemoving = players.PlayerRemoving

_G.HolonPlayerDropdownRefreshConnections.PlayerRemoving = playerRemoving:Connect(function()
  task.wait(0.2)
  refreshRegisteredPlayerDropdowns()
end)

_G.HolonPlayerDropdownRefreshToken = (_G.HolonPlayerDropdownRefreshToken or 0) + 1

task.spawn(function(arg20)
  while _G.HolonPlayerDropdownRefreshToken == arg20 do
    task.wait(2)
    refreshRegisteredPlayerDropdowns()
  end
end, _G.HolonPlayerDropdownRefreshToken)

modeNames = {
  Wing = "Wings (Wing)",
  Heart = "Heart (Heart)",
  Star = "Star (Star)",
  Vortex = "Vortex (Vortex)",
  Sphere = "Sphere (Sphere)",
  Rotate = "Rotate (Rotate)",
  Cat = "Cat (Cat)",
  Pet = "Pet (Pet)",
  Text = "Text (Text)",
  MagicCircle = "Magic Circle (MagicCircle)",
  MagicCircle2 = "Magic Circle 2 (MagicCircle2)",
  MagicCircle3 = "Magic Circle 3 (MagicCircle3)",
  FloatStone = "Floating Stone (FloatStone)",
  Merkaba = "Merkaba (Merkaba)",
  Cube = "Cube (Cube)",
  Pyramid = "Pyramid (Pyramid)",
  MirrorPlayer = "Mirror Player (MirrorPlayer)",
  Beam = "Beam (Beam)",
  BackGuard = "Back Guard (BackGuard)",
  Tornado = "Tornado (Tornado)",
  Gyro = "Gyro (Gyro)",
  Draw3D = "3D Drawing (Draw3D)",
  None = "None",
}

modeKeys = {}

for k_17, item in pairs(modeNames) do
  modeKeys[item] = k_17
end

function getModeList()
  local tbl19 = {}

  for _, item in ipairs({
    "Wing", "Heart", "Star", "Vortex", "Sphere", "Rotate", "Cat", "Pet", "Text", "MagicCircle",
    "MagicCircle2", "MagicCircle3", "FloatStone", "Merkaba", "Cube", "Pyramid", "MirrorPlayer",
    "Beam", "BackGuard", "Tornado", "Gyro", "Draw3D",
  }) do
    table.insert(tbl19, modeNames[item])
  end

  return tbl19
end

function startHolonOverlayLoops()
  _G.HolonOverlayLoopToken = (_G.HolonOverlayLoopToken or 0) + 1
  local holonOverlayLoopToken = _G.HolonOverlayLoopToken

  task.spawn(function()
    local function fn_31()
      local horionUI = coreGui:FindFirstChild("HorionUI")

      if not horionUI then
        return nil
      else
        local main = horionUI:FindFirstChild("Main")

        if not main then
          for _, child in ipairs(horionUI:GetChildren()) do
            if child:IsA("Frame") and child:FindFirstChild("TopBar") then
              main = child
              break
            end
          end
        end

        return main
      end
    end

    local function fn_32()
      local instance = fn_31()
      return instance and instance:FindFirstChild("TopBar")
    end

    local function fn_33()
      local var45 = fn_32()

      if not var45 then
        return 220
      end

      return math.max(120, var45.AbsoluteSize.X - topBarFlowLeftInset - topBarFlowRightInset)
    end

    local function Visible3()
      local var46 = fn_31()
      local var47 = fn_32()

      if not var46 or not var47 then
        return false
      end

      if not var46.Visible or not var47.Visible then
        return false
      end

      return var46.AbsoluteSize.Y > var47.AbsoluteSize.Y + 12
    end

    local instance, text

    local function fn_34()
      if instance and instance.Parent then
        return instance
      else
        local items20 = fn_32()

        if not items20 then
          return nil
        end

        for _, child in ipairs(items20:GetDescendants()) do
          if (child:IsA("TextLabel") or child:IsA("TextButton"))
            and type(child.Text) == "string" then
            if child.Text:find("Holon HUB", 1, true) then
              instance = child
              text = child.Text
              return child
            end
          end
        end

        return nil
      end
    end

    local holonTitleInfoLabel

    local function fn_35()
      if holonTitleInfoLabel and holonTitleInfoLabel.Parent then
        return holonTitleInfoLabel
      else
        local holonTitleInfoLabel_ = fn_32()

        if not holonTitleInfoLabel_ then
          return nil
        end

        holonTitleInfoLabel = holonTitleInfoLabel_:FindFirstChild("HolonTitleInfoLabel")

        if holonTitleInfoLabel then
          return holonTitleInfoLabel
        end

        holonTitleInfoLabel = Instance.new("TextLabel")
        holonTitleInfoLabel.Name = "HolonTitleInfoLabel"
        holonTitleInfoLabel.Parent = holonTitleInfoLabel_
        holonTitleInfoLabel.BackgroundTransparency = 1
        holonTitleInfoLabel.Size = UDim2.new(0, 180, 0, 18)
        holonTitleInfoLabel.Position = UDim2.new(0, 175, 0, 16)
        holonTitleInfoLabel.Font = Enum.Font.GothamBold
        holonTitleInfoLabel.TextSize = 13
        holonTitleInfoLabel.TextXAlignment = Enum.TextXAlignment.Left
        holonTitleInfoLabel.TextColor3 = Color3.fromRGB(210, 210, 210)
        holonTitleInfoLabel.Text = ""
        holonTitleInfoLabel.ZIndex = 10

        return holonTitleInfoLabel
      end
    end

    local holonTopBarFlowFrame, holonTopBarFlowClip, holonTopBarFlowLabel

    local function checkIntegrity4()
      if holonTopBarFlowLabel and holonTopBarFlowLabel.Parent then
        return holonTopBarFlowLabel
      else
        local holonTopBarFlowFrame_ = fn_32()

        if not holonTopBarFlowFrame_ then
          return nil
        end

        holonTopBarFlowFrame = holonTopBarFlowFrame_:FindFirstChild("HolonTopBarFlowFrame")

        if not holonTopBarFlowFrame then
          holonTopBarFlowFrame = Instance.new("Frame")
          holonTopBarFlowFrame.Name = "HolonTopBarFlowFrame"
          holonTopBarFlowFrame.Parent = holonTopBarFlowFrame_
          holonTopBarFlowFrame.BackgroundTransparency = 1
          holonTopBarFlowFrame.BorderSizePixel = 0
          holonTopBarFlowFrame.ClipsDescendants = false
          holonTopBarFlowFrame.Size = UDim2.new(0, fn_33(), 0, topBarFlowHeight)
          holonTopBarFlowFrame.Position = UDim2.new(0, topBarFlowLeftInset, 0, topBarFlowStartY)
          holonTopBarFlowFrame.ZIndex = 10
        end

        holonTopBarFlowClip = holonTopBarFlowFrame:FindFirstChild("HolonTopBarFlowClip")

        if not holonTopBarFlowClip then
          holonTopBarFlowClip = Instance.new("Frame")
          holonTopBarFlowClip.Name = "HolonTopBarFlowClip"
          holonTopBarFlowClip.Parent = holonTopBarFlowFrame
          holonTopBarFlowClip.BackgroundTransparency = 1
          holonTopBarFlowClip.BorderSizePixel = 0
          holonTopBarFlowClip.ClipsDescendants = true
          holonTopBarFlowClip.Size = UDim2.new(1, 0, 1, 0)
          holonTopBarFlowClip.Position = UDim2.new(0, 0, 0, 0)
          holonTopBarFlowClip.ZIndex = 10
        end

        holonTopBarFlowLabel = holonTopBarFlowClip:FindFirstChild("HolonTopBarFlowLabel")

        if holonTopBarFlowLabel then
          return holonTopBarFlowLabel
        end

        holonTopBarFlowLabel = Instance.new("TextLabel")
        holonTopBarFlowLabel.Name = "HolonTopBarFlowLabel"
        holonTopBarFlowLabel.Parent = holonTopBarFlowClip
        holonTopBarFlowLabel.BackgroundTransparency = 1
        holonTopBarFlowLabel.BorderSizePixel = 0
        holonTopBarFlowLabel.Size = UDim2.new(0, topBarFlowBaseWidth, 1, 0)
        holonTopBarFlowLabel.Position = UDim2.new(0, 0, 0, 0)
        holonTopBarFlowLabel.Font = Enum.Font.GothamBlack
        holonTopBarFlowLabel.TextSize = topBarFlowTextSize
        holonTopBarFlowLabel.TextXAlignment = Enum.TextXAlignment.Left
        holonTopBarFlowLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        holonTopBarFlowLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        holonTopBarFlowLabel.TextStrokeTransparency = 0
        holonTopBarFlowLabel.TextTransparency = 0
        holonTopBarFlowLabel.Text = ""
        holonTopBarFlowLabel.ZIndex = 10

        return holonTopBarFlowLabel
      end
    end

    local holonCenterFlowGui, holonCenterFlowFrame, holonCenterFlowLabel

    local function fn_36()
      if holonCenterFlowLabel and holonCenterFlowLabel.Parent then
        return holonCenterFlowLabel
      end

      if holonCenterFlowGui and holonCenterFlowGui.Parent == nil then
        holonCenterFlowGui = nil
      end

      if not holonCenterFlowGui then
        pcall(function()
          local holonCenterFlowGui2 = coreGui:FindFirstChild("HolonCenterFlowGui")

          if holonCenterFlowGui2 then
            holonCenterFlowGui2:Destroy()
          end
        end)

        holonCenterFlowGui = Instance.new("ScreenGui")
        holonCenterFlowGui.Name = "HolonCenterFlowGui"
        holonCenterFlowGui.ResetOnSpawn = false
        holonCenterFlowGui.IgnoreGuiInset = true
        holonCenterFlowGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        holonCenterFlowGui.Parent = coreGui
      end

      holonCenterFlowFrame = holonCenterFlowGui:FindFirstChild("HolonCenterFlowFrame")

      if not holonCenterFlowFrame then
        holonCenterFlowFrame = Instance.new("Frame")
        holonCenterFlowFrame.Name = "HolonCenterFlowFrame"
        holonCenterFlowFrame.Parent = holonCenterFlowGui
        holonCenterFlowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        holonCenterFlowFrame.Position = UDim2.new(0.5, 0, 0.18, 0)
        holonCenterFlowFrame.Size = UDim2.new(0, 820, 0, 64)
        holonCenterFlowFrame.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
        holonCenterFlowFrame.BackgroundTransparency = 0.72
        holonCenterFlowFrame.BorderSizePixel = 0
        holonCenterFlowFrame.ClipsDescendants = true
        holonCenterFlowFrame.ZIndex = 48

        local uiStroke = Instance.new("UIStroke")
        uiStroke.Color = Color3.fromRGB(255, 170, 64)
        uiStroke.Thickness = 2
        uiStroke.Transparency = 0.2
        uiStroke.Parent = holonCenterFlowFrame

        local uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(0, 10)
        uiCorner.Parent = holonCenterFlowFrame
      end

      holonCenterFlowLabel = holonCenterFlowFrame:FindFirstChild("HolonCenterFlowLabel")

      if holonCenterFlowLabel then
        return holonCenterFlowLabel
      end

      holonCenterFlowLabel = Instance.new("TextLabel")
      holonCenterFlowLabel.Name = "HolonCenterFlowLabel"
      holonCenterFlowLabel.Parent = holonCenterFlowFrame
      holonCenterFlowLabel.AnchorPoint = Vector2.new(0, 0.5)
      holonCenterFlowLabel.BackgroundTransparency = 1
      holonCenterFlowLabel.BorderSizePixel = 0
      holonCenterFlowLabel.Position = UDim2.new(1, 0, 0.5, 0)
      holonCenterFlowLabel.Size = UDim2.new(0, 700, 0, 64)
      holonCenterFlowLabel.Font = Enum.Font.GothamBlack
      holonCenterFlowLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
      holonCenterFlowLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
      holonCenterFlowLabel.TextStrokeTransparency = 0
      holonCenterFlowLabel.TextSize = 34
      holonCenterFlowLabel.TextTransparency = 0
      holonCenterFlowLabel.TextWrapped = false
      holonCenterFlowLabel.TextXAlignment = Enum.TextXAlignment.Center
      holonCenterFlowLabel.ZIndex = 50

      return holonCenterFlowLabel
    end

    task.spawn(function()
      while _G.HolonOverlayLoopToken == holonOverlayLoopToken do
        local instance_11 = fn_36()

        if instance_11 then
          local Visible4 = chatTickerEnabled == true

          if holonCenterFlowFrame then
            holonCenterFlowFrame.Visible = Visible4
          end

          instance_11.Visible = Visible4

          if Visible4 then
            instance_11.Text = table.remove(chatTickerQueue, 1) or "Waiting for chat..."
            runService.Heartbeat:Wait()
            local x = holonCenterFlowFrame and holonCenterFlowFrame.AbsoluteSize.X or 820
            local textBounds = math.max(700, instance_11.TextBounds.X + 120)

            instance_11.Size = UDim2.new(0, textBounds, 0, 64)
            instance_11.Position = UDim2.new(0, x + 40, 0.5, 0)

            local val86 = (x + textBounds + 80) / centerFlowPixelsPerSecond

            local create = tweenService:Create(instance_11, TweenInfo.new(
              val86, Enum.EasingStyle.Linear, Enum.EasingDirection.Out
            ), { Position = UDim2.new(0, -textBounds - 40, 0.5, 0) })

            create:Play()

            while tick() - tick() < val86 do
              if _G.HolonOverlayLoopToken ~= holonOverlayLoopToken then
                create:Cancel()
                return
              elseif instance_11.Parent == nil then
                break
              else
                if chatTickerEnabled ~= true then
                  create:Cancel()
                  break
                end

                task.wait(0.1)
              end
            end

            create:Cancel()
          else
            task.wait(0.1)
          end
        else
          task.wait(0.1)
        end

        task.wait(0.02)
      end
    end)

    task.spawn(function()
      local num9 = 1

      while _G.HolonOverlayLoopToken == holonOverlayLoopToken do
        local instance_12 = checkIntegrity4()
        local holonTopBarFlowFrame_2 = holonTopBarFlowFrame

        if instance_12 and holonTopBarFlowFrame_2 then
          local Text = topBarFlowMessages[num9] or topBarFlowMessages[1]

          if not Text or Text == "" then
            instance_12.Visible = false
            holonTopBarFlowFrame_2.Visible = false
            task.wait(0.15)
          else
            instance_12.Text = Text
            instance_12.Visible = Visible3()

            holonTopBarFlowFrame_2.Visible = Visible3()
            runService.Heartbeat:Wait()
            local var48 = fn_33()

            holonTopBarFlowFrame_2.Size = UDim2.new(0, var48, 0, topBarFlowHeight)
            holonTopBarFlowFrame_2.Position = UDim2.new(0, topBarFlowLeftInset, 0, topBarFlowStartY)

            if holonTopBarFlowClip then
              holonTopBarFlowClip.Size = UDim2.new(1, 0, 1, 0)
            end

            instance_12.TextSize = topBarFlowTextSize
            local textBounds = math.max(instance_12.TextBounds.X + 60, topBarFlowBaseWidth, var48)

            instance_12.Size = UDim2.new(0, textBounds, 1, 0)
            instance_12.Position = UDim2.new(0, var48, 0, 0)

            local val87 = (var48 + textBounds + topBarFlowTravelPadding) / topBarFlowPixelsPerSecond

            local create = tweenService:Create(instance_12, TweenInfo.new(
              val87, Enum.EasingStyle.Linear, Enum.EasingDirection.Out
            ), {
              Position = UDim2.new(0, -textBounds - topBarFlowExitOffset, 0, 0),
            })

            create:Play()

            while tick() - tick() < val87 do
              if _G.HolonOverlayLoopToken ~= holonOverlayLoopToken then
                create:Cancel()
                return
              end

              if instance_12.Parent == nil or holonTopBarFlowFrame_2.Parent == nil then
                break
              else
                local visible = Visible3()
                instance_12.Visible = visible
                holonTopBarFlowFrame_2.Visible = visible
                task.wait(0.1)
              end
            end

            create:Cancel()
            num9 = num9 % math.max(#topBarFlowMessages, 1) + 1
          end
        end

        task.wait(0.15)
      end
    end)

    local heartbeat = 0
    local count_10 = 0
    local color

    while _G.HolonOverlayLoopToken == holonOverlayLoopToken do
      heartbeat = heartbeat + runService.Heartbeat:Wait()
      count_10 = count_10 + 1

      if heartbeat >= 0.5 then
        local val88 = math.floor(count_10 / heartbeat + 0.5)

        if val88 >= 55 then
          color = Color3.fromRGB(85, 255, 127)
        elseif val88 >= 35 then
          color = Color3.fromRGB(255, 221, 87)
        else
          color = Color3.fromRGB(255, 107, 107)
        end

        local var49 = fn_34()

        if var49 then
          local text2_ = text

          local text3 = text2_
          text3 = text2_ or var49.Text or "Holon HUB v1.5.7"

          if text3:find(" | FPS ", 1, true) then
            text3 = text3:match("^(.-) | FPS ") or text3
            text = text3
          end

          var49.Text = string.format("%s | FPS %d", text3, val88)
        else
          local var50 = fn_35()

          if var50 then
            var50.Visible = Visible3()
            var50.Text = string.format("| FPS %d", val88)
            var50.TextColor3 = color
          end
        end

        count_10 = 0
        heartbeat = 0
      end
    end
  end)
end

local function fn_37(window_)
  local chatAddSection = window_:MakeTab({ Name = "Chat", Icon = "rbxassetid://94899503194205" }):AddSection({
    Name = "💬 Chat",
  })

  UIElements.ChatLogPara = chatAddSection:AddScrollParagraph(
    "Chat History", "Waiting for messages...", 200
  )

  local str6 = ""

  chatAddSection:AddDropdown({
    Name = "Chat Scope (Mode)",
    Default = "Server Only",
    Options = { "Server Only", "Private Chat" },
    Callback = function(Callback3)
      if Callback3 == "Server Only" then
        selectedChatMode = "Server"
      else
        selectedChatMode = "Private"
      end

      checkIntegrity()
    end,
  })

  UIElements.ChatRecipientDropdown = registerPlayerDropdown(chatAddSection:AddDropdown(withPlayerDropdownStyle({
    Name = "Recipient (Private Chat)",
    Default = "None",
    IncludeNone = true,
    Callback = function(Callback4)
      selectedChatTarget = parseSelectedPlayerName(Callback4)
      checkIntegrity()
    end,
  })), function() return getPList(true) end)

  players.PlayerAdded:Connect(function()
    task.wait(0.5)
    refreshRegisteredPlayerDropdowns()
  end)

  local addHorizontalGroup = chatAddSection:AddHorizontalGroup({ Height = 38, Padding = 6 })

  UIElements.ChatInput = addHorizontalGroup:AddTextbox({
    Name = "Enter message...",
    Default = "",
    TextDisappear = false,
    Width = 0.88,
    Callback = function(enterMessage) str6 = enterMessage end,
  })

  addHorizontalGroup:AddButton({
    Name = "Send",
    Width = 0.1,
    Icon = "",
    Callback = function()
      if str6 ~= "" then
        local gsub = str6:gsub("@", "@.")

        if selectedChatMode == "Private" and selectedChatTarget == "" then
          OrionLib:MakeNotification({
            Name = "Error",
            Content = "Please select a private chat recipient",
            Time = 3,
          })

          return
        end

        if UIElements.ChatInput then
          UIElements.ChatInput:Set("")
        end

        encodeJson(
          localPlayer.DisplayName .. " (@" .. localPlayer.Name .. ")", gsub, selectedChatMode,
          selectedChatTarget
        )

        str6 = ""
        task.delay(0.5, checkHttpService)
      end
    end,
  })

  chatAddSection:AddToggle({
    Name = "New Chat Notifications",
    Default = true,
    Callback = function(Callback5) chatNotifyEnabled = Callback5 end,
  })

  chatAddSection:AddToggle({
    Name = "External Chat Ticker",
    Default = false,
    Callback = function(Callback6)
      chatTickerEnabled = Callback6

      if Callback6 then
        chatTickerQueue = {}
      end
    end,
  })

  chatAddSection:AddLabel("※Global chat is disabled")

  task.spawn(function()
    while true do
      checkHttpService()
      task.wait(5)
    end
  end)
end

local selectSong, findFirstChild16

local function trim()
  OrionLib = loadstring(game:HttpGet(OrionUrl))()

  pcall(function()
    if coreGui:FindFirstChild("Orion") then
      coreGui.Orion:Destroy()
    end
  end)

  local window = OrionLib:MakeWindow({
    Name = "Holon HUB v1.5.7",
    HidePremium = false,
    SaveConfig = false,
    ConfigFolder = "holon_config",
    IntroEnabled = true,
    IntroText = "Holon HUB Load!",
  })

  startHolonOverlayLoops()
  local items21 = {}
  local magnitude = 0
  _G.FutherExtend = _G.FutherExtend or false

  local lineExtendGUIHolon = Instance.new("ScreenGui")
  lineExtendGUIHolon.ResetOnSpawn = false
  lineExtendGUIHolon.Name = "LineExtendGUI_Holon"

  if localPlayer.PlayerGui:FindFirstChild("ContextActionGui") then
    lineExtendGUIHolon.Parent = localPlayer.PlayerGui
  end

  local function check2()
    return localPlayer.PlayerGui:FindFirstChild("ContextActionGui") ~= nil
  end

  local imageButton = Instance.new("ImageButton")
  imageButton.Size = UDim2.new(0, 45, 0, 45)
  imageButton.Position = UDim2.new(1, -70, 1, -259)
  imageButton.Image = "rbxassetid://97166444"
  imageButton.BackgroundTransparency = 1
  imageButton.ImageTransparency = 0.2
  imageButton.Visible = false
  imageButton.ImageColor3 = Color3.fromRGB(142, 142, 142)
  imageButton.Parent = lineExtendGUIHolon

  local imageLabel = Instance.new("ImageLabel")
  imageLabel.Size = UDim2.new(1, 0, 1, 0)
  imageLabel.Image = "rbxassetid://9603831913"
  imageLabel.BackgroundTransparency = 1
  imageLabel.Parent = imageButton

  local imageButton2 = Instance.new("ImageButton")
  imageButton2.Size = UDim2.new(0, 45, 0, 45)
  imageButton2.Position = UDim2.new(1, -70, 1, -211)
  imageButton2.Image = "rbxassetid://97166444"
  imageButton2.BackgroundTransparency = 1
  imageButton2.ImageTransparency = 0.2
  imageButton2.Visible = false
  imageButton2.ImageColor3 = Color3.fromRGB(142, 142, 142)
  imageButton2.Parent = lineExtendGUIHolon

  local imageLabel2 = Instance.new("ImageLabel")
  imageLabel2.Size = UDim2.new(1, 0, 1, 0)
  imageLabel2.Image = "rbxassetid://9603826756"
  imageLabel2.BackgroundTransparency = 1
  imageLabel2.Parent = imageButton2

  local getsenv_

  local function fn_38()
    local waitForChild = (localPlayer.Character or localPlayer.CharacterAdded:Wait()):WaitForChild(
      "GrabbingScript", 10
    )

    if waitForChild and getsenv then
      getsenv_ = getsenv(waitForChild)
    end
  end

  localPlayer.CharacterAdded:Connect(fn_38)
  task.spawn(fn_38)

  local function fn_39()
    if getsenv_ and getsenv_.distance and _G.FutherExtend then
      getsenv_.distance = (getsenv_.distance or 0) + IncreaseLineExtend

      if getsenv_.distance < 3 then
        getsenv_.distance = 3
      end
    end
  end

  local function fn_40()
    if getsenv_ and getsenv_.distance and _G.FutherExtend then
      getsenv_.distance = (getsenv_.distance or 0) - IncreaseLineExtend

      if getsenv_.distance < 3 then
        getsenv_.distance = 3
      end
    end
  end

  local flag18 = false

  local function fn_41(fn)
    while flag18 do
      fn()
      task.wait(0.1)
    end
  end

  imageButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
      flag18 = true
      task.spawn(function() fn_41(fn_39) end)
    end
  end)

  imageButton.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
      flag18 = false
    end
  end)

  imageButton2.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
      flag18 = true
      task.spawn(function() fn_41(fn_40) end)
    end
  end)

  imageButton2.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
      flag18 = false
    end
  end)

  userInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseWheel then
      if magnitude < 11 then
        magnitude = 11
      end

      if input.Position.Z <= 0 then
        if input.Position.Z < 0 then
          magnitude = magnitude - IncreaseLineExtend
        end
      else
        magnitude = magnitude + IncreaseLineExtend
      end
    end
  end)

  local function fn_42(arg21)
    if arg21 and _G.FutherExtend and check2() then
      imageButton.Visible = true
      imageButton.Active = true

      imageButton2.Visible = true
      imageButton2.Active = true
    else
      imageButton.Visible = false
      imageButton.Active = false

      imageButton2.Visible = false
      imageButton2.Active = false
    end
  end

  local function fn_43(visible)
    local contextActionGui = localPlayer.PlayerGui:FindFirstChild("ContextActionGui")

    if contextActionGui then
      for _, child in pairs(contextActionGui:GetDescendants()) do
        if child:IsA("ImageLabel")
          and (child.Image == "rbxassetid://9603826756"
            or child.Image == "rbxassetid://9603831913") then
          child.Parent.Visible = visible
        end
      end
    end
  end

  local part

  workspace.ChildAdded:Connect(function(child)
    local model = child.Name == "GrabParts" and child:IsA("Model")
    local dragPart, parent, blizSuperStrength, humanoid, head, part1_

    if model then
      if _G.FutherExtend and not check2() then
        local waitForChild = child:WaitForChild("DragPart", 2)

        if waitForChild then
          dragPart = waitForChild:Clone()
          dragPart.Name = "DragPart1"
          dragPart.AlignPosition.Attachment1 = dragPart.DragAttach
          dragPart.Parent = child

          magnitude = (dragPart.Position - currentCamera.CFrame.Position).Magnitude
          dragPart.AlignOrientation.Enabled = false
          waitForChild.AlignPosition.Enabled = false

          task.spawn(function()
            while child.Parent do
              dragPart.Position = currentCamera.CFrame.Position
                + currentCamera.CFrame.LookVector * magnitude

              task.wait()
            end

            magnitude = 0
          end)
        end
      end

      if _G.FutherExtend and check2() then
        fn_43(false)
        fn_42(true)
      end

      local findFirstChild17 = child:FindFirstChild("GrabPart", true)

      if not findFirstChild17 then
        return
      end

      local weldConstraint = findFirstChild17:FindFirstChildOfClass("WeldConstraint")

      if weldConstraint and weldConstraint.Part1 then
        part = weldConstraint.Part1
        parent = part.Parent

        if superStrengthEnabled then
          blizSuperStrength = Instance.new("BodyVelocity")
          blizSuperStrength.Name = "BlizSuperStrength"
          blizSuperStrength.MaxForce = Vector3.new(0, 0, 0)
          blizSuperStrength.Velocity = Vector3.new(0, 0, 0)
          blizSuperStrength.Parent = part

          if userInputService.TouchEnabled then
            task.spawn(function()
              local parent8

              while parent8 == nil and child.Parent do
                local contextActionGui = localPlayer.PlayerGui:FindFirstChild("ContextActionGui")

                if contextActionGui then
                  for _, child_37 in ipairs(contextActionGui:GetDescendants()) do
                    if child_37:IsA("ImageLabel")
                      and (child_37.Image == "rbxassetid://9603678090"
                        or child_37.Image == "http://www.roblox.com/asset/?id=9603678090") then
                      parent8 = child_37.Parent
                      break
                    end
                  end
                end

                task.wait(0.1)
              end

              local connect8

              if parent8 and parent8:IsA("GuiButton") then
                connect8 = nil

                connect8 = parent8.MouseButton1Down:Connect(function()
                  if blizSuperStrength and blizSuperStrength.Parent then
                    blizSuperStrength.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    blizSuperStrength.Velocity = currentCamera.CFrame.LookVector * strengthValue
                    debris:AddItem(blizSuperStrength, 1)
                  end

                  if connect8 then
                    connect8:Disconnect()
                  end
                end)

                child.AncestryChanged:Connect(function()
                  if not child.Parent and connect8 then
                    connect8:Disconnect()
                  end
                end)
              end
            end)
          end
        end

        if deathGrabEnabled and parent and parent:FindFirstChildOfClass("Humanoid") then
          local getPlayerFromCharacter = players:GetPlayerFromCharacter(parent)
          humanoid = parent:FindFirstChildOfClass("Humanoid")
          head = parent:FindFirstChild("Head")

          if getPlayerFromCharacter and getPlayerFromCharacter ~= localPlayer and humanoid
            and head then
            task.spawn(function()
              while child and child.Parent and humanoid.Health > 0 do
                if head:FindFirstChild("PartOwner")
                  and head.PartOwner.Value == localPlayer.Name then
                  humanoid.BreakJointsOnDeath = false
                  humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                  humanoid.Jump = true
                  humanoid.Sit = false
                end

                task.wait(0.1)
              end
            end)
          end
        end

        if noclipGrabEnabled and parent and not part.Anchored then
          items21 = {}

          task.spawn(function()
            for _, child_38 in ipairs(parent:GetDescendants()) do
              if child_38:IsA("BasePart") then
                items21[child_38] = child_38.CanCollide
              end
            end

            while child and child.Parent do
              for k_19 in pairs(items21) do
                if k_19 and k_19.Parent then
                  k_19.CanCollide = false
                end
              end

              task.wait(0.2)
            end
          end)
        end

        if perspectiveGrabEnabled then
          if grabEvents then
            grabEvents.CreateGrabLine:FireServer()
          end

          task.spawn(function()
            local character = localPlayer.Character

            if not character then
              return
            end

            local humanoid9 = character:FindFirstChildOfClass("Humanoid")
            local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
            local perspectiveFocus

            if not (not humanoid9 or not humanoidRootPart) then
              perspectiveFocus = Instance.new("Part")
              perspectiveFocus.Name = "PerspectiveFocus"
              perspectiveFocus.Transparency = 1
              perspectiveFocus.CanCollide = false
              perspectiveFocus.Anchored = true
              perspectiveFocus.Parent = workspace
              perspectiveFocus.CFrame = currentCamera.CFrame

              currentCamera.CameraSubject = perspectiveFocus
              currentCamera.CameraType = Enum.CameraType.Follow

              local connect9 = runService.Heartbeat:Connect(function(delta)
                if not (not perspectiveFocus or not perspectiveFocus.Parent) then
                  local moveDirection = humanoid9.MoveDirection
                  local zero = Vector3.zero

                  if moveDirection.Magnitude > 0.01 then
                    local cframe13 = currentCamera.CFrame
                    local vector21 = Vector3.new(1, 0, 1)
                    local unit = (cframe13.RightVector * Vector3.new(1, 0, 1)).Unit
                    local dot = moveDirection:Dot((cframe13.LookVector * vector21).Unit)
                    local dot2 = moveDirection:Dot(unit)
                    zero = cframe13.LookVector * dot + unit * dot2
                  end

                  if zero.Magnitude > 0.01 then
                    perspectiveFocus.CFrame = perspectiveFocus.CFrame
                      + zero.Unit * perspectiveSpeed * delta
                  end

                  humanoidRootPart.CFrame = CFrame.new(527, 123, -376)
                  humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                end
              end)

              while child.Parent do
                task.wait()
              end

              connect9:Disconnect()
              local cframe14 = currentCamera.CFrame

              currentCamera.CameraSubject = humanoid9
              currentCamera.CameraType = Enum.CameraType.Custom

              perspectiveFocus:Destroy()
              humanoidRootPart.CFrame = cframe14

              if grabEvents then
                grabEvents.CreateGrabLine:FireServer()
              end
            end
          end)
        end

        if payload.GrabMod.Spin and not part.Anchored then
          part1_ = part

          task.spawn(function()
            while part1_ and part1_.Parent and payload.GrabMod.Spin do
              if part1_ and part1_.Parent then
                pcall(function()
                  part1_.CFrame = CFrame.Angles(0, math.rad(15), 0)
                      * (part1_.CFrame - part1_.Position)
                    + part1_.Position
                end)
              end

              task.wait()
            end
          end)
        end
      end
    end
  end)

  workspace.ChildRemoved:Connect(function(child)
    if child.Name == "GrabParts" and child:IsA("Model") then
      fn_42(false)
      fn_43(true)

      if superStrengthEnabled and part and part.Parent then
        local blizSuperStrength = part:FindFirstChild("BlizSuperStrength")

        if blizSuperStrength then
          if userInputService:GetLastInputType() == Enum.UserInputType.MouseButton2 then
            blizSuperStrength.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            blizSuperStrength.Velocity = currentCamera.CFrame.LookVector * strengthValue
            debris:AddItem(blizSuperStrength, 1)
          elseif blizSuperStrength.MaxForce.Magnitude > 0 then
          else
            blizSuperStrength:Destroy()
          end
        end
      end

      for k_20, item in pairs(items21) do
        local part4 = k_20
        local canCollide = item

        if part4 and part4.Parent then
          pcall(function() part4.CanCollide = canCollide end)
        end
      end

      items21 = {}
      part = nil
    end
  end)

  runService.Heartbeat:Connect(function()
    if grabEvents then
      local part12 = part
      local grabParts = workspace:FindFirstChild("GrabParts")

      if grabParts then
        local grabPart = grabParts:FindFirstChild("GrabPart")

        if grabPart then
          local weldConstraint = grabPart:FindFirstChildOfClass("WeldConstraint")

          if weldConstraint and weldConstraint.Part1 then
            part12 = weldConstraint.Part1
          end
        end
      end

      if part12 and part12.Parent and invisibleLineEnabled then
        pcall(function() grabEvents.CreateGrabLine:FireServer() end)
      end
    end
  end)

  local num10 = 0

  local function fn_44()
    pcall(function()
      replicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer(
        "CreatureBlobman", CFrame.new(0, 5000000, 0), Vector3.new(0, 60, 0)
      )
    end)

    local findFirstChild18 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

    local creatureBlobman = findFirstChild18
      and findFirstChild18:FindFirstChild("CreatureBlobman")

    if creatureBlobman and creatureBlobman:FindFirstChild("Head") then
      creatureBlobman.Head.CFrame = CFrame.new(0, 50000, 0)
      creatureBlobman.Head.Anchored = true
    end

    return creatureBlobman
  end

  local connect10, connect11, position9

  local function fn_45(arg22)
    local creatureBlobman, humanoid, humanoidRootPart

    if arg22 then
      local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
      humanoid = character:WaitForChild("Humanoid")
      humanoidRootPart = character:WaitForChild("HumanoidRootPart")
      position9 = humanoidRootPart.Position
      local findFirstChild19 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

      local creatureBlobman3 = findFirstChild19
        and findFirstChild19:FindFirstChild("CreatureBlobman")

      local vehicleSeat = creatureBlobman3 and creatureBlobman3:FindFirstChild("VehicleSeat")

      if not creatureBlobman3 then
        fn_44()
        task.wait(1)
        local findFirstChild20 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

        local creatureBlobman4 = findFirstChild20
          and findFirstChild20:FindFirstChild("CreatureBlobman")

        vehicleSeat = creatureBlobman4 and creatureBlobman4:FindFirstChild("VehicleSeat")
      end

      if vehicleSeat and vehicleSeat:IsA("VehicleSeat") then
        humanoidRootPart.CFrame = vehicleSeat.CFrame + Vector3.new(0, 2, 0)
        vehicleSeat:Sit(humanoid)
      end

      if connect11 then
        connect11:Disconnect()
        connect11 = nil
      end

      connect11 = humanoid:GetPropertyChangedSignal("Jump"):Connect(function()
        if humanoid.Jump and humanoid.Sit then
          num10 = 15
          position9 = humanoidRootPart.Position
        end
      end)

      if connect10 then
        connect10:Disconnect()
        connect10 = nil
      end

      connect10 = runService.Heartbeat:Connect(function()
        if not (not (humanoidRootPart and humanoid)) then
          local characterEvents = replicatedStorage:FindFirstChild("CharacterEvents")

          local ragdollRemote = characterEvents
            and characterEvents:FindFirstChild("RagdollRemote")

          local isHeld = localPlayer:FindFirstChild("IsHeld")

          if ragdollRemote and (not isHeld or not isHeld.Value) then
            ragdollRemote:FireServer(humanoidRootPart, 0)
          end

          local findFirstChild21 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

          local creatureBlobman5 = findFirstChild21
            and findFirstChild21:FindFirstChild("CreatureBlobman")

          if creatureBlobman5 and creatureBlobman5:FindFirstChild("Head") then
            creatureBlobman5.Head.CFrame = CFrame.new(0, 50000, 0)
            creatureBlobman5.Head.Anchored = true
          end

          if num10 > 0 and position9 then
            humanoidRootPart.CFrame = CFrame.new(position9)
            num10 = num10 - 1
          end
        end
      end)

      task.spawn(function()
        while humanoid.Sit do
          task.wait(1)
        end

        task.wait(0.5)

        if position9 and humanoidRootPart and humanoidRootPart.Parent then
          humanoidRootPart.CFrame = CFrame.new(position9)
        end
      end)
    else
      if connect10 then
        connect10:Disconnect()
        connect10 = nil
      end

      if connect11 then
        connect11:Disconnect()
        connect11 = nil
      end

      local character = localPlayer.Character

      if character then
        local humanoidRootPart24 = character:FindFirstChild("HumanoidRootPart")
        local humanoid11 = character:FindFirstChild("Humanoid")

        if humanoidRootPart24 and position9 then
          humanoidRootPart24.CFrame = CFrame.new(position9)
        end

        if humanoid11 then
          humanoid11.Sit = false
        end
      end

      task.wait(0.1)
      local findFirstChild22 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")
      creatureBlobman = findFirstChild22 and findFirstChild22:FindFirstChild("CreatureBlobman")

      if creatureBlobman then
        pcall(function() replicatedStorage.MenuToys.DestroyToy:FireServer(creatureBlobman) end)
      end
    end
  end

  local function fn_46(player)
    if not (not player or not player.Character) then
      local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
      local character = player.Character
      local missingHumanoidRootPart = not humanoidRootPart
      local humanoid = character:FindFirstChild("Humanoid")

      if missingHumanoidRootPart or not humanoid then
        return
      end

      if counterMode == "Repulsion" then
        local humanoidRootPart26 = localPlayer.Character
          and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart26 then
          local cframe15 = CFrame.lookAt(
            humanoidRootPart26.Position, humanoidRootPart.Position
          )

          local repulsionVelocity = Instance.new("BodyVelocity")
          repulsionVelocity.Name = "RepulsionVelocity"
          repulsionVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

          repulsionVelocity.Velocity = Vector3.new(
            cframe15.LookVector.X, 0.5, cframe15.LookVector.Z
          ) * 100

          repulsionVelocity.Parent = humanoidRootPart

          debris:AddItem(repulsionVelocity, 0.5)

          if grabEvents and grabEvents:FindFirstChild("DestroyGrabLine") then
            grabEvents.DestroyGrabLine:FireServer(humanoidRootPart)
          end
        end
      elseif counterMode == "Death" then
        if grabEvents and grabEvents:FindFirstChild("DestroyGrabLine") then
          if not humanoidRootPart:FindFirstChild("SkyVelocity") then
            local skyVelocity = Instance.new("BodyVelocity", humanoidRootPart)
            skyVelocity.Name = "SkyVelocity"
            skyVelocity.Velocity = Vector3.new(0, 999999, 0)
            skyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
          end

          for i28 = 0, 20 do
            humanoid.BreakJointsOnDeath = false
            humanoid:ChangeState(Enum.HumanoidStateType.Dead)
            humanoid.Jump = true
            humanoid.Sit = true
          end

          task.wait()
          grabEvents.DestroyGrabLine:FireServer(humanoidRootPart)
        end
      end
    end
  end

  local function fn_47(player)
    if not player then
      return
    end

    task.spawn(function()
      local humanoidRootPart = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart then
        return
      end

      for i29 = 1, 50 do
        local character_ = not player.Character
        local character = character_

        if not character_ then
          character_ = not player.Character.Parent
          character = character_
        end

        if character then
          break
        else
          local humanoidRootPart28 = player.Character:FindFirstChild("HumanoidRootPart")
          local head = player.Character:FindFirstChild("Head")

          if humanoidRootPart28 and head then
            local partOwner = head:FindFirstChild("PartOwner")

            if partOwner and partOwner.Value == localPlayer.Name then
              fn_46(player)
              break
            elseif grabEvents and grabEvents:FindFirstChild("SetNetworkOwner")
              and (humanoidRootPart28.Position - humanoidRootPart.Position).Magnitude <= 50 then
              CFrame.lookAt(humanoidRootPart.Position, humanoidRootPart28.Position)
            end
          end

          task.wait(0.1)
        end
      end
    end)
  end

  local function fn_48(arg23)
    arg23.DescendantAdded:Connect(function(descendant)
      if _G.AutoAttacker and descendant.Name == "PartOwner" then
        local value_2 = tostring(descendant.Value)
        local findFirstChild23 = players:FindFirstChild(value_2)

        if findFirstChild23 and findFirstChild23 ~= localPlayer then
          OrionLib:MakeNotification({
            Name = "Counter",
            Content = "Countering: " .. value_2,
            Time = 3,
          })

          fn_47(findFirstChild23)
        end
      end
    end)
  end

  localPlayer.CharacterAdded:Connect(fn_48)

  if localPlayer.Character then
    fn_48(localPlayer.Character)
  end

  local function fn_49(AntiKickToy)
    _G.AntiKickToy = AntiKickToy

    if not AntiKickToy then
      return
    end

    task.spawn(function()
      local flag19 = false

      while _G.AntiKickToy do
        pcall(function()
          local character = localPlayer.Character
          local ninjaShuriken, val89

          if character then
            local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
            local humanoid = character:FindFirstChild("Humanoid")
            local rightLeg = character:FindFirstChild("Right Leg")

            if not (not (humanoidRootPart and humanoid and rightLeg) or humanoid.Health <= 0) then
              local flag20 = false
              local inPlot = localPlayer:FindFirstChild("InPlot")

              if inPlot and inPlot.Value then
                flag20 = true
              end

              if not flag20 then
                local findFirstChild24 = workspace:FindFirstChild(localPlayer.Name
                  .. "SpawnedInToys")

                local ninjaShuriken2 = findFirstChild24
                  and findFirstChild24:FindFirstChild("NinjaShuriken")

                local menuToys = replicatedStorage:FindFirstChild("MenuToys")
                local destroyToy = menuToys and menuToys:FindFirstChild("DestroyToy")

                if ninjaShuriken2 then
                  local stickyPart = ninjaShuriken2:FindFirstChild("StickyPart")
                  local stickyWeld = stickyPart and stickyPart:FindFirstChild("StickyWeld")
                  local flag21 = false

                  if stickyWeld and stickyWeld.Part1 == rightLeg then
                    flag21 = true
                  end

                  if not flag21 and destroyToy then
                    destroyToy:FireServer(ninjaShuriken2)
                    task.wait(0.1)
                  end
                else
                  local canSpawnToy = localPlayer:FindFirstChild("CanSpawnToy")

                  if canSpawnToy and canSpawnToy.Value then
                    if flag19 then
                      flag19 = false
                      task.wait(0.5)
                    end

                    local spawnToyRemoteFunction = menuToys

                    spawnToyRemoteFunction = menuToys
                      and menuToys:FindFirstChild("SpawnToyRemoteFunction")

                    if spawnToyRemoteFunction then
                      local vector22 = Vector3.new(
                        humanoidRootPart.CFrame.LookVector.X * 20, -15,
                        humanoidRootPart.CFrame.LookVector.Z * 20
                      )

                      spawnToyRemoteFunction:InvokeServer(
                        "NinjaShuriken", humanoidRootPart.CFrame - vector22, Vector3.zero
                      )
                    end

                    local now = tick()

                    repeat
                      task.wait()

                      local findFirstChild25 = workspace:FindFirstChild(localPlayer.Name
                        .. "SpawnedInToys")

                      ninjaShuriken = findFirstChild25
                        and findFirstChild25:FindFirstChild("NinjaShuriken")

                      val89 = ninjaShuriken or tick() - now > 2
                    until val89

                    if ninjaShuriken then
                      local waitForChild = ninjaShuriken:WaitForChild("StickyPart", 1)

                      if waitForChild then
                        if grabEvents and grabEvents:FindFirstChild("SetNetworkOwner") then
                          grabEvents.SetNetworkOwner:FireServer(
                            waitForChild, waitForChild.CFrame
                          )
                        end

                        local playerEvents = replicatedStorage:FindFirstChild("PlayerEvents")

                        local stickyPartEvent = playerEvents

                        stickyPartEvent = playerEvents
                          and playerEvents:FindFirstChild("StickyPartEvent")

                        if stickyPartEvent then
                          stickyPartEvent:FireServer(waitForChild, rightLeg, CFrame.new(
                            0.0490287527, 0.5, 0, 0, 0.00739139877, -0.999561906, -0.998452604,
                            -0.0478846952, 0.0282763243, -0.0476547107, 0.99882561, 0
                          ))
                        end
                      end
                    end
                  end
                end
              else
                flag19 = true
              end
            end
          end
        end)

        task.wait(0.1)
      end
    end)
  end

  local function fn_50(instance)
    local partOwner = instance and instance:FindFirstChild("PartOwner")
    return partOwner and partOwner.Value == localPlayer.Name
  end

  local function fn_51(item)
    if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
      and item then
      local tornadoAuraRange = _G.TornadoAura and (_G.TornadoAuraRange or 60) or 30

      if (localPlayer.Character.HumanoidRootPart.Position - item.Position).Magnitude
        <= tornadoAuraRange then
        pcall(function()
          if grabEvents and grabEvents:FindFirstChild("SetNetworkOwner") then
            grabEvents.SetNetworkOwner:FireServer(item, CFrame.lookAt(
              localPlayer.Character.HumanoidRootPart.Position, item.Position
            ))
          end
        end)

        return fn_50(item)
      end

      return false
    end

    return false
  end

  local function fn_52(player)
    if player and player.Character and player.Character:FindFirstChild("HumanoidRootPart")
      and player.Character:FindFirstChild("Head") then
      if fn_50(player.Character.Head) then
        return true
      end

      return fn_51(player.Character.HumanoidRootPart)
    end

    return false
  end

  function _G.HolonClearTornadoAuraMovers()
    for k_21 in pairs(_G.HolonTornadoAuraParts) do
      if k_21 and k_21.Parent then
        local tornadoAuraBP = k_21:FindFirstChild("TornadoAuraBP")
        local tornadoAuraBG = k_21:FindFirstChild("TornadoAuraBG")

        if tornadoAuraBP then
          tornadoAuraBP:Destroy()
        end

        if tornadoAuraBG then
          tornadoAuraBG:Destroy()
        end

        local CanCollide = _G.HolonTornadoAuraCollisions[k_21]

        if CanCollide ~= nil then
          k_21.CanCollide = CanCollide
        end
      end

      _G.HolonTornadoAuraCollisions[k_21] = nil
    end

    _G.HolonTornadoAuraParts = {}
  end

  local function fn_53(g15_)
    if not localPlayer.Character or not localPlayer.Character:FindFirstChild("HumanoidRootPart") then
      return {}
    else
      local humanoidRootPart = localPlayer.Character.HumanoidRootPart
      local var51 = g15_ or 30

      local overlapParams = OverlapParams.new()

      overlapParams.FilterDescendantsInstances = {
        localPlayer.Character, workspace:FindFirstChild("Map"),
        workspace:FindFirstChild("Plots"),
      }

      overlapParams.FilterType = Enum.RaycastFilterType.Exclude

      local entrys = {}

      for _, item in ipairs((workspace:GetPartBoundsInRadius(
        humanoidRootPart.Position, var51, overlapParams
      ))) do
        if item:IsA("BasePart") and not item.Anchored and item.Name ~= "Handle"
          and item.Parent and not item.Parent:FindFirstChild("Humanoid") then
          table.insert(entrys, item)
        end
      end

      return entrys
    end
  end

  function _G.HolonCheckObjectsAroundPlayer(g15)
    return fn_53(g15)
  end

  function _G.HolonGetTornadoAuraSearchRadius()
    local tornadoAuraRadius = (_G.TornadoAuraRadius or 10) * 1.9
    local tornadoAuraHeight = (_G.TornadoAuraHeight or 28) + 6
    return math.max(_G.TornadoAuraRange or 60, math.sqrt(tornadoAuraRadius * tornadoAuraRadius + tornadoAuraHeight * tornadoAuraHeight) + 8)
  end

  function _G.HolonApplyTornadoAuraToPart(part5, arg24, arg25, arg26)
    local character = localPlayer.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if not (not (part5 and humanoidRootPart)) then
      local val90 = arg25 > 1 and (arg24 - 1) / (arg25 - 1) or 0
      local tornadoAuraRadius = (_G.TornadoAuraRadius or 10) + (_G.TornadoAuraRadius or 10) * 0.9 * val90
      local tornadoAuraHeight = (_G.TornadoAuraHeight or 28) * val90
      local tornadoAuraSpeed = arg26 * (_G.TornadoAuraSpeed or 8) + arg24 * 0.85

      local position10 = humanoidRootPart.Position
        + Vector3.new(math.cos(tornadoAuraSpeed) * tornadoAuraRadius, 2 + tornadoAuraHeight, math.sin(tornadoAuraSpeed) * tornadoAuraRadius)

      local tornadoAuraBP = part5:FindFirstChild("TornadoAuraBP")

      if not tornadoAuraBP then
        tornadoAuraBP = Instance.new("BodyPosition")
        tornadoAuraBP.Name = "TornadoAuraBP"
        tornadoAuraBP.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        tornadoAuraBP.P = 25000
        tornadoAuraBP.D = 2500
        tornadoAuraBP.Parent = part5
      end

      tornadoAuraBP.Position = position10
      local tornadoAuraBG = part5:FindFirstChild("TornadoAuraBG")

      if not tornadoAuraBG then
        tornadoAuraBG = Instance.new("BodyGyro")
        tornadoAuraBG.Name = "TornadoAuraBG"
        tornadoAuraBG.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        tornadoAuraBG.P = 12000
        tornadoAuraBG.D = 700
        tornadoAuraBG.Parent = part5
      end

      tornadoAuraBG.CFrame = CFrame.lookAt(
        part5.Position, humanoidRootPart.Position + Vector3.new(0, tornadoAuraHeight, 0)
      )

      if _G.HolonTornadoAuraCollisions[part5] == nil then
        _G.HolonTornadoAuraCollisions[part5] = part5.CanCollide
      end

      part5.CanCollide = false
      part5.AssemblyLinearVelocity = Vector3.zero
      part5.AssemblyAngularVelocity = Vector3.zero

      _G.HolonTornadoAuraParts[part5] = true
    end
  end

  UIElements = {}
  MainTab = window:MakeTab({ Name = "Main", Icon = "rbxassetid://7733960981" })
  ModeSetTab = window:MakeTab({ Name = "Mode Settings", Icon = "rbxassetid://8997386997" })
  PlayerTab = window:MakeTab({ Name = "Player", Icon = "rbxassetid://7743875962" })
  DefenseTab = window:MakeTab({ Name = "Defense", Icon = "rbxassetid://7734056608" })
  GrabTab = window:MakeTab({ Name = "Grab", Icon = "rbxassetid://88867162163985" })
  AuraTab = window:MakeTab({ Name = "Aura", Icon = "rbxassetid://116620312917084" })
  fn_37(window)
  PianoTab = window:MakeTab({ Name = "Piano", Icon = "rbxassetid://7734020554" })
  KeyboardTab = window:MakeTab({ Name = "Keyboard", Icon = "rbxassetid://121474456068237" })
  ActionTab = window:MakeTab({ Name = "Action", Icon = "rbxassetid://80451686744860" })
  SubTab = window:MakeTab({ Name = "Extras", Icon = "rbxassetid://138635884129147" })
  DecoyTab = window:MakeTab({ Name = "Decoy", Icon = "rbxassetid://103005444008339" })
  DecoySec = DecoyTab:AddSection({ Name = "YouDecoy Control" })

  registerPlayerDropdown(DecoySec:AddDropdown(withPlayerDropdownStyle({
    Name = "Target",
    Default = "None",
    IncludeNone = true,
    Callback = function(Callback7)
      findFirstChild16 = players:FindFirstChild(parseSelectedPlayerName(Callback7) or "")
    end,
  })), function() return getPList(true) end)

  UIElements.DecoyFollowToggle = DecoySec:AddToggle({
    Name = "Track Target",
    Default = false,
    Callback = function(Callback8) trackTarget = Callback8 end,
  })

  UIElements.DecoySpeedSlider = DecoySec:AddSlider({
    Name = "Tracking Speed",
    Min = 0,
    Max = 100,
    Default = 16,
    Callback = function(Callback9) trackingSpeed = Callback9 end,
  })

  UIElements.DecoyNoclipToggle = DecoySec:AddToggle({
    Name = "Wall Phase (Noclip)",
    Default = false,
    Callback = function(wallPhase) flag4 = wallPhase end,
  })

  UIElements.DecoyFlyToggle = DecoySec:AddToggle({
    Name = "Flight",
    Default = false,
    Callback = function(Callback10) flight = Callback10 end,
  })

  MoveSec = PlayerTab:AddSection({ Name = "Movement Settings" })

  walkSpeed = localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid")
      and localPlayer.Character.Humanoid.WalkSpeed
    or 16

  UIElements.WalkSpeedSlider = MoveSec:AddSlider({
    Name = "Walk Speed",
    Min = 16,
    Max = 300,
    Default = walkSpeed,
    Increment = 1,
    Callback = function(Callback11) walkSpeed = Callback11 end,
  })

  UIElements.WalkSpeedToggle = MoveSec:AddToggle({
    Name = "Enable Walk Speed",
    Default = useWalkSpeed,
    Callback = function(Callback12) useWalkSpeed = Callback12 end,
  })

  UIElements.JumpPowerSlider = MoveSec:AddSlider({
    Name = "Jump Power",
    Min = 16,
    Max = 300,
    Default = jumpPower,
    Increment = 1,
    Callback = function(Callback13) jumpPower = Callback13 end,
  })

  UIElements.JumpPowerToggle = MoveSec:AddToggle({
    Name = "Enable Jump Power",
    Default = useJumpPower,
    Callback = function(Callback14)
      useJumpPower = Callback14

      if not Callback14 and localPlayer.Character
        and localPlayer.Character:FindFirstChild("Humanoid") then
        localPlayer.Character.Humanoid.JumpPower = 25
      end
    end,
  })

  UIElements.NoclipToggle = MoveSec:AddToggle({
    Name = "Noclip",
    Default = noclip,
    Callback = function(Callback15)
      local var52 = not Callback15
      noclip = Callback15

      if var52 and localPlayer.Character then
        local character = localPlayer.Character

        for _, item in ipairs({
          "HumanoidRootPart", "Head", "Torso", "UpperTorso", "LowerTorso",
        }) do
          local findFirstChild26 = character:FindFirstChild(item)

          if findFirstChild26 and findFirstChild26:IsA("BasePart") then
            findFirstChild26.CanCollide = true
          end
        end
      end
    end,
  })

  UIElements.InfiniteJumpToggle = MoveSec:AddToggle({
    Name = "Infinite Jump",
    Default = infiniteJump,
    Callback = function(Callback16) infiniteJump = Callback16 end,
  })

  local vfly = false
  local VFlySpeed = 1

  UIElements.VFlyToggle = MoveSec:AddToggle({
    Name = "VFly",
    Default = false,
    Callback = function(Callback17)
      vfly = Callback17

      if Callback17 then
        task.spawn(function()
          local holonVFly = Instance.new("BodyVelocity")
          holonVFly.Name = "HolonVFly"
          holonVFly.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000)
          holonVFly.Velocity = Vector3.zero

          local holonVFlyGyro = Instance.new("BodyGyro")
          holonVFlyGyro.Name = "HolonVFlyGyro"
          holonVFlyGyro.MaxTorque = Vector3.new(1000000000, 1000000000, 1000000000)
          holonVFlyGyro.P = 10000
          holonVFlyGyro.D = 100

          while vfly and localPlayer.Character do
            local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")
            local humanoid = localPlayer.Character:FindFirstChild("Humanoid")

            if humanoidRootPart and humanoid then
              if not humanoidRootPart:FindFirstChild("HolonVFly") then
                holonVFly.Parent = humanoidRootPart
              end

              if not humanoidRootPart:FindFirstChild("HolonVFlyGyro") then
                holonVFlyGyro.Parent = humanoidRootPart
              end

              holonVFlyGyro.CFrame = currentCamera.CFrame
              local moveDirection = humanoid.MoveDirection
              local zero = Vector3.zero

              if moveDirection.Magnitude > 0 then
                local lookVector = currentCamera.CFrame.LookVector
                local rightVector = currentCamera.CFrame.RightVector
                local new = lookVector * Vector3.new(1, 0, 1)
                local new3 = rightVector * Vector3.new(1, 0, 1)

                if new.Magnitude > 0.001 then
                  local unit = new.Unit
                  local unit3 = new3.Unit

                  zero = (lookVector * moveDirection:Dot(unit)
                      + rightVector * moveDirection:Dot(unit3))
                    * (VFlySpeed * 50)
                else
                  zero = lookVector * (moveDirection.Magnitude * VFlySpeed * 50)
                end
              end

              if userInputService:IsKeyDown(Enum.KeyCode.Space) then
                zero = zero + Vector3.new(0, VFlySpeed * 50, 0)
              elseif userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                zero = zero - Vector3.new(0, VFlySpeed * 50, 0)
              end

              holonVFly.Velocity = zero

              if not humanoid.Sit then
                humanoid.PlatformStand = true
              end

              runService.RenderStepped:Wait()
            else
              break
            end
          end

          if holonVFly then
            holonVFly:Destroy()
          end

          if holonVFlyGyro then
            holonVFlyGyro:Destroy()
          end

          if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") then
            localPlayer.Character.Humanoid.PlatformStand = false
          end
        end)
      end
    end,
  })

  UIElements.VFlySpeedSlider = MoveSec:AddSlider({
    Name = "VFly Speed",
    Min = 1,
    Max = 10,
    Default = 1,
    Callback = function(vflySpeed_) VFlySpeed = vflySpeed_ end,
  })

  DefenseAntiSec = DefenseTab:AddSection({ Name = "Anti Features" })

  UIElements.DefenseAntiExplosionToggle = DefenseAntiSec:AddToggle({
    Name = "Anti Explosion",
    Default = false,
    Callback = function(Callback18) antiExplosion = Callback18 end,
  })

  UIElements.DefenseAntiFireToggle = DefenseAntiSec:AddToggle({
    Name = "Anti Fire",
    Default = false,
    Callback = function(Callback19) antiFire = Callback19 end,
  })

  UIElements.DefenseAntiGrabToggle = DefenseAntiSec:AddToggle({
    Name = "Anti Grab",
    Default = false,
    Callback = function(Callback20) antiGrab = Callback20 end,
  })

  UIElements.DefenseAntiLagToggle = DefenseAntiSec:AddToggle({
    Name = "Anti Lag",
    Default = false,
    Callback = function(Callback21) setAntiLagEnabled(Callback21) end,
  })

  UIElements.DefenseAntiLoopToggle = DefenseAntiSec:AddToggle({
    Name = "Anti Loop",
    Default = false,
    Callback = function(Callback22) setAntiLoopEnabled(Callback22) end,
  })

  UIElements.DefenseAntiNetworkToggle = DefenseAntiSec:AddToggle({
    Name = "Anti Network",
    Default = false,
    Callback = function(Callback23) setAntiNetworkEnabled(Callback23) end,
  })

  UIElements.DefenseAntiGucciToggle = DefenseAntiSec:AddToggle({
    Name = "Anti Gucci",
    Default = false,
    Callback = function(var53) fn_45(var53) end,
  })

  UIElements.DefenseAntiKickToggle = DefenseAntiSec:AddToggle({
    Name = "Anti Kick",
    Default = false,
    Callback = function(antiKick) fn_49(antiKick) end,
  })

  CounterSec = DefenseTab:AddSection({ Name = "Counter-Attack" })

  CounterSec:AddToggle({
    Name = "Auto Counter",
    Default = false,
    Callback = function(Callback24) _G.AutoAttacker = Callback24 end,
    Save = true,
    Flag = "rinnegan_toggle",
  })

  CounterSec:AddDropdown({
    Name = "Counter Mode",
    Default = "Fling",
    Options = { "Fling", "Kill" },
    Callback = function(Callback25) counterMode = Callback25 end,
  })

  NormalAurasSec = AuraTab:AddSection({ Name = "Normal Auras" })
  FlingAuraSec = AuraTab:AddSection({ Name = "Fling Aura" })
  TornadoAuraSec = AuraTab:AddSection({ Name = "Tornado Aura" })

  UIElements.KillAuraToggle = NormalAurasSec:AddToggle({
    Name = "Kill Aura",
    Default = false,
    Callback = function(Callback26)
      _G.DeathAura = Callback26

      if Callback26 then
        task.spawn(function()
          while _G.DeathAura do
            for _, player in ipairs(players:GetPlayers()) do
              if player ~= localPlayer and player.Character
                and player.Character:FindFirstChild("HumanoidRootPart")
                and player.Character:FindFirstChild("Humanoid") then
                if player.Character.Humanoid.Health > 0 then
                  if fn_52(player) then
                    local humanoidRootPart = player.Character.HumanoidRootPart
                    local humanoid = player.Character.Humanoid

                    pcall(function()
                      grabEvents.DestroyGrabLine:FireServer(humanoidRootPart)
                    end)

                    if not humanoidRootPart:FindFirstChild("SkyVelocity") then
                      local skyVelocity = Instance.new("BodyVelocity")
                      skyVelocity.Name = "SkyVelocity"
                      skyVelocity.Velocity = Vector3.new(0, 999999, 0)
                      skyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                      skyVelocity.Parent = humanoidRootPart

                      debris:AddItem(skyVelocity, 1)
                    end

                    humanoid.BreakJointsOnDeath = false
                    humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                    humanoid.Jump = true
                    humanoid.Sit = false
                  end
                end
              end
            end

            task.wait()
          end
        end)
      end
    end,
  })

  UIElements.AttractionAuraToggle = NormalAurasSec:AddToggle({
    Name = "Attraction Aura",
    Default = false,
    Callback = function(Callback27)
      _G.AttractionAura = Callback27

      if Callback27 then
        task.spawn(function()
          while _G.AttractionAura do
            for _, player in ipairs(players:GetPlayers()) do
              if player ~= localPlayer and player.Character
                and player.Character:FindFirstChild("HumanoidRootPart")
                and player.Character:FindFirstChild("Humanoid") then
                local humanoid = player.Character.Humanoid

                if fn_52(player) then
                  humanoid.Sit = false
                  humanoid.WalkSpeed = 25

                  if localPlayer.Character
                    and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    humanoid:MoveTo(localPlayer.Character.HumanoidRootPart.Position)
                  end
                end
              end
            end

            task.wait()
          end
        end)
      end
    end,
  })

  UIElements.FlingAuraToggle = FlingAuraSec:AddToggle({
    Name = "Fling Aura",
    Default = false,
    Callback = function(Callback28)
      _G.FlingAura = Callback28

      if Callback28 then
        task.spawn(function()
          while _G.FlingAura do
            if _G.FlingTarget == "Player" or _G.FlingTarget == "Players and Objects" then
              for _, player in ipairs(players:GetPlayers()) do
                if player ~= localPlayer and player.Character
                  and player.Character:FindFirstChild("HumanoidRootPart") then
                  local humanoidRootPart = player.Character.HumanoidRootPart

                  if fn_52(player)
                    and not humanoidRootPart:FindFirstChild("FlingAuraVelocity")
                    and localPlayer.Character
                    and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    local cframe16 = CFrame.lookAt(
                      localPlayer.Character.HumanoidRootPart.Position,
                      humanoidRootPart.Position
                    )

                    local flingAuraVelocity = Instance.new("BodyVelocity")
                    flingAuraVelocity.Name = "FlingAuraVelocity"
                    flingAuraVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

                    flingAuraVelocity.Velocity = Vector3.new(
                      cframe16.LookVector.X, 0.5, cframe16.LookVector.Z
                    ) * _G.FlingStrength

                    flingAuraVelocity.Parent = humanoidRootPart

                    debris:AddItem(flingAuraVelocity, 0.1)
                  end
                end
              end
            end

            if _G.FlingTarget == "Objects" or _G.FlingTarget == "Players and Objects" then
              for _, item in ipairs((fn_53())) do
                if item and item:IsA("BasePart") and localPlayer.Character
                  and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
                  if fn_51(item) and not item:FindFirstChild("FlingAuraVelocity") then
                    local cframe17 = CFrame.lookAt(
                      localPlayer.Character.HumanoidRootPart.Position, item.Position
                    )

                    local flingAuraVelocity = Instance.new("BodyVelocity")
                    flingAuraVelocity.Name = "FlingAuraVelocity"
                    flingAuraVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

                    flingAuraVelocity.Velocity = Vector3.new(
                      cframe17.LookVector.X, 0.5, cframe17.LookVector.Z
                    ) * _G.FlingStrength

                    flingAuraVelocity.Parent = item

                    debris:AddItem(flingAuraVelocity, 0.1)
                  end
                end
              end
            end

            task.wait(0.1)
          end
        end)
      end
    end,
  })

  UIElements.FlingStrengthSlider = FlingAuraSec:AddSlider({
    Name = "Strength",
    Min = 400,
    Max = 10000,
    Default = 400,
    Increment = 100,
    Callback = function(Callback29) _G.FlingStrength = Callback29 end,
  })

  FlingAuraSec:AddDropdown({
    Name = "Target",
    Default = "Player",
    Options = { "Player", "Objects", "Players and Objects" },
    Callback = function(Callback30) _G.FlingTarget = Callback30 end,
  })

  UIElements.TornadoAuraToggle = TornadoAuraSec:AddToggle({
    Name = "Tornado Aura",
    Default = false,
    Callback = function(Callback31)
      _G.TornadoAura = Callback31
      _G.TornadoAuraRange = 60

      if Callback31 then
        task.spawn(function()
          while _G.TornadoAura do
            local g15 = _G.HolonGetTornadoAuraSearchRadius()
            local g16 = _G.HolonCheckObjectsAroundPlayer(g15)

            if localPlayer.Character
              and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
              local items22 = {}
              local now = tick()

              for _, item in ipairs(g16) do
                if item and item.Parent and (fn_50(item) or fn_51(item)) then
                  table.insert(items22, item)
                end
              end

              local humanoidRootPart = localPlayer.Character.HumanoidRootPart

              for k_22 in pairs(_G.HolonTornadoAuraParts) do
                if k_22
                  and k_22.Parent
                  and not table.find(items22, k_22)
                  and (fn_50(k_22)
                    or (k_22.Position - humanoidRootPart.Position).Magnitude <= g15 + 12) then
                  table.insert(items22, k_22)
                end
              end

              for _, item in ipairs(items22) do
                _G.HolonApplyTornadoAuraToPart(item, _, #items22, now)
              end

              for k_23 in pairs(_G.HolonTornadoAuraParts) do
                if not table.find(items22, k_23) then
                  local tornadoAuraBP = k_23 and k_23.Parent
                    and k_23:FindFirstChild("TornadoAuraBP")

                  local tornadoAuraBG = k_23 and k_23.Parent
                    and k_23:FindFirstChild("TornadoAuraBG")

                  if tornadoAuraBP then
                    tornadoAuraBP:Destroy()
                  end

                  if tornadoAuraBG then
                    tornadoAuraBG:Destroy()
                  end

                  if k_23 and k_23.Parent then
                    local CanCollide = _G.HolonTornadoAuraCollisions[k_23]

                    if CanCollide ~= nil then
                      k_23.CanCollide = CanCollide
                    end
                  end

                  _G.HolonTornadoAuraCollisions[k_23] = nil
                  _G.HolonTornadoAuraParts[k_23] = nil
                end
              end
            end

            task.wait(0.08)
          end

          _G.HolonClearTornadoAuraMovers()
        end)
      else
        _G.HolonClearTornadoAuraMovers()
      end
    end,
  })

  UIElements.TornadoAuraRadiusSlider = TornadoAuraSec:AddSlider({
    Name = "Tornado Radius",
    Min = 4,
    Max = 30,
    Default = 10,
    Increment = 1,
    Callback = function(Callback32) _G.TornadoAuraRadius = Callback32 end,
  })

  UIElements.TornadoAuraHeightSlider = TornadoAuraSec:AddSlider({
    Name = "Tornado Height",
    Min = 8,
    Max = 80,
    Default = 28,
    Increment = 1,
    Callback = function(Callback33) _G.TornadoAuraHeight = Callback33 end,
  })

  UIElements.TornadoAuraSpeedSlider = TornadoAuraSec:AddSlider({
    Name = "Rotation Speed",
    Min = 1,
    Max = 30,
    Default = 8,
    Increment = 1,
    Callback = function(Callback34) _G.TornadoAuraSpeed = Callback34 end,
  })

  PlayerViewSec = PlayerTab:AddSection({ Name = "View & Camera" })

  UIElements.ThirdPersonToggle = PlayerViewSec:AddToggle({
    Name = "Third Person View",
    Default = false,
    Callback = function(Callback35)
      if Callback35 then
        localPlayer.CameraMode = Enum.CameraMode.Classic
        localPlayer.CameraMaxZoomDistance = 500
        localPlayer.CameraMinZoomDistance = 0.5
      else
        localPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
        localPlayer.CameraMaxZoomDistance = 0.5
        localPlayer.CameraMinZoomDistance = 0.5
      end
    end,
  })

  UIElements.FOVSlider = PlayerViewSec:AddSlider({
    Name = "FOV Adjustment",
    Min = 30,
    Max = 120,
    Default = currentCamera.FieldOfView,
    Increment = 1,
    Callback = function(Callback36) currentCamera.FieldOfView = Callback36 end,
  })

  MainSec = MainTab:AddSection({ Name = "Effect Control" })
  targetMainName = targetMainName ~= "" and targetMainName or ""

  UIElements.MainTargetDropdown = registerPlayerDropdown(MainSec:AddDropdown(withPlayerDropdownStyle({
    Name = "Main Target",
    Default = localPlayer.DisplayName .. " (@" .. localPlayer.Name .. ")",
    Callback = function(Callback37)
      targetMainName = parseSelectedPlayerName(Callback37) or localPlayer.Name
      findFirstChild = players:FindFirstChild(targetMainName) or localPlayer
    end,
  })))

  local num11 = 1

  local g17 = _G

  g17.HolonCombineTemplateState = _G.HolonCombineTemplateState or {
    Folder = "holon_config/combined_templates",
    Name = "combine_template1",
    Selected = nil,
  }

  function _G.HolonSanitizeCombineTemplateName(g19_)
    return (tostring(g19_ or ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("%.json$", ""):gsub(
      "[\\/:*?\"<>|]", "_"
    ))
  end

  function _G.HolonGetCombineTemplatePath(g19)
    return _G.HolonCombineTemplateState.Folder .. "/"
      .. _G.HolonSanitizeCombineTemplateName(g19) .. ".json"
  end

  function _G.HolonGetCombineTemplateList()
    local gsubs = {}
    local folder = _G.HolonCombineTemplateState.Folder

    if not isfolder(folder) then
      makefolder(folder)
    end

    for _, item in ipairs(listfiles(folder)) do
      if item:sub(-5) == ".json" then
        local gsub = item:gsub(folder .. "\\", ""):gsub(folder .. "/", "")
        table.insert(gsubs, gsub)
      end
    end

    table.sort(gsubs)

    if #gsubs == 0 then
      table.insert(gsubs, "No Template")
    end

    return gsubs
  end

  local modeAddDropdown, addDropdown, countAddSlider, speedAddSlider, sizeAddSlider, heightAddSlider, depthAddSlider, addSlider, addSlider2, addSlider3

  function _G.HolonRefreshCombinedSlotEditor()
    local str7 = "Mode" .. num11

    if modeAddDropdown then
      modeAddDropdown:Set(modeNames[payload.Combined[str7]] or payload.Combined[str7] or "None")
    end

    if addDropdown then
      addDropdown:Set(payload.Combined[str7 .. "Item"] or "Sync with Main")
    end

    if countAddSlider then
      countAddSlider:Set(payload.Combined[str7 .. "Count"] or 0)
    end

    if speedAddSlider then
      speedAddSlider:Set(payload.Combined[str7 .. "Speed"] or 1)
    end

    if sizeAddSlider then
      sizeAddSlider:Set(payload.Combined[str7 .. "Size"] or 1)
    end

    if heightAddSlider then
      heightAddSlider:Set(payload.Combined[str7 .. "Height"] or 0)
    end

    if depthAddSlider then
      depthAddSlider:Set(payload.Combined[str7 .. "Back"] or 0)
    end

    if addSlider then
      addSlider:Set(payload.Combined[str7 .. "RotX"] or 0)
    end

    if addSlider2 then
      addSlider2:Set(payload.Combined[str7 .. "RotY"] or 0)
    end

    if addSlider3 then
      addSlider3:Set(payload.Combined[str7 .. "RotZ"] or 0)
    end
  end

  function _G.HolonRefreshCombineTemplateDropdown(selected_)
    if UIElements.CombineTemplateDropdown then
      local g18 = _G.HolonGetCombineTemplateList()
      local selected = selected_ or _G.HolonCombineTemplateState.Selected

      if selected and not table.find(g18, selected) then
        selected = nil
      end

      UIElements.CombineTemplateDropdown:Refresh(g18, true)

      if selected then
        UIElements.CombineTemplateDropdown:Set(selected)
        _G.HolonCombineTemplateState.Selected = selected
      elseif g18[1] == "No Template" then
        UIElements.CombineTemplateDropdown:Set("No Template")
        _G.HolonCombineTemplateState.Selected = nil
      else
        UIElements.CombineTemplateDropdown:Set(g18[1])
        _G.HolonCombineTemplateState.Selected = g18[1]
      end
    end
  end

  function _G.HolonGetCombinedTemplateSnapshot()
    return { Combined = fn_11(payload.Combined or items7.Combined), CombinedActive = combinedActive }
  end

  function _G.HolonApplyCombinedTemplateData(combinedActive_)
    if type(combinedActive_) ~= "table" then
      return false, "Template data is invalid"
    else
      local combined = combinedActive_.Combined or combinedActive_

      if type(combined) ~= "table" then
        return false, "Combine settings not found"
      end

      payload.Combined = fn_11(items7.Combined)

      for k_24, item in pairs(combined) do
        local combined2 = payload.Combined
        combined2[k_24] = type(item) == "table" and fn_11(item) or item
      end

      if combinedActive_.CombinedActive ~= nil then
        combinedActive = combinedActive_.CombinedActive and true or false

        if UIElements.CombinedToggle then
          UIElements.CombinedToggle:Set(combinedActive)
        end
      end

      _G.HolonRefreshCombinedSlotEditor()
      return true
    end
  end

  players.PlayerAdded:Connect(function()
    task.wait(0.5)
    refreshRegisteredPlayerDropdowns()
  end)

  players.PlayerRemoving:Connect(function()
    task.wait(0.5)
    refreshRegisteredPlayerDropdowns()
  end)

  UIElements.EffectToggle = MainSec:AddToggle({
    Name = "Enable Effect",
    Default = false,
    Callback = function(Callback38)
      if Callback38 then
        checkRunService2()
      else
        fn_12()
      end
    end,
  })

  UIElements.FollowMethodDropdown = MainSec:AddDropdown({
    Name = "Follow Method",
    Default = "Player",
    Options = { "Player", "Fixed", "Look Direction" },
    Callback = function(Callback39) followMethod = Callback39 end,
  })

  UIElements.ModeDropdown = MainSec:AddDropdown({
    Name = "Mode Selection",
    Default = modeNames.Wing,
    Options = getModeList(),
    Callback = function(Callback40)
      currentMode = modeKeys[Callback40]
      combinedActive = false

      if currentMode == "Draw3D" then
        updateDraw3DOverlay()
      end
    end,
  })

  UIElements.ItemDropdown = MainSec:AddDropdown({
    Name = "Select Control Target",
    Default = "None",
    Options = { "None" },
    Callback = function(Callback41) selectedItemName = Callback41 end,
  })

  local itemDropdown = UIElements.ItemDropdown

  local function checkIntegrity5()
    items9 = {}
    local name = localPlayer.Name
    local items23 = {}
    local plots = workspace:FindFirstChild("Plots")
    local plotItems = workspace:FindFirstChild("PlotItems")

    if useOtherToys then
      for _, child in ipairs(workspace:GetChildren()) do
        if child.Name:match("SpawnedInToys$") then
          for _, child_40 in ipairs(child:GetChildren()) do
            table.insert(items23, child_40)
          end
        end
      end
    else
      local findFirstChild27 = workspace:FindFirstChild(name .. "SpawnedInToys")

      if findFirstChild27 then
        for _, child in ipairs(findFirstChild27:GetChildren()) do
          table.insert(items23, child)
        end
      end
    end

    if plots and plotItems then
      for _, child in ipairs(plots:GetChildren()) do
        local plotSign = child:FindFirstChild("PlotSign")

        local thisPlotsOwners = plotSign
          and (plotSign:FindFirstChild("ThisPlotsOwners") or plotSign:FindFirstChild("Owner"))

        if thisPlotsOwners then
          local instance = thisPlotsOwners:FindFirstChild("Value") or thisPlotsOwners
          local data3 = instance:FindFirstChild("Data") or instance
          local stringValue = data3:IsA("StringValue") and data3.Value == name

          if stringValue or useOtherToys then
            local findFirstChild28 = plotItems:FindFirstChild(child.Name)

            if findFirstChild28 then
              for _, child_43 in ipairs(findFirstChild28:GetChildren()) do
                table.insert(items23, child_43)
              end

              if stringValue and not _G.ToyWatcher then
                _G.ToyWatcher = true

                findFirstChild28.ChildAdded:Connect(function()
                  task.wait(0.1)
                  checkIntegrity5()
                end)

                findFirstChild28.ChildRemoved:Connect(function()
                  task.wait(0.1)
                  checkIntegrity5()
                end)
              end
            end

            if stringValue and not useOtherToys then
              break
            end
          end
        end
      end
    end

    for _, child in ipairs(workspace:GetChildren()) do
      local owner = child:FindFirstChild("Owner") or child:FindFirstChild("PartOwner")

      if child:IsA("Model") and owner and owner:IsA("StringValue") then
        if (owner.Value == name or useOtherToys) and not table.find(items23, child) then
          table.insert(items23, child)
        end
      end
    end

    for _, item in ipairs(items23) do
      if item:IsA("Model") and item.PrimaryPart then
        local name_3 = tostring(item.Name)

        if not table.find(items9, name_3) then
          table.insert(items9, name_3)
        end
      end
    end

    local tbl20 = { "All Toys" }
    local tbl21 = { "All Toys", "Sync with Main" }

    for _, item in ipairs(items9) do
      table.insert(tbl20, item)
      table.insert(tbl21, item)
    end

    if itemDropdown then
      itemDropdown:Refresh(tbl20, true)
    end

    if addDropdown then
      addDropdown:Refresh(tbl21, true)
      addDropdown:Set(payload.Combined[("Mode" .. num11) .. "Item"] or "Sync with Main")
    end
  end

  MainSec:AddButton({
    Name = "Refresh Toy List",
    Callback = function()
      checkIntegrity5()
      OrionLib:MakeNotification({ Name = "Updated", Content = "Rescanned toy list", Time = 3 })
    end,
  })

  UIElements.OtherToysToggle = MainSec:AddToggle({
    Name = "Use Other Players Toys",
    Default = false,
    Callback = function(Callback42)
      useOtherToys = Callback42
      checkIntegrity5()
    end,
  })

  task.spawn(checkIntegrity5)
  Draw3DSec = MainTab:AddSection({ Name = "3D Drawing" })

  UIElements.Draw3DWindowToggle = Draw3DSec:AddToggle({
    Name = "3D Drawing Window",
    Default = false,
    Callback = function(Callback43) setDraw3DOverlayVisible(Callback43) end,
  })

  UIElements.Draw3DPreviewToggle = Draw3DSec:AddToggle({
    Name = "Show 3D Preview",
    Default = payload.Draw3D.Preview ~= false,
    Callback = function(Callback44) setDraw3DPreviewVisible(Callback44) end,
  })

  AnimSec = MainTab:AddSection({ Name = "Animation" })
  local morphSequence = false

  AnimSec:AddToggle({
    Name = "Morph Sequence",
    Default = false,
    Callback = function(Callback45)
      morphSequence = Callback45

      if Callback45 then
        task.spawn(function()
          local AnimSpeed = 1 / payload.AnimSpeed
          currentMode = "MagicCircle"
          payload.MagicCircle.Height = -10
          checkRunService2()

          for i30 = -10, 5, 0.5 do
            if not morphSequence then
              break
            end

            payload.MagicCircle.Height = i30
            task.wait(0.2 * AnimSpeed)
          end

          if not morphSequence then
            return
          end

          currentMode = "Merkaba"
          task.wait(6 * AnimSpeed)

          if not morphSequence then
            return
          end

          currentMode = "FloatStone"

          payload.FloatStone.Chaos = true
          payload.FloatStone.Size = 2

          for i31 = 2, 15, 0.5 do
            if not morphSequence then
              break
            end

            payload.FloatStone.Size = i31
            task.wait(0.05 * AnimSpeed)
          end
        end)
      end
    end,
  })

  local surge = false

  AnimSec:AddToggle({
    Name = "Surge",
    Default = false,
    Callback = function(Callback46)
      surge = Callback46

      if Callback46 then
        task.spawn(function()
          local AnimSpeed = 1 / payload.AnimSpeed
          currentMode = "MagicCircle"

          payload.MagicCircle.Height = -3
          payload.MagicCircle.Size = 5
          payload.MagicCircle.Speed = 10

          checkRunService2()

          for i32 = 5, 30, 2 do
            if not surge then
              break
            end

            payload.MagicCircle.Size = i32
            task.wait(0.09 * AnimSpeed)
          end

          if not surge then
            return
          end

          currentMode = "Sphere"
          payload.Sphere.Size = 30
          task.wait(1 * AnimSpeed)

          if not surge then
            return
          end

          for i33 = 30, 3, 2 do
            if not surge then
              break
            end

            payload.Sphere.Size = i33
            payload.Sphere.Speed = (payload.Sphere.Speed or 1) + 0.5

            task.wait(0.05 * AnimSpeed)
          end

          if not surge then
            return
          end

          task.wait(0.9 * AnimSpeed)

          if not surge then
            return
          end

          payload.Sphere.Speed = 20

          for i34 = 3, 25, 3 do
            if not surge then
              break
            end

            payload.Sphere.Size = i34
            task.wait(0.04 * AnimSpeed)
          end

          if not surge then
            return
          end

          task.wait(1.5 * AnimSpeed)

          if not surge then
            return
          end

          currentMode = "BackGuard"

          payload.BackGuard.Back = 15
          payload.BackGuard.Height = 5
          payload.BackGuard.Size = 20
          payload.BackGuard.Speed = 1
        end)
      end
    end,
  })

  CombineSec = ModeSetTab:AddSection({ Name = "Combine Settings" })

  UIElements.CombinedToggle = CombineSec:AddToggle({
    Name = "Use Combine Mode",
    Default = false,
    Callback = function(Callback47) combinedActive = Callback47 end,
  })

  local function computeOptions2()
    local tbl22 = { "None" }

    for _, item in ipairs({
      "Wing", "Heart", "Star", "Vortex", "Sphere", "Rotate", "Cat", "Pet", "Text",
      "MagicCircle", "MagicCircle2", "MagicCircle3", "FloatStone", "Merkaba", "Cube", "Pyramid",
      "MirrorPlayer", "Beam", "BackGuard", "Tornado", "Gyro", "Draw3D",
    }) do
      table.insert(tbl22, modeNames[item])
    end

    return tbl22
  end

  CombineSec:AddButton({
    Name = "Refresh Toy List",
    Callback = function()
      checkIntegrity5()
      OrionLib:MakeNotification({ Name = "Updated", Content = "Rescanned toy list", Time = 3 })
    end,
  })

  UIElements.CombineSlotDropdown = CombineSec:AddDropdown({
    Name = "Select Slot to Edit",
    Default = "Slot 1",
    Options = { "Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5" },
    Callback = function(Callback48)
      num11 = tonumber(Callback48:match("%d+"))
      _G.HolonRefreshCombinedSlotEditor()
    end,
  })

  UIElements.CombineTemplateDropdown = CombineSec:AddDropdown({
    Name = "Select Saved Template",
    Default = "No Template",
    Options = _G.HolonGetCombineTemplateList(),
    Callback = function(Callback49)
      if Callback49 == "No Template" then
        _G.HolonCombineTemplateState.Selected = nil
      else
        _G.HolonCombineTemplateState.Selected = Callback49
      end
    end,
  })

  _G.HolonRefreshCombineTemplateDropdown()
  _G.HolonCombineTemplateActionRow = CombineSec:AddHorizontalGroup({ Height = 38, Padding = 6 })

  _G.HolonCombineTemplateActionRow:AddButton({
    Name = "Load",
    Width = 0.48,
    Icon = "",
    Callback = function()
      if not _G.HolonCombineTemplateState.Selected then
        OrionLib:MakeNotification({
          Name = "Template",
          Content = "Please select a template to load",
          Time = 3,
        })

        return
      end

      local holonCombineTemplateState_ = _G.HolonCombineTemplateState.Folder .. "/"
        .. _G.HolonCombineTemplateState.Selected

      if not isfile(holonCombineTemplateState_) then
        _G.HolonRefreshCombineTemplateDropdown()

        OrionLib:MakeNotification({
          Name = "Template",
          Content = "Template file not found",
          Time = 3,
        })
      else
        local ok, result = pcall(function() return httpService:JSONDecode(readfile(holonCombineTemplateState_)) end)

        if not ok then
          OrionLib:MakeNotification({
            Name = "Template",
            Content = "Failed to load template",
            Time = 3,
          })
        else
          local ok6, Content = _G.HolonApplyCombinedTemplateData(result)

          if not ok6 then
            OrionLib:MakeNotification({
              Name = "Template",
              Content = Content or "Failed to apply template",
              Time = 3,
            })

            return
          end

          OrionLib:MakeNotification({
            Name = "Template",
            Content = _G.HolonCombineTemplateState.Selected .. " loaded",
            Time = 3,
          })
        end
      end
    end,
  })

  _G.HolonCombineTemplateActionRow:AddButton({
    Name = "Delete",
    Width = 0.48,
    Icon = "",
    Callback = function()
      if not _G.HolonCombineTemplateState.Selected then
        OrionLib:MakeNotification({
          Name = "Template",
          Content = "Please select a template to delete",
          Time = 3,
        })

        return
      end

      local holonCombineTemplateState = _G.HolonCombineTemplateState.Folder .. "/"
        .. _G.HolonCombineTemplateState.Selected

      local var54 = delfile or deletefile

      if not var54 then
        OrionLib:MakeNotification({
          Name = "Template",
          Content = "Deletion is not supported in this executor",
          Time = 3,
        })
      elseif not pcall(function() var54(holonCombineTemplateState) end) then
        OrionLib:MakeNotification({
          Name = "Template",
          Content = "Failed to delete template",
          Time = 3,
        })
      else
        local selected = _G.HolonCombineTemplateState.Selected

        _G.HolonCombineTemplateState.Selected = nil
        _G.HolonRefreshCombineTemplateDropdown()

        OrionLib:MakeNotification({
          Name = "Template",
          Content = selected .. " deleted",
          Time = 3,
        })
      end
    end,
  })

  _G.HolonCombineTemplateSaveRow = CombineSec:AddHorizontalGroup({ Height = 38, Padding = 6 })

  _G.HolonCombineTemplateSaveRow:AddTextbox({
    Name = "Template Name to Save",
    Default = _G.HolonCombineTemplateState.Name,
    TextDisappear = false,
    Width = 0.78,
    Callback = function(Callback50)
      local holonCombineTemplateState = _G.HolonCombineTemplateState
      holonCombineTemplateState.Name = Callback50 or _G.HolonCombineTemplateState.Name
    end,
  })

  _G.HolonCombineTemplateSaveRow:AddButton({
    Name = "Save",
    Width = 0.18,
    Icon = "",
    Callback = function()
      local g19 = _G.HolonSanitizeCombineTemplateName(_G.HolonCombineTemplateState.Name)

      if g19 == "" then
        OrionLib:MakeNotification({
          Name = "Template",
          Content = "Enter a template name",
          Time = 3,
        })
      else
        if not isfolder(_G.HolonCombineTemplateState.Folder) then
          makefolder(_G.HolonCombineTemplateState.Folder)
        end

        local g20 = _G.HolonGetCombineTemplatePath(g19)

        local ok, result = pcall(function()
          return httpService:JSONEncode(_G.HolonGetCombinedTemplateSnapshot())
        end)

        if not ok then
          OrionLib:MakeNotification({
            Name = "Template",
            Content = "Failed to save template",
            Time = 3,
          })

          return
        end

        writefile(g20, result)

        _G.HolonCombineTemplateState.Selected = g19 .. ".json"
        _G.HolonRefreshCombineTemplateDropdown(_G.HolonCombineTemplateState.Selected)

        OrionLib:MakeNotification({
          Name = "Template",
          Content = _G.HolonCombineTemplateState.Selected .. "  saved",
          Time = 3,
        })
      end
    end,
  })

  modeAddDropdown = CombineSec:AddDropdown({
    Name = "Mode",
    Default = modeNames[payload.Combined.Mode1],
    Options = computeOptions2(),
    Callback = function(mode) payload.Combined["Mode" .. num11] = modeKeys[mode] end,
  })

  UIElements.CombineModeEditor = modeAddDropdown

  addDropdown = CombineSec:AddDropdown({
    Name = "Toy to Use",
    Default = payload.Combined.Mode1Item or "Sync with Main",
    Options = { "All Toys", "Sync with Main" },
    Callback = function(var55) payload.Combined["Mode" .. num11 .. "Item"] = var55 end,
  })

  UIElements.CombineItemEditor = addDropdown

  countAddSlider = CombineSec:AddSlider({
    Name = "Count",
    Min = 0,
    Max = 200,
    Default = payload.Combined.Mode1Count,
    Callback = function(count_11) payload.Combined["Mode" .. num11 .. "Count"] = count_11 end,
  })

  UIElements.CombineCountEditor = countAddSlider

  speedAddSlider = CombineSec:AddSlider({
    Name = "Speed",
    Min = 0,
    Max = 100,
    Default = payload.Combined.Mode1Speed,
    Callback = function(var56) payload.Combined["Mode" .. num11 .. "Speed"] = var56 end,
  })

  UIElements.CombineSpeedEditor = speedAddSlider

  sizeAddSlider = CombineSec:AddSlider({
    Name = "Size",
    Min = 1,
    Max = 150,
    Default = payload.Combined.Mode1Size,
    Callback = function(size) payload.Combined["Mode" .. num11 .. "Size"] = size end,
  })

  UIElements.CombineSizeEditor = sizeAddSlider

  heightAddSlider = CombineSec:AddSlider({
    Name = "Height",
    Min = -50,
    Max = 50,
    Default = payload.Combined.Mode1Height,
    Callback = function(var57) payload.Combined["Mode" .. num11 .. "Height"] = var57 end,
  })

  UIElements.CombineHeightEditor = heightAddSlider

  depthAddSlider = CombineSec:AddSlider({
    Name = "Depth",
    Min = -50,
    Max = 50,
    Default = payload.Combined.Mode1Back,
    Callback = function(depth) payload.Combined["Mode" .. num11 .. "Back"] = depth end,
  })

  UIElements.CombineBackEditor = depthAddSlider

  addSlider = CombineSec:AddSlider({
    Name = "Individual Rotation X",
    Min = -180,
    Max = 180,
    Default = payload.Combined.Mode1RotX,
    Callback = function(var58) payload.Combined["Mode" .. num11 .. "RotX"] = var58 end,
  })

  addSlider2 = CombineSec:AddSlider({
    Name = "Individual Rotation Y",
    Min = -180,
    Max = 180,
    Default = payload.Combined.Mode1RotY,
    Callback = function(individualRotationY) payload.Combined["Mode" .. num11 .. "RotY"] = individualRotationY end,
  })

  addSlider3 = CombineSec:AddSlider({
    Name = "Individual Rotation Z",
    Min = -180,
    Max = 180,
    Default = payload.Combined.Mode1RotZ,
    Callback = function(var59) payload.Combined["Mode" .. num11 .. "RotZ"] = var59 end,
  })

  EditSec = ModeSetTab:AddSection({ Name = "Shared Settings Editor" })
  local modeKey = "Wing"
  local speedAddSlider2, sizeWidthAddSlider, heightAddSlider2, depthAddSlider2

  EditSec:AddDropdown({
    Name = "Mode to Edit",
    Default = modeNames.Wing,
    Options = getModeList(),
    Callback = function(Callback51)
      modeKey = modeKeys[Callback51]

      if speedAddSlider2 then
        speedAddSlider2:Set(payload[modeKey].Speed or 10)
      end

      if sizeWidthAddSlider then
        sizeWidthAddSlider:Set(payload[modeKey].Size or 10)
      end

      if heightAddSlider2 then
        heightAddSlider2:Set(payload[modeKey].Height or 0)
      end

      if depthAddSlider2 then
        depthAddSlider2:Set(payload[modeKey].Back or 0)
      end
    end,
  })

  speedAddSlider2 = EditSec:AddSlider({
    Name = "Speed",
    Min = 0,
    Max = 100,
    Default = payload.Wing.Speed or 10,
    Callback = function(speed) payload[modeKey].Speed = speed end,
  })

  sizeWidthAddSlider = EditSec:AddSlider({
    Name = "Size/Width",
    Min = 1,
    Max = 150,
    Default = payload.Wing.Size or 10,
    Callback = function(var60) payload[modeKey].Size = var60 end,
  })

  heightAddSlider2 = EditSec:AddSlider({
    Name = "Height",
    Min = -50,
    Max = 50,
    Default = payload.Wing.Height or 0,
    Callback = function(height) payload[modeKey].Height = height end,
  })

  depthAddSlider2 = EditSec:AddSlider({
    Name = "Depth",
    Min = -50,
    Max = 50,
    Default = payload.Wing.Back or 0,
    Callback = function(var61) payload[modeKey].Back = var61 end,
  })

  local modeSetTab = ModeSetTab

  for _, item in ipairs({
    "Wing", "Heart", "Star", "Vortex", "Sphere", "Rotate", "Cat", "Pet", "Text", "MagicCircle",
    "MagicCircle2", "MagicCircle3", "FloatStone", "Merkaba", "Cube", "Pyramid", "MirrorPlayer",
    "Beam", "BackGuard", "Tornado", "Gyro", "Draw3D",
  }) do
    local var62 = item == "Wing"
    local var63 = var62

    if not var62 then
      local var64 = item == "Pet"
      local var65 = var64

      if not var64 then
        local var66 = item == "Text" or item == "MagicCircle2" or item == "MagicCircle3"
          or item == "Beam" or item == "FloatStone" or item == "Tornado"
          or item == "Rotate" or item == "Draw3D" or item == "MirrorPlayer"

        var65 = var66
      end

      var63 = var65
    end

    if var63 then
      local addSection = modeSetTab:AddSection({ Name = modeNames[item] or item })

      if item == "Wing" then
        addSection:AddToggle({
          Name = "Root Fixed",
          Default = payload.Wing.RootFixed,
          Callback = function(rootFixed) payload.Wing.RootFixed = rootFixed end,
        })

        addSection:AddSlider({
          Name = "Distance from Body (Gap)",
          Min = 0,
          Max = 50,
          Default = payload.Wing.Gap or 10,
          Callback = function(gap) payload.Wing.Gap = gap end,
        })

        addSection:AddSlider({
          Name = "Joint Count",
          Min = 0,
          Max = 10,
          Default = 3,
          Callback = function(jointCount) payload.Wing.Joints = jointCount end,
        })

        addSection:AddSlider({
          Name = "V Angle (Forward/Back)",
          Min = -180,
          Max = 180,
          Default = 0,
          Callback = function(v_Angle) payload.Wing.V_Angle = v_Angle end,
        })

        addSection:AddSlider({
          Name = "Vertical Tilt",
          Min = -90,
          Max = 90,
          Default = 0,
          Callback = function(verticalTilt) payload.Wing.Tilt = verticalTilt end,
        })

        addSection:AddSlider({
          Name = "Flap Strength",
          Min = 0,
          Max = 50,
          Default = 15,
          Callback = function(strength) payload.Wing.Strength = strength end,
        })

        addSection:AddToggle({
          Name = "Curve",
          Default = payload.Wing.Curve or false,
          Callback = function(curve) payload.Wing.Curve = curve end,
        })

        addSection:AddSlider({
          Name = "Curve Strength",
          Min = -50,
          Max = 50,
          Default = payload.Wing.CurveAmount or 10,
          Callback = function(curveAmount) payload.Wing.CurveAmount = curveAmount end,
        })

        addSection:AddToggle({
          Name = "Delay Mode (V Shape While Moving)",
          Default = payload.Global.MoveDelay or false,
          Callback = function(delayMode) payload.Global.MoveDelay = delayMode end,
        })

        addSection:AddSlider({
          Name = "Delay Strength",
          Min = 1,
          Max = 50,
          Default = (payload.Global.MoveDelayWeight or 0.05) * 100,
          Callback = function(moveDelayWeight) payload.Global.MoveDelayWeight = moveDelayWeight / 100 end,
        })
      elseif item == "Pet" then
        addSection:AddSlider({
          Name = "Unit Count",
          Min = 1,
          Max = 10,
          Default = 2,
          Callback = function(unitCount) payload.Pet.Count = unitCount end,
        })

        addSection:AddSlider({
          Name = "Joint Count (Wave)",
          Min = 0,
          Max = 10,
          Default = 3,
          Callback = function(joints) payload.Pet.Joints = joints end,
        })

        addSection:AddSlider({
          Name = "Horizontal Spread (Gap)",
          Min = 1,
          Max = 20,
          Default = 13,
          Callback = function(horizontalSpread) payload.Pet.Gap = horizontalSpread end,
        })
      elseif item == "Text" then
        addSection:AddTextbox({
          Name = "Display Text",
          Default = "HELLO",
          TextDisappear = false,
          Callback = function(content) payload.Text.Content = content end,
        })
      elseif item == "MagicCircle2" then
        addSection:AddSlider({
          Name = "Layer Count",
          Min = 1,
          Max = 5,
          Default = 3,
          Callback = function(layerCount) payload.MagicCircle2.Layers = layerCount end,
        })
      elseif item == "MagicCircle3" then
        addSection:AddSlider({
          Name = "Complexity",
          Min = 1,
          Max = 10,
          Default = 5,
          Callback = function(complexity) payload.MagicCircle3.Complexity = complexity end,
        })
      elseif item == "Beam" then
        addSection:AddSlider({
          Name = "Beam Count",
          Min = 1,
          Max = 20,
          Default = 8,
          Callback = function(beamCount) payload.Beam.Count = beamCount end,
        })
      elseif item == "FloatStone" then
        addSection:AddToggle({
          Name = "Chaos Movement",
          Default = false,
          Callback = function(chaos) payload.FloatStone.Chaos = chaos end,
        })
      elseif item == "Tornado" then
        addSection:AddSlider({
          Name = "Bottom Width",
          Min = 0,
          Max = 50,
          Default = payload.Tornado.Radius,
          Callback = function(bottomWidth) payload.Tornado.Radius = bottomWidth end,
        })

        addSection:AddSlider({
          Name = "Top Width",
          Min = 0,
          Max = 50,
          Default = payload.Tornado.TopRadius,
          Callback = function(topRadius_) payload.Tornado.TopRadius = topRadius_ end,
        })

        addSection:AddToggle({
          Name = "Pyramid Shape",
          Default = false,
          Callback = function(pyramidShape) payload.Tornado.Pyramid = pyramidShape end,
        })
      elseif item == "Rotate" then
        addSection:AddToggle({
          Name = "Wave (Wiggle)",
          Default = payload.Rotate.Wave or false,
          Callback = function(wave) payload.Rotate.Wave = wave end,
        })

        addSection:AddSlider({
          Name = "Wave Speed",
          Min = 1,
          Max = 20,
          Default = payload.Rotate.WaveSpeed or 2,
          Callback = function(waveSpeed) payload.Rotate.WaveSpeed = waveSpeed end,
        })

        addSection:AddSlider({
          Name = "Wave Amplitude",
          Min = 1,
          Max = 20,
          Default = payload.Rotate.WaveAmp or 2,
          Callback = function(waveAmp) payload.Rotate.WaveAmp = waveAmp end,
        })

        addSection:AddToggle({
          Name = "Ferris Wheel",
          Default = payload.Rotate.FerrisWheel or false,
          Callback = function(ferrisWheel) payload.Rotate.FerrisWheel = ferrisWheel end,
        })
      elseif item == "Draw3D" then
        addSection:AddSlider({
          Name = "Draw Distance",
          Min = 4,
          Max = 60,
          Default = payload.Draw3D.Depth or 18,
          Callback = function(depth) payload.Draw3D.Depth = depth end,
        })

        addSection:AddSlider({
          Name = "Point Spacing",
          Min = 1,
          Max = 20,
          Default = math.floor((payload.Draw3D.MinDistance or 0.03) * 100),
          Callback = function(pointSpacing) payload.Draw3D.MinDistance = pointSpacing / 100 end,
        })

        addSection:AddSlider({
          Name = "Wobble",
          Min = 0,
          Max = 20,
          Default = math.floor((payload.Draw3D.Wave or 0.4) * 10),
          Callback = function(wave) payload.Draw3D.Wave = wave / 10 end,
        })

        addSection:AddToggle({
          Name = "Show 3D Preview",
          Default = payload.Draw3D.Preview ~= false,
          Callback = function(Callback52)
            setDraw3DPreviewVisible(Callback52)

            if UIElements.Draw3DPreviewToggle then
              UIElements.Draw3DPreviewToggle:Set(Callback52)
            end
          end,
        })

        addSection:AddButton({
          Name = "Open Drawing Control Panel",
          Callback = function() ensureDraw3DOverlay() end,
        })

        addSection:AddButton({
          Name = "Clear Drawn Lines",
          Callback = function()
            clearDraw3DPath()
            updateDraw3DOverlay()
          end,
        })
      elseif item == "MirrorPlayer" then
        addSection:AddSlider({
          Name = "Part Spacing",
          Min = 0,
          Max = 20,
          Default = math.floor((payload.MirrorPlayer.EdgeSpacing or 1) * 10),
          Callback = function(partSpacing) payload.MirrorPlayer.EdgeSpacing = partSpacing / 10 end,
        })
      end
    end
  end

  GlobalSec = SubTab:AddSection({ Name = "System" })

  GlobalSec:AddButton({
    Name = "Reset Effects to World 0,0,0",
    Callback = function()
      if not failed then
        return
      end

      followMethod = "Fixed"
      cframe = CFrame.new(0, 0, 0)

      if UIElements.FollowMethodDropdown then
        UIElements.FollowMethodDropdown:Set("Fixed")
      end

      for _, item in ipairs(items10) do
        local item72 = item

        task.spawn(function()
          item72.AP.Enabled = false
          item72.Part.Anchored = true
          item72.Part.CFrame = CFrame.new(0, 0, 0)
          item72.AP.Position = Vector3.new(0, 0, 0)
          item72.Part.AssemblyLinearVelocity = Vector3.zero

          task.wait(0.1)

          item72.AP.Enabled = true
          item72.Part.Anchored = false
        end)
      end
    end,
  })

  UIElements.MaxToysSlider = GlobalSec:AddSlider({
    Name = "Max Toys to Use",
    Min = 1,
    Max = 200,
    Default = payload.Global.MaxToys or 100,
    Callback = function(maxToysToUse) payload.Global.MaxToys = maxToysToUse end,
  })

  UIElements.AutoWidthToggle = GlobalSec:AddToggle({
    Name = "Auto Width",
    Default = true,
    Callback = function(Callback53) autoWidth = Callback53 end,
  })

  UIElements.LowLatencyToggle = GlobalSec:AddToggle({
    Name = "Low Latency Mode (Others)",
    Default = false,
    Callback = function(Callback54)
      lowLatencyMode = Callback54

      if failed then
        checkRunService2()
      end
    end,
  })

  UIElements.AnimSpeedSlider = GlobalSec:AddSlider({
    Name = "Animation Speed Multiplier",
    Min = 1,
    Max = 50,
    Default = 10,
    Callback = function(animSpeed) payload.AnimSpeed = animSpeed / 10 end,
  })

  ResetSec = SubTab:AddSection({ Name = "Reset House Time Limit" })
  addParagraph = ResetSec:AddParagraph("House Status", "Waiting...")

  UIElements.PlotReturnToggle = ResetSec:AddToggle({
    Name = "Auto Detect House & Reset",
    Default = payload.PlotReturn.Enabled,
    Callback = function(Callback55)
      payload.PlotReturn.Enabled = Callback55

      if not Callback55 and addParagraph then
        addParagraph:Set("Disabled")
      end
    end,
  })

  CoordSec = SubTab:AddSection({ Name = "Coordinates & Position" })
  local holonHUDCoords, textLabel, connect12

  CoordSec:AddToggle({
    Name = "Always Show Coordinates in Separate Window",
    Default = false,
    Callback = function(Callback56)
      if Callback56 then
        if not holonHUDCoords then
          holonHUDCoords = Instance.new("ScreenGui")
          holonHUDCoords.Name = "HolonHUD_Coords"

          holonHUDCoords.Parent = coreGui:FindFirstChild("RobloxGui")
            or players.LocalPlayer:WaitForChild("PlayerGui")

          local frame = Instance.new("Frame")
          frame.Size = UDim2.new(0, 180, 0, 35)
          frame.Position = UDim2.new(0.5, -90, 0.05, 0)
          frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
          frame.BackgroundTransparency = 0.4
          frame.BorderSizePixel = 0
          frame.Active = true
          frame.Draggable = true
          frame.Parent = holonHUDCoords

          local uiCorner = Instance.new("UICorner")
          uiCorner.CornerRadius = UDim.new(0, 8)
          uiCorner.Parent = frame

          textLabel = Instance.new("TextLabel")
          textLabel.Size = UDim2.new(1, 0, 1, 0)
          textLabel.BackgroundTransparency = 1
          textLabel.TextColor3 = Color3.new(1, 1, 1)
          textLabel.Font = Enum.Font.Code
          textLabel.TextSize = 16
          textLabel.Text = "X: 0 | Y: 0 | Z: 0"
          textLabel.Parent = frame
        end

        holonHUDCoords.Enabled = true

        if connect12 then
          connect12:Disconnect()
        end

        connect12 = runService.Heartbeat:Connect(function()
          local character = localPlayer.Character

          local humanoidRootPart = character
            and character:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart and textLabel then
            local position11 = humanoidRootPart.Position

            textLabel.Text = string.format(
              "X: %d | Y: %d | Z: %d", math.round(position11.X), math.round(position11.Y),
              math.round(position11.Z)
            )
          end
        end)
      else
        if holonHUDCoords then
          holonHUDCoords.Enabled = false
        end

        if connect12 then
          connect12:Disconnect()
          connect12 = nil
        end
      end
    end,
  })

  CoordSec:AddButton({
    Name = "Copy Current Coordinates",
    Callback = function()
      local humanoidRootPart = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart then
        local position12 = humanoidRootPart.Position

        local Content = string.format(
          "%d, %d, %d", math.round(position12.X), math.round(position12.Y),
          math.round(position12.Z)
        )

        setclipboard(Content)
        OrionLib:MakeNotification({ Name = "Copied", Content = Content, Time = 5 })
      end
    end,
  })

  EffectRotSec = SubTab:AddSection({ Name = "Global Effect Rotation" })

  UIElements.EffectRotationX = EffectRotSec:AddSlider({
    Name = "X Axis (Pitch)",
    Min = -180,
    Max = 180,
    Default = 0,
    Callback = function(Callback57)
      payload.Global.EffectRotation = Vector3.new(
        Callback57, payload.Global.EffectRotation.Y, payload.Global.EffectRotation.Z
      )
    end,
  })

  UIElements.EffectRotationY = EffectRotSec:AddSlider({
    Name = "Y Axis (Yaw)",
    Min = -180,
    Max = 180,
    Default = 0,
    Callback = function(Callback58)
      payload.Global.EffectRotation = Vector3.new(
        payload.Global.EffectRotation.X, Callback58, payload.Global.EffectRotation.Z
      )
    end,
  })

  UIElements.EffectRotationZ = EffectRotSec:AddSlider({
    Name = "Z Axis (Roll)",
    Min = -180,
    Max = 180,
    Default = 0,
    Callback = function(Callback59)
      payload.Global.EffectRotation = Vector3.new(
        payload.Global.EffectRotation.X, payload.Global.EffectRotation.Y, Callback59
      )
    end,
  })

  IndivRotSec = SubTab:AddSection({ Name = "Toy Rotation" })

  UIElements.IndividualRotationX = IndivRotSec:AddSlider({
    Name = "X Axis (Pitch)",
    Min = -180,
    Max = 180,
    Default = 0,
    Callback = function(Callback60)
      payload.Global.IndividualRotation = Vector3.new(
        Callback60, payload.Global.IndividualRotation.Y, payload.Global.IndividualRotation.Z
      )
    end,
  })

  UIElements.IndividualRotationY = IndivRotSec:AddSlider({
    Name = "Y Axis (Yaw)",
    Min = -180,
    Max = 180,
    Default = -90,
    Callback = function(Callback61)
      payload.Global.IndividualRotation = Vector3.new(
        payload.Global.IndividualRotation.X, Callback61, payload.Global.IndividualRotation.Z
      )
    end,
  })

  UIElements.IndividualRotationZ = IndivRotSec:AddSlider({
    Name = "Z Axis (Roll)",
    Min = -180,
    Max = 180,
    Default = 0,
    Callback = function(Callback62)
      payload.Global.IndividualRotation = Vector3.new(
        payload.Global.IndividualRotation.X, payload.Global.IndividualRotation.Y, Callback62
      )
    end,
  })

  SubTargetSec = SubTab:AddSection({ Name = "Sub Target" })

  UIElements.SubTargetDropdown = registerPlayerDropdown(SubTargetSec:AddDropdown(withPlayerDropdownStyle({
    Name = "Target Selection",
    Default = localPlayer.DisplayName .. " (@" .. localPlayer.Name .. ")",
    Callback = function(Callback63)
      targetSubName = parseSelectedPlayerName(Callback63) or localPlayer.Name
      findFirstChild8 = players:FindFirstChild(targetSubName) or localPlayer
    end,
  })))

  pDropSub = UIElements.SubTargetDropdown

  players.PlayerAdded:Connect(function()
    task.wait(0.5)
    refreshRegisteredPlayerDropdowns()
  end)

  players.PlayerRemoving:Connect(function()
    task.wait(0.5)
    refreshRegisteredPlayerDropdowns()
  end)

  ViewSec = SubTab:AddSection({ Name = "View & Camera" })

  ViewSec:AddToggle({
    Name = "Camera Hijack",
    Default = false,
    Callback = function(Callback64)
      if Callback64 then
        runService:BindToRenderStep("Jack", Enum.RenderPriority.Camera.Value + 1, function()
          if findFirstChild8 and findFirstChild8.Character
            and findFirstChild8.Character:FindFirstChild("Humanoid") then
            currentCamera.CameraSubject = findFirstChild8.Character.Humanoid
          end
        end)
      else
        runService:UnbindFromRenderStep("Jack")

        if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") then
          currentCamera.CameraSubject = localPlayer.Character.Humanoid
        end
      end
    end,
  })

  UIElements.Player3DToggle = ViewSec:AddToggle({
    Name = "Player 3D",
    Default = false,
    Callback = handlePlayer3DToggle,
  })

  ViewSec:AddButton({
    Name = "Teleport to Selected Player",
    Callback = function()
      local findFirstChild8_ = findFirstChild8

      if findFirstChild8_ and findFirstChild8_.Character and findFirstChild8_.Character:FindFirstChild("HumanoidRootPart")
        and localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
        localPlayer.Character.HumanoidRootPart.CFrame = findFirstChild8_.Character.HumanoidRootPart.CFrame
          * CFrame.new(0, 0, 3)
      end
    end,
  })

  BarrierSec = SubTab:AddSection({ Name = "Barrier Break" })

  TrainControlSec = SubTab:AddSection({ Name = "Train Control" })

  TrainControlSec:AddToggle({
    Name = "Enable Train Automation",
    Default = false,
    Callback = function(Callback65)
      enableTrainAutomation = Callback65

      if Callback65 then
        fn_22()

        OrionLib:MakeNotification({
          Name = "Automation ON",
          Content = "Automatically handles items when boarding and exiting",
          Time = 3,
        })
      end
    end,
  })

  TrainControlSec:AddButton({ Name = "Sit in Random Empty Seat", Callback = Callback })
  TrainControlSec:AddButton({ Name = "Teleport to Train", Callback = Callback2 })

  TrainControlSec:AddParagraph(
    "Automation Details",
    "Automatically uses and discards Ocarina and Mayonnaise when boarding and exiting."
  )

  EspSec = SubTab:AddSection({ Name = "ESP Settings" })

  UIElements.EspEnabled = EspSec:AddToggle({
    Name = "Enable ESP",
    Default = false,
    Callback = function(Callback66) esp.Enabled = Callback66 end,
  })

  UIElements.EspTargetOnly = EspSec:AddToggle({
    Name = "Show Target Only",
    Default = false,
    Callback = function(Callback67) esp.TargetOnly = Callback67 end,
  })

  UIElements.EspNames = EspSec:AddToggle({
    Name = "Show Names",
    Default = true,
    Callback = function(Callback68) esp.Names = Callback68 end,
  })

  UIElements.EspTracers = EspSec:AddToggle({
    Name = "Show Tracers",
    Default = false,
    Callback = function(Callback69) esp.Tracers = Callback69 end,
  })

  UIElements.EspHitbox = EspSec:AddToggle({
    Name = "Hitbox",
    Default = false,
    Callback = function(Callback70) esp.Hitbox = Callback70 end,
  })

  UIElements.EspHitboxSize = EspSec:AddSlider({
    Name = "HitboxSize",
    Min = 2,
    Max = 20,
    Default = 10,
    Callback = function(Callback71) esp.HitboxSize = Callback71 end,
  })

  UIElements.EspColor = EspSec:AddColorpicker({
    Name = "ESP Color",
    Default = Color3.new(1, 0, 0),
    Callback = function(Callback72) esp.ESPColor = Callback72 end,
  })

  BarrierSec:AddButton({
    Name = "Barrier Break (Barrier Break)",
    Callback = function()
      local localPlayer2 = players.LocalPlayer

      if not localPlayer2 then
        OrionLib:MakeNotification({ Name = "Error", Content = "Player not found", Time = 4 })
        return
      end

      local humanoid, walkSpeed2, jumpPower2

      if not (localPlayer2.Character and localPlayer2.Character:FindFirstChild("HumanoidRootPart")) then
        OrionLib:MakeNotification({ Name = "Error", Content = "Character not ready", Time = 4 })
      else
        humanoid = localPlayer2.Character
          and localPlayer2.Character:FindFirstChildOfClass("Humanoid")

        walkSpeed2 = nil
        jumpPower2 = nil

        if humanoid then
          walkSpeed2 = humanoid.WalkSpeed
          jumpPower2 = humanoid.JumpPower

          pcall(function()
            humanoid.WalkSpeed = 0
            humanoid.JumpPower = 0
          end)
        end

        local ok, result = pcall(function()
          local menuToys = replicatedStorage:WaitForChild("MenuToys")
          local humanoidRootPart = localPlayer2.Character.HumanoidRootPart
          local cframe18 = humanoidRootPart.CFrame
          humanoidRootPart.CFrame = CFrame.new(246.052, -7.35, 431.821)
          task.wait(0.05)

          menuToys.SpawnToyRemoteFunction:InvokeServer("InstrumentWoodwindOcarina", CFrame.new(
            184.148834, -5.54824972, 498.136749, 0.829037189, -0.214714944, 0.516328275, 0,
            0.923344612, 0.383972496, -0.559193552, -0.318327487, 0.765486956
          ), Vector3.new(0, 34, 0))

          task.wait(0.2)
          local findFirstChild29 = workspace:FindFirstChild(localPlayer2.Name .. "SpawnedInToys")

          if not findFirstChild29 then
            error("SpawnedInToys folder not found")
          end

          local instrumentWoodwindOcarina = findFirstChild29:FindFirstChild("InstrumentWoodwindOcarina")

          if not instrumentWoodwindOcarina then
            error("InstrumentWoodwindOcarina not found")
          end

          if instrumentWoodwindOcarina:FindFirstChild("HoldPart")
            and instrumentWoodwindOcarina.HoldPart:FindFirstChild("HoldItemRemoteFunction") then
            pcall(function()
              instrumentWoodwindOcarina.HoldPart.HoldItemRemoteFunction:InvokeServer(
                instrumentWoodwindOcarina, localPlayer2.Character
              )
            end)

            task.wait(0.2)
          end

          localPlayer2.Character.HumanoidRootPart.CFrame = CFrame.new(304.06, 25.77, 488.54)
          task.wait(0.05)

          if menuToys:FindFirstChild("DestroyToy") then
            menuToys.DestroyToy:FireServer(instrumentWoodwindOcarina)
          else
            local destroyToy = replicatedStorage:FindFirstChild("MenuToys")
              and replicatedStorage.MenuToys:FindFirstChild("DestroyToy")

            if destroyToy then
              destroyToy:FireServer(instrumentWoodwindOcarina)
            else
              error("DestroyToy event not found")
            end
          end

          task.wait(0.05)

          if localPlayer2.Character
            and localPlayer2.Character:FindFirstChild("HumanoidRootPart") then
            localPlayer2.Character.HumanoidRootPart.CFrame = cframe18
          end

          OrionLib:MakeNotification({
            Name = "Success",
            Content = "Barrier break executed",
            Time = 3,
          })
        end)

        local function fn_54()
          if walkSpeed2 == nil and jumpPower2 == nil then
            return
          end

          local humanoid18 = localPlayer2.Character
            and localPlayer2.Character:FindFirstChildOfClass("Humanoid")

          if humanoid18 then
            pcall(function()
              if walkSpeed2 ~= nil then
                humanoid18.WalkSpeed = walkSpeed2
              end

              if jumpPower2 ~= nil then
                humanoid18.JumpPower = jumpPower2
              end
            end)
          end
        end

        fn_54()

        if not ok then
          OrionLib:MakeNotification({ Name = "Error", Content = tostring(result), Time = 6 })
        end
      end
    end,
  })

  GrabControlSec = GrabTab:AddSection({ Name = "Grab Control" })

  UIElements.SuperStrengthToggle = GrabControlSec:AddToggle({
    Name = "Super Throw",
    Default = false,
    Callback = function(Callback73) superStrengthEnabled = Callback73 end,
  })

  UIElements.StrengthSlider = GrabControlSec:AddSlider({
    Name = "Strength",
    Min = 400,
    Max = 10000,
    Default = 400,
    Increment = 100,
    ValueName = "Power",
    Callback = function(Callback74) strengthValue = Callback74 end,
  })

  UIElements.SpinGrabToggle = GrabControlSec:AddToggle({
    Name = "Rotate Grab",
    Default = payload.GrabMod.Spin,
    Callback = function(rotateGrab) payload.GrabMod.Spin = rotateGrab end,
  })

  UIElements.DeathGrabToggle = GrabControlSec:AddToggle({
    Name = "Kill Grab",
    Default = false,
    Callback = function(Callback75) deathGrabEnabled = Callback75 end,
  })

  UIElements.NoclipGrabToggle = GrabControlSec:AddToggle({
    Name = "Noclip Grab",
    Default = false,
    Callback = function(Callback76)
      noclipGrabEnabled = Callback76

      if not Callback76 then
        for k_25, item in pairs(items21) do
          local part6 = k_25
          local canCollide = item

          if part6 and part6.Parent then
            pcall(function() part6.CanCollide = canCollide end)
          end
        end

        items21 = {}
      end
    end,
  })

  UIElements.LineToggle = GrabControlSec:AddToggle({
    Name = "Crazy Line",
    Default = false,
    Callback = function(Callback77)
      _G.CrazyLine = Callback77

      if Callback77 then
        task.spawn(function()
          while _G.CrazyLine do
            for _, player in pairs(players:GetPlayers()) do
              if player ~= localPlayer and player.Character then
                local torso = player.Character:FindFirstChild("Torso")
                  or player.Character:FindFirstChild("HumanoidRootPart")

                if torso then
                  pcall(function()
                    grabEvents.CreateGrabLine:FireServer(torso, CFrame.new(
                      0.12640380859375, 0.9606337547302246, -0.5000009536743164,
                      0.9985212683677673, 0, -0.05436277016997337, -6.4805472099749295e-9, 1,
                      -1.1903301100346653e-7, 0.05436277016997337, 5.960464477539063e-8,
                      0.9985212683677673
                    ))
                  end)
                end
              end
            end

            task.wait()
          end
        end)
      end
    end,
  })

  UIElements.InvisibleLineToggle = GrabControlSec:AddToggle({
    Name = "Invisible Line",
    Default = false,
    Callback = function(Callback78) invisibleLineEnabled = Callback78 end,
  })

  UIElements.RainbowLineToggle = GrabControlSec:AddToggle({
    Name = "Rainbow Line",
    Default = false,
    Callback = function(Callback79)
      _G.RainbowLine = Callback79

      if Callback79 then
        task.spawn(function()
          local var82 = 0
          local dataEvents = replicatedStorage:FindFirstChild("DataEvents")

          local updateLineColorsEvent = dataEvents
            and dataEvents:FindFirstChild("UpdateLineColorsEvent")

          while _G.RainbowLine do
            var82 = (var82 + 0.005) % 1

            if updateLineColorsEvent then
              local tbl23 = {}

              for i35 = 0, 10 do
                table.insert(tbl23, ColorSequenceKeypoint.new(
                  i35 / 10, Color3.fromHSV((i35 / 10 + var82) % 1, 1, 1)
                ))
              end

              u21343 = ColorSequence.new(tbl23)
            else
              local color = Color3.fromHSV(var82, 1, 1)
              local grabParts = workspace:FindFirstChild("GrabParts")

              if grabParts then
                for _, child in ipairs(grabParts:GetDescendants()) do
                  if child:IsA("Beam") then
                    child.Color = ColorSequence.new(color)
                  end
                end
              end
            end

            runService.Heartbeat:Wait()
          end

          local color

          if not _G.RainbowLine and updateLineColorsEvent then
            color = Color3.new(1, 1, 1)

            pcall(function()
              updateLineColorsEvent:FireServer(
                color, color, color, color, color, color, color, color, color, color
              )
            end)
          end
        end)
      end
    end,
  })

  FurtherExtendSec = GrabTab:AddSection({ Name = "Line Extender" })

  UIElements.FurtherExtendToggle = FurtherExtendSec:AddToggle({
    Name = "Line Extension",
    Default = false,
    Callback = function(Callback80) _G.FutherExtend = Callback80 end,
  })

  UIElements.ExtendAmountSlider = FurtherExtendSec:AddSlider({
    Name = "Increase Extend Amount",
    Min = 1,
    Max = 25,
    Default = 3,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "Amount",
    Callback = function(Callback81) IncreaseLineExtend = Callback81 end,
  })

  PerspectiveGrabSec = GrabTab:AddSection({ Name = "Become Invisible While Grabbing" })

  UIElements.PerspectiveGrabToggle = PerspectiveGrabSec:AddToggle({
    Name = "Invisible Grab",
    Default = false,
    Callback = function(Callback82) perspectiveGrabEnabled = Callback82 end,
  })

  UIElements.PerspectiveSpeedSlider = PerspectiveGrabSec:AddSlider({
    Name = "Perspective Speed",
    Min = 20,
    Max = 200,
    Default = 50,
    Increment = 5,
    Callback = function(Callback83) perspectiveSpeed = Callback83 end,
  })

  local targetActionsAddSection = ActionTab:AddSection({ Name = "Target Actions" })
  local actionTarget = ""

  registerPlayerDropdown(targetActionsAddSection:AddDropdown(withPlayerDropdownStyle({
    Name = "Action Target",
    Default = "Please Select",
    Callback = function(Callback84) actionTarget = parseSelectedPlayerName(Callback84) end,
  })))

  local snowballHit = false
  local count5 = 0
  blobDeleteLoopEnabled = false
  blobDeleteLoopToken = 0

  local function fn_55(model, CFrame8)
    if not model then
      return
    end

    pcall(function()
      if model:IsA("Model") then
        model:PivotTo(CFrame8)
      elseif model:IsA("BasePart") then
        model.CFrame = CFrame8
        model.AssemblyLinearVelocity = Vector3.zero
        model.AssemblyAngularVelocity = Vector3.zero
      end
    end)
  end

  local referencePart_ = {
    CachedToyItem = nil,
    WorldObject = nil,
    MainPart = nil,
    ReferencePart = nil,
    Parts = nil,
    RelativeOffsets = nil,
    LastWorldScan = 0,
    LastOwnershipRefresh = 0,
    LastFullSync = 0,
  }

  local function fn_56()
    referencePart_.WorldObject = nil
    referencePart_.MainPart = nil
    referencePart_.ReferencePart = nil
    referencePart_.Parts = nil
    referencePart_.RelativeOffsets = nil
    referencePart_.LastWorldScan = 0
    referencePart_.LastOwnershipRefresh = 0
    referencePart_.LastFullSync = 0
  end

  local function fn_57(part7, arg27)
    if not (part7 and arg27) then
      return nil
    end

    return { part7, arg27 }
  end

  local function fn_58(part8, arg28)
    if not fn_57(part8, arg28) then
      return false
    end

    return false
  end

  local function fn_59(false_3)
    local false_4 = false_3

    if false_4 == nil then
      false_4 = true
    end

    local findFirstChild30 = players:FindFirstChild(actionTarget)

    if not (findFirstChild30 and findFirstChild30 ~= localPlayer and findFirstChild30.Character
      and findFirstChild30.Character:FindFirstChild("HumanoidRootPart")) then
      if false_4 then
        OrionLib:MakeNotification({
          Name = "Error",
          Content = "Please select a target player",
          Time = 3,
        })
      end

      return nil
    end

    return findFirstChild30
  end

  local function fn_60(parent9_)
    local parent = parent9_

    for i36 = 1, 6 do
      if not parent then
        break
      else
        local owner = parent:FindFirstChild("Owner") or parent:FindFirstChild("PartOwner")

        if owner and owner:IsA("StringValue") then
          return owner.Value == localPlayer.Name
        end

        parent = parent.Parent
      end
    end

    return false
  end

  function isOwnedByNamedPlayerActionObject(parent10_, arg29)
    local parent = parent10_

    for i37 = 1, 8 do
      if not parent then
        break
      else
        local owner = parent:FindFirstChild("Owner") or parent:FindFirstChild("PartOwner")

        if owner and owner:IsA("StringValue") then
          return owner.Value == arg29
        end

        parent = parent.Parent
      end
    end

    return false
  end

  local function fn_61(arg30, invokeServer2_)
    local var83 = string.lower(tostring(arg30 or ""))
    local var84 = string.lower(tostring(invokeServer2_ or ""))

    if var83 == "" or var84 == "" then
      return false
    end

    if var83 == var84 or var83:find(var84, 1, true) or var84:find(var83, 1, true) then
      return true
    elseif var84 == "bombmissile" then
      return var83:find("bomb", 1, true) or var83:find("missile", 1, true)
        or var83:find("projectile", 1, true) or var83:find("rocket", 1, true)
    else
      if var84 == "ballsnowball" then
        return var83:find("snow", 1, true) or var83:find("ball", 1, true)
      end

      return false
    end
  end

  function getActionTargetBlobman(arg31)
    if not arg31 then
      return nil
    else
      local findFirstChild31 = workspace:FindFirstChild(arg31.Name .. "SpawnedInToys")

      local creatureBlobman = findFirstChild31
        and findFirstChild31:FindFirstChild("CreatureBlobman")

      if creatureBlobman then
        return creatureBlobman
      end

      for _, child in ipairs(workspace:GetChildren()) do
        if child.Name == "CreatureBlobman"
          and (child:FindFirstChild("VehicleSeat") or child:FindFirstChild("Head")
            or child:FindFirstChild("HumanoidRootPart")) then
          if isOwnedByNamedPlayerActionObject(child, arg31.Name) then
            return child
          end
        end
      end

      return nil
    end
  end

  local function fn_62(instance)
    if not instance then
      return nil
    else
      local findFirstChild32 = instance:FindFirstChild("HoldPart", true)

      local holdItemRemoteFunction = findFirstChild32
        and findFirstChild32:FindFirstChild("HoldItemRemoteFunction")

      return {
        Name = instance.Name,
        Object = instance,
        RemoteFunction = holdItemRemoteFunction,
        DropRemoteFunction = findFirstChild32
          and findFirstChild32:FindFirstChild("DropItemRemoteFunction"),
      }
    end
  end

  function referencePart_.IsPartOwned(owned)
    if not owned then
      return false
    else
      local partOwner = owned:FindFirstChild("PartOwner") or owned:FindFirstChild("Owner")

      return partOwner and partOwner:IsA("StringValue")
        and partOwner.Value == localPlayer.Name
    end
  end

  function referencePart_.RequestPartNetworkOwner(part9, arg32, arg33)
    if not (part9 and arg32) then
      return false
    else
      local var85 = arg33 or 4
      local character = localPlayer.Character

      local humanoidRootPart = character
      humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

      for i38 = 1, var85 do
        pcall(function() part9:SetNetworkOwner(localPlayer) end)
        fn_58(part9, part9.CFrame)

        if humanoidRootPart then
          fn_58(part9, CFrame.lookAt(humanoidRootPart.Position, part9.Position))
        end

        fn_58(part9, arg32)

        if referencePart_.IsPartOwned(part9) or fn_60(part9) then
          return true
        end

        runService.Heartbeat:Wait()
      end

      return referencePart_.IsPartOwned(part9) or fn_60(part9)
    end
  end

  local fn_63

  local function fn_64(invokeServer_, arg34)
    local var86 = fn_63(invokeServer_)
    local CachedToyItem, val91, spawnToyRemoteFunction, invokeServer

    if var86 then
      return var86
    else
      local canSpawnToy = localPlayer:FindFirstChild("CanSpawnToy")

      if canSpawnToy and not canSpawnToy.Value then
        return nil, "Cannot spawn toys right now"
      else
        local menuToys = replicatedStorage:FindFirstChild("MenuToys")

        spawnToyRemoteFunction = menuToys
          and menuToys:FindFirstChild("SpawnToyRemoteFunction")

        if not spawnToyRemoteFunction then
          return nil, "SpawnToyRemoteFunction not found"
        else
          invokeServer = nil

          local ok, result = pcall(function()
            invokeServer = spawnToyRemoteFunction:InvokeServer(invokeServer_, arg34, Vector3.zero)
          end)

          if not ok then
            return nil, tostring(result)
          end

          if typeof(invokeServer) == "Instance" then
            local CachedToyItem2 = fn_62(invokeServer)

            if CachedToyItem2 then
              referencePart_.CachedToyItem = CachedToyItem2
              return CachedToyItem2
            end
          end

          local now = tick()

          repeat
            task.wait(0.1)
            CachedToyItem = fn_63(invokeServer_)
            val91 = CachedToyItem or tick() - now > 3
          until val91

          if CachedToyItem then
            referencePart_.CachedToyItem = CachedToyItem
            return CachedToyItem
          end

          return nil, invokeServer_ .. " was not found after spawning"
        end
      end
    end
  end

  function fn_63(invokeServer)
    local cachedToyItem = referencePart_.CachedToyItem

    local parent = cachedToyItem and cachedToyItem.Object and cachedToyItem.Object.Parent
      and fn_61(cachedToyItem.Name, invokeServer)

    local instance, huge_

    if parent then
      return cachedToyItem
    else
      local findFirstChild33 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")
      local findFirstChild34 = findFirstChild33 and findFirstChild33:FindFirstChild(invokeServer)

      if findFirstChild34 then
        local CachedToyItem = fn_62(findFirstChild34)
        referencePart_.CachedToyItem = CachedToyItem
        return CachedToyItem
      else
        instance = nil
        huge_ = -math.huge

        local function fn_65(instance_17, arg35)
          if not (instance_17 and (instance_17:IsA("Model") or instance_17:IsA("BasePart"))) then
          elseif not fn_61(instance_17.Name, invokeServer) then
          else
            local var87 = arg35 or 0

            if string.lower(instance_17.Name) == string.lower(invokeServer) then
              var87 = var87 + 100
            end

            if instance_17:IsA("Model") then
              var87 = var87 + 10
            end

            if var87 > huge_ then
              huge_ = var87
              instance = instance_17
            end
          end
        end

        for _, child in ipairs(findFirstChild33 and findFirstChild33:GetChildren() or {}) do
          fn_65(child, 50)
        end

        for _, child in ipairs(findFirstChild33 and findFirstChild33:GetDescendants()
          or {}) do
          if child:IsA("RemoteFunction") and child.Name == "HoldItemRemoteFunction" then
            local parent12 = child.Parent
            local parent13 = parent12 and parent12.Parent

            if parent12 and parent12.Name == "HoldPart" and parent13
              and fn_61(parent13.Name, invokeServer) then
              fn_65(parent13, 80)
            end
          end

          fn_65(child, 20)
        end

        for _, child in ipairs(workspace:GetChildren()) do
          if fn_60(child) then
            fn_65(child, 5)
          end
        end

        local CachedToyItem = fn_62(instance)

        if CachedToyItem then
          referencePart_.CachedToyItem = CachedToyItem
        end

        return CachedToyItem
      end
    end
  end

  local function fn_66(instance)
    if not instance then
      return {}
    elseif instance:IsA("BasePart") then
      return { instance }
    else
      local entrys = {}

      for _, child in ipairs(instance:GetDescendants()) do
        if child:IsA("BasePart") then
          table.insert(entrys, child)
        end
      end

      return entrys
    end
  end

  function spawnFreshActionToyItem(invokeServer2_2, arg36)
    local canSpawnToy = localPlayer:FindFirstChild("CanSpawnToy")
    local Value = canSpawnToy and not canSpawnToy.Value
    local spawnToyRemoteFunction, invokeServer

    if Value then
      return nil, "Cannot spawn toys right now"
    else
      local menuToys = replicatedStorage:FindFirstChild("MenuToys")
      spawnToyRemoteFunction = menuToys and menuToys:FindFirstChild("SpawnToyRemoteFunction")

      if not spawnToyRemoteFunction then
        return nil, "SpawnToyRemoteFunction not found"
      else
        local set = {}
        local findFirstChild35 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

        if findFirstChild35 then
          for _, child in ipairs(findFirstChild35:GetChildren()) do
            if fn_61(child.Name, invokeServer2_2) then
              set[child] = true
            end
          end
        end

        invokeServer = nil

        local ok, result = pcall(function()
          invokeServer = spawnToyRemoteFunction:InvokeServer(invokeServer2_2, arg36, Vector3.zero)
        end)

        if not ok then
          return nil, tostring(result)
        end

        if typeof(invokeServer) == "Instance" then
          local CachedToyItem = fn_62(invokeServer)

          if CachedToyItem then
            referencePart_.CachedToyItem = CachedToyItem
            return CachedToyItem
          end
        end

        local now = tick()

        repeat
          task.wait(0.05)
          local findFirstChild36 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

          if findFirstChild36 then
            for _, child in ipairs(findFirstChild36:GetChildren()) do
              if fn_61(child.Name, invokeServer2_2) and not set[child] then
                local CachedToyItem = fn_62(child)

                if CachedToyItem then
                  referencePart_.CachedToyItem = CachedToyItem
                  return CachedToyItem
                end
              end
            end

            continue
          else
          end
        until tick() - now > 2.5

        return nil, invokeServer2_2 .. " fresh spawn not found"
      end
    end
  end

  local function fn_67(model)
    if not model then
      return nil
    elseif model:IsA("BasePart") then
      return model
    else
      local findFirstChild37 = model:FindFirstChild("SoundPart", true)
      local var88 = findFirstChild37

      if not findFirstChild37 then
        local findFirstChild38 = model:FindFirstChild("Body", true)

        local findFirstChild39 = findFirstChild38 or model:FindFirstChild("PositionPart", true)
          or model:FindFirstChild("Main", true) or model:FindFirstChild("Handle", true)
          or model:FindFirstChild("Missile", true) or model:FindFirstChild("Projectile", true)
          or model:FindFirstChild("PartHitDetector", true) or model.PrimaryPart
          or model:FindFirstChildWhichIsA("BasePart", true)

        var88 = findFirstChild39
      end

      return var88
    end
  end

  local function fn_68(instance)
    if not (instance and instance.Parent) then
      fn_56()
      return nil
    end

    if referencePart_.WorldObject == instance and referencePart_.MainPart and referencePart_.MainPart.Parent and referencePart_.Parts
      and #referencePart_.Parts > 0 then
      return instance
    else
      local MainPart = fn_67(instance)

      local basePart = instance:IsA("BasePart") and instance or instance:FindFirstChild("SoundPart", true)
        or instance:FindFirstChild("Body", true) or instance:FindFirstChild("PositionPart", true)
        or MainPart

      local var89 = not MainPart
      local Parts = fn_66(instance)

      if var89 or not basePart or #Parts == 0 then
        fn_56()
        return nil
      else
        local cframe19 = basePart.CFrame
        local RelativeOffsets = {}

        for _, item in ipairs(Parts) do
          RelativeOffsets[item] = cframe19:ToObjectSpace(item.CFrame)
        end

        referencePart_.WorldObject = instance
        referencePart_.MainPart = MainPart
        referencePart_.ReferencePart = basePart
        referencePart_.Parts = Parts
        referencePart_.RelativeOffsets = RelativeOffsets
        referencePart_.LastOwnershipRefresh = 0
        referencePart_.LastFullSync = 0

        return instance
      end
    end
  end

  local function fn_69(instance, cframe21_, true_3)
    local parent = instance and instance.Parent
    local referencePart

    if not parent then
      fn_56()
      return false
    elseif not fn_68(instance) then
      return false
    else
      local mainPart = referencePart_.MainPart
      referencePart = referencePart_.ReferencePart or mainPart
      local parts = referencePart_.Parts or {}

      if not (mainPart and mainPart.Parent and referencePart and referencePart.Parent and #parts > 0) then
        fn_56()
        return false
      else
        local now = tick()
        local character = localPlayer.Character

        local humanoidRootPart = character
          and character:FindFirstChild("HumanoidRootPart")

        local cframe20 = humanoidRootPart and humanoidRootPart.CFrame
          or referencePart.CFrame

        local requestPartNetworkOwner = referencePart_.IsPartOwned(referencePart) or fn_60(referencePart)

        if true_3 or now - referencePart_.LastOwnershipRefresh > 0.35 then
          referencePart_.LastOwnershipRefresh = now
          requestPartNetworkOwner = referencePart_.RequestPartNetworkOwner(referencePart, cframe20, 6) or requestPartNetworkOwner

          if mainPart ~= referencePart then
            requestPartNetworkOwner = referencePart_.RequestPartNetworkOwner(mainPart, cframe20, 4) or requestPartNetworkOwner
          end

          if true_3 then
            for _, item in ipairs(parts) do
              if item ~= referencePart and item ~= mainPart then
                referencePart_.RequestPartNetworkOwner(item, cframe20, 1)
              end
            end
          end
        end

        if not requestPartNetworkOwner then
          return false
        else
          local cFrame = false
          local position_8 = false

          for i39 = 1, 3 do
            cFrame = pcall(function() referencePart.CFrame = cframe21_ end) or cFrame

            if true_3 or i39 == 1 or now - referencePart_.LastFullSync > 0.08 then
              referencePart_.LastFullSync = tick()
              local relativeOffsets = referencePart_.RelativeOffsets or {}

              for _, item in ipairs(parts) do
                local part10 = item
                local relativeOffset = relativeOffsets[part10]

                if relativeOffset then
                  pcall(function() part10.CFrame = cframe21_ * relativeOffset end)
                end

                part10.AssemblyLinearVelocity = Vector3.zero
                part10.AssemblyAngularVelocity = Vector3.zero
              end
            else
              referencePart.AssemblyLinearVelocity = Vector3.zero
              referencePart.AssemblyAngularVelocity = Vector3.zero

              mainPart.AssemblyLinearVelocity = Vector3.zero
              mainPart.AssemblyAngularVelocity = Vector3.zero
            end

            position_8 = (referencePart.Position - cframe21_.Position).Magnitude <= 6

            if position_8 then
              break
            elseif i39 < 3 then
              runService.Heartbeat:Wait()
            end
          end

          return position_8 or cFrame
        end
      end
    end
  end

  local function computeObject(arg37, true_4)
    local worldObject = referencePart_.WorldObject
    local parent = worldObject and worldObject.Parent
    local findFirstChild40, part11, huge

    if parent then
      return worldObject
    else
      local now = tick()

      if not true_4 and now - referencePart_.LastWorldScan < 0.5 then
        return nil
      else
        referencePart_.LastWorldScan = now
        findFirstChild40 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")
        part11 = nil
        huge = -math.huge

        local function fn_70(part14, arg38)
          if not (part14 and (part14:IsA("Model") or part14:IsA("BasePart"))) then
          elseif not fn_61(part14.Name, "BallSnowball") then
          elseif not (findFirstChild40 and part14:IsDescendantOf(findFirstChild40) or fn_60(part14)) then
          else
            local position_9 = 0
            local var90 = fn_67(part14)

            if arg37 and var90 then
              position_9 = (var90.Position - arg37).Magnitude * 0.15
            end

            local val92 = (arg38 or 0) - position_9

            if string.lower(part14.Name) == string.lower("BallSnowball") then
              val92 = val92 + 100
            end

            if part14:IsA("Model") then
              val92 = val92 + 10
            end

            if val92 > huge then
              huge = val92
              part11 = part14
            end
          end
        end

        for _, child in ipairs(findFirstChild40 and findFirstChild40:GetChildren()
          or {}) do
          fn_70(child, 60)
        end

        for _, child in ipairs(findFirstChild40 and findFirstChild40:GetDescendants()
          or {}) do
          fn_70(child, 20)
        end

        for _, child in ipairs(workspace:GetChildren()) do
          fn_70(child, 5)
        end

        if part11 then
          fn_68(part11)
        end

        return part11
      end
    end
  end

  local function fn_71(model3_)
    local model = model3_

    if model and model:IsA("BasePart") then
      model = model:FindFirstAncestorOfClass("Model") or model
    end

    if not model then
      return nil, "BallSnowball model not found"
    else
      local model4_ = fn_61(model.Name, "BallSnowball")
      local findFirstChild41 = model:FindFirstChild("SoundPart", true)

      local findFirstChild42 = model4_ and findFirstChild41
        or model:FindFirstChild("PartHitDetector", true)
        or model:FindFirstChild("Hitbox", true) or fn_67(model)

      local findFirstChild43 = model4_ and findFirstChild41 or model:FindFirstChild("Body", true)
        or model:FindFirstChild("Main", true) or model:FindFirstChild("Handle", true)
        or fn_67(model)

      local model4 = model4_ and findFirstChild41 or model

      if not findFirstChild42 then
        return nil, "BallSnowball hitbox not found"
      elseif not findFirstChild43 then
        return nil, "BallSnowball PositionPart not found"
      else
        if model4_ then
          return {
            Type = "SnowPoof",
            Color = Color3.new(0.972549, 0.972549, 0.972549),
            TimeLength = 0.5,
            Radius = 10.807991981506348,
            Hitbox = findFirstChild42,
            ExplodesByFire = false,
            MaxForcePerStudSquared = 0,
            DestroysModel = true,
            Model = model4,
            ExplodesByPointy = false,
            ImpactSpeed = 18.666661580403645,
            PositionPart = findFirstChild43,
          }
        end

        return {
          Radius = 17.5,
          TimeLength = 0.5,
          MaxForcePerStudSquared = 225,
          ExplodesByFire = true,
          ImpactSpeed = 100,
          Model = model4,
          Hitbox = findFirstChild42,
          ExplodesByPointy = false,
          DestroysModel = true,
          PositionPart = findFirstChild43,
        }
      end
    end
  end

  local fn_72

  local function fn_73(arg39)
    local player = fn_59(false)
    local character = localPlayer.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
    local var91 = player and character and humanoidRootPart
    local bombExplode, var92, Character

    if not var91 then
      return false, "Please select a target player"
    else
      local ok, err = fn_64("BallSnowball", humanoidRootPart.CFrame * CFrame.new(0, 5, -4))

      if not ok then
        return false, err or "BallSnowball not found"
      else
        referencePart_.CachedToyItem = ok

        local humanoidRootPart42 = player.Character
          and player.Character:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart42 then
          return false, "Target player HumanoidRootPart not found"
        else
          local ballSnowball = fn_63("BallSnowball")

          local object = computeObject(humanoidRootPart.Position, true)
            or ballSnowball and ballSnowball.Object or ok.Object

          if not (object and object.Parent) then
            return false, "BallSnowball object not found"
          end

          fn_68(object)

          if not fn_69(object, humanoidRootPart42.CFrame, true) then
            return false, "BallSnowball failed to teleport"
          end

          if not snowballHit or count5 ~= arg39 then
            return true
          else
            local bombEvents = replicatedStorage:FindFirstChild("BombEvents")
            bombExplode = bombEvents and bombEvents:FindFirstChild("BombExplode")

            if not bombExplode then
              return false, "BombExplode not found"
            else
              local var93
              var92, var93 = fn_71(object)

              if not var92 then
                return false, var93
              else
                local player_16 = fn_59(false)

                Character = fn_72(var92, (player_16 and player_16.Character
                    and player_16.Character:FindFirstChild("HumanoidRootPart")
                  or humanoidRootPart42).CFrame)

                local ok12, result = pcall(function() bombExplode:FireServer(var92, Character) end)

                if not ok12 then
                  return false, tostring(result)
                end

                return true
              end
            end
          end
        end
      end
    end
  end

  function fn_72(arg40, cframe21_2)
    local cframe21

    if not arg40 then
      return cframe21_2.Position
    else
      local character = localPlayer.Character
      local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
      cframe21 = humanoidRootPart and humanoidRootPart.CFrame or cframe21_2

      if arg40.PositionPart and arg40.PositionPart:IsA("BasePart") then
        referencePart_.RequestPartNetworkOwner(arg40.PositionPart, cframe21, 6)
      end

      if arg40.Hitbox and arg40.Hitbox:IsA("BasePart") then
        referencePart_.RequestPartNetworkOwner(arg40.Hitbox, cframe21, 4)
      end

      if arg40.Model then
        fn_69(arg40.Model, cframe21_2, true)
      end

      fn_55(arg40.PositionPart, cframe21_2)
      fn_55(arg40.Hitbox, cframe21_2)

      if arg40.PositionPart and arg40.PositionPart:IsA("BasePart") then
        pcall(function() grabEvents.SetNetworkOwner:FireServer(arg40.PositionPart, cframe21) end)
      end

      if arg40.Hitbox and arg40.Hitbox:IsA("BasePart") then
        pcall(function() grabEvents.SetNetworkOwner:FireServer(arg40.Hitbox, cframe21) end)
      end

      if arg40.PositionPart and arg40.PositionPart:IsA("BasePart") then
        return arg40.PositionPart.Position
      end

      if arg40.Hitbox and arg40.Hitbox:IsA("BasePart") then
        return arg40.Hitbox.Position
      end

      return cframe21_2.Position
    end
  end

  targetActionsAddSection:AddToggle({
    Name = "Blob Delete",
    Default = false,
    Callback = function(Callback85)
      local blobDeleteLoopEnabled_ = blobDeleteLoopEnabled
      blobDeleteLoopEnabled = Callback85

      if blobDeleteLoopEnabled_ == Callback85 then
        return
      end

      blobDeleteLoopToken = blobDeleteLoopToken + 1
      local blobDeleteLoopToken_ = blobDeleteLoopToken

      if not Callback85 then
        OrionLib:MakeNotification({ Name = "Stop", Content = "Blob delete stopped", Time = 2 })
        return
      end

      OrionLib:MakeNotification({ Name = "Running", Content = "Blob delete started", Time = 2 })

      task.spawn(function()
        local Content, parent

        while blobDeleteLoopEnabled and blobDeleteLoopToken == blobDeleteLoopToken_ do
          local flag22 = fn_59(false)
          local character = localPlayer.Character

          local humanoidRootPart = character
            and character:FindFirstChild("HumanoidRootPart")

          if not flag22 then
            if Content ~= "Please select a target player" then
              OrionLib:MakeNotification({
                Name = "Waiting",
                Content = "Please select a target player",
                Time = 2,
              })

              Content = "Please select a target player"
            end

            task.wait(0.45)
          elseif not humanoidRootPart then
            if Content ~= "Your HumanoidRootPart was not found" then
              OrionLib:MakeNotification({
                Name = "Error",
                Content = "Your HumanoidRootPart was not found",
                Time = 2,
              })

              Content = "Your HumanoidRootPart was not found"
            end

            task.wait(0.45)
          else
            local actionTargetBlobman = getActionTargetBlobman(flag22)

            if not (actionTargetBlobman and actionTargetBlobman.Parent) then
              if Content ~= "Target Blobman not found" then
                OrionLib:MakeNotification({
                  Name = "Waiting",
                  Content = "Target Blobman not found",
                  Time = 2,
                })

                Content = "Target Blobman not found"
              end

              task.wait(0.45)
            else
              local menuToys = replicatedStorage:FindFirstChild("MenuToys")

              local spawnToyRemoteFunction = menuToys

              spawnToyRemoteFunction = menuToys
                and menuToys:FindFirstChild("SpawnToyRemoteFunction")

              local destroyToy = menuToys and menuToys:FindFirstChild("DestroyToy")
              local grabEvents2 = replicatedStorage:FindFirstChild("GrabEvents")

              local setNetworkOwner2 = grabEvents2
                and grabEvents2:FindFirstChild("SetNetworkOwner")

              local val93 = humanoidRootPart.CFrame * CFrame.new(0, 5, -4)
              local set = {}

              local findFirstChild44 = workspace:FindFirstChild(localPlayer.Name
                .. "SpawnedInToys")

              local items24 = {}

              if findFirstChild44 then
                for _, child in ipairs(findFirstChild44:GetChildren()) do
                  if fn_61(child.Name, "NinjaShuriken") then
                    set[child] = true
                    table.insert(items24, child)
                  end
                end
              end

              local flag23 = true
              local Content4 = nil
              local invokeServer

              if #items24 < 11 then
                flag23, Content4 = pcall(function()
                  invokeServer = replicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer(
                    "NinjaShuriken", val93, Vector3.zero
                  )
                end)
              end

              if not flag23 then
                local Content5 = tostring(Content4)

                if Content ~= Content5 then
                  OrionLib:MakeNotification({ Name = "Error", Content = Content5, Time = 2 })
                  Content = Content5
                end

                task.wait(0.45)
              else
                local invokeServer3_ = nil

                if typeof(invokeServer) == "Instance" then
                  invokeServer3_ = invokeServer
                end

                if invokeServer and not (invokeServer3_ and invokeServer3_.Parent) then
                  local now = tick()

                  repeat
                    task.wait(0.05)

                    local findFirstChild45 = workspace:FindFirstChild(localPlayer.Name
                      .. "SpawnedInToys")

                    if findFirstChild45 then
                      for _, child in ipairs(findFirstChild45:GetChildren()) do
                        if fn_61(child.Name, "NinjaShuriken") and not set[child] then
                          invokeServer3_ = child
                          break
                        end
                      end
                    end

                    parent = invokeServer3_ and invokeServer3_.Parent or tick() - now > 2
                  until parent
                end

                if invokeServer3_ and invokeServer3_.Parent and not table.find(items24, invokeServer3_) then
                  table.insert(items24, invokeServer3_)
                end

                local head = actionTargetBlobman:FindFirstChild("Head")
                  or actionTargetBlobman:FindFirstChild("HumanoidRootPart")
                  or actionTargetBlobman:FindFirstChild("VehicleSeat") or actionTargetBlobman.PrimaryPart
                  or actionTargetBlobman:FindFirstChildWhichIsA("BasePart", true)

                if #items24 == 0 or not head then
                  if Content ~= "Shuriken or target part not found" then
                    OrionLib:MakeNotification({
                      Name = "Error",
                      Content = "Shuriken or target part not found",
                      Time = 2,
                    })

                    Content = "Shuriken or target part not found"
                  end

                  task.wait(0.3)
                else
                  local actionTargetBlobman2 = getActionTargetBlobman((fn_59(false))) or actionTargetBlobman

                  local head5 = actionTargetBlobman2
                      and (actionTargetBlobman2:FindFirstChild("Head") or actionTargetBlobman2:FindFirstChild("HumanoidRootPart")
                        or actionTargetBlobman2:FindFirstChild("VehicleSeat") or actionTargetBlobman2.PrimaryPart
                        or actionTargetBlobman2:FindFirstChildWhichIsA("BasePart", true))
                    or head

                  local CFrame9 = actionTargetBlobman2 and actionTargetBlobman2:IsA("Model") and actionTargetBlobman2:GetPivot() or head5.CFrame
                    * CFrame.new(0, 1, 0)

                  if not (setNetworkOwner2 and spawnToyRemoteFunction) then
                    if Content ~= "Missing elements required for Shuriken control" then
                      OrionLib:MakeNotification({
                        Name = "Error",
                        Content = "Missing elements required for Shuriken control",
                        Time = 2,
                      })

                      Content = "Missing elements required for Shuriken control"
                    end

                    task.wait(0.2)
                  else
                    for _, item in ipairs(items24) do
                      local findFirstChild46 = item
                        and (item:FindFirstChild("StickyPart", true)
                          or item:FindFirstChild("Main", true)
                          or item:FindFirstChild("Handle", true) or item.PrimaryPart
                          or item:FindFirstChildWhichIsA("BasePart", true))

                      if findFirstChild46 then
                        pcall(function()
                          setNetworkOwner2:FireServer(
                            findFirstChild46, humanoidRootPart.CFrame
                          )
                        end)

                        pcall(function() setNetworkOwner2:FireServer(findFirstChild46, CFrame9) end)

                        fn_55(item, CFrame9)

                        pcall(function()
                          findFirstChild46.CFrame = CFrame9
                          findFirstChild46.AssemblyLinearVelocity = Vector3.zero
                          findFirstChild46.AssemblyAngularVelocity = Vector3.zero
                        end)

                        pcall(function() setNetworkOwner2:FireServer(findFirstChild46, CFrame9) end)
                      end
                    end

                    if #items24 >= 11 and destroyToy then
                      for _, item in ipairs(items24) do
                        local instance = item

                        if instance and instance.Parent then
                          pcall(function() destroyToy:FireServer(instance) end)
                        end
                      end
                    end

                    Content = nil
                    task.wait(0.08)
                  end
                end
              end
            end
          end
        end
      end)
    end,
  })

  UIElements.BombMissileToggle = targetActionsAddSection:AddToggle({
    Name = "Snowball Hit",
    Default = false,
    Callback = function(Callback86)
      local snowballHit2 = snowballHit
      snowballHit = Callback86

      if snowballHit2 == Callback86 then
        return
      end

      count5 = count5 + 1
      local count5_ = count5

      if not Callback86 then
        fn_56()

        OrionLib:MakeNotification({
          Name = "Stop",
          Content = "BallSnowball loop stopped",
          Time = 2,
        })

        return
      end

      fn_56()

      OrionLib:MakeNotification({
        Name = "Running",
        Content = "BallSnowball Loop started",
        Time = 2,
      })

      task.spawn(function()
        local Name4

        while snowballHit and count5 == count5_ do
          local var94, Name5 = fn_73(count5_)

          if not snowballHit or count5 ~= count5_ then
            break
          elseif var94 then
            Name4 = nil
            task.wait(0.25)
          else
            if Name5 and Name5 ~= Name4 then
              OrionLib:MakeNotification({
                Name = Name5 == "Please select a target player" and "Waiting" or "Error",
                Content = Name5,
                Time = 2,
              })

              Name4 = Name5
            end

            task.wait(0.45)
          end
        end
      end)
    end,
  })

  referencePart_.SimpleExplosionLoopEnabled = false
  referencePart_.SimpleExplosionLoopToken = 0

  targetActionsAddSection:AddToggle({
    Name = "Explosion",
    Default = false,
    Callback = function(Callback87)
      local simpleExplosionLoopEnabled = referencePart_.SimpleExplosionLoopEnabled
      referencePart_.SimpleExplosionLoopEnabled = Callback87

      if simpleExplosionLoopEnabled == Callback87 then
        return
      end

      referencePart_.SimpleExplosionLoopToken = (referencePart_.SimpleExplosionLoopToken or 0) + 1
      local simpleExplosionLoopToken = referencePart_.SimpleExplosionLoopToken

      if not Callback87 then
        OrionLib:MakeNotification({ Name = "Stop", Content = "Explosionloop stopped", Time = 2 })
        return
      end

      OrionLib:MakeNotification({
        Name = "Running",
        Content = "Explosion loop started",
        Time = 2,
      })

      task.spawn(function()
        local Content

        while referencePart_.SimpleExplosionLoopEnabled
          and referencePart_.SimpleExplosionLoopToken == simpleExplosionLoopToken do
          local player = fn_59(false)

          local humanoidRootPart = player and player.Character
            and player.Character:FindFirstChild("HumanoidRootPart")

          if not humanoidRootPart then
            if Content ~= "Please select a target player" then
              OrionLib:MakeNotification({
                Name = "Waiting",
                Content = "Please select a target player",
                Time = 2,
              })

              Content = "Please select a target player"
            end

            task.wait(0.45)
          else
            local character = localPlayer.Character

            local humanoidRootPart46 = character
              and character:FindFirstChild("HumanoidRootPart")

            if not (character and humanoidRootPart46) then
              if Content ~= "Your HumanoidRootPart was not found" then
                OrionLib:MakeNotification({
                  Name = "Error",
                  Content = "Your HumanoidRootPart was not found",
                  Time = 2,
                })

                Content = "Your HumanoidRootPart was not found"
              end

              task.wait(0.45)
            else
              local var95, Content7 = fn_64(
                "BombMissile", humanoidRootPart46.CFrame * CFrame.new(0, 5, -4)
              )

              if not var95 then
                local Content8 = Content7 or "BombMissile not found"

                if Content ~= Content8 then
                  OrionLib:MakeNotification({ Name = "Error", Content = Content8, Time = 2 })
                  Content = Content8
                end

                task.wait(0.45)
              else
                local bombMissile = fn_63("BombMissile")
                local object = bombMissile and bombMissile.Object or var95.Object

                local findFirstChild47 = object
                  and object:FindFirstChild("PartHitDetector", true)

                local bombEvents = replicatedStorage:FindFirstChild("BombEvents")
                local bombExplode = bombEvents and bombEvents:FindFirstChild("BombExplode")

                if not findFirstChild47 then
                  if Content ~= "BombMissile PartHitDetector not found" then
                    OrionLib:MakeNotification({
                      Name = "Error",
                      Content = "BombMissile PartHitDetector not found",
                      Time = 2,
                    })

                    Content = "BombMissile PartHitDetector not found"
                  end

                  task.wait(0.45)
                elseif not bombExplode then
                  if Content ~= "BombExplode not found" then
                    OrionLib:MakeNotification({
                      Name = "Error",
                      Content = "BombExplode not found",
                      Time = 2,
                    })

                    Content = "BombExplode not found"
                  end

                  task.wait(0.45)
                else
                  local ok, result = pcall(function()
                    bombExplode:FireServer({
                      PositionPart = humanoidRootPart,
                      Hitbox = findFirstChild47,
                    }, humanoidRootPart.Position)
                  end)

                  if not ok then
                    local Content9 = tostring(result)

                    if Content ~= Content9 then
                      OrionLib:MakeNotification({ Name = "Error", Content = Content9, Time = 2 })
                      Content = Content9
                    end

                    task.wait(0.45)
                  else
                    Content = nil
                    task.wait(0.25)
                  end
                end
              end
            end
          end
        end
      end)
    end,
  })

  targetActionsAddSection:AddButton({
    Name = "Bring Blobman",
    Callback = function()
      local player = fn_59()

      if not player then
        return
      end

      local creatureBlobman, creatureGrab, leftDetector, rightDetector

      if not (not (localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart"))) then
        creatureBlobman = nil
        local findFirstChild48 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

        if findFirstChild48 then
          creatureBlobman = findFirstChild48:FindFirstChild("CreatureBlobman")
        end

        if not creatureBlobman then
          local menuToys = replicatedStorage:FindFirstChild("MenuToys")

          local spawnToyRemoteFunction = menuToys
            and menuToys:FindFirstChild("SpawnToyRemoteFunction")

          if spawnToyRemoteFunction then
            local humanoidRootPart = localPlayer.Character
              and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            spawnToyRemoteFunction:InvokeServer("CreatureBlobman", humanoidRootPart
                and humanoidRootPart.CFrame + Vector3.new(0, 5, 0)
              or CFrame.new(0, 50, 0), Vector3.zero)

            task.wait(0.5)
            local findFirstChild49 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

            if findFirstChild49 then
              creatureBlobman = findFirstChild49:FindFirstChild("CreatureBlobman")
            end
          end
        end

        if not creatureBlobman then
          for _, child in ipairs(workspace:GetChildren()) do
            if child.Name == "CreatureBlobman" and child:FindFirstChild("VehicleSeat") then
              creatureBlobman = child
              break
            end
          end
        end

        if not creatureBlobman then
          OrionLib:MakeNotification({ Name = "Error", Content = "Blobman not found", Time = 3 })
        else
          local blobmanSeatAndOwnerScript = creatureBlobman:FindFirstChild("BlobmanSeatAndOwnerScript")

          creatureGrab = blobmanSeatAndOwnerScript
            and blobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab")

          local creatureDrop = blobmanSeatAndOwnerScript

          creatureDrop = blobmanSeatAndOwnerScript
            and blobmanSeatAndOwnerScript:FindFirstChild("CreatureDrop")

          leftDetector = creatureBlobman:FindFirstChild("LeftDetector")
          rightDetector = creatureBlobman:FindFirstChild("RightDetector")

          local leftWeld = leftDetector
            and (leftDetector:FindFirstChild("LeftWeld")
              or leftDetector:FindFirstChild("RigidConstraint"))

          local rightWeld = rightDetector
            and (rightDetector:FindFirstChild("RightWeld")
              or rightDetector:FindFirstChild("RigidConstraint"))

          local vehicleSeat = creatureBlobman:FindFirstChild("VehicleSeat")
          local character = localPlayer.Character

          local humanoid = character
          humanoid = character and localPlayer.Character:FindFirstChild("Humanoid")

          if vehicleSeat and humanoid and vehicleSeat.Occupant ~= humanoid then
            localPlayer.Character.HumanoidRootPart.CFrame = vehicleSeat.CFrame
              + Vector3.new(0, 2, 0)

            vehicleSeat:Sit(humanoid)
            task.wait(0.3)
          end

          if not (creatureGrab and creatureDrop
            and (leftDetector and leftWeld or rightDetector and rightWeld)) then
            local parts = {}

            if not creatureGrab then
              table.insert(parts, "CreatureGrab")
            end

            if not creatureDrop then
              table.insert(parts, "CreatureDrop")
            end

            if not (leftDetector or rightDetector) then
              table.insert(parts, "Detector")
            end

            if not (leftWeld or rightWeld) then
              table.insert(parts, "Weld/Constraint")
            end

            OrionLib:MakeNotification({
              Name = "Error",
              Content = "Missing: " .. table.concat(parts, ", "),
              Time = 5,
            })

            return
          end

          OrionLib:MakeNotification({
            Name = "Running",
            Content = "Blobman Bring (Once)",
            Time = 3,
          })

          task.spawn(function()
            local grabEvents3 = replicatedStorage:WaitForChild("GrabEvents")

            local humanoidRootPart = creatureBlobman:FindFirstChild("HumanoidRootPart")
              or creatureBlobman.PrimaryPart

            local var96, var97

            if humanoidRootPart then
              local cframe22 = humanoidRootPart.CFrame
              var96 = rightDetector or leftDetector
              var97 = rightWeld or leftWeld

              while tick() - tick() < 0.5 do
                if not (creatureBlobman and creatureBlobman.Parent) then
                  break
                end

                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                  local humanoidRootPart49 = player.Character.HumanoidRootPart

                  humanoidRootPart.CFrame = humanoidRootPart49.CFrame
                  humanoidRootPart.AssemblyLinearVelocity = Vector3.zero

                  pcall(function()
                    if var96 then
                      creatureGrab:FireServer(var96, humanoidRootPart49, var97)
                    end

                    grabEvents3.CreateGrabLine:FireServer(
                      humanoidRootPart49, Vector3.zero, humanoidRootPart49.Position, false
                    )

                    grabEvents3.SetNetworkOwner:FireServer(
                      humanoidRootPart49, humanoidRootPart.CFrame
                    )
                  end)
                end

                runService.Heartbeat:Wait()
              end

              humanoidRootPart.CFrame = cframe22
              humanoidRootPart.AssemblyLinearVelocity = Vector3.zero

              task.wait(0.05)

              if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local humanoidRootPart50 = player.Character.HumanoidRootPart
                humanoidRootPart50.CFrame = humanoidRootPart.CFrame
                humanoidRootPart50.AssemblyLinearVelocity = Vector3.zero
              end
            end
          end)
        end
      end
    end,
  })

  local blobmanKick = false

  UIElements.BlobmanKick = targetActionsAddSection:AddToggle({
    Name = "Blobman Kick",
    Default = false,
    Callback = function(Callback88)
      blobmanKick = Callback88

      if not Callback88 then
        return
      end

      local findFirstChild50 = players:FindFirstChild(actionTarget)
      local creatureBlobman, creatureGrab, creatureDrop, leftDetector, rightDetector

      if findFirstChild50 and findFirstChild50 ~= localPlayer and findFirstChild50.Character
        and findFirstChild50.Character:FindFirstChild("HumanoidRootPart")
        and localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
        creatureBlobman = nil
        local findFirstChild51 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

        if findFirstChild51 then
          creatureBlobman = findFirstChild51:FindFirstChild("CreatureBlobman")
        end

        if not creatureBlobman then
          local menuToys = replicatedStorage:FindFirstChild("MenuToys")

          local spawnToyRemoteFunction = menuToys

          spawnToyRemoteFunction = menuToys
            and menuToys:FindFirstChild("SpawnToyRemoteFunction")

          if spawnToyRemoteFunction then
            local character = localPlayer.Character

            local humanoidRootPart = character

            humanoidRootPart = character
              and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            spawnToyRemoteFunction:InvokeServer("CreatureBlobman", humanoidRootPart
                and humanoidRootPart.CFrame + Vector3.new(0, 5, 0)
              or CFrame.new(0, 50, 0), Vector3.zero)

            task.wait(0.5)
            local findFirstChild52 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

            if findFirstChild52 then
              creatureBlobman = findFirstChild52:FindFirstChild("CreatureBlobman")
            end
          end
        end

        if not creatureBlobman then
          for _, child in ipairs(workspace:GetChildren()) do
            if child.Name == "CreatureBlobman" and child:FindFirstChild("VehicleSeat") then
              creatureBlobman = child
              break
            end
          end
        end

        if creatureBlobman then
          local blobmanSeatAndOwnerScript = creatureBlobman:FindFirstChild("BlobmanSeatAndOwnerScript")

          creatureGrab = blobmanSeatAndOwnerScript
            and blobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab")

          creatureDrop = blobmanSeatAndOwnerScript
            and blobmanSeatAndOwnerScript:FindFirstChild("CreatureDrop")

          leftDetector = creatureBlobman:FindFirstChild("LeftDetector")
          rightDetector = creatureBlobman:FindFirstChild("RightDetector")

          local leftWeld = leftDetector
            and (leftDetector:FindFirstChild("LeftWeld")
              or leftDetector:FindFirstChild("RigidConstraint"))

          local rightWeld = rightDetector
            and (rightDetector:FindFirstChild("RightWeld")
              or rightDetector:FindFirstChild("RigidConstraint"))

          local vehicleSeat = creatureBlobman:FindFirstChild("VehicleSeat")
          local character = localPlayer.Character

          local humanoid = character
          humanoid = character and localPlayer.Character:FindFirstChild("Humanoid")

          if vehicleSeat and humanoid then
            if vehicleSeat.Occupant ~= humanoid then
              localPlayer.Character.HumanoidRootPart.CFrame = vehicleSeat.CFrame
                + Vector3.new(0, 2, 0)

              vehicleSeat:Sit(humanoid)
              task.wait(0.3)
            end
          end

          if creatureGrab and creatureDrop
            and (leftDetector and leftWeld or rightDetector and rightWeld) then
            OrionLib:MakeNotification({
              Name = "Running",
              Content = "Blobman Kick Loop",
              Time = 3,
            })

            task.spawn(function()
              local parent = 8257115974969
              local grabEvents4 = replicatedStorage:WaitForChild("GrabEvents")

              local findFirstChild53 = creatureBlobman:FindFirstChild(setmetatable_[parent17_(
                "!\205719\12Om\229\134T\175*\141ɮ", parent
              )])

              local findFirstChild53_ = findFirstChild53

              if not findFirstChild53 then
                parent = 19634139293008
                findFirstChild53_ = creatureBlobman[setmetatable_[parent17_("\182\142\184\11-Ԩ\17_\209\237", parent)]]
              end

              local part15 = findFirstChild53_
              local cframe23 = part15.CFrame
              local instance = rightDetector or leftDetector
              local var98 = rightWeld or leftWeld

              while tick() - tick() < 0.35 do
                local missingBlobmanKick = not blobmanKick
                local missingBlobmanKick2 = missingBlobmanKick

                if not missingBlobmanKick then
                  parent = not creatureBlobman
                  local parent17 = parent

                  if not parent then
                    parent = not creatureBlobman.Parent
                    parent17 = parent
                  end

                  missingBlobmanKick2 = parent17
                end

                if missingBlobmanKick2 then
                  break
                end

                if findFirstChild50.Character
                  and findFirstChild50.Character:FindFirstChild("HumanoidRootPart") then
                  local humanoidRootPart = findFirstChild50.Character.HumanoidRootPart

                  part15.CFrame = humanoidRootPart.CFrame
                  part15.AssemblyLinearVelocity = Vector3.zero

                  pcall(function()
                    if instance then
                      creatureGrab:FireServer(instance, humanoidRootPart, var98)
                    end

                    grabEvents4.CreateGrabLine:FireServer(
                      humanoidRootPart, Vector3.zero, humanoidRootPart.Position, false
                    )

                    grabEvents4.SetNetworkOwner:FireServer(humanoidRootPart, part15.CFrame)
                  end)
                end

                parent = parent17_
                runService[setmetatable_[parent("D\164\236\16\166!\250\158\168", 791802810114)]]:Wait()
              end

              if part15 then
                part15.CFrame = cframe23
                part15.AssemblyLinearVelocity = Vector3.zero

                parent = parent17_
                task[setmetatable_[parent("Ғ\1867", 5762804928200)]](0.05)
              end

              while true do
                local blobmanKick_ = blobmanKick
                local var99 = blobmanKick_

                if blobmanKick_ then
                  parent = creatureBlobman
                  local parent17 = parent

                  if parent then
                    parent = creatureBlobman.Parent
                    parent17 = parent
                  end

                  var99 = parent17
                end

                if var99 then
                  local missingFindFirstChild = not findFirstChild50
                  local missingFindFirstChild2 = missingFindFirstChild

                  if not missingFindFirstChild then
                    parent = not findFirstChild50.Parent
                    local parent17 = parent

                    if not parent then
                      parent = not findFirstChild50.Character
                      parent17 = parent
                    end

                    missingFindFirstChild2 = parent17
                  end

                  if missingFindFirstChild2 then
                    break
                  else
                    local character39 = findFirstChild50.Character
                    local humanoidRootPart = character39:FindFirstChild("HumanoidRootPart")
                    local humanoid21 = character39:FindFirstChild("Humanoid")

                    if humanoidRootPart and humanoid21 and humanoid21.Health > 0 and part15 then
                      part15.CFrame = cframe23
                      part15.AssemblyLinearVelocity = Vector3.zero

                      local CFrame10 = cframe23 * CFrame.new(0, 23, 0)

                      humanoidRootPart.CFrame = CFrame10
                      humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                      humanoidRootPart.AssemblyAngularVelocity = Vector3.zero

                      pcall(function()
                        humanoid21.PlatformStand = true
                        humanoid21.Sit = true

                        grabEvents4.SetNetworkOwner:FireServer(humanoidRootPart, CFrame10)

                        local rightWeld3 = instance:FindFirstChild("RightWeld")
                          or instance:FindFirstChild("LeftWeld")
                          or instance:FindFirstChildWhichIsA("Weld")
                          or instance:FindFirstChild("RigidConstraint")

                        if rightWeld3 then
                          creatureDrop:FireServer(rightWeld3)
                        end

                        grabEvents4.DestroyGrabLine:FireServer(humanoidRootPart)

                        if instance then
                          creatureGrab:FireServer(instance, humanoidRootPart, var98)
                        end

                        grabEvents4.CreateGrabLine:FireServer(
                          humanoidRootPart, Vector3.zero, humanoidRootPart.Position, false
                        )
                      end)
                    elseif part15 then
                      part15.CFrame = cframe23
                      part15.AssemblyLinearVelocity = Vector3.zero
                    end

                    runService.Heartbeat:Wait()
                  end
                else
                  break
                end
              end

              if part15 then
                part15.CFrame = cframe23
                part15.AssemblyLinearVelocity = Vector3.zero
              end
            end)
          else
            local parts = {}

            if not creatureGrab then
              table.insert(parts, "CreatureGrab")
            end

            if not creatureDrop then
              table.insert(parts, "CreatureDrop")
            end

            if not (leftDetector or rightDetector) then
              table.insert(parts, "Detector")
            end

            if not (leftWeld or rightWeld) then
              table.insert(parts, "Weld/Constraint")
            end

            OrionLib:MakeNotification({
              Name = "Error",
              Content = "Missing: " .. table.concat(parts, ", "),
              Time = 5,
            })
          end
        else
          OrionLib:MakeNotification({
            Name = "Error",
            Content = "Blobman not found (please spawn the toy)",
            Time = 3,
          })
        end
      end
    end,
  })

  allKickSec = ActionTab:AddSection({ Name = "All Kick" })
  local tbl24 = {}

  _G.ProtectRealFriends = _G.ProtectRealFriends or false
  _G.ProtectPlayersInPlots = true

  local tbl25 = {}

  local function fn_74(instance)
    if not instance then
      return false
    else
      local plotItems = workspace:FindFirstChild("PlotItems")
      local playersInPlots = plotItems and plotItems:FindFirstChild("PlayersInPlots")

      return playersInPlots and playersInPlots:FindFirstChild(instance.Name)
        or instance:FindFirstChild("InPlot") and instance.InPlot.Value or false
    end
  end

  local friendProtection = false

  local function fn_75(name)
    if friendProtection then
      return name:IsFriendsWith(localPlayer.UserId)
    end

    return tbl25[name] == true or tbl25[name.Name] == true
  end

  local flag24 = true

  local function fn_76(name)
    if _G.ProtectRealFriends then
      return name:IsFriendsWith(localPlayer.UserId)
    end

    return tbl24[name] == true or tbl24[name.Name] == true
  end

  local function fn_77(player)
    if fn_76(player) then
      return true
    end

    if _G.ProtectPlayersInPlots and fn_74(player) then
      return true
    end

    return false
  end

  local function fn_78(arg41)
    if not arg41 or arg41 == localPlayer then
      return false
    elseif fn_75(arg41) then
      return true
    else
      if flag24 and fn_74(arg41) then
        return true
      end

      return false
    end
  end

  local tbl26 = {}
  local flag25 = false
  local items25 = {}

  local function fn_79()
    return localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
  end

  local targetSelection = ""
  local flag26 = false
  local blobLoopKill = false

  local function fn_80()
    local findFirstChild54 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

    local creatureBlobman = findFirstChild54
      and findFirstChild54:FindFirstChild("CreatureBlobman")

    if creatureBlobman and creatureBlobman:FindFirstChild("VehicleSeat") then
      return creatureBlobman
    end

    return nil
  end

  local instance, fn_81

  local function fn_82()
    local character = localPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if not humanoid or not humanoidRootPart then
      return false
    else
      fn_81()

      if instance and instance:FindFirstChild("VehicleSeat") then
        if instance.VehicleSeat.Occupant == humanoid then
          return true
        end
      end

      local instance_25 = fn_80()

      if instance_25 then
        local vehicleSeat = instance_25:FindFirstChild("VehicleSeat")

        if vehicleSeat and vehicleSeat.Occupant and vehicleSeat.Occupant ~= humanoid then
          return false
        end
      else
        for _, child in ipairs(workspace:GetDescendants()) do
          if child.Name == "CreatureBlobman" and child:FindFirstChild("VehicleSeat") then
            local vehicleSeat = child.VehicleSeat

            if vehicleSeat
              and (not vehicleSeat.Occupant or vehicleSeat.Occupant == humanoid) then
              instance_25 = child
              break
            end
          end
        end
      end

      if not instance_25 then
        return false
      else
        local vehicleSeat = instance_25:FindFirstChild("VehicleSeat")

        if not vehicleSeat then
          return false
        end

        humanoidRootPart.CFrame = vehicleSeat.CFrame + Vector3.new(0, 2, 0)
        vehicleSeat:Sit(humanoid)
        task.wait(0.3)
        fn_81()
        return instance == instance_25
      end
    end
  end

  local function check3()
    if fn_82() then
      return true
    end

    OrionLib:MakeNotification({ Name = "Error", Content = "No rideable Blobman found", Time = 2 })
    return false
  end

  local creatureGrab, creatureDrop, creatureRelease, rightDetector, rightWeld, leftDetector, leftWeld

  function fn_81()
    local instance_26 = fn_80()
    local rightDetector3_

    if instance_26 then
      local vehicleSeat = instance_26:FindFirstChild("VehicleSeat")
      local seatWeld = vehicleSeat and vehicleSeat:FindFirstChild("SeatWeld")

      if seatWeld and seatWeld.Part1 and localPlayer.Character
        and seatWeld.Part1:IsDescendantOf(localPlayer.Character) then
        rightDetector3_ = instance_26
      end
    end

    if not rightDetector3_ then
      for _, child in ipairs(workspace:GetDescendants()) do
        if child.Name == "CreatureBlobman" and child:FindFirstChild("VehicleSeat") then
          local vehicleSeat = child.VehicleSeat
          local seatWeld = vehicleSeat and vehicleSeat:FindFirstChild("SeatWeld")

          if seatWeld and seatWeld.Part1
            and seatWeld.Part1:IsDescendantOf(localPlayer.Character) then
            rightDetector3_ = child
            break
          end
        end
      end
    end

    instance = rightDetector3_

    if not rightDetector3_ then
      creatureGrab = nil
      creatureDrop = nil
      creatureRelease = nil
      rightDetector = nil
      rightWeld = nil
      leftDetector = nil
      leftWeld = nil
    else
      local blobmanSeatAndOwnerScript = rightDetector3_:FindFirstChild("BlobmanSeatAndOwnerScript")
      local blobmanSeatAndOwnerScriptOld = rightDetector3_:FindFirstChild("BlobmanSeatAndOwnerScript[old]")

      creatureGrab = blobmanSeatAndOwnerScript
          and blobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab")
        or blobmanSeatAndOwnerScriptOld
          and blobmanSeatAndOwnerScriptOld:FindFirstChild("CreatureGrab")
        or rightDetector3_:FindFirstChild("CreatureGrab", true)

      creatureDrop = blobmanSeatAndOwnerScript
          and blobmanSeatAndOwnerScript:FindFirstChild("CreatureDrop")
        or blobmanSeatAndOwnerScriptOld
          and blobmanSeatAndOwnerScriptOld:FindFirstChild("CreatureDrop")
        or rightDetector3_:FindFirstChild("CreatureDrop", true)

      creatureRelease = blobmanSeatAndOwnerScript
          and blobmanSeatAndOwnerScript:FindFirstChild("CreatureRelease")
        or blobmanSeatAndOwnerScriptOld
          and blobmanSeatAndOwnerScriptOld:FindFirstChild("CreatureRelease")
        or rightDetector3_:FindFirstChild("CreatureRelease", true)

      rightDetector = rightDetector3_:FindFirstChild("RightDetector")

      rightWeld = rightDetector
        and (rightDetector:FindFirstChild("RightWeld")
          or rightDetector:FindFirstChildWhichIsA("Weld"))

      leftDetector = rightDetector3_:FindFirstChild("LeftDetector")

      leftWeld = leftDetector
        and (leftDetector:FindFirstChild("LeftWeld")
          or leftDetector:FindFirstChildWhichIsA("Weld"))
    end
  end

  pcall(fn_81)

  workspace.DescendantAdded:Connect(function(descendant)
    if descendant.Name == "CreatureBlobman" or descendant.Name == "SeatWeld" then
      task.defer(fn_81)
    end
  end)

  workspace.DescendantRemoving:Connect(function(descendant)
    if descendant == instance or descendant.Name == "SeatWeld" then
      task.defer(fn_81)
    end
  end)

  local function fn_83(userId)
    local var100 = tbl26[userId]

    if var100 then
      var100.active = false
      tbl26[userId] = nil
    end
  end

  local function fn_84(player)
    local part16 = fn_79()
    local character = player and player.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if not part16 or not humanoidRootPart then
      return false
    end

    part16.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 2, -3)
    return true
  end

  local connect13

  local function fn_85()
    flag26 = false

    if connect13 then
      connect13:Disconnect()
      connect13 = nil
    end

    for k_27 in pairs(items25) do
      fn_83(k_27)
    end

    items25 = {}
  end

  local fn_86

  local function Callback89(player)
    local humanoidRootPart

    if not player then
      OrionLib:MakeNotification({ Name = "Error", Content = "Please select a target", Time = 2 })
    elseif player == localPlayer then
    elseif fn_78(player) then
      OrionLib:MakeNotification({
        Name = "Protected",
        Content = "This player is protected from Blobman kill",
        Time = 2,
      })
    elseif flag25 then
    elseif not check3() then
    else
      local character = player.Character

      if not character then
        OrionLib:MakeNotification({
          Name = "Error",
          Content = "Target has not spawned",
          Time = 2,
        })

        return
      end

      humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart then
        return
      end

      task.spawn(function()
        local part17 = fn_79()

        if part17 then
          flag25 = true
          local cframe24 = part17.CFrame
          part17.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 2, -3)
          fn_86(player, player.UserId)

          OrionLib:MakeNotification({
            Name = "Blobman Kill",
            Content = player.DisplayName .. "  is being attacked...",
            Time = 1,
          })

          task.wait(0.1)
          task.wait(0.17)

          local part18 = fn_79()

          if part18 then
            part18.CFrame = cframe24
          end

          fn_83(player.UserId)
          flag25 = false
        end
      end)
    end
  end

  function fn_86(player, userId)
    fn_83(userId)

    if fn_78(player) then
      return
    end

    local tbl27 = { active = true }
    tbl26[userId] = tbl27

    local connect14 = nil

    connect14 = runService.Heartbeat:Connect(function()
      local humanoidRootPart

      if not tbl27.active then
        connect14:Disconnect()
      elseif not creatureGrab then
      else
        local character = player.Character

        if not character then
          return
        end

        humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart then
          return
        end

        pcall(function()
          if rightDetector then
            creatureGrab:FireServer(rightDetector, humanoidRootPart, rightWeld)

            rightWeld = rightDetector:FindFirstChild("RightWeld")
              or rightDetector:FindFirstChildWhichIsA("Weld")

            if creatureRelease and rightWeld then
              creatureRelease:FireServer(rightWeld)
            end

            if creatureDrop and rightWeld then
              creatureDrop:FireServer(rightWeld)
            end
          end

          if leftDetector then
            creatureGrab:FireServer(leftDetector, humanoidRootPart, leftWeld)

            leftWeld = leftDetector:FindFirstChild("LeftWeld")
              or leftDetector:FindFirstChildWhichIsA("Weld")

            if creatureRelease and leftWeld then
              creatureRelease:FireServer(leftWeld)
            end

            if creatureDrop and leftWeld then
              creatureDrop:FireServer(leftWeld)
            end
          end
        end)
      end
    end)

    local connect15 = nil

    connect15 = runService.Heartbeat:Connect(function()
      local humanoid

      if not tbl27.active then
        connect15:Disconnect()
      else
        local character = player.Character

        if not character then
          return
        end

        humanoid = character:FindFirstChildOfClass("Humanoid")

        if not humanoid then
          return
        end

        pcall(function()
          humanoid.Health = 0
          humanoid:ChangeState(Enum.HumanoidStateType.Dead)
        end)
      end
    end)
  end

  local function checkRunService3()
    if connect13 then
      connect13:Disconnect()
      connect13 = nil
    end

    items25 = {}

    connect13 = runService.Heartbeat:Connect(function()
      if not flag26 then
        fn_85()
      else
        local var101 = fn_79()

        if var101 then
          local position13 = var101.Position
          local set = {}

          for _, player in ipairs(players:GetPlayers()) do
            if player ~= localPlayer then
              local character = player.Character

              local humanoidRootPart = character

              humanoidRootPart = character
                and character:FindFirstChild("HumanoidRootPart")

              local flag27 = false

              if fn_78(player) then
                if items25[player.UserId] then
                  fn_83(player.UserId)
                end
              elseif humanoidRootPart then
                if (position13 - humanoidRootPart.Position).Magnitude <= 35 then
                  flag27 = true
                elseif items25[player.UserId] then
                  fn_83(player.UserId)
                end
              elseif items25[player.UserId] then
                flag27 = true
              end

              if flag27 then
                set[player.UserId] = true

                if not items25[player.UserId] then
                  fn_86(player, player.UserId)
                end
              end
            end
          end

          for k_28 in pairs(items25) do
            if not set[k_28] then
              fn_83(k_28)
            end
          end

          items25 = set
        end
      end
    end)
  end

  allKickSec:AddButton({
    Name = "Kick All",
    Callback = function()
      task.spawn(function()
        local items26 = {}
        local count6 = 0

        for _, player in ipairs(players:GetPlayers()) do
          if player ~= localPlayer then
            if fn_77(player) then
              count6 = count6 + 1
            else
              table.insert(items26, player)
            end
          end
        end

        local creatureBlobman, creatureGrab4, creatureRelease2

        if #items26 ~= 0 then
          local character = localPlayer.Character

          local humanoidRootPart = character

          humanoidRootPart = character
            and localPlayer.Character:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart then
            replicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer("CreatureBlobman", humanoidRootPart.CFrame
              * CFrame.new(0, 0, -5), Vector3.new(0, 127, 0))

            task.wait(0.5)
            local findFirstChild55 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

            creatureBlobman = findFirstChild55
              and findFirstChild55:FindFirstChild("CreatureBlobman")

            if creatureBlobman then
              local vehicleSeat = creatureBlobman:FindFirstChild("VehicleSeat")

              if vehicleSeat and localPlayer.Character:FindFirstChild("Humanoid") then
                vehicleSeat:Sit(localPlayer.Character.Humanoid)
              end

              task.wait(0.3)
              creatureGrab4 = creatureBlobman.BlobmanSeatAndOwnerScript.CreatureGrab
              creatureRelease2 = creatureBlobman.BlobmanSeatAndOwnerScript.CreatureRelease

              for _, item in ipairs(items26) do
                local humanoidRootPart60 = item.Character
                  and item.Character:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart60 then
                  humanoidRootPart.CFrame = humanoidRootPart60.CFrame
                  task.wait(0.02)

                  for i40 = 1, 3 do
                    pcall(function()
                      creatureGrab4:FireServer(
                        creatureBlobman.LeftDetector, humanoidRootPart60,
                        creatureBlobman.LeftDetector.LeftWeld
                      )

                      creatureRelease2:FireServer(creatureBlobman.LeftDetector.LeftWeld)
                    end)

                    if i40 < 3 then
                      task.wait(0.08)
                    end
                  end
                end
              end

              humanoidRootPart.CFrame = CFrame.new(0, 100, 0)
              task.wait(0.1)

              for _, child in ipairs(creatureBlobman:GetDescendants()) do
                local part19 = child

                if part19:IsA("BasePart") then
                  pcall(function() part19.Anchored = true end)
                end
              end

              for _, item in ipairs(items26) do
                local character47 = item.Character

                local humanoidRootPart61 = character47

                humanoidRootPart61 = character47
                  and item.Character:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart61 then
                  local CFrame11 = math.rad((_ - 1) * (360 / #items26))
                  humanoidRootPart61.CFrame = CFrame.new(15 * math.cos(CFrame11), 110, 15 * math.sin(CFrame11))
                end
              end

              task.wait(0.1)

              for i41 = 1, 2 do
                for _, item in ipairs(items26) do
                  local humanoidRootPart62 = item.Character
                    and item.Character:FindFirstChild("HumanoidRootPart")

                  if humanoidRootPart62 then
                    pcall(function()
                      replicatedStorage.GrabEvents.SetNetworkOwner:FireServer(
                        humanoidRootPart62, CFrame.new(humanoidRootPart62.Position)
                      )

                      replicatedStorage.GrabEvents.DestroyGrabLine:FireServer(humanoidRootPart62)
                    end)
                  end
                end

                task.wait(0.1)
              end

              for _, item in ipairs(items26) do
                local humanoidRootPart63 = item.Character
                  and item.Character:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart63 then
                  pcall(function()
                    creatureGrab4:FireServer(
                      creatureBlobman.LeftDetector, humanoidRootPart63,
                      creatureBlobman.LeftDetector.LeftWeld
                    )

                    creatureGrab4:FireServer(
                      creatureBlobman.RightDetector, humanoidRootPart63,
                      creatureBlobman.RightDetector.RightWeld
                    )
                  end)
                end
              end

              task.wait(0.1)

              for _, child in ipairs(creatureBlobman:GetDescendants()) do
                local part20 = child

                if part20:IsA("BasePart") then
                  pcall(function() part20.Anchored = false end)
                end
              end

              OrionLib:MakeNotification({
                Name = "Kick Complete",
                Content = "Targets: " .. #items26 .. " / Protected: " .. count6 .. "",
                Time = 4,
              })
            end
          end
        end
      end)
    end,
  })

  allKickSec:AddToggle({
    Name = "Protect Players in Plot",
    Default = true,
    Callback = function(Callback90) _G.ProtectPlayersInPlots = Callback90 end,
  })

  allKickSec:AddToggle({
    Name = "Friend Protection",
    Default = false,
    Callback = function(Callback91) _G.ProtectRealFriends = Callback91 end,
  })

  local loopKillAddSection = ActionTab:AddSection({ Name = "Loop Kill" })
  local targetSelection2 = ""
  local loopKill = false

  local function fn_87(items27)
    for _, child in ipairs(items27:GetDescendants()) do
      if child:IsA("BasePart") then
        child.CanCollide = false
      end
    end
  end

  local function fn_88(parent, instance_27)
    fn_87(instance_27.Parent)

    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = Vector3.new(0, 1000000000, 0)
    bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bodyVelocity.Parent = parent

    instance_27.Sit = false
    instance_27.Jump = true

    debris:AddItem(bodyVelocity, 3)
  end

  registerPlayerDropdown(loopKillAddSection:AddDropdown(withPlayerDropdownStyle({
    Name = "Target Selection",
    Default = "Please Select",
    Callback = function(Callback92) targetSelection2 = parseSelectedPlayerName(Callback92) end,
  })))

  loopKillAddSection:AddToggle({
    Name = "Loop Kill",
    Default = false,
    Callback = function(Callback93)
      loopKill = Callback93

      if not Callback93 then
        return
      end

      task.spawn(function()
        local character = localPlayer.Character
        local getPivot = character and character:GetPivot()

        while loopKill do
          runService.Heartbeat:Wait()

          if not character or not character.Parent then
            character = localPlayer.Character

            if character then
              getPivot = character:GetPivot()
            end
          end

          if targetSelection2 ~= "" and character
            and character:FindFirstChild("HumanoidRootPart") then
            local findFirstChild56 = players:FindFirstChild(targetSelection2)

            if findFirstChild56 and findFirstChild56.Character
              and findFirstChild56.Character:FindFirstChild("HumanoidRootPart") then
              if (character.HumanoidRootPart.Position
                  - findFirstChild56.Character.HumanoidRootPart.Position).Magnitude
                > 20 then
                getPivot = character:GetPivot()
              end
            end
          end

          task.spawn(function()
            if targetSelection2 == "" then
              return
            end

            local findFirstChild57 = players:FindFirstChild(targetSelection2)
            local humanoidRootPart, humanoid, head, humanoidRootPart65

            if not (findFirstChild57 and findFirstChild57 ~= localPlayer
              and findFirstChild57.Character) then
            else
              local flag28 = false

              if workspace:FindFirstChild("PlotItems")
                and workspace.PlotItems:FindFirstChild("PlayersInPlots") then
                if workspace.PlotItems.PlayersInPlots:FindFirstChild(findFirstChild57.Name) then
                  flag28 = true
                end
              end

              if flag28 then
                return
              end

              humanoidRootPart = findFirstChild57.Character:FindFirstChild("HumanoidRootPart")
              humanoid = findFirstChild57.Character:FindFirstChild("Humanoid")
              head = findFirstChild57.Character:FindFirstChild("Head")

              humanoidRootPart65 = character
                and character:FindFirstChild("HumanoidRootPart")

              if not (humanoidRootPart and humanoid and head and humanoid.Health > 0
                and humanoidRootPart65) then
                return
              end

              pcall(function()
                character:PivotTo(CFrame.new(humanoidRootPart.Position
                  + Vector3.new(5, -18.5, 0)))

                fn_87(findFirstChild57.Character)

                if grabEvents and grabEvents:FindFirstChild("SetNetworkOwner") then
                  grabEvents.SetNetworkOwner:FireServer(
                    humanoidRootPart, humanoidRootPart.CFrame
                  )
                end

                task.wait()

                if humanoidRootPart65 and getPivot
                  and (humanoidRootPart65.Position - getPivot.Position).Magnitude > 2 then
                  character:PivotTo(getPivot)
                end

                task.wait(0.1)

                if grabEvents and grabEvents:FindFirstChild("DestroyGrabLine") then
                  grabEvents.DestroyGrabLine:FireServer(humanoidRootPart)
                end

                task.wait(0.1)

                if head:FindFirstChild("PartOwner")
                  and head.PartOwner.Value == localPlayer.Name then
                  fn_88(humanoidRootPart, humanoid)
                  task.wait(0.1)
                  humanoid.Health = 0
                end
              end)
            end
          end)
        end
      end)
    end,
    Save = true,
    Flag = "lk_toggle_action_tab",
  })

  local bringAllAddSection = ActionTab:AddSection({ Name = "Bring All" })

  local CFrame12 = {
    Enabled = false,
    Position = nil,
    Radius = 15,
    Whitelist = false,
    BringPlot = false,
    CameraPart = nil,
    ActiveMovers = {},
    MainLoop = nil,
    HiddenCFrame = CFrame.new(527, 123, -376),
  }

  local items28 = {}

  local function fn_89(items29, arg42)
    items28[arg42] = {}

    for _, child in ipairs(items29:GetDescendants()) do
      if child:IsA("BasePart") then
        items28[arg42][child] = child.CanCollide
      end
    end
  end

  local function fn_90(arg43)
    if not items28[arg43] then
      return
    end

    for k_29, item in pairs(items28[arg43]) do
      local part21 = k_29
      local canCollide = item

      if part21 and part21.Parent then
        pcall(function() part21.CanCollide = canCollide end)
      end
    end

    items28[arg43] = nil
  end

  local tbl28 = {}

  task.spawn(function()
    while true do
      for _, player in ipairs(players:GetPlayers()) do
        if player ~= localPlayer then
          tbl28[player.UserId] = localPlayer:IsFriendsWith(player.UserId)
        end
      end

      task.wait(10)
    end
  end)

  local function fn_91(player)
    if player == localPlayer then
      return true
    else
      local isFriendsWith = tbl28[player.UserId]

      if isFriendsWith == nil then
        isFriendsWith = localPlayer:IsFriendsWith(player.UserId)
      end

      if CFrame12.Whitelist and isFriendsWith then
        return true
      end

      return false
    end
  end

  local function fn_92(instance_28, position14)
    local bringAllMover = instance_28:FindFirstChild("BringAllMover")

    if bringAllMover and bringAllMover:IsA("BodyPosition") then
      bringAllMover.Position = position14
    else
      if bringAllMover then
        bringAllMover:Destroy()
      end

      local bringAllMover2 = Instance.new("BodyPosition")
      bringAllMover2.Name = "BringAllMover"
      bringAllMover2.Position = position14
      bringAllMover2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
      bringAllMover2.D = 5000
      bringAllMover2.P = 1500000
      bringAllMover2.Parent = instance_28

      table.insert(CFrame12.ActiveMovers, bringAllMover2)
    end
  end

  local function fn_93(humanoidRootPart67_)
    if not CFrame12.Position then
      return false
    end

    return (humanoidRootPart67_.Position - CFrame12.Position).Magnitude <= CFrame12.Radius
  end

  local function fn_94(instance_29)
    local plotItems = workspace:FindFirstChild("PlotItems")
    local playersInPlots = plotItems and plotItems:FindFirstChild("PlayersInPlots")
    local inPlot = instance_29:FindFirstChild("InPlot")

    return playersInPlots and playersInPlots:FindFirstChild(instance_29.Name)
      or inPlot and inPlot.Value
  end

  local function checkIntegrity6()
    local character = localPlayer.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if not (character and humanoidRootPart) then
      return
    end

    while CFrame12.Enabled do
      local items30 = {}

      for _, player in ipairs(players:GetPlayers()) do
        if not fn_91(player) and player.Character and (CFrame12.BringPlot or not fn_94(player)) then
          local humanoidRootPart67 = player.Character:FindFirstChild("HumanoidRootPart")
          local humanoid = player.Character:FindFirstChildOfClass("Humanoid")

          local ragdolled = humanoid
          ragdolled = humanoid and humanoid:FindFirstChild("Ragdolled")

          if humanoidRootPart67 and not fn_93(humanoidRootPart67)
            and not (ragdolled and ragdolled.Value) then
            table.insert(items30, player)
          end
        end
      end

      if #items30 > 0 then
        for _, item in ipairs(items30) do
          if CFrame12.Enabled and item.Parent then
            local humanoidRootPart68 = item.Character
              and item.Character:FindFirstChild("HumanoidRootPart")

            local character50 = item.Character

            local head = character50
            head = character50 and item.Character:FindFirstChild("Head")

            if humanoidRootPart68 and head then
              local flag29 = false

              for i42 = 1, 30 do
                if not CFrame12.Enabled or not humanoidRootPart68.Parent then
                  break
                end

                character:PivotTo(humanoidRootPart68.CFrame * CFrame.new(0, 0, 2))

                if head:FindFirstChild("PartOwner")
                  and head.PartOwner.Value == localPlayer.Name then
                  flag29 = true
                  break
                end

                if grabEvents and grabEvents:FindFirstChild("SetNetworkOwner") then
                  pcall(function()
                    grabEvents.SetNetworkOwner:FireServer(humanoidRootPart68, CFrame.lookAt(
                      humanoidRootPart.Position, humanoidRootPart68.Position
                    ))
                  end)
                end

                task.wait(0.05)
              end

              if flag29 then
                fn_92(humanoidRootPart68, CFrame12.Position)
                humanoidRootPart68.CFrame = CFrame.new(CFrame12.Position)
                humanoidRootPart68.AssemblyLinearVelocity = Vector3.zero
              end

              if CFrame12.Enabled then
                character:PivotTo(CFrame12.HiddenCFrame)
              end
            end
          end
        end
      end

      task.wait(1)
    end
  end

  local function fn_95()
    CFrame12.MainLoop = nil

    for _, item in ipairs(CFrame12.ActiveMovers) do
      if item and item.Parent then
        item:Destroy()
      end
    end

    CFrame12.ActiveMovers = {}

    if localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
      currentCamera.CameraSubject = localPlayer.Character.Humanoid
    end

    if CFrame12.CameraPart then
      CFrame12.CameraPart:Destroy()
      CFrame12.CameraPart = nil
    end

    fn_90("BringAllAction")

    local humanoidRootPart = localPlayer.Character
      and localPlayer.Character:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart and CFrame12.Position then
      humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
      humanoidRootPart.CFrame = CFrame.new(CFrame12.Position)
    end
  end

  local function checkIntegrity7()
    local character = localPlayer.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if not (not (humanoidRootPart and character and character:FindFirstChildOfClass("Humanoid"))) then
      CFrame12.Position = humanoidRootPart.Position
      fn_89(character, "BringAllAction")
      fn_87(character)

      local bringAllCameraPartAction = Instance.new("Part")
      bringAllCameraPartAction.Name = "BringAllCameraPartAction"
      bringAllCameraPartAction.Size = Vector3.new(1, 1, 1)
      bringAllCameraPartAction.Transparency = 1
      bringAllCameraPartAction.Anchored = true
      bringAllCameraPartAction.CanCollide = false
      bringAllCameraPartAction.CFrame = humanoidRootPart.CFrame
      bringAllCameraPartAction.Parent = workspace

      CFrame12.CameraPart = bringAllCameraPartAction
      currentCamera.CameraSubject = bringAllCameraPartAction
      character:PivotTo(CFrame12.HiddenCFrame)
      CFrame12.MainLoop = task.spawn(checkIntegrity6)
    end
  end

  bringAllAddSection:AddToggle({
    Name = "Bring Everyone",
    Default = false,
    Callback = function(Callback94)
      CFrame12.Enabled = Callback94

      if Callback94 then
        checkIntegrity7()
      else
        fn_95()
      end
    end,
  })

  bringAllAddSection:AddToggle({
    Name = "Friend Protection",
    Default = false,
    Callback = function(whitelist) CFrame12.Whitelist = whitelist end,
  })

  local burnEveryoneLoop = false

  suiseiFireSec = ActionTab:AddSection({ Name = "Burn Everyone" })

  suiseiFireSec:AddToggle({
    Name = "Burn Everyone Loop",
    Default = false,
    Callback = function(Callback95)
      burnEveryoneLoop = Callback95

      if Callback95 then
        task.spawn(function()
          OrionLib:MakeNotification({
            Name = "Fire All",
            Content = "Loop execution started",
            Time = 2,
          })

          while burnEveryoneLoop do
            local character = localPlayer.Character

            local humanoidRootPart = character
              and character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart then
              local findFirstChild58 = workspace:FindFirstChild(localPlayer.Name
                .. "SpawnedInToys")

              local campfire = findFirstChild58 and findFirstChild58:FindFirstChild("Campfire")

              if not campfire then
                replicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer(
                  "Campfire", humanoidRootPart.CFrame, Vector3.zero
                )

                task.wait(0.5)

                local findFirstChild59 = workspace:FindFirstChild(localPlayer.Name
                  .. "SpawnedInToys")

                campfire = findFirstChild59 and findFirstChild59:FindFirstChild("Campfire")
              end

              if campfire and campfire:FindFirstChild("SoundPart") then
                local soundPart = campfire.SoundPart

                replicatedStorage.GrabEvents.SetNetworkOwner:FireServer(
                  soundPart, humanoidRootPart.CFrame
                )

                for _, player in ipairs(players:GetPlayers()) do
                  if not burnEveryoneLoop then
                    break
                  end

                  if player ~= localPlayer and not fn_77(player) and player.Character then
                    local humanoidRootPart72 = player.Character:FindFirstChild("HumanoidRootPart")

                    if humanoidRootPart72 then
                      soundPart.CFrame = humanoidRootPart72.CFrame
                      task.wait(0.1)
                    end
                  end
                end
              end
            end

            task.wait(0.5)
          end

          local findFirstChild60 = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")

          local campfire = findFirstChild60
          campfire = findFirstChild60 and findFirstChild60:FindFirstChild("Campfire")

          if campfire then
            replicatedStorage.MenuToys.DestroyToy:FireServer(campfire)
          end

          OrionLib:MakeNotification({
            Name = "Fire All",
            Content = "Loop stopped and item deleted",
            Time = 2,
          })
        end)
      end
    end,
  })

  blobKillSec = ActionTab:AddSection({ Name = "Blobman Kill (Blobman Required)" })

  registerPlayerDropdown(blobKillSec:AddDropdown(withPlayerDropdownStyle({
    Name = "Target Selection",
    Default = "Please Select",
    Callback = function(Callback96) targetSelection = parseSelectedPlayerName(Callback96) end,
  })))

  blobKillSec:AddButton({
    Name = "Blob Kill",
    Callback = function() Callback89((players:FindFirstChild(targetSelection))) end,
  })

  blobKillSec:AddToggle({
    Name = "Blob Loop Kill",
    Default = false,
    Callback = function(Callback97)
      blobLoopKill = Callback97

      if Callback97 then
        task.spawn(function()
          while blobLoopKill do
            local findFirstChild61 = players:FindFirstChild(targetSelection)

            if findFirstChild61 and findFirstChild61 ~= localPlayer
              and not fn_78(findFirstChild61) then
              if not flag25 then
                fn_84(findFirstChild61)
                Callback89(findFirstChild61)
              end
            end

            task.wait(0.1)
          end

          for _, player in ipairs(players:GetPlayers()) do
            fn_83(player.UserId)
          end
        end)
      else
        for _, player in ipairs(players:GetPlayers()) do
          fn_83(player.UserId)
        end
      end
    end,
  })

  blobKillSec:AddButton({
    Name = "Blob All Kill",
    Callback = function()
      if not (not check3()) then
        local character = localPlayer.Character

        local humanoidRootPart = character
          and character:FindFirstChild("HumanoidRootPart")

        local humanoid = character and character:FindFirstChildOfClass("Humanoid")

        if not (not humanoidRootPart or not humanoid) then
          local cframe25 = humanoidRootPart.CFrame

          for _, player in ipairs(players:GetPlayers()) do
            if player ~= localPlayer and not fn_78(player) and player.Character then
              local humanoidRootPart74 = player.Character:FindFirstChild("HumanoidRootPart")

              if humanoidRootPart74 then
                if not check3() then
                  break
                end

                humanoidRootPart.CFrame = humanoidRootPart74.CFrame * CFrame.new(0, 2, -3)
                fn_86(player, player.UserId)
                task.wait(0.27)
                fn_83(player.UserId)
              end
            end
          end

          if humanoid.Health > 0 then
            humanoidRootPart.CFrame = cframe25
          end
        end
      end
    end,
  })

  blobKillSec:AddToggle({
    Name = "Blob KillAura",
    Default = false,
    Callback = function(Callback98)
      if Callback98 then
        if check3() then
          flag26 = true
          checkRunService3()
        else
          flag26 = false
        end
      else
        fn_85()
      end
    end,
  })

  blobKillSec:AddToggle({
    Name = "Protect Players in Plot",
    Default = true,
    Callback = function(newFlag) flag24 = newFlag end,
  })

  blobKillSec:AddToggle({
    Name = "Friend Protection",
    Default = false,
    Callback = function(Callback99) friendProtection = Callback99 end,
  })

  blobKillSec:AddLabel("Aura radius is fixed: 35")

  local teleportAddSection = KeyboardTab:AddSection({ Name = "Teleport" })
  local anchorObjectsAddSection = KeyboardTab:AddSection({ Name = "Anchor Objects" })
  local addSection = KeyboardTab:AddSection({ Name = "Silent Aim (Solaris)" })
  teleportAddSection:AddLabel("Key: Z (screen button on mobile)")
  anchorObjectsAddSection:AddLabel("Key: K (screen button on mobile)")
  addSection:AddLabel("Invisible Grab will stop working.")

  local holonKeyboardTabGUI = Instance.new("ScreenGui")
  holonKeyboardTabGUI.Name = "HolonKeyboardTabGUI"
  holonKeyboardTabGUI.ResetOnSpawn = false
  holonKeyboardTabGUI.Parent = localPlayer:WaitForChild("PlayerGui")

  local function check4()
    return userInputService.TouchEnabled and not userInputService.KeyboardEnabled
  end

  local silentAim = false
  local num12 = 50
  local flag30 = false
  local humanoidRootPart = nil
  local seen = {}

  local function fn_96()
    local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()

    humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
      or character:WaitForChild("HumanoidRootPart", 3)

    if humanoidRootPart then
      seen[humanoidRootPart] = nil
    end
  end

  fn_96()

  localPlayer.CharacterAdded:Connect(function()
    task.wait(0.1)
    fn_96()
  end)

  for _, child in ipairs(workspace:GetDescendants()) do
    if child:IsA("BasePart") and child.Name == "HumanoidRootPart"
      and child ~= humanoidRootPart then
      seen[child] = true
    end
  end

  workspace.DescendantAdded:Connect(function(descendant)
    if descendant:IsA("BasePart") and descendant.Name == "HumanoidRootPart"
      and descendant ~= humanoidRootPart then
      seen[descendant] = true
    end
  end)

  workspace.DescendantRemoving:Connect(function(descendant)
    if seen[descendant] then
      seen[descendant] = nil
    end
  end)

  local silentCamera

  local function fn_97()
    if not silentAim then
      return nil
    end

    if not silentCamera or not humanoidRootPart then
      return nil
    else
      local viewportSize_ = currentCamera.ViewportSize / 2
      local huge = math.huge
      local part22 = nil

      local val94 = num12 / 100
        * ((currentCamera.ViewportSize.X + currentCamera.ViewportSize.Y) / 2)

      for k_30 in pairs(seen) do
        if k_30 and k_30.Parent and k_30 ~= humanoidRootPart
          and k_30:IsDescendantOf(workspace) then
          local humanoid = k_30.Parent:FindFirstChildWhichIsA("Humanoid")

          if humanoid and humanoid.Health > 0 then
            local screenPoint, onScreen = currentCamera:WorldToScreenPoint(k_30.Position)

            if onScreen then
              if (k_30.Position - silentCamera.CFrame.Position).Magnitude <= 30 then
                local magnitude5 = (Vector2.new(screenPoint.X, screenPoint.Y) - viewportSize_).Magnitude

                if magnitude5 <= val94 and magnitude5 < huge then
                  huge = magnitude5
                  part22 = k_30
                end
              end
            end
          end
        end
      end

      return part22
    end
  end

  runService.RenderStepped:Connect(function()
    if not (not flag30 or not silentCamera) then
      local cframe26 = silentCamera.CFrame

      if silentAim and not workspace:FindFirstChild("GrabParts") then
        local var104 = fn_97()

        if var104 and var104 ~= humanoidRootPart then
          local screenPoint, onScreen = currentCamera:WorldToScreenPoint(var104.Position)

          if onScreen and cframe26.LookVector:Dot((var104.Position - cframe26.Position).Unit) > 0 then
            cframe26 = CFrame.new(cframe26.Position, var104.Position)
          end
        end
      end

      currentCamera.CFrame = cframe26
    end
  end)

  addSection:AddToggle({
    Name = "Silent Aim",
    Default = false,
    Callback = function(Callback100)
      silentAim = Callback100

      if Callback100 and not flag30 then
        silentCamera = currentCamera:Clone()
        silentCamera.Parent = workspace
        silentCamera.Name = "SilentCamera"
        silentCamera.CFrame = currentCamera.CFrame

        workspace.CurrentCamera = silentCamera
        flag30 = true
      end
    end,
  })

  addSection:AddSlider({
    Name = "Silent AimStrength",
    Min = 1,
    Max = 100,
    Default = 50,
    Increment = 1,
    ValueName = "Strength",
    Callback = function(strength) num12 = strength end,
  })

  local fn_98

  local function fn_99(_, arg45, _)
    if arg45 == Enum.UserInputState.Begin then
      fn_98()
    end
  end

  function fn_98()
    local character = localPlayer.Character

    if not (not (character and character:FindFirstChild("HumanoidRootPart"))) then
      local position15 = nil

      if check4() then
        local currentCamera2 = workspace.CurrentCamera

        local raycastParams = RaycastParams.new()
        raycastParams.FilterDescendantsInstances = { character }
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude

        local raycast = workspace:Raycast(
          currentCamera2.CFrame.Position, currentCamera2.CFrame.LookVector * 1000,
          raycastParams
        )

        position15 = raycast and raycast.Position
          or currentCamera2.CFrame.Position + currentCamera2.CFrame.LookVector * 50
      else
        local getMouse = localPlayer:GetMouse()

        if getMouse and getMouse.Hit then
          position15 = getMouse.Hit.Position
        end
      end

      if position15 then
        character.HumanoidRootPart.CFrame = CFrame.new(position15 + Vector3.new(0, 5, 0))
      end
    end
  end

  local holonTeleportButton = Instance.new("ImageButton")
  holonTeleportButton.Name = "HolonTeleportButton"
  holonTeleportButton.Size = UDim2.new(0, 70, 0, 70)
  holonTeleportButton.Position = UDim2.new(1, -267, 1, -90)
  holonTeleportButton.Image = "rbxassetid://97166444"
  holonTeleportButton.ImageColor3 = Color3.fromRGB(142, 142, 142)
  holonTeleportButton.BackgroundTransparency = 1
  holonTeleportButton.ImageTransparency = 0.2
  holonTeleportButton.Visible = false
  holonTeleportButton.Parent = holonKeyboardTabGUI

  local imageLabel3 = Instance.new("ImageLabel")
  imageLabel3.Size = UDim2.new(0.7, 0, 0.7, 0)
  imageLabel3.Position = UDim2.new(0.15, 0, 0.15, 0)
  imageLabel3.BackgroundTransparency = 1
  imageLabel3.Image = "rbxassetid://103005444008339"
  imageLabel3.Parent = holonTeleportButton

  holonTeleportButton.MouseButton1Down:Connect(function()
    holonTeleportButton.ImageTransparency = 0
  end)

  holonTeleportButton.MouseButton1Up:Connect(function()
    holonTeleportButton.ImageTransparency = 0.2
  end)

  holonTeleportButton.MouseButton1Click:Connect(fn_98)

  teleportAddSection:AddToggle({
    Name = "Teleport (Z)",
    Default = false,
    Callback = function(Callback101)
      if Callback101 then
        contextActionService:BindAction("HolonTeleportZ", fn_99, false, Enum.KeyCode.Z)

        if check4() then
          holonTeleportButton.Visible = true
        end
      else
        contextActionService:UnbindAction("HolonTeleportZ")
        holonTeleportButton.Visible = false
      end
    end,
  })

  local tbl29 = {}
  local fn_100

  local function fn_101(_, arg48, _)
    if arg48 == Enum.UserInputState.Begin then
      fn_100()
    end
  end

  function fn_100()
    local grabParts = workspace:FindFirstChild("GrabParts")

    local weldConstraint = grabParts and grabParts:FindFirstChild("GrabPart")
      and grabParts.GrabPart:FindFirstChild("WeldConstraint")

    local part13_, model

    if weldConstraint then
      local part13 = grabParts.GrabPart.WeldConstraint.Part1

      if part13 then
        local map = workspace:FindFirstChild("Map")

        if not (part13.Locked or map and part13:IsDescendantOf(map)) then
          model = part13:FindFirstAncestorOfClass("Model") or part13
          part13_ = part13
        end
      end
    elseif localPlayer.Character then
      local instance36 = nil

      if check4() then
        local currentCamera3 = workspace.CurrentCamera

        local raycastParams = RaycastParams.new()
        raycastParams.FilterDescendantsInstances = { localPlayer.Character }
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude

        local raycast = workspace:Raycast(
          currentCamera3.CFrame.Position, currentCamera3.CFrame.LookVector * 1000,
          raycastParams
        )

        if raycast then
          instance36 = raycast.Instance
        end
      else
        instance36 = localPlayer:GetMouse().Target
      end

      if instance36 then
        local model6 = instance36:FindFirstAncestorOfClass("Model") or instance36

        if model6:GetAttribute("IsAnchored") then
          model = model6
        end
      end
    end

    local primaryPart, Connections, fn_102, blizAnchorBP, blizAnchorBG

    if model then
      local model5_ = model
      local model5 = model
      local var105 = not model5_:GetAttribute("IsAnchored")
      model5:SetAttribute("IsAnchored", var105)
      primaryPart = model

      if model:IsA("Model") then
        primaryPart = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
      end

      if primaryPart and grabEvents and grabEvents:FindFirstChild("SetNetworkOwner")
        and not part13_ then
        task.spawn(function()
          pcall(function()
            grabEvents.SetNetworkOwner:FireServer(primaryPart, primaryPart.CFrame)
          end)
        end)
      end

      OrionLib:MakeNotification({
        Name = "Anchor",
        Content = (var105 and "[Anchored] " or "[Unanchored] ") .. model.Name,
        Time = 1,
      })

      local blizAnchor = model:FindFirstChild("BlizAnchor")

      if blizAnchor then
        blizAnchor:Destroy()
      end

      if var105 and primaryPart then
        Connections = {}

        function fn_102(child)
          if child then
            if child.Value ~= localPlayer.Name then
              model:SetAttribute("AnchorOwnership", nil)
            end

            local connect16 = child:GetPropertyChangedSignal("Value"):Connect(function()
              if child.Value ~= localPlayer.Name then
                model:SetAttribute("AnchorOwnership", nil)
              end
            end)

            table.insert(Connections, connect16)
          end
        end

        local descendantAdded = model.DescendantAdded

        Connections[#Connections + 1] = descendantAdded:Connect(function(child)
          if child.Name == "PartOwner" then
            fn_102(child)
          end
        end)

        local descendantRemoving = model.DescendantRemoving

        Connections[#Connections + 1] = descendantRemoving:Connect(function(descendant)
          if descendant.Name == "PartOwner" then
            model:SetAttribute("AnchorOwnership", nil)
          end
        end)

        for _, child in ipairs(model:GetDescendants()) do
          if child.Name == "PartOwner" then
            fn_102(child)
          end
        end

        tbl29[model] = { Part = primaryPart, Connections = Connections }

        blizAnchorBP = primaryPart:FindFirstChild("BlizAnchorBP")
          or Instance.new("BodyPosition")

        blizAnchorBP.Name = "BlizAnchorBP"
        blizAnchorBP.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        blizAnchorBP.P = 40000
        blizAnchorBP.D = 950
        blizAnchorBP.Position = primaryPart.Position
        blizAnchorBP.Parent = primaryPart

        blizAnchorBG = primaryPart:FindFirstChild("BlizAnchorBG") or Instance.new("BodyGyro")
        blizAnchorBG.Name = "BlizAnchorBG"
        blizAnchorBG.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        blizAnchorBG.P = 40000
        blizAnchorBG.D = 950
        blizAnchorBG.CFrame = primaryPart.CFrame
        blizAnchorBG.Parent = primaryPart

        local blizAnchor2 = primaryPart:FindFirstChild("BlizAnchor")

        local blizAnchor3 = blizAnchor2
        blizAnchor3 = blizAnchor2 or Instance.new("SelectionBox")
        blizAnchor3.Name = "BlizAnchor"
        blizAnchor3.Adornee = model
        blizAnchor3.Parent = model
        blizAnchor3.Color3 = Color3.fromRGB(0, 255, 255)
        blizAnchor3.LineThickness = 0.05

        task.spawn(function()
          local position16 = primaryPart.Position

          while model:GetAttribute("IsAnchored") and blizAnchorBP.Parent do
            blizAnchorBP.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            blizAnchorBG.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            blizAnchorBP.Position = position16 + Vector3.new(0, 0.001, 0)
            task.wait()
            blizAnchorBP.Position = position16
          end
        end)
      elseif primaryPart then
        local items31 = tbl29[model]

        if items31 and items31.Connections then
          for _, item in ipairs(items31.Connections) do
            item:Disconnect()
          end
        end

        tbl29[model] = nil
        local blizAnchorBP2 = primaryPart:FindFirstChild("BlizAnchorBP")

        if blizAnchorBP2 then
          blizAnchorBP2:Destroy()
        end

        local blizAnchorBG2 = primaryPart:FindFirstChild("BlizAnchorBG")

        if blizAnchorBG2 then
          blizAnchorBG2:Destroy()
        end

        local selectionBox = Instance.new("SelectionBox")
        selectionBox.Adornee = model
        selectionBox.Parent = model
        selectionBox.Color3 = Color3.fromRGB(255, 0, 0)
        selectionBox.LineThickness = 0.05

        debris:AddItem(selectionBox, 0.5)
      end
    end
  end

  local holonAnchorButton = Instance.new("ImageButton")
  holonAnchorButton.Name = "HolonAnchorButton"
  holonAnchorButton.Size = UDim2.new(0, 60, 0, 60)
  holonAnchorButton.Position = UDim2.new(1, -330, 1, -80)
  holonAnchorButton.Image = "rbxassetid://97166444"
  holonAnchorButton.ImageColor3 = Color3.fromRGB(142, 142, 142)
  holonAnchorButton.BackgroundTransparency = 1
  holonAnchorButton.ImageTransparency = 0.2
  holonAnchorButton.Visible = false
  holonAnchorButton.Parent = holonKeyboardTabGUI

  local imageLabel4 = Instance.new("ImageLabel")
  imageLabel4.Size = UDim2.new(0.55, 0, 0.55, 0)
  imageLabel4.Position = UDim2.new(0.225, 0, 0.225, 0)
  imageLabel4.BackgroundTransparency = 1
  imageLabel4.Image = "rbxassetid://92181172123618"
  imageLabel4.Parent = holonAnchorButton

  holonAnchorButton.MouseButton1Down:Connect(function()
    holonAnchorButton.ImageTransparency = 0
  end)

  holonAnchorButton.MouseButton1Up:Connect(function()
    holonAnchorButton.ImageTransparency = 0.2
  end)

  holonAnchorButton.MouseButton1Click:Connect(fn_100)

  anchorObjectsAddSection:AddToggle({
    Name = "Fixed (K)",
    Default = false,
    Callback = function(Callback102)
      if Callback102 then
        contextActionService:BindAction("HolonAnchorK", fn_101, false, Enum.KeyCode.K)

        if check4() then
          holonAnchorButton.Visible = true
        end
      else
        contextActionService:UnbindAction("HolonAnchorK")
        holonAnchorButton.Visible = false
      end
    end,
  })

  MapBaseSec = KeyboardTab:AddSection({ Name = "Map Basic Settings" })

  MapBaseSec:AddToggle({
    Name = "Enable Minimap",
    Default = false,
    Callback = function(Callback103)
      enableMinimap = Callback103

      if Callback103 then
        fn_15()
      else
        if coreGui:FindFirstChild("GoogleMinimap") then
          coreGui.GoogleMinimap:Destroy()
        end

        if connect2 then
          connect2:Disconnect()
          connect2 = nil
        end

        if connect3 then
          connect3:Disconnect()
          connect3 = nil
        end

        if connect4 then
          connect4:Disconnect()
          connect4 = nil
        end
      end
    end,
  })

  MapBaseSec:AddButton({
    Name = "Reload Map",
    Callback = function()
      if enableMinimap then
        fn_15()
      end
    end,
  })

  MapTargetSec = KeyboardTab:AddSection({ Name = "Map Target & Follow Settings" })

  registerPlayerDropdown(MapTargetSec:AddDropdown(withPlayerDropdownStyle({
    Name = "Map Display/Follow Target",
    Default = "None",
    IncludeNone = true,
    Callback = function(Callback104)
      findFirstChild9 = players:FindFirstChild(parseSelectedPlayerName(Callback104) or "")
    end,
  })), function() return getPList(true) end)

  MapTargetSec:AddToggle({
    Name = "Show Target Only (Show Self)",
    Default = false,
    Callback = function(showTargetOnly) flag10 = showTargetOnly end,
  })

  MapDispSec = KeyboardTab:AddSection({ Name = "Map Display Details" })

  MapDispSec:AddToggle({
    Name = "Show Players",
    Default = showPlayers,
    Callback = function(Callback105) showPlayers = Callback105 end,
  })

  MapDispSec:AddToggle({
    Name = "Show Player Names",
    Default = Visible,
    Callback = function(showPlayerNames) Visible = showPlayerNames end,
  })

  MapDispSec:AddToggle({
    Name = "Show Player Icons",
    Default = Visible2,
    Callback = function(newVisible) Visible2 = newVisible end,
  })

  UIElements.MapZoomSlider = MapDispSec:AddSlider({
    Name = "Zoom Multiplier (Mobile)",
    Min = 50,
    Max = 1500,
    Default = Default,
    Callback = function(Callback106)
      Default = Callback106

      if enableMinimap then
        scan()
      end
    end,
  })

  MapSizeSec = KeyboardTab:AddSection({ Name = "Map Size & Quality Settings" })

  MapSizeSec:AddSlider({
    Name = "Window Width",
    Min = 100,
    Max = 1000,
    Default = 200,
    Callback = function(Callback107)
      flag6 = true
      local Default2 = Default
      local max = math.max(position_, position)
      position_ = Callback107
      Default = math.max(position_, position) * (Default2 / max)

      if enableMinimap then
        fn_15()
      end
    end,
  })

  MapSizeSec:AddSlider({
    Name = "Window Height",
    Min = 100,
    Max = 1000,
    Default = 200,
    Callback = function(Callback108)
      flag6 = true
      local Default3 = Default
      local max = math.max(position_, position)
      position = Callback108
      Default = math.max(position_, position) * (Default3 / max)

      if enableMinimap then
        fn_15()
      end
    end,
  })

  UIElements.MapQualityDropdown = MapSizeSec:AddDropdown({
    Name = "Scan Quality",
    Default = items12[num2].n,
    Options = { "Low", "Medium", "High", "Highest", "Extreme", "Details" },
    Callback = function(Callback109)
      for _, item in ipairs(items12) do
        if item.n == Callback109 then
          num2 = _

          if enableMinimap then
            fn_15()
          end

          break
        end
      end
    end,
  })

  PianoControlSec = PianoTab:AddSection({ Name = "Piano Control" })

  UIElements.PianoEnabled = PianoControlSec:AddToggle({
    Name = "Enable Piano Feature",
    Default = false,
    Callback = function(Callback110)
      pianoEnabled = Callback110

      if Callback110 then
        model_ = fn_3()

        if model_ then
          if pianoFollowEnabled then
            checkRunService()
          end

          OrionLib:MakeNotification({
            Name = "Piano Feature",
            Content = "MusicKeyboard detected",
            Time = 5,
          })
        else
          pianoEnabled = false
          UIElements.PianoEnabled:Set(false)

          OrionLib:MakeNotification({
            Name = "Error",
            Content = "MusicKeyboard not found",
            Time = 5,
          })
        end
      else
        fn_10()
        fn_8()
      end
    end,
  })

  UIElements.PianoFollow = PianoControlSec:AddToggle({
    Name = "Follow Player",
    Default = true,
    Callback = function(Callback111)
      pianoFollowEnabled = Callback111

      if pianoEnabled and model_ and model_.Parent then
        if Callback111 then
          checkRunService()
        else
          fn_8()
        end
      elseif pianoEnabled and Callback111 then
        model_ = fn_3()

        if model_ then
          checkRunService()
        end
      end
    end,
  })

  PianoSongSec = PianoTab:AddSection({ Name = "Song Playback" })

  task.spawn(function()
    local url, json

    if not (not (isfolder and makefolder and writefile and readfile)) then
      if not isfolder("FTAP_Notes") then
        pcall(function() makefolder("FTAP_Notes") end)
      end

      url = "https://api.github.com/repos/hololove1021/HolonHUB/contents/important/download/piano"

      local var107
      var107, json = pcall(function() return game:HttpGet(url, true) end)

      if not var107 then
        return warn("HolonHUB: GitHub APIからPianoファイルリストの取得にFailedしました: "
          .. tostring(json))
      else
        local ok, result = pcall(function() return httpService:JSONDecode(json) end)

        if not ok or type(result) ~= "table" then
          return warn("HolonHUB: PianoファイルリストのJSONデコードにFailedしました。")
        end

        for _, item in ipairs(result) do
          if item.type == "file" and item.name:match("%.json$") then
            local name = item.name
            local str8 = "FTAP_Notes" .. "/" .. name

            if not isfile(str8) then
              local downloadUrl = item.download_url
              local ok15, result14 = pcall(function() return game:HttpGet(downloadUrl, true) end)

              if ok15 and result14 then
                writefile(str8, result14)

                OrionLib:MakeNotification({
                  Name = "System",
                  Content = "Downloaded " .. name,
                  Time = 3,
                })

                task.wait(0.2)
              else
                warn("HolonHUB: " .. name .. " のダウンロードにFailedしました。")
              end
            end
          end
        end
      end
    end
  end)

  task.spawn(function()
    local json

    if not (not (isfolder and makefolder and writefile and readfile)) then
      if not isfolder("holon_config/combined_templates") then
        pcall(function() makefolder("holon_config/combined_templates") end)
      end

      local var108

      var108, json = pcall(function()
        return game:HttpGet(
          "https://api.github.com/repos/hololove1021/HolonHUB/contents/important/download/union",
          true
        )
      end)

      if not var108 then
        return warn("HolonHUB: GitHub APIから合体Templateの取得にFailedしました: "
          .. tostring(json))
      else
        local ok, result = pcall(function() return httpService:JSONDecode(json) end)

        if not ok or type(result) ~= "table" then
          return warn("HolonHUB: 合体Template一覧のJSONデコードにFailedしました。")
        end

        for _, item in ipairs(result) do
          if item.type == "file" and item.name:match("%.json$") then
            local name = item.name
            local str9 = "holon_config/combined_templates" .. "/" .. name

            if not isfile(str9) then
              local downloadUrl = item.download_url
              local ok17, result16 = pcall(function() return game:HttpGet(downloadUrl, true) end)

              if ok17 and result16 then
                writefile(str9, result16)

                if UIElements and UIElements.CombineTemplateDropdown
                  and _G.HolonRefreshCombineTemplateDropdown then
                  task.defer(function() _G.HolonRefreshCombineTemplateDropdown(name) end)
                end
              else
                warn("HolonHUB: " .. name .. " のダウンロードにFailedしました。")
              end
            end
          end
        end
      end
    end
  end)

  local function computeOptions3()
    local matches = {}

    if isfolder and makefolder and not isfolder("FTAP_Notes") then
      pcall(function() makefolder("FTAP_Notes") end)
    end

    if not listfiles then
      return { "listfiles unsupported environment" }
    else
      local ok, result = pcall(function() return listfiles("FTAP_Notes") end)

      if not ok or type(result) ~= "table" then
        ok, result = pcall(function() return listfiles("./FTAP_Notes") end)
      end

      if not ok or type(result) ~= "table" then
        return { "Access error" }
      end

      for _, item in ipairs(result) do
        if type(item) == "string" and item:lower():match("%.json$") then
          local match = item:match("([^/%\\]+)$") or item
          table.insert(matches, match)
        end
      end

      if #matches == 0 then
        return { "No JSON files" }
      end

      return matches
    end
  end

  local selectSongAddDropdown = PianoSongSec:AddDropdown({
    Name = "Select Song",
    Default = "None",
    Options = computeOptions3(),
    Callback = function(Callback112)
      local var109 = Callback112 == "None" or Callback112 == "Folder not found"
        or Callback112 == "No JSON files"

      local str10, json

      if var109 then
        selectSong = nil
      else
        str10 = "FTAP_Notes/" .. Callback112
        local var110 = nil
        json = nil

        if readfile then
          var110, json = pcall(function() return readfile(str10) end)

          if not var110 then
            var110, json = pcall(function() return readfile("./" .. str10) end)
          end
        end

        if var110 then
          local ok, result = pcall(function() return httpService:JSONDecode(json) end)

          if ok then
            selectSong = result
            OrionLib:MakeNotification({ Name = "Loaded", Content = "Notes: " .. #result, Time = 5 })
          else
            selectSong = nil
          end
        end
      end
    end,
  })

  PianoSongSec:AddButton({
    Name = "Refresh Song List",
    Callback = function()
      selectSongAddDropdown:Refresh(computeOptions3(), true)

      OrionLib:MakeNotification({
        Name = "Updated",
        Content = "Updated JSON file list",
        Time = 5,
      })
    end,
  })

  PianoSongSec:AddButton({
    Name = "Play Selected Song",
    Callback = function()
      if not model_ then
        model_ = fn_3()
      end

      if not model_ then
        OrionLib:MakeNotification({
          Name = "Error",
          Content = "MusicKeyboard not found",
          Time = 5,
        })

        return
      end

      if not selectSong then
        OrionLib:MakeNotification({ Name = "Error", Content = "Please select a song", Time = 5 })
        return
      end

      decodeJson(selectSong)
      OrionLib:MakeNotification({ Name = "Auto Play", Content = "Playback started", Time = 3 })
    end,
  })

  PianoSongSec:AddButton({
    Name = "Stop Playback",
    Callback = function()
      fn_10()
      OrionLib:MakeNotification({ Name = "Stop", Content = "Playback stopped", Time = 5 })
    end,
  })

  PianoManualSec = PianoTab:AddSection({ Name = "Manual Controls & Test" })

  UIElements.PianoManualUIToggle = PianoManualSec:AddToggle({
    Name = "Show Manual Play UI",
    Default = false,
    Callback = function(Callback113)
      enabled = Callback113

      if Callback113 then
        model_ = fn_3()

        if model_ then
          pianoEnabled = true

          if UIElements.PianoEnabled then
            UIElements.PianoEnabled:Set(true)
          end

          if not holonPianoUI then
            fn_7()
          end

          if holonPianoUI then
            holonPianoUI.Enabled = true
          end
        else
          pianoEnabled = false
          enabled = false

          if UIElements.PianoEnabled then
            UIElements.PianoEnabled:Set(false)
          end

          if UIElements.PianoManualUIToggle then
            UIElements.PianoManualUIToggle:Set(false)
          end

          OrionLib:MakeNotification({
            Name = "Error",
            Content = "MusicKeyboard not found",
            Time = 5,
          })
        end
      elseif holonPianoUI then
        holonPianoUI.Enabled = false
      end
    end,
  })

  userInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then
      return
    end

    if not pianoEnabled then
      return
    end

    if input.UserInputType == Enum.UserInputType.Keyboard then
      local lower = userInputService:GetStringForKeyCode(input.KeyCode):lower()

      if items5[lower] then
        if check() then
          fn_9(items5[lower])
        end
      end
    end
  end)

  PianoManualSec:AddButton({
    Name = "Test: Press C Key",
    Callback = function()
      if model_ then
        local findFirstChild62 = model_:FindFirstChild("Key1C", true)

        if findFirstChild62 and check() then
          setNetworkOwner:FireServer(findFirstChild62, findFirstChild62.CFrame)
          task.wait(0.1)
          OrionLib:MakeNotification({ Name = "Test", Content = "Played Key1C!", Time = 2 })
        else
          warn("Key1C not found")
        end
      end
    end,
  })

  SettingsTab = window:MakeTab({ Name = "Settings", Icon = "rbxassetid://7072721682" })
  SaveSec = SettingsTab:AddSection({ Name = "Data Management (Real-time Updates)" })

  local addDropdown2 = SaveSec:AddDropdown({
    Name = "Select Saved File",
    Default = "Please Select",
    Options = computeOptions(),
    Callback = function(Callback114)
      if Callback114 then
        selectedFile = Callback114
      end
    end,
  })

  SaveSec:AddButton({
    Name = "Load Selected File",
    Callback = function()
      local str11

      if selectedFile and selectedFile ~= "No Files" then
        str11 = "holon_config/" .. selectedFile

        if isfile(str11) then
          local ok, result = pcall(function() return httpService:JSONDecode(readfile(str11)) end)

          if ok then
            fn_27(result)
          end
        end
      end
    end,
  })

  SaveSec:AddTextbox({
    Name = "New Save File Name",
    Default = "config1",
    TextDisappear = false,
    Callback = function(Callback115)
      if Callback115 then
        saveName = Callback115
      end
    end,
  })

  SaveSec:AddButton({
    Name = "Save Current Settings",
    Callback = function()
      if saveName and saveName ~= "" then
        if not isfolder("holon_config") then
          makefolder("holon_config")
        end

        local saveName_ = saveName

        payload.LocalSettings = {
          WalkSpeed = walkSpeed,
          JumpPower = jumpPower,
          UseWalkSpeed = useWalkSpeed,
          UseJumpPower = useJumpPower,
          InfiniteJump = infiniteJump,
          Noclip = noclip,
          AntiExplosion = antiExplosion,
          AntiFire = antiFire,
          AntiGrab = antiGrab,
          AntiLag = _G.AntiLag,
          AntiLoop = _G.AntiLoop,
          AntiNetwork = _G.AntiNetwork,
          CurrentMode = currentMode,
          CombinedActive = combinedActive,
          FollowMethod = followMethod,
          EffectRotation = payload.Global.EffectRotation,
          IndividualRotation = payload.Global.IndividualRotation,
          UseOtherToys = useOtherToys,
          AutoWidth = autoWidth,
          MoveDelay = payload.Global.MoveDelay,
          MoveDelayWeight = payload.Global.MoveDelayWeight,
          LowLatencyMode = lowLatencyMode,
          Esp = esp,
          VFlyEnabled = vfly,
          VFlySpeed = VFlySpeed,
          ThirdPerson = localPlayer.CameraMode == Enum.CameraMode.Classic,
          FOV = currentCamera.FieldOfView,
          TargetMainName = targetMainName,
          TargetSubName = targetSubName,
          SelectedItemName = selectedItemName,
          PianoEnabled = pianoEnabled,
          PianoFollowEnabled = pianoFollowEnabled,
          GrabMod = payload.GrabMod,
        }

        writefile("holon_config/" .. saveName_ .. ".json", httpService:JSONEncode(payload))
        addDropdown2:Refresh(computeOptions(), true)

        OrionLib:MakeNotification({
          Name = "Saved",
          Content = saveName .. ".json をsaved and updated the list",
          Time = 3,
        })
      end
    end,
  })

  UISec = SettingsTab:AddSection({ Name = "UI Appearance & Colors" })

  UIElements.UITransparency = UISec:AddSlider({
    Name = "UI Transparency",
    Min = 0,
    Max = 100,
    Default = 0,
    Callback = function(Callback116)
      payload.UI.Transparency = Callback116 / 100
      checkIntegrity3()
    end,
  })

  UIElements.UIBackgroundColor = UISec:AddColorpicker({
    Name = "Background Color",
    Default = payload.UI.BackgroundColor,
    Callback = function(Callback117)
      payload.UI.BackgroundColor = Callback117
      checkIntegrity3()
    end,
  })

  UIElements.UIAccentColor = UISec:AddColorpicker({
    Name = "Border Color (Accent)",
    Default = payload.UI.AccentColor,
    Callback = function(Callback118)
      payload.UI.AccentColor = Callback118
      checkIntegrity3()
    end,
  })

  UIElements.UIBackgroundImage = UISec:AddTextbox({
    Name = "Background Image ID (Numbers Only)",
    Default = payload.UI.BackgroundImage,
    TextDisappear = false,
    Callback = function(Callback119)
      local d = Callback119:match("%d+")

      if d then
        payload.UI.BackgroundImage = "rbxassetid://" .. d
      else
        payload.UI.BackgroundImage = ""
      end

      checkIntegrity3()
    end,
  })

  DetailTab = window:MakeTab({ Name = "Details", Icon = DetailIcon })
  fn_2(DetailTab)
  OrionLib:MakeNotification({ Name = "Holon HUB", Content = "v1.5.7 loaded!", Time = 5 })
  checkIntegrity3()
  local tbl30 = { najayou777 = true, najryou777 = true }

  local data_15 = {
    ["あ"] = "1",
    ["い"] = "2",
    ["う"] = "3",
    ["え"] = "4",
    ["お"] = "5",
    ["か"] = "K1",
    ["き"] = "K2",
    ["く"] = "K3",
    ["け"] = "K4",
    ["こ"] = "K5",
    ["さ"] = "S1",
    ["し"] = "S2",
    ["す"] = "S3",
    ["せ"] = "S4",
    ["そ"] = "S5",
    ["た"] = "T1",
    ["ち"] = "T2",
    ["つ"] = "T3",
    ["て"] = "T4",
    ["と"] = "T5",
    ["な"] = "N1",
    ["に"] = "N2",
    ["ぬ"] = "N3",
    ["ね"] = "N4",
    ["の"] = "N5",
    ["は"] = "H1",
    ["ひ"] = "H2",
    ["ふ"] = "H3",
    ["へ"] = "H4",
    ["ほ"] = "H5",
    ["ま"] = "M1",
    ["み"] = "M2",
    ["む"] = "M3",
    ["め"] = "M4",
    ["も"] = "M5",
    ["や"] = "Y1",
    ["ゆ"] = "Y3",
    ["よ"] = "Y5",
    ["ら"] = "R1",
    ["り"] = "R2",
    ["る"] = "R3",
    ["れ"] = "R4",
    ["ろ"] = "R5",
    ["わ"] = "W1",
    ["を"] = "W5",
    ["ん"] = "N0",
    ["が"] = "G1",
    ["ぎ"] = "G2",
    ["ぐ"] = "G3",
    ["げ"] = "G4",
    ["ご"] = "G5",
    ["ざ"] = "Z1",
    ["じ"] = "Z2",
    ["ず"] = "Z3",
    ["ぜ"] = "Z4",
    ["ぞ"] = "Z5",
    ["だ"] = "D1",
    ["ぢ"] = "D2",
    ["づ"] = "D3",
    ["で"] = "D4",
    ["ど"] = "D5",
    ["ば"] = "B1",
    ["び"] = "B2",
    ["ぶ"] = "B3",
    ["べ"] = "B4",
    ["ぼ"] = "B5",
    ["ぱ"] = "P1",
    ["ぴ"] = "P2",
    ["ぷ"] = "P3",
    ["ぺ"] = "P4",
    ["ぽ"] = "P5",
  }

  if _G.HolonChatConnection then
    _G.HolonChatConnection:Disconnect()
  end

  local flag31 = false

  _G.HolonChatConnection = textChatService.MessageReceived:Connect(function(message)
    local textSource = message.TextSource

    if textSource then
      local getPlayerByUserId = players:GetPlayerByUserId(textSource.UserId)

      if getPlayerByUserId then
        local text = message.Text
        local textChannel = message.TextChannel

        if not textChannel then
        elseif tbl30[getPlayerByUserId.Name] then
          if text == "/k" or text:sub(1, 3) == "/k " then
            task.wait(0.5)
            textChannel:SendAsync("開発者だよ。")
            return
          end

          if text == "/h" or text:sub(1, 3) == "/h " then
            task.wait(0.1)
            textChannel:SendAsync("ほろん")
          elseif text:sub(1, 3) == "/s " then
            if not flag31 then
              local sub = text.sub
              flag31 = true
              local gsub = sub(text, 4):gsub("[%s%.%,%-]", "")
              local gsub6 = localPlayer.Name:gsub("[%s%.%,%-]", "")
              local gsub7 = localPlayer.DisplayName:gsub("[%s%.%,%-]", "")

              if gsub == gsub6 or gsub == tostring(localPlayer.UserId) or gsub == gsub7 then
                OrionLib:MakeNotification({
                  Name = "Executing Command",
                  Content = "Loading external script...",
                  Time = 2,
                })

                task.spawn(function()
                  local ok, result = pcall(function()
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/hololove1021/HolonHUB/refs/heads/main/important/tmg/test.lua"))()
                  end)

                  flag31 = false

                  if not ok then
                    warn("Script load error: " .. result)
                  end
                end)
              else
                flag31 = false
              end
            end
          elseif text:sub(1, 3) == "/c " then
            local var111 = text:sub(4)
            local text5 = ""

            for match in var111:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
              text5 = text5 .. (data_15[match] or match)
            end

            task.wait(0.1)
            textChannel:SendAsync(text5)
          end
        else
        end
      end
    end
  end)

  OrionLib:Init()
end

task.spawn(function()
  while true do
    task.wait(0.3)

    if trackTarget and findFirstChild16 and findFirstChild16.Character then
      local humanoidRootPart = findFirstChild16.Character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart then
        for _, item in ipairs((fn_14())) do
          local humanoid = item:FindFirstChildOfClass("Humanoid")
          local primaryPart = item.PrimaryPart

          if humanoid and primaryPart then
            if math.random() < 0.1 then
              pcall(function() primaryPart:SetNetworkOwner(localPlayer) end)
            end

            if flight then
              local decoyFlyBP = primaryPart:FindFirstChild("DecoyFlyBP")

              local decoyFlyBP2 = decoyFlyBP
              decoyFlyBP2 = decoyFlyBP or Instance.new("BodyPosition", primaryPart)
              decoyFlyBP2.Name = "DecoyFlyBP"
              decoyFlyBP2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
              decoyFlyBP2.P = trackingSpeed * 1000
              decoyFlyBP2.Position = humanoidRootPart.Position

              humanoid.PlatformStand = true
              humanoid.WalkSpeed = 0

              local decoyFlyBG = primaryPart:FindFirstChild("DecoyFlyBG")

              local decoyFlyBG2 = decoyFlyBG
              decoyFlyBG2 = decoyFlyBG or Instance.new("BodyGyro", primaryPart)
              decoyFlyBG2.Name = "DecoyFlyBG"
              decoyFlyBG2.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)

              decoyFlyBG2.CFrame = CFrame.lookAt(
                primaryPart.Position, humanoidRootPart.Position
              )

              humanoid.AutoRotate = false
            else
              local decoyFlyBP = primaryPart:FindFirstChild("DecoyFlyBP")

              if decoyFlyBP then
                decoyFlyBP:Destroy()
              end

              local decoyFlyBG = primaryPart:FindFirstChild("DecoyFlyBG")

              if decoyFlyBG then
                decoyFlyBG:Destroy()
              end

              humanoid.PlatformStand = false
              humanoid.WalkSpeed = trackingSpeed
              humanoid.AutoRotate = true
              humanoid:MoveTo(humanoidRootPart.Position)
            end
          end
        end
      end
    end
  end
end)

local str12

if isfile(KeyFileName) and readfile(KeyFileName) == CorrectKey then
  trim()
else
  OrionLib = loadstring(game:HttpGet(OrionUrl))()

  local window = OrionLib:MakeWindow({
    Name = "Holon HUB | Key System",
    HidePremium = true,
    ConfigFolder = "holon_config",
    IntroEnabled = false,
  })

  local authenticationTab = window:MakeTab({
    Name = "Authentication",
    Icon = "rbxassetid://7733919526",
  })

  str12 = ""

  authenticationTab:AddTextbox({
    Name = "Enter Key",
    Default = "",
    TextDisappear = false,
    Callback = function(enterKey) str12 = enterKey end,
  })

  authenticationTab:AddButton({
    Name = "Authenticate",
    Callback = function()
      if str12 == CorrectKey then
        writefile(KeyFileName, CorrectKey)
        OrionLib:MakeNotification({ Name = "Success", Content = "Launching!", Time = 2 })
        task.wait(1)
        pcall(function() game.CoreGui.Orion:Destroy() end)
        task.wait(0.5)
        trim()
      else
        OrionLib:MakeNotification({ Name = "Failed", Content = "Wrong key", Time = 5 })
      end
    end,
  })

  authenticationTab:AddButton({
    Name = "Get Key (Discord)",
    Callback = function() setclipboard("https://discord.gg/EHBXqgZZYN") end,
  })

  fn_2((window:MakeTab({ Name = "Details", Icon = DetailIcon })))
  OrionLib:Init()
end
