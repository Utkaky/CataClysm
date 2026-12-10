do
    local Players           = game:GetService("Players")
    local RunService        = game:GetService("RunService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Lighting          = game:GetService("Lighting")
    local UserInputService  = game:GetService("UserInputService")
    local TweenService      = game:GetService("TweenService")
    local PhysicsService    = game:GetService("PhysicsService")
    local ContextActionService = game:GetService("ContextActionService")
    local GuiService        = game:GetService("GuiService")
    local Stats             = game:GetService("Stats")
    local Debris            = game:GetService("Debris")
    local HttpService       = game:GetService("HttpService")
    local TextChatService   = game:GetService("TextChatService")
    local TeleportService   = game:GetService("TeleportService")
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local LocalPlayer       = Players.LocalPlayer
    local CurrentCamera     = workspace.CurrentCamera

    if game.PlaceId ~= 6961824067 then return end

    getgenv().ResonanceRunning = true
    getgenv().LoadStartTime = tick()
    getgenv().OriginalFallenHeight = workspace.FallenPartsDestroyHeight
    workspace.FallenPartsDestroyHeight = 0/0

    local State = {
        SelectedPlayers = {}, SelectedPlayersBlob = {}, SelectedPlayersExp = {},
        SelectedPlayersAC = {}, SelectedPlayersEffect = {}, SelectedSilentAim = {},
        SelectedAuraTargets = {}, SelectedTeleport = {},
        Whitelisted = {}, AdminImmune = {}, ImmunePlayers = {}, ImmuneShurikens = {},
        PlayerList = Players:GetPlayers(),
        PartOwnerCache = setmetatable({}, { __mode = "k" }),
        GrabbableParts = {}, Inventories = {}, PlayerDropdowns = {},
        AutoClicker = {}, ACInit = {},
        ACRotation = {
            ["Right Arm"] = Vector3.zero, ["Left Arm"] = Vector3.zero,
            ["Right Leg"] = Vector3.zero, ["Left Leg"] = Vector3.zero,
            Head = Vector3.zero, Torso = Vector3.zero,
        },
        ACOffset = {
            ["Right Leg"] = Vector3.new(0, 1, 0), ["Left Leg"] = Vector3.new(0, 1, 0),
            ["Right Arm"] = Vector3.new(1, 0.5, 0), ["Left Arm"] = Vector3.new(-1, 0.5, 0),
            Head = Vector3.new(0, 1, 0),
        },
        AutoClickerTargetPoses = {}, CustomACPresets = {},
        Auras = {}, AuraVisualSettings = { AuraColor = Color3.fromRGB(255, 80, 80), ToyAuraColor = Color3.fromRGB(80, 180, 255) },
        ToysAuraSettings = {
            Enabled = false, LimitEnabled = false, Limit = 100, OwnInventoryOnly = false,
            AutoRotate = false, AutoMove = false, Bob = false, RotationSpeed = 1.5,
            MoveSpeed = 5, BobSpeed = 2, BobHeight = 3, Rotation = Vector3.zero,
            Offset = CFrame.new(0, 10, 0), Collisions = false, Models = {},
            Shape = "Circle", Center = CFrame.new(0, 50, 0), CustomPos = CFrame.new(0, 50, 0),
            Spacing = 1, Radius = 20, Height = 20, Rows = 5, Rotations = 3,
            Responsiveness = 55, FaceCenter = true, OwnType = "Aura", PosType = "You",
        },
        ToyAuras = {}, ToyAuraReserved = setmetatable({}, { __mode = "k" }),
        ToyAuraRoots = setmetatable({}, { __mode = "k" }),
        SelectedTAPlayer = nil, FlingState = { Method = "PalletLightBrown" },
        States = {}, RuntimeConnections = {}, RuntimeGates = {},
        CoconutForms = {
            Selected = {}, Order = {}, Offsets = {}, Models = {}, Parts = {},
            WingRipple = {}, Acquiring = {},
            Names = { "Boobs", "Ass", "Penis", "Wings", "Cape", "67" },
            Counts = { Boobs = 2, Ass = 2, Penis = 7, Wings = 12, Cape = 12, ["67"] = 13 },
            Limit = 13, ShaftLength = 5, ShaftSpacing = 0.9, WingSpacing = 1.1,
            Transparency = 0.5, Spacing67 = 0.4, Display67 = "Show to Back",
            CapeMode = "4x3", WingPhase = 0, WingSpeed = 1.4,
            CapePhase = 0, CapeSpeed = 0, CapeWind = Vector3.zero,
            Spawning = false, Generation = 0,
        },
        AutoClickerPoses = {
            Default = {
                ["Right Arm"] = {0,0,0}, ["Left Arm"] = {0,0,0},
                ["Right Leg"] = {0,0,0}, ["Left Leg"] = {0,0,0},
                Head = {0,0,0}, Torso = {0,0,0}, BodyPos = {0,0,-5},
            },
        },
        AnimationWhitelist = { ["180426354"] = true, ["168268306"] = true },
        Sounds = {},
        ESPConfig = {
            Player = { Objects = {}, HighlightEnabled = true, FillColor = Color3.new(1,0,0),
                OutlineColor = Color3.new(1,1,1), FillTransparency = 0, OutlineTransparency = 0,
                NameEnabled = true, NameFont = "Arial|Bold", NameSize = 11, NameColor = Color3.new(1,1,1),
                NameOutlineColor = Color3.new(0,0,0), NameShowIcon = true, NameIconSize = 32,
                NameYOffset = 2.5, NameTransparency = 0, NameOutlineTransparency = 0 },
            Server = { Objects = {}, FillColor = Color3.fromRGB(197,0,204), OutlineColor = Color3.new(0,0,0),
                OutlineThickness = 0.04, FillTransparency = 0.5, OutlineTransparency = 0,
                NameEnabled = true, NameDistance = 25, NameYOffset = 0, NameSize = 12,
                NameFont = "Arial", NameColor = Color3.new(1,1,1), NameOutlineColor = Color3.new(0,0,0),
                NameTransparency = 0, NameOutlineTransparency = 0 },
            Sticky = { Objects = {}, FillColor = Color3.new(1,0,0), OutlineColor = Color3.new(0,0,0),
                FillTransparency = 0, OutlineTransparency = 0, OutlineThickness = 2 },
            Blackhole = { Objects = {}, FillColor = Color3.new(0,1,1), OutlineColor = Color3.new(1,1,1),
                FillTransparency = 0, OutlineTransparency = 0, NameEnabled = true, NameFont = "Arial",
                NameYOffset = 5, NameSize = 13, NameColor = Color3.new(0,0,0),
                NameOutlineColor = Color3.new(1,1,1), NameTransparency = 0, NameOutlineTransparency = 0 },
        },
        PCLD = {}, PCLDParts = {}, PCLD_Owner = {},
        PCLDTracker = { PartStates = {}, Players = {}, Positions = {}, Confirmations = 3, MaxDistance = 6, MinMargin = 0.75 },
        LimbOffsetsRL = {
            Head = CFrame.new(0, 1.5, 0), ["Left Arm"] = CFrame.new(-1.5, 0, 0),
            ["Right Arm"] = CFrame.new(1.5, 0, 0), ["Left Leg"] = CFrame.new(-0.5, -2, 0),
            ["Right Leg"] = CFrame.new(0.5, -2, 0), Torso = CFrame.new(),
        },
        Gradients = {
            Color1 = Color3.fromRGB(255,0,0), Color2 = Color3.fromRGB(255,165,0),
            Color3 = Color3.fromRGB(255,255,0), Color4 = Color3.fromRGB(0,255,0),
            Color5 = Color3.fromRGB(0,255,255), Color6 = Color3.fromRGB(0,0,255),
            Color7 = Color3.fromRGB(170,0,255), Color8 = Color3.fromRGB(255,255,255),
            DotColor = Color3.fromRGB(255,255,255),
        },
        LineTypes = {
            Laser = "rbxassetid://8922958725", Chain = "rbxassetid://81358145120405",
            ["Chain 2"] = "rbxassetid://132910145874066",
        },
        AutoRejoinBusy = false,
        ServerHop = { Busy = false, Token = 0, AutoToken = 0 },
        Timers = {}, RegisteredKeybinds = {}, KeybindNames = {}, ToggleStates = {},
        ActiveDraggableButtons = {},
        NotificationSettings = { Enabled = true, Events = { ["Kicked Player"]=true, ["Player Left"]=true, ["Player Rejoined"]=true },
            Templates = {
                ["Kicked Player"] = "%kickedPlayer% has been kicked.",
                ["Player Left"] = "%leftPlayer% left and was removed from %listCount% list(s).",
                ["Player Rejoined"] = "%rejoinedPlayer% rejoined and was restored to %listCount% list(s).",
            },
        },
        AntiKickSettings = { Highlight = false, HighlightFill = Color3.new(1,0,0),
            HighlightOutl = Color3.new(1,1,1), HighlightFT = 0.5, HighlightOT = 0, Transparency = 0.9 },
        WaterPartStates = {}, WaterParts = {}, WaterRegions = {},
        WaterSettings = { WaterColor = workspace.Terrain.WaterColor, WaterWaveSize = workspace.Terrain.WaterWaveSize,
            WaterWaveSpeed = workspace.Terrain.WaterWaveSpeed, WaterTransparency = workspace.Terrain.WaterTransparency,
            WaterReflectance = workspace.Terrain.WaterReflectance },
        AimSettings = {
            AimbotEnabled = false, AlwaysOn = false, TriggerbotEnabled = false,
            AimDebounce = false, TriggerBotDebounce = false, AimKey = Enum.KeyCode.X,
            Smoothness = 0.15, SADist = 40, TriggerDist = 20, TargetPart = "Head",
            TriggerDelay = 0.05, TriggerCooldown = 0.4, TriggerVersion = 0,
            TriggerTricks = false, TriggerTrick = "360 Spin", TriggerTrickSpeed = 1,
            FOVEnabled = false, FOVRadius = 150,
        },
        AimRaycastFilter = {}, CharacterCache = setmetatable({}, { __mode = "k" }),
    }

    local Toggles = {
        WalkSpeed_On = false, JumpPower_On = false, InfJump = false, Noclip = false,
        Flight = false, Desync = false, SuperStrength_On = false, MoreLineExtend = false,
        AutoClicker = false, AutoSeatBlobman = false, FreezeBlobman = false,
        LoopApplyMethod = false, LoopApplyMethodServer = false, LoopApplyMethodT = false,
        LoopApplyMethodTServer = false, LoopApplyMethodEF = false, LoopApplyMethodEFServer = false,
        RagdollInAC = true, IndependentACPoses = false, CustomACPoseCenter = false,
        AntiGrab = false, GucciAntiGrab = false, AntiBurn = false, AntiExplosion = false,
        AntiKick = false, AntiKick2 = false, AntiPaint = false, AntiBlobman = false,
        AntiInputLag = false, AntiSticky = false, AntiShurikenLag = false,
        AntiBanana = false, AntiSnowball = false, AntiVoid = false,
        AutoAntiLag = true, AutoReset = true, AutoLeave = true, LoopTP = false,
        CounterAttack = false, DestroyVoid = false, AntiLag = false, AntiInvis = false,
        RagdollInNK = true, DeleteShurInNK = true, DeleteShurInBlobK = true,
        NetworkOwnerInKick = false, EKI = false,
        PlayerESP = false, PCLDESP = false, SmoothPCLD = true, StickyESP = false,
        BlackholeESP = false, Shaders = false, ChinaHat = false, Zoom = false,
        CustomLine = false, CustomCrosshair = false, CameraNoclip = false,
        ForcefieldChar = false, CustomBlackHole = false, CustomBlackholeSound = false,
        BlackholeStaying = false, GOI = false, NonSwimmableWater = false,
        Aura = false, ToyAuras = false, AuraVisualizer = false, ToyAuraVisualizer = false,
        Grab = false, ExcludeTarget = true, SilentAim = false, SilentAimFOV = false,
        SilentAimIgnoreWhitelist = true, SilentAimTargetsOnly = false,
        PositionPrediction = false, DirectGrab = false,
        AutoSlot = false, AutoHouse = false, AutoClaimPlot = false,
        SoundSpam = false, FasterEscape = false, LagServer = false, PacketLagServer = false,
        AutoExplodeTarget = false, CoconutForms = false, BreakAllHoldables = false,
        HighlightBrokenParts = false, Invisibility = false, GradientLine = false,
        RagdollInRG = false, ControllingSomeone = false, AutoServerHop = false,
        ServerHopIncludeFull = false, AutoRejoin = false, RejoinWithAntiLag = true,
        RejoinWithScript = false, OnlyAssignedKeybinds = false, WhitelistedBypass = false,
        AutoWhitelistFriends = false, ImmunityAntiGrab = false, ImmunityAntiKick = false,
        ImmunityAntiExplosion = false, RealisticFirstPerson = false, BoostFPS = false,
        CustomWaterT = false, WaterWalk = false, DeleteBarriers = false,
        OtherInvCollisions = false, AnimationToggle = false, BreakBarrierT = false,
        SmoothClickTP = true, ToyAuraEnabled = false, Watermark = true,
        UnlockMouse = false, NotificationMaster = true, ToyAuraFaceCenter = true,
    }

    local Settings = {
        WalkSpeed = 16, JumpPower = 24, FlightSpeed = 1, SpinSpeed = 15,
        LineDistance = 0, IncreaseLineDistance = 1, SuperStrength = 400,
        CounterMethod = "Kill", ExplosionMethod = "BombMissile", MissilesToFire = 1,
        TargetedLimbAura = "All", TargetedLimbCA = "All", TargetedLimbTE = "All",
        SAIMHitbox = 10, SAIMRadius = 250, AutoClickerOffset = CFrame.new(0, 0, -5),
        AutoClickerTransparency = 0, SelectedACPose = "Default", CustomACPresetName = "",
        AntiLagSens = 3, InputLgDelay = 0.05, GucciType = "CreatureBlobman",
        AKType = "Shuriken", AntiInputType = "FoodHamburger", FasterEscape = 3,
        AGType = "Normal", AILTransparency = 1, UnstickGrab = "All Toys Near",
        BlobMethod = "Kick", BKMethod = 1, NKOffset = 15, NKDelayMode = "Normal",
        KickServerMethod = "Circle + Lag", KickFlags = 0, AuraDistance = 25,
        ToyAuraDistance = 31, CustomLine = "Chain 2", CustomCrosshairSize = 32,
        CustomCrosshairColor = Color3.new(1,1,1), CustomBlackhole = "rbxassetid://9920612764",
        CustomBHColor = Color3.new(1,1,1), CursorIconSize = 20,
        CursorIconColor = Color3.new(1,1,1), ChinaHatColor = Color3.fromRGB(255,170,70),
        ForcefieldColor = Color3.new(1,1,1), ZoomFOV = 20, ZoomMinFOV = 10,
        ZoomMaxFOV = 120, ZoomStep = 5, ZoomCameraSmoothness = 9, WaterYOffset = -4,
        AspectRatio = 1, SoundsExternalDelay = 0.1, CustomNotificationSound = "97643101798871",
        ShiftLockKey = "LeftAlt", IsBarrierBroken = false, LagLines = 11,
        BlackHoles = 0, Packets = 0.35, PacketPrefix = "RSC | ", PacketDelay = 0.1,
        LoboStrength = 166.6, AutoServerHopTime = 30, ServerHopMinPlayers = 0,
        ServerHopMaxPlayers = Players.MaxPlayers, ServerHopSort = "Closest Datacenter",
        ServerHopRegion = "Automatic", KickServerCooldowns = setmetatable({}, { __mode = "k" }),
        TeleportLocation = nil, CustomCrosshairImage = nil,
    }

    local function SafeRemote(folderName, remoteName, direct)
        local suffix = direct and "" or "Events"
        local folder = ReplicatedStorage:WaitForChild(folderName .. suffix, 5)
        return folder and folder:WaitForChild(remoteName, 5)
    end

    local Remotes = {
        SetNetworkOwner = SafeRemote("Grab", "SetNetworkOwner"),
        CreateGrabLine = SafeRemote("Grab", "CreateGrabLine"),
        DestroyGrabLine = SafeRemote("Grab", "DestroyGrabLine"),
        StickyPartEvent = SafeRemote("Player", "StickyPartEvent"),
        SpawnToy = SafeRemote("MenuToys", "SpawnToyRemoteFunction", true),
        DestroyToy = SafeRemote("MenuToys", "DestroyToy", true),
        Struggle = SafeRemote("Character", "Struggle"),
        RagdollRemote = SafeRemote("Character", "RagdollRemote"),
        UseFood = SafeRemote("Hold", "Use"),
        Explode = SafeRemote("Bomb", "BombExplode"),
        Packet = SafeRemote("Grab", "ExtendGrabLine"),
    }

    local MyInventory = workspace:WaitForChild(LocalPlayer.Name .. "SpawnedInToys", 10)
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local InPlotValue = LocalPlayer:WaitForChild("InPlot")
    local InOwnedPlotValue = LocalPlayer:WaitForChild("InOwnedPlot")
    local IsHeldValue = LocalPlayer:WaitForChild("IsHeld")
    local MapFolder = workspace:WaitForChild("Map")
    local AlwaysHereFolder = MapFolder:WaitForChild("AlwaysHereTweenedObjects")
    local WaypointsFolder = workspace:WaitForChild("Waypoints")

    local SafePlatform = Instance.new("Part")
    SafePlatform.Name = "Safe Platform"
    SafePlatform.Size = Vector3.new(250, 5, 250)
    SafePlatform.Position = Vector3.new(math.random(-25000,25000), -500, math.random(-25000,25000))
    SafePlatform.Anchored = true
    SafePlatform.CanCollide = true
    SafePlatform.Material = Enum.Material.Neon
    SafePlatform.Parent = workspace

    local NotificationSoundId = 97643101798871
    local NotificationVolume = 1

    local function Notify(text, title, soundId, duration, force)
        if not force and State.NotificationSettings and not State.NotificationSettings.Enabled then return end
        local lib = getgenv().ResonanceLib
        if lib and lib.Notify then
            lib:Notify({ Title = title or "Resonance", Description = text, Time = duration or 5,
                SoundId = soundId or NotificationSoundId, BigIcon = "rbxassetid://79685990879972",
                Volume = NotificationVolume, IconColor = Color3.new(1,1,1) })
        else
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = title or "Resonance", Text = text, Duration = duration or 5,
                Icon = "rbxassetid://79685990879972",
            })
        end
    end

    local function NotifyEvent(eventName, variables, title)
        local cfg = State.NotificationSettings
        if not cfg or not cfg.Enabled or not cfg.Events[eventName] then return end
        local template = cfg.Templates[eventName]
        if type(template) ~= "string" then return end
        for key, value in pairs(variables or {}) do
            template = template:gsub("%%" .. key .. "%%", tostring(value))
        end
        Notify(template, title or eventName)
    end

    local function HeartbeatWait(seconds)
        seconds = seconds or 0
        local start = tick()
        repeat RunService.Heartbeat:Wait() until seconds <= (tick() - start)
        return true
    end

    local function SetRuntimeConnection(name, event, enabled, callback)
        local existing = State.RuntimeConnections[name]
        if not enabled then
            if existing then existing:Disconnect() end
            State.RuntimeConnections[name] = nil
            return
        end
        if existing and existing.Connected then return end
        State.RuntimeConnections[name] = event:Connect(callback)
    end

    local function DisconnectAllRuntimeConnections()
        for name, connection in pairs(State.RuntimeConnections) do
            connection:Disconnect()
            State.RuntimeConnections[name] = nil
        end
    end

    local function GetRuntimeGate(name)
        local gate = State.RuntimeGates[name]
        if gate then return gate end
        gate = Instance.new("BindableEvent")
        State.RuntimeGates[name] = gate
        return gate
    end

    local function SetRuntimeToggle(name, value)
        Toggles[name] = value
        local gate = State.RuntimeGates[name]
        if gate then gate:Fire() end
    end

    local function WakeRuntimeGate(name)
        local gate = State.RuntimeGates[name]
        if gate then gate:Fire() end
    end

    local function WakeAllRuntimeGates()
        for _, gate in pairs(State.RuntimeGates) do gate:Fire() end
    end

    local CleanupCallbacks = {}
    local function RegisterCleanup(fn) table.insert(CleanupCallbacks, fn) end

    getgenv().Resonance = {
        Players = Players, RunService = RunService, ReplicatedStorage = ReplicatedStorage,
        Lighting = Lighting, UserInputService = UserInputService, TweenService = TweenService,
        PhysicsService = PhysicsService, ContextActionService = ContextActionService,
        GuiService = GuiService, Stats = Stats, Debris = Debris, HttpService = HttpService,
        TextChatService = TextChatService, TeleportService = TeleportService,
        VirtualInputManager = VirtualInputManager, LocalPlayer = LocalPlayer,
        CurrentCamera = CurrentCamera,
        MyInventory = MyInventory, PlayerGui = PlayerGui,
        InPlotValue = InPlotValue, InOwnedPlotValue = InOwnedPlotValue, IsHeldValue = IsHeldValue,
        MapFolder = MapFolder, AlwaysHereFolder = AlwaysHereFolder, WaypointsFolder = WaypointsFolder,
        SafePlatform = SafePlatform,
        State = State, Toggles = Toggles, Settings = Settings, Remotes = Remotes,
        Notify = Notify, NotifyEvent = NotifyEvent, HeartbeatWait = HeartbeatWait,
        SetRuntimeConnection = SetRuntimeConnection,
        DisconnectAllRuntimeConnections = DisconnectAllRuntimeConnections,
        GetRuntimeGate = GetRuntimeGate, SetRuntimeToggle = SetRuntimeToggle,
        WakeRuntimeGate = WakeRuntimeGate, WakeAllRuntimeGates = WakeAllRuntimeGates,
        RegisterCleanup = RegisterCleanup,
        NotificationSoundId = NotificationSoundId, NotificationVolume = NotificationVolume,
    }
