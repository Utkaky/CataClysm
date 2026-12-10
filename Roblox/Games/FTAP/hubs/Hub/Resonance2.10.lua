loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
local requireModule, reloadPath, registerCleanup = ...
local libraryBaseURL = "https://raw.githubusercontent.com/Utkaky/idk/refs/heads/main/Obsidian/"
local cloneref = cloneref or clonereference or function(value) return value end
local gethui = gethui or get_hidden_gui or function() return game:GetService("CoreGui") end
do
	local StarterGui, systemNotify, unloaded, uiLib, themeService, configService, options, toggles, Players, Lighting
	local UserInputService, ReplicatedStorage, RunService, PhysicsService, HttpService, terrain, map, alwaysHereTweenedObjects, localPlayer, currentCamera
	local fieldOfView, cFrame, mouse, toysFolder, value18, parent, screenGui, part2, textButton, part3
	local zoomOverlay, noticeSoundId, noticeVolume, sharedState, notify, featureState, configValues, methodQueue, remotes
	local api, waitAtLeast, charRegistry, blobApi, window, tabPages

	do
		local placeId, now2, scriptKey, fallenPartsDestroyHeight, TextChatService, ContextActionService, GuiService, Stats2, Debris, TeleportService
		local jobId, playerGui, isHeld, inPlot, inOwnedPlot, rbxGeneral, value20, highlight, value21

		do
			local train, value22, selectionBox, particleEmitter

			do
				local bodyVelocity, bodyGyro, value23

				do
					local text5, TweenService, VirtualInputManager, waypoints, tween

					do
						do
							do
								repeat
									task.wait()
								until game:IsLoaded()

								copyright = "Copyright (c) 2026 Project Resonance. All rights reserved."

								StarterGui = game:GetService("StarterGui")

								systemNotify = function(arg, arg2, arg3)
									StarterGui:SetCore("SendNotification", {
										Title = arg or "Resonance",
										Text = arg2 or "Notification",
										Duration = arg3 or 5,
										Icon = "rbxassetid://79685990879972",
									})
								end

								placeId = game.PlaceId
								if placeId ~= 6961824067 then
									systemNotify("Resonance", "This game is not supported; couldn't start the script", 3)
									return
								end

								if getgenv().ResonanceRunning then
									systemNotify("Resonance", "You can't execute the script two times! Unload if you want to restart the script.", 3)
									return
								end
								getgenv().ResonanceRunning = true

								if not getgenv().LoadTime then
									getgenv().LoadTime = tick()
								end

								now2 = tick()
								text5 = "3b71c54a13dfe058e74520a6a802a820c0e9f1cb821b5900a9473111bb622c7e"
								scriptKey = nil
								unloaded = false
								fallenPartsDestroyHeight = (0/0)

								do
									local value24 = string.gsub([[

    _____________________ _________________ __________  _____    _______________________________
    \______   \_   _____//   _____/\_____  \\______   \/  _  \  /   _____/\__    ___/\_   _____/
     |       _/|    __)_ \_____  \  /   |   \|     ___/  /_\  \ \_____  \   |    |    |    __)_
     |    |   \|        \/        \/    |    \    |  /    |    \/        \  |    |    |        \
     |____|_  /_______  /_______  /\_______  /____|  \____|__  /_______  /  |____|   /_______  /
            \/        \/        \/         \/                \/        \/                    \/   ver

    ]], "ver", "v2.10")

									warn(value24)
								end
							end

							getgenv().ResonanceOriginalFallenHeight = workspace.FallenPartsDestroyHeight
                            pcall(function() workspace.FallenPartsDestroyHeight = fallenPartsDestroyHeight end)

                        if registerCleanup then
                            registerCleanup(function()
                                unloaded = true
                                if uiLib then pcall(uiLib.Unload, uiLib) end
                                if screenGui then pcall(screenGui.Destroy, screenGui) end
                                pcall(function() workspace.FallenPartsDestroyHeight = getgenv().ResonanceOriginalFallenHeight end)
                            end)
                        end
                        uiLib = loadstring(game:HttpGet(libraryBaseURL .. "Library.lua"))()
                        themeService = loadstring(game:HttpGet(libraryBaseURL .. "addons/ThemeManager.lua"))()
                        configService = loadstring(game:HttpGet(libraryBaseURL .. "addons/SaveManager.lua"))()

						end

						if not configService then
							systemNotify("Resonance", "Failed to load the UI Library! GitHub might be down/blocked by your ISP. Try using a VPN!", 5)
							getgenv().ResonanceRunning = false
							return
						end

						options = uiLib.Options
						toggles = uiLib.Toggles
						Players = game:GetService("Players")
						Lighting = game:GetService("Lighting")
						UserInputService = game:GetService("UserInputService")
						ReplicatedStorage = game:GetService("ReplicatedStorage")
						RunService = game:GetService("RunService")
						TextChatService = game:GetService("TextChatService")
						PhysicsService = game:GetService("PhysicsService")
						ContextActionService = game:GetService("ContextActionService")
						GuiService = game:GetService("GuiService")
						Stats2 = game:GetService("Stats")
						Debris = game:GetService("Debris")
						TweenService = game:GetService("TweenService")

						do
							local CoreGui = game:GetService("CoreGui")
							VirtualInputManager = game:GetService("VirtualInputManager")
							TeleportService = game:GetService("TeleportService")
							HttpService = game:GetService("HttpService")
							terrain = workspace.Terrain
							map = workspace:WaitForChild("Map")
							alwaysHereTweenedObjects = map:WaitForChild("AlwaysHereTweenedObjects")
							train = alwaysHereTweenedObjects:WaitForChild("Train")
							waypoints = workspace:WaitForChild("Waypoints")
							jobId = game.JobId
							localPlayer = Players.LocalPlayer
							currentCamera = workspace.CurrentCamera
							fieldOfView = currentCamera.FieldOfView
							tween = nil
							cFrame = nil
							mouse = localPlayer:GetMouse()
							toysFolder = workspace:WaitForChild(localPlayer.Name .. "SpawnedInToys")
							playerGui = localPlayer:WaitForChild("PlayerGui")
							isHeld = localPlayer:WaitForChild("IsHeld")
							inPlot = localPlayer:WaitForChild("InPlot")
							inOwnedPlot = localPlayer:WaitForChild("InOwnedPlot")
							local robloxPromptGui = CoreGui:WaitForChild("RobloxPromptGui", 1)

							if robloxPromptGui then
								robloxPromptGui:WaitForChild("promptOverlay", 1)
							end
						end
					end

					local remoteEvent

					do
						do
							local channels = TextChatService:FindFirstChild("TextChannels")
                        rbxGeneral = channels and channels:FindFirstChild("RBXGeneral")
							value20 = nil
							value18 = nil
							remoteEvent = nil
							value22 = nil
							parent = nil
							CFrame.new((0/0), (0/0), (0/0))
							Vector3.new((0/0), (0/0), (0/0))
							screenGui = Instance.new("ScreenGui")
							screenGui.Name = "RSC"
							screenGui.ResetOnSpawn = false
							screenGui.IgnoreGuiInset = true
							screenGui.Parent = gethui()
							highlight = Instance.new("Highlight")
							highlight.Enabled = false
							highlight.FillColor = Color3.fromRGB(255, 0, 0)
							highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
							highlight.FillTransparency = 0
							highlight.OutlineTransparency = 0
							highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							selectionBox = Instance.new("SelectionBox")
							selectionBox.LineThickness = 0.04
							selectionBox.Transparency = 0
							selectionBox.SurfaceTransparency = 0.5
							selectionBox.Color3 = Color3.new(0, 0, 0)
							selectionBox.Visible = false
							part2 = Instance.new("Part")
							part2.Name = "partcieslyes"
							part2.Transparency = 1
							part2.CanCollide = false
							part2.CanQuery = false
							part2.CanTouch = false
							part2.Anchored = true
							part2.Parent = workspace
							particleEmitter = Instance.new("ParticleEmitter")
							particleEmitter.Enabled = false
							particleEmitter.Parent = part2
							particleEmitter.Shape = Enum.ParticleEmitterShape.Box
							particleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
							particleEmitter.LightEmission = 0
							particleEmitter.LightInfluence = 0
							particleEmitter.ZOffset = 0
							textButton = Instance.new("TextButton")
							textButton.BackgroundTransparency = 1
							textButton.Modal = false
							textButton.Size = UDim2.fromScale(0, 0)
							textButton.AnchorPoint = Vector2.zero
							textButton.Text = ""
							textButton.ZIndex = -999
							textButton.Parent = Instance.new("ScreenGui", localPlayer.PlayerGui)
							part3 = Instance.new("Part")
							part3.Name = "Safe Platform"
							part3.Size = Vector3.new(250, 5, 250)

							do
								local random = math.random
								part3.Position = Vector3.new(math.random(-25000, 25000), -500, random(-25000, 25000))
							end
						end

						part3.Anchored = true
						part3.CanCollide = true
						part3.Material = Enum.Material.Neon
						part3.Parent = workspace
						zoomOverlay = { Gui = Instance.new("ScreenGui") }
						zoomOverlay.Gui.Name = "FOV"
						zoomOverlay.Gui.IgnoreGuiInset = true
						zoomOverlay.Gui.Parent = screenGui
						zoomOverlay.Frame = Instance.new("Frame")
						zoomOverlay.Frame.Name = "Circle"
						zoomOverlay.Frame.BackgroundColor3 = Color3.new(1, 1, 1)
						zoomOverlay.Frame.BackgroundTransparency = 1
						zoomOverlay.Frame.BorderSizePixel = 0
						zoomOverlay.Frame.Visible = false
						zoomOverlay.Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
						zoomOverlay.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
						zoomOverlay.Frame.Parent = zoomOverlay.Gui
						zoomOverlay.Stroke = Instance.new("UIStroke")
						zoomOverlay.Stroke.Color = Color3.new(1, 1, 1)
						zoomOverlay.Stroke.Thickness = 1
						zoomOverlay.Stroke.Transparency = 0.15
						zoomOverlay.Stroke.Parent = zoomOverlay.Frame
						zoomOverlay.Corner = Instance.new("UICorner")
						zoomOverlay.Corner.CornerRadius = UDim.new(1, 0)
						zoomOverlay.Corner.Parent = zoomOverlay.Frame
						value21 = nil
						noticeSoundId = 97643101798871
						noticeVolume = 1
						sharedState = nil

						notify = function(arg, arg2, arg3, arg4, arg5)
							if unloaded or not arg5 and sharedState and not sharedState.NotificationSettings.Enabled then
								return
							end

							uiLib:Notify({
								Title = arg2 or "Resonance",
								Description = arg,
								Time = arg4 or 5,
								SoundId = arg3 or noticeSoundId,
								BigIcon = "rbxassetid://79685990879972",
								Volume = noticeVolume,
								IconColor = Color3.new(1, 1, 1),
							})
						end

						task.delay(5, function()
							local num36 = math.floor(Stats2.Network.ServerStatsItem["Data Ping"]:GetValue())

							if num36 > 300 and not unloaded then
								notify("You have high ping, so you might have issues while using the script! Your current ping: " .. num36 .. "ms")
							end
						end)

						featureState = {
							WalkSpeed = false,
							JumpPower = false,
							InfJump = false,
							Noclip = false,
							Flight = false,
							MoreLineExtend = false,
							SuperStrength = false,
							Desync = false,
							JerkOff = false,
							LoopTpLocation = false,
							AutoSeatBlobman = false,
							FreezeBlobman = false,
							NetworkOwnerInKick = false,
							DeleteShurInBlobK = true,
							AntiGrab = false,
							GucciAntiGrab = false,
							AntiBurn = false,
							AntiExplosion = false,
							AntiKick = false,
							AntiKick2 = false,
							AntiPaint = false,
							AntiBlobman = false,
							AutoAntiLag = true,
							AntiInputLag = false,
							AntiSticky = false,
							AntiStickyExploit = false,
							AntiShurikenLag = false,
							AntiBanana = false,
							AntiSnowball = false,
							AntiVoid = false,
							AutoReset = true,
							AutoLeave = true,
							LoopTP = false,
							CounterAttack = false,
							DestroyVoid = false,
							LoopApplyMethod = false,
							LoopApplyMethodServer = false,
							LoopApplyMethodT = false,
							LoopApplyMethodTServer = false,
							RagdollInNK = true,
							RagdollInRG = false,
							DeleteShurInNK = true,
							EKI = false,
							AutoHouse = false,
							Invisibility = false,
							GradientLine = false,
							AutoSlot = false,
							ControllingSomeone = false,
							AutoClicker = false,
							RagdollInAC = true,
							IndependentACPoses = false,
							CustomACPoseCenter = false,
							PlayerESP = false,
							PCLDESP = false,
							SmoothPCLD = true,
							StickyESP = false,
							BlackholeESP = false,
							Shaders = false,
							ChinaHat = false,
							Zoom = false,
							SmoothClickTP = true,
							CustomLine = false,
							CustomCrosshair = false,
							CameraNoclip = false,
							ForcefieldChar = false,
							CustomBlackHole = false,
							CustomBlackholeSound = false,
							BlackholeStaying = false,
							GOI = false,
							NonSwimmableWater = false,
							Grab = false,
							Aura = false,
							ExcludeTarget = true,
							ToyAuras = false,
							AuraVisualizer = false,
							ToyAuraVisualizer = false,
							SilentAim = false,
							SilentAimFOV = false,
							SilentAimIgnoreWhitelist = true,
							SilentAimTargetsOnly = false,
							PositionPrediction = false,
							DirectGrab = false,
							LagServer = false,
							PacketLagServer = false,
							AutoExplodeTarget = false,
							CoconutForms = false,
							BreakAllHoldables = false,
							HighlightBrokenParts = false,
							LoopApplyMethodEFServer = false,
							LoopApplyMethodEF = false,
							AutoClaimPlot = false,
							SoundSpam = false,
							FasterEscape = false,
							AutoServerHop = false,
							ServerHopIncludeFull = false,
							AutoRejoin = false,
							RejoinWithAntiLag = true,
							RejoinWithScript = false,
							OnlyAssignedKeybinds = false,
							WhitelistedBypass = false,
							AutoWhitelistFriends = false,
							ImmunityAntiGrab = false,
							ImmunityAntiKick = false,
							ImmunityAntiExplosion = false,
						}

						configValues = {
							WalkSpeed = 16,
							JumpPower = 24,
							FlightSpeed = 1,
							SpinSpeed = 15,
							LineDistance = 0,
							IncreaseLineDistance = 1,
							SuperStrength = 400,
							CounterMethod = "Kill",
							ExplosionMethod = "BombMissile",
							MissilesToFire = 1,
							TargetedLimbAura = "All",
							TargetedLimbCA = "All",
							TargetedLimbTE = "All",
							SAIMHitbox = 10,
							SAIMRadius = 250,
							AutoClickerOffset = CFrame.new(0, 0, -5),
							AutoClickerTransparency = 0,
							SelectedACPose = "Default",
							CustomACPresetName = "",
							AntiLagSens = 3,
							AntiLagMode = "Default",
							InputLgDelay = 0.05,
							GucciType = "CreatureBlobman",
							AKType = "Shuriken",
							AKOffsetX = 0,
							AKOffsetY = -0.3,
							AKOffsetZ = 0,
							AKRotX = 90,
							AKRotY = 0,
							AKRotZ = 0,
							AntiInputType = "FoodHamburger",
							FasterEscape = 3,
							AGType = "Normal",
							AILTransparency = 1,
							UnstickGrab = "All Toys Near",
							BlobMethod = "Kick",
							BKMethod = 1,
							NKOffset = 15,
							NKDelayMode = "Normal",
							KickServerMethod = "Void",
							KickFlags = 0,
							AuraDistance = 25,
							MagneticAuraSpeed = 40,
							BlobFollowWalkSpeed = 16,
							BlobFollowJumpPower = 50,
							BlobFollowHipHeight = 0,
							WatermarkUpdateSpeed = 1,
							WatermarkSmoothing = 0.2,
							StreamerScope = "only You",
							StreamerNickname = "redacted",
							JerkOffStyle = "Default",
							WaterWaveSize = 0.35,
							WaterWaveSpeed = 18,
							WaterReflectance = 0.45,
							WaterTransparency = 0.65,
							WaterColor = Color3.fromRGB(15, 85, 120),
							SpawnToyName = "PalletLightBrown",
							ACLimbDamping = 500,
							ACBodyDamping = 850,
							ToyAuraDistance = 31,
							CustomLine = "Chain 2",
							CustomCrosshairSize = 32,
							CustomCrosshairColor = Color3.new(1, 1, 1),
							CustomBlackhole = "rbxassetid://9920612764",
							CustomBHColor = Color3.new(1, 1, 1),
							CursorIconSize = 20,
							CursorIconColor = Color3.new(1, 1, 1),
							ChinaHatColor = Color3.fromRGB(255, 170, 70),
							ForcefieldColor = Color3.new(1, 1, 1),
							ZoomFOV = 20,
							ZoomMinFOV = 10,
							ZoomMaxFOV = 120,
							ZoomStep = 5,
							ZoomCameraSmoothness = 9,
							WaterYOffset = -4,
							AspectRatio = 1,
							TeleportLocation = workspace.Waypoints.BlueHouse,
							SoundsExternalDelay = 0.1,
							CustomNotificationSound = "97643101798871",
							ShiftLockKey = "LeftAlt",
							IsBarrierBroken = false,
							LagLines = 11,
							BlackHoles = 0,
							Packets = 0.35,
							PacketPrefix = "RSC | ",
							PacketDelay = 0.1,
							LoboStrength = 166.6,
							AutoServerHopTime = 30,
							ServerHopMinPlayers = 0,
							ServerHopMaxPlayers = Players.MaxPlayers,
							ServerHopSort = "Closest Datacenter",
							ServerHopRegion = "Automatic",
						}

						sharedState = {
							Whitelisted = {},
							SelectedPlayers = {},
							SelectedPlayersBlob = {},
							SelectedPlayersExp = {},
							SelectedPlayersAC = {},
							SelectedPlayersEffect = {},
							SelectedTeleportPlayers = {},
							SelectedToysAuraPlayers = {},
							SelectedSilentAimPlayers = {},
							AdminImmune = {},
							PlayerDropdowns = {},
							PlayerList = Players:GetPlayers(),
							LineTypes = {
								Laser = "rbxassetid://8922958725",
								Chain = "rbxassetid://81358145120405",
								["Chain 2"] = "rbxassetid://132910145874066",
								["Chain 3"] = "rbxassetid://128466395060514",
								["Chain 4"] = "rbxassetid://73368670987191",
								Pulse = "rbxassetid://82163767314193",
								Rope = "rbxassetid://78999022056924",
								Dots = "rbxassetid://9169659357",
								Bubbles = "rbxassetid://1249690853",
								Spring = "rbxassetid://18837732116",
								Gamepass = "rbxassetid://8933355899",
								["Non-Gamepass"] = "rbxassetid://8933346550",
							},
							AutoClicker = {},
							AutoClickerTargetPoses = {},
							SelectedACPoseCenters = {},
							CustomACPresets = {},
							ACOffset = {
								["Right Leg"] = Vector3.new(0, 1, 0),
								["Left Leg"] = Vector3.new(0, 1, 0),
								["Right Arm"] = Vector3.new(1, 0.5, 0),
								["Left Arm"] = Vector3.new(-1, 0.5, 0),
								Head = Vector3.new(0, 1, 0),
							},
							ACRotation = {
								["Right Arm"] = Vector3.zero,
								["Left Arm"] = Vector3.zero,
								["Right Leg"] = Vector3.zero,
								["Left Leg"] = Vector3.zero,
								Head = Vector3.zero,
								Torso = Vector3.zero,
							},
							AutoClickerPoses = {
								Default = {
									["Right Arm"] = { 0, 0, 0 },
									["Left Arm"] = { 0, 0, 0 },
									["Right Leg"] = { 0, 0, 0 },
									["Left Leg"] = { 0, 0, 0 },
									Head = { 0, 0, 0 },
									Torso = { 0, 0, 0 },
									BodyPos = { 0, 0, -5 },
								},
								["Shoulder-Sitting"] = {
									["Right Arm"] = { 30, 0, -40 },
									["Left Arm"] = { 30, 0, 40 },
									["Right Leg"] = { 76, 7, 29 },
									["Left Leg"] = { 76, 7, -29 },
									Head = { -20, 0, 0 },
									Torso = { 8, 0, 0 },
									BodyPos = { 0, 2.3, 1 },
								},
								["JoJo Stand"] = {
									["Right Arm"] = { -16, 0.3, -6.7 },
									["Left Arm"] = { -2, 0, 0 },
									["Right Leg"] = { -16, 22.5, -1 },
									["Left Leg"] = { -18.4, 40, -2 },
									Head = { -21.9, 17.8, 0 },
									Torso = { 9.6, 27.1, 0 },
									BodyPos = { -2.8, 1.3, 2.75 },
								},
								Blowjob = {
									["Right Arm"] = { 90, 0, 0 },
									["Left Arm"] = { 90, 0, 0 },
									["Right Leg"] = { -95, 0, 15 },
									["Left Leg"] = { -95, 0, -15 },
									Head = { -25, 0, 0 },
									Torso = { 0, 0, 0 },
									BodyPos = { 0, -2.1, -1.4 },
								},
								["Standing Sex"] = {
									["Right Arm"] = { 110, 0, -30 },
									["Left Arm"] = { 110, 0, 30 },
									["Right Leg"] = { 75, 0, 20 },
									["Left Leg"] = { 75, 0, -20 },
									Head = { -10, 0, 0 },
									Torso = { 0, 0, 0 },
									BodyPos = { 0, 0, -1.2 },
								},
								["Doggy-Pose Sex"] = {
									["Right Arm"] = { 100, 0, 0 },
									["Left Arm"] = { 100, 0, 0 },
									["Right Leg"] = { 90, 0, 40 },
									["Left Leg"] = { 90, 0, -40 },
									Head = { 90, 0, 0 },
									Torso = { 100, -180, 0 },
									BodyPos = { 0, -1.4, -1.4 },
								},
								["Missionary Sex"] = {
									["Right Arm"] = { 0, 0, 0 },
									["Left Arm"] = { 0, 0, 0 },
									["Right Leg"] = { 0, 0, 45 },
									["Left Leg"] = { 0, 0, -45 },
									Head = { -45, 0, 0 },
									Torso = { 90, 0, 0 },
									BodyPos = { 0, -1.4, -1.4 },
								},
							},
							KickLogs = {},
							KickServerCooldowns = setmetatable({}, { __mode = "k" }),
							KickServerState = { Running = false },
							Anchored = {},
							ObjectGroups = {},
							ObjectStates = {},
							AnchorSettings = {
								FillColor = Color3.fromRGB(182, 38, 186),
								OutlineColor = Color3.new(1, 1, 1),
								Physics = PhysicalProperties.new(100, 2, 0, 100, 100),
							},
							TeleportLocations = {},
							Inventories = {},
							TargetMethods = {},
							PCLD = {},
							PCLDParts = {},
							PCLDTracker = {
								PartStates = {},
								Players = {},
								Positions = {},
								Confirmations = 3,
								MaxDistance = 6,
								MinMargin = 0.75,
							},
							ParticleSettings = {
								Enabled = false,
								BoxSize = 500,
								Texture = "rbxassetid://242109931",
								Color = Color3.fromRGB(255, 255, 255),
								Transparency = 0,
								ParticleSize = 1,
								Count = 2500,
								SpeedMin = 0.5,
								SpeedMax = 2,
								LifeTime = 10,
							},
							ToysAuraSettings = {
								Enabled = false,
								LimitEnabled = false,
								Limit = 100,
								OwnInventoryOnly = false,
								AutoRotate = false,
								AutoMove = false,
								Bob = false,
								RotationSpeed = 1.5,
								MoveSpeed = 5,
								BobSpeed = 2,
								BobHeight = 3,
								Rotation = Vector3.zero,
								Offset = CFrame.new(0, 10, 0),
								Collisions = false,
								Models = {},
								Shape = "Circle",
								Center = CFrame.new(0, 50, 0),
								CustomPos = CFrame.new(0, 50, 0),
								Spacing = 1,
								Radius = 20,
								Height = 20,
								Rows = 5,
								Rotations = 3,
								Responsiveness = 55,
								FaceCenter = true,
								OwnType = "Aura",
								PosType = "You",
							},
							ToyAuras = {},
							ToyAuraReserved = setmetatable({}, { __mode = "k" }),
							ToyAuraRoots = setmetatable({}, { __mode = "k" }),
							AuraVisualSettings = {
								AuraColor = Color3.fromRGB(255, 80, 80),
								ToyAuraColor = Color3.fromRGB(80, 180, 255),
							},
							AimSettings = {
								AimbotEnabled = false,
								AlwaysOn = uiLib.IsMobile,
								TriggerbotEnabled = false,
								TriggerbotHitchance = 100,
								AimDebounce = false,
								TriggerBotDebounce = false,
								AimKey = Enum.KeyCode.X,
								Smoothness = 0.15,
								SADist = 40,
								TriggerDist = 20,
								TargetPart = "Head",
								TriggerDelay = 0.05,
								TriggerCooldown = 0.4,
								TriggerVersion = 0,
								TriggerTricks = false,
								TriggerTrick = "360 Spin",
								TriggerTrickSpeed = 1,
								FOVEnabled = false,
								FOVRadius = 150,
							},
							AimRaycastFilter = {},
							Gradients = {
								Color1 = Color3.fromRGB(0, 0, 0),
								Color2 = Color3.fromRGB(0, 0, 0),
								Color3 = Color3.fromRGB(0, 0, 0),
								Color4 = Color3.fromRGB(0, 0, 0),
								Color5 = Color3.fromRGB(0, 0, 0),
								Color6 = Color3.fromRGB(0, 0, 0),
								Color7 = Color3.fromRGB(0, 0, 0),
								Color8 = Color3.fromRGB(0, 0, 0),
								DotColor = Color3.fromRGB(0, 0, 0),
							},
							BreakParts = {
								InnerUFO = function()
									local object = alwaysHereTweenedObjects.InnerUFO.Object
									return object and object.ObjectModel
								end,
								OuterUFO = function()
									local object = alwaysHereTweenedObjects.OuterUFO.Object
									return object and object.ObjectModel
								end,
								CaveCart = function()
									local object = alwaysHereTweenedObjects.CaveCart.Object
									return object and object.ObjectModel
								end,
								Train = function()
									local object = alwaysHereTweenedObjects.Train.Object
									return object and object.ObjectModel
								end,
								["Flying Rock 1"] = function()
									local object = alwaysHereTweenedObjects.SmlDebris.Object
									return object and object.ObjectModel
								end,
								["Flying Rock 2"] = function()
									local object = alwaysHereTweenedObjects.SmlDebris2.Object
									return object and object.ObjectModel
								end,
								["Flying Rock 3"] = function()
									local object = alwaysHereTweenedObjects.LrgDebris.Object
									return object and object.ObjectModel
								end,
								["Flying Rock 4"] = function()
									local object = alwaysHereTweenedObjects.LrgDebris2.Object
									return object and object.ObjectModel
								end,
							},
							ESPFonts = {
								"Gotham",
								"Arial",
								"SourceSans",
								"Code",
								"Highway",
								"SciFi",
								"Arcade",
								"Fantasy",
								"Cartoon",
								"Antique",
								"Garamond",
								"Bodoni",
								"Roboto",
								"RobotoMono",
								"Ubuntu",
							},
							ESPConfig = {
								Player = {
									Objects = {},
									HighlightEnabled = true,
									FillColor = Color3.new(1, 0, 0),
									OutlineColor = Color3.new(1, 1, 1),
									FillTransparency = 0,
									OutlineTransparency = 0,
									NameEnabled = true,
									NameFont = "Arial|Bold",
									NameSize = 11,
									NameTransparency = 0,
									NameOutlineTransparency = 0,
									NameColor = Color3.new(1, 1, 1),
									NameOutlineColor = Color3.new(0, 0, 0),
									NameShowIcon = true,
									NameIconSize = 32,
									NameYOffset = 2.5,
								},
								Server = {
									Objects = {},
									FillColor = Color3.fromRGB(197, 0, 204),
									OutlineColor = Color3.new(0, 0, 0),
									OutlineThickness = 0.04,
									FillTransparency = 0.5,
									OutlineTransparency = 0,
									NameEnabled = true,
									NameDistance = 25,
									NameYOffset = 0,
									NameSize = 12,
									NameFont = "Arial",
									NameColor = Color3.new(1, 1, 1),
									NameOutlineColor = Color3.new(0, 0, 0),
									NameTransparency = 0,
									NameOutlineTransparency = 0,
								},
								Sticky = {
									Objects = {},
									FillColor = Color3.new(1, 0, 0),
									OutlineColor = Color3.new(0, 0, 0),
									FillTransparency = 0,
									OutlineTransparency = 0,
									OutlineThickness = 2,
								},
								Blackhole = {
									Objects = {},
									FillColor = Color3.new(0, 1, 1),
									OutlineColor = Color3.new(1, 1, 1),
									FillTransparency = 0,
									OutlineTransparency = 0,
									NameEnabled = true,
									NameFont = "Arial",
									NameYOffset = 5,
									NameSize = 13,
									NameColor = Color3.new(0, 0, 0),
									NameOutlineColor = Color3.new(1, 1, 1),
									NameTransparency = 0,
									NameOutlineTransparency = 0,
								},
							},
							Sounds = {},
							Auras = {},
							Grabs = {},
							GrabbableParts = {},
							ToyEffects = {},
							FailedToys = {},
							BrokenPlots = {},
							BrokenParts = setmetatable({}, { __mode = "k" }),
							BrokenPartHighlight = {
								FillColor = Color3.fromRGB(0, 170, 255),
								OutlineColor = Color3.new(1, 1, 1),
								FillTransparency = 0.7,
								OutlineTransparency = 0.3,
							},
							BreakPartWelds = setmetatable({}, { __mode = "k" }),
							ShurikenLagWelds = setmetatable({}, { __mode = "k" }),
							PartOwnerCache = setmetatable({}, { __mode = "k" }),
							CharacterHighlightAffects = {
								Character = true,
								["Coconut Forms"] = true,
								["China Hat"] = true,
								["Anti Kick"] = true,
							},
							CharacterHighlightParts = setmetatable({}, { __mode = "k" }),
							CoconutForms = {
								Selected = {},
								Order = {},
								Offsets = {},
								Models = {},
								Parts = {},
								WingRipple = {},
								Acquiring = {},
								Names = { "Boobs", "Ass", "Penis", "Wings", "Cape", "67" },
								Counts = {
									Boobs = 2,
									Ass = 2,
									Penis = 7,
									Wings = 12,
									Cape = 12,
									["67"] = 13,
								},
								Points67 = {
									Vector2.new(-1.75, 1.6499999761581421),
									Vector2.new(-0.64999997615814209, 1.6499999761581421),
									Vector2.new(-1.75, 0.55000001192092896),
									Vector2.new(-1.75, -0.55000001192092896),
									Vector2.new(-0.64999997615814209, -0.55000001192092896),
									Vector2.new(-1.75, -1.6499999761581421),
									Vector2.new(-0.64999997615814209, -1.6499999761581421),
									Vector2.new(0.5, 1.6499999761581421),
									Vector2.new(1.6000000238418579, 1.6499999761581421),
									Vector2.new(2.7000000476837158, 1.6499999761581421),
									Vector2.new(2.1500000953674316, 0.55000001192092896),
									Vector2.new(1.6000000238418579, -0.55000001192092896),
									Vector2.new(1.0499999523162842, -1.6499999761581421),
								},
								Limit = 13,
								ShaftLength = 5,
								ShaftSpacing = 0.9,
								WingSpacing = 1.1,
								Transparency = 0.5,
								Spacing67 = 0.4,
								Display67 = "Show to Back",
								CapeMode = "4x3",
								WingPhase = 0,
								WingSpeed = 1.4,
								CapePhase = 0,
								CapeSpeed = 0,
								CapeWind = Vector3.zero,
								Spawning = false,
								Generation = 0,
							},
							AnimationWhitelist = { ["180426354"] = true, ["168268306"] = true, ["72042024"] = true, ["698251653"] = true },
							States = {},
							SpawnQueue = {},
							SpawnOrder = 0,
							RuntimeGates = {},
							RuntimeConnections = {},
							AutoRejoinBusy = false,
							CustomAssets = { Files = {}, Requests = {} },
							RegisteredKeybinds = {},
							KeybindNames = {},
							KeybindMenuDefaults = setmetatable({}, { __mode = "k" }),
							ToggleStates = {},
							ActiveDraggableButtons = {},
							CustomCrosshair = { Hidden = {} },
							NotificationSettings = {
								Enabled = true,
								Events = {
									["Kicked Player"] = true,
									["Player Left"] = true,
									["Player Rejoined"] = true,
								},
								Templates = {
									["Kicked Player"] = "%kickedPlayer% has been kicked.",
									["Player Left"] = "%leftPlayer% left and was removed from %listCount% list(s).",
									["Player Rejoined"] = "%rejoinedPlayer% rejoined and was restored to %listCount% list(s).",
								},
							},
							ImmunePlayers = {},
							ImmuneShurikens = {},
							AntiKickSettings = {
								Highlight = false,
								HighlightFill = Color3.new(1, 0, 0),
								HighlightOutl = Color3.new(1, 1, 1),
								HighlightFT = 0.5,
								HighlightOT = 0,
								Transparency = 0.9,
							},
							WaterPartStates = {},
							WaterParts = {},
							WaterRegions = {},
							WaterSettings = {
								WaterColor = terrain.WaterColor,
								WaterWaveSize = terrain.WaterWaveSize,
								WaterWaveSpeed = terrain.WaterWaveSpeed,
								WaterTransparency = terrain.WaterTransparency,
								WaterReflectance = terrain.WaterReflectance,
							},
							ServerHop = {
								CachePath = "ResonanceServerHop_" .. tostring(placeId) .. ".json",
								Busy = false,
								Token = 0,
								AutoToken = 0,
								LastFetchError = nil,
								LastCacheError = nil,
								Rejected = {},
								CachedRegions = {},
								Regions = {},
								RegionNames = {
									"Automatic",
									"EU",
									"North America",
									"South America",
									"Asia",
									"Oceania",
								},
								AutomaticCountry = nil,
								PlayerCoordinates = nil,
								ResolvedRegions = {},
								ContinentCountries = {
									EU = " AD AL AT AX BA BE BG BY CH CY CZ DE DK EE ES FI FO FR GB GG GI GR HR HU IE IM IS IT JE LI LT LU LV MC MD ME MK MT NL NO PL PT RO RS RU SE SI SJ SK SM TR UA VA XK ",
									["North America"] = " AG AI AW BB BL BM BQ BS BZ CA CR CU CW DM DO GD GL GP GT HN HT JM KN KY LC MF MQ MS MX NI PA PM PR SV SX TC TT US VC VG VI ",
									["South America"] = " AR BO BR CL CO EC FK GF GY PE PY SR UY VE ",
									Asia = " AE AF AM AZ BD BH BN BT CN GE HK ID IL IN IQ IR JO JP KG KH KP KR KW KZ LA LB LK MM MN MO MV MY NP OM PH PK PS QA SA SG SY TH TJ TL TM TW UZ VN YE ",
									Oceania = " AS AU CC CK CX FJ FM GU KI MH MP NC NF NR NU NZ PF PG PN PW SB TK TO TV UM VU WF WS ",
								},
								CountryCoordinates = {
									AX = Vector2.new(60.180000305175781, 19.920000076293945),
									BQ = Vector2.new(12.180000305175781, -68.239997863769531),
									CW = Vector2.new(12.170000076293945, -68.989997863769531),
									BL = Vector2.new(17.899999618530273, -62.830001831054688),
									MF = Vector2.new(18.069999694824219, -63.049999237060547),
									SX = Vector2.new(18.040000915527344, -63.049999237060547),
									SS = Vector2.new(6.880000114440918, 31.309999465942383),
								},
							},
							LimbOffsetsRL = {
								Head = CFrame.new(0, 1.5, 0),
								["Left Arm"] = CFrame.new(-1.5, 0, 0),
								["Right Arm"] = CFrame.new(1.5, 0, 0),
								["Left Leg"] = CFrame.new(-0.5, -2, 0),
								["Right Leg"] = CFrame.new(0.5, -2, 0),
								Torso = CFrame.new(),
							},
							PacketData = {},
							LineData = {},
							FlingState = { Method = "PalletLightBrown" },
						}

					end

					do
						methodQueue = { Workers = {}, Generations = {}, LoopTokens = {}, Epoch = 0 }

						do
							local weakCache = setmetatable({}, { __mode = "k" })

							Players.PlayerAdded:Connect(function(player)
								sharedState.PlayerList[#sharedState.PlayerList + 1] = player
							end)

							Players.PlayerRemoving:Connect(function(player)
								local value24 = table.find(sharedState.PlayerList, player)

								if value24 then
									table.remove(sharedState.PlayerList, value24)
								end

								sharedState.AdminImmune[player] = nil
							end)

							local function func21(arg, arg2, arg3)
								local value24 = ReplicatedStorage
								local waitForChild = value24.WaitForChild
								local text6

								if arg3 then
									text6 = ""
								else
									text6 = "Events"
								end

								local value25 = waitForChild(value24, arg .. text6, 0.5)
								return value25 and value25:WaitForChild(arg2, 0.5)
							end

							remotes = {
								SetNetworkOwner = func21("Grab", "SetNetworkOwner"),
								CreateGrabLine = func21("Grab", "CreateGrabLine"),
								DestroyGrabLine = func21("Grab", "DestroyGrabLine"),
								StickyPartEvent = func21("Player", "StickyPartEvent"),
								SpawnToy = func21("MenuToys", "SpawnToyRemoteFunction", true),
								DestroyToy = func21("MenuToys", "DestroyToy", true),
								Struggle = func21("Character", "Struggle"),
								RagdollRemote = func21("Character", "RagdollRemote"),
								UseFood = func21("Hold", "Use"),
								Explode = func21("Bomb", "BombExplode"),
								Packet = func21("Grab", "ExtendGrabLine"),
							}

							if waypoints then
								for _, child in ipairs(waypoints:GetChildren()) do
									if child.Name ~= "CharacterWaypoint" then
										table.insert(sharedState.TeleportLocations, child)
									end
								end
							end

							if getconnections then
								for _, value24 in pairs(getconnections(localPlayer.Idled)) do
									if value24.Disable then
										value24:Disable()
									elseif value24.Disconnect then
										value24:Disconnect()
									end
								end
							else
								do
									local value24 = cloneref(game:GetService("VirtualUser"))

									localPlayer.Idled:Connect(function()
										value24:CaptureController()
										value24:ClickButton2(Vector2.new())
									end)
								end
							end

							table.insert(sharedState.TeleportLocations, workspace.SpawnLocation)
							table.insert(sharedState.TeleportLocations, part3)
							api = {}

							copyright = "Copyright (c) 2026 Project Resonance. All rights reserved."

							api.NotifyEvent = function(arg, arg2, arg3)
								local notificationSettings = sharedState.NotificationSettings
								if not notificationSettings.Enabled or not notificationSettings.Events[arg] then
									return
								end
								local text6 = notificationSettings.Templates[arg]
								if type(text6) ~= "string" then
									return
								end

								for k, value24 in pairs(arg2) do
									text6 = text6:gsub("%%" .. k .. "%%", function()
										return tostring(value24)
									end)
								end

								notify(text6, arg3 or arg)
							end

							waitAtLeast = function(arg)
								local num36 = arg or 0
								local heartbeat2 = RunService.Heartbeat
								local now3 = tick()

								repeat
									heartbeat2:Wait()
								until num36 <= tick() - now3

								return true
							end

							api.GetRuntimeGate = function(arg)
								local value24 = sharedState.RuntimeGates[arg]
								if value24 then
									return value24
								end
								local bindableEvent = Instance.new("BindableEvent")
								sharedState.RuntimeGates[arg] = bindableEvent
								return bindableEvent
							end

							api.SetRuntimeToggle = function(arg, arg2)
								featureState[arg] = arg2
								local value24 = sharedState.RuntimeGates[arg]

								if value24 then
									value24:Fire()
								end
							end

							api.WaitForRuntimeToggle = function(arg)
								if featureState[arg] then
									return true
								end
								local value24 = api.GetRuntimeGate(arg)

								while true do
									value24.Event:Wait()
									if not (unloaded or featureState[arg]) then
										continue
									end
									break
								end

								return not unloaded
							end

							api.WakeRuntimeGates = function()
								for _, runtimeGate in pairs(sharedState.RuntimeGates) do
									runtimeGate:Fire()
								end
							end

							api.WakeRuntimeGate = function(arg)
								local value24 = sharedState.RuntimeGates[arg]

								if value24 then
									value24:Fire()
								end
							end

							api.WaitForRuntimeCondition = function(arg, arg2)
								if arg2() then
									return true
								end
								local value24 = api.GetRuntimeGate(arg)

								while true do
									value24.Event:Wait()
									local value25 = unloaded
									local value26

									if unloaded then
										value26 = value25
									else
										value26 = arg2()
									end

									if not value26 then
										continue
									end
									break
								end

								return not unloaded
							end

							api.IsMovementPhysicsEnabled = function()
								return featureState.JumpPower or featureState.Noclip
							end

							api.IsToyAuraEffectsEnabled = function()
								local toysAuraSettings = sharedState.ToysAuraSettings
								return toysAuraSettings.Enabled and toysAuraSettings.OwnType == "Aura" or featureState.ToyAuras and next(sharedState.ToyAuras) ~= nil
							end

							api.SetRuntimeConnection = function(arg, arg2, arg3, arg4)
								local value24 = sharedState.RuntimeConnections[arg]

								if not arg3 then
									if value24 then
										value24:Disconnect()
									end

									sharedState.RuntimeConnections[arg] = nil
									return
								end

								if value24 and value24.Connected then
									return
								end
								sharedState.RuntimeConnections[arg] = arg2:Connect(arg4)
							end

							api.DisconnectRuntimeConnections = function()
								for k, runtimeConnection in pairs(sharedState.RuntimeConnections) do
									runtimeConnection:Disconnect()
									sharedState.RuntimeConnections[k] = nil
								end
							end

							api.UpdateKeybindMenu = function()
								local onlyAssignedKeybinds = not uiLib.IsMobile and featureState.OnlyAssignedKeybinds

								for _, value24 in options, nil, nil do
									if not (value24.Type ~= "KeyPicker" or not value24.SetMenuVisibility) then
										local value25 = sharedState.KeybindMenuDefaults[value24]

										if value25 == nil then
											local state12 = value24.MenuVisible ~= false
											sharedState.KeybindMenuDefaults[value24] = state12
											value25 = state12
										end

										value24:SetMenuVisibility(value25 and (not onlyAssignedKeybinds or value24.Value ~= "None"))
									end
								end
							end

							if listfiles and delfile then
								local ok, result = pcall(listfiles, ".")

								if not (ok and type(result) == "table") then
									result = {}
								end

								for _, value24 in result, nil, nil do
									local match, state12

									do
										local value25
										match, value25 = (value24:match("[^/\\]+$") or value24):match("^(%w+)_(%x+)%.[%w]+$")
										state12 = match and #value25 == 32
									end

									local match2

									if state12 then
										match2 = match:match("^Resonance") or match == "AdminSound"
									else
										match2 = state12
									end

									if match2 then
										pcall(delfile, value24)
									end
								end
							end

							api.LoadCustomAsset = function(arg, arg2, arg3)
								if type(arg) ~= "string" or arg == "" then
									return nil, "Empty URL"
								end

								if not (writefile and getcustomasset) then
									return nil, "Custom assets are not supported"
								end
								local text6 = (arg2 or "ResonanceAsset") .. "_" .. HttpService:GenerateGUID(false):gsub("%-", "") .. (arg3 or "")
								local ok, result = pcall(game.HttpGet, game, arg)
								if not ok or type(result) ~= "string" or result == "" then
									return nil, "Download failed"
								end

								if not pcall(writefile, text6, result) then
									if delfile then
										pcall(delfile, text6)
									end

									return nil, "File write failed"
								end

								sharedState.CustomAssets.Files[text6] = text6
								local ok2, result2 = pcall(getcustomasset, text6)
								if not ok2 or not result2 then
									api.ClearCustomAsset(text6)
									return nil, "Custom asset registration failed"
								end
								task.delay(2, api.ClearCustomAsset, text6)
								return result2, text6
							end

							api.ClearCustomAsset = function(arg)
								local value24 = sharedState.CustomAssets.Files[arg]

								if value24 and delfile then
									pcall(delfile, value24)
								end

								sharedState.CustomAssets.Files[arg] = nil
							end

							api.ClearCustomAssets = function()
								for k in pairs(sharedState.CustomAssets.Requests) do
									local requests = sharedState.CustomAssets.Requests
									requests[k] = requests[k] + 1
								end

								for k in pairs(sharedState.CustomAssets.Files) do
									api.ClearCustomAsset(k)
								end
							end

							api.SetCursorIconColor = function(cursorIconColor)
								configValues.CursorIconColor = cursorIconColor
								local cursorIconImage = sharedState.CursorIconImage

								if not (cursorIconImage and cursorIconImage.Parent) then
									for _, value24 in uiLib.ScreenGui:QueryDescendants("ImageLabel") do
										local parent2 = value24.Parent

										if value24.ZIndex == 3 and parent2 and parent2:IsA("GuiObject") and parent2.ZIndex == 11000 then
											sharedState.CursorIconImage = value24
											cursorIconImage = value24
											break
										end
									end
								end

								if cursorIconImage then
									cursorIconImage.ImageColor3 = cursorIconColor
								end
							end

							api.ResolveAssetInput = function(arg, arg2, arg3, arg4, arg5, arg6)
								local match = tostring(arg or ""):match("^%s*(.-)%s*$")
								local customAssets = sharedState.CustomAssets
								customAssets.Requests[arg2] = (customAssets.Requests[arg2] or 0) + 1
								local value24 = customAssets.Requests[arg2]

								if match == "" then
									api.ClearCustomAsset(arg2)
									arg4(arg5)
									return
								end

								local text6 = match:lower()
								local match2 = match:match("^%d+$") or text6:match("^rbxassetid://(%d+)$")

								if not match2 and text6:find("roblox.com", 1, true) then
									match2 = text6:match("[?&]id=(%d+)") or text6:match("/asset/(%d+)") or text6:match("/library/(%d+)")
								end

								if match2 then
									api.ClearCustomAsset(arg2)
									local num

									if arg6 then
										num = tonumber(match2)
									else
										num = "rbxassetid://" .. match2
									end

									arg4(num, false)
									return
								end

								local text7

								if arg3 == "sound" then
									text7 = ".mp3"
								else
									text7 = "image"
								end

								if not text6:match("^https?://") or arg3 == "sound" and not text6:match("%.mp3[?#]?.*$") then
									local value25 = notify
									local text8 = ("Enter a Roblox %* ID or a direct %* link."):format(arg3, text7)
									value25(text8)
									return
								end

								local text8 = ".mp3"

								if arg3 ~= "sound" then
									local match3 = (text6:match("^[^?#]+") or text6):match("%.([%w]+)$")

									if match3 ~= "png" and match3 ~= "jpg" and match3 ~= "jpeg" and match3 ~= "webp" then
										match3 = "png"
									end

									text8 = "." .. match3
								end

								task.spawn(function()
									local value25, value26 = api.LoadCustomAsset(match, "Resonance" .. arg2, text8)

									if value24 ~= customAssets.Requests[arg2] or unloaded then
										value25 = value25 and value26

										if value25 then
											api.ClearCustomAsset(value26)
										end

										return
									end

									if not value25 then
										local text9 = arg2:gsub("(%l)(%u)", "%1 %2")
										local value27 = notify
										local text10 = ("Couldn't load the %*: %*."):format(text9:lower(), value26)
										value27(text10)
										return
									end

									api.ClearCustomAsset(arg2)
									customAssets.Files[arg2] = value26
									arg4(value25, true)
								end)
							end

							api.Char = function(arg)
								if arg == nil then
									arg = localPlayer
								end

								if arg then
									if weakCache[arg] then
										local character = weakCache[arg].Character
										local rootPart = weakCache[arg].RootPart
										local humanoid = weakCache[arg].Humanoid
										if character and character.Parent and rootPart and rootPart.Parent and humanoid and humanoid.Parent then
											return character, rootPart, humanoid
										end
										weakCache[arg] = nil
									end

									local character = arg.Character

									if character then
										local realHrp = character:FindFirstChild("realHrp") or character:FindFirstChild("HumanoidRootPart")
										local humanoid = character:FindFirstChild("Humanoid")
										weakCache[arg] = { Character = character, RootPart = realHrp, Humanoid = humanoid }
										return character, realHrp, humanoid
									end
								end
							end
						end
					end

					do
						api.ToggleMotor6D = function(arg, enabled, arg2)
							if not arg then
								return
							end
							local humanoid = arg:FindFirstChild("Humanoid")
							local torso = arg:FindFirstChild("Torso")
							humanoid = humanoid and humanoid:FindFirstChild("Ragdolled")
							if not torso or not humanoid then
								return
							end

							if not humanoid.Value then
								for _, value24 in torso:GetChildren() do
									if value24:IsA("Motor6D") then
										value24.Enabled = enabled
									end
								end
							end

							if arg2 and (enabled == false or humanoid.Value) then
								for _, value24 in { "Left Leg", "Right Leg", "Left Arm", "Right Arm", "Head" }, nil, nil do
									local ballSocketConstraint = arg:FindFirstChild(value24)
									ballSocketConstraint = ballSocketConstraint and ballSocketConstraint:FindFirstChild("BallSocketConstraint")

									if ballSocketConstraint then
										ballSocketConstraint.Enabled = enabled
									end
								end
							end
						end

						api.RepositionLimbs = function(arg, arg2)
							local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
							local torso = arg:FindFirstChild("Torso")
							if not humanoidRootPart or not torso then
								return
							end
							local neck = torso:FindFirstChild("Neck")
							if neck and neck.Enabled then
								return
							end
							local lookVector = humanoidRootPart.CFrame.LookVector
							local vector = Vector3.new(lookVector.X, 0, lookVector.Z)
							if vector.Magnitude < 0.001 then
								return
							end
							local cframe = CFrame.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + vector.Unit)

							for k, value24 in pairs(sharedState.LimbOffsetsRL) do
								local value25 = arg:FindFirstChild(k)

								if value25 and value25:IsA("BasePart") then
									local cFrame2 = cframe * value24

									if value25.CFrame ~= cFrame2 then
										value25.CFrame = cFrame2
									end

									if arg2 then
										api.ResetVelocity(value25)
									end
								end
							end
						end

						bodyVelocity = nil
						bodyGyro = nil
						value23 = nil

						api.StopFly = function()
							if bodyVelocity then
								bodyVelocity:Destroy()
								bodyVelocity = nil
							end

							if bodyGyro then
								bodyGyro:Destroy()
								bodyGyro = nil
							end

							local value24, value25, value26 = api.Char()

							if value26 then
								value26.PlatformStand = false
							end
						end

						api.StartFly = function(parent2)
							bodyGyro = Instance.new("BodyGyro")
							bodyGyro.P = 90000
							bodyGyro.D = 1000
							bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
							bodyGyro.CFrame = parent2.CFrame
							bodyGyro.Parent = parent2
							bodyVelocity = Instance.new("BodyVelocity")
							bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
							bodyVelocity.Velocity = Vector3.zero
							bodyVelocity.Parent = parent2
						end

						api.LightPhysicalProperties = PhysicalProperties.new(0.01, 0.01, 0.01, 0.01, 0.01)

						api.ToggleCollisions = function(arg, canCollide, arg2, arg3)
							if canCollide == nil then
								canCollide = false
							end

							local lightPhysicalProperties

							if arg3 then
								lightPhysicalProperties = api.LightPhysicalProperties
							else
								lightPhysicalProperties = nil
							end

							for _, child in pairs(arg:GetChildren()) do
								if child:IsA("BasePart") then
									local state12

									if canCollide then
										state12 = child.Name == "Torso" or child.Name == "Head"
									else
										state12 = canCollide
									end

									if state12 then
										if child.CanCollide ~= canCollide then
											child.CanCollide = canCollide
										end
									elseif not canCollide then
										if child.CanCollide ~= canCollide then
											child.CanCollide = canCollide
										end

										if not arg2 then
											local ragdollLimbPart = child:FindFirstChild("RagdollLimbPart")

											if ragdollLimbPart and ragdollLimbPart.CanCollide then
												ragdollLimbPart.CanCollide = false
											end
										end
									end

									if child.Name ~= "HumanoidRootPart" and child.CustomPhysicalProperties ~= lightPhysicalProperties then
										child.CustomPhysicalProperties = lightPhysicalProperties
									end
								end
							end
						end

						api.CreateAlign = function(parent2, arg)
							local attachment = Instance.new("Attachment")
							attachment.Name = "RSC"
							attachment.Parent = parent2
							local alignPosition = Instance.new("AlignPosition")
							alignPosition.Mode = 0
							alignPosition.Name = "RSC"
							alignPosition.MaxForce = math.huge
							alignPosition.Responsiveness = 200
							alignPosition.Parent = parent2
							alignPosition.Attachment0 = attachment

							alignPosition.Destroying:Once(function()
								if attachment then
									attachment:Destroy()
								end
							end)

							if arg then
								local alignOrientation = Instance.new("AlignOrientation")
								alignOrientation.Mode = 0
								alignOrientation.Name = "RSC"
								alignOrientation.MaxTorque = math.huge
								alignOrientation.Responsiveness = 200
								alignOrientation.Parent = parent2
								alignOrientation.Attachment0 = attachment

								alignOrientation.Destroying:Once(function()
									if attachment then
										attachment:Destroy()
									end
								end)

								return alignPosition, alignOrientation
							end

							return alignPosition
						end

						api.ResetVelocity = function(arg)
							if not arg or not arg:IsA("BasePart") then
								return false
							end

							if arg.AssemblyAngularVelocity ~= Vector3.zero then
								arg.AssemblyAngularVelocity = Vector3.zero
							end

							if arg.AssemblyLinearVelocity ~= Vector3.zero then
								arg.AssemblyLinearVelocity = Vector3.zero
							end

							return true
						end

						api.Teleport = function(arg, cFrame2, arg2, arg3)
							if not arg or not arg:IsA("BasePart") or not cFrame2 then
								return false
							end
							local value24 = api.Char()
							local value25 = value24 and arg:IsDescendantOf(value24)

							if typeof(cFrame2) == "CFrame" then
								if arg2 then
									cFrame2 *= arg2
								end
							elseif typeof(cFrame2) == "Vector3" then
								local cframe = CFrame.new

								if arg2 then
									cFrame2 += arg2.Position
								end

								cFrame2 = cframe(cFrame2)
							else
								if not (typeof(cFrame2) == "Instance" and cFrame2:IsA("BasePart")) then
									return false
								end

								if arg2 then
									cFrame2 = cFrame2.CFrame * arg2
								else
									cFrame2 = cFrame2.CFrame
								end
							end

							if value25 and (arg.Name == "HumanoidRootPart" or arg.Name == "Torso") and sharedState.States["Anti Grab"] then
								value22 = cFrame2
							end

if value25 and featureState.InvisibleTeleportation and (arg.Name == "HumanoidRootPart" or arg.Name == "Torso") and not sharedState.States.InvisibleTeleporting then
							local teleportDelta = cFrame2.Position - arg.Position

							if teleportDelta.Magnitude > 30 then
								if sharedState.States["Anti Grab"] then
									value22 = cFrame2
								end

								sharedState.States.InvisibleTeleporting = true

								task.spawn(function()
									local targetCFrame = cFrame2

									while arg.Parent and not unloaded do
										local remaining = targetCFrame.Position - arg.Position

										if remaining.Magnitude <= 30 then
											break
										end

										arg.CFrame = CFrame.new(arg.Position + remaining.Unit * 30) * (targetCFrame - targetCFrame.Position)
										RunService.Heartbeat:Wait()
									end

									if arg.Parent then
										arg.CFrame = targetCFrame
									end

									api.ResetVelocity(arg)
									sharedState.States.InvisibleTeleporting = nil
								end)

								return true
							end
						end

													if arg.CFrame ~= cFrame2 then
								arg.CFrame = cFrame2
							end

							if arg3 ~= false then
								api.ResetVelocity(arg)
							end

							return true
						end

						api.PivotTo = function(arg, arg2, arg3, arg4)
							if not arg or not arg:IsA("Model") or typeof(arg2) ~= "CFrame" then
								return false
							end
							local num36 = arg2 * arg:GetPivot():Inverse()
							arg3 = arg3 or arg:QueryDescendants("BasePart")
							arg4 = arg4 or {}
							table.clear(arg4)

							for i, value24 in ipairs(arg3) do
								local assemblyRootPart = value24:IsDescendantOf(arg) and value24.AssemblyRootPart

								if assemblyRootPart and not value24.Anchored and not assemblyRootPart.Anchored then
									arg4[i] = num36 * value24.CFrame
								end
							end

							for k, value24 in pairs(arg4) do
								arg3[k].CFrame = value24
							end

							return true
						end

						api.BPTeleport = function(arg, position)
							local primaryPart

							if arg:IsA("Model") then
								primaryPart = arg.PrimaryPart
							else
								primaryPart = arg
							end

							if not primaryPart then
								return
							end
							local bodyPosition = primaryPart:FindFirstChildOfClass("BodyPosition")

							if bodyPosition then
								bodyPosition:Destroy()
							end

							local bodyPosition2 = Instance.new("BodyPosition")
							bodyPosition2.Position = position
							bodyPosition2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
							bodyPosition2.D = 250
							bodyPosition2.Parent = primaryPart
							api.ResetVelocity(arg)

							task.delay(1, function()
								bodyPosition2:Destroy()
							end)
						end

						api.GetMagnitude = function(arg, arg2)
							if not arg or not arg2 then
								return
							end
							return (arg.Position - arg2.Position).Magnitude
						end

						api.GetClosestPlayer = function(arg)
							local huge = math.huge
							local value24 = nil

							for _, value25 in pairs(sharedState.PlayerList) do
								local value26, value27 = api.Char(value25)

								if value27 then
									local magnitude = (value27.Position - arg.Position).Magnitude

									if magnitude < huge then
										huge = magnitude
										value24 = value25
									end
								end
							end

							return value24, huge
						end

						api.OwnedPlot = function(arg)
							local plots = workspace:FindFirstChild("Plots")
							if not plots then
								return
							end

							for _, child in ipairs(plots:GetChildren()) do
								local plotSign = child:FindFirstChild("PlotSign")
								if not plotSign then
									continue
								end
								local thisPlotsOwners = plotSign:FindFirstChild("ThisPlotsOwners")
								if not thisPlotsOwners then
									continue
								end

								for _, child2 in pairs(thisPlotsOwners:GetChildren()) do
									if child2.Value == arg.Name then
										return child
									end
								end
							end
						end

						api.WhichPlot = function(arg)
							local plots = workspace:FindFirstChild("Plots")
							if not plots then
								return
							end

							for _, child in pairs(plots:GetChildren()) do
								local plotArea = child:FindFirstChild("PlotArea")
								if not plotArea then
									continue
								end
								local partsInPart = workspace:GetPartsInPart(plotArea)

								for _, value24 in pairs(partsInPart) do
									if Players:GetPlayerFromCharacter(value24.Parent) == arg then
										local inOwnedPlot2 = arg:FindFirstChild("InOwnedPlot")
										return child, inOwnedPlot2 and inOwnedPlot2.Value
									end
								end
							end
						end

						api.CheckPlot = function(arg)
							local table16 = {}
							local plotArea = arg:FindFirstChild("PlotArea")
							if not plotArea then
								return
							end

							for _, value24 in pairs(workspace:GetPartsInPart(plotArea)) do
								local playerFromCharacter = Players:GetPlayerFromCharacter(value24.Parent)

								if playerFromCharacter and not table16[playerFromCharacter] and playerFromCharacter:FindFirstChild("InOwnedPlot") and playerFromCharacter.InOwnedPlot.Value == true then
									table16[playerFromCharacter] = true
								end
							end

							if not next(table16) then
								return nil
							end
							return true, table16
						end

						api.BreakPlot = function(arg)
							local inPlot2 = nil

							if arg:IsA("Player") then
								inPlot2 = arg:FindFirstChild("InPlot")
								if not inPlot2 then
									return
								end
								arg = api.WhichPlot(arg)
								if not arg then
									return
								end
							end

							if sharedState.BrokenPlots[arg.Name] then
								return true
							end
							local plotArea = arg:FindFirstChild("PlotArea")
							if not plotArea then
								return
							end
							local NinjaShuriken = api.SpawnToy("NinjaShuriken")
							if not NinjaShuriken then
								return
							end
							local stickyPart = NinjaShuriken and NinjaShuriken:WaitForChild("StickyPart", 0.4)
							local stickyWeld = stickyPart and stickyPart:WaitForChild("StickyWeld", 0.4)
							local cframe = CFrame.new(1099511627776, 1099511627776, 1099511627776)

							if arg.Name == "Plot5" then
								cframe = CFrame.new(2147483648, 2147483648, 2147483648)
							end

							if not stickyWeld or not api.SNO(stickyPart) then
								return
							end
							remotes.StickyPartEvent:FireServer(stickyPart, plotArea, cframe)
							local now3 = tick()

							while true do
								task.wait()
								if not (stickyWeld.Part1 == plotArea and (not inPlot2 or not inPlot2.Value) or not stickyWeld.Parent or tick() - now3 > 0.8) then
									continue
								end
								break
							end

							if not stickyWeld.Parent or stickyWeld.Part1 ~= plotArea or inPlot2 and inPlot2.Value == true then
								if NinjaShuriken then
									api.DestroyToy(NinjaShuriken)
								end

								return false
							end

							sharedState.BrokenPlots[arg.Name] = NinjaShuriken

							NinjaShuriken.Destroying:Once(function()
								sharedState.BrokenPlots[arg.Name] = nil
							end)

							return NinjaShuriken
						end

						api.DestroyPlot = function(arg)
							local plotItems = workspace:FindFirstChild("PlotItems")
							if not plotItems then
								return
							end
							local value24 = plotItems:FindFirstChild(arg)
							if not value24 or not next(value24:GetChildren()) then
								return
							end
							local YouDecoy = api.SpawnToy("YouDecoy")
							if not YouDecoy then
								return
							end
							YouDecoy.Name = "HouseBreakerRSC"
							local humanoidRootPart = YouDecoy:WaitForChild("HumanoidRootPart", 0.4)
							if not humanoidRootPart or not api.SNO(humanoidRootPart) then
								api.DestroyToy(YouDecoy)
								return false
							end
							api.RNO(humanoidRootPart)
							local bodyVelocity2 = Instance.new("BodyVelocity")
							bodyVelocity2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
							bodyVelocity2.Velocity = Vector3.zero
							bodyVelocity2.Parent = humanoidRootPart
							local bodyAngularVelocity = Instance.new("BodyAngularVelocity")
							bodyAngularVelocity.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
							bodyAngularVelocity.AngularVelocity = Vector3.new(500000, 500000, 500000)
							bodyAngularVelocity.Parent = humanoidRootPart

							for _, child in ipairs(value24:GetChildren()) do
								if not (not child:IsA("Model") or not YouDecoy.Parent) then
									local primaryPart = child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")

									if primaryPart then
										local now3 = tick()

										repeat
											humanoidRootPart.CFrame = primaryPart.CFrame
											task.spawn(api.RepositionLimbs, YouDecoy, true)
											RunService.Heartbeat:Wait()
										until tick() - now3 > 0.25
									end
								end
							end

							bodyVelocity2:Destroy()
							bodyAngularVelocity:Destroy()
							api.DestroyToy(YouDecoy)
						end

						api.ClaimPlot = function(arg)
							local plots = workspace:FindFirstChild("Plots")
							if not plots then
								return
							end

							if api.OwnedPlot(localPlayer) then
								return
							end
							local value24 = plots:FindFirstChild(arg)
							if not value24 then
								return
							end

							if api.CheckPlot(value24) then
								return
							end
							local plotSign = value24:FindFirstChild("PlotSign")
							if not plotSign then
								return
							end
							local sign = plotSign:FindFirstChild("Sign")
							if not sign then
								return
							end
							local plus = sign:FindFirstChild("Plus")
							if not plus then
								return
							end
							local plusGrabPart = plus:FindFirstChild("PlusGrabPart")
							if not plusGrabPart then
								return
							end
							api.SNO(plusGrabPart)
							return plusGrabPart:FindFirstChild("AnchoredPartGrab") and plusGrabPart.AnchoredPartGrab.Value == localPlayer.Name
						end

						api.IsNetworkOwner = function(arg)
							if not (arg and arg:IsA("BasePart")) then
								return
							end
							local assemblyRootPart = arg.AssemblyRootPart or arg
							return not assemblyRootPart.Anchored and assemblyRootPart.ReceiveAge == 0
						end

						api.IsPartOwner = function(arg)
							if not (arg and arg:IsA("BasePart")) then
								return
							end
							local value24 = sharedState.PartOwnerCache[arg]
							if value24 and value24.Parent then
								return value24.Value == localPlayer.Name
							end
							local parent2 = arg.Parent
							local head = arg.Name == "HumanoidRootPart" and parent2 and parent2:FindFirstChild("Head")
							head = head and head:FindFirstChild("PartOwner")
							if head and head.Value == localPlayer.Name then
								sharedState.PartOwnerCache[arg] = head
								return true
							end
							local partOwner = arg:FindFirstChild("PartOwner")
							if partOwner and partOwner.Value == localPlayer.Name then
								sharedState.PartOwnerCache[arg] = partOwner
								return true
							end
							parent2 = parent2 and parent2:FindFirstChild("PartOwner", true)
							if parent2 then
								sharedState.PartOwnerCache[arg] = parent2
								return parent2.Value == localPlayer.Name
							end
							return false
						end

						api.IsProtectedPlayer = function(arg, arg2)
							local state12 = sharedState.AdminImmune[arg] == true

							if not state12 then
								state12 = arg2 == true and featureState.WhitelistedBypass and sharedState.Whitelisted[arg] == true
							end

							return state12
						end

						do
							local weakCache = setmetatable({}, { __mode = "k" })

							api.GetCustomVelocity = function(arg)
								local now3 = os.clock()
								local position = arg.Position
								local value24 = weakCache[arg]
								if not value24 then
									weakCache[arg] = { Position = position, Time = now3, Linear = Vector3.zero }
									return Vector3.zero
								end
								local num36 = now3 - value24.Time
								if num36 < 0.001 then
									return value24.Linear
								end
								local num37 = (position - value24.Position) / num36

								if num36 > 0.25 or num37.Magnitude > 300 then
									value24.Linear = Vector3.zero
								else
									value24.Linear = value24.Linear:Lerp(num37, 1 - math.exp(-num36 * 40))

									if value24.Linear.Magnitude < 0.05 then
										value24.Linear = Vector3.zero
									end
								end

								value24.Position = position
								value24.Time = now3
								return value24.Linear
							end
						end
					end

					api.PredictCFrame = function(arg, arg2)
						local cFrame2 = arg2 or arg.CFrame
						if not featureState.PositionPrediction then
							return cFrame2
						end
						local num36 = math.clamp(localPlayer:GetNetworkPing(), 0, 0.35)
						return cFrame2 + api.GetCustomVelocity(arg) * num36
					end

					api.Grab = function(arg, arg2)
						local value24, value25, value26 = api.Char()
						if not value25 or not value26 or value26.Health == 0 or not arg or not arg.Parent or not arg:IsA("BasePart") then
							return
						end
						local num36 = (arg2 or value25.CFrame) * CFrame.new(0, 1.593, 0)
						local cframe = api.PredictCFrame(arg)

						if not featureState.DirectGrab then
							cframe = CFrame.new(num36.Position, cframe.Position)
						end

						remotes.SetNetworkOwner:FireServer(arg, cframe)
					end

					api.SNO = function(arg, arg2, arg3)
						local value24, value25, value26 = api.Char()
						local head = value24 and value24:FindFirstChild("Head")
						local ragdolled = value26 and value26:FindFirstChild("Ragdolled")
						if not (head and ragdolled and value25 and value26 and value26.Health > 0) then
							return false
						end

						if not arg or not arg:IsA("BasePart") or not arg.Parent or api.GetMagnitude(arg, workspace.SpawnLocation) > 10000000 then
							return false
						end

						if api.IsPartOwner(arg) then
							return true
						end

						if sharedState.States.Owning or arg3 and not arg3() then
							return false
						end
						local state12 = false
						local cframe = CFrame.new()
						local cframe2 = CFrame.new()
						local cframe3 = CFrame.new()
						local connection = nil

						if (value25.Position - arg.Position).Magnitude >= 31 then
							state12 = true
						end

						local state13 = arg.Name == "HumanoidRootPart" or arg.Name == "Torso"
						local value27 = nil

						if state13 then
							local value28 = Players:FindFirstChild(arg.Parent.Name)
							value27 = nil

							if value28 then
								local value29, value30, value31 = api.Char(value28)
								if not value31 or value31.Health == 0 then
									return false
								end
								local inPlot2 = value28:FindFirstChild("InPlot")
								inPlot2 = inPlot2 and inPlot2.Value == true
								value27 = nil

								if inPlot2 then
									value27 = api.BreakPlot(value28)
									if not value27 then
										return false
									end
								end
							end
						end

						sharedState.States.Owning = true

						local function func21()
							cframe2 = value25.CFrame
							cframe = head.CFrame
							cframe3 = value25.CFrame

							RunService:BindToRenderStep("RSCClient", Enum.RenderPriority.Camera.Value - 1, function()
								value25.CFrame = cframe2
								head.CFrame = cframe
							end)

							connection = RunService.Heartbeat:Connect(function()
								cframe2 = value25.CFrame
								cframe = head.CFrame
								value25.CFrame = cframe3
								head.CFrame = cframe3
							end)
						end

						local function func22()
							RunService:UnbindFromRenderStep("RSCClient")

							if connection then
								connection:Disconnect()
								connection = nil
							end

							head.CFrame = cframe
							value25.CFrame = cframe2
						end

						local ok, result = pcall(function()
							if state12 then
								func21()
							end

							arg2 = arg2 or 0.65
							local now3 = tick()

							while not unloaded and arg.Parent and not api.IsPartOwner(arg) and value26.Health ~= 0 and value25.Parent and (not arg3 or arg3()) and tick() - now3 < arg2 do
								if state12 then
									cframe3 = api.PredictCFrame(arg) - Vector3.new(0, 22, 0)
								end

								RunService.Heartbeat:Wait()
								local grab = api.Grab
								local value28

								if state12 then
									value28 = cframe3
								else
									value28 = nil
								end

								grab(arg, value28)
							end
						end)

						if state12 then
							pcall(func22)
						end

						if value27 then
							task.delay(1, api.DestroyToy, value27)
						end

						sharedState.States.Owning = false
						if not ok then
							return warn(result)
						end
						return api.IsPartOwner(arg)
					end

					api.RNO = function(arg)
						remotes.DestroyGrabLine:FireServer(arg)
					end

					api.DisableEndGrabEarly = function()
						local grabEvents = ReplicatedStorage:FindFirstChild("GrabEvents")
						if not grabEvents then
							return
						end
						local endGrabEarly = grabEvents:FindFirstChild("EndGrabEarly")
						if endGrabEarly == remoteEvent then
							return endGrabEarly
						end

						if endGrabEarly then
							endGrabEarly:Destroy()
						end

						remoteEvent = Instance.new("RemoteEvent")
						remoteEvent.Name = "EndGrabEarly"
						remoteEvent.Parent = grabEvents
						return remoteEvent
					end

					do
						local function func21(arg)
							return #tostring(arg) / 1000000
						end

						api.FormatPlayer = function(arg, arg2, arg3)
							local value24

							if type(arg) ~= "string" then
								value24 = arg
							else
								value24 = Players:FindFirstChild(arg)
							end

							if value24 == nil then
								return "???"
							end

							if value24 == localPlayer and arg3 then
								return "You"
							end
							local text6 = "%*%* (@%*)"
							local format = text6.format
							local displayName = value24.DisplayName
							local text7

							if arg2 then
								text7 = "\n"
							else
								text7 = ""
							end

							return (format(text6, displayName, text7, value24.Name))
						end

						local baseFormatPlayer = api.FormatPlayer
						local streamerNameCache = setmetatable({}, { __mode = "k" })
						local streamerNameCount = 0
						local streamerFriends = setmetatable({}, { __mode = "k" })

						local function streamerTargetActive(value24)
							if not value24 or not toggles.StreamerMode or not toggles.StreamerMode.Value then
								return false
							end

							local streamerScope = configValues.StreamerScope

							if streamerScope == "only You" then
								return value24 == localPlayer
							end

							return true
						end

						api.FormatPlayer = function(arg, arg2, arg3)
							local value24

							if type(arg) ~= "string" then
								value24 = arg
							else
								value24 = Players:FindFirstChild(arg)
							end

							if streamerTargetActive(value24) then
								local streamerName = streamerNameCache[value24]

								if not streamerName then
									streamerNameCount += 1
									local streamerNick = configValues.StreamerNickname
								if streamerNick == nil or streamerNick == "" then
									streamerNick = "redacted"
								end
								streamerName = streamerNick .. streamerNameCount
									streamerNameCache[value24] = streamerName
								end

								return ("%s%s (@%s)"):format(streamerName, arg2 and "\n" or "", streamerName)
							end

							return baseFormatPlayer(arg, arg2, arg3)
						end

						task.spawn(function()
							while task.wait(5) do
								if unloaded then
									return
								end

								if not toggles.StreamerMode or not toggles.StreamerMode.Value or configValues.StreamerScope ~= "Friends" then
									continue
								end

								for _, value25 in Players:GetPlayers() do
									if value25 ~= localPlayer and streamerFriends[value25] == nil then
										local ok, isFriend = pcall(localPlayer.IsFriendsWith, localPlayer, value25.UserId)

										if ok then
											streamerFriends[value25] = isFriend and true or false
										end
									end
								end
							end
						end)

						api.PacketHandler = function(arg, arg2, arg3)
							if arg == localPlayer then
								return
							end

							if typeof(arg2) ~= "string" and typeof(arg2) ~= "number" then
								return
							end
							local text6 = tostring(arg2)
							if #text6 < 400 then
								return
							end
							local table16 = sharedState.PacketData[arg]

							if not table16 then
								table16 = {}
								sharedState.PacketData[arg] = table16
							end

							local now3 = tick()
							local lastSize = #text6
							local preview = string.sub(text6, 1, 15)
							local value24 = api.FormatPlayer(arg)
							local text7 = string.format("%.2f", func21(text6))
							local text8

							if arg3 == "CGL" then
								text8 = "Silent"
							else
								text8 = "Normal"
							end

							local method = text8

							if not table16.IsLagging then
								table16.IsLagging = true
								table16.SizeChanged = false
								notify("Player: " .. value24 .. "\n" .. "Status: Started packet lagging\n" .. "Method: " .. method .. "\n" .. "Packet Size: " .. text7 .. " MB\n" .. "Preview: " .. preview, "Packet Lag Detected", nil, 7)
							end

							if table16.LastSize then
								local num36 = math.abs(lastSize - table16.LastSize)

								if num36 >= 25000 and not table16.SizeChanged then
									table16.SizeChanged = true
									notify("Player: " .. value24 .. "\n" .. "Status: Packet size changed\n" .. "Method: " .. method .. "\n" .. "New Packet Size: " .. text7 .. " MB\n" .. "Difference: " .. math.floor(num36 / 1024) .. " KB\n" .. "Preview: " .. preview, "Packet Size Changed", nil, 6)
								end
							end

							table16.LastTime = now3
							table16.LastSize = lastSize

							if table16.LagCheck then
								task.cancel(table16.LagCheck)
							end

							table16.LagCheck = task.delay(8, function()
								if not sharedState.PacketData[arg] then
									return
								end
								local lastTime = table16.LastTime

								if tick() - lastTime >= 8 then
									table16.IsLagging = false
									table16.SizeChanged = false
									table16.LagCheck = nil
									table16.LastSize = nil
									notify("Player: " .. value24 .. "\n" .. "Status: Stopped packet lagging\n" .. "Method: " .. method, "Packet Lag Ended")
								end
							end)
						end
					end

					api.LineLagHandler = function(arg, lastPart, arg2)
						if typeof(lastPart) ~= "Instance" or typeof(arg2) ~= "CFrame" or arg == localPlayer then
							return
						end
						local table16 = sharedState.LineData[arg]

						if not table16 then
							table16 = {
								Count = 0,
								FirstTime = 0,
								LastPart = nil,
								PartSwitches = 0,
								IsLagging = false,
								LastTime = 0,
								Initialized = false,
								NotificationCooldown = 0,
							}

							sharedState.LineData[arg] = table16
						end

						local num36 = 2
						local num37 = 3
						local now3 = tick()
						local value24 = api.FormatPlayer(arg)

						if not table16.Initialized then
							table16.FirstTime = now3
							table16.Initialized = true
							return
						end

						if now3 - table16.FirstTime < 1 then
							return
						end
						local position = arg2.Position
						local num38 = math.abs(position.X) + math.abs(position.Y) + math.abs(position.Z)
						local state12 = lastPart and lastPart:IsA("BasePart") and lastPart.CanQuery == false

						if table16.LastPart and table16.LastPart ~= lastPart then
							table16.PartSwitches = table16.PartSwitches + 1
						end

						table16.LastPart = lastPart

						if now3 - table16.FirstTime > 2 then
							table16.FirstTime = now3
							table16.Count = 0
							table16.PartSwitches = 0
						end

						table16.Count = table16.Count + 1
						table16.LastTime = now3

						if table16.Count >= 20 and (num38 > 10000 or table16.PartSwitches >= 10 or state12) and not table16.IsLagging and now3 - table16.NotificationCooldown >= num37 then
							table16.IsLagging = true
							table16.NotificationCooldown = now3
							notify("Player: " .. value24 .. "\nStatus: Line lag started", "Line Lag Detected")
						end

						if table16.LagCheck then
							task.cancel(table16.LagCheck)
							table16.LagCheck = nil
						end

						if table16.IsLagging then
							table16.LagCheck = task.delay(2, function()
								if not sharedState.LineData[arg] then
									return
								end

								if not table16.IsLagging then
									return
								end

								if tick() - (table16.LastTime or 0) >= num36 then
									table16.IsLagging = false
									table16.Count = 0
									table16.PartSwitches = 0
									local notificationCooldown = table16.NotificationCooldown

									if tick() - notificationCooldown >= num37 then
										table16.NotificationCooldown = tick()
										notify("Player: " .. value24 .. "\nStatus: Line lag stopped", "Line Lag Ended")
									end
								end
							end)
						end
					end

                    api.QueueTeleport = function(antiLag, reload)
                        local queue = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)
                        if type(queue) ~= "function" then
                            if reload then notify("This executor does not support queue_on_teleport") end
                            return false
                        end
                        if reload and not reloadPath then
                            notify("Local reload is unavailable: file persistence failed")
                            return false
                        end
                        local source = string.format([[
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
if %s then
    local env = getgenv and getgenv() or _G
    env.ResonanceRunning = false
    env.ResonanceStarting = false
    local source = assert(readfile, "readfile unavailable")(%q)
    local run, message = loadstring(source, "@Resonance")
    assert(run, message)
    run()
end
]], tostring(antiLag == true), tostring(reload == true), reloadPath or "")
                        local ok, err = pcall(queue, source)
                        if not ok then notify("Unable to queue teleport: " .. tostring(err)) end
                        return ok
                    end

					api.Rejoin = function(arg, arg2)
						if not jobId or jobId == "" then
							notify("Job ID not found! This might be because your executor is protecting you from other people joining your server. Couldn't rejoin")
							return
						end
						api.QueueTeleport(arg, arg2)

						if #sharedState.PlayerList <= 1 then
							localPlayer:Kick("\nRejoining...")
							task.wait()
							TeleportService:Teleport(placeId, localPlayer)
						else
							TeleportService:TeleportToPlaceInstance(placeId, jobId, localPlayer)
						end
					end

					methodQueue.Compact = function(arg)
						local items = {}
						local tail = 0

						for i = arg.Head, arg.Tail do
							local value24 = arg.Items[i]

							if value24 then
								tail += 1
								items[tail] = value24
							end
						end

						arg.Items = items
						arg.Head = 1
						arg.Tail = tail
					end

					methodQueue.Enqueue = function(arg, arg2, arg3, arg4)
						if not (arg and arg2 and arg3) then
							return
						end
						arg4 = arg4 or arg
						local table16 = methodQueue.Workers[arg]

						if not table16 then
							table16 = { Items = {}, Pending = {}, Head = 1, Tail = 0, Running = false }
							methodQueue.Workers[arg] = table16
						end

						local num36 = methodQueue.Generations[arg4] or 0
						local value24 = table16.Pending[arg3]
						if value24 and value24.Owner == arg4 and value24.Epoch == methodQueue.Epoch and value24.Generation == num36 then
							return
						end
						local table17 = { Callback = arg2, Player = arg3, Owner = arg4, Epoch = methodQueue.Epoch, Generation = num36 }
						table16.Tail = table16.Tail + 1
						table16.Items[table16.Tail] = table17
						table16.Pending[arg3] = table17
						if table16.Running then
							return
						end
						table16.Running = true

						task.spawn(function()
							while not unloaded do
								local value25 = table16.Items[table16.Head]

								if value25 then
									table16.Items[table16.Head] = nil
									table16.Head = table16.Head + 1
									local state12 = value25.Epoch == methodQueue.Epoch

									if state12 then
										state12 = value25.Generation == (methodQueue.Generations[value25.Owner] or 0)
									end

									if state12 and value25.Player.Parent then
										local ok, result = pcall(value25.Callback, value25.Player)

										if not ok then
											warn(("[Resonance] %s failed: %s"):format(arg, tostring(result)))
										end

										task.wait()
									end

									if table16.Pending[value25.Player] == value25 then
										table16.Pending[value25.Player] = nil
									end

									if table16.Head > 128 and table16.Head > table16.Tail / 2 then
										methodQueue.Compact(table16)
									end

									continue
								end

								break
							end

							table16.Items = {}
							table16.Pending = {}
							table16.Head = 1
							table16.Tail = 0
							table16.Running = false
						end)
					end

					methodQueue.Cancel = function(arg)
						methodQueue.Generations[arg] = (methodQueue.Generations[arg] or 0) + 1
					end

					methodQueue.CancelAll = function()
						methodQueue.Epoch = methodQueue.Epoch + 1

						for _, worker in pairs(methodQueue.Workers) do
							worker.Pending = {}
						end
					end

					api.IsTerminalDisconnect = function()
						local ok, result = pcall(GuiService.GetErrorCode, GuiService)

						if not ok then
							ok, result = pcall(GuiService.GetErrorType, GuiService)
						end

						if not ok then
							return false
						end
						local value

						if typeof(result) == "EnumItem" then
							value = result.Value
						else
							value = tonumber(result)
						end

						return value ~= nil and value >= Enum.ConnectionError.DisconnectErrors.Value and value < Enum.ConnectionError.PlacelaunchErrors.Value
					end

					api.AimRaycastParams = RaycastParams.new()
					api.AimRaycastParams.FilterType = Enum.RaycastFilterType.Exclude

					api.GetAimTarget = function()
						local aimSettings = sharedState.AimSettings
						local character = localPlayer.Character
						local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
						if not humanoidRootPart then
							return nil
						end
						local position = currentCamera.CFrame.Position
						local position2 = humanoidRootPart.Position
						local x = mouse.X
						local y = mouse.Y

						if uiLib.IsMobile then
							x = currentCamera.ViewportSize.X / 2
							y = currentCamera.ViewportSize.Y / 2
						end

						local worldToViewportPoint

						if uiLib.IsMobile then
							worldToViewportPoint = currentCamera.WorldToViewportPoint
						else
							worldToViewportPoint = currentCamera.WorldToScreenPoint
						end

						local num36 = aimSettings.FOVRadius * aimSettings.FOVRadius
						local num37 = aimSettings.SADist * aimSettings.SADist
						local aimRaycastFilter = sharedState.AimRaycastFilter
						local aimRaycastParams = api.AimRaycastParams
						local huge = math.huge
						local value24 = nil

						for _, value25 in pairs(sharedState.PlayerList) do
							if value25 ~= localPlayer and value25.Character and not api.IsProtectedPlayer(value25, true) then
								local inPlot2 = value25:FindFirstChild("InPlot")

								if not (inPlot2 and inPlot2.Value) then
									local value26 = value25.Character:FindFirstChild(aimSettings.TargetPart)
									local humanoid = value25.Character:FindFirstChild("Humanoid")

									if value26 and humanoid and humanoid.Health > 0 then
										local value27, value28 = worldToViewportPoint(currentCamera, value26.Position)

										if value28 then
											local num38 = value27.X - x
											local num39 = value27.Y - y

											if num38 * num38 + num39 * num39 <= num36 then
												local character2 = value25.Character
												aimRaycastFilter[1] = character
												aimRaycastFilter[2] = character2
												aimRaycastParams.FilterDescendantsInstances = aimRaycastFilter
												local position3 = value26.Position

												if not workspace:Raycast(position, position3 - position, aimRaycastParams) then
													local num40 = position2 - position3
													local value29 = num40:Dot(num40)

													if value29 < huge and value29 <= num37 then
														huge = value29
														value24 = value25
													end
												end
											end
										end
									end
								end
							end
						end

						return value24
					end

					api.Click = function()
						if not uiLib.IsMobile then
							if mouse1click then
								return mouse1click()
							end
							mouse1press()
							task.wait()

							if mouse1release then
								mouse1release()
							end

							return
						end

						if pcall(function()
							ContextActionService:CallFunction("Grab", Enum.UserInputState.Begin, game)
						end) then
							return
						end
						local button = ContextActionService:GetButton("Grab")
						if not button or not button.Visible then
							return
						end
						local num36 = button.AbsolutePosition + button.AbsoluteSize / 2
						VirtualInputManager:SendTouchEvent(1, 0, num36.X, num36.Y)
						RunService.RenderStepped:Wait()
						VirtualInputManager:SendTouchEvent(1, 2, num36.X, num36.Y)
					end

					api.TweenFOV = function(arg, arg2)
						if tween then
							tween:Cancel()
							tween = nil
						end

						local num36 = math.clamp(arg, 1, 120)
						tween = TweenService:Create(currentCamera, TweenInfo.new(arg2 or 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { FieldOfView = num36 })
						tween:Play()
						return tween
					end
				end

				do
					api.SetFOV = function(arg, arg2)
						if arg2 then
							configValues.ZoomFOV = math.clamp(arg, configValues.ZoomMinFOV, configValues.ZoomMaxFOV)
							return api.TweenFOV(configValues.ZoomFOV, 0.2)
						end
						fieldOfView = math.clamp(arg, 30, 120)
						if not featureState.Zoom then
							return api.TweenFOV(fieldOfView, 0.25)
						end
					end

					api.UpdateZoomCamera = function(arg)
						if unloaded then
							pcall(function()
								RunService:UnbindFromRenderStep("RSCZoom")
							end)

							return
						end

						if not featureState.Zoom or currentCamera.CameraType == Enum.CameraType.Scriptable then
							cFrame = nil
							return
						end
						local cFrame2 = currentCamera.CFrame
						if not cFrame then
							cFrame = cFrame2
							return
						end
						cFrame = cFrame:Lerp(cFrame2, math.clamp(1 - math.exp(-(configValues.ZoomCameraSmoothness or 14) * (arg or 0.016666666666666666)), 0, 1))
						currentCamera.CFrame = cFrame
					end

					pcall(function()
						RunService:UnbindFromRenderStep("RSCZoom")
					end)

					do
						local value24 = nil
						local value25 = nil
						local value26 = nil
						local value27 = nil
						local value28 = nil
						local value29 = nil

						local function createPart(name)
							local part4 = Instance.new("Part")
							part4.Name = name
							part4.Anchored = true
							part4.CanCollide = false
							part4.CanQuery = false
							part4.CanTouch = false
							local smoothPlastic = Enum.Material.SmoothPlastic
							part4.CastShadow = false
							part4.Transparency = 0.5
							part4.Material = smoothPlastic
							part4.Parent = workspace
							return part4
						end

						local function func21(arg, arg2, arg3)
							local value30 = createPart(arg)
							value30.Size = Vector3.one * 0.05
							value30.Transparency = 1
							local table16 = {}
							local table17 = {}

							for i = 1, 3 do
								local table18 = {}

								for i2 = 1, 24 do
									local num36 = (i2 - 1) / 24 * 3.1415926535897931 * 2
									local num37 = math.cos(num36) * arg2
									local num38 = math.sin(num36) * arg2
									local attachment = Instance.new("Attachment", value30)
									local vector

									if i == 1 then
										vector = Vector3.new(num37, num38, 0)
									elseif i == 2 then
										vector = Vector3.new(num37, 0, num38)
									else
										vector = Vector3.new(0, num37, num38)
									end

									attachment.Position = vector
									table18[i2] = attachment
									table16[#table16 + 1] = { attachment, i, num36 }
								end

								for i2 = 1, 24 do
									local beam = Instance.new("Beam", value30)
									local value31 = table18[i2]
									local value32 = table18[i2 % 24 + 1]
									beam.Attachment0 = value31
									beam.Attachment1 = value32
									local colorSequence = ColorSequence.new(arg3)
									local numberSequence = NumberSequence.new(0.5)
									beam.Color = colorSequence
									beam.Transparency = numberSequence
									local wrap = Enum.TextureMode.Wrap
									beam.Texture = sharedState.LineTypes.Dots
									beam.TextureMode = wrap
									beam.TextureLength = 0.75
									beam.Width0 = 0.12
									beam.Width1 = 0.12
									beam.FaceCamera = true
									table17[#table17 + 1] = beam
								end
							end

							return value30, table16, table17
						end

						api.UpdateAuraVisuals = function()
							local value30
							value30, value30 = api.Char()
							if not value30 then
								return
							end

							if value24 then
								value24.CFrame = CFrame.new(value30.Position)
							end

							if value25 then
								value25.CFrame = CFrame.new(value30.Position)
							end
						end

						api.UpdateAuraVisualSettings = function()
							local function func22(arg, arg2, arg3, arg4)
								local value30 = ipairs
								arg2 = arg2 or {}

								for _, value31 in value30(arg2) do
									value31.Color = ColorSequence.new(arg4)
								end

								local value31 = ipairs
								arg = arg or {}

								for _, value32 in value31(arg) do
									local num36 = math.cos(value32[3]) * arg3
									local num37 = math.sin(value32[3]) * arg3
									local value33 = value32[1]
									local vector

									if value32[2] == 1 then
										vector = Vector3.new(num36, num37, 0)
									elseif value32[2] == 2 then
										vector = Vector3.new(num36, 0, num37)
									else
										vector = Vector3.new(0, num36, num37)
									end

									value33.Position = vector
								end
							end

							func22(value26, value27, configValues.AuraDistance, sharedState.AuraVisualSettings.AuraColor)
							func22(value28, value29, configValues.ToyAuraDistance, sharedState.AuraVisualSettings.ToyAuraColor)
						end

						api.RefreshAuraVisuals = function()
							if value24 then
								value24:Destroy()
								value24 = nil
							end

							if value25 then
								value25:Destroy()
								value25 = nil
							end

							value26 = nil
							value27 = nil
							value28 = nil
							value29 = nil

							if featureState.AuraVisualizer and featureState.Aura then
								local AuraRadius, value30, value31 = func21("AuraRadius", configValues.AuraDistance, sharedState.AuraVisualSettings.AuraColor)
								value24 = AuraRadius
								value26 = value30
								value27 = value31
							end

							if featureState.ToyAuraVisualizer and featureState.ToyAuras then
								local ToyAuraRadius, value30, value31 = func21("ToyAuraRadius", configValues.ToyAuraDistance, sharedState.AuraVisualSettings.ToyAuraColor)
								value25 = ToyAuraRadius
								value28 = value30
								value29 = value31
							end

							api.UpdateAuraVisualSettings()
							api.UpdateAuraVisuals()
							local setRuntimeConnection = api.SetRuntimeConnection
							local renderStepped = RunService.RenderStepped
							local value30 = value24
							local value31

							if value24 then
								value31 = value30
							else
								value31 = value25
							end

							setRuntimeConnection("AuraVisuals", renderStepped, value31, api.UpdateAuraVisuals)
						end
					end
				end

				api.ClearAuraVisuals = function()
					local value24 = featureState
					featureState.AuraVisualizer = false
					value24.ToyAuraVisualizer = false
					api.RefreshAuraVisuals()
				end

				api.GetTriggerTarget = function()
					local aimSettings = sharedState.AimSettings
					local silentAimState = sharedState.SilentAimState
					if unloaded or not aimSettings.TriggerbotEnabled or UserInputService:GetFocusedTextBox() or workspace:FindFirstChild("GrabParts") then
						return
					end
					local value24, value25, value26 = api.Char()
					if not (value25 and value26 and value26.Health > 0) then
						return
					end
					local instance

					if featureState.SilentAim and silentAimState.RaycastActive then
						local hit = silentAimState.Hit

						if hit then
							hit = os.clock() - (silentAimState.HitTime or 0) < 0.15
						end

						if hit then
							instance = silentAimState.Hit.Instance
						else
							instance = nil
						end
					else
						instance = api.GetTarget()
					end

					if not (instance and instance.Parent) or (instance.Position - value25.Position).Magnitude > aimSettings.TriggerDist then
						return
					end
					local model = instance:FindFirstAncestorOfClass("Model")
					local playerFromCharacter = model and Players:GetPlayerFromCharacter(model)
					if not playerFromCharacter or playerFromCharacter == localPlayer or api.IsProtectedPlayer(playerFromCharacter, true) or featureState.SilentAim and not api.IsSilentAimTarget(playerFromCharacter) then
						return
					end
					local value27, value28, value29 = api.Char(playerFromCharacter)
					if value29 and value29.Health > 0 then
						return playerFromCharacter
					end
				end

				api.PlayTriggerTrick = function(arg, arg2)
					local aimSettings = sharedState.AimSettings
					local value24, value25, value26 = api.Char()
					local value27, value28, value29 = api.Char(arg2)
					local currentCamera2 = workspace.CurrentCamera
					local triggerTrick = aimSettings.TriggerTrick
					if not (value25 and value26 and value26.Health > 0 and currentCamera2 and value28 and value29 and value29.Health > 0) then
						return false
					end
					local cFrame2 = currentCamera2.CFrame
					local cameraType = currentCamera2.CameraType
					local num36 = 0
					local position = value25.Position
					local rotation = value25.CFrame.Rotation
					local autoRotate = value26.AutoRotate
					local num37

					if triggerTrick == "720 Spin" then
						num37 = 2
					else
						num37 = 1
					end

					local value30 = num37
					local num38 = 0.175 * value30 / math.clamp(aimSettings.TriggerTrickSpeed, 0.75, 2)

					local ok, result = pcall(function()
						aimSettings.TriggerSpinning = true
						local value31 = value26
						currentCamera2.CameraType = Enum.CameraType.Scriptable
						value31.AutoRotate = false

						repeat
							num36 += RunService.RenderStepped:Wait()
							if unloaded or value26.Health <= 0 or not aimSettings.TriggerbotEnabled or not aimSettings.TriggerTricks or aimSettings.TriggerVersion ~= arg or localPlayer.Character ~= value24 or workspace:FindFirstChild("GrabParts") then
								return false
							end

							if workspace.CurrentCamera ~= currentCamera2 or arg2.Character ~= value27 or not value28.Parent or value29.Health <= 0 then
								return false
							end

							if UserInputService:GetFocusedTextBox() or api.IsProtectedPlayer(arg2, true) or featureState.SilentAim and not api.IsSilentAimTarget(arg2) or (value28.Position - value25.Position).Magnitude > aimSettings.TriggerDist then
								return false
							end
							local num39 = math.min(num36 / num38, 1)
							local num40 = cFrame2.Position + value25.Position - position
							if (value28.Position - num40).Magnitude < 0.001 then
								return false
							end
							local value32 = cFrame2.Rotation:Lerp(CFrame.lookAt(num40, value28.Position).Rotation, num39)
							local num41

							if triggerTrick == "180 Flick" then
								num41 = math.sin(num39 * 3.1415926535897931) * 3.1415926535897931
							else
								num41 = num39 * 3.1415926535897931 * 2 * value30
							end

							currentCamera2.CFrame = CFrame.new(num40) * CFrame.Angles(0, num41, 0) * value32
							local num42 = currentCamera2.CFrame.LookVector * Vector3.new(1, 0, 1)

							if num42.Magnitude > 0.001 then
								value25.CFrame = CFrame.lookAt(value25.Position, value25.Position + num42)
							end
						until num36 >= num38

						return true
					end)

					aimSettings.TriggerSpinning = false

					if value26.Parent then
						value26.AutoRotate = autoRotate
					end

					if not (ok and result) and value25.Parent then
						value25.CFrame = CFrame.new(value25.Position) * rotation
					end

					if currentCamera2.Parent then
						if not (ok and result) then
							currentCamera2.CFrame = cFrame2 + value25.Position - position
						end

						currentCamera2.CameraType = cameraType
					end

					return ok and result
				end

				api.UpdateTriggerbot = function()
					local aimSettings = sharedState.AimSettings
					if aimSettings.TriggerBotDebounce then
						return
					end
					local value24 = api.GetTriggerTarget()
					if not value24 then
						return
					end
					local character = localPlayer.Character
					local triggerVersion = aimSettings.TriggerVersion
					aimSettings.TriggerBotDebounce = true

					task.spawn(function()
						pcall(function()
							task.wait(aimSettings.TriggerDelay)
							if aimSettings.TriggerVersion ~= triggerVersion or localPlayer.Character ~= character or api.GetTriggerTarget() ~= value24 then
								return
							end

							if aimSettings.TriggerTricks then
								if not api.PlayTriggerTrick(triggerVersion, value24) then
									return
								end
								RunService.Heartbeat:Wait()
							end

							if aimSettings.TriggerVersion ~= triggerVersion or localPlayer.Character ~= character or api.GetTriggerTarget() ~= value24 then
								return
							end
							local triggerHitchance = aimSettings.TriggerbotHitchance or 100

						if triggerHitchance < 100 and math.random(1, 100) > triggerHitchance then
							task.wait(aimSettings.TriggerCooldown or 0.4)
							return
						end

						api.Click()
						task.wait(0.2)

							while not unloaded and aimSettings.TriggerbotEnabled and aimSettings.TriggerVersion == triggerVersion and localPlayer.Character == character and workspace:FindFirstChild("GrabParts") do
								task.wait()
							end

							if not unloaded and aimSettings.TriggerVersion == triggerVersion then
								task.wait(aimSettings.TriggerCooldown)
							end
						end)

						aimSettings.TriggerBotDebounce = false
					end)
				end

				api.UpdateAimAssist = function()
					local aimSettings = sharedState.AimSettings
					local grabParts = workspace:FindFirstChild("GrabParts")
					local viewportSize = currentCamera.ViewportSize
					local vector2 = Vector2.new(viewportSize.X / 2, viewportSize.Y / 2)
					local frame2 = zoomOverlay.Frame

					if aimSettings.FOVEnabled then
						local num36 = aimSettings.FOVRadius * 2
						local udim2 = UDim2.fromOffset(num36, num36)
						local udim22 = UDim2.fromOffset(vector2.X, vector2.Y)

						if not frame2.Visible then
							frame2.Visible = true
						end

						if frame2.Size ~= udim2 then
							frame2.Size = udim2
						end

						if frame2.Position ~= udim22 then
							frame2.Position = udim22
						end
					elseif frame2.Visible then
						frame2.Visible = false
					end

					if grabParts and not aimSettings.AimDebounce then
						local grabPart = grabParts:FindFirstChild("GrabPart")
						grabPart = grabPart and grabPart:FindFirstChild("WeldConstraint")
						grabPart = grabPart and grabPart.Part1

						if grabPart and grabPart.Parent and Players:GetPlayerFromCharacter(grabPart.Parent) then
							aimSettings.AimDebounce = true

							task.spawn(function()
								while true do
									task.wait()
									if not (unloaded or not grabParts.Parent) then
										continue
									end
									break
								end

								task.wait(0.3)
								aimSettings.AimDebounce = false
							end)
						end

						return
					end

					if aimSettings.AimbotEnabled and not aimSettings.AimDebounce and not aimSettings.TriggerSpinning then
						local alwaysOn = aimSettings.AlwaysOn

						if not alwaysOn then
							local aimbotKeybind = options.AimbotKeybind

							if aimbotKeybind and aimbotKeybind.Toggled then
								alwaysOn = true
							elseif typeof(aimSettings.AimKey) == "EnumItem" then
								if aimSettings.AimKey.EnumType == Enum.KeyCode then
									alwaysOn = UserInputService:IsKeyDown(aimSettings.AimKey)
								elseif aimSettings.AimKey.EnumType == Enum.UserInputType then
									alwaysOn = UserInputService:IsMouseButtonPressed(aimSettings.AimKey)
								end
							end
						end

						local value24 = alwaysOn and api.GetAimTarget()

						if value24 and value24.Character and value24.Character:FindFirstChild(aimSettings.TargetPart) then
							local smoothness = aimSettings.Smoothness
							currentCamera.CFrame = currentCamera.CFrame:Lerp(CFrame.new(currentCamera.CFrame.Position, value24.Character[aimSettings.TargetPart].Position), smoothness)
						end
					end

					if aimSettings.TriggerbotEnabled and not grabParts then
						api.UpdateTriggerbot()
					end
				end

				api.UpdateAimConnection = function()
					local aimSettings = sharedState.AimSettings
					local fovEnabled = aimSettings.FOVEnabled or aimSettings.AimbotEnabled or aimSettings.TriggerbotEnabled
					api.SetRuntimeConnection("AimAssist", RunService.RenderStepped, fovEnabled, api.UpdateAimAssist)

					if not fovEnabled and zoomOverlay.Frame.Visible then
						zoomOverlay.Frame.Visible = false
					end
				end

				api.IsSilentAimTarget = function(arg)
					return arg and arg ~= localPlayer and not api.IsProtectedPlayer(arg, featureState.SilentAimIgnoreWhitelist) and (not featureState.SilentAimTargetsOnly or sharedState.SelectedSilentAimPlayers[arg])
				end

				api.ApplySilentAimPlayer = function(arg)
					if arg == localPlayer then
						return
					end
					local value24, value25 = api.Char(arg)
					local silentAimState = sharedState.SilentAimState
					local value26 = silentAimState.Players[arg]
					local state12 = featureState.SilentAim and not silentAimState.RaycastActive and api.IsSilentAimTarget(arg)

					if value26 and (not state12 or value26.Root ~= value25) then
						if value26.Root.Parent then
							value26.Root.Size = value26.Size
							value26.Root.CustomPhysicalProperties = value26.Physics
							value26.Root.CanCollide = value26.CanCollide
						end

						silentAimState.Players[arg] = nil
						value26 = nil
					end

					if not value25 or not state12 then
						return
					end

					if not value26 or value26.Root ~= value25 then
						silentAimState.Players[arg] = {
							Root = value25,
							Size = value25.Size,
							Physics = value25.CustomPhysicalProperties,
							CanCollide = value25.CanCollide,
						}
					end

					local saimHitbox = configValues.SAIMHitbox

					if silentAimState.Size ~= saimHitbox then
						silentAimState.Size = saimHitbox
						silentAimState.HitboxSize = Vector3.new(saimHitbox, saimHitbox, saimHitbox)
						silentAimState.PhysicalProperties = PhysicalProperties.new(2.8 / saimHitbox ^ 3, 0.3, 0.5, 1, 1)
					end

					value25.Size = silentAimState.HitboxSize
					value25.CustomPhysicalProperties = silentAimState.PhysicalProperties
					value25.CanCollide = false
				end

				api.UpdateSilentAimFOV = function()
					local silentAimState = sharedState.SilentAimState
					silentAimState.Circle.Size = UDim2.fromOffset(configValues.SAIMRadius * 2, configValues.SAIMRadius * 2)
					silentAimState.Circle.Visible = not unloaded and featureState.SilentAim == true and silentAimState.RaycastActive == true and featureState.SilentAimFOV == true
				end

				api.RefreshSilentAim = function()
					for _, value24 in ipairs(sharedState.PlayerList) do
						api.ApplySilentAimPlayer(value24)
					end

					local state12 = sharedState.SilentAimState.RaycastActive == true
					local silentAimMethod = uiLib.Labels and uiLib.Labels.SilentAimMethod

					if silentAimMethod then
						local value24 = silentAimMethod
						local setText = value24.SetText
						local method

						if state12 then
							method = "Game Raycast"
						else
							method = "Hitbox (Compatibility)"
						end

						setText(value24, "Method: " .. method)
					end

					if options.SilentAimRadius then
						options.SilentAimRadius:SetVisible(state12)
					end

					if options.SilentAimSize then
						options.SilentAimSize:SetVisible(not state12)
					end

					if toggles.SilentAimFOV then
						toggles.SilentAimFOV:SetVisible(state12)
					end

					api.UpdateSilentAimFOV()
				end

				api.GetSilentAimHit = function(arg, arg2, arg3)
					local currentCamera2 = workspace.CurrentCamera
					if not currentCamera2 or type(arg) ~= "number" or arg <= 0 then
						return
					end
					arg3 = arg3 or currentCamera2.CFrame.Position
					local num36 = currentCamera2.ViewportSize / 2
					local num37 = configValues.SAIMRadius ^ 2
					local value24 = nil

					for _, value25 in ipairs(sharedState.PlayerList) do
						if api.IsSilentAimTarget(value25) then
							local value26, value27, value28 = api.Char(value25)

							if value27 and value28 and value28.Health > 0 then
								local value29, value30 = currentCamera2:WorldToViewportPoint(value27.Position)

								if value30 then
									local num38 = value29.X - num36.X
									local num39 = value29.Y - num36.Y
									local num40 = num38 * num38 + num39 * num39
									local num41 = value27.Position - arg3
									local magnitude = num41.Magnitude

									if num40 <= num37 and magnitude > 0.001 and magnitude <= arg + value27.Size.Magnitude / 2 then
										local hit = workspace:Raycast(arg3, num41.Unit * math.min(arg, magnitude + value27.Size.Magnitude / 2), arg2)

										if hit and hit.Instance:IsDescendantOf(value26) then
											num37 = num40
											value24 = hit
										end
									end
								end
							end
						end
					end

					return value24
				end

				api.SetSilentAim = function(arg)
					local silentAimState = sharedState.SilentAimState
					arg = arg and not unloaded

					if arg then
						silentAimState.Failed = nil
					end

					silentAimState.Hit = nil
					silentAimState.HitTime = nil
					api.SetRuntimeToggle("SilentAim", arg)

					api.SetRuntimeConnection("SilentAimStatus", RunService.Heartbeat, not unloaded, function()
						if silentAimState.Dirty then
							silentAimState.Dirty = nil
							api.RefreshSilentAim()
						end
					end)

					if unloaded then
						local patch = silentAimState.Patch

						if patch and getrawmetatable then
							local ok, result = pcall(getrawmetatable, game)

							if ok and result.__namecall == patch.Wrapper then
								pcall(hookmetamethod, game, "__namecall", patch.Original)
							end
						end

						silentAimState.Patch = nil
						silentAimState.Dirty = nil
						silentAimState.Failed = nil
					elseif not silentAimState.Patch and type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
						local patch = {}

						local function wrapper(arg2, ...)
							local value24 = table.pack(...)
							if unloaded or not featureState.SilentAim or not silentAimState.RaycastActive or arg2 ~= workspace or getnamecallmethod() ~= "Raycast" or checkcaller and checkcaller() then
								return patch.Original(arg2, ...)
							end
							local value25 = ...
							local value = select(2, ...)
							local value2 = select(3, ...)
							local currentCamera2 = workspace.CurrentCamera
							if not currentCamera2 or typeof(value25) ~= "Vector3" or typeof(value) ~= "Vector3" or value.Magnitude <= 0 or (value25 - currentCamera2.CFrame.Position).Magnitude >= 0.1 or value.Unit:Dot(currentCamera2.CFrame.LookVector) <= 0.999 then
								return patch.Original(arg2, table.unpack(value24, 1, value24.n))
							end
							local ok, result = pcall(getcallingscript)
							if ok and result and result.Name ~= "GrabbingScript" and result.Name ~= "RaycastModule" then
								return patch.Original(arg2, table.unpack(value24, 1, value24.n))
							end
							local ok2, hit = pcall(api.GetSilentAimHit, value.Magnitude, value2, value25)

							if ok2 and hit then
								local value26 = silentAimState
								local value27 = silentAimState
								local now3 = os.clock()
								value26.Hit = hit
								value27.HitTime = now3
								return hit
							end

							if not ok2 then
								silentAimState.Failed = true
								silentAimState.RaycastActive = false
								silentAimState.Dirty = true
							end

							local value26 = workspace.Raycast(arg2, table.unpack(value24, 1, value24.n))
							local value27 = silentAimState
							local value28 = silentAimState
							local now3 = os.clock()
							value27.Hit = value26
							value28.HitTime = now3
							return value26
						end

						if newcclosure then
							wrapper = newcclosure(wrapper)
						end

						patch.Wrapper = wrapper
						local ok, original = pcall(hookmetamethod, game, "__namecall", patch.Wrapper)

						if ok and type(original) == "function" then
							patch.Original = original
							silentAimState.Patch = patch
						end
					end

					silentAimState.RaycastActive = not unloaded and silentAimState.Patch ~= nil and not silentAimState.Failed
					api.RefreshSilentAim()
				end

				api.TrackSilentAimPlayer = function(arg)
					uiLib:GiveSignal(arg.CharacterAdded:Connect(function(character)
						local value24 = unloaded
						local state12

						if unloaded then
							state12 = value24
						else
							state12 = not featureState.SilentAim
						end

						if state12 then
							return
						end

						if not character:WaitForChild("HumanoidRootPart", 5) then
							return
						end

						if not unloaded then
							api.ApplySilentAimPlayer(arg)
						end
					end))
				end

				api.Ragdoll = function(arg)
					if not arg or not arg.Parent or sharedState.States.Ragdolling then
						return
					end
					local head = arg:FindFirstChild("Head")
					local torso = head and arg:FindFirstChild("Torso")
					local humanoid = torso and arg:FindFirstChild("Humanoid")
					humanoid = humanoid and humanoid:FindFirstChild("Ragdolled")

					if humanoid and humanoid.Value == false then
						sharedState.States.Ragdolling = true
						local ragdollRSC = toysFolder:FindFirstChild("RagdollRSC") or api.SpawnToy("PalletLightBrown")
						local soundPart = ragdollRSC and ragdollRSC:WaitForChild("SoundPart", 0.5)
						local main = soundPart and ragdollRSC:WaitForChild("Main", 0.5)
						if not main or not api.SNO(soundPart) then
							sharedState.States.Ragdolling = false
							return api.DestroyToy(ragdollRSC)
						end
						ragdollRSC.Name = "RagdollRSC"

						for _, child in pairs(ragdollRSC:GetChildren()) do
							if child:IsA("BasePart") then
								child.CanCollide = false
							end
						end

						if not main:FindFirstChild("RagdollBP") then
							local bodyPosition = Instance.new("BodyPosition")
							bodyPosition.Name = "RagdollBP"
							bodyPosition.D = 1500
							bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
							bodyPosition.Position = Vector3.new(0, 100000, 0)
							bodyPosition.Parent = main
						end

						local now3 = tick()

						while true do
							soundPart.Position = torso.Position
							soundPart.Velocity = Vector3.new(0, -10, 0)
							task.wait(0.1)
							if not (humanoid.Value or not main.Parent or not arg.Parent or not head:FindFirstChild("PartOwner") or tick() - now3 > 0.5) then
								continue
							end
							break
						end

						sharedState.States.Ragdolling = false
						return humanoid.Value
					end
				end

				api.RemoveSticky = function(arg, arg2)
					if not arg or not arg.Parent then
						return
					end

					for _, value24 in pairs(arg:QueryDescendants("BasePart")) do
						if value24.Parent then
							for _, value25 in pairs(value24:GetConnectedParts()) do
								if value25.Name == "StickyPart" then
									for _, child in pairs(value25:GetChildren()) do
										if child:IsA("TouchInterest") then
											child:Destroy()
										end
									end

									local parent2 = value25.Parent and api.FindNicePart(value25.Parent)

									if parent2 then
										if not parent2:IsDescendantOf(workspace.PlotItems) then
											api.Grab(parent2)
										end
									end
								end
							end
						end
					end

					if arg2 then
						return
					end
					local playerFromCharacter = Players:GetPlayerFromCharacter(arg)
					if not playerFromCharacter then
						return
					end
					local value24 = api.GetInventory(playerFromCharacter)
					if not value24 then
						return
					end
					local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart") or arg:FindFirstChild("Torso")
					if not humanoidRootPart then
						return
					end

					for _, value25 in value24:GetChildren() do
						if value25:IsA("Model") then
							local position = humanoidRootPart.Position

							if (value25:GetPivot().Position - position).Magnitude < 10 then
								local value26 = api.FindNicePart(value25)

								if value26 then
									api.ToggleCollisions(value25, false)
									api.Grab(value26)

									if not value25:FindFirstChild("StickyPart") then
										if not value26:FindFirstChild("RscBV") then
											local bodyVelocity2 = Instance.new("BodyVelocity")
											bodyVelocity2.Velocity = Vector3.new(0, -50000, 0)
											bodyVelocity2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
											bodyVelocity2.Name = "RscBV"
											bodyVelocity2.Parent = value26
										end

										api.PivotTo(value25, CFrame.new(0, -50000, 0))
										task.delay(1, api.RNO, value26)
									end
								end
							end
						end
					end
				end

				api.BreakLimb = function(arg, arg2)
					local state12 = arg == localPlayer
					if state12 and featureState.GucciAntiGrab then
						return notify("Can't break limbs while in Gucci!")
					end
					local value24, value25, value26 = api.Char(arg)
					local ragdolled = value26 and value26:FindFirstChild("Ragdolled")
					if not (value25 and value26 and value26.Health ~= 0 and ragdolled) then
						return
					end
					local children = value24:GetChildren()
					local state13 = false

					for _, child in ipairs(children) do
						if child:IsA("BasePart") then
							if child.Name:find("Arm") and (arg2 == "Arms" or arg2 == "All") or child.Name:find("Leg") and (arg2 == "Legs" or arg2 == "All") then
								state13 = true
								break
							end
						end
					end

					if not state13 then
						return
					end

					if state12 then
						remotes.RagdollRemote:FireServer(value25, 0.35)
						local now3 = tick()

						while true do
							task.wait()
							if not (ragdolled.Value or tick() - now3 > 0.5) then
								continue
							end
							break
						end
					elseif not (api.SNO(value25) and api.Ragdoll(value24)) then
						return
					end

					if not ragdolled.Value then
						return
					end
					local cFrame2 = value25.CFrame

					for _, child in ipairs(children) do
						if child:IsA("BasePart") then
							if child.Name:find("Arm") and (arg2 == "Arms" or arg2 == "All") then
								api.Teleport(child, CFrame.new(0, -100000, 0))
							elseif child.Name:find("Leg") and (arg2 == "Legs" or arg2 == "All") then
								api.Teleport(child, CFrame.new(0, -100000, 0))
							end
						end
					end

					task.wait(0.15)
					if not value25.Parent then
						return
					end

					if state12 then
						api.Grab(value25)
						task.wait()

						for _, value27 in children, nil, nil do
							if value27.Parent then
								api.ResetVelocity(value27)
							end
						end

						remotes.RagdollRemote:FireServer(value25, 0)
					else
						workspace.FallenPartsDestroyHeight = -10000
						api.Teleport(value25, CFrame.new(0, -11000, 0))
						task.wait()
						local value27 = workspace
						local fallenPartsDestroyHeight2

						if featureState.DestroyVoid then
							fallenPartsDestroyHeight2 = (0/0)
						else
							fallenPartsDestroyHeight2 = -100
						end

						value27.FallenPartsDestroyHeight = fallenPartsDestroyHeight2

						if value25.Parent then
							api.Teleport(value25, cFrame2)

							for _, value28 in children, nil, nil do
								if value28.Parent then
									api.ResetVelocity(value28)
								end
							end

							RunService.Heartbeat:Wait()

							for _, value28 in children, nil, nil do
								if value28.Parent then
									api.ResetVelocity(value28)
								end
							end

							if value25.Parent then
								api.RNO(value25)
							end
						end
					end
				end

				api.UpdateWalkSpeed = function(arg)
					local value24, value25, value26 = api.Char()
					local humanoidCreature = parent and parent:FindFirstChild("HumanoidCreature")

					if value26 and value26.Parent and value26.Health > 0 then
						if humanoidCreature then
							humanoidCreature.WalkSpeed = configValues.WalkSpeed
							return
						end

						if value26.MoveDirection.Magnitude > 0 then
							value24:TranslateBy(value26.MoveDirection * configValues.WalkSpeed * arg)
						end
					end
				end

				api.UpdateFlight = function()
					local value24, value25, value26 = api.Char()

					if not (value24 and value25 and value26 and value26.Health > 0) then
						if bodyVelocity or bodyGyro then
							api.StopFly()
						end

						return
					end

					if not bodyVelocity or bodyVelocity.Parent ~= value25 or not bodyGyro or bodyGyro.Parent ~= value25 then
						api.StopFly()
						api.StartFly(value25)
					end

					if not value26.Sit then
						value26.PlatformStand = true
					end

					local num36 = 0

					if UserInputService:IsKeyDown(Enum.KeyCode.W) then
						num36 = 1
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.S) then
						num36 -= 1
					end

					local num37 = 0

					if UserInputService:IsKeyDown(Enum.KeyCode.A) then
						num37 = -1
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.D) then
						num37 += 1
					end

					local num38 = 0

					if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
						num38 = 2
					end

					if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
						num38 -= 2
					end

					if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
						local value27 = value23
						local ControlModule

						if value23 then
							ControlModule = value27
						else
							ControlModule = require(localPlayer.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
						end

						value23 = ControlModule
						local moveVector = value23:GetMoveVector()
						num37 += moveVector.X
						num36 -= moveVector.Z

						if value26.Jump then
							num38 += 2
						end
					end

					local num39 = currentCamera.CFrame.RightVector * num37 + currentCamera.CFrame.LookVector * num36 + Vector3.new(0, num38, 0)

					if num39.Magnitude > 1 then
						num39 = num39.Unit
					end

					local value27 = bodyVelocity
					local velocity = bodyVelocity.Velocity
					local lerp = velocity.Lerp
					local num40 = num39 * configValues.FlightSpeed * 50
					local num41

					if num39.Magnitude > 0 then
						num41 = 0.22
					else
						num41 = 0.12
					end

					value27.Velocity = lerp(velocity, num40, num41)
					bodyGyro.CFrame = currentCamera.CFrame
				end

				do
					local value24 = nil
					local state12 = nil
					local num36 = nil
					local num = nil
					local num37 = nil
					local num38 = 0
					api.DesyncSupported = type(sethiddenproperty) == "function" and type(setfflag) == "function" and type(getfflag) == "function"

					local function func21(arg)
						for _, value25 in ipairs({ tostring(arg), arg }) do
							pcall(setfflag, "S2PhysicsSenderRate", value25)
							local ok, result = pcall(getfflag, "S2PhysicsSenderRate")
							if ok and tonumber(result) == arg then
								return true
							end
						end

						return false
					end

					local function func22()
						num38 += 1

						if value24 and value24.Parent then
							pcall(sethiddenproperty, value24, "PhysicsRepRootPart", nil)
						end

						value24 = nil
						state12 = false
						num36 = 0
					end

					local function func23()
						api.SetDesync(false)
						local desyncT = toggles.DesyncT

						if desyncT then
							desyncT:SetValue(false)
						end
					end

					api.UpdateDesync = function()
						if unloaded or not featureState.Desync then
							return
						end
						local now3 = os.clock()

						if num37 <= now3 then
							num37 = now3 + 1
							local ok, result = pcall(getfflag, "S2PhysicsSenderRate")
							if (not ok or tonumber(result) ~= 1000) and not func21(1000) then
								return func23()
							end
						end

						local value25, value26, value27 = api.Char()
						local state13 = value25 ~= localPlayer.Character
						local state14

						if state13 then
							state14 = state13
						else
							state14 = not (value25 and value25.Parent and value26 and value27 and value27.Health > 0)
						end

						if state14 then
							if value24 then
								func22()
							end

							return
						end

						if value26 ~= value24 then
							func22()
							value24 = value26
							num36 = now3 + 0.14
						end

						if state12 then
							return
						end

						if now3 < num36 then
							if not pcall(sethiddenproperty, value24, "PhysicsRepRootPart", value24) then
								return func23()
							end
							return
						end

						state12 = true
						local value28 = value24
						local value29 = num38
						if not pcall(sethiddenproperty, value28, "PhysicsRepRootPart", nil) then
							return func23()
						end
						task.wait(0.1)
						if value29 ~= num38 or unloaded or not featureState.Desync or value28 ~= value24 then
							return
						end

						if not value28.Parent or value25 ~= localPlayer.Character or value27.Health <= 0 then
							return func22()
						end

						if not pcall(sethiddenproperty, value28, "PhysicsRepRootPart", value28) then
							return func23()
						end
						state12 = false
						num36 = os.clock() + 0.14
					end

					api.SetDesync = function(arg)
						local desync = arg == true and not unloaded and api.DesyncSupported == true
						if featureState.Desync == desync then
							return
						end
						api.SetRuntimeConnection("Desync", nil, false)
						featureState.Desync = desync

						if desync then
							local ok, result = pcall(getfflag, "S2PhysicsSenderRate")

							if ok and tonumber(result) then
								num = tonumber(result)
							end

							if num == nil then
								return func23()
							end
							num37 = os.clock() + 1
							if not func21(1000) then
								return func23()
							end
						else
							func22()

							if num ~= nil then
								func21(num)
							end
						end

						api.SetRuntimeConnection("Desync", RunService.Heartbeat, desync, api.UpdateDesync)
					end
				end
			end

			do
				do
					do
						local lookFigures = {
							Enabled = false,
							Preview = true,
							Figure = "Sideways",
							Clock = 0,
							Cycle = 0,
						}

						local look = ReplicatedStorage.CharacterEvents.Look
						sharedState.LookFigures = lookFigures

						api.ClearLookFigureCharacter = function()
							if lookFigures.Root and lookFigures.Root.Parent then
								lookFigures.Root.C0 = lookFigures.Saved[2]
							end

							local value23 = lookFigures
							local value24 = lookFigures
							lookFigures.Character = nil
							value23.Root = nil
							value24.Saved = nil
						end

						api.UpdateLookFigures = function(arg)
							if unloaded or not lookFigures.Enabled then
								return
							end
							local value23, rootJoint, value24 = api.Char()
							local torso = value23 and value23:FindFirstChild("Torso")
							local neck = torso and torso:FindFirstChild("Neck")
							rootJoint = rootJoint and rootJoint:FindFirstChild("RootJoint")
							torso = torso and torso:FindFirstChild("Right Shoulder")
							if not (value24 and value24.Health > 0 and neck and rootJoint and torso) then
								return api.ClearLookFigureCharacter()
							end

							if lookFigures.Character ~= value23 or lookFigures.Root ~= rootJoint then
								api.ClearLookFigureCharacter()
								local value25 = lookFigures
								local value26 = lookFigures
								local saved = { neck.C0, rootJoint.C0, torso.C0 }
								lookFigures.Character = value23
								value25.Root = rootJoint
								value26.Saved = saved
							end

							local cframe = CFrame.Angles
							local num36

							if lookFigures.Figure == "Upside Down" then
								num36 = 3.1415926535897931
							else
								num36 = 1.5707963267948966
							end

							local value25 = lookFigures.Saved[2]
							local num37 = cframe(0, 0, num36) * value25
							local value26

							if lookFigures.Preview then
								value26 = num37
							else
								value26 = lookFigures.Saved[2]
							end

							if rootJoint.C0 ~= value26 then
								rootJoint.C0 = value26
							end

							lookFigures.Clock = lookFigures.Clock + arg
							if lookFigures.Clock < 0.05 then
								return
							end
							local value27 = lookFigures
							local cycle = lookFigures.Cycle % 20 + 1
							lookFigures.Clock = lookFigures.Clock % 0.05
							value27.Cycle = cycle
							look:FireServer(lookFigures.Saved[1], num37, lookFigures.Saved[3], "high")

							if lookFigures.Cycle % 5 == 0 then
								look:FireServer(lookFigures.Saved[1], num37, lookFigures.Saved[3], "medium")
							end

							if lookFigures.Cycle % 10 == 0 then
								look:FireServer(lookFigures.Saved[1], num37, lookFigures.Saved[3], "low")
							end

							if lookFigures.Cycle == 20 then
								look:FireServer(lookFigures.Saved[1], num37, lookFigures.Saved[3], "lowest")
							end
						end

						api.SetLookFigures = function(arg)
							local enabled = arg and not unloaded
							if lookFigures.Enabled == enabled then
								return
							end
							lookFigures.Enabled = enabled
							local antiLag = toggles.AntiLag

							if enabled then
								lookFigures.AntiLag = antiLag.Value

								if not antiLag.Value then
									antiLag:SetValue(true)
								end

								antiLag:SetDisabled(true)
								api.UpdateLookFigures(0)
							else
								local saved = lookFigures.Character == localPlayer.Character and lookFigures.Saved
								api.ClearLookFigureCharacter()
								local value23 = lookFigures
								lookFigures.Clock = 0
								value23.Cycle = 0

								if saved then
									for _, value24 in ipairs({ "high", "medium", "low", "lowest" }) do
										look:FireServer(saved[1], saved[2], saved[3], value24)
									end
								end

								antiLag:SetDisabled(false)

								if antiLag.Value ~= lookFigures.AntiLag then
									antiLag:SetValue(lookFigures.AntiLag)
								end

								lookFigures.AntiLag = nil
							end

							api.SetRuntimeConnection("LookFigures", RunService.Heartbeat, enabled, api.UpdateLookFigures)
						end
					end

					api.AntiGrab = function()
						if unloaded then
							return
						end

						if isHeld.Value and featureState.AntiGrab and not sharedState.States["Anti Grab"] then
							remotes.Struggle:FireServer()
							local value23, value24, value25 = api.Char()
							local torso = value23 and value23:FindFirstChild("Torso")
							local neck = torso and torso:FindFirstChild("Neck")
							if not (value25 and torso) then
								return
							end
							value25.RequiresNeck = false
							value25.AutoRotate = false
							api.ResetVelocity(value24 or torso)
							local position = torso.Position
							local lookVector = torso.CFrame.LookVector
							local unit = Vector3.new(lookVector.X, 0, lookVector.Z).Unit
							sharedState.States["Anti Grab"] = true
							local state12 = configValues.AGType == "Escapes Anything, but buggy"
							local sit = configValues.AGType == "Anti-Kill"
							local state13 = configValues.AGType == "No Ragdoll"

							if state12 then
								task.spawn(api.ExtraEscape)
							end

							local now3 = tick()
							local connection = nil
							local num36 = tick() + 0.033333333333333333
							local num37 = 0

							connection = RunService.RenderStepped:Connect(function(deltaTime)
								local now4 = tick()

								if now4 >= num36 then
									remotes.Struggle:FireServer()
									num36 = now4 + 0.033333333333333333
								end

								if value24 and not state12 and not state13 and now4 >= num37 then
									local ragdollRemote = remotes.RagdollRemote
									local fireServer = ragdollRemote.FireServer
									local num38

									if sit then
										num38 = 0.11
									else
										num38 = 0
									end

									fireServer(ragdollRemote, value24, num38)
									num37 = now4 + 0.033333333333333333
								end

								if state12 and tick() - now3 > 2 then
									task.spawn(api.ExtraEscape)
									now3 = tick()
								end

								local moveDirection = value25.MoveDirection
								local walkSpeed

								if featureState.WalkSpeed and configValues.WalkSpeed > 16 then
									walkSpeed = configValues.WalkSpeed
								else
									walkSpeed = 16
								end

								if moveDirection.Magnitude > 0 then
									position += moveDirection * walkSpeed * deltaTime
								end

								if (currentCamera.CFrame.Position - currentCamera.Focus.Position).Magnitude < 1 then
									moveDirection = currentCamera.CFrame.LookVector
								end

								local vector = Vector3.new(moveDirection.X, 0, moveDirection.Z)

								if vector.Magnitude > 0 then
									unit = unit:Lerp(vector.Unit, math.min(deltaTime * 12, 1)).Unit
								end

								api.ResetVelocity(value24 or torso)

								if value22 then
									local value26 = torso
									local value27 = value22
									position = value22.Position
									value26.CFrame = value27
									value22 = nil
								else
									torso.CFrame = CFrame.lookAt(position, position + unit)
								end

								value25.Sit = sit

								if not neck or not neck.Enabled then
									api.ToggleCollisions(value23, false)
									api.RepositionLimbs(value23, true)
								end

								for _, value26 in ipairs(value25:GetPlayingAnimationTracks()) do
									if value26.Animation.AnimationId == "rbxassetid://7047322890" then
										value26:Stop()
									end
								end

								if value24 and value24:FindFirstChild("Scream") then
									value24.Scream.Playing = false
								end

								if not isHeld.Value or not featureState.AntiGrab then
									sharedState.States["Anti Grab"] = false

									if sit then
										task.delay(0.1, function()
											if not value25.SeatPart then
												value25.Sit = false
												value25:ChangeState(Enum.HumanoidStateType.Running)
											end
										end)
									end

									value25.AutoRotate = true
									connection:Disconnect()
								end
							end)
						end
					end

					do
						local table16 = nil
						local state12 = nil

						local function func21(arg)
							if not arg.Parent or arg.Health <= 0 then
								return
							end
							arg.Sit = true
							task.wait(0.05)

							if arg.Parent then
								arg.Sit = false
							end

							task.wait(0.05)
						end

						local function func22()
							if not table16 then
								return
							end

							for _, value23 in table16.Connections, nil, nil do
								value23:Disconnect()
							end

							table.clear(table16.Connections)

							if table16.BP then
								table16.BP:Destroy()
								table16.BP = nil
							end

							local hum = table16.Hum
							local hrp = table16.HRP

							if hum and hum.Parent then
								hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, table16.Jumping)

								if hum.SeatPart == table16.Seat or not hum.SeatPart then
									hum.Sit = false
								end
							end

							if table16.Ragdoll and hrp and hrp.Parent then
								remotes.RagdollRemote:FireServer(hrp, 0.15)
							end

							local value23 = table16
							local value24 = table16
							table16.Hum = nil
							value23.HRP = nil
							value24.Ragdoll = nil
						end

						local function func23()
							if not table16 then
								return
							end
							func22()

							if table16.InvConn then
								table16.InvConn:Disconnect()
							end

							local vehicle = table16.Vehicle
							local seat = table16.Seat

							if vehicle then
								sharedState.ToyAuraReserved[vehicle] = table16.Reserved

								if table16.Type == "Train" then
									if seat and seat.Parent then
										seat.Transparency = table16.Transparency
										seat.CanCollide = table16.CanCollide
									end
								else
									api.DestroyToy(vehicle)
								end
							end

							table16 = nil
						end

						local function func24()
							local character = localPlayer.Character
							local num36 = 0
							local value23 = nil
							local value24, value25, value26, gucciType, ragdolled, object, value27, seat

							while featureState.GucciAntiGrab do
								local exitTo = nil
								local vehicle, root, state13, func25, state14, now3, cFrame2, num37, connection, state15, state16, now4, state17, parent2, value28, bodyPosition, random, parent3, seatPart, state18, occupant, playerFromCharacter

								while true do
									task.wait()
									value24, value25, value26 = api.Char()
									gucciType = configValues.GucciType

									if value24 ~= character then
										character = value24
										num36 = os.clock() + 1
									end

									if table16 and (table16.Type ~= gucciType or not table16.Vehicle.Parent or not table16.Seat.Parent or table16.Char ~= value24) then
										func23()
									end

									if featureState.GucciAntiGrab then
										ragdolled = value26 and value26:FindFirstChild("Ragdolled")

										if not (value25 and value26 and value26.Health > 0 and ragdolled) or isHeld.Value or ragdolled.Value then
											exitTo = 1
											break
										elseif not table16 then
											local seat2, value29, value30, state19, state20, parent4, parent5, func26

											if gucciType == "Train" then
												object = train:FindFirstChild("Object")
												object = object and object:FindFirstChild("ObjectModel")
												seat2 = object and object:FindFirstChildWhichIsA("Seat")

												if not seat2 then
													exitTo = 25
													break
												else
													value29 = sharedState.ToyAuraReserved[object]
													value30 = nil
													state19 = not featureState.GucciAntiGrab or configValues.GucciType ~= gucciType or localPlayer.Character ~= value24

													if state19 then
														state20 = state19
													else
														parent4 = object and object.Parent
														parent5 = parent4 and seat2 and seat2.Parent
														state20 = not parent5
													end

													if state20 then
														exitTo = 26
														break
													else
														table16 = {
															Vehicle = object,
															Seat = seat2,
															Root = value30,
															Char = value24,
															Type = gucciType,
															Reserved = value29,
															Connections = {},
															Transparency = seat2.Transparency,
															CanCollide = seat2.CanCollide,
														}

														sharedState.ToyAuraReserved[object] = true
														value23 = nil

														if gucciType == "Train" then
															value27 = table16
															vehicle = value27.Vehicle
															seat = value27.Seat
															root = value27.Root
															state13 = seat.Occupant and seat.Occupant ~= value26

															if state13 then
																exitTo = 32
																break
															else
																func25 = function()
																	local state21 = table16 == value27 and featureState.GucciAntiGrab and configValues.GucciType == gucciType and localPlayer.Character == value24 and vehicle.Parent and seat.Parent and value25.Parent and value26.Parent and value26.Health > 0 and not isHeld.Value and not ragdolled.Value

																	if state21 then
																		state21 = not (seat.Occupant and seat.Occupant ~= value26)
																	end

																	return state21
																end

																value27.Hum = value26
																value27.HRP = value25
																value27.Jumping = value26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
																seat.Transparency = 1
																seat.CanCollide = false
																value26.Sit = false
																state14 = false

																table.insert(value27.Connections, seat.ChildAdded:Connect(function(child)
																	if table16 == value27 and child.Name == "SeatWeld" then
																		child.Enabled = false
																		child:Destroy()
																		state14 = true
																	end
																end))

																table.insert(value27.Connections, value24.ChildAdded:Connect(function(child)
																	if table16 == value27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
																		child.Enabled = false
																		child:Destroy()
																	end
																end))

																now3 = os.clock()
																cFrame2 = value25.CFrame
																num37 = nil
																value27.Ragdoll = true
																connection = nil

																connection = RunService.Heartbeat:Connect(function()
																	if not func25() then
																		connection:Disconnect()
																	elseif num37 and os.clock() >= num37 then
																		value27.Ragdoll = false
																		remotes.RagdollRemote:FireServer(value25, 0.15)
																		connection:Disconnect()
																	else
																		remotes.RagdollRemote:FireServer(value25, 0)
																	end
																end)

																table.insert(value27.Connections, connection)
																remotes.RagdollRemote:FireServer(value25, 0)
																task.wait()

																if not func25() then
																	exitTo = 33
																	break
																else
																	seat:Sit(value26)

																	while true do
																		task.wait()

																		if not func25() then
																			break
																		else
																			state15 = state14 or os.clock() - now3 > 0.75
																			if not state15 then
																				continue
																			end
																			break
																		end
																	end

																	state16 = not func25() or not state14

																	if state16 then
																		exitTo = 34
																		break
																	else
																		value26.Sit = false
																		now4 = os.clock()
																		num37 = now4 + 0.15

																		if now4 < num36 then
																			api.Teleport(value25, cFrame2)
																		end

																		state17 = gucciType ~= "Train" and root
																		parent2 = state17 and root.Parent

																		if parent2 then
																			value28 = root:IsDescendantOf(workspace.PlotItems)
																			parent2 = value28 or api.IsNetworkOwner(root) or api.SNO(root)
																		end

																		if parent2 then
																			if not func25() then
																				exitTo = 36
																				break
																			else
																				bodyPosition = Instance.new("BodyPosition")
																				bodyPosition.Name = "GucciBP"
																				bodyPosition.D = 200
																				bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
																				random = math.random
																				bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
																				value27.BP = bodyPosition
																				vehicle.Name = "GucciRSC"
																				bodyPosition.Parent = root
																				value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

																				while func25() do
																					task.wait()
																				end

																				parent3 = value26.Parent
																				seatPart = parent3 and value26.Health > 0 and value26.SeatPart
																				state18 = seatPart and value26.SeatPart ~= seat

																				if state18 then
																					notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
																				end

																				if table16 == value27 then
																					occupant = seat.Occupant
																					playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

																					if playerFromCharacter then
																						notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
																					end

																					func22()

																					if playerFromCharacter then
																						func23()
																					end
																				end

																				func21(value26)
																				if featureState.GucciAntiGrab then
																					continue
																				end
																			end
																		else
																			exitTo = 35
																			break
																		end
																	end
																end
															end
														else
															func26 = function(descendant)
																if descendant:IsA("BasePart") then
																	descendant.Transparency = 1
																	descendant.CanCollide = false
																elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
																	descendant.Transparency = 1
																elseif descendant.Name == "ItemSpawnSound" then
																	descendant:Destroy()
																end
															end

															for _, value31 in object:GetDescendants() do
																func26(value31)
															end

															table16.InvConn = object.DescendantAdded:Connect(func26)
															value23 = nil
															value27 = table16
															vehicle = value27.Vehicle
															seat = value27.Seat
															root = value27.Root
															state13 = seat.Occupant and seat.Occupant ~= value26

															if state13 then
																exitTo = 27
																break
															else
																func25 = function()
																	local state21 = table16 == value27 and featureState.GucciAntiGrab and configValues.GucciType == gucciType and localPlayer.Character == value24 and vehicle.Parent and seat.Parent and value25.Parent and value26.Parent and value26.Health > 0 and not isHeld.Value and not ragdolled.Value

																	if state21 then
																		state21 = not (seat.Occupant and seat.Occupant ~= value26)
																	end

																	return state21
																end

																value27.Hum = value26
																value27.HRP = value25
																value27.Jumping = value26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
																seat.Transparency = 1
																seat.CanCollide = false
																value26.Sit = false
																state14 = false

																table.insert(value27.Connections, seat.ChildAdded:Connect(function(child)
																	if table16 == value27 and child.Name == "SeatWeld" then
																		child.Enabled = false
																		child:Destroy()
																		state14 = true
																	end
																end))

																table.insert(value27.Connections, value24.ChildAdded:Connect(function(child)
																	if table16 == value27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
																		child.Enabled = false
																		child:Destroy()
																	end
																end))

																now3 = os.clock()
																cFrame2 = value25.CFrame
																num37 = nil
																value27.Ragdoll = true
																connection = nil

																connection = RunService.Heartbeat:Connect(function()
																	if not func25() then
																		connection:Disconnect()
																	elseif num37 and os.clock() >= num37 then
																		value27.Ragdoll = false
																		remotes.RagdollRemote:FireServer(value25, 0.15)
																		connection:Disconnect()
																	else
																		remotes.RagdollRemote:FireServer(value25, 0)
																	end
																end)

																table.insert(value27.Connections, connection)
																remotes.RagdollRemote:FireServer(value25, 0)
																task.wait()

																if not func25() then
																	exitTo = 28
																	break
																else
																	seat:Sit(value26)

																	while true do
																		task.wait()

																		if not func25() then
																			break
																		else
																			state15 = state14 or os.clock() - now3 > 0.75
																			if not state15 then
																				continue
																			end
																			break
																		end
																	end

																	state16 = not func25() or not state14

																	if state16 then
																		exitTo = 29
																		break
																	else
																		value26.Sit = false
																		now4 = os.clock()
																		num37 = now4 + 0.15

																		if now4 < num36 then
																			api.Teleport(value25, cFrame2)
																		end

																		state17 = gucciType ~= "Train" and root
																		parent2 = state17 and root.Parent

																		if parent2 then
																			value28 = root:IsDescendantOf(workspace.PlotItems)
																			parent2 = value28 or api.IsNetworkOwner(root) or api.SNO(root)
																		end

																		if parent2 then
																			if not func25() then
																				exitTo = 31
																				break
																			else
																				bodyPosition = Instance.new("BodyPosition")
																				bodyPosition.Name = "GucciBP"
																				bodyPosition.D = 200
																				bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
																				random = math.random
																				bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
																				value27.BP = bodyPosition
																				vehicle.Name = "GucciRSC"
																				bodyPosition.Parent = root
																				value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

																				while func25() do
																					task.wait()
																				end

																				parent3 = value26.Parent
																				seatPart = parent3 and value26.Health > 0 and value26.SeatPart
																				state18 = seatPart and value26.SeatPart ~= seat

																				if state18 then
																					notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
																				end

																				if table16 == value27 then
																					occupant = seat.Occupant
																					playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

																					if playerFromCharacter then
																						notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
																					end

																					func22()

																					if playerFromCharacter then
																						func23()
																					end
																				end

																				func21(value26)
																				if featureState.GucciAntiGrab then
																					continue
																				end
																			end
																		else
																			exitTo = 30
																			break
																		end
																	end
																end
															end
														end
													end
												end
											else
												object = api.SpawnToy(gucciType, CFrame.new(100000, 500000, 0), 2, true)
												seat2 = object and object:WaitForChild("VehicleSeat", 1.25)
												value29 = nil

												if seat2 then
													value30 = api.FindNicePart(object)
													value29 = nil
													state19 = not featureState.GucciAntiGrab or configValues.GucciType ~= gucciType or localPlayer.Character ~= value24

													if state19 then
														state20 = state19
													else
														parent4 = object and object.Parent
														parent5 = parent4 and seat2 and seat2.Parent
														state20 = not parent5
													end

													if state20 then
														exitTo = 14
														break
													else
														table16 = {
															Vehicle = object,
															Seat = seat2,
															Root = value30,
															Char = value24,
															Type = gucciType,
															Reserved = value29,
															Connections = {},
															Transparency = seat2.Transparency,
															CanCollide = seat2.CanCollide,
														}

														sharedState.ToyAuraReserved[object] = true
														value23 = nil

														if gucciType == "Train" then
															value27 = table16
															vehicle = value27.Vehicle
															seat = value27.Seat
															root = value27.Root
															state13 = seat.Occupant and seat.Occupant ~= value26

															if state13 then
																exitTo = 20
																break
															else
																func25 = function()
																	local state21 = table16 == value27 and featureState.GucciAntiGrab and configValues.GucciType == gucciType and localPlayer.Character == value24 and vehicle.Parent and seat.Parent and value25.Parent and value26.Parent and value26.Health > 0 and not isHeld.Value and not ragdolled.Value

																	if state21 then
																		state21 = not (seat.Occupant and seat.Occupant ~= value26)
																	end

																	return state21
																end

																value27.Hum = value26
																value27.HRP = value25
																value27.Jumping = value26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
																seat.Transparency = 1
																seat.CanCollide = false
																value26.Sit = false
																state14 = false

																table.insert(value27.Connections, seat.ChildAdded:Connect(function(child)
																	if table16 == value27 and child.Name == "SeatWeld" then
																		child.Enabled = false
																		child:Destroy()
																		state14 = true
																	end
																end))

																table.insert(value27.Connections, value24.ChildAdded:Connect(function(child)
																	if table16 == value27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
																		child.Enabled = false
																		child:Destroy()
																	end
																end))

																now3 = os.clock()
																cFrame2 = value25.CFrame
																num37 = nil
																value27.Ragdoll = true
																connection = nil

																connection = RunService.Heartbeat:Connect(function()
																	if not func25() then
																		connection:Disconnect()
																	elseif num37 and os.clock() >= num37 then
																		value27.Ragdoll = false
																		remotes.RagdollRemote:FireServer(value25, 0.15)
																		connection:Disconnect()
																	else
																		remotes.RagdollRemote:FireServer(value25, 0)
																	end
																end)

																table.insert(value27.Connections, connection)
																remotes.RagdollRemote:FireServer(value25, 0)
																task.wait()

																if not func25() then
																	exitTo = 21
																	break
																else
																	seat:Sit(value26)

																	while true do
																		task.wait()

																		if not func25() then
																			break
																		else
																			state15 = state14 or os.clock() - now3 > 0.75
																			if not state15 then
																				continue
																			end
																			break
																		end
																	end

																	state16 = not func25() or not state14

																	if state16 then
																		exitTo = 22
																		break
																	else
																		value26.Sit = false
																		now4 = os.clock()
																		num37 = now4 + 0.15

																		if now4 < num36 then
																			api.Teleport(value25, cFrame2)
																		end

																		state17 = gucciType ~= "Train" and root
																		parent2 = state17 and root.Parent

																		if parent2 then
																			value28 = root:IsDescendantOf(workspace.PlotItems)
																			parent2 = value28 or api.IsNetworkOwner(root) or api.SNO(root)
																		end

																		if parent2 then
																			if not func25() then
																				exitTo = 24
																				break
																			else
																				bodyPosition = Instance.new("BodyPosition")
																				bodyPosition.Name = "GucciBP"
																				bodyPosition.D = 200
																				bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
																				random = math.random
																				bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
																				value27.BP = bodyPosition
																				vehicle.Name = "GucciRSC"
																				bodyPosition.Parent = root
																				value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

																				while func25() do
																					task.wait()
																				end

																				parent3 = value26.Parent
																				seatPart = parent3 and value26.Health > 0 and value26.SeatPart
																				state18 = seatPart and value26.SeatPart ~= seat

																				if state18 then
																					notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
																				end

																				if table16 == value27 then
																					occupant = seat.Occupant
																					playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

																					if playerFromCharacter then
																						notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
																					end

																					func22()

																					if playerFromCharacter then
																						func23()
																					end
																				end

																				func21(value26)
																				if featureState.GucciAntiGrab then
																					continue
																				end
																			end
																		else
																			exitTo = 23
																			break
																		end
																	end
																end
															end
														else
															func26 = function(arg)
																if arg:IsA("BasePart") then
																	arg.Transparency = 1
																	arg.CanCollide = false
																elseif arg:IsA("Decal") or arg:IsA("Texture") then
																	arg.Transparency = 1
																elseif arg.Name == "ItemSpawnSound" then
																	arg:Destroy()
																end
															end

															for _, value31 in object:GetDescendants() do
																func26(value31)
															end

															table16.InvConn = object.DescendantAdded:Connect(func26)
															value23 = nil
															value27 = table16
															vehicle = value27.Vehicle
															seat = value27.Seat
															root = value27.Root
															state13 = seat.Occupant and seat.Occupant ~= value26

															if state13 then
																exitTo = 15
																break
															else
																func25 = function()
																	local state21 = table16 == value27 and featureState.GucciAntiGrab and configValues.GucciType == gucciType and localPlayer.Character == value24 and vehicle.Parent and seat.Parent and value25.Parent and value26.Parent and value26.Health > 0 and not isHeld.Value and not ragdolled.Value

																	if state21 then
																		state21 = not (seat.Occupant and seat.Occupant ~= value26)
																	end

																	return state21
																end

																value27.Hum = value26
																value27.HRP = value25
																value27.Jumping = value26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
																seat.Transparency = 1
																seat.CanCollide = false
																value26.Sit = false
																state14 = false

																table.insert(value27.Connections, seat.ChildAdded:Connect(function(child)
																	if table16 == value27 and child.Name == "SeatWeld" then
																		child.Enabled = false
																		child:Destroy()
																		state14 = true
																	end
																end))

																table.insert(value27.Connections, value24.ChildAdded:Connect(function(child)
																	if table16 == value27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
																		child.Enabled = false
																		child:Destroy()
																	end
																end))

																now3 = os.clock()
																cFrame2 = value25.CFrame
																num37 = nil
																value27.Ragdoll = true
																connection = nil

																connection = RunService.Heartbeat:Connect(function()
																	if not func25() then
																		connection:Disconnect()
																	elseif num37 and os.clock() >= num37 then
																		value27.Ragdoll = false
																		remotes.RagdollRemote:FireServer(value25, 0.15)
																		connection:Disconnect()
																	else
																		remotes.RagdollRemote:FireServer(value25, 0)
																	end
																end)

																table.insert(value27.Connections, connection)
																remotes.RagdollRemote:FireServer(value25, 0)
																task.wait()

																if not func25() then
																	exitTo = 16
																	break
																else
																	seat:Sit(value26)

																	while true do
																		task.wait()

																		if not func25() then
																			break
																		else
																			state15 = state14 or os.clock() - now3 > 0.75
																			if not state15 then
																				continue
																			end
																			break
																		end
																	end

																	state16 = not func25() or not state14

																	if state16 then
																		exitTo = 17
																		break
																	else
																		value26.Sit = false
																		now4 = os.clock()
																		num37 = now4 + 0.15

																		if now4 < num36 then
																			api.Teleport(value25, cFrame2)
																		end

																		state17 = gucciType ~= "Train" and root
																		parent2 = state17 and root.Parent

																		if parent2 then
																			value28 = root:IsDescendantOf(workspace.PlotItems)
																			parent2 = value28 or api.IsNetworkOwner(root) or api.SNO(root)
																		end

																		if parent2 then
																			if not func25() then
																				exitTo = 19
																				break
																			else
																				bodyPosition = Instance.new("BodyPosition")
																				bodyPosition.Name = "GucciBP"
																				bodyPosition.D = 200
																				bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
																				random = math.random
																				bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
																				value27.BP = bodyPosition
																				vehicle.Name = "GucciRSC"
																				bodyPosition.Parent = root
																				value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

																				while func25() do
																					task.wait()
																				end

																				parent3 = value26.Parent
																				seatPart = parent3 and value26.Health > 0 and value26.SeatPart
																				state18 = seatPart and value26.SeatPart ~= seat

																				if state18 then
																					notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
																				end

																				if table16 == value27 then
																					occupant = seat.Occupant
																					playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

																					if playerFromCharacter then
																						notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
																					end

																					func22()

																					if playerFromCharacter then
																						func23()
																					end
																				end

																				func21(value26)
																				if featureState.GucciAntiGrab then
																					continue
																				end
																			end
																		else
																			exitTo = 18
																			break
																		end
																	end
																end
															end
														end
													end
												else
													value30 = seat2
													state19 = not featureState.GucciAntiGrab or configValues.GucciType ~= gucciType or localPlayer.Character ~= value24

													if state19 then
														state20 = state19
													else
														parent4 = object and object.Parent
														parent5 = parent4 and seat2 and seat2.Parent
														state20 = not parent5
													end

													if state20 then
														exitTo = 3
														break
													else
														table16 = {
															Vehicle = object,
															Seat = seat2,
															Root = value30,
															Char = value24,
															Type = gucciType,
															Reserved = value29,
															Connections = {},
															Transparency = seat2.Transparency,
															CanCollide = seat2.CanCollide,
														}

														sharedState.ToyAuraReserved[object] = true
														value23 = nil

														if gucciType == "Train" then
															value27 = table16
															vehicle = value27.Vehicle
															seat = value27.Seat
															root = value27.Root
															state13 = seat.Occupant and seat.Occupant ~= value26

															if state13 then
																exitTo = 9
																break
															else
																func25 = function()
																	local state21 = table16 == value27 and featureState.GucciAntiGrab and configValues.GucciType == gucciType and localPlayer.Character == value24 and vehicle.Parent and seat.Parent and value25.Parent and value26.Parent and value26.Health > 0 and not isHeld.Value and not ragdolled.Value

																	if state21 then
																		state21 = not (seat.Occupant and seat.Occupant ~= value26)
																	end

																	return state21
																end

																value27.Hum = value26
																value27.HRP = value25
																value27.Jumping = value26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
																seat.Transparency = 1
																seat.CanCollide = false
																value26.Sit = false
																state14 = false

																table.insert(value27.Connections, seat.ChildAdded:Connect(function(child)
																	if table16 == value27 and child.Name == "SeatWeld" then
																		child.Enabled = false
																		child:Destroy()
																		state14 = true
																	end
																end))

																table.insert(value27.Connections, value24.ChildAdded:Connect(function(child)
																	if table16 == value27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
																		child.Enabled = false
																		child:Destroy()
																	end
																end))

																now3 = os.clock()
																cFrame2 = value25.CFrame
																num37 = nil
																value27.Ragdoll = true
																connection = nil

																connection = RunService.Heartbeat:Connect(function()
																	if not func25() then
																		connection:Disconnect()
																	elseif num37 and os.clock() >= num37 then
																		value27.Ragdoll = false
																		remotes.RagdollRemote:FireServer(value25, 0.15)
																		connection:Disconnect()
																	else
																		remotes.RagdollRemote:FireServer(value25, 0)
																	end
																end)

																table.insert(value27.Connections, connection)
																remotes.RagdollRemote:FireServer(value25, 0)
																task.wait()

																if not func25() then
																	exitTo = 10
																	break
																else
																	seat:Sit(value26)

																	while true do
																		task.wait()

																		if not func25() then
																			break
																		else
																			state15 = state14 or os.clock() - now3 > 0.75
																			if not state15 then
																				continue
																			end
																			break
																		end
																	end

																	state16 = not func25() or not state14

																	if state16 then
																		exitTo = 11
																		break
																	else
																		value26.Sit = false
																		now4 = os.clock()
																		num37 = now4 + 0.15

																		if now4 < num36 then
																			api.Teleport(value25, cFrame2)
																		end

																		state17 = gucciType ~= "Train" and root
																		parent2 = state17 and root.Parent

																		if parent2 then
																			value28 = root:IsDescendantOf(workspace.PlotItems)
																			parent2 = value28 or api.IsNetworkOwner(root) or api.SNO(root)
																		end

																		if parent2 then
																			if not func25() then
																				exitTo = 13
																				break
																			else
																				bodyPosition = Instance.new("BodyPosition")
																				bodyPosition.Name = "GucciBP"
																				bodyPosition.D = 200
																				bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
																				random = math.random
																				bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
																				value27.BP = bodyPosition
																				vehicle.Name = "GucciRSC"
																				bodyPosition.Parent = root
																				value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

																				while func25() do
																					task.wait()
																				end

																				parent3 = value26.Parent
																				seatPart = parent3 and value26.Health > 0 and value26.SeatPart
																				state18 = seatPart and value26.SeatPart ~= seat

																				if state18 then
																					notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
																				end

																				if table16 == value27 then
																					occupant = seat.Occupant
																					playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

																					if playerFromCharacter then
																						notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
																					end

																					func22()

																					if playerFromCharacter then
																						func23()
																					end
																				end

																				func21(value26)
																				if featureState.GucciAntiGrab then
																					continue
																				end
																			end
																		else
																			exitTo = 12
																			break
																		end
																	end
																end
															end
														else
															func26 = function(arg)
																if arg:IsA("BasePart") then
																	arg.Transparency = 1
																	arg.CanCollide = false
																elseif arg:IsA("Decal") or arg:IsA("Texture") then
																	arg.Transparency = 1
																elseif arg.Name == "ItemSpawnSound" then
																	arg:Destroy()
																end
															end

															for _, value31 in object:GetDescendants() do
																func26(value31)
															end

															table16.InvConn = object.DescendantAdded:Connect(func26)
															value23 = nil
															value27 = table16
															vehicle = value27.Vehicle
															seat = value27.Seat
															root = value27.Root
															state13 = seat.Occupant and seat.Occupant ~= value26

															if state13 then
																exitTo = 4
																break
															else
																func25 = function()
																	local state21 = table16 == value27 and featureState.GucciAntiGrab and configValues.GucciType == gucciType and localPlayer.Character == value24 and vehicle.Parent and seat.Parent and value25.Parent and value26.Parent and value26.Health > 0 and not isHeld.Value and not ragdolled.Value

																	if state21 then
																		state21 = not (seat.Occupant and seat.Occupant ~= value26)
																	end

																	return state21
																end

																value27.Hum = value26
																value27.HRP = value25
																value27.Jumping = value26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
																seat.Transparency = 1
																seat.CanCollide = false
																value26.Sit = false
																state14 = false

																table.insert(value27.Connections, seat.ChildAdded:Connect(function(child)
																	if table16 == value27 and child.Name == "SeatWeld" then
																		child.Enabled = false
																		child:Destroy()
																		state14 = true
																	end
																end))

																table.insert(value27.Connections, value24.ChildAdded:Connect(function(child)
																	if table16 == value27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
																		child.Enabled = false
																		child:Destroy()
																	end
																end))

																now3 = os.clock()
																cFrame2 = value25.CFrame
																num37 = nil
																value27.Ragdoll = true
																connection = nil

																connection = RunService.Heartbeat:Connect(function()
																	if not func25() then
																		connection:Disconnect()
																	elseif num37 and os.clock() >= num37 then
																		value27.Ragdoll = false
																		remotes.RagdollRemote:FireServer(value25, 0.15)
																		connection:Disconnect()
																	else
																		remotes.RagdollRemote:FireServer(value25, 0)
																	end
																end)

																table.insert(value27.Connections, connection)
																remotes.RagdollRemote:FireServer(value25, 0)
																task.wait()

																if not func25() then
																	exitTo = 5
																	break
																else
																	seat:Sit(value26)

																	while true do
																		task.wait()

																		if not func25() then
																			break
																		else
																			state15 = state14 or os.clock() - now3 > 0.75
																			if not state15 then
																				continue
																			end
																			break
																		end
																	end

																	state16 = not func25() or not state14

																	if state16 then
																		exitTo = 6
																		break
																	else
																		value26.Sit = false
																		now4 = os.clock()
																		num37 = now4 + 0.15

																		if now4 < num36 then
																			api.Teleport(value25, cFrame2)
																		end

																		state17 = gucciType ~= "Train" and root
																		parent2 = state17 and root.Parent

																		if parent2 then
																			value28 = root:IsDescendantOf(workspace.PlotItems)
																			parent2 = value28 or api.IsNetworkOwner(root) or api.SNO(root)
																		end

																		if parent2 then
																			if not func25() then
																				exitTo = 8
																				break
																			else
																				bodyPosition = Instance.new("BodyPosition")
																				bodyPosition.Name = "GucciBP"
																				bodyPosition.D = 200
																				bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
																				random = math.random
																				bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
																				value27.BP = bodyPosition
																				vehicle.Name = "GucciRSC"
																				bodyPosition.Parent = root
																				value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

																				while func25() do
																					task.wait()
																				end

																				parent3 = value26.Parent
																				seatPart = parent3 and value26.Health > 0 and value26.SeatPart
																				state18 = seatPart and value26.SeatPart ~= seat

																				if state18 then
																					notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
																				end

																				if table16 == value27 then
																					occupant = seat.Occupant
																					playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

																					if playerFromCharacter then
																						notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
																					end

																					func22()

																					if playerFromCharacter then
																						func23()
																					end
																				end

																				func21(value26)
																				if featureState.GucciAntiGrab then
																					continue
																				end
																			end
																		else
																			exitTo = 7
																			break
																		end
																	end
																end
															end
														end
													end
												end
											end
										else
											exitTo = 2
											break
										end
									end

									break
								end

								if exitTo == 1 then
									continue
								else
									local state19, state20

									if exitTo == 2 then
										value27 = table16
										vehicle = value27.Vehicle
										seat = value27.Seat
										root = value27.Root
										state13 = seat.Occupant and seat.Occupant ~= value26

										if state13 then
											func23()
										else
											func25 = function()
												local state21 = table16 == value27 and featureState.GucciAntiGrab and configValues.GucciType == gucciType and localPlayer.Character == value24 and vehicle.Parent and seat.Parent and value25.Parent and value26.Parent and value26.Health > 0 and not isHeld.Value and not ragdolled.Value

												if state21 then
													state21 = not (seat.Occupant and seat.Occupant ~= value26)
												end

												return state21
											end

											value27.Hum = value26
											value27.HRP = value25
											value27.Jumping = value26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
											seat.Transparency = 1
											seat.CanCollide = false
											value26.Sit = false
											state14 = false

											table.insert(value27.Connections, seat.ChildAdded:Connect(function(child)
												if table16 == value27 and child.Name == "SeatWeld" then
													child.Enabled = false
													child:Destroy()
													state14 = true
												end
											end))

											table.insert(value27.Connections, value24.ChildAdded:Connect(function(child)
												if table16 == value27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
													child.Enabled = false
													child:Destroy()
												end
											end))

											now3 = os.clock()
											cFrame2 = value25.CFrame
											num37 = nil
											value27.Ragdoll = true
											connection = nil

											connection = RunService.Heartbeat:Connect(function()
												if not func25() then
													connection:Disconnect()
												elseif num37 and os.clock() >= num37 then
													value27.Ragdoll = false
													remotes.RagdollRemote:FireServer(value25, 0.15)
													connection:Disconnect()
												else
													remotes.RagdollRemote:FireServer(value25, 0)
												end
											end)

											table.insert(value27.Connections, connection)
											remotes.RagdollRemote:FireServer(value25, 0)
											task.wait()

											if not func25() then
												if table16 == value27 then
													func22()
												end

												func21(value26)
											else
												seat:Sit(value26)

												while true do
													task.wait()

													if not func25() then
														break
													else
														state15 = state14 or os.clock() - now3 > 0.75
														if not state15 then
															continue
														end
														break
													end
												end

												state16 = not func25() or not state14

												if state16 then
													state19 = value26.Sit and seat.Occupant == value26
													state20 = not state19

													if table16 == value27 then
														func23()
													end

													if state20 then
														func21(value26)
													end
												else
													value26.Sit = false
													now4 = os.clock()
													num37 = now4 + 0.15

													if now4 < num36 then
														api.Teleport(value25, cFrame2)
													end

													state17 = gucciType ~= "Train" and root
													parent2 = state17 and root.Parent

													if parent2 then
														value28 = root:IsDescendantOf(workspace.PlotItems)
														parent2 = value28 or api.IsNetworkOwner(root) or api.SNO(root)
													end

													if parent2 then
														if not func25() then
															if table16 == value27 then
																func23()
															end

															func21(value26)
														else
															bodyPosition = Instance.new("BodyPosition")
															bodyPosition.Name = "GucciBP"
															bodyPosition.D = 200
															bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
															random = math.random
															bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
															value27.BP = bodyPosition
															vehicle.Name = "GucciRSC"
															bodyPosition.Parent = root
															value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

															while func25() do
																task.wait()
															end

															parent3 = value26.Parent
															seatPart = parent3 and value26.Health > 0 and value26.SeatPart
															state18 = seatPart and value26.SeatPart ~= seat

															if state18 then
																notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
															end

															if table16 == value27 then
																occupant = seat.Occupant
																playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

																if playerFromCharacter then
																	notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
																end

																func22()

																if playerFromCharacter then
																	func23()
																end
															end

															func21(value26)
														end
													else
														value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

														while func25() do
															task.wait()
														end

														parent3 = value26.Parent
														seatPart = parent3 and value26.Health > 0 and value26.SeatPart
														state18 = seatPart and value26.SeatPart ~= seat

														if state18 then
															notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
														end

														if table16 == value27 then
															occupant = seat.Occupant
															playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

															if playerFromCharacter then
																notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
															end

															func22()

															if playerFromCharacter then
																func23()
															end
														end

														func21(value26)
													end
												end
											end
										end

										continue
									else
										local state21

										if exitTo == 3 then
											state21 = object and gucciType ~= "Train"

											if state21 then
												sharedState.ToyAuraReserved[object] = nil
												api.DestroyToy(object)
											end

											continue
										elseif exitTo == 4 then
											func23()
											continue
										elseif exitTo == 5 then
											if table16 == value27 then
												func22()
											end

											func21(value26)
											continue
										elseif exitTo == 6 then
											state19 = value26.Sit and seat.Occupant == value26
											state20 = not state19

											if table16 == value27 then
												func23()
											end

											if state20 then
												func21(value26)
											end

											continue
										elseif exitTo == 7 then
											value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

											while func25() do
												task.wait()
											end

											parent3 = value26.Parent
											seatPart = parent3 and value26.Health > 0 and value26.SeatPart
											state18 = seatPart and value26.SeatPart ~= seat

											if state18 then
												notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
											end

											if table16 == value27 then
												occupant = seat.Occupant
												playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

												if playerFromCharacter then
													notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
												end

												func22()

												if playerFromCharacter then
													func23()
												end
											end

											func21(value26)
											continue
										elseif exitTo == 8 then
											if table16 == value27 then
												func23()
											end

											func21(value26)
											continue
										elseif exitTo == 9 then
											func23()
											continue
										elseif exitTo == 10 then
											if table16 == value27 then
												func22()
											end

											func21(value26)
											continue
										elseif exitTo == 11 then
											state19 = value26.Sit and seat.Occupant == value26
											state20 = not state19

											if table16 == value27 then
												func23()
											end

											if state20 then
												func21(value26)
											end

											continue
										elseif exitTo == 12 then
											value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

											while func25() do
												task.wait()
											end

											parent3 = value26.Parent
											seatPart = parent3 and value26.Health > 0 and value26.SeatPart
											state18 = seatPart and value26.SeatPart ~= seat

											if state18 then
												notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
											end

											if table16 == value27 then
												occupant = seat.Occupant
												playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

												if playerFromCharacter then
													notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
												end

												func22()

												if playerFromCharacter then
													func23()
												end
											end

											func21(value26)
											continue
										elseif exitTo == 13 then
											if table16 == value27 then
												func23()
											end

											func21(value26)
											continue
										elseif exitTo == 14 then
											state21 = object and gucciType ~= "Train"

											if state21 then
												sharedState.ToyAuraReserved[object] = nil
												api.DestroyToy(object)
											end

											continue
										elseif exitTo == 15 then
											func23()
											continue
										elseif exitTo == 16 then
											if table16 == value27 then
												func22()
											end

											func21(value26)
											continue
										elseif exitTo == 17 then
											state19 = value26.Sit and seat.Occupant == value26
											state20 = not state19

											if table16 == value27 then
												func23()
											end

											if state20 then
												func21(value26)
											end

											continue
										elseif exitTo == 18 then
											value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

											while func25() do
												task.wait()
											end

											parent3 = value26.Parent
											seatPart = parent3 and value26.Health > 0 and value26.SeatPart
											state18 = seatPart and value26.SeatPart ~= seat

											if state18 then
												notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
											end

											if table16 == value27 then
												occupant = seat.Occupant
												playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

												if playerFromCharacter then
													notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
												end

												func22()

												if playerFromCharacter then
													func23()
												end
											end

											func21(value26)
											continue
										elseif exitTo == 19 then
											if table16 == value27 then
												func23()
											end

											func21(value26)
											continue
										elseif exitTo == 20 then
											func23()
											continue
										elseif exitTo == 21 then
											if table16 == value27 then
												func22()
											end

											func21(value26)
											continue
										elseif exitTo == 22 then
											state19 = value26.Sit and seat.Occupant == value26
											state20 = not state19

											if table16 == value27 then
												func23()
											end

											if state20 then
												func21(value26)
											end

											continue
										elseif exitTo == 23 then
											value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

											while func25() do
												task.wait()
											end

											parent3 = value26.Parent
											seatPart = parent3 and value26.Health > 0 and value26.SeatPart
											state18 = seatPart and value26.SeatPart ~= seat

											if state18 then
												notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
											end

											if table16 == value27 then
												occupant = seat.Occupant
												playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

												if playerFromCharacter then
													notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
												end

												func22()

												if playerFromCharacter then
													func23()
												end
											end

											func21(value26)
											continue
										elseif exitTo == 24 then
											if table16 == value27 then
												func23()
											end

											func21(value26)
											continue
										elseif exitTo == 25 then
											if value23 ~= gucciType then
												local value29 = notify
												local text5

												if object then
													text5 = "Train doesn't have seats!"
												else
													text5 = "Train doesn't exist!"
												end

												value29(text5)
												value23 = gucciType
											end

											continue
										elseif exitTo == 26 then
											state21 = object and gucciType ~= "Train"

											if state21 then
												sharedState.ToyAuraReserved[object] = nil
												api.DestroyToy(object)
											end

											continue
										elseif exitTo == 27 then
											func23()
											continue
										elseif exitTo == 28 then
											if table16 == value27 then
												func22()
											end

											func21(value26)
											continue
										elseif exitTo == 29 then
											state19 = value26.Sit and seat.Occupant == value26
											state20 = not state19

											if table16 == value27 then
												func23()
											end

											if state20 then
												func21(value26)
											end

											continue
										elseif exitTo == 30 then
											value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

											while func25() do
												task.wait()
											end

											parent3 = value26.Parent
											seatPart = parent3 and value26.Health > 0 and value26.SeatPart
											state18 = seatPart and value26.SeatPart ~= seat

											if state18 then
												notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
											end

											if table16 == value27 then
												occupant = seat.Occupant
												playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

												if playerFromCharacter then
													notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
												end

												func22()

												if playerFromCharacter then
													func23()
												end
											end

											func21(value26)
											continue
										elseif exitTo == 31 then
											if table16 == value27 then
												func23()
											end

											func21(value26)
											continue
										elseif exitTo == 32 then
											func23()
											continue
										elseif exitTo == 33 then
											if table16 == value27 then
												func22()
											end

											func21(value26)
											continue
										elseif exitTo == 34 then
											state19 = value26.Sit and seat.Occupant == value26
											state20 = not state19

											if table16 == value27 then
												func23()
											end

											if state20 then
												func21(value26)
											end

											continue
										elseif exitTo == 35 then
											value26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

											while func25() do
												task.wait()
											end

											parent3 = value26.Parent
											seatPart = parent3 and value26.Health > 0 and value26.SeatPart
											state18 = seatPart and value26.SeatPart ~= seat

											if state18 then
												notify("You can't sit on other Vehicles while in Gucci!", "Invincibility")
											end

											if table16 == value27 then
												occupant = seat.Occupant
												playerFromCharacter = occupant and occupant ~= value26 and Players:GetPlayerFromCharacter(occupant.Parent)

												if playerFromCharacter then
													notify(playerFromCharacter.DisplayName .. " sat on your gucci!")
												end

												func22()

												if playerFromCharacter then
													func23()
												end
											end

											func21(value26)
											continue
										elseif exitTo == 36 then
											if table16 == value27 then
												func23()
											end

											func21(value26)
											continue
										end
									end
								end

								break
							end
						end

						api.SetGucciAntiGrab = function(arg)
							featureState.GucciAntiGrab = arg and not unloaded
							if not featureState.GucciAntiGrab then
								func23()
								return
							end

							if state12 then
								return
							end
							state12 = true

							task.spawn(function()
								local ok, result = pcall(func24)
								func23()
								state12 = nil

								if not ok then
									warn("[GUCCI Anti Grab] " .. tostring(result))

									if not unloaded then
										toggles.GucciAntiGrab:SetValue(false)
									end
								end
							end)
						end
					end
				end

				do
					local espConfig, table16, table17, weakCache, func21, func22

					do
						api.IsWaitingPCLD = function(arg)
							return arg and arg.Position == Vector3.zero
						end

						api.ClearPCLDAssignment = function(arg, arg2)
							if not arg2 then
								return
							end
							local player = arg2 and arg2.Player

							if player and sharedState.PCLD[player] == arg then
								sharedState.PCLD[player] = nil
							end

							table.clear(arg2)
							arg2.Hits = 0

							if arg and arg.Parent then
								arg:SetAttribute("CurrentlyAssignedTo", nil)
							end

							if featureState.PCLDESP and api.UpdatePCLDESP then
								api.UpdatePCLDESP(arg)
							end
						end

						api.UpdatePCLDAssignments = function()
							local pcldTracker = sharedState.PCLDTracker
							local players = pcldTracker.Players
							local positions = pcldTracker.Positions
							table.clear(players)
							table.clear(positions)
							local state12 = false

							for k in sharedState.PCLDParts, nil, nil do
								local value23 = pcldTracker.PartStates[k]
								local state13 = k.Parent and k.Name == "PlayerCharacterLocationDetector" and not api.IsWaitingPCLD(k)

								if state13 then
									state13 = not value23 or not value23.Player or value23.Player.Parent ~= Players
								end

								if state13 then
									state12 = true
									break
								end
							end

							if state12 then
								for _, value23 in ipairs(sharedState.PlayerList) do
									local value24, value25, value26 = api.Char(value23)

									if value25 and value26 and value26.Health > 0 then
										players[#players + 1] = value23
										positions[#positions + 1] = value25.Position
									end
								end
							end

							for k in sharedState.PCLDParts, nil, nil do
								if not k.Parent or k.Name ~= "PlayerCharacterLocationDetector" then
									local value23 = pcldTracker.PartStates[k]

									if value23 then
										api.ClearPCLDAssignment(k, value23)
									end

									pcldTracker.PartStates[k] = nil
									sharedState.PCLDParts[k] = nil
								else
									local table18 = pcldTracker.PartStates[k]

									if not table18 then
										table18 = { Hits = 0 }
										pcldTracker.PartStates[k] = table18
									end

									if api.IsWaitingPCLD(k) then
										if table18.Player or table18.Candidate or table18.Hits ~= 0 or k:GetAttribute("CurrentlyAssignedTo") ~= nil then
											api.ClearPCLDAssignment(k, table18)
										end
									else
										if featureState.PCLDESP and api.CreatePCLDESP then
											api.CreatePCLDESP(k)
										end

										local position, huge, huge2, value23, num36, value24, value25, value26, state13, pcldesp, updatePCLDESP

										if table18.Player then
											if table18.Player.Parent == Players then
												sharedState.PCLD[table18.Player] = k

												if featureState.PCLDESP and api.UpdatePCLDESP then
													api.UpdatePCLDESP(k)
												end
											else
												api.ClearPCLDAssignment(k, table18)
												position = k.Position
												huge = math.huge
												huge2 = math.huge
												value23 = nil

												for i, player in ipairs(players) do
													num36 = position - positions[i]
													value24 = num36:Dot(num36)

													if value24 < huge then
														huge2 = huge
														value23 = player
														huge = value24
													elseif value24 < huge2 then
														huge2 = value24
													end
												end

												value25 = math.sqrt(huge)
												value26 = math.sqrt(huge2)
												state13 = value23 and not sharedState.PCLD[value23] and value25 <= pcldTracker.MaxDistance and value26 - value25 >= pcldTracker.MinMargin

												if state13 then
													if table18.Candidate == value23 then
														table18.Hits = table18.Hits + 1
													else
														table18.Candidate = value23
														table18.Hits = 1
													end

													if table18.Hits >= pcldTracker.Confirmations then
														table18.Player = value23
														table18.Candidate = nil
														table18.Hits = 0
														sharedState.PCLD[value23] = k
														k:SetAttribute("CurrentlyAssignedTo", value23.Name)
														pcldesp = featureState.PCLDESP
														updatePCLDESP = pcldesp and api.UpdatePCLDESP

														if updatePCLDESP then
															api.UpdatePCLDESP(k)
														end
													end
												else
													table18.Candidate = nil
													table18.Hits = 0
												end
											end
										else
											position = k.Position
											huge = math.huge
											huge2 = math.huge
											value23 = nil

											for i, player in ipairs(players) do
												num36 = position - positions[i]
												value24 = num36:Dot(num36)

												if value24 < huge then
													huge2 = huge
													value23 = player
													huge = value24
												elseif value24 < huge2 then
													huge2 = value24
												end
											end

											value25 = math.sqrt(huge)
											value26 = math.sqrt(huge2)
											state13 = value23 and not sharedState.PCLD[value23] and value25 <= pcldTracker.MaxDistance and value26 - value25 >= pcldTracker.MinMargin

											if state13 then
												if table18.Candidate == value23 then
													table18.Hits = table18.Hits + 1
												else
													table18.Candidate = value23
													table18.Hits = 1
												end

												if table18.Hits >= pcldTracker.Confirmations then
													table18.Player = value23
													table18.Candidate = nil
													table18.Hits = 0
													sharedState.PCLD[value23] = k
													k:SetAttribute("CurrentlyAssignedTo", value23.Name)
													pcldesp = featureState.PCLDESP
													updatePCLDESP = pcldesp and api.UpdatePCLDESP

													if updatePCLDESP then
														api.UpdatePCLDESP(k)
													end
												end
											else
												table18.Candidate = nil
												table18.Hits = 0
											end
										end
									end
								end
							end
						end

						api.DetectPCLD = function(arg)
							return sharedState.PCLD[arg]
						end

						espConfig = sharedState.ESPConfig

						do
							local table18 = {}

							table16 = {
								Players = espConfig.Player.Objects,
								PCLDs = espConfig.Server.Objects,
								Stickies = espConfig.Sticky.Objects,
								BlackHoles = espConfig.Blackhole.Objects,
							}

							table17 = {}
							local weakCache2 = setmetatable({}, { __mode = "k" })
							weakCache = setmetatable({}, { __mode = "k" })
							local weakCache3 = setmetatable({}, { __mode = "k" })

							local function func23(arg)
								if typeof(arg) == "Instance" then
									arg:Destroy()
								end
							end

							func21 = function(arg, arg2, arg3)
								if arg[arg2] ~= arg3 then
									return
								end
								arg[arg2] = nil
								local value23 = ipairs
								local connections = arg3.Connections or {}

								for _, connection in value23(connections) do
									connection:Disconnect()
								end

								local value24 = ipairs
								local instances = arg3.Instances or {}

								for _, instance in value24(instances) do
									func23(instance)
								end
							end

							api.GetFont = function(arg)
								local text5 = arg or "Arial"
								if table18[text5] then
									return table18[text5]
								end
								local text6 = text5:gsub("|?Bold$", "")
								local state12 = text5:match("Bold$") ~= nil

								local ok, result = pcall(function()
									return Enum.Font[text6]
								end)

								if not (ok and result) then
									result = Enum.Font.Arial
								end

								local bold

								if state12 then
									bold = Enum.FontWeight.Bold
								else
									bold = Enum.FontWeight.Regular
								end

								local font = Font.new(Font.fromEnum(result).Family, bold)
								table18[text5] = font
								return font
							end

							api.GetPlayerIcon = function(arg, arg2)
								local ok, result = pcall(function()
									return Players:GetUserThumbnailAsync(arg.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize["Size" .. (arg2 or "48x48")])
								end)

								local value23

								if ok then
									value23 = result
								else
									value23 = nil
								end

								return value23
							end

							func22 = function(arg, arg2)
								if weakCache3[arg2.Player] == arg2 then
									weakCache3[arg2.Player] = nil
								end

								func21(table16.Players, arg, arg2)
							end

							api.UpdatePlayerESP = function(arg)
								local value23 = table16.Players[arg]
								local player = espConfig.Player
								if not value23 then
									return
								end

								if not (arg.Parent and value23.Player.Parent and value23.Head.Parent and value23.Highlight.Parent and value23.Billboard.Parent) then
									return func22(arg, value23)
								end
								local playerESP = featureState.PlayerESP
								value23.Highlight.FillColor = player.FillColor
								value23.Highlight.OutlineColor = player.OutlineColor
								value23.Highlight.FillTransparency = player.FillTransparency
								value23.Highlight.OutlineTransparency = player.OutlineTransparency
								value23.Highlight.Enabled = playerESP and player.HighlightEnabled
								value23.Billboard.StudsOffset = Vector3.new(0, player.NameYOffset, 0)
								value23.Billboard.Enabled = playerESP and player.NameEnabled
								value23.Icon.Size = UDim2.fromOffset(player.NameIconSize, player.NameIconSize)
								value23.Icon.Visible = player.NameShowIcon and value23.Thumbnail ~= nil
								value23.Label.TextSize = player.NameSize
								value23.Label.TextColor3 = player.NameColor
								value23.Label.TextTransparency = player.NameTransparency
								value23.Label.TextStrokeColor3 = player.NameOutlineColor
								value23.Label.TextStrokeTransparency = player.NameOutlineTransparency
								value23.Label.FontFace = api.GetFont(player.NameFont)
							end

							api.RemovePlayerESP = function(arg)
								local value23 = weakCache[arg]

								if value23 then
									value23:Disconnect()
								end

								local value24 = weakCache2
								weakCache[arg] = nil
								value24[arg] = nil

								for k, player in pairs(table16.Players) do
									if player.Player == arg then
										func22(k, player)
									end
								end
							end

							api.CreatePlayerESP = function(arg)
								local value23 = weakCache2[arg]
								if value23 then
									task.spawn(value23, arg.Character)
									return
								end
								local value24 = nil

								task.spawn(function()
									value24 = api.GetPlayerIcon(arg)
									local value25 = weakCache3[arg]

									if value25 then
										value25.Thumbnail = value24

										if value24 and value25.Icon.Image ~= value24 then
											value25.Icon.Image = value24
										end

										api.UpdatePlayerESP(value25.Character)
									end
								end)

								local function func24(character)
									if unloaded or not featureState.PlayerESP or not character then
										return
									end

									if table16.Players[character] then
										return
									end
									local head = character:WaitForChild("Head", 5)
									if not head or unloaded or not featureState.PlayerESP or not character.Parent then
										return
									end
									local clone = highlight:Clone()
									clone.Adornee = character
									clone.Parent = character
									local billboardGui = Instance.new("BillboardGui")
									billboardGui.Enabled = false
									billboardGui.Adornee = head
									billboardGui.Size = UDim2.fromOffset(200, 150)
									billboardGui.SizeOffset = Vector2.new(0, 0.5)
									billboardGui.AlwaysOnTop = true
									billboardGui.Parent = screenGui
									local uiListLayout = Instance.new("UIListLayout")
									uiListLayout.FillDirection = Enum.FillDirection.Vertical
									uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
									uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
									uiListLayout.Parent = billboardGui
									local imageLabel = Instance.new("ImageLabel")
									imageLabel.BackgroundTransparency = 1
									imageLabel.Size = UDim2.fromOffset(35, 35)
									imageLabel.ScaleType = Enum.ScaleType.Crop
									imageLabel.Image = value24 or ""
									imageLabel.Parent = billboardGui
									local textLabel = Instance.new("TextLabel")
									textLabel.BackgroundTransparency = 1
									textLabel.Size = UDim2.new(1, 0, 0, 0)
									textLabel.AutomaticSize = Enum.AutomaticSize.Y
									textLabel.TextStrokeTransparency = 0
									textLabel.TextXAlignment = Enum.TextXAlignment.Center
									textLabel.TextYAlignment = Enum.TextYAlignment.Top
									textLabel.Text = api.FormatPlayer(arg, true)
									textLabel.Parent = billboardGui

									local table19 = {
										Character = character,
										Player = arg,
										Head = head,
										Highlight = clone,
										Billboard = billboardGui,
										Icon = imageLabel,
										Label = textLabel,
										Thumbnail = value24,
										Connections = {},
										Instances = { billboardGui, clone },
									}

									table16.Players[character] = table19
									weakCache3[arg] = table19

									table19.Connections[1] = character.AncestryChanged:Connect(function(child, parent2)
										if not parent2 then
											func22(character, table19)
										end
									end)

									api.UpdatePlayerESP(character)
								end

								weakCache2[arg] = func24
								weakCache[arg] = arg.CharacterAdded:Connect(func24)
								task.spawn(func24, arg.Character)
							end
						end
					end

					local func23, func24

					do
						func23 = function(arg, arg2)
							table17[arg2] = nil
							func21(table16.PCLDs, arg, arg2)

							if api.SetSmoothPCLDConnection then
								api.SetSmoothPCLDConnection()
							end
						end

						api.UpdatePCLDESP = function(arg)
							local value23 = table16.PCLDs[arg]
							local server = espConfig.Server
							if not value23 then
								return
							end

							if not (arg.Parent and value23.Clone.Parent and value23.Box.Parent and value23.Billboard.Parent) then
								return func23(arg, value23)
							end
							local value24 = api.IsWaitingPCLD(arg)
							value23.Waiting = value24
							value23.Box.Color3 = server.OutlineColor
							value23.Box.SurfaceColor3 = server.FillColor
							value23.Box.Transparency = server.OutlineTransparency
							value23.Box.SurfaceTransparency = server.FillTransparency
							value23.Box.LineThickness = server.OutlineThickness
							value23.Box.Visible = featureState.PCLDESP and not value24
							local player = sharedState.PCLDTracker.PartStates[arg]
							player = player and player.Player
							local value = player and select(2, api.Char(player))
							value = value and value.Position - arg.Position
							local state12 = server.NameEnabled and featureState.PCLDESP and not value24 and value and value:Dot(value) >= server.NameDistance * server.NameDistance
							value23.Billboard.StudsOffset = Vector3.new(0, server.NameYOffset, 0)
							value23.Billboard.Enabled = state12 == true
							if not state12 then
								return
							end

							if value23.CachedPlayer ~= player then
								value23.CachedPlayer = player
								value23.CachedName = api.FormatPlayer(player, true, true)
							end

							value23.NameLabel.Text = value23.CachedName
							value23.NameLabel.TextSize = server.NameSize
							value23.NameLabel.TextColor3 = server.NameColor
							value23.NameLabel.TextTransparency = server.NameTransparency
							value23.NameLabel.TextStrokeColor3 = server.NameOutlineColor
							value23.NameLabel.TextStrokeTransparency = server.NameOutlineTransparency
							value23.NameLabel.FontFace = api.GetFont(server.NameFont)
						end

						api.CreatePCLDESP = function(arg)
							if not arg or not arg.Parent or arg.Name ~= "PlayerCharacterLocationDetector" or api.IsWaitingPCLD(arg) then
								return
							end
							sharedState.PCLDParts[arg] = true
							if table16.PCLDs[arg] then
								return
							end
							local clone = arg:Clone()
							clone:ClearAllChildren()
							clone.Name = "SmoothPCLD"
							clone.CFrame = arg.CFrame
							clone.Anchored = true
							clone.CanCollide = false
							clone.CanTouch = false
							clone.CanQuery = false
							clone.CastShadow = false
							clone.Transparency = 1
							clone.Parent = arg.Parent
							local clone2 = selectionBox:Clone()
							clone2.Adornee = clone
							clone2.Visible = not api.IsWaitingPCLD(arg)
							clone2.Parent = clone
							local billboardGui = Instance.new("BillboardGui")
							billboardGui.Enabled = false
							billboardGui.Adornee = clone
							billboardGui.Size = UDim2.fromOffset(200, 150)
							billboardGui.SizeOffset = Vector2.new(0, 0.5)
							billboardGui.AlwaysOnTop = true
							billboardGui.Parent = screenGui
							local textLabel = Instance.new("TextLabel")
							textLabel.BackgroundTransparency = 1
							textLabel.Size = UDim2.new(1, 0, 0, 0)
							textLabel.AutomaticSize = Enum.AutomaticSize.Y
							textLabel.Position = UDim2.fromScale(0, 1)
							textLabel.AnchorPoint = Vector2.new(0, 1)
							textLabel.TextStrokeTransparency = 0
							textLabel.TextXAlignment = Enum.TextXAlignment.Center
							textLabel.TextYAlignment = Enum.TextYAlignment.Top
							textLabel.Parent = billboardGui
							local now3 = tick()

							local table18 = {
								Part = arg,
								Clone = clone,
								Box = clone2,
								Billboard = billboardGui,
								NameLabel = textLabel,
								From = clone.CFrame,
								Target = arg.CFrame,
								StartedAt = now3,
								LastUpdate = now3,
								Duration = 0.32,
								Waiting = false,
								Moving = false,
								Connections = {},
								Instances = { billboardGui, clone },
							}

							table16.PCLDs[arg] = table18

							table18.Connections[1] = arg:GetPropertyChangedSignal("CFrame"):Connect(function()
								if unloaded or not clone.Parent then
									return
								end
								local value23 = api.IsWaitingPCLD(arg)
								table18.Waiting = value23

								if value23 then
									table18.Moving = false
									table17[table18] = nil
								else
									if not featureState.PCLDESP then
										api.UpdatePCLDESP(arg)
										return
									end

									if not featureState.SmoothPCLD then
										local cFrame2 = arg.CFrame
										table18.Moving = false
										table17[table18] = nil
										clone.CFrame = cFrame2
										table18.From = cFrame2
										table18.Target = cFrame2
										table18.LastUpdate = tick()
									elseif arg.CFrame ~= table18.Target then
										local now4 = tick()
										local num36 = now4 - table18.LastUpdate
										table18.From = clone.CFrame
										table18.Target = arg.CFrame
										table18.StartedAt = now4
										table18.LastUpdate = now4
										table18.Duration = math.clamp(num36 * 1.05, 0.08, 0.5)
										table18.Moving = true
										table17[table18] = true
										api.SetSmoothPCLDConnection()
									end
								end

								api.UpdatePCLDESP(arg)
							end)

							table18.Connections[2] = arg.AncestryChanged:Connect(function(child, parent2)
								if not parent2 then
									func23(arg, table18)
								end
							end)

							api.UpdatePCLDESP(arg)
						end

						api.SnapPCLDESP = function()
							for k, pclD in pairs(table16.PCLDs) do
								if k.Parent and pclD.Clone.Parent then
									pclD.Moving = false

									if not api.IsWaitingPCLD(k) then
										pclD.Clone.CFrame = k.CFrame
										pclD.From = k.CFrame
										pclD.Target = k.CFrame
										pclD.LastUpdate = tick()
									end

									api.UpdatePCLDESP(k)
								else
									func23(k, pclD)
								end
							end

							table.clear(table17)
							api.SetSmoothPCLDConnection()
						end

						func24 = function(arg, arg2)
							func21(table16.Stickies, arg, arg2)
						end

						do
							local function func25(arg, adornee)
								if not adornee:IsA("BasePart") or adornee.Transparency >= 1 or adornee.LocalTransparencyModifier >= 1 or arg.Parts[adornee] then
									return
								end
								local boxHandleAdornment = Instance.new("BoxHandleAdornment")
								local table18 = {}
								local num36 = adornee.Size * 0.5

								local function func26(arg2, arg3)
									local lineHandleAdornment = Instance.new("LineHandleAdornment")
									local value23 = adornee
									local cframe = CFrame.lookAt(arg2, arg3)
									local magnitude = (arg3 - arg2).Magnitude
									lineHandleAdornment.Adornee = value23
									lineHandleAdornment.CFrame = cframe
									lineHandleAdornment.Length = magnitude
									local value24 = screenGui
									lineHandleAdornment.Thickness = 2
									lineHandleAdornment.AlwaysOnTop = true
									lineHandleAdornment.ZIndex = 2
									lineHandleAdornment.Parent = value24
									table.insert(table18, lineHandleAdornment)
									table.insert(arg.Instances, lineHandleAdornment)
								end

								for i = -1, 1, 2 do
									for i2 = -1, 1, 2 do
										local vector = Vector3.new
										local x = num36.X
										local num37 = i * num36.Y
										local num38 = i2 * num36.Z
										func26(Vector3.new(-num36.X, i * num36.Y, i2 * num36.Z), vector(x, num37, num38))
										local vector2 = Vector3.new
										local num39 = i * num36.X
										local y = num36.Y
										local num40 = i2 * num36.Z
										func26(Vector3.new(i * num36.X, -num36.Y, i2 * num36.Z), vector2(num39, y, num40))
										local vector3 = Vector3.new
										local num41 = i * num36.X
										local num42 = i2 * num36.Y
										local z = num36.Z
										func26(Vector3.new(i * num36.X, i2 * num36.Y, -num36.Z), vector3(num41, num42, z))
									end
								end

								local size = adornee.Size
								boxHandleAdornment.Adornee = adornee
								boxHandleAdornment.Size = size
								boxHandleAdornment.AlwaysOnTop = true
								boxHandleAdornment.ZIndex = 1
								boxHandleAdornment.Parent = screenGui
								arg.Parts[adornee] = { table18, boxHandleAdornment }
								table.insert(arg.Instances, boxHandleAdornment)
							end

							api.UpdateStickyESP = function(arg)
								local value23 = table16.Stickies[arg]
								local sticky = espConfig.Sticky
								if not value23 then
									return
								end

								if not (arg.Parent and value23.StickyWeld.Parent) then
									return func24(arg, value23)
								end
								local part1 = value23.StickyWeld.Part1
								local character = localPlayer.Character
								local state12 = featureState.StickyESP and part1 ~= nil

								if state12 then
									state12 = not (character and part1:IsDescendantOf(character))
								end

								for k, part4 in pairs(value23.Parts) do
									if not k.Parent then
										value23.Parts[k] = nil
									else
										local visible = state12 and k.Transparency < 1 and k.LocalTransparencyModifier < 1
										local value24 = part4[1]
										local value25 = part4[2]
										local visible2 = visible and sticky.OutlineTransparency < 1
										visible = visible and sticky.FillTransparency < 1

										for _, value26 in ipairs(value24) do
											if value26.Visible ~= visible2 then
												value26.Visible = visible2
											end

											if value26.Color3 ~= sticky.OutlineColor then
												value26.Color3 = sticky.OutlineColor
											end

											if value26.Transparency ~= sticky.OutlineTransparency then
												value26.Transparency = sticky.OutlineTransparency
											end

											if value26.Thickness ~= sticky.OutlineThickness then
												value26.Thickness = sticky.OutlineThickness
											end
										end

										if value25.Visible ~= visible then
											value25.Visible = visible
										end

										if value25.Color3 ~= sticky.FillColor then
											value25.Color3 = sticky.FillColor
										end

										if value25.Transparency ~= sticky.FillTransparency then
											value25.Transparency = sticky.FillTransparency
										end
									end
								end
							end

							api.CreateStickyESP = function(arg)
								if table16.Stickies[arg] then
									return
								end
								local stickyPart = arg:WaitForChild("StickyPart", 0.15)
								stickyPart = stickyPart and stickyPart:WaitForChild("StickyWeld", 0.15)
								if not stickyPart or unloaded or not featureState.StickyESP or not arg.Parent or table16.Stickies[arg] then
									return
								end
								local table18 = { StickyWeld = stickyPart, Parts = {}, Connections = {}, Instances = {} }
								table16.Stickies[arg] = table18

								for _, value23 in arg:QueryDescendants("BasePart") do
									func25(table18, value23)
								end

								table18.Connections[1] = stickyPart:GetPropertyChangedSignal("Part1"):Connect(function()
									api.UpdateStickyESP(arg)
								end)

								table18.Connections[2] = arg.AncestryChanged:Connect(function(child, parent2)
									if not parent2 then
										func24(arg, table18)
									end
								end)

								table18.Connections[3] = stickyPart.Destroying:Connect(function()
									func24(arg, table18)
								end)

								table18.Connections[4] = arg.DescendantAdded:Connect(function(descendant)
									func25(table18, descendant)
									api.UpdateStickyESP(arg)
								end)

								api.UpdateStickyESP(arg)
							end
						end
					end

					do
						local function func25(arg, arg2)
							func21(table16.BlackHoles, arg, arg2)
						end

						api.UpdateBlackHoleESP = function(arg)
							local value23 = table16.BlackHoles[arg]
							local blackhole = espConfig.Blackhole
							if not value23 then
								return
							end

							if not (arg.Parent and value23.Hole.Parent and value23.Highlight.Parent and value23.Billboard.Parent) then
								return func25(arg, value23)
							end
							value23.Highlight.FillColor = blackhole.FillColor
							value23.Highlight.OutlineColor = blackhole.OutlineColor
							value23.Highlight.FillTransparency = blackhole.FillTransparency
							value23.Highlight.OutlineTransparency = blackhole.OutlineTransparency
							value23.Highlight.Enabled = featureState.BlackholeESP
							value23.Billboard.StudsOffset = Vector3.new(0, blackhole.NameYOffset, 0)
							value23.Billboard.Enabled = featureState.BlackholeESP and blackhole.NameEnabled
							value23.Label.TextSize = blackhole.NameSize
							value23.Label.TextColor3 = blackhole.NameColor
							value23.Label.TextTransparency = blackhole.NameTransparency
							value23.Label.TextStrokeColor3 = blackhole.NameOutlineColor
							value23.Label.TextStrokeTransparency = blackhole.NameOutlineTransparency
							value23.Label.FontFace = api.GetFont(blackhole.NameFont)
						end

						api.CreateBlackHoleESP = function(arg, arg2)
							if unloaded or not arg then
								return
							end

							if table16.BlackHoles[arg] then
								return table16.BlackHoles[arg]
							end
							local hole = arg:WaitForChild("Hole", 1.5)
							if not hole then
								return
							end
							local clone = highlight:Clone()
							clone.Name = "Blackhole"
							clone.Adornee = hole
							clone.Parent = hole
							local billboardGui = Instance.new("BillboardGui")
							billboardGui.Name = "BlackholeName"
							billboardGui.Enabled = false
							billboardGui.Size = UDim2.fromOffset(220, 60)
							billboardGui.SizeOffset = Vector2.new(0, 0.5)
							billboardGui.StudsOffset = Vector3.new(0, 5, 0)
							billboardGui.AlwaysOnTop = true
							billboardGui.Adornee = hole
							billboardGui.Parent = screenGui
							local textLabel = Instance.new("TextLabel")
							textLabel.Name = "Label"
							textLabel.BackgroundTransparency = 1
							textLabel.Size = UDim2.fromScale(1, 1)
							textLabel.TextStrokeTransparency = 0
							textLabel.TextXAlignment = Enum.TextXAlignment.Center
							textLabel.TextYAlignment = Enum.TextYAlignment.Center
							textLabel.Text = "Kicked: " .. api.FormatPlayer(arg2, true)
							textLabel.Parent = billboardGui

							local table18 = {
								Hole = hole,
								Player = arg2,
								Highlight = clone,
								Billboard = billboardGui,
								Label = textLabel,
								Connections = {},
								Instances = { billboardGui, clone },
							}

							table16.BlackHoles[arg] = table18

							table18.Connections[1] = arg.AncestryChanged:Connect(function(child, parent2)
								if not parent2 then
									func25(arg, table18)
								end
							end)

							api.UpdateBlackHoleESP(arg)
							return table18
						end

						api.RefreshESP = function(arg)
							task.spawn(function()
								if arg == "Player" then
									for _, value23 in ipairs(sharedState.PlayerList) do
										if value23 ~= localPlayer then
											api.CreatePlayerESP(value23)
										end
									end
								elseif arg == "Server" then
									for k in pairs(sharedState.PCLDParts) do
										if not k.Parent or k.Name ~= "PlayerCharacterLocationDetector" then
											sharedState.PCLDParts[k] = nil
										elseif not api.IsWaitingPCLD(k) then
											api.CreatePCLDESP(k)
										end
									end
								elseif arg == "Sticky" then
									for _, value23 in ipairs(workspace:QueryDescendants("BasePart#StickyPart")) do
										if value23.Parent then
											api.CreateStickyESP(value23.Parent)
										end
									end
								end

								api.UpdateESP(arg)
							end)
						end

						api.UpdateESP = function(arg)
							local value23 = espConfig[arg]
							if not value23 then
								return
							end

							for k in pairs(value23.Objects) do
								if arg == "Player" then
									api.UpdatePlayerESP(k)
								elseif arg == "Server" then
									api.UpdatePCLDESP(k)
								elseif arg == "Sticky" then
									api.UpdateStickyESP(k)
								elseif arg == "Blackhole" then
									api.UpdateBlackHoleESP(k)
								end
							end
						end

						api.UpdateSmoothPCLD = function()
							local now3 = tick()

							for k in pairs(table17) do
								if k.Moving and k.Part.Parent and k.Clone.Parent then
									local num36 = math.clamp((now3 - k.StartedAt) / k.Duration, 0, 1)
									k.Clone.CFrame = k.From:Lerp(k.Target, num36)

									if num36 >= 1 then
										k.Moving = false
										table17[k] = nil
									end
								else
									table17[k] = nil
								end
							end

							if not next(table17) then
								api.SetSmoothPCLDConnection()
							end
						end

						api.SetSmoothPCLDConnection = function()
							if not featureState.PCLDESP or not featureState.SmoothPCLD then
								for k in pairs(table17) do
									k.Moving = false
								end

								table.clear(table17)
							end

							api.SetRuntimeConnection("SmoothPCLD", RunService.RenderStepped, featureState.PCLDESP and featureState.SmoothPCLD and next(table17) ~= nil, api.UpdateSmoothPCLD)
						end

						api.CleanupESP = function()
							table.clear(table17)
							api.SetSmoothPCLDConnection()

							for k in pairs(weakCache) do
								api.RemovePlayerESP(k)
							end

							for k, player in pairs(table16.Players) do
								func22(k, player)
							end

							for k, pclD in pairs(table16.PCLDs) do
								func23(k, pclD)
							end

							for k, sticky in pairs(table16.Stickies) do
								func24(k, sticky)
							end

							for k, blackHole in pairs(table16.BlackHoles) do
								func25(k, blackHole)
							end
						end
					end
				end
			end

			do
				api.UpdateCustomCrosshair = function()
					local customCrosshair = sharedState.CustomCrosshair
					local state12 = featureState.CustomCrosshair and type(configValues.CustomCrosshairImage) == "string" and configValues.CustomCrosshairImage ~= ""

					api.SetRuntimeConnection("CustomCrosshairAdded", playerGui.ChildAdded, state12, function(arg)
						if arg:IsA("ScreenGui") and arg.Name == "Crosshairs" then
							api.UpdateCustomCrosshair()
						end
					end)

					if not state12 then
						api.SetRuntimeConnection("CustomCrosshairEnabled", playerGui.ChildAdded, false)
						customCrosshair.GameScreen = nil

						if customCrosshair.Gui then
							customCrosshair.Gui:Destroy()
							customCrosshair.Gui = nil
							customCrosshair.Image = nil
						end

						for k, value23 in customCrosshair.Hidden, nil, nil do
							if k.Parent then
								k.Enabled = value23
							end

							customCrosshair.Hidden[k] = nil
						end

						return
					end

					if not (customCrosshair.Gui and customCrosshair.Gui.Parent) then
						local screenGui2 = Instance.new("ScreenGui")
						local imageLabel = Instance.new("ImageLabel")
						screenGui2.Name = "RSCCustomCrosshair"
						screenGui2.IgnoreGuiInset = true
						screenGui2.ResetOnSpawn = false
						screenGui2.DisplayOrder = 100
						local udim2 = UDim2.fromScale(0.5, 0.5)
						imageLabel.Name = "Crosshair"
						imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
						imageLabel.Position = udim2
						local fit = Enum.ScaleType.Fit
						imageLabel.BackgroundTransparency = 1
						imageLabel.BorderSizePixel = 0
						imageLabel.ScaleType = fit
						imageLabel.Parent = screenGui2
						screenGui2.Parent = playerGui
						customCrosshair.Gui = screenGui2
						customCrosshair.Image = imageLabel
					end

					customCrosshair.Image.Image = configValues.CustomCrosshairImage
					customCrosshair.Image.ImageColor3 = configValues.CustomCrosshairColor
					customCrosshair.Image.Size = UDim2.fromOffset(configValues.CustomCrosshairSize, configValues.CustomCrosshairSize)
					local crosshairs = playerGui:FindFirstChild("Crosshairs")

					if crosshairs and crosshairs:IsA("ScreenGui") then
						if customCrosshair.Hidden[crosshairs] == nil then
							customCrosshair.Hidden[crosshairs] = crosshairs.Enabled
						end

						crosshairs.Enabled = false

						if customCrosshair.GameScreen ~= crosshairs then
							api.SetRuntimeConnection("CustomCrosshairEnabled", crosshairs:GetPropertyChangedSignal("Enabled"), false)
							customCrosshair.GameScreen = crosshairs

							api.SetRuntimeConnection("CustomCrosshairEnabled", crosshairs:GetPropertyChangedSignal("Enabled"), true, function()
								if featureState.CustomCrosshair and crosshairs.Enabled then
									crosshairs.Enabled = false
								end
							end)
						end
					elseif customCrosshair.GameScreen then
						api.SetRuntimeConnection("CustomCrosshairEnabled", playerGui.ChildAdded, false)
						customCrosshair.GameScreen = nil
					end
				end

				api.SetCustomCrosshair = function(customCrosshair)
					featureState.CustomCrosshair = customCrosshair
					api.UpdateCustomCrosshair()
				end

				local table16 = {}

				local function func21(arg, arg2)
					sharedState.CharacterHighlightParts[arg] = nil
					arg2.MaterialConnection:Disconnect()
					arg2.ColorConnection:Disconnect()

					if arg.Parent then
						local color = arg2.Color
						local physical = arg2.Physical
						arg.Material = arg2.Material
						arg.Color = color
						arg.CustomPhysicalProperties = physical
					end
				end

				api.ApplyCharacterHighlightPart = function(arg, affect)
					if not (arg and arg:IsA("BasePart")) then
						return
					end
					local table17 = sharedState.CharacterHighlightParts[arg]

					if arg.Parent and not unloaded and featureState.ForcefieldChar and sharedState.CharacterHighlightAffects[affect] then
						if not table17 then
							table17 = {
								Material = arg.Material,
								Color = arg.Color,
								Affect = affect,
								Physical = arg.CustomPhysicalProperties,
								CurrentPhysical = arg.CurrentPhysicalProperties,
							}

							sharedState.CharacterHighlightParts[arg] = table17

							table17.MaterialConnection = arg:GetPropertyChangedSignal("Material"):Connect(function()
								if arg.Material ~= Enum.Material.ForceField and sharedState.CharacterHighlightParts[arg] == table17 and not unloaded and featureState.ForcefieldChar and sharedState.CharacterHighlightAffects[table17.Affect] then
									arg.Material = Enum.Material.ForceField
								end
							end)

							table17.ColorConnection = arg:GetPropertyChangedSignal("Color"):Connect(function()
								if arg.Color ~= configValues.ForcefieldColor and sharedState.CharacterHighlightParts[arg] == table17 and not unloaded and featureState.ForcefieldChar and sharedState.CharacterHighlightAffects[table17.Affect] then
									arg.Color = configValues.ForcefieldColor
								end
							end)
						end

						table17.Affect = affect

						if affect == "Character" and arg.CustomPhysicalProperties ~= table17.CurrentPhysical then
							arg.CustomPhysicalProperties = table17.CurrentPhysical
						end

						if arg.Material ~= Enum.Material.ForceField then
							arg.Material = Enum.Material.ForceField
						end

						if arg.Color ~= configValues.ForcefieldColor then
							arg.Color = configValues.ForcefieldColor
						end
					elseif table17 then
						func21(arg, table17)
					end
				end

				api.UpdateCharacterHighlightAffects = function()
					for k, characterHighlightPart in pairs(sharedState.CharacterHighlightParts) do
						if not k.Parent or unloaded or not featureState.ForcefieldChar or not sharedState.CharacterHighlightAffects[characterHighlightPart.Affect] then
							func21(k, characterHighlightPart)
						end
					end

					if not unloaded and featureState.ForcefieldChar and sharedState.CharacterHighlightAffects["Coconut Forms"] then
						for _, value23 in sharedState.CoconutForms.Models, nil, nil do
							for _, value24 in value23:QueryDescendants("BasePart") do
								api.ApplyCharacterHighlightPart(value24, "Coconut Forms")
							end
						end
					end

					if not unloaded and featureState.ForcefieldChar and sharedState.CharacterHighlightAffects["Anti Kick"] and value18 then
						for _, value23 in value18:GetChildren() do
							api.ApplyCharacterHighlightPart(value23, "Anti Kick")
						end
					end

					api.UpdateChinaHat()
				end

				api.ClearChinaHat = function()
					if table16.Hat then
						table16.Hat:Destroy()
						table16.Hat = nil
					end
				end

				api.UpdateChinaHat = function()
					local hat = table16.Hat
					if not (hat and hat.Parent) then
						return
					end
					local chinaHat = featureState.ForcefieldChar and sharedState.CharacterHighlightAffects["China Hat"]
					local forceField

					if chinaHat then
						forceField = Enum.Material.ForceField
					else
						forceField = Enum.Material.Neon
					end

					local forcefieldColor

					if chinaHat then
						forcefieldColor = configValues.ForcefieldColor
					else
						forcefieldColor = configValues.ChinaHatColor
					end

					local transparency

					if chinaHat then
						transparency = 0
					else
						transparency = 0.75
					end

					if hat.Material ~= forceField then
						hat.Material = forceField
					end

					if hat.Color ~= forcefieldColor then
						hat.Color = forcefieldColor
					end

					if hat.Transparency ~= transparency then
						hat.Transparency = transparency
					end
				end

				api.CreateChinaHat = function(arg)
					local head = arg and arg:WaitForChild("Head", 5)
					if unloaded or not featureState.ChinaHat or arg ~= localPlayer.Character or not head then
						return
					end
					api.ClearChinaHat()
					local meshPart = Instance.new("MeshPart")
					table16.Hat = meshPart
					meshPart.Name = "RSCChinaHat"
					meshPart.MeshId = "rbxassetid://1778999"
					meshPart.Size = Vector3.new(3, 0.7, 3)
					meshPart.Transparency = 0.75
					meshPart.CanCollide = false
					meshPart.CanTouch = false
					meshPart.CanQuery = false
					meshPart.Massless = true
					meshPart.CastShadow = false
					meshPart.DoubleSided = true
					local value23 = currentCamera
					meshPart.CFrame = head.CFrame * CFrame.new(0, 1, 0)
					meshPart.Parent = value23
					local weldConstraint = Instance.new("WeldConstraint", meshPart)
					weldConstraint.Part0 = meshPart
					weldConstraint.Part1 = head
					api.UpdateChinaHat()
				end

				api.SetChinaHat = function(chinaHat)
					featureState.ChinaHat = chinaHat

					api.SetRuntimeConnection("ChinaHatRespawn", localPlayer.CharacterAdded, chinaHat, function(arg)
						task.defer(api.CreateChinaHat, arg)
					end)

					api.SetRuntimeConnection("ChinaHatVisibility", RunService.RenderStepped, chinaHat, function()
						if table16.Hat then
							local hat = table16.Hat
							local localTransparencyModifier

							if (currentCamera.CFrame.Position - currentCamera.Focus.Position).Magnitude <= 0.6 then
								localTransparencyModifier = 1
							else
								localTransparencyModifier = 0
							end

							hat.LocalTransparencyModifier = localTransparencyModifier
						end
					end)

					if chinaHat then
						task.defer(api.CreateChinaHat, localPlayer.Character)
					else
						api.ClearChinaHat()
					end
				end

				local function func22()
					if table16.Connection then
						table16.Connection:Disconnect()
						table16.Connection = nil
					end

					table16.Character = nil

					for k, characterHighlightPart in pairs(sharedState.CharacterHighlightParts) do
						if characterHighlightPart.Affect == "Character" then
							func21(k, characterHighlightPart)
						end
					end
				end

				local function func23(descendant)
					if not table16.Character or not descendant:IsDescendantOf(table16.Character) then
						return
					end
					api.ApplyCharacterHighlightPart(descendant, "Character")
				end

				local function func24(character)
					func22()
					if unloaded or not featureState.ForcefieldChar or not sharedState.CharacterHighlightAffects.Character or not character then
						return
					end
					table16.Character = character
					table16.Connection = character.DescendantAdded:Connect(func23)

					for _, value23 in ipairs(character:QueryDescendants("BasePart")) do
						func23(value23)
					end
				end

				api.UpdateCharacterHighlight = function()
					if unloaded or not featureState.ForcefieldChar then
						return
					end
					local character = table16.Character
					local forcefieldColor = configValues.ForcefieldColor

					for k, characterHighlightPart in pairs(sharedState.CharacterHighlightParts) do
						if not k.Parent or not sharedState.CharacterHighlightAffects[characterHighlightPart.Affect] or characterHighlightPart.Affect == "Character" and (not character or not k:IsDescendantOf(character)) then
							func21(k, characterHighlightPart)
						elseif k.Color ~= forcefieldColor then
							k.Color = forcefieldColor
						end
					end

					api.UpdateChinaHat()
				end

				api.SetCharacterHighlight = function(forcefieldChar)
					featureState.ForcefieldChar = forcefieldChar
					local character = forcefieldChar and sharedState.CharacterHighlightAffects.Character

					api.SetRuntimeConnection("CharacterHighlightRespawn", localPlayer.CharacterAdded, character, function(arg)
						task.defer(func24, arg)
					end)

					api.SetRuntimeConnection("CharacterHighlightAppearance", localPlayer.CharacterAppearanceLoaded, character, function(arg)
						if arg ~= table16.Character then
							return
						end
						api.UpdateCharacterHighlight()
					end)

					if not character then
						func22()
					elseif table16.Character ~= localPlayer.Character then
						func24(localPlayer.Character)
					end

					api.UpdateCharacterHighlightAffects()
				end
			end

			api.UpdateParticles = function(arg)
				local particleSettings = sharedState.ParticleSettings
				local state12 = not arg

				if state12 or arg == "BoxSize" then
					part2.Size = Vector3.one * particleSettings.BoxSize
				end

				if state12 or arg == "Texture" then
					particleEmitter.Texture = particleSettings.Texture
				end

				if state12 or arg == "Count" then
					particleEmitter.Rate = particleSettings.Count
				end

				if state12 or arg == "LifeTime" then
					particleEmitter.Lifetime = NumberRange.new(particleSettings.LifeTime)
				end

				if state12 or arg == "SpeedMin" or arg == "SpeedMax" then
					particleEmitter.Speed = NumberRange.new(particleSettings.SpeedMin, particleSettings.SpeedMax)
				end

				if state12 or arg == "Color" then
					particleEmitter.Color = ColorSequence.new(particleSettings.Color)
				end

				if state12 or arg == "ParticleSize" then
					local value23 = particleEmitter
					local numberSequence = NumberSequence.new
					local table16 = {}
					local value24 = NumberSequenceKeypoint.new(0, 0)
					local value25 = NumberSequenceKeypoint.new(0.1, particleSettings.ParticleSize)
					local value26 = NumberSequenceKeypoint.new(0.9, particleSettings.ParticleSize)
					local new = NumberSequenceKeypoint.new
					table16[1] = value24
					table16[2] = value25
					table16[3] = value26

					do
						local values = table.pack(new(1, 0))
						table.move(values, 1, values.n, 4, table16)
					end

					value23.Size = numberSequence(table16)
				end

				if state12 or arg == "Transparency" then
					particleEmitter.Transparency = NumberSequence.new(particleSettings.Transparency)
				end
			end

			api.UpdateParticlePosition = function()
				if currentCamera then
					part2.CFrame = currentCamera.CFrame
				end
			end

			api.SetParticlesEnabled = function(enabled)
				sharedState.ParticleSettings.Enabled = enabled
				local updateParticlePosition = api.UpdateParticlePosition
				api.SetRuntimeConnection("Particles", currentCamera:GetPropertyChangedSignal("CFrame"), enabled, updateParticlePosition)
				particleEmitter.Enabled = enabled

				if enabled then
					api.UpdateParticles()
					api.UpdateParticlePosition()
				else
					particleEmitter:Clear()
				end
			end

			do
				local table16 = {}
				local state12 = false
				local state13 = false
				local state14 = false
				local state15 = false
				local table17 = { Materials = true, Textures = true, Reflections = true, Shadows = true }

				local function func21(arg, arg2, arg3)
					local value23 = arg[arg2]
					if value23 == arg3 then
						return
					end

					if not pcall(function()
						arg[arg2] = arg3
					end) then
						return
					end
					table16[arg] = table16[arg] or {}
					table16[arg][arg2] = table16[arg][arg2] or { value23, arg3 }
				end

				local function func22(arg)
					if not state12 then
						return
					end

					if arg:IsA("BasePart") and not arg:IsA("Terrain") then
						if table17.Materials and arg.Material ~= Enum.Material.ForceField then
							func21(arg, "Material", Enum.Material.SmoothPlastic)
							func21(arg, "MaterialVariant", "")
						end

						if table17.Reflections then
							func21(arg, "Reflectance", 0)
						end

						if table17.Shadows then
							func21(arg, "CastShadow", false)
						end

						if table17.Textures and arg:IsA("MeshPart") then
							func21(arg, "TextureID", "")
						end
					elseif table17.Textures and (arg:IsA("Decal") or arg:IsA("Texture")) then
						func21(arg, "Transparency", 1)
					elseif table17.Textures and arg:IsA("SpecialMesh") then
						func21(arg, "TextureId", "")
					end
				end

				api.SetBoostFPS = function(arg)
					state12 = arg and not unloaded
					local value23 = state14
					local state16

					if state14 then
						state16 = value23
					else
						state16 = state12 == state13 and not state15
					end

					if state16 then
						return
					end
					state14 = true

					task.spawn(function()
						while true do
							local now3 = os.clock()

							if state12 and not state13 then
								state13 = true
								state15 = false

								if table17.Shadows then
									func21(Lighting, "GlobalShadows", false)
								end

								api.SetRuntimeConnection("BoostFPSAdded", workspace.DescendantAdded, true, func22)

								for _, value24 in workspace:QueryDescendants("BasePart, Decal, Texture, SpecialMesh") do
									if state12 then
										func22(value24)

										if os.clock() - now3 > 0.004 then
											task.wait()
											now3 = os.clock()
										end

										continue
									end

									break
								end
							else
								api.SetRuntimeConnection("BoostFPSAdded", nil, false)

								for k, value24 in table16, nil, nil do
									if k.Parent then
										for k2, value25 in value24, nil, nil do
											if k[k2] == value25[2] then
												pcall(function()
													k[k2] = value25[1]
												end)
											end
										end
									end

									if not unloaded and os.clock() - now3 > 0.004 then
										task.wait()
										now3 = os.clock()
									end
								end

								table.clear(table16)
								state13 = false

								if not state12 then
									state15 = false
								end
							end

							if not (state12 == state13 and not state15) then
								continue
							end
							break
						end

						state14 = false
					end)
				end

				api.SetBoostFPSOptions = function(arg)
					table17 = arg
					state15 = state12
					api.SetBoostFPS(state12)
				end
			end
		end

		do
			do
				local anchorSettings, objectStates, objectGroups, table16, num36, vector, vector2, func21, func22, func23
				local func24, func25, func26, func27, func28, func29

				do
					do
						local func30

						do
							local func31

							do
								api.SetCameraOcclusionMode = function(devCameraOcclusionMode)
									if pcall(function()
										localPlayer.DevCameraOcclusionMode = devCameraOcclusionMode
									end) and localPlayer.DevCameraOcclusionMode == devCameraOcclusionMode then
										return true
									end
									return sethiddenproperty and pcall(sethiddenproperty, localPlayer, "DevCameraOcclusionMode", devCameraOcclusionMode)
								end

								api.SetCameraPopper = function(arg)
									local states = sharedState.States
									local cameraPopperPatch = states.CameraPopperPatch

									if not arg then
										if not cameraPopperPatch then
											return true
										end
										local ok = pcall(cameraPopperPatch[1], cameraPopperPatch[2], cameraPopperPatch[3])

										if ok then
											states.CameraPopperPatch = nil
										end

										return ok
									end

									if cameraPopperPatch then
										return true
									end
									local value22 = hookfunction or replaceclosure
									local playerModule = localPlayer.PlayerScripts:FindFirstChild("PlayerModule")
									playerModule = playerModule and playerModule:FindFirstChild("CameraModule")
									playerModule = playerModule and playerModule:FindFirstChild("ZoomController")
									playerModule = playerModule and playerModule:FindFirstChild("Popper")
									if not value22 or not playerModule then
										return false
									end
									local ok, result = pcall(require, playerModule)
									if not ok or type(result) ~= "function" then
										return false
									end

									local ok2, result2 = pcall(value22, result, function(arg2, arg3)
										return arg3
									end)

									if ok2 then
										states.CameraPopperPatch = { value22, result, result2 }
									end

									return ok2
								end

								api.SetCameraNoclip = function(cameraNoclip)
									local states = sharedState.States
									featureState.CameraNoclip = cameraNoclip
									local value22 = cameraNoclip and api.SetCameraPopper(true)

									if cameraNoclip then
										if states.CameraOcclusionMode == nil then
											states.CameraOcclusionMode = localPlayer.DevCameraOcclusionMode
										end

										if not value22 then
											api.SetCameraOcclusionMode(Enum.DevCameraOcclusionMode.Invisicam)
										end
									end

									api.SetRuntimeConnection("CameraNoclip", localPlayer:GetPropertyChangedSignal("DevCameraOcclusionMode"), cameraNoclip and not value22, function()
										if featureState.CameraNoclip and localPlayer.DevCameraOcclusionMode ~= Enum.DevCameraOcclusionMode.Invisicam then
											api.SetCameraOcclusionMode(Enum.DevCameraOcclusionMode.Invisicam)
										end
									end)

									if not cameraNoclip then
										api.SetCameraPopper(false)

										if states.CameraOcclusionMode ~= nil then
											api.SetCameraOcclusionMode(states.CameraOcclusionMode)
											states.CameraOcclusionMode = nil
										end
									end
								end

								api.UpdateAspectRatio = function()
									currentCamera.CFrame = currentCamera.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, configValues.AspectRatio, 0, 0, 0, 1)
								end

								api.SetAspectRatio = function(aspectRatio)
									configValues.AspectRatio = aspectRatio

									if aspectRatio == 1 then
										if sharedState.States.AspectRatio then
											RunService:UnbindFromRenderStep("RSC-AR")
										end

										sharedState.States.AspectRatio = nil
									elseif not sharedState.States.AspectRatio then
										sharedState.States.AspectRatio = true
										RunService:BindToRenderStep("RSC-AR", Enum.RenderPriority.Camera.Value + 1, api.UpdateAspectRatio)
									end
								end

								do
									local num37 = 2147483648
									local num38 = 1e9

									func31 = function(arg)
										local function func32(arg2)
											if not arg2 or not arg2:IsA("BasePart") then
												return false
											end
											local position = arg2.Position
											return math.abs(math.abs(position.X) - num37) > num38 and math.abs(math.abs(position.Z) - num37) > num38
										end

										return func32(arg.Part0) and func32(arg.Part1)
									end
								end
							end

							func30 = function(arg, arg2)
								local value22 = sharedState.ShurikenLagWelds[arg]
								if not value22 then
									return
								end

								for _, value23 in value22.Connections, nil, nil do
									value23:Disconnect()
								end

								sharedState.ShurikenLagWelds[arg] = nil

								if arg2 and not arg.Parent and value22.Parent and value22.Parent.Parent then
									arg.Parent = value22.Parent
								end
							end

							do
								local function func32(arg)
									if not featureState.AntiShurikenLag or not arg:IsA("WeldConstraint") or arg.Name ~= "StickyWeld" or sharedState.BreakPartWelds[arg] or sharedState.ShurikenLagWelds[arg] then
										return
									end
									local table17 = { Parent = arg.Parent, Connections = {} }
									sharedState.ShurikenLagWelds[arg] = table17

									local function func33()
										if sharedState.BreakPartWelds[arg] then
											if not arg.Parent and table17.Parent and table17.Parent.Parent then
												arg.Parent = table17.Parent
											end

											return
										end

										if arg.Part0 and arg.Part1 and not func31(arg) then
											if arg.Parent then
												local value22 = arg
												table17.Parent = arg.Parent
												value22.Parent = nil
											end
										elseif not arg.Parent and table17.Parent and table17.Parent.Parent then
											arg.Parent = table17.Parent
										end
									end

									local connections = {}
									local connection = arg:GetPropertyChangedSignal("Enabled"):Connect(func33)
									local connection2 = arg:GetPropertyChangedSignal("Part0"):Connect(func33)
									local connection3 = arg:GetPropertyChangedSignal("Part1"):Connect(func33)
									local destroying = arg.Destroying
									local connect = destroying.Connect

									local function func34()
										func30(arg, false)
									end

									connections[1] = connection
									connections[2] = connection2
									connections[3] = connection3

									do
										local values = table.pack(connect(destroying, func34))
										table.move(values, 1, values.n, 4, connections)
									end

									table17.Connections = connections
									func33()
								end

								api.SetAntiShurikenLag = function(antiShurikenLag)
									featureState.AntiShurikenLag = antiShurikenLag
									api.SetRuntimeConnection("AntiShurikenLag", workspace.DescendantAdded, antiShurikenLag, func32)

									if antiShurikenLag then
										for _, value22 in workspace:QueryDescendants("WeldConstraint#StickyWeld") do
											func32(value22)
										end
									else
										for k in table.clone(sharedState.ShurikenLagWelds), nil, nil do
											func30(k, true)
										end
									end
								end
							end
						end

						do
							do
								local function func31(adornee, arg)
									if not featureState.HighlightBrokenParts or not adornee.Parent then
										if arg.Highlight then
											arg.Highlight:Destroy()
											arg.Highlight = nil
										end

										return
									end

									if not (arg.Highlight and arg.Highlight.Parent) then
										arg.Highlight = highlight:Clone()
										arg.Highlight.Name = "BreakPartHighlight"
										arg.Highlight.Adornee = adornee
										arg.Highlight.Enabled = true
										arg.Highlight.Parent = adornee
									end

									local brokenPartHighlight = sharedState.BrokenPartHighlight
									arg.Highlight.FillColor = brokenPartHighlight.FillColor
									arg.Highlight.OutlineColor = brokenPartHighlight.OutlineColor
									arg.Highlight.FillTransparency = brokenPartHighlight.FillTransparency
									arg.Highlight.OutlineTransparency = brokenPartHighlight.OutlineTransparency
								end

								api.SetBrokenPartHighlights = function(highlightBrokenParts)
									featureState.HighlightBrokenParts = highlightBrokenParts

									for k, value22 in sharedState.BrokenParts, nil, nil do
										func31(k, value22)
									end
								end

								api.TrackBrokenPart = function(arg, arg2)
									local table17 = sharedState.BrokenParts[arg]

									if not table17 then
										table17 = { Welds = {} }
										sharedState.BrokenParts[arg] = table17
									end

									table17.Welds[arg2] = true
									sharedState.BreakPartWelds[arg2] = true
									func30(arg2, true)
									func31(arg, table17)
								end
							end
						end
					end

					api.UntrackBrokenPart = function(arg, arg2)
						sharedState.BreakPartWelds[arg2] = nil
						local value22 = sharedState.BrokenParts[arg]
						if not value22 then
							return
						end
						value22.Welds[arg2] = nil
						if next(value22.Welds) then
							return
						end

						if value22.Highlight then
							value22.Highlight:Destroy()
						end

						sharedState.BrokenParts[arg] = nil
					end

					api.SpawnToy = function(arg, arg2, arg3, arg4)
						if type(arg) ~= "string" or arg == "" then
							return
						end

						if sharedState.FailedToys[arg] then
							return
						end
						local num37 = tonumber(arg3) or 0

						if sharedState.States.Spawning or #sharedState.SpawnQueue > 0 then
							if num37 <= 0 then
								return
							end
							sharedState.SpawnOrder = sharedState.SpawnOrder + 1
							local table17 = { Priority = num37, Order = sharedState.SpawnOrder }
							table.insert(sharedState.SpawnQueue, table17)

							table.sort(sharedState.SpawnQueue, function(arg5, arg6)
								local state12

								if arg5.Priority == arg6.Priority then
									state12 = arg5.Order < arg6.Order
								else
									state12 = arg5.Priority > arg6.Priority
								end

								return state12
							end)

							while true do
								task.wait()
								if not (unloaded or not sharedState.States.Spawning and sharedState.SpawnQueue[1] == table17) then
									continue
								end
								break
							end

							table.remove(sharedState.SpawnQueue, table.find(sharedState.SpawnQueue, table17))
							if unloaded then
								return
							end
						end

						local value22, value23 = api.Char()
						if not value23 then
							return
						end
						local state12 = inPlot.Value and not inOwnedPlot.Value
						if state12 and sharedState.States.Owning then
							return
						end
						sharedState.States.Spawning = true

						if state12 then
							sharedState.States.Owning = true
						end

						if localPlayer.CanSpawnToy.Value == false then
							repeat
								task.wait()
							until localPlayer.CanSpawnToy.Value
						end

						local cframe

						if state12 then
							cframe = CFrame.new(0, 25, 0)
						else
							cframe = value23.CFrame + Vector3.new(0, 15, 0)
						end

						local num38 = CFrame.new((arg2 or cframe).Position) + Vector3.new(0, 0, 20)
						local rotation

						if workspace:FindFirstChild("RotateOrientPart") then
							rotation = workspace.RotateOrientPart.Rotation
						else
							rotation = Vector3.zero
						end

						local value24 = rotation
						local value25 = nil
						local connection = nil

						connection = toysFolder.ChildAdded:Connect(function(child)
							if child.Name == arg then
								value25 = child

								if arg4 then
									sharedState.ToyAuraReserved[child] = true
								end

								if connection then
									connection:Disconnect()
								end
							end
						end)

						local cFrame2 = value23.CFrame
						local cframe2 = CFrame.new(0, 10, 0)
						local connection2 = nil

						if state12 then
							RunService:BindToRenderStep("STClient", Enum.RenderPriority.Camera.Value - 1, function()
								value23.CFrame = cFrame2
							end)

							connection2 = RunService.Heartbeat:Connect(function()
								cFrame2 = value23.CFrame
								value23.CFrame = cframe2
							end)
						end

						local now3 = tick()

						task.spawn(function()
							remotes.SpawnToy:InvokeServer(arg, num38, value24)
						end)

						while true do
							RunService.Heartbeat:Wait()

							if state12 then
								task.spawn(function()
									remotes.SpawnToy:InvokeServer(arg, num38, value24)
								end)
							end

							if not (value25 or tick() - now3 > 1.3) then
								continue
							end
							break
						end

						if state12 then
							RunService:UnbindFromRenderStep("STClient")

							if connection2 then
								connection2:Disconnect()
							end

							if value23 then
								value23.CFrame = cFrame2
							end
						end

						if connection then
							connection:Disconnect()
						end

						if not value25 then
							sharedState.FailedToys[arg] = true

							task.delay(2, function()
								sharedState.FailedToys[arg] = nil
							end)
						end

						sharedState.States.Spawning = false

						if state12 then
							sharedState.States.Owning = false
						end

						return value25
					end

					api.DestroyToy = function(arg)
						if arg and arg:IsA("Model") then
							remotes.DestroyToy:FireServer(arg)
						end
					end

					api.GetInventory = function(arg)
						local value22 = workspace:FindFirstChild(arg.Name .. "SpawnedInToys")
						local value23 = nil

						for _, child in pairs(workspace.Plots:GetChildren()) do
							for _, child2 in pairs(child.PlotSign.ThisPlotsOwners:GetChildren()) do
								if child2:IsA("StringValue") and child2.Value == arg.Name then
									value23 = workspace.PlotItems:FindFirstChild(child.Name)
								end
							end
						end

						return value22, value23
					end

					api.BreakHoldable = function(arg, arg2, arg3)
						local value22, value23, value24 = api.Char()
						local leftGripAttachment = value22 and value22:FindFirstChild("Left Arm") and value22["Left Arm"]:FindFirstChild("LeftGripAttachment")
						local holdPart = arg and arg:FindFirstChild("HoldPart")
						local holdItemRemoteFunction = holdPart and holdPart:WaitForChild("HoldItemRemoteFunction", 0.45)
						local dropItemRemoteFunction = holdItemRemoteFunction and holdPart:WaitForChild("DropItemRemoteFunction", 0.45)
						local rigidConstraint = dropItemRemoteFunction and holdPart:WaitForChild("RigidConstraint", 0.45)
						if not (value22 and value24 and leftGripAttachment and holdItemRemoteFunction and dropItemRemoteFunction and rigidConstraint) then
							return false
						end

						if arg3 then
							rigidConstraint.Enabled = false
						end

						local now3 = tick()

						while true do
							local state12 = value22.Parent and arg.Parent and leftGripAttachment.Parent and rigidConstraint.Parent and rigidConstraint.Attachment1 ~= leftGripAttachment

							if state12 then
								state12 = tick() - now3 < (arg2 or 0.6)
							end

							if state12 then
								task.spawn(function()
									pcall(holdItemRemoteFunction.InvokeServer, holdItemRemoteFunction, arg, value22)
								end)

								task.wait()
								continue
							end

							break
						end

						if rigidConstraint.Attachment1 ~= leftGripAttachment then
							return false
						end

						task.spawn(function()
							pcall(dropItemRemoteFunction.InvokeServer, dropItemRemoteFunction, arg)
						end)

						dropItemRemoteFunction:Destroy()
						local now4 = tick()

						while true do
							RunService.Heartbeat:Wait()
							if not (not rigidConstraint.Parent or rigidConstraint.Attachment1 ~= leftGripAttachment or tick() - now4 > 0.45) then
								continue
							end
							break
						end

						for _, value25 in value24:GetPlayingAnimationTracks() do
							local match = value25.Animation and value25.Animation.AnimationId:match("%d+")

							if not (match and sharedState.AnimationWhitelist[match]) then
								value25:Stop()
							end
						end

						return rigidConstraint.Parent and rigidConstraint.Attachment1 ~= leftGripAttachment
					end

					api.SpawnCoconutForms = function()
						local coconutForms = sharedState.CoconutForms
						if coconutForms.Spawning or not featureState.CoconutForms or #coconutForms.Models >= #coconutForms.Offsets then
							return
						end
						coconutForms.Spawning = true
						local generation = coconutForms.Generation

						task.spawn(function()
							while true do
								if not unloaded and featureState.CoconutForms and generation == coconutForms.Generation and #coconutForms.Models < #coconutForms.Offsets then
									local FoodCoconut = api.SpawnToy("FoodCoconut", nil, 1, true)
									local soundPart = FoodCoconut and FoodCoconut:WaitForChild("SoundPart", 0.5)
									local holdPart = FoodCoconut and FoodCoconut:WaitForChild("HoldPart", 0.5)
									holdPart = holdPart and holdPart:WaitForChild("RigidConstraint", 0.5)

									if not (soundPart and holdPart and api.BreakHoldable(FoodCoconut) and api.SNO(soundPart, 0.4)) then
										api.DestroyToy(FoodCoconut)
										break
									else
										for _, value22 in FoodCoconut:QueryDescendants("BasePart") do
											value22.CanCollide = false
											value22.CanQuery = false
											value22.CanTouch = false
											value22.LocalTransparencyModifier = coconutForms.Transparency

											if api.ApplyCharacterHighlightPart then
												api.ApplyCharacterHighlightPart(value22, "Coconut Forms")
											end
										end

										if featureState.CoconutForms and generation == coconutForms.Generation and #coconutForms.Models < #coconutForms.Offsets then
											coconutForms.Parts[FoodCoconut] = { Root = soundPart, Rigid = holdPart }
											coconutForms.Models[#coconutForms.Models + 1] = FoodCoconut
										else
											api.DestroyToy(FoodCoconut)
										end

										continue
									end
								end

								break
							end

							coconutForms.Spawning = false

							if featureState.CoconutForms and #coconutForms.Models < #coconutForms.Offsets then
								task.delay(0.5, api.SpawnCoconutForms)
							end
						end)
					end

					api.UpdateCoconutForms = function()
						local coconutForms = sharedState.CoconutForms
						local value22, value23, value24 = api.Char()
						if not (value23 and value24 and value24.Health > 0) then
							return
						end
						local flight = featureState.Flight
						local now3 = os.clock()
						local num37 = math.min(now3 - (coconutForms.WingClock or now3), 0.1)
						coconutForms.WingClock = now3
						local wingSpeed = coconutForms.WingSpeed
						local num38

						if flight then
							num38 = 7.5
						else
							num38 = 1.4
						end

						coconutForms.WingSpeed = wingSpeed + (num38 - coconutForms.WingSpeed) * math.min(num37 * 5, 1)
						coconutForms.WingPhase = coconutForms.WingPhase + num37 * coconutForms.WingSpeed
						local wingPhase = coconutForms.WingStart and coconutForms.WingPhase
						local num39

						if not wingPhase then
							num39 = nil
						elseif flight then
							num39 = -0.08 + math.sin(wingPhase) * 0.52 + math.sin(wingPhase * 2 - 0.6) * 0.07
						else
							num39 = -0.3 + math.sin(wingPhase) * 0.06
						end

						local cFrame2 = (value22:FindFirstChild("Torso") or value23).CFrame
						local num40 = nil
						local num41 = nil

						if wingPhase then
							local num42 = cFrame2 * CFrame.new(0, 0.5, 0.55)
							local cframe = CFrame.Angles
							local num43

							if flight then
								num43 = -0.12
							else
								num43 = 0
							end

							num40 = num42 * cframe(num43, 0, -num39)
							local cframe2 = CFrame.Angles
							local num44

							if flight then
								num44 = -0.12
							else
								num44 = 0
							end

							num41 = num42 * cframe2(num44, 0, num39)

							for i = 1, 6 do
								local wingRipple = coconutForms.WingRipple
								local sin = math.sin
								local num45 = i - 1
								local num46

								if flight then
									num46 = 0.22
								else
									num46 = 0.35
								end

								local value25 = sin(wingPhase - num45 * num46)
								local num47

								if flight then
									num47 = 0.18
								else
									num47 = 0.035
								end

								wingRipple[i] = value25 * num47
							end
						end

						local num42 = 0
						local vector3 = Vector3.zero

						if coconutForms.CapeStart then
							local value25 = api.GetCustomVelocity(value23)

							if not flight and value24.MoveDirection.Magnitude > 0.01 then
								local num43 = value24.MoveDirection * value24.WalkSpeed
								value25 = value25:Lerp(Vector3.new(num43.X, value25.Y, num43.Z), 0.45)
							end

							local value26 = cFrame2:VectorToObjectSpace(value25)
							local magnitude = Vector3.new(value26.X, 0, value26.Z).Magnitude
							local num43 = math.sin(now3 * 0.72) + math.sin(now3 * 1.31 + 0.8) * 0.45
							num42 = value26.Magnitude
							local vector4 = Vector3.new(num43 * 0.18, 0.08 + math.sin(now3 * 0.58 + 1.4) * 0.06, 0.38 + num43 * 0.14)
							local vector5 = Vector3.new
							local num44 = math.clamp(-value26.X * 0.05, -2.25, 2.25)
							local clamp = math.clamp
							local num45

							if flight then
								num45 = 0.045
							else
								num45 = 0.018
							end

							local num46 = magnitude * num45 - value26.Y * 0.025
							local num47

							if flight then
								num47 = 0.55
							else
								num47 = 0
							end

							local num48 = num46 + num47
							local num49

							if flight then
								num49 = 2.8
							else
								num49 = 1.3
							end

							local value27 = clamp(num48, -0.9, num49)
							local clamp2 = math.clamp
							local num50 = -value26.Z * 0.06 + magnitude * 0.015
							local num51

							if flight then
								num51 = 0.8
							else
								num51 = 0
							end

							local num52 = num50 + num51
							local num53

							if flight then
								num53 = 5
							else
								num53 = 3.5
							end

							vector3 = vector4 + vector5(num44, value27, clamp2(num52, -0.15, num53))
						end

						coconutForms.CapeSpeed = coconutForms.CapeSpeed + (num42 - coconutForms.CapeSpeed) * math.min(num37 * 8, 1)

						if coconutForms.CapeStart then
							coconutForms.CapePhase = coconutForms.CapePhase + num37 * (2.2 + math.min(coconutForms.CapeSpeed * 0.055, 5))
						end

						local capeWind = coconutForms.CapeWind
						local lerp = capeWind.Lerp
						local min = math.min
						local num43

						if flight then
							num43 = 12
						else
							num43 = 10
						end

						coconutForms.CapeWind = lerp(capeWind, vector3, min(num37 * num43, 1))
						local num44 = coconutForms.Counts.Cape / 3
						local num45 = 0.09 + math.min(coconutForms.CapeSpeed * 0.004, 0.28)
						local num46

						if flight then
							num46 = 0.1
						else
							num46 = 0
						end

						local num47 = num45 + num46
						local num48 = now3 * 1.17

						for i = #coconutForms.Models, 1, -1 do
							local value25 = coconutForms.Models[i]
							local rigid = coconutForms.Parts[value25]
							local root = rigid and rigid.Root
							rigid = rigid and rigid.Rigid

							if not (value25.Parent and root and root.Parent and rigid and rigid.Parent) or rigid.Attachment1 then
								if value25 and value25.Parent then
									api.DestroyToy(value25)
								end

								coconutForms.Parts[value25] = nil
								table.remove(coconutForms.Models, i)
							elseif api.IsPartOwner(root) then
								local num49 = coconutForms.Offsets[i]
								local value26

								if wingPhase and i >= coconutForms.WingStart and i < coconutForms.WingStart + 12 then
									local num50 = i - coconutForms.WingStart
									local num51

									if num50 < 6 then
										num51 = -1
									else
										num51 = 1
									end

									local num52 = num50 % 6 + 1
									local num53 = (num52 - 1) * coconutForms.WingSpacing
									local value27 = coconutForms.WingRipple[num52]

									if num51 ~= -1 then
										value26 = num41
									else
										value26 = num40
									end

									local cframe = CFrame.new
									local num54 = num51 * (0.55 + num53)
									local num55 = num53 / 1.1
									local num56

									if flight then
										num56 = 0.1
									else
										num56 = 0.16
									end

									local value28 = cframe(num54, 0.05 - num55 * num56 + value27, num53 / 1.1 * 0.06 + value27 * 0.35)
									local cframe2 = CFrame.Angles
									local num57 = value27 * 0.6
									local num58

									if flight then
										num58 = -0.1
									else
										num58 = -0.18
									end

									num49 = value28 * cframe2(num57, num51 * num58, num51 * (value27 * 0.8 - 0.1))
								elseif coconutForms.CapeStart and i >= coconutForms.CapeStart + num44 and i < coconutForms.CapeStart + coconutForms.Counts.Cape then
									local num50 = i - coconutForms.CapeStart
									local num51 = num50 % num44 - (num44 - 1) / 2
									local num52 = math.floor(num50 / num44)
									local num53 = num52 / 2
									local num54 = coconutForms.CapeWind * num53
									local num55 = (math.sin(coconutForms.CapePhase - num52 * 0.9 + num51 * 0.48) + math.sin(num48 + num52 * 0.55 - num51 * 0.75) * 0.45) * num47 * num53
									local clamp = math.clamp
									local num56 = -num54.X * 0.14 + num51 * num55 * 0.06
									num49 = CFrame.new(num51 * (1.3 + num52 * 0.12) + num54.X, 0.55 - num52 * 1.65 + num54.Y + num55 * 0.28, 0.55 + num53 * 0.65 + num54.Z + num55 + math.abs(num51) * 0.08 * num53) * CFrame.Angles(0.1 + num53 * 0.18 + math.clamp(-num54.Y * 0.16 + num55 * 0.3, -0.65, 0.65), math.clamp(num51 * num55 * 0.08, -0.18, 0.18), clamp(num56, -0.5, 0.5))
									value26 = cFrame2
								else
									value26 = cFrame2
								end

								local cFrame3 = value26 * num49

								if root.CFrame ~= cFrame3 then
									root.CFrame = cFrame3
								end

								api.ResetVelocity(root)
							elseif not coconutForms.Acquiring[root] then
								coconutForms.Acquiring[root] = true

								task.spawn(function()
									api.SNO(root, 0.25)
									coconutForms.Acquiring[root] = nil
								end)
							end
						end

						if #coconutForms.Models < #coconutForms.Offsets then
							api.SpawnCoconutForms()
						end
					end

					api.RefreshCoconutForms = function()
						local coconutForms = sharedState.CoconutForms
						local selected = sharedState.CoconutForms.Selected
						local offsets = {}
						local counts = coconutForms.Counts
						local cape

						if coconutForms.CapeMode == "2x3" then
							cape = 6
						else
							cape = 12
						end

						counts.Cape = cape
						coconutForms.WingStart = nil
						coconutForms.CapeStart = nil

						for _, value22 in coconutForms.Order, nil, nil do
							if selected[value22] and #offsets + coconutForms.Counts[value22] <= coconutForms.Limit then
								if value22 == "Boobs" then
									local num37 = #offsets + 1
									local num38 = #offsets + 2
									local cframe = CFrame.new(-0.6, 0.5, -0.9)
									local cframe2 = CFrame.new(0.6, 0.5, -0.9)
									offsets[num37] = cframe
									offsets[num38] = cframe2
								elseif value22 == "Ass" then
									local num37 = #offsets + 1
									local num38 = #offsets + 2
									local cframe = CFrame.new(-0.55, -1, 0.75)
									local cframe2 = CFrame.new(0.55, -1, 0.75)
									offsets[num37] = cframe
									offsets[num38] = cframe2
								elseif value22 == "Penis" then
									local num37 = #offsets + 1
									local num38 = #offsets + 2
									local cframe = CFrame.new(-0.55, -1.2, -0.8)
									local cframe2 = CFrame.new(0.55, -1.2, -0.8)
									offsets[num37] = cframe
									offsets[num38] = cframe2

									for i = 1, coconutForms.ShaftLength do
										offsets[#offsets + 1] = CFrame.new(0, -1.2, -0.8 - i * coconutForms.ShaftSpacing)
									end
								elseif value22 == "Wings" then
									coconutForms.WingStart = #offsets + 1

									for i = 1, 12 do
										offsets[#offsets + 1] = CFrame.identity
									end
								elseif value22 == "Cape" then
									coconutForms.CapeStart = #offsets + 1
									local num37 = coconutForms.Counts.Cape / 3

									for i = 0, coconutForms.Counts.Cape - 1 do
										local num38 = i % num37 - (num37 - 1) / 2
										local num39 = #offsets + 1
										local num40

										if i < num37 then
											num40 = CFrame.new(num38 * 1.3, 0.55, 0.55) * CFrame.Angles(0.1, 0, 0)
										else
											num40 = CFrame.identity
										end

										offsets[num39] = num40
									end
								elseif value22 == "67" then
									local num37

									if coconutForms.Display67 == "Show to Front" then
										num37 = -1
									else
										num37 = 1
									end

									for k, value23 in coconutForms.Points67, nil, nil do
										local num38

										if k <= 7 then
											num38 = -1
										else
											num38 = 1
										end

										offsets[#offsets + 1] = CFrame.new((value23.X + num38 * coconutForms.Spacing67 * 0.5) * num37, value23.Y, 0.75)
									end
								end
							end
						end

						if not coconutForms.CapeStart then
							coconutForms.CapeSpeed = 0
							coconutForms.CapeWind = Vector3.zero
						end

						local generation = coconutForms.Generation + 1
						coconutForms.Offsets = offsets
						coconutForms.Generation = generation
						local table17 = {}

						for _, value22 in coconutForms.Names, nil, nil do
							if not selected[value22] and #offsets + coconutForms.Counts[value22] > coconutForms.Limit then
								table17[#table17 + 1] = value22
							end
						end

						if options.CoconutFormsDropdown then
							options.CoconutFormsDropdown:SetDisabledValues(table17)
						end

						if uiLib.Labels.CoconutFormsLimit then
							local coconutFormsLimit = uiLib.Labels.CoconutFormsLimit
							local setText = coconutFormsLimit.SetText
							local text5 = ("%*/%* coconuts used"):format(#offsets, coconutForms.Limit)
							setText(coconutFormsLimit, text5)
						end

						for i = #coconutForms.Models, #offsets + 1, -1 do
							local value22 = table.remove(coconutForms.Models, i)
							coconutForms.Parts[value22] = nil
							api.DestroyToy(value22)
						end

						api.SetRuntimeConnection("CoconutForms", RunService.Heartbeat, featureState.CoconutForms and #offsets > 0, api.UpdateCoconutForms)
						api.SpawnCoconutForms()
					end

					api.SetCoconutTransparency = function(transparency)
						local coconutForms = sharedState.CoconutForms
						coconutForms.Transparency = transparency

						for _, value22 in coconutForms.Models, nil, nil do
							for _, value23 in value22:QueryDescendants("BasePart") do
								value23.LocalTransparencyModifier = transparency
							end
						end
					end

					api.SetCoconutShaftLength = function(arg)
						local coconutForms = sharedState.CoconutForms
						local num37 = 11

						if coconutForms.Selected.Penis then
							local num38 = 0

							for k, value22 in coconutForms.Selected, nil, nil do
								value22 = value22 and k ~= "Penis"

								if value22 then
									num38 += coconutForms.Counts[k]
								end
							end

							num37 = math.max(1, coconutForms.Limit - num38 - 2)
						end

						local shaftLength = math.min(arg, num37)
						local counts = coconutForms.Counts
						coconutForms.ShaftLength = shaftLength
						counts.Penis = shaftLength + 2

						if shaftLength ~= arg and options.CoconutShaftLength then
							task.defer(function()
								options.CoconutShaftLength:SetValue(shaftLength)
							end)
						end

						api.RefreshCoconutForms()
					end

					api.ClearCoconutForms = function()
						local coconutForms = sharedState.CoconutForms
						featureState.CoconutForms = false
						coconutForms.Generation = coconutForms.Generation + 1
						api.SetRuntimeConnection("CoconutForms", RunService.Heartbeat, false)

						for _, value22 in coconutForms.Models, nil, nil do
							api.DestroyToy(value22)
						end

						table.clear(coconutForms.Models)
						table.clear(coconutForms.Parts)
						table.clear(coconutForms.WingRipple)
						table.clear(coconutForms.Acquiring)
					end

					api.SetCoconutForms = function(coconutForms)
						if featureState.CoconutForms == coconutForms then
							return
						end
						featureState.CoconutForms = coconutForms

						if coconutForms then
							api.RefreshCoconutForms()
						else
							api.ClearCoconutForms()
						end
					end

					api.BlackHole = function(arg, arg2)
						local value22, value23, value24 = api.Char()

						if value23 and value24.Health ~= 0 and arg then
							local table17 = {}

							for i = 1, 12 do
								local NinjaShuriken = api.SpawnToy("NinjaShuriken")
								local stickyPart = NinjaShuriken and NinjaShuriken:WaitForChild("StickyPart", 0.25)
								local soundPart = NinjaShuriken and NinjaShuriken:WaitForChild("SoundPart", 0.25)

								if stickyPart and soundPart and api.SNO(soundPart) then
									soundPart.CFrame = CFrame.new(0, 1e10, 0)
									table.insert(table17, NinjaShuriken)
								end
							end

							for _, value25 in pairs(table17) do
								if value25.Parent and value25:FindFirstChild("StickyPart") and value25:FindFirstChild("SoundPart") then
									remotes.StickyPartEvent:FireServer(value25.StickyPart, arg, arg2 or CFrame.new(0, 0, 0))
								end
							end
						end
					end

					api.FindNicePart = function(arg)
						if not arg or not arg:IsA("Model") then
							return
						end
						local value22 = sharedState.GrabbableParts[arg]
						if value22 and value22:IsDescendantOf(arg) and value22.CanQuery and not value22.Anchored then
							return value22
						end
						sharedState.GrabbableParts[arg] = nil
						local value23 = nil

						for _, value24 in ipairs(arg:QueryDescendants("BasePart")) do
							if value24.CanQuery and not value24.Anchored and value24.Name ~= "Button" then
								value23 = value23 or value24
								if (value24.AssemblyRootPart or value24) == value24 then
									sharedState.GrabbableParts[arg] = value24
									return value24
								end
							end
						end

						sharedState.GrabbableParts[arg] = value23
						return value23
					end

					api.MakeFoodEaten = function(arg, arg2)
						local value22, value23, value24 = api.Char()
						local holdPart = arg and arg:WaitForChild("HoldPart", 0.15)
						local ediblePart = arg and arg:WaitForChild("EdiblePart", 0.15)

						if holdPart and value23 and value24 and value24.Health > 0 then
							if not ediblePart then
								return arg
							end
							local holdItemRemoteFunction = holdPart:WaitForChild("HoldItemRemoteFunction", 0.15)
							local dropItemRemoteFunction = holdPart:WaitForChild("DropItemRemoteFunction", 0.15)
							if not (holdItemRemoteFunction and dropItemRemoteFunction) then
								return
							end

							task.spawn(function()
								holdItemRemoteFunction:InvokeServer(arg, value22)
							end)

							local now3 = tick()

							while true do
								task.wait()
								if not (holdPart.AssemblyRootPart == value23 or not holdPart.Parent or value24.Health == 0 or tick() - now3 > 0.7) then
									continue
								end
								break
							end

							if not (holdPart.AssemblyRootPart == value23) then
								return
							end
							remotes.UseFood:FireServer(arg, value22)
							local now4 = tick()

							while true do
								task.wait()
								if not (not ediblePart.Parent or not holdPart.Parent or not (holdPart.AssemblyRootPart == value23) or value24.Health == 0 or tick() - now4 > 4) then
									continue
								end
								break
							end

							if not holdPart.Parent or not (holdPart.AssemblyRootPart == value23) or tick() - now4 > 4 then
								task.spawn(function()
									dropItemRemoteFunction:InvokeServer(arg)
								end)

								return
							end

							task.spawn(function()
								if arg2 then
									dropItemRemoteFunction:InvokeServer(arg)
								else
									dropItemRemoteFunction:InvokeServer(arg, holdPart.CFrame, Vector3.new())
								end
							end)

							local now5 = tick()

							while true do
								task.wait()
								if not (not (holdPart.AssemblyRootPart == value23) or tick() - now5 > 0.7) then
									continue
								end
								break
							end

							for _, value25 in value24:GetPlayingAnimationTracks() do
								local match = value25.Animation and value25.Animation.AnimationId:match("%d+")

								if not (match and sharedState.AnimationWhitelist[match]) then
									value25:Stop()
								end
							end

							if not (holdPart.AssemblyRootPart == value23) then
								return arg
							end
						end
					end

					api.ExplodeMissile = function(arg, arg2, arg3)
						local value22
						value22, value22 = api.Char()
						if not value22 or not arg then
							return false
						end
						local table17 = {}
						arg3 = arg3 or 1

						for i = 1, arg3 do
							local value23 = api.SpawnToy(arg2)

							if value23 then
								local partHitDetector, wedge

								if arg2 == "BombMissile" or arg2 == "FireworkMissile" then
									partHitDetector = value23:WaitForChild("PartHitDetector", 0.15)
									wedge = partHitDetector and value23:WaitForChild("Wedge", 0.15)
								elseif arg2 == "BombDarkMatter" then
									partHitDetector = value23:WaitForChild("PartHitDetector", 0.15)
									wedge = partHitDetector and value23:WaitForChild("Spinner", 0.15)
								elseif arg2 == "BombBalloon" then
									partHitDetector = value23:WaitForChild("Balloon", 0.15)
									wedge = partHitDetector
								else
									partHitDetector = nil
									wedge = nil

									if arg2 == "BallSnowball" then
										partHitDetector = value23:WaitForChild("SnowRagdollPart", 0.15)
										wedge = partHitDetector and value23:WaitForChild("SoundPart", 0.15)
									end
								end

								if partHitDetector and wedge and api.SNO(wedge) then
									local bodyPosition = Instance.new("BodyPosition")
									bodyPosition.Parent = wedge
									bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
									local random = math.random
									bodyPosition.Position = Vector3.new(math.random(-1000, 1000), 1000000, random(-1000, 1000))
									table.insert(table17, value23)
								else
									api.DestroyToy(value23)
								end
							end
						end

						for _, value23 in pairs(table17) do
							local partHitDetector, wedge

							if arg2 == "BombMissile" or arg2 == "FireworkMissile" then
								partHitDetector = value23:WaitForChild("PartHitDetector", 0.15)
								wedge = partHitDetector and value23:WaitForChild("Wedge", 0.15)
							elseif arg2 == "BombDarkMatter" then
								partHitDetector = value23:WaitForChild("PartHitDetector", 0.15)
								wedge = partHitDetector and value23:WaitForChild("Spinner", 0.15)
							elseif arg2 == "BombBalloon" then
								partHitDetector = value23:WaitForChild("Balloon", 0.15)
								wedge = partHitDetector
							else
								partHitDetector = nil
								wedge = nil

								if arg2 == "BallSnowball" then
									partHitDetector = value23:WaitForChild("SnowRagdollPart", 0.15)
									wedge = partHitDetector and value23:WaitForChild("SoundPart", 0.15)
								end
							end

							wedge = partHitDetector and wedge

							if wedge then
								if arg2 ~= "BallSnowball" then
									if typeof(arg) == "Instance" then
										remotes.Explode:FireServer({ Hitbox = partHitDetector, PositionPart = arg }, arg.Position)
									elseif typeof(arg) == "Vector3" then
										remotes.Explode:FireServer({
											Hitbox = partHitDetector,
											PositionPart = { Position = arg, AssemblyLinearVelocity = Vector3.zero },
										}, arg)
									end
								else
									local position = partHitDetector.Position
									tick()

									for i = 1, 2 do
										for _, value24 in value23:GetChildren() do
											if value24:IsA("BasePart") then
												value24.CanCollide = false
												value24.CanTouch = true
												value24.Position = arg.Position
											end
										end

										partHitDetector.Velocity = Vector3.new(0, 5, 0)
										RunService.Heartbeat:Wait()
									end

									partHitDetector.Position = position
								end
							end

							task.delay(0.25, api.DestroyToy, value23)
						end
					end

					api.IsBarrierBroken = function()
						if configValues.IsBarrierBroken then
							return true
						end
						local Boombox = api.SpawnToy("Boombox", workspace.Waypoints.BlueHouse.CFrame, 4)
						task.wait(2)

						if Boombox and Boombox.Parent then
							api.DestroyToy(Boombox)
							configValues.IsBarrierBroken = true

							task.spawn(function()
								while true do
									task.wait()
									if not (uiLib.Labels and uiLib.Labels.BarrierStatus) then
										continue
									end
									break
								end

								uiLib.Labels.BarrierStatus:SetText("Current barrier status: 🔴")
							end)

							return true
						end

						api.DestroyToy(Boombox)
					end

					task.spawn(api.IsBarrierBroken)

					api.ExtraEscape = function()
						local value22, value23, value24 = api.Char()
						if not value23 or not value24 or value24.Health == 0 or sharedState.States.Escaping or localPlayer.InPlot.Value then
							return
						end
						sharedState.States.Escaping = true
						local TractorGreen = api.SpawnToy("TractorGreen", workspace.Waypoints.TudorHouse.CFrame)
						if not TractorGreen then
							sharedState.States.Escaping = false
							return
						end
						local vehicleSeat = TractorGreen:WaitForChild("VehicleSeat", 1)
						if not vehicleSeat then
							sharedState.States.Escaping = false
							return api.DestroyToy(TractorGreen)
						end
						local now3 = tick()
						local state12 = false
						value24.Sit = false
						vehicleSeat:Sit(value24)

						local connection = vehicleSeat.ChildAdded:Connect(function(child)
							if child.Name == "SeatWeld" then
								child.Enabled = false
								state12 = true
								child:Destroy()
							end
						end)

						while true do
							waitAtLeast()
							if not (state12 or tick() - now3 > 0.7) then
								continue
							end
							break
						end

						connection:Disconnect()
						value24.Sit = false
						sharedState.States.Escaping = false
						return api.DestroyToy(TractorGreen)
					end

					api.DestroyTrain = function()
						if featureState.GucciAntiGrab then
							return
						end
						local value22, value23, value24 = api.Char()
						if not value23 or not value24 then
							return
						end
						local leftGripAttachment = value22 and value22:FindFirstChild("Left Arm") and value22["Left Arm"]:FindFirstChild("LeftGripAttachment")
						if not leftGripAttachment then
							return
						end
						local objectModel = alwaysHereTweenedObjects.Train.Object:FindFirstChild("ObjectModel")
						if not objectModel then
							return notify("Train doesn't exist!")
						end
						local seat = objectModel:FindFirstChild("Seat")
						if not seat then
							return notify("Train seat doesn't exist!")
						end

						if value24.Sit then
							value24.Sit = false
						end

						local cFrame2 = value23.CFrame
						seat:Sit(value24)
						local now3 = tick()

						while true do
							task.wait()
							if not (seat.Occupant == value24 or tick() - now3 > 1.5) then
								continue
							end
							break
						end

						if tick() - now3 > 1.5 then
							return
						end
						local FoodHamburger = api.SpawnToy("FoodHamburger")
						local holdPart = FoodHamburger and FoodHamburger:WaitForChild("HoldPart", 0.25)
						if not holdPart then
							return api.DestroyToy(FoodHamburger)
						end
						local holdItemRemoteFunction = holdPart:WaitForChild("HoldItemRemoteFunction", 0.45)
						local dropItemRemoteFunction = holdItemRemoteFunction and holdPart:WaitForChild("DropItemRemoteFunction", 0.45)
						local rigidConstraint = dropItemRemoteFunction and holdPart:WaitForChild("RigidConstraint", 0.45)
						if not rigidConstraint then
							return api.DestroyToy(FoodHamburger)
						end
						local now4 = tick()

						while value22.Parent and leftGripAttachment.Parent and rigidConstraint.Parent and rigidConstraint.Attachment1 ~= leftGripAttachment and value24.Health ~= 0 and tick() - now4 < 1 do
							task.spawn(function()
								holdItemRemoteFunction:InvokeServer(FoodHamburger, value22)
							end)

							waitAtLeast()
						end

						task.spawn(function()
							local vector3 = Vector3.new
							dropItemRemoteFunction:InvokeServer(FoodHamburger, CFrame.new(0, -150, 0), vector3())
						end)

						if tick() - now4 > 1 then
							return
						end
						task.wait(0.3)
						workspace.FallenPartsDestroyHeight = fallenPartsDestroyHeight
						api.Teleport(value23, CFrame.new(0, -250, 0))
						task.wait(0.3)
						value24.Sit = false
						task.wait(0.15)
						api.Teleport(value23, cFrame2)
						local value25 = workspace
						local fallenPartsDestroyHeight2

						if featureState.DestroyVoid then
							fallenPartsDestroyHeight2 = (0/0)
						else
							fallenPartsDestroyHeight2 = -100
						end

						value25.FallenPartsDestroyHeight = fallenPartsDestroyHeight2
						api.DestroyToy(FoodHamburger)
					end

					api.DestroyObject = function(arg, arg2)
						if not arg or not arg:IsA("Model") then
							return
						end
						arg2 = arg2 or api.FindNicePart(arg)
						if not arg2 or arg2.Anchored or not api.SNO(arg2) then
							return
						end
						api.ReleaseObject(arg)
						api.ClearObjectAura(arg)

						if toggles.DisblVoid then
							toggles.DisblVoid:SetDisabled(true)
						end

						workspace.FallenPartsDestroyHeight = fallenPartsDestroyHeight
						api.PivotTo(arg, CFrame.new(0, -11111, 0))

						if configValues.DestroyThread then
							task.cancel(configValues.DestroyThread)
						end

						configValues.DestroyThread = task.delay(math.clamp(localPlayer:GetNetworkPing() + 0.05, 0.08, 0.25), function()
							workspace.FallenPartsDestroyHeight = -10000
							task.wait()
							local value22 = workspace
							local fallenPartsDestroyHeight2

							if featureState.DestroyVoid then
								fallenPartsDestroyHeight2 = (0/0)
							else
								fallenPartsDestroyHeight2 = -100
							end

							value22.FallenPartsDestroyHeight = fallenPartsDestroyHeight2

							if toggles.DisblVoid then
								toggles.DisblVoid:SetDisabled(false)
							end

							configValues.DestroyThread = nil
						end)

						task.delay(0.5, api.RNO, arg2)
						return true
					end

					api.ClearDestroyObjects = function()
						if configValues.DestroyThread then
							task.cancel(configValues.DestroyThread)
							configValues.DestroyThread = nil
						end

						local value22 = workspace
						local fallenPartsDestroyHeight2

						if featureState.DestroyVoid then
							fallenPartsDestroyHeight2 = (0/0)
						else
							fallenPartsDestroyHeight2 = -100
						end

						value22.FallenPartsDestroyHeight = fallenPartsDestroyHeight2
					end

					anchorSettings = sharedState.AnchorSettings
					objectStates = sharedState.ObjectStates
					objectGroups = sharedState.ObjectGroups
					table16 = {}
					num36 = 0
					vector = Vector3.new(0, 0.002, 0)
					vector2 = Vector3.new(0, 0.05, 0)

					func21 = function(arg)
						return api.IsPartOwner(arg) or api.IsNetworkOwner(arg)
					end

					func22 = function(arg)
						if not (arg and arg.Parent) then
							return
						end

						if arg:IsA("Player") then
							return arg
						end
						local model

						if arg:IsA("Model") then
							model = arg
						else
							model = arg:FindFirstAncestorOfClass("Model")
						end

						local value22 = objectStates[arg]
						local parent2

						if value22 then
							parent2 = model
							value22 = arg
						else
							parent2 = model
						end

						while parent2 and parent2 ~= workspace do
							if parent2:IsA("Model") then
								local playerFromCharacter = Players:GetPlayerFromCharacter(parent2)
								if playerFromCharacter then
									return playerFromCharacter
								end

								if objectStates[parent2] then
									value22 = parent2
								end
							end

							parent2 = parent2.Parent
						end

						if arg == map or arg:IsDescendantOf(map) then
							return
						end
						value22 = value22 or model

						if value22 then
							arg = value22
						elseif not arg:IsA("BasePart") then
							arg = nil
						end

						return arg
					end

					func23 = function(arg)
						if not (arg and arg.Parent) then
							return
						end

						if arg:IsA("Player") then
							local value22, value23 = api.Char(arg)
							if value22 == arg.Character then
								return value22, value23
							end
							return
						end

						if arg:IsA("BasePart") then
							return arg, arg
						end
						local primaryPart = arg.PrimaryPart

						if not (primaryPart and primaryPart:IsDescendantOf(arg) and primaryPart.CanQuery and not primaryPart.Anchored) then
							primaryPart = api.FindNicePart(arg)
						end

						if not (primaryPart and primaryPart:IsDescendantOf(arg)) then
							sharedState.GrabbableParts[arg] = nil
							primaryPart = arg:FindFirstChildWhichIsA("BasePart", true)
						end

						return arg, primaryPart
					end

					do
						local function func30(arg)
							local value22 = pairs
							local collisions = arg.Collisions or {}

							for k, collision in value22(collisions) do
								collision.Connection:Disconnect()

								if k.Parent then
									k.CanCollide = collision.Value
								end
							end

							arg.Collisions = nil
						end

						func24 = function(arg)
							local group = arg.Group

							if group and group.Noclip then
								arg.Collisions = arg.Collisions or {}
								local value22 = ipairs
								local parts = arg.Parts or {}

								for _, part4 in value22(parts) do
									if not (not part4.Parent or arg.Collisions[part4]) then
										arg.Collisions[part4] = {
											Value = part4.CanCollide,
											Connection = part4:GetPropertyChangedSignal("CanCollide"):Connect(function()
												if part4.CanCollide then
													part4.CanCollide = false
												end
											end),
										}

										part4.CanCollide = false
									end
								end
							else
								func30(arg)
							end

							if not (group and group.Highlight) then
								if arg.Anchored then
									group = anchorSettings
								else
									group = nil
								end
							end

							if group and arg.Model and arg.Model.Parent then
								if not (arg.Highlight and arg.Highlight.Parent) then
									arg.Highlight = Instance.new("Highlight", arg.Model)
									arg.Highlight.Name = "AnchorHighlight"
									arg.Highlight.Adornee = arg.Model
								end

								arg.Highlight.FillColor = group.FillColor
								arg.Highlight.OutlineColor = group.OutlineColor
							elseif arg.Highlight then
								arg.Highlight:Destroy()
								arg.Highlight = nil
							end
						end

						local function func31(arg)
							arg.Position:Destroy()
							arg.Orientation:Destroy()
							arg.Attachment:Destroy()

							if arg.Target then
								arg.Target:Destroy()
							end

							if arg.Part.Parent then
								arg.Part.CustomPhysicalProperties = arg.Physics
								arg.Part.Massless = arg.Massless
								api.ResetVelocity(arg.Part)
							end
						end

						func25 = function(arg, parent2, cFrame2)
							if parent2 then
								local target = arg.Target

								if not target then
									target = Instance.new("Attachment")
									target.Name = "GroupAttachment"
									arg.Target = target
								end

								target.Parent = parent2
								target.CFrame = cFrame2
								arg.Position.Attachment1 = target
								arg.Position.Mode = Enum.PositionAlignmentMode.TwoAttachment
								arg.Orientation.Attachment1 = target
								arg.Orientation.Mode = Enum.OrientationAlignmentMode.TwoAttachment
							elseif arg.Target then
								arg.Position.Attachment1 = nil
								arg.Position.Mode = Enum.PositionAlignmentMode.OneAttachment
								arg.Orientation.Attachment1 = nil
								arg.Orientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
								arg.Target:Destroy()
								arg.Target = nil
							end
						end

						local function func32(arg)
							local assemblyRootPart = arg.Root.AssemblyRootPart or arg.Root
							local value22 = ipairs
							local parts = arg.Parts or {}
							local num37 = nil

							for _, part4 in value22(parts) do
								local canCollide = part4.Parent and part4.CanCollide

								if canCollide then
									canCollide = (part4.AssemblyRootPart or part4) == assemblyRootPart
								end

								if canCollide then
									local num38 = part4.Size * 0.5
									local cFrame2 = part4.CFrame
									local x = num38.X
									local y = num38.Y
									local z = num38.Z
									num37 = math.min(num37 or math.huge, cFrame2.Position.Y - math.abs(cFrame2.RightVector.Y) * x + math.abs(cFrame2.UpVector.Y) * y + math.abs(cFrame2.LookVector.Y) * z)
								end
							end

							return num37
						end

						func26 = function(arg, arg2)
							local value22 = nil
							local value23 = nil

							for k in pairs(arg.Members) do
								if k.Root and k.Root.Parent then
									local value24 = func32(k)

									if value24 and (not value22 or value24 < value22) then
										value22 = value24
										value23 = k
									end
								end
							end

							return value23 or arg2
						end

						func27 = function(arg)
							local assemblyLinearVelocity = arg.AssemblyLinearVelocity
							local assemblyAngularVelocity = arg.AssemblyAngularVelocity

							if assemblyLinearVelocity.Magnitude > 50 then
								arg.AssemblyLinearVelocity = assemblyLinearVelocity.Unit * 50
							end

							if assemblyAngularVelocity.Magnitude > 15 then
								arg.AssemblyAngularVelocity = assemblyAngularVelocity.Unit * 15
							end
						end

						func28 = function(arg)
							local value22 = ipairs
							local grabConnections = arg.GrabConnections or {}

							for _, grabConnection in value22(grabConnections) do
								grabConnection:Disconnect()
							end

							arg.GrabConnections = nil
							arg.Held = nil
							arg.HeldRoot = nil
							func30(arg)

							for _, connection in ipairs(arg.Connections) do
								connection:Disconnect()
							end

							for _, node in pairs(arg.Nodes) do
								func31(node)
							end

							table.clear(arg.Connections)
							table.clear(arg.Nodes)

							if arg.Highlight then
								arg.Highlight:Destroy()
								arg.Highlight = nil
							end

							arg.Root = nil
							arg.Model = nil
							arg.Parts = nil
						end

						func29 = function(arg, model, root)
							if arg.Model ~= model then
								func28(arg)
								arg.Model = model

								local function func33(descendant)
									if descendant:IsA("BasePart") then
										arg.Dirty = true
									end
								end

								arg.Connections[1] = model.DescendantAdded:Connect(func33)
								arg.Connections[2] = model.DescendantRemoving:Connect(func33)
							end

							arg.Root = root
							arg.Dirty = false
							local parts

							if model:IsA("BasePart") then
								parts = { model }
							else
								parts = model:QueryDescendants("BasePart")
							end

							arg.Parts = parts
							local value22 = pairs
							local collisions = arg.Collisions or {}

							for k, collision in value22(collisions) do
								if k ~= model and not k:IsDescendantOf(model) then
									collision.Connection:Disconnect()

									if k.Parent then
										k.CanCollide = collision.Value
									end

									arg.Collisions[k] = nil
								end
							end

							local table17 = {}
							local grabParts = workspace:FindFirstChild("GrabParts")
							grabParts = grabParts and grabParts:FindFirstChild("GrabPart")
							grabParts = grabParts and grabParts:FindFirstChild("WeldConstraint")
							grabParts = grabParts and grabParts.Part1
							local assemblyRootPart

							if grabParts and (grabParts == model or grabParts:IsDescendantOf(model)) then
								assemblyRootPart = grabParts.AssemblyRootPart
							else
								assemblyRootPart = nil
							end

							for _, part4 in ipairs(parts) do
								local assemblyRootPart2 = part4.AssemblyRootPart or part4

								if not assemblyRootPart2.Anchored then
									if assemblyRootPart2 == model or assemblyRootPart2:IsDescendantOf(model) then
										table17[assemblyRootPart2] = true
									elseif assemblyRootPart2 == assemblyRootPart then
										table17[root] = true
									end
								end
							end

							for k, node in pairs(arg.Nodes) do
								if not table17[k] then
									func31(node)
									arg.Nodes[k] = nil
								end
							end

							for k in pairs(table17) do
								if not arg.Nodes[k] then
									local attachment = Instance.new("Attachment", k)
									attachment.Name = "AnchorAttachment"
									local alignPosition = Instance.new("AlignPosition", k)
									alignPosition.Name = "AnchorPosition"
									alignPosition.Attachment0 = attachment
									alignPosition.Mode = Enum.PositionAlignmentMode.OneAttachment
									alignPosition.ApplyAtCenterOfMass = true
									alignPosition.RigidityEnabled = true
									alignPosition.MaxForce = math.huge
									alignPosition.MaxVelocity = math.huge
									alignPosition.Enabled = false
									local alignOrientation = Instance.new("AlignOrientation", k)
									alignOrientation.Name = "AnchorOrientation"
									alignOrientation.Attachment0 = attachment
									alignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
									alignOrientation.RigidityEnabled = true
									alignOrientation.MaxTorque = math.huge
									alignOrientation.MaxAngularVelocity = math.huge
									alignOrientation.Enabled = false

									arg.Nodes[k] = {
										Part = k,
										Attachment = attachment,
										Position = alignPosition,
										Orientation = alignOrientation,
										Offset = root.CFrame:ToObjectSpace(k.CFrame),
										Physics = k.CustomPhysicalProperties,
										Massless = k.Massless,
									}
								end
							end

							if arg.Group then
								local group = arg.Group
								group.CollisionDirty = true

								if not arg.Held and (not group.Driver or group.Driver == arg) then
									local value23 = func26(group, arg)
									group.Leader = value23
									group.Driver = value23
								end
							end

							func24(arg)
						end
					end
				end

				do
					local func30, func31, func32

					do
						do
							local function func33()
								api.SetRuntimeConnection("Anchors", RunService.Heartbeat, not unloaded and next(objectStates) ~= nil, api.UpdateAnchors)
							end

							func30 = function(arg)
								local value22 = objectStates[arg]

								if value22 then
									if not (value22.Root and value22.Root.Parent) then
										value22 = nil
									end

									return value22
								end

								if arg:IsA("Player") and table16[arg.UserId] then
									return
								end
								local value23, value24 = func23(arg)
								if not (value23 and value24 and value24.Parent) or value24.Anchored then
									return
								end
								local table17 = { Target = arg, CFrame = value24.CFrame, Nodes = {}, Connections = {}, RetryAt = 0 }

								if api.ClearObjectAura then
									api.ClearObjectAura(value23)
								end

								objectStates[arg] = table17
								func29(table17, value23, value24)

								if not next(table17.Nodes) then
									objectStates[arg] = nil
									func28(table17)
									return
								end

								local grabParts = workspace:FindFirstChild("GrabParts")
								local grabPart = grabParts and grabParts:FindFirstChild("GrabPart")
								local weldConstraint = grabPart and grabPart:FindFirstChild("WeldConstraint")

								if weldConstraint and func22(weldConstraint.Part1) == arg then
									api.HandleAnchorGrab(weldConstraint.Part1, grabParts)
								end

								func33()
								return table17
							end

							func31 = function(arg, anchored)
								if arg.Anchored == anchored then
									return
								end
								arg.Anchored = anchored
								local anchored2 = sharedState.Anchored
								local target = arg.Target
								local value22

								if anchored then
									value22 = arg
								else
									value22 = nil
								end

								anchored2[target] = value22

								if arg.Target:IsA("Player") then
									local value23 = table16
									local userId = arg.Target.UserId
									local value24

									if anchored then
										value24 = arg
									else
										value24 = nil
									end

									value23[userId] = value24
								end

								if anchored and arg.Root and arg.Root.Parent then
									arg.CFrame = arg.Root.CFrame
								end

								if not anchored then
									for _, node in pairs(arg.Nodes) do
										node.Position.Enabled = false
										node.Orientation.Enabled = false

										if node.Part.Parent then
											node.Part.CustomPhysicalProperties = node.Physics
											node.Part.Massless = node.Massless
											api.ResetVelocity(node.Part)
										end
									end
								end

								func24(arg)
							end

							func32 = function(arg)
								objectStates[arg.Target] = nil
								sharedState.Anchored[arg.Target] = nil

								if arg.Target:IsA("Player") then
									table16[arg.Target.UserId] = nil
								end

								func28(arg)
								func33()
							end
						end
					end

					api.GetObjectTarget = function()
						local grabParts = workspace:FindFirstChild("GrabParts")
						local grabPart = grabParts and grabParts:FindFirstChild("GrabPart")
						grabPart = grabPart and grabPart:FindFirstChild("WeldConstraint")
						local part1 = grabPart and grabPart.Part1
						return func22(part1 or api.GetTarget()), part1 and grabParts
					end

					api.SetAnchored = function(arg, anchored)
						local value22

						if objectStates[arg] then
							value22 = arg
						else
							value22 = func22(arg)
						end

						if not value22 or anchored and unloaded then
							return false
						end
						local value23 = objectStates[value22]
						local value24

						if value23 then
							value24 = value23
						elseif anchored then
							value24 = func30(value22)
						else
							value24 = nil
						end

						if not value24 then
							return false
						end
						local group = value24.Group

						if group then
							group.Anchored = anchored

							for k in pairs(group.Members) do
								func31(k, anchored)
							end
						else
							func31(value24, anchored)

							if not anchored then
								func32(value24)
							end
						end

						return true
					end

					api.ToggleAnchor = function()
						local value22 = api.GetObjectTarget()
						if value22 then
							return api.SetAnchored(value22, not sharedState.Anchored[value22])
						end
					end

					do
						local function func33(arg, arg2, arg3)
							if objectStates[arg.Target] ~= arg or arg.Held ~= arg2 then
								return
							end

							if arg.HeldRoot and arg.HeldRoot.Parent then
								arg.CFrame = arg.HeldRoot.CFrame * arg.HeldOffset:Inverse()
							end

							if arg.Group then
								local group = arg.Group
								local num37 = arg.CFrame * group.Members[arg]:Inverse()

								for k, member in pairs(group.Members) do
									k.CFrame = num37 * member
								end

								local value22 = func26(group, arg)
								group.Leader = value22
								group.Driver = value22
							end

							arg.Held = nil
							arg.HeldRoot = nil
							arg.Dirty = true
							arg.RetryAt = 0
							local value22 = ipairs
							local grabConnections = arg.GrabConnections or {}

							for _, grabConnection in value22(grabConnections) do
								grabConnection:Disconnect()
							end

							arg.GrabConnections = nil

							if not unloaded and not arg3 then
								api.UpdateAnchors()
							end
						end

						api.HandleAnchorGrab = function(heldRoot, held)
							local value22 = objectStates[func22(heldRoot)]
							if not value22 or value22.Held == held then
								return
							end
							api.DisableEndGrabEarly()
							local value23 = ipairs
							local grabConnections = value22.GrabConnections or {}

							for _, grabConnection in value23(grabConnections) do
								grabConnection:Disconnect()
							end

							value22.Held = held
							value22.HeldRoot = heldRoot
							value22.HeldOffset = value22.Root.CFrame:ToObjectSpace(heldRoot.CFrame)

							if value22.Group then
								value22.Group.Leader = value22
								value22.Group.Driver = value22
							end

							for _, node in pairs(value22.Nodes) do
								node.Position.Enabled = false
								node.Orientation.Enabled = false

								if node.Part.Parent then
									node.Part.CustomPhysicalProperties = node.Physics
									node.Part.Massless = node.Massless
								end
							end

							value22.GrabConnections = {
								held.Destroying:Connect(function()
									func33(value22, held)
								end),
							}

							local grabPart = held:FindFirstChild("GrabPart")
							local weldConstraint = grabPart and grabPart:FindFirstChild("WeldConstraint")

							if weldConstraint then
								value22.GrabConnections[2] = weldConstraint:GetPropertyChangedSignal("Part1"):Connect(function()
									local target = value22.Target

									if func22(weldConstraint.Part1) ~= target then
										func33(value22, held)
									end
								end)
							end
						end

						local function func34(arg, arg2, arg3, arg4)
							local state12 = arg.HeldRoot and arg4.AssemblyRootPart == arg.HeldRoot.AssemblyRootPart

							if arg.Held then
								arg2 = not state12
							else
								arg2 = arg.Anchored or arg2 and arg2.Driver ~= arg

								if not arg2 then
									arg2 = arg4 ~= (arg3.AssemblyRootPart or arg3)
								end
							end

							return state12, arg2 and not arg4.Anchored
						end

						api.UpdateAnchors = function()
							local now3 = os.clock()

							for k, value22 in pairs(table16) do
								if not value22.Target.Parent then
									local playerByUserId = Players:GetPlayerByUserId(k)

									if playerByUserId then
										objectStates[value22.Target] = nil
										sharedState.Anchored[value22.Target] = nil
										func28(value22)
										value22.Target = playerByUserId
										value22.RetryAt = 0
										objectStates[playerByUserId] = value22
										sharedState.Anchored[playerByUserId] = value22
									end
								end
							end

							for k, objectState in pairs(objectStates) do
								local value22, value23 = func23(k)

								if not (value22 and value23 and value23.Parent) then
									if k:IsA("Player") and (k.Parent or objectState.Anchored) then
										if objectState.Root then
											func28(objectState)
										end
									else
										api.RemoveObjectFromGroup(k)

										if objectStates[k] then
											func32(objectState)
										end
									end
								else
									if value22 ~= objectState.Model or value23 ~= objectState.Root or objectState.Dirty and not objectState.Held then
										func29(objectState, value22, value23)
									end

									if objectState.Held then
										local grabPart = objectState.Held:FindFirstChild("GrabPart")
										grabPart = grabPart and grabPart:FindFirstChild("WeldConstraint")

										if objectState.HeldRoot and objectState.HeldRoot.Parent then
											objectState.CFrame = objectState.HeldRoot.CFrame * objectState.HeldOffset:Inverse()
										end

										if not objectState.Held.Parent or not grabPart or func22(grabPart.Part1) ~= k then
											func33(objectState, objectState.Held, true)
										end
									end
								end
							end

							for _, objectGroup in pairs(objectGroups) do
								if objectGroup.CollisionDirty then
									api.UpdateGroupCollisions(objectGroup)
								end

								local leader = objectGroup.Leader

								for k in pairs(objectGroup.Members) do
									if k.Held and k.Root and k.Root.Parent then
										leader = k
										break
									end
								end

								if leader and leader.Root and leader.Root.Parent and (not objectGroup.Anchored or leader.Held) then
									local cFrame2

									if leader.Held then
										cFrame2 = leader.CFrame
									else
										cFrame2 = leader.Root.CFrame
									end

									local num37 = cFrame2 * objectGroup.Members[leader]:Inverse()

									for k, member in pairs(objectGroup.Members) do
										k.CFrame = num37 * member
									end
								end

								if leader and not leader.Held and not objectGroup.Anchored then
									for k in pairs(objectGroup.Members) do
										for k2 in pairs(k.Nodes) do
											if k2.Parent then
												func27(k2)
											end
										end
									end
								end

								objectGroup.Driver = leader
							end

							for k, objectState in pairs(objectStates) do
								local root = objectState.Root

								if root and root.Parent then
									local group = objectState.Group

									if group and group.Driver == objectState and not objectState.Anchored and not objectState.Held then
										objectState.CFrame = root.CFrame
									end

									local anchored = objectState.Anchored or group and group.Highlight

									if anchored then
										anchored = not (objectState.Highlight and objectState.Highlight.Parent)
									end

									if anchored then
										func24(objectState)
									end

									local table17 = nil

									for k2 in pairs(objectState.Nodes) do
										if k2.Parent then
											local value22, state12 = func34(objectState, group, root, k2)
											local state13 = (k2.AssemblyRootPart or k2) == k2 or value22

											if state13 then
												state12 = group ~= nil or state12
											else
												state12 = state13
											end

											if state12 and not func21(k2) then
												table17 = table17 or {}
												table17[#table17 + 1] = k2
											end
										end
									end

									if table17 then
										for _, node in pairs(objectState.Nodes) do
											node.Position.Enabled = false
											node.Orientation.Enabled = false
										end

										if not objectState.Acquiring and now3 >= objectState.RetryAt then
											objectState.Acquiring = true

											task.spawn(function()
												local model = objectState.Model

												local function func35(arg)
													return objectStates[k] == objectState and objectState.Model == model and (not arg or objectState.Nodes[arg] ~= nil)
												end

												for _, value22 in ipairs(table17) do
													if func35() then
														if value22.Parent and func35(value22) and not func21(value22) then
															if pcall(api.SNO, value22, 0.75, function()
																return func35(value22)
															end) then
																continue
															end
														else
															continue
														end
													end

													break
												end

												objectState.Acquiring = false
												objectState.RetryAt = os.clock() + 0.25
											end)
										end
									else
										for k2, node in pairs(objectState.Nodes) do
											if not k2.Parent then
												objectState.Dirty = true
											else
												local value22, value23 = func34(objectState, group, root, k2)

												if (k2.AssemblyRootPart or k2) ~= k2 and not value22 then
													objectState.Dirty = true
												elseif not value23 then
													node.Position.Enabled = false
													node.Orientation.Enabled = false
													func25(node)

													if k2.CustomPhysicalProperties ~= node.Physics then
														k2.CustomPhysicalProperties = node.Physics
													end

													if k2.Massless ~= node.Massless then
														k2.Massless = node.Massless
													end
												else
													local physics = node.Physics
													local massless = node.Massless

													if k2.CustomPhysicalProperties ~= physics then
														k2.CustomPhysicalProperties = physics
													end

													if k2.Massless ~= massless then
														k2.Massless = massless
													end

													local num37 = objectState.CFrame * node.Offset
													local state12 = objectState.Anchored == true

													if state12 then
														state12 = not (group and group.Driver and group.Driver.Held)
													end

													local driver = not state12 and group and group.Driver
													local heldRoot

													if not driver then
														heldRoot = nil
													elseif driver.HeldRoot and driver.HeldRoot.Parent then
														heldRoot = driver.HeldRoot
													else
														heldRoot = driver.Root
													end

													if heldRoot and heldRoot.Parent then
														local value24 = group.Members[objectState]
														local num38 = group.Members[driver]:Inverse() * value24 * node.Offset

														if heldRoot == driver.HeldRoot then
															num38 = driver.HeldOffset:Inverse() * num38
														end

														func25(node, heldRoot, num38)
													else
														func25(node)
														node.Position.Position = num37.Position
														node.Orientation.CFrame = num37.Rotation
													end

													node.Position.Enabled = value23
													node.Orientation.Enabled = value23

													if state12 then
														local state13 = math.floor(now3 * 15) % 2 == 0
														local vector3

														if state13 then
															vector3 = Vector3.new(0, 0.002, 0)
														else
															vector3 = -vector
														end

														k2.CFrame = num37 + vector3
														local vector4

														if state13 then
															vector4 = Vector3.new(0, 0.05, 0)
														else
															vector4 = -vector2
														end

														k2.AssemblyLinearVelocity = vector4
														k2.AssemblyAngularVelocity = Vector3.zero
													end
												end
											end
										end
									end
								end
							end
						end
					end

					api.ClearAnchors = function()
						for _, objectGroup in pairs(objectGroups) do
							objectGroup.Anchored = false
						end

						for _, objectState in pairs(objectStates) do
							func31(objectState, false)

							if not objectState.Group then
								func32(objectState)
							end
						end
					end

					api.UpdateAnchorColors = function()
						for _, value22 in pairs(sharedState.Anchored) do
							func24(value22)
						end
					end

					api.UpdateGroupCollisions = function(arg)
						if arg.CollisionFolder then
							arg.CollisionFolder:Destroy()
						end

						arg.CollisionFolder = nil
						arg.CollisionDirty = false
						if arg.Deleting or not next(arg.Members) then
							return
						end
						local folder2 = Instance.new("Folder", workspace)
						local table17 = {}
						folder2.Name = "ObjectGroupCollisions"
						arg.CollisionFolder = folder2

						for k in pairs(arg.Members) do
							local value22 = ipairs
							local parts = k.Parts or {}

							for _, part4 in value22(parts) do
								if part4.Parent then
									for _, value23 in ipairs(table17) do
										if value23.State ~= k then
											local noCollisionConstraint = Instance.new("NoCollisionConstraint")
											noCollisionConstraint.Part0 = part4
											noCollisionConstraint.Part1 = value23.Part
											noCollisionConstraint.Parent = folder2
										end
									end

									table17[#table17 + 1] = { Part = part4, State = k }
								end
							end
						end
					end

					api.UpdateObjectGroup = function(arg)
						for k in pairs(arg.Members) do
							func24(k)
						end
					end

					api.RefreshObjectGroups = function()
						if unloaded then
							return
						end
						local table17 = {}

						for k in pairs(objectGroups) do
							table17[#table17 + 1] = k
						end

						table.sort(table17, function(arg, arg2)
							return objectGroups[arg].Index < objectGroups[arg2].Index
						end)

						local objectGroup = options.ObjectGroup
						local objectGroup2 = configValues.ObjectGroup

						if objectGroup then
							objectGroup:SetValues(table17)
							local value22 = objectGroup
							local setValue = value22.SetValue

							if not objectGroups[objectGroup2] then
								objectGroup2 = nil
							end

							setValue(value22, objectGroup2)
						end

						local value22 = objectGroups[configValues.ObjectGroup]
						local objects = 0

						if value22 then
							for k in pairs(value22.Members) do
								objects += 1
							end
						end

						if configValues.ObjectGroupLabel then
							configValues.ObjectGroupLabel:SetText("Objects: " .. objects)
						end
					end

					api.CreateObjectGroup = function()
						num36 += 1
						local objectGroup = "Group " .. num36

						objectGroups[objectGroup] = {
							Name = objectGroup,
							Index = num36,
							Members = {},
							Anchored = false,
							Noclip = false,
							Highlight = false,
							FillColor = anchorSettings.FillColor,
							OutlineColor = anchorSettings.OutlineColor,
						}

						configValues.ObjectGroup = objectGroup
						api.RefreshObjectGroups()
					end

					api.RemoveObjectFromGroup = function(arg)
						if not objectStates[arg] then
							arg = func22(arg) or arg
						end

						local value22 = objectStates[arg]
						local group = value22 and value22.Group
						if not group then
							return false
						end
						group.Members[value22] = nil
						value22.Group = nil
						api.UpdateGroupCollisions(group)
						func24(value22)

						if group.Leader == value22 then
							group.Leader = next(group.Members)
						end

						if group.Driver == value22 then
							group.Driver = group.Leader
						end

						if not value22.Anchored then
							func32(value22)
						end

						api.RefreshObjectGroups()
						return true
					end

					api.AddObjectToGroup = function()
						if unloaded then
							return
						end
						local value22 = api.GetObjectTarget()
						local value23 = objectGroups[configValues.ObjectGroup]
						if not value23 then
							return notify("Select an object group first.")
						end

						if not value22 or value22:IsA("Player") then
							return notify("Grab a movable toy first.")
						end
						local value24 = func30(value22)
						if not value24 then
							return notify("This object cannot be grouped.")
						end

						if value24.Group == value23 then
							return
						end

						if value24.Group then
							return notify("Remove this object from its current group first.")
						end
						local leader = value23.Leader

						if leader then
							leader = not (value23.Leader.Root and value23.Leader.Root.Parent)
						end

						if leader then
							api.RemoveObjectFromGroup(value23.Leader.Target)
						end

						value23.Leader = value23.Leader or value24
						local leader2 = value23.Leader
						local num37

						if value23.Members[leader2] then
							num37 = leader2.Root.CFrame * value23.Members[leader2]:Inverse()
						else
							num37 = value24.Root.CFrame
						end

						value23.Members[value24] = num37:ToObjectSpace(value24.Root.CFrame)
						value24.Group = value23

						if not value23.Driver then
							local value25 = func26(value23, value24)
							value23.Leader = value25
							value23.Driver = value25
						end

						api.UpdateGroupCollisions(value23)

						if value23.Anchored or value24.Anchored then
							value23.Anchored = true

							for k in pairs(value23.Members) do
								func31(k, true)
							end
						end

						func24(value24)
						api.RefreshObjectGroups()
					end

					api.DeleteObjectGroup = function(arg)
						local value22 = objectGroups[arg]
						if not value22 then
							return
						end
						value22.Deleting = true

						while next(value22.Members) do
							api.RemoveObjectFromGroup(next(value22.Members).Target)
						end

						if value22.CollisionFolder then
							value22.CollisionFolder:Destroy()
						end

						objectGroups[arg] = nil
						api.RefreshObjectGroups()
					end

					api.ReleaseObject = function(arg)
						if not objectStates[arg] then
							arg = func22(arg) or arg
						end

						api.RemoveObjectFromGroup(arg)
						local value22 = objectStates[arg]

						if value22 then
							func32(value22)
						end
					end
				end

				do
					do
						api.ClearObjectGroups = function()
							for k in pairs(objectGroups) do
								api.DeleteObjectGroup(k)
							end
						end

						api.BananaRagdoll = function(arg)
							local value22, value23, value24 = api.Char()
							local rightLeg, value25, value26 = api.Char(arg)
							rightLeg = rightLeg and rightLeg:FindFirstChild("Right Leg")

							if rightLeg and value25 and value26 and value26.Health > 0 and value23 and value24.Health > 0 and api.GetMagnitude(value25, workspace.SpawnLocation) < 3000 then
								local rscBanana = toysFolder:FindFirstChild("RSCBanana") or api.SpawnToy("FoodBanana")
								local weight = rscBanana and rscBanana:WaitForChild("Weight", 0.25)
								local hitboxPart = weight and rscBanana:WaitForChild("HitboxPart", 0.25)
								local main = hitboxPart and rscBanana:WaitForChild("Main", 0.25)
								if not main or not api.MakeFoodEaten(rscBanana, true) or not value25 then
									return api.DestroyToy(rscBanana)
								end

								if weight.ReceiveAge ~= 0 then
									if not api.SNO(hitboxPart) then
										return api.DestroyToy(rscBanana)
									end
									api.RNO(hitboxPart)
								end

								if rscBanana.Name ~= "RSCBanana" then
									for _, child in pairs(rscBanana:GetChildren()) do
										if child:IsA("BasePart") then
											child.CanCollide = false
											child.CanTouch = true
											child.Transparency = 1
										end
									end

									rscBanana.Name = "RSCBanana"
								end

								local now3 = tick()

								while tick() - now3 <= 0.075 do
									main.CFrame = rightLeg.CFrame
									main.Velocity = Vector3.new(0.1, 0.1, 0.1)
									RunService.Heartbeat:Wait()
									api.ResetVelocity(main)
								end
							end
						end

						api.MakeBlack = function(arg)
							local value22, value23, value24 = api.Char()
							local value25, value26, value27 = api.Char(arg)

							if value24 and value24.Health > 0 and value23 and value26 and value27 and value27.Health > 0 and api.GetMagnitude(value26, workspace.SpawnLocation) < 3000 and (not localPlayer.InPlot.Value or configValues.IsBarrierBroken) then
								local rscOven = toysFolder:FindFirstChild("RSCOven") or api.SpawnToy("OvenDarkGray")
								if not rscOven then
									return
								end
								local buttonOven = rscOven:WaitForChild("ButtonOven", 0.25)
								if not buttonOven then
									return api.DestroyToy(rscOven)
								end
								local main = rscOven:WaitForChild("Main", 0.25)
								if not main then
									return api.DestroyToy(rscOven)
								end
								local value28 = api.FindNicePart(rscOven)
								if not api.SNO(value28) then
									return api.DestroyToy(rscOven)
								end

								if buttonOven.Transparency ~= 1 then
									main.CFrame = value23.CFrame * CFrame.new(0, 5, 0)
									task.wait(0.15)
									api.Grab(buttonOven)
									task.wait(0.15)
								end

								if rscOven.Name ~= "RSCOven" then
									for _, value29 in rscOven:GetChildren() do
										if value29:IsA("BasePart") or value29:IsA("MeshPart") then
											value29.CanCollide = false
											value29.CanTouch = true
											value29.CanQuery = true
											value29.Transparency = 1
										end
									end

									rscOven.Name = "RSCOven"
								end

								local now3 = tick()

								while tick() - now3 <= 0.1 do
									api.Teleport(main, value26)
									RunService.Heartbeat:Wait()
								end
							end
						end

						api.Microwave = function(arg)
							local value22, value23, value24 = api.Char()
							local value25, value26, value27 = api.Char(arg)

							if value24 and value24.Health > 0 and value23 and value26 and value27 and value27.Health > 0 and api.GetMagnitude(value26, workspace.SpawnLocation) < 3000 and (not localPlayer.InPlot.Value or configValues.IsBarrierBroken) then
								local rscMicrowave = toysFolder:FindFirstChild("RSCMicrowave") or api.SpawnToy("OvenMicrowaveWhite")
								if not rscMicrowave then
									return
								end
								local button = rscMicrowave:WaitForChild("Button", 0.25)
								local primaryPart = rscMicrowave.PrimaryPart
								if not (button and primaryPart) then
									return api.DestroyToy(rscMicrowave)
								end
								local value28 = api.FindNicePart(rscMicrowave)
								if not api.SNO(value28) then
									return api.DestroyToy(rscMicrowave)
								end

								if button.Transparency ~= 1 then
									primaryPart.CFrame = value23.CFrame * CFrame.new(0, 5, 0)
									task.wait(0.15)
									api.Grab(button)
									task.wait(0.15)
								end

								if rscMicrowave.Name ~= "RSCMicrowave" then
									for _, value29 in rscMicrowave:GetChildren() do
										if value29:IsA("BasePart") then
											value29.CanCollide = false
											value29.CanTouch = true
											value29.CanQuery = true
											value29.Transparency = 1
										end
									end

									rscMicrowave.Name = "RSCMicrowave"
								end

								local now3 = tick()

								while tick() - now3 <= 0.1 do
									api.Teleport(primaryPart, value26)
									RunService.Heartbeat:Wait()
								end
							end
						end

						api.Campfire = function(arg)
							local value22, value23, value24 = api.Char()
							local value25, value26, value27 = api.Char(arg)

							if value26 and value27 and value27.Health > 0 and value23 and value24.Health > 0 and api.GetMagnitude(value26, workspace.SpawnLocation) < 3000 then
								local rscCampfire = toysFolder:FindFirstChild("RSCCampfire") or api.SpawnToy("Campfire")
								local soundPart = rscCampfire and rscCampfire:WaitForChild("SoundPart", 0.25)
								local main = soundPart and rscCampfire:WaitForChild("Main", 0.25)
								if not main or not value26 or not api.SNO(soundPart) then
									return api.DestroyToy(rscCampfire)
								end

								if rscCampfire.Name ~= "RSCCampfire" then
									for _, child in pairs(rscCampfire:GetChildren()) do
										if child:IsA("BasePart") then
											child.CanCollide = false
											child.CanTouch = true
											child.Transparency = 1
										end
									end

									rscCampfire.Name = "RSCCampfire"
								end

								local now3 = tick()

								while tick() - now3 <= 0.1 do
									api.Teleport(main, value26.CFrame - Vector3.new(0, 2, 0))
									RunService.Heartbeat:Wait()
								end
							end
						end

						do
							local flingState = sharedState.FlingState

							api.ClearFling = function()
								local toy = flingState.Toy
								local part4 = flingState.Part
								local value22 = flingState
								local value23 = flingState
								flingState.Toy = nil
								value22.Part = nil
								value23.ActiveMethod = nil

								if part4 and part4.Parent then
									api.ResetVelocity(part4)
								end

								if toy and toy.Parent then
									api.DestroyToy(toy)
								end
							end

							api.Fling = function(arg)
								if flingState.Busy then
									return
								end
								flingState.Busy = true

								local ok, result = pcall(function()
									local value22, value23, value24 = api.Char()
									local value25, value26, value27 = api.Char(arg)
									if not (value23 and value24 and value24.Health > 0 and value26 and value27 and value27.Health > 0 and api.GetMagnitude(value26, workspace.SpawnLocation) < 3000) then
										return
									end
									local method = flingState.Method
									local toy = flingState.Toy
									local part4 = flingState.Part

									if not (toy and toy.Parent and part4 and part4.Parent and flingState.ActiveMethod == method) then
										api.ClearFling()
										toy = api.SpawnToy(method, nil, 1)
										local value28

										if toy then
											local value29 = toy
											local waitForChild = value29.WaitForChild
											local text5

											if method == "YouDecoy" then
												text5 = "HumanoidRootPart"
											else
												text5 = "Main"
											end

											value28 = waitForChild(value29, text5, 0.5)
										else
											value28 = toy
										end

										if toy then
											local value29 = toy
											local waitForChild = value29.WaitForChild
											local text5

											if method == "YouDecoy" then
												text5 = "HumanoidRootPart"
											else
												text5 = "SoundPart"
											end

											part4 = waitForChild(value29, text5, 0.5)
										else
											part4 = toy
										end

										if not (value28 and part4 and api.SNO(part4)) or flingState.Method ~= method or unloaded then
											api.DestroyToy(toy)
											return
										end
										local value29 = flingState
										local value30 = flingState
										flingState.Toy = toy
										value29.Part = part4
										value30.ActiveMethod = method
									elseif not api.IsPartOwner(part4) and not api.SNO(part4, 0.35) then
										api.ClearFling()
										return
									end

									local now3 = os.clock()
									local BasePart = toy:QueryDescendants("BasePart")
									local table17 = {}
									local num37 = 1

									while true do
										local state12 = unloaded or flingState.Toy ~= toy or flingState.Method ~= method

										if not state12 then
											state12 = not (toy.Parent and value26.Parent and value27.Health > 0)
										end

										if not state12 then
											num37 = -num37
											api.PivotTo(toy, api.PredictCFrame(value26) * CFrame.new(num37 * 0.75, 0, 0), BasePart, table17)
											part4.AssemblyLinearVelocity = Vector3.new(num37 * 250, 120, -num37 * 250)
											part4.AssemblyAngularVelocity = Vector3.new(num37 * 1500, 1500, -num37 * 1500)
											RunService.Heartbeat:Wait()
											if not (os.clock() - now3 >= 0.2) then
												continue
											end
										end

										break
									end

									if flingState.Toy == toy and toy.Parent and part4.Parent then
										api.ResetVelocity(part4)
										api.PivotTo(toy, CFrame.new(0, 100000, 0), BasePart, table17)
									end

									return true
								end)

								flingState.Busy = false

								if not ok then
									error(result, 0)
								end

								return result
							end
						end
					end

					do
						local toysAuraSettings

						do
							charRegistry = {
								Shapes = {},
								ShapeNames = {},
								ShapeCache = {},
								Models = {},
								Movers = {},
								Candidates = {},
								Inventories = {},
								ActiveInventories = {},
								CharacterParts = {},
								CharacterRoots = {},
							}

							toysAuraSettings = sharedState.ToysAuraSettings

							charRegistry.ClearCharacterRoots = function()
								api.SetRuntimeConnection("ToyAuraCharacterAdded", nil, false)
								api.SetRuntimeConnection("ToyAuraCharacterRemoved", nil, false)
								charRegistry.Character = nil
								table.clear(charRegistry.CharacterParts)
								table.clear(charRegistry.CharacterRoots)
							end

							charRegistry.UpdateCharacterRoots = function()
								local character = localPlayer.Character

								if character ~= charRegistry.Character then
									charRegistry.ClearCharacterRoots()
									charRegistry.Character = character

									if character then
										api.SetRuntimeConnection("ToyAuraCharacterAdded", character.DescendantAdded, true, function(arg)
											if arg:IsA("BasePart") then
												charRegistry.CharacterParts[arg] = true
											end
										end)

										api.SetRuntimeConnection("ToyAuraCharacterRemoved", character.DescendantRemoving, true, function(arg)
											charRegistry.CharacterParts[arg] = nil
										end)

										for _, value22 in character:QueryDescendants("BasePart") do
											charRegistry.CharacterParts[value22] = true
										end
									end
								end

								local characterRoots = charRegistry.CharacterRoots
								table.clear(characterRoots)

								for k in pairs(charRegistry.CharacterParts) do
									characterRoots[k.AssemblyRootPart or k] = true
								end
							end

							charRegistry.AddCandidate = function(arg, arg2)
								if not arg:IsA("Model") then
									arg = arg:FindFirstAncestorOfClass("Model")
								end

								while arg and arg.Parent and arg.Parent:IsA("Model") do
									arg = arg.Parent
								end

								if arg and (arg == arg2 or arg:IsDescendantOf(arg2)) then
									charRegistry.Candidates[arg] = arg2
								end
							end

							charRegistry.UntrackInventory = function(arg)
								local value22 = charRegistry.Inventories[arg]
								if not value22 then
									return
								end
								charRegistry.Inventories[arg] = nil

								for _, value23 in ipairs(value22) do
									value23:Disconnect()
								end

								for k, candidate in pairs(charRegistry.Candidates) do
									if candidate == arg then
										charRegistry.Candidates[k] = nil
										sharedState.ToyAuraRoots[k] = nil
									end
								end
							end

							charRegistry.TrackInventory = function(arg)
								if not (arg and arg.Parent) or charRegistry.Inventories[arg] then
									return
								end

								local table17 = {
									arg.DescendantAdded:Connect(function(descendant)
										charRegistry.AddCandidate(descendant, arg)
									end),
									arg.DescendantRemoving:Connect(function(descendant)
										if charRegistry.Candidates[descendant] == arg then
											charRegistry.Candidates[descendant] = nil
											sharedState.ToyAuraRoots[descendant] = nil
										end
									end),
								}

								charRegistry.Inventories[arg] = table17

								task.spawn(function()
									for i, descendant in ipairs(arg:GetDescendants()) do
										if charRegistry.Inventories[arg] ~= table17 then
											return
										end
										charRegistry.AddCandidate(descendant, arg)

										if i % 100 == 0 then
											task.wait()
										end
									end
								end)
							end

							charRegistry.RefreshInventories = function(arg)
								local activeInventories = charRegistry.ActiveInventories
								table.clear(activeInventories)

								for _, inventory in ipairs(sharedState.Inventories) do
									if inventory and inventory.Parent then
										activeInventories[inventory] = true
										charRegistry.TrackInventory(inventory)
									end
								end

								if arg and arg.Parent then
									activeInventories[arg] = true
									charRegistry.TrackInventory(arg)
								end

								for k in pairs(charRegistry.Inventories) do
									if not activeInventories[k] then
										charRegistry.UntrackInventory(k)
									end
								end
							end

							charRegistry.CleanupCandidates = function()
								for k in pairs(charRegistry.Inventories) do
									charRegistry.UntrackInventory(k)
								end

								table.clear(charRegistry.Candidates)
								table.clear(charRegistry.ActiveInventories)

								if unloaded or not toysAuraSettings.Enabled then
									charRegistry.ClearCharacterRoots()
								end
							end

							charRegistry.GetRoot = function(arg)
								if not arg or not arg.Parent or sharedState.ToyAuraReserved[arg] or arg.Name:find("RSC", 1, true) then
									return
								end
								local value22 = sharedState.ToyAuraRoots[arg]
								local parent2 = value22 and value22.Parent
								local state12

								if parent2 then
									state12 = value22 == arg or value22:IsDescendantOf(arg)
								else
									state12 = parent2
								end

								local primaryPart

								if state12 then
									primaryPart = value22
								else
									primaryPart = nil
								end

								if not primaryPart then
									if arg:FindFirstChildOfClass("Humanoid") then
										return
									end

									if arg:IsA("BasePart") then
										primaryPart = arg
									elseif arg:IsA("Model") then
										primaryPart = api.FindNicePart(arg) or arg.PrimaryPart or arg:FindFirstChildWhichIsA("BasePart")
									end
								end

								if not primaryPart or not primaryPart.Parent then
									return
								end
								local assemblyRootPart = primaryPart.AssemblyRootPart or primaryPart
								if charRegistry.CharacterRoots[assemblyRootPart] or assemblyRootPart ~= arg and not assemblyRootPart:IsDescendantOf(arg) then
									return
								end

								if value22 and value22 ~= assemblyRootPart then
									charRegistry.ClearMovers(arg)
								end

								sharedState.ToyAuraRoots[arg] = assemblyRootPart
								return assemblyRootPart
							end

							charRegistry.SetCollisions = function(arg, canCollide)
								local value22 = charRegistry.Movers[arg]
								if not value22 then
									return
								end

								if canCollide == nil then
									for k, value23 in value22.Parts, nil, nil do
										if k.Parent then
											k.CanCollide = value23
										end
									end

									table.clear(value22.Parts)
									return
								end

								for _, value23 in arg:QueryDescendants("BasePart") do
									if value22.Parts[value23] == nil then
										value22.Parts[value23] = value23.CanCollide
									end

									value23.CanCollide = canCollide
								end

								if arg:IsA("BasePart") then
									if value22.Parts[arg] == nil then
										value22.Parts[arg] = arg.CanCollide
									end

									arg.CanCollide = canCollide
								end
							end

							charRegistry.ClearMovers = function(arg)
								if not arg then
									for k in charRegistry.Movers, nil, nil do
										charRegistry.ClearMovers(k)
									end

									return
								end

								local value22 = charRegistry.Movers[arg]
								if not value22 then
									return
								end
								charRegistry.SetCollisions(arg, nil)
								value22.Position:Destroy()
								value22.Orientation:Destroy()
								value22.Attachment:Destroy()
								charRegistry.Movers[arg] = nil
							end

							api.ClearObjectAura = function(arg)
								if arg then
									charRegistry.ClearMovers(arg)
								end
							end

							charRegistry.EnsureMovers = function(arg, arg2)
								if sharedState.ObjectStates[arg] then
									return
								end
								local value22 = arg2 or charRegistry.GetRoot(arg)
								if not value22 or value22.Anchored then
									return
								end
								local table17 = charRegistry.Movers[arg]
								local state12

								if table17 then
									state12 = table17.Root ~= value22 or table17.Attachment.Parent ~= value22 or table17.Position.Parent ~= value22 or table17.Orientation.Parent ~= value22
								else
									state12 = table17
								end

								if state12 then
									charRegistry.ClearMovers(arg)
									table17 = nil
								end

								if not table17 then
									local auraAttachment = value22:FindFirstChild("AuraAttachment") or Instance.new("Attachment")
									auraAttachment.Name = "AuraAttachment"
									auraAttachment.Parent = value22
									local auraAlignPos = value22:FindFirstChild("AuraAlignPos") or Instance.new("AlignPosition")
									auraAlignPos.Name = "AuraAlignPos"
									auraAlignPos.Attachment0 = auraAttachment
									auraAlignPos.Mode = Enum.PositionAlignmentMode.OneAttachment
									auraAlignPos.ApplyAtCenterOfMass = true
									auraAlignPos.MaxForce = math.huge
									auraAlignPos.MaxVelocity = math.huge
									auraAlignPos.RigidityEnabled = false
									auraAlignPos.Parent = value22
									local auraAlignOri = value22:FindFirstChild("AuraAlignOri") or Instance.new("AlignOrientation")
									auraAlignOri.Name = "AuraAlignOri"
									auraAlignOri.Attachment0 = auraAttachment
									auraAlignOri.Mode = Enum.OrientationAlignmentMode.OneAttachment
									auraAlignOri.MaxTorque = math.huge
									auraAlignOri.MaxAngularVelocity = math.huge
									auraAlignOri.RigidityEnabled = false
									auraAlignOri.Parent = value22
									table17 = { Root = value22, Attachment = auraAttachment, Position = auraAlignPos, Orientation = auraAlignOri, Parts = {} }
									charRegistry.Movers[arg] = table17
								end

								local responsiveness = toysAuraSettings.Responsiveness or 55

								if table17.Responsiveness ~= responsiveness then
									table17.Position.Responsiveness = responsiveness
									table17.Orientation.Responsiveness = math.max(responsiveness - 10, 10)
									table17.Responsiveness = responsiveness
								end

								if table17.Collisions ~= toysAuraSettings.Collisions then
									charRegistry.SetCollisions(arg, toysAuraSettings.Collisions)
									table17.Collisions = toysAuraSettings.Collisions
								end

								return table17.Position, table17.Orientation, value22, table17
							end

							charRegistry.UpdatePhysics = function(arg, arg2, arg3, arg4, arg5)
								local value22, value23, value24, value25 = charRegistry.EnsureMovers(arg, arg2)
								if not value22 then
									return
								end
								local position = arg3.Position

								if value25.TargetPosition ~= position then
									value22.Position = position
									value25.TargetPosition = position
								end

								arg5 = arg5 and arg5 - position
								local cframe

								if arg4 and arg5 and arg5:Dot(arg5) > 0.0025 then
									cframe = CFrame.lookAt(Vector3.zero, arg5)
								else
									cframe = arg3.Rotation
								end

								if value25.TargetOrientation ~= cframe then
									value23.CFrame = cframe
									value25.TargetOrientation = cframe
								end
							end

							charRegistry.GetPath = function(arg, arg2, arg3)
								local table17 = {}
								local table18 = {}
								local num37

								if arg3 then
									num37 = #arg
								else
									num37 = #arg - 1
								end

								local num38 = 0

								for i = 1, num37 do
									local magnitude = (arg[i % #arg + 1] - arg[i]).Magnitude
									table18[i] = magnitude
									num38 += magnitude
								end

								if num38 == 0 then
									return table.create(arg2, arg[1] or Vector3.zero)
								end

								for i = 1, arg2 do
									local num39 = i - 1
									local num40

									if arg3 then
										num40 = arg2
									else
										num40 = math.max(arg2 - 1, 1)
									end

									local num41 = num39 / num40 * num38
									local num42 = 1

									while num42 < num37 and num41 > table18[num42] do
										num41 -= table18[num42]
										num42 += 1
									end

									local num43

									if table18[num42] > 0 then
										num43 = math.clamp(num41 / table18[num42], 0, 1)
									else
										num43 = 0
									end

									table17[i] = arg[num42]:Lerp(arg[num42 % #arg + 1], num43)
								end

								return table17
							end

							charRegistry.AddShape = function(arg, arg2, arg3)
								if not charRegistry.Shapes[arg] then
									table.insert(charRegistry.ShapeNames, arg)
								end

								charRegistry.Shapes[arg] = { Generate = arg2, Closed = arg3 }
								table.clear(charRegistry.ShapeCache)
							end

							charRegistry.GetShape = function(count)
								local circle = charRegistry.Shapes[toysAuraSettings.Shape] or charRegistry.Shapes.Circle
								local rows = math.clamp(math.floor(toysAuraSettings.Rows or 1), 1, math.max(count, 1))
								local rotations = math.max(toysAuraSettings.Rotations or 1, 0)
								local shapeCache = charRegistry.ShapeCache
								if shapeCache.Shape == circle and shapeCache.Count == count and shapeCache.Rows == rows and shapeCache.Rotations == rotations then
									return shapeCache.Points
								end
								local value22

								if type(circle.Generate) == "table" then
									value22 = charRegistry.GetPath(circle.Generate, count, circle.Closed)
								else
									local num37

									if circle.Closed ~= nil then
										num37 = math.max(192, count * 4)
									else
										num37 = count
									end

									local value23 = table.create(num37)

									for i = 1, num37 do
										value23[i] = circle.Generate(i, num37, rows, rotations)
									end

									if circle.Closed == nil then
										value22 = value23
									else
										value22 = charRegistry.GetPath(value23, count, circle.Closed)
									end
								end

								shapeCache.Shape = circle
								shapeCache.Count = count
								shapeCache.Rows = rows
								shapeCache.Rotations = rotations
								shapeCache.Points = value22
								return value22
							end

							charRegistry.GetRow = function(arg, arg2, arg3)
								local num37 = math.floor(arg2 / arg3)
								local num38 = arg2 % arg3
								local num39 = (num37 + 1) * num38
								if arg <= num39 then
									return math.floor((arg - 1) / (num37 + 1)), (arg - 1) % (num37 + 1), num37 + 1
								end
								local num40 = arg - num39 - 1
								return num38 + math.floor(num40 / num37), num40 % num37, num37
							end

							charRegistry.GetOffset = function(arg)
								local num37 = (toysAuraSettings.Radius or 20) * (toysAuraSettings.Spacing or 1)
								return Vector3.new(arg.X * num37, arg.Y * (toysAuraSettings.Height or toysAuraSettings.Radius or 20), arg.Z * num37)
							end

							charRegistry.GetCenter = function(arg)
								local center = toysAuraSettings.Center or CFrame.new(0, 50, 0)

								if toysAuraSettings.PosType == "You" and arg then
									center = arg.CFrame * toysAuraSettings.Offset
								elseif toysAuraSettings.PosType == "Players" and configValues.SelectedTAPlayer then
									local value22, value23 = api.Char(configValues.SelectedTAPlayer)

									if value23 then
										center = value23.CFrame * toysAuraSettings.Offset
									end
								elseif toysAuraSettings.PosType == "Custom Pos" and toysAuraSettings.CustomPos then
									center = toysAuraSettings.CustomPos * toysAuraSettings.Offset
								end

								local rad = math.rad
								local z = toysAuraSettings.Rotation.Z
								return center * CFrame.Angles(math.rad(toysAuraSettings.Rotation.X), math.rad(toysAuraSettings.Rotation.Y), rad(z))
							end

							charRegistry.AddModel = function(arg, arg2, arg3, arg4)
								if unloaded or not arg or not arg.Parent or not arg:IsA("Model") or charRegistry.Models[arg] then
									return
								end

								if sharedState.ObjectStates[arg] then
									return
								end

								if toysAuraSettings.OwnInventoryOnly and not arg:IsDescendantOf(toysFolder) then
									return
								end

								if toysAuraSettings.LimitEnabled and #toysAuraSettings.Models >= toysAuraSettings.Limit then
									return
								end

								if not arg4 then
									charRegistry.UpdateCharacterRoots()
									arg4 = charRegistry.GetRoot(arg)
								end

								if not arg4 then
									return
								end

								if arg2 and not api.IsPartOwner(arg4) then
									if not api.SNO(arg4, arg3 or 0.35) then
										return
									end
									charRegistry.UpdateCharacterRoots()
									if charRegistry.GetRoot(arg) ~= arg4 then
										return
									end
								end

								if unloaded or not arg.Parent or charRegistry.Models[arg] or sharedState.ObjectStates[arg] then
									return
								end

								if toysAuraSettings.LimitEnabled and #toysAuraSettings.Models >= toysAuraSettings.Limit then
									return
								end
								table.insert(toysAuraSettings.Models, arg)
								charRegistry.Models[arg] = true
								return true
							end

							charRegistry.RemoveModel = function(arg, arg2, arg3)
								local value22 = arg3 or table.find(toysAuraSettings.Models, arg)

								if value22 then
									table.remove(toysAuraSettings.Models, value22)
								end

								charRegistry.Models[arg] = nil
								charRegistry.ClearMovers(arg)

								if arg2 then
									local value23 = charRegistry.GetRoot(arg)

									if value23 then
										task.delay(0.1, function()
											if value23.Parent and not charRegistry.Models[arg] and not sharedState.ObjectStates[arg] then
												api.RNO(value23)
											end
										end)
									end
								end

								sharedState.ToyAuraRoots[arg] = nil
							end

							charRegistry.TrimModels = function()
								while toysAuraSettings.LimitEnabled and #toysAuraSettings.Models > toysAuraSettings.Limit do
									charRegistry.RemoveModel(toysAuraSettings.Models[#toysAuraSettings.Models], true)
								end
							end

							charRegistry.ClearModels = function(arg)
								for i = #toysAuraSettings.Models, 1, -1 do
									charRegistry.RemoveModel(toysAuraSettings.Models[i], arg, i)
								end

								charRegistry.ClearMovers()
							end

							charRegistry.AddShape("Line", function(arg, arg2)
								local num37

								if arg2 == 1 then
									num37 = 0.5
								else
									num37 = (arg - 1) / (arg2 - 1)
								end

								return Vector3.new(-1 + 2 * num37, 0, 0)
							end)

							charRegistry.AddShape("Circle", function(arg, arg2)
								local num37 = (arg - 1) / arg2 * 3.1415926535897931 * 2
								local sin = math.sin
								return Vector3.new(math.cos(num37), 0, sin(num37))
							end)

							for _, value22 in {
								{ "Triangle", 3 },
								{ "Square", 4 },
								{ "Pentagon", 5 },
								{ "Hexagon", 6 },
								{ "Octagon", 8 },
							}, nil, nil do
								local table17 = {}

								for i = 1, value22[2] do
									local num37 = (i - 1) / value22[2] * 3.1415926535897931 * 2 - 1.5707963267948966
									local sin = math.sin
									table17[i] = Vector3.new(math.cos(num37), 0, sin(num37))
								end

								charRegistry.AddShape(value22[1], table17, true)
							end

							charRegistry.AddShape("Diamond", {
								Vector3.new(0, 0, -1),
								Vector3.new(1, 0, 0),
								Vector3.new(0, 0, 1),
								Vector3.new(-1, 0, 0),
							}, true)

							do
								local table17 = {}

								for i = 1, 10 do
									local num37

									if i % 2 == 1 then
										num37 = 1
									else
										num37 = 0.42
									end

									local num38 = (i - 1) / 10 * 3.1415926535897931 * 2 - 1.5707963267948966
									table17[i] = Vector3.new(math.cos(num38) * num37, 0, math.sin(num38) * num37)
								end

								charRegistry.AddShape("Star", table17, true)
							end
						end

						charRegistry.AddShape("Heart", function(arg, arg2)
							local num37 = (arg - 1) / arg2 * 3.1415926535897931 * 2
							return Vector3.new(16 * math.sin(num37) ^ 3 / 17, 0, -(13 * math.cos(num37) - 5 * math.cos(2 * num37) - 2 * math.cos(3 * num37) - math.cos(4 * num37)) / 17)
						end, true)

						charRegistry.AddShape("Penis", function(arg, arg2)
							local num37 = (arg - 1) / math.max(arg2 - 1, 1)
							if num37 < 0.22 then
								local num38 = num37 / 0.22 * 3.1415926535897931 * 2
								return Vector3.new(-0.38 + math.cos(num38) * 0.34, -0.86 + math.sin(num38) * 0.18, math.sin(num38) * 0.28)
							end

							if num37 < 0.44 then
								local num38 = (num37 - 0.22) / 0.22 * 3.1415926535897931 * 2
								return Vector3.new(0.38 + math.cos(num38) * 0.34, -0.86 + math.sin(num38) * 0.18, math.sin(num38) * 0.28)
							end

							if num37 < 0.8 then
								local num38 = (num37 - 0.44) / 0.36
								local num39 = num38 * 3.1415926535897931 * 2 * 3
								local num40 = 0.34 - num38 * 0.07 + math.sin(num38 * 3.1415926535897931) * 0.04
								return Vector3.new(math.cos(num39) * num40, -0.48 + num38 * 1.28, math.sin(num39) * num40)
							end

							local num38 = (num37 - 0.8) / 0.2
							local num39 = num38 * 3.1415926535897931 * 2
							local num40 = 0.26 + math.sin(num38 * 3.1415926535897931) * 0.16
							return Vector3.new(math.cos(num39) * num40, 0.78 + num38 * 0.34, math.sin(num39) * num40)
						end)

						charRegistry.AddShape("Flower", function(arg, arg2)
							local num37 = (arg - 1) / arg2 * 3.1415926535897931 * 2
							local num38 = 0.62 + math.cos(num37 * 6) * 0.32
							return Vector3.new(math.cos(num37) * num38, 0, math.sin(num37) * num38)
						end, true)

						charRegistry.AddShape("Clover", function(arg, arg2)
							local num37 = (arg - 1) / arg2 * 3.1415926535897931 * 2
							local num38 = 0.35 + math.abs(math.sin(num37 * 2)) * 0.65
							return Vector3.new(math.cos(num37) * num38, 0, math.sin(num37) * num38)
						end, true)

						charRegistry.AddShape("Infinity", function(arg, arg2)
							local num37 = (arg - 1) / arg2 * 3.1415926535897931 * 2
							return Vector3.new(math.sin(num37), 0, math.sin(num37) * math.cos(num37))
						end, true)

						charRegistry.AddShape("Spiral", function(arg, arg2, arg3, arg4)
							local num37 = (arg - 1) / math.max(arg2 - 1, 1)
							local num38 = num37 * 3.1415926535897931 * 2 * arg4
							return Vector3.new(math.cos(num38) * num37, 0, math.sin(num38) * num37)
						end, false)

						charRegistry.AddShape("Wave", function(arg, arg2, arg3, arg4)
							local num37 = (arg - 1) / math.max(arg2 - 1, 1)
							return Vector3.new(-1 + 2 * num37, math.sin(num37 * 3.1415926535897931 * 2 * arg4) * 0.5, 0)
						end, false)

						charRegistry.AddShape("Cross", {
							Vector3.new(0.24, 0, -1),
							Vector3.new(0.24, 0, -0.24),
							Vector3.new(1, 0, -0.24),
							Vector3.new(1, 0, 0.24),
							Vector3.new(0.24, 0, 0.24),
							Vector3.new(0.24, 0, 1),
							Vector3.new(-0.24, 0, 1),
							Vector3.new(-0.24, 0, 0.24),
							Vector3.new(-1, 0, 0.24),
							Vector3.new(-1, 0, -0.24),
							Vector3.new(-0.24, 0, -0.24),
							Vector3.new(-0.24, 0, -1),
						}, true)

						charRegistry.AddShape("Arrow", {
							Vector3.new(-1, 0, -0.25),
							Vector3.new(0.2, 0, -0.25),
							Vector3.new(0.2, 0, -0.65),
							Vector3.new(1, 0, 0),
							Vector3.new(0.2, 0, 0.65),
							Vector3.new(0.2, 0, 0.25),
							Vector3.new(-1, 0, 0.25),
						}, true)

						charRegistry.AddShape("Crown", function(arg, arg2)
							local num37 = (arg - 1) / arg2 * 3.1415926535897931 * 2
							local vector3 = Vector3.new
							local num38 = 0.15 + (0.5 + 0.5 * math.cos(num37 * 5)) ^ 1.5 * 0.75
							local sin = math.sin
							return vector3(math.cos(num37), num38, sin(num37))
						end, true)

						charRegistry.AddShape("Sphere", function(arg, arg2)
							local num37 = 1 - 2 * (arg - 0.5) / arg2
							local value22 = math.sqrt(math.max(0, 1 - num37 * num37))
							local num38 = 2.3999632297286531 * arg
							return Vector3.new(math.cos(num38) * value22, num37, math.sin(num38) * value22)
						end)

						charRegistry.AddShape("Dome", function(arg, arg2)
							local num37 = (arg - 0.5) / arg2
							local value22 = math.sqrt(1 - num37 * num37)
							local num38 = 2.3999632297286531 * arg
							return Vector3.new(math.cos(num38) * value22, num37, math.sin(num38) * value22)
						end)

						charRegistry.AddShape("Box", {
							Vector3.new(-1, -1, -1),
							Vector3.new(1, -1, -1),
							Vector3.new(1, -1, 1),
							Vector3.new(-1, -1, 1),
							Vector3.new(-1, -1, -1),
							Vector3.new(-1, 1, -1),
							Vector3.new(1, 1, -1),
							Vector3.new(1, -1, -1),
							Vector3.new(1, 1, -1),
							Vector3.one,
							Vector3.new(1, -1, 1),
							Vector3.one,
							Vector3.new(-1, 1, 1),
							Vector3.new(-1, -1, 1),
							Vector3.new(-1, 1, 1),
							Vector3.new(-1, 1, -1),
						}, false)

						charRegistry.AddShape("Pyramid", {
							Vector3.new(-1, -1, -1),
							Vector3.new(1, -1, -1),
							Vector3.new(1, -1, 1),
							Vector3.new(-1, -1, 1),
							Vector3.new(-1, -1, -1),
							Vector3.new(0, 1, 0),
							Vector3.new(1, -1, -1),
							Vector3.new(0, 1, 0),
							Vector3.new(1, -1, 1),
							Vector3.new(0, 1, 0),
							Vector3.new(-1, -1, 1),
						}, false)

						charRegistry.AddShape("Cone", function(arg, arg2, arg3, arg4)
							local num37 = (arg - 1) / math.max(arg2 - 1, 1)
							local num38 = num37 * 3.1415926535897931 * 2 * arg4
							local num39 = 1 - num37
							return Vector3.new(math.cos(num38) * num39, -1 + 2 * num37, math.sin(num38) * num39)
						end, false)

						charRegistry.AddShape("Cylinder", function(arg, arg2, arg3)
							local num37 = math.min(arg3, math.max(1, math.floor(arg2 / 3)))
							local value22, value23, value24 = charRegistry.GetRow(arg, arg2, num37)
							local num38

							if num37 == 1 then
								num38 = 0
							else
								num38 = -1 + 2 * value22 / (num37 - 1)
							end

							local num39 = value23 / value24 * 3.1415926535897931 * 2
							local sin = math.sin
							return Vector3.new(math.cos(num39), num38, sin(num39))
						end)

						charRegistry.AddShape("Helix", function(arg, arg2, arg3, arg4)
							local num37 = (arg - 1) / math.max(arg2 - 1, 1)
							local num38 = num37 * 3.1415926535897931 * 2 * arg4
							local num39 = -1 + 2 * num37
							local sin = math.sin
							return Vector3.new(math.cos(num38), num39, sin(num38))
						end)

						charRegistry.AddShape("Double Helix", function(arg, arg2, arg3, arg4)
							local num37 = math.ceil(arg2 / 2)
							local state12 = arg > num37

							if state12 then
								arg -= num37
							end

							if state12 then
								num37 = arg2 - num37
							end

							local num38 = (arg - 1) / math.max(num37 - 1, 1)
							local num39 = num38 * 3.1415926535897931 * 2 * arg4
							local num40

							if state12 then
								num40 = 3.1415926535897931
							else
								num40 = 0
							end

							local num41 = num39 + num40
							local num42 = -1 + 2 * num38
							local sin = math.sin
							return Vector3.new(math.cos(num41), num42, sin(num41))
						end)

						charRegistry.AddShape("Torus", function(arg, arg2, arg3, arg4)
							local num37 = (arg - 1) / arg2 * 3.1415926535897931 * 2
							local num38 = num37 * math.max(1, math.floor(arg4))
							local num39 = 0.72 + 0.28 * math.cos(num38)
							return Vector3.new(num39 * math.cos(num37), 0.28 * math.sin(num38), num39 * math.sin(num37))
						end, true)

						charRegistry.AddShape("Galaxy", function(arg, arg2, arg3, arg4)
							local num37 = math.min(arg2, math.clamp(arg3, 2, 8))
							local num38 = (arg - 1) % num37
							local value22 = math.sqrt((math.floor((arg - 1) / num37) + 0.5) / (math.floor((arg2 - num38 - 1) / num37) + 1))
							local num39 = value22 * 3.1415926535897931 * 2 * arg4 + num38 / num37 * 3.1415926535897931 * 2
							return Vector3.new(math.cos(num39) * value22, math.sin(value22 * 3.1415926535897931 * 4 + num38) * 0.12, math.sin(num39) * value22)
						end)

						charRegistry.AddShape("Grid", function(arg, arg2, arg3)
							local value22, value23, value24 = charRegistry.GetRow(arg, arg2, arg3)
							local num37

							if value24 == 1 then
								num37 = 0
							else
								num37 = -1 + 2 * value23 / (value24 - 1)
							end

							local num38

							if arg3 == 1 then
								num38 = 0
							else
								num38 = -1 + 2 * value22 / (arg3 - 1)
							end

							return Vector3.new(num37, 0, num38)
						end)

						charRegistry.AddShape("Wall", function(arg, arg2, arg3)
							local value22 = charRegistry.Shapes.Grid.Generate(arg, arg2, arg3)
							return Vector3.new(value22.X, value22.Z, 0)
						end)

						charRegistry.AddShape("Ring Stack", function(arg, arg2, arg3)
							local num37 = math.min(arg3, math.max(1, math.floor(arg2 / 3)))
							local value22, value23, value24 = charRegistry.GetRow(arg, arg2, num37)
							local num38

							if num37 == 1 then
								num38 = 0
							else
								num38 = -1 + 2 * value22 / (num37 - 1)
							end

							local num39 = value23 / value24 * 3.1415926535897931 * 2
							local num40 = 1 - math.abs(num38) * 0.18
							return Vector3.new(math.cos(num39) * num40, num38, math.sin(num39) * num40)
						end)

						do
							local table17 = { ShapePhase = 0, MovePhase = 0, BobPhase = 0, Valid = {}, Roots = {} }

							api.UpdateToysAura = function(arg)
								local value22, value23, value24 = api.Char()
								local state12 = not toysAuraSettings.Enabled or #toysAuraSettings.Models == 0
								local state13

								if state12 then
									state13 = state12
								else
									state13 = not (value23 and value24 and value24.Health > 0)
								end

								if state13 then
									charRegistry.ClearMovers()
									table17.MovePhase = 0
									return
								end

								local valid = table17.Valid
								local roots = table17.Roots
								table.clear(valid)
								table.clear(roots)
								charRegistry.UpdateCharacterRoots()
								local num37 = 1

								while num37 <= #toysAuraSettings.Models do
									local value25 = toysAuraSettings.Models[num37]
									local parent2 = value25.Parent and charRegistry.GetRoot(value25)

									if sharedState.ObjectStates[value25] then
										charRegistry.ClearMovers(value25)
										num37 += 1
										continue
									end

									local state14 = parent2 and api.IsPartOwner(parent2)

									if parent2 and not state14 and api.SNO(parent2, 0.18) then
										charRegistry.UpdateCharacterRoots()
										state14 = charRegistry.GetRoot(value25) == parent2
									end

									local value26 = unloaded
									local state15

									if unloaded then
										state15 = value26
									else
										state15 = not toysAuraSettings.Enabled
									end

									if state15 then
										charRegistry.ClearMovers()
										return
									end

									if toysAuraSettings.Models[num37] == value25 then
										if sharedState.ObjectStates[value25] then
											charRegistry.ClearMovers(value25)
											num37 += 1
										elseif state14 then
											valid[#valid + 1] = value25
											roots[#roots + 1] = parent2
											num37 += 1
										else
											charRegistry.RemoveModel(value25, false, num37)
										end
									end
								end

								local num38 = #valid
								if num38 == 0 then
									return
								end

								if toysAuraSettings.AutoRotate then
									table17.ShapePhase = table17.ShapePhase + (toysAuraSettings.RotationSpeed or 0) * arg
									table17.ShapePhase = table17.ShapePhase % 6.2831853071795862
								end

								if toysAuraSettings.AutoMove then
									table17.MovePhase = table17.MovePhase + (toysAuraSettings.MoveSpeed or 1) * arg
									table17.MovePhase = table17.MovePhase % num38
								else
									table17.MovePhase = 0
								end

								if toysAuraSettings.Bob then
									table17.BobPhase = (table17.BobPhase + (toysAuraSettings.BobSpeed or 0) * arg) % 6.2831853071795862
								else
									table17.BobPhase = 0
								end

								local value25 = charRegistry.GetCenter(value23)

								if toysAuraSettings.Bob then
									value25 *= CFrame.new(0, math.sin(table17.BobPhase) * (toysAuraSettings.BobHeight or 0), 0)
								end

								local value26 = charRegistry.GetShape(num38)
								local num39 = #value26
								if num39 == 0 then
									return
								end
								local cframe = CFrame.identity

								if toysAuraSettings.AutoRotate then
									cframe = CFrame.Angles(0, table17.ShapePhase, 0)
								end

								for i = 1, num38 do
									local num40

									if toysAuraSettings.AutoMove and num39 > 1 then
										local num41 = i + table17.MovePhase
										local num42 = math.floor(num41)
										num40 = value26[(num42 - 1) % num39 + 1]:Lerp(value26[(num42 + 1 - 1) % num39 + 1], num41 - num42)
									else
										num40 = value26[(i - 1) % num39 + 1]
									end

									if toysAuraSettings.AutoRotate then
										num40 = cframe * num40
									end

									local faceCenter = toysAuraSettings.FaceCenter
									local position = value25.Position
									charRegistry.UpdatePhysics(valid[i], roots[i], value25 * CFrame.new(charRegistry.GetOffset(num40)), faceCenter, position)
								end
							end

							api.StepToysAura = function(arg)
								if table17.Updating then
									return
								end
								table17.Updating = true
								local ok, result = pcall(api.UpdateToysAura, arg)
								table17.Updating = false

								if not ok then
									warn("Toys Aura Update failed: " .. tostring(result))
								end
							end

							api.SetToysAuraConnection = function(arg)
								api.SetRuntimeConnection("ToysAura", RunService.Heartbeat, arg, api.StepToysAura)
								if arg then
									return
								end

								if not api.IsToyAuraEffectsEnabled() then
									charRegistry.ClearCharacterRoots()
								end

								charRegistry.ClearMovers()
								table17.MovePhase = 0
							end
						end
					end
				end
			end

			do
				api.CaptureACPose = function(arg)
					local table16 = { BodyOffset = configValues.AutoClickerOffset, Rotation = {}, LimbOffsets = {} }

					for k, value22 in sharedState.ACRotation, nil, nil do
						table16.Rotation[k] = value22
					end

					for k, value22 in sharedState.ACOffset, nil, nil do
						table16.LimbOffsets[k] = value22
					end

					if arg then
						sharedState.AutoClickerTargetPoses[arg.UserId] = table16
					end

					return table16
				end

				api.GetACPose = function(arg)
					if not featureState.IndependentACPoses or arg == configValues.SelectedACPoseTarget then
						return configValues.AutoClickerOffset, sharedState.ACRotation, sharedState.ACOffset
					end
					local value22 = sharedState.AutoClickerTargetPoses[arg.UserId] or api.CaptureACPose(arg)
					return value22.BodyOffset, value22.Rotation, value22.LimbOffsets
				end

				api.LoadACEditorPose = function(arg)
					if not arg then
						return
					end

					if not options.ACCSecXO or not options.ACRSecXOTorso then
						return
					end
					local bodyOffset = arg.BodyOffset

					if not bodyOffset and arg.BodyPos then
						bodyOffset = CFrame.new(tonumber(arg.BodyPos[1]) or 0, tonumber(arg.BodyPos[2]) or 0, tonumber(arg.BodyPos[3]) or -5)
					end

					if bodyOffset then
						local accSecXO = options.ACCSecXO
						local setValue = accSecXO.SetValue
						local value22 = table.pack(tonumber(string.format("%.1f", bodyOffset.X)))
						setValue(accSecXO, table.unpack(value22, 1, value22.n))
						local accSecYO = options.ACCSecYO
						local setValue2 = accSecYO.SetValue
						local value23 = table.pack(tonumber(string.format("%.1f", bodyOffset.Y)))
						setValue2(accSecYO, table.unpack(value23, 1, value23.n))
						local accSecZO = options.ACCSecZO
						local setValue3 = accSecZO.SetValue
						local value24 = table.pack(tonumber(string.format("%.1f", bodyOffset.Z)))
						setValue3(accSecZO, table.unpack(value24, 1, value24.n))
					end

					local rotation = arg.Rotation or arg

					for k in sharedState.ACRotation, nil, nil do
						local value22 = rotation[k]

						if value22 then
							local x

							if typeof(value22) == "Vector3" then
								x = value22.X
							else
								x = value22[1]
							end

							local y

							if typeof(value22) == "Vector3" then
								y = value22.Y
							else
								y = value22[2]
							end

							local z

							if typeof(value22) == "Vector3" then
								z = value22.Z
							else
								z = value22[3]
							end

							local value23 = options["ACRSecXO" .. k]
							local setValue = value23.SetValue
							local value24 = table.pack(tonumber(string.format("%.1f", tonumber(x) or 0)))
							setValue(value23, table.unpack(value24, 1, value24.n))
							local value25 = options["ACRSecYO" .. k]
							local setValue2 = value25.SetValue
							local value26 = table.pack(tonumber(string.format("%.1f", tonumber(y) or 0)))
							setValue2(value25, table.unpack(value26, 1, value26.n))
							local value27 = options["ACRSecZO" .. k]
							local setValue3 = value27.SetValue
							local value28 = table.pack(tonumber(string.format("%.1f", tonumber(z) or 0)))
							setValue3(value27, table.unpack(value28, 1, value28.n))
						end
					end

					if arg.LimbOffsets then
						for k in sharedState.ACOffset, nil, nil do
							local value22 = arg.LimbOffsets[k]

							if value22 then
								local x

								if typeof(value22) == "Vector3" then
									x = value22.X
								else
									x = value22[1]
								end

								local y

								if typeof(value22) == "Vector3" then
									y = value22.Y
								else
									y = value22[2]
								end

								local z

								if typeof(value22) == "Vector3" then
									z = value22.Z
								else
									z = value22[3]
								end

								local value23 = options["ACOSecXO" .. k]
								local setValue = value23.SetValue
								local value24 = table.pack(tonumber(string.format("%.1f", tonumber(x) or 0)))
								setValue(value23, table.unpack(value24, 1, value24.n))
								local value25 = options["ACOSecYO" .. k]
								local setValue2 = value25.SetValue
								local value26 = table.pack(tonumber(string.format("%.1f", tonumber(y) or 0)))
								setValue2(value25, table.unpack(value26, 1, value26.n))
								local value27 = options["ACOSecZO" .. k]
								local setValue3 = value27.SetValue
								local value28 = table.pack(tonumber(string.format("%.1f", tonumber(z) or 0)))
								setValue3(value27, table.unpack(value28, 1, value28.n))
							end
						end
					else
						for k in sharedState.ACOffset, nil, nil do
							options["ACOSecXO" .. k]:SetValue(options["ACOSecXO" .. k].Default)
							options["ACOSecYO" .. k]:SetValue(options["ACOSecYO" .. k].Default)
							options["ACOSecZO" .. k]:SetValue(options["ACOSecZO" .. k].Default)
						end
					end

					return true
				end

				api.BringPlayer = function(arg)
					local value22, value23, value24 = api.Char(arg)
					local value25, value26, value27 = api.Char()
					local state12 = arg == localPlayer or api.IsProtectedPlayer(arg)

					if not state12 then
						state12 = not (value23 and value24 and value24.Health > 0 and value26 and value27 and value27.Health > 0)
					end

					if state12 then
						return
					end

					if not api.IsNetworkOwner(value23) and not api.SNO(value23) then
						return
					end
					local num36 = value26.CFrame * CFrame.new(0, 0, -5)
					local BasePart = value22:QueryDescendants("BasePart")
					local table16 = {}

					for i = 1, 3 do
						local state13 = unloaded

						if not unloaded then
							state13 = not (value23.Parent and value22.Parent)
						end

						if not (state13 or value24.Health <= 0) then
							api.PivotTo(value22, num36 * value23.CFrame:Inverse() * value22:GetPivot(), BasePart, table16)

							for _, value28 in BasePart, nil, nil do
								api.ResetVelocity(value28)
							end

							RunService.Heartbeat:Wait()
							continue
						end

						break
					end

					for _, value28 in BasePart, nil, nil do
						if value28.Parent then
							api.ResetVelocity(value28)
						end
					end

					if value23.Parent then
						api.RNO(value23)
					end

					return value23.Parent ~= nil and value24.Health > 0
				end

				do
					local table16 = {}

					api.Kill = function(arg)
						local value22, value23, value24 = api.Char(arg)

						if value24 and value24.Health ~= 0 and value23 and api.GetMagnitude(workspace.SpawnLocation, value23) < 15000 and not table16[value22] then
							value24.BreakJointsOnDeath = false
							value24:ChangeState(Enum.HumanoidStateType.Dead)
							api.DestroyObject(value22, value23)
							table16[value22] = true

							task.delay(1, function()
								table16[value22] = nil
							end)
						end
					end
				end
			end

			api.Void = function(arg)
				local value22, value23, value24 = api.Char(arg)

				if value24 and value24.Health ~= 0 and value23 and api.GetMagnitude(workspace.SpawnLocation, value23) < 15000 and api.SNO(value23) then
					local cframe = CFrame.new(0, 9e9, 0)
					api.PivotTo(value22, cframe * value23.CFrame:Inverse() * value22:GetPivot())
					api.Teleport(value23, cframe)
					value23.Velocity = Vector3.new(0, 9e9, 0)
					task.delay(0.35, api.RNO, value23)
				end
			end

			api.ResolveDesync = function(arg)
				local value22, value23, value24 = api.Char(arg)

				if arg == localPlayer or api.IsProtectedPlayer(arg) then
					return
				end

				if not (value22 and value23 and value24 and value24.Health ~= 0 and api.GetMagnitude(workspace.SpawnLocation, value23) < 15000) then
					return
				end

				if not api.IsPartOwner(value23) and not api.SNO(value23) then
					return false
				end

				api.ResetVelocity(value23)
				task.delay(0.35, api.RNO, value23)
				return value23.Parent ~= nil
			end

			api.EatAntiInput = function(arg)
				local value22 = api.Char(arg)

				if value22 and value22:FindFirstChild("Left Arm") then
					local leftArm = value22:FindFirstChild("Left Arm")
					local value23, value24, value25 = api.Char()

					if leftArm and value25 and value25.Health ~= 0 then
						for _, value26 in pairs(leftArm:GetConnectedParts()) do
							if value26.Name == "HoldPart" and not value26:IsDescendantOf(toysFolder) then
								api.BreakHoldable(value26.Parent, 1, true)
							end
						end
					end
				end
			end

			do
				local weakCache = setmetatable({}, { __mode = "k" })
				local weakCache2 = setmetatable({}, { __mode = "k" })

				api.ResetGucciSeat = function(arg)
					weakCache[arg] = nil
				end

				api.RemoveGucci = function(arg)
					local value22, value23, value24 = api.Char()
					local value25, value26, value27 = api.Char(arg)
					local value28, value29 = api.GetInventory(arg)
					local gucciAntiGrab = featureState.GucciAntiGrab

					if configValues.PauseGucciRG and gucciAntiGrab and toggles.GucciAntiGrab then
						gucciAntiGrab = false
						toggles.GucciAntiGrab:SetValue(false)

						task.delay(3, function()
							if configValues.PauseGucciRG and not featureState.GucciAntiGrab then
								toggles.GucciAntiGrab:SetValue(true)
							end
						end)
					end

					if not gucciAntiGrab then
						gucciAntiGrab = not (value24 and value24.Health > 0 and value23 and value28)
					end

					if gucciAntiGrab then
						return false
					end

					local function func21(arg2)
						if not (arg2 and arg2.Parent) or weakCache2[arg2] then
							return
						end

						if weakCache[arg2] then
							return
						end

						if (arg2:IsA("VehicleSeat") or arg2:IsA("Seat")) and not arg2.Occupant then
							weakCache2[arg2] = true

							if featureState.RagdollInRG and value26 then
								api.SNO(value26, 1.5)
							end

							if value24.Sit then
								value24.Sit = false
								task.wait(0.1)
							end

							local now3 = tick()
							local state12 = false
							local state13 = false

							api.SetRuntimeConnection(arg2, value22.ChildAdded, true, function(arg3)
								if arg3:IsA("LocalScript") and arg3.Name:lower():find("control") then
									arg3.Enabled = false
									arg3:Destroy()
									state13 = true
								end
							end)

							local connection = arg2.ChildAdded:Connect(function(child)
								if child.Name == "SeatWeld" then
									child.Enabled = false
									child:Destroy()
									state12 = true
								end
							end)

							while true do
								arg2:Sit(value24)
								waitAtLeast()
								if not (state12 or tick() - now3 > 0.5 or not arg2.Parent or value24.Health <= 0 or unloaded) then
									continue
								end
								break
							end

							value24.Sit = false

							if state12 then
								local now4 = tick()

								while not state13 and not unloaded and value22.Parent and value24.Health > 0 and tick() - now4 < 0.5 do
									task.wait()
								end
							end

							api.SetRuntimeConnection(arg2, nil, false)
							weakCache2[arg2] = nil

							if not state12 then
								value24.Sit = true
								task.wait(0.05)
								value24.Sit = false
								return connection:Disconnect()
							end

							weakCache[arg2] = true
							connection:Disconnect()

							connection = arg2.ChildAdded:Connect(function(child)
								local value30
								value30, value30 = api.Char()

								if child.Name == "SeatWeld" and child.Part1 ~= value30 then
									weakCache[arg2] = nil
									connection:Disconnect()
								end
							end)
						end
					end

					local seatPart = value27 and value27.SeatPart
					if seatPart and not value27.Sit then
						weakCache[seatPart] = nil
						return func21(seatPart)
					end

					for _, value30 in value28:GetChildren() do
						if value30:IsA("Model") then
							local vehicleSeat = value30:FindFirstChildWhichIsA("VehicleSeat") or value30:FindFirstChildWhichIsA("Seat")

							if vehicleSeat then
								func21(vehicleSeat)
							end
						end
					end

					if value29 then
						for _, value30 in value29:GetChildren() do
							if value30:IsA("Model") then
								local vehicleSeat = value30:FindFirstChildWhichIsA("VehicleSeat") or value30:FindFirstChildWhichIsA("Seat")

								if vehicleSeat then
									func21(vehicleSeat)
								end
							end
						end
					end
				end
			end
		end

		api.DeleteSeatables = function(arg)
			local value22, value23, value24 = api.Char()
			local value25 = api.GetInventory(arg)
			if not (value24 and value24.Health > 0 and value23 and value25) then
				return false
			end

			local function func21(arg2)
				if arg2:IsA("Model") then
					local primaryPart = arg2.PrimaryPart or api.FindNicePart(arg2)
					if not primaryPart or not primaryPart:IsA("BasePart") or primaryPart.Velocity.Magnitude > 100 then
						return
					end
					local vehicleSeat = arg2:FindFirstChild("VehicleSeat")
					if not vehicleSeat or vehicleSeat.Occupant then
						return
					end
					api.DestroyObject(arg2)
				end
			end

			for _, value26 in value25:GetChildren() do
				func21(value26)
			end
		end

		api.StopControlCharacter = function(arg)
			local controlCharacter = arg or sharedState.States.ControlCharacter
			if not controlCharacter then
				featureState.ControllingSomeone = false
				return
			end

			if controlCharacter.Cleaned then
				return
			end
			controlCharacter.Active = false
			controlCharacter.Cleaned = true

			if controlCharacter.JumpConnection then
				controlCharacter.JumpConnection:Disconnect()
			end

			for k, value22 in controlCharacter.Parts, nil, nil do
				if k.Parent then
					k.CanCollide = value22.CanCollide
					k.CanQuery = value22.CanQuery
				end
			end

			if controlCharacter.Humanoid.Parent then
				controlCharacter.Humanoid:Move(Vector3.zero, false)
				controlCharacter.Humanoid.Jump = false
				controlCharacter.Humanoid.AutoRotate = controlCharacter.AutoRotate
			end

			if controlCharacter.Root.Parent then
				api.RNO(controlCharacter.Root)
			end

			local value22, value23, value24 = api.Char()

			if value24 then
				currentCamera.CameraSubject = value24
			elseif controlCharacter.CameraSubject and controlCharacter.CameraSubject.Parent then
				currentCamera.CameraSubject = controlCharacter.CameraSubject
			end

			if controlCharacter.LocalRoot.Parent and controlCharacter.LocalHumanoid.Parent and controlCharacter.LocalHumanoid.Health > 0 then
				api.Teleport(controlCharacter.LocalRoot, controlCharacter.ReturnCFrame)
			end

			if sharedState.States.ControlCharacter == controlCharacter then
				sharedState.States.ControlCharacter = nil
				featureState.ControllingSomeone = false
			end
		end

		api.ControlCharacter = function(arg)
			if sharedState.States.ControlCharacter then
				api.StopControlCharacter()
				return
			end
			local value22, value23, value24 = api.Char()
			if not (value22 and value23 and value24 and value24.Health > 0) then
				return
			end

			if arg and not arg:FindFirstChildWhichIsA("Humanoid") then
				arg = arg:FindFirstAncestorOfClass("Model")
			end

			if not arg or arg == value22 then
				return
			end
			local humanoidRootPart = arg and arg:FindFirstChild("HumanoidRootPart")
			local humanoid = arg and arg:FindFirstChildWhichIsA("Humanoid")
			if not (humanoidRootPart and humanoid and humanoid.Health > 0) then
				return
			end

			local controlCharacter = {
				Active = true,
				Cleaned = false,
				Character = arg,
				Root = humanoidRootPart,
				Humanoid = humanoid,
				LocalRoot = value23,
				LocalHumanoid = value24,
				ReturnCFrame = value23.CFrame,
				CameraSubject = currentCamera.CameraSubject,
				AutoRotate = humanoid.AutoRotate,
				Parts = {},
			}

			sharedState.States.ControlCharacter = controlCharacter
			featureState.ControllingSomeone = true
			if not api.SNO(humanoidRootPart) or not controlCharacter.Active or sharedState.States.ControlCharacter ~= controlCharacter then
				api.StopControlCharacter(controlCharacter)
				return
			end

			local function func21(arg2, arg3)
				for _, value25 in arg2:QueryDescendants("BasePart") do
					controlCharacter.Parts[value25] = { CanCollide = value25.CanCollide, CanQuery = value25.CanQuery }
					value25.CanCollide = false

					if arg3 then
						value25.CanQuery = false
					end
				end
			end

			func21(value22, false)
			func21(arg, true)
			humanoid.AutoRotate = false
			currentCamera.CameraSubject = humanoid

			controlCharacter.JumpConnection = UserInputService.JumpRequest:Connect(function()
				if controlCharacter.Active and humanoid.Parent then
					humanoid.Jump = true
				end
			end)

			local ok, result = pcall(function()
				while true do
					if controlCharacter.Active and not unloaded and sharedState.States.ControlCharacter == controlCharacter and arg.Parent and humanoidRootPart.Parent and humanoid.Health > 0 and value22.Parent and value23.Parent and value24.Health > 0 then
						if not (not api.IsPartOwner(humanoidRootPart) and not api.SNO(humanoidRootPart, 0.2)) then
							currentCamera.CameraSubject = humanoid
							humanoid.Sit = false
							local lookVector = currentCamera.CFrame.LookVector
							local vector = Vector3.new(lookVector.X, 0, lookVector.Z)

							if vector.Magnitude > 0.001 then
								humanoidRootPart.CFrame = CFrame.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + vector.Unit)
							end

							value23.CFrame = humanoidRootPart.CFrame * CFrame.new(0, -10, 0)
							local moveDirection = value24.MoveDirection
							local value25 = humanoid
							local move = value25.Move

							if moveDirection.Magnitude > 1 then
								moveDirection = moveDirection.Unit
							end

							move(value25, moveDirection, false)
							RunService.Heartbeat:Wait()
							continue
						end
					end

					break
				end
			end)

			api.StopControlCharacter(controlCharacter)

			if not ok then
				warn(result)
			end
		end

		do
			local value22 = nil
			local bodyPosition = nil
			local bodyGyro = nil

			local function func21()
				if bodyPosition then
					bodyPosition:Destroy()
					bodyPosition = nil
				end

				if bodyGyro then
					bodyGyro:Destroy()
					bodyGyro = nil
				end

				value22 = nil
			end

			blobApi = {
				GetBlobmanComponents = function()
					if not parent then
						return
					end
					local blobmanSeatAndOwnerScript = parent:FindFirstChild("BlobmanSeatAndOwnerScript")
					local rightDetector = parent:FindFirstChild("RightDetector")
					local leftDetector = parent:FindFirstChild("LeftDetector")

					return {
						Blobman = parent,
						BSAOS = blobmanSeatAndOwnerScript,
						CreatureGrab = blobmanSeatAndOwnerScript and blobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab"),
						CreatureDrop = blobmanSeatAndOwnerScript and blobmanSeatAndOwnerScript:FindFirstChild("CreatureDrop"),
						CreatureRelease = blobmanSeatAndOwnerScript and blobmanSeatAndOwnerScript:FindFirstChild("CreatureRelease"),
						RightDetector = rightDetector,
						RightWeld = rightDetector and rightDetector:FindFirstChild("RightWeld"),
						RightOri = rightDetector and rightDetector:FindFirstChild("RightAlignOrientation"),
						LeftDetector = leftDetector,
						LeftWeld = leftDetector and leftDetector:FindFirstChild("LeftWeld"),
						LeftOri = leftDetector and leftDetector:FindFirstChild("LeftAlignOrientation"),
					}
				end,
				UpdateFreeze = function()
					local humanoidRootPart = parent and parent:FindFirstChild("HumanoidRootPart")

					if humanoidRootPart ~= value22 then
						func21()
						if not humanoidRootPart then
							return
						end
						value22 = humanoidRootPart
						bodyPosition = Instance.new("BodyPosition", humanoidRootPart)
						local value23 = bodyPosition
						local value24 = bodyPosition
						local value25 = bodyPosition
						local position = humanoidRootPart.Position
						bodyPosition.Name = "FreezeBP"
						value23.Position = position
						value24.MaxForce = Vector3.one * math.huge
						value25.D = 500
						bodyGyro = Instance.new("BodyGyro", humanoidRootPart)
						local value26 = bodyGyro
						local value27 = bodyGyro
						local value28 = bodyGyro
						local cFrame2 = humanoidRootPart.CFrame
						bodyGyro.Name = "FreezeBG"
						value26.CFrame = cFrame2
						value27.MaxTorque = Vector3.one * math.huge
						value28.D = 500
					end

					api.ResetVelocity(humanoidRootPart)
				end,
				SetFrozen = function(freezeBlobman)
					featureState.FreezeBlobman = freezeBlobman
					api.SetRuntimeConnection("FreezeBlobman", RunService.Heartbeat, freezeBlobman, blobApi.UpdateFreeze)

					if not freezeBlobman then
						func21()
					end
				end,
			}
		end

		blobApi.Sit = function()
			local value22, value23, value24 = api.Char()
			local state12 = value24 and value24.Health > 0 and value23

			if state12 then
				state12 = not (parent or value24.Sit and value24.SeatPart or featureState.GucciAntiGrab)
			end

			if not state12 then
				return
			end
			local creatureBlobman = toysFolder:FindFirstChild("CreatureBlobman")
			local vehicleSeat = creatureBlobman and creatureBlobman:FindFirstChild("VehicleSeat")
			local state13 = vehicleSeat and (vehicleSeat.Occupant == nil or vehicleSeat.Occupant == value24)

			if vehicleSeat and not state13 then
				api.DestroyToy(creatureBlobman)
			end

			if not (state13 and creatureBlobman) then
				creatureBlobman = api.SpawnToy("CreatureBlobman")
			end

			if not (state13 and vehicleSeat) then
				vehicleSeat = creatureBlobman and creatureBlobman:WaitForChild("VehicleSeat", 0.5)
			end

			if not vehicleSeat then
				api.DestroyToy(creatureBlobman)
				return
			end
			local cFrame2 = value23.CFrame
			local now3 = tick()

			while true do
				vehicleSeat:Sit(value24)
				task.wait()
				if not (parent or tick() - now3 > 1) then
					continue
				end
				break
			end

			if parent then
				api.Teleport(value23, cFrame2)
			end
		end

		blobApi.Grab = function(arg, arg2)
			if not parent then
				return
			end
			local value22 = blobApi.GetBlobmanComponents()
			if not (value22.CreatureGrab and value22.RightWeld) then
				return
			end
			local value23, value24, value25 = api.Char()
			if not (value24 and value25 and value25.Health > 0) or not parent then
				return
			end
			local value26, value27, value28 = api.Char(arg)
			local rootAttachment = value27 and value27:FindFirstChild("RootAttachment")
			if not (rootAttachment and value28 and value28.Health > 0) or not parent then
				return
			end
			local now3 = tick()

			if api.GetMagnitude(value24, value27) > 40 then
				local cFrame2 = value24.CFrame
				currentCamera.CameraType = Enum.CameraType.Scriptable

				while true do
					local state12 = parent and value27 and value27.Parent and value25.Health > 0 and value28.Health > 0 and rootAttachment and value22.RightWeld.Attachment0 ~= rootAttachment

					if state12 then
						state12 = tick() - now3 < (arg2 or 0.7)
					end

					if state12 then
						api.Teleport(value24, api.PredictCFrame(value27) - Vector3.new(0, 15, 0))
						task.wait()
						value22.CreatureGrab:FireServer(nil, value27, value22.RightWeld)
						continue
					end

					break
				end

				api.Teleport(value24, cFrame2, CFrame.new(0, 5, 0))
				currentCamera.CameraType = Enum.CameraType.Custom
			else
				value22.CreatureGrab:FireServer(nil, value27, value22.RightWeld)
				task.wait(0.1)
			end

			if value22.RightWeld and value22.RightWeld.Attachment0 == rootAttachment then
				return true
			end
		end

		blobApi.Release = function(arg, arg2)
			if not parent then
				return
			end
			local value22 = blobApi.GetBlobmanComponents()
			if not (value22.CreatureGrab and value22.CreatureRelease and value22.RightWeld) then
				return
			end
			local value23, value24, value25 = api.Char()
			if not (value24 and value25 and value25.Health > 0) or not parent then
				return
			end
			local value26, value27, value28 = api.Char(arg)
			if not (value27 and value28 and value28.Health > 0) or not parent then
				return
			end

			if api.IsNetworkOwner(value27) then
				return true
			end
			local now3 = tick()
			local state12 = api.GetMagnitude(value24, value27) >= 40
			if state12 and sharedState.States.Owning then
				return
			end
			value22.RightWeld.Enabled = false
			local cframe = CFrame.new()
			local cframe2 = CFrame.new()
			local connection = nil
			sharedState.States.Owning = true

			local function func21()
				cframe = value24.CFrame
				cframe2 = value24.CFrame

				RunService:BindToRenderStep("ClientVision", Enum.RenderPriority.Camera.Value - 1, function()
					value24.CFrame = cframe
				end)

				connection = RunService.Heartbeat:Connect(function()
					cframe = value24.CFrame
					value24.CFrame = cframe2
				end)
			end

			local function func22()
				RunService:UnbindFromRenderStep("ClientVision")

				if connection then
					connection:Disconnect()
					connection = nil
				end

				if value24 then
					value24.CFrame = cframe
				end
			end

			if api.GetMagnitude(workspace.SpawnLocation, value27) < 15000 then
				pcall(function()
					if state12 then
						func21()
					end

					while true do
						local state13 = parent and value27 and value27.Parent and value25.Health > 0 and value28.Health > 0 and not api.IsNetworkOwner(value27)

						if state13 then
							state13 = tick() - now3 < (arg2 or 0.7)
						end

						if state13 then
							local value29 = api.PredictCFrame(value27)
							value22.RightWeld.Enabled = false

							if state12 then
								cframe2 = value29 - Vector3.new(0, 15, 0)
							end

							task.wait(0.011111111111111112)
							value22.CreatureGrab:FireServer(nil, value27, value22.RightWeld)
							task.wait(0.011111111111111112)
							value22.CreatureRelease:FireServer(value22.RightWeld)
							continue
						end

						break
					end
				end)

				if state12 then
					pcall(func22)
				end
			end

			task.delay(0.1, function()
				value22.RightWeld.Attachment0 = nil
				value22.RightWeld.Enabled = true
			end)

			sharedState.States.Owning = false
			task.wait()
			if value27 and api.IsNetworkOwner(value27) then
				return true
			end
		end

		blobApi.KickServerCooldowns = setmetatable({}, { __mode = "k" })

		blobApi.KickTargets = function(arg, arg2)
			local value22 = blobApi.GetBlobmanComponents()
			local value23, value24, value25 = api.Char()
			if not (value22 and value22.CreatureGrab and value22.CreatureDrop and value22.RightWeld and value24 and value25 and value25.Health > 0) then
				return
			end
			local table16 = {}
			local table17 = {}
			value22.CreatureDrop:FireServer(value22.RightWeld)

			for _, value26 in ipairs(arg) do
				local state12

				if arg2 then
					state12 = os.clock() - (blobApi.KickServerCooldowns[value26] or -math.huge) < 7
				else
					state12 = arg2
				end

				if not state12 then
					local value27, value28, value29 = api.Char(value26)
					local state13 = value26 ~= localPlayer and not api.IsProtectedPlayer(value26, arg2) and value28 and value29 and value29.Health > 0

					if state13 then
						state13 = not (value28.AssemblyRootPart or value28).Massless
					end

					if state13 and not value29.SeatPart and blobApi.Release(value26) then
						table16[#table16 + 1] = { Character = value27, Root = value28 }

						if arg2 then
							blobApi.KickServerCooldowns[value26] = os.clock()
						end
					end
				end
			end

			if #table16 == 0 then
				return false
			end
			value22.RightWeld.Enabled = false

			for i, value26 in ipairs(table16) do
				local cFrame2 = value24.CFrame * CFrame.Angles(0, i / #table16 * 3.1415926535897931 * 2, 0) * CFrame.new(0, 5, -20)
				value26.CFrame = cFrame2
				api.Teleport(value26.Root, cFrame2)
				local value27, value28 = api.CreateAlign(value26.Root, true)
				local position = cFrame2.Position
				local cFrame3 = cFrame2 - cFrame2.Position
				value27.Position = position
				value28.CFrame = cFrame3
				local num36 = #table17 + 1
				local num37 = #table17 + 2
				table17[num36] = value27
				table17[num37] = value28
			end

			task.wait(0.35)

			for _, value26 in ipairs(table16) do
				if value26.Root.Parent then
					api.Grab(value26.Root)
					api.RNO(value26.Root)
					value22.CreatureGrab:FireServer(nil, value26.Root, value22.RightWeld)

					if featureState.DeleteShurInBlobK then
						task.spawn(api.RemoveSticky, value26.Character)
					end

					task.wait()
				end
			end

			value22.CreatureGrab:FireServer(nil, value24, value22.RightWeld)

			local function func21()
				if value22.RightWeld.Parent then
					local rightWeld = value22.RightWeld
					value22.RightWeld.Attachment0 = nil
					rightWeld.Enabled = true
				end

				for _, value26 in ipairs(table17) do
					if value26.Parent then
						value26:Destroy()
					end
				end
			end

			local num36 = os.clock() + 2

			while true do
				for _, value26 in ipairs(table16) do
					if value26.Root.Parent then
						value26.Root.CFrame = value26.CFrame
						api.ResetVelocity(value26.Root)
					end
				end

				RunService.Heartbeat:Wait()
				if not (num36 <= os.clock()) then
					continue
				end
				break
			end

			func21()
			return true
		end

		blobApi.Kick = function(arg)
			return blobApi.KickTargets({ arg })
		end

		blobApi.KickServer = function()
			return blobApi.KickTargets(api.GetTargets(true, sharedState.SelectedPlayersBlob), true)
		end

		blobApi.Bring = function(arg)
			if not parent then
				return
			end
			local value22, value23, value24 = api.Char()
			if not (value23 and value24 and value24.Health > 0) then
				return
			end
			local value25, value26, value27 = api.Char(arg)
			if not (value26 and value27 and value27.Health > 0) then
				return
			end

			if blobApi.Release(arg) then
				return api.BringPlayer(arg)
			end
		end

		blobApi.Kill = function(arg)
			if not parent then
				return
			end
			local value22, value23, value24 = api.Char()
			if not (value23 and value24 and value24.Health > 0) then
				return
			end
			local value25, value26, value27 = api.Char(arg)
			if not (value26 and value27 and value27.Health > 0) then
				return
			end

			if not (value27.Sit and value27.SeatPart) and blobApi.Release(arg) then
				value27.BreakJointsOnDeath = false
				value27:ChangeState(Enum.HumanoidStateType.Dead)
				task.wait()
				return true
			end

			if value27.Sit and value27.SeatPart and blobApi.Bring(arg) then
				api.Kill(arg)
				return true
			end
		end

		blobApi.RemoveGucci = function(arg)
			if not parent then
				return
			end
			local value22, value23, value24 = api.Char()
			if not (value23 and value24 and value24.Health > 0) then
				return
			end
			local value25, value26, value27 = api.Char(arg)
			local state12 = value26 and value27 and value27.Health > 0

			if state12 then
				state12 = not (value27.Sit and value27.SeatPart)
			end

			if not state12 then
				return
			end

			if blobApi.Release(arg) then
				value27.Sit = true

				task.delay(0.1, function()
					value27.Sit = false
				end)
			end
		end

		blobApi.Lock = function(arg)
			if not parent then
				return
			end
			local value22 = blobApi.GetBlobmanComponents()
			if not value22.RightWeld then
				return
			end
			local value23, value24, value25 = api.Char()
			if not (value24 and value25 and value25.Health > 0) then
				return
			end
			local value26, value27, value28 = api.Char(arg)
			if not (value27 and value28 and value28.Health > 0) then
				return
			end

			if blobApi.Grab(arg) then
				value22.RightWeld.Attachment0 = nil
				task.wait(0.45)
				value25.Sit = false
				task.wait(0.45)
				value22.RightWeld.Attachment0 = value27.RootAttachment
			end
		end

		local followingHumanoids = {}

		blobApi.JumpFollow = function()
			for _, humanoid in followingHumanoids do
				if humanoid.Parent then
					humanoid.Jump = true
				end
			end
		end

		blobApi.Follow = function(arg)
			if not parent then
				return
			end
			local value22, value23, value24 = api.Char()
			if not (value23 and value24 and value24.Health > 0) then
				return
			end
			local value25, value26, value27 = api.Char(arg)
			if not (value26 and value27 and value27.Health > 0) then
				return
			end

			if blobApi.Release(arg) then
				task.spawn(function()
					followingHumanoids[arg] = value27

					while value23.Parent and value24.Health > 0 and value27.Parent and value27.Health > 0 and api.IsNetworkOwner(value26) do
						if api.GetMagnitude(value26, value23) > 50 then
							api.Teleport(value26, value23, CFrame.new(0, 10, 0))
						end

						value27.WalkToPoint = value23.Position

						if toggles.BlobFollowLoopJump and toggles.BlobFollowLoopJump.Value then
							value27.Jump = true
						end

						local blobFollowWalkSpeed = configValues.BlobFollowWalkSpeed

						if blobFollowWalkSpeed and value27.WalkSpeed ~= blobFollowWalkSpeed then
							value27.WalkSpeed = blobFollowWalkSpeed
						end

						local blobFollowJumpPower = configValues.BlobFollowJumpPower

						if blobFollowJumpPower and value27.JumpPower ~= blobFollowJumpPower then
							value27.JumpPower = blobFollowJumpPower
						end

						local blobFollowHipHeight = configValues.BlobFollowHipHeight

						if blobFollowHipHeight and blobFollowHipHeight > 0 and value27.HipHeight ~= blobFollowHipHeight then
							value27.HipHeight = blobFollowHipHeight
						end

						task.wait()
					end

					followingHumanoids[arg] = nil
				end)
			end
		end

		blobApi.LoopKick = function(arg)
			if not parent then
				return
			end
			local value22, value23, value24 = api.Char()
			if not (value23 and value24 and value24.SeatPart) then
				return
			end
			local value25, value26, value27 = api.Char(arg)
			local rootAttachment = value26 and value26:FindFirstChild("RootAttachment")
			local state12 = value26 and value27 and value27.Health > 0

			if state12 then
				state12 = not (value26.AssemblyRootPart or value26).Massless
			end

			if not (state12 and rootAttachment) then
				return
			end
			local firePlayerPart = value26:FindFirstChild("FirePlayerPart")
			local weldConstraint = firePlayerPart and firePlayerPart:FindFirstChild("WeldConstraint")
			if not (firePlayerPart and weldConstraint and weldConstraint.Enabled) then
				return
			end
			local value28 = blobApi.GetBlobmanComponents()
			if not (value28.CreatureGrab and value28.CreatureDrop and value28.CreatureRelease and value28.RightWeld and value28.RightOri) then
				return
			end
			value28.RightWeld.Enabled = false
			value28.RightOri.Enabled = false

			if api.SNO(value26) or blobApi.Release(arg) then
				value27.Sit = true

				task.delay(0.5, function()
					value27.Sit = false
				end)

				local num36 = value23.CFrame * CFrame.new(options.BlobKickX.Value, options.BlobKickY.Value, options.BlobKickZ.Value)
				api.Teleport(value26, num36)
				local value29, value30 = api.CreateAlign(value26, true)
				value29.Position = num36.Position

				task.delay(0.2, function()
					api.Grab(value26)
					api.RNO(value26)
				end)

				value28.CreatureDrop:FireServer(value28.RightWeld)
				value28.CreatureDrop:FireServer(value28.LeftWeld)
				task.wait(0.06)
				rootAttachment.Parent = value25

				while arg.Parent and value26.Parent and value27.Parent and value27.Health > 0 and parent and parent.Parent and sharedState.SelectedPlayersBlob[arg] and featureState.LoopApplyMethod and configValues.BlobMethod == "Kick" and api.GetMagnitude(value23, value26) <= 41 and not value27.SeatPart and value24.Sit do
					task.spawn(function()
						value27.RequiresNeck = false
						api.ToggleMotor6D(value25, false, true)
						api.RepositionLimbs(value25)
					end)

					task.spawn(api.ToggleCollisions, value25, false)
					value28.RightOri.Enabled = false
					value28.RightWeld.Enabled = false
					value28.RightOri.Attachment0 = nil
					value28.RightWeld.Attachment0 = nil
					value29.Position = (value23.CFrame * CFrame.new(options.BlobKickX.Value, options.BlobKickY.Value, options.BlobKickZ.Value)).Position
					api.ResetVelocity(value26)

					if featureState.DeleteShurInBlobK then
						task.spawn(api.RemoveSticky, value25)
					end

					if configValues.BKMethod == 1 then
						value28.CreatureGrab:FireServer(nil, value26, value28.RightWeld)
						task.wait()
						value28.CreatureDrop:FireServer(value28.RightWeld)
						task.wait()

						if featureState.NetworkOwnerInKick then
							api.Grab(value26)
							api.RNO(value26)
						end
					else
						value28.CreatureGrab:FireServer(nil, value26, value28.RightWeld)
						task.wait()
						value28.CreatureRelease:FireServer(value28.RightWeld)
						api.Grab(value26)
						task.spawn(api.Ragdoll, value25)

						if weldConstraint.Enabled then
							api.RNO(value26)
						end

						task.wait()
					end
				end

				rootAttachment.Parent = value26
				task.spawn(api.ToggleMotor6D, value25, true)
				task.spawn(api.ToggleCollisions, value25, true)
				value30:Destroy()
				value29:Destroy()
			end
		end

		blobApi.LoopLock = function(arg, arg2)
			if not parent then
				return
			end
			local value22, value23 = api.Char()
			local value24, value25, value26 = api.Char(arg)
			if not value26 or value26.Health == 0 or not value25 then
				return false
			end
			local blobmanSeatAndOwnerScript = parent.BlobmanSeatAndOwnerScript
			local creatureGrab = blobmanSeatAndOwnerScript.CreatureGrab
			local creatureRelease = blobmanSeatAndOwnerScript.CreatureRelease
			local leftWeld = parent.LeftDetector.LeftWeld

			if (not value25.Massless or value26.Sit and value26.SeatPart) and blobApi.Release(arg) then
				api.Teleport(value25, value23, CFrame.new(0, 0, -5))
				local bodyPosition = Instance.new("BodyPosition")
				bodyPosition.Name = "BlobLockBP"
				bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
				bodyPosition.D = 250
				bodyPosition.Position = value23.Position + Vector3.new(options.BlobKickX.Value, options.BlobKickY.Value, options.BlobKickZ.Value)
				bodyPosition.Parent = value25
				api.ResetVelocity(value25)
				leftWeld.Enabled = false

				while arg.Parent and value25.Parent and value26.Health ~= 0 and featureState[arg2] and parent and configValues.BlobMethod == "Lock" and api.GetMagnitude(value23, value25) < 45 do
					bodyPosition.Position = (value23.CFrame * CFrame.new(0, 0, -5)).Position
					api.ResetVelocity(value25)
					creatureGrab:FireServer(nil, value25, leftWeld)
					task.wait()
					creatureRelease:FireServer(leftWeld)
					task.wait()
				end

				bodyPosition:Destroy()

				if leftWeld then
					leftWeld.Enabled = true
				end
			end
		end

		api.NormalizeServerHopServer = function(arg)
			if typeof(arg) ~= "table" then
				return
			end
			local id = arg.Id or arg.id
			local num = tonumber(arg.Playing or arg.playing)
			local num2 = tonumber(arg.MaxPlayers or arg.maxPlayers)
			if type(id) ~= "string" or not num or not num2 or num2 <= 0 then
				return
			end

			return {
				Id = id,
				Playing = math.max(0, num),
				MaxPlayers = num2,
				Ping = tonumber(arg.Ping or arg.ping),
				FPS = tonumber(arg.FPS or arg.fps),
			}
		end

		api.IsServerHopCandidate = function(arg, arg2)
			if arg.Id == jobId or sharedState.ServerHop.Rejected[arg.Id] then
				return false
			end

			if arg2 and not arg2[arg.Id] then
				return false
			end
			local num36 = math.min(configValues.ServerHopMinPlayers, configValues.ServerHopMaxPlayers)
			local num37 = math.max(configValues.ServerHopMinPlayers, configValues.ServerHopMaxPlayers)
			if arg.Playing < num36 or arg.Playing > num37 then
				return false
			end

			if not featureState.ServerHopIncludeFull and arg.Playing >= arg.MaxPlayers then
				return false
			end
			return true
		end

		api.LoadServerHopCache = function()
			if not readfile then
				return {}, nil, false, {}
			end

			if isfile and not isfile(sharedState.ServerHop.CachePath) then
				return {}, nil, false, {}
			end

			local ok, result = pcall(function()
				return HttpService:JSONDecode(readfile(sharedState.ServerHop.CachePath))
			end)

			if not ok or typeof(result) ~= "table" or result.PlaceId ~= placeId or result.Schema ~= 4 then
				return {}, nil, false, {}
			end
			local table16 = {}
			local table17 = {}
			local value22 = ipairs
			local servers = result.Servers or {}

			for _, server in value22(servers) do
				local value23 = api.NormalizeServerHopServer(server)

				if value23 and value23.Id ~= jobId then
					table16[#table16 + 1] = value23
				end
			end

			local value23 = pairs
			local regions = result.Regions or {}

			for k, region in value23(regions) do
				if type(k) == "string" and typeof(region) == "table" then
					table17[k] = {}

					for k2, value24 in pairs(region) do
						if type(k2) == "string" and value24 == true then
							table17[k][k2] = true
						end
					end
				end
			end

			local num36 = tonumber(result.CachedAt) or 0
			local num37 = os.time() - num36
			return table16, num36, num37 >= 0 and num37 <= 120, table17
		end

		api.SaveServerHopCache = function(arg, arg2)
			sharedState.ServerHop.LastCacheError = nil
			if not writefile then
				sharedState.ServerHop.LastCacheError = "writefile is unavailable"
				return false
			end

			local ok, result = pcall(function()
				writefile(sharedState.ServerHop.CachePath, HttpService:JSONEncode({
					Schema = 4,
					PlaceId = placeId,
					CachedAt = arg2 or os.time(),
					Servers = arg,
					Regions = sharedState.ServerHop.CachedRegions,
				}))
			end)

			if not ok then
				sharedState.ServerHop.LastCacheError = tostring(result)
			end

			return ok
		end

		api.FetchServerHopPage = function(arg, arg2, arg3)
			local text5 = arg3 or "Roblox"
			local ok, result = pcall(game.HttpGet, game, arg, true)
			if not ok then
				return nil, tostring(result)
			end

			if type(result) ~= "string" or result == "" then
				return nil, text5 .. " returned an empty response"
			end
			local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, result)
			if not ok2 or typeof(result2) ~= "table" then
				return nil, text5 .. " returned an invalid JSON response"
			end

			if arg2 and typeof(result2[arg2]) ~= "table" then
				local errors = result2.errors and result2.errors[1]
				local text6

				if errors then
					text6 = tostring(errors.message)
				else
					text6 = text5 .. " returned no server data"
				end

				return nil, text6
			end

			return result2
		end

		api.GetServerHopContinent = function(arg)
			if type(arg) ~= "string" then
				return
			end
			local text5 = " " .. arg:upper() .. " "

			for _, regionName in ipairs(sharedState.ServerHop.RegionNames) do
				local value22 = sharedState.ServerHop.ContinentCountries[regionName]
				if value22 and value22:find(text5, 1, true) then
					return regionName
				end
			end
		end

		api.RefreshServerHopRegions = function()
			local list, value22 = api.FetchServerHopPage("https://apis.rovalra.com/v1/datacenters/list", nil, "RoValra")
			if not list then
				return false, value22
			end
			local serverHop = sharedState.ServerHop
			local regionNames = sharedState.ServerHop.RegionNames
			local table16 = {}
			local regions = {}

			for i = 2, #regionNames do
				regions[regionNames[i]] = {}
			end

			for _, value23 in ipairs(list) do
				local location = value23.location
				local country = location and location.country
				local city = location and location.city
				local text5

				if type(country) == "string" then
					text5 = country:upper()
				else
					text5 = nil
				end

				local text6 = text5 and city and text5 .. "\0" .. city
				local value24 = api.GetServerHopContinent(text5)

				if value23.inactive ~= true and text6 and value24 and not table16[text6] then
					table16[text6] = true

					regions[value24][#regions[value24] + 1] = {
						Country = text5,
						City = city,
						Latitude = tonumber(location.latLong and location.latLong[1]),
						Longitude = tonumber(location.latLong and location.latLong[2]),
					}
				end
			end

			if not next(table16) then
				return false, "RoValra returned no active datacenters"
			end
			serverHop.Regions = regions
			serverHop.AutomaticCountry = nil
			serverHop.PlayerCoordinates = nil
			table.clear(serverHop.ResolvedRegions)
			return true
		end

		api.GetServerHopPlayerCoordinates = function()
			local serverHop = sharedState.ServerHop
			local LocalizationService = game:GetService("LocalizationService")
			local ok, result = pcall(LocalizationService.GetCountryRegionForPlayerAsync, LocalizationService, localPlayer)
			if not ok or type(result) ~= "string" or result == "" then
				return
			end
			local automaticCountry = result:upper()
			if serverHop.AutomaticCountry == automaticCountry then
				local playerCoordinates = serverHop.PlayerCoordinates
				return playerCoordinates and playerCoordinates.X, playerCoordinates and playerCoordinates.Y, automaticCountry
			end
			local match = nil
			local value22 = nil

			for _, value23 in ipairs({
				"https://cdn.jsdelivr.net/gh/google/dspl@master/samples/google/canonical/countries.csv",
				"https://raw.githubusercontent.com/google/dspl/master/samples/google/canonical/countries.csv",
			}) do
				local ok2, result2 = pcall(game.HttpGet, game, value23, true)

				if ok2 and type(result2) == "string" then
					match, value22 = result2:match("\n" .. automaticCountry .. ",([%d%.%-]+),([%d%.%-]+),")
					if not match then
						continue
					end
				else
					continue
				end

				break
			end

			local num = tonumber(match)
			local num2 = tonumber(value22)
			local value23 = serverHop.CountryCoordinates[automaticCountry]

			if not num and value23 then
				num = value23.X
				num2 = value23.Y
			end

			serverHop.AutomaticCountry = automaticCountry
			local vector2

			if num and num2 then
				vector2 = Vector2.new(num, num2)
			else
				vector2 = nil
			end

			serverHop.PlayerCoordinates = vector2
			table.clear(serverHop.ResolvedRegions)
			return num, num2, automaticCountry
		end

		api.GetServerHopRegions = function()
			local serverHop = sharedState.ServerHop
			local serverHopRegion = configValues.ServerHopRegion

			if not next(serverHop.Regions) then
				local value22, value23 = api.RefreshServerHopRegions()
				if not value22 then
					return nil, value23
				end
			end

			if serverHopRegion ~= "Automatic" and not serverHop.Regions[serverHopRegion] then
				configValues.ServerHopRegion = "Automatic"
				serverHopRegion = "Automatic"

				if options.ServerHopRegion then
					options.ServerHopRegion:SetValue("Automatic")
				end
			end

			local value22, value23, value24 = api.GetServerHopPlayerCoordinates()
			local text5 = value24 and value24 .. "\0" .. serverHopRegion
			if text5 and serverHop.ResolvedRegions[text5] then
				return serverHop.ResolvedRegions[text5]
			end
			local value25 = value22 and math.rad(value22)

			local function func21(arg)
				if not (value25 and arg.Latitude and arg.Longitude) then
					return math.huge
				end
				local value26 = math.rad(arg.Latitude - value22)
				local value27 = math.rad(arg.Longitude - value23)
				local value28 = math.sin(value26 / 2)
				local value29 = math.sin(value27 / 2)
				return value28 * value28 + math.cos(value25) * math.cos(math.rad(arg.Latitude)) * value29 * value29
			end

			if serverHopRegion == "Automatic" then
				serverHopRegion = api.GetServerHopContinent(value24)

				if not serverHopRegion and value22 then
					local huge = math.huge

					for i = 2, #serverHop.RegionNames do
						local value26 = serverHop.RegionNames[i]
						local value27 = ipairs
						local table16 = serverHop.Regions[value26] or {}

						for _, value28 in value27(table16) do
							local value29 = func21(value28)

							if value29 < huge then
								huge = value29
								serverHopRegion = value26
							end
						end
					end
				end
			end

			local value26 = serverHop.Regions[serverHopRegion]
			if not value26 or #value26 == 0 then
				return
			end
			local value27 = table.clone(value26)

			table.sort(value27, function(arg, arg2)
				local value28 = func21(arg)
				local value29 = func21(arg2)

				if value28 == value29 then
					local state12 = arg.Country == value24
					if state12 ~= arg2.Country == value24 then
						return state12
					end
					return tostring(arg.City) < tostring(arg2.City)
				end

				return value28 < value29
			end)

			if text5 then
				serverHop.ResolvedRegions[text5] = value27
			end

			return value27
		end

		api.FetchServerHopRegionIds = function(arg)
			local text5 = "https://apis.rovalra.com/v1/servers/region?place_id=" .. placeId .. "&country=" .. HttpService:UrlEncode(arg.Country) .. "&cursor=0"

			if arg.City then
				text5 ..= "&city=" .. HttpService:UrlEncode(arg.City)
			end

			local value22, value23 = api.FetchServerHopPage(text5, "servers", "RoValra")
			if not value22 then
				return nil, value23
			end
			local table16 = {}

			for _, server in ipairs(value22.servers) do
				local serverId = server.server_id or server.id

				if type(serverId) == "string" and serverId ~= jobId then
					table16[serverId] = true
				end
			end

			return table16
		end

		api.FetchServerHopServersPage = function(arg, arg2)
			local num36 = math.min(configValues.ServerHopMinPlayers, configValues.ServerHopMaxPlayers)
			local text5

			if configValues.ServerHopSort == "Highest Players" or num36 >= Players.MaxPlayers / 2 then
				text5 = "Desc"
			else
				text5 = "Asc"
			end

			local text6 = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=" .. text5 .. "&limit=100&excludeFullGames=" .. tostring(not featureState.ServerHopIncludeFull)

			if type(arg) == "string" and arg ~= "" then
				text6 ..= "&cursor=" .. HttpService:UrlEncode(arg)
			end

			local value22, value23

			repeat
				if unloaded or arg2 ~= sharedState.ServerHop.Token then
					return
				end
				value22, value23 = api.FetchServerHopPage(text6, "data", "Roblox")
				local value24 = unloaded
				local state12

				if unloaded then
					state12 = value24
				else
					state12 = arg2 ~= sharedState.ServerHop.Token
				end

				if state12 then
					return
				end

				if not value22 and not unloaded then
					task.wait(0.25)
				end
			until value22 or unloaded or arg2 ~= sharedState.ServerHop.Token

			if unloaded or arg2 ~= sharedState.ServerHop.Token then
				return
			end

			if not value22 then
				sharedState.ServerHop.LastFetchError = value23
				return
			end
			local table16 = {}

			for _, value24 in ipairs(value22.data) do
				local value25 = api.NormalizeServerHopServer(value24)

				if value25 and value25.Id ~= jobId then
					table16[#table16 + 1] = value25
				end
			end

			return table16, value22.nextPageCursor
		end

		api.FilterServerHopServers = function(arg, arg2)
			local table16 = {}

			for _, value22 in ipairs(arg) do
				if api.IsServerHopCandidate(value22, arg2) then
					table16[#table16 + 1] = value22
				end
			end

			return table16
		end

		api.SelectServerHopServer = function(arg)
			if #arg == 0 then
				return
			end

			if configValues.ServerHopSort == "Closest Datacenter" or configValues.ServerHopSort == "Lowest Ping" or configValues.ServerHopSort == "Random" then
				return arg[math.random(1, #arg)]
			end

			table.sort(arg, function(arg2, arg3)
				local playing, playing2

				if configValues.ServerHopSort == "Lowest Players" then
					playing = arg2.Playing
					playing2 = arg3.Playing
				elseif configValues.ServerHopSort == "Highest Players" then
					playing = -arg2.Playing
					playing2 = -arg3.Playing
				elseif configValues.ServerHopSort == "Highest FPS" then
					playing = -(arg2.FPS or 0)
					playing2 = -(arg3.FPS or 0)
				else
					playing = arg2.Ping or math.huge
					playing2 = arg3.Ping or math.huge
				end

				if playing == playing2 then
					return arg2.Id < arg3.Id
				end
				return playing < playing2
			end)

			return arg[1]
		end

		api.UpdateServerHopButton = function()
			local serverHop = sharedState.ServerHop
			if unloaded or not serverHop.Button then
				return
			end
			local busy = serverHop.Busy or serverHop.Pending or serverHop.Retrying
			serverHop.Button.DoubleClick = not busy
			local button = serverHop.Button
			local setText = button.SetText
			local text5

			if busy then
				text5 = "Cancel Server Hop"
			else
				text5 = "Server-hop"
			end

			setText(button, text5)
		end

		api.CancelServerHop = function()
			local serverHop = sharedState.ServerHop
			local pending = serverHop.Pending
			serverHop.Token = serverHop.Token + 1
			serverHop.AutoToken = serverHop.AutoToken + 1
			serverHop.Busy = false
			serverHop.Pending = nil
			serverHop.Retrying = false
			serverHop.Cancelled = true

			if serverHop.Notification then
				serverHop.Notification:Destroy()
				serverHop.Notification = nil
			end

			api.UpdateServerHopButton()

			if not unloaded then
				if pending then
					notify("Server-hop retries cancelled. Roblox may still complete the teleport already requested.")
				end

				if featureState.AutoServerHop then
					api.ScheduleAutoServerHop()
				end
			end
		end

		api.ServerHop = function(arg, arg2)
			if unloaded then
				return false
			end

			if sharedState.ServerHop.Busy or sharedState.ServerHop.Pending or sharedState.ServerHop.Retrying then
				notify("A server-hop is already in progress.")
				return false
			end
			local serverHop = sharedState.ServerHop
			serverHop.Token = serverHop.Token + 1
			local token = sharedState.ServerHop.Token

			local function func21()
				return not unloaded and token == sharedState.ServerHop.Token
			end

			sharedState.ServerHop.Busy = true
			sharedState.ServerHop.Cancelled = false
			api.UpdateServerHopButton()

			local value22 = uiLib:Notify({
				Title = "Resonance",
				Description = "Attempting to serverhop..",
				Persist = true,
				SoundId = noticeSoundId,
				BigIcon = "rbxassetid://79685990879972",
				Volume = noticeVolume,
				IconColor = Color3.new(1, 1, 1),
			})

			if not func21() then
				value22:Destroy()
				return false
			end
			sharedState.ServerHop.Notification = value22

			local ok, result = pcall(function()
				local value23, value24 = api.GetServerHopRegions()
				if not func21() then
					return false
				end

				if not value23 then
					local value25 = notify
					local text5

					if value24 then
						text5 = " Error: " .. value24
					else
						text5 = ""
					end

					value25("Couldn't determine the server-hop region; server-hop cancelled." .. text5)
					return false
				end

				local table16, now3, value25, cachedRegions = api.LoadServerHopCache()
				if not func21() then
					return false
				end

				if not value25 then
					table16 = {}
				end

				local table17 = {}
				local value26 = nil
				local num36 = 0
				local num37 = 0
				local table18 = {}
				local table19 = {}
				local serverHop2 = sharedState.ServerHop

				if not value25 then
					cachedRegions = {}
				end

				serverHop2.CachedRegions = cachedRegions
				sharedState.ServerHop.LastFetchError = nil

				for _, value27 in ipairs(table16) do
					table19[value27.Id] = true
				end

				local function func22(arg3)
					for _, value27 in ipairs(value23) do
						if not func21() then
							return {}
						end
						local text5 = value27.Country .. "\0" .. tostring(value27.City or "")
						local value28 = sharedState.ServerHop.CachedRegions[text5]

						if not value28 then
							if num37 > 0 then
								task.wait(1)
							end

							if not func21() then
								return {}
							end
							local value29
							value28, value29 = api.FetchServerHopRegionIds(value27)
							value26 = value29
							if not func21() then
								return {}
							end
							num37 += 1
							if not value28 then
								return {}
							end
							sharedState.ServerHop.CachedRegions[text5] = value28
						end

						if not table18[text5] then
							table18[text5] = true
							num36 += 1
						end

						local value29 = api.FilterServerHopServers(arg3, value28)
						if #value29 > 0 then
							return value29
						end
					end

					return {}
				end

				if value25 and #api.FilterServerHopServers(table16) > 0 then
					table17 = func22(table16)
				end

				if #table17 == 0 and not value26 then
					table.clear(table16)
					table.clear(table19)
					local text5 = ""

					for i = 1, 10 do
						if i > 1 then
							task.wait(1)
						end

						if not func21() then
							return false
						end
						local value27, value28 = api.FetchServerHopServersPage(text5, token)
						if not func21() then
							return false
						end

						if not value27 then
							break
						end
						now3 = os.time()

						for _, value29 in ipairs(value27) do
							if not table19[value29.Id] then
								table19[value29.Id] = true
								table16[#table16 + 1] = value29
							end
						end

						if #api.FilterServerHopServers(value27) > 0 then
							table17 = func22(value27)
							if #table17 > 0 or value26 then
								break
							end
						end

						if type(value28) ~= "string" or value28 == "" then
							break
						end
						text5 = value28
					end
				end

				if not func21() then
					return false
				end

				if #table17 == 0 then
					if value26 then
						notify("Region search failed. Error: " .. value26)
					elseif sharedState.ServerHop.LastFetchError then
						notify("Roblox server search stopped. Error: " .. sharedState.ServerHop.LastFetchError)
					elseif #table16 == 0 then
						local value27 = notify
						local text5

						if sharedState.ServerHop.LastFetchError then
							text5 = " Error: " .. sharedState.ServerHop.LastFetchError
						else
							text5 = ""
						end

						value27("Roblox didn't return any public servers. Try again in a few seconds." .. text5)
					else
						local serverHopRegion = configValues.ServerHopRegion
						notify(("Checked %d servers across %d datacenters, but none matched %d-%d players in %s."):format(#table16, num36, math.min(configValues.ServerHopMinPlayers, configValues.ServerHopMaxPlayers), math.max(configValues.ServerHopMinPlayers, configValues.ServerHopMaxPlayers), serverHopRegion))
					end

					if now3 then
						api.SaveServerHopCache(table16, now3)
					end

					return false
				end

				local value27 = api.SelectServerHopServer(table17)

				for i = #table16, 1, -1 do
					if table16[i].Id == value27.Id then
						table.remove(table16, i)
						break
					end
				end

				local value28 = api.SaveServerHopCache(table16, now3)
				if not func21() then
					return false
				end

				if not value28 then
					notify("Server cache couldn't be saved: " .. tostring(sharedState.ServerHop.LastCacheError))
				end

				api.QueueTeleport(arg, arg2)
				if not func21() then
					return false
				end
				sharedState.ServerHop.Pending = { ServerId = value27.Id, AntiLag = arg, RestartScript = arg2 }
				local ok, result = pcall(TeleportService.TeleportToPlaceInstance, TeleportService, placeId, value27.Id, localPlayer)
				if not func21() then
					return false
				end

				if not ok then
					local text5 = tostring(result)
					if text5:lower():find("full", 1, true) then
						return api.RetryFullServerHop()
					end
					sharedState.ServerHop.Pending = nil
					notify("Server-hop failed: " .. text5)
				end

				return ok
			end)

			if not func21() then
				return false
			end
			sharedState.ServerHop.Busy = false
			value22:Destroy()
			sharedState.ServerHop.Notification = nil
			local state12 = not ok

			if state12 then
				sharedState.ServerHop.Pending = nil
			end

			api.UpdateServerHopButton()
			if state12 then
				notify("Server-hop failed: " .. tostring(result))
				return false
			end
			return result
		end

		api.RetryFullServerHop = function()
			local value22 = unloaded
			local cancelled

			if unloaded then
				cancelled = value22
			else
				cancelled = sharedState.ServerHop.Cancelled
			end

			if cancelled then
				return false
			end
			local pending = sharedState.ServerHop.Pending
			if not pending then
				return sharedState.ServerHop.Retrying == true
			end
			sharedState.ServerHop.Pending = nil
			sharedState.ServerHop.Rejected[pending.ServerId] = true
			sharedState.ServerHop.Busy = false
			sharedState.ServerHop.Retrying = true
			local token = sharedState.ServerHop.Token
			api.UpdateServerHopButton()
			notify("Server is full; trying another server in the selected region.")

			task.delay(1, function()
				if unloaded or token ~= sharedState.ServerHop.Token then
					return
				end
				sharedState.ServerHop.Retrying = false

				if not unloaded then
					api.ServerHop(pending.AntiLag, pending.RestartScript)
				end
			end)

			return true
		end

		api.ScheduleAutoServerHop = function(arg)
			local serverHop = sharedState.ServerHop
			serverHop.AutoToken = serverHop.AutoToken + 1
			local autoToken = sharedState.ServerHop.AutoToken
			local value22 = unloaded
			local state12

			if unloaded then
				state12 = value22
			else
				state12 = not featureState.AutoServerHop
			end

			if state12 then
				return
			end

			task.delay(arg or configValues.AutoServerHopTime, function()
				if unloaded or autoToken ~= sharedState.ServerHop.AutoToken or not featureState.AutoServerHop then
					return
				end

				if not api.ServerHop(featureState.RejoinWithAntiLag ~= false, featureState.RejoinWithScript) and autoToken == sharedState.ServerHop.AutoToken and featureState.AutoServerHop then
					api.ScheduleAutoServerHop(math.min(15, configValues.AutoServerHopTime))
				end
			end)
		end

		TeleportService.TeleportInitFailed:Connect(function(arg, arg2, arg3, arg4, arg5)
			if arg ~= localPlayer or unloaded then
				return
			end

			if sharedState.ServerHop.Cancelled or sharedState.ServerHop.Busy and not sharedState.ServerHop.Pending then
				return
			end

			if sharedState.ServerHop.Pending and arg5 and arg5.ServerInstanceId ~= "" and arg5.ServerInstanceId ~= sharedState.ServerHop.Pending.ServerId then
				return
			end
			local state12 = arg2 == Enum.TeleportResult.GameFull

			if not state12 then
				state12 = tostring(arg3):lower():find("full", 1, true)
			end

			if state12 then
				if api.RetryFullServerHop() then
					return
				end
			else
				sharedState.ServerHop.Pending = nil
			end

			api.UpdateServerHopButton()

			if featureState.AutoServerHop then
				api.ScheduleAutoServerHop(10)
			end
		end)

		api.CreatePlayerDropdown = function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
			if not arg or not arg3 then
				notify("Something went wrong, tell the owner about this notification.")
				return
			end
			local state12 = arg5 ~= false
			local state13 = arg4 ~= false
			local table16 = { Dropdown = nil, Values = arg3, Selected = {}, Index = arg2, Multi = state13 }

			local value22 = arg:AddDropdown(arg2 .. "Dropdown", {
				SpecialType = "Player",
				Default = nil,
				ExcludeLocalPlayer = true,
				Multi = state13,
				AllowNull = true,
				Searchable = true,
				Text = arg7 or "Targets",
				FormatListValue = api.FormatPlayer,
				FormatDisplayValue = api.FormatPlayer,
				EnablePlayerImages = true,
				Callback = function(arg8)
					table.clear(arg3)

					if state13 then
						for k, value22 in pairs(arg8) do
							if not api.IsProtectedPlayer(k) then
								arg3[k] = value22
							end
						end
					elseif arg8 and not api.IsProtectedPlayer(arg8) then
						arg3[arg8] = true
					end

					table.clear(table16.Selected)

					if state13 then
						for k, value22 in pairs(arg8) do
							if not api.IsProtectedPlayer(k) then
								table16.Selected[k] = value22
							end
						end
					elseif arg8 and not api.IsProtectedPlayer(arg8) then
						table16.Selected[arg8] = true
					end

					if arg6 then
						arg6(arg8)
					end
				end,
			})

			table16.Dropdown = value22
			table.insert(sharedState.PlayerDropdowns, table16)

			local function func21(arg8)
				if api.IsProtectedPlayer(arg8) then
					return notify("This player has Resonance immunity.")
				end

				if not state13 then
					value22:SetValue(arg8)
					local value23 = notify
					local text5 = ("Selected %* in %*!"):format(arg8.Name, arg2)
					value23(text5)
					return
				end

				local table17 = {}

				for k, value23 in pairs(value22.Value) do
					if k ~= arg8 then
						table17[k] = value23
					end
				end

				if not value22.Value[arg8] then
					table17[arg8] = true
					local value23 = notify
					local text5 = ("Selected %* in %*!"):format(arg8.Name, arg2)
					value23(text5)
				else
					local value23 = notify
					local text5 = ("Deselected %* in %*!"):format(arg8.Name, arg2)
					value23(text5)
				end

				value22:SetValue(table17)
			end

			if state12 then
				arg:AddLabel("Add To List"):AddKeyPicker(arg2 .. "DropdownST", {
					Text = "Add To List",
					Mode = "Press",
					NoUI = true,
					Callback = function()
						local target = mouse.Target
						if not target or not target.Parent then
							return
						end
						local value23 = Players:FindFirstChild(target.Parent.Name)
						if not value23 then
							return
						end
						func21(value23)
					end,
				})
			end

			return value22
		end

		api.GetTargets = function(arg, arg2)
			local table16 = {}

			if arg then
				for _, value22 in ipairs(sharedState.PlayerList) do
					if value22 ~= localPlayer and not api.IsProtectedPlayer(value22, true) then
						table.insert(table16, value22)
					end
				end
			else
				for k in pairs(arg2) do
					if k and k.Parent and not api.IsProtectedPlayer(k) then
						table.insert(table16, k)
					else
						arg2[k] = nil
					end
				end
			end

			return table16
		end

		api.RunPlayerMethod = function(arg, arg2, arg3, arg4, arg5)
			if not arg2 then
				return
			end

			if arg4 then
				methodQueue.Enqueue(arg, arg2, arg3, arg5)
				return
			end
			local ok, result = pcall(arg2, arg3)

			if not ok then
				warn(("[Resonance] %s failed: %s"):format(arg, tostring(result)))
			end
		end

		api.ProcessPlayer = function(arg, arg2, arg3, arg4, arg5)
			local function func21(arg6, arg7)
				api.RunPlayerMethod(arg6, arg7, arg, arg2, arg5)
			end

			if arg4 then
				local blobMethod = configValues.BlobMethod

				if blobMethod == "Bring" then
					func21("Blob_Bring", blobApi.Bring)
				elseif blobMethod == "Kill" then
					func21("Blob_Kill", blobApi.Kill)
				elseif blobMethod == "Follow" then
					func21("Blob_Follow", blobApi.Follow)
				elseif blobMethod == "Remove Gucci" then
					func21("Blob_RemoveGucci", blobApi.RemoveGucci)
				elseif blobMethod == "Lock" then
					local func22

					if arg2 then
						func22 = function(arg6)
							blobApi.LoopLock(arg6, arg5)
						end
					else
						func22 = blobApi.Lock
					end

					func21("Blob_Lock", func22)
				elseif blobMethod == "Kick" and not arg3 then
					local loopKick

					if arg2 then
						loopKick = blobApi.LoopKick
					else
						loopKick = blobApi.Kick
					end

					func21("Blob_Kick", loopKick)
				end

				return
			end

			local targetMethods = sharedState.TargetMethods
			local value22, value23 = api.Char(arg)

			if targetMethods["Remove Invisibility"] and value23 then
				value23.Massless = false
			end

			if targetMethods["Resolve Desync"] then
				func21("Resolve Desync", api.ResolveDesync)
			end

			if targetMethods.Bring then
				func21("Bring", api.BringPlayer)
			end

			local kick = targetMethods.Kick
			local state12

			if kick then
				local state13 = arg3 and configValues.KickServerMethod == "Void"

				if state13 then
					state12 = state13
				else
					state12 = not arg3 and not arg2
				end
			else
				state12 = kick
			end

			if state12 then
				func21("Kick", api.Void)
			end

			if targetMethods.Kill then
				func21("Kill", api.Kill)
			end

			if targetMethods.Void then
				func21("Void", api.Void)
			end

			if targetMethods["Remove Gucci"] then
				func21("Remove Gucci", api.RemoveGucci)
			end

			if targetMethods["Break Holdable"] then
				func21("Break Holdable", api.EatAntiInput)
			end

			if targetMethods["Delete Seatables"] then
				func21("Delete Seatables", api.DeleteSeatables)
			end
		end

		api.ProcessToyEffects = function(arg, arg2, arg3, arg4, arg5)
			local toyEffects = sharedState.ToyEffects

			if toyEffects.Oven then
				api.RunPlayerMethod("ToyEffect_Oven", api.MakeBlack, arg, arg2, arg5)
			end

			if toyEffects.Microwave then
				api.RunPlayerMethod("ToyEffect_Microwave", api.Microwave, arg, arg2, arg5)
			end

			if toyEffects.Banana then
				api.RunPlayerMethod("ToyEffect_Banana", api.BananaRagdoll, arg, arg2, arg5)
			end

			if toyEffects["Delete Limbs"] then
				api.RunPlayerMethod("ToyEffect_DeleteLimbs", function(arg6)
					api.BreakLimb(arg6, configValues.TargetedLimbTE)
				end, arg, arg2, arg5)
			end

			if toyEffects.Campfire then
				api.RunPlayerMethod("ToyEffect_Campfire", api.Campfire, arg, arg2, arg5)
			end

			if toyEffects.Fling then
				api.RunPlayerMethod("ToyEffect_Fling", api.Fling, arg, arg2, arg5)
			end

			if toyEffects["Ragdoll Kill"] then
				api.RunPlayerMethod("ToyEffect_RagdollKill", function(arg6)
					local value22, value23, value24 = api.Char(arg6)

					if value23 and value24 and value24.Health > 0 and api.SNO(value23) then
						api.Ragdoll(value22)
						api.Kill(arg6)
					end
				end, arg, arg2, arg5)
			end
		end

		api.KickServer = function(arg)
			local kickServerState = sharedState.KickServerState
			local table16 = {}
			if kickServerState.Running then
				return false
			end
			local now3 = os.clock()

			for _, value22 in ipairs(api.GetTargets(true, sharedState.SelectedPlayers)) do
				local value23, value24, value25 = api.Char(value22)
				local state12 = value24 and value25 and value25.Health > 0

				if state12 then
					state12 = not arg

					if not state12 then
						state12 = now3 - (sharedState.KickServerCooldowns[value22] or -math.huge) >= 15
					end
				end

				if state12 then
					table16[#table16 + 1] = value22
				end
			end

			if #table16 == 0 then
				return false
			end
			kickServerState.Running = true
			local table17 = {}
			local table18 = {}
			local connection = nil

			local ok, result = pcall(function()
				options.LineLagSSlider:SetValue(11)

				if not toggles.LineLagToggle.Value then
					toggles.LineLagToggle:SetValue(true)
				end

				toggles.LineLagToggle:SetDisabled(true)
				local value22, value23, value24 = api.Char()
				if not (value23 and value24 and value24.Health > 0) then
					return
				end
				local position = value23.Position

				connection = RunService.Heartbeat:Connect(function()
					for k, value25 in table18, nil, nil do
						if k.Parent then
							k.CFrame = value25
							api.ResetVelocity(k)
						else
							table18[k] = nil
						end
					end
				end)

				for i, value25 in ipairs(table16) do
					if not unloaded then
						local value26, value27, value28 = api.Char(value25)

						if value27 and value28 and value28.Health > 0 then
							if arg then
								sharedState.KickServerCooldowns[value25] = os.clock()
							end

							if api.SNO(value27) then
								local num36 = i / #table16 * 3.1415926535897931 * 2
								local value29 = table17
								local num37 = #table17 + 1
								local value30 = table18
								local cframe = CFrame.new(position + Vector3.new(math.cos(num36) * 15, 15, math.sin(num36) * 15))
								value29[num37] = value27
								value30[value27] = cframe
								api.Teleport(value27, table18[value27])
							end
						end

						continue
					end

					break
				end

				for i, value25 in ipairs(table17) do
					local num36 = i / #table17 * 3.1415926535897931 * 2
					table18[value25] = CFrame.new(position + Vector3.new(math.cos(num36) * 15, 15, math.sin(num36) * 15))
				end

				RunService.Heartbeat:Wait()
			end)

			task.spawn(function()
				local num36 = os.clock() + 3

				while not unloaded and os.clock() < num36 do
					RunService.Heartbeat:Wait()
				end

				if connection then
					connection:Disconnect()
					connection = nil
				end
			end)

			task.wait(0.15)

			for _, value22 in ipairs(table17) do
				if value22.Parent then
					api.RNO(value22)
				end
			end

			for _, value22 in ipairs(table17) do
				if not unloaded and value22.Parent then
					task.spawn(api.RemoveSticky, value22.Parent)
				end
			end

			task.wait(6)

			if not unloaded then
				toggles.LineLagToggle:SetDisabled(false)
				toggles.LineLagToggle:SetValue(false)
			end

			kickServerState.Running = false

			if not ok then
				warn("[Resonance] Target Kick Server failed: " .. tostring(result))
			end

			return ok and #table17 > 0
		end

		api.CreateLoopToggle = function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
			local text5

			if arg4 then
				text5 = "Server"
			else
				text5 = "Selected"
			end

			local text6

			if arg4 then
				text6 = "all"
			else
				text6 = "selected"
			end

			local processPlayer = arg7 or api.ProcessPlayer
			local state12 = processPlayer == api.ProcessPlayer

			arg:AddToggle(arg2, {
				Text = "Loop Apply Method " .. text5,
				Default = false,
				Tooltip = "Keeps applying selected methods to " .. text6 .. " players",
				Callback = function(arg8)
					api.SetRuntimeToggle(arg3, arg8)
					methodQueue.LoopTokens[arg3] = (methodQueue.LoopTokens[arg3] or 0) + 1
					methodQueue.Cancel(arg3)
					if not arg8 then
						return
					end
					local value22 = methodQueue.LoopTokens[arg3]

					task.spawn(function()
						while not unloaded and featureState[arg3] and methodQueue.LoopTokens[arg3] == value22 do
							if arg5 and arg4 and configValues.BlobMethod == "Kick" then
								blobApi.KickServer()
								task.wait(1)
							else
								if state12 and not arg5 and arg4 and sharedState.TargetMethods.Kick and configValues.KickServerMethod == "Circle + Lag" then
									api.KickServer(true)
								end


								for _, value23 in ipairs(api.GetTargets(arg4, arg6)) do
									if not (not featureState[arg3] or methodQueue.LoopTokens[arg3] ~= value22) then
										processPlayer(value23, true, arg4, arg5, arg3)
										continue
									end
									break
								end
							end

							if state12 and not arg5 and arg4 and sharedState.TargetMethods.Kick and configValues.KickServerMethod == "Circle + Lag" then
								task.wait(10)
							else
								task.wait()
							end
						end
					end)
				end,
			})
		end

		api.CreateApplyButton = function(arg, arg2, arg3, arg4, arg5)
			local text5

			if arg2 then
				text5 = "Server"
			else
				text5 = "Selected"
			end

			local processPlayer = arg5 or api.ProcessPlayer
			local state12 = processPlayer == api.ProcessPlayer

			arg:AddButton({
				Text = "Apply Method " .. text5,
				Func = function()
					task.spawn(function()
						if arg3 and configValues.BlobMethod == "Kick" then
							blobApi.KickTargets(api.GetTargets(arg2, arg4), arg2)
							return
						end

						if state12 and not arg3 and arg2 and sharedState.TargetMethods.Kick and configValues.KickServerMethod == "Circle + Lag" then
							api.KickServer(false)
						end

						for _, value22 in ipairs(api.GetTargets(arg2, arg4)) do
							processPlayer(value22, false, arg2, arg3)
						end
					end)
				end,
			})
		end

		api.AddRainbowToggle = function(arg, arg2, arg3, arg4)
			local value = nil
			local num36 = 0
			local state12 = false

			arg:AddToggle(arg2, {
				Text = arg3,
				Default = false,
				Callback = function(arg5)
					if arg5 == state12 then
						return
					end
					state12 = arg5
					num36 += 1

					if not arg5 then
						if value and options[arg4] then
							options[arg4]:SetValue(value)
						end

						value = nil
						return
					end

					value = options[arg4] and options[arg4].Value
					local value22 = num36

					task.spawn(function()
						while num36 == value22 and toggles[arg2] and toggles[arg2].Value do
							if options[arg4] then
								options[arg4]:SetValue(Color3.fromHSV(os.clock() / 5 % 1, 1, 1))
							end

							task.wait(0.05)
						end
					end)
				end,
			})
		end

		if inOwnedPlot.Value then
			local plotItems = workspace.PlotItems

			for _, child in pairs(workspace.Plots:GetChildren()) do
				for _, child2 in pairs(child.PlotSign.ThisPlotsOwners:GetChildren()) do
					if child2:IsA("StringValue") and child2.Value == localPlayer.Name then
						task.spawn(function()
							local value22 = plotItems:FindFirstChild(child.Name)
							toysFolder = value22
							value20 = child2
							table.insert(sharedState.Inventories, value22)

							repeat
								task.wait()
							until not child2.Parent

							value20 = nil
							local value23 = table.find(sharedState.Inventories, value22)

							if value23 then
								table.remove(sharedState.Inventories, value23)
							end
						end)
					end
				end
			end
		end

		inOwnedPlot:GetPropertyChangedSignal("Value"):Connect(function()
			if inOwnedPlot.Value then
				local plotItems = workspace.PlotItems

				for _, child in pairs(workspace.Plots:GetChildren()) do
					for _, child2 in pairs(child.PlotSign.ThisPlotsOwners:GetChildren()) do
						if child2:IsA("StringValue") and child2.Value == localPlayer.Name then
							local value22 = plotItems:FindFirstChild(child.Name)
							toysFolder = value22
							value20 = child2
							table.insert(sharedState.Inventories, value22)

							repeat
								task.wait()
							until not child2.Parent

							value20 = nil
							local value23 = table.find(sharedState.Inventories, value22)

							if value23 then
								table.remove(sharedState.Inventories, value23)
							end
						end
					end
				end
			else
				toysFolder = workspace:FindFirstChild(localPlayer.Name .. "SpawnedInToys")
			end
		end)

		task.spawn(function()
			local connection = nil

			local function func21()
				local value22, value23, value24 = api.Char()

				if connection then
					connection:Disconnect()
					connection = nil
				end

				connection = value24.Seated:Connect(function(arg, arg2)
					if arg and arg2 and arg2.Parent and arg2.Parent.Name == "CreatureBlobman" then
						parent = arg2.Parent
					else
						parent = nil
					end
				end)
			end

			func21()

			localPlayer.CharacterAdded:Connect(function(character)
				while true do
					task.wait()
					local humanoid = unloaded

					if not unloaded then
						humanoid = character:FindFirstChild("HumanoidRootPart") and character:FindFirstChild("Humanoid")
					end

					if not humanoid then
						continue
					end
					break
				end

				if unloaded then
					return
				end
				func21()
			end)
		end)

		task.spawn(function()
			while task.wait(0.2) do
				if unloaded then
					return
				end
				local value22 = api.Char()

				if value22 then
					for _, child in pairs(value22:GetChildren()) do
						if not (child.Name == "HumanoidRootPart" or child.Name == "CamPart" or child.Name == "RagdollLimbPart" or child.Name == "TypingKeyboardMyWorld") then
							if child:IsA("BasePart") and child.Transparency == 1 then
								child.Transparency = 0
							end

							if child:IsA("Accessory") then
								for _, child2 in pairs(child:GetChildren()) do
									if child2:IsA("BasePart") then
										child2.Transparency = 0
									end
								end
							end
						end
					end
				end
			end
		end)

		task.spawn(function()
			while task.wait(0.1) do
				if unloaded then
					return
				end

				if not featureState.AutoHouse and not api.WaitForRuntimeToggle("AutoHouse") then
					return
				end

				if value20 and featureState.AutoHouse then
					local timeRemainingNum = value20 and value20:WaitForChild("TimeRemainingNum", 2.5)

					if timeRemainingNum then
						while true do
							task.wait(0.1)
							if not (not timeRemainingNum.Parent or timeRemainingNum.Value < 15 or not featureState.AutoHouse) then
								continue
							end
							break
						end

						if not (not featureState.AutoHouse or not timeRemainingNum.Parent) then
							local value22, value23 = api.Char()
							local cFrame2 = value23.CFrame

							while true do
								task.wait()
								api.Teleport(value23, value20.Parent.Parent.Parent.House:FindFirstChildWhichIsA("BasePart"))
								if not (not timeRemainingNum.Parent or timeRemainingNum.Value == 90 or timeRemainingNum.Value == 91 or not value23.Parent) then
									continue
								end
								break
							end

							api.Teleport(value23, cFrame2)
						end
					end
				end
			end
		end)

		do
			local function func21(arg)
				local value22 = workspace:FindFirstChild(arg)

				if value22 and not value22.Name:find(localPlayer.Name) then
					table.insert(sharedState.Inventories, value22)
					local connection = nil

					connection = value22:GetPropertyChangedSignal("Parent"):Connect(function()
						if not value22.Parent then
							local value23 = table.find(sharedState.Inventories, value22)

							if value23 then
								table.remove(sharedState.Inventories, value23)
							end

							connection:Disconnect()
						end
					end)
				end
			end

			for _, value22 in pairs(sharedState.PlayerList) do
				func21(value22.Name .. "SpawnedInToys")
			end

			for _, value22 in {
				"Balloons",
				"Cave",
				"Cubes",
				"Drawers",
				"Farm",
				"Food",
				"Furniture",
				"Glass Boxes",
				"Ladders",
				"Large Animals",
				"Lincoln Planks",
				"Music",
				"NOT New",
				"Other",
				"Pallets",
				"Robloxians",
				"Rollers",
			}, nil, nil do
				func21(value22)
			end

			workspace.ChildAdded:Connect(function(child)
				if child:IsA("Folder") then
					func21(child.Name)
				end
			end)
		end

		do
			local function func21()
				return featureState.PCLDESP or featureState.AntiKick
			end

			task.spawn(function()
				while task.wait(0.1) do
					if unloaded then
						return
					end

					if not func21() and not api.WaitForRuntimeCondition("PCLDTracking", func21) then
						return
					end
					api.UpdatePCLDAssignments()
				end
			end)
		end

		task.spawn(function()
			while task.wait(0.03) do
				if unloaded then
					return
				end

				if not featureState.Aura and not api.WaitForRuntimeToggle("Aura") then
					return
				end
				local value22, value23 = api.Char()
				local position = value23 and value23.Position
				local num36 = configValues.AuraDistance * configValues.AuraDistance

				for _, value24 in pairs(sharedState.PlayerList) do
					if not (featureState.ExcludeTarget and (sharedState.SelectedPlayers[value24] or sharedState.SelectedPlayersAC[value24] or sharedState.SelectedPlayersBlob[value24])) then
						if value24 ~= localPlayer and not api.IsProtectedPlayer(value24, true) and value24.Character then
							local value25, value26, value27 = api.Char(value24)

							if position and value26 and value27 and value27.Health ~= 0 then
								local num37 = position - value26.Position

								if num37:Dot(num37) <= num36 then
									if sharedState.Auras["Kick [Slow]"] then
										if not value26:FindFirstChild("KickBP") then
											local bodyPosition = Instance.new("BodyPosition")
											bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
											bodyPosition.Position = value26.Position + Vector3.new(0, 7, 0)
											bodyPosition.Name = "KickBP"
											bodyPosition.Parent = value26

											task.spawn(function()
												while waitAtLeast() and not unloaded and value26.Parent and value24.Parent and api.GetMagnitude(value23, value26) <= 33 and sharedState.Auras["Kick [Slow]"] do
													api.Grab(value26)
													task.spawn(api.Ragdoll, value25)
													waitAtLeast()
													api.RNO(value26)
													task.wait()
												end

												bodyPosition:Destroy()
											end)
										end
									end

									if sharedState.Auras.Magnetic then
										local magneticOffset = position - value26.Position
										local magneticDistance = magneticOffset.Magnitude

										if magneticDistance > 4 then
											api.Grab(value26)

											if api.IsPartOwner(value26) then
												value26.CFrame = value26.CFrame + magneticOffset.Unit * math.min(magneticDistance - 3, math.clamp(configValues.MagneticAuraSpeed, 5, 150) * 0.03)
											end
										end
									end

									if sharedState.Auras.Grab then
										api.Grab(value26)
									end

									if sharedState.Auras.Anchor and not sharedState.Anchored[value24] then
										task.spawn(api.SetAnchored, value24, true)
									end

									if sharedState.Auras.Kill then
										api.Kill(value24)
									end

									if sharedState.Auras.Void then
										api.Void(value24)
									end

									if sharedState.Auras["Blob-Kick"] and parent then
										local creatureGrab = parent and parent:FindFirstChild("BlobmanSeatAndOwnerScript") and parent.BlobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab")
										local rightWeld = parent and parent:FindFirstChild("RightDetector") and parent.RightDetector:FindFirstChild("RightWeld")

										if creatureGrab and rightWeld then
											api.Grab(value26)
											task.wait()

											if api.IsPartOwner(value26) then
												value26.CFrame = value26.CFrame + Vector3.new(0, 15, 0)
												api.RNO(value26)
												task.wait()
												creatureGrab:FireServer(nil, value26, rightWeld)
												task.wait()
												creatureGrab:FireServer(nil, value23, rightWeld)
											end
										end
									end

									if sharedState.Auras["Blob-Kill"] and parent then
										local creatureGrab = parent and parent:FindFirstChild("BlobmanSeatAndOwnerScript") and parent.BlobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab")
										local creatureRelease = creatureGrab and creatureGrab.Parent:FindFirstChild("CreatureRelease")
										local rightWeld = parent and parent:FindFirstChild("RightDetector") and parent.RightDetector:FindFirstChild("RightWeld")

										if creatureGrab and creatureRelease and rightWeld then
											creatureGrab:FireServer(nil, value26, rightWeld)
											task.wait()
											creatureRelease:FireServer(rightWeld)
											task.wait()

											if api.IsNetworkOwner(value26) then
												value27:ChangeState(Enum.HumanoidStateType.Dead)
											end
										end
									end

									if sharedState.Auras["Blob-Grab"] and parent then
										local creatureGrab = parent and parent:FindFirstChild("BlobmanSeatAndOwnerScript") and parent.BlobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab")
										local creatureDrop = creatureGrab and creatureGrab.Parent:FindFirstChild("CreatureDrop")
										local rightWeld = parent and parent:FindFirstChild("RightDetector") and parent.RightDetector:FindFirstChild("RightWeld")

										if creatureGrab and creatureDrop and rightWeld then
											creatureGrab:FireServer(nil, value26, rightWeld)
											task.wait()
											creatureDrop:FireServer(rightWeld)
										end
									end

									if sharedState.Auras.Unstick then
										api.RemoveSticky(value25)
									end

									if sharedState.Auras.Fling and api.SNO(value26) then
										value26.Velocity = value23.CFrame.LookVector * 100 + Vector3.new(0, 25, 0)
									end

									if sharedState.Auras.Ragdoll and api.SNO(value26) then
										api.Ragdoll(value25)
									end

									if sharedState.Auras.Sky and not value26:FindFirstChild("SkyBV") and api.SNO(value26) then
										local bodyVelocity = Instance.new("BodyVelocity")
										bodyVelocity.Velocity = Vector3.new(0, 50, 0)
										bodyVelocity.Name = "SkyBV"
										bodyVelocity.Parent = value26

										task.spawn(function()
											local now3 = tick()

											while true do
												task.wait()
												if not (not api.IsPartOwner(value26) or tick() - now3 > 2.5) then
													continue
												end
												break
											end

											bodyVelocity:Destroy()
											api.RNO(value26)
										end)
									end

									if sharedState.Auras["Teleport to Spawn"] and api.SNO(value26) then
										api.Teleport(value26, CFrame.new(0, 100, 0))
									end

									if sharedState.Auras["Banana Ragdoll"] then
										api.BananaRagdoll(value24)
									end

									if sharedState.Auras["Delete Limbs"] then
										api.BreakLimb(value24, configValues.TargetedLimbAura)
									end
								end
							end
						end
					end
				end
			end
		end)

		task.spawn(function()
			local toysAuraSettings = sharedState.ToysAuraSettings

			while task.wait(0.03) do
				if unloaded then
					return
				end
				local state12 = toysAuraSettings.Enabled and toysAuraSettings.OwnType == "Aura"
				local state13 = featureState.ToyAuras and next(sharedState.ToyAuras) ~= nil

				if not state12 and not state13 then
					charRegistry.CleanupCandidates()
					if not api.WaitForRuntimeCondition("ToyAuraEffects", api.IsToyAuraEffectsEnabled) then
						return
					end
					continue
				end

				local value22, value23, value24 = api.Char()

				if not (not value23 or not value24 or value24.Health == 0) then
					local ownInventoryOnly = state12 and toysAuraSettings.OwnInventoryOnly
					local refreshInventories = charRegistry.RefreshInventories
					local value25

					if state12 then
						value25 = toysFolder
					else
						value25 = nil
					end

					refreshInventories(value25)
					charRegistry.UpdateCharacterRoots()
					local toyAuraDistance = configValues.ToyAuraDistance
					local num36 = toyAuraDistance * toyAuraDistance

					for k, candidate in pairs(charRegistry.Candidates) do
						if not (k.Parent and candidate.Parent) then
							charRegistry.Candidates[k] = nil
							sharedState.ToyAuraRoots[k] = nil
						else
							local value26 = charRegistry.GetRoot(k)
							local num37 = value26 and value26.Position - value23.Position

							if not (not num37 or num37:Dot(num37) > num36) then
								if state12 and (not ownInventoryOnly or candidate == toysFolder) then
									charRegistry.AddModel(k, true, 0.25, value26)
								end

								if state13 and candidate ~= toysFolder then
									local value27 = sharedState.Anchored[k] or api.SNO(value26)

									if sharedState.ToyAuras.Destroy and value27 then
										api.DestroyObject(k)
									else
										if sharedState.ToyAuras.Anchor and value27 and not sharedState.Anchored[k] then
											task.spawn(api.SetAnchored, k, true)
										end

										if sharedState.ToyAuras.Fling and value27 then
											value26.Velocity = value23.CFrame.LookVector * 50 + Vector3.new(0, 25, 0)
										end

										if sharedState.ToyAuras["Teleport to Spawn"] and value27 then
											api.Teleport(value26, workspace.SpawnLocation.Position + Vector3.new(0, 25, 0))
										end

										if sharedState.ToyAuras.Bounce and not value26:FindFirstChild("SmashBV") then
											local bodyVelocity = Instance.new("BodyVelocity")
											bodyVelocity.Name = "SmashBV"
											bodyVelocity.Velocity = Vector3.new(0, 100, 0)
											bodyVelocity.MaxForce = Vector3.new(0, math.huge, 0)
											bodyVelocity.Parent = value26

											task.delay(0.75, function()
												if not value26.Parent or not bodyVelocity.Parent then
													return
												end
												bodyVelocity.Velocity = Vector3.zero
												bodyVelocity.MaxForce = Vector3.zero
												value26.Velocity = Vector3.new(0, -120, 0)
												task.wait(0.4)

												if bodyVelocity.Parent then
													bodyVelocity:Destroy()
												end
											end)
										end
									end
								end
							end
						end
					end
				end
			end
		end)

		UserInputService.InputChanged:Connect(function(input)
			if unloaded then
				return
			end

			if input.UserInputType == Enum.UserInputType.MouseWheel then
				if featureState.Zoom then
					if input.Position.Z > 0 then
						api.SetFOV(configValues.ZoomFOV - configValues.ZoomStep, true)
					elseif input.Position.Z < 0 then
						api.SetFOV(configValues.ZoomFOV + configValues.ZoomStep, true)
					end

					return
				end

				if configValues.LineDistance < 11 then
					configValues.LineDistance = 11
				end

				if input.Position.Z > 0 then
					configValues.LineDistance = configValues.LineDistance + configValues.IncreaseLineDistance
				elseif input.Position.Z < 0 then
					configValues.LineDistance = configValues.LineDistance - configValues.IncreaseLineDistance
				end
			end
		end)

		workspace.ChildAdded:Connect(function(child)
			if unloaded then
				return
			end

			if child.Name == "GrabParts" then
				local beamPart = child:WaitForChild("BeamPart", 0.1)
				beamPart = beamPart and beamPart:WaitForChild("GrabBeam", 0.1)

				if featureState.CustomLine and beamPart then
					beamPart.Texture = sharedState.LineTypes[configValues.CustomLine]
				end

				local dragPart = child:WaitForChild("DragPart", 0.1)
				local grabPart = child:WaitForChild("GrabPart", 0.1)
				local weldConstraint = grabPart and grabPart:WaitForChild("WeldConstraint", 0.1)
				local part1 = weldConstraint and weldConstraint.Part1

				if toggles.RealisticFirstPersonT.Value then
					local value22 = api.Char()

					if value22 and value22:FindFirstChild("Right Arm") and value22["Right Arm"]:FindFirstChild("RightGripAttachment") and beamPart then
						beamPart.Attachment0 = value22["Right Arm"].RightGripAttachment
					end
				end

				if featureState.MoreLineExtend then
					local clone = dragPart:Clone()
					clone.Name = "DragPart1"
					clone.AlignPosition.Attachment1 = clone.DragAttach
					clone.Parent = child
					configValues.LineDistance = (clone.Position - currentCamera.CFrame.Position).Magnitude
					local button = uiLib.IsMobile and ContextActionService:GetButton("ZoomIn")
					local button2 = uiLib.IsMobile and ContextActionService:GetButton("ZoomOut")
					clone.AlignOrientation.Enabled = false
					dragPart.AlignPosition.Enabled = false

					task.spawn(function()
						while child.Parent and not unloaded do
							if button2 and button2.GuiState == Enum.GuiState.Press then
								configValues.LineDistance = configValues.LineDistance + configValues.IncreaseLineDistance
							elseif button and button.GuiState == Enum.GuiState.Press then
								configValues.LineDistance = math.max(3, configValues.LineDistance - configValues.IncreaseLineDistance)
							end

							clone.Position = currentCamera.CFrame.Position + currentCamera.CFrame.LookVector * configValues.LineDistance
							task.wait()
						end

						configValues.LineDistance = 0
					end)
				end

				if part1 and part1:IsA("BasePart") then
					api.HandleAnchorGrab(part1, child)

					local function func21()
						local bodyVelocity = Instance.new("BodyVelocity", part1)
						bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
						bodyVelocity.Velocity = currentCamera.CFrame.lookVector * configValues.SuperStrength
						Debris:AddItem(bodyVelocity, 1)
					end

					local button = uiLib.IsMobile and ContextActionService:GetButton("Throw")

					api.SetRuntimeConnection("MobileSuperStrength", button and button.InputBegan, not not button, function(arg)
						if arg.UserInputType == Enum.UserInputType.Touch and featureState.SuperStrength then
							func21()
						end
					end)

					child:GetPropertyChangedSignal("Parent"):Connect(function()
						if unloaded then
							return
						end

						if not child.Parent then
							api.SetRuntimeConnection("MobileSuperStrength", nil, false)
							if not featureState.SuperStrength or uiLib.IsMobile then
								return
							end

							local connection = UserInputService.InputBegan:Connect(function(input)
								if unloaded then
									return
								end

								if input.UserInputType == Enum.UserInputType.MouseButton2 then
									func21()
								end
							end)

							task.delay(0.15, function()
								connection:Disconnect()
							end)
						end
					end)

					if featureState.GOI then
						local parent2 = part1.Parent
						if not parent2 or not parent2:IsA("Model") then
							return
						end
						local name = parent2.Name
						local parent3 = parent2.Parent

						if parent3 then
						end

						local playerFromCharacter = Players:GetPlayerFromCharacter(parent2)
						local text5 = ""
						local maxHeldTimer = nil
						local text6

						if playerFromCharacter then
							local text7

							if playerFromCharacter == localPlayer then
								text7 = "You (wtf, how?)"
							else
								text7 = api.FormatPlayer(playerFromCharacter)
							end

							name = text7
							local value22 = api.GetInventory(playerFromCharacter)
							local num36

							if value22 then
								num36 = #value22:GetChildren()
							else
								num36 = 0
							end

							local table16 = {}

							if playerFromCharacter:FindFirstChild("FartherReach") then
								table.insert(table16, "Farther Reach")
							end

							if playerFromCharacter:FindFirstChild("LineColors") then
								table.insert(table16, "Line Colors")
							end

							maxHeldTimer = playerFromCharacter:FindFirstChild("MaxHeldTimer")

							if maxHeldTimer and maxHeldTimer.Value <= 4 then
								table.insert(table16, "Escape Faster")
							end

							text5 = table.concat(table16, ", ")

							if text5 == "" then
								text5 = "None"
							end

							local text8 = [[Type: Player
Name: %*
Spawned Toys: %*
Gamepasses: %*
Escape Timer: %*]]

							local format = text8.format
							local value

							if maxHeldTimer then
								value = maxHeldTimer.Value
							else
								value = "N/A"
							end

							text6 = format(text8, name, num36, text5, value)
						else
							local text7 = Players:FindFirstChild(string.sub(parent3.Name, 1, -14)) or "World"

							if text7 ~= "World" then
								if text7 == localPlayer then
									text7 = "You"
								else
									text7 = api.FormatPlayer(text7)
								end
							end

							text6 = ([[Type: Toy/World Part
Name: %*
Who spawned: %*
Part you are touching: %*]]):format(parent2.Name, text7, part1.Name)
						end

						if text6 then
							value21:SetVisible(true)
							value21:SetText(text6)

							task.spawn(function()
								while true do
									if playerFromCharacter then
										local value22 = api.GetInventory(playerFromCharacter)
										local num36

										if value22 then
											num36 = #value22:GetChildren()
										else
											num36 = 0
										end

										local setText = value21.SetText
										local value23 = value21

										local text7 = [[Type: Player
Name: %*
Spawned Toys: %*
Gamepasses: %*
Escape Timer: %*]]

										local format = text7.format
										local value24 = name
										local value25 = text5
										local value

										if maxHeldTimer then
											value = maxHeldTimer.Value
										else
											value = "N/A"
										end

										local value26 = format(text7, value24, num36, value25, value)
										setText(value23, value26)
									end

									task.wait()
									if not (not child.Parent or not featureState.GOI) then
										continue
									end
									break
								end

								value21:SetVisible(false)
							end)
						else
							value21:SetVisible(false)
						end
					end

					if part1.Anchored then
						return
					end
					local toysAuraSettings = sharedState.ToysAuraSettings

					if toysAuraSettings.Enabled and toysAuraSettings.OwnType == "Grab" and part1.Parent and part1.Parent:IsA("Model") and not part1:IsDescendantOf(map) and not charRegistry.Models[part1.Parent] then
						if charRegistry.AddModel(part1.Parent, false) then
							api.RNO(part1)
						end
					elseif charRegistry.Models[part1.Parent] then
						charRegistry.RemoveModel(part1.Parent, false)
					end

					local playerFromCharacter = part1.Name == "HumanoidRootPart" and Players:GetPlayerFromCharacter(part1.Parent)

					if featureState.SilentAim and not sharedState.SilentAimState.RaycastActive and api.IsSilentAimTarget(playerFromCharacter) and weldConstraint then
						remotes.CreateGrabLine:FireServer()
						remotes.CreateGrabLine:FireServer(part1, CFrame.new())
						weldConstraint.Enabled = false
						part1.CFrame = dragPart.CFrame
						weldConstraint.Enabled = true
					end

					if featureState.Grab then
						local parent2 = part1.Parent and Players:FindFirstChild(part1.Parent.Name)

						task.spawn(function()
							if sharedState.Grabs.Kill and parent2 then
								task.wait()
								child:Destroy()
								api.Kill(parent2)
							end
						end)

						task.spawn(function()
							if sharedState.Grabs.Void and parent2 then
								task.wait()
								child:Destroy()
								api.Void(parent2)
							end
						end)

						task.spawn(function()
							if sharedState.Grabs.Invisible then
								remotes.CreateGrabLine:FireServer()
							end
						end)

						task.spawn(function()
							if sharedState.Grabs["Teleport to Spawn"] then
								task.wait()
								child:Destroy()
								api.Teleport(part1, CFrame.new(0, 100, 0))
							end
						end)

						task.spawn(function()
							if sharedState.Grabs.Noclip then
								if part1:IsDescendantOf(map) or part1.Parent == workspace then
									return
								end
								local parent3 = part1.Parent
								local table16 = {}

								for _, child2 in pairs(parent3:GetChildren()) do
									if child2:IsA("BasePart") and child2.CanCollide then
										table.insert(table16, child2)
									end
								end

								while task.wait(0.25) and child and child.Parent and not unloaded do
									local value22 = pairs
									local value23 = table.pack(parent3:QueryDescendants("BasePart"))
									value23.n = 1 + value23.n - 1
									table.move(value23, 1, value23.n, 1, value23)

									for _, value24 in value22(table.unpack(value23, 1, value23.n)) do
										value24.CanCollide = false
									end
								end

								for _, value22 in pairs(table16) do
									if value22.Parent then
										value22.CanCollide = true
									end
								end
							end
						end)

						task.spawn(function()
							if sharedState.Grabs.Infinite then
								if part1:IsDescendantOf(map) then
									return
								end
								api.DisableEndGrabEarly()

								while part1 and child and child.Parent and not unloaded do
									api.Grab(part1)
									RunService.Heartbeat:Wait()
								end

								api.RNO(part1)
							end
						end)

						task.spawn(function()
							if sharedState.Grabs.Kick and parent2 then
								api.DisableEndGrabEarly()

								while part1 and part1.Parent and child and child.Parent and not unloaded do
									api.Grab(part1)
									task.wait()
									api.RNO(part1)

									for i = 1, 2 do
										task.wait()
									end
								end

								api.RNO(part1)
							end
						end)

						task.spawn(function()
							if sharedState.Grabs.Massless then
								local dragPart2 = child:FindFirstChild("DragPart")
								local dragPart1 = child:FindFirstChild("DragPart1")

								if dragPart2 then
									dragPart2.AlignOrientation.MaxTorque = "inf"
									dragPart2.AlignOrientation.Responsiveness = 200
									dragPart2.AlignPosition.MaxForce = "inf"
									dragPart2.AlignPosition.Responsiveness = 200

									if dragPart1 then
										dragPart1.AlignOrientation.MaxTorque = "inf"
										dragPart1.AlignOrientation.Responsiveness = 200
										dragPart1.AlignPosition.MaxForce = "inf"
										dragPart1.AlignPosition.Responsiveness = 200
									end
								end
							end
						end)

						task.spawn(function()
							if sharedState.Grabs.Ragdoll and part1.Parent:FindFirstChild("Humanoid") and part1.Parent.Humanoid:FindFirstChild("Ragdolled") then
								while part1 and part1.Parent and child.Parent and not unloaded and task.wait() do
									api.Ragdoll(part1.Parent)
								end
							end
						end)

						task.spawn(function()
							if sharedState.Grabs.Unstick and part1.Parent:FindFirstChild("Humanoid") then
								while part1 and part1.Parent and child.Parent and not unloaded and task.wait() do
									api.RemoveSticky(part1.Parent, configValues.UnstickGrab == "Only Sticked")
								end
							end
						end)

						task.spawn(function()
							if grabPart and grabPart:FindFirstChild("GrabAttach") and sharedState.Grabs.Spin and part1.Parent ~= workspace and part1:IsDescendantOf(map) ~= true then
								while part1 and part1.Parent and child.Parent and not unloaded and task.wait() do
									grabPart.RotVelocity = Vector3.new(50, 50, 50)
								end
							end
						end)

						task.spawn(function()
							if grabPart and grabPart:FindFirstChild("GrabAttach") and sharedState.Grabs.Fling and part1.Parent ~= workspace and part1:IsDescendantOf(map) ~= true then
								while part1 and part1.Parent and child.Parent and not unloaded and task.wait() do
									grabPart.RotVelocity = Vector3.new(1500, 1500, 1500)
								end
							end
						end)

						task.spawn(function()

						end)
					end
				end
			end

			if child:FindFirstChild("HoldPart") and toggles.RealisticFirstPersonT.Value then
				local leftArm = api.Char()
				leftArm = leftArm and leftArm:FindFirstChild("Left Arm")

				if leftArm then
					for _, value22 in leftArm:GetConnectedParts() do
						if value22.Name == "HoldPart" then
							local parent2 = value22.Parent

							if parent2 then
								local table16 = {}

								for _, value23 in parent2:QueryDescendants("BasePart, Decal"), nil, nil do
									local transparency = value23.Transparency

									if transparency ~= 1 then
										table16[value23] = transparency
									end
								end

								task.wait()

								for k, value23 in table16, nil, nil do
									k.Transparency = value23
								end

								for _, value23 in child:QueryDescendants("BasePart, Decal") do
									value23.Transparency = 1
								end
							end
						end
					end
				end
			end
		end)

		task.spawn(function()
			local spawnLocation = workspace.SpawnLocation

			while task.wait() do
				if unloaded then
					return
				end

				if not featureState.LagServer and not api.WaitForRuntimeToggle("LagServer") then
					return
				end
				local num36 = -2 ^ (20 + configValues.LagLines)
				local cframe = CFrame.new(num36, 0, num36)
				remotes.CreateGrabLine:FireServer(spawnLocation, cframe)
			end
		end)

		task.spawn(function()
			while task.wait(0.03) do
				if unloaded then
					return
				end

				if not featureState.JumpPower and not featureState.Noclip then
					if not api.WaitForRuntimeCondition("MovementPhysics", api.IsMovementPhysicsEnabled) then
						return
					end
					continue
				end

				local value22, value23, value24 = api.Char()

				if featureState.JumpPower and value24 and value24.JumpPower ~= configValues.JumpPower then
					value24.JumpPower = configValues.JumpPower
				end

				if featureState.Noclip and value22 then
					api.ToggleCollisions(value22, false, true)
				end
			end
		end)

		UserInputService.JumpRequest:Connect(function()
			if unloaded then
				return
			end

			if featureState.InfJump then
				local value22, value23, value24 = api.Char()

				if value24 then
					value24:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end
		end)

		GuiService.ErrorMessageChanged:Connect(function(arg)
			if unloaded then
				return
			end
			local text5 = tostring(arg):lower()
			if (text5:find("server is full", 1, true) or text5:find("game is full", 1, true)) and api.RetryFullServerHop() then
				return
			end

			if not featureState.AutoRejoin or sharedState.AutoRejoinBusy or not api.IsTerminalDisconnect() then
				return
			end
			sharedState.AutoRejoinBusy = true
			api.Rejoin(featureState.RejoinWithAntiLag ~= false, featureState.RejoinWithScript)
		end)

		isHeld:GetPropertyChangedSignal("Value"):Connect(api.AntiGrab)

		task.spawn(function()
			local value22 = nil
			local boolValue = nil

			local function func21()
				local value23
				value23, value23 = api.Char()

				if value22 then
					if value22.Parent and value23 then
						value22.Parent = value23
					end

					value22 = nil
				end

				if boolValue then
					if boolValue.Parent then
						boolValue:Destroy()
					end

					boolValue = nil
				end
			end

			while task.wait() do
				if unloaded then
					func21()
					return
				end

				if not featureState.AntiBlobman then
					if value22 or boolValue then
						func21()
					end

					if not api.WaitForRuntimeToggle("AntiBlobman") then
						return
					end
				end

				local value23, value24, value25 = api.Char()

				if not value24 or not value25 then
					if value22 then
						value22:Destroy()
						value22 = nil
					end

					if boolValue then
						if boolValue.Parent then
							boolValue:Destroy()
						end

						boolValue = nil
					end
				else
					local rootAttachment = not (value22 and value22.Parent) and value24:FindFirstChild("RootAttachment")

					if rootAttachment then
						task.wait(0.5)
						value22 = rootAttachment
						value22.Parent = ReplicatedStorage
						boolValue = Instance.new("BoolValue", value24)
						boolValue.Name = "RootAttachment"
					end

					if value24.Massless then
						value24.Massless = false
					end
				end
			end
		end)

		task.spawn(function()
			local value22 = nil
			local value23 = nil

			while true do
				task.wait(configValues.InputLgDelay)

				if unloaded then
					if value22 then
						api.DestroyToy(value22)
					end

					return
				else
					if not featureState.AntiInputLag then
						if value22 then
							api.DestroyToy(value22)
							value22 = nil
						end

						if not api.WaitForRuntimeToggle("AntiInputLag") then
							break
						end
					end

					if not value23 or not value23.Parent then
						value23 = api.DisableEndGrabEarly()
					end

					local value24, value25, value26 = api.Char()

					if not value22 or not value22.Parent then
						value22 = api.SpawnToy(configValues.AntiInputType, CFrame.new(0, 1e20, 0), nil, true)
						if not value22 then
							continue
						end
					end

					local holdPart = value22 and value22:WaitForChild("HoldPart", 2)
					local holdItemRemoteFunction = holdPart and holdPart:WaitForChild("HoldItemRemoteFunction", 2)
					local dropItemRemoteFunction = holdItemRemoteFunction and holdPart:WaitForChild("DropItemRemoteFunction", 2)

					if value22.Name ~= configValues.AntiInputType then
						api.DestroyToy(value22)
					end

					pcall(function()
						if holdPart.RigidConstraint.Attachment1 ~= value24["Left Arm"].LeftGripAttachment and holdPart.RigidConstraint.Attachment1 ~= nil and holdPart.RigidConstraint.Attachment1 ~= value24["Right Arm"].RightGripAttachment then
							api.DestroyToy(value22)
						end
					end)

					task.spawn(function()
						for _, value27 in pairs(value22:QueryDescendants("BasePart")) do
							value27.CanCollide = false

							if value27:IsA("MeshPart") or value27.Name == "Part" then
								value27.Transparency = configValues.AILTransparency
							end
						end
					end)

					if value24 and value26 and value26.Health ~= 0 and holdItemRemoteFunction and dropItemRemoteFunction then
						task.spawn(function()
							local vector = Vector3.new
							dropItemRemoteFunction:InvokeServer(value22, CFrame.new(0, 1e20, 0), vector())
						end)

						task.spawn(function()
							holdItemRemoteFunction:InvokeServer(value22, value24)
						end)
					elseif not holdItemRemoteFunction or not dropItemRemoteFunction then
						api.DestroyToy(value22)
						value22 = nil
					end
				end
			end
		end)

		if not remotes.Explode then
			return
		end

		workspace.ChildAdded:Connect(function(child)
			local value22, value23, value24 = api.Char()

			if child.Name == "Part" and featureState.AntiExplosion and value23 and value24 then
				if (child.Position - value23.Position).Magnitude <= 20 then
					value23.Anchored = true
					task.wait(0.02)

					if not value24.SeatPart then
						value24.Sit = false
					end

					for _, value25 in pairs(value22:QueryDescendants("#RagdollLimbPart")) do
						value25.CanCollide = false
					end

					api.ResetVelocity(value23)
					value23.Anchored = false
				end
			end
		end)

		task.spawn(function()
			local extinguishPart = map.Hole.PoisonSmallHole:FindFirstChild("ExtinguishPart")
			if not extinguishPart then
				return
			end

			if extinguishPart:FindFirstChild("Tex") then
				extinguishPart.Tex:Destroy()
			end

			extinguishPart.Transparency = 1

			local function func21(character)
				if unloaded then
					return
				end
				local humanoidRootPart = character:WaitForChild("HumanoidRootPart", 2)
				if not humanoidRootPart then
					return
				end

				humanoidRootPart.ChildAdded:Connect(function(child)
					if unloaded then
						return
					end

					if child.Name == "FireParticleEmitter" and featureState.AntiBurn then
						local cFrame2 = extinguishPart.CFrame
						local fireLight = humanoidRootPart:FindFirstChild("FireLight")

						if fireLight then
							fireLight:Destroy()
						end

						child.Enabled = false
						local screenOverlayGui = playerGui:FindFirstChild("ScreenOverlayGui")
						screenOverlayGui = screenOverlayGui and screenOverlayGui:FindFirstChild("FireFade")

						if screenOverlayGui then
							screenOverlayGui.Visible = false
						end

						while true do
							extinguishPart.CFrame = humanoidRootPart.CFrame
							task.wait()
							if not (not child.Parent or not humanoidRootPart.Parent) then
								continue
							end
							break
						end

						extinguishPart.CFrame = cFrame2
					end
				end)
			end

			localPlayer.CharacterAdded:Connect(func21)
			local value22 = api.Char()

			if value22 then
				func21(value22)
			end
		end)

		task.spawn(function()
			while task.wait(0.03) do
				if unloaded then
					return
				end

				if not featureState.AntiVoid and not api.WaitForRuntimeToggle("AntiVoid") then
					return
				end
				local value22, value23 = api.Char()
				local state12

				if value23 then
					state12 = value23.Position.Y >= 10000 or value23.Position.Y <= -500
				else
					state12 = value23
				end

				state12 = state12 and not ((value23.Position - part3.Position).Magnitude < 150)

				if state12 then
					api.Teleport(value23, CFrame.new(0, 15, 0))
				end
			end
		end)

		do
			local function func21()
				local num36 = os.clock() + 0.35

				repeat
					local value22 = api.DetectPCLD(localPlayer)
					if value22 and value22.Parent and not api.IsWaitingPCLD(value22) then
						return value22
					end
					task.wait(0.05)
				until unloaded or not featureState.AntiKick or os.clock() >= num36
			end

			local AK_TOY_NAMES = {
				Shuriken = "NinjaShuriken",
				Katana = "NinjaKatana",
				Kunai = "NinjaKunai",
				Cleaver = "ToolCleaver",
				["Rusty Fork"] = "ToolDiggingForkRusty",
				Pencil = "ToolPencil",
				Pickaxe = "ToolPickaxe",
			}

						local function func22(arg)
				local toyName = AK_TOY_NAMES[configValues.AKType] or "NinjaShuriken"
				local toy = api.SpawnToy(toyName, arg.CFrame + Vector3.new(0, 15, 0), 3, true)
				local stickyPart = toy and toy:WaitForChild("StickyPart", 1.5)
				local stickyWeld = stickyPart and stickyPart:WaitForChild("StickyWeld", 1.5)

				if stickyPart and stickyWeld and api.SNO(stickyPart) then
					return toy, stickyPart, stickyWeld
				end

				if toy then
					api.DestroyToy(toy)
				end

				if toy and toyName ~= "NinjaShuriken" then
					local shuriken = api.SpawnToy("NinjaShuriken", arg.CFrame + Vector3.new(0, 15, 0), 3, true)
					local sPart = shuriken and shuriken:WaitForChild("StickyPart", 1.5)
					local sWeld = sPart and sPart:WaitForChild("StickyWeld", 1.5)

					if sPart and sWeld and api.SNO(sPart) then
						return shuriken, sPart, sWeld
					end

					if shuriken then
						api.DestroyToy(shuriken)
					end
				end
			end

			task.spawn(function()
				while task.wait(0.03) do
					if unloaded then
						return
					end

					if not featureState.AntiKick then
						if value18 then
							api.DestroyToy(value18)
							value18 = nil
						end

						if not api.WaitForRuntimeToggle("AntiKick") then
							return
						end
					end

					local antiKickSettings = sharedState.AntiKickSettings
					local value22, value23, value24 = api.Char()
					local ragdollTouchedHitbox = value23 and value23:FindFirstChild("RagdollTouchedHitbox")

					if value23 and value24 and ragdollTouchedHitbox and value24.Health > 0 then
						if localPlayer.InPlot.Value then
							while true do
								task.wait()
								if not (not localPlayer.InPlot.Value or localPlayer.InOwnedPlot.Value) then
									continue
								end
								break
							end
						end

						if configValues.AKType ~= nil then
							local parent2, shurHighlight, highlight2, antiKick, forcefieldChar, transparency, isMeshPart

							if not (value18 and value18.Name == "ShurikenRSC" and value18:FindFirstChild("StickyPart") and value18.StickyPart:FindFirstChild("StickyWeld") and value18.StickyPart.StickyWeld.Part1 == ragdollTouchedHitbox) then
								local stickyPart = nil
								local stickyWeld, now3, state12, state13

								if not value18 or not value18.Parent then
									api.DestroyToy(value18)
									value18 = nil
									local value25 = func21()
									stickyWeld = nil

									if value25 then
										local value26
										value26, stickyPart, stickyWeld = func22(value25)
										value18 = value26
									end

									if not value18 then
										local value26
										value26, stickyPart, stickyWeld = func22(value23)
										value18 = value26

										if value18 then
											value18.Name = "ShurikenRSC"

											task.spawn(function()
												local touchInterest = stickyPart:WaitForChild("TouchInterest", 2.5)

												if touchInterest then
													touchInterest:Destroy()
												end
											end)

											remotes.StickyPartEvent:FireServer(stickyPart, ragdollTouchedHitbox, CFrame.new(configValues.AKOffsetX, configValues.AKOffsetY, configValues.AKOffsetZ) * CFrame.Angles(math.rad(configValues.AKRotX), math.rad(configValues.AKRotY), math.rad(configValues.AKRotZ)))
											now3 = tick()

											while true do
												waitAtLeast()
												state12 = stickyWeld.Part1 == ragdollTouchedHitbox or not stickyWeld.Parent or not ragdollTouchedHitbox.Parent or not value24.Parent
												state13 = state12 or value24.Health == 0 or tick() - now3 > 0.5
												if not state13 then
													continue
												end
												break
											end

											parent2 = value18 and value18.Parent

											if parent2 then
												if not featureState.AntiKick then
													api.DestroyToy(value18)
													value18 = nil
												else
													shurHighlight = value18:FindFirstChild("ShurHighlight")

													if not shurHighlight then
														shurHighlight = Instance.new("Highlight")
														shurHighlight.Name = "ShurHighlight"
														shurHighlight.Adornee = value18
														shurHighlight.Parent = value18
													end

													if shurHighlight.Enabled ~= antiKickSettings.Highlight then
														shurHighlight.Enabled = antiKickSettings.Highlight
													end

													if shurHighlight.FillColor ~= antiKickSettings.HighlightFill then
														shurHighlight.FillColor = antiKickSettings.HighlightFill
													end

													if shurHighlight.OutlineColor ~= antiKickSettings.HighlightOutl then
														shurHighlight.OutlineColor = antiKickSettings.HighlightOutl
													end

													if shurHighlight.FillTransparency ~= antiKickSettings.HighlightFT then
														shurHighlight.FillTransparency = antiKickSettings.HighlightFT
													end

													if shurHighlight.OutlineTransparency ~= antiKickSettings.HighlightOT then
														shurHighlight.OutlineTransparency = antiKickSettings.HighlightOT
													end

													highlight2 = antiKickSettings.Highlight

													if highlight2 then
														antiKick = highlight2
													else
														forcefieldChar = featureState.ForcefieldChar
														antiKick = forcefieldChar and sharedState.CharacterHighlightAffects["Anti Kick"]
													end

													if antiKick then
														transparency = 0
													else
														transparency = antiKickSettings.Transparency
													end

													for _, child in ipairs(value18:GetChildren()) do
														if child:IsA("BasePart") then
															if api.ApplyCharacterHighlightPart then
																api.ApplyCharacterHighlightPart(child, "Anti Kick")
															end

															isMeshPart = child.Transparency ~= transparency and (child:IsA("MeshPart") or child.Name == "Part")

															if isMeshPart then
																child.Transparency = transparency
															end

															if child.CanCollide then
																child.CanCollide = false
															end

															if child.CanQuery then
																child.CanQuery = false
															end
														end
													end
												end
											end
										end
									elseif value18 then
										value18.Name = "ShurikenRSC"

										task.spawn(function()
											local touchInterest = stickyPart:WaitForChild("TouchInterest", 2.5)

											if touchInterest then
												touchInterest:Destroy()
											end
										end)

										remotes.StickyPartEvent:FireServer(stickyPart, ragdollTouchedHitbox, CFrame.new(configValues.AKOffsetX, configValues.AKOffsetY, configValues.AKOffsetZ) * CFrame.Angles(math.rad(configValues.AKRotX), math.rad(configValues.AKRotY), math.rad(configValues.AKRotZ)))
										now3 = tick()

										while true do
											waitAtLeast()
											state12 = stickyWeld.Part1 == ragdollTouchedHitbox or not stickyWeld.Parent or not ragdollTouchedHitbox.Parent or not value24.Parent
											state13 = state12 or value24.Health == 0 or tick() - now3 > 0.5
											if not state13 then
												continue
											end
											break
										end

										parent2 = value18 and value18.Parent

										if parent2 then
											if not featureState.AntiKick then
												api.DestroyToy(value18)
												value18 = nil
											else
												shurHighlight = value18:FindFirstChild("ShurHighlight")

												if not shurHighlight then
													shurHighlight = Instance.new("Highlight")
													shurHighlight.Name = "ShurHighlight"
													shurHighlight.Adornee = value18
													shurHighlight.Parent = value18
												end

												if shurHighlight.Enabled ~= antiKickSettings.Highlight then
													shurHighlight.Enabled = antiKickSettings.Highlight
												end

												if shurHighlight.FillColor ~= antiKickSettings.HighlightFill then
													shurHighlight.FillColor = antiKickSettings.HighlightFill
												end

												if shurHighlight.OutlineColor ~= antiKickSettings.HighlightOutl then
													shurHighlight.OutlineColor = antiKickSettings.HighlightOutl
												end

												if shurHighlight.FillTransparency ~= antiKickSettings.HighlightFT then
													shurHighlight.FillTransparency = antiKickSettings.HighlightFT
												end

												if shurHighlight.OutlineTransparency ~= antiKickSettings.HighlightOT then
													shurHighlight.OutlineTransparency = antiKickSettings.HighlightOT
												end

												highlight2 = antiKickSettings.Highlight

												if highlight2 then
													antiKick = highlight2
												else
													forcefieldChar = featureState.ForcefieldChar
													antiKick = forcefieldChar and sharedState.CharacterHighlightAffects["Anti Kick"]
												end

												if antiKick then
													transparency = 0
												else
													transparency = antiKickSettings.Transparency
												end

												for _, child in ipairs(value18:GetChildren()) do
													if child:IsA("BasePart") then
														if api.ApplyCharacterHighlightPart then
															api.ApplyCharacterHighlightPart(child, "Anti Kick")
														end

														isMeshPart = child.Transparency ~= transparency and (child:IsA("MeshPart") or child.Name == "Part")

														if isMeshPart then
															child.Transparency = transparency
														end

														if child.CanCollide then
															child.CanCollide = false
														end

														if child.CanQuery then
															child.CanQuery = false
														end
													end
												end
											end
										end
									end
								else
									stickyPart = value18:WaitForChild("StickyPart", 1.5)
									stickyWeld = stickyPart and stickyPart:WaitForChild("StickyWeld", 1.5)

									if not (stickyPart and stickyWeld) or not api.SNO(stickyPart) then
										api.DestroyToy(value18)
										value18 = nil
									elseif value18 then
										value18.Name = "ShurikenRSC"

										task.spawn(function()
											local touchInterest = stickyPart:WaitForChild("TouchInterest", 2.5)

											if touchInterest then
												touchInterest:Destroy()
											end
										end)

										remotes.StickyPartEvent:FireServer(stickyPart, ragdollTouchedHitbox, CFrame.new(configValues.AKOffsetX, configValues.AKOffsetY, configValues.AKOffsetZ) * CFrame.Angles(math.rad(configValues.AKRotX), math.rad(configValues.AKRotY), math.rad(configValues.AKRotZ)))
										now3 = tick()

										while true do
											waitAtLeast()
											state12 = stickyWeld.Part1 == ragdollTouchedHitbox or not stickyWeld.Parent or not ragdollTouchedHitbox.Parent or not value24.Parent
											state13 = state12 or value24.Health == 0 or tick() - now3 > 0.5
											if not state13 then
												continue
											end
											break
										end

										parent2 = value18 and value18.Parent

										if parent2 then
											if not featureState.AntiKick then
												api.DestroyToy(value18)
												value18 = nil
											else
												shurHighlight = value18:FindFirstChild("ShurHighlight")

												if not shurHighlight then
													shurHighlight = Instance.new("Highlight")
													shurHighlight.Name = "ShurHighlight"
													shurHighlight.Adornee = value18
													shurHighlight.Parent = value18
												end

												if shurHighlight.Enabled ~= antiKickSettings.Highlight then
													shurHighlight.Enabled = antiKickSettings.Highlight
												end

												if shurHighlight.FillColor ~= antiKickSettings.HighlightFill then
													shurHighlight.FillColor = antiKickSettings.HighlightFill
												end

												if shurHighlight.OutlineColor ~= antiKickSettings.HighlightOutl then
													shurHighlight.OutlineColor = antiKickSettings.HighlightOutl
												end

												if shurHighlight.FillTransparency ~= antiKickSettings.HighlightFT then
													shurHighlight.FillTransparency = antiKickSettings.HighlightFT
												end

												if shurHighlight.OutlineTransparency ~= antiKickSettings.HighlightOT then
													shurHighlight.OutlineTransparency = antiKickSettings.HighlightOT
												end

												highlight2 = antiKickSettings.Highlight

												if highlight2 then
													antiKick = highlight2
												else
													forcefieldChar = featureState.ForcefieldChar
													antiKick = forcefieldChar and sharedState.CharacterHighlightAffects["Anti Kick"]
												end

												if antiKick then
													transparency = 0
												else
													transparency = antiKickSettings.Transparency
												end

												for _, child in ipairs(value18:GetChildren()) do
													if child:IsA("BasePart") then
														if api.ApplyCharacterHighlightPart then
															api.ApplyCharacterHighlightPart(child, "Anti Kick")
														end

														isMeshPart = child.Transparency ~= transparency and (child:IsA("MeshPart") or child.Name == "Part")

														if isMeshPart then
															child.Transparency = transparency
														end

														if child.CanCollide then
															child.CanCollide = false
														end

														if child.CanQuery then
															child.CanQuery = false
														end
													end
												end
											end
										end
									end
								end
							else
								parent2 = value18 and value18.Parent

								if parent2 then
									if not featureState.AntiKick then
										api.DestroyToy(value18)
										value18 = nil
									else
										shurHighlight = value18:FindFirstChild("ShurHighlight")

										if not shurHighlight then
											shurHighlight = Instance.new("Highlight")
											shurHighlight.Name = "ShurHighlight"
											shurHighlight.Adornee = value18
											shurHighlight.Parent = value18
										end

										if shurHighlight.Enabled ~= antiKickSettings.Highlight then
											shurHighlight.Enabled = antiKickSettings.Highlight
										end

										if shurHighlight.FillColor ~= antiKickSettings.HighlightFill then
											shurHighlight.FillColor = antiKickSettings.HighlightFill
										end

										if shurHighlight.OutlineColor ~= antiKickSettings.HighlightOutl then
											shurHighlight.OutlineColor = antiKickSettings.HighlightOutl
										end

										if shurHighlight.FillTransparency ~= antiKickSettings.HighlightFT then
											shurHighlight.FillTransparency = antiKickSettings.HighlightFT
										end

										if shurHighlight.OutlineTransparency ~= antiKickSettings.HighlightOT then
											shurHighlight.OutlineTransparency = antiKickSettings.HighlightOT
										end

										highlight2 = antiKickSettings.Highlight

										if highlight2 then
											antiKick = highlight2
										else
											forcefieldChar = featureState.ForcefieldChar
											antiKick = forcefieldChar and sharedState.CharacterHighlightAffects["Anti Kick"]
										end

										if antiKick then
											transparency = 0
										else
											transparency = antiKickSettings.Transparency
										end

										for _, child in ipairs(value18:GetChildren()) do
											if child:IsA("BasePart") then
												if api.ApplyCharacterHighlightPart then
													api.ApplyCharacterHighlightPart(child, "Anti Kick")
												end

												isMeshPart = child.Transparency ~= transparency and (child:IsA("MeshPart") or child.Name == "Part")

												if isMeshPart then
													child.Transparency = transparency
												end

												if child.CanCollide then
													child.CanCollide = false
												end

												if child.CanQuery then
													child.CanQuery = false
												end
											end
										end
									end
								end
							end
						end
					end
				end
			end)
		end

		task.spawn(function()
			while task.wait(0.2) do
				if unloaded then
					return
				end

				if not featureState.AntiKick2 and not api.WaitForRuntimeToggle("AntiKick2") then
					return
				end
				local value22, value23, value24 = api.Char()

				if value24 then
					if not value24:GetAttribute("BrokenPCLD") or value24.Health <= 0 then
						local result = nil

						if value24.Health > 0 then
							notify("Starting PCLD Break...", "PCLD Breaker")

							task.spawn(function()
								repeat
									value24.Health = 0
									value24:ChangeState(Enum.HumanoidStateType.Dead)
									waitAtLeast()
								until result
							end)
						else
							notify("Detected death, breaking PCLD again...", "PCLD Breaker")
						end

						result = localPlayer.CharacterAdded:Wait()
						local humanoid = result:WaitForChild("Humanoid", 5)

						if humanoid then
							local result2 = nil

							task.spawn(function()
								repeat
									humanoid.Health = 0
									humanoid:ChangeState(Enum.HumanoidStateType.Dead)
									waitAtLeast()
								until result2
							end)

							result2 = localPlayer.CharacterAdded:Wait()
							local humanoid2 = result2:WaitForChild("Humanoid", 5)

							if humanoid2 then
								humanoid2:SetAttribute("BrokenPCLD", true)
								notify("Done!", "PCLD Breaker")
							end
						end
					end
				end
			end
		end)

		do
			local state12 = false

			task.delay(2.5, function()
				state12 = true
			end)

			RunService.Heartbeat:Connect(function(deltaTime)
				if unloaded or not state12 or not featureState.AutoAntiLag then
					return
				end
				local antiLagSens = configValues.AntiLagSens

				if math.floor(1 / deltaTime) < antiLagSens and toggles.AntiLag and not toggles.AntiLag.Value then
					notify("Anti Lag Enabled || Too low fps", "Auto Anti Lag")
					toggles.AntiLag:SetValue(true)
				end
			end)
		end

		task.spawn(function()
			task.wait(0.5)

			while task.wait(0.03) do
				if unloaded then
					return
				end

				if not featureState.AntiSnowball and not api.WaitForRuntimeToggle("AntiSnowball") then
					return
				end

				if featureState.GucciAntiGrab then
					repeat
						task.wait()
					until not featureState.GucciAntiGrab

					task.wait(1)
				end

				if featureState.AntiBanana then
					local value22 = api.Char()

					if value22 and value22:FindFirstChild("Right Leg") then
						while true do
							task.wait()
							local value23 = api.Char()
							if value23 and value23:FindFirstChild("Right Leg") then
								continue
							end
							break
						end
					end
				end

				local value22, value23, value24 = api.Char()
				local weldHRP = value23 and value23:FindFirstChild("WeldHRP")

				if not (not weldHRP or not value24 or value24.Health == 0 or not value23) then
					remotes.RagdollRemote:FireServer(value23, 0.5)

					if not value24.SeatPart then
						value24.Sit = false
					end

					value24.AutoRotate = true

					if weldHRP.Enabled then
						ContextActionService:UnbindAction("JumpRemover")
						value24:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
						api.RepositionLimbs(value22)
						api.ToggleCollisions(value22, false, false, true)
					end
				end
			end
		end)

		task.spawn(function()
			task.wait(2)

			while task.wait(0.03) do
				if unloaded then
					return
				end

				if not featureState.AntiBanana and not api.WaitForRuntimeToggle("AntiBanana") then
					return
				end
				local rightLeg, value22, value23 = api.Char()
				rightLeg = rightLeg and rightLeg:FindFirstChild("Right Leg")
				local gucciAntiGrab = featureState.GucciAntiGrab

				if rightLeg and value22 and value23 and value23.Health ~= 0 and api.IsNetworkOwner(value22) then
					if gucciAntiGrab then
						toggles.GucciAntiGrab:SetValue(false)
						task.wait(0.25)
					end

					value23.Sit = false
					value23.HipHeight = 2
					api.BreakLimb(localPlayer, "Legs")
					local connection = nil

					connection = value23:GetPropertyChangedSignal("HipHeight"):Connect(function()
						if not featureState.AntiBanana then
							return connection:Disconnect()
						end
						value23.HipHeight = 2
					end)

					local now3 = tick()

					while true do
						task.wait()
						if not (not rightLeg.Parent or value23.Health == 0 or tick() - now3 > 0.75) then
							continue
						end
						break
					end

					if gucciAntiGrab then
						toggles.GucciAntiGrab:SetValue(true)
					end
				elseif value23 and value23.Health == 0 then
					localPlayer.CharacterAdded:Wait()
					task.wait(0.5)
				end
			end
		end)

		do
			local gameCorrectionsNotify = ReplicatedStorage.GameCorrectionEvents.GameCorrectionsNotify

			if gameCorrectionsNotify then
				local num36 = 0

				gameCorrectionsNotify.OnClientEvent:Connect(function(arg)
					if unloaded then
						return
					end

					if arg == "Flying" then
						local now3 = tick()

						if now3 - num36 > 1 then
							num36 = now3
							configValues.KickFlags = 1
						else
							configValues.KickFlags = configValues.KickFlags + 1
						end

						if featureState.AutoReset then
							if configValues.KickFlags >= 4 and featureState.AutoLeave then
								return localPlayer:Kick("Resonance (Auto Reset)\nAvoided Kick")
							end
							local value22, value23, value24 = api.Char()

							if value24 then
								value24:ChangeState(Enum.HumanoidStateType.Running)
								value24:ChangeState(Enum.HumanoidStateType.Dead)

								if configValues.KickFlags == 1 then
									notify("Reset due to kick flag", "Auto Reset")
								end
							end
						end
					end
				end)
			end
		end

		do
			local connection = nil

			local function func21()
				local value22, head = api.Char()
				head = head and value22:FindFirstChild("Head")
				if not head then
					return
				end

				connection = head.ChildAdded:Connect(function(child)
					if unloaded then
						return
					end

					if not child:IsA("StringValue") then
						return
					end
					local value23 = Players:FindFirstChild(child.Value)

					if child.Name == "PartOwner" and value23 then
						configValues.WhoGrabbed = api.FormatPlayer(value23)

						if api.UpdateLastGrabbedLabel then
							api.UpdateLastGrabbedLabel()
						end

						if featureState.CounterAttack and not api.IsProtectedPlayer(value23, true) then
							local value24, value25 = api.Char(value23)

							if configValues.CounterMethod == "Kill" then
								api.Kill(value23)
							elseif configValues.CounterMethod == "Void" then
								api.Void(value23)
							elseif configValues.CounterMethod == "Grab" and value25 then
								api.Grab(value25)
							elseif configValues.CounterMethod == "Delete Limbs" then
								api.BreakLimb(value23, configValues.TargetedLimbCA)
							elseif configValues.CounterMethod == "Fling" and value25 and api.SNO(value25) then
								local _, ownRoot = api.Char()
                                if ownRoot then value25.AssemblyLinearVelocity = ownRoot.CFrame.LookVector * 100 + Vector3.new(0, 25, 0) end
							elseif configValues.CounterMethod == "Teleport to Spawn" and api.SNO(value25) then
								api.Teleport(value25, CFrame.new(0, 10, 0))
							elseif configValues.CounterMethod == "Anchor" then
								task.spawn(api.SetAnchored, value23, true)
							end
						end
					end
				end)
			end

			localPlayer.CharacterAdded:Connect(function(character)
				if connection then
					connection:Disconnect()
				end

				while true do
					task.wait()
					local head = unloaded

					if not unloaded then
						head = character:FindFirstChild("Humanoid") and character:FindFirstChild("HumanoidRootPart") and character:FindFirstChild("Head")
					end

					if not head then
						continue
					end
					break
				end

				if unloaded then
					return
				end
				func21()
			end)

			func21()
		end

		api.SetRuntimeConnection("ESPPlayerAdded", Players.PlayerAdded, true, function(arg)
			if not unloaded and featureState.PlayerESP and arg ~= localPlayer then
				api.CreatePlayerESP(arg)
			end
		end)

		api.SetRuntimeConnection("ESPPlayerRemoving", Players.PlayerRemoving, true, function(arg)
			if api.RemovePlayerESP then
				api.RemovePlayerESP(arg)
			end
		end)

		api.SetRuntimeConnection("ESPDescendantAdded", workspace.DescendantAdded, true, function(arg)
			if unloaded then
				return
			end

			if arg:IsA("BasePart") and arg.Name == "StickyPart" then
				if featureState.StickyESP then
					api.CreateStickyESP(arg.Parent)
				end
			end

			if arg:IsA("BasePart") and arg.Name == "PlayerCharacterLocationDetector" and arg.Parent == workspace then
				sharedState.PCLDParts[arg] = true

				if featureState.PCLDESP and not api.IsWaitingPCLD(arg) then
					api.CreatePCLDESP(arg)
				end
			end
		end)

		for _, child in pairs(workspace:GetChildren()) do
			if child:IsA("BasePart") and child.Name == "PlayerCharacterLocationDetector" then
				sharedState.PCLDParts[child] = true

				if featureState.PCLDESP and not api.IsWaitingPCLD(child) then
					api.CreatePCLDESP(child)
				end
			end
		end

		workspace.ChildAdded:Connect(function(child)
			if unloaded then
				return
			end

			if child.Name == "BlackHoleKick" then
				configValues.BlackHoles = configValues.BlackHoles + 1
				local value22 = nil

				for _, value23 in pairs(sharedState.PlayerList) do
					if value23 == localPlayer or sharedState.KickLogs[localPlayer] then
						value22 = nil
					else
						local character = value23.Character
						character = character and character:FindFirstChild("HumanoidRootPart")

						if character and character.Anchored and not sharedState.KickLogs[value23] then
							api.NotifyEvent("Kicked Player", { kickedPlayer = api.FormatPlayer(value23) }, "Player Kicked")
							sharedState.KickLogs[value23] = true
							value22 = value23
							break
						else
							value22 = nil
						end
					end
				end

				local hole = child:WaitForChild("Hole", 1.5)
				if not hole then
					return
				end
				local billboardGui = hole:WaitForChild("BillboardGui", 1.5)
				if not billboardGui then
					return
				end
				local large = billboardGui:WaitForChild("Large", 1.5)
				local small = large and billboardGui:WaitForChild("Small", 1.5)
				if not small then
					return
				end

				if featureState.CustomBlackholeSound and configValues.CustomBlackholeSound then
					local drone = hole:WaitForChild("Drone", 1.5)
					if not drone then
						return
					end
					drone.SoundId = configValues.CustomBlackholeSound
				end

				if featureState.CustomBlackHole and configValues.CustomBlackhole then
					large.Image = configValues.CustomBlackhole
					hole.Transparency = 1
					small.Visible = false
				end

				if configValues.CustomBHColor then
					large.ImageColor3 = configValues.CustomBHColor
					small.ImageColor3 = configValues.CustomBHColor
				end

				api.CreateBlackHoleESP(child, value22)

				if featureState.BlackholeStaying then
					task.wait(4.75)
					if not featureState.BlackholeStaying then
						return
					end
					child.Archivable = true
					local clone = child:Clone()
					clone.Name = "StayedBH"
					child:Destroy()
					clone.Parent = workspace
					local hole2 = clone:FindFirstChild("Hole")

					if value22 then
						hole2 = hole2 and hole2:FindFirstChild("Blackhole")

						if hole2 then
							hole2:Destroy()
						end

						api.CreateBlackHoleESP(clone, value22)
					end

					repeat
						task.wait(0.1)
					until not featureState.BlackholeStaying

					if clone.Parent then
						clone:Destroy()
					end
				end
			end
		end)

		task.spawn(function()
			local table16 = {}
			local handle = workspace.Slots:GetChildren()[1].SlotHandle.Handle
			local handle2 = workspace.Slots:GetChildren()[2].SlotHandle.Handle
			local handle3 = workspace.Slots:GetChildren()[3].SlotHandle.Handle
			local handle4 = workspace.Slots:GetChildren()[4].SlotHandle.Handle
			local handle5 = workspace.Slots:GetChildren()[5].SlotHandle.Handle
			table16[1] = handle
			table16[2] = handle2
			table16[3] = handle3
			table16[4] = handle4
			table16[5] = handle5
			local timeText = workspace.Slots:GetChildren()[5].Screen.SlotGui.TimeLeftFrame.TimeText
			local coinAmount = workspace.Slots:GetChildren()[5].Screen.SlotGui.CoinsFrame.CoinAmount

			while task.wait(0.5) do
				if unloaded then
					return
				end

				if not featureState.AutoSlot and not api.WaitForRuntimeToggle("AutoSlot") then
					return
				end
				local value22, value23, value24 = api.Char()

				if timeText.Text == "0:00" and value23 and value24 and value24.Health > 0 then
					for i = 1, #table16 do
						if featureState.AutoSlot then
							if api.SNO(table16[i]) then
								task.wait(1)

								if timeText.Text ~= "0:00" then
									notify("Rolled the casino and got: " .. string.sub(table16[i].Parent.Parent.Screen.SlotGui.CoinsFrame.CoinAmount.Text, -3) .. " Coins", "Auto Slots")
									break
								else
									continue
								end
							else
								continue
							end
						end

						break
					end

					task.wait(1)

					if timeText.Text == "0:00" then
						notify("No available lottery found, to farm coins switch server or retoggle", "Auto Slots")

						repeat
							task.wait()
						until not featureState.AutoSlot
					end
				end
			end
		end)

		task.spawn(function()
			while task.wait() do
				if unloaded then
					return
				end

				if not featureState.AutoExplodeTarget and not api.WaitForRuntimeToggle("AutoExplodeTarget") then
					return
				end

				if configValues.ExplosionMethod then
					if not (inPlot.Value and not inOwnedPlot.Value) then
						for _, value22 in ipairs(api.GetTargets(false, sharedState.SelectedPlayersExp)) do
							if not (unloaded or not featureState.AutoExplodeTarget or not configValues.ExplosionMethod) then
								if not (not sharedState.SelectedPlayersExp[value22] or value22.Parent ~= Players) then
									local value = value22.InPlot.Value

									if value then
										value = not (localPlayer.InOwnedPlot.Value or configValues.ExplosionMethod == "BallSnowball")
									end

									if not value then
										local value23, value24, value25 = api.Char(value22)

										if value24 and value25 and value25.Health ~= 0 and not sharedState.States.Owning then
											api.ExplodeMissile(value24, configValues.ExplosionMethod, configValues.MissilesToFire)
										end
									end
								end

								continue
							end

							break
						end
					end
				end
			end
		end)

		sharedState.SilentAimState = { Players = setmetatable({}, { __mode = "k" }) }
		sharedState.SilentAimState.Circle = zoomOverlay.Frame:Clone()
		sharedState.SilentAimState.Circle.Name = "SilentAimFOV"
		sharedState.SilentAimState.Circle.Position = UDim2.fromScale(0.5, 0.5)
		sharedState.SilentAimState.Circle.Parent = zoomOverlay.Gui

		for _, value22 in ipairs(sharedState.PlayerList) do
			api.TrackSilentAimPlayer(value22)
		end

		uiLib:GiveSignal(Players.PlayerAdded:Connect(api.TrackSilentAimPlayer))

		uiLib:GiveSignal(Players.PlayerRemoving:Connect(function(player)
			sharedState.SilentAimState.Players[player] = nil
		end))

		TextChatService.OnIncomingMessage = function(arg)
			if unloaded then
				return
			end

			if arg.Text == "You are not able to chat with this person." then
				return false
			end
		end

		task.spawn(function()
			while true do
				if unloaded then
					return
				else
					if not featureState.SoundSpam and not api.WaitForRuntimeToggle("SoundSpam") then
						break
					end

					for k in pairs(sharedState.Sounds) do
						if featureState.SoundSpam then
							task.spawn(function()
								if rbxGeneral then pcall(function() rbxGeneral:SendAsync("/w . " .. tostring(k)) end) end
							end)

							continue
						end

						break
					end

					task.wait(configValues.SoundsExternalDelay)
				end
			end
		end)

		sharedState.PacketDetectCallbacks = {}

		if remotes.Packet then
			local function onExtendGrabPacket(arg, arg2)
				api.PacketHandler(arg, arg2, "EGL")
			end

			table.insert(sharedState.PacketDetectCallbacks, onExtendGrabPacket)
			remotes.Packet.OnClientEvent:Connect(onExtendGrabPacket)
		end

		if remotes.CreateGrabLine then
			local function onCreateGrabPacket(arg, arg2, arg3)
				api.PacketHandler(arg, arg2, "CGL")
				api.PacketHandler(arg, arg3, "CGL")
				api.LineLagHandler(arg, arg2, arg3)
			end

			table.insert(sharedState.PacketDetectCallbacks, onCreateGrabPacket)
			remotes.CreateGrabLine.OnClientEvent:Connect(onCreateGrabPacket)
		end

		isHeld:GetPropertyChangedSignal("Value"):Connect(function()
			if unloaded then
				return
			end

			if isHeld.Value and featureState.FasterEscape then
				api.Char()
				local heldTimer = localPlayer:FindFirstChild("HeldTimer")
				local struggle = remotes.Struggle
				local playerGui2 = localPlayer:FindFirstChild("PlayerGui")
				playerGui2 = playerGui2 and playerGui2:FindFirstChild("ControlsGui")
				local escape = playerGui2 and playerGui2:FindFirstChild("PCFrame") and playerGui2.PCFrame:FindFirstChild("Escape")
				local fasterEscape = configValues.FasterEscape
				local num36 = tick() + fasterEscape + 1

				while isHeld.Value and not unloaded and task.wait() do
					local value = math.floor(num36 - tick())

					if value <= 0 then
						heldTimer.Value = 0
						escape.Visible = true
					else
						heldTimer.Value = value
					end

					if value <= 0 and UserInputService:IsKeyDown(Enum.KeyCode.Space) then
						struggle:FireServer(localPlayer)
						ContextActionService:UnbindAction("Escape")
						ContextActionService:UnbindAction("JumpRemover")
					end
				end

				escape.Visible = false
			end
		end)

		task.spawn(function()
			local table16 = {}
			local weakCache = setmetatable({}, { __mode = "k" })
			local table17 = { "Torso", "Right Leg", "Left Leg", "Right Arm", "Left Arm", "Head" }

			local table18 = {
				["Right Leg"] = Vector3.new(0, 1, 0),
				["Left Leg"] = Vector3.new(0, 1, 0),
				["Right Arm"] = Vector3.new(1, 0.5, 0),
				["Left Arm"] = Vector3.new(-1, 0.5, 0),
				Head = Vector3.new(0, 1, 0),
			}

			local function func21(arg)
				local autoClickerTransparency = configValues.AutoClickerTransparency

				for _, value22 in ipairs(arg.Character:QueryDescendants("BasePart")) do
					if arg.Transparency[value22] == nil then
						arg.Transparency[value22] = value22.LocalTransparencyModifier
					end

					value22.LocalTransparencyModifier = autoClickerTransparency
				end

				arg.TransparencyValue = autoClickerTransparency
			end

			local function func22(arg)
				local value22 = weakCache[arg]
				weakCache[arg] = nil

				if value22 then
					if value22.TransparencyConnection then
						value22.TransparencyConnection:Disconnect()
					end

					for k, value23 in value22.Transparency, nil, nil do
						if k.Parent then
							k.LocalTransparencyModifier = value23
						end
					end
				end

				local character = value22 and value22.Character or api.Char(arg)
				local torso = character and character:FindFirstChild("Torso")
				local autoClickerBP = torso and torso:FindFirstChild("AutoClickerBP")
				torso = torso and torso:FindFirstChild("AutoClickerBG")

				if autoClickerBP then
					autoClickerBP:Destroy()
				end

				if torso then
					torso:Destroy()
				end

				if character then
					for _, value23 in ipairs(table17) do
						local value24 = character:FindFirstChild(value23)

						if value24 then
							if value23 == "Torso" or value23 == "Head" then
								value24.CanCollide = true
							end

							local ballSocketConstraint = value24:FindFirstChild("BallSocketConstraint")

							if ballSocketConstraint then
								ballSocketConstraint.LimitsEnabled = true
								ballSocketConstraint.TwistLimitsEnabled = true
								local value25 = table18[value23]

								if value25 then
									ballSocketConstraint.Attachment1.Position = value25
								end
							end

							local autoClickerBG = value24:FindFirstChild("AutoClickerBG")

							if autoClickerBG then
								autoClickerBG:Destroy()
							end
						end
					end
				end
			end

			api.CleanupAutoClicker = function()
				for k in weakCache, nil, nil do
					func22(k)
				end
			end

			while task.wait() do
				local selectedPlayersAC = sharedState.SelectedPlayersAC

				if unloaded then
					for k in selectedPlayersAC, nil, nil do
						func22(k)
					end

					return
				end

				for k in table16, nil, nil do
					if not selectedPlayersAC[k] then
						func22(k)
						table16[k] = nil
					end
				end

				if not featureState.AutoClicker then
					for k in selectedPlayersAC, nil, nil do
						func22(k)
					end

					if not api.WaitForRuntimeToggle("AutoClicker") then
						return
					end
				end

				local value22, value23, value24 = api.Char()
				local torso = value22 and value22:FindFirstChild("Torso")
				local selectedACPoseCenter

				if featureState.CustomACPoseCenter then
					selectedACPoseCenter = configValues.SelectedACPoseCenter
				else
					selectedACPoseCenter = localPlayer
				end

				local torso2, value25, value26

				if selectedACPoseCenter == localPlayer then
					torso2 = value22
					value25 = value23
					value26 = value24
				else
					torso2, value25, value26 = api.Char(selectedACPoseCenter)
				end

				torso2 = torso2 and torso2:FindFirstChild("Torso")

				if featureState.AutoClicker then
					local head = value22 and value22:FindFirstChild("Head")

					if head and head.CanCollide then
						head.CanCollide = false
					end

					if torso and torso.CanCollide then
						torso.CanCollide = false
					end
				end

				for k in selectedPlayersAC, nil, nil do
					if value23 and value24 and value24.Health > 0 and torso then
						if value25 and value26 and value26.Health > 0 and torso2 then
							if k == selectedACPoseCenter then
								if table16[k] then
									func22(k)
									table16[k] = nil
								end
							else
								table16[k] = true
								local value27, value28, value29 = api.Char(k)
								local table19 = weakCache[k]

								if table19 and table19.Character ~= value27 then
									func22(k)
									table19 = nil
								end

								local torso3 = table19 and table19.Character == value27 and table19.Parts.Torso or value27 and value27:FindFirstChild("Torso")

								if value29 and torso3 then
									local value30, value31, value32 = api.GetACPose(k)

									if not table19 or table19.Character ~= value27 then
										table19 = {
											Character = value27,
											Gyros = {},
											GyroTargets = {},
											Parts = {},
											RagdollParts = {},
											Sockets = {},
											SocketAttachments = {},
											LimbOffsets = {},
											RotationValues = {},
											RotationFrames = {},
											Transparency = {},
										}

										weakCache[k] = table19
										local value33 = table19
										local value34 = k

										value33.TransparencyConnection = value27.DescendantAdded:Connect(function(descendant)
											if weakCache[value34] ~= value33 or not descendant:IsA("BasePart") then
												return
											end
											value33.Transparency[descendant] = descendant.LocalTransparencyModifier
											descendant.LocalTransparencyModifier = configValues.AutoClickerTransparency
										end)

										local head = value22:FindFirstChild("Head")

										if head and head.CanCollide then
											head.CanCollide = false
										end

										if torso.CanCollide then
											torso.CanCollide = false
										end

										for _, value35 in value27:GetChildren() do
											if value35:IsA("BasePart") then
												if value35.CanCollide then
													value35.CanCollide = false
												end

												local ragdollLimbPart = value35:FindFirstChild("RagdollLimbPart")

												if ragdollLimbPart and ragdollLimbPart.CanCollide then
													ragdollLimbPart.CanCollide = false
												end
											end
										end

										for _, value35 in ipairs(table17) do
											local value36 = value27:FindFirstChild(value35)

											if value36 then
												table19.Parts[value35] = value36
												table19.RagdollParts[value35] = value36:FindFirstChild("RagdollLimbPart")
												local ballSocketConstraint = value36:FindFirstChild("BallSocketConstraint")
												table19.Sockets[value35] = ballSocketConstraint
												table19.SocketAttachments[value35] = ballSocketConstraint and ballSocketConstraint.Attachment1
											end
										end
									end

									if table19.TransparencyValue ~= configValues.AutoClickerTransparency then
										func21(table19)
									end

									local bodyPosition = table19.BodyPosition

									if not bodyPosition or bodyPosition.Parent ~= torso3 then
										bodyPosition = torso3:FindFirstChild("AutoClickerBP") or Instance.new("BodyPosition")
										bodyPosition.Name = "AutoClickerBP"
										bodyPosition.D = math.clamp(configValues.ACBodyDamping or 850, 50, 2000)
										bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
										bodyPosition.Parent = torso3
										table19.BodyPosition = bodyPosition
										table19.BodyTarget = nil
									end

									local position

									if featureState.HoldACPosition then
										if not table19.HeldPosition then
											table19.HeldPosition = torso3.Position
										end

										position = table19.HeldPosition
									else
										table19.HeldPosition = nil
										position = (value25.CFrame * value30).Position
									end

									bodyPosition.D = math.clamp(configValues.ACBodyDamping or 850, 50, 2000)

									if table19.BodyTarget ~= position then
										bodyPosition.Position = position
										table19.BodyTarget = position
									end

									local cframe = CFrame.lookAt(torso3.Position, Vector3.new(torso2.Position.X, torso3.Position.Y, torso2.Position.Z))

									for _, value33 in ipairs(table17) do
										local value34 = table19.Parts[value33]

										if not value34 or value34.Parent ~= value27 then
											value34 = value27:FindFirstChild(value33)
											table19.Parts[value33] = value34
											table19.RagdollParts[value33] = value34 and value34:FindFirstChild("RagdollLimbPart")
											table19.Sockets[value33] = value34 and value34:FindFirstChild("BallSocketConstraint")
											table19.SocketAttachments[value33] = table19.Sockets[value33] and table19.Sockets[value33].Attachment1
											table19.Gyros[value33] = nil
											table19.GyroTargets[value33] = nil
											table19.LimbOffsets[value33] = nil
										end

										if value34 then
											if value34.CanCollide then
												value34.CanCollide = false
											end

											local ragdollLimbPart = table19.RagdollParts[value33]

											if not ragdollLimbPart or not ragdollLimbPart.Parent then
												ragdollLimbPart = value34:FindFirstChild("RagdollLimbPart")
												table19.RagdollParts[value33] = ragdollLimbPart
											end

											if ragdollLimbPart and ragdollLimbPart.CanCollide then
												ragdollLimbPart.CanCollide = false
											end

											local ballSocketConstraint = table19.Sockets[value33]

											if not ballSocketConstraint or not ballSocketConstraint.Parent then
												ballSocketConstraint = value34:FindFirstChild("BallSocketConstraint")
												table19.Sockets[value33] = ballSocketConstraint
												table19.SocketAttachments[value33] = ballSocketConstraint and ballSocketConstraint.Attachment1
												table19.LimbOffsets[value33] = nil
											end

											if ballSocketConstraint then
												if ballSocketConstraint.LimitsEnabled then
													ballSocketConstraint.LimitsEnabled = false
												end

												if ballSocketConstraint.TwistLimitsEnabled then
													ballSocketConstraint.TwistLimitsEnabled = false
												end

												local value35 = value32[value33]
												local value36 = table19.SocketAttachments[value33]

												if value35 and value36 and table19.LimbOffsets[value33] ~= value35 then
													value36.Position = value35
													table19.LimbOffsets[value33] = value35
												end
											end

											local autoClickerBG = table19.Gyros[value33]

											if not autoClickerBG or autoClickerBG.Parent ~= value34 then
												autoClickerBG = value34:FindFirstChild("AutoClickerBG") or Instance.new("BodyGyro")
												autoClickerBG.Name = "AutoClickerBG"
												autoClickerBG.D = math.clamp(configValues.ACLimbDamping or 500, 50, 2000)
												autoClickerBG.P = 7500
												autoClickerBG.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
												autoClickerBG.Parent = value34
												table19.Gyros[value33] = autoClickerBG
												table19.GyroTargets[value33] = nil
											end

											local value35 = value31[value33]

											if table19.RotationValues[value33] ~= value35 then
												table19.RotationValues[value33] = value35
												table19.RotationFrames[value33] = CFrame.Angles(math.rad(value35.X), math.rad(value35.Y), math.rad(value35.Z))
											end

											local value36 = table19.RotationFrames[value33]
											local cFrame2

											if value33 == "Torso" then
												cFrame2 = cframe * value36
											else
												cFrame2 = torso3.CFrame * value36
											end

											if table19.GyroTargets[value33] ~= cFrame2 then
												autoClickerBG.CFrame = cFrame2
												table19.GyroTargets[value33] = cFrame2
											end
										end
									end

									local num36 = value23.Position - torso3.Position

									if num36:Dot(num36) < 900 or api.SNO(torso3) then
										api.Grab(torso3)
										local ragdolled = value29:FindFirstChild("Ragdolled")

										if featureState.RagdollInAC and ragdolled and not ragdolled.Value then
											task.spawn(api.Ragdoll, value27)
										end
									end
								end
							end
						end
					end
				end
			end
		end)

		do
			local weakCache = setmetatable({}, { __mode = "k" })

			local function func21()
				return featureState.ImmunityAntiGrab or featureState.ImmunityAntiExplosion
			end

			local function func22(arg, arg2)
				local table16 = weakCache[arg]

				if not table16 or table16.Root ~= arg2 then
					table16 = { Root = arg2, CFrame = arg2.CFrame }
					weakCache[arg] = table16
				end

				return table16
			end

			local function func23(arg)
				local root = arg.Root
				local cFrame2 = arg.CFrame
				local restoring = arg.Restoring

				if not restoring then
					restoring = not (root and root.Parent and cFrame2)
				end

				if restoring then
					return
				end
				arg.Restoring = true
				arg.OwnGrab = true

				task.spawn(function()
					pcall(function()
						if api.SNO(root, 0.4) then
							for i = 1, 3 do
								if root.Parent then
									root.CFrame = cFrame2
									api.ResetVelocity(root)
									RunService.Heartbeat:Wait()
									continue
								end

								break
							end

							api.RNO(root)
						end
					end)

					arg.Restoring = false
				end)
			end

			task.spawn(function()
				while task.wait() do
					if unloaded then
						return
					end

					if not func21() then
						table.clear(weakCache)
						if not api.WaitForRuntimeCondition("ImmunityPosition", func21) then
							return
						end
					end

					for k in sharedState.ImmunePlayers, nil, nil do
						local head, value22, value23 = api.Char(k)
						head = head and head:FindFirstChild("Head")
						head = head and head:FindFirstChild("PartOwner")
						local value = head and head:IsA("StringValue") and head.Value
						local inPlot2 = k:FindFirstChild("InPlot")

						if value22 and value23 and value23.Health > 0 and inPlot2 and not inPlot2.Value then
							local value24 = func22(k, value22)

							if value and value ~= "" then
								if value ~= localPlayer.Name and not value24.OwnGrab and not value24.Held and featureState.ImmunityAntiGrab then
									value24.Held = true
									func23(value24)
								end
							elseif value24.Held then
								local lockUntil = os.clock() + 0.35
								value24.Held = false
								value24.LockUntil = lockUntil
								func23(value24)
							elseif value24.OwnGrab then
								if not value24.Restoring then
									value24.OwnGrab = nil
								end
							elseif os.clock() >= (value24.LockUntil or 0) and not value24.Restoring then
								value24.CFrame = value22.CFrame
							end
						end
					end

					for k in weakCache, nil, nil do
						if not (k.Parent and sharedState.ImmunePlayers[k]) then
							weakCache[k] = nil
						end
					end
				end
			end)

			uiLib:GiveSignal(workspace.ChildAdded:Connect(function(child)
				if unloaded or not featureState.ImmunityAntiExplosion or not child:IsA("BasePart") or child.Name ~= "Part" then
					return
				end

				for k in sharedState.ImmunePlayers, nil, nil do
					local value22, value23, value24 = api.Char(k)
					local inPlot2 = k:FindFirstChild("InPlot")

					if value23 and value24 and value24.Health > 0 and inPlot2 and not inPlot2.Value and (child.Position - value23.Position).Magnitude <= 20 then
						local value25 = func22(k, value23)
						value25.LockUntil = os.clock() + 0.5
						func23(value25)
					end
				end
			end))
		end

		task.spawn(function()
			while task.wait(0.03) do
				if unloaded then
					return
				end

				if not featureState.ImmunityAntiKick then
					for k, value22 in sharedState.ImmuneShurikens, nil, nil do
						api.DestroyToy(value22)
						sharedState.ImmuneShurikens[k] = nil
					end

					if not api.WaitForRuntimeToggle("ImmunityAntiKick") then
						return
					end
				end

				for k in sharedState.ImmunePlayers, nil, nil do
					local value22, value23, value24 = api.Char()
					local value25, ragdollTouchedHitbox, value26 = api.Char(k)
					ragdollTouchedHitbox = ragdollTouchedHitbox and ragdollTouchedHitbox:FindFirstChild("RagdollTouchedHitbox")
					local inPlot2 = k:FindFirstChild("InPlot")

					if not (not value25 or not value23 or not value24 or value24.Health == 0 or not ragdollTouchedHitbox or inPlot2 and inPlot2.Value) then
						local value27 = sharedState.ImmuneShurikens[k]
						local stickyWeld = value27 and value27:FindFirstChild("StickyPart") and value27.StickyPart:FindFirstChild("StickyWeld")

						if not (stickyWeld and stickyWeld.Part1 == ragdollTouchedHitbox) then
							api.DestroyToy(sharedState.ImmuneShurikens[k])
							local NinjaShuriken = api.SpawnToy("NinjaShuriken")
							local stickyPart = NinjaShuriken and NinjaShuriken:WaitForChild("StickyPart", 1.5)
							local stickyWeld2 = stickyPart and stickyPart:WaitForChild("StickyWeld", 1.5)

							if not (stickyPart and stickyWeld2) or not api.SNO(stickyPart) then
								api.DestroyToy(NinjaShuriken)
							else
								task.spawn(function()
									local touchInterest = stickyPart:WaitForChild("TouchInterest", 2.5)

									if touchInterest then
										touchInterest:Destroy()
									end
								end)

								remotes.StickyPartEvent:FireServer(stickyPart, ragdollTouchedHitbox, CFrame.new(configValues.AKOffsetX, configValues.AKOffsetY, configValues.AKOffsetZ) * CFrame.Angles(math.rad(configValues.AKRotX), math.rad(configValues.AKRotY), math.rad(configValues.AKRotZ)))
								local now3 = tick()

								while true do
									waitAtLeast()
									if not (stickyWeld2.Part1 == ragdollTouchedHitbox or not stickyWeld2.Parent or not ragdollTouchedHitbox.Parent or not value26.Parent or value26.Health == 0 or tick() - now3 > 0.5) then
										continue
									end
									break
								end

								sharedState.ImmuneShurikens[k] = NinjaShuriken
							end
						end
					end
				end
			end
		end)

		task.spawn(function()
			local table16 = {}

			local function func21(arg, arg2)
				if not arg or not featureState.EKI then
					return
				end

				return sethiddenproperty and pcall(function()
					sethiddenproperty(arg, "PhysicsRepRootPart", arg2)
				end)
			end

			local function func22(arg)
				if not arg then
					return
				end
				local value22, value23, value24 = api.Char(arg)

				if value23 then
					local kickAP = value23:FindFirstChild("KickAP")
					local kickAO = value23:FindFirstChild("KickAO")
					local weldHRP = value23:FindFirstChild("WeldHRP")

					if kickAP then
						kickAP:Destroy()
					end

					if kickAO then
						kickAO:Destroy()
					end

					if weldHRP and value24:FindFirstChild("Ragdolled") and value24.Ragdolled.Value then
						weldHRP.Enabled = true
					end

					if api.IsNetworkOwner(value23) then
						func21(value23, nil)
					end
				end

				if value22 then
					task.spawn(api.ToggleMotor6D, value22, true, true)
					task.spawn(api.ToggleCollisions, value22, true)
				end
			end

			local function func23(arg, arg2, arg3)
				local nkOffset = configValues.NKOffset

				if arg3 <= 1 then
					return arg.Position + Vector3.new(0, nkOffset, 0)
				end

				local num36 = 6.2831853071795862 / arg3 * (arg2 - 1)
				return arg.Position + Vector3.new(math.cos(num36) * 10, nkOffset, math.sin(num36) * 10)
			end

			while task.wait() do
				if unloaded then
					for k in table16, nil, nil do
						func22(k)
					end

					return
				end

				if not featureState.LoopApplyMethodT then
					for k in table16, nil, nil do
						func22(k)
						table16[k] = nil
					end

					if not api.WaitForRuntimeToggle("LoopApplyMethodT") then
						return
					end
				end

				local loopApplyMethodT = featureState.LoopApplyMethodT
				local selectedPlayers = sharedState.SelectedPlayers
				local targetMethods = sharedState.TargetMethods

				for k in table16, nil, nil do
					if k and (not k.Parent or not targetMethods.Kick or inPlot.Value or not loopApplyMethodT or not selectedPlayers[k]) then
						func22(k)
						table16[k] = nil
					end
				end

				if not (not loopApplyMethodT or not targetMethods.Kick or inPlot.Value) then
					local value22, value23, value24 = api.Char()

					if value23 and value24 and value24.Health > 0 then
						local table17 = {}

						for k in selectedPlayers, nil, nil do
							if k and k.Parent and k:IsA("Player") then
								table.insert(table17, k)
								table16[k] = true
							end
						end

						if #table17 ~= 0 then
							for i, value25 in ipairs(table17) do
								if value23 and value24 and value24.Health > 0 and not inPlot.Value then
									local value26, value27, value28 = api.Char(value25)
									local torso = value26 and value26:FindFirstChild("Torso")

									if not (value27 and value28 and torso and value28.Health > 0) then
										func22(value25)
									else
										local value29 = func23(value23, i, #table17)
										local kickAP = value27:FindFirstChild("KickAP")
										local kickAO = value27:FindFirstChild("KickAO")
										local weldHRP = value27:FindFirstChild("WeldHRP")

										if not kickAP or not kickAO then
											if kickAP then
												kickAP:Destroy()
											end

											if kickAO then
												kickAO:Destroy()
											end

											kickAP = Instance.new("BodyPosition")
											local bodyGyro = Instance.new("BodyGyro")
											kickAP.D = 200
											kickAP.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
											kickAP.Position = value29
											kickAP.Parent = value27
											bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
											bodyGyro.D = 200
											bodyGyro.CFrame = CFrame.new()
											bodyGyro.Parent = value27
											kickAP.Name = "KickAP"
											bodyGyro.Name = "KickAO"
										end

										if weldHRP then
											weldHRP.Enabled = false
										end

										kickAP.Position = value29
										local state12

										if not (api.GetMagnitude(value23, value27) > 33) then
											api.Grab(value27)
											state12 = configValues.NKDelayMode == "Faster but worse" or not configValues.NKDelayMode

											if state12 then
												task.delay(0.2, api.RNO, value27)
											elseif configValues.NKDelayMode == "Normal" then
												task.spawn(function()
													task.wait()
													api.RNO(value27)
												end)
											end

											if featureState.RagdollInNK then
												task.spawn(api.Ragdoll, value26)
											end

											if featureState.DeleteShurInNK then
												task.spawn(api.RemoveSticky, value26)
											end

											api.ToggleCollisions(value26, false)
											api.RepositionLimbs(value26, true)

											task.delay(0.6, function()
												if featureState.LoopApplyMethodT and sharedState.TargetMethods.Kick and sharedState.SelectedPlayers[value25] and api.IsNetworkOwner(value27) then
													func21(value27, value27)
												end
											end)
										elseif api.SNO(value27) then
											api.Teleport(value27, value29)
											api.Grab(value27)
											state12 = configValues.NKDelayMode == "Faster but worse" or not configValues.NKDelayMode

											if state12 then
												task.delay(0.2, api.RNO, value27)
											elseif configValues.NKDelayMode == "Normal" then
												task.spawn(function()
													task.wait()
													api.RNO(value27)
												end)
											end

											if featureState.RagdollInNK then
												task.spawn(api.Ragdoll, value26)
											end

											if featureState.DeleteShurInNK then
												task.spawn(api.RemoveSticky, value26)
											end

											api.ToggleCollisions(value26, false)
											api.RepositionLimbs(value26, true)

											task.delay(0.6, function()
												if featureState.LoopApplyMethodT and sharedState.TargetMethods.Kick and sharedState.SelectedPlayers[value25] and api.IsNetworkOwner(value27) then
													func21(value27, value27)
												end
											end)
										else
											func21(value27, nil)
										end
									end
								end
							end

							if configValues.NKDelayMode == "Normal" then
								task.wait()
							end
						end
					end
				end
			end
		end)

		uiLib.ForceCheckbox = true

		window = uiLib:CreateWindow({
			Title = "<b>Resonance</b>",
			Footer = ("<b>Project Resonance %* | FTAP</b>"):format("v2.10"),
			ToggleKeybind = Enum.KeyCode.RightShift,
			Center = true,
			AutoShow = true,
			EnableSidebarResize = true,
			Icon = 79685990879972,
			IconSize = UDim2.fromOffset(32, 32),
			CornerRadius = 6,
			Compact = true,
			TabButtonsStyle = {
				Gap = 3,
				Indicator = true,
				IndicatorWidth = 2,
				IndicatorHeight = 20,
			},
			Animations = {
				ToggleWindow = false,
				TabSwitch = true,
				Dropdown = true,
				Groupbox = true,
				KeyPicker = true,
			},
			TabSwipeFrom = "Auto",
			TabButtonsStyle = {
				Gap = 3,
				Padding = 8,
				CornerRadius = 6,
				Indicator = true,
				IndicatorWidth = 2,
				IndicatorHeight = 20,
			},
		})

		do
			local value22 = nil
			local value23 = nil

			for _, value24 in window.MainFrame:GetChildren() do
				if value24:IsA("Frame") and value24.AnchorPoint == Vector2.new(0, 1) and value24.Position == UDim2.fromScale(0, 1) then
					if value24:FindFirstChildOfClass("UICorner") then
						value22 = value24
					elseif value24:FindFirstChildOfClass("TextLabel") then
						value23 = value24
					end
				end
			end

			if value22 and value23 then
				local uiCorner = value22:FindFirstChildOfClass("UICorner")
				local frame2 = Instance.new("Frame")
				frame2.Name = "FooterClip"
				frame2.BackgroundTransparency = 1
				frame2.BorderSizePixel = 0
				frame2.AnchorPoint = value23.AnchorPoint
				frame2.Position = value23.Position
				frame2.Size = value23.Size
				frame2.ZIndex = value22.ZIndex
				frame2.ClipsDescendants = true
				frame2.Parent = window.MainFrame
				value22.Parent = frame2

				local function func21()
					frame2.Size = value23.Size
					local offset = uiCorner.CornerRadius.Offset
					local udim2 = UDim2.new(1, 0, 0, math.max(value23.Size.Y.Offset + offset, offset * 2))

					if value22.Size ~= udim2 then
						value22.Size = udim2
					end
				end

				uiLib:GiveSignal(value22:GetPropertyChangedSignal("Size"):Connect(func21))
				uiLib:GiveSignal(value23:GetPropertyChangedSignal("Size"):Connect(func21))
				uiLib:GiveSignal(uiCorner:GetPropertyChangedSignal("CornerRadius"):Connect(func21))
				func21()
			end
		end

		value21 = uiLib:AddDraggableLabel("Object Info")
		value21:SetVisible(false)

		do
			local viewportSize = currentCamera.ViewportSize
			local label = value21.Label
			label.AnchorPoint = Vector2.new(0.5, 1)
			label.Position = UDim2.fromOffset(viewportSize.X * 0.5, viewportSize.Y * 0.8)
		end

		Watermark = uiLib:AddDraggableLabel("Resonance", 79685990879972)
		Watermark:SetVisible(true)

		task.spawn(function()
			local watermarkFPS = 60
			local watermarkPing = 0
			local watermarkLastText = nil

			while Watermark and Watermark.Label and Watermark.Label.Parent do
				if unloaded then
					return
				end

				local updateSpeed = math.clamp(tonumber(configValues.WatermarkUpdateSpeed) or 1, 0.1, 5)
				local smoothing = math.clamp(tonumber(configValues.WatermarkSmoothing) or 0.2, 0, 0.9)
				local dataPing = Stats2.Network.ServerStatsItem["Data Ping"]
				watermarkFPS = Stats2.Workspace.Heartbeat:GetValue() * (1 - smoothing) + watermarkFPS * smoothing
				watermarkPing = dataPing:GetValue() * (1 - smoothing) + watermarkPing * smoothing

				local watermarkParts = {}

				if not toggles.WatermarkVersion or toggles.WatermarkVersion.Value then
					table.insert(watermarkParts, "Resonance v2.10")
				end

				if not toggles.WatermarkFPS or toggles.WatermarkFPS.Value then
					table.insert(watermarkParts, ("%d fps"):format(math.floor(watermarkFPS + 0.5)))
				end

				if not toggles.WatermarkPing or toggles.WatermarkPing.Value then
					table.insert(watermarkParts, ("%d ms"):format(math.floor(watermarkPing + 0.5)))
				end

				if toggles.WatermarkTime and toggles.WatermarkTime.Value then
					table.insert(watermarkParts, os.date("%H:%M:%S"))
				end

				local watermarkText = table.concat(watermarkParts, " | ")

				if watermarkText ~= watermarkLastText then
					watermarkLastText = watermarkText
					Watermark.SetText(Watermark, watermarkText)
				end

				task.wait(updateSpeed)
			end
		end)

		tabPages = {
			Home = window:AddTab("<b>Home</b>", "house", "Overview, license and updates"),
			Player = window:AddTab("<b>Player</b>", "person-standing", "Things you can apply to yourself"),
			Combat = window:AddTab("<b>Combat</b>", "hand", "Grab/Line/Auras stuff"),
			Invincibility = window:AddTab("<b>Invincibility</b>", "shield", "Defense"),
			Target = window:AddTab("<b>Target</b>", "crosshair", "Single/multiple target actions"),
			Blobman = window:AddTab("<b>Blobman</b>", "bot", "Single/multiple Blobman target actions"),
			Toys = window:AddTab("<b>Toys</b>", "shapes", "Actions you can do with Toys"),
			Visual = window:AddTab("<b>Visual</b>", "eye", "Stuff only you can see"),
			AutoClicker = window:AddTab("<b>Auto-Click</b>", "mouse-pointer-click", "Make figures out of players"),
			Keybinds = window:AddTab("<b>Keybinds</b>", "keyboard", "Keybinds you can press for specific action"),
			Misc = window:AddTab("<b>Misc</b>", "funnel", "Other things"),
			Lists = window:AddTab("<b>Lists</b>", "scroll-text", "Miscellaneous useful dropdowns"),
			Settings = window:AddTab("<b>Settings</b>", "settings", "GUI Settings"),
		}

	do
		local Greetings = tabPages.Home:AddLeftGroupbox("Welcome Back", "chess-queen")
		Greetings:AddDivider()

		local thumbnail = string.format("rbxthumb://type=AvatarBust&id=%d&w=180&h=180", localPlayer.UserId)
		local avatar = Greetings:AddImage("MyIcon", {
			Image = thumbnail,
			Height = 76,
			Color = Color3.new(1, 1, 1),
			Transparency = 0,
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Fit,
		})

		task.spawn(function()
			local holder = avatar and avatar.Holder
			local image = holder and holder:FindFirstChildWhichIsA("ImageLabel", true)
			if not image then return end
			for attempt = 1, 6 do
				if unloaded or avatar.Destroyed or not image.Parent then return end
				local ok, content, ready = pcall(function()
					return Players:GetUserThumbnailAsync(localPlayer.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size180x180)
				end)
				if unloaded or avatar.Destroyed or not image.Parent then return end
				if ok and ready and type(content) == "string" and content ~= "" then
					image.Image = content
					image.ImageColor3 = Color3.new(1, 1, 1)
					image.ImageTransparency = 0
					image.ImageRectOffset = Vector2.zero
					image.ImageRectSize = Vector2.zero
					avatar.Image = content
				end
				task.wait(math.min(attempt * 0.5, 2))
				if unloaded or avatar.Destroyed or not image.Parent then return end
				if image.IsLoaded then return end
			end
			if not unloaded and image.Parent then
				image.Image = thumbnail
				avatar.Image = thumbnail
			end
		end)

		Greetings:AddDivider()

		local hour = tonumber(os.date("%H")) or 12
		local greeting = "night"
		if hour >= 5 and hour < 12 then
			greeting = "morning"
		elseif hour >= 12 and hour < 17 then
			greeting = "afternoon"
		elseif hour >= 17 and hour < 21 then
			greeting = "evening"
		end
		Greetings:AddLabel({ Text = "<b>Resonance v2.10</b>", DoesWrap = true, Size = 22 })
		Greetings:AddLabel({ Text = ("Good %s, <b>%s</b>."):format(greeting, localPlayer.DisplayName), DoesWrap = true })
		Greetings:AddLabel({ Text = "Pato modded version", DoesWrap = true })

		Greetings:AddDivider("Quick Access")

		Greetings:AddButton({
			Text = "Visuals",
			Tooltip = "Quickly jump to the Visuals tab",
			Half = "Left",
			Func = function()
				tabPages.Visual:Show()
			end,
		})

		Greetings:AddButton({
			Text = "Settings",
			Tooltip = "Quickly jump to the Settings tab",
			Half = "Right",
			Func = function()
				tabPages.Settings:Show()
			end,
		})
	end

	do
		local StreamerMode = tabPages.Home:AddLeftGroupbox("Streamer Mode", "venetian-mask")

		StreamerMode:AddToggle("StreamerMode", {
			Text = "Disabled",
			Default = false,
			Tooltip = "Hides player names with generic replacements",
			Callback = function(streamerMode)
				if toggles.StreamerMode and toggles.StreamerMode.SetText then
					toggles.StreamerMode:SetText(streamerMode and "Enabled" or "Disabled")
				end
			end,
		})

		StreamerMode:AddDropdown("StreamerScope", {
			Values = { "only You", "Everyone" },
			ValueImages = {
				["only You"] = "user",
				["Everyone"] = "users",
			},
			Default = "only You",
			Multi = false,
			Text = "Affects",
			Callback = function(streamerScope)
				configValues.StreamerScope = streamerScope
			end,
		})

		StreamerMode:AddInput("StreamerNickname", {
			Default = "redacted",
			Numeric = false,
			Finished = true,
			Placeholder = "redacted",
			Text = "Nickname",
			Tooltip = "What player names get replaced with",
			Callback = function(streamerNickname)
				configValues.StreamerNickname = streamerNickname
			end,
		})
	end

		do
			local Changelog = tabPages.Home:AddLeftGroupbox("Changelog", "scroll-text")

			Changelog:AddLabel({ Text = [[<b>Resonance v2.10</b>
• Toys Aura
• Anti-Lag Exploit
• Reanimation for Anti Grab
• Allow sitting
• Pause Gucci
• Fix All button
• Void Platform teleport
• Invisible Teleportation [Network]
• Limb rotation copying
• Body/limb damping settings
• Reset timer/flag limits
• Sticky ESP
• Custom presets/JSON sharing
• Watermark content
• UI animation/sidebar style

<b>Fixed</b>
• Overlapping parts in Anti Network Ownership
• Auto-Clicker targets freezing
• Anti-kick restricting its own flag
• Disable Void retoggling

<b>Removed</b>
• Home tab Changelog nesting
• Control Character with walking/jumping/crouching animations
• Auto-Clicker targets
• Pseudo-Anti-Lag skybox
• Built-in shader presets
• Anti-Lag skyboxes]], DoesWrap = true, Size = 16 })
		end

		do
			local Overview = tabPages.Home:AddRightTabbox("Overview", "chart-no-axes-combined")
			local SessionTab = Overview:AddTab("Session", "clock")
			local LicenseTab = Overview:AddTab("License", "key-square")
			local UsageTab = Overview:AddTab("Usage", "chart-column")

			local cardHolder = Instance.new("Frame")
			cardHolder.Name = "GameCardHolder"
			cardHolder.BackgroundTransparency = 1
			cardHolder.Size = UDim2.new(1, 0, 0, 118)
			cardHolder.Parent = SessionTab.Container

			local cardImage = Instance.new("ImageLabel")
			cardImage.Name = "GameCard"
			cardImage.BackgroundTransparency = 1
			cardImage.Size = UDim2.fromScale(1, 1)
			cardImage.Image = string.format("rbxthumb://type=GameIcon&id=%d&w=512&h=512", game.GameId)
			cardImage.ScaleType = Enum.ScaleType.Crop
			cardImage.Parent = cardHolder

			local cardCorners = Instance.new("UICorner")
			cardCorners.CornerRadius = UDim.new(0, 8)
			cardCorners.Parent = cardImage

			SessionTab:AddLabel("GameNameLabel", { Text = "<b>Fling Things and People</b>", DoesWrap = true, Size = 16 })
			SessionTab:AddLabel("BuildLabel", { Text = "Build: <b>v2.10</b>", DoesWrap = true })
			SessionTab:AddDivider("This Session")
			SessionTab:AddLabel("CurrentTime", { Text = "Local time: 00:00", DoesWrap = true })
			SessionTab:AddLabel("SpentTime", { Text = "Session time: 0m 0s", DoesWrap = true })
			SessionTab:AddLabel("ServerPlayers", { Text = "Server players: 0/0", DoesWrap = true })
			SessionTab:AddLabel("TogglesCurrentlyOn", { Text = "Enabled toggles: 0", DoesWrap = true })
			SessionTab:AddLabel("LabelHi", { Text = "Kicked players: 0", DoesWrap = true })

			LicenseTab:AddLabel({ Text = ("Licensed to: <b>%s</b>"):format(localPlayer.DisplayName), DoesWrap = true })
			LicenseTab:AddLabel({ Text = ("User ID: <b>%d</b>"):format(localPlayer.UserId), DoesWrap = true })
			LicenseTab:AddDivider("License")
			LicenseTab:AddLabel({ Text = "Status: <b>Active</b>", DoesWrap = true })
			LicenseTab:AddLabel({ Text = "Script: <b>Resonance</b>", DoesWrap = true })
			LicenseTab:AddLabel({ Text = "Build: <b>v2.10</b>", DoesWrap = true })

			UsageTab:AddDivider("This Session")
			UsageTab:AddLabel({ Text = ("Started at: <b>%s</b>"):format(os.date("%H:%M")), DoesWrap = true })
			UsageTab:AddLabel("ServerHopsCount", { Text = "Server hops: <b>0</b>", DoesWrap = true })
			UsageTab:AddDivider("Script")
			UsageTab:AddLabel({ Text = "Build: <b>v2.10</b>", DoesWrap = true })
			UsageTab:AddLabel({ Text = "Interface: <b>Resonance UI</b>", DoesWrap = true })
		end

		api.UpdateEnabledToggleCount = function()
			local num36 = 0

			for _, value22 in toggles, nil, nil do
				if value22 and value22.Value then
					num36 += 1
				end
			end

			if uiLib.Labels.TogglesCurrentlyOn then
				local togglesCurrentlyOn = uiLib.Labels.TogglesCurrentlyOn
				local setText = togglesCurrentlyOn.SetText
				local text5 = ("Enabled toggles: <b>%*</b>"):format(num36)
				setText(togglesCurrentlyOn, text5)
			end
		end

		task.spawn(function()
			local value22 = nil
			local value23 = nil
			local value24 = nil
			local value38 = nil
			local value39 = nil

			while task.wait(0.1) and Watermark and Watermark.Label and Watermark.Label.Parent do
				if unloaded then
					return
				end
				local value25 = os.date("%H:%M")
				local blackHoles = configValues.BlackHoles
				local num36 = math.floor(tick() - now2)

				if value25 ~= value22 then
					local currentTime = uiLib.Labels.CurrentTime
					local setText = currentTime.SetText
					local text5 = ("Local time: <b>%*</b>"):format(value25)
					setText(currentTime, text5)
					value22 = value25
				end

				if blackHoles ~= value23 then
					local labelHi = uiLib.Labels.LabelHi
					local setText = labelHi.SetText
					local text5 = ("Kicked players: <b>%*</b>"):format(blackHoles)
					setText(labelHi, text5)
					value23 = blackHoles
				end

				if num36 ~= value24 then
					local spentTime = uiLib.Labels.SpentTime
					local setText = spentTime.SetText
					local text5 = ("Session time: <b>%dm %ds</b>"):format(num36 // 60, num36 % 60)
					setText(spentTime, text5)
					value24 = num36
				end

				local serverPlayers = #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers)

				if serverPlayers ~= value38 and uiLib.Labels.ServerPlayers then
					local serverPlayersLabel = uiLib.Labels.ServerPlayers
					local setText = serverPlayersLabel.SetText
					setText(serverPlayersLabel, ("Server players: <b>%*</b>"):format(serverPlayers))
					value38 = serverPlayers
				end

				local serverHops = sharedState.ServerHop.Attempts or 0

				if serverHops ~= value39 and uiLib.Labels.ServerHopsCount then
					local serverHopsLabel = uiLib.Labels.ServerHopsCount
					local setText = serverHopsLabel.SetText
					setText(serverHopsLabel, ("Server hops: <b>%d</b>"):format(serverHops))
					value39 = serverHops
				end
			end
		end)

		do
			local Script = tabPages.Home:AddRightTabbox("Server", "server")
			local ServerActions = Script:AddTab("Actions", "mouse-pointer-click")
			local ServerHopTab = Script:AddTab("Server-hop", "server")

					ServerActions:AddButton({
				Text = "Unload Script",
						Icon = "log-out",
				Func = function()
					uiLib:Unload()
				end,
				DoubleClick = true,
			})

			ServerActions:AddButton({
				Text = "Rejoin",
						Icon = "rotate-ccw",
				Func = function()
					api.Rejoin(featureState.RejoinWithAntiLag ~= false, featureState.RejoinWithScript)
				end,
				DoubleClick = true,
			})

			sharedState.ServerHop.Button = ServerActions:AddButton({
				Text = "Server-hop",
						Icon = "server",
				Func = function()
					if sharedState.ServerHop.Busy or sharedState.ServerHop.Pending or sharedState.ServerHop.Retrying then
						api.CancelServerHop()
					else
						sharedState.ServerHop.Attempts = (sharedState.ServerHop.Attempts or 0) + 1
						task.defer(api.ServerHop, featureState.RejoinWithAntiLag ~= false, featureState.RejoinWithScript)
					end
				end,
				DoubleClick = true,
			})

			ServerActions:AddDivider("Options")

			ServerActions:AddToggle("AutoRj", {
				Text = "Auto Rejoin",
				Tooltip = "Rejoins immediately as soon as you get kicked",
				Callback = function(autoRejoin)
					featureState.AutoRejoin = autoRejoin
				end,
			})

			ServerActions:AddToggle("RejoinWithAntiLag", {
				Text = "Join with Anti-Lag",
				Tooltip = "Queues anti-lag on next teleport (server-hop or rejoin)",
				Default = true,
				Callback = function(rejoinWithAntiLag)
					featureState.RejoinWithAntiLag = rejoinWithAntiLag
				end,
			})

			ServerActions:AddToggle("RejoinWithScript", {
				Text = "Join with script",
				Tooltip = "Executes the script for you after teleporting (server-hop or rejoin)",
				Callback = function(rejoinWithScript)
					if not reloadPath and rejoinWithScript then
						featureState.RejoinWithScript = false

						task.defer(function()
							toggles.RejoinWithScript:SetValue(false)
						end)

						notify("Local reload is unavailable: this executor must support readfile and writefile")
						return
					end

					featureState.RejoinWithScript = rejoinWithScript
				end,
			})

						ServerHopTab:AddDropdown("ServerHopRegion", {
				Values = sharedState.ServerHop.RegionNames,
				Default = 1,
				Multi = false,
				Searchable = true,
				Text = "Preferred Region",
				Tooltip = "Chooses the closest datacenter inside the selected continent; Automatic chooses the closest continent first",
				Callback = function(serverHopRegion)
					configValues.ServerHopRegion = serverHopRegion
				end,
			})

			ServerHopTab:AddDropdown("ServerHopSort", {
				Values = {
					"Closest Datacenter",
					"Lowest Players",
					"Highest Players",
					"Highest FPS",
					"Random",
				},
			ValueImages = {
				["Closest Datacenter"] = "locate-fixed",
				["Lowest Players"] = "users-round",
				["Highest Players"] = "users",
				["Highest FPS"] = "gauge",
				["Random"] = "sparkles",
			},
				Default = 1,
				Multi = false,
				Text = "Selection",
				Callback = function(serverHopSort)
					configValues.ServerHopSort = serverHopSort
				end,
			})

			ServerHopTab:AddSlider("ServerHopMinPlayers", {
				Text = "Minimum Players",
				Default = 0,
				Min = 0,
				Max = Players.MaxPlayers,
				Rounding = 0,
				Compact = true,
				Callback = function(serverHopMinPlayers)
					configValues.ServerHopMinPlayers = serverHopMinPlayers
				end,
			})

			ServerHopTab:AddSlider("ServerHopMaxPlayers", {
				Text = "Maximum Players",
				Default = Players.MaxPlayers,
				Min = 0,
				Max = Players.MaxPlayers,
				Rounding = 0,
				Compact = true,
				Callback = function(serverHopMaxPlayers)
					configValues.ServerHopMaxPlayers = serverHopMaxPlayers
				end,
			})

			ServerHopTab:AddDivider("Server-Hop Timer")

			ServerHopTab:AddSlider("AutoServerHopTime", {
				Text = "Server-hop after",
				Default = 30,
				Min = 1,
				Max = 360,
				Rounding = 0,
				Suffix = " seconds",
				Compact = true,
				Callback = function(autoServerHopTime)
					configValues.AutoServerHopTime = autoServerHopTime

					if featureState.AutoServerHop then
						api.ScheduleAutoServerHop()
					end
				end,
			})

			ServerHopTab:AddToggle("AutoServerHop", {
				Text = "Auto Server-Hop",
				Tooltip = "Automatically server-hops after the selected time",
				Callback = function(autoServerHop)
					featureState.AutoServerHop = autoServerHop
					api.ScheduleAutoServerHop()
				end,
			})
		end

		do
			local Values = tabPages.Player:AddLeftGroupbox("Values", "user")

			Values:AddSlider("WalkspeedS", {
				Text = "Walk Speed",
				Default = 16,
				Min = 5,
				Max = 1000,
				Callback = function(walkSpeed)
					configValues.WalkSpeed = walkSpeed
				end,
			})

			Values:AddSlider("JumpPowerS", {
				Text = "Jump Power",
				Default = 24,
				Min = 24,
				Max = 1000,
				Callback = function(jumpPower)
					configValues.JumpPower = jumpPower
				end,
			})

			Values:AddSlider("FlightSpeedS", {
				Text = "Flight Speed",
				Default = 1,
				Min = 1,
				Max = 20,
				Callback = function(flightSpeed)
					configValues.FlightSpeed = flightSpeed
				end,
			})

			Values:AddSlider("SpinS", {
				Text = "Spin Speed",
				Default = 15,
				Min = 5,
				Max = 1000,
				Callback = function(spinSpeed)
					configValues.SpinSpeed = spinSpeed
				end,
			})
		end

		do
			local Character = tabPages.Player:AddLeftGroupbox("Character", "badge")

			Character:AddToggle("FlyT", {
				Text = "Flight",
				Default = false,
				Callback = function(flight)
					featureState.Flight = flight
					api.SetRuntimeConnection("Flight", RunService.RenderStepped, flight, api.UpdateFlight)

					if not flight then
						api.StopFly()
					end
				end,
			}):AddKeyPicker("FlightKey", { Text = "Flight", Mode = "Toggle", NoUI = false, SyncToggleState = true })

			Character:AddToggle("WalkspeedT", {
				Text = "Walkspeed",
				Default = false,
				Callback = function(walkSpeed)
					featureState.WalkSpeed = walkSpeed
					api.SetRuntimeConnection("WalkSpeed", RunService.Heartbeat, walkSpeed, api.UpdateWalkSpeed)

					if not walkSpeed and parent then
						local humanoidCreature = parent and parent:FindFirstChild("HumanoidCreature")

						if humanoidCreature then
							humanoidCreature.WalkSpeed = 20
						end
					end
				end,
			}):AddKeyPicker("WSKey", { Text = "Walkspeed", Mode = "Toggle", NoUI = false, SyncToggleState = true })

			Character:AddToggle("JumpPowerT", {
				Text = "Jump Power",
				Default = false,
				Callback = function(jumpPower)
					featureState.JumpPower = jumpPower
					api.WakeRuntimeGate("MovementPhysics")
				end,
			}):AddKeyPicker("JPKey", { Text = "Jump Power", Mode = "Toggle", NoUI = true, SyncToggleState = true })

			Character:AddToggle("SpinT", {
				Text = "Character Spin",
				Default = false,
				Callback = function()
					local bodyAngularVelocity = Instance.new("BodyAngularVelocity")
					bodyAngularVelocity.MaxTorque = Vector3.new(0, math.huge, 0)

					task.spawn(function()
						while toggles.SpinT.Value do
							local value22, value23, value24 = api.Char()

							if value23 then
								bodyAngularVelocity.Parent = value23
								bodyAngularVelocity.AngularVelocity = Vector3.new(0, options.SpinS.Value, 0)
							end

							if value24 then
								value24.AutoRotate = false
							end

							task.wait()
						end

						bodyAngularVelocity:Destroy()
						local value22, value23, value24 = api.Char()

						if value24 then
							value24.AutoRotate = true
						end
					end)
				end,
			}):AddKeyPicker("CSKey", { Text = "Character Spin", Mode = "Toggle", NoUI = true, SyncToggleState = true })

			Character:AddDivider()

			Character:AddToggle("NoclipT", {
				Text = "Noclip",
				Default = false,
				Callback = function(noclip)
					featureState.Noclip = noclip
					api.WakeRuntimeGate("MovementPhysics")

					if not noclip then
						local value22 = api.Char()

						if value22 then
							api.ToggleCollisions(value22, true)
						end
					end
				end,
			}):AddKeyPicker("NCKey", { Text = "Noclip", Mode = "Toggle", NoUI = false, SyncToggleState = true })

			Character:AddToggle("InfJumpT", {
				Text = "Inf Jump",
				Default = false,
				Callback = function(infJump)
					featureState.InfJump = infJump
				end,
			}):AddKeyPicker("IJKey", { Text = "Inf Jump", Mode = "Toggle", NoUI = true, SyncToggleState = true })

			Character:AddDropdown("JerkOffStyle", {
				Values = { "Default", "IY" },
			ValueImages = {
				["Default"] = "person-standing",
				["IY"] = "sparkles",
			},
				Default = 1,
				Multi = false,
				Text = "Jerk Off Style",
				Callback = function(jerkOffStyle)
					configValues.JerkOffStyle = jerkOffStyle
				end,
			})

			Character:AddToggle("JerkOffT", {
				Text = "Jerk Off",
				Default = false,
				Callback = function(jerkOff)
					featureState.JerkOff = jerkOff
					local value22, value23, value24 = api.Char()
					local value25 = value24
					local animation = Instance.new("Animation")
					animation.Name = "JerkOff"
					local animator = value25:WaitForChild("Animator", 2)
					local jerkOffStyle = configValues.JerkOffStyle

					if jerkOffStyle == "IY" and value24.RigType == Enum.HumanoidRigType.R15 then
						animation.AnimationId = "rbxassetid://698251653"
					elseif jerkOffStyle == "IY" then
						animation.AnimationId = "rbxassetid://72042024"
					else
						animation.AnimationId = "rbxassetid://168268306"
					end
					local value26 = animator:LoadAnimation(animation)
					value26:Play()

					while task.wait(0.1) and featureState.JerkOff and not unloaded do
						if value25.Health == 0 then
							value26:Stop()
							local result = localPlayer.CharacterAdded:Wait()

							while true do
								task.wait()
								if not (result:FindFirstChild("Humanoid") and result:FindFirstChild("HumanoidRootPart")) then
									continue
								end
								break
							end

							local value27, value28, value29 = api.Char()
							value25 = value29
							value26 = value25:WaitForChild("Animator", 2):LoadAnimation(animation)
							value26:Play()
						end

						value26.TimePosition = 0.3
					end

					value26:Stop()
				end,
			}):AddKeyPicker("JerkOffK", { Text = "Jerk Off", Mode = "Toggle", NoUI = false, SyncToggleState = true })

			Character:AddDivider()

			Character:AddToggle("DesyncT", {
				Text = "Position Desync",
				Default = false,
				Tooltip = "Basically invisibility (makes your character stay still for other players, but not for the server)",
				Disabled = not api.DesyncSupported,
				Risky = true,
				DisabledTooltip = "Your exploit does not support this feature",
				Callback = api.SetDesync,
			}):AddKeyPicker("DesyncKey", {
				Text = "Position Desync",
				Default = nil,
				Mode = "Toggle",
				NoUI = false,
				SyncToggleState = true,
			})

			Character:AddLabel("Only use this if you have >= 100FPS!", true)
		end

		do
			local Teleporting = tabPages.Player:AddRightGroupbox("Teleporting", "house")

			Teleporting:AddDropdown("TeleportToDropdown", {
				Values = sharedState.TeleportLocations,
				Default = 1,
				Multi = false,
				Text = "Location",
				Callback = function(teleportLocation)
					configValues.TeleportLocation = teleportLocation
				end,
			})

			Teleporting:AddToggle("MakeSpawnLoc", {
				Text = "Make Spawn Location",
				Default = false,
				Callback = function(arg)
					if not arg then
						return
					end

					local connection = localPlayer.CharacterAdded:Connect(function(character)
						local teleportLocation = configValues.TeleportLocation
						if not teleportLocation then
							return
						end
						local humanoidRootPart = character:WaitForChild("HumanoidRootPart", 0.5)

						if humanoidRootPart then
							api.Teleport(humanoidRootPart, teleportLocation)
						end
					end)

					repeat
						task.wait()
					until not toggles.MakeSpawnLoc.Value

					connection:Disconnect()
				end,
			})

			Teleporting:AddToggle("LoopTPToLoc", {
				Text = "Loop TP to Location",
				Default = false,
				Callback = function(loopTpLocation)
					featureState.LoopTpLocation = loopTpLocation

					task.spawn(function()
						while featureState.LoopTpLocation and task.wait() do
							local value22, value23 = api.Char()

							if value22 and value23 then
								api.Teleport(value23, configValues.TeleportLocation.CFrame + Vector3.new(0, 10, 0))
							end
						end
					end)
				end,
			})
		end

		do
			local Players2 = tabPages.Player:AddRightGroupbox("Players", "users")
			api.CreatePlayerDropdown(Players2, "TeleportTargets", sharedState.SelectedTeleportPlayers, false, false)

			Players2:AddToggle("LoopSpectatePlayer", {
				Text = "Spectate Player",
				Default = false,
				Callback = function()
					task.spawn(function()
						while toggles.LoopSpectatePlayer.Value and task.wait() do
							local value22, value23, value24 = api.Char()
							local value25, value26, value27 = api.Char(options.TeleportTargetsDropdown.Value)

							if value23 and value26 and value27 then
								currentCamera.CameraSubject = value27
							else
								currentCamera.CameraSubject = value24
							end
						end

						local value22, value23, value24 = api.Char()

						if value24 then
							currentCamera.CameraSubject = value24
						end
					end)
				end,
			}):AddKeyPicker("SpectateKey", { Text = "Spectate Player", Mode = "Toggle", NoUI = true, SyncToggleState = true })

			Players2:AddToggle("LoopTPToPlayer", {
				Text = "Loop TP to Player",
				Default = false,
				Callback = function()
					while toggles.LoopTPToPlayer.Value and task.wait() do
						local value22
						value22, value22 = api.Char()
						local value23, value24 = api.Char(options.TeleportTargetsDropdown.Value)

						if value22 and value24 then
							value22.CFrame = value24.CFrame * CFrame.new(0, 0, 2)
						end
					end
				end,
			})
		end

		do
			local value22 = tabPages.Player:AddRightGroupbox("Look Event Figures", "person-standing")

			value22:AddDropdown("LookFigure", {
				Text = "Figure",
				Values = { "Sideways", "Upside Down" },
			ValueImages = {
				["Sideways"] = "rotate-cw",
				["Upside Down"] = "rotate-ccw",
			},
				Default = sharedState.LookFigures.Figure,
				Multi = false,
				Callback = function(figure)
					sharedState.LookFigures.Figure = figure

					if sharedState.LookFigures.Enabled then
						api.UpdateLookFigures(0)
					end
				end,
			})

			value22:AddToggle("LookFigures", { Text = "Enabled", Default = false, Callback = api.SetLookFigures })

			value22:AddToggle("LookFiguresPreview", {
				Text = "Show Locally",
				Default = true,
				Callback = function(preview)
					sharedState.LookFigures.Preview = preview

					if sharedState.LookFigures.Enabled then
						api.UpdateLookFigures(0)
					end
				end,
			})
		end

		do
			local Animations = tabPages.Player:AddRightGroupbox("Animations", "audio-lines")

			local table16 = {
				Struggle = "rbxassetid://7047322890",
				Faint = "rbxassetid://181526230",
				["Floor Faint"] = "rbxassetid://181525546",
				Levitate = "rbxassetid://313762630",
				Spinner = "rbxassetid://188632011",
				["Spin Dance"] = "rbxassetid://429730430",
				["Spin Dance 2"] = "rbxassetid://186934910",
				["Float Sit"] = "rbxassetid://179224234",
				Scared = "rbxassetid://180612465",
				["Floating Head"] = "rbxassetid://121572214",
				Crouch = "rbxassetid://182724289",
				["Moving Dance"] = "rbxassetid://429703734",
				["Bow Down"] = "rbxassetid://204292303",
				["Sword Slam"] = "rbxassetid://204295235",
				Insane = "rbxassetid://33796059",
				["Mega Insane"] = "rbxassetid://184574340",
				["Sword Slice"] = "rbxassetid://35978879",
				["Loop Head"] = "rbxassetid://35154961",
				["Floor Crawl"] = "rbxassetid://282574440",
				["Dino Walk"] = "rbxassetid://204328711",
				["Weird Back"] = "rbxassetid://215384594",
				["Moon Dance"] = "rbxassetid://45834924",
				["Full Punch"] = "rbxassetid://204062532",
				["Full Swing"] = "rbxassetid://218504594",
				["Arm Turbine"] = "rbxassetid://259438880",
				["Barrel Roll"] = "rbxassetid://136801964",
				["Arm Detach"] = "rbxassetid://33169583",
				["Insane Arms"] = "rbxassetid://27432691",
			}

			local table17 = {}

			for k, value22 in pairs(table16) do
				table.insert(table17, k)
				sharedState.AnimationWhitelist[value22:match("%d+")] = true
			end

			table.sort(table17)

			local AnimationToPlay = Animations:AddDropdown("AnimationToPlay", {
				Values = table17,
				Default = 1,
				Multi = false,
				Searchable = true,
				Text = "Animation to Play",
			})

			local AnimS = Animations:AddSlider("AnimS", { Text = "Animation Speed", Default = 1, Min = 0, Max = 100 })
			local value22 = nil
			local text5 = "Struggle"

			local function func21()
				if value22 then
					value22:Stop()
					value22:Destroy()
					value22 = nil
				end
			end

			local function func22(arg)
				func21()
				if not (toggles.AnimationToggle and toggles.AnimationToggle.Value) then
					return
				end
				local character = localPlayer.Character
				if not character then
					return
				end
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if not humanoid then
					return
				end
				local animator = humanoid:FindFirstChildOfClass("Animator")
				if not animator then
					return
				end
				local value23 = table16[arg]
				if not value23 then
					return
				end
				local animation = Instance.new("Animation")
				animation.AnimationId = value23
				value22 = animator:LoadAnimation(animation)
				value22.Looped = true
				value22:Play()
				value22:AdjustSpeed(AnimS.Value)
				text5 = arg
			end

			local function func23()
				if text5 then
					func22(text5)
				end
			end

			Animations:AddToggle("AnimationToggle", {
				Text = "Toggle Animation",
				Default = false,
				Callback = function(arg)
					if not arg then
						func21()
					else
						func23()
					end
				end,
			})

			AnimS:OnChanged(function()
				if value22 then
					value22:AdjustSpeed(AnimS.Value)
				end
			end)

			AnimationToPlay:OnChanged(function(arg)
				text5 = arg

				if toggles.AnimationToggle and toggles.AnimationToggle.Value then
					func22(AnimationToPlay.Value)
				end
			end)

			localPlayer.CharacterAdded:Connect(function()
				task.wait(1)

				if toggles.AnimationToggle and toggles.AnimationToggle.Value then
					func21()
					func22(AnimationToPlay.Value)
				end
			end)
		end
	end

	do
		local Line = tabPages.Combat:AddRightGroupbox("Line", "spline")

		Line:AddSlider("ExtSpeedSlider", {
			Text = "Extend speed",
			Default = 1,
			Min = 1,
			Max = 15,
			Rounding = 0,
			Compact = true,
			Callback = function(increaseLineDistance)
				configValues.IncreaseLineDistance = increaseLineDistance
			end,
		})

		Line:AddToggle("ExtLineToggle", {
			Text = "Toggle Extend Line",
			Default = false,
			Callback = function(moreLineExtend)
				featureState.MoreLineExtend = moreLineExtend
			end,
		})

		Line:AddDivider()

		Line:AddSlider("SupStrengthSlider", {
			Text = "Strength",
			Default = 400,
			Min = 300,
			Max = 5000,
			Rounding = 0,
			Compact = true,
			Callback = function(superStrength)
				configValues.SuperStrength = superStrength
			end,
		})

		Line:AddToggle("SupStrength", {
			Text = "Super Strength",
			Default = false,
			Callback = function(superStrength)
				featureState.SuperStrength = superStrength
			end,
		})
	end

	do
		local value20 = tabPages.Combat:AddRightTabbox("Server Lag", "gauge")
		local Lines = value20:AddTab("Lines", "spline")

		Lines:AddToggle("LineLagToggle", {
			Text = "Line-Lag Server",
			Default = false,
			DisabledTooltip = "This function is currently being managed by another function.",
			Callback = function(arg)
				api.SetRuntimeToggle("LagServer", arg)

				if not arg then
					task.wait(0.1)
					remotes.CreateGrabLine:FireServer()
				end
			end,
		}):AddKeyPicker("LineLagKey", {
			Text = "Line-Lag Server",
			Default = nil,
			Mode = "Toggle",
			NoUI = false,
			SyncToggleState = true,
		})

		Lines:AddSlider("LineLagSSlider", {
			Text = "Lag Strength",
			Default = 11,
			Min = 1,
			Max = 11,
			Rounding = 0,
			Compact = true,
			Callback = function(lagLines)
				configValues.LagLines = lagLines
			end,
		})

		Lines:AddDivider()

		Lines:AddToggle("CrazyLineToggle", {
			Text = "Crazy Line",
			Tooltip = "Spams lines on everybody on the server (you don't see it)",
			Default = false,
			Callback = function()
				task.spawn(function()
					while toggles.CrazyLineToggle.Value do
						for _, value21 in pairs(sharedState.PlayerList) do
							if value21 ~= localPlayer then
								local torso = api.Char(value21)
								torso = torso and torso:FindFirstChild("Torso")

								if torso then
									remotes.CreateGrabLine:FireServer(torso, CFrame.identity)
									waitAtLeast(options.SoftLagSlider.Value)
								end
							end
						end
					end
				end)
			end,
		})

		Lines:AddSlider("SoftLagSlider", {
			Text = "Speed (seconds)",
			Default = 0.04,
			Min = 0,
			Max = 0.5,
			Rounding = 2,
			Compact = true,
		})

		Lines:AddButton({
			Text = "Off Server",
			Risky = true,
			Tooltip = "Tries to take the whole server down (extreme)",
			Func = function()
				local repStorage = game:GetService("ReplicatedStorage")
				local updTextures = repStorage:WaitForChild("DataEvents"):WaitForChild("UpdateTexturesChoice")

				updTextures:FireServer(string.rep("A", 5000000))

				local dataRemote = repStorage.DataEvents:WaitForChild("DataRemoteEvent")

				for _ = 1, 1000000 do
					dataRemote:FireServer()
				end
			end,
		})

		local Packets = value20:AddTab("Packets", "package")

		Packets:AddToggle("PacketLagToggle", {
			Text = "Packet-Lag Server",
			Default = false,
			Risky = true,
			Tooltip = "Only use if you know what you're doing!",
			Callback = function(packetLagServer)
				featureState.PacketLagServer = packetLagServer
				local packet = remotes.Packet
				if not packet then
					return
				end

				task.spawn(function()
					while featureState.PacketLagServer do
						local num36 = #configValues.PacketPrefix
						packet:FireServer(configValues.PacketPrefix .. string.rep("0", math.floor(configValues.Packets * 1000000) - num36))
						waitAtLeast(configValues.PacketDelay)
					end
				end)
			end,
		}):AddKeyPicker("PacketLagKey", {
			Text = "Packet-Lag Server",
			Default = nil,
			Mode = "Toggle",
			NoUI = false,
			Risky = true,
			SyncToggleState = true,
		})

		Packets:AddButton({
			Text = "Send One Packet",
			Risky = true,
			Tooltip = "Only use if you know what you're doing!",
			Func = function()
				local packet = remotes.Packet
				if not packet then
					return
				end
				local num36 = #configValues.PacketPrefix
				packet:FireServer(configValues.PacketPrefix .. string.rep("0", math.floor(configValues.Packets * 1000000) - num36))
			end,
		}):AddKeyPicker("OnePacketKey", { Text = "Packet Once", Default = nil, Mode = "Press", NoUI = true })

		Packets:AddDivider()

		Packets:AddSlider("PacketLagSlider", {
			Text = "Packet Size",
			Default = 0.35,
			Min = 0.05,
			Max = 9.8,
			Rounding = 2,
			Compact = true,
			Suffix = " MB",
			Callback = function(packets)
				configValues.Packets = packets
			end,
		})

		Packets:AddSlider("PacketLagSlider2", {
			Text = "Sending Delay",
			Default = 0.1,
			Min = 0,
			Max = 5,
			Rounding = 2,
			Compact = true,
			Suffix = " seconds",
			Callback = function(packetDelay)
				configValues.PacketDelay = packetDelay
			end,
		})

		Packets:AddInput("CustomPacketPrefix", {
			Text = "Custom Prefix",
			Tooltip = "If exploiters have a packet detector, this prefix will show up for them if the detector shows the text",
			ClearTextOnFocus = false,
			Callback = function(arg)
				configValues.PacketPrefix = tostring(arg)
			end,
		})

		local Lobotomy = value20:AddTab("Lobotomy", "flask-conical")
		local value21 = nil

		value21 = Lobotomy:AddButton({
			Text = "Break Server (Lobotomy)",
			Tooltip = "This requires GUCCI Anti-Grab to be on! Breaks the server's grabs, casinos, etc.",
			Func = function()
				if not featureState.GucciAntiGrab then
					return notify("Turn on GUCCI Anti-Grab in the Shield Tab for this to work!", "Lobotomy")
				end
				local value22, value23, value24 = api.Char()
				if not value23 or not value24 or value24.Health == 0 then
					return notify("Can't do lobotomy because of your character being unavailable!", "Lobotomy")
				end
				local loboStrength = configValues.LoboStrength
				value21:SetDisabled(true)
				toggles.GucciAntiGrab:SetDisabled(true)
				notify("This will take some time, please wait...", "Lobotomy")

				for i = 0, loboStrength * 45 do
					if i % 5 == 0 then
						task.wait()
					end

					remotes.RagdollRemote:FireServer(value23, 0)
				end

				toggles.GucciAntiGrab:SetDisabled(false)
				toggles.GucciAntiGrab:SetValue(false)
				value24.Sit = true
				task.wait(0.1)
				value24.Sit = false
				notify("Lobotomy has been done! Now you can't spawn anything, and when you grab someone, they get frozen in animation! Keep in mind that if you die, it will stop.", "Lobotomy")
				value21:SetDisabled(false)
			end,
		})

		Lobotomy:AddDivider()

		Lobotomy:AddSlider("LoboStrengthSl", {
			Text = "Length",
			Default = 500,
			Min = 450,
			Max = 1500,
			Rounding = 0,
			Compact = true,
			Callback = function(arg)
				configValues.LoboStrength = arg / 3
			end,
		})
	end

	do
		local Grabs = tabPages.Combat:AddLeftGroupbox("Grabs", "hand-grab")

		Grabs:AddDropdown("GrabsDropdown", {
			Values = {
				"Invisible",
				"Kill",
				"Void",
				"Kick",
				"Spin",
				"Fling",
				"Teleport to Spawn",
				"Unstick",
				"Ragdoll",
				"Massless",
				"Infinite",
				"Noclip",
			},
			ValueImages = {
				["Invisible"] = "ghost",
				["Kill"] = "skull",
				["Void"] = "eye-off",
				["Kick"] = "footprints",
				["Spin"] = "rotate-cw",
				["Fling"] = "tornado",
				["Teleport to Spawn"] = "waypoints",
				["Unstick"] = "unlink",
				["Ragdoll"] = "person-standing",
				["Massless"] = "feather",
				["Infinite"] = "infinity",
				["Noclip"] = "circle-off",
			},
			Multi = true,
			AllowNull = true,
			Searchable = true,
			Text = "Grabs",
			Tooltip = "What will you do to the things that you grab with a line",
			Callback = function(grabs)
				sharedState.Grabs = grabs
			end,
		})

		Grabs:AddToggle("ToggleGrabs", {
			Text = "Toggle Grabs",
			Default = false,
			Callback = function(grab)
				featureState.Grab = grab
			end,
		})

		local value20 = Grabs:AddDependencyBox()
		value20:SetupDependencies({ { options.GrabsDropdown, "Unstick" } })
		value20:AddDivider()

		value20:AddDropdown("UnstickGrabDD", {
			Values = { "All Toys Near", "Only Sticked" },
			ValueImages = {
				["All Toys Near"] = "toy-brick",
				["Only Sticked"] = "unlink",
			},
			Default = 1,
			AllowNull = false,
			Multi = false,
			Searchable = true,
			Text = "Unstick Grab",
			Tooltip = "What toys to unstick from the player",
			Callback = function(unstickGrab)
				configValues.UnstickGrab = unstickGrab
			end,
		})
	end

	do
		local Auras = tabPages.Combat:AddLeftGroupbox("Auras", "salad")

		Auras:AddDropdown("AurasDropdown", {
			Values = {
				"Kill",
				"Void",
				"Kick [Slow]",
				"Magnetic",
				"Fling",
				"Sky",
				"Delete Limbs",
				"Teleport to Spawn",
				"Grab",
				"Anchor",
				"Unstick",
				"Ragdoll",
				"Banana Ragdoll",
				"Blob-Grab",
				"Blob-Kill",
				"Blob-Kick",
			},
			ValueImages = {
				Kill = "skull",
				Void = "eye-off",
				["Kick [Slow]"] = "footprints",
				Magnetic = "magnet",
				Fling = "tornado",
				Sky = "cloud",
				["Delete Limbs"] = "accessibility",
				["Teleport to Spawn"] = "waypoints",
				Grab = "hand-grab",
				Anchor = "anchor",
				Unstick = "unlink",
				Ragdoll = "person-standing",
				["Banana Ragdoll"] = "banana",
				["Blob-Grab"] = "hand-grab",
				["Blob-Kill"] = "skull",
				["Blob-Kick"] = "footprints",
			},
			Multi = true,
			AllowNull = true,
			Searchable = true,
			Text = "Auras",
			Tooltip = "What will you do to the PLAYERS that are near you at the selected distance",
			Callback = function(auras)
				sharedState.Auras = auras
			end,
		})

		Auras:AddSlider("AuraSlider", {
			Text = "Aura Distance",
			Default = 25,
			Min = 5,
			Max = 31,
			Rounding = 0,
			Compact = true,
			Callback = function(auraDistance)
				configValues.AuraDistance = auraDistance
				api.UpdateAuraVisualSettings()
			end,
		})

		Auras:AddSlider("MagneticAuraSpeedSlider", {
			Text = "Magnetic Speed",
			Default = 40,
			Min = 5,
			Max = 150,
			Rounding = 0,
			Compact = true,
			Suffix = " studs/s",
			Tooltip = "How fast the Magnetic aura pulls nearby players toward you",
			Callback = function(magneticAuraSpeed)
				configValues.MagneticAuraSpeed = magneticAuraSpeed
			end,
		})

		Auras:AddToggle("ToggleAuras", {
			Text = "Toggle Auras",
			Default = false,
			Callback = function(arg)
				api.SetRuntimeToggle("Aura", arg)
				api.RefreshAuraVisuals()
			end,
		})

		Auras:AddToggle("AuraVisualizer", {
			Text = "Show Aura Radius",
			Default = false,
			Callback = function(auraVisualizer)
				featureState.AuraVisualizer = auraVisualizer
				api.RefreshAuraVisuals()
			end,
		}):AddColorPicker("AuraVisualColor", {
			Default = sharedState.AuraVisualSettings.AuraColor,
			Title = "Aura Color",
			Callback = function(auraColor)
				sharedState.AuraVisualSettings.AuraColor = auraColor
				api.UpdateAuraVisualSettings()
			end,
		})

		Auras:AddToggle("ExcludeT", {
			Text = "Exclude Targets",
			Default = true,
			Callback = function(excludeTarget)
				featureState.ExcludeTarget = excludeTarget
			end,
		})

		local value20 = Auras:AddDependencyBox()
		value20:SetupDependencies({ { options.AurasDropdown, "Delete Limbs" } })
		value20:AddDivider("Delete Limb Settings")

		value20:AddDropdown("BLAuraDropdown", {
			Values = { "Legs", "Arms", "All" },
			ValueImages = {
				["Legs"] = "footprints",
				["Arms"] = "hand",
				["All"] = "accessibility",
			},
			Default = 3,
			Multi = false,
			Searchable = true,
			Text = "Limbs to delete",
			Tooltip = "What limbs will you delete in the delete limbs aura",
			Callback = function(targetedLimbAura)
				configValues.TargetedLimbAura = targetedLimbAura
			end,
		})
	end

	do
		local value20 = tabPages.Combat:AddLeftGroupbox("Toy Auras", "shapes")

		value20:AddDropdown("TAurasDropdown", {
			Values = { "Destroy", "Fling", "Teleport to Spawn", "Bounce", "Anchor" },
			ValueImages = {
				["Destroy"] = "bomb",
				["Fling"] = "tornado",
				["Teleport to Spawn"] = "waypoints",
				["Bounce"] = "activity",
				["Anchor"] = "anchor",
			},
			Multi = true,
			AllowNull = true,
			Searchable = true,
			Text = "Auras",
			Tooltip = "What will you do to the TOYS that are near you",
			Callback = function(toyAuras)
				sharedState.ToyAuras = toyAuras
				api.WakeRuntimeGate("ToyAuraEffects")
			end,
		})

		value20:AddSlider("ToyAuraDistance", {
			Text = "Aura Distance",
			Default = configValues.ToyAuraDistance,
			Min = 5,
			Max = 31,
			Rounding = 0,
			Compact = true,
			Callback = function(toyAuraDistance)
				configValues.ToyAuraDistance = toyAuraDistance
				api.UpdateAuraVisualSettings()
			end,
		})

		value20:AddToggle("ToggleTAuras", {
			Text = "Toggle Toy Auras",
			Default = false,
			Callback = function(toyAuras)
				featureState.ToyAuras = toyAuras
				api.WakeRuntimeGate("ToyAuraEffects")
				api.RefreshAuraVisuals()
			end,
		})

		value20:AddToggle("ToyAuraVisualizer", {
			Text = "Show Toy Aura Radius",
			Default = false,
			Callback = function(toyAuraVisualizer)
				featureState.ToyAuraVisualizer = toyAuraVisualizer
				api.RefreshAuraVisuals()
			end,
		}):AddColorPicker("ToyAuraVisualColor", {
			Default = sharedState.AuraVisualSettings.ToyAuraColor,
			Title = "Toy Aura Color",
			Callback = function(toyAuraColor)
				sharedState.AuraVisualSettings.ToyAuraColor = toyAuraColor
				api.UpdateAuraVisualSettings()
			end,
		})
	end

	do
		local Antis = tabPages.Invincibility:AddLeftGroupbox("Antis", "brick-wall-shield")

		Antis:AddToggle("AntiGrab", {
			Text = "Anti Grab",
			Default = false,
			Tooltip = "The most default anti-grab",
			Callback = function(antiGrab)
				featureState.AntiGrab = antiGrab
				api.AntiGrab()
			end,
		})

		Antis:AddToggle("GucciAntiGrab", {
			Text = "[GUCCI] Anti Grab",
			Default = false,
			Tooltip = "Can't be touched.",
			Callback = function(arg)
				api.SetGucciAntiGrab(arg)
			end,
		}):AddKeyPicker("GucciK", {
			Text = "[GUCCI] Anti Grab",
			Default = nil,
			Mode = "Toggle",
			NoUI = false,
			SyncToggleState = true,
		})

		Antis:AddToggle("AntiBlobman", {
			Text = "Anti Blobman",
			Default = false,
			Tooltip = "People can't grab you using Blobman",
			Callback = function(arg)
				api.SetRuntimeToggle("AntiBlobman", arg)
			end,
		})

		Antis:AddToggle("AntiInputLag", {
			Text = "Anti Network Ownership",
			Default = false,
			Tooltip = "Anti Blob-kill, etc.",
			Callback = function(arg)
				api.SetRuntimeToggle("AntiInputLag", arg)
			end,
		}):AddKeyPicker("AntiNetK", {
			Text = "Anti Network Ownership",
			Default = nil,
			Mode = "Toggle",
			NoUI = false,
			SyncToggleState = true,
		})

		Antis:AddToggle("AntiExplosion", {
			Text = "Anti Explosion",
			Default = false,
			Tooltip = "Makes you not able to be exploded",
			Callback = function(antiExplosion)
				featureState.AntiExplosion = antiExplosion
			end,
		})

		Antis:AddToggle("AntiBurn", {
			Text = "Anti Burn",
			Default = false,
			Tooltip = "Makes you not able to be burnt",
			Callback = function(antiBurn)
				featureState.AntiBurn = antiBurn
			end,
		})

		Antis:AddToggle("AntiVoid", {
			Text = "Anti Void",
			Default = false,
			Tooltip = "Teleports you up if you go far down into the void",
			Callback = function(arg)
				api.SetRuntimeToggle("AntiVoid", arg)
			end,
		})

		Antis:AddToggle("AntiKick", {
			Text = "Anti Kick",
			Default = false,
			Tooltip = "Default shuriken anti-kick",
			Callback = function(arg)
				api.SetRuntimeToggle("AntiKick", arg)
				api.WakeRuntimeGate("PCLDTracking")
			end,
		})

		Antis:AddToggle("AntiKick2", {
			Text = "[Break PCLD] Anti Kick",
			Default = false,
			Tooltip = "Unable to get kicked at all",
			Callback = function(arg)
				api.SetRuntimeToggle("AntiKick2", arg)
			end,
		})

		Antis:AddToggle("AntiSticky", {
			Text = "Anti Sticky",
			Default = false,
			Tooltip = "Protects your character from sticky toys",
			Callback = function(antiSticky)
				featureState.AntiSticky = antiSticky

				if antiSticky and featureState.AntiStickyExploit then
					toggles.AntiStickyExploit:SetValue(false)
				end

				toggles.AntiStickyExploit:SetDisabled(antiSticky)

				task.spawn(function()
					while featureState.AntiSticky and task.wait(0.1) do
						local value20 = api.Char()

						if value20 then
							for _, value21 in pairs(value20:QueryDescendants("BasePart")) do
								for _, value22 in pairs(value21:GetConnectedParts()) do
									if not (value22.Name ~= "StickyPart" or value22:IsDescendantOf(toysFolder) or value22:IsDescendantOf(workspace.PlotItems) and not localPlayer.InOwnedPlot.Value) then
										for _, child in pairs(value22:GetChildren()) do
											if child:IsA("TouchInterest") then
												child:Destroy()
											end
										end

										local parent2 = value22.Parent

										if parent2 then
											local value23 = api.FindNicePart(parent2)

											if value23 then
												api.Grab(value23)
											end
										end
									end
								end
							end
						end
					end
				end)
			end,
		})

		Antis:AddToggle("AntiStickyExploit", {
			Text = "Anti Sticky-Exploit",
			Default = false,
			Tooltip = "Destroys sticky parts that get welded onto you (anti sticky lag)",
			Callback = function(arg)
				featureState.AntiStickyExploit = arg

				if arg and featureState.AntiSticky then
					toggles.AntiSticky:SetValue(false)
				end

				toggles.AntiSticky:SetDisabled(arg)

				task.spawn(function()
					while featureState.AntiStickyExploit and task.wait(0.1) do
						local value20 = api.Char()

						if value20 then
							for _, value21 in pairs(value20:QueryDescendants("BasePart")) do
								for _, value22 in pairs(value21:GetConnectedParts()) do
									if value22.Name == "StickyPart" and value22.Parent and not value22:IsDescendantOf(value20) and not value22:IsDescendantOf(workspace.PlotItems) then
										value22:Destroy()
										end
									end
								end
							end
					end
				end)
			end,
		})

		Antis:AddToggle("AntiSnowball", {
			Text = "Anti Snowball",
			Default = false,
			Tooltip = "Prevents you from getting snowballed",
			Callback = function(arg)
				api.SetRuntimeToggle("AntiSnowball", arg)

				if not arg then
					local value20 = api.Char()
					if not value20 then
						return
					end
					api.ToggleCollisions(value20, true)
				end
			end,
		})

		Antis:AddToggle("AntiBanana", {
			Text = "Anti Banana",
			Default = false,
			Tooltip = "Bananas won't touch you",
			Callback = function(arg)
				api.SetRuntimeToggle("AntiBanana", arg)
			end,
		})

		Antis:AddToggle("AntiPaint", {
			Text = "Anti Paint",
			Default = false,
			Tooltip = "You won't get painted",
			Callback = function(antiPaint)
				featureState.AntiPaint = antiPaint

				task.spawn(function()
					local table16 = {}

					local function func21(descendant)
						if descendant:IsA("BasePart") and descendant.Name == "PaintPlayerPart" then
							descendant.CanTouch = not antiPaint

							if antiPaint then
								table16[descendant] = descendant:GetPropertyChangedSignal("CanTouch"):Connect(function()
									if not featureState.AntiPaint then
										return
									end
									descendant.CanTouch = false
								end)
							end
						end
					end

					for _, value20 in pairs(workspace:QueryDescendants("BasePart#PaintPlayerPart")) do
						func21(value20)
					end

					if antiPaint then
						local connection = workspace.DescendantAdded:Connect(func21)

						repeat
							task.wait()
						until not featureState.AntiPaint

						connection:Disconnect()

						for _, value20 in pairs(table16) do
							value20:Disconnect()
						end
					end
				end)
			end,
		})

		Antis:AddToggle("AntiPoison", {
			Text = "Anti Poison",
			Default = false,
			Tooltip = "Poison parts won't kill you",
			Callback = function(arg)
				local hole = map:FindFirstChild("Hole")
				local poisonBigHole = hole and hole:FindFirstChild("PoisonBigHole")
				hole = hole and hole:FindFirstChild("PoisonSmallHole")

				for _, value20 in pairs({ poisonBigHole, hole }) do
					if value20 then
						local poisonHurtPart = value20:FindFirstChild("PoisonHurtPart")
						local paintPlayerPart = value20:FindFirstChild("PaintPlayerPart")

						if poisonHurtPart then
							poisonHurtPart.CanTouch = not arg
						end

						if paintPlayerPart then
							paintPlayerPart.CanTouch = not arg
						end
					end
				end
			end,
		})

		local antiLagCharConn = nil

		local function setRakNetPacketFilter(filterOn)
			if typeof(getconnections) ~= "function" then
				return
			end

			for _, value20 in ipairs({ remotes.Packet, remotes.CreateGrabLine }) do
				if value20 then
					local ok, connections = pcall(getconnections, value20.OnClientEvent)

					if ok and connections then
						for _, value21 in ipairs(connections) do
							if value21.Disable and value21.Function then
								local isOurs = false

								for _, value22 in ipairs(sharedState.PacketDetectCallbacks or {}) do
									if value21.Function == value22 then
										isOurs = true
										break
									end
								end

								if not isOurs then
									if filterOn then
										value21:Disable()
									elseif value21.Enable then
										value21:Enable()
									end
								end
							end
						end
					end
				end
			end
		end

		local function applyDeepAntiLag(antiLagOn)
			local playerScripts = localPlayer:FindFirstChildOfClass("PlayerScripts")

			setRakNetPacketFilter(antiLagOn)

			if not playerScripts then
				return
			end

			for _, descendant in ipairs(playerScripts:GetDescendants()) do
				if descendant:IsA("LocalScript") and (descendant.Name == "StickyPartsTouchDetection" or descendant.Name:lower():find("sticky") or descendant.Name:lower():find("touchdetect")) then
					descendant.Enabled = not antiLagOn
				end
			end
		end

		local function stopDeepAntiLag()
			if antiLagCharConn then
				antiLagCharConn:Disconnect()
				antiLagCharConn = nil
			end
		end

		local function startDeepAntiLag()
			applyDeepAntiLag(true)
			stopDeepAntiLag()
			antiLagCharConn = localPlayer.CharacterAdded:Connect(function()
				task.wait(1)

				if unloaded or not (toggles.AntiLag and toggles.AntiLag.Value and configValues.AntiLagMode == "New") then
					return
				end

				applyDeepAntiLag(true)
			end)
		end

		Antis:AddToggle("AntiLag", {
			Text = "Anti Lag",
			Default = true,
			Tooltip = "Anti Line-Lag & Sticky-Lag",
			Callback = function(arg)
				local enabled = not arg
				if enabled and sharedState.LookFigures.Enabled then
					toggles.AntiLag:SetValue(true)
					return
				end
				localPlayer.PlayerScripts.CharacterAndBeamMove.Enabled = enabled
				localPlayer.PlayerScripts.StickyPartsTouchDetection.Enabled = enabled
				api.SetAntiShurikenLag(arg)

				stopDeepAntiLag()

				if configValues.AntiLagMode == "New" then
					if arg then
						startDeepAntiLag()
					else
						applyDeepAntiLag(false)
					end
				end

				if arg then
					task.delay(1.5, function()
						if unloaded or not toggles.AntiLag.Value then
							return
						end

						for _, value20 in pairs(sharedState.PlayerList) do
							local value21 = api.Char(value20)

							if value21 then
								for _, child in pairs(value21:GetChildren()) do
									if child.Name == "GrabParts" then
										child:Destroy()
									end
								end
							end
						end
					end)
				end
			end,
		}):AddKeyPicker("AntiLagK", { Text = "Anti Lag", Default = nil, Mode = "Toggle", NoUI = false, SyncToggleState = true })

		Antis:AddDropdown("AntiLagMode", {
			Values = { "Default", "New" },
			ValueImages = {
				Default = "circle",
				New = "zap",
			},
			Default = 1,
			Text = "Anti Lag Mode",
			Tooltip = "New also disables every sticky and touch detection script in PlayerScripts, keeps them disabled after respawn and protects you from packet lag via RakNet",
			Callback = function(mode)
				configValues.AntiLagMode = mode

				if not (toggles.AntiLag and toggles.AntiLag.Value) then
					return
				end

				if mode == "New" then
					startDeepAntiLag()
				else
					stopDeepAntiLag()
					applyDeepAntiLag(false)
					localPlayer.PlayerScripts.CharacterAndBeamMove.Enabled = false
					localPlayer.PlayerScripts.StickyPartsTouchDetection.Enabled = false
				end
			end,
		})

		Antis:AddToggle("AutoAntiLag", {
			Text = "Auto Anti Lag",
			Default = true,
			Tooltip = "Enables anti-lag for you if too low fps",
			Callback = function(autoAntiLag)
				featureState.AutoAntiLag = autoAntiLag
			end,
		})

		Antis:AddToggle("AntiInvis", {
			Text = "Anti Invis",
			Default = false,
			Tooltip = "Makes any invisible players visible",
			Callback = function()
				task.spawn(function()
					while toggles.AntiInvis and toggles.AntiInvis.Value do
						for _, value20 in sharedState.PlayerList, nil, nil do
							if value20 ~= localPlayer then
								local value21, value22, value23 = api.Char(value20)

								if value22 then
									value22.Massless = false
								end

								if value23 and value23.Sit and value23.SeatPart then
									local seatPart = value23.SeatPart
									local seatWeld = seatPart:FindFirstChild("SeatWeld")

									if seatPart.Parent and seatWeld and not seatWeld.Enabled then
										seatWeld.Enabled = true
									end
								end
							end
						end

						task.wait(0.1)
					end
				end)
			end,
		})

		Antis:AddToggle("AutoReset", {
			Text = "Auto Reset",
			Default = true,
			Tooltip = "Checks for kick frame and resets when needed",
			Callback = function(autoReset)
				featureState.AutoReset = autoReset
			end,
		})

		Antis:AddToggle("LoopTP", {
			Text = "Loop TP",
			Default = false,
			Tooltip = "Teleports you infinitely so you're unable to be grabbed",
			Callback = function(loopTP)
				featureState.LoopTP = loopTP

				task.spawn(function()
					local value20
					value20, value20 = api.Char()
					local cFrame2

					if value20 then
						cFrame2 = value20.CFrame
					else
						cFrame2 = CFrame.new(0, -5, 0)
					end

					while featureState.LoopTP and waitAtLeast(0.04) do
						local value21 = api.Char()

						if value21 then
							local random = math.random
							local cframe = CFrame.new(math.random(-1000, 1000), -7.35, random(-1000, 1000))
							api.PivotTo(value21, cframe)
						end
					end

					local value21 = api.Char()

					if value21 then
						api.PivotTo(value21, cFrame2)
					end
				end)
			end,
		})
	end

	do
		local Miscellaneous = tabPages.Invincibility:AddRightGroupbox("Miscellaneous", "bolt")

		Miscellaneous:AddToggle("DisblVoid", {
			Text = "Disable Void",
			Default = true,
			Tooltip = "Makes you not get killed in void",
			DisabledTooltip = "This function is currently being managed by another function.",
			Callback = function(destroyVoid)
				featureState.DestroyVoid = destroyVoid

				if destroyVoid then
					workspace.FallenPartsDestroyHeight = (0/0)
				else
					workspace.FallenPartsDestroyHeight = -100
				end
			end,
		})

		Miscellaneous:AddToggle("WaterWalk", {
			Text = "Water Walk",
			Default = false,
			Tooltip = "Walk on water",
			Callback = function(arg)
				for _, child in pairs(alwaysHereTweenedObjects.Ocean.Object.ObjectModel:GetChildren()) do
					local table16 = sharedState.WaterPartStates[child]

					if arg and not table16 then
						table16 = { child.CanCollide, child.Transparency }
						sharedState.WaterPartStates[child] = table16
					end

					if arg then
						child.CanCollide = true

						if child.Transparency ~= 1 and table16[2] ~= 1 then
							child.Transparency = 0.5
						end
					elseif table16 then
						child.CanCollide = table16[1]
						local transparency

						if toggles.CustomWaterT and toggles.CustomWaterT.Value then
							transparency = 1
						else
							transparency = table16[2]
						end

						child.Transparency = transparency

						if not (toggles.CustomWaterT and toggles.CustomWaterT.Value) then
							sharedState.WaterPartStates[child] = nil
						end
					end
				end
			end,
		})

		Miscellaneous:AddToggle("DeleteBarriers", {
			Text = "Noclip Barrier",
			Default = false,
			Callback = function(arg)
				local plots = workspace:FindFirstChild("Plots")
				if not plots then
					return
				end

				for _, child in ipairs(plots:GetChildren()) do
					local barrier = child:FindFirstChild("Barrier")

					if barrier then
						for _, child2 in ipairs(barrier:GetChildren()) do
							if child2:IsA("BasePart") and child2.Name == "PlotBarrier" then
								child2.CanCollide = not arg
							end
						end
					end
				end
			end,
		})

		Miscellaneous:AddToggle("OtherInvCollisions", {
			Text = "Anti-Fling [Objects Noclip]",
			Default = false,
			Callback = function(arg)
				if arg then
					task.spawn(function()
						while task.wait(0.1) and toggles.OtherInvCollisions.Value and not unloaded do
							for _, value20 in api.Char():QueryDescendants("BasePart") do
								PhysicsService:SetPartCollisionGroup(value20, "PlotPlayers")
							end
						end

						for _, value20 in api.Char():QueryDescendants("BasePart") do
							local value21 = PhysicsService
							local setPartCollisionGroup = value21.SetPartCollisionGroup
							local text5

							if not localPlayer.InOwnedPlot.Value then
								text5 = "Players"
							else
								text5 = "PlotPlayers"
							end

							setPartCollisionGroup(value21, value20, text5)
						end
					end)
				end
			end,
		})

		-- Example of the toggle block to insert:
local touchKillConnection = nil

Miscellaneous:AddToggle("TouchKill", {
    Text = "Touch Kill",
    Default = false,
    Flag = "TouchKill",
    Callback = function(state)
        if touchKillConnection then
            touchKillConnection:Disconnect()
            touchKillConnection = nil
        end

        if state then
            local function setupChar(char)
                if touchKillConnection then touchKillConnection:Disconnect() end
                local hrp = char:WaitForChild("HumanoidRootPart", 5) or char:WaitForChild("realHrp", 5)
                if not hrp then return end

                touchKillConnection = hrp.Touched:Connect(function(hit)
                    if not state then return end -- double check
                    local hitPlayer = Players:GetPlayerFromCharacter(hit.Parent)
                    if hitPlayer and hitPlayer ~= localPlayer and not api.IsProtectedPlayer(hitPlayer, true) then
                        local targetHrp = hitPlayer.Character and (hitPlayer.Character:FindFirstChild("HumanoidRootPart") or hitPlayer.Character:FindFirstChild("realHrp"))
                        if targetHrp and targetHrp.Parent then
                            -- Use the script's built-in SNO
                            if api.SNO(targetHrp) then
                                targetHrp.CFrame = CFrame.new(0, -5000, 0)
                                targetHrp.AssemblyLinearVelocity = Vector3.new(0,0,0)
                            end
                        end
                    end
                end)
            end

            if localPlayer.Character then setupChar(localPlayer.Character) end
            localPlayer.CharacterAdded:Connect(setupChar) -- Note: this leaks a connection if not cleaned, but for a quick toggle it's okay. Better yet, just use a loop or rely on localPlayer.Character.
        end
    end
})

		local LastGrabbedLabel = Miscellaneous:AddLabel("LastGrabbedLabel", { Text = "Last person who grabbed you: nobody", DoesWrap = true })

		api.UpdateLastGrabbedLabel = function()
			LastGrabbedLabel:SetVisible(configValues.WhoGrabbed ~= nil)

			if configValues.WhoGrabbed then
				LastGrabbedLabel:SetText("Last person who grabbed you: " .. configValues.WhoGrabbed)
			end
		end
	end

	api.UpdateLastGrabbedLabel()

	do
		local value20 = tabPages.Invincibility:AddLeftGroupbox("Counter-attack", "airplay")

		value20:AddDropdown("CADropdown", {
			Values = { "Grab", "Kill", "Void", "Delete Limbs", "Fling", "Teleport to Spawn", "Anchor" },
			ValueImages = {
				["Grab"] = "hand-grab",
				["Kill"] = "skull",
				["Void"] = "eye-off",
				["Delete Limbs"] = "accessibility",
				["Fling"] = "tornado",
				["Teleport to Spawn"] = "waypoints",
				["Anchor"] = "anchor",
			},
			Default = "Kill",
			Multi = false,
			Text = "Consequences",
			Tooltip = "What will you do when someone touches you and you have Counter-attack on",
			Callback = function(counterMethod)
				configValues.CounterMethod = counterMethod
			end,
		})

		value20:AddToggle("CAToggle", {
			Text = "Counter Attack",
			Default = false,
			Tooltip = "People who touch you will have the selected consequences",
			Callback = function(counterAttack)
				featureState.CounterAttack = counterAttack
			end,
		})

		local value21 = value20:AddDependencyBox()
		value21:SetupDependencies({ { options.CADropdown, "Delete Limbs" } })
		value21:AddDivider("Delete Limb Settings")

		value21:AddDropdown("deleteLimbsCounterBoxDropdown", {
			Values = { "Legs", "Arms", "All" },
			ValueImages = {
				["Legs"] = "footprints",
				["Arms"] = "hand",
				["All"] = "accessibility",
			},
			Default = 3,
			Multi = false,
			Searchable = true,
			Text = "Limbs to delete",
			Tooltip = "What limbs will you delete",
			Callback = function(targetedLimbCA)
				configValues.TargetedLimbCA = targetedLimbCA
			end,
		})
	end

	do
		local Config = tabPages.Invincibility:AddRightGroupbox("Config", "settings")

		Config:AddSlider("AntiLagSens", {
			Text = "Auto Anti-Lag Sensitivity",
			Default = 3,
			Min = 1,
			Max = 20,
			Suffix = " FPS",
			Callback = function(antiLagSens)
				configValues.AntiLagSens = antiLagSens
			end,
		})

		Config:AddDivider("Auto Reset")

		Config:AddToggle("AutoLeave", {
			Text = "Auto Leave",
			Default = true,
			Tooltip = "Leaves after four detected kick flags instead of continuing to reset",
			Callback = function(autoLeave)
				featureState.AutoLeave = autoLeave
			end,
		})

		Config:AddDivider("Anti-Grabs")

		Config:AddDropdown("AGTDropdown", {
			Values = { "Normal", "No Ragdoll", "Anti-Kill", "Escapes Anything, but buggy" },
			ValueImages = {
				["Normal"] = "shield",
				["No Ragdoll"] = "person-standing",
				["Anti-Kill"] = "heart",
				["Escapes Anything, but buggy"] = "wand-sparkles",
			},
			Default = 1,
			Multi = false,
			Text = "Anti-Grab Type",
			Tooltip = "Type of default Anti-Grab",
			Callback = function(agType)
				configValues.AGType = agType
			end,
		})

		Config:AddDropdown("GTDropdown", {
			Values = { "Blobman", "Tractor [Invisible]", "Train [Invisible]", "Sleigh [Invisible]" },
			ValueImages = {
				["Blobman"] = "bot",
				["Tractor [Invisible]"] = "tractor",
				["Train [Invisible]"] = "train-front",
				["Sleigh [Invisible]"] = "snowflake",
			},
			Default = 1,
			Multi = false,
			Text = "GUCCI Type",
			Tooltip = "What vehicle will you sit on during Gucci Anti Grab",
			Callback = function(arg)
				if arg == "Blobman" then
					configValues.GucciType = "CreatureBlobman"
				elseif arg == "Tractor [Invisible]" then
					configValues.GucciType = "TractorGreen"
				elseif arg == "Train [Invisible]" then
					configValues.GucciType = "Train"
				elseif arg == "Sleigh [Invisible]" then
					configValues.GucciType = "SantaSleigh"
				end
			end,
		})

		Config:AddDivider("Anti Net-Owner")

		Config:AddDropdown("AITDropdown", {
			Values = {
				"FoodHamburger",
				"InstrumentDrumBongos",
				"InstrumentBrassTrumpet",
				"InstrumentBrassBugle",
				"InstrumentVoiceMicrophone",
				"InstrumentWoodwindOcarina",
				"InstrumentGuitarUkulele",
				"InstrumentGuitarLyre",
				"InstrumentGuitarBanjo",
				"InstrumentGuitarAcoustic",
				"CupMugBrown",
				"CupMugWhite",
				"FoodBanana",
				"FoodBread",
				"FoodBroccoli",
				"FoodCakePink",
				"FoodCoconut",
				"FoodDippyEgg",
				"FoodDonut",
				"FoodFrenchFries",
				"FoodHotdog",
				"FoodMayonnaise",
				"FoodMeatStick",
				"FoodMushroomPoison",
				"FoodPizzaCheese",
				"FoodPizzaPepperoni",
				"FoodSodaCan",
				"PoopPile",
				"PoopPileSparkle",
			},
			ValueImages = {
				["FoodHamburger"] = "drumstick",
				["InstrumentDrumBongos"] = "music",
				["InstrumentBrassTrumpet"] = "music",
				["InstrumentBrassBugle"] = "music",
				["InstrumentVoiceMicrophone"] = "mic",
				["InstrumentWoodwindOcarina"] = "music",
				["InstrumentGuitarUkulele"] = "music",
				["InstrumentGuitarLyre"] = "music",
				["InstrumentGuitarBanjo"] = "music",
				["InstrumentGuitarAcoustic"] = "music",
				["CupMugBrown"] = "cup-soda",
				["CupMugWhite"] = "cup-soda",
				["FoodBanana"] = "banana",
				["FoodBread"] = "wheat",
				["FoodBroccoli"] = "broccoli",
				["FoodCakePink"] = "cake-slice",
				["FoodCoconut"] = "citrus",
				["FoodDippyEgg"] = "egg",
				["FoodDonut"] = "donut",
				["FoodFrenchFries"] = "utensils",
				["FoodHotdog"] = "drumstick",
				["FoodMayonnaise"] = "droplet",
				["FoodMeatStick"] = "drumstick",
				["FoodMushroomPoison"] = "skull",
				["FoodPizzaCheese"] = "pizza",
				["FoodPizzaPepperoni"] = "pizza",
				["FoodSodaCan"] = "cup-soda",
				["PoopPile"] = "bean",
				["PoopPileSparkle"] = "bean",
			},
			Default = 1,
			Multi = false,
			Text = "Type",
			Tooltip = "What interactable item will you use when doing anti-Net Owner",
			Callback = function(antiInputType)
				configValues.AntiInputType = antiInputType
			end,
		})

		Config:AddSlider("AntiInpLagDel", {
			Text = "Grab & Drop Delay",
			Default = 0.05,
			Min = 0,
			Max = 0.3,
			Suffix = " sec",
			Rounding = 2,
			Callback = function(inputLgDelay)
				configValues.InputLgDelay = inputLgDelay
			end,
		})

		Config:AddLabel("Below 0.05 can cause high ping")

		Config:AddSlider("ItemTransAK", {
			Text = "Item Transparency",
			Default = configValues.AILTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Callback = function(ailTransparency)
				configValues.AILTransparency = ailTransparency
			end,
		})


	end

	do
		local Highlight = tabPages.Invincibility:AddRightTabbox("Highlight", "highlighter")

		local PositionsTab = Highlight:AddTab("Positions", "move-diagonal")
		local PresetsTab = Highlight:AddTab("Presets", "settings-2")

		local applyAntiKickOffsets = function()
			local character, root, humanoid = api.Char()

			if not (character and humanoid and humanoid.Health > 0) then
				return
			end

			local hitbox = character:FindFirstChild("RagdollTouchedHitbox")

			if not hitbox then
				return
			end

			local cframe = CFrame.new(configValues.AKOffsetX, configValues.AKOffsetY, configValues.AKOffsetZ) * CFrame.Angles(math.rad(configValues.AKRotX), math.rad(configValues.AKRotY), math.rad(configValues.AKRotZ))

			for _, part in ipairs(character:GetChildren()) do
				if part:IsA("BasePart") then
				for _, connected in ipairs(part:GetConnectedParts()) do
					local weld = connected:FindFirstChild("StickyWeld")

					if weld and weld.Part1 == hitbox then
						remotes.StickyPartEvent:FireServer(connected, hitbox, cframe)
					end
				end
			end
			end
		end

		local reanchorAntiKickToy = function()
			local character, root, humanoid = api.Char()

			if not character then
				return
			end

			local hitbox = character:FindFirstChild("RagdollTouchedHitbox")

			if not hitbox then
				return
			end

			for _, part in ipairs(character:GetChildren()) do
				if part:IsA("BasePart") then
				for _, connected in ipairs(part:GetConnectedParts()) do
					local weld = connected:FindFirstChild("StickyWeld")

					if weld and weld.Part1 == hitbox then
						local model = connected:FindFirstAncestorOfClass("Model")

						if model then
							api.DestroyToy(model)
						else
							weld:Destroy()
						end

						return
					end
				end
			end
			end
		end

		PositionsTab:AddDropdown("AKToy", {
			Values = { "Shuriken", "Katana", "Kunai", "Cleaver", "Rusty Fork", "Pencil", "Pickaxe", "Any Sticky Toy" },
			ValueImages = {
				["Shuriken"] = "star",
				["Katana"] = "sword",
				["Kunai"] = "wand",
				["Cleaver"] = "utensils",
				["Rusty Fork"] = "utensils",
				["Pencil"] = "pencil",
				["Pickaxe"] = "hammer",
				["Any Sticky Toy"] = "sticker",
			},
			Default = "Shuriken",
			Multi = false,
			Text = "Toy",
			Tooltip = "Which kind of toy anchors you while Anti Kick is running",
			Callback = function(akToy)
				configValues.AKType = akToy == "Any Sticky Toy" and "Any" or akToy

				if featureState.AntiKick then
					reanchorAntiKickToy()
				end
			end,
		})

		PresetsTab:AddDropdown("AKPreset", {
			Values = { "Pickaxe on Back", "Head Katana", "Ass Shuriken", "Belt Kunai", "Pencil Penis" },
			ValueImages = {
				["Pickaxe on Back"] = "hammer",
				["Head Katana"] = "sword",
				["Ass Shuriken"] = "star",
				["Belt Kunai"] = "wand",
				["Pencil Penis"] = "pencil",
			},
			Default = nil,
			Multi = false,
			Text = "Preset",
			Callback = function(akPreset)
				configValues.AKPresetChoice = akPreset
			end,
		})

		PresetsTab:AddButton({
			Text = "Load Preset",
			Icon = "settings",
			Func = function()
				local akPreset = configValues.AKPresetChoice or (options.AKPreset and options.AKPreset.Value)

				local akPresets = {
					["Pickaxe on Back"] = { 0, 0.2, 1.1, 45, 0, 180 },
					["Head Katana"] = { 0, 1.6, 0, 45, 0, 0 },
					["Ass Shuriken"] = { 0, 0.4, -1, 90, 0, 0 },
					["Belt Kunai"] = { 1.2, 0.2, 0, 0, 0, 90 },
					["Pencil Penis"] = { 0, -0.4, 0.9, 0, 90, 0 },
				}
				local preset = akPresets[akPreset]

				if not preset then
					return notify("Select a preset first!")
				end

				configValues.AKOffsetX, configValues.AKOffsetY, configValues.AKOffsetZ = preset[1], preset[2], preset[3]
				configValues.AKRotX, configValues.AKRotY, configValues.AKRotZ = preset[4], preset[5], preset[6]

				if options.AKOffsetXS then
					options.AKOffsetXS:SetValue(preset[1])
				end

				if options.AKOffsetYS then
					options.AKOffsetYS:SetValue(preset[2])
				end

				if options.AKOffsetZS then
					options.AKOffsetZS:SetValue(preset[3])
				end

				if options.AKRotXS then
					options.AKRotXS:SetValue(preset[4])
				end

				if options.AKRotYS then
					options.AKRotYS:SetValue(preset[5])
				end

				if options.AKRotZS then
					options.AKRotZS:SetValue(preset[6])
				end

				if featureState.AntiKick then
					applyAntiKickOffsets()
				end
			end,
		})

		PresetsTab:AddInput("AKCustomPresetName", {
			Text = "Custom Preset Name",
			ClearTextOnFocus = false,
			Callback = function() end,
		})

		PresetsTab:AddButton({
			Text = "Save Custom Preset",
			Icon = "settings",
			Func = function()
				local presetName = options.AKCustomPresetName and options.AKCustomPresetName.Value or ""

				if presetName == "" then
					return notify("Enter a preset name first!")
				end

				if not (writefile and makefolder and isfolder) then
					return notify("Your executor does not support filesystem presets.")
				end

				local ok = pcall(function()
					if not isfolder("Resonance") then
						makefolder("Resonance")
					end

					if not isfolder("Resonance/AntiKickPresets") then
						makefolder("Resonance/AntiKickPresets")
					end

					writefile("Resonance/AntiKickPresets/" .. presetName .. ".json", HttpService:JSONEncode({
						X = configValues.AKOffsetX,
						Y = configValues.AKOffsetY,
						Z = configValues.AKOffsetZ,
						RotX = configValues.AKRotX,
						RotY = configValues.AKRotY,
						RotZ = configValues.AKRotZ,
					}))
				end)

				notify(ok and ("Preset saved: " .. presetName) or "Couldn't write the preset file.")
			end,
		})

		PresetsTab:AddButton({
			Text = "Load Custom Preset",
			Icon = "settings-2",
			Func = function()
				local presetName = options.AKCustomPresetName and options.AKCustomPresetName.Value or ""

				if presetName == "" then
					return notify("Enter a preset name first!")
				end

				if not (readfile and isfile) then
					return notify("Your executor does not support filesystem presets.")
				end

				local path = "Resonance/AntiKickPresets/" .. presetName .. ".json"

				if not isfile(path) then
					return notify("Preset not found: " .. presetName)
				end

				local ok, result = pcall(function()
					return HttpService:JSONDecode(readfile(path))
				end)

				if not ok or type(result) ~= "table" then
					return notify("Couldn't read the preset file.")
				end

				configValues.AKOffsetX = tonumber(result.X) or 0
				configValues.AKOffsetY = tonumber(result.Y) or -0.3
				configValues.AKOffsetZ = tonumber(result.Z) or 0
				configValues.AKRotX = tonumber(result.RotX) or 90
				configValues.AKRotY = tonumber(result.RotY) or 0
				configValues.AKRotZ = tonumber(result.RotZ) or 0

				if options.AKOffsetXS then
					options.AKOffsetXS:SetValue(configValues.AKOffsetX)
				end

				if options.AKOffsetYS then
					options.AKOffsetYS:SetValue(configValues.AKOffsetY)
				end

				if options.AKOffsetZS then
					options.AKOffsetZS:SetValue(configValues.AKOffsetZ)
				end

				if options.AKRotXS then
					options.AKRotXS:SetValue(configValues.AKRotX)
				end

				if options.AKRotYS then
					options.AKRotYS:SetValue(configValues.AKRotY)
				end

				if options.AKRotZS then
					options.AKRotZS:SetValue(configValues.AKRotZ)
				end

				if featureState.AntiKick then
					applyAntiKickOffsets()
				end

				notify("Preset loaded: " .. presetName)
			end,
		})

		PositionsTab:AddSlider("AKOffsetXS", {
			Text = "Offset X",
			Default = 0,
			Min = -2,
			Max = 2,
			Rounding = 1,
			Compact = true,
			Callback = function(akOffsetX)
				configValues.AKOffsetX = akOffsetX

				if featureState.AntiKick then
					applyAntiKickOffsets()
				end
			end,
		})

		PositionsTab:AddSlider("AKOffsetYS", {
			Text = "Offset Y",
			Default = -0.3,
			Min = -2,
			Max = 2,
			Rounding = 1,
			Compact = true,
			Callback = function(akOffsetY)
				configValues.AKOffsetY = akOffsetY

				if featureState.AntiKick then
					applyAntiKickOffsets()
				end
			end,
		})

		PositionsTab:AddSlider("AKOffsetZS", {
			Text = "Offset Z",
			Default = 0,
			Min = -2,
			Max = 2,
			Rounding = 1,
			Compact = true,
			Callback = function(akOffsetZ)
				configValues.AKOffsetZ = akOffsetZ

				if featureState.AntiKick then
					applyAntiKickOffsets()
				end
			end,
		})

		PositionsTab:AddSlider("AKRotXS", {
			Text = "Rotation X",
			Default = 90,
			Min = 0,
			Max = 360,
			Rounding = 0,
			Compact = true,
			Suffix = " deg",
			Callback = function(akRotX)
				configValues.AKRotX = akRotX

				if featureState.AntiKick then
					applyAntiKickOffsets()
				end
			end,
		})

		PositionsTab:AddSlider("AKRotYS", {
			Text = "Rotation Y",
			Default = 0,
			Min = 0,
			Max = 360,
			Rounding = 0,
			Compact = true,
			Suffix = " deg",
			Callback = function(akRotY)
				configValues.AKRotY = akRotY

				if featureState.AntiKick then
					applyAntiKickOffsets()
				end
			end,
		})

		PositionsTab:AddSlider("AKRotZS", {
			Text = "Rotation Z",
			Default = 0,
			Min = 0,
			Max = 360,
			Rounding = 0,
			Compact = true,
			Suffix = " deg",
			Callback = function(akRotZ)
				configValues.AKRotZ = akRotZ

				if featureState.AntiKick then
					applyAntiKickOffsets()
				end
			end,
		})

		PositionsTab:AddDivider()
		local antiKickSettings = sharedState.AntiKickSettings

		local AntiKickHL = PositionsTab:AddToggle("AntiKickHL", {
			Text = "Highlight",
			Default = antiKickSettings.Highlight,
			Tooltip = "Highlights the shuriken",
			Callback = function(highlight)
				antiKickSettings.Highlight = highlight
			end,
		})

		AntiKickHL:AddColorPicker("AKFill", {
			Default = antiKickSettings.HighlightFill,
			Title = "Fill Color",
			Callback = function(highlightFill)
				antiKickSettings.HighlightFill = highlightFill
			end,
		})

		AntiKickHL:AddColorPicker("AKOutline", {
			Default = antiKickSettings.HighlightOutl,
			Title = "Outline Color",
			Callback = function(highlightOutl)
				antiKickSettings.HighlightOutl = highlightOutl
			end,
		})

		api.AddRainbowToggle(PositionsTab, "RGBAKFill", "RGB Fill", "AKFill")
		api.AddRainbowToggle(PositionsTab, "RGBAKOutline", "RGB Outline", "AKOutline")

		PositionsTab:AddSlider("FillTransAK", {
			Text = "Fill Transparency",
			Default = antiKickSettings.HighlightFT,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Callback = function(highlightFT)
				antiKickSettings.HighlightFT = highlightFT
			end,
		})

		PositionsTab:AddSlider("OutlTransAK", {
			Text = "Outline Transparency",
			Default = antiKickSettings.HighlightOT,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Callback = function(highlightOT)
				antiKickSettings.HighlightOT = highlightOT
			end,
		})

		PositionsTab:AddSlider("ShurTransAK", {
			Text = "Shuriken Transparency",
			Default = antiKickSettings.Transparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Callback = function(transparency)
				antiKickSettings.Transparency = transparency
			end,
		})
	end


	do
		local selectedPlayers = sharedState.SelectedPlayers
		api.CreatePlayerDropdown(tabPages.Target:AddLeftGroupbox("Target", "circle-user-round"), "Target", selectedPlayers)
	end

	do
		local Apply = tabPages.Target:AddLeftGroupbox("Apply", "dock")
		api.CreateLoopToggle(Apply, "LoopApplyMethodTSel", "LoopApplyMethodT", false, false, sharedState.SelectedPlayers)
		api.CreateLoopToggle(Apply, "LoopApplyMethodTServ", "LoopApplyMethodTServer", true, false, sharedState.SelectedPlayers)
		api.CreateApplyButton(Apply, false, false, sharedState.SelectedPlayers)
		api.CreateApplyButton(Apply, true, false, sharedState.SelectedPlayers)
	end

	do
		local value20 = tabPages.Target:AddRightGroupbox("Method Settings", "apple")

		local syncMethodConfig

		value20:AddDropdown("MethodSettingsTargets", {
			Values = {
				"Kick",
				"Void",
				"Kill",
				"Bring",
				"Break Holdable",
				"Remove Gucci",
				"Remove Invisibility",
				"Delete Seatables",
				"Resolve Desync",
			},
			ValueImages = {
				Kick = "footprints",
				Void = "eye-off",
				Kill = "skull",
				Bring = "move",
				["Break Holdable"] = "unlink",
				["Remove Gucci"] = "shield-off",
				["Remove Invisibility"] = "eye",
				["Delete Seatables"] = "trash-2",
				["Resolve Desync"] = "radar",
			},
			Multi = true,
			AllowNull = true,
			Text = "Methods",
			Callback = function(targetMethods)
				sharedState.TargetMethods = targetMethods

				if syncMethodConfig then
					syncMethodConfig()
				end
			end,
		})

		local methodConfigBox = value20:AddDependencyBox()
		methodConfigBox:SetupDependencies({ { options.MethodSettingsTargets, { "Kick", "Void", "Kill", "Bring", "Break Holdable", "Remove Gucci", "Remove Invisibility", "Delete Seatables", "Resolve Desync" } } })

		methodConfigBox:AddDropdown("MethodConfigDropdown", {
			Values = {},
			ValueImages = {
				Kick = "footprints",
				Void = "eye-off",
				Kill = "skull",
				Bring = "move",
				["Break Holdable"] = "unlink",
				["Remove Gucci"] = "shield-off",
				["Remove Invisibility"] = "eye",
				["Delete Seatables"] = "trash-2",
				["Resolve Desync"] = "radar",
			},
			Multi = false,
			AllowNull = true,
			Default = nil,
			Text = "Configure",
			Tooltip = "Choose which of the enabled methods to configure",
		})

		syncMethodConfig = function()
			local methods = options.MethodSettingsTargets.Value or {}
			local order = { "Kick", "Void", "Kill", "Bring", "Break Holdable", "Remove Gucci", "Remove Invisibility", "Delete Seatables", "Resolve Desync" }
			local vals = {}

			for _, m in ipairs(order) do
				if methods[m] then
					table.insert(vals, m)
				end
			end

			options.MethodConfigDropdown:SetValues(vals)

			local current = options.MethodConfigDropdown.Value

			if not (current and methods[current]) then
				options.MethodConfigDropdown:SetValue(vals[1])
			end
		end

		syncMethodConfig()

		local value21 = value20:AddDependencyBox()
		value21:SetupDependencies({ { options.MethodConfigDropdown, "Kick" } })
		value21:AddDivider("Kick Settings")

		value21:AddDropdown("NKDelayConf", {
			Values = { "Normal", "Faster but worse" },
			ValueImages = {
				["Normal"] = "timer",
				["Faster but worse"] = "zap",
			},
			Multi = false,
			Default = 1,
			Text = "Delay Mode",
			Callback = function(nkDelayMode)
				configValues.NKDelayMode = nkDelayMode
			end,
		})

		value21:AddToggle("RagdollNK", {
			Text = "Loop Ragdoll",
			Default = true,
			Callback = function(ragdollInNK)
				featureState.RagdollInNK = ragdollInNK
			end,
		})

		value21:AddToggle("AntiKickRemoverNK", {
			Text = "Remove Anti-Kick",
			Default = true,
			Callback = function(deleteShurInNK)
				featureState.DeleteShurInNK = deleteShurInNK
			end,
		})

		value21:AddToggle("EKIToggle", {
			Text = "Experimental Kick Improvements [BETA]",
			Risky = true,
			Default = featureState.EKI,
			Tooltip = "Improves the kick, but can get very buggy! This also doesn't work on bad executors",
			DisabledTooltip = "Your executor does not support this feature!",
			Disabled = typeof(sethiddenproperty) ~= "function",
			Callback = function(eki)
				featureState.EKI = eki
			end,
		})

		value21:AddSlider("HeightNK", {
			Text = "Kick Safety",
			Default = 15,
			Min = 0,
			Max = 30,
			Compact = true,
			Rounding = 0,
			Callback = function(nkOffset)
				configValues.NKOffset = nkOffset
			end,
		})

		local function tpToVoidPlatform()
			local value22
			value22, value22 = api.Char()

			if value22 then
				api.Teleport(value22, part3.CFrame + Vector3.new(0, 10, 0))
			end
		end

		value21:AddButton({
			Text = "TP To Void Platform",
			Icon = "crosshair",
			Tooltip = "Teleports you to a platform where victim cant spawn anti-kick shurikens, though it affects you as well [ONLY WORKS WHEN YOU HAVE RESONANCE ANTI-KICK ON AND ONLY WORKS GOOD ON CHEATERS]",
			Func = tpToVoidPlatform,
		}):AddKeyPicker("VoidPlatformTPKey", {
			Text = "TP To Void Platform",
			Default = nil,
			Mode = "Press",
			NoUI = false,
			Callback = tpToVoidPlatform,
		})

		value21:AddDivider("Kick Server Settings")

		value21:AddDropdown("KickServerMethod", {
			Values = { "Circle + Lag", "Void" },
			ValueImages = {
				["Circle + Lag"] = "circle",
				Void = "eye-off",
			},
			Multi = false,
			Default = 1,
			Text = "Kick Server Method",
			Callback = function(kickServerMethod)
				configValues.KickServerMethod = kickServerMethod
			end,
		})

		local value22 = value20:AddDependencyBox()
		value22:SetupDependencies({ { options.MethodConfigDropdown, "Remove Gucci" } })
		value22:AddDivider("Remove-Gucci Settings")

		value22:AddToggle("RagdollInRG", {
			Text = "Break Player? [Inf Ragdoll]",
			Default = false,
			Tooltip = "This takes 1.5 seconds, use only if you have time!",
			Callback = function(ragdollInRG)
				featureState.RagdollInRG = ragdollInRG
			end,
		})

		value22:AddToggle("PauseGucciRG", {
			Text = "Pause Your Gucci",
			Default = false,
			Tooltip = "Temporarily turns off your Gucci to remove the target's, then turns yours back on",
			Callback = function(pauseGucciRG)
				configValues.PauseGucciRG = pauseGucciRG
			end,
		})

		value22:AddButton({
			Text = "Fix Gucci Remover",
			Tooltip = "Fixes Remove Gucci bugs if it's not working",
			Func = function()
				for k in sharedState.SelectedPlayers, nil, nil do
					local value23, value24 = api.GetInventory(k)

					if value23 then
						for _, value25 in value23:GetChildren() do
							local vehicleSeat = value25:FindFirstChildWhichIsA("VehicleSeat") or value25:FindFirstChildWhichIsA("Seat")

							if vehicleSeat then
								api.ResetGucciSeat(vehicleSeat)
							end
						end

						if value24 then
							for _, value25 in value24:GetChildren() do
								local vehicleSeat = value25:FindFirstChildWhichIsA("VehicleSeat") or value25:FindFirstChildWhichIsA("Seat")

								if vehicleSeat then
									api.ResetGucciSeat(vehicleSeat)
								end
							end
						end
					end
				end
			end,
		})
	end

	do
		local selectedPlayersBlob = sharedState.SelectedPlayersBlob
		api.CreatePlayerDropdown(tabPages.Blobman:AddLeftGroupbox("Target", "circle-user-round"), "Blobman", selectedPlayersBlob)
	end

	do
		local Follow = tabPages.Blobman:AddLeftGroupbox("Follow", "footprints")

		Follow:AddButton({
			Text = "Jump",
			Icon = "footprints",
			Func = function()
				blobApi.JumpFollow()
			end,
		}):AddKeyPicker("BlobFollowJump", {
			Text = "Jump",
			Default = nil,
			Mode = "Press",
			NoUI = false,
			Callback = function()
				blobApi.JumpFollow()
			end,
		})

		Follow:AddToggle("BlobFollowLoopJump", {
			Text = "Loop Jumping",
			Default = false,
			Tooltip = "The blobman keeps jumping while it follows you",
		})

		Follow:AddSlider("BlobFollowWalkSpeed", {
			Text = "Walk Speed",
			Default = 16,
			Min = 0,
			Max = 100,
			Rounding = 0,
			Compact = true,
			Callback = function(blobFollowWalkSpeed)
				configValues.BlobFollowWalkSpeed = blobFollowWalkSpeed
			end,
		})

		Follow:AddSlider("BlobFollowJumpPower", {
			Text = "Jump Power",
			Default = 50,
			Min = 0,
			Max = 150,
			Rounding = 0,
			Compact = true,
			Callback = function(blobFollowJumpPower)
				configValues.BlobFollowJumpPower = blobFollowJumpPower
			end,
		})

		Follow:AddSlider("BlobFollowHipHeight", {
			Text = "Hip Height",
			Default = 0,
			Min = 0,
			Max = 10,
			Rounding = 1,
			Compact = true,
			Tooltip = "0 keeps the blobman's default hip height",
			Callback = function(blobFollowHipHeight)
				configValues.BlobFollowHipHeight = blobFollowHipHeight
			end,
		})
	end

	do
		local Apply = tabPages.Blobman:AddLeftGroupbox("Apply", "dock")
		api.CreateLoopToggle(Apply, "LoopApplyMethodSel", "LoopApplyMethod", false, true, sharedState.SelectedPlayersBlob)
		api.CreateLoopToggle(Apply, "LoopApplyMethodServ", "LoopApplyMethodServer", true, true, sharedState.SelectedPlayersBlob)
		api.CreateApplyButton(Apply, false, true, sharedState.SelectedPlayersBlob)
		api.CreateApplyButton(Apply, true, true, sharedState.SelectedPlayersBlob)
	end

	do
		local Settings = tabPages.Blobman:AddRightGroupbox("Settings", "settings")

		Settings:AddToggle("AutoSeatBlobman", {
			Text = "Auto Sit Blobman",
			Default = false,
			Callback = function(autoSeatBlobman)
				featureState.AutoSeatBlobman = autoSeatBlobman

				task.spawn(function()
					while featureState.AutoSeatBlobman and task.wait(0.1) do
						blobApi.Sit()
					end
				end)
			end,
		}):AddKeyPicker("ASBK", {
			Text = "Auto Sit Blobman",
			Default = nil,
			Mode = "Toggle",
			NoUI = false,
			SyncToggleState = true,
		})

		Settings:AddToggle("FreezeBlob", { Text = "Freeze Blobman", Default = false, Callback = blobApi.SetFrozen })
	end

	do
		local value20 = tabPages.Blobman:AddRightGroupbox("Method Settings", "apple")

		value20:AddDropdown("MethodSettingsBlobs", {
			Values = { "Kick", "Kill", "Bring", "Lock", "Follow", "Remove Gucci" },
			ValueImages = {
				Kick = "footprints",
				Kill = "skull",
				Bring = "move",
				Lock = "lock",
				Follow = "users-round",
				["Remove Gucci"] = "shield-off",
			},
			Default = 1,
			Multi = false,
			Text = "Blobman Method",
			Callback = function(blobMethod)
				configValues.BlobMethod = blobMethod
			end,
		})

		value20:AddDivider()
		local value21 = value20:AddDependencyBox()
		value21:SetupDependencies({ { options.MethodSettingsBlobs, "Kick" } })

		value21:AddDropdown("KickSettingBlob", {
			Values = { "Grab-Drop", "Grab-Release" },
			ValueImages = {
				["Grab-Drop"] = "arrow-big-down",
				["Grab-Release"] = "arrow-big-up",
			},
			Default = 1,
			Multi = false,
			Text = "Kick Method",
			Callback = function(arg)
				if arg == "Grab-Drop" then
					configValues.BKMethod = 1
				elseif arg == "Grab-Release" then
					configValues.BKMethod = 2
				end
			end,
		})

		value21:AddToggle("ShurikenDeleteBlob", {
			Text = "Remove Anti-Kick [Sticky]",
			Default = true,
			Callback = function(deleteShurInBlobK)
				featureState.DeleteShurInBlobK = deleteShurInBlobK
			end,
		})

		local value22 = value21:AddDependencyBox()
		value22:SetupDependencies({ { options.KickSettingBlob, "Grab-Drop" } })

		value22:AddToggle("NetOwninKick", {
			Default = false,
			Text = "Net Owner Spam",
			Callback = function(networkOwnerInKick)
				featureState.NetworkOwnerInKick = networkOwnerInKick
			end,
		})

		value21:AddDivider()
		value21:AddSlider("BlobKickX", { Text = "X Offset", Default = 0, Min = -5, Max = 5, Compact = true, Rounding = 1 })
		value21:AddSlider("BlobKickY", { Text = "Y Offset", Default = 25, Min = 10, Max = 40, Compact = true, Rounding = 1 })
		value21:AddSlider("BlobKickZ", { Text = "Z Offset", Default = 0, Min = -5, Max = 5, Compact = true, Rounding = 1 })
	end

	do
		local Barrier = tabPages.Toys:AddRightGroupbox("Barrier", "circle-slash")
		local state12 = false
		local state13 = false

		Barrier:AddToggle("BreakBarrierT", {
			Text = "Disable House Barrier",
			Default = false,
			Tooltip = "Disables the destruction of non-house toys inside houses and vice-versa",
			Callback = function(arg)
				state12 = arg and not unloaded
				if not state12 or state13 then
					return
				end
				state13 = true

				task.spawn(function()
					local FoodHamburger = nil
					local value20 = nil
					local value21 = nil
					local state14 = false

					local function func21()
						if value21 and value20 and value20.Parent and localPlayer.Character and value20:IsDescendantOf(localPlayer.Character) then
							api.Teleport(value20, value21)
						end

						value21 = nil
						value20 = nil

						if state14 then
							sharedState.States.Owning = false
							state14 = false
						end

						if FoodHamburger then
							sharedState.ToyAuraReserved[FoodHamburger] = nil
							api.DestroyToy(FoodHamburger)
							FoodHamburger = nil
						end
					end

					local ok, result = pcall(function()
						if api.IsBarrierBroken() then
							if state12 then
								notify("Barrier is already broken!")

								if toggles.DeleteBarriers then
									toggles.DeleteBarriers:SetValue(true)
								end
							end

							return
						end

						while true do
							if state12 and task.wait() then
								local value22, value23, value24 = api.Char()

								if not (value23 and value24 and value24.Health > 0) or sharedState.States.Owning then
									continue
								else
									local function func22()
										return state12 and localPlayer.Character == value22 and value23.Parent and value24.Health > 0
									end

									FoodHamburger = api.SpawnToy("FoodHamburger", nil, 4, true)

									if not FoodHamburger then
										continue
									else
										local holdPart = FoodHamburger:WaitForChild("HoldPart", 0.35)
										local holdItemRemoteFunction = holdPart and holdPart:WaitForChild("HoldItemRemoteFunction", 0.35)
										local rigidConstraint = holdItemRemoteFunction and holdPart:WaitForChild("RigidConstraint", 0.35)

										if not (func22() and holdItemRemoteFunction and rigidConstraint) then
											func21()
											continue
										else
											while func22() and sharedState.States.Owning do
												task.wait()
											end

											if not func22() then
												func21()
												break
											else
												local cFrame2 = value23.CFrame
												value20 = value23
												value21 = cFrame2
												state14 = true
												sharedState.States.Owning = true
												api.Teleport(value23, workspace.Waypoints.BlueHouse)
												local now2 = os.clock()

												while true do
													task.wait()
													if not (not func22() or localPlayer.InPlot.Value or os.clock() - now2 > 0.7) then
														continue
													end
													break
												end

												if not func22() or not localPlayer.InPlot.Value then
													func21()
													continue
												else
													local value25 = FoodHamburger

													task.spawn(function()
														if func22() and value25.Parent and holdItemRemoteFunction.Parent then
															pcall(function()
																holdItemRemoteFunction:InvokeServer(value25, value22)
															end)
														end
													end)

													local now3 = os.clock()

													while true do
														task.wait()
														if not (not func22() or not rigidConstraint.Parent or rigidConstraint.Attachment1 or os.clock() - now3 > 0.7) then
															continue
														end
														break
													end

													if not func22() or not rigidConstraint.Parent or not rigidConstraint.Attachment1 then
														func21()
														continue
													else
														api.DestroyToy(FoodHamburger)
														sharedState.ToyAuraReserved[FoodHamburger] = nil
														FoodHamburger = nil
														task.wait(0.5)
														func21()

														if not func22() then
															break
														else
															task.wait(1)

															if state12 and api.IsBarrierBroken() then
																if state12 then
																	notify("Barrier has been broken!")

																	if toggles.DeleteBarriers then
																		toggles.DeleteBarriers:SetValue(true)
																	end
																end

																break
															else
																continue
															end
														end
													end
												end
											end
										end
									end
								end
							end

							break
						end
					end)

					func21()
					state13 = false

					if not ok then
						warn("[House Barrier] " .. tostring(result))
					end
				end)
			end,
		})

		Barrier:AddLabel("BarrierStatus", { Text = "Current barrier status: 🟢" })
	end

	do
		local Effects = tabPages.Toys:AddRightGroupbox("Effects", "flask-conical")
		api.CreatePlayerDropdown(Effects, "Toy Effects", sharedState.SelectedPlayersEffect)
		Effects:AddDivider("Method")

		Effects:AddDropdown("MethodSettingsTEf", {
			Values = { "Oven", "Microwave", "Campfire", "Banana", "Ragdoll Kill", "Delete Limbs", "Fling" },
			ValueImages = {
				["Oven"] = "flame",
				["Microwave"] = "timer",
				["Campfire"] = "flame-kindling",
				["Banana"] = "banana",
				["Ragdoll Kill"] = "skull",
				["Delete Limbs"] = "accessibility",
				["Fling"] = "tornado",
			},
			Multi = true,
			AllowNull = true,
			Text = "Effects",
			Callback = function(toyEffects)
				sharedState.ToyEffects = toyEffects

				if not toyEffects.Fling then
					api.ClearFling()
				end
			end,
		})

		api.CreateLoopToggle(Effects, "LoopApplyMethodEFSel", "LoopApplyMethodEF", false, false, sharedState.SelectedPlayersEffect, api.ProcessToyEffects)
		api.CreateLoopToggle(Effects, "LoopApplyMethodEFServ", "LoopApplyMethodEFServer", true, false, sharedState.SelectedPlayersEffect, api.ProcessToyEffects)
		api.CreateApplyButton(Effects, false, false, sharedState.SelectedPlayersEffect, api.ProcessToyEffects)
		api.CreateApplyButton(Effects, true, false, sharedState.SelectedPlayersEffect, api.ProcessToyEffects)
		local value20 = Effects:AddDependencyBox()
		value20:SetupDependencies({ { options.MethodSettingsTEf, "Delete Limbs" } })
		value20:AddDivider("Delete Limb Settings")

		value20:AddDropdown("BLTEDropdown", {
			Values = { "Legs", "Arms", "All" },
			ValueImages = {
				["Legs"] = "footprints",
				["Arms"] = "hand",
				["All"] = "accessibility",
			},
			Default = 3,
			Multi = false,
			Searchable = true,
			Text = "Limbs to delete",
			Tooltip = "What limbs will you delete in the delete limbs toy effect",
			Callback = function(targetedLimbTE)
				configValues.TargetedLimbTE = targetedLimbTE
			end,
		})

		local value21 = Effects:AddDependencyBox()
		value21:SetupDependencies({ { options.MethodSettingsTEf, "Fling" } })
		value21:AddDivider("Fling Settings")

		value21:AddDropdown("FlingMethod", {
			Values = { "Pallet", "You Decoy" },
			ValueImages = {
				["Pallet"] = "square-stack",
				["You Decoy"] = "user-round",
			},
			Default = "Pallet",
			Multi = false,
			Text = "Fling Method",
			Callback = function(method)
				local flingMethod = method == "You Decoy" and "YouDecoy" or "PalletLightBrown"

				if sharedState.FlingState.Method ~= flingMethod then
					api.ClearFling()
				end

				sharedState.FlingState.Method = flingMethod
			end,
		})
	end

	do
		local value20 = tabPages.Toys:AddLeftGroupbox("Toys Aura", "tornado")
		local toysAuraSettings = sharedState.ToysAuraSettings

		local function func21(arg, arg2, arg3)
			value20:AddToggle(arg, {
				Text = arg2,
				Default = toysAuraSettings[arg3],
				Callback = function(arg4)
					toysAuraSettings[arg3] = arg4

					if arg3 == "Enabled" then
						api.SetToysAuraConnection(arg4)
						api.WakeRuntimeGate("ToyAuraEffects")
					end
				end,
			})
		end

		local function func22(arg, arg2, arg3, min, max, rounding, arg4)
			local value21 = value20
			local addSlider = value21.AddSlider
			local table16 = { Text = arg2 }
			local value22

			if arg4 then
				value22 = toysAuraSettings[arg3][arg4]
			else
				value22 = toysAuraSettings[arg3]
			end

			table16.Default = value22
			table16.Min = min
			table16.Max = max
			table16.Compact = true
			table16.Rounding = rounding

			table16.Callback = function(arg5)
				if not arg4 then
					toysAuraSettings[arg3] = arg5
					return
				end
				local value23 = toysAuraSettings[arg3]
				local x

				if arg4 == "X" then
					x = arg5
				else
					x = value23.X
				end

				local y

				if arg4 == "Y" then
					y = arg5
				else
					y = value23.Y
				end

				if arg4 ~= "Z" then
					arg5 = value23.Z
				end

				local value24 = toysAuraSettings
				local value25 = arg3
				local cframe

				if arg3 == "Offset" then
					cframe = CFrame.new(x, y, arg5)
				else
					cframe = Vector3.new(x, y, arg5)
				end

				value24[value25] = cframe
			end

			addSlider(value21, arg, table16)
		end

		func21("ToggleToysAura", "Enabled", "Enabled")

		value20:AddDropdown("ShapesDropdown", {
			Values = charRegistry.ShapeNames,
			Default = table.find(charRegistry.ShapeNames, toysAuraSettings.Shape) or 1,
			Multi = false,
			Searchable = true,
			Text = "Shape",
			Callback = function(shape)
				toysAuraSettings.Shape = shape
			end,
		})

		value20:AddDivider("Grabbing")

		value20:AddDropdown("GrabTypeDropdown", {
			Values = { "Aura", "Grab", "None" },
			ValueImages = {
				["Aura"] = "sparkles",
				["Grab"] = "hand-grab",
				["None"] = "circle-off",
			},
			Default = table.find({ "Aura", "Grab", "None" }, toysAuraSettings.OwnType) or 1,
			Multi = false,
			Searchable = true,
			Text = "Grab Type",
			Callback = function(ownType)
				toysAuraSettings.OwnType = ownType
				api.WakeRuntimeGate("ToyAuraEffects")
			end,
		})

		local ToysAuraLimitEnabled = value20:AddToggle("ToysAuraLimitEnabled", {
			Text = "Limit Toys",
			Default = toysAuraSettings.LimitEnabled,
			Callback = function(limitEnabled)
				toysAuraSettings.LimitEnabled = limitEnabled
				charRegistry.TrimModels()
			end,
		})

		local value21 = value20:AddDependencyBox()
		value21:SetupDependencies({ { ToysAuraLimitEnabled, true } })

		value21:AddSlider("ToysAuraLimit", {
			Text = "Toys Limit",
			Default = toysAuraSettings.Limit,
			Min = 1,
			Max = 100,
			Rounding = 0,
			Compact = true,
			Callback = function(limit)
				toysAuraSettings.Limit = limit
				charRegistry.TrimModels()
			end,
		})

		value20:AddToggle("ToysAuraOwnInventory", {
			Text = "Only Your Inventory",
			Default = toysAuraSettings.OwnInventoryOnly,
			Callback = function(ownInventoryOnly)
				toysAuraSettings.OwnInventoryOnly = ownInventoryOnly

				if ownInventoryOnly then
					for i = #toysAuraSettings.Models, 1, -1 do
						local value22 = toysAuraSettings.Models[i]

						if value22 and not value22:IsDescendantOf(toysFolder) then
							charRegistry.RemoveModel(value22, true)
						end
					end
				end
			end,
		})

		api.ToysSourceFolders = function()
			local plotItems = workspace:FindFirstChild("PlotItems")
			local table16

			if featureState.ToysAuraOnlyPlot and plotItems then
				table16 = {}

				for _, child in plotItems:GetChildren() do
					table.insert(table16, child)
				end
			elseif toysAuraSettings.OwnInventoryOnly then
				return { toysFolder }
			else
				table16 = sharedState.Inventories
			end

			if not featureState.ToysAuraExcludeProtected then
				return table16
			end

			local plotsFolder = workspace:FindFirstChild("Plots")
			local plotOwnerNames = nil

			if plotsFolder and plotItems then
				plotOwnerNames = {}

				for _, plot in plotsFolder:GetChildren() do
					local plotSign = plot:FindFirstChild("PlotSign")
					local plotOwners = plotSign and plotSign:FindFirstChild("ThisPlotsOwners")

					if plotOwners then
						for _, ownerValue in plotOwners:GetChildren() do
							if ownerValue:IsA("StringValue") then
								plotOwnerNames[plot.Name] = ownerValue.Value
							end
						end
					end
				end
			end

			local function isProtectedOwner(ownerName)
				if ownerName == localPlayer.Name then
					return true
				end

				local owner = Players:FindFirstChild(ownerName)

				return owner ~= nil and sharedState.Whitelisted[owner] == true
			end

			local table17 = {}

			for _, value22 in table16 do
				local ownerName = value22.Name:match("^(.+)SpawnedInToys$")
				local skipFolder = false

				if ownerName then
					skipFolder = isProtectedOwner(ownerName)
				elseif value22 == toysFolder then
					skipFolder = true
				elseif plotOwnerNames and plotOwnerNames[value22.Name] then
					skipFolder = isProtectedOwner(plotOwnerNames[value22.Name])
				end

				if not skipFolder then
					table.insert(table17, value22)
				end
			end

			return table17
		end

		api.IsToyAllowed = function(arg)
			local toyWhitelist = sharedState.ToyWhitelist

			if toyWhitelist and toyWhitelist[arg.Name] then
				return false
			end

			return true
		end

		local function refreshToyWhitelistValues()
			local table16 = {}

			for _, value22 in sharedState.Inventories do
				for _, child in value22:GetChildren() do
					if child:IsA("Model") then
						local name = child.Name

						if not table16[name] then
							table16[name] = true
						end
					end
				end
			end

			local table17 = {}

			for name in table16 do
				table.insert(table17, name)
			end

			table.sort(table17)

			if options.ToyWhitelist then
				options.ToyWhitelist:SetValues(table17)
			end
		end

		task.delay(10, refreshToyWhitelistValues)

		value20:AddToggle("ToysAuraOnlyPlot", {
			Text = "Only Grab Plot Toys",
			Default = false,
			Tooltip = "Grab All Toys only takes toys that are placed inside plots",
			Callback = function(toysAuraOnlyPlot)
				featureState.ToysAuraOnlyPlot = toysAuraOnlyPlot
			end,
		})

		value20:AddToggle("ToysAuraExcludeProtected", {
			Text = "Exclude Own & Whitelisted",
			Default = false,
			Tooltip = "Skips your toys and toys of whitelisted players when grabbing or destroying",
			Callback = function(toysAuraExcludeProtected)
				featureState.ToysAuraExcludeProtected = toysAuraExcludeProtected
			end,
		})

		value20:AddDropdown("ToyWhitelist", {
			Values = {},
			Default = {},
			Multi = true,
			AllowNull = true,
			Searchable = true,
			Text = "Toy Whitelist",
			Tooltip = "These toy types are never grabbed or destroyed",
			Callback = function(toyWhitelist)
				sharedState.ToyWhitelist = toyWhitelist
			end,
		})

		value20:AddButton({
			Text = "Grab All Toys",
			Icon = "hand-grab",
			Func = function()
				task.spawn(function()
					refreshToyWhitelistValues()

					for _, value23 in api.ToysSourceFolders() do
						for _, child in pairs(value23:GetChildren()) do
							if child:IsA("Model") and child.Name ~= "ShurikenRSC" and api.IsToyAllowed(child) then
								charRegistry.AddModel(child, true, 0.25)
							end
						end

						task.wait()
					end
				end)
			end,
		})

		value20:AddButton({
			Text = "Release Toys",
			Icon = "hand",
			Func = function()
				charRegistry.ClearModels(true)
			end,
		})

		func21("ToysAuraFaceCenter", "Face Center", "FaceCenter")
		value20:AddDivider("Shape Movement")
		func21("AutoMoveTA", "Auto Move", "AutoMove")
		func22("AutoMoveSp", "Move Speed", "MoveSpeed", 0.1, 25, 1)
		func21("AutoRotateTA", "Auto Rotate", "AutoRotate")
		func22("AutoRotateSp", "Rotate Speed", "RotationSpeed", 0.1, 20, 1)
		func21("ToysAuraBob", "Bob", "Bob")
		func22("ToysAuraBobHeight", "Bob Height", "BobHeight", 0, 50, 1)
		func22("ToysAuraBobSpeed", "Bob Speed", "BobSpeed", 0.1, 12, 1)
		value20:AddDivider("Shape Size")
		func22("ToysAuraRadius", "Radius", "Radius", 5, 200, 0)
		func22("ToysAuraHeight", "Height", "Height", 0, 200, 0)
		func22("ToysAuraSpread", "Spread", "Spacing", 0.25, 3, 2)
		func22("ToysAuraRows", "Rows", "Rows", 1, 20, 0)
		func22("ToysAuraRotations", "Turns", "Rotations", 0, 12, 1)
		value20:AddDivider("Position")

		value20:AddDropdown("PositionTypeDropdown", {
			Values = { "You", "Players", "Custom Pos" },
			ValueImages = {
				["You"] = "user",
				["Players"] = "users",
				["Custom Pos"] = "crosshair",
			},
			Default = table.find({ "You", "Players", "Custom Pos" }, toysAuraSettings.PosType) or 1,
			Multi = false,
			Searchable = true,
			Text = "Position Type",
			Callback = function(posType)
				toysAuraSettings.PosType = posType
			end,
		})

		local value22 = value20:AddDependencyBox()
		value22:SetupDependencies({ { options.PositionTypeDropdown, "Players" } })

		api.CreatePlayerDropdown(value22, "TAPDD", sharedState.SelectedToysAuraPlayers, false, false, function(selectedTAPlayer)
			configValues.SelectedTAPlayer = selectedTAPlayer
		end)

		value20:AddButton({
			Text = "Set Custom Position",
			Icon = "crosshair",
			Func = function()
				local value23
				value23, value23 = api.Char()

				if value23 then
					toysAuraSettings.CustomPos = CFrame.new(value23.Position)
				end
			end,
		})

		value20:AddDivider("Offset")
		func22("ToysAuraXO", "X Offset", "Offset", -100, 100, 0, "X")
		func22("ToysAuraYO", "Y Offset", "Offset", -100, 100, 0, "Y")
		func22("ToysAuraZO", "Z Offset", "Offset", -100, 100, 0, "Z")
		value20:AddDivider("Rotation")
		func22("ToysAuraXR", "X Rotation", "Rotation", -180, 180, 0, "X")
		func22("ToysAuraYR", "Y Rotation", "Rotation", -180, 180, 0, "Y")
		func22("ToysAuraZR", "Z Rotation", "Rotation", -180, 180, 0, "Z")
	end

	do
		local Explosions = tabPages.Toys:AddRightGroupbox("Explosions", "bomb")
		api.CreatePlayerDropdown(Explosions, "Explosions", sharedState.SelectedPlayersExp)
		Explosions:AddDivider()

		Explosions:AddDropdown("ExplosionType", {
			Values = { "BombMissile", "BombDarkMatter", "BombBalloon", "BallSnowball", "FireworkMissile" },
			ValueImages = {
				["BombMissile"] = "rocket",
				["BombDarkMatter"] = "circle-slash",
				["BombBalloon"] = "circle",
				["BallSnowball"] = "snowflake",
				["FireworkMissile"] = "flame-kindling",
			},
			Default = nil,
			ExcludeLocalPlayer = true,
			Multi = false,
			AllowNull = true,
			Searchable = true,
			Text = "Explosion Type",
			Callback = function(explosionMethod)
				configValues.ExplosionMethod = explosionMethod
			end,
		})

		Explosions:AddSlider("missilesToFire", {
			Text = "How much to fire at once?",
			Default = 1,
			Min = 1,
			Max = 17,
			Rounding = 0,
			Callback = function(missilesToFire)
				configValues.MissilesToFire = missilesToFire
			end,
		})

		Explosions:AddLabel("Only go above 8 if you have \"Raised Toys Limit\" Gamepass!", true)
		Explosions:AddDivider()

		Explosions:AddToggle("AutoExpTarget", {
			Text = "Auto Explode Target",
			Default = false,
			Callback = function(arg)
				api.SetRuntimeToggle("AutoExplodeTarget", arg)
			end,
		})
	end

	do
		local anchorSettings = sharedState.AnchorSettings
		local value20 = tabPages.Toys:AddLeftGroupbox("Anchor System", "anchor")

		value20:AddLabel("Fill Color"):AddColorPicker("AnchorFill", {
			Default = anchorSettings.FillColor,
			Title = "Fill Color",
			Callback = function(fillColor)
				anchorSettings.FillColor = fillColor
				api.UpdateAnchorColors()
			end,
		})

		value20:AddLabel("Outline Color"):AddColorPicker("AnchorOutline", {
			Default = anchorSettings.OutlineColor,
			Title = "Outline Color",
			Callback = function(outlineColor)
				anchorSettings.OutlineColor = outlineColor
				api.UpdateAnchorColors()
			end,
		})

		value20:AddButton({
			Text = "Release All",
			Func = function()
				api.ClearAnchors()
			end,
		}):AddKeyPicker("ReleaseAll", { Text = "Release All", Mode = "Press", NoUI = true })
	end

	do
		local value20 = tabPages.Toys:AddLeftGroupbox("Object Groups", "group")
		local state12 = false

		local function func21(arg, arg2)
			local value21 = sharedState.ObjectGroups[configValues.ObjectGroup]
			if state12 or unloaded or not value21 then
				return
			end
			value21[arg] = arg2
			api.UpdateObjectGroup(value21)
		end

		local function func22()
			local value21 = sharedState.ObjectGroups[configValues.ObjectGroup]
			state12 = true

			for k, value22 in pairs({ GroupNoclip = "Noclip", GroupHighlight = "Highlight" }) do
				if toggles[k] then
					toggles[k]:SetDisabled(not value21)
					local value23 = toggles[k]
					local setValue = value23.SetValue
					local state13

					if value21 then
						state13 = value21[value22]
					else
						state13 = false
					end

					setValue(value23, state13)
				end
			end

			if options.GroupFill then
				local groupFill = options.GroupFill
				local setValue = groupFill.SetValue
				local fillColor

				if value21 then
					fillColor = value21.FillColor
				else
					fillColor = sharedState.AnchorSettings.FillColor
				end

				setValue(groupFill, fillColor)
			end

			if options.GroupOutline then
				local groupOutline = options.GroupOutline
				local setValue = groupOutline.SetValue
				local outlineColor

				if value21 then
					outlineColor = value21.OutlineColor
				else
					outlineColor = sharedState.AnchorSettings.OutlineColor
				end

				setValue(groupOutline, outlineColor)
			end

			state12 = false
		end

		value20:AddDropdown("ObjectGroup", {
			Text = "Group",
			Values = {},
			Multi = false,
			AllowNull = true,
			Callback = function(objectGroup)
				configValues.ObjectGroup = objectGroup
				local value21 = sharedState.ObjectGroups[objectGroup]
				local objects = 0

				if value21 then
					for k in pairs(value21.Members) do
						objects += 1
					end
				end

				if configValues.ObjectGroupLabel then
					configValues.ObjectGroupLabel:SetText("Objects: " .. objects)
				end

				func22()
			end,
		})

		configValues.ObjectGroupLabel = value20:AddLabel("Objects: 0", true)
		value20:AddButton({ Text = "Create Group", Func = api.CreateObjectGroup })

		value20:AddToggle("GroupNoclip", {
			Text = "Noclip Toys",
			Default = false,
			Callback = function(arg)
				func21("Noclip", arg)
			end,
		})

		value20:AddToggle("GroupHighlight", {
			Text = "Highlight Group",
			Default = false,
			Callback = function(arg)
				func21("Highlight", arg)
			end,
		}):AddColorPicker("GroupFill", {
			Title = "Fill Color",
			Default = sharedState.AnchorSettings.FillColor,
			Callback = function(arg)
				func21("FillColor", arg)
			end,
		}):AddColorPicker("GroupOutline", {
			Title = "Outline Color",
			Default = sharedState.AnchorSettings.OutlineColor,
			Callback = function(arg)
				func21("OutlineColor", arg)
			end,
		})

		func22()
		value20:AddDivider()
		value20:AddButton({ Text = "Add Object", Func = api.AddObjectToGroup }):AddKeyPicker("GroupAddObject", { Text = "Add Object to Group", Mode = "Press", NoUI = true })

		value20:AddButton({
			Text = "Remove Object",
			Func = function()
				local value21 = api.GetObjectTarget()

				if value21 then
					api.RemoveObjectFromGroup(value21)
				end
			end,
		}):AddKeyPicker("GroupRemoveObject", { Text = "Remove Object from Group", Mode = "Press", NoUI = true })

		value20:AddDivider()

		value20:AddButton({
			Text = "Anchor / Release Group",
			Func = function()
				local value21 = sharedState.ObjectGroups[configValues.ObjectGroup]

				if value21 and value21.Leader then
					api.SetAnchored(value21.Leader.Target, not value21.Anchored)
				end
			end,
		})

		value20:AddButton({
			Text = "Delete Group",
			Func = function()
				api.DeleteObjectGroup(configValues.ObjectGroup)
			end,
		})
	end

	do
		local Experimental = tabPages.Toys:AddRightGroupbox("Experimental", "flask-conical")
		Experimental:AddDivider("Anchored Parts")
		local num36 = 1
		local enabled = false
		local num37 = 0
		local weakCache = setmetatable({}, { __mode = "k" })
		local brokenPartHighlight = sharedState.BrokenPartHighlight

		Experimental:AddToggle("BreakPartAffectsYou", {
			Text = "Affects you",
			Default = false,
			Callback = function(enabled2)
				enabled = enabled2

				for k in weakCache, nil, nil do
					if k.Parent then
						k.Enabled = enabled2
					else
						weakCache[k] = nil
					end
				end
			end,
		})

		local HighlightBrokenParts = Experimental:AddToggle("HighlightBrokenParts", {
			Text = "Highlight Broken Parts",
			Default = false,
			Callback = api.SetBrokenPartHighlights,
		})

		HighlightBrokenParts:AddColorPicker("BrokenPartFill", {
			Default = brokenPartHighlight.FillColor,
			Transparency = brokenPartHighlight.FillTransparency,
			Title = "Fill Color",
			Callback = function(fillColor)
				local brokenPartFill = options.BrokenPartFill
				brokenPartHighlight.FillColor = fillColor
				brokenPartHighlight.FillTransparency = brokenPartFill and brokenPartFill.Transparency or brokenPartHighlight.FillTransparency
				api.SetBrokenPartHighlights(featureState.HighlightBrokenParts)
			end,
		})

		HighlightBrokenParts:AddColorPicker("BrokenPartOutline", {
			Default = brokenPartHighlight.OutlineColor,
			Transparency = brokenPartHighlight.OutlineTransparency,
			Title = "Outline Color",
			Callback = function(outlineColor)
				local brokenPartOutline = options.BrokenPartOutline
				brokenPartHighlight.OutlineColor = outlineColor
				brokenPartHighlight.OutlineTransparency = brokenPartOutline and brokenPartOutline.Transparency or brokenPartHighlight.OutlineTransparency
				api.SetBrokenPartHighlights(featureState.HighlightBrokenParts)
			end,
		})

		local function func21(arg)
			local value20 = arg or api.GetTarget()
			if not value20 or not value20:IsA("BasePart") then
				return
			end
			local cframe

			if num36 == 1 then
				cframe = CFrame.new(1e15, 1e15, 1e15)
			else
				cframe = CFrame.new(0, -2.3e9, 0)
			end

			local NinjaShuriken = api.SpawnToy("NinjaShuriken")
			local stickyPart = NinjaShuriken and NinjaShuriken:WaitForChild("StickyPart", 0.5)
			local stickyWeld = stickyPart and stickyPart:WaitForChild("StickyWeld", 0.5)
			if not stickyWeld then
				return api.DestroyToy(NinjaShuriken)
			end

			if not api.SNO(stickyPart) then
				return api.DestroyToy(NinjaShuriken)
			end
			api.TrackBrokenPart(value20, stickyWeld)
			num37 += 1
			local text5 = "BreakPartAffectsYou" .. num37

			api.SetRuntimeConnection(text5, stickyWeld:GetPropertyChangedSignal("Enabled"), true, function()
				if stickyWeld.Enabled ~= enabled then
					stickyWeld.Enabled = enabled
				end
			end)

			api.SetRuntimeConnection(text5 .. "Cleanup", stickyWeld.Destroying, true, function()
				weakCache[stickyWeld] = nil
				api.UntrackBrokenPart(value20, stickyWeld)
				api.SetRuntimeConnection(text5, nil, false)
				api.SetRuntimeConnection(text5 .. "Cleanup", nil, false)
			end)

			local value21 = enabled
			weakCache[stickyWeld] = true
			stickyWeld.Enabled = value21
			remotes.StickyPartEvent:FireServer(stickyPart, value20, cframe)
		end

		Experimental:AddLabel("Decollide Part"):AddKeyPicker("DecollidePart", {
			Text = "Decollide Part",
			Mode = "Press",
			NoUI = true,
			Callback = function()
				func21()
			end,
		})

		local value20 = nil

		Experimental:AddButton({
			Text = "Create Button",
			Icon = "smartphone",
			Func = function()
				value20 = uiLib:AddDraggableButton("Break Part", function()
					func21()
				end)
			end,
		}):AddButton({
			Text = "Remove Button",
			Icon = "smartphone",
			Func = function()
				if value20 and value20.Button then
					value20:Destroy()
				end
			end,
		})

		Experimental:AddButton({
			Text = "Break Spawn",
			Func = function()
				local value21 = nil

				for _, value22 in map.BaseGround:GetChildren() do
					if value22:IsA("BasePart") then
						if (value22.Position - Vector3.new(107.5, -101.35, 43.375)).Magnitude <= 0.1 then
							value21 = value22
							break
						else
							value21 = nil
						end
					else
						value21 = nil
					end
				end

				if value21 then
					func21(value21)
				end
			end,
		})

		Experimental:AddDropdown("BreakMethod", {
			Values = { "Non-collidable part", "Kickable part" },
			ValueImages = {
				["Non-collidable part"] = "circle-off",
				["Kickable part"] = "footprints",
			},
			Default = 1,
			Multi = false,
			Searchable = true,
			Text = "Break Method",
			Callback = function(arg)
				local num38

				if arg == "Non-collidable part" then
					num38 = 1
				else
					num38 = 2
				end

				num36 = num38
			end,
		})

		Experimental:AddLabel("Fix part: delete the shuriken that was spawned from your inventory!", true)
		Experimental:AddDivider("Flying Parts")

		Experimental:AddDropdown("WhichToBreak", {
			Values = {
				"InnerUFO",
				"OuterUFO",
				"CaveCart",
				"Train",
				"Flying Rock 1",
				"Flying Rock 2",
				"Flying Rock 3",
				"Flying Rock 4",
			},
			ValueImages = {
				["InnerUFO"] = "circle-dot",
				["OuterUFO"] = "circle",
				["CaveCart"] = "train-front",
				["Train"] = "train-front",
				["Flying Rock 1"] = "mountain",
				["Flying Rock 2"] = "mountain",
				["Flying Rock 3"] = "mountain",
				["Flying Rock 4"] = "mountain",
			},
			Default = nil,
			Multi = false,
			AllowNull = true,
			Searchable = true,
			Text = "Which to Break",
		})

		Experimental:AddButton({
			Text = "Break",
			Func = function()
				local value = options.WhichToBreak.Value
				local value21 = sharedState.BreakParts[value]

				if value21 then
					local value22 = value21()

					if value22 then
						for _, child in pairs(value22:GetChildren()) do
							if child:IsA("BasePart") then
								api.BlackHole(child.AssemblyRootPart)
								break
							end
						end

						if value22.Parent:FindFirstChild("FollowThisPart") then
							value22.Parent:FindFirstChild("FollowThisPart").AlignPosition.Enabled = false
							value22.Parent:FindFirstChild("FollowThisPart").AlignOrientation.Enabled = false
						end
					else
						warn("Part not found for:", value)
					end
				else
					warn("Invalid selection:", value)
				end
			end,
		})

		Experimental:AddDivider("Misc")
		Experimental:AddButton({ Text = "Destroy Train", Icon = "bomb", Func = api.DestroyTrain })

		Experimental:AddButton({
			Text = "Make Tsunami",
			Func = function()
				local cframe = CFrame.new
				api.BlackHole(workspace.Map.AlwaysHereTweenedObjects.Ocean.Object.ObjectModel:GetChildren()[22], cframe(4294967296, 2147483648, 2147483648))
			end,
		})
	end

	do
		local Misc = tabPages.Toys:AddLeftGroupbox("Misc", "funnel")

		Misc:AddDropdown("CoconutFormsDropdown", {
			Values = sharedState.CoconutForms.Names,
			Multi = true,
			AllowNull = true,
			Text = "Forms",
			Callback = function(selected)
				local coconutForms = sharedState.CoconutForms

				for i = #coconutForms.Order, 1, -1 do
					if not selected[coconutForms.Order[i]] then
						table.remove(coconutForms.Order, i)
					end
				end

				for _, value20 in coconutForms.Names, nil, nil do
					if selected[value20] and not table.find(coconutForms.Order, value20) then
						coconutForms.Order[#coconutForms.Order + 1] = value20
					end
				end

				coconutForms.Selected = selected
				api.RefreshCoconutForms()
			end,
		})

		Misc:AddToggle("CoconutFormsToggle", { Text = "Coconut Forms", Callback = api.SetCoconutForms })

		Misc:AddSlider("CoconutFormsTransparency", {
			Text = "Transparency",
			Default = sharedState.CoconutForms.Transparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = api.SetCoconutTransparency,
		})

		local value20 = Misc:AddDependencyBox()
		value20:SetupDependencies({ { options.CoconutFormsDropdown, "Penis" } })

		value20:AddSlider("CoconutShaftLength", {
			Text = "Penis Shaft Length",
			Default = sharedState.CoconutForms.ShaftLength,
			Min = 2,
			Max = 11,
			Rounding = 0,
			Compact = true,
			Callback = api.SetCoconutShaftLength,
		})

		value20:AddSlider("CoconutShaftSpacing", {
			Text = "Penis Shaft Spacing",
			Default = sharedState.CoconutForms.ShaftSpacing,
			Min = 0.9,
			Max = 3,
			Rounding = 2,
			Compact = true,
			Callback = function(shaftSpacing)
				sharedState.CoconutForms.ShaftSpacing = shaftSpacing
				api.RefreshCoconutForms()
			end,
		})

		local value21 = Misc:AddDependencyBox()
		value21:SetupDependencies({ { options.CoconutFormsDropdown, "Wings" } })

		value21:AddSlider("CoconutWingsSpacing", {
			Text = "Wings Spacing",
			Default = sharedState.CoconutForms.WingSpacing,
			Min = 0.9,
			Max = 3,
			Rounding = 2,
			Compact = true,
			Callback = function(wingSpacing)
				sharedState.CoconutForms.WingSpacing = wingSpacing
			end,
		})

		local value22 = Misc:AddDependencyBox()
		value22:SetupDependencies({ { options.CoconutFormsDropdown, "Cape" } })

		value22:AddDropdown("CoconutCapeMode", {
			Text = "Cape Layout",
			Values = { "2x3", "4x3" },
			ValueImages = {
				["2x3"] = "square",
				["4x3"] = "layers",
			},
			Default = sharedState.CoconutForms.CapeMode,
			Multi = false,
			Callback = function(capeMode)
				sharedState.CoconutForms.CapeMode = capeMode
				api.RefreshCoconutForms()
			end,
		})

		local value23 = Misc:AddDependencyBox()
		value23:SetupDependencies({ { options.CoconutFormsDropdown, "67" } })

		value23:AddSlider("Coconut67Spacing", {
			Text = "67 Spacing",
			Default = sharedState.CoconutForms.Spacing67,
			Min = 0,
			Max = 3,
			Rounding = 2,
			Compact = true,
			Callback = function(spacing67)
				sharedState.CoconutForms.Spacing67 = spacing67
				api.RefreshCoconutForms()
			end,
		})

		value23:AddDropdown("Coconut67Display", {
			Values = { "Show to Front", "Show to Back" },
			ValueImages = {
				["Show to Front"] = "arrow-up",
				["Show to Back"] = "arrow-down",
			},
			Default = sharedState.CoconutForms.Display67,
			Multi = false,
			Text = "67 Direction",
			Callback = function(display67)
				sharedState.CoconutForms.Display67 = display67
				api.RefreshCoconutForms()
			end,
		})

		Misc:AddLabel("CoconutFormsLimit", { Text = "0/13 coconuts used", DoesWrap = true })
		Misc:AddDivider()

		Misc:AddToggle("DestroyAllHoldables", {
			Text = "Break all Holdables",
			Callback = function(breakAllHoldables)
				featureState.BreakAllHoldables = breakAllHoldables

				while featureState.BreakAllHoldables do
					if api.Char() then
						for _, value24 in sharedState.Inventories, nil, nil do
							for _, value25 in value24:GetChildren() do
								if value25:IsA("Model") and value25:FindFirstChild("HoldPart") then
									api.BreakHoldable(value25)
								end
							end

							task.wait()
						end
					end

					task.wait()
				end
			end,
		})

		Misc:AddButton({
			Text = "Destroy All Toys",
			Func = function()
				if sharedState.States.DestroyingToys then
					return
				end
				sharedState.States.DestroyingToys = true
				local table16 = {}

				for _, inventory in pairs(sharedState.Inventories) do
					for _, child in pairs(inventory:GetChildren()) do
						if child:IsA("Model") then
							table16[#table16 + 1] = child
						end
					end
				end

				local value24 = uiLib:Notify({
					Title = "Resonance",
					Description = "Destroyed 0/" .. #table16 .. " toys",
					Persist = true,
					SoundId = noticeSoundId,
					BigIcon = "rbxassetid://79685990879972",
					Volume = noticeVolume,
					IconColor = Color3.new(1, 1, 1),
				})

				for i, value25 in ipairs(table16) do
					api.DestroyObject(value25)
					value24:ChangeDescription("Destroyed " .. i .. "/" .. #table16 .. " toys")
				end

				while configValues.DestroyThread and not unloaded do
					RunService.Heartbeat:Wait()
				end

				sharedState.States.DestroyingToys = false

				task.delay(0.25, function()
					value24:Destroy()
				end)
			end,
		})
	end

	do
		local espConfig = sharedState.ESPConfig

		local function func21(arg, arg2, arg3)
			espConfig[arg][arg2] = arg3
			api.UpdateESP(arg)
		end

		local esp = tabPages.Visual:AddLeftTabbox("ESP", "eye")
		local Toggles = esp:AddTab("Toggles", "toggle-right")

		Toggles:AddToggle("PlrESPT", {
			Text = "Player ESP",
			Default = false,
			Callback = function(playerESP)
				featureState.PlayerESP = playerESP
				api.UpdateESP("Player")

				if playerESP then
					api.RefreshESP("Player")
				end
			end,
		})

		toggles.PlrESPT:AddColorPicker("HighlightFill", {
			Default = espConfig.Player.FillColor,
			Title = "Fill Color",
			Callback = function(arg)
				func21("Player", "FillColor", arg)
			end,
		})

		toggles.PlrESPT:AddColorPicker("HighlightOutline", {
			Default = espConfig.Player.OutlineColor,
			Title = "Outline Color",
			Callback = function(arg)
				func21("Player", "OutlineColor", arg)
			end,
		})

		toggles.PlrESPT:AddColorPicker("NameEspFill", {
			Default = espConfig.Player.NameColor,
			Title = "Name Color",
			Callback = function(arg)
				func21("Player", "NameColor", arg)
			end,
		})

		toggles.PlrESPT:AddColorPicker("NameOutline", {
			Default = espConfig.Player.NameOutlineColor,
			Title = "Name Outline",
			Callback = function(arg)
				func21("Player", "NameOutlineColor", arg)
			end,
		})

		Toggles:AddToggle("PCLDESPT", {
			Text = "Server ESP [PCLD]",
			Default = false,
			Callback = function(arg)
				api.SetRuntimeToggle("PCLDESP", arg)
				api.WakeRuntimeGate("PCLDTracking")
				api.SetSmoothPCLDConnection()
				api.UpdateESP("Server")

				if arg then
					api.RefreshESP("Server")
					task.defer(api.SnapPCLDESP)
				end
			end,
		})

		toggles.PCLDESPT:AddColorPicker("PCLDFill", {
			Default = espConfig.Server.FillColor,
			Title = "Fill Color",
			Callback = function(arg)
				func21("Server", "FillColor", arg)
			end,
		})

		toggles.PCLDESPT:AddColorPicker("PCLDOutline", {
			Default = espConfig.Server.OutlineColor,
			Title = "Outline Color",
			Callback = function(arg)
				func21("Server", "OutlineColor", arg)
			end,
		})

		toggles.PCLDESPT:AddColorPicker("PCLDNameEspFill", {
			Default = espConfig.Server.NameColor,
			Title = "Name Color",
			Callback = function(arg)
				func21("Server", "NameColor", arg)
			end,
		})

		toggles.PCLDESPT:AddColorPicker("PCLDNameOutline", {
			Default = espConfig.Server.NameOutlineColor,
			Title = "Name Outline",
			Callback = function(arg)
				func21("Server", "NameOutlineColor", arg)
			end,
		})

		Toggles:AddToggle("StickyESPT", {
			Text = "Sticky ESP",
			Default = false,
			Callback = function(stickyESP)
				featureState.StickyESP = stickyESP
				api.UpdateESP("Sticky")

				if stickyESP then
					api.RefreshESP("Sticky")
				end
			end,
		})

		toggles.StickyESPT:AddColorPicker("StickyFill", {
			Default = espConfig.Sticky.FillColor,
			Title = "Fill Color",
			Callback = function(arg)
				func21("Sticky", "FillColor", arg)
			end,
		})

		toggles.StickyESPT:AddColorPicker("StickyOutline", {
			Default = espConfig.Sticky.OutlineColor,
			Title = "Outline Color",
			Callback = function(arg)
				func21("Sticky", "OutlineColor", arg)
			end,
		})

		Toggles:AddToggle("BlackholeESPT", {
			Text = "Blackhole ESP",
			Default = false,
			Callback = function(blackholeESP)
				featureState.BlackholeESP = blackholeESP
				api.UpdateESP("Blackhole")
			end,
		})

		toggles.BlackholeESPT:AddColorPicker("BlackholeFill", {
			Default = espConfig.Blackhole.FillColor,
			Title = "Fill Color",
			Callback = function(arg)
				func21("Blackhole", "FillColor", arg)
			end,
		})

		toggles.BlackholeESPT:AddColorPicker("BlackholeOutline", {
			Default = espConfig.Blackhole.OutlineColor,
			Title = "Outline Color",
			Callback = function(arg)
				func21("Blackhole", "OutlineColor", arg)
			end,
		})

		toggles.BlackholeESPT:AddColorPicker("BlackholeNameFill", {
			Default = espConfig.Blackhole.NameColor,
			Title = "Name Color",
			Callback = function(arg)
				func21("Blackhole", "NameColor", arg)
			end,
		})

		toggles.BlackholeESPT:AddColorPicker("BlackholeNameOutline", {
			Default = espConfig.Blackhole.NameOutlineColor,
			Title = "Name Outline",
			Callback = function(arg)
				func21("Blackhole", "NameOutlineColor", arg)
			end,
		})

		local Config = esp:AddTab("Settings", "settings")

		Config:AddDropdown("EspConfDD", {
			Values = { "Player ESP", "Server ESP", "Sticky ESP", "Blackhole ESP" },
			ValueImages = {
				["Player ESP"] = "user",
				["Server ESP"] = "server",
				["Sticky ESP"] = "sticker",
				["Blackhole ESP"] = "circle-off",
			},
			Default = 1,
			Multi = false,
			Text = "Select which to configure",
		})

		Config:AddDivider()
		local value20 = Config:AddDependencyBox()
		value20:SetupDependencies({ { options.EspConfDD, "Player ESP" } })
		value20:AddDivider("Highlight")

		value20:AddToggle("PlayerHighlightEnabled", {
			Text = "Enabled",
			Default = espConfig.Player.HighlightEnabled,
			Callback = function(arg)
				func21("Player", "HighlightEnabled", arg)
			end,
		})

		value20:AddSlider("PlayerFillTrans", {
			Text = "Fill Transparency",
			Default = espConfig.Player.FillTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Player", "FillTransparency", arg)
			end,
		})

		value20:AddSlider("PlayerOutlTrans", {
			Text = "Outline Transparency",
			Default = espConfig.Player.OutlineTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Player", "OutlineTransparency", arg)
			end,
		})

		api.AddRainbowToggle(value20, "PlayerFillRainbow", "Rainbow Fill", "HighlightFill")
		api.AddRainbowToggle(value20, "PlayerOutlineRainbow", "Rainbow Outline", "HighlightOutline")
		local value21 = Config:AddDependencyBox()
		value21:SetupDependencies({ { options.EspConfDD, "Player ESP" } })
		value21:AddDivider("Name")

		value21:AddToggle("NameESPEnabled", {
			Text = "Enabled",
			Default = true,
			Callback = function(arg)
				func21("Player", "NameEnabled", arg)
			end,
		})

		value21:AddDropdown("FFNameESP", {
			Values = sharedState.ESPFonts,
			Default = 2,
			Multi = false,
			Text = "Font Face",
			Callback = function(arg)
				local value = toggles.BoldToggleFF and toggles.BoldToggleFF.Value
				local value22 = func21
				local text5

				if value then
					text5 = "|Bold"
				else
					text5 = ""
				end

				value22("Player", "NameFont", arg .. text5)
			end,
		})

		value21:AddToggle("BoldToggleFF", {
			Text = "Bold?",
			Default = true,
			Callback = function(arg)
				local value

				if options.FFNameESP then
					value = options.FFNameESP.Value
				else
					value = "Arial"
				end

				local value22 = func21
				local text5

				if arg then
					text5 = "|Bold"
				else
					text5 = ""
				end

				value22("Player", "NameFont", value .. text5)
			end,
		})

		value21:AddToggle("NameShowIconToggle", {
			Text = "Show Icon",
			Default = espConfig.Player.NameShowIcon,
			Callback = function(arg)
				func21("Player", "NameShowIcon", arg)
			end,
		})

		api.AddRainbowToggle(value21, "NameFillRainbow", "Rainbow Name", "NameEspFill")
		api.AddRainbowToggle(value21, "NameOutlineRainbow", "Rainbow Outline", "NameOutline")

		value21:AddSlider("NameOutlTrans", {
			Text = "Outline Transparency",
			Default = espConfig.Player.NameOutlineTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Player", "NameOutlineTransparency", arg)
			end,
		})

		value21:AddSlider("NameESize", {
			Text = "Size",
			Default = espConfig.Player.NameSize,
			Min = 3,
			Max = 30,
			Rounding = 0,
			Compact = true,
			Callback = function(arg)
				func21("Player", "NameSize", arg)
			end,
		})

		value21:AddSlider("NameYOffsetSlider", {
			Text = "Vertical Offset",
			Default = espConfig.Player.NameYOffset,
			Min = 0,
			Max = 5,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Player", "NameYOffset", arg)
			end,
		})

		local value22 = Config:AddDependencyBox()
		value22:SetupDependencies({ { options.EspConfDD, "Server ESP" } })

		value22:AddToggle("SmoothPCLD", {
			Text = "Smooth Movement",
			Default = true,
			Callback = function(smoothPCLD)
				featureState.SmoothPCLD = smoothPCLD
				api.SetSmoothPCLDConnection()

				if not smoothPCLD then
					api.SnapPCLDESP()
				end
			end,
		})

		value22:AddDivider("Highlight")

		value22:AddSlider("PCLDFillTrans", {
			Text = "Fill Transparency",
			Default = espConfig.Server.FillTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Server", "FillTransparency", arg)
			end,
		})

		value22:AddSlider("PCLDOutlTrans", {
			Text = "Outline Transparency",
			Default = espConfig.Server.OutlineTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Server", "OutlineTransparency", arg)
			end,
		})

		value22:AddSlider("PCLDOutlThick", {
			Text = "Outline Thickness",
			Default = espConfig.Server.OutlineThickness,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Server", "OutlineThickness", arg)
			end,
		})

		api.AddRainbowToggle(value22, "PCLDFillRainbow", "Rainbow Fill", "PCLDFill")
		api.AddRainbowToggle(value22, "PCLDOutlineRainbow", "Rainbow Outline", "PCLDOutline")
		value22:AddDivider("Owner Name")

		value22:AddToggle("PCLDNameEnabled", {
			Text = "Enabled",
			Default = espConfig.Server.NameEnabled,
			Callback = function(arg)
				func21("Server", "NameEnabled", arg)
			end,
		})

		value22:AddDropdown("FFPCLDNameESP", {
			Values = sharedState.ESPFonts,
			Default = 2,
			Multi = false,
			Text = "Font Face",
			Callback = function(arg)
				local value = toggles.BoldTogglePCLDFF and toggles.BoldTogglePCLDFF.Value
				local value23 = func21
				local text5

				if value then
					text5 = "|Bold"
				else
					text5 = ""
				end

				value23("Server", "NameFont", arg .. text5)
			end,
		})

		value22:AddToggle("BoldTogglePCLDFF", {
			Text = "Bold?",
			Default = false,
			Callback = function(arg)
				local value

				if options.FFPCLDNameESP then
					value = options.FFPCLDNameESP.Value
				else
					value = "Arial"
				end

				local value23 = func21
				local text5

				if arg then
					text5 = "|Bold"
				else
					text5 = ""
				end

				value23("Server", "NameFont", value .. text5)
			end,
		})

		api.AddRainbowToggle(value22, "PCLDNameFillRainbow", "Rainbow Name", "PCLDNameEspFill")
		api.AddRainbowToggle(value22, "PCLDNameOutlineRainbow", "Rainbow Outline", "PCLDNameOutline")

		value22:AddSlider("PCLDNameOutlTrans", {
			Text = "Name Outline Transparency",
			Default = espConfig.Server.NameOutlineTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Server", "NameOutlineTransparency", arg)
			end,
		})

		value22:AddSlider("PCLDOwnerDistance", {
			Text = "Show When Away",
			Default = espConfig.Server.NameDistance,
			Min = 5,
			Max = 100,
			Rounding = 0,
			Compact = true,
			Callback = function(arg)
				func21("Server", "NameDistance", arg)
			end,
		})

		value22:AddSlider("PCLDNameSize", {
			Text = "Name Size",
			Default = espConfig.Server.NameSize,
			Min = 6,
			Max = 30,
			Rounding = 0,
			Compact = true,
			Callback = function(arg)
				func21("Server", "NameSize", arg)
			end,
		})

		value22:AddSlider("PCLDNameYOffset", {
			Text = "Name Offset",
			Default = espConfig.Server.NameYOffset,
			Min = 0,
			Max = 8,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Server", "NameYOffset", arg)
			end,
		})

		local value23 = Config:AddDependencyBox()
		value23:SetupDependencies({ { options.EspConfDD, "Sticky ESP" } })

		value23:AddSlider("StickyFillTrans", {
			Text = "Fill Transparency",
			Default = espConfig.Sticky.FillTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Sticky", "FillTransparency", arg)
			end,
		})

		value23:AddSlider("StickyOutlTrans", {
			Text = "Outline Transparency",
			Default = espConfig.Sticky.OutlineTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Sticky", "OutlineTransparency", arg)
			end,
		})

		value23:AddSlider("StickyOutlThick", {
			Text = "Outline Thickness",
			Default = espConfig.Sticky.OutlineThickness,
			Min = 1,
			Max = 10,
			Rounding = 0,
			Compact = true,
			Callback = function(arg)
				func21("Sticky", "OutlineThickness", arg)
			end,
		})

		api.AddRainbowToggle(value23, "StickyFillRainbow", "Rainbow Fill", "StickyFill")
		api.AddRainbowToggle(value23, "StickyOutlineRainbow", "Rainbow Outline", "StickyOutline")
		local value24 = Config:AddDependencyBox()
		value24:SetupDependencies({ { options.EspConfDD, "Blackhole ESP" } })
		value24:AddDivider("Highlight")

		value24:AddSlider("BlackholeFillTrans", {
			Text = "Fill Transparency",
			Default = espConfig.Blackhole.FillTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Blackhole", "FillTransparency", arg)
			end,
		})

		value24:AddSlider("BlackholeOutlTrans", {
			Text = "Outline Transparency",
			Default = espConfig.Blackhole.OutlineTransparency,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(arg)
				func21("Blackhole", "OutlineTransparency", arg)
			end,
		})

		api.AddRainbowToggle(value24, "BlackholeFillRainbow", "Rainbow Fill", "BlackholeFill")
		api.AddRainbowToggle(value24, "BlackholeOutlineRainbow", "Rainbow Outline", "BlackholeOutline")
		value24:AddDivider("Text")

		value24:AddDropdown("FFBHESP", {
			Values = sharedState.ESPFonts,
			Default = 2,
			Multi = false,
			Text = "Font Face",
			Callback = function(arg)
				local value = toggles.BoldToggleFF2 and toggles.BoldToggleFF2.Value
				local value25 = func21
				local text5

				if value then
					text5 = "|Bold"
				else
					text5 = ""
				end

				value25("Blackhole", "NameFont", arg .. text5)
			end,
		})

		value24:AddToggle("BoldToggleFF2", {
			Text = "Bold?",
			Default = false,
			Callback = function(arg)
				local value

				if options.FFBHESP then
					value = options.FFBHESP.Value
				else
					value = "Arial"
				end

				local value25 = func21
				local text5

				if arg then
					text5 = "|Bold"
				else
					text5 = ""
				end

				value25("Blackhole", "NameFont", value .. text5)
			end,
		})
	end

	do
		local Camera = tabPages.Visual:AddRightGroupbox("Camera", "camera")

		Camera:AddToggle("DisableBlurT", {
			Text = "Disable Ragdoll Blur",
			Default = false,
			Callback = function(arg)
				local blur = currentCamera.Blur

				if blur then
					blur.Enabled = not arg
				end
			end,
		})

		Camera:AddDivider()

		Camera:AddToggle("ThirdpersonT", {
			Text = "Third Person",
			Default = false,
			Callback = function(arg)
				if arg then
					localPlayer.CameraMode = "Classic"
					localPlayer.CameraMaxZoomDistance = "inf"
					localPlayer.CameraMinZoomDistance = 20
					localPlayer.CameraMinZoomDistance = 0.5
				else
					localPlayer.CameraMode = "LockFirstPerson"
				end
			end,
		}):AddKeyPicker("ThirdPersonK", {
			Text = "Third Person",
			Default = "Three",
			Mode = "Toggle",
			NoUI = false,
			SyncToggleState = true,
		})

		Camera:AddToggle("CameraNoclip", { Text = "Camera Noclip", Default = false, Callback = api.SetCameraNoclip })

		Camera:AddSlider("FOVsl", {
			Text = "FOV",
			Default = 70,
			Min = 30,
			Max = 120,
			Callback = function(arg)
				api.SetFOV(arg, false)
			end,
		})

		Camera:AddDivider()

		local function func21(localTransparencyModifier)
			if not localTransparencyModifier then
				return
			end
			local value20 = api.Char()
			if not (value20 and value20:FindFirstChild("Head")) then
				return
			end

			if (currentCamera.CFrame.Position - currentCamera.Focus.Position).Magnitude > 1.5 then
				localTransparencyModifier = 0
			end

			for _, child in ipairs(value20:GetChildren()) do
				if child:IsA("BasePart") and child.Name ~= "Head" and child.Name ~= "HumanoidRootPart" and child.Name ~= "Torso" then
					child.LocalTransparencyModifier = localTransparencyModifier
				end
			end
		end

		local function func22()
			func21(options.RFPTransparency.Value)
		end

		Camera:AddToggle("RealisticFirstPersonT", {
			Text = "Realistic First Person",
			Default = false,
			Callback = function(arg)
				api.SetRuntimeConnection("RealisticFirstPerson", RunService.RenderStepped, arg, func22)

				if arg then
					func22()
				else
					func21(1)
				end
			end,
		})

		Camera:AddSlider("RFPTransparency", {
			Text = "Limb Transparency",
			Default = 0.3,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Callback = function()
				if toggles.RealisticFirstPersonT.Value then
					func22()
				end
			end,
		})
	end

	do
		local Graphics = tabPages.Visual:AddRightGroupbox("Graphics", "file-image")
		local num36 = 0
		local num37 = 0.004
		local num38 = 128

		local function func21(arg)
			if os.clock() - arg < num37 then
				return arg
			end
			RunService.Heartbeat:Wait()
			return os.clock()
		end

		local function func22(arg)
			local now2 = os.clock()

			for i = #sharedState.WaterParts, 1, -1 do
				if arg ~= num36 then
					return false
				end
				local value20 = sharedState.WaterParts[i]
				local value21 = value20[1]
				local transparency = value20[2]

				if value21 and value21.Parent then
					local value = toggles.WaterWalk and toggles.WaterWalk.Value

					if value and transparency ~= 1 then
						transparency = 0.5
					end

					value21.Transparency = transparency

					if not value and sharedState.WaterPartStates[value21] then
						value21.CanCollide = sharedState.WaterPartStates[value21][1]
						sharedState.WaterPartStates[value21] = nil
					end
				end

				sharedState.WaterParts[i] = nil
				now2 = func21(now2)
			end

			for i = #sharedState.WaterRegions, 1, -1 do
				if arg ~= num36 then
					return false
				end
				terrain:FillRegion(sharedState.WaterRegions[i], 4, Enum.Material.Air)
				sharedState.WaterRegions[i] = nil
				now2 = func21(now2)
			end

			table.clear(sharedState.WaterRegions)
			table.clear(sharedState.WaterParts)
			return true
		end

		local function func23(arg, arg2, arg3, arg4)
			local value20 = Region3.new(arg, arg2):ExpandToGrid(4)
			local num39 = value20.CFrame.Position - value20.Size / 2
			local num40 = value20.CFrame.Position + value20.Size / 2
			local x = num39.X

			while x < num40.X do
				local num41 = math.min(x + num38, num40.X)
				local y = num39.Y
				local exitTo = nil

				while true do
					if not (y < num40.Y) then
						exitTo = 1
						break
					else
						local num42 = math.min(y + num38, num40.Y)
						local z = num39.Z
						local exitTo2 = nil

						while true do
							if not (z < num40.Z) then
								exitTo2 = 1
								break
							else
								if arg3 == num36 then
									local num43 = math.min(z + num38, num40.Z)
									local value21 = Region3.new(Vector3.new(x, y, z), Vector3.new(num41, num42, num43))
									sharedState.WaterRegions[#sharedState.WaterRegions + 1] = value21
									terrain:FillRegion(value21, 4, Enum.Material.Water)
									arg4 = func21(arg4)
									z = num43
									continue
								end

								break
							end
						end

						if exitTo2 == 1 then
							y = num42
							continue
						end
						break
					end
				end

				if exitTo == 1 then
					x = num41
					continue
				end
				return arg4, false
			end

			return arg4, true
		end

		local function func24(arg)
			num36 += 1
			local value20 = num36

			task.spawn(function()
				if not func22(value20) or not arg then
					return
				end
				local objectModel = workspace.Map.AlwaysHereTweenedObjects.Ocean.Object.ObjectModel
				local vector = Vector3.new(0, configValues.WaterYOffset, 0)
				local table16 = {}

				for _, value21 in ipairs(objectModel:QueryDescendants("BasePart")) do
					local table17 = sharedState.WaterPartStates[value21]

					if not table17 then
						if value21.Transparency == 1 then
							continue
						end
						table17 = { value21.CanCollide, value21.Transparency }
						sharedState.WaterPartStates[value21] = table17
					end

					if table17[2] ~= 1 then
						table16[#table16 + 1] = { value21, table17[2], value21.Position - value21.Size / 2 + vector, value21.Position + value21.Size / 2 + vector }
					end
				end

				for _, value21 in ipairs(table16) do
					local value22 = value21[1]

					if value22.Parent then
						sharedState.WaterParts[#sharedState.WaterParts + 1] = { value22, value21[2] }
						value22.Transparency = 1
					end
				end

				local now2 = os.clock()

				for _, value21 in ipairs(table16) do
					if value20 ~= num36 then
						return
					end
					local value22, value23 = func23(value21[3], value21[4], value20, now2)
					if not value23 then
						return
					end
					now2 = value22
				end
			end)
		end

		local table16 = {}

		local function func25(arg, humanoid)
			if table16.Humanoid ~= humanoid or not arg then
				if table16.Connection then
					table16.Connection:Disconnect()
				end

				if table16.Humanoid and table16.Humanoid.Parent and table16.Enabled ~= nil then
					table16.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, table16.Enabled)
				end

				table.clear(table16)
			end

			if not arg or not humanoid then
				return
			end

			if not table16.Humanoid then
				table16.Humanoid = humanoid
				table16.Enabled = humanoid:GetStateEnabled(Enum.HumanoidStateType.Swimming)

				table16.Connection = humanoid.StateChanged:Connect(function(old, new)
					if new == Enum.HumanoidStateType.Swimming and featureState.NonSwimmableWater and toggles.CustomWaterT.Value then
						humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
					end
				end)
			end

			humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
			local swimming = Enum.HumanoidStateType.Swimming

			if humanoid:GetState() == swimming then
				humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
			end
		end

		api.RestoreWaterSettings = function()
			func24(false)
			func25(false)

			for k, waterPartState in pairs(sharedState.WaterPartStates) do
				if k.Parent then
					local value20 = waterPartState[2]
					k.CanCollide = waterPartState[1]
					k.Transparency = value20
				end
			end

			table.clear(sharedState.WaterPartStates)

			for k, waterSetting in pairs(sharedState.WaterSettings) do
				terrain[k] = waterSetting
			end
		end

		Graphics:AddDivider("Water")

		Graphics:AddToggle("CustomWaterT", {
			Text = "Realistic Water",
			Default = false,
			Callback = function(arg)
				func24(arg)
				local value20, value21, value22 = api.Char()
				func25(arg and featureState.NonSwimmableWater, value22)
			end,
		}):AddColorPicker("CustomWaterP", {
			Text = "Water Color",
			Default = sharedState.WaterSettings.WaterColor,
			Callback = function(waterColor)
				terrain.WaterColor = waterColor
			end,
		})

		local value20 = Graphics:AddDependencyBox()
		value20:SetupDependencies({ { toggles.CustomWaterT, true } })

		value20:AddToggle("NonSwimmableWater", {
			Text = "Non-Swimmable Water",
			Tooltip = "Makes your character fall through Terrain water instead of swimming",
			Callback = function(nonSwimmableWater)
				featureState.NonSwimmableWater = nonSwimmableWater
				local value21, value22, value23 = api.Char()
				func25(nonSwimmableWater and toggles.CustomWaterT.Value, value23)
			end,
		})

		value20:AddSlider("WaterWaveSize", {
			Text = "Wave Size",
			Default = math.round(sharedState.WaterSettings.WaterWaveSize * 100) / 100,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(waterWaveSize)
				terrain.WaterWaveSize = waterWaveSize
			end,
		})

		value20:AddSlider("WaterWaveSpeed", {
			Text = "Wave Speed",
			Default = math.round(sharedState.WaterSettings.WaterWaveSpeed * 10) / 10,
			Min = 0,
			Max = 100,
			Rounding = 1,
			Compact = true,
			Callback = function(waterWaveSpeed)
				terrain.WaterWaveSpeed = waterWaveSpeed
			end,
		})

		value20:AddSlider("WaterTransparency", {
			Text = "Transparency",
			Default = math.round(sharedState.WaterSettings.WaterTransparency * 100) / 100,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(waterTransparency)
				terrain.WaterTransparency = waterTransparency
			end,
		})

		value20:AddSlider("WaterReflectance", {
			Text = "Reflectance",
			Default = math.round(sharedState.WaterSettings.WaterReflectance * 100) / 100,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(waterReflectance)
				terrain.WaterReflectance = waterReflectance
			end,
		})

		localPlayer.CharacterAdded:Connect(function(character)
			if unloaded or not featureState.NonSwimmableWater or not toggles.CustomWaterT.Value then
				return
			end
			local humanoid = character:WaitForChild("Humanoid", 5)

			if humanoid then
				func25(true, humanoid)
			end
		end)

		Graphics:AddDivider("Shaders")

		local table17 = {
			Lighting = {
				Ambient = Lighting.Ambient,
				Brightness = Lighting.Brightness,
				ColorShift_Bottom = Lighting.ColorShift_Bottom,
				ColorShift_Top = Lighting.ColorShift_Top,
				ExposureCompensation = Lighting.ExposureCompensation,
				FogColor = Lighting.FogColor,
				FogEnd = Lighting.FogEnd,
				FogStart = Lighting.FogStart,
				OutdoorAmbient = Lighting.OutdoorAmbient,
				ShadowSoftness = Lighting.ShadowSoftness,
			},
			Settings = {
				Brightness = 2.14,
				Exposure = 0.24,
				BloomIntensity = 0.1,
				Saturation = 0.05,
				TintColor = Color3.fromRGB(255, 224, 219),
			},
			Effects = {},
		}

		local function func26()
			for _, child in ipairs(Lighting:GetChildren()) do
				if child:GetAttribute("RSC") then
					child:Destroy()
				end
			end

			table.clear(table17.Effects)
		end

		Graphics:AddToggle("ShadersT", {
			Text = "Shaders",
			Default = false,
			Callback = function(shaders)
				featureState.Shaders = shaders
				func26()

				if shaders then
					local settings_ = table17.Settings

					for k in pairs(table17.Lighting) do
						table17.Lighting[k] = Lighting[k]
					end

					Lighting.Brightness = settings_.Brightness
					Lighting.ColorShift_Bottom = Color3.fromRGB(11, 0, 20)
					Lighting.ColorShift_Top = Color3.fromRGB(240, 127, 14)
					Lighting.OutdoorAmbient = Color3.fromRGB(34, 0, 49)
					Lighting.FogColor = Color3.fromRGB(94, 76, 106)
					Lighting.FogEnd = 1000
					Lighting.FogStart = 0
					Lighting.ExposureCompensation = settings_.Exposure
					Lighting.ShadowSoftness = 0
					Lighting.Ambient = Color3.fromRGB(59, 33, 27)

					for _, value21 in ipairs({
						{ "BloomEffect", { Intensity = settings_.BloomIntensity, Threshold = 0, Size = 100 } },
						{ "BlurEffect", { Size = 2 } },
						{ "ColorCorrectionEffect", { Saturation = settings_.Saturation, TintColor = settings_.TintColor } },
						{ "SunRaysEffect", { Intensity = 0.05 } },
					}) do
						local instance = Instance.new(value21[1])
						instance.Name = "RSC"
						instance:SetAttribute("RSC", true)

						for k, value22 in pairs(value21[2]) do
							instance[k] = value22
						end

						instance.Parent = Lighting
						table17.Effects[value21[1]] = instance
					end
				else
					for k, value21 in pairs(table17.Lighting) do
						Lighting[k] = value21
					end
				end
			end,
		}):AddColorPicker("ShaderTintColor", {
			Default = table17.Settings.TintColor,
			Title = "Tint Color",
			Callback = function(tintColor)
				table17.Settings.TintColor = tintColor
				local colorCorrectionEffect = table17.Effects.ColorCorrectionEffect

				if colorCorrectionEffect and colorCorrectionEffect.Parent then
					colorCorrectionEffect.TintColor = tintColor
				end
			end,
		})

		local value21 = Graphics:AddDependencyBox()
		value21:SetupDependencies({ { toggles.ShadersT, true } })

		value21:AddSlider("ShaderBrightness", {
			Text = "Brightness",
			Default = table17.Settings.Brightness,
			Min = 0,
			Max = 5,
			Rounding = 2,
			Compact = true,
			Callback = function(brightness)
				table17.Settings.Brightness = brightness

				if featureState.Shaders then
					Lighting.Brightness = brightness
				end
			end,
		})

		value21:AddSlider("ShaderExposure", {
			Text = "Exposure",
			Default = table17.Settings.Exposure,
			Min = -3,
			Max = 3,
			Rounding = 2,
			Compact = true,
			Callback = function(exposure)
				table17.Settings.Exposure = exposure

				if featureState.Shaders then
					Lighting.ExposureCompensation = exposure
				end
			end,
		})

		value21:AddSlider("ShaderBloomIntensity", {
			Text = "Bloom Intensity",
			Default = table17.Settings.BloomIntensity,
			Min = 0,
			Max = 3,
			Rounding = 2,
			Compact = true,
			Callback = function(bloomIntensity)
				table17.Settings.BloomIntensity = bloomIntensity
				local bloomEffect = table17.Effects.BloomEffect

				if bloomEffect and bloomEffect.Parent then
					bloomEffect.Intensity = bloomIntensity
				end
			end,
		})

		value21:AddSlider("ShaderSaturation", {
			Text = "Saturation",
			Default = table17.Settings.Saturation,
			Min = -1,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(saturation)
				table17.Settings.Saturation = saturation
				local colorCorrectionEffect = table17.Effects.ColorCorrectionEffect

				if colorCorrectionEffect and colorCorrectionEffect.Parent then
					colorCorrectionEffect.Saturation = saturation
				end
			end,
		})

		value21:AddDivider("Presets")


		local function applyShaderValues()
			local settings_ = table17.Settings

			Lighting.Brightness = settings_.Brightness
			Lighting.ExposureCompensation = settings_.Exposure

			local bloomEffect = table17.Effects.BloomEffect

			if bloomEffect and bloomEffect.Parent then
				bloomEffect.Intensity = settings_.BloomIntensity
			end

			local colorCorrectionEffect = table17.Effects.ColorCorrectionEffect

			if colorCorrectionEffect and colorCorrectionEffect.Parent then
				colorCorrectionEffect.Saturation = settings_.Saturation
				colorCorrectionEffect.TintColor = settings_.TintColor
			end
		end

		local function setShaderPreset(preset)
			table17.Settings.Brightness = preset.Brightness
			table17.Settings.Exposure = preset.Exposure
			table17.Settings.BloomIntensity = preset.BloomIntensity
			table17.Settings.Saturation = preset.Saturation
			table17.Settings.TintColor = preset.TintColor

			if options.ShaderBrightness then
				options.ShaderBrightness:SetValue(preset.Brightness)
			end

			if options.ShaderExposure then
				options.ShaderExposure:SetValue(preset.Exposure)
			end

			if options.ShaderBloomIntensity then
				options.ShaderBloomIntensity:SetValue(preset.BloomIntensity)
			end

			if options.ShaderSaturation then
				options.ShaderSaturation:SetValue(preset.Saturation)
			end

			if options.ShaderTintColor then
				options.ShaderTintColor:SetValue(preset.TintColor)
			end

			if featureState.Shaders then
				applyShaderValues()
			end
		end

		local function refreshShaderPresets()
			local names = {}

			if listfiles and isfolder and isfolder("Resonance/VisualPresets") then
				for _, filePath in listfiles("Resonance/VisualPresets") do
					local fileName = filePath:match("([^/\\]+)%.json$")

					if fileName then
						names[#names + 1] = fileName
					end
				end
			end

			table.sort(names)

			if options.ShaderSavedPreset then
				options.ShaderSavedPreset:SetValues(names)
			end

			return names
		end

		value21:AddLabel("CurrentShaderPreset", { Text = "Current Preset: <b>Custom</b>", DoesWrap = true })

		value21:AddInput("ShaderPresetName", {
			Text = "Preset Name",
			ClearTextOnFocus = false,
			Callback = function() end,
		})

		value21:AddDropdown("ShaderSavedPreset", {
			Values = {},
			Default = nil,
			Multi = false,
			AllowNull = true,
			Searchable = true,
			Text = "Saved Preset",
			Callback = function() end,
		})

		value21:AddButton({
			Text = "Save Current",
			Icon = "settings",
			Func = function()
				local presetName = options.ShaderPresetName and options.ShaderPresetName.Value or ""

				if presetName == "" then
					return notify("Enter a preset name first!")
				end

				if not (writefile and makefolder and isfolder) then
					return notify("Your executor does not support filesystem presets.")
				end

				local settings_ = table17.Settings
				local ok = pcall(function()
					if not isfolder("Resonance") then
						makefolder("Resonance")
					end

					if not isfolder("Resonance/VisualPresets") then
						makefolder("Resonance/VisualPresets")
					end

					writefile("Resonance/VisualPresets/" .. presetName .. ".json", HttpService:JSONEncode({
						Brightness = settings_.Brightness,
						Exposure = settings_.Exposure,
						BloomIntensity = settings_.BloomIntensity,
						Saturation = settings_.Saturation,
						Tint = { settings_.TintColor.R, settings_.TintColor.G, settings_.TintColor.B },
						Skybox = configValues.SkyboxImage,
					}))
				end)

				if ok then
					refreshShaderPresets()
				end

				notify(ok and ("Preset saved: " .. presetName) or "Couldn't write the preset file.")
			end,
		})

		value21:AddButton({
			Text = "Load",
			Icon = "settings-2",
			Func = function()
				local presetName = (options.ShaderSavedPreset and options.ShaderSavedPreset.Value) or (options.ShaderPresetName and options.ShaderPresetName.Value) or ""

				if presetName == "" then
					return notify("Select or enter a preset name first!")
				end

				if not (readfile and isfile) then
					return notify("Your executor does not support filesystem presets.")
				end

				local path = "Resonance/VisualPresets/" .. presetName .. ".json"

				if not isfile(path) then
					return notify("Preset not found: " .. presetName)
				end

				local ok, result = pcall(function()
					return HttpService:JSONDecode(readfile(path))
				end)

				if not ok or type(result) ~= "table" then
					return notify("Couldn't read the preset file.")
				end

				local tintColor = Color3.new(1, 1, 1)

				if type(result.Tint) == "table" then
					tintColor = Color3.new(result.Tint[1] or 1, result.Tint[2] or 1, result.Tint[3] or 1)
				end

				setShaderPreset({
					Brightness = tonumber(result.Brightness) or 2.14,
					Exposure = tonumber(result.Exposure) or 0.24,
					BloomIntensity = tonumber(result.BloomIntensity) or 0.1,
					Saturation = tonumber(result.Saturation) or 0.05,
					TintColor = tintColor,
				})

				if type(result.Skybox) == "string" and result.Skybox ~= "" then
					configValues.SkyboxImage = result.Skybox
				end

				if uiLib.Labels.CurrentShaderPreset then
					local currentLabel = uiLib.Labels.CurrentShaderPreset
					local setText = currentLabel.SetText
					setText(currentLabel, ("Current Preset: <b>%*</b>"):format(presetName))
				end

				notify("Preset loaded: " .. presetName)
			end,
		})

		value21:AddButton({
			Text = "Delete",
			Func = function()
				local presetName = (options.ShaderSavedPreset and options.ShaderSavedPreset.Value) or (options.ShaderPresetName and options.ShaderPresetName.Value) or ""

				if presetName == "" then
					return notify("Select or enter a preset name first!")
				end

				if not (isfile and delfile) then
					return notify("Your executor does not support filesystem presets.")
				end

				local path = "Resonance/VisualPresets/" .. presetName .. ".json"

				if not isfile(path) then
					return notify("Preset not found: " .. presetName)
				end

				local ok = pcall(delfile, path)

				if ok then
					refreshShaderPresets()
				end

				notify(ok and ("Preset deleted: " .. presetName) or "Couldn't delete the preset file.")
			end,
		})

		value21:AddButton({
			Text = "Refresh",
			Icon = "refresh-cw",
			Func = function()
				refreshShaderPresets()
				notify("Shader presets refreshed.")
			end,
		})

		Graphics:AddDivider("Particles")
		local particleSettings = sharedState.ParticleSettings

		local function func27(arg, arg2)
			particleSettings[arg] = arg2

			if particleSettings.Enabled then
				api.UpdateParticles(arg)
			end
		end

		Graphics:AddToggle("ParticlesT", { Text = "Particles", Default = false, Callback = api.SetParticlesEnabled }):AddColorPicker("ParticlesCo", {
			Default = particleSettings.Color,
			Title = "Color",
			Callback = function(arg)
				func27("Color", arg)
			end,
		})

		local value22 = Graphics:AddDependencyBox()
		value22:SetupDependencies({ { toggles.ParticlesT, true } })

		value22:AddDropdown("ParticlesDropdown", {
			Values = { "Circles", "Snowflakes", "Resonance", "Custom" },
			ValueImages = {
				["Circles"] = "circle",
				["Snowflakes"] = "snowflake",
				["Resonance"] = "sparkles",
				["Custom"] = "wand-sparkles",
			},
			Multi = false,
			Default = "Circles",
			Searchable = true,
			Text = "Texture",
			Callback = function(arg)
				if arg == "Resonance" then
					func27("Texture", "rbxassetid://79685990879972")
				elseif arg == "Snowflakes" then
					func27("Texture", "rbxassetid://14443362047")
				elseif arg == "Circles" then
					func27("Texture", "rbxassetid://242109931")
				elseif arg == "Custom" and configValues.CustomParticle then
					func27("Texture", configValues.CustomParticle)
				end
			end,
		})

		local value23 = value22:AddDependencyBox()
		value23:SetupDependencies({ { options.ParticlesDropdown, "Custom" } })

		value23:AddInput("customParticleBoxInput", {
			Text = "Custom Image ID/Link",
			ClearTextOnFocus = false,
			Callback = function(arg)
				api.ResolveAssetInput(arg, "ParticleTexture", "image", function(customParticle)
					configValues.CustomParticle = customParticle

					if options.ParticlesDropdown.Value == "Custom" then
						func27("Texture", customParticle or "rbxassetid://242109931")
					end
				end)
			end,
		})

		value22:AddSlider("PDensity", {
			Text = "Density (Count)",
			Default = particleSettings.Count,
			Min = 100,
			Max = 5000,
			Compact = true,
			Callback = function(arg)
				func27("Count", arg)
			end,
		})

		value22:AddSlider("PSize", {
			Text = "Size",
			Default = particleSettings.ParticleSize,
			Min = 0.1,
			Max = 5,
			Rounding = 1,
			Compact = true,
			Callback = function(arg)
				func27("ParticleSize", arg)
			end,
		})

		value22:AddSlider("PMaxSp", {
			Text = "Max Speed",
			Default = particleSettings.SpeedMax,
			Min = 0,
			Max = 10,
			Rounding = 1,
			Compact = true,
			Callback = function(arg)
				func27("SpeedMax", arg)
			end,
		})

		value22:AddSlider("PBoxSize", {
			Text = "Box Size",
			Default = particleSettings.BoxSize,
			Min = 50,
			Max = 2000,
			Compact = true,
			Callback = function(arg)
				func27("BoxSize", arg)
			end,
		})

		Graphics:AddDivider("Boost FPS")
		Graphics:AddToggle("BoostFPS", { Text = "Boost FPS", Default = false, Callback = api.SetBoostFPS })

		Graphics:AddDropdown("BoostFPSOptions", {
			Text = "Disable",
			Values = { "Materials", "Textures", "Reflections", "Shadows" },
			ValueImages = {
				["Materials"] = "layers",
				["Textures"] = "image",
				["Reflections"] = "sun",
				["Shadows"] = "moon",
			},
			Default = { "Materials", "Textures", "Reflections", "Shadows" },
			Multi = true,
			AllowNull = true,
			Callback = api.SetBoostFPSOptions,
		})


	end

	do
		local Character = tabPages.Visual:AddRightGroupbox("Character", "person-standing")

		Character:AddToggle("ForcefieldChar", {
			Text = "Highlight Your Character",
			Default = false,
			Callback = api.SetCharacterHighlight,
		}):AddColorPicker("ForcefieldColor", {
			Default = configValues.ForcefieldColor,
			Title = "Highlight Color",
			Callback = function(forcefieldColor)
				configValues.ForcefieldColor = forcefieldColor
				api.UpdateCharacterHighlight()
			end,
		})

		api.AddRainbowToggle(Character, "RGBForcefieldChar", "RGB Highlight", "ForcefieldColor")

		Character:AddDropdown("CharacterHighlightAffect", {
			Text = "Affect",
			Values = { "Character", "Coconut Forms", "China Hat", "Anti Kick" },
			ValueImages = {
				["Character"] = "person-standing",
				["Coconut Forms"] = "circle",
				["China Hat"] = "triangle",
				["Anti Kick"] = "shield",
			},
			Default = { "Character", "Coconut Forms", "China Hat", "Anti Kick" },
			Multi = true,
			AllowNull = true,
			Callback = function(characterHighlightAffects)
				sharedState.CharacterHighlightAffects = characterHighlightAffects
				api.SetCharacterHighlight(featureState.ForcefieldChar)
			end,
		})

		Character:AddDivider("China Hat")

		Character:AddToggle("ChinaHat", { Text = "China Hat", Default = false, Callback = api.SetChinaHat }):AddColorPicker("ChinaHatColor", {
			Default = configValues.ChinaHatColor,
			Title = "Hat Color",
			Callback = function(chinaHatColor)
				configValues.ChinaHatColor = chinaHatColor
				api.UpdateChinaHat()
			end,
		})

		api.AddRainbowToggle(Character, "RGBChinaHat", "RGB China Hat", "ChinaHatColor")
	end

	do
		local value20 = tabPages.Visual:AddLeftTabbox("Game Tweaks", "sliders-horizontal")
		local value21 = value20:AddTab(nil, "spline")
		local table16 = {}

		for k in sharedState.LineTypes, nil, nil do
			table.insert(table16, k)
		end

		value21:AddDropdown("CustomLineDropdown", {
			Values = table16,
			Multi = false,
			Default = 1,
			Searchable = true,
			Text = "Line Texture",
			Callback = function(customLine)
				configValues.CustomLine = customLine
			end,
		})

		value21:AddToggle("EnableCL", {
			Text = "Toggle Custom Line",
			Default = false,
			Callback = function(customLine)
				featureState.CustomLine = customLine
			end,
		})

		value21:AddDivider()

		value21:AddToggle("GObjectInfo", {
			Text = "Grabbed Object Information",
			Default = false,
			Tooltip = "Shows you info about the object you're currently grabbing, what should I Add in this?",
			Callback = function(goi)
				featureState.GOI = goi
			end,
		})

		local value22 = value20:AddTab(nil, "crosshair")

		value22:AddToggle("CustomCrosshair", { Text = "Custom Crosshair", Default = false, Callback = api.SetCustomCrosshair }):AddColorPicker("CustomCrosshairColor", {
			Default = configValues.CustomCrosshairColor,
			Title = "Crosshair Color",
			Callback = function(customCrosshairColor)
				configValues.CustomCrosshairColor = customCrosshairColor
				api.UpdateCustomCrosshair()
			end,
		})

		value22:AddInput("CustomCrosshairImage", {
			Text = "Image Link/ID",
			ClearTextOnFocus = false,
			Callback = function(arg)
				api.ResolveAssetInput(arg, "CrosshairImage", "image", function(customCrosshairImage)
					configValues.CustomCrosshairImage = customCrosshairImage
					api.UpdateCustomCrosshair()
				end)
			end,
		})

		value22:AddSlider("CustomCrosshairSize", {
			Text = "Crosshair Size",
			Default = configValues.CustomCrosshairSize,
			Min = 8,
			Max = 128,
			Rounding = 0,
			Suffix = " px",
			Compact = true,
			Callback = function(customCrosshairSize)
				configValues.CustomCrosshairSize = customCrosshairSize
				api.UpdateCustomCrosshair()
			end,
		})

		local value23 = value20:AddTab(nil, 91048141324648)

		api.UpdateBlackHoleImage = function()
			local state12 = featureState.CustomBlackHole and configValues.CustomBlackhole ~= nil

			for _, value24 in workspace:GetChildren() do
				if not (value24.Name ~= "BlackHoleKick" and value24.Name ~= "StayedBH") then
					local hole = value24:FindFirstChild("Hole")
					local billboardGui = hole and hole:FindFirstChild("BillboardGui")
					local large = billboardGui and billboardGui:FindFirstChild("Large")
					billboardGui = billboardGui and billboardGui:FindFirstChild("Small")

					if hole and large and large:IsA("ImageLabel") then
						local customBlackhole

						if state12 then
							customBlackhole = configValues.CustomBlackhole
						else
							customBlackhole = "rbxassetid://9920612764"
						end

						large.Image = customBlackhole
						local customBHColor

						if state12 then
							customBHColor = configValues.CustomBHColor
						else
							customBHColor = Color3.new(0, 0, 0)
						end

						large.ImageColor3 = customBHColor
						local transparency

						if state12 then
							transparency = 1
						else
							transparency = 0
						end

						hole.Transparency = transparency

						if billboardGui then
							billboardGui.Visible = not state12
						end
					end
				end
			end
		end

		value23:AddDivider("Blackhole Sound")

		value23:AddInput("BlackholeSoundLink", {
			Text = "Sound ID/MP3 Link",
			ClearTextOnFocus = false,
			Callback = function(arg)
				api.ResolveAssetInput(arg, "BlackholeSound", "sound", function(customBlackholeSound)
					configValues.CustomBlackholeSound = customBlackholeSound
				end)
			end,
		})

		value23:AddToggle("EnableCBHS", {
			Text = "Toggle Custom Sound",
			Default = false,
			Callback = function(customBlackholeSound)
				featureState.CustomBlackholeSound = customBlackholeSound
			end,
		})

		value23:AddDivider("Blackhole Image")

		value23:AddInput("BlackholeLink", {
			Text = "Image Link/ID",
			ClearTextOnFocus = false,
			Callback = function(arg)
				api.ResolveAssetInput(arg, "BlackholeImage", "image", function(customBlackhole)
					configValues.CustomBlackhole = customBlackhole
					api.UpdateBlackHoleImage()
				end)
			end,
		})

		value23:AddToggle("EnableCBH", {
			Text = "Toggle Custom Image",
			Default = false,
			Callback = function(customBlackHole)
				featureState.CustomBlackHole = customBlackHole
				api.UpdateBlackHoleImage()
			end,
		})

		value23:AddDivider("Misc")

		value23:AddLabel("Blackhole Color"):AddColorPicker("BHColorPicker", {
			Default = Color3.new(1, 1, 1),
			Title = "Blackhole Color",
			Callback = function(customBHColor)
				configValues.CustomBHColor = customBHColor

				for _, value24 in workspace:GetChildren() do
					if not (value24.Name ~= "BlackHoleKick" and value24.Name ~= "StayedBH") then
						local hole = value24:WaitForChild("Hole", 0.25)

						if hole then
							local billboardGui = hole:WaitForChild("BillboardGui", 1.5)

							if billboardGui then
								local large = billboardGui:WaitForChild("Large", 1.5)
								local small = billboardGui:WaitForChild("Small", 1.5)

								if large and large:IsA("ImageLabel") then
									large.ImageColor3 = customBHColor
								end

								if small and small:IsA("ImageLabel") then
									small.ImageColor3 = customBHColor
								end
							end
						end
					end
				end
			end,
		})

		value23:AddToggle("EnableBHStaying", {
			Text = "Toggle Blackhole Staying",
			Default = false,
			Tooltip = "Makes blackholes not disappear after spinning, until you turn this off.",
			Callback = function(blackholeStaying)
				featureState.BlackholeStaying = blackholeStaying
			end,
		})

		local value24 = value20:AddTab(nil, "volume-2")
		local mapNoises = map:FindFirstChild("MapNoises")
		local table17 = {}

		local table18 = {
			{
				"MuteAmbience",
				"Mute Ambience",
				function(arg)
					return mapNoises and arg:IsDescendantOf(mapNoises)
				end,
			},
			{
				"MuteBoomboxes",
				"Mute Boomboxes & Jukeboxes",
				function(arg)
					return arg.Name ~= "SineWave" and arg.Parent and arg.Parent.Name == "Speaker"
				end,
			},
			{
				"MuteScreams",
				"Mute Screams",
				function(arg)
					return arg.Name == "Scream" and arg.Parent and arg.Parent.Name == "HumanoidRootPart"
				end,
				true,
			},
			{
				"MuteExplosions",
				"Mute Explosions",
				function(arg)
					local parent2 = arg.Parent
					return parent2 and parent2:IsA("BasePart") and parent2.Name == "Part" and parent2.Parent == workspace
				end,
			},
			{
				"MuteSoundwaves",
				"Mute Soundwaves",
				function(arg)
					return arg.Name == "SineWave"
				end,
				true,
			},
			{
				"MuteRhythmMakers",
				"Mute Rhythm Makers",
				function(arg)
					return arg.Name:lower():match("^sound[1-8]$") ~= nil
				end,
				true,
			},
			{
				"MuteInstruments",
				"Mute Instruments",
				function(arg)
					return arg.Parent and arg.Parent.Name == "MusicPart"
				end,
				true,
			},
		}

		local function func21(arg)
			for _, value25 in table18, nil, nil do
				local value26 = toggles[value25[1]]
				if value26 and value26.Value and value25[3](arg) then
					return value25
				end
			end

			return false
		end

		local function func22(arg)
			if not arg:IsA("Sound") then
				return
			end
			local value25 = func21(arg)
			local value26 = table17[arg]

			if value25 then
				if not value26 then
					local table19 = { arg.Volume }
					table17[arg] = table19

					if value25[4] then
						table19[2] = arg:GetPropertyChangedSignal("Volume"):Connect(function()
							if func21(arg) and arg.Volume ~= 0 then
								arg.Volume = 0
							end
						end)
					end
				end

				arg.Volume = 0
			elseif value26 then
				table17[arg] = nil

				if value26[2] then
					value26[2]:Disconnect()
				end

				if arg.Parent then
					arg.Volume = value26[1]
				end
			end
		end

		local function func23(arg)
			local state12 = false

			for _, value25 in table18, nil, nil do
				state12 = state12 or toggles[value25[1]].Value
			end

			api.SetRuntimeConnection("MutedSounds", workspace.DescendantAdded, state12, func22)

			for k in table17, nil, nil do
				func22(k)
			end

			if arg then
				for _, value25 in workspace:QueryDescendants("Sound") do
					func22(value25)
				end
			end
		end

		api.ClearMutedSounds = function()
			api.SetRuntimeConnection("MutedSounds", nil, false)

			for k, value25 in table17, nil, nil do
				if value25[2] then
					value25[2]:Disconnect()
				end

				if k.Parent then
					k.Volume = value25[1]
				end
			end

			table.clear(table17)
		end

		for _, value25 in table18, nil, nil do
			value24:AddToggle(value25[1], {
				Text = value25[2],
				Default = false,
				Callback = function(arg)
					func23(arg)
				end,
			})
		end
	end

	do
		local Sky = tabPages.Visual:AddLeftGroupbox("Sky", "cloudy")
		local sky = Lighting:FindFirstChildOfClass("Sky")
		local state12 = not sky
		local table16 = { Created = state12, ClockTime = Lighting.ClockTime }

		if state12 then
			sky = Instance.new("Sky")
			sky.Name = "ResonanceSky"
			sky.Parent = Lighting
		end

		table16.Instance = sky
		table16.SunAngularSize = sky.SunAngularSize
		table16.SkyboxBk = sky.SkyboxBk
		table16.SkyboxDn = sky.SkyboxDn
		table16.SkyboxFt = sky.SkyboxFt
		table16.SkyboxLf = sky.SkyboxLf
		table16.SkyboxRt = sky.SkyboxRt
		table16.SkyboxUp = sky.SkyboxUp

		local function func21()
			if sky and sky.Parent == Lighting then
				return sky
			end
			sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky")
			local value20 = sky
			local name

			if sky.Name ~= "Sky" then
				name = sky.Name
			else
				name = "ResonanceSky"
			end

			value20.Name = name
			sky.Parent = Lighting
			return sky
		end

		local function func22(arg)
			local value20 = func21()

			local table17 = arg and { SkyboxBk = arg, SkyboxDn = arg, SkyboxFt = arg, SkyboxLf = arg, SkyboxRt = arg, SkyboxUp = arg } or {
				SkyboxBk = table16.SkyboxBk,
				SkyboxDn = table16.SkyboxDn,
				SkyboxFt = table16.SkyboxFt,
				SkyboxLf = table16.SkyboxLf,
				SkyboxRt = table16.SkyboxRt,
				SkyboxUp = table16.SkyboxUp,
			}

			for k, value21 in pairs(table17) do
				value20[k] = value21
			end
		end

		Sky:AddDivider("Skybox")

		Sky:AddToggle("CustomSkyboxT", {
			Text = "Custom Skybox",
			Default = false,
			Callback = function(arg)
				if arg and configValues.SkyboxImage then
					func22(configValues.SkyboxImage)
				else
					func22()
				end
			end,
		})

		Sky:AddInput("SkyboxLink", {
			Text = "Skybox Link/Image ID",
			ClearTextOnFocus = false,
			Callback = function(arg)
				api.ResolveAssetInput(arg, "SkyboxImage", "image", function(skyboxImage)
					configValues.SkyboxImage = skyboxImage

					if toggles.CustomSkyboxT.Value then
						func22(skyboxImage)
					end
				end)
			end,
		})

		Sky:AddDivider("Sun")

		Sky:AddSlider("TimeOfDay", {
			Text = "Time Of Day",
			Default = Lighting.ClockTime,
			Min = 0,
			Max = 23,
			Rounding = 0,
			Callback = function(clockTime)
				Lighting.ClockTime = clockTime
			end,
		})

		Sky:AddSlider("SunSize", {
			Text = "Sun Size",
			Default = sky.SunAngularSize,
			Min = 0,
			Max = 60,
			Rounding = 0,
			Callback = function(sunAngularSize)
				func21().SunAngularSize = sunAngularSize
			end,
		})

		Sky:AddDivider("Clouds")
		local clouds = terrain:FindFirstChildOfClass("Clouds")
		table16.CloudsCreated = not clouds
		clouds = clouds or Instance.new("Clouds")
		clouds.Parent = terrain
		table16.Clouds = clouds
		table16.CloudColor = clouds.Color
		table16.CloudDensity = clouds.Density
		table16.CloudCover = clouds.Cover
		table16.CloudsEnabled = clouds.Enabled

		Sky:AddLabel("Clouds Color"):AddColorPicker("CloudColor", {
			Default = clouds.Color,
			Title = "Color",
			Callback = function(color)
				clouds.Color = color
			end,
		})

		Sky:AddSlider("CloudsDensity", {
			Text = "Clouds Density",
			Default = math.round(table16.CloudDensity * 1000) / 1000,
			Min = 0,
			Max = 1,
			Rounding = 3,
			Callback = function(density)
				clouds.Density = density
			end,
		})

		Sky:AddSlider("CloudsCover", {
			Text = "Clouds Cover",
			Default = math.round(table16.CloudCover * 1000) / 1000,
			Min = 0,
			Max = 1,
			Rounding = 3,
			Callback = function(cover)
				clouds.Cover = cover
			end,
		})

		Sky:AddToggle("CloudsEnabled", {
			Text = "Enable Clouds",
			Default = clouds.Enabled,
			Callback = function(enabled)
				clouds.Enabled = enabled
			end,
		})

		api.AddRainbowToggle(Sky, "RGBClouds", "RGB Clouds", "CloudColor")

		api.RestoreSkySettings = function()
			Lighting.ClockTime = table16.ClockTime

			if table16.Created then
				if table16.Instance.Parent then
					table16.Instance:Destroy()
				end
			elseif table16.Instance.Parent then
				sky = table16.Instance
				sky.SunAngularSize = table16.SunAngularSize
				func22()
			end

			if table16.CloudsCreated then
				if clouds.Parent then
					clouds:Destroy()
				end
			elseif clouds.Parent then
				clouds.Color = table16.CloudColor
				clouds.Density = table16.CloudDensity
				clouds.Cover = table16.CloudCover
				clouds.Enabled = table16.CloudsEnabled
			end
		end
	end

	do
		local selectedPlayersAC = sharedState.SelectedPlayersAC

		api.CreatePlayerDropdown(tabPages.AutoClicker:AddLeftGroupbox("Target", "user"), "AutoClicker", selectedPlayersAC, true, true, function()
			if api.SyncACPoseTargets then
				api.SyncACPoseTargets()
			end
		end)
	end

	do
		local Config = tabPages.AutoClicker:AddLeftGroupbox("Pose Setup", "settings")

		Config:AddToggle("AutoClicker", {
			Text = "Enabled",
			Default = false,
			Callback = function(arg)
				api.SetRuntimeToggle("AutoClicker", arg)
			end,
		})

		Config:AddToggle("IndependentACPoses", {
			Text = "Independent Target Poses",
			Default = false,
			Tooltip = "Keeps separate position and limb settings for every selected target",
			Callback = function(arg)
				if arg then
					local selectedACPoseTarget = configValues.SelectedACPoseTarget
					configValues.SelectedACPoseTarget = nil
					featureState.IndependentACPoses = true

					if api.SyncACPoseTargets then
						api.SyncACPoseTargets(selectedACPoseTarget)
					end
				else
					if configValues.SelectedACPoseTarget then
						api.CaptureACPose(configValues.SelectedACPoseTarget)
					end

					featureState.IndependentACPoses = false
				end
			end,
		})

		local value20 = Config:AddDependencyBox()
		value20:SetupDependencies({ { toggles.IndependentACPoses, true } })

		value20:AddDropdown("ACPoseTarget", {
			Values = {},
			Default = nil,
			Multi = false,
			Searchable = true,
			AllowNull = true,
			Text = "Edit Target Pose",
			FormatListValue = api.FormatPlayer,
			FormatDisplayValue = api.FormatPlayer,
			Callback = function(arg)
				local value21

				if type(arg) ~= "string" then
					value21 = arg
				else
					value21 = Players:FindFirstChild(arg)
				end

				local selectedACPoseTarget = configValues.SelectedACPoseTarget

				if selectedACPoseTarget and selectedACPoseTarget ~= value21 then
					api.CaptureACPose(selectedACPoseTarget)
				end

				configValues.SelectedACPoseTarget = value21

				if value21 then
					task.defer(api.LoadACEditorPose, sharedState.AutoClickerTargetPoses[value21.UserId] or api.CaptureACPose(value21))
				end
			end,
		})

		api.SyncACPoseTargets = function(arg)
			if not options.ACPoseTarget then
				return
			end

			if featureState.IndependentACPoses and configValues.SelectedACPoseTarget then
				api.CaptureACPose(configValues.SelectedACPoseTarget)
			end

			local table16 = {}

			for k in pairs(sharedState.SelectedPlayersAC) do
				if k and k.Parent then
					table16[#table16 + 1] = k.Name

					if featureState.IndependentACPoses and not sharedState.AutoClickerTargetPoses[k.UserId] then
						api.CaptureACPose(k)
					end
				end
			end

			table.sort(table16, function(arg2, arg3)
				return arg2:lower() < arg3:lower()
			end)

			options.ACPoseTarget:SetValues(table16)
			local selectedACPoseTarget = arg or configValues.SelectedACPoseTarget

			if typeof(selectedACPoseTarget) == "Instance" then
				selectedACPoseTarget = selectedACPoseTarget.Name
			end

			if not featureState.IndependentACPoses then
				selectedACPoseTarget = selectedACPoseTarget and not table.find(table16, selectedACPoseTarget)

				if selectedACPoseTarget then
					options.ACPoseTarget:SetValue(nil)
				end

				return
			end

			if not table.find(table16, selectedACPoseTarget) then
				selectedACPoseTarget = table16[1]
			end

			options.ACPoseTarget:SetValue(selectedACPoseTarget)
		end

		Config:AddToggle("CustomACPoseCenter", {
			Text = "Custom Pose Center",
			Default = false,
			Tooltip = "Centers every target pose around the selected player instead of you",
			Callback = function(customACPoseCenter)
				featureState.CustomACPoseCenter = customACPoseCenter
			end,
		})

		local value21 = Config:AddDependencyBox()
		value21:SetupDependencies({ { toggles.CustomACPoseCenter, true } })

		api.CreatePlayerDropdown(value21, "ACPoseCenter", sharedState.SelectedACPoseCenters, false, false, function(selectedACPoseCenter)
			configValues.SelectedACPoseCenter = selectedACPoseCenter
		end, "Pose Center")

		Config:AddDivider("Position")

		Config:AddSlider("ACCSecXO", {
			Text = "X Offset",
			Default = 0,
			Min = -10,
			Max = 10,
			Compact = true,
			Rounding = 1,
			Callback = function(arg)
				local autoClickerOffset = configValues.AutoClickerOffset
				configValues.AutoClickerOffset = CFrame.new(arg, autoClickerOffset.Y, autoClickerOffset.Z)
			end,
		})

		Config:AddSlider("ACCSecYO", {
			Text = "Y Offset",
			Default = 0,
			Min = -5,
			Max = 20,
			Compact = true,
			Rounding = 1,
			Callback = function(arg)
				local autoClickerOffset = configValues.AutoClickerOffset
				configValues.AutoClickerOffset = CFrame.new(autoClickerOffset.X, arg, autoClickerOffset.Z)
			end,
		})

		Config:AddSlider("ACCSecZO", {
			Text = "Z Offset",
			Default = -5,
			Min = -10,
			Max = 10,
			Compact = true,
			Rounding = 1,
			Callback = function(arg)
				local autoClickerOffset = configValues.AutoClickerOffset
				configValues.AutoClickerOffset = CFrame.new(autoClickerOffset.X, autoClickerOffset.Y, arg)
			end,
		})

		Config:AddDivider("Movement")

		Config:AddSlider("ACLimbDampingS", {
			Text = "Limb Damping",
			Default = 500,
			Min = 50,
			Max = 2000,
			Rounding = 0,
			Compact = true,
			Tooltip = "How softly the limbs react to rotation changes",
			Callback = function(acLimbDamping)
				configValues.ACLimbDamping = acLimbDamping
			end,
		})

		Config:AddSlider("ACBodyDampingS", {
			Text = "Body Damping",
			Default = 850,
			Min = 50,
			Max = 2000,
			Rounding = 0,
			Compact = true,
			Tooltip = "How softly the figures react to position changes",
			Callback = function(acBodyDamping)
				configValues.ACBodyDamping = acBodyDamping
			end,
		})

		Config:AddToggle("HoldACPosition", {
			Text = "Hold Position",
			Default = false,
			Tooltip = "Freezes the figures in place instead of following you around",
			Callback = function(holdACPosition)
				featureState.HoldACPosition = holdACPosition
			end,
		})

		Config:AddSlider("ACCharacterTransparency", {
			Text = "Targets Transparency",
			Default = 0,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(autoClickerTransparency)
				configValues.AutoClickerTransparency = autoClickerTransparency
			end,
		})

	end

	do
		local value20 = tabPages.AutoClicker:AddRightTabbox()
		local Offset = value20:AddTab("Offset", "move-diagonal")
		local Rotation = value20:AddTab("Rotation", "refresh-cw")

		Rotation:AddButton({
			Text = "Copy Your Limb Rotations",
			Icon = "refresh-cw",
			Func = function()
				local value22, value23, value24 = api.Char(localPlayer)
				local torso = value22 and value22:FindFirstChild("Torso")

				if not (value23 and value24 and value24.Health > 0 and torso) then
					return
				end

				for _, value25 in { "Head", "Right Arm", "Left Arm", "Right Leg", "Left Leg" } do
					local value26 = value22:FindFirstChild(value25)

					if value26 then
						local relCFrame = torso.CFrame:ToObjectSpace(value26.CFrame)
						local relX, relY, relZ = relCFrame:ToOrientation()
						local limbRotation = Vector3.new(math.deg(relX), math.deg(relY), math.deg(relZ))

						sharedState.ACRotation[value25] = limbRotation

						if options["ACRSecXO" .. value25] then
							options["ACRSecXO" .. value25]:SetValue(limbRotation.X)
						end

						if options["ACRSecYO" .. value25] then
							options["ACRSecYO" .. value25]:SetValue(limbRotation.Y)
						end

						if options["ACRSecZO" .. value25] then
							options["ACRSecZO" .. value25]:SetValue(limbRotation.Z)
						end
					end
				end
			end,
		})

		Offset:AddDropdown("ACLimbO", {
			Values = { "Head", "Right Leg", "Right Arm", "Left Leg", "Left Arm" },
			ValueImages = {
				["Head"] = "circle",
				["Right Leg"] = "footprints",
				["Right Arm"] = "hand",
				["Left Leg"] = "footprints",
				["Left Arm"] = "hand",
			},
			Default = 1,
			Multi = false,
			Searchable = true,
			Text = "Select limb",
		})

		Rotation:AddDropdown("ACLimbR", {
			Values = { "Head", "Torso", "Right Leg", "Right Arm", "Left Leg", "Left Arm" },
			ValueImages = {
				["Head"] = "circle",
				["Torso"] = "square",
				["Right Leg"] = "footprints",
				["Right Arm"] = "hand",
				["Left Leg"] = "footprints",
				["Left Arm"] = "hand",
			},
			Default = 1,
			Multi = false,
			Searchable = true,
			Text = "Select limb",
		})

		for _, value21 in { "Head", "Torso", "Right Leg", "Right Arm", "Left Leg", "Left Arm" }, nil, nil do
			local value22 = Rotation:AddDependencyBox()
			value22:SetupDependencies({ { options.ACLimbR, value21 } })

			value22:AddSlider("ACRSecXO" .. value21, {
				Text = "X Rotation",
				Default = 0,
				Min = -180,
				Max = 180,
				Compact = true,
				Rounding = 1,
				Callback = function(arg)
					local value23 = sharedState.ACRotation[value21]
					sharedState.ACRotation[value21] = Vector3.new(arg, value23.Y, value23.Z)
				end,
			})

			value22:AddSlider("ACRSecYO" .. value21, {
				Text = "Y Rotation",
				Default = 0,
				Min = -180,
				Max = 180,
				Compact = true,
				Rounding = 1,
				Callback = function(arg)
					local value23 = sharedState.ACRotation[value21]
					sharedState.ACRotation[value21] = Vector3.new(value23.X, arg, value23.Z)
				end,
			})

			value22:AddSlider("ACRSecZO" .. value21, {
				Text = "Z Rotation",
				Default = 0,
				Min = -180,
				Max = 180,
				Compact = true,
				Rounding = 1,
				Callback = function(arg)
					local value23 = sharedState.ACRotation[value21]
					sharedState.ACRotation[value21] = Vector3.new(value23.X, value23.Y, arg)
				end,
			})

			if value21 ~= "Torso" then
				local value23 = Offset:AddDependencyBox()
				value23:SetupDependencies({ { options.ACLimbO, value21 } })

				value23:AddSlider("ACOSecXO" .. value21, {
					Text = "X Offset",
					Default = sharedState.ACOffset[value21].X,
					Min = -5,
					Max = 5,
					Compact = true,
					Rounding = 1,
					Callback = function(arg)
						local value24 = sharedState.ACOffset[value21]
						sharedState.ACOffset[value21] = Vector3.new(arg, value24.Y, value24.Z)
					end,
				})

				value23:AddSlider("ACOSecYO" .. value21, {
					Text = "Y Offset",
					Default = sharedState.ACOffset[value21].Y,
					Min = -5,
					Max = 5,
					Compact = true,
					Rounding = 1,
					Callback = function(arg)
						local value24 = sharedState.ACOffset[value21]
						sharedState.ACOffset[value21] = Vector3.new(value24.X, arg, value24.Z)
					end,
				})

				value23:AddSlider("ACOSecZO" .. value21, {
					Text = "Z Offset",
					Default = sharedState.ACOffset[value21].Z,
					Min = -5,
					Max = 5,
					Compact = true,
					Rounding = 1,
					Callback = function(arg)
						local value24 = sharedState.ACOffset[value21]
						sharedState.ACOffset[value21] = Vector3.new(value24.X, value24.Y, arg)
					end,
				})
			end
		end
	end

	do
		local Presets = tabPages.AutoClicker:AddRightGroupbox("Presets", "settings-2")
		local table16 = {}

		for k in sharedState.AutoClickerPoses, nil, nil do
			table.insert(table16, k)
		end

		local value20 = writefile and readfile and isfile and makefolder and isfolder and listfiles and delfile
		local text5 = "Resonance/AutoClickerPresets"

		api.LoadACPreset = function(arg)
			return api.LoadACEditorPose(arg)
		end

		api.SyncACCustomPresets = function(arg)
			if not options.ACCustomPoseS then
				return
			end
			local table17 = {}

			for k in sharedState.CustomACPresets, nil, nil do
				table.insert(table17, k)
			end

			table.sort(table17, function(arg2, arg3)
				return tostring(arg2):lower() < tostring(arg3):lower()
			end)

			options.ACCustomPoseS:SetValues(table17)
			local selectedCustomACPose = arg or configValues.SelectedCustomACPose
			local acCustomPoseS = options.ACCustomPoseS
			local setValue = acCustomPoseS.SetValue

			if not table.find(table17, selectedCustomACPose) then
				selectedCustomACPose = nil
			end

			setValue(acCustomPoseS, selectedCustomACPose)
		end

		api.SaveACCustomPresets = function(arg, arg2)
			if not value20 then
				return false, "Your exploit does not support filesystem presets."
			end

			local ok = pcall(function()
				if not isfolder("Resonance") then
					makefolder("Resonance")
				end

				if not isfolder("Resonance/AutoClickerPresets") then
					makefolder("Resonance/AutoClickerPresets")
				end

				writefile(text5 .. "/" .. arg .. ".json", HttpService:JSONEncode(arg2))
			end)

			local text6

			if ok then
				text6 = nil
			else
				text6 = "Couldn't write the preset file."
			end

			return ok, text6
		end

		if value20 then
			if not pcall(function()
				if not isfolder("Resonance") then
					makefolder("Resonance")
				end

				if not isfolder("Resonance/AutoClickerPresets") then
					makefolder("Resonance/AutoClickerPresets")
				end

				for _, value21 in ipairs(listfiles("Resonance/AutoClickerPresets")) do
					if value21:sub(-5) == ".json" then
						local match = value21:match("([^/\\]+)%.json$")

						local ok, result = pcall(function()
							return HttpService:JSONDecode(readfile(value21))
						end)

						if ok and typeof(result) == "table" then
							sharedState.CustomACPresets[match] = result
						end
					end
				end
			end) then
				notify("Custom Auto-Clicker presets couldn't be loaded.")
			end
		end

		Presets:AddDropdown("ACPoseS", {
			Values = table16,
			Default = 2,
			Multi = false,
			Searchable = true,
			Text = "Choose Preset",
			Callback = function(selectedACPose)
				configValues.SelectedACPose = selectedACPose
			end,
		})

		Presets:AddButton({
			Text = "Load Preset",
			Func = function()
				local value21 = sharedState.AutoClickerPoses[configValues.SelectedACPose]
				if not value21 then
					return
				end

				if api.LoadACPreset(value21) then
					notify("Successfully loaded preset!")
				end
			end,
		})

		Presets:AddDivider("Custom")

		Presets:AddInput("ACCustomPresetName", {
			Text = "Preset Name",
			Placeholder = "Type a custom preset name",
			Default = "",
			Callback = function(arg)
				configValues.CustomACPresetName = tostring(arg or "")
			end,
		})

		Presets:AddDropdown("ACCustomPoseS", {
			Values = {},
			Default = nil,
			Multi = false,
			Searchable = true,
			AllowNull = true,
			Text = "Custom Preset",
			Callback = function(selectedCustomACPose)
				configValues.SelectedCustomACPose = selectedCustomACPose
			end,
		})

		api.SyncACCustomPresets()
		local state12 = not value20

		if state12 then
			options.ACCustomPresetName:SetDisabled(true)
			options.ACCustomPoseS:SetDisabled(true)
		end

		Presets:AddButton({
			Text = "Save Current Preset",
			Disabled = state12,
			DisabledTooltip = "Your exploit is missing readfile/writefile support.",
			Func = function()
				local text6 = tostring(configValues.CustomACPresetName or ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("[%c<>:\"/\\|%?%*]", "")
				if text6 == "" then
					notify("Enter a preset name first.")
					return
				end
				local value21 = sharedState.CustomACPresets[text6]
				local table17 = {}
				local bodyPos = {}
				local num = tonumber(string.format("%.1f", configValues.AutoClickerOffset.X))
				local num2 = tonumber(string.format("%.1f", configValues.AutoClickerOffset.Y))
				local value22 = tonumber
				local format = string.format
				local z = configValues.AutoClickerOffset.Z
				bodyPos[1] = num
				bodyPos[2] = num2

				do
					local values = table.pack(value22(format("%.1f", z)))
					table.move(values, 1, values.n, 3, bodyPos)
				end

				table17.BodyPos = bodyPos
				table17.LimbOffsets = {}

				for k, value23 in sharedState.ACRotation, nil, nil do
					local table18 = {}
					local num3 = tonumber(string.format("%.1f", value23.X))
					local num4 = tonumber(string.format("%.1f", value23.Y))
					local value24 = tonumber
					local format2 = string.format
					local z2 = value23.Z
					table18[1] = num3
					table18[2] = num4

					do
						local values = table.pack(value24(format2("%.1f", z2)))
						table.move(values, 1, values.n, 3, table18)
					end

					table17[k] = table18
				end

				for k, value23 in sharedState.ACOffset, nil, nil do
					local limbOffsets = table17.LimbOffsets
					local table18 = {}
					local num3 = tonumber(string.format("%.1f", value23.X))
					local num4 = tonumber(string.format("%.1f", value23.Y))
					local value24 = tonumber
					local format2 = string.format
					local z2 = value23.Z
					table18[1] = num3
					table18[2] = num4

					do
						local values = table.pack(value24(format2("%.1f", z2)))
						table.move(values, 1, values.n, 3, table18)
					end

					limbOffsets[k] = table18
				end

				sharedState.CustomACPresets[text6] = table17
				local value23, value24 = api.SaveACCustomPresets(text6, table17)

				if not value23 then
					sharedState.CustomACPresets[text6] = value21
					notify("Couldn't save custom preset: " .. value24)
					return
				end

				api.SyncACCustomPresets(text6)
				options.ACCustomPresetName:SetValue(text6)
				local value25 = notify
				local text7

				if value21 then
					text7 = "Updated custom preset!"
				else
					text7 = "Saved custom preset!"
				end

				value25(text7)
			end,
		})

		Presets:AddButton({
			Text = "Load Custom Preset",
			Disabled = state12,
			DisabledTooltip = "Your exploit is missing readfile/writefile support.",
			Func = function()
				if not configValues.SelectedCustomACPose then
					notify("Select a custom preset first.")
					return
				end
				local value21 = sharedState.CustomACPresets[configValues.SelectedCustomACPose]

				if not value21 then
					notify("That custom preset doesn't exist anymore.")
					api.SyncACCustomPresets()
					return
				end

				if api.LoadACPreset(value21) then
					options.ACCustomPresetName:SetValue(configValues.SelectedCustomACPose)
					notify("Successfully loaded custom preset!")
				end
			end,
		})

		Presets:AddButton({
			Text = "Delete Custom Preset",
			Disabled = state12,
			DisabledTooltip = "Your exploit is missing readfile/writefile support.",
			DoubleClick = true,
			Risky = true,
			Func = function()
				if not configValues.SelectedCustomACPose then
					notify("Select a custom preset first.")
					return
				end
				local value21 = sharedState.CustomACPresets[configValues.SelectedCustomACPose]
				sharedState.CustomACPresets[configValues.SelectedCustomACPose] = nil

				if not pcall(function()
					delfile(text5 .. "/" .. configValues.SelectedCustomACPose .. ".json")
				end) then
					sharedState.CustomACPresets[configValues.SelectedCustomACPose] = value21
					notify("Couldn't delete custom preset.")
					return
				end

				configValues.SelectedCustomACPose = nil
				options.ACCustomPresetName:SetValue("")
				api.SyncACCustomPresets()
				notify("Deleted custom preset!")
			end,
		})

		if state12 then
			Presets:AddLabel("Custom presets require readfile/writefile support.", true)
		end
	end

	api.GetTarget = function()
		if not uiLib.IsMobile and mouse then
			return mouse.Target
		end
		local viewportSize = currentCamera.ViewportSize
		local value20 = currentCamera:ViewportPointToRay(viewportSize.X / 2, viewportSize.Y / 2)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		local value21 = api.Char()

		if value21 then
			raycastParams.FilterDescendantsInstances = { value21 }
		end

		local hit = workspace:Raycast(value20.Origin, value20.Direction * 1000, raycastParams)
		return hit and hit.Instance
	end

	api.GetHit = function()
		if not uiLib.IsMobile and mouse then
			return mouse.Hit
		end
		local viewportSize = currentCamera.ViewportSize
		local value20 = currentCamera:ViewportPointToRay(viewportSize.X / 2, viewportSize.Y / 2)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		local value21 = api.Char()

		if value21 then
			raycastParams.FilterDescendantsInstances = { value21 }
		end

		local hit = workspace:Raycast(value20.Origin, value20.Direction * 1000, raycastParams)
		local cframe

		if hit then
			cframe = CFrame.new(hit.Position)
		else
			cframe = CFrame.new(value20.Origin + value20.Direction * 1000)
		end

		return cframe
	end

	api.AddKeybind = function(arg, arg2, arg3, arg4, arg5, arg6)
		arg:AddLabel(arg3):AddKeyPicker(arg2, { Text = arg3, Default = arg4, NoUI = true, Mode = arg5, Callback = arg6 })

		if arg5 == "Toggle" then
			sharedState.ToggleStates[arg3] = false
		end

		sharedState.RegisteredKeybinds[arg3] = function()
			if arg5 == "Toggle" then
				sharedState.ToggleStates[arg3] = not sharedState.ToggleStates[arg3]
				arg6(sharedState.ToggleStates[arg3])
			else
				arg6(true)
			end
		end

		table.insert(sharedState.KeybindNames, arg3)
	end

	api.AddMobileButton = function(arg, position)
		if not sharedState.RegisteredKeybinds[arg] or sharedState.ActiveDraggableButtons[arg] then
			return
		end

		local value20 = uiLib:AddDraggableButton(arg, function()
			local value20 = sharedState.RegisteredKeybinds[arg]

			if value20 then
				value20()
			end
		end)

		if typeof(position) == "UDim2" then
			value20.Button.Position = position
		end

		sharedState.ActiveDraggableButtons[arg] = value20
		return value20
	end

	api.RemoveMobileButton = function(arg)
		local value20 = sharedState.ActiveDraggableButtons[arg]
		if not value20 then
			return
		end
		value20:Destroy()
		sharedState.ActiveDraggableButtons[arg] = nil
	end

	do
		local LocalPlayer = tabPages.Keybinds:AddLeftGroupbox("LocalPlayer", "user")

		LocalPlayer:AddToggle("SmoothClickTP", {
			Text = "Smooth Click TP",
			Default = true,
			Callback = function(smoothClickTP)
				featureState.SmoothClickTP = smoothClickTP
			end,
		})

		local num36 = 0
		local clickTPGliding = false
		local clickTPTarget = nil

		api.AddKeybind(LocalPlayer, "ClickTPKey", "Click TP", "Z", "Press", function()
			if not api.GetTarget() then
				return
			end
			local value21, assemblyRootPart = api.Char()
			assemblyRootPart = assemblyRootPart and assemblyRootPart.AssemblyRootPart
			local value22 = api.GetHit()
			if not assemblyRootPart or not value22 then
				return
			end
			local num37 = value22.Position + Vector3.new(0, 3, 0)
			local num38 = assemblyRootPart.CFrame - assemblyRootPart.Position

			if not featureState.SmoothClickTP then
				api.Teleport(assemblyRootPart, CFrame.new(num37) * num38)
				return
			end

			if not clickTPGliding then
				clickTPGliding = true
				clickTPTarget = num37
				num36 += 1

				task.spawn(function()
					local value20 = num36
					local position = assemblyRootPart.Position
					local now2 = tick()

					while true do
					if value20 ~= num36 or not assemblyRootPart.Parent then
						break
					end

					local num39 = math.min((tick() - now2) / 0.3, 1)
					local num40 = num39 * (2 - num39)
					api.Teleport(assemblyRootPart, CFrame.new(position:Lerp(clickTPTarget, num40)) * num38)
					task.wait()

					if num40 >= 1 then
						break
					end
				end

				if value20 == num36 then
					clickTPGliding = false
					clickTPTarget = nil
				end
				end)
			else
				clickTPTarget = num37
			end
			end)

		api.AddKeybind(LocalPlayer, "ResetCharKey", "Reset Character", nil, "Press", function()
			local value20, value21, value22 = api.Char()

			if value22 and value22.Health ~= 0 then
				value22.Health = 0
				value22:ChangeState(Enum.HumanoidStateType.Dead)
			end
		end)

		api.AddKeybind(LocalPlayer, "SitOnBlobmanKey", "Sit on Blobman", nil, "Press", function()
			blobApi.Sit()
		end)

		api.AddKeybind(LocalPlayer, "ZoomKey", "Zoom", nil, "Toggle", function(zoom)
			featureState.Zoom = zoom

			if zoom then
				pcall(function()
					RunService:UnbindFromRenderStep("RSCZoom")
				end)

				RunService:BindToRenderStep("RSCZoom", Enum.RenderPriority.Camera.Value + 1, api.UpdateZoomCamera)
				cFrame = currentCamera.CFrame
				api.TweenFOV(configValues.ZoomFOV, 0.35)
			else
				pcall(function()
					RunService:UnbindFromRenderStep("RSCZoom")
				end)

				cFrame = nil
				api.TweenFOV(fieldOfView, 0.35)
			end
		end)

		api.AddKeybind(LocalPlayer, "OwnSelfKey", "Escape any Grab", nil, "Press", api.ExtraEscape)
		LocalPlayer:AddDivider()

		api.AddKeybind(LocalPlayer, "RemoveLegsKey1", "Remove legs", nil, "Press", function()
			api.BreakLimb(localPlayer, "Legs")
		end)

		api.AddKeybind(LocalPlayer, "RemoveArmsKey1", "Remove arms", nil, "Press", function()
			api.BreakLimb(localPlayer, "Arms")
		end)

		api.AddKeybind(LocalPlayer, "RemoveAllKey1", "Remove legs and arms", nil, "Press", function()
			api.BreakLimb(localPlayer, "All")
		end)

		LocalPlayer:AddDivider()

		api.AddKeybind(LocalPlayer, "FrontflipKey", "Frontflip", nil, "Press", function()
			local value20, value21, value22 = api.Char()

			if value20 and value21 and value22 and value22.Health ~= 0 and not featureState.GucciAntiGrab and not featureState.Invisibility then
				value22:ChangeState("Jumping")
				task.wait()
				value22.Sit = true

				for i = 1, 360 do
					task.delay(i / 720, function()
						value22.Sit = true
						value21.CFrame = value21.CFrame * CFrame.Angles(-0.0174533, 0, 0)
					end)
				end

				task.wait(0.55)
				value22.Sit = false
			end
		end)

		api.AddKeybind(LocalPlayer, "BackflipKey", "Backflip", nil, "Press", function()
			local value20, value21, value22 = api.Char()

			if value20 and value21 and value22 and value22.Health ~= 0 and not featureState.GucciAntiGrab and not featureState.Invisibility then
				value22:ChangeState("Jumping")
				task.wait()
				value22.Sit = true

				for i = 1, 360 do
					task.delay(i / 720, function()
						value22.Sit = true
						value21.CFrame = value21.CFrame * CFrame.Angles(0.0174533, 0, 0)
					end)
				end

				task.wait(0.55)
				value22.Sit = false
			end
		end)
	end

	do
		local Players2 = tabPages.Keybinds:AddRightGroupbox("Players", "users-round")

		api.AddKeybind(Players2, "rmgucciplr", "Remove Gucci Plr", nil, "Press", function()
			local value20 = api.GetTarget()

			if value20 and value20.Parent and Players:FindFirstChild(value20.Parent.Name) then
				api.RemoveGucci(Players:FindFirstChild(value20.Parent.Name))
			end
		end)

		api.AddKeybind(Players2, "bringplr", "Bring Player", nil, "Press", function()
			local value20 = api.GetTarget()
			local playerFromCharacter = value20 and value20.Parent and Players:GetPlayerFromCharacter(value20.Parent)

			if playerFromCharacter then
				api.BringPlayer(playerFromCharacter)
			end
		end)

		api.AddKeybind(Players2, "killplr", "Kill Player", nil, "Press", function()
			local value20 = api.GetTarget()

			if value20 and Players:FindFirstChild(value20.Parent.Name) then
				local value21 = Players:FindFirstChild(value20.Parent.Name)
				api.Kill(value21)
			end
		end)

		api.AddKeybind(Players2, "bkickplr", "Blob Kick Player", nil, "Press", function()
			local value20 = api.GetTarget()

			if value20 and Players:FindFirstChild(value20.Parent.Name) then
				local value21 = Players:FindFirstChild(value20.Parent.Name)
				blobApi.Sit()

				repeat
					task.wait()
				until parent

				blobApi.Kick(value21)
				task.wait(0.1)

				if parent then
					api.DestroyToy(parent)
				end
			end
		end)

		Players2:AddDivider()

		api.AddKeybind(Players2, "RemoveLegsKey", "Remove Legs Mouse", nil, "Press", function()
			local value20 = api.GetTarget()
			if not value20 then
				return
			end
			local value21 = Players:FindFirstChild(value20.Parent.Name)
			if not value21 then
				return
			end
			api.BreakLimb(value21, "Legs")
		end)

		api.AddKeybind(Players2, "RemoveArmsKey", "Remove Arms Mouse", nil, "Press", function()
			local value20 = api.GetTarget()
			if not value20 then
				return
			end
			local value21 = Players:FindFirstChild(value20.Parent.Name)
			if not value21 then
				return
			end
			api.BreakLimb(value21, "Arms")
		end)

		api.AddKeybind(Players2, "RemoveAllKey", "Remove Legs & Arms Mouse", nil, "Press", function()
			local value20 = api.GetTarget()
			if not value20 then
				return
			end
			local value21 = Players:FindFirstChild(value20.Parent.Name)
			if not value21 then
				return
			end
			api.BreakLimb(value21, "All")
		end)
	end

	do
		local Objects = tabPages.Keybinds:AddRightGroupbox("Objects", "boxes")

		local spawnToyChoices = {
			{ "Pallet", "PalletLightBrown" },
			{ "Train", "Train" },
			{ "Tractor", "TractorGreen" },
			{ "Sleigh", "SantaSleigh" },
			{ "Shuriken", "NinjaShuriken" },
			{ "You Decoy", "YouDecoy" },
		}
		local spawnToyValues = {}

		for _, value22 in spawnToyChoices do
			table.insert(spawnToyValues, value22[1])
		end

		Objects:AddDropdown("SpawnToySelector", {
			Values = spawnToyValues,
			Default = "Pallet",
			Multi = false,
			Searchable = true,
			Text = "Spawn Toy",
			Tooltip = "What the Spawn Toy keybind spawns",
			Callback = function(spawnToy)
				for _, value22 in spawnToyChoices do
					if value22[1] == spawnToy then
						configValues.SpawnToyName = value22[2]
						break
					end
				end
			end,
		})

		api.AddKeybind(Objects, "SpawnToyKey", "Spawn Toy", nil, "Press", function()
			remotes.SpawnToy:InvokeServer(configValues.SpawnToyName or "PalletLightBrown", currentCamera.CFrame, workspace.RotateOrientPart.Rotation)
		end)

		api.AddKeybind(Objects, "anchorobject", "Anchor Object", nil, "Press", api.ToggleAnchor)

		api.AddKeybind(Objects, "destroyobject", "Destroy Object", nil, "Press", function()
			local parent2 = api.GetTarget()
			parent2 = parent2 and parent2.Parent

			if parent2 then
				api.DestroyObject(parent2)
			end
		end)

		api.AddKeybind(Objects, "AutoClicker", "Auto Clicker", nil, "Press", function()
			local value20 = api.GetTarget()
			local parent2 = value20 and value20.Parent

			if not parent2 or sharedState.AutoClicker[parent2] or parent2:IsDescendantOf(map) then
				if parent2 then
					sharedState.AutoClicker[parent2] = nil
				end

				return
			end

			local state12 = nil

			if Players:FindFirstChild(parent2.Name) then
				state12 = true
			end

			local highlight = Instance.new("Highlight")
			highlight.Adornee = parent2
			highlight.Parent = parent2
			highlight.FillColor = Color3.fromRGB(152, 171, 28)
			sharedState.AutoClicker[parent2] = true

			if state12 and parent2:FindFirstChild("HumanoidRootPart") then
				local humanoidRootPart = parent2:FindFirstChild("HumanoidRootPart")
				local humanoid = parent2:FindFirstChild("Humanoid")
				local bodyPosition = Instance.new("BodyPosition")
				bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
				bodyPosition.D = 100
				bodyPosition.Position = humanoidRootPart.Position
				bodyPosition.Parent = humanoidRootPart

				task.spawn(function()
					while true do
						if sharedState.AutoClicker[parent2] and humanoidRootPart.Parent and humanoid and humanoid.Parent and humanoid.Health ~= 0 and waitAtLeast() then
							local value21, value22 = api.Char()

							if not value22 then
								continue
							elseif not humanoidRootPart:IsDescendantOf(workspace.PlotItems) then
								task.spawn(api.Ragdoll, parent2)

								if api.GetMagnitude(value22, humanoidRootPart) <= 32 then
									bodyPosition.Parent = humanoidRootPart
									highlight.Enabled = true
									api.Grab(humanoidRootPart)
								else
									bodyPosition.Parent = nil
									bodyPosition.Position = humanoidRootPart.Position
									highlight.Enabled = false
								end

								continue
							end
						end

						break
					end

					sharedState.AutoClicker[parent2] = nil
					api.RNO(humanoidRootPart)
					highlight:Destroy()
					bodyPosition:Destroy()
				end)
			elseif not state12 then
				if not api.FindNicePart(parent2) then
					sharedState.AutoClicker[parent2] = false
					return
				end

				task.spawn(function()
					while sharedState.AutoClicker[parent2] and value20.Parent and waitAtLeast() do
						local value21, value22 = api.Char()

						if value22 then
							if api.GetMagnitude(value22, value20) <= 20 then
								highlight.Enabled = true
								api.Grab(value20)
							else
								highlight.Enabled = false
							end
						end
					end

					sharedState.AutoClicker[parent2] = nil
					api.RNO(value20)
					highlight:Destroy()
				end)
			end
		end)

		api.AddKeybind(Objects, "ControlObject", "Control Object", nil, "Press", function()
			local parent2 = api.GetTarget()
			parent2 = parent2 and parent2.Parent

			if parent2 or featureState.ControllingSomeone then
				api.ControlCharacter(parent2)
			end
		end)

		api.AddKeybind(Objects, "ExpOnMouse", "Explode on Mouse", nil, "Press", function()
			api.ExplodeMissile(api.GetHit().Position, "BombMissile")
		end)
	end

	do
		local value20 = tabPages.Keybinds:AddLeftGroupbox("Mobile Buttons", "smartphone")
		local MobileKeybindsList = value20:AddDropdown("MobileKeybindsList", { Values = sharedState.KeybindNames, Default = 1, Multi = false, Text = "Select Keybind to Map" })

		value20:AddButton({
			Text = "Create Button",
			Func = function()
				api.AddMobileButton(MobileKeybindsList.Value)
			end,
		}):AddButton({
			Text = "Remove Button",
			Func = function()
				api.RemoveMobileButton(MobileKeybindsList.Value)
			end,
		})
	end

	do
		local Gamepasses = tabPages.Misc:AddLeftTabbox("Gamepasses", "dollar-sign")
		local Gamepasses2 = Gamepasses:AddTab("Gamepasses", "dollar-sign")
		local table16 = { Enabled = false }

		Gamepasses2:AddToggle("FartherReach", {
			Text = "Further Reach Line",
			Default = false,
			Tooltip = "Increases your reach",
			Callback = function(arg)
				local state12 = arg and not unloaded
				if table16.Enabled == state12 then
					return
				end

				if state12 then
					local gamepassEvents = ReplicatedStorage:FindFirstChild("GamepassEvents")
					local menuToys = ReplicatedStorage:FindFirstChild("MenuToys")
					local furtherReachBoughtNotifier = gamepassEvents and gamepassEvents:FindFirstChild("FurtherReachBoughtNotifier")
					local limitedTimeToyEvent = menuToys and menuToys:FindFirstChild("LimitedTimeToyEvent")
					local fartherReach = localPlayer:FindFirstChild("FartherReach")
					if not (furtherReachBoughtNotifier and furtherReachBoughtNotifier:IsA("RemoteEvent") and limitedTimeToyEvent and limitedTimeToyEvent:IsA("RemoteEvent")) or fartherReach and not fartherReach:IsA("BoolValue") then
						toggles.FartherReach:SetValue(false)
						return notify("Further Reach is unavailable: required game objects are missing or invalid.")
					end
					local value20 = table16
					local value21 = table16
					local value22 = table16
					local value23 = table16
					table16.Enabled = true
					value20.Notifier = furtherReachBoughtNotifier
					value21.Event = limitedTimeToyEvent
					value22.Events = gamepassEvents
					value23.Toys = menuToys
					local value24 = table16
					local value25 = table16
					local boolValue = fartherReach or Instance.new("BoolValue")
					fartherReach = fartherReach and fartherReach.Value
					value24.Line = boolValue
					value25.LineValue = fartherReach
					local line = table16.Line
					local line2 = table16.Line
					local value26 = localPlayer
					table16.Line.Name = "FartherReach"
					line.Value = true
					line2.Parent = value26
					furtherReachBoughtNotifier.Parent = workspace
					limitedTimeToyEvent.Name = "FurtherReachBoughtNotifier"
					limitedTimeToyEvent.Parent = gamepassEvents
					local connection = nil

					local function func21(character)
						if not connection.Connected or unloaded then
							return
						end
						local grabbingScript = character and character:WaitForChild("GrabbingScript", 5)
						if not (connection.Connected and not unloaded and character == localPlayer.Character and grabbingScript and grabbingScript.Parent == character and grabbingScript:IsA("LocalScript")) then
							return
						end

						if table16.Script then
							table16.Script:Disconnect()
						end

						local function func22()
							if connection.Connected and not unloaded and character == localPlayer.Character and grabbingScript.Parent == character and grabbingScript.Enabled and limitedTimeToyEvent.Parent then
								limitedTimeToyEvent:FireServer()
							end
						end

						grabbingScript.Enabled = false
						grabbingScript.Enabled = true

						table16.Script = grabbingScript:GetPropertyChangedSignal("Enabled"):Connect(function()
							if grabbingScript.Enabled then
								task.delay(1, func22)
							end
						end)

						task.delay(1, func22)
					end

					connection = localPlayer.CharacterAdded:Connect(func21)
					table16.Connection = connection
					task.spawn(func21, localPlayer.Character)
				else
					table16.Enabled = false

					if table16.Connection then
						table16.Connection:Disconnect()
					end

					if table16.Script then
						table16.Script:Disconnect()
					end

					if table16.Line and table16.Line.Parent then
						if table16.LineValue == nil then
							table16.Line:Destroy()
						else
							table16.Line.Value = table16.LineValue
						end
					end

					if table16.Event and table16.Event.Parent and table16.Toys.Parent then
						local event = table16.Event
						local toys = table16.Toys
						table16.Event.Name = "LimitedTimeToyEvent"
						event.Parent = toys
					end

					if table16.Notifier and table16.Notifier.Parent and table16.Events.Parent then
						table16.Notifier.Parent = table16.Events
					end

					local value20 = table16
					local value21 = table16
					local value22 = table16
					local value23 = table16
					table16.Connection = nil
					value20.Script = nil
					value21.Line = nil
					value22.Event = nil
					value23.Notifier = nil
					local grabbingScript = localPlayer.Character and localPlayer.Character:FindFirstChild("GrabbingScript")

					if grabbingScript and grabbingScript:IsA("LocalScript") then
						grabbingScript.Enabled = false
						grabbingScript.Enabled = true
					end
				end

				local grabParts = workspace:FindFirstChild("GrabParts")

				if grabParts then
					grabParts:Destroy()
				end
			end,
		})

		Gamepasses2:AddToggle("GradientLineT", {
			Text = "Gradient Line",
			Default = false,
			Tooltip = "Changes the color of your line to the selected gradient in Config",
			Callback = function(gradientLine)
				featureState.GradientLine = gradientLine

				task.spawn(function()
					local gradients = sharedState.Gradients

					while task.wait(0.5) and featureState.GradientLine and not unloaded do
						local updateLineColorsEvent = ReplicatedStorage.DataEvents.UpdateLineColorsEvent
						local fireServer = updateLineColorsEvent.FireServer
						local colorSequence = ColorSequence.new
						local table17 = {}
						local value20 = ColorSequenceKeypoint.new(0, gradients.Color1)
						local value21 = ColorSequenceKeypoint.new(0.125, gradients.Color2)
						local value22 = ColorSequenceKeypoint.new(0.25, gradients.Color3)
						local value23 = ColorSequenceKeypoint.new(0.375, gradients.Color4)
						local value24 = ColorSequenceKeypoint.new(0.5, gradients.Color5)
						local value25 = ColorSequenceKeypoint.new(0.625, gradients.Color6)
						local value26 = ColorSequenceKeypoint.new(0.75, gradients.Color7)
						local value27 = ColorSequenceKeypoint.new(0.875, gradients.Color8)
						local new = ColorSequenceKeypoint.new
						local dotColor = gradients.DotColor
						table17[1] = value20
						table17[2] = value21
						table17[3] = value22
						table17[4] = value23
						table17[5] = value24
						table17[6] = value25
						table17[7] = value26
						table17[8] = value27

						do
							local values = table.pack(new(1, dotColor))
							table.move(values, 1, values.n, 9, table17)
						end

						local color1 = gradients.Color1
						local color2 = gradients.Color2
						local color3 = gradients.Color3
						local color4 = gradients.Color4
						local color5 = gradients.Color5
						local color6 = gradients.Color6
						local color7 = gradients.Color7
						local color8 = gradients.Color8
						local dotColor2 = gradients.DotColor
						fireServer(updateLineColorsEvent, colorSequence(table17), color1, color2, color3, color4, color5, color6, color7, color8, dotColor2)
					end
				end)
			end,
		})

		Gamepasses2:AddToggle("FasterEscapeT", {
			Text = "Faster Escape",
			Default = false,
			Tooltip = "Allows you to escape in 3 seconds instead of 12",
			Callback = function(fasterEscape)
				featureState.FasterEscape = fasterEscape
			end,
		})

		local Config = Gamepasses:AddTab("Config", "settings")

		Config:AddSlider("FastEscapeSlider", {
			Text = "Faster Escape",
			Default = 3,
			Min = 0,
			Max = 12,
			Rounding = 0,
			Compact = true,
			Callback = function(fasterEscape)
				configValues.FasterEscape = fasterEscape
			end,
		})

		Config:AddDivider()

		Config:AddLabel("Line Color 1"):AddColorPicker("LineC1", {
			Default = sharedState.Gradients.Color1,
			Title = "Line Color 1",
			Callback = function(color1)
				sharedState.Gradients.Color1 = color1
			end,
		})

		Config:AddLabel("Line Color 2"):AddColorPicker("LineC2", {
			Default = sharedState.Gradients.Color2,
			Title = "Line Color 2",
			Callback = function(color2)
				sharedState.Gradients.Color2 = color2
			end,
		})

		Config:AddLabel("Line Color 3"):AddColorPicker("LineC3", {
			Default = sharedState.Gradients.Color3,
			Title = "Line Color 3",
			Callback = function(color3)
				sharedState.Gradients.Color3 = color3
			end,
		})

		Config:AddLabel("Line Color 4"):AddColorPicker("LineC4", {
			Default = sharedState.Gradients.Color4,
			Title = "Line Color 4",
			Callback = function(color4)
				sharedState.Gradients.Color4 = color4
			end,
		})

		Config:AddLabel("Line Color 5"):AddColorPicker("LineC5", {
			Default = sharedState.Gradients.Color5,
			Title = "Line Color 5",
			Callback = function(color5)
				sharedState.Gradients.Color5 = color5
			end,
		})

		Config:AddLabel("Line Color 6"):AddColorPicker("LineC6", {
			Default = sharedState.Gradients.Color6,
			Title = "Line Color 6",
			Callback = function(color6)
				sharedState.Gradients.Color6 = color6
			end,
		})

		Config:AddLabel("Line Color 7"):AddColorPicker("LineC7", {
			Default = sharedState.Gradients.Color7,
			Title = "Line Color 7",
			Callback = function(color7)
				sharedState.Gradients.Color7 = color7
			end,
		})

		Config:AddLabel("Line Color 8"):AddColorPicker("LineC8", {
			Default = sharedState.Gradients.Color8,
			Title = "Line Color 8",
			Callback = function(color8)
				sharedState.Gradients.Color8 = color8
			end,
		})

		Config:AddLabel("Dot Color"):AddColorPicker("Dot Color", {
			Default = sharedState.Gradients.DotColor,
			Title = "Dot Color",
			Callback = function(dotColor)
				sharedState.Gradients.DotColor = dotColor
			end,
		})
	end

	do
		local value20 = tabPages.Misc:AddRightGroupbox("Sound Spam", "volume-2")

		value20:AddDropdown("SoundsToSpam", {
			Values = {
				"Hello",
				"Hi",
				"Hey",
				"Oi",
				"Yo",
				"Heyo",
				"Ayo",
				"UwU",
				"OwO",
				"🙂",
				"😄",
				"Hooray",
				"Yay",
				"Weee",
				":]",
				"<:",
				":>",
				"Fun",
				"Mountain",
				"Yodel",
				"Yodeling",
				"Sing",
				"Oof",
				"Ouch",
				"Dead",
				"Ded",
				"Kill",
				"D:",
				"Ow",
				"D,:",
				"Oops",
				"Oop",
				"😦",
				"Cry",
				"Crying",
				"Weep",
				"Weeping",
				":[",
				";-;",
				"😢",
				"Hmm",
				"What?",
				"?",
				"Uhh",
				"Huh",
				"Ree",
				"Lol",
				"XD",
				"Haha",
				"imao",
				"Ha",
				">:)",
				">:D",
				"Tehe",
				"Hehe",
				"Fling",
				"Flung",
				"Kick",
				"Punch",
				"Fight",
				"Karate",
				"Hit",
				"Aaa",
				"Ahh",
				"Monke",
				"Banana",
				"Monkey",
				"Ooo",
				"Ooh",
				"Spooky",
				"Ghost",
				"Spooked",
				"Spook",
				"Spooks",
				"Grr",
				"Growl",
				"Growling",
				"Growled",
				"Mad",
				"Annoy",
				"Annoying",
				"Annoyed",
				"Ew",
				"Poo",
				"Stinky",
				"Gross",
				"Disgusting",
				"Stench",
				"Om",
				"Nom",
				"Eat",
				"Eating",
				"Ate",
				"Yum",
				"Yummy",
				"1",
				"One",
				"2",
				"Two",
				"3",
				"Three",
				"4",
				"Four",
				"5",
				"Five",
				"Shh",
				"Shush",
				"Hush",
				"Quiet",
				"Silence",
				"Dad",
				"Daddy",
				"Dada",
				"Papa",
				"Father",
				"Mama",
				"Mom",
				"Mum",
				"Mommy",
				"Mother",
				"Gun",
				"Pistol",
				"Shoot",
				"Pew",
				"Shot",
				"Bullet",
				"Grab",
				"Grabbed",
				"Grabbing",
				"Hold",
				"Drink",
				"Drinks",
				"Drinking",
				"Drank",
				"Slurp",
				"Lick",
				"Soda",
				"Burp",
				"Belch",
				"Yeehaw",
				"Bird",
				"Birdy",
				"Birdie",
				"Birds",
				"Birb",
				"Chicken",
				"Fly",
				"Flying",
				"Flew",
				"Cough",
				"Sneeze",
				"Ahem",
			},
			Default = nil,
			ExcludeLocalPlayer = true,
			Multi = true,
			AllowNull = true,
			Searchable = true,
			Text = "Sounds to spam",
			Callback = function(sounds)
				sharedState.Sounds = sounds
			end,
		})

		value20:AddDivider()

		value20:AddSlider("SoundSpamS", {
			Text = "Delay",
			Default = 0.1,
			Min = 0,
			Max = 2,
			Rounding = 2,
			Compact = true,
			Callback = function(soundsExternalDelay)
				configValues.SoundsExternalDelay = soundsExternalDelay
			end,
		})

		value20:AddToggle("SoundSpamT", {
			Text = "Sound Spam",
			Default = false,
			Callback = function(arg)
				api.SetRuntimeToggle("SoundSpam", arg)
			end,
		})
	end

	do
		local Auto = tabPages.Misc:AddLeftGroupbox("Auto", "bot")

		Auto:AddToggle("autohouse", {
			Text = "Auto-House Teleport",
			Default = false,
			Tooltip = "Teleports you to the house you own at a small amount of time left",
			Callback = function(arg)
				api.SetRuntimeToggle("AutoHouse", arg)
			end,
		})

		Auto:AddToggle("AutoSlotsT", {
			Text = "Auto-Slots",
			Default = false,
			Tooltip = "Makes you claim the casino automatically",
			Callback = function(arg)
				api.SetRuntimeToggle("AutoSlot", arg)
			end,
		})
	end

	do
		local value20 = tabPages.Misc:AddRightGroupbox("Aim Assist", "crosshair")

		value20:AddToggle("AimbotToggle", {
			Text = "Toggle",
			Default = false,
			Tooltip = "Aims for you smoothly",
			Callback = function(aimbotEnabled)
				sharedState.AimSettings.AimbotEnabled = aimbotEnabled
				api.UpdateAimConnection()
			end,
		})

		if not uiLib.IsMobile then
			toggles.AimbotToggle:AddKeyPicker("AimbotKeybind", {
				Text = "Aim Key",
				Default = "X",
				Mode = "Hold",
				NoUI = false,
				ChangedCallback = function(aimKey)
					sharedState.AimSettings.AimKey = aimKey
				end,
			})
		end

		value20:AddDivider("Configuration")

		value20:AddDropdown("TargetPartDD", {
			Values = { "Torso", "Head", "Left Arm", "Right Arm", "Right Leg", "Left Leg" },
			ValueImages = {
				["Torso"] = "square",
				["Head"] = "circle",
				["Left Arm"] = "hand",
				["Right Arm"] = "hand",
				["Right Leg"] = "footprints",
				["Left Leg"] = "footprints",
			},
			Text = "Target Part",
			Default = "Head",
			Callback = function(targetPart)
				sharedState.AimSettings.TargetPart = targetPart
			end,
		})

		value20:AddToggle("FovCircle", {
			Text = "FOV Circle",
			Default = false,
			Tooltip = "Enables a circle of where the aim will be working",
			Callback = function(fovEnabled)
				sharedState.AimSettings.FOVEnabled = fovEnabled
				api.UpdateAimConnection()
			end,
		}):AddColorPicker("FovCircColor", {
			Default = Color3.new(1, 1, 1),
			Title = "Circle Color",
			Callback = function(color)
				zoomOverlay.Stroke.Color = color
			end,
		})

		value20:AddSlider("AimDistance", {
			Text = "Distance",
			Default = 40,
			Min = 10,
			Max = 150,
			Rounding = 0,
			Compact = true,
			Suffix = " studs",
			Callback = function(saDist)
				sharedState.AimSettings.SADist = saDist
			end,
		})

		value20:AddSlider("AimSmoothness", {
			Text = "Smoothness",
			Default = 0.15,
			Min = 0,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Callback = function(smoothness)
				sharedState.AimSettings.Smoothness = smoothness
			end,
		})

		value20:AddSlider("FOVSize", {
			Text = "FOV Radius",
			Default = 150,
			Min = 10,
			Max = 1000,
			Rounding = 0,
			Compact = true,
			Callback = function(fovRadius)
				sharedState.AimSettings.FOVRadius = fovRadius
			end,
		})
	end

	do
		local Triggerbot = tabPages.Misc:AddLeftGroupbox("Triggerbot", "mouse-left")

		Triggerbot:AddToggle("TriggerToggle", {
			Text = "Toggle",
			Default = false,
			Tooltip = "Clicks when you are aiming at a target",
			Callback = function(triggerbotEnabled)
				local aimSettings = sharedState.AimSettings

				if aimSettings.TriggerbotEnabled ~= triggerbotEnabled then
					aimSettings.TriggerVersion = aimSettings.TriggerVersion + 1
				end

				aimSettings.TriggerbotEnabled = triggerbotEnabled
				api.UpdateAimConnection()
			end,
		})

		if not uiLib.IsMobile then
			toggles.TriggerToggle:AddKeyPicker("TriggerKeybind", {
				Text = "Triggerbot",
				Default = nil,
				Mode = "Toggle",
				NoUI = false,
				SyncToggleState = true,
			})
		end

		Triggerbot:AddDivider("Configuration")

		Triggerbot:AddSlider("TriggerDelay", {
			Text = "Delay",
			Default = 0.05,
			Min = 0,
			Max = 1,
			Suffix = " seconds",
			Rounding = 2,
			Compact = true,
			Callback = function(triggerDelay)
				sharedState.AimSettings.TriggerDelay = triggerDelay
			end,
		})

		Triggerbot:AddSlider("TriggerDistance", {
			Text = "Distance",
			Default = 33,
			Min = 1,
			Max = 40,
			Rounding = 0,
			Compact = true,
			Suffix = " studs",
			Callback = function(triggerDist)
				sharedState.AimSettings.TriggerDist = triggerDist
			end,
		})

		Triggerbot:AddSlider("TriggerCooldown", {
			Text = "Cooldown",
			Default = 0.4,
			Min = 0,
			Max = 2,
			Rounding = 2,
			Compact = true,
			Suffix = " seconds",
			Callback = function(triggerCooldown)
				sharedState.AimSettings.TriggerCooldown = triggerCooldown
			end,
		})

		Triggerbot:AddSlider("TriggerHitchance", {
			Text = "Hitchance",
			Default = 100,
			Min = 0,
			Max = 100,
			Rounding = 0,
			Compact = true,
			Suffix = " %",
			Tooltip = "Chance that the triggerbot actually clicks when the target is under the crosshair",
			Callback = function(triggerHitchance)
				sharedState.AimSettings.TriggerbotHitchance = triggerHitchance
			end,
		})

		local TriggerTricks = Triggerbot:AddToggle("TriggerTricks", {
			Text = "Camera Tricks",
			Default = false,
			Callback = function(triggerTricks)
				sharedState.AimSettings.TriggerTricks = triggerTricks
			end,
		})

		local value20 = Triggerbot:AddDependencyBox()
		value20:SetupDependencies({ { TriggerTricks, true } })

		value20:AddDropdown("TriggerTrick", {
			Text = "Trick",
			Values = { "360 Spin", "720 Spin", "180 Flick" },
			ValueImages = {
				["360 Spin"] = "rotate-cw",
				["720 Spin"] = "refresh-cw",
				["180 Flick"] = "zap",
			},
			Default = "360 Spin",
			Multi = false,
			Callback = function(triggerTrick)
				sharedState.AimSettings.TriggerTrick = triggerTrick
			end,
		})

		value20:AddSlider("TriggerTrickSpeed", {
			Text = "Trick Speed",
			Default = 1,
			Min = 0.75,
			Max = 2,
			Rounding = 2,
			Compact = true,
			Suffix = "x",
			Callback = function(triggerTrickSpeed)
				sharedState.AimSettings.TriggerTrickSpeed = triggerTrickSpeed
			end,
		})
	end

	do
		local value20 = tabPages.Misc:AddRightGroupbox("Silent Aim", "crosshair")

		value20:AddToggle("SilentAim", {
			Text = "Silent Aim",
			Default = false,
			Tooltip = "Uses the game's raycast when supported, with a hitbox fallback",
			Callback = api.SetSilentAim,
		}):AddKeyPicker("SAIMKeybind", {
			Text = "Silent Aim",
			Default = nil,
			Mode = "Toggle",
			NoUI = false,
			SyncToggleState = true,
		})

		value20:AddToggle("SilentAimIgnoreWhitelist", {
			Text = "Ignore Whitelisted",
			Default = true,
			Callback = function(silentAimIgnoreWhitelist)
				featureState.SilentAimIgnoreWhitelist = silentAimIgnoreWhitelist
				api.RefreshSilentAim()
			end,
		})

		local SilentAimTargetsOnly = value20:AddToggle("SilentAimTargetsOnly", {
			Text = "Selected Targets Only",
			Default = false,
			Callback = function(silentAimTargetsOnly)
				featureState.SilentAimTargetsOnly = silentAimTargetsOnly
				api.RefreshSilentAim()
			end,
		})

		local value21 = value20:AddDependencyBox()
		value21:SetupDependencies({ { SilentAimTargetsOnly, true } })
		api.CreatePlayerDropdown(value21, "SilentAimTargets", sharedState.SelectedSilentAimPlayers, true, false, api.RefreshSilentAim)

		value20:AddToggle("SilentAimFOV", {
			Text = "Show FOV Circle",
			Default = false,
			Callback = function(silentAimFOV)
				featureState.SilentAimFOV = silentAimFOV
				api.UpdateSilentAimFOV()
			end,
		})

		value20:AddLabel("SilentAimMethod", { Text = "Method: Hitbox (Compatibility)", DoesWrap = true })

		value20:AddSlider("SilentAimRadius", {
			Text = "Aim Radius",
			Default = configValues.SAIMRadius,
			Min = 10,
			Max = 400,
			Rounding = 0,
			Compact = true,
			Suffix = " px",
			Callback = function(saimRadius)
				configValues.SAIMRadius = saimRadius
				api.UpdateSilentAimFOV()
			end,
		})

		value20:AddSlider("SilentAimSize", {
			Text = "Hitbox Size",
			Default = 10,
			Min = 1,
			Max = 30,
			Rounding = 0,
			Compact = true,
			Suffix = " studs",
			Callback = function(saimHitbox)
				configValues.SAIMHitbox = saimHitbox

				if featureState.SilentAim then
					api.RefreshSilentAim()
				end
			end,
		})
	end

	api.SetSilentAim(featureState.SilentAim)

	do
		local Plots = tabPages.Misc:AddLeftGroupbox("Plots", "table")

		Plots:AddDropdown("SelectedPlotDropdown", {
			Values = { "Green House", "Yellow House", "Purple House", "Blue House", "Chinese House" },
			ValueImages = {
				["Green House"] = "leaf",
				["Yellow House"] = "sun",
				["Purple House"] = "grape",
				["Blue House"] = "droplet",
				["Chinese House"] = "landmark",
			},
			Text = "Select Plot",
			Default = nil,
			AllowNull = true,
			Callback = function(arg)
				configValues.SelectedPlot = ({
					["Green House"] = "Plot1",
					["Yellow House"] = "Plot2",
					["Purple House"] = "Plot3",
					["Blue House"] = "Plot4",
					["Chinese House"] = "Plot5",
				})[arg]
			end,
		})

		Plots:AddToggle("AutoClaimPlot", {
			Text = "Auto-Claim Plot",
			Default = false,
			Tooltip = "Automatically claims the plot you select if possible",
			Callback = function(autoClaimPlot)
				featureState.AutoClaimPlot = autoClaimPlot

				task.spawn(function()
					while featureState.AutoClaimPlot and task.wait(0.1) do
						if configValues.SelectedPlot then
							api.ClaimPlot(configValues.SelectedPlot)
						end
					end
				end)
			end,
		})

		Plots:AddButton({
			Text = "Break Plot Area",
			Tooltip = "Breaks the plot's area, making the game think that the players inside the plot are outside",
			Callback = function()
				api.BreakPlot(workspace.Plots:FindFirstChild(configValues.SelectedPlot))
			end,
		})

		Plots:AddButton({
			Text = "Fix Plot Area",
			Tooltip = "Fixes the plot area that was broken by using the button above",
			Callback = function()
				local value20 = sharedState.BrokenPlots[configValues.SelectedPlot]

				if value20 then
					api.DestroyToy(value20)
				end
			end,
		})

		Plots:AddButton({
			Text = "Fling all toys in plot",
			Tooltip = "Flings all toys in the selected plot if possible",
			Callback = function()
				api.DestroyPlot(configValues.SelectedPlot)
			end,
		})
	end

	local Cheaters = tabPages.Misc:AddLeftGroupbox("Cheaters", "drama")

	local function collectCheaters()
		local table16 = {}

			for _, value20 in sharedState.PlayerList, nil, nil do
				if value20 ~= localPlayer then
					local value21, value22, value23 = api.Char(value20)
					local func21, ragdollTouchedHitbox, firePlayerPart, value24, value25

					if value23 then
						local seatPart = value23.SeatPart

						if seatPart then
							local seatWeld = seatPart:FindFirstChild("SeatWeld")

							if not seatWeld or not seatWeld.Enabled then
								table16[value20] = "Has Gucci"
							elseif value22 then
								func21 = function(arg)
									if not arg or not arg.Parent then
										return
									end

									for _, value26 in arg:GetConnectedParts() do
										if value26.Name == "StickyPart" then
											return true
										end
									end
								end

								ragdollTouchedHitbox = value22:FindFirstChild("RagdollTouchedHitbox")
								firePlayerPart = value22:FindFirstChild("FirePlayerPart")
								value24 = func21(value22) or func21(ragdollTouchedHitbox)
								value25 = value24 or func21(firePlayerPart)

								if value25 then
									table16[value20] = "Shuriken in HRP"
								end
							end
						elseif value22 then
							func21 = function(arg)
								if not arg or not arg.Parent then
									return
								end

								for _, value26 in arg:GetConnectedParts() do
									if value26.Name == "StickyPart" then
										return true
									end
								end
							end

							ragdollTouchedHitbox = value22:FindFirstChild("RagdollTouchedHitbox")
							firePlayerPart = value22:FindFirstChild("FirePlayerPart")
							value24 = func21(value22) or func21(ragdollTouchedHitbox)
							value25 = value24 or func21(firePlayerPart)

							if value25 then
								table16[value20] = "Shuriken in HRP"
							end
						end
					elseif value22 then
						func21 = function(arg)
							if not arg or not arg.Parent then
								return
							end

							for _, value26 in arg:GetConnectedParts() do
								if value26.Name == "StickyPart" then
									return true
								end
							end
						end

						ragdollTouchedHitbox = value22:FindFirstChild("RagdollTouchedHitbox")
						firePlayerPart = value22:FindFirstChild("FirePlayerPart")
						value24 = func21(value22) or func21(ragdollTouchedHitbox)
						value25 = value24 or func21(firePlayerPart)

						if value25 then
							table16[value20] = "Shuriken in HRP"
						end
					end
				end
			end

		return table16
	end

	local function reportCheaters(table16)
		if not next(table16) then
			return notify("Cheaters not found!")
		end
		local text5 = "Cheaters Found\n\n"

		for k, value20 in pairs(table16) do
			text5 ..= ("[%*]\n%*\n\n"):format(api.FormatPlayer(k), value20)
		end

		notify(text5:sub(1, -3))
	end

	Cheaters:AddButton({
		Text = "Find Cheaters",
		Icon = "eye",
		Func = function()
			reportCheaters(collectCheaters())
		end,
	})

	local autoFindLast = {}
	local nextAutoFind = 0
	local autoFindInterval = 15

	Cheaters:AddToggle("AutoFindCheaters", {
		Text = "Auto Find Cheaters",
		Default = false,
		Tooltip = "Automatically scans players for cheat indicators and notifies you when a new one appears",
		Callback = function(autoFind)
			if autoFind then
				nextAutoFind = 0
			end
		end,
	})

	Cheaters:AddSlider("AutoFindInterval", {
		Text = "Check Interval",
		Default = 15,
		Min = 5,
		Max = 60,
		Rounding = 0,
		Compact = true,
		Suffix = " seconds",
		Callback = function(checkInterval)
			autoFindInterval = checkInterval
		end,
	})

	task.spawn(function()
		while task.wait(1) do
			if unloaded then
				return
			end

			if not toggles.AutoFindCheaters or not toggles.AutoFindCheaters.Value then
				continue
			end

			if os.clock() < nextAutoFind then
				continue
			end

			nextAutoFind = os.clock() + math.clamp(autoFindInterval, 5, 60)
			local currentCheaters = collectCheaters()

			for player, reason in currentCheaters do
				if autoFindLast[player] ~= reason then
					autoFindLast[player] = reason
					systemNotify(("Cheater detected: %s (%s)"):format(api.FormatPlayer(player), reason))
				end
			end

			for player in autoFindLast do
				if not currentCheaters[player] then
					autoFindLast[player] = nil
				end
			end
		end
	end)

	do
		local Whitelist = tabPages.Lists:AddLeftGroupbox("Whitelist", "shield-check")
		local value20 = api.CreatePlayerDropdown(Whitelist, "Whitelist", sharedState.Whitelisted)

		value20:OnChanged(function()
			if featureState.SilentAim then
				api.RefreshSilentAim()
			end
		end)

		local table16 = {}
		local friendStatusChanged = nil

		pcall(function()
			friendStatusChanged = localPlayer.FriendStatusChanged
		end)

		local function func21(arg, arg2)
			if unloaded or not featureState.AutoWhitelistFriends or arg == localPlayer or arg.Parent ~= Players or api.IsProtectedPlayer(arg) then
				return
			end
			local state12 = value20.Value[arg] == true

			if arg2 then
				if state12 then
					return
				end
				table16[arg.UserId] = true
			else
				if not table16[arg.UserId] then
					return
				end
				table16[arg.UserId] = nil
				if not state12 then
					return
				end
			end

			local table17 = {}

			for k, value21 in value20.Value, nil, nil do
				if k ~= arg then
					table17[k] = value21
				end
			end

			if arg2 then
				table17[arg] = true
			end

			value20:SetValue(table17)
		end

		local function func22(arg)
			if arg == localPlayer or arg.Parent ~= Players or not featureState.AutoWhitelistFriends then
				return
			end
			local ok, result = pcall(localPlayer.IsFriendsWith, localPlayer, arg.UserId)

			if ok then
				func21(arg, result)
			end
		end

		Whitelist:AddDivider("Settings")

		Whitelist:AddToggle("AutoWhitelistFriends", {
			Text = "Auto Whitelist Friends",
			Default = false,
			Tooltip = "Adds your friends to the whitelist",
			Callback = function(autoWhitelistFriends)
				if featureState.AutoWhitelistFriends == autoWhitelistFriends then
					return
				end
				featureState.AutoWhitelistFriends = autoWhitelistFriends
				api.SetRuntimeConnection("AutoWhitelistFriends", Players.PlayerAdded, autoWhitelistFriends, func22)

				if friendStatusChanged then
					pcall(api.SetRuntimeConnection, "AutoWhitelistStatus", friendStatusChanged, autoWhitelistFriends, function(arg, arg2)
						if arg2 == Enum.FriendStatus.Friend or arg2 == Enum.FriendStatus.NotFriend then
							func21(arg, arg2 == Enum.FriendStatus.Friend)
						end
					end)
				end

				if not autoWhitelistFriends then
					return
				end

				task.spawn(function()
					for _, value21 in Players:GetPlayers() do
						if unloaded or not featureState.AutoWhitelistFriends then
							return
						end
						func22(value21)
					end
				end)
			end,
		})

		Whitelist:AddToggle("WhitelistToggle", {
			Text = "Toggle Whitelist",
			Default = false,
			Tooltip = "Prevents server-wide features from affecting people in the list above",
			Callback = function(whitelistedBypass)
				featureState.WhitelistedBypass = whitelistedBypass

				if featureState.SilentAim then
					api.RefreshSilentAim()
				end
			end,
		})
	end

	toggles.WhitelistToggle:SetValue(true)
	toggles.AutoWhitelistFriends:SetValue(true)

	do
		local Immunity = tabPages.Lists:AddRightGroupbox("Immunity", "shield-user")
		api.CreatePlayerDropdown(Immunity, "Immunity", sharedState.ImmunePlayers)
		Immunity:AddDivider("Modes")

		Immunity:AddToggle("ImmunityAGToggle", {
			Text = "Give Anti-Grab",
			Default = false,
			Tooltip = "Makes sure that selected players will not get grabbed",
			Callback = function(arg)
				api.SetRuntimeToggle("ImmunityAntiGrab", arg)
				api.WakeRuntimeGate("ImmunityPosition")
			end,
		})

		Immunity:AddToggle("ImmunityAKToggle", {
			Text = "Give Anti-Kick",
			Default = false,
			Tooltip = "Makes sure that selected players will not get kicked",
			Callback = function(arg)
				api.SetRuntimeToggle("ImmunityAntiKick", arg)
			end,
		})

		Immunity:AddToggle("ImmunityAEToggle", {
			Text = "Give Anti-Explosion",
			Default = false,
			Tooltip = "Restores selected players if an explosion moves them",
			Callback = function(arg)
				api.SetRuntimeToggle("ImmunityAntiExplosion", arg)
				api.WakeRuntimeGate("ImmunityPosition")
			end,
		})
	end

	do
		local Menu = tabPages.Settings:AddLeftGroupbox("Menu", "wrench")
		Menu:AddLabel("Menu Keybind"):AddKeyPicker("menukey", { Text = "Menu Keybind", Mode = "Toggle", Default = "RightShift", NoUI = false })
		uiLib.ToggleKeybind = options.menukey

		Menu:AddToggle("WatermarkT", {
			Default = true,
			Text = "Watermark",
			Callback = function(arg)
				Watermark:SetVisible(arg)
			end,
		})

		Menu:AddToggle("WatermarkVersion", {
			Default = true,
			Text = "Watermark: Version",
			Callback = function() end,
		})

		Menu:AddToggle("WatermarkFPS", {
			Default = true,
			Text = "Watermark: FPS",
			Callback = function() end,
		})

		Menu:AddToggle("WatermarkPing", {
			Default = true,
			Text = "Watermark: Ping",
			Callback = function() end,
		})

		Menu:AddToggle("WatermarkTime", {
			Default = false,
			Text = "Watermark: Time",
			Callback = function() end,
		})

		Menu:AddSlider("WatermarkUpdateSpeedSlider", {
			Text = "Watermark: Update Speed",
			Default = 1,
			Min = 0.1,
			Max = 5,
			Rounding = 1,
			Compact = true,
			Suffix = " seconds",
			Callback = function(watermarkUpdateSpeed)
				configValues.WatermarkUpdateSpeed = watermarkUpdateSpeed
			end,
		})

		Menu:AddSlider("WatermarkSmoothingSlider", {
			Text = "Watermark: Smoothing",
			Default = 0.2,
			Min = 0,
			Max = 0.9,
			Rounding = 2,
			Compact = true,
			Tooltip = "Smooths the FPS and ping values shown in the watermark",
			Callback = function(watermarkSmoothing)
				configValues.WatermarkSmoothing = watermarkSmoothing
			end,
		})

		Menu:AddDivider("Keybind Menu")

		Menu:AddToggle("KeybindMenuOpen", {
			Default = false,
			Text = "Open Keybind Menu",
			Callback = function(visible)
				uiLib.KeybindFrame.Visible = visible
			end,
		})

		if not uiLib.IsMobile then
			Menu:AddToggle("OnlyAssignedKeybinds", {
				Default = false,
				Text = "Only Show Assigned",
				Callback = function(onlyAssignedKeybinds)
					featureState.OnlyAssignedKeybinds = onlyAssignedKeybinds
					api.UpdateKeybindMenu()
				end,
			})
		end

		Menu:AddDivider("Mouse")

		Menu:AddToggle("UnlockMouse", {
			Text = "Unlock Mouse",
			Default = false,
			Callback = function(modal)
				textButton.Modal = modal
				UserInputService.MouseIconEnabled = modal
			end,
		}):AddKeyPicker("unlockmousekey", { Text = "Unlock Mouse", Mode = "Toggle", NoUI = false, SyncToggleState = true })

		Menu:AddToggle("MouseLockT", {
			Default = false,
			Text = "Mouse-Lock",
			Callback = function(arg)
				local shiftLockKey = configValues.ShiftLockKey
				local playerModule = localPlayer.PlayerScripts:FindFirstChild("PlayerModule")
				if not playerModule then
					return
				end
				local cameraModule = playerModule:FindFirstChild("CameraModule")
				if not cameraModule then
					return
				end
				local mouseLockController = cameraModule:FindFirstChild("MouseLockController")
				if not mouseLockController then
					return
				end
				local boundKeys = mouseLockController:FindFirstChild("BoundKeys")

				if not boundKeys then
					boundKeys = Instance.new("StringValue")
					boundKeys.Name = "BoundKeys"
					boundKeys.Parent = mouseLockController
				end

				local value

				if arg then
					value = shiftLockKey
				else
					value = ""
				end

				boundKeys.Value = value
			end,
		}):AddKeyPicker("MouseLockKey", {
			Text = "Mouse-Lock Key",
			Mode = "Toggle",
			Default = "LeftAlt",
			NoUI = true,
			ChangedCallback = function(arg)
				configValues.ShiftLockKey = arg.Name

				if toggles.MouseLockT and toggles.MouseLockT.Value then
					local mouseLockController = localPlayer.PlayerScripts:FindFirstChild("PlayerModule") and localPlayer.PlayerScripts.PlayerModule:FindFirstChild("CameraModule") and localPlayer.PlayerScripts.PlayerModule.CameraModule:FindFirstChild("MouseLockController")
					local boundKeys = mouseLockController and mouseLockController:FindFirstChild("BoundKeys")

					if boundKeys then
						boundKeys.Value = arg.Name
					end
				end
			end,
		})
	end

	do
		local Network = tabPages.Settings:AddRightGroupbox("Network", "radio-tower")

		Network:AddToggle("PositionPrediction", {
			Text = "Position Prediction",
			Default = false,
			Tooltip = "Predicts the next server position of the target before teleporting to them and trying to grab them. This can cause issues if target's movement sequence isn't linear",
			Callback = function(positionPrediction)
				featureState.PositionPrediction = positionPrediction
			end,
		})

		Network:AddToggle("DirectGrab", {
			Text = "Direct Grab CFrame",
			Default = false,
			Tooltip = "Changes the position of the second argument to use direct part position instead of your head's LookAt CFrame. This can either help or just reduce your grab distance",
			Callback = function(directGrab)
				featureState.DirectGrab = directGrab
			end,
		})

		Network:AddToggle("InvisibleTeleportation", {
			Text = "Invisible Teleportation",
			Default = false,
			Tooltip = "Splits long self-teleports into short steps so the server sees normal movement instead of one big jump",
			Callback = function(invisibleTeleportation)
				featureState.InvisibleTeleportation = invisibleTeleportation
			end,
		})
	end

	do
		local Display = tabPages.Settings:AddLeftGroupbox("Display", "monitor")
		Display:AddDivider("Cursor")

		Display:AddToggle("ShowCustomCursor", {
			Text = "Custom Cursor",
			Default = true,
			Callback = function(showCustomCursor)
				uiLib.ShowCustomCursor = showCustomCursor
			end,
		}):AddColorPicker("CursorIconColor", {
			Default = configValues.CursorIconColor,
			Title = "Cursor Color",
			Callback = api.SetCursorIconColor,
		})

		Display:AddInput("CursorImage", {
			Text = "Image Link/ID",
			ClearTextOnFocus = false,
			Callback = function(arg)
				api.ResolveAssetInput(arg, "CursorIcon", "image", function(cursorIcon)
					configValues.CursorIcon = cursorIcon

					if cursorIcon then
						uiLib:ChangeCursorIcon(cursorIcon)
						uiLib:ChangeCursorIconSize(UDim2.fromOffset(configValues.CursorIconSize, configValues.CursorIconSize))
					else
						uiLib:ResetCursorIcon()
					end
				end)
			end,
		})

		Display:AddSlider("CursorIconSize", {
			Text = "Custom Cursor Size",
			Default = configValues.CursorIconSize,
			Min = 8,
			Max = 64,
			Rounding = 0,
			Suffix = " px",
			Compact = true,
			Callback = function(cursorIconSize)
				configValues.CursorIconSize = cursorIconSize
				uiLib:ChangeCursorIconSize(UDim2.fromOffset(cursorIconSize, cursorIconSize))
			end,
		})

		Display:AddButton({
			Text = "Reset to Default",
			Func = function()
				options.CursorImage:SetValue("")
				options.CursorIconSize:SetValue(20)
				options.CursorIconColor:SetValue(Color3.new(1, 1, 1))
				uiLib:ResetCursorIcon()
			end,
		})

		Display:AddDivider("Scale")

		Display:AddDropdown("DPIDropdown", {
			Values = { "50%", "75%", "100%", "125%", "150%", "175%", "200%" },
			Default = "100%",
			Text = "UI Scale",
			Callback = function(arg)
				local text5 = arg:gsub("%%", "")
				local num = tonumber(text5)
				uiLib:SetDPIScale(num)
			end,
		})

		Display:AddSlider("UICornerSlider", {
			Text = "Corner Radius",
			Default = uiLib.CornerRadius,
			Min = 0,
			Max = 20,
			Rounding = 0,
			Callback = function(arg)
				window:SetCornerRadius(arg)
			end,
		})
	end

	do
		local Interface = tabPages.Settings:AddLeftTabbox("Interface", "app-window")

		local AnimationsTab = Interface:AddTab("Animations", "refresh-cw")

		AnimationsTab:AddDropdown("AnimateToggles", {
			Values = { "Tabs", "Dropdowns", "Groupboxes", "Key Pickers", "Window" },
			ValueImages = {
				["Tabs"] = "layout-panel-left",
				["Dropdowns"] = "square-chevron-down",
				["Groupboxes"] = "layout-grid",
				["Key Pickers"] = "keyboard",
				["Window"] = "app-window",
			},
			Default = { "Tabs", "Dropdowns", "Groupboxes", "Key Pickers" },
			Multi = true,
			AllowNull = true,
			Text = "Animate",
			Callback = function()
				local selected = options.AnimateToggles and options.AnimateToggles.Value or {}

				window:SetAnimations({
					TabSwitch = selected.Tabs == true,
					Dropdown = selected.Dropdowns == true,
					Groupbox = selected.Groupboxes == true,
					KeyPicker = selected["Key Pickers"] == true,
					ToggleWindow = selected.Window == true,
				})
			end,
		})

		AnimationsTab:AddSlider("TabTransitionDuration", {
			Text = "Duration",
			Default = 0.25,
			Min = 0.05,
			Max = 1,
			Rounding = 2,
			Compact = true,
			Suffix = " s",
			Callback = function(duration)
				window:SetAnimations(nil, duration, nil, nil)
			end,
		})

		AnimationsTab:AddSlider("TabSlideDistance", {
			Text = "Slide Distance",
			Default = 26,
			Min = 1,
			Max = 100,
			Rounding = 0,
			Compact = true,
			Suffix = " px",
			Callback = function(distance)
				window:SetAnimations(nil, nil, distance, nil)
			end,
		})

		AnimationsTab:AddDropdown("TabSlideFrom", {
			Values = { "Auto", "Left", "Right", "Top", "Bottom" },
			ValueImages = {
				["Auto"] = "wand",
				["Left"] = "arrow-left",
				["Right"] = "arrow-right",
				["Top"] = "arrow-up",
				["Bottom"] = "arrow-down",
			},
			Default = "Auto",
			Multi = false,
			Text = "Slide From",
			Callback = function(from)
				if from ~= "Auto" then
					window:SetAnimations(nil, nil, nil, from:lower())
				end
			end,
		})

		AnimationsTab:AddButton({
			Text = "Reset to Default",
			Func = function()
				window:SetAnimations({
					TabSwitch = true,
					Dropdown = true,
					Groupbox = true,
					KeyPicker = true,
					ToggleWindow = false,
				}, 0.25, 26, "bottom")

				if options.AnimateToggles then
					options.AnimateToggles:SetValue({ Tabs = true, Dropdowns = true, Groupboxes = true, ["Key Pickers"] = true })
				end

				if options.TabTransitionDuration then
					options.TabTransitionDuration:SetValue(0.25)
				end

				if options.TabSlideDistance then
					options.TabSlideDistance:SetValue(26)
				end

				if options.TabSlideFrom then
					options.TabSlideFrom:SetValue("Auto")
				end
			end,
		})
	end

	do
		local Notifications = tabPages.Settings:AddRightGroupbox("Notifications", "bell-ring")

		local table16 = {
			Default = 97643101798871,
			Pop = 124815381429574,
			["Bubble Pop"] = 106994752352532,
			Steam = 18317665126,
			Loaded = 71450094482101,
		}

		Notifications:AddToggle("NotificationMaster", {
			Text = "Master Switch",
			Default = true,
			Tooltip = "Enables or disables every Resonance notification",
			Callback = function(enabled)
				sharedState.NotificationSettings.Enabled = enabled
			end,
		})

		Notifications:AddDropdown("NotificationReceivers", {
			Text = "Event Notifications",
			Values = { "Kicked Player", "Player Left", "Player Rejoined" },
			ValueImages = {
				["Kicked Player"] = "log-out",
				["Player Left"] = "user-minus",
				["Player Rejoined"] = "user-plus",
			},
			Default = { "Kicked Player", "Player Left", "Player Rejoined" },
			Multi = true,
			AllowNull = true,
			Callback = function(arg)
				for k in pairs(sharedState.NotificationSettings.Events) do
					sharedState.NotificationSettings.Events[k] = arg[k] == true
				end
			end,
		})

		Notifications:AddDivider("Appearance")

		Notifications:AddDropdown("NotifDropdown", {
			Text = "Presets",
			Values = { "Default", "Pop", "Steam", "Bubble Pop", "Loaded" },
			ValueImages = {
				["Default"] = "bell",
				["Pop"] = "sparkle",
				["Steam"] = "cloud",
				["Bubble Pop"] = "circle",
				["Loaded"] = "check",
			},
			Default = "Default",
			Multi = false,
			Callback = function(arg)
				if table16[arg] then
					options.CustomNotificationSound:SetValue(table16[arg])
					notify("Successfully set sound!")
				end
			end,
		})

		Notifications:AddInput("CustomNotificationSound", {
			Text = "Sound ID/MP3 Link",
			Placeholder = "Roblox sound ID or direct .mp3 link",
			Default = "97643101798871",
			ClearTextOnFocus = false,
			Callback = function(arg)
				configValues.CustomNotificationSound = tostring(arg or "")

				api.ResolveAssetInput(configValues.CustomNotificationSound, "NotificationSound", "sound", function(arg2, arg3)
					noticeSoundId = arg2 or 97643101798871

					if arg3 then
						notify("Successfully loaded notification MP3!")
					end
				end, 97643101798871, true)
			end,
		})

		Notifications:AddDropdown("NotificationSide", {
			Values = { "Left", "Right" },
			ValueImages = {
				["Left"] = "arrow-left",
				["Right"] = "arrow-right",
			},
			Default = "Right",
			Text = "Notification Side",
			Callback = function(arg)
				uiLib:SetNotifySide(arg)
			end,
		})

		Notifications:AddSlider("NotifVolumeSlider", {
			Text = "Volume",
			Default = noticeVolume,
			Min = 0,
			Max = 10,
			Rounding = 1,
			Callback = function(arg)
				noticeVolume = arg
			end,
		})

		Notifications:AddButton({
			Text = "Test Notification",
			Icon = "bell-ring",
			Func = function()
				notify("This is how your notifications currently look.", "Notification Test", nil, nil, true)
			end,
		})

		Notifications:AddDivider("Event Messages")

		Notifications:AddLabel({
			Text = [[Variables are replaced automatically:
Kicked: %kickedPlayer%
Left: %leftPlayer%, %listCount%
Rejoined: %rejoinedPlayer%, %listCount%]],
			DoesWrap = true,
		})

		Notifications:AddInput("KickedPlayerNotification", {
			Text = "Kicked Player Message",
			Default = sharedState.NotificationSettings.Templates["Kicked Player"],
			ClearTextOnFocus = false,
			AllowEmpty = false,
			EmptyReset = "%kickedPlayer% has been kicked.",
			Callback = function(arg)
				sharedState.NotificationSettings.Templates["Kicked Player"] = tostring(arg)
			end,
		})

		Notifications:AddInput("LeftPlayerNotification", {
			Text = "Player Left Message",
			Default = sharedState.NotificationSettings.Templates["Player Left"],
			ClearTextOnFocus = false,
			AllowEmpty = false,
			EmptyReset = "%leftPlayer% left and was removed from %listCount% list(s).",
			Callback = function(arg)
				sharedState.NotificationSettings.Templates["Player Left"] = tostring(arg)
			end,
		})

		Notifications:AddInput("RejoinedPlayerNotification", {
			Text = "Player Rejoined Message",
			Default = sharedState.NotificationSettings.Templates["Player Rejoined"],
			ClearTextOnFocus = false,
			AllowEmpty = false,
			EmptyReset = "%rejoinedPlayer% rejoined and was restored to %listCount% list(s).",
			Callback = function(arg)
				sharedState.NotificationSettings.Templates["Player Rejoined"] = tostring(arg)
			end,
		})
	end

	do
		local function func21(arg)
			if typeof(arg) ~= "UDim2" then
				return
			end
			return { arg.X.Scale, arg.X.Offset, arg.Y.Scale, arg.Y.Offset }
		end

		local function func22(arg)
			if typeof(arg) ~= "table" then
				return
			end

			for i = 1, 4 do
				if typeof(arg[i]) ~= "number" then
					return
				end
			end

			return UDim2.new(arg[1], arg[2], arg[3], arg[4])
		end

		local function func23(arg)
			local viewportSize = currentCamera.ViewportSize
			local num36 = arg.AbsolutePosition + arg.AbsoluteSize / 2
			local table16 = {}
			local num37 = num36.X / math.max(viewportSize.X, 1)
			local num38 = num36.Y / math.max(viewportSize.Y, 1)
			table16[1] = num37
			table16[2] = num38
			return table16
		end

		local function func24(arg, arg2, position)
			if not arg or not arg.Parent then
				return
			end

			if position then
				arg.Position = position
			end

			local viewportSize = currentCamera.ViewportSize
			local absoluteSize = arg.AbsoluteSize
			local x = arg.AbsolutePosition.X
			local y = arg.AbsolutePosition.Y

			if typeof(arg2) == "table" and typeof(arg2[1]) == "number" and typeof(arg2[2]) == "number" then
				x = arg2[1] * viewportSize.X - absoluteSize.X / 2
				y = arg2[2] * viewportSize.Y - absoluteSize.Y / 2
			end

			local num36 = math.clamp(x, 6, math.max(6, viewportSize.X - absoluteSize.X - 6))
			local num37 = math.clamp(y, 6, math.max(6, viewportSize.Y - absoluteSize.Y - 6))
			local absolutePosition

			if arg.Parent:IsA("GuiObject") then
				absolutePosition = arg.Parent.AbsolutePosition
			else
				absolutePosition = Vector2.zero
			end

			arg.Position = UDim2.fromOffset(math.round(num36 - absolutePosition.X + arg.AnchorPoint.X * absoluteSize.X), math.round(num37 - absolutePosition.Y + arg.AnchorPoint.Y * absoluteSize.Y))
		end

		local function func25(arg, arg2)
			if not arg or not arg.Parent or not arg2 then
				return
			end
			local viewportSize = currentCamera.ViewportSize
			local absoluteSize

			if arg.Parent:IsA("GuiObject") then
				absoluteSize = arg.Parent.AbsoluteSize
			else
				absoluteSize = viewportSize
			end

			local uiScale = arg:FindFirstChildOfClass("UIScale")
			uiScale = uiScale and uiScale.Scale or 1
			local num36 = (absoluteSize.Y * arg2.Y.Scale + arg2.Y.Offset) * uiScale
			local num37 = math.min(1, (viewportSize.X - 12) / math.max((absoluteSize.X * arg2.X.Scale + arg2.X.Offset) * uiScale, 1), (viewportSize.Y - 12) / math.max(num36, 1))
			local num38 = arg2.Y.Scale * num37
			local round = math.round
			local num39 = arg2.Y.Offset * num37
			arg.Size = UDim2.new(arg2.X.Scale * num37, math.round(arg2.X.Offset * num37), num38, round(num39))
		end

		local function func26()
			local mainFrame = window.MainFrame
			local sidebarWidth = window:GetSidebarWidth()

			local table16 = {
				Position = mainFrame and func21(mainFrame.Position),
				ScreenPosition = mainFrame and func23(mainFrame),
				Size = mainFrame and func21(mainFrame.Size),
				SidebarWidth = sidebarWidth,
				SidebarScale = sidebarWidth / math.max(mainFrame.Size.X.Offset, 1),
				WatermarkPosition = Watermark and Watermark.Label and func21(Watermark.Label.Position),
				WatermarkScreenPosition = Watermark and Watermark.Label and func23(Watermark.Label),
				MobileButtons = {},
			}

			for k, value20 in sharedState.ActiveDraggableButtons, nil, nil do
				if value20 and value20.Button and value20.Button.Parent then
					table16.MobileButtons[k] = { Position = func21(value20.Button.Position), ScreenPosition = func23(value20.Button) }
				end
			end

			return table16
		end

		local function func27(arg)
			if typeof(arg) ~= "table" then
				return
			end
			local mainFrame = window.MainFrame
			local value20 = func22(arg.Size)
			local value21 = func22(arg.Position)
			local value22 = func22(arg.WatermarkPosition)
			func25(mainFrame, value20)
			func24(mainFrame, arg.ScreenPosition, value21)
			func24(Watermark and Watermark.Label, arg.WatermarkScreenPosition, value22)
			local num36

			if typeof(arg.SidebarScale) == "number" then
				num36 = mainFrame.Size.X.Offset * arg.SidebarScale
			else
				num36 = arg.SidebarWidth
			end

			if typeof(num36) == "number" then
				window:SetSidebarWidth(num36)
			end

			local table16 = {}

			for k in sharedState.ActiveDraggableButtons, nil, nil do
				table.insert(table16, k)
			end

			for _, value23 in table16, nil, nil do
				api.RemoveMobileButton(value23)
			end

			if typeof(arg.MobileButtons) ~= "table" then
				return
			end

			for k, value23 in arg.MobileButtons, nil, nil do
				if typeof(value23) == "table" then
					local value24 = api.AddMobileButton(k, func22(value23.Position or value23))

					if value24 then
						func24(value24.Button, value23.ScreenPosition)
					end
				end
			end
		end

		themeService:SetLibrary(uiLib)
		themeService:SetFolder("Resonance")
		configService:SetLibrary(uiLib)
		local saveJSON = configService.SaveJSON
		local loadJSON = configService.LoadJSON

		configService.SaveJSON = function(arg, arg2)
			local value20, value21, value22 = saveJSON(arg, arg2)
			if not value21 then
				return value20, value21, value22
			end
			local ok, result = pcall(HttpService.JSONDecode, HttpService, value20)
			if not ok or typeof(result) ~= "table" then
				return value20, value21, value22
			end
			result.ResonanceUI = func26()
			local ok2, result2 = pcall(HttpService.JSONEncode, HttpService, result)
			if ok2 then
				return result2, true
			end
			return value20, value21, value22
		end

		configService.LoadJSON = function(arg, arg2)
			local ok, result = pcall(HttpService.JSONDecode, HttpService, arg2)
			local value20, value21 = loadJSON(arg, arg2)

			if value20 and ok and typeof(result) == "table" and typeof(result.ResonanceUI) == "table" then
				task.defer(func27, result.ResonanceUI)
			end

			return value20, value21
		end
	end

	configService:IgnoreThemeSettings()

	configService:SetIgnoreIndexes({
		"WhitelistDropdown",
		"ObjectGroup",
		"GroupNoclip",
		"GroupHighlight",
		"GroupFill",
		"GroupOutline",
	})

	configService:SetFolder("Resonance/FTAP")
	configService:BuildConfigSection(tabPages.Settings)
	configService:LoadAutoloadConfig()

	themeService:SetDefaultTheme({
		BackgroundColor = Color3.fromRGB(28, 28, 28),
		MainColor = Color3.fromRGB(34, 34, 34),
		AccentColor = Color3.fromRGB(255, 235, 59),
		OutlineColor = Color3.fromRGB(70, 70, 70),
		FontColor = Color3.fromRGB(255, 255, 255),
		FontFace = "Gotham",
	})

	task.spawn(function()
		themeService:ApplyToTab(tabPages.Settings)
	end)

	task.defer(function()
		local function func21(arg)
			if not arg.Value or arg.Value == "None" then
				return nil
			end
			local value20 = table.clone(arg.Modifiers or {})
			table.sort(value20)
			local text5 = ":" .. arg.Value
			return table.concat(value20, "+") .. text5
		end

		for _, value20 in options, nil, nil do
			if value20.Type == "KeyPicker" and value20.OnChanged then
				local changed = value20.Changed
				local value21 = func21(value20)
				local table16 = {}
				local value = value20.Value
				local mode = value20.Mode
				local clone = table.clone
				local modifiers = value20.Modifiers or {}
				local value22 = table.pack(clone(modifiers))
				table16[1] = value
				table16[2] = mode

				do
					local values = table.pack(table.unpack(value22, 1, value22.n))
					table.move(values, 1, values.n, 3, table16)
				end

				local state12 = false

				value20:OnChanged(function(...)
					if changed then
						changed(...)
					end

					api.UpdateKeybindMenu()
					local value23 = func21(value20)
					local value24 = table16
					local table17 = {}
					local value2 = value20.Value
					local mode2 = value20.Mode
					local clone2 = table.clone
					local modifiers2 = value20.Modifiers or {}
					local value25 = table.pack(clone2(modifiers2))
					table17[1] = value2
					table17[2] = mode2

					do
						local values = table.pack(table.unpack(value25, 1, value25.n))
						table.move(values, 1, values.n, 3, table17)
					end

					table16 = table17
					if value23 == value21 then
						return
					end
					value21 = value23
					if state12 or not value23 or unloaded then
						return
					end
					local table18 = {}

					for k, value26 in options, nil, nil do
						if value26 ~= value20 and value26.Type == "KeyPicker" and func21(value26) == value23 then
							table.insert(table18, value26.Text or k)
						end
					end

					if #table18 > 0 then
						table.sort(table18)

						window:AddDialog("KeybindConflict", {
							Title = "Keybind already assigned",
							Description = "This binding is also assigned to: " .. table.concat(table18, ", ") .. ". What would you like to do?",
							OutsideClickDismiss = false,
							FooterButtons = {
								{
									Title = "Cancel",
									Order = 1,
									Variant = "Secondary",
									Callback = function()
										if unloaded or func21(value20) ~= value23 then
											return
										end
										state12 = true
										value20:SetValue(value24)
										state12 = false
									end,
								},
								{
									Title = "Replace",
									Order = 2,
									Callback = function()
										if unloaded or func21(value20) ~= value23 then
											return
										end

										for _, value26 in options, nil, nil do
											if value26 ~= value20 and value26.Type == "KeyPicker" and func21(value26) == value23 then
												value26:SetValue({ "None", value26.Mode, {} })
											end
										end
									end,
								},
								{ Title = "Keep Both", Order = 3, Variant = "Secondary" },
							},
						})
					end
				end)
			end
		end

		for _, value20 in toggles, nil, nil do
			if value20 and value20.OnChanged then
				value20:OnChanged(api.UpdateEnabledToggleCount)
			end
		end

		api.UpdateKeybindMenu()
		api.UpdateEnabledToggleCount()
	end)

	uiLib:OnUnload(function()
		local now2 = os.clock()
		unloaded = true
		pcall(api.SetGucciAntiGrab, false)
		pcall(api.CancelServerHop)
		pcall(api.SetSilentAim, false)
		pcall(api.SetDesync, false)
		pcall(api.SetLookFigures, false)
		pcall(api.SetAntiShurikenLag, false)
		pcall(api.SetBrokenPartHighlights, false)
		pcall(api.ClearFling)

		pcall(function()
			api.DestroyToy(toysFolder:FindFirstChild("RSCMicrowave"))
		end)

		pcall(api.CleanupAutoClicker)
		pcall(api.SetCharacterHighlight, false)
		pcall(api.SetBoostFPS, false)
		pcall(api.SetChinaHat, false)
		pcall(api.SetCustomCrosshair, false)
		pcall(api.SetCameraNoclip, false)
		pcall(api.ClearDestroyObjects)
		pcall(api.ClearObjectGroups)
		pcall(api.ClearAnchors)
		pcall(api.ClearAuraVisuals)
		pcall(api.ClearCoconutForms)
		pcall(api.CleanupESP)
		pcall(api.ClearMutedSounds)
		pcall(api.WakeRuntimeGates)
		pcall(api.DisconnectRuntimeConnections)
		pcall(api.StopControlCharacter)
		pcall(api.StopFly)
		pcall(methodQueue.CancelAll)
		pcall(charRegistry.ClearModels, true)
		pcall(charRegistry.CleanupCandidates)

		if value18 then
			pcall(api.DestroyToy, value18)
			value18 = nil
		end

		api.ClearCustomAssets()

		pcall(function()
			RunService:UnbindFromRenderStep("RSCZoom")
		end)

		pcall(function()
			RunService:UnbindFromRenderStep("RSC-AR")
		end)

		for _, toggle in pairs(toggles) do
			if toggle and toggle.SetValue then
				pcall(function()
					toggle:SetValue(toggle.Default or false)
				end)
			end
		end

		table.clear(sharedState.AutoClicker)
		table.clear(sharedState.AutoClickerTargetPoses)

		for k in pairs(featureState) do
			featureState[k] = false
		end

		for _, option in pairs(options) do
			if option.SetValue and option.Default ~= nil then
				pcall(function()
					option:SetValue(option.Default)
				end)
			end
		end

		pcall(api.RestoreWaterSettings)
		pcall(api.RestoreSkySettings)

		if Watermark and typeof(Watermark.Label) == "Instance" then
			Watermark.Label:Destroy()
		end

		if typeof(screenGui) == "Instance" then
			screenGui:Destroy()
		end

		if typeof(part2) == "Instance" then
			part2:Destroy()
		end

		if typeof(part3) == "Instance" then
			part3:Destroy()
		end

		getgenv().ResonanceRunning = false
        pcall(function() workspace.FallenPartsDestroyHeight = getgenv().ResonanceOriginalFallenHeight end)
		local value20 = print
		local text5 = ("Successfully Unloaded in %* seconds"):format(string.format("%.3f", os.clock() - now2))
		value20(text5)
	end)

	task.spawn(function()
		for _, value20 in uiLib.Tabs, nil, nil do
			for _, value21 in value20.Groupboxes, nil, nil do
				value21:Resize()
			end
		end
	end)

	do
		local table16 = {}

		Players.PlayerRemoving:Connect(function(player)
			if unloaded then
				return
			end

			if configValues.SelectedACPoseCenter == player then
				configValues.SelectedACPoseCenter = nil
			end

			local table17 = {}
			local state12 = sharedState.SelectedPlayersAC[player] == true

			for _, playerDropdown in ipairs(sharedState.PlayerDropdowns) do
				if playerDropdown.Selected[player] then
					playerDropdown.Selected[player] = nil
					playerDropdown.Values[player] = nil
					table.insert(table17, playerDropdown)
				end
			end

			if state12 and api.SyncACPoseTargets then
				task.defer(api.SyncACPoseTargets)
			end

			if #table17 == 0 then
				return
			end
			api.NotifyEvent("Player Left", { leftPlayer = api.FormatPlayer(player), listCount = #table17 }, "Player Left")
			table16[player.UserId] = table17
		end)

		Players.PlayerAdded:Connect(function(player)
			local value20 = table16[player.UserId]
			if not value20 or unloaded or not getgenv().ResonanceRunning then
				return
			end
			table16[player.UserId] = nil

			for _, value21 in ipairs(value20) do
				if not table.find(value21.Dropdown.Values, player) then
					value21.Dropdown:AddValues({ player })
				end

				if value21.Multi == false then
					value21.Dropdown:SetValue(player)
					table.clear(value21.Values)
					value21.Values[player] = true
					table.clear(value21.Selected)
					value21.Selected[player] = true
				else
					local table17 = {}

					for k, value22 in pairs(value21.Selected) do
						table17[k] = value22
					end

					table17[player] = true
					value21.Dropdown:SetValue(table17)
					table.clear(value21.Values)

					for k, value22 in pairs(table17) do
						value21.Values[k] = value22
					end

					value21.Selected[player] = true
				end
			end

			api.NotifyEvent("Player Rejoined", { rejoinedPlayer = api.FormatPlayer(player), listCount = #value20 }, "Player Rejoined")
		end)
	end

	notify("Script loaded in " .. math.round((tick() - getgenv().LoadTime) * 100) / 100 .. " seconds", "Resonance", 71450094482101)
	getgenv().LoadTime = nil

	return {
		copyright = "Copyright (c) 2026 Project Resonance. All rights reserved.",
	}
end