end
-- COLE AS PARTES 2, 3, 4, 5, 6, 7, 8 e 9 EXATAMENTE COMO ESTÃO NO SEU ARQUIVO, A PARTIR DO SEGUNDO `do`

-- =========================================================
-- PARTE 2 — UTILITÁRIOS
-- =========================================================
do
    local R = getgenv().Resonance
    local State = R.State
    local Remotes = R.Remotes
    local Players = R.Players
    local LocalPlayer = R.LocalPlayer
    local RunService = R.RunService
    local CurrentCamera = R.CurrentCamera
    local MyInventory = R.MyInventory
    local CharacterCache = State.CharacterCache
    local PartOwnerCache = State.PartOwnerCache

    local function GetCharacter(player)
        if player == nil then player = LocalPlayer end
        if not player then return nil end
        if CharacterCache[player] then
            local c, r, h = CharacterCache[player].Character, CharacterCache[player].RootPart, CharacterCache[player].Humanoid
            if c and c.Parent and r and r.Parent and h and h.Parent then return c, r, h end
            CharacterCache[player] = nil
        end
        local char = player.Character
        if char then
            local root = char:FindFirstChild("realHrp") or char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChild("Humanoid")
            CharacterCache[player] = { Character = char, RootPart = root, Humanoid = hum }
            return char, root, hum
        end
    end

    local function ResetVelocity(part)
        if not part or not part:IsA("BasePart") then return false end
        if part.AssemblyAngularVelocity ~= Vector3.zero then part.AssemblyAngularVelocity = Vector3.zero end
        if part.AssemblyLinearVelocity ~= Vector3.zero then part.AssemblyLinearVelocity = Vector3.zero end
        return true
    end

    local function Teleport(part, target, offset, resetVel)
        if not part or not part:IsA("BasePart") or not target then return false end
        local cf
        if typeof(target) == "CFrame" then cf = offset and (target * offset) or target
        elseif typeof(target) == "Vector3" then cf = CFrame.new(offset and (target + offset.Position) or target)
        elseif typeof(target) == "Instance" and target:IsA("BasePart") then
            cf = offset and (target.CFrame * offset) or target.CFrame
        else return false end

        local char = GetCharacter()
        if char and part:IsDescendantOf(char) and (part.Name == "HumanoidRootPart" or part.Name == "Torso") and State.States["Anti Grab"] then
            State.States.AntiGrabHoldPosition = cf
        end
        if part.CFrame ~= cf then part.CFrame = cf end
        if resetVel ~= false then ResetVelocity(part) end
        return true
    end

    local function PivotTo(model, targetCF, parts, storage)
        if not model or not model:IsA("Model") or typeof(targetCF) ~= "CFrame" then return false end
        local delta = targetCF * model:GetPivot():Inverse()
        parts = parts or model:QueryDescendants("BasePart")
        storage = storage or {}
        table.clear(storage)
        for i, part in ipairs(parts) do
            local root = part:IsDescendantOf(model) and part.AssemblyRootPart
            if root and not part.Anchored and not root.Anchored then storage[i] = delta * part.CFrame end
        end
        for i, cf in pairs(storage) do parts[i].CFrame = cf end
        return true
    end

    local function IsPartOwner(part)
        if not (part and part:IsA("BasePart")) then return end
        local cached = PartOwnerCache[part]
        if cached and cached.Parent then return cached.Value == LocalPlayer.Name end
        local parent = part.Parent
        local head = part.Name == "HumanoidRootPart" and parent and parent:FindFirstChild("Head")
        local headPartOwner = head and head:FindFirstChild("PartOwner")
        if headPartOwner and headPartOwner.Value == LocalPlayer.Name then PartOwnerCache[part] = headPartOwner; return true end
        local partOwner = part:FindFirstChild("PartOwner")
        if partOwner and partOwner.Value == LocalPlayer.Name then PartOwnerCache[part] = partOwner; return true end
        parent = parent and parent:FindFirstChild("PartOwner", true)
        if parent then PartOwnerCache[part] = parent; return parent.Value == LocalPlayer.Name end
        return false
    end

    local LightPhysicalProperties = PhysicalProperties.new(0.01, 0.01, 0.01, 0.01, 0.01)
    local function ToggleCollisions(char, canCollide, keepTorsoHead, lightPhysics)
        if canCollide == nil then canCollide = false end
        local lightPP = lightPhysics and LightPhysicalProperties or nil
        for _, child in pairs(char:GetChildren()) do
            if child:IsA("BasePart") then
                local shouldCollide = canCollide and (child.Name == "Torso" or child.Name == "Head") or canCollide
                if shouldCollide then
                    if child.CanCollide ~= canCollide then child.CanCollide = canCollide end
                elseif not canCollide then
                    if child.CanCollide ~= canCollide then child.CanCollide = canCollide end
                    if not keepTorsoHead then
                        local rlp = child:FindFirstChild("RagdollLimbPart")
                        if rlp and rlp.CanCollide then rlp.CanCollide = false end
                    end
                end
                if child.Name ~= "HumanoidRootPart" and child.CustomPhysicalProperties ~= lightPP then
                    child.CustomPhysicalProperties = lightPP
                end
            end
        end
    end

    local function RepositionLimbs(char, resetVel)
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local torso = char:FindFirstChild("Torso")
        if not hrp or not torso then return end
        local neck = torso:FindFirstChild("Neck")
        if neck and neck.Enabled then return end
        local look = hrp.CFrame.LookVector
        local vec = Vector3.new(look.X, 0, look.Z)
        if vec.Magnitude < 0.001 then return end
        local baseCF = CFrame.lookAt(hrp.Position, hrp.Position + vec.Unit)
        for name, offset in pairs(State.LimbOffsetsRL) do
            local part = char:FindFirstChild(name)
            if part and part:IsA("BasePart") then
                local target = baseCF * offset
                if part.CFrame ~= target then part.CFrame = target end
                if resetVel then ResetVelocity(part) end
            end
        end
    end

    local function Grab(part, cf)
        local _, myRoot, myHum = GetCharacter()
        if not myRoot or not myHum or myHum.Health == 0 then return end
        if not part or not part.Parent or not part:IsA("BasePart") then return end
        if not Remotes.SetNetworkOwner then return end
        local headCF = (cf or myRoot.CFrame) * CFrame.new(0, 1.593, 0)
        Remotes.SetNetworkOwner:FireServer(part, CFrame.new(headCF.Position, part.CFrame.Position))
    end

    local function RNO(part)
        if Remotes.DestroyGrabLine then Remotes.DestroyGrabLine:FireServer(part) end
    end

    local function SNO(part, timeout, condition)
        local char, myRoot, myHum = GetCharacter()
        local head = char and char:FindFirstChild("Head")
        local ragdolled = myHum and myHum:FindFirstChild("Ragdolled")
        if not (head and ragdolled and myRoot and myHum and myHum.Health > 0) then return false end
        if not part or not part:IsA("BasePart") or not part.Parent then return false end
        if (part.Position - workspace.SpawnLocation.Position).Magnitude > 10000000 then return false end
        if IsPartOwner(part) then return true end
        if State.States.Owning or (condition and not condition()) then return false end

        local useRemote = (myRoot.Position - part.Position).Magnitude >= 31
        local savedRootCF, savedHeadCF = myRoot.CFrame, head.CFrame
        local frozenCF = myRoot.CFrame
        local hbConn

        if useRemote then
            RunService:BindToRenderStep("RSC_RV", Enum.RenderPriority.Camera.Value - 1, function()
                myRoot.CFrame = savedRootCF; head.CFrame = savedHeadCF
            end)
            hbConn = RunService.Heartbeat:Connect(function()
                savedRootCF = myRoot.CFrame; savedHeadCF = head.CFrame
                myRoot.CFrame = frozenCF; head.CFrame = frozenCF
            end)
        end

        State.States.Owning = true
        local breakToy
        if part.Name == "HumanoidRootPart" or part.Name == "Torso" then
            local targetPlayer = Players:FindFirstChild(part.Parent.Name)
            if targetPlayer then
                local _, _, tHum = GetCharacter(targetPlayer)
                if not tHum or tHum.Health == 0 then
                    if useRemote then pcall(function() RunService:UnbindFromRenderStep("RSC_RV") end); if hbConn then hbConn:Disconnect() end end
                    State.States.Owning = false
                    return false
                end
                local inP = targetPlayer:FindFirstChild("InPlot")
                if inP and inP.Value then
                    if R.BreakPlot then breakToy = R.BreakPlot(targetPlayer) end
                    if not breakToy then
                        if useRemote then pcall(function() RunService:UnbindFromRenderStep("RSC_RV") end); if hbConn then hbConn:Disconnect() end end
                        State.States.Owning = false
                        return false
                    end
                end
            end
        end

        pcall(function()
            local start = tick()
            timeout = timeout or 0.65
            while part.Parent and not IsPartOwner(part) and myHum.Health ~= 0 and myRoot.Parent
                and (not condition or condition()) and (tick() - start < timeout) do
                if useRemote then frozenCF = part.CFrame end
                RunService.Heartbeat:Wait()
                Grab(part, useRemote and frozenCF or nil)
            end
        end)

        if useRemote then
            pcall(function() RunService:UnbindFromRenderStep("RSC_RV") end)
            if hbConn then hbConn:Disconnect() end
            head.CFrame = savedHeadCF; myRoot.CFrame = savedRootCF
        end
        if breakToy and Remotes.DestroyToy then task.delay(1, function() Remotes.DestroyToy:FireServer(breakToy) end) end
        State.States.Owning = false
        return IsPartOwner(part)
    end

    local function Ragdoll(char)
        if not char or not char.Parent or State.States.Ragdolling then return end
        local head = char:FindFirstChild("Head")
        local torso = head and char:FindFirstChild("Torso")
        local hum = torso and char:FindFirstChild("Humanoid")
        local ragdolled = hum and hum:FindFirstChild("Ragdolled")
        if ragdolled and ragdolled.Value == false then
            State.States.Ragdolling = true
            local toy = MyInventory:FindFirstChild("RagdollRSC")
            if not toy and Remotes.SpawnToy then
                Remotes.SpawnToy:InvokeServer("PalletLightBrown", CFrame.new(0,0,0), Vector3.zero)
                task.wait(0.2)
                toy = MyInventory:FindFirstChild("PalletLightBrown")
            end
            if not toy then State.States.Ragdolling = false; return end
            local sp = toy:WaitForChild("SoundPart", 0.5)
            local mn = toy:WaitForChild("Main", 0.5)
            if not mn or not sp or not SNO(sp) then
                if Remotes.DestroyToy then Remotes.DestroyToy:FireServer(toy) end
                State.States.Ragdolling = false
                return
            end
            toy.Name = "RagdollRSC"
            for _, c in pairs(toy:GetChildren()) do if c:IsA("BasePart") then c.CanCollide = false end end
            if not mn:FindFirstChild("RagdollBP") then
                local bp = Instance.new("BodyPosition")
                bp.Name = "RagdollBP"; bp.D = 1500
                bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bp.Position = Vector3.new(0, 100000, 0); bp.Parent = mn
            end
            local start = tick()
            while true do
                sp.Position = torso.Position; sp.Velocity = Vector3.new(0, -10, 0)
                task.wait(0.1)
                if ragdolled.Value or not mn.Parent or not char.Parent or not head:FindFirstChild("PartOwner") or tick() - start > 0.5 then break end
            end
            State.States.Ragdolling = false
            return ragdolled.Value
        end
    end

    local function BreakLimb(player, limbType)
        local isLocal = (player == LocalPlayer)
        if isLocal and R.Toggles.GucciAntiGrab then R.Notify("Can't break limbs while in Gucci!"); return end
        local char, root, hum = GetCharacter(player)
        local ragdolled = hum and hum:FindFirstChild("Ragdolled")
        if not (root and hum and hum.Health ~= 0 and ragdolled) then return end
        local children = char:GetChildren()
        local found = false
        for _, c in ipairs(children) do
            if c:IsA("BasePart") then
                if (c.Name:find("Arm") and (limbType == "Arms" or limbType == "All")) or
                   (c.Name:find("Leg") and (limbType == "Legs" or limbType == "All")) then
                    found = true; break
                end
            end
        end
        if not found then return end
        if isLocal then
            Remotes.RagdollRemote:FireServer(root, 0.35)
            local start = tick()
            while not ragdolled.Value and tick() - start < 0.5 do task.wait() end
        else
            if not SNO(root) then return end
            Ragdoll(char)
        end
        if not ragdolled.Value then return end
        local savedCF = root.CFrame
        for _, c in ipairs(children) do
            if c:IsA("BasePart") then
                if c.Name:find("Arm") and (limbType == "Arms" or limbType == "All") then Teleport(c, CFrame.new(0, -100000, 0))
                elseif c.Name:find("Leg") and (limbType == "Legs" or limbType == "All") then Teleport(c, CFrame.new(0, -100000, 0)) end
            end
        end
        task.wait(0.15)
        if not root.Parent then return end
        if isLocal then
            Grab(root); task.wait()
            for _, c in ipairs(children) do if c.Parent then ResetVelocity(c) end end
            Remotes.RagdollRemote:FireServer(root, 0)
        else
            workspace.FallenPartsDestroyHeight = -10000
            Teleport(root, CFrame.new(0, -11000, 0))
            task.wait()
            workspace.FallenPartsDestroyHeight = R.Toggles.DestroyVoid and (0/0) or -100
            if root.Parent then
                Teleport(root, savedCF)
                for _, c in ipairs(children) do if c.Parent then ResetVelocity(c) end end
                RunService.Heartbeat:Wait()
                for _, c in ipairs(children) do if c.Parent then ResetVelocity(c) end end
                if root.Parent then RNO(root) end
            end
        end
    end

    R.GetCharacter = GetCharacter
    R.ResetVelocity = ResetVelocity
    R.Teleport = Teleport
    R.PivotTo = PivotTo
    R.IsPartOwner = IsPartOwner
    R.ToggleCollisions = ToggleCollisions
    R.RepositionLimbs = RepositionLimbs
    R.Grab = Grab
    R.RNO = RNO
    R.SNO = SNO
    R.Ragdoll = Ragdoll
    R.BreakLimb = BreakLimb
    R.LightPhysicalProperties = LightPhysicalProperties
end

-- =========================================================
-- PARTE 3 — AÇÕES
-- =========================================================
do
    local R = getgenv().Resonance
    local State, Toggles, Settings, Remotes = R.State, R.Toggles, R.Settings, R.Remotes
    local Players, LocalPlayer, RunService = R.Players, R.LocalPlayer, R.RunService
    local MyInventory, SafePlatform = R.MyInventory, R.SafePlatform
    local Notify, HeartbeatWait = R.Notify, R.HeartbeatWait
    local GetCharacter, ResetVelocity, Teleport, PivotTo, IsPartOwner = R.GetCharacter, R.ResetVelocity, R.Teleport, R.PivotTo, R.IsPartOwner
    local ToggleCollisions, RepositionLimbs, Grab, RNO, SNO, Ragdoll = R.ToggleCollisions, R.RepositionLimbs, R.Grab, R.RNO, R.SNO, R.Ragdoll

    local function DestroyToy(toy)
        if toy and toy:IsA("Model") and Remotes.DestroyToy then Remotes.DestroyToy:FireServer(toy) end
    end

    local function SpawnToy(toyName, targetCF, priority, reserve)
        if type(toyName) ~= "string" or toyName == "" then return end
        if not Remotes.SpawnToy then return end
        local _, myRoot = GetCharacter()
        if not myRoot then return end
        local spawnCF = CFrame.new((targetCF or (myRoot.CFrame + Vector3.new(0,15,0))).Position) + Vector3.new(0,0,20)
        local rotation = workspace:FindFirstChild("RotateOrientPart")
        rotation = rotation and rotation.Rotation or Vector3.zero
        local result, conn
        conn = MyInventory.ChildAdded:Connect(function(child)
            if child.Name == toyName then
                result = child
                if reserve then State.ToyAuraReserved[child] = true end
                if conn then conn:Disconnect() end
            end
        end)
        task.spawn(function() Remotes.SpawnToy:InvokeServer(toyName, spawnCF, rotation) end)
        local start = tick()
        while not result and tick() - start < 1.3 do RunService.Heartbeat:Wait() end
        if conn then conn:Disconnect() end
        return result
    end

    local function FindNicePart(model)
        if not model or not model:IsA("Model") then return end
        local cached = State.GrabbableParts[model]
        if cached and cached:IsDescendantOf(model) and cached.CanQuery and not cached.Anchored then return cached end
        State.GrabbableParts[model] = nil
        local first
        for _, part in ipairs(model:QueryDescendants("BasePart")) do
            if part.CanQuery and not part.Anchored and part.Name ~= "Button" then
                first = first or part
                if (part.AssemblyRootPart or part) == part then
                    State.GrabbableParts[model] = part
                    return part
                end
            end
        end
        State.GrabbableParts[model] = first
        return first
    end

    local function Kill(player)
        local char, root, hum = GetCharacter(player)
        if not (hum and hum.Health ~= 0 and root) then return end
        if (workspace.SpawnLocation.Position - root.Position).Magnitude >= 15000 then return end
        hum.BreakJointsOnDeath = false
        hum:ChangeState(Enum.HumanoidStateType.Dead)
        if R.DestroyObject then R.DestroyObject(char, root) end
    end

    local function Void(player)
        local char, root, hum = GetCharacter(player)
        if not (hum and hum.Health ~= 0 and root) then return end
        if (workspace.SpawnLocation.Position - root.Position).Magnitude >= 15000 then return end
        if not SNO(root) then return end
        local cf = CFrame.new(0, 9e9, 0)
        PivotTo(char, cf * root.CFrame:Inverse() * char:GetPivot())
        Teleport(root, cf)
        root.Velocity = Vector3.new(0, 9e9, 0)
        task.delay(0.35, RNO, root)
    end

    local function Fling(player)
        local _, targetRoot, targetHum = GetCharacter(player)
        local _, myRoot = GetCharacter()
        if not (targetRoot and targetHum and targetHum.Health > 0 and myRoot) then return end
        if not SNO(targetRoot) then return end
        targetRoot.AssemblyLinearVelocity = myRoot.CFrame.LookVector * 500 + Vector3.new(0, 250, 0)
        targetRoot.AssemblyAngularVelocity = Vector3.new(5000, 5000, 5000)
    end

    local function Bring(player)
        local char, targetRoot, targetHum = GetCharacter(player)
        local _, myRoot, myHum = GetCharacter()
        if player == LocalPlayer then return end
        if not (targetRoot and targetHum and targetHum.Health > 0 and myRoot and myHum and myHum.Health > 0) then return end
        if not IsPartOwner(targetRoot) and not SNO(targetRoot) then return end
        local cf = myRoot.CFrame * CFrame.new(0, 0, -5)
        local parts = char:QueryDescendants("BasePart")
        local storage = {}
        for i = 1, 3 do
            if not (targetRoot.Parent and char.Parent) or targetHum.Health <= 0 then break end
            PivotTo(char, cf * targetRoot.CFrame:Inverse() * char:GetPivot(), parts, storage)
            for _, p in ipairs(parts) do ResetVelocity(p) end
            RunService.Heartbeat:Wait()
        end
        for _, p in ipairs(parts) do if p.Parent then ResetVelocity(p) end end
        if targetRoot.Parent then RNO(targetRoot) end
        return targetRoot.Parent ~= nil and targetHum.Health > 0
    end

    local function DestroyObject(model, primary)
        if not model or not model:IsA("Model") then return end
        primary = primary or FindNicePart(model)
        if not primary or primary.Anchored or not SNO(primary) then return end
        workspace.FallenPartsDestroyHeight = (0/0)
        PivotTo(model, CFrame.new(0, -11111, 0))
        if Settings.DestroyThread then task.cancel(Settings.DestroyThread) end
        Settings.DestroyThread = task.delay(math.clamp(LocalPlayer:GetNetworkPing() + 0.05, 0.08, 0.25), function()
            workspace.FallenPartsDestroyHeight = -10000
            task.wait()
            workspace.FallenPartsDestroyHeight = Toggles.DestroyVoid and (0/0) or -100
            Settings.DestroyThread = nil
        end)
        task.delay(0.5, RNO, primary)
        return true
    end

    R.DestroyToy = DestroyToy
    R.SpawnToy = SpawnToy
    R.FindNicePart = FindNicePart
    R.Kill = Kill
    R.Void = Void
    R.Fling = Fling
    R.Bring = Bring
    R.DestroyObject = DestroyObject
end

-- =========================================================
-- PARTE 4 — COMBATE
-- =========================================================
do
    local R = getgenv().Resonance
    local State, Toggles, Settings, Remotes = R.State, R.Toggles, R.Settings, R.Remotes
    local Players, LocalPlayer, RunService = R.Players, R.LocalPlayer, R.RunService
    local UserInputService, CurrentCamera = R.UserInputService, R.CurrentCamera
    local GetCharacter, ResetVelocity, Teleport = R.GetCharacter, R.ResetVelocity, R.Teleport
    local IsPartOwner, ToggleCollisions, RepositionLimbs = R.IsPartOwner, R.ToggleCollisions, R.RepositionLimbs
    local Grab, SNO, Ragdoll, SpawnToy, BreakLimb = R.Grab, R.SNO, R.Ragdoll, R.SpawnToy, R.BreakLimb
    local SetRuntimeConnection = R.SetRuntimeConnection
    local Notify = R.Notify

    -- AUTO-CLICKER
    local ACCache = setmetatable({}, { __mode = "k" })
    local function ClearACState(player)
        local cached = ACCache[player]
        if not cached then return end
        ACCache[player] = nil
        local char = cached.Character
        if char then
            for _, part in ipairs(char:QueryDescendants("BasePart")) do
                part.LocalTransparencyModifier = 0
            end
            local torso = char:FindFirstChild("Torso")
            local head = char:FindFirstChild("Head")
            if torso then torso.CanCollide = true end
            if head then head.CanCollide = true end
            if torso then
                local bp = torso:FindFirstChild("AC_BodyPosition")
                local bg = torso:FindFirstChild("AC_BodyGyro")
                if bp then bp:Destroy() end
                if bg then bg:Destroy() end
            end
            for _, name in ipairs({"Head","Torso","Right Arm","Left Arm","Right Leg","Left Leg"}) do
                local part = char:FindFirstChild(name)
                if part then
                    local bg = part:FindFirstChild("AC_LimbGyro")
                    if bg then bg:Destroy() end
                end
            end
        end
    end

    local function UpdateACPlayer(player, centerRoot, centerTorso)
        if player == LocalPlayer then return end
        local char, root, hum = GetCharacter(player)
        if not char or not root or not hum or hum.Health <= 0 then ClearACState(player); return end
        local torso = char:FindFirstChild("Torso")
        if not torso or not centerTorso then return end
        if not ACCache[player] or ACCache[player].Character ~= char then
            ClearACState(player)
            ACCache[player] = { Character = char }
        end
        if ACCache[player].LastTransparency ~= Settings.AutoClickerTransparency then
            for _, part in ipairs(char:QueryDescendants("BasePart")) do
                part.LocalTransparencyModifier = Settings.AutoClickerTransparency
            end
            ACCache[player].LastTransparency = Settings.AutoClickerTransparency
        end
        if torso.CanCollide then torso.CanCollide = false end
        local head = char:FindFirstChild("Head")
        if head and head.CanCollide then head.CanCollide = false end
        for _, part in ipairs(char:QueryDescendants("BasePart")) do
            if part.CanCollide then part.CanCollide = false end
            local rlp = part:FindFirstChild("RagdollLimbPart")
            if rlp and rlp.CanCollide then rlp.CanCollide = false end
        end
        local bp = torso:FindFirstChild("AC_BodyPosition")
        if not bp then
            bp = Instance.new("BodyPosition")
            bp.Name = "AC_BodyPosition"; bp.D = 450
            bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bp.Parent = torso
        end
        local targetPos = (centerRoot.CFrame * Settings.AutoClickerOffset).Position
        if bp.Position ~= targetPos then bp.Position = targetPos end

        local lookAtCF = CFrame.lookAt(torso.Position,
            Vector3.new(centerTorso.Position.X, torso.Position.Y, centerTorso.Position.Z))

        for _, name in ipairs({"Torso","Head","Right Arm","Left Arm","Right Leg","Left Leg"}) do
            local part = char:FindFirstChild(name)
            if part then
                local gyro = part:FindFirstChild("AC_LimbGyro")
                if not gyro then
                    gyro = Instance.new("BodyGyro")
                    gyro.Name = "AC_LimbGyro"; gyro.D = 500; gyro.P = 7500
                    gyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                    gyro.Parent = part
                end
                local ro = State.ACRotation[name] or Vector3.zero
                local rotCF = CFrame.Angles(math.rad(ro.X), math.rad(ro.Y), math.rad(ro.Z))
                local tCF = name == "Torso" and (lookAtCF * rotCF) or (torso.CFrame * rotCF)
                if gyro.CFrame ~= tCF then gyro.CFrame = tCF end
                local bs = part:FindFirstChild("BallSocketConstraint")
                if bs then
                    if bs.LimitsEnabled then bs.LimitsEnabled = false end
                    if bs.TwistLimitsEnabled then bs.TwistLimitsEnabled = false end
                    if State.ACOffset[name] and bs.Attachment1 then bs.Attachment1.Position = State.ACOffset[name] end
                end
            end
        end
        local d = (centerRoot.Position - torso.Position).Magnitude
        if d * d < 900 then
            Grab(torso)
            local ragdolled = hum:FindFirstChild("Ragdolled")
            if Toggles.RagdollInAC and ragdolled and not ragdolled.Value then
                task.spawn(Ragdoll, char)
            end
        end
    end

    local function StartAutoClicker()
        RunService.Heartbeat:Connect(function()
            if not Toggles.AutoClicker then
                for p in pairs(ACCache) do ClearACState(p) end
                return
            end
            local myChar, myRoot, myHum = GetCharacter()
            local myTorso = myChar and myChar:FindFirstChild("Torso")
            if not myRoot or not myHum or myHum.Health <= 0 or not myTorso then return end
            local center = (Toggles.CustomACPoseCenter and State.SelectedACPoseCenter) or LocalPlayer
            local cChar, cRoot, cHum = GetCharacter(center)
            local cTorso = cChar and cChar:FindFirstChild("Torso")
            if not cRoot or not cHum or cHum.Health <= 0 or not cTorso then return end
            for p in pairs(State.SelectedPlayersAC) do
                if p and p.Parent then
                    if p == center then ClearACState(p) else UpdateACPlayer(p, cRoot, cTorso) end
                end
            end
            for p in pairs(ACCache) do
                if not State.SelectedPlayersAC[p] then ClearACState(p) end
            end
        end)
    end

    -- AURA
    local function ApplyAuraEffect(player, auraName, myChar, myRoot, tChar, tRoot, tHum)
        if (myRoot.Position - tRoot.Position).Magnitude > Settings.AuraDistance then return end
        if auraName == "Kill" then task.spawn(R.Kill, player)
        elseif auraName == "Void" then task.spawn(R.Void, player)
        elseif auraName == "Fling" then
            if SNO(tRoot) then tRoot.Velocity = myRoot.CFrame.LookVector * 100 + Vector3.new(0,25,0) end
        elseif auraName == "Grab" then Grab(tRoot)
        elseif auraName == "Ragdoll" then if SNO(tRoot) then task.spawn(Ragdoll, tChar) end
        elseif auraName == "Unstick" then task.spawn(R.RemoveSticky or function() end, tChar)
        elseif auraName == "Teleport to Spawn" then
            if SNO(tRoot) then Teleport(tRoot, CFrame.new(0,100,0)) end
        elseif auraName == "Delete Limbs" then task.spawn(BreakLimb, player, Settings.TargetedLimbAura)
        elseif auraName == "Sky" then
            if not tRoot:FindFirstChild("AuraSkyBV") and SNO(tRoot) then
                local bv = Instance.new("BodyVelocity")
                bv.Velocity = Vector3.new(0,50,0); bv.Name = "AuraSkyBV"; bv.Parent = tRoot
                task.delay(2.5, function() if bv.Parent then bv:Destroy(); R.RNO(tRoot) end end)
            end
        end
    end

    local function StartAura()
        RunService.Heartbeat:Connect(function()
            if not Toggles.Aura then return end
            local myChar, myRoot, myHum = GetCharacter()
            if not myRoot or not myHum or myHum.Health <= 0 then return end
            local auras = State.Auras or {}
            local dSq = Settings.AuraDistance * Settings.AuraDistance
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and not State.AdminImmune[p] then
                    if not (Toggles.ExcludeTarget and (State.SelectedPlayers[p] or State.SelectedPlayersAC[p] or State.SelectedPlayersBlob[p])) then
                        local tChar, tRoot, tHum = GetCharacter(p)
                        if tRoot and tHum and tHum.Health > 0 then
                            local d = myRoot.Position - tRoot.Position
                            if d:Dot(d) <= dSq then
                                for name in pairs(auras) do ApplyAuraEffect(p, name, myChar, myRoot, tChar, tRoot, tHum) end
                            end
                        end
                    end
                end
            end
        end)
    end

    -- TOY AURA (simplificado)
    local ToyAuraMovers = setmetatable({}, { __mode = "k" })
    local function EnsureToyMover(toy, root)
        local m = ToyAuraMovers[toy]
        if m and m.Root == root and m.Attachment.Parent == root then return m end
        if m then m.Position:Destroy(); m.Orientation:Destroy(); m.Attachment:Destroy() end
        local att = Instance.new("Attachment"); att.Name = "AuraAttachment"; att.Parent = root
        local ap = Instance.new("AlignPosition"); ap.Name = "AuraAlignPos"
        ap.Attachment0 = att; ap.Mode = Enum.PositionAlignmentMode.OneAttachment
        ap.ApplyAtCenterOfMass = true; ap.MaxForce = math.huge; ap.MaxVelocity = math.huge
        ap.RigidityEnabled = false; ap.Parent = root
        local ao = Instance.new("AlignOrientation"); ao.Name = "AuraAlignOri"
        ao.Attachment0 = att; ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
        ao.MaxTorque = math.huge; ao.MaxAngularVelocity = math.huge
        ao.RigidityEnabled = false; ao.Parent = root
        m = { Root = root, Attachment = att, Position = ap, Orientation = ao, Collisions = {} }
        ToyAuraMovers[toy] = m
        return m
    end

    local function GetToyRoot(toy)
        if not toy or not toy.Parent then return end
        if toy:FindFirstChildOfClass("Humanoid") then return end
        local primary
        if toy:IsA("BasePart") then primary = toy
        elseif toy:IsA("Model") then primary = toy.PrimaryPart or toy:FindFirstChildWhichIsA("BasePart") end
        if not primary or not primary.Parent then return end
        return primary.AssemblyRootPart or primary
    end

    local function UpdateToyAura()
        if not Toggles.ToyAuras then
            for toy, m in pairs(ToyAuraMovers) do
                m.Position:Destroy(); m.Orientation:Destroy(); m.Attachment:Destroy()
                for part, val in pairs(m.Collisions) do if part.Parent then part.CanCollide = val end end
                ToyAuraMovers[toy] = nil
            end
            return
        end
        local _, myRoot, myHum = GetCharacter()
        if not myRoot or not myHum or myHum.Health <= 0 then return end
        local s = State.ToysAuraSettings
        local active, targetRoots = {}, {}
        local dSq = Settings.ToyAuraDistance * Settings.ToyAuraDistance
        for _, toy in ipairs(workspace:GetChildren()) do
            if toy:IsA("Model") and not toy:IsDescendantOf(R.MyInventory) then
                local root = GetToyRoot(toy)
                if root and not State.ToyAuraReserved[toy] then
                    local d = root.Position - myRoot.Position
                    if d:Dot(d) <= dSq then
                        table.insert(active, { toy = toy, root = root })
                        table.insert(targetRoots, root)
                    end
                end
            end
        end
        if #active == 0 then
            for toy, m in pairs(ToyAuraMovers) do
                m.Position:Destroy(); m.Orientation:Destroy(); m.Attachment:Destroy()
                for part, val in pairs(m.Collisions) do if part.Parent then part.CanCollide = val end end
                ToyAuraMovers[toy] = nil
            end
            return
        end
        local radius = s.Radius or 20
        local height = s.Height or 20
        for i, entry in ipairs(active) do
            local toy, root = entry.toy, entry.root
            if root.Parent then
                local angle = (i - 1) / #active * math.pi * 2
                local pos = myRoot.Position + Vector3.new(math.cos(angle) * radius, height, math.sin(angle) * radius)
                local m = EnsureToyMover(toy, root)
                if m then
                    m.Position.Position = pos
                    m.Orientation.CFrame = CFrame.lookAt(pos, myRoot.Position)
                end
                if not s.Collisions then
                    for _, part in pairs(toy:QueryDescendants("BasePart")) do
                        if m.Collisions[part] == nil then m.Collisions[part] = part.CanCollide end
                        part.CanCollide = false
                    end
                end
            end
        end
    end

    local function StartToyAura()
        RunService.Heartbeat:Connect(UpdateToyAura)
    end

    -- AIM ASSIST
    local AimRaycastParams = RaycastParams.new()
    AimRaycastParams.FilterType = Enum.RaycastFilterType.Exclude

    local function GetAimTarget()
        local aim = State.AimSettings
        local myChar, myRoot = GetCharacter()
        if not myRoot then return nil end
        local screenPos = UserInputService.MouseEnabled and UserInputService:GetMouseLocation()
            or Vector2.new(CurrentCamera.ViewportSize.X/2, CurrentCamera.ViewportSize.Y/2)
        local fovSq = aim.FOVRadius * aim.FOVRadius
        local distSq = aim.SADist * aim.SADist
        local closest, closestD = nil, math.huge
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and not State.AdminImmune[player] then
                local char, root, hum = GetCharacter(player)
                if char and hum and hum.Health > 0 then
                    local part = char:FindFirstChild(aim.TargetPart)
                    if part then
                        local sp, onScreen = CurrentCamera:WorldToScreenPoint(part.Position)
                        if onScreen then
                            local dx, dy = sp.X - screenPos.X, sp.Y - screenPos.Y
                            if dx*dx + dy*dy <= fovSq then
                                AimRaycastParams.FilterDescendantsInstances = { myChar, char }
                                local hit = workspace:Raycast(CurrentCamera.CFrame.Position, part.Position - CurrentCamera.CFrame.Position, AimRaycastParams)
                                if not hit then
                                    local d = myRoot.Position - part.Position
                                    local dS = d:Dot(d)
                                    if dS < closestD and dS <= distSq then closestD = dS; closest = player end
                                end
                            end
                        end
                    end
                end
            end
        end
        return closest
    end

    local function StartAimAssist()
        RunService.RenderStepped:Connect(function()
            local aim = State.AimSettings
            if not aim.AimbotEnabled or State.States.AimDebounce or State.States.TriggerSpinning then return end
            local shouldAim = aim.AlwaysOn
            if not shouldAim and typeof(aim.AimKey) == "EnumItem" then
                if aim.AimKey.EnumType == Enum.KeyCode then shouldAim = UserInputService:IsKeyDown(aim.AimKey)
                elseif aim.AimKey.EnumType == Enum.UserInputType then shouldAim = UserInputService:IsMouseButtonPressed(aim.AimKey) end
            end
            if not shouldAim then return end
            local target = GetAimTarget()
            if target then
                local char = GetCharacter(target)
                local part = char and char:FindFirstChild(aim.TargetPart)
                if part then
                    CurrentCamera.CFrame = CurrentCamera.CFrame:Lerp(
                        CFrame.new(CurrentCamera.CFrame.Position, part.Position), aim.Smoothness)
                end
            end
        end)
    end

    -- SILENT AIM
    local SilentAimState = { Players = setmetatable({}, { __mode = "k" }), Size = 10,
        HitboxSize = Vector3.new(10,10,10), PhysicalProperties = PhysicalProperties.new(2.8/1000, 0.3, 0.5, 1, 1) }

    local function ApplySilentAimPlayer(player)
        if player == LocalPlayer then return end
        local char, root = GetCharacter(player)
        local state = SilentAimState.Players[player]
        local shouldApply = Toggles.SilentAim and not State.AdminImmune[player]
            and (not Toggles.SilentAimTargetsOnly or State.SelectedSilentAim[player])
        if state and (not shouldApply or state.Root ~= root) then
            if state.Root.Parent then
                state.Root.Size = state.OriginalSize
                state.Root.CustomPhysicalProperties = state.OriginalPhysics
                state.Root.CanCollide = state.OriginalCollide
            end
            SilentAimState.Players[player] = nil
            state = nil
        end
        if not root or not shouldApply then return end
        if not state or state.Root ~= root then
            SilentAimState.Players[player] = { Root = root, OriginalSize = root.Size,
                OriginalPhysics = root.CustomPhysicalProperties, OriginalCollide = root.CanCollide }
        end
        local hb = Settings.SAIMHitbox
        if SilentAimState.Size ~= hb then
            SilentAimState.Size = hb
            SilentAimState.HitboxSize = Vector3.new(hb, hb, hb)
            SilentAimState.PhysicalProperties = PhysicalProperties.new(2.8/hb^3, 0.3, 0.5, 1, 1)
        end
        root.Size = SilentAimState.HitboxSize
        root.CustomPhysicalProperties = SilentAimState.PhysicalProperties
        root.CanCollide = false
    end

    local function RefreshSilentAim()
        for _, p in ipairs(Players:GetPlayers()) do ApplySilentAimPlayer(p) end
    end

    local function StartSilentAim()
        RunService.Heartbeat:Connect(function() if Toggles.SilentAim then RefreshSilentAim() end end)
        Players.PlayerAdded:Connect(function(p) task.delay(2, function() ApplySilentAimPlayer(p) end) end)
        Players.PlayerRemoving:Connect(function(p) SilentAimState.Players[p] = nil end)
        for _, p in ipairs(Players:GetPlayers()) do ApplySilentAimPlayer(p) end
    end

    StartAutoClicker()
    StartAura()
    StartToyAura()
    StartAimAssist()
    StartSilentAim()

    R.ClearACState = ClearACState
    R.RefreshSilentAim = RefreshSilentAim
    R.GetAimTarget = GetAimTarget

    R.RegisterCleanup(function()
        for p in pairs(ACCache) do ClearACState(p) end
        for toy, m in pairs(ToyAuraMovers) do
            m.Position:Destroy(); m.Orientation:Destroy(); m.Attachment:Destroy()
        end
    end)
end

-- =========================================================
-- PARTE 5 — ANTI-CHEATS
-- =========================================================
do
    local R = getgenv().Resonance
    local State, Toggles, Settings, Remotes = R.State, R.Toggles, R.Settings, R.Remotes
    local Players, LocalPlayer, RunService = R.Players, R.LocalPlayer, R.RunService
    local UserInputService, ContextActionService = R.UserInputService, R.ContextActionService
    local MyInventory, MapFolder, AlwaysHereFolder = R.MyInventory, R.MapFolder, R.AlwaysHereFolder
    local WaypointsFolder, SafePlatform = R.WaypointsFolder, R.SafePlatform
    local InPlotValue, InOwnedPlotValue, IsHeldValue, PlayerGui = R.InPlotValue, R.InOwnedPlotValue, R.IsHeldValue, R.PlayerGui
    local GetCharacter, ResetVelocity, Teleport = R.GetCharacter, R.ResetVelocity, R.Teleport
    local IsPartOwner, ToggleCollisions, RepositionLimbs = R.IsPartOwner, R.ToggleCollisions, R.RepositionLimbs
    local Grab, RNO, SNO, Ragdoll = R.Grab, R.RNO, R.SNO, R.Ragdoll
    local SpawnToy, DestroyToy, FindNicePart = R.SpawnToy, R.DestroyToy, R.FindNicePart
    local Notify, HeartbeatWait = R.Notify, R.HeartbeatWait
    local SetRuntimeConnection, SetRuntimeToggle = R.SetRuntimeConnection, R.SetRuntimeToggle

    -- ANTI-GRAB
    local function AntiGrab()
        if not Toggles.AntiGrab then return end
        if not IsHeldValue.Value then return end
        if State.States.AntiGrabActive then return end
        Remotes.Struggle:FireServer()
        local char, root, hum = GetCharacter()
        local torso = char and char:FindFirstChild("Torso")
        local neck = torso and torso:FindFirstChild("Neck")
        if not hum or not torso then return end
        hum.RequiresNeck = false; hum.AutoRotate = false
        ResetVelocity(root or torso)
        local pos = torso.Position
        local look = torso.CFrame.LookVector
        local moveDir = Vector3.new(look.X, 0, look.Z).Unit
        State.States.AntiGrabActive = true
        local agType = Settings.AGType
        local buggy = agType == "Escapes Anything, but buggy"
        local antiKill = agType == "Anti-Kill"
        local noRag = agType == "No Ragdoll"
        if buggy and R.ExtraEscape then task.spawn(R.ExtraEscape) end
        local lastStruggle, lastRag, buggyStart = tick(), 0, tick()
        local conn
        conn = RunService.RenderStepped:Connect(function(dt)
            local now = tick()
            if now - lastStruggle >= 0.0333 then Remotes.Struggle:FireServer(); lastStruggle = now end
            if root and not buggy and not noRag and now - lastRag >= 0.0333 then
                Remotes.RagdollRemote:FireServer(root, antiKill and 0.11 or 0); lastRag = now
            end
            if buggy and now - buggyStart > 2 then task.spawn(R.ExtraEscape); buggyStart = now end
            local md = hum.MoveDirection
            local sp = (Toggles.WalkSpeed_On and Settings.WalkSpeed > 16) and Settings.WalkSpeed or 16
            if md.Magnitude > 0 then pos += md * sp * dt end
            if (R.CurrentCamera.CFrame.Position - R.CurrentCamera.Focus.Position).Magnitude < 1 then
                md = R.CurrentCamera.CFrame.LookVector
            end
            local flat = Vector3.new(md.X, 0, md.Z)
            if flat.Magnitude > 0 then moveDir = moveDir:Lerp(flat.Unit, math.min(dt*12, 1)).Unit end
            ResetVelocity(root or torso)
            local holdCF = State.States.AntiGrabHoldPosition
            if holdCF then
                torso.CFrame = holdCF
                pos = holdCF.Position
                State.States.AntiGrabHoldPosition = nil
            else
                torso.CFrame = CFrame.lookAt(pos, pos + moveDir)
            end
            hum.Sit = antiKill
            if not neck or not neck.Enabled then
                ToggleCollisions(char, false)
                RepositionLimbs(char, true)
            end
            for _, t in ipairs(hum:GetPlayingAnimationTracks()) do
                if t.Animation.AnimationId == "rbxassetid://7047322890" then t:Stop() end
            end
            if root and root:FindFirstChild("Scream") then root.Scream.Playing = false end
            if not IsHeldValue.Value or not Toggles.AntiGrab then
                State.States.AntiGrabActive = false
                if antiKill then task.delay(0.1, function()
                    if not hum.SeatPart then hum.Sit = false; hum:ChangeState(Enum.HumanoidStateType.Running) end
                end) end
                hum.AutoRotate = true
                conn:Disconnect()
            end
        end)
    end
    IsHeldValue:GetPropertyChangedSignal("Value"):Connect(AntiGrab)

    -- GUCCI ANTI-GRAB
    local GucciState = { Current = nil, Running = false }
    local function GucciCleanup()
        if not GucciState.Current then return end
        local g = GucciState.Current
        GucciState.Current = nil
        for _, conn in ipairs(g.Connections or {}) do if conn.Connected then conn:Disconnect() end end
        if g.BodyPosition then g.BodyPosition:Destroy() end
        if g.Hum and g.Hum.Parent then
            g.Hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, g.OriginalJumping)
            if g.Hum.SeatPart == g.Seat or not g.Hum.SeatPart then g.Hum.Sit = false end
        end
        if g.Ragdoll and g.HRP and g.HRP.Parent then Remotes.RagdollRemote:FireServer(g.HRP, 0.15) end
        if g.Vehicle then
            State.ToyAuraReserved[g.Vehicle] = g.WasReserved
            if g.Type == "Train" then
                if g.Seat and g.Seat.Parent then
                    g.Seat.Transparency = g.SeatTransparency
                    g.Seat.CanCollide = g.SeatCanCollide
                end
            else DestroyToy(g.Vehicle) end
        end
    end

    local function GucciSitWait(seat, hum, char, startTime, seatWeldFlag, controlRemoved)
        while os.clock() - startTime < 0.75 and not seatWeldFlag do
            seat:Sit(hum); task.wait()
            if not GucciState.Current or not GucciState.Current.Vehicle.Parent then return false end
            if GucciState.Current.Char ~= char then return false end
        end
        hum.Sit = false
        if not seatWeldFlag then return false end
        if controlRemoved then return true end
        local ws = os.clock()
        while not controlRemoved and os.clock() - ws < 0.5 do task.wait() end
        return true
    end

    local function StartGucci()
        if GucciState.Running then return end
        GucciState.Running = true
        task.spawn(function()
            while Toggles.GucciAntiGrab do
                local char, root, hum = GetCharacter()
                local gucciType = Settings.GucciType
                local ragdolled = hum and hum:FindFirstChild("Ragdolled")
                if not (root and hum and hum.Health > 0 and ragdolled) or IsHeldValue.Value or ragdolled.Value then
                    GucciCleanup(); task.wait(); continue
                end
                if not GucciState.Current then
                    local vehicle, seat
                    if gucciType == "CreatureBlobman" then
                        vehicle = SpawnToy("CreatureBlobman", CFrame.new(100000, 500000, 0), 2, true)
                        seat = vehicle and vehicle:WaitForChild("VehicleSeat", 1.25)
                    elseif gucciType == "TractorGreen" then
                        vehicle = SpawnToy("TractorGreen", CFrame.new(100000, 500000, 0), 2, true)
                        seat = vehicle and vehicle:WaitForChild("VehicleSeat", 1.25)
                    end
                    if not seat or not vehicle then GucciCleanup(); task.wait(0.5); continue end
                    local sT, sC = seat.Transparency, seat.CanCollide
                    local wasRes = State.ToyAuraReserved[vehicle]
                    State.ToyAuraReserved[vehicle] = true
                    GucciState.Current = { Vehicle = vehicle, Seat = seat, Char = char, Type = gucciType,
                        Connections = {}, WasReserved = wasRes, SeatTransparency = sT, SeatCanCollide = sC }
                    local g = GucciState.Current
                    for _, part in pairs(vehicle:QueryDescendants("BasePart")) do
                        part.Transparency = 1; part.CanCollide = false
                    end
                    g.Hum = hum; g.HRP = root
                    g.OriginalJumping = hum:GetStateEnabled(Enum.HumanoidStateType.Jumping)
                    seat.Transparency = 1; seat.CanCollide = false; hum.Sit = false
                    local seatWeldFlag, controlRemoved = false, false
                    local sc = seat.ChildAdded:Connect(function(c)
                        if c.Name == "SeatWeld" then c.Enabled = false; c:Destroy(); seatWeldFlag = true end
                    end)
                    local cc = char.ChildAdded:Connect(function(c)
                        if c:IsA("LocalScript") and c.Name:lower():find("control") then
                            c.Enabled = false; c:Destroy(); controlRemoved = true
                        end
                    end)
                    table.insert(g.Connections, sc); table.insert(g.Connections, cc)
                    local ok = GucciSitWait(seat, hum, char, os.clock(), seatWeldFlag, controlRemoved)
                    if not ok then GucciCleanup(); continue end
                    hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                    local bp = Instance.new("BodyPosition")
                    bp.Name = "GucciBP"; bp.D = 200
                    bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    bp.Position = Vector3.new(math.random(-100000,100000), 100000, math.random(-100000,100000))
                    bp.Parent = root; g.BodyPosition = bp; vehicle.Name = "GucciRSC"
                end
                task.wait()
            end
            GucciCleanup(); GucciState.Running = false
        end)
    end

    function R.SetGucciAntiGrab(enabled)
        Toggles.GucciAntiGrab = enabled and true or false
        if not Toggles.GucciAntiGrab then GucciCleanup(); return end
        if not GucciState.Running then StartGucci() end
    end

    -- ANTI-KICK (SHURIKEN)
    local AntiKickShuriken
    local function FindPCLD()
        local s = os.clock() + 0.35
        repeat
            local p = State.PCLD and State.PCLD[LocalPlayer]
            if p and p.Parent and p.Position ~= Vector3.zero then return p end
            task.wait(0.05)
        until not Toggles.AntiKick or os.clock() >= s
    end

    local function UpdateAntiKick()
        if not Toggles.AntiKick then
            if AntiKickShuriken then DestroyToy(AntiKickShuriken); AntiKickShuriken = nil end
            return
        end
        local char, root, hum = GetCharacter()
        local hb = char and char:FindFirstChild("RagdollTouchedHitbox")
        if not char or not hum or hum.Health <= 0 or not hb then return end
        if InPlotValue.Value then
            while InPlotValue.Value and not InOwnedPlotValue.Value do task.wait() end
        end
        local already = false
        if AntiKickShuriken and AntiKickShuriken.Parent then
            local s = AntiKickShuriken:FindFirstChild("StickyPart")
            local w = s and s:FindFirstChild("StickyWeld")
            if w and w.Part1 == hb then already = true end
        end
        if already then return end
        if AntiKickShuriken then DestroyToy(AntiKickShuriken); AntiKickShuriken = nil end
        local pcld = FindPCLD()
        local base = pcld or root
        local sh = SpawnToy("NinjaShuriken", base.CFrame + Vector3.new(0,15,0), 3, true)
        if not sh then return end
        local s = sh:WaitForChild("StickyPart", 1.5)
        local w = s and s:WaitForChild("StickyWeld", 1.5)
        if not s or not w or not SNO(s) then DestroyToy(sh); return end
        AntiKickShuriken = sh; sh.Name = "ShurikenRSC"
        task.spawn(function()
            local t = s:WaitForChild("TouchInterest", 2.5)
            if t then t:Destroy() end
        end)
        Remotes.StickyPartEvent:FireServer(s, hb, CFrame.new(0,-0.3,0)*CFrame.Angles(math.pi/2,0,0))
        local cfg = State.AntiKickSettings
        local hl = sh:FindFirstChild("ShurHighlight")
        if not hl then
            hl = Instance.new("Highlight"); hl.Name = "ShurHighlight"
            hl.Adornee = sh; hl.Parent = sh
        end
        hl.Enabled = cfg.Highlight
        hl.FillColor = cfg.HighlightFill; hl.OutlineColor = cfg.HighlightOutl
        hl.FillTransparency = cfg.HighlightFT; hl.OutlineTransparency = cfg.HighlightOT
    end

    task.spawn(function() while task.wait(0.03) do UpdateAntiKick() end end)

    -- ANTI-KICK 2 (BREAK PCLD)
    task.spawn(function()
        while task.wait(0.2) do
            if not Toggles.AntiKick2 then task.wait(0.3); continue end
            local _, _, hum = GetCharacter()
            if not hum then continue end
            if not hum:GetAttribute("BrokenPCLD") or hum.Health <= 0 then
                if hum.Health > 0 then
                    task.spawn(function()
                        repeat hum.Health = 0; hum:ChangeState(Enum.HumanoidStateType.Dead); HeartbeatWait() until hum.Health <= 0 and hum:GetAttribute("BrokenPCLD")
                    end)
                end
                local nc = LocalPlayer.CharacterAdded:Wait()
                local nh = nc:WaitForChild("Humanoid", 5)
                if nh then
                    task.spawn(function()
                        repeat nh.Health = 0; nh:ChangeState(Enum.HumanoidStateType.Dead); HeartbeatWait() until nh.Health <= 0
                    end)
                    local nc2 = LocalPlayer.CharacterAdded:Wait()
                    local nh2 = nc2:WaitForChild("Humanoid", 5)
                    if nh2 then nh2:SetAttribute("BrokenPCLD", true); Notify("PCLD quebrado!", "PCLD Breaker") end
                end
            end
        end
    end)

    -- ANTI-EXPLOSION
    workspace.ChildAdded:Connect(function(child)
        if not Toggles.AntiExplosion then return end
        if not child:IsA("BasePart") or child.Name ~= "Part" then return end
        local char, root, hum = GetCharacter()
        if not root or not hum then return end
        if (child.Position - root.Position).Magnitude > 20 then return end
        root.Anchored = true; task.wait(0.02)
        if not hum.SeatPart then hum.Sit = false end
        for _, p in pairs(char:QueryDescendants("#RagdollLimbPart")) do p.CanCollide = false end
        ResetVelocity(root); root.Anchored = false
    end)

    -- ANTI-VOID
    task.spawn(function()
        while task.wait(0.03) do
            if not Toggles.AntiVoid then task.wait(0.3); continue end
            local _, root = GetCharacter()
            if not root then continue end
            local isVoid = root.Position.Y >= 10000 or root.Position.Y <= -500
            local nearSafe = (root.Position - SafePlatform.Position).Magnitude < 150
            if isVoid and not nearSafe then Teleport(root, CFrame.new(0, 15, 0)) end
        end
    end)

    -- ANTI-BLOBMAN
    task.spawn(function()
        local saved, fake
        while task.wait() do
            if not Toggles.AntiBlobman then
                if saved then if saved.Parent and GetCharacter() then saved.Parent = GetCharacter() end; saved = nil end
                if fake then if fake.Parent then fake:Destroy() end; fake = nil end
                task.wait(0.3); continue
            end
            local char, root, hum = GetCharacter()
            if not root or not hum then
                if saved then saved:Destroy(); saved = nil end
                if fake then fake:Destroy(); fake = nil end
            else
                if not (saved and saved.Parent) then
                    local ra = root:FindFirstChild("RootAttachment")
                    if ra then
                        task.wait(0.5)
                        saved = ra; saved.Parent = R.ReplicatedStorage
                        fake = Instance.new("BoolValue", root); fake.Name = "RootAttachment"
                    end
                end
                if root.Massless then root.Massless = false end
            end
        end
    end)

    -- ANTI-INPUT-LAG
    task.spawn(function()
        local heldToy, endGrabEvent
        while true do
            task.wait(Settings.InputLgDelay)
            if not Toggles.AntiInputLag then
                if heldToy then DestroyToy(heldToy); heldToy = nil end
                task.wait(0.3); continue
            end
            if not endGrabEvent or not endGrabEvent.Parent then endGrabEvent = R.DisableEndGrabEarly and R.DisableEndGrabEarly() end
            local char, root, hum = GetCharacter()
            if not heldToy or not heldToy.Parent then
                heldToy = SpawnToy(Settings.AntiInputType, CFrame.new(0, 1e20, 0), nil, true)
                if not heldToy then continue end
            end
            local hp = heldToy:WaitForChild("HoldPart", 2)
            local hr = hp and hp:WaitForChild("HoldItemRemoteFunction", 2)
            local dr = hr and hp:WaitForChild("DropItemRemoteFunction", 2)
            if heldToy.Name ~= Settings.AntiInputType then DestroyToy(heldToy) end
            pcall(function()
                if hp.RigidConstraint.Attachment1 ~= char["Left Arm"].LeftGripAttachment
                    and hp.RigidConstraint.Attachment1 ~= nil
                    and hp.RigidConstraint.Attachment1 ~= char["Right Arm"].RightGripAttachment then
                    DestroyToy(heldToy)
                end
            end)
            task.spawn(function()
                for _, p in pairs(heldToy:QueryDescendants("BasePart")) do
                    p.CanCollide = false
                    if p:IsA("MeshPart") or p.Name == "Part" then p.Transparency = Settings.AILTransparency end
                end
            end)
            if char and hum and hum.Health ~= 0 and hr and dr then
                task.spawn(function() dr:InvokeServer(heldToy, CFrame.new(0, 1e20, 0), Vector3.new()) end)
                task.spawn(function() hr:InvokeServer(heldToy, char) end)
            elseif not hr or not dr then DestroyToy(heldToy); heldToy = nil end
        end
    end)

    -- ANTI-BURN
    task.spawn(function()
        local ex = MapFolder:FindFirstChild("Hole")
        ex = ex and ex:FindFirstChild("PoisonSmallHole")
        ex = ex and ex:FindFirstChild("ExtinguishPart")
        if not ex then return end
        if ex:FindFirstChild("Tex") then ex.Tex:Destroy() end
        ex.Transparency = 1
        local function hook(character)
            local root = character:WaitForChild("HumanoidRootPart", 2)
            if not root then return end
            root.ChildAdded:Connect(function(child)
                if child.Name == "FireParticleEmitter" and Toggles.AntiBurn then
                    local saved = ex.CFrame
                    local light = root:FindFirstChild("FireLight")
                    if light then light:Destroy() end
                    child.Enabled = false
                    local ov = PlayerGui:FindFirstChild("ScreenOverlayGui")
                    ov = ov and ov:FindFirstChild("FireFade")
                    if ov then ov.Visible = false end
                    while child.Parent and root.Parent do ex.CFrame = root.CFrame; task.wait() end
                    ex.CFrame = saved
                end
            end)
        end
        LocalPlayer.CharacterAdded:Connect(hook)
        local c = LocalPlayer.Character
        if c then hook(c) end
    end)

    -- ANTI-STICKY
    task.spawn(function()
        while task.wait(0.1) do
            if not Toggles.AntiSticky then continue end
            local char = GetCharacter()
            if not char then continue end
            for _, p in pairs(char:QueryDescendants("BasePart")) do
                for _, c in pairs(p:GetConnectedParts()) do
                    if c.Name == "StickyPart" and not c:IsDescendantOf(MyInventory)
                        and not (c:IsDescendantOf(workspace.PlotItems) and not InOwnedPlotValue.Value) then
                        for _, ch in pairs(c:GetChildren()) do
                            if ch:IsA("TouchInterest") then ch:Destroy() end
                        end
                        local o = c.Parent and FindNicePart(c.Parent)
                        if o then Grab(o) end
                    end
                end
            end
        end
    end)

    -- ANTI-PAINT
    task.spawn(function()
        while task.wait(0.2) do
            if not Toggles.AntiPaint then continue end
            for _, p in pairs(workspace:QueryDescendants("BasePart#PaintPlayerPart")) do
                if p.CanTouch then p.CanTouch = false end
            end
        end
    end)

    -- ANTI-POISON
    function R.ApplyAntiPoison(enabled)
        local h = MapFolder:FindFirstChild("Hole")
        local b = h and h:FindFirstChild("PoisonBigHole")
        local s = h and h:FindFirstChild("PoisonSmallHole")
        for _, hole in ipairs({b, s}) do
            if hole then
                local po = hole:FindFirstChild("PoisonHurtPart")
                local pa = hole:FindFirstChild("PaintPlayerPart")
                if po then po.CanTouch = not enabled end
                if pa then pa.CanTouch = not enabled end
            end
        end
    end

    R.RegisterCleanup(function() GucciCleanup(); if AntiKickShuriken then DestroyToy(AntiKickShuriken) end end)
end

-- =========================================================
-- PARTE 6 — VISUAL
-- =========================================================
do
    local R = getgenv().Resonance
    local State, Toggles, Settings = R.State, R.Toggles, R.Settings
    local Players, LocalPlayer, RunService = R.Players, R.LocalPlayer, R.RunService
    local Lighting, UserInputService, CurrentCamera = R.Lighting, R.UserInputService, R.CurrentCamera
    local PlayerGui, ReplicatedStorage = R.PlayerGui, R.ReplicatedStorage
    local MyInventory, MapFolder, AlwaysHereFolder = R.MyInventory, R.MapFolder, R.AlwaysHereFolder
    local GetCharacter, IsPartOwner, SpawnToy, DestroyToy = R.GetCharacter, R.IsPartOwner, R.SpawnToy, R.DestroyToy
    local ResetVelocity, SNO, PivotTo = R.ResetVelocity, R.SNO, R.PivotTo
    local Notify = R.Notify

    local VisualGui = Instance.new("ScreenGui")
    VisualGui.Name = "RSC_Visuals"; VisualGui.ResetOnSpawn = false
    VisualGui.IgnoreGuiInset = true; VisualGui.Parent = PlayerGui

    local HighlightTemplate = Instance.new("Highlight")
    HighlightTemplate.Enabled = false
    HighlightTemplate.FillColor = Color3.fromRGB(255,0,0)
    HighlightTemplate.OutlineColor = Color3.fromRGB(255,255,255)
    HighlightTemplate.FillTransparency = 0
    HighlightTemplate.OutlineTransparency = 0
    HighlightTemplate.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    -- ESP PLAYER
    local PlayerESPObjects = setmetatable({}, { __mode = "k" })
    local function CreatePlayerESP(player)
        if player == LocalPlayer or PlayerESPObjects[player] then return end
        local char = player.Character
        if not char then return end
        local head = char:WaitForChild("Head", 5)
        if not head then return end
        local hl = HighlightTemplate:Clone(); hl.Adornee = char; hl.Parent = char
        local bb = Instance.new("BillboardGui"); bb.Enabled = false; bb.Adornee = head
        bb.Size = UDim2.fromOffset(200, 150); bb.AlwaysOnTop = true; bb.Parent = VisualGui
        local l = Instance.new("UIListLayout", bb); l.FillDirection = Enum.FillDirection.Vertical
        l.HorizontalAlignment = Enum.HorizontalAlignment.Center; l.VerticalAlignment = Enum.VerticalAlignment.Bottom
        local icon = Instance.new("ImageLabel", bb); icon.BackgroundTransparency = 1
        icon.Size = UDim2.fromOffset(35,35); icon.ScaleType = Enum.ScaleType.Crop; icon.Image = ""
        local lbl = Instance.new("TextLabel", bb); lbl.BackgroundTransparency = 1
        lbl.Size = UDim2.new(1,0,0,0); lbl.AutomaticSize = Enum.AutomaticSize.Y
        lbl.TextStrokeTransparency = 0; lbl.TextXAlignment = Enum.TextXAlignment.Center
        lbl.TextYAlignment = Enum.TextYAlignment.Top
        lbl.Text = player.DisplayName .. " (@" .. player.Name .. ")"
        PlayerESPObjects[player] = { Character = char, Highlight = hl, Billboard = bb, Icon = icon, Label = lbl }
        task.spawn(function()
            local ok, img = pcall(function()
                return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size48x48)
            end)
            if ok and img and icon.Parent then icon.Image = img end
        end)
        char.AncestryChanged:Connect(function(_, parent)
            if not parent and PlayerESPObjects[player] then
                PlayerESPObjects[player].Highlight:Destroy()
                PlayerESPObjects[player].Billboard:Destroy()
                PlayerESPObjects[player] = nil
            end
        end)
    end

    local function UpdatePlayerESP()
        local cfg = State.ESPConfig.Player
        for player, d in pairs(PlayerESPObjects) do
            if not (d.Character.Parent and d.Highlight.Parent and d.Billboard.Parent) then
                PlayerESPObjects[player] = nil; continue
            end
            d.Highlight.Enabled = Toggles.PlayerESP and cfg.HighlightEnabled
            d.Highlight.FillColor = cfg.FillColor; d.Highlight.OutlineColor = cfg.OutlineColor
            d.Highlight.FillTransparency = cfg.FillTransparency
            d.Highlight.OutlineTransparency = cfg.OutlineTransparency
            d.Billboard.Enabled = Toggles.PlayerESP and cfg.NameEnabled
            d.Billboard.StudsOffset = Vector3.new(0, cfg.NameYOffset, 0)
            d.Label.TextSize = cfg.NameSize; d.Label.TextColor3 = cfg.NameColor
            d.Label.TextTransparency = cfg.NameTransparency
            d.Label.TextStrokeColor3 = cfg.NameOutlineColor
            d.Label.TextStrokeTransparency = cfg.NameOutlineTransparency
            d.Icon.Size = UDim2.fromOffset(cfg.NameIconSize, cfg.NameIconSize)
            d.Icon.Visible = cfg.NameShowIcon and d.Icon.Image ~= ""
        end
    end

    -- STICKY ESP
    local StickyESPObjects = setmetatable({}, { __mode = "k" })
    local function CreateStickyESP(stickyPart)
        if not stickyPart or not stickyPart.Parent or StickyESPObjects[stickyPart] then return end
        local cfg = State.ESPConfig.Sticky
        local box = Instance.new("BoxHandleAdornment")
        box.Adornee = stickyPart; box.Size = stickyPart.Size
        box.AlwaysOnTop = true; box.ZIndex = 1; box.Color3 = cfg.FillColor
        box.Transparency = cfg.FillTransparency; box.Parent = VisualGui
        StickyESPObjects[stickyPart] = box
        stickyPart.AncestryChanged:Connect(function(_, parent)
            if not parent and StickyESPObjects[stickyPart] then
                StickyESPObjects[stickyPart]:Destroy()
                StickyESPObjects[stickyPart] = nil
            end
        end)
    end

    -- BLACKHOLE ESP
    local BlackholeESPObjects = setmetatable({}, { __mode = "k" })
    local function CreateBlackholeESP(bh)
        if BlackholeESPObjects[bh] then return end
        local hole = bh:WaitForChild("Hole", 1.5)
        if not hole then return end
        local cfg = State.ESPConfig.Blackhole
        local hl = HighlightTemplate:Clone(); hl.Name = "BH_Highlight"
        hl.Adornee = hole; hl.Parent = hole
        local bb = Instance.new("BillboardGui"); bb.Name = "BH_Billboard"
        bb.Enabled = false; bb.Adornee = hole
        bb.Size = UDim2.fromOffset(220, 60); bb.AlwaysOnTop = true
        bb.StudsOffset = Vector3.new(0, 5, 0); bb.Parent = VisualGui
        local lbl = Instance.new("TextLabel", bb); lbl.BackgroundTransparency = 1
        lbl.Size = UDim2.fromScale(1,1); lbl.TextStrokeTransparency = 0
        lbl.TextXAlignment = Enum.TextXAlignment.Center
        lbl.Text = "Kicked: ???"
        BlackholeESPObjects[bh] = { Highlight = hl, Billboard = bb, Label = lbl }
        bh.AncestryChanged:Connect(function(_, parent)
            if not parent and BlackholeESPObjects[bh] then
                BlackholeESPObjects[bh].Highlight:Destroy()
                BlackholeESPObjects[bh].Billboard:Destroy()
                BlackholeESPObjects[bh] = nil
            end
        end)
    end

    local function UpdateBlackholeESP()
        local cfg = State.ESPConfig.Blackhole
        for bh, d in pairs(BlackholeESPObjects) do
            if not bh.Parent then
                d.Highlight:Destroy(); d.Billboard:Destroy()
                BlackholeESPObjects[bh] = nil
            else
                d.Highlight.Enabled = Toggles.BlackholeESP
                d.Highlight.FillColor = cfg.FillColor; d.Highlight.OutlineColor = cfg.OutlineColor
                d.Highlight.FillTransparency = cfg.FillTransparency
                d.Highlight.OutlineTransparency = cfg.OutlineTransparency
                d.Billboard.Enabled = Toggles.BlackholeESP and cfg.NameEnabled
            end
        end
    end

    -- CHINA HAT
    local ChinaHatObj
    local function ClearChinaHat() if ChinaHatObj then ChinaHatObj:Destroy(); ChinaHatObj = nil end end
    local function UpdateChinaHat()
        if not ChinaHatObj or not ChinaHatObj.Parent then return end
        ChinaHatObj.Material = Toggles.ForcefieldChar and Enum.Material.ForceField or Enum.Material.Neon
        ChinaHatObj.Color = Toggles.ForcefieldChar and Settings.ForcefieldColor or Settings.ChinaHatColor
        ChinaHatObj.Transparency = Toggles.ForcefieldChar and 0 or 0.75
    end
    local function CreateChinaHat(character)
        local char = character or LocalPlayer.Character
        local head = char and char:WaitForChild("Head", 5)
        if not head or not Toggles.ChinaHat then return end
        ClearChinaHat()
        local hat = Instance.new("MeshPart")
        hat.Name = "RSC_ChinaHat"; hat.MeshId = "rbxassetid://1778999"
        hat.Size = Vector3.new(3, 0.7, 3); hat.Transparency = 0.75
        hat.CanCollide = false; hat.CanTouch = false; hat.CanQuery = false
        hat.Massless = true; hat.CastShadow = false; hat.DoubleSided = true
        hat.CFrame = head.CFrame * CFrame.new(0, 1, 0)
        hat.Parent = CurrentCamera
        local w = Instance.new("WeldConstraint", hat); w.Part0 = hat; w.Part1 = head
        ChinaHatObj = hat; UpdateChinaHat()
    end
    LocalPlayer.CharacterAdded:Connect(function(c) if Toggles.ChinaHat then task.defer(CreateChinaHat, c) end end)
    function R.SetChinaHat(enabled)
        Toggles.ChinaHat = enabled
        if enabled then CreateChinaHat(LocalPlayer.Character) else ClearChinaHat() end
    end
    R.UpdateChinaHat = UpdateChinaHat

    -- CROSSHAIR
    local CrosshairGui, CrosshairImage, HiddenCrosshairs = nil, nil, {}
    local function UpdateCustomCrosshair()
        local enabled = Toggles.CustomCrosshair and type(Settings.CustomCrosshairImage) == "string" and Settings.CustomCrosshairImage ~= ""
        if not enabled then
            if CrosshairGui then CrosshairGui:Destroy(); CrosshairGui = nil end
            for gg, we in pairs(HiddenCrosshairs) do if gg.Parent then gg.Enabled = we end; HiddenCrosshairs[gg] = nil end
            return
        end
        if not (CrosshairGui and CrosshairGui.Parent) then
            CrosshairGui = Instance.new("ScreenGui"); CrosshairGui.Name = "RSC_Crosshair"
            CrosshairGui.IgnoreGuiInset = true; CrosshairGui.ResetOnSpawn = false
            CrosshairGui.DisplayOrder = 100; CrosshairGui.Parent = PlayerGui
            CrosshairImage = Instance.new("ImageLabel"); CrosshairImage.Name = "Crosshair"
            CrosshairImage.AnchorPoint = Vector2.new(0.5,0.5)
            CrosshairImage.Position = UDim2.fromScale(0.5,0.5)
            CrosshairImage.BackgroundTransparency = 1; CrosshairImage.ScaleType = Enum.ScaleType.Fit
            CrosshairImage.Parent = CrosshairGui
        end
        CrosshairImage.Image = Settings.CustomCrosshairImage
        CrosshairImage.ImageColor3 = Settings.CustomCrosshairColor
        CrosshairImage.Size = UDim2.fromOffset(Settings.CustomCrosshairSize, Settings.CustomCrosshairSize)
        local gc = PlayerGui:FindFirstChild("Crosshairs")
        if gc and gc:IsA("ScreenGui") then
            if HiddenCrosshairs[gc] == nil then HiddenCrosshairs[gc] = gc.Enabled end
            gc.Enabled = false
        end
    end
    R.UpdateCustomCrosshair = UpdateCustomCrosshair
    function R.SetCustomCrosshair(v) Toggles.CustomCrosshair = v; UpdateCustomCrosshair() end

    -- SHADERS
    local ShaderState = { Saved = nil, Effects = {} }
    local function ClearShaderEffects()
        for _, e in pairs(ShaderState.Effects) do e:Destroy() end
        ShaderState.Effects = {}
    end
    local function ApplyShaders()
        ClearShaderEffects()
        if not Toggles.Shaders then
            if ShaderState.Saved then
                for k, v in pairs(ShaderState.Saved) do pcall(function() Lighting[k] = v end) end
                ShaderState.Saved = nil
            end
            return
        end
        if not ShaderState.Saved then
            ShaderState.Saved = { Ambient = Lighting.Ambient, Brightness = Lighting.Brightness,
                ColorShift_Bottom = Lighting.ColorShift_Bottom, ColorShift_Top = Lighting.ColorShift_Top,
                ExposureCompensation = Lighting.ExposureCompensation, FogColor = Lighting.FogColor,
                FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
                OutdoorAmbient = Lighting.OutdoorAmbient, ShadowSoftness = Lighting.ShadowSoftness }
        end
        Lighting.Brightness = 2.14
        Lighting.ColorShift_Bottom = Color3.fromRGB(11,0,20)
        Lighting.ColorShift_Top = Color3.fromRGB(240,127,14)
        Lighting.OutdoorAmbient = Color3.fromRGB(34,0,49)
        Lighting.FogColor = Color3.fromRGB(94,76,106)
        Lighting.FogEnd = 1000; Lighting.FogStart = 0
        Lighting.ExposureCompensation = 0.24
        Lighting.ShadowSoftness = 0
        Lighting.Ambient = Color3.fromRGB(59,33,27)
        local effects = {
            {Class = "BloomEffect", Props = {Intensity = 0.1, Threshold = 0, Size = 100}},
            {Class = "BlurEffect", Props = {Size = 2}},
            {Class = "ColorCorrectionEffect", Props = {Saturation = 0.05, TintColor = Color3.fromRGB(255,224,219)}},
            {Class = "SunRaysEffect", Props = {Intensity = 0.05}},
        }
        for _, data in ipairs(effects) do
            local fx = Instance.new(data.Class); fx.Name = "RSC_" .. data.Class
            fx:SetAttribute("RSC", true)
            for k, v in pairs(data.Props) do fx[k] = v end
            fx.Parent = Lighting; ShaderState.Effects[data.Class] = fx
        end
    end
    R.ApplyShaders = ApplyShaders
    function R.SetShaders(v) Toggles.Shaders = v; ApplyShaders() end

    -- CHARACTER HIGHLIGHT
    local CharHL = setmetatable({}, { __mode = "k" })
    local function ApplyCharHL(part)
        if not part:IsA("BasePart") or CharHL[part] or not Toggles.ForcefieldChar then return end
        CharHL[part] = { Material = part.Material, Color = part.Color }
        part.Material = Enum.Material.ForceField; part.Color = Settings.ForcefieldColor
    end
    local function ClearCharHL()
        for part, o in pairs(CharHL) do
            if part.Parent then part.Material = o.Material; part.Color = o.Color end
            CharHL[part] = nil
        end
    end
    function R.SetCharacterHighlight(enabled)
        Toggles.ForcefieldChar = enabled
        if not enabled then ClearCharHL(); return end
        local char = LocalPlayer.Character
        if not char then return end
        for _, p in pairs(char:QueryDescendants("BasePart")) do ApplyCharHL(p) end
    end
    LocalPlayer.CharacterAdded:Connect(function(c)
        if Toggles.ForcefieldChar then
            task.wait(0.5)
            for _, p in pairs(c:QueryDescendants("BasePart")) do ApplyCharHL(p) end
        end
    end)

    -- CAMERA NOCLIP
    function R.SetCameraNoclip(enabled)
        Toggles.CameraNoclip = enabled
        pcall(function()
            LocalPlayer.DevCameraOcclusionMode = enabled and Enum.DevCameraOcclusionMode.Invisicam or Enum.DevCameraOcclusionMode.Zoom
        end)
    end

    -- COCONUT FORMS
    local CoconutState = { Models = {}, Generation = 0, Spawning = false, Offsets = {} }
    local function GetOffsets()
        local form = State.CoconutForms; local out = {}
        form.WingStart = nil; form.CapeStart = nil
        for _, n in ipairs(form.Order) do
            if form.Selected[n] then
                if n == "Boobs" then
                    out[#out+1] = CFrame.new(-0.6, 0.5, -0.9); out[#out+1] = CFrame.new(0.6, 0.5, -0.9)
                elseif n == "Ass" then
                    out[#out+1] = CFrame.new(-0.55, -1, 0.75); out[#out+1] = CFrame.new(0.55, -1, 0.75)
                elseif n == "Penis" then
                    for i = 1, form.ShaftLength do out[#out+1] = CFrame.new(0, -1.2, -0.8 - i * form.ShaftSpacing) end
                elseif n == "Wings" then
                    form.WingStart = #out + 1
                    for i = 1, 12 do out[#out+1] = CFrame.identity end
                end
            end
        end
        return out
    end

    local function SpawnCoconutForms()
        if not Toggles.CoconutForms or CoconutState.Spawning then return end
        CoconutState.Spawning = true; local gen = CoconutState.Generation
        task.spawn(function()
            CoconutState.Offsets = GetOffsets()
            while Toggles.CoconutForms and gen == CoconutState.Generation and #CoconutState.Models < #CoconutState.Offsets do
                local toy = SpawnToy("FoodCoconut", nil, 1, true)
                local sp = toy and toy:WaitForChild("SoundPart", 0.5)
                if sp and SNO(sp) then
                    for _, p in pairs(toy:QueryDescendants("BasePart")) do
                        p.CanCollide = false; p.CanQuery = false; p.CanTouch = false
                        p.LocalTransparencyModifier = State.CoconutForms.Transparency
                    end
                    table.insert(CoconutState.Models, { Toy = toy, Root = sp })
                else DestroyToy(toy); break end
            end
            CoconutState.Spawning = false
        end)
    end

    local function UpdateCoconutForms()
        if not Toggles.CoconutForms then
            for i = #CoconutState.Models, 1, -1 do
                DestroyToy(CoconutState.Models[i].Toy); table.remove(CoconutState.Models, i)
            end
            return
        end
        local char = GetCharacter()
        local torso = char and char:FindFirstChild("Torso")
        if not torso then return end
        for i, d in ipairs(CoconutState.Models) do
            if d.Toy.Parent and d.Root.Parent and IsPartOwner(d.Root) then
                local off = CoconutState.Offsets[i]
                if off then
                    d.Root.CFrame = torso.CFrame * off
                    ResetVelocity(d.Root)
                end
            end
        end
        if #CoconutState.Models < #CoconutState.Offsets then SpawnCoconutForms() end
    end

    function R.SetCoconutForms(enabled)
        Toggles.CoconutForms = enabled
        CoconutState.Generation = CoconutState.Generation + 1
        if enabled then SpawnCoconutForms() end
    end

    -- INICIA
    for _, p in ipairs(Players:GetPlayers()) do if p ~= LocalPlayer then CreatePlayerESP(p) end end
    Players.PlayerAdded:Connect(function(p)
        if Toggles.PlayerESP then p.CharacterAdded:Connect(function() task.wait(1); CreatePlayerESP(p) end) end
    end)
    workspace.DescendantAdded:Connect(function(obj)
        if obj:IsA("BasePart") and obj.Name == "StickyPart" and Toggles.StickyESP then CreateStickyESP(obj) end
    end)
    workspace.ChildAdded:Connect(function(child)
        if child.Name == "BlackHoleKick" then task.spawn(function() CreateBlackholeESP(child) end) end
    end)
    RunService.Heartbeat:Connect(UpdatePlayerESP)
    RunService.Heartbeat:Connect(UpdateBlackholeESP)
    RunService.Heartbeat:Connect(UpdateCoconutForms)

    R.CreatePlayerESP = CreatePlayerESP
    R.CreateStickyESP = CreateStickyESP
    R.CreateBlackholeESP = CreateBlackholeESP
    R.VisualGui = VisualGui

    R.RegisterCleanup(function()
        if VisualGui then VisualGui:Destroy() end
        ClearChinaHat(); ClearShaderEffects(); ClearCharHL()
        if CrosshairGui then CrosshairGui:Destroy() end
    end)
end

-- =========================================================
-- PARTE 7 — SERVER HOP, REJOIN, WHITELIST, IMMUNITY, LISTS
-- =========================================================
do
    local R = getgenv().Resonance
    local State, Toggles, Settings = R.State, R.Toggles, R.Settings
    local Players, LocalPlayer = R.Players, R.LocalPlayer
    local HttpService, TeleportService = R.HttpService, R.TeleportService
    local GuiService, ReplicatedStorage = R.GuiService, R.ReplicatedStorage
    local Notify, NotifyEvent = R.Notify, R.NotifyEvent
    local HeartbeatWait, GetCharacter = R.HeartbeatWait, R.GetCharacter
    local SNO, RNO, ResetVelocity = R.SNO, R.RNO, R.ResetVelocity
    local PLACE_ID = 6961824067

    -- QUEUE TELEPORT
    local function GetQueueFn()
        return queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)
    end

    local function QueueTeleport(antiLag, reload)
        local q = GetQueueFn()
        if type(q) ~= "function" then
            if reload then Notify("Executor não suporta queue_on_teleport") end
            return false
        end
        local src = string.format([[
repeat task.wait() until game:IsLoaded()
local player = game:GetService("Players").LocalPlayer
if not player then return end
local scripts = player:WaitForChild("PlayerScripts", 15)
if scripts then
    for _, name in ipairs({"CharacterAndBeamMove", "StickyPartsTouchDetection"}) do
        local item = scripts:WaitForChild(name, 10)
        if item then item.Enabled = not %s end
    end
end
]], tostring(antiLag == true))
        local ok, err = pcall(q, src)
        if not ok then Notify("Erro ao enfileirar teleport: " .. tostring(err)) end
        return ok
    end
    R.QueueTeleport = QueueTeleport

    -- REJOIN
    local function Rejoin(antiLag, reload)
        local jobId = game.JobId
        if not jobId or jobId == "" then Notify("Job ID não encontrado!"); return end
        QueueTeleport(antiLag, reload)
        if #Players:GetPlayers() <= 1 then
            LocalPlayer:Kick("\nRejoining...")
            task.wait()
            TeleportService:Teleport(PLACE_ID, LocalPlayer)
        else
            TeleportService:TeleportToPlaceInstance(PLACE_ID, jobId, LocalPlayer)
        end
    end
    R.Rejoin = Rejoin

    -- SERVER HOP
    local SH = {
        Busy = false, Token = 0, AutoToken = 0, Pending = nil,
        Retrying = false, Cancelled = false, Rejected = {},
        LastFetchError = nil, Notification = nil,
        CachePath = "ResonanceSH_" .. tostring(PLACE_ID) .. ".json",
    }

    local function LoadCache()
        if not readfile or not isfile then return {}, 0, false end
        if not isfile(SH.CachePath) then return {}, 0, false end
        local ok, data = pcall(function() return HttpService:JSONDecode(readfile(SH.CachePath)) end)
        if not ok or typeof(data) ~= "table" or data.PlaceId ~= PLACE_ID or data.Schema ~= 4 then
            return {}, 0, false
        end
        local servers = {}
        for _, s in ipairs(data.Servers or {}) do
            if s.Id and s.Id ~= game.JobId then
                table.insert(servers, { Id = s.Id, Playing = tonumber(s.Playing) or 0, MaxPlayers = tonumber(s.MaxPlayers) or 100 })
            end
        end
        local age = os.time() - (tonumber(data.CachedAt) or 0)
        return servers, data.CachedAt or 0, (age >= 0 and age <= 120)
    end

    local function SaveCache(servers)
        if not writefile then return false end
        return pcall(function()
            writefile(SH.CachePath, HttpService:JSONEncode({
                Schema = 4, PlaceId = PLACE_ID, CachedAt = os.time(), Servers = servers,
            }))
        end)
    end

    local function FetchPage(cursor)
        local url = "https://games.roblox.com/v1/games/" .. PLACE_ID .. "/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true"
        if cursor and cursor ~= "" then url = url .. "&cursor=" .. HttpService:UrlEncode(cursor) end
        local ok, body = pcall(game.HttpGet, game, url, true)
        if not ok or not body then return nil end
        local ok2, data = pcall(HttpService.JSONDecode, HttpService, body)
        if not ok2 or typeof(data) ~= "table" or typeof(data.data) ~= "table" then return nil end
        local servers = {}
        for _, s in ipairs(data.data) do
            if s.id and s.id ~= game.JobId and tonumber(s.playing) and tonumber(s.maxPlayers) then
                table.insert(servers, { Id = s.id, Playing = tonumber(s.playing), MaxPlayers = tonumber(s.maxPlayers) })
            end
        end
        return servers, data.nextPageCursor
    end

    local function Filter(s)
        if s.Id == game.JobId or SH.Rejected[s.Id] then return false end
        if s.Playing < Settings.ServerHopMinPlayers then return false end
        if s.Playing > Settings.ServerHopMaxPlayers then return false end
        if not Toggles.ServerHopIncludeFull and s.Playing >= s.MaxPlayers then return false end
        return true
    end

    local function Select(servers)
        if #servers == 0 then return nil end
        local mode = Settings.ServerHopSort
        if mode == "Random" or mode == "Closest Datacenter" then return servers[math.random(1, #servers)] end
        table.sort(servers, function(a, b)
            if mode == "Lowest Players" then return a.Playing < b.Playing end
            if mode == "Highest Players" then return a.Playing > b.Playing end
            return a.Playing < b.Playing
        end)
        return servers[1]
    end

    local SHButton
    local function UpdateSHButton()
        if not SHButton then return end
        local busy = SH.Busy or SH.Pending or SH.Retrying
        SHButton.DoubleClick = not busy
        SHButton:SetText(busy and "Cancelar Server Hop" or "Server-hop")
    end

    local function CancelSH()
        local wasPending = SH.Pending ~= nil
        SH.Token = SH.Token + 1
        SH.AutoToken = SH.AutoToken + 1
        SH.Busy = false; SH.Pending = nil; SH.Retrying = false; SH.Cancelled = true
        if SH.Notification then SH.Notification:Destroy(); SH.Notification = nil end
        UpdateSHButton()
        if wasPending then Notify("Server-hop cancelado.") end
        if Toggles.AutoServerHop then R.ScheduleAutoSH() end
    end

    local function RetryFull()
        if SH.Cancelled then return false end
        local p = SH.Pending
        if not p then return SH.Retrying end
        SH.Pending = nil; SH.Rejected[p.ServerId] = true
        SH.Busy = false; SH.Retrying = true
        local tok = SH.Token
        UpdateSHButton(); Notify("Servidor cheio; tentando outro.")
        task.delay(1, function()
            if tok ~= SH.Token then return end
            SH.Retrying = false
            R.ServerHop(p.AntiLag, p.RestartScript)
        end)
        return true
    end

    local function DoSH(antiLag, reload)
        if SH.Busy or SH.Pending or SH.Retrying then Notify("Server-hop em andamento."); return false end
        SH.Token = SH.Token + 1
        local tok = SH.Token
        local function valid() return tok == SH.Token end
        SH.Busy = true; SH.Cancelled = false; UpdateSHButton()
        SH.Notification = Notify("Tentando server-hop...", "Resonance")

        local ok, err = pcall(function()
            local cached, _, cvalid = LoadCache()
            local servers = cvalid and cached or {}
            local chosen

            if cvalid then
                local f = {}
                for _, s in ipairs(servers) do if Filter(s) then table.insert(f, s) end end
                chosen = Select(f)
            end

            if not chosen then
                servers = {}
                local cursor = ""
                for i = 1, 10 do
                    if not valid() then return end
                    local page, nc = FetchPage(cursor)
                    if not page then break end
                    for _, s in ipairs(page) do table.insert(servers, s) end
                    if not nc or nc == "" then break end
                    cursor = nc; task.wait(1)
                end
                SaveCache(servers)
                local f = {}
                for _, s in ipairs(servers) do if Filter(s) then table.insert(f, s) end end
                chosen = Select(f)
            end

            if not chosen then Notify("Nenhum servidor adequado."); return false end

            QueueTeleport(antiLag, reload)
            SH.Pending = { ServerId = chosen.Id, AntiLag = antiLag, RestartScript = reload }
            local ok2 = pcall(TeleportService.TeleportToPlaceInstance, TeleportService, PLACE_ID, chosen.Id, LocalPlayer)
            if not ok2 then
                SH.Pending = nil
                Notify("Falha no teleport.")
            end
        end)

        if not valid() then return false end
        SH.Busy = false
        if SH.Notification then SH.Notification:Destroy(); SH.Notification = nil end
        if not ok then SH.Pending = nil; Notify("Erro no server hop: " .. tostring(err)) end
        UpdateSHButton()
        return ok
    end

    function R.ScheduleAutoSH(delay)
        SH.AutoToken = SH.AutoToken + 1
        local tok = SH.AutoToken
        if not Toggles.AutoServerHop then return end
        task.delay(delay or Settings.AutoServerHopTime, function()
            if tok ~= SH.AutoToken or not Toggles.AutoServerHop then return end
            if not DoSH(Toggles.RejoinWithAntiLag ~= false, Toggles.RejoinWithScript) then
                if tok == SH.AutoToken and Toggles.AutoServerHop then
                    R.ScheduleAutoSH(math.min(15, Settings.AutoServerHopTime))
                end
            end
        end)
    end

    TeleportService.TeleportInitFailed:Connect(function(_, result, msg, _, data)
        if SH.Cancelled then return end
        if SH.Busy and not SH.Pending then return end
        if SH.Pending and data and data.ServerInstanceId ~= "" and data.ServerInstanceId ~= SH.Pending.ServerId then return end
        local full = result == Enum.TeleportResult.GameFull or tostring(msg):lower():find("full", 1, true)
        if full then
            if RetryFull() then return end
        else
            SH.Pending = nil
        end
        UpdateSHButton()
        if Toggles.AutoServerHop then R.ScheduleAutoSH(10) end
    end)

    R.ServerHop = DoSH
    R.CancelServerHop = CancelSH
    R.UpdateServerHopButton = function(btn) if btn then SHButton = btn end; UpdateSHButton() end

    -- AUTO REJOIN
    local function IsTerminal()
        local ok, err = pcall(GuiService.GetErrorCode, GuiService)
        if not ok then ok, err = pcall(GuiService.GetErrorType, GuiService); if not ok then return false end end
        local v = typeof(err) == "EnumItem" and err.Value or tonumber(err)
        if not v then return false end
        return v >= Enum.ConnectionError.DisconnectErrors.Value and v < Enum.ConnectionError.PlacelaunchErrors.Value
    end

    GuiService.ErrorMessageChanged:Connect(function(msg)
        local l = tostring(msg):lower()
        if l:find("server is full", 1, true) or l:find("game is full", 1, true) then
            if RetryFull() then return end
        end
        if Toggles.AutoRejoin and not State.AutoRejoinBusy and IsTerminal() then
            State.AutoRejoinBusy = true
            Rejoin(Toggles.RejoinWithAntiLag ~= false, Toggles.RejoinWithScript)
        end
    end)

    -- WHITELIST
    local FRCache = {}
    local function AutoWhitelist(p)
        if p == LocalPlayer or p.Parent ~= Players or not Toggles.AutoWhitelistFriends then return end
        if State.AdminImmune[p] then return end
        local ok, isFriend = pcall(LocalPlayer.IsFriendsWith, LocalPlayer, p.UserId)
        if not ok then return end
        local alr = State.Whitelisted[p] == true
        if isFriend and not alr then State.Whitelisted[p] = true; FRCache[p.UserId] = true
        elseif not isFriend and alr and FRCache[p.UserId] then State.Whitelisted[p] = nil; FRCache[p.UserId] = nil end
    end
    Players.PlayerAdded:Connect(function(p)
        if Toggles.AutoWhitelistFriends then task.wait(1); AutoWhitelist(p) end
    end)
    R.AutoWhitelistFriend = AutoWhitelist

    -- IMMUNITY
    local ImmState = setmetatable({}, { __mode = "k" })
    local function Restore(p)
        local s = ImmState[p]; if not s then return end
        local root = s.Root
        if root and root.Parent and SNO(root, 0.4) then
            for i = 1, 3 do
                if root.Parent then root.CFrame = s.CFrame; R.ResetVelocity(root); task.wait() end
            end
            R.RNO(root)
        end
        s.Restoring = false
    end
    task.spawn(function()
        while task.wait() do
            if State.States.Unloading then break end
            if not (Toggles.ImmunityAntiGrab or Toggles.ImmunityAntiExplosion) then
                table.clear(ImmState); task.wait(0.2); continue
            end
            for p in pairs(State.ImmunePlayers) do
                if p and p.Parent then
                    local char, root, hum = GetCharacter(p)
                    if root and hum and hum.Health > 0 then
                        local s = ImmState[p]
                        if not s then s = { Root = root, CFrame = root.CFrame }; ImmState[p] = s end
                        local head = char and char:FindFirstChild("Head")
                        local po = head and head:FindFirstChild("PartOwner")
                        local ov = po and po.Value or ""
                        local inP = p:FindFirstChild("InPlot")
                        if not inP or inP.Value then continue end
                        if ov ~= "" then
                            if ov ~= LocalPlayer.Name and not s.Held and Toggles.ImmunityAntiGrab then s.Held = true; Restore(p) end
                        elseif s.Held then
                            s.Held = false; s.LockUntil = os.clock() + 0.35; Restore(p)
                        elseif os.clock() >= (s.LockUntil or 0) and not s.Restoring then
                            s.CFrame = root.CFrame
                        end
                    end
                end
            end
        end
    end)

    -- FORMAT PLAYER
    local function FormatPlayer(p, newline)
        if not p then return "???" end
        if p == LocalPlayer then return "You" end
        local sep = newline and "\n" or ""
        return p.DisplayName .. sep .. " (@" .. p.Name .. ")"
    end
    R.FormatPlayer = function(x)
        local p = type(x) == "string" and Players:FindFirstChild(x) or x
        return FormatPlayer(p)
    end

    -- PLAYER DROPDOWN
    function R.CreatePlayerDropdown(group, name, list, single)
        local dd = group:AddDropdown(name .. "Dropdown", {
            SpecialType = "Player",
            Default = nil, ExcludeLocalPlayer = true,
            Multi = not single, AllowNull = true, Searchable = true,
            Text = name,
            FormatListValue = function(p) return FormatPlayer(p) end,
            FormatDisplayValue = function(p) return FormatPlayer(p) end,
            EnablePlayerImages = true,
            Callback = function(sel)
                table.clear(list)
                if single then
                    if sel and not State.AdminImmune[sel] then list[sel] = true end
                else
                    for p, v in pairs(sel) do if not State.AdminImmune[p] then list[p] = v end end
                end
            end,
        })
        return dd
    end

    -- HISTÓRICO DE PLAYERS
    local PrevDropdowns = {}
    Players.PlayerRemoving:Connect(function(p)
        if State.States.Unloading or not State.PlayerDropdowns then return end
        local affected = {}
        for _, dd in ipairs(State.PlayerDropdowns) do
            if dd.Selected and dd.Selected[p] then
                dd.Selected[p] = nil; dd.Values[p] = nil; table.insert(affected, dd)
            end
        end
        if #affected > 0 then
            NotifyEvent("Player Left", { leftPlayer = FormatPlayer(p), listCount = #affected }, "Player Left")
            PrevDropdowns[p.UserId] = affected
        end
    end)
    Players.PlayerAdded:Connect(function(p)
        local list = PrevDropdowns[p.UserId]; if not list then return end
        PrevDropdowns[p.UserId] = nil
        for _, dd in ipairs(list) do
            if not table.find(dd.Dropdown.Values, p) then dd.Dropdown:AddValues({ p }) end
            if not dd.Multi then
                dd.Dropdown:SetValue(p)
                table.clear(dd.Values); dd.Values[p] = true
                table.clear(dd.Selected); dd.Selected[p] = true
            else
                local ns = {}; for k, v in pairs(dd.Selected) do ns[k] = v end
                ns[p] = true; dd.Dropdown:SetValue(ns)
                table.clear(dd.Values)
                for k, v in pairs(ns) do dd.Values[k] = v end
                dd.Selected[p] = true
            end
        end
        NotifyEvent("Player Rejoined", { rejoinedPlayer = FormatPlayer(p), listCount = #list }, "Player Rejoined")
    end)

    R.RegisterCleanup(function()
        SH.Cancelled = true
        if SH.Notification then SH.Notification:Destroy(); SH.Notification = nil end
    end)
end

-- =========================================================
-- PARTE 8 — OBSIDIAN LIBRARY + UI COMPLETA
-- =========================================================
-- =========================================================
-- PARTE 8 — OBSIDIAN LIBRARY + UI COMPLETA
-- =========================================================
local R = getgenv().Resonance
local State, Toggles, Settings = R.State, R.Toggles, R.Settings

local libraryURL = "https://raw.githubusercontent.com/deividcomsono/Obsidian/fb0b7b22604664ab94bea7c67e2a14ab1a47ec27/"

-- Função segura para evitar erro de sintaxe caso o GitHub esteja bloqueado
local function SafeLoad(url)
    local ok, res = pcall(function() return game:HttpGet(url) end)
    if not ok or type(res) ~= "string" or res == "" then return nil end
    local ok2, fn = pcall(loadstring, res)
    if not ok2 or not fn then return nil end
    return fn
end

local fnL = SafeLoad(libraryURL .. "Library.lua")
local fnT = SafeLoad(libraryURL .. "addons/ThemeManager.lua")
local fnS = SafeLoad(libraryURL .. "addons/SaveManager.lua")

local lib = fnL and fnL()
local libTheme = fnT and fnT()
local libSave = fnS and fnS()

if not lib then
    R.Notify("Falha ao carregar Obsidian! Use VPN.")
    getgenv().ResonanceRunning = false
    return
end
getgenv().ResonanceLib = lib
R.Lib = lib

local Window = lib:CreateWindow({
    Title = "<b>Resonance</b>",
    Footer = "<b>Project Resonance v2.9 | FTAP</b>",
    ToggleKeybind = Enum.KeyCode.RightShift,
    Center = true, AutoShow = true, Icon = 79685990879972,
    IconSize = UDim2.fromOffset(32, 32), CornerRadius = 6, Compact = true,
})
R.Window = Window

-- Helpers de UI
local function T(group, flag, name, default, tip, risky)
    local t = group:AddToggle(flag, { Text = name, Default = default == true,
        Tooltip = tip, Risky = risky,
        Callback = function(v) Toggles[flag] = v; R.SetRuntimeToggle(flag, v) end })
    return t
end
local function KT(group, flag, key, name, defaultKey, mode)
    local t = T(group, flag, name, false)
    t:AddKeyPicker(key, { Text = name, Default = defaultKey, Mode = mode or "Toggle", NoUI = false, SyncToggleState = true })
    return t
end
local function S(group, flag, name, def, min, max, suf, rnd, cb)
    return group:AddSlider(flag, { Text = name, Default = def, Min = min, Max = max,
        Suffix = suf or "", Rounding = rnd or 0,
        Callback = function(v) Settings[flag] = v; if cb then cb(v) end end })
end
local function D(group, flag, name, vals, def, multi, cb)
    return group:AddDropdown(flag, { Text = name, Values = vals, Default = def,
        Multi = multi or false, AllowNull = true, Searchable = true,
        Callback = function(v) Settings[flag] = v; if cb then cb(v) end end })
end
local function B(group, name, cb, opts)
    opts = opts or {}
    return group:AddButton({ Text = name, Func = cb, DoubleClick = opts.dc or false,
        Risky = opts.risky, Tooltip = opts.tip, DisabledTooltip = opts.dis, Disabled = opts.disabled })
end

-- HOME
local HomeTab = Window:AddTab("<b>Home</b>", "house", "Perfil e estatísticas")
local HG = HomeTab:AddLeftGroupbox("Greetings", "chess-queen")
HG:AddLabel({ Text = "Bem-vindo ao <b><font color=\"#fffb00\">Resonance</font></b>", DoesWrap = true })
HG:AddDivider()
HG:AddLabel({ Text = "Versão: <b>v2.9</b>", DoesWrap = true })
local HR = HomeTab:AddRightGroupbox("Statistics", "chart-no-axes-combined")
local TimeL = HR:AddLabel({ Text = "Hora: --:--", DoesWrap = true })
local TogL = HR:AddLabel({ Text = "Toggles: 0", DoesWrap = true })
local UpL = HR:AddLabel({ Text = "Uptime: 0s", DoesWrap = true })
task.spawn(function()
    while task.wait(1) do
        if not TimeL then break end
        local c = 0; for _, v in pairs(Toggles) do if v then c = c + 1 end end
        TimeL:SetText("Hora: <b>" .. os.date("%H:%M") .. "</b>")
        TogL:SetText("Toggles: <b>" .. c .. "</b>")
        UpL:SetText("Uptime: <b>" .. math.floor(tick() - (getgenv().LoadStartTime or tick())) .. "s</b>")
    end
end)

local SG = HomeTab:AddRightGroupbox("Script", "scroll")
B(SG, "Unload Script", function() if lib and lib.Unload then lib:Unload() end end, { dc = true })
B(SG, "Rejoin", function() R.Rejoin(Toggles.RejoinWithAntiLag ~= false, Toggles.RejoinWithScript) end, { dc = true })
local SHBtn = SG:AddButton({ Text = "Server-hop", Func = function()
    if State.ServerHopBusy then R.CancelServerHop() else task.defer(R.ServerHop, Toggles.RejoinWithAntiLag ~= false, Toggles.RejoinWithScript) end
end, DoubleClick = true })
if R.UpdateServerHopButton then R.UpdateServerHopButton(SHBtn) end

SG:AddDivider("Options")
T(SG, "AutoRejoin", "Auto Rejoin", false)
T(SG, "RejoinWithAntiLag", "Join com Anti-Lag", true)
T(SG, "RejoinWithScript", "Join com Script", false)
SG:AddDivider("Server-Hop")
D(SG, "ServerHopRegion", "Região", {"Automatic","EU","North America","South America","Asia","Oceania"}, "Automatic")
D(SG, "ServerHopSort", "Ordem", {"Closest Datacenter","Lowest Players","Highest Players","Random"}, "Closest Datacenter")
S(SG, "ServerHopMinPlayers", "Min Players", 0, 0, 50)
S(SG, "ServerHopMaxPlayers", "Max Players", 50, 0, 50)
S(SG, "AutoServerHopTime", "Auto em", 30, 1, 360, "s")
T(SG, "AutoServerHop", "Auto Server-Hop", false)

-- PLAYER
local PlayerTab = Window:AddTab("<b>Player</b>", "person-standing", "Coisas suas")
local VG = PlayerTab:AddLeftGroupbox("Values", "user")
S(VG, "WalkSpeed", "Walk Speed", 16, 5, 1000)
S(VG, "JumpPower", "Jump Power", 24, 24, 1000)
S(VG, "FlightSpeed", "Flight Speed", 1, 1, 20)
S(VG, "SpinSpeed", "Spin Speed", 15, 5, 1000)

local CG = PlayerTab:AddLeftGroupbox("Character", "badge")
KT(CG, "Flight", "FlightKey", "Flight", nil)
KT(CG, "WalkSpeed_On", "WSKey", "Walkspeed", nil)
KT(CG, "JumpPower_On", "JPKey", "Jump Power", nil)
KT(CG, "Noclip", "NCKey", "Noclip", nil)
KT(CG, "InfJump", "IJKey", "Inf Jump", nil)

local TG = PlayerTab:AddRightGroupbox("Teleporting", "house")
local tpLocs = {}
for _, c in ipairs(R.WaypointsFolder:GetChildren()) do
    if c.Name ~= "CharacterWaypoint" then table.insert(tpLocs, c.Name) end
end
table.insert(tpLocs, "SpawnLocation")
D(TG, "TeleportLocation", "Local", tpLocs, tpLocs[1])
T(TG, "LoopTPToLoc", "Loop TP to Location", false)

-- COMBAT
local CombatTab = Window:AddTab("<b>Combat</b>", "hand", "Linha, Grabs, Auras")
local LG = CombatTab:AddRightGroupbox("Line", "spline")
S(LG, "IncreaseLineDistance", "Extend Speed", 1, 1, 15)
T(LG, "MoreLineExtend", "Extend Line", false)
S(LG, "SuperStrength", "Strength", 400, 300, 5000)
T(LG, "SuperStrength_On", "Super Strength", false)

local LagTab = CombatTab:AddRightTabbox("Server Lag")
local LT = LagTab:AddTab("Lines", "spline")
KT(LT, "LagServer", "LineLagKey", "Line-Lag Server", nil)
S(LT, "LagLines", "Força", 11, 1, 11)
T(LT, "CrazyLineToggle", "Crazy Line", false)

local GG = CombatTab:AddLeftGroupbox("Grabs", "hand-grab")
GG:AddDropdown("GrabsDropdown", { Text = "Ações", Multi = true, AllowNull = true, Searchable = true,
    Values = {"Invisible","Kill","Void","Kick","Spin","Fling","Teleport to Spawn","Unstick","Ragdoll","Massless","Infinite","Noclip"},
    Callback = function(v) State.Grabs = v end })
T(GG, "Grab", "Ativar Grabs", false)

local AG = CombatTab:AddLeftGroupbox("Auras", "salad")
AG:AddDropdown("AurasDropdown", { Text = "Auras", Multi = true, AllowNull = true, Searchable = true,
    Values = {"Kill","Void","Fling","Sky","Delete Limbs","Teleport to Spawn","Grab","Unstick","Ragdoll"},
    Callback = function(v) State.Auras = v end })
S(AG, "AuraDistance", "Distância", 25, 5, 31)
T(AG, "Aura", "Ativar Auras", false)
T(AG, "ExcludeTarget", "Excluir Alvos", true)

-- INVINCIBILITY
local InvTab = Window:AddTab("<b>Invincibility</b>", "shield", "Anti-cheats")
local AG2 = InvTab:AddLeftGroupbox("Antis", "brick-wall-shield")
T(AG2, "AntiGrab", "Anti Grab", false)
AG2:AddToggle("GucciAntiGrab", { Text = "[GUCCI] Anti Grab", Default = false,
    Callback = function(v) R.SetGucciAntiGrab(v) end
}):AddKeyPicker("GucciKey", { Text = "Gucci", Mode = "Toggle", NoUI = false, SyncToggleState = true })
T(AG2, "AntiBlobman", "Anti Blobman", false)
T(AG2, "AntiInputLag", "Anti Net Own", false)
T(AG2, "AntiExplosion", "Anti Explosion", false)
T(AG2, "AntiBurn", "Anti Burn", false)
T(AG2, "AntiVoid", "Anti Void", false)
T(AG2, "AntiKick", "Anti Kick", false)
T(AG2, "AntiKick2", "[Break PCLD] Anti Kick", false)
T(AG2, "AntiSticky", "Anti Sticky", false)
T(AG2, "AntiSnowball", "Anti Snowball", false)
T(AG2, "AntiBanana", "Anti Banana", false)
T(AG2, "AntiPaint", "Anti Paint", false)
T(AG2, "AutoReset", "Auto Reset", true)

local MG = InvTab:AddRightGroupbox("Misc", "bolt")
T(MG, "DestroyVoid", "Disable Void", true)
T(MG, "WaterWalk", "Water Walk", false)
T(MG, "DeleteBarriers", "Noclip Barrier", false)

local CG2 = InvTab:AddLeftGroupbox("Counter-attack", "airplay")
D(CG2, "CounterMethod", "Ação", {"Grab","Kill","Void","Delete Limbs","Fling","Teleport to Spawn"}, "Kill")
T(CG2, "CounterAttack", "Counter Attack", false)

local CF = InvTab:AddRightGroupbox("Config", "settings")
S(CF, "AntiLagSens", "Anti-Lag Sens", 3, 1, 20, "FPS")
T(CF, "AutoLeave", "Auto Leave", true)
D(CF, "AGType", "Anti-Grab Type", {"Normal","No Ragdoll","Anti-Kill","Escapes Anything, but buggy"}, "Normal")
D(CF, "GucciType", "Gucci Type", {"CreatureBlobman","TractorGreen"}, "CreatureBlobman")
D(CF, "AntiInputType", "Anti Net Type", {"FoodHamburger","FoodBanana","CupMugBrown"}, "FoodHamburger")
S(CF, "InputLgDelay", "Grab Delay", 0.05, 0, 0.3, "s", 2)

-- TARGET
local TargetTab = Window:AddTab("<b>Target</b>", "crosshair", "Alvos")
local TG2 = TargetTab:AddLeftGroupbox("Target", "circle-user-round")
R.CreatePlayerDropdown(TG2, "Target", State.SelectedPlayers, false)
T(TG2, "LoopApplyMethodT", "Loop Method (Selected)", false)
T(TG2, "LoopApplyMethodTServer", "Loop Method (Server)", false)
B(TG2, "Apply (Selected)", function()
    for _, p in ipairs(R.GetTargets(false, State.SelectedPlayers)) do
        task.spawn(function() R.ProcessPlayer(p, false, false, false) end)
    end
end)
B(TG2, "Apply (Server)", function()
    for _, p in ipairs(R.GetTargets(true)) do
        task.spawn(function() R.ProcessPlayer(p, false, true, false) end)
    end
end)

local TCF = TargetTab:AddRightGroupbox("Settings", "apple")
TCF:AddDropdown("MethodSettingsTargets", { Text = "Métodos", Multi = true, AllowNull = true,
    Values = {"Kick","Void","Kill","Bring","Destroy Food","Remove Gucci","Delete Seatables"},
    Callback = function(v) State.TargetMethods = {}; for k in pairs(v) do State.TargetMethods[k] = true end end })
D(TCF, "NKDelayMode", "Kick Delay", {"Normal","Faster but worse"}, "Normal")
T(TCF, "RagdollInNK", "Loop Ragdoll", true)
T(TCF, "DeleteShurInNK", "Remove Anti-Kick", true)
S(TCF, "NKOffset", "Kick Height", 15, 0, 28)

-- BLOBMAN
local BlobTab = Window:AddTab("<b>Blobman</b>", "venetian-mask", "Blobman")
local BL = BlobTab:AddLeftGroupbox("Target", "circle-user-round")
R.CreatePlayerDropdown(BL, "Blobman", State.SelectedPlayersBlob, false)
T(BL, "LoopApplyMethod", "Loop Blobman (Sel)", false)
T(BL, "LoopApplyMethodServer", "Loop Blobman (Srv)", false)
B(BL, "Apply Blobman (Selected)", function()
    for _, p in ipairs(R.GetTargets(false, State.SelectedPlayersBlob)) do
        task.spawn(function() R.ProcessPlayer(p, false, false, true) end)
    end
end)
B(BL, "Apply Blobman (Server)", function()
    for _, p in ipairs(R.GetTargets(true)) do
        task.spawn(function() R.ProcessPlayer(p, false, true, true) end)
    end
end)
local BS = BlobTab:AddRightGroupbox("Settings", "settings")
T(BS, "AutoSeatBlobman", "Auto Sit", false)
T(BS, "FreezeBlobman", "Freeze", false)
D(BS, "BlobMethod", "Método", {"Kick","Kill","Bring","Lock","Follow"}, "Kick")

-- TOYS
local ToysTab = Window:AddTab("<b>Toys</b>", "shapes", "Toys")
local BarG = ToysTab:AddRightGroupbox("Barrier", "circle-slash")
T(BarG, "BreakBarrierT", "Disable Barrier", false)
local EfG = ToysTab:AddRightGroupbox("Effects", "flask-conical")
R.CreatePlayerDropdown(EfG, "ToyEffect", State.SelectedPlayersEffect or {}, false)
EfG:AddDropdown("MethodSettingsTEf", { Text = "Efeitos", Multi = true, AllowNull = true,
    Values = {"Oven","Microwave","Campfire","Banana","Delete Limbs","Fling"},
    Callback = function(v) State.ToyEffects = v end })
B(EfG, "Apply Effects", function()
    for _, p in ipairs(R.GetTargets(false, State.SelectedPlayersEffect)) do
        task.spawn(function() R.ProcessToyEffects(p, false, false) end)
    end
end)

local AnG = ToysTab:AddLeftGroupbox("Anchor System", "anchor")
B(AnG, "Release All", function() if R.ClearAnchors then R.ClearAnchors() end end)

local ExG = ToysTab:AddRightGroupbox("Explosions", "bomb")
R.CreatePlayerDropdown(ExG, "Explosions", State.SelectedPlayersExp or {}, false)
D(ExG, "ExplosionMethod", "Tipo", {"BombMissile","BombDarkMatter","BombBalloon","BallSnowball"}, "BombMissile")
S(ExG, "MissilesToFire", "Mísseis", 1, 1, 17)
T(ExG, "AutoExplodeTarget", "Auto Explode", false)

-- VISUAL
local VisTab = Window:AddTab("<b>Visual</b>", "eye", "Visual")
local VS = VisTab:AddLeftGroupbox("ESP", "toggle-right")
T(VS, "PlayerESP", "Player ESP", false)
T(VS, "StickyESP", "Sticky ESP", false)
T(VS, "BlackholeESP", "Blackhole ESP", false)
local CamG = VisTab:AddRightGroupbox("Camera", "camera")
T(CamG, "CameraNoclip", "Camera Noclip", false)
S(CamG, "FOV", "FOV", 70, 30, 120, nil, 0, function(v) R.SetFOV(v, false) end)
local GraG = VisTab:AddRightGroupbox("Graphics", "file-image")
T(GraG, "Shaders", "Shaders", false)
T(GraG, "BoostFPS", "Boost FPS", false)
local ChrG = VisTab:AddRightGroupbox("Character", "person-standing")
T(ChrG, "ForcefieldChar", "Highlight Character", false)
ChrG:AddToggle("ChinaHat", { Text = "China Hat", Default = false, Callback = function(v) R.SetChinaHat(v) end })

-- AUTO-CLICKER
local ACTab = Window:AddTab("<b>Auto-Clicker</b>", "mouse-pointer-click", "Figure")
local ACL = ACTab:AddLeftGroupbox("Target", "user")
R.CreatePlayerDropdown(ACL, "AutoClicker", State.SelectedPlayersAC, false)
T(ACL, "AutoClicker", "Ativar AutoClicker", false)
S(ACL, "AutoClickerTransparency", "Transp. Alvo", 0, 0, 1, nil, 2)
S(ACL, "ACX", "X", 0, -10, 10, nil, 1, function(v) Settings.AutoClickerOffset = CFrame.new(v, Settings.AutoClickerOffset.Y, Settings.AutoClickerOffset.Z) end)
S(ACL, "ACY", "Y", 0, -5, 20, nil, 1, function(v) Settings.AutoClickerOffset = CFrame.new(Settings.AutoClickerOffset.X, v, Settings.AutoClickerOffset.Z) end)
S(ACL, "ACZ", "Z", -5, -10, 10, nil, 1, function(v) Settings.AutoClickerOffset = CFrame.new(Settings.AutoClickerOffset.X, Settings.AutoClickerOffset.Y, v) end)

-- MISC
local MiscTab = Window:AddTab("<b>Misc</b>", "funnel", "Misc")
local AutoG = MiscTab:AddLeftGroupbox("Auto", "bot")
T(AutoG, "AutoHouse", "Auto-House", false)
T(AutoG, "AutoSlot", "Auto-Slots", false)
local AimG = MiscTab:AddRightGroupbox("Aim Assist", "crosshair")
AimG:AddToggle("AimbotEnabled", { Text = "Aimbot", Default = false,
    Callback = function(v) State.AimSettings.AimbotEnabled = v end })
AimG:AddToggle("AlwaysOnAB", { Text = "Always On", Default = false,
    Callback = function(v) State.AimSettings.AlwaysOn = v end })
D(AimG, "AimTargetPart", "Parte", {"Head","Torso"}, "Head", false, function(v) State.AimSettings.TargetPart = v end)
S(AimG, "AimSmoothness", "Suavidade", 0.15, 0, 1, nil, 2, function(v) State.AimSettings.Smoothness = v end)
local TrigG = MiscTab:AddLeftGroupbox("Triggerbot", "mouse-left")
TrigG:AddToggle("TriggerbotEnabled", { Text = "Triggerbot", Default = false,
    Callback = function(v) State.AimSettings.TriggerbotEnabled = v end })
S(TrigG, "TriggerDelay", "Delay", 0.05, 0, 1, "s", 2, function(v) State.AimSettings.TriggerDelay = v end)
local SilG = MiscTab:AddRightGroupbox("Silent Aim", "crosshair")
SilG:AddToggle("SilentAim", { Text = "Silent Aim", Default = false,
    Callback = function(v) Toggles.SilentAim = v; R.RefreshSilentAim and R.RefreshSilentAim() end })
S(SilG, "SAIMHitbox", "Hitbox", 10, 1, 30, nil, 0, function() R.RefreshSilentAim and R.RefreshSilentAim() end)

-- LISTS
local ListsTab = Window:AddTab("<b>Lists</b>", "scroll-text", "Whitelist / Immunity")
local WLG = ListsTab:AddLeftGroupbox("Whitelist", "shield-check")
R.CreatePlayerDropdown(WLG, "Whitelist", State.Whitelisted, false)
T(WLG, "AutoWhitelistFriends", "Auto Whitelist Friends", false)
T(WLG, "WhitelistedBypass", "Toggle Whitelist", false)
local IMG = ListsTab:AddRightGroupbox("Immunity", "shield-user")
R.CreatePlayerDropdown(IMG, "Immunity", State.ImmunePlayers, false)
T(IMG, "ImmunityAntiGrab", "Anti-Grab", false)
T(IMG, "ImmunityAntiKick", "Anti-Kick", false)
T(IMG, "ImmunityAntiExplosion", "Anti-Explosion", false)

-- SETTINGS
local SettingsTab = Window:AddTab("<b>Settings</b>", "settings", "Configurações")
local MenuG = SettingsTab:AddLeftGroupbox("Menu", "wrench")
MenuG:AddLabel("Keybind"):AddKeyPicker("MenuKey", { Text = "Menu Key", Mode = "Toggle", Default = "RightShift", NoUI = false })
local NetG = SettingsTab:AddRightGroupbox("Network", "radio-tower")
T(NetG, "PositionPrediction", "Position Prediction", false)
T(NetG, "DirectGrab", "Direct Grab CFrame", false)

-- THEME + SAVE
if libTheme and libSave then
    libTheme:SetLibrary(lib); libTheme:SetFolder("Resonance")
    libSave:SetLibrary(lib); libSave:SetFolder("Resonance/FTAP")
    libSave:BuildConfigSection(SettingsTab); libSave:LoadAutoloadConfig()
    libTheme:SetDefaultTheme({ BackgroundColor = Color3.fromRGB(15,15,15), MainColor = Color3.fromRGB(25,25,25),
        AccentColor = Color3.fromRGB(255,255,0), OutlineColor = Color3.fromRGB(70,70,70),
        FontColor = Color3.fromRGB(255,255,255), FontFace = "Code" })
    task.spawn(function() pcall(function() libTheme:ApplyToTab(SettingsTab) end) end)
end

R.RegisterCleanup(function() pcall(function() lib:Unload() end) end)