-- Recovered by deobf: 5 pass(es), 31 structured / 41 switch-form units, 7826 blocks, 2 stubs.
-- Naming: v*/T/P/R = level-0 registers; w*/T1/P1/R1 = level-1; u*/T2/P2/R2 = level-2; s*/T3/P3/R3 = level-3; q*/T4/P4/R4 = level-4.
-- `[N] = function(...) -- block_N ((proto, line))` tables are switch-form fallbacks (irreducible control flow); `_state` is the block id.
-- PARTIAL DECOMPILATION: not verified as a runnable recovered source.

-- Explicit CFG dispatcher; incomplete paths remain errors.
-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime1(...)
	error("Luraph runtime function, not devirtualized")
end

local v0, v1, v2, v4, v6, v7, v9, v13, v15, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v87, v89, v91, v92, v93, v94, v95, v96, v97, v98, v99, v101, v102, v103, v105, v107, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135, v800001, v800002, v800003, v810001
local R = { [3] = {}, [5] = {}, [8] = {}, [10] = {}, [11] = {}, [12] = {}, [14] = {}, [16] = {}, [46] = {}, [86] = {}, [88] = {}, [90] = {}, [100] = {}, [104] = {}, [106] = {}, [108] = {}, [109] = {}, [120] = {}, [121] = {} }
local T, P = {}, {}

-- [wired] The lift dropped the whole UI bootstrap: proto 97 line 2 built the
-- wrapper table AND created the window / PluginsMainTab / PluginsSavingSection
-- and a handful of elements. Both dumps only *read* those, never create them,
-- so they are rebuilt here from assets/LibraryV2.lua (+ SettingsWindow.lua).
do
	local __lib = getgenv().UI
	if not __lib then
		__lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/m1kp0/libraries/refs/heads/main/TheWorstUIV2/LibraryV2.lua"))()
	end
	if __lib and not __lib.Taskbar then
		__lib:CreateTaskbar({ Name = "TheWorst", Description = "TheWorst HvH" })
	end
	local __sw = getgenv().SettingsWindow
	if not __sw or not __sw.CreateWindow then
		loadstring(game:HttpGet("https://raw.githubusercontent.com/m1kp0/libraries/refs/heads/main/TheWorstUIV2/SettingsWindow.lua"))()
		__sw = getgenv().SettingsWindow
	end
	v127 = {
		Taskbar = __lib and __lib.Taskbar or nil,
		Windows = __lib and __lib.Windows or {},
		Sect = {},
		Elm = {},
		Tabs = {},
		SettingsWindow = __sw,
	}
	if v127.Taskbar then
		local __win = v127.Taskbar:CreateWindow({ Name = "TheWorst", SizeX = 200, CanResize = "BOTH" })
		local __tab = __win:CreateTab({ Name = "Plugins" })
		v127.Windows.MainWindow = __win
		v127.Tabs.PluginsMainTab = __tab
		v127.Sect.PluginsSavingSection = __tab:CreateSection({ Name = "Plugins", Side = "Left" })
	end
	-- elements the lost bootstrap created; inert so the rest can run
	local function __inert()
		return setmetatable({}, { __index = function(t, k)
			local f = function() end
			rawset(t, k, f)
			return f
		end })
	end
	for _, __n in ipairs({
		"AllPlayersLabel", "BlobmanKicksLabel", "FigureListDropdown",
		"PlayerBlobmanSelectDropdown", "PlayerDefenseSelectDropdown",
		"PlayerOwnershipSelectDropdown", "PluginAutoloadLabel",
		"YourPing", "YourServerTime",
	}) do
		v127.Elm[__n] = __inert()
	end
	-- [wired] script globals the lost bootstrap created (services / player /
	-- state tables / config module). Registers are reused by the VM, so this
	-- only covers the values that are read before the script re-assigns them.
	v124 = {
		Http = game:GetService("HttpService"),
		Players = game:GetService("Players"),
		RunS = game:GetService("RunService"),
	}
	v125 = v124.Players.LocalPlayer
	v129 = v129 or {}
	v130 = v130 or {}
	v131 = v131 or {}
	v133 = v133 or {}
	-- SettingsWindow:CreateWindow assigns its config API as GLOBALS
	-- (`GetConfigs = function ...` with no `local`, asset line 79), so the
	-- payload's v134.GetConfigs is getgenv().GetConfigs. Run it, then bind v134
	-- to the environment. pcall: the UI part may fail, the globals are set first.
	if v127.SettingsWindow and v127.SettingsWindow.CreateWindow then
		pcall(function()
			v127.SettingsWindow:CreateWindow({
				Folder = "TheWorstSaves",
				GameName = "FTAP",
			})
		end)
	end
	v134 = getgenv()
	-- The VM's scratch "special" registers (800001..) are set by bookkeeping
	-- blocks the lift dropped. They feed the obfuscator's checksum arithmetic
	-- (`v13 = v800002; v13 -= K; ...`), whose result is immediately
	-- overwritten, so a numeric seed is safe and avoids "arith on nil".
	-- The script keeps its connection helpers in getgenv() (payload calls
	-- v134.AddConnection / v134.RemoveConnection where v134 = getgenv()).
	-- Accepts both (name, signal, fn) and (signal, fn, name).
	if type(getgenv().AddConnection) ~= "function" then
		local __conns = {}
		getgenv().AddConnection = function(a, b, c)
			local name, sig, fn
			if typeof and typeof(a) == "RBXScriptSignal" then
				sig, fn, name = a, b, c
			else
				name, sig, fn = a, b, c
			end
			if typeof and typeof(sig) == "RBXScriptSignal" and type(fn) == "function" then
				local conn = sig:Connect(fn)
				__conns[name or (#__conns + 1)] = conn
				return conn
			end
		end
		getgenv().RemoveConnection = function(name)
			local c = __conns[name]
			if c then
				pcall(function() c:Disconnect() end)
				__conns[name] = nil
			end
		end
	end
	-- checksum scratch registers used in `x % 4294967296 ...` but never set
	v39 = v39 or 0
	v1 = v1 or 0
	-- v122 is the script's print/state object; the lift lost its construction.
	-- Only TheWorstPrints[n] is read (obfuscated messages), so an empty-string
	-- lookup keeps `print(TheWorstPrints[6])` working.
	-- v131 is the line-drawing helper table; the script uses
	-- v131.ExtendLineEvent.OnClientEvent, so these must be RemoteEvents.
	if v131.ExtendLineEvent == nil then
		v131.ExtendLineEvent = Instance.new("RemoteEvent")
		v131.ExtendLineEvent.Name = "ExtendLineEvent"
	end
	if v131.CreateLineEvent == nil then
		v131.CreateLineEvent = Instance.new("RemoteEvent")
		v131.CreateLineEvent.Name = "CreateLineEvent"
	end
	-- v130 is the toys/state table; MyToys must be a real Instance because the
	-- script connects to MyToys.ChildAdded.
	if v130.MyToys == nil then
		local __f = Instance.new("Folder")
		__f.Name = "TheWorstToys"
		__f.Parent = workspace
		v130.MyToys = __f
	end
	if v122 == nil then
		v122 = {
			TheWorstPrints = setmetatable({}, { __index = function() return "" end }),
		}
	end
	v117 = v117 or 0
	v800001 = v800001 or 0
	v800002 = v800002 or 0
	v800003 = v800003 or 0
	v810001 = v810001 or 0
	-- CheckAllFiles() runs before GetConfigs is assigned (asset line 77 vs 79),
	-- and it needs executor file functions. If it threw, GetConfigs is missing:
	-- provide an empty-list version so the UI can build.
	if type(getgenv().GetConfigs) ~= "function" then
		getgenv().GetConfigs = function(Type)
			return {}
		end
	end
	-- The script reads TheWorstSaves/FTAP/Plugins/Autoload.json and feeds it
	-- straight to JSONDecode; a missing file makes readfile return nil and the
	-- engine raises "Argument 1 missing or nil". Create the tree + empty json.
	pcall(function()
		if type(makefolder) == "function" then
			makefolder("TheWorstSaves")
			makefolder("TheWorstSaves/FTAP")
			makefolder("TheWorstSaves/FTAP/Plugins")
			makefolder("TheWorstSaves/FTAP/Plugins/Plugins")
		end
		if type(writefile) == "function" and type(isfile) == "function" then
			local __f = "TheWorstSaves/FTAP/Plugins/Autoload.json"
			if not isfile(__f) then
				writefile(__f, "{}")
			end
		end
	end)
end
v4 = v127.Sect
v4 = v4.PluginsSavingSection
v33 = v4
v32 = v4.CreateDropdown
v800001 = v4
v34 = {}
v132 = 367
v34.Name = "Plugins List"
R[5][1] = v134.GetConfigs
T["370_1393_1"] = table.pack(R[5][1]("Plugin"))
R[5][1] = T["370_1393_1"][1]
v34.Options = R[5][1]
v34.Flag = "PluginsListSaveDropdown"
R[5][1] = (function(cap_d0_1)
return function(...)
local w25
local T1, P1 = {}, {}
w25 = ...
cap_d0_1.SelectedPlugin = w25
return
end
end)(v129)
v132 = 22988
v34.Callback = R[5][1]
T["22990_1449_1"] = table.pack(v32(v33, v34))
v32 = T["22990_1449_1"][1]
v800001 = 2
v2 = v127.Elm  -- [wired] alias dropped by the lift
v2.PluginsListSave = v32
v2 = v127.Sect
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateTextbox
v800001 = v4
v4 = {}
v4.Name = "Plugin Name"
v4.Flag = "PluginNameTextbox"
R[12][1] = (function(cap_d0_1)
return function(...)
local w30, w31, w32, w33
local T1, P1 = {}, {}
w33 = ...
w31 = w33
w30 = w33.gsub
w32 = " "
w33 = "_"
T1["4_3_1"] = table.pack(w30(w31, w32, w33))
w30 = T1["4_3_1"][1]
cap_d0_1.PluginName = w30
return
end
end)(v129)
v4.Callback = R[12][1]
T["23001_1515_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.PluginsSavingSection
v132 = 731
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["733_1557_1"] = table.pack(v2(R[3][1]))
v2 = v127.Sect
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v4.Name = "Load"
v132 = 28159
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w2, w3, w4, w5, w7, w800001
local T1, P1 = {}, {}
w2 = cap_d0_1.SelectedPlugin
w5 = w2 == ""
if w5 then
	w7 = cap_d0_2.Taskbar
	w3 = w7
	w2 = w7.CreateNotification
	w800001 = w7
	w7 = {}
	w7.Name = "Select a Plugin"
	w7.Description = "Use 'Plugins List'"
	w7.Group = "SelectAPluginNotify"
	T1["19_19_1"] = table.pack(w2(w3, w7))
	return
else
	w2 = cap_d0_1
	w3 = not w5
	w4 = 21
	w5 = w2.SelectedPlugin
	w2 = cap_d0_3.LoadConfig
	w3 = cap_d0_1.SelectedPlugin
	T1["25_27_1"] = table.pack(w2(w3, "Plugin"))
	w7 = cap_d0_2.Taskbar
	w3 = w7
	w2 = w7.CreateNotification
	w800001 = w7
	w7 = {}
	w7.Name = "Loaded Plugin"
	w7.Description = w5
	w7.Group = "LoadPluginNotify"
	T1["33_35_1"] = table.pack(w2(w3, w7))
	return
end
end
end)(v129, v127, v134)
v4.Callback = R[12][1]
T["28162_1626_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v132 = 28248
v4 = {}
v4.Name = "Save"
v4.DoubleTap = true
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w1, w2, w3, w5, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = 174577934
		_state = 2
	end,
	[2] = function(...)
		w800003 = w2
		_state = 3
	end,
	[3] = function(...)
		w2 = 3032597163
		_state = 4
	end,
	[4] = function(...)
		w1 = 74
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w800002 = w2
		_state = 9
	end,
	[9] = function(...)
		w2 = cap_d0_1.PluginName
		_state = 10
	end,
	[10] = function(...)
		if w2 ~= "" then
			_state = 11
		else
			_state = 12
		end
	end,
	[11] = function(...)
		_state = 13
	end,
	[12] = function(...)
		_state = 14
	end,
	[13] = function(...)
		_state = 16
	end,
	[14] = function(...)
		_state = 15
	end,
	[15] = function(...)
		w1 = 60
		_state = 17
	end,
	[16] = function(...)
		w2 = cap_d0_3.SaveConfig
		_state = 18
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		w3 = cap_d0_1.PluginName
		_state = 20
	end,
	[19] = function(...)
		_state = 21
	end,
	[20] = function(...)
		T1["55_17_1"] = table.pack(w2(w3, "Plugin"))
		_state = 22
	end,
	[21] = function(...)
		w5 = cap_d0_2.Taskbar
		_state = 23
	end,
	[22] = function(...)
		w5 = cap_d0_2.Taskbar
		_state = 24
	end,
	[23] = function(...)
		w3 = w5
		w2 = w5.CreateNotification
		w800001 = w5
		_state = 25
	end,
	[24] = function(...)
		w3 = w5
		w2 = w5.CreateNotification
		w800001 = w5
		_state = 26
	end,
	[25] = function(...)
		w5 = {}
		_state = 27
	end,
	[26] = function(...)
		w5 = {}
		_state = 28
	end,
	[27] = function(...)
		w800001 = 3032682919
		_state = 27
	end,
	[28] = function(...)
		w800001 = 447001015
		_state = 29
	end,
	[29] = function(...)
		_state = 30
	end,
	[30] = function(...)
		w5.Name = "Saved Plugin"
		_state = 31
	end,
	[31] = function(...)
		w800001 = 174583953
		_state = 31
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129, v127, v134)
v4.Callback = R[12][1]
v132 = 27486
T["27487_1669_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v132 = 28080
v4.Name = "Overwrite"
v4.DoubleTap = true
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w2, w3, w4, w5, w7, w800001, w800002
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = 3941556320
		_state = 2
	end,
	[2] = function(...)
		w800001 = w2
		_state = 3
	end,
	[3] = function(...)
		w2 = 3916376115
		_state = 4
	end,
	[4] = function(...)
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		w4 = 22
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		_state = 9
	end,
	[9] = function(...)
		w2 = cap_d0_1
		_state = 10
	end,
	[10] = function(...)
		w5 = w800001
		_state = 11
	end,
	[11] = function(...)
		w5 = 353410975
		_state = 12
	end,
	[12] = function(...)
		w7 = w800001
		_state = 13
	end,
	[13] = function(...)
		w7 += 475786563
		_state = 14
	end,
	[14] = function(...)
		w4 = 63
		_state = 15
	end,
	[15] = function(...)
		_state = 16
	end,
	[16] = function(...)
		_state = 17
	end,
	[17] = function(...)
		w7 = w7 % 4294967296 - w7 % 4294967296 % 1
		_state = 18
	end,
	[18] = function(...)
		w7 = w7 ~= 65290082
		_state = 19
	end,
	[19] = function(...)
		_state = 20
	end,
	[20] = function(...)
		_state = 21
	end,
	[21] = function(...)
		w4 = 81
		_state = 22
	end,
	[22] = function(...)
		_state = 23
	end,
	[23] = function(...)
		_state = 24
	end,
	[24] = function(...)
		w800001 = w5
		_state = 25
	end,
	[25] = function(...)
		w2 = w2.SelectedPlugin
		_state = 26
	end,
	[26] = function(...)
		_state = 27
	end,
	[27] = function(...)
		_state = 28
	end,
	[28] = function(...)
		_state = 29
	end,
	[29] = function(...)
		if w2 ~= "" then
			_state = 30
		else
			_state = 31
		end
	end,
	[30] = function(...)
		_state = 32
	end,
	[31] = function(...)
		_state = 33
	end,
	[32] = function(...)
		_state = 35
	end,
	[33] = function(...)
		_state = 34
	end,
	[34] = function(...)
		w4 = 70
		_state = 36
	end,
	[35] = function(...)
		w2 = cap_d0_3.SaveConfig
		_state = 37
	end,
	[36] = function(...)
		_state = 38
	end,
	[37] = function(...)
		w3 = cap_d0_1.SelectedPlugin
		_state = 39
	end,
	[38] = function(...)
		_state = 40
	end,
	[39] = function(...)
		T1["39_36_1"] = table.pack(w2(w3, "Plugin"))
		_state = 41
	end,
	[40] = function(...)
		w5 = cap_d0_2.Taskbar
		_state = 42
	end,
	[41] = function(...)
		w5 = cap_d0_2.Taskbar
		_state = 43
	end,
	[42] = function(...)
		w3 = w5
		w2 = w5.CreateNotification
		w800002 = w5
		_state = 44
	end,
	[43] = function(...)
		w800002 = 353422300
		_state = 43
	end,
	[44] = function(...)
		w5 = {}
		_state = 45
	end,
	[45] = function(...)
		w5.Name = "Select a Plugin"
		_state = 46
	end,
	[46] = function(...)
		w5.Description = "Use 'Plugins List'"
		_state = 47
	end,
	[47] = function(...)
		w5.Group = "SelectAPluginNotify"
		_state = 48
	end,
	[48] = function(...)
		w800002 = 40
		_state = 48
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129, v127, v134)
v4.Callback = R[12][1]
T["28086_1695_1"] = table.pack(v2(R[3][1], v4))
v132 = 28070
v2 = v127.Sect
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v4.Name = "Rename"
v4.DoubleTap = true
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w3, w4, w5, w6, w8, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w3 = 1640816354
		_state = 2
	end,
	[2] = function(...)
		w800003 = w3
		_state = 3
	end,
	[3] = function(...)
		w3 = 4212601980
		_state = 4
	end,
	[4] = function(...)
		w800002 = w3
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		w5 = 88
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		_state = 9
	end,
	[9] = function(...)
		w3 = cap_d0_1.PluginName
		_state = 10
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		if w3 ~= "" then
			_state = 12
		else
			_state = 13
		end
	end,
	[12] = function(...)
		_state = 14
	end,
	[13] = function(...)
		_state = 15
	end,
	[14] = function(...)
		_state = 17
	end,
	[15] = function(...)
		_state = 16
	end,
	[16] = function(...)
		w5 = 92
		_state = 18
	end,
	[17] = function(...)
		w3 = cap_d0_1.SelectedPlugin
		_state = 19
	end,
	[18] = function(...)
		_state = 20
	end,
	[19] = function(...)
		_state = 21
	end,
	[20] = function(...)
		_state = 22
	end,
	[21] = function(...)
		if w3 ~= "" then
			_state = 23
		else
			_state = 24
		end
	end,
	[22] = function(...)
		w6 = cap_d0_2.Taskbar
		_state = 27
	end,
	[23] = function(...)
		_state = 25
	end,
	[24] = function(...)
		_state = 26
	end,
	[25] = function(...)
		w8 = cap_d0_1.SelectedPlugin
		_state = 29
	end,
	[26] = function(...)
		_state = 28
	end,
	[27] = function(...)
		w4 = w6
		w3 = w6.CreateNotification
		w800001 = w6
		_state = 30
	end,
	[28] = function(...)
		w5 = 36
		_state = 31
	end,
	[29] = function(...)
		w3 = cap_d0_3.DeletePlugin
		_state = 32
	end,
	[30] = function(...)
		w800001 = 85
		_state = 30
	end,
	[31] = function(...)
		_state = 33
	end,
	[32] = function(...)
		w4 = cap_d0_1.SelectedPlugin
		_state = 34
	end,
	[33] = function(...)
		_state = 35
	end,
	[34] = function(...)
		T1["54_29_1"] = table.pack(w3(w4))
		_state = 36
	end,
	[35] = function(...)
		w6 = cap_d0_2.Taskbar
		_state = 37
	end,
	[36] = function(...)
		w3 = cap_d0_3.SaveConfig
		_state = 38
	end,
	[37] = function(...)
		w4 = w6
		w3 = w6.CreateNotification
		w800001 = w6
		_state = 39
	end,
	[38] = function(...)
		w4 = cap_d0_1.PluginName
		_state = 40
	end,
	[39] = function(...)
		w6 = {}
		_state = 41
	end,
	[40] = function(...)
		w800001 = 1640847831
		_state = 40
	end,
	[41] = function(...)
		w6.Name = "Select a Plugin"
		_state = 42
	end,
	[42] = function(...)
		w800001 = 1640847831
		_state = 42
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129, v127, v134)
v4.Callback = R[12][1]
v132 = 28639
T["28640_1725_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v4.Name = "Delete"
v132 = 28792
v4.DoubleTap = true
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w2, w3, w8, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = 2107041283
		_state = 2
	end,
	[2] = function(...)
		w800003 = w2
		_state = 3
	end,
	[3] = function(...)
		w2 = 2940392864
		_state = 4
	end,
	[4] = function(...)
		w800001 = w2
		_state = 5
	end,
	[5] = function(...)
		w8 = 46
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w2 = cap_d0_1.SelectedPlugin
		_state = 9
	end,
	[9] = function(...)
		if w2 ~= "" then
			_state = 10
		else
			_state = 11
		end
	end,
	[10] = function(...)
		_state = 12
	end,
	[11] = function(...)
		_state = 13
	end,
	[12] = function(...)
		_state = 15
	end,
	[13] = function(...)
		_state = 14
	end,
	[14] = function(...)
		w8 = 72
		_state = 16
	end,
	[15] = function(...)
		_state = 17
	end,
	[16] = function(...)
		_state = 18
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		_state = 20
	end,
	[19] = function(...)
		w2 = cap_d0_3.DeletePlugin
		_state = 21
	end,
	[20] = function(...)
		w800002 = 2940233889
		_state = 20
	end,
	[21] = function(...)
		w3 = cap_d0_1.SelectedPlugin
		_state = 22
	end,
	[22] = function(...)
		T1["41_19_1"] = table.pack(w2(w3))
		_state = 23
	end,
	[23] = function(...)
		w800002 = 35
		_state = 23
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129, v127, v134)
v4.Callback = R[12][1]
T["28798_1753_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v132 = 27872
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["27875_1769_1"] = table.pack(v2(R[3][1]))
R[5][1] = v127.Elm
v2 = v127.Sect
v132 = 28195
v2 = v2.PluginsSavingSection
v33 = v2
v32 = v2.CreateLabel
v800001 = v2
v34 = {}
v2 = string.format
R[3][1] = v124.Http
v132 = 28719
v36 = R[3][1]
v35 = R[3][1].JSONDecode
v800001 = R[3][1]
R[3][1] = readfile
T["28722_1803_1"] = table.pack(R[3][1]("TheWorstSaves/FTAP/Plugins/Autoload.json"))
v37 = table.pack(table.unpack(T["28722_1803_1"], 1, T["28722_1803_1"].n))
T["28724_1807_1"] = table.pack(v35(v36, table.unpack(T["28722_1803_1"], 1, T["28722_1803_1"].n)))
v35 = T["28724_1807_1"][1]
v800001 = 2
if v35 then
else
	v35 = {}
	v132 = 28298
end
R[3][1] = v35.Plugins
if R[3][1] then
else
	R[3][1] = {}
	v132 = 28647
end
v4 = tostring
R[14][1] = game.PlaceId
T["28651_1829_1"] = table.pack(v4(R[14][1]))
v4 = T["28651_1829_1"][1]
v4 = R[3][1][v4]
if v4 then
else
	v4 = "None"
	v132 = 27747
end
R[3][1] = "Autoload: %s"
T["27750_1844_1"] = table.pack(v2(R[3][1], v4))
v2 = T["27750_1844_1"][1]
v800001 = 2
v34.Name = v2
T["27753_1851_1"] = table.pack(v32(v33, v34))
v32 = T["27753_1851_1"][1]
v800001 = 2
R[5][1].PluginAutoloadLabel = v32
v132 = 28258
v2 = v127.Sect
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v4.Name = "Add To Autoload"
v4.DoubleTap = true
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w5, w6, w8, w9, w10
local T1, P1 = {}, {}
w5 = cap_d0_1.MakePluginAutoload
w6 = cap_d0_2.SelectedPlugin
T1["11_2_1"] = table.pack(w5(w6, true))
w5 = cap_d0_3.Elm
w8 = w5.PluginAutoloadLabel
w6 = w8
w5 = w8.Set
w8 = string.format
w10 = cap_d0_2.SelectedPlugin
w9 = "Autoload: %s"
T1["5_11_1"] = table.pack(w8(w9, w10))
w8 = table.pack(table.unpack(T1["5_11_1"], 1, T1["5_11_1"].n))
T1["6_12_1"] = table.pack(w5(w6, table.unpack(T1["5_11_1"], 1, T1["5_11_1"].n)))
return
end
end)(v134, v129, v127)
v4.Callback = R[12][1]
T["28267_1877_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.PluginsSavingSection
v132 = 27654
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v4.Name = "Remove Autoload"
v4.DoubleTap = true
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w2, w3, w7
local T1, P1 = {}, {}
w2 = cap_d0_1.MakePluginAutoload
w3 = cap_d0_2.SelectedPlugin
T1["4_3_1"] = table.pack(w2(w3, false))
w2 = cap_d0_3.Elm
w7 = w2.PluginAutoloadLabel
w3 = w7
w2 = w7.Set
T1["10_9_1"] = table.pack(w2(w3, "Autoload: None"))
return
end
end)(v134, v129, v127)
v132 = 28422
v4.Callback = R[12][1]
T["28424_1907_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["28428_1915_1"] = table.pack(v2(R[3][1]))
v132 = 27573
v2 = v127.Sect
v4 = v2.PluginsSavingSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v4.Name = "Refresh List"
v132 = 27354
R[12][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w2, w3, w5
local T1, P1 = {}, {}
w2 = cap_d0_1.Elm
w5 = w2.PluginsListImport
w3 = w5
w2 = w5.Refresh
w5 = cap_d0_2.GetConfigs
T1["13_4_1"] = table.pack(w5("Plugin"))
w5 = table.pack(table.unpack(T1["13_4_1"], 1, T1["13_4_1"].n))
T1["1_7_1"] = table.pack(w2(w3, table.unpack(T1["13_4_1"], 1, T1["13_4_1"].n)))
w2 = cap_d0_1.Elm
w5 = w2.PluginsListSave
w3 = w5
w2 = w5.Refresh
w5 = cap_d0_2.GetConfigs
T1["6_12_1"] = table.pack(w5("Plugin"))
w5 = table.pack(table.unpack(T1["6_12_1"], 1, T1["6_12_1"].n))
T1["7_13_1"] = table.pack(w2(w3, table.unpack(T1["6_12_1"], 1, T1["6_12_1"].n)))
return
end
end)(v127, v134)
v4.Callback = R[12][1]
T["27357_1945_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v127.Tabs
v132 = 27293
v4 = v4.PluginsMainTab
v36 = v4
v35 = v4.CreateSection
v800001 = v4
v37 = {}
v37.Name = "Export & Import"
v37.Side = "Right"
v37.Group = "SaveImportPlugin"
T["27300_1970_1"] = table.pack(v35(v36, v37))
v35 = T["27300_1970_1"][1]
v800001 = 2
v2.PluginsImportSection = v35
v132 = 28506
v2 = v127.Sect
v4 = v2.PluginsImportSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["28510_1988_1"] = table.pack(v2(R[3][1]))
v2 = v127.Elm
v132 = 28366
v4 = v127.Sect
v4 = v4.PluginsImportSection
v36 = v4
v35 = v4.CreateDropdown
v800001 = v4
v37 = {}
v37.Name = "Plugins List"
R[5][1] = v134.GetConfigs
T["28374_2012_1"] = table.pack(R[5][1]("Plugin"))
R[5][1] = T["28374_2012_1"][1]
v132 = 28406
v37.Options = R[5][1]
v37.Flag = "PluginsListImportDropdown"
R[5][1] = (function(cap_d0_1)
return function(...)
local w9
local T1, P1 = {}, {}
w9 = ...
cap_d0_1.SelectedPlugin = w9
return
end
end)(v129)
v37.Callback = R[5][1]
T["28413_2032_1"] = table.pack(v35(v36, v37))
v35 = T["28413_2032_1"][1]
v800001 = 2
v132 = 28186
v2.PluginsListImport = v35
v2 = v127.Sect
v4 = v2.PluginsImportSection
R[3][1] = v4
v2 = v4.CreateTextbox
v800001 = v4
v4 = {}
v4.Name = "Plugin Name"
v132 = 28669
v4.Flag = "PluginNameImportTextbox"
R[12][1] = (function(cap_d0_1)
return function(...)
local w21, w22, w23, w24
local T1, P1 = {}, {}
w24 = ...
w22 = w24
w21 = w24.gsub
w23 = " "
w24 = "_"
T1["4_3_1"] = table.pack(w21(w22, w23, w24))
w21 = T1["4_3_1"][1]
cap_d0_1.PluginName = w21
return
end
end)(v129)
v4.Callback = R[12][1]
T["28673_2066_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v132 = 27263
v4 = v2.PluginsImportSection
R[3][1] = v4
v2 = v4.CreateTextbox
v800001 = v4
v4 = {}
v4.Name = "Plugin (Import)"
v4.Flag = "PluginImportTextbox"
R[12][1] = (function(cap_d0_1)
return function(...)
local w18
local T1, P1 = {}, {}
w18 = ...
cap_d0_1.PluginToImport = w18
return
end
end)(v129)
v4.Callback = R[12][1]
v132 = 28441
T["28442_2096_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.PluginsImportSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["28446_2104_1"] = table.pack(v2(R[3][1]))
v132 = 28763
v2 = v127.Sect
v4 = v2.PluginsImportSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v4.Name = "Import"
v132 = 28178
v4.DoubleTap = true
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w1, w2, w3, w5, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = 2160704356
		_state = 2
	end,
	[2] = function(...)
		w800001 = w2
		_state = 3
	end,
	[3] = function(...)
		w2 = 1430976621
		_state = 4
	end,
	[4] = function(...)
		w800003 = w2
		_state = 5
	end,
	[5] = function(...)
		w2 = cap_d0_1
		_state = 6
	end,
	[6] = function(...)
		w5 = w800001
		_state = 7
	end,
	[7] = function(...)
		T1["12_6_1"] = table.pack(bit32.rshift(w5, 3))
		w5 = T1["12_6_1"][1]
		_state = 8
	end,
	[8] = function(...)
		w800001 = w5
		_state = 9
	end,
	[9] = function(...)
		w2 = w2.PluginToImport
		_state = 10
	end,
	[10] = function(...)
		if w2 ~= "" then
			_state = 11
		else
			_state = 12
		end
	end,
	[11] = function(...)
		_state = 13
	end,
	[12] = function(...)
		_state = 14
	end,
	[13] = function(...)
		_state = 16
	end,
	[14] = function(...)
		_state = 15
	end,
	[15] = function(...)
		w1 = 21
		_state = 17
	end,
	[16] = function(...)
		_state = 18
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		w2 = writefile
		_state = 20
	end,
	[19] = function(...)
		_state = 21
	end,
	[20] = function(...)
		w5 = cap_d0_1.PluginName
		_state = 22
	end,
	[21] = function(...)
		w5 = cap_d0_2.Taskbar
		_state = 23
	end,
	[22] = function(...)
		w5 ..= ".lua"
		_state = 24
	end,
	[23] = function(...)
		w3 = w5
		w2 = w5.CreateNotification
		w800002 = w5
		_state = 25
	end,
	[24] = function(...)
		w3 = "TheWorstSaves/FTAP/Plugins/Plugins/" .. w5
		_state = 26
	end,
	[25] = function(...)
		w5 = {}
		_state = 27
	end,
	[26] = function(...)
		w5 = cap_d0_1.PluginToImport
		_state = 28
	end,
	[27] = function(...)
		_state = 29
	end,
	[28] = function(...)
		w1 = 61
		_state = 30
	end,
	[29] = function(...)
		w800002 = 1431022915
		_state = 29
	end,
	[30] = function(...)
		_state = 31
	end,
	[31] = function(...)
		_state = 32
	end,
	[32] = function(...)
		T1["62_29_1"] = table.pack(w2(w3, w5))
		_state = 33
	end,
	[33] = function(...)
		w800002 = 117
		_state = 33
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129, v127, v134)
v4.Callback = R[12][1]
T["28182_2134_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.PluginsImportSection
v132 = 27253
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v4.Name = "Export"
v4.DoubleTap = true
R[12][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w2, w3, w4, w5, w800001
local T1, P1 = {}, {}
w2 = cap_d0_1.SelectedPlugin
if w2 ~= "" then
	w2 = readfile
	w5 = cap_d0_1.SelectedPlugin
	w5 ..= ".lua"
	w3 = "TheWorstSaves/FTAP/Plugins/Plugins/" .. w5
	T1["21_13_1"] = table.pack(w2(w3))
	w2 = T1["21_13_1"][1]
	w800001 = 438417415
	w4 = 42
	w3 = setclipboard
	T1["44_25_1"] = table.pack(w3(w2))
	w5 = cap_d0_2.Taskbar
	w3 = w5
	w2 = w5.CreateNotification
	w800001 = w5
	w5 = {}
	w5.Name = "Exported"
	w5.Description = "To your clipboard."
	w800001 = 318434221
	w5.Group = "ExportedPluginNotify"
	T1["54_44_1"] = table.pack(w2(w3, w5))
	return
else
	w4 = 12
	w3 = cap_d0_2
	w2 = not w2
	w2 = not w2
	w800001 = 499763039
	w4 = 32
	w5 = w3.Taskbar
	w3 = w5
	w2 = w5.CreateNotification
	w800001 = w5
	w5 = {}
	w5.Name = "Select a Plugin"
	w5.Description = "Use 'Plugins List'"
	w5.Group = "SelectAPluginNotify"
	T1["31_40_1"] = table.pack(w2(w3, w5))
	return
end
end
end)(v129, v127)
v4.Callback = R[12][1]
T["27260_2158_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v132 = 27380
v4 = v2.PluginsImportSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["27383_2172_1"] = table.pack(v2(R[3][1]))
v2 = v127.Sect
v4 = v2.PluginsImportSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v132 = 27581
v4 = {}
v4.Name = "Refresh List"
R[12][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w2, w3, w5
local T1, P1 = {}, {}
w2 = cap_d0_1.Elm
w5 = w2.PluginsListImport
w3 = w5
w2 = w5.Refresh
w5 = cap_d0_2.GetConfigs
T1["11_4_1"] = table.pack(w5("Plugin"))
w5 = table.pack(table.unpack(T1["11_4_1"], 1, T1["11_4_1"].n))
T1["12_5_1"] = table.pack(w2(w3, table.unpack(T1["11_4_1"], 1, T1["11_4_1"].n)))
w2 = cap_d0_1.Elm
w5 = w2.PluginsListSave
w3 = w5
w2 = w5.Refresh
w5 = cap_d0_2.GetConfigs
T1["4_12_1"] = table.pack(w5("Plugin"))
w5 = table.pack(table.unpack(T1["4_12_1"], 1, T1["4_12_1"].n))
T1["5_13_1"] = table.pack(w2(w3, table.unpack(T1["4_12_1"], 1, T1["4_12_1"].n)))
return
end
end)(v127, v134)
v4.Callback = R[12][1]
T["27587_2196_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Windows
v132 = 27410
v4 = v127.Taskbar
v36 = v4
v35 = v4.CreateWindow
v800001 = v4
v37 = {}
v37.Name = "Toys"
v37.Icon = "banana"
v132 = 27427
v37.Description = "Fun Functions"
v37.Pinned = false
T["27430_2226_1"] = table.pack(v35(v36, v37))
v35 = T["27430_2226_1"][1]
v800001 = 2
v2.ToysWindow = v35
v2 = v127.Tabs
v4 = v127.Windows
v132 = 28737
v4 = v4.ToysWindow
v36 = v4
v35 = v4.CreateTab
v800001 = v4
v37 = {}
v37.Name = "Misc"
T["28742_2248_1"] = table.pack(v35(v36, v37))
v35 = T["28742_2248_1"][1]
v800001 = 2
v2.MiscToysTab = v35
v132 = 28308
v2 = v127.Sect
v4 = v127.Tabs
v4 = v4.MiscToysTab
v36 = v4
v35 = v4.CreateSection
v800001 = v4
v37 = {}
v132 = 27496
v37.Name = "Main"
v37.Side = "Left"
T["27499_2280_1"] = table.pack(v35(v36, v37))
v35 = T["27499_2280_1"][1]
v800001 = 2
v2.LocalPlayerToysSection = v35
v2 = v127.Sect
v4 = v2.LocalPlayerToysSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["27504_2290_1"] = table.pack(v2(R[3][1]))
v132 = 28448
v2 = v127.Elm
v4 = v127.Sect
v4 = v4.LocalPlayerToysSection
v36 = v4
v35 = v4.CreateBind
v800001 = v4
v37 = {}
v37.Name = "Tractor Jump"
v37.Flag = "TractorJumpBind"
R[5][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w4, w5, w6, w7, w8, w9, w11, w58, w61, w800001, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w5 = cap_d0_1.Hum
		_state = 2
	end,
	[2] = function(...)
		_state = 3
	end,
	[3] = function(...)
		_state = 4
	end,
	[4] = function(...)
		if w5 then
			_state = 5
		else
			_state = 6
		end
	end,
	[5] = function(...)
		_state = 7
	end,
	[6] = function(...)
		_state = 8
	end,
	[7] = function(...)
		w11 = cap_d0_1
		_state = 10
	end,
	[8] = function(...)
		_state = 9
	end,
	[9] = function(...)
		return table.pack()
	end,
	[10] = function(...)
		w5 = w11.Hum
		_state = 11
	end,
	[11] = function(...)
		w5 = w5.SeatPart
		_state = 12
	end,
	[12] = function(...)
		if w5 then
			_state = 13
		else
			_state = 14
		end
	end,
	[13] = function(...)
		_state = 15
	end,
	[14] = function(...)
		_state = 16
	end,
	[15] = function(...)
		w6 = w5.Parent
		_state = 17
	end,
	[16] = function(...)
		_state = 9
	end,
	[17] = function(...)
		if w6 then
			_state = 18
		else
			_state = 19
		end
	end,
	[18] = function(...)
		_state = 20
	end,
	[19] = function(...)
		_state = 21
	end,
	[20] = function(...)
		w5 = w5.Parent
		_state = 22
	end,
	[21] = function(...)
		_state = 9
	end,
	[22] = function(...)
		w6 = w5.Name
		_state = 23
	end,
	[23] = function(...)
		if w6 ~= "TractorGreen" then
			_state = 24
		else
			_state = 25
		end
	end,
	[24] = function(...)
		_state = 26
	end,
	[25] = function(...)
		_state = 27
	end,
	[26] = function(...)
		_state = 29
	end,
	[27] = function(...)
		_state = 28
	end,
	[28] = function(...)
		w4 = 10
		_state = 30
	end,
	[29] = function(...)
		w6 = w5.Name
		_state = 31
	end,
	[30] = function(...)
		_state = 32
	end,
	[31] = function(...)
		if w6 ~= "TractorRed" then
			_state = 33
		else
			_state = 34
		end
	end,
	[32] = function(...)
		_state = 37
	end,
	[33] = function(...)
		_state = 35
	end,
	[34] = function(...)
		_state = 36
	end,
	[35] = function(...)
		_state = 39
	end,
	[36] = function(...)
		_state = 38
	end,
	[37] = function(...)
		_state = 40
	end,
	[38] = function(...)
		w4 = 11
		_state = 41
	end,
	[39] = function(...)
		w6 = w5.Name
		_state = 42
	end,
	[40] = function(...)
		_state = 43
	end,
	[41] = function(...)
		_state = 44
	end,
	[42] = function(...)
		w800001 = 383884714
		_state = 45
	end,
	[43] = function(...)
		w6 = cap_d0_1.Hum
		_state = 46
	end,
	[44] = function(...)
		_state = 47
	end,
	[45] = function(...)
		if w6 ~= "TractorOrange" then
			_state = 48
		else
			_state = 49
		end
	end,
	[46] = function(...)
		w6.JumpPower = 0
		_state = 52
	end,
	[47] = function(...)
		_state = 43
	end,
	[48] = function(...)
		_state = 50
	end,
	[49] = function(...)
		_state = 51
	end,
	[50] = function(...)
		_state = 9
	end,
	[51] = function(...)
		_state = 53
	end,
	[52] = function(...)
		w6 = task.wait
		_state = 54
	end,
	[53] = function(...)
		w4 = 59
		_state = 55
	end,
	[54] = function(...)
		T1["63_41_1"] = table.pack(w6(0.05))
		_state = 56
	end,
	[55] = function(...)
		_state = 57
	end,
	[56] = function(...)
		w7 = w5
		w6 = w5.FindFirstChild
		w800001 = w5
		_state = 58
	end,
	[57] = function(...)
		_state = 43
	end,
	[58] = function(...)
		w800001 = 304938205
		_state = 59
	end,
	[59] = function(...)
		w4 = 30
		_state = 60
	end,
	[60] = function(...)
		_state = 61
	end,
	[61] = function(...)
		_state = 62
	end,
	[62] = function(...)
		w8 = "Main"
		_state = 63
	end,
	[63] = function(...)
		T1["32_50_1"] = table.pack(w6(w7, w8))
		w810001 = w6
		w6 = T1["32_50_1"][1]
		w800001 = w810001
		_state = 64
	end,
	[64] = function(...)
		if w6 then
			_state = 65
		else
			_state = 66
		end
	end,
	[65] = function(...)
		_state = 67
	end,
	[66] = function(...)
		_state = 68
	end,
	[67] = function(...)
		w5 = cap_d0_2.AddVelocity
		_state = 70
	end,
	[68] = function(...)
		_state = 69
	end,
	[69] = function(...)
		w5 = task.wait
		_state = 71
	end,
	[70] = function(...)
		w7 = "TractorJump"
		w8 = Vector3.new(0, 50, 0)
		_state = 72
	end,
	[71] = function(...)
		w6 = not w11
		_state = 73
	end,
	[72] = function(...)
		w9 = 0.1
		_state = 74
	end,
	[73] = function(...)
		w800001 = 246156481
		_state = 75
	end,
	[74] = function(...)
		T1["37_59_1"] = table.pack(w5(w6, w7, w8, w9))
		w800001 = 4
		_state = 76
	end,
	[75] = function(...)
		w800001 = 155085860
		_state = 77
	end,
	[76] = function(...)
		_state = 69
	end,
	[77] = function(...)
		if w6 then
			_state = 78
		else
			_state = 79
		end
	end,
	[78] = function(...)
		_state = 80
	end,
	[79] = function(...)
		_state = 81
	end,
	[80] = function(...)
		w800001 = 236212538
		_state = 83
	end,
	[81] = function(...)
		w800001 = 34902330
		_state = 82
	end,
	[82] = function(...)
		w4 = 45
		_state = 84
	end,
	[83] = function(...)
		w4 = 45
		_state = 85
	end,
	[84] = function(...)
		_state = 86
	end,
	[85] = function(...)
		_state = 86
	end,
	[86] = function(...)
		_state = 87
	end,
	[87] = function(...)
		if w61 > "number" then
			_state = 88
		else
			_state = 89
		end
	end,
	[88] = function(...)
		_state = 90
	end,
	[89] = function(...)
		_state = 91
	end,
	[90] = function(...)
		if w58 >= 24 then
			_state = 92
		else
			_state = 93
		end
	end,
	[91] = function(...)
		warn("[deobf] devirt-stub: devirt: buffer.readu8 failed: offset 223232624..223232625 out of range 930914 (at 97:2)")
		return table.pack()
	end,
	[92] = function(...)
		_state = 94
	end,
	[93] = function(...)
		_state = 95
	end,
	[94] = function(...)
		warn("[deobf] devirt-stub: devirt: corrupt/encrypted register index 5854 (at 97:48)")
		return table.pack()
	end,
	[95] = function(...)
		warn("[deobf] devirt-stub: devirt: compare None 100 (at 97:108)")
		return table.pack()
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v130, v134)
v132 = 28137
v37.Callback = R[5][1]
T["28139_2322_1"] = table.pack(v35(v36, v37))
v35 = T["28139_2322_1"][1]
v800001 = 2
v2 = v127.Elm  -- [wired] alias dropped by the lift
v2.TractorJump = v35
v2 = v127.Sect
v4 = v2.LocalPlayerToysSection
v132 = 27823
R[3][1] = v4
v2 = v4.CreateToggle
v800001 = v4
v4 = {}
v4.Name = "Killer Tractor"
v4.Flag = "KillerTractorToggle"
R[12][1] = 591089
R[16][1] = R[12][1]
v132 = 28619
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6, cap_d0_7)
return function(...)
local w1, w2, w17, w29, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w29 = ...
		w800003 = 29
		_state = 2
	end,
	[2] = function(...)
		w1 = 959277116
		_state = 3
	end,
	[3] = function(...)
		w800002 = w1
		_state = 4
	end,
	[4] = function(...)
		_state = 5
	end,
	[5] = function(...)
		w1 = 867684322
		_state = 6
	end,
	[6] = function(...)
		w800001 = w1
		_state = 7
	end,
	[7] = function(...)
		w17 = 117
		_state = 8
	end,
	[8] = function(...)
		_state = 9
	end,
	[9] = function(...)
		_state = 10
	end,
	[10] = function(...)
		w1 = cap_d0_1
		_state = 11
	end,
	[11] = function(...)
		w2 = w800001
		_state = 12
	end,
	[12] = function(...)
		w2 += 24671716
		_state = 13
	end,
	[13] = function(...)
		w2 = w2 == 95163616
		_state = 14
	end,
	[14] = function(...)
		_state = 15
	end,
	[15] = function(...)
		_state = 16
	end,
	[16] = function(...)
		w17 = 18
		_state = 17
	end,
	[17] = function(...)
		_state = 18
	end,
	[18] = function(...)
		_state = 19
	end,
	[19] = function(...)
		w1.TractorKillerEn = w29
		_state = 20
	end,
	[20] = function(...)
		_state = 21
	end,
	[21] = function(...)
		w17 = 141
		_state = 22
	end,
	[22] = function(...)
		_state = 23
	end,
	[23] = function(...)
		_state = 24
	end,
	[24] = function(...)
		w1 = cap_d0_7[1]
		_state = 25
	end,
	[25] = function(...)
		w1 = 568546576
		_state = 26
	end,
	[26] = function(...)
		_state = 27
	end,
	[27] = function(...)
		_state = 28
	end,
	[28] = function(...)
		w1 = cap_d0_1.TractorKillerEn
		_state = 29
	end,
	[29] = function(...)
		if w1 then
			_state = 30
		else
			_state = 31
		end
	end,
	[30] = function(...)
		_state = 32
	end,
	[31] = function(...)
		_state = 33
	end,
	[32] = function(...)
		w1 = cap_d0_2.Hum
		_state = 34
	end,
	[33] = function(...)
		return table.pack()
	end,
	[34] = function(...)
		if w1 then
			_state = 35
		else
			_state = 36
		end
	end,
	[35] = function(...)
		_state = 37
	end,
	[36] = function(...)
		_state = 38
	end,
	[37] = function(...)
		w1 = cap_d0_2.Root
		_state = 40
	end,
	[38] = function(...)
		_state = 39
	end,
	[39] = function(...)
		w1 = task.wait
		_state = 41
	end,
	[40] = function(...)
		if w1 then
			_state = 42
		else
			_state = 43
		end
	end,
	[41] = function(...)
		T1["165_36_1"] = table.pack(w1(0.1))
		_state = 45
	end,
	[42] = function(...)
		_state = 44
	end,
	[43] = function(...)
		_state = 39
	end,
	[44] = function(...)
		w1 = cap_d0_2.Hum
		_state = 46
	end,
	[45] = function(...)
		w17 = 184
		_state = 47
	end,
	[46] = function(...)
		w800003 = 41
		_state = 46
	end,
	[47] = function(...)
		_state = 48
	end,
	[48] = function(...)
		_state = 28
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v133, v130, v124, v125, v134, v131, R[16])
v13 = v800002
v13 -= 3824008131
v13 = v13 % 4294967296 - v13 % 4294967296 % 1
v13 = 3152758603
R[16][1] = v13
v132 = 27850
v4.Callback = R[12][1]
T["27852_2374_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.LocalPlayerToysSection
R[3][1] = v4
v2 = v4.CreateToggle
v800001 = v4
v4 = {}
v4.Name = "Moto tractor"
v4.Flag = "MotoTractorBind"
R[12][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w2, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w11 = ...
		_state = 2
	end,
	[2] = function(...)
		cap_d0_1.MotoTractorEn = w11
		_state = 3
	end,
	[3] = function(...)
		_state = 4
	end,
	[4] = function(...)
		_state = 5
	end,
	[5] = function(...)
		w2 = cap_d0_1.MotoTractorEn
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		if w2 then
			_state = 8
		else
			_state = 9
		end
	end,
	[8] = function(...)
		_state = 10
	end,
	[9] = function(...)
		_state = 11
	end,
	[10] = function(...)
		w2 = cap_d0_2.Hum
		_state = 13
	end,
	[11] = function(...)
		_state = 12
	end,
	[12] = function(...)
		return table.pack()
	end,
	[13] = function(...)
		if w2 then
			_state = 14
		else
			_state = 15
		end
	end,
	[14] = function(...)
		_state = 16
	end,
	[15] = function(...)
		_state = 17
	end,
	[16] = function(...)
		w2 = cap_d0_2.Hum
		_state = 19
	end,
	[17] = function(...)
		w2 = task.wait
		_state = 18
	end,
	[18] = function(...)
		T1["48_13_1"] = table.pack(w2(0.5))
		_state = 20
	end,
	[19] = function(...)
		w2 = w2.SeatPart
		_state = 21
	end,
	[20] = function(...)
		w8 = 43
		_state = 22
	end,
	[21] = function(...)
		if w2 then
			_state = 23
		else
			_state = 24
		end
	end,
	[22] = function(...)
		_state = 26
	end,
	[23] = function(...)
		_state = 25
	end,
	[24] = function(...)
		_state = 17
	end,
	[25] = function(...)
		w2 = w2.Parent
		_state = 27
	end,
	[26] = function(...)
		_state = 5
	end,
	[27] = function(...)
		_state = 28
	end,
	[28] = function(...)
		if w2 then
			_state = 29
		else
			_state = 30
		end
	end,
	[29] = function(...)
		_state = 31
	end,
	[30] = function(...)
		_state = 17
	end,
	[31] = function(...)
		w10 = w2
		w9 = w2.FindFirstChild
		_state = 32
	end,
	[32] = function(...)
		w11 = "Axel1"
		_state = 33
	end,
	[33] = function(...)
		T1["35_24_1"] = table.pack(w9(w10, w11))
		w9 = T1["35_24_1"][1]
		_state = 34
	end,
	[34] = function(...)
		w11 = w2
		w10 = w2.FindFirstChild
		_state = 35
	end,
	[35] = function(...)
		w12 = "Axel2"
		_state = 36
	end,
	[36] = function(...)
		T1["38_27_1"] = table.pack(w10(w11, w12))
		w10 = T1["38_27_1"][1]
		_state = 37
	end,
	[37] = function(...)
		w12 = w2
		w11 = w2.FindFirstChild
		_state = 38
	end,
	[38] = function(...)
		w13 = "Hitbox"
		_state = 39
	end,
	[39] = function(...)
		_state = 40
	end,
	[40] = function(...)
		w8 = 21
		_state = 41
	end,
	[41] = function(...)
		_state = 42
	end,
	[42] = function(...)
		_state = 43
	end,
	[43] = function(...)
		_state = 44
	end,
	[44] = function(...)
		T1["23_35_1"] = table.pack(w11(w12, w13))
		w11 = T1["23_35_1"][1]
		_state = 45
	end,
	[45] = function(...)
		if w9 then
			_state = 46
		else
			_state = 47
		end
	end,
	[46] = function(...)
		_state = 48
	end,
	[47] = function(...)
		_state = 49
	end,
	[48] = function(...)
		w13 = w9
		w12 = w9.FindFirstChild
		_state = 54
	end,
	[49] = function(...)
		if w10 then
			_state = 50
		else
			_state = 51
		end
	end,
	[50] = function(...)
		_state = 52
	end,
	[51] = function(...)
		_state = 53
	end,
	[52] = function(...)
		w13 = w10
		w12 = w10.FindFirstChild
		_state = 58
	end,
	[53] = function(...)
		if w11 then
			_state = 55
		else
			_state = 56
		end
	end,
	[54] = function(...)
		w14 = "HingeConstraint"
		_state = 59
	end,
	[55] = function(...)
		_state = 57
	end,
	[56] = function(...)
		_state = 17
	end,
	[57] = function(...)
		w12 = PhysicalProperties.new
		_state = 60
	end,
	[58] = function(...)
		w14 = "HingeConstraint"
		_state = 61
	end,
	[59] = function(...)
		T1["16_44_1"] = table.pack(w12(w13, w14))
		w12 = T1["16_44_1"][1]
		_state = 62
	end,
	[60] = function(...)
		w13 = 10
		w14 = 1
		_state = 63
	end,
	[61] = function(...)
		T1["12_46_1"] = table.pack(w12(w13, w14))
		w12 = T1["12_46_1"][1]
		_state = 64
	end,
	[62] = function(...)
		if w12 then
			_state = 65
		else
			_state = 66
		end
	end,
	[63] = function(...)
		w15 = 1
		w16 = 2
		_state = 68
	end,
	[64] = function(...)
		if w12 then
			_state = 69
		else
			_state = 70
		end
	end,
	[65] = function(...)
		_state = 67
	end,
	[66] = function(...)
		_state = 49
	end,
	[67] = function(...)
		w2 = w9.HingeConstraint
		_state = 72
	end,
	[68] = function(...)
		w17 = 1
		_state = 73
	end,
	[69] = function(...)
		_state = 71
	end,
	[70] = function(...)
		_state = 53
	end,
	[71] = function(...)
		w2 = w10.HingeConstraint
		_state = 74
	end,
	[72] = function(...)
		w2.MotorMaxAcceleration = 50000
		_state = 75
	end,
	[73] = function(...)
		T1["29_54_1"] = table.pack(w12(w13, w14, w15, w16, w17))
		w12 = T1["29_54_1"][1]
		_state = 76
	end,
	[74] = function(...)
		w2.MotorMaxAcceleration = 50000
		_state = 77
	end,
	[75] = function(...)
		if w10 then
			_state = 78
		else
			_state = 79
		end
	end,
	[76] = function(...)
		w11.CustomPhysicalProperties = w12
		_state = 80
	end,
	[77] = function(...)
		if w11 then
			_state = 81
		else
			_state = 82
		end
	end,
	[78] = function(...)
		_state = 52
	end,
	[79] = function(...)
		_state = 53
	end,
	[80] = function(...)
		w8 = 46
		_state = 83
	end,
	[81] = function(...)
		_state = 57
	end,
	[82] = function(...)
		_state = 17
	end,
	[83] = function(...)
		_state = 84
	end,
	[84] = function(...)
		_state = 17
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v133, v130)
v4.Callback = R[12][1]
T["27861_2392_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v132 = 28049
v4 = v2.LocalPlayerToysSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["28052_2406_1"] = table.pack(v2(R[3][1]))
v2 = v127.Sect
v4 = v2.LocalPlayerToysSection
R[3][1] = v4
v2 = v4.CreateToggle
v800001 = v4
v4 = {}
v4.Name = "CocoBoobs"
v132 = 27879
v4.Flag = "CoconutsBoobsToggle"
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4)
return function(...)
local w2, w3, w4, w5, w6, w7, w8, w9, w15, w20, w21, w22, w23, w24, w25, w26, w27, w800001, w800002, w800003, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w27 = ...
		w800002 = 27
		_state = 2
	end,
	[2] = function(...)
		w2 = 2258925759
		_state = 3
	end,
	[3] = function(...)
		w800003 = w2
		_state = 4
	end,
	[4] = function(...)
		w2 = 3568131355
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		w800001 = w2
		_state = 7
	end,
	[7] = function(...)
		cap_d0_1.CoconutsEn = w27
		_state = 8
	end,
	[8] = function(...)
		w8 = {}
		_state = 9
	end,
	[9] = function(...)
		w20 = {}
		_state = 10
	end,
	[10] = function(...)
		w15 = 229
		_state = 11
	end,
	[11] = function(...)
		_state = 12
	end,
	[12] = function(...)
		_state = 13
	end,
	[13] = function(...)
		w2 = w800001
		_state = 14
	end,
	[14] = function(...)
		w2 = w2 == 266314964
		_state = 15
	end,
	[15] = function(...)
		_state = 16
	end,
	[16] = function(...)
		_state = 17
	end,
	[17] = function(...)
		w15 = 265
		_state = 18
	end,
	[18] = function(...)
		_state = 19
	end,
	[19] = function(...)
		_state = 20
	end,
	[20] = function(...)
		w21 = CFrame.new
		_state = 21
	end,
	[21] = function(...)
		w2 = w800001
		_state = 22
	end,
	[22] = function(...)
		w2 += 403080694
		_state = 23
	end,
	[23] = function(...)
		_state = 24
	end,
	[24] = function(...)
		w2 = w2 == 514261395
		_state = 25
	end,
	[25] = function(...)
		_state = 26
	end,
	[26] = function(...)
		_state = 27
	end,
	[27] = function(...)
		w15 = 237
		_state = 28
	end,
	[28] = function(...)
		_state = 29
	end,
	[29] = function(...)
		_state = 30
	end,
	[30] = function(...)
		w22 = -0.45
		w23 = 0.25
		_state = 31
	end,
	[31] = function(...)
		w24 = -0.7
		_state = 32
	end,
	[32] = function(...)
		T1["240_31_1"] = table.pack(w21(w22, w23, w24))
		w810001 = w21
		w21 = T1["240_31_1"][1]
		w800002 = w810001
		_state = 33
	end,
	[33] = function(...)
		w22 = CFrame.new
		_state = 34
	end,
	[34] = function(...)
		_state = 35
	end,
	[35] = function(...)
		w15 = 210
		_state = 36
	end,
	[36] = function(...)
		_state = 37
	end,
	[37] = function(...)
		_state = 38
	end,
	[38] = function(...)
		w2 = w800003
		_state = 39
	end,
	[39] = function(...)
		w2 += 434348569
		_state = 40
	end,
	[40] = function(...)
		w2 = w2 ~= 378720983
		_state = 41
	end,
	[41] = function(...)
		_state = 42
	end,
	[42] = function(...)
		_state = 43
	end,
	[43] = function(...)
		_state = 44
	end,
	[44] = function(...)
		w15 = 13
		_state = 45
	end,
	[45] = function(...)
		_state = 46
	end,
	[46] = function(...)
		_state = 47
	end,
	[47] = function(...)
		w2 = w800001
		_state = 48
	end,
	[48] = function(...)
		_state = 49
	end,
	[49] = function(...)
		w2 = w2 == 492445333
		_state = 50
	end,
	[50] = function(...)
		_state = 51
	end,
	[51] = function(...)
		_state = 52
	end,
	[52] = function(...)
		_state = 53
	end,
	[53] = function(...)
		w15 = 26
		_state = 54
	end,
	[54] = function(...)
		_state = 55
	end,
	[55] = function(...)
		_state = 56
	end,
	[56] = function(...)
		w23 = 0.45
		w24 = 0.25
		_state = 57
	end,
	[57] = function(...)
		w25 = -0.7
		_state = 58
	end,
	[58] = function(...)
		T1["29_57_1"] = table.pack(w22(w23, w24, w25))
		w810001 = w22
		w22 = T1["29_57_1"][1]
		w800002 = w810001
		_state = 59
	end,
	[59] = function(...)
		w23 = CFrame.new
		_state = 60
	end,
	[60] = function(...)
		w24 = -0.45
		w25 = -1
		_state = 61
	end,
	[61] = function(...)
		w26 = 0.7
		_state = 62
	end,
	[62] = function(...)
		_state = 63
	end,
	[63] = function(...)
		w15 = 201
		_state = 64
	end,
	[64] = function(...)
		_state = 65
	end,
	[65] = function(...)
		_state = 66
	end,
	[66] = function(...)
		T1["202_65_1"] = table.pack(w23(w24, w25, w26))
		w810001 = w23
		w23 = T1["202_65_1"][1]
		w800002 = w810001
		_state = 67
	end,
	[67] = function(...)
		w24 = CFrame.new
		_state = 68
	end,
	[68] = function(...)
		w25 = 0.45
		w26 = -1
		_state = 69
	end,
	[69] = function(...)
		w27 = 0.7
		_state = 70
	end,
	[70] = function(...)
		T1["206_69_1"] = table.pack(w24(w25, w26, w27))
		w24 = table.pack(table.unpack(T1["206_69_1"], 1, T1["206_69_1"].n))
		w800002 = 3
		_state = 71
	end,
	[71] = function(...)
		w20[1] = w21
		w20[2] = w22
		w20[3] = w23

		do
		local values = table.pack(table.unpack(T1["206_69_1"], 1, T1["206_69_1"].n))
		table.move(values, 1, values.n, 4, w20)
		end

		w800002 = 4
		_state = 72
	end,
	[72] = function(...)
		w9 = false
		_state = 73
	end,
	[73] = function(...)
		_state = 74
	end,
	[74] = function(...)
		_state = 75
	end,
	[75] = function(...)
		w2 = cap_d0_1.CoconutsEn
		_state = 76
	end,
	[76] = function(...)
		if w2 then
			_state = 77
		else
			_state = 78
		end
	end,
	[77] = function(...)
		_state = 79
	end,
	[78] = function(...)
		_state = 80
	end,
	[79] = function(...)
		w4 = cap_d0_2.MyToys
		_state = 81
	end,
	[80] = function(...)
		return table.pack()
	end,
	[81] = function(...)
		w3 = w4
		w2 = w4.GetChildren
		w800002 = w4
		_state = 82
	end,
	[82] = function(...)
		T1["71_79_1"] = table.pack(w2(w3))
		w2 = T1["71_79_1"][1]
		w3 = T1["71_79_1"][2]
		w4 = T1["71_79_1"][3]
		w800002 = 1
		_state = 83
	end,
	[83] = function(...)
		P1["t_1"] = 2
		P1["G_1"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w2, w3, w4)
		w800002 = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w2, w3, w4)
		_state = 84
	end,
	[84] = function(...)
		T1["161_81_1"] = table.pack(P1["G_1"]())
		if T1["161_81_1"][1] then
			_state = 85
		else
			_state = 86
		end
	end,
	[85] = function(...)
		w3 = T1["161_81_1"][2]
		w4 = T1["161_81_1"][3]
		w800002 = T1["161_81_1"][1]
		_state = 87
	end,
	[86] = function(...)
		w800002 = T1["161_81_1"][1]
		_state = 88
	end,
	[87] = function(...)
		w5 = w4.Name
		_state = 90
	end,
	[88] = function(...)
		P1["G_1"] = P1["G_0"]
		P1["M_1"] = P1["M_0"]
		P1["D_1"] = P1["D_0"]
		P1["t_1"] = P1["t_0"]
		_state = 89
	end,
	[89] = function(...)
		w2 = #w8
		_state = 91
	end,
	[90] = function(...)
		_state = 92
	end,
	[91] = function(...)
		if w2 ~= 4 then
			_state = 93
		else
			_state = 94
		end
	end,
	[92] = function(...)
		if w5 ~= "FoodCoconut" then
			_state = 97
		else
			_state = 98
		end
	end,
	[93] = function(...)
		_state = 95
	end,
	[94] = function(...)
		_state = 96
	end,
	[95] = function(...)
		w2 = cap_d0_2.Root
		_state = 101
	end,
	[96] = function(...)
		_state = 100
	end,
	[97] = function(...)
		_state = 84
	end,
	[98] = function(...)
		_state = 99
	end,
	[99] = function(...)
		_state = 102
	end,
	[100] = function(...)
		w15 = 162
		_state = 103
	end,
	[101] = function(...)
		_state = 104
	end,
	[102] = function(...)
		w15 = 96
		_state = 105
	end,
	[103] = function(...)
		_state = 106
	end,
	[104] = function(...)
		if w2 then
			_state = 107
		else
			_state = 108
		end
	end,
	[105] = function(...)
		_state = 111
	end,
	[106] = function(...)
		_state = 112
	end,
	[107] = function(...)
		_state = 109
	end,
	[108] = function(...)
		_state = 110
	end,
	[109] = function(...)
		w6 = cap_d0_3.SpawnToy
		_state = 114
	end,
	[110] = function(...)
		w3 = #w8
		_state = 113
	end,
	[111] = function(...)
		_state = 115
	end,
	[112] = function(...)
		w15 = 111
		_state = 116
	end,
	[113] = function(...)
		w2 = 1
		_state = 117
	end,
	[114] = function(...)
		w2 = cap_d0_2.Root
		_state = 118
	end,
	[115] = function(...)
		w5 = #w8
		_state = 119
	end,
	[116] = function(...)
		w800002 = 3568177059
		_state = 116
	end,
	[117] = function(...)
		w4 = 1
		_state = 120
	end,
	[118] = function(...)
		w7 = w2.CFrame
		_state = 121
	end,
	[119] = function(...)
		w5 += 1
		_state = 122
	end,
	[120] = function(...)
		P1["D_1"] = w4 + 0
		P1["M_1"] = w3 + 0
		P1["G_1"] = w2 - P1["D_1"]
		_state = 123
	end,
	[121] = function(...)
		w2 = CFrame.new
		_state = 124
	end,
	[122] = function(...)
		w8[w5] = w4
		_state = 125
	end,
	[123] = function(...)
		P1["G_1"] = P1["G_1"] + P1["D_1"]
		if P1["D_1"] <= 0 then
			_state = 126
		else
			_state = 127
		end
	end,
	[124] = function(...)
		w3 = -5
		w4 = 0
		_state = 134
	end,
	[125] = function(...)
		T1["100_114_1"] = table.pack(P1["G_1"]())
		if T1["100_114_1"][1] then
			_state = 135
		else
			_state = 136
		end
	end,
	[126] = function(...)
		if P1["G_1"] >= P1["M_1"] then
			_state = 128
		else
			_state = 129
		end
	end,
	[127] = function(...)
		if P1["G_1"] <= P1["M_1"] then
			_state = 132
		else
			_state = 133
		end
	end,
	[128] = function(...)
		w2 = P1["G_1"]
		_state = 130
	end,
	[129] = function(...)
		_state = 131
	end,
	[130] = function(...)
		w800002 = 3568177059
		_state = 130
	end,
	[131] = function(...)
		P1["G_1"] = P1["G_0"]
		P1["M_1"] = P1["M_0"]
		P1["D_1"] = P1["D_0"]
		P1["t_1"] = P1["t_0"]
		_state = 137
	end,
	[132] = function(...)
		w2 = P1["G_1"]
		_state = 130
	end,
	[133] = function(...)
		_state = 131
	end,
	[134] = function(...)
		w5 = 10
		_state = 138
	end,
	[135] = function(...)
		w3 = T1["100_114_1"][2]
		w4 = T1["100_114_1"][3]
		w800002 = T1["100_114_1"][1]
		_state = 87
	end,
	[136] = function(...)
		w800002 = T1["100_114_1"][1]
		_state = 88
	end,
	[137] = function(...)
		w8 = {}
		_state = 139
	end,
	[138] = function(...)
		T1["86_119_1"] = table.pack(w2(w3, w4, w5))
		w2 = T1["86_119_1"][1]
		w800002 = 3
		_state = 140
	end,
	[139] = function(...)
		w2 = task.wait
		_state = 141
	end,
	[140] = function(...)
		w15 = 88
		_state = 142
	end,
	[141] = function(...)
		T1["140_122_1"] = table.pack(w2(0.001))
		_state = 143
	end,
	[142] = function(...)
		_state = 144
	end,
	[143] = function(...)
		w15 = 94
		_state = 145
	end,
	[144] = function(...)
		_state = 146
	end,
	[145] = function(...)
		_state = 147
	end,
	[146] = function(...)
		w2 = w7 * w2
		_state = 148
	end,
	[147] = function(...)
		_state = 75
	end,
	[148] = function(...)
		T1["90_129_1"] = table.pack(w6("FoodCoconut", w2))
		_state = 149
	end,
	[149] = function(...)
		w800002 = 3568177059
		_state = 149
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v133, v130, v134, v125)
v4.Callback = R[12][1]
T["27883_2432_1"] = table.pack(v2(R[3][1], v4))
v129.CocoLength = 10
v2 = v127.Elm
v132 = 28060
v4 = v127.Sect
v4 = v4.LocalPlayerToysSection
v36 = v4
v35 = v4.CreateToggle
v800001 = v4
v37 = {}
v37.Name = "CocoDick"
v37.Flag = "CocodickToggle"
v37.Settings = true
R[5][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5)
return function(...)
local w1, w3, w4, w5, w6, w7, w8, w9, w10, w11, w13, w15, w17, w800001, w800002, w800003, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w7 = ...
		w800003 = 7
		_state = 2
	end,
	[2] = function(...)
		w3 = 792089876
		_state = 3
	end,
	[3] = function(...)
		w800001 = w3
		_state = 4
	end,
	[4] = function(...)
		w3 = w800001
		_state = 5
	end,
	[5] = function(...)
		w3 = w3 == 382732317
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		w1 = 288
		_state = 8
	end,
	[8] = function(...)
		_state = 9
	end,
	[9] = function(...)
		_state = 10
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		_state = 12
	end,
	[12] = function(...)
		w1 = 258
		_state = 13
	end,
	[13] = function(...)
		_state = 14
	end,
	[14] = function(...)
		_state = 15
	end,
	[15] = function(...)
		w3 = 2650326372
		_state = 16
	end,
	[16] = function(...)
		w800002 = w3
		_state = 17
	end,
	[17] = function(...)
		w1 = 271
		_state = 18
	end,
	[18] = function(...)
		_state = 19
	end,
	[19] = function(...)
		_state = 20
	end,
	[20] = function(...)
		cap_d0_1.CoconutsDickEn = w7
		_state = 21
	end,
	[21] = function(...)
		w5 = {}
		_state = 22
	end,
	[22] = function(...)
		cap_d0_2.CoconutsDick = w5
		_state = 23
	end,
	[23] = function(...)
		w13 = {}
		_state = 24
	end,
	[24] = function(...)
		w3 = w800002
		_state = 25
	end,
	[25] = function(...)
		w3 = w3 == 314197825
		_state = 26
	end,
	[26] = function(...)
		_state = 27
	end,
	[27] = function(...)
		_state = 28
	end,
	[28] = function(...)
		w1 = 270
		_state = 29
	end,
	[29] = function(...)
		_state = 30
	end,
	[30] = function(...)
		_state = 31
	end,
	[31] = function(...)
		_state = 32
	end,
	[32] = function(...)
		w3 = CFrame.new
		_state = 33
	end,
	[33] = function(...)
		w4 = w800002
		_state = 34
	end,
	[34] = function(...)
		w4 += 141655606
		_state = 35
	end,
	[35] = function(...)
		w4 = w4 ~= 3174133
		_state = 36
	end,
	[36] = function(...)
		_state = 37
	end,
	[37] = function(...)
		_state = 38
	end,
	[38] = function(...)
		_state = 39
	end,
	[39] = function(...)
		_state = 40
	end,
	[40] = function(...)
		_state = 41
	end,
	[41] = function(...)
		_state = 42
	end,
	[42] = function(...)
		w1 = 301
		_state = 43
	end,
	[43] = function(...)
		_state = 44
	end,
	[44] = function(...)
		_state = 45
	end,
	[45] = function(...)
		w4 = -0.45
		w5 = -1.2
		_state = 46
	end,
	[46] = function(...)
		w6 = -0.7
		_state = 47
	end,
	[47] = function(...)
		T1["304_46_1"] = table.pack(w3(w4, w5, w6))
		w810001 = w3
		w3 = T1["304_46_1"][1]
		w800003 = w810001
		_state = 48
	end,
	[48] = function(...)
		w1 = 248
		_state = 49
	end,
	[49] = function(...)
		_state = 50
	end,
	[50] = function(...)
		_state = 51
	end,
	[51] = function(...)
		w13[1] = w3
		_state = 52
	end,
	[52] = function(...)
		w3 = w800001
		_state = 53
	end,
	[53] = function(...)
		w3 += 186019848
		_state = 54
	end,
	[54] = function(...)
		w3 = w3 ~= 267654160
		_state = 55
	end,
	[55] = function(...)
		_state = 56
	end,
	[56] = function(...)
		_state = 57
	end,
	[57] = function(...)
		w1 = 40
		_state = 58
	end,
	[58] = function(...)
		_state = 59
	end,
	[59] = function(...)
		_state = 60
	end,
	[60] = function(...)
		w3 = CFrame.new
		_state = 61
	end,
	[61] = function(...)
		_state = 62
	end,
	[62] = function(...)
		w4 = 0.45
		w5 = -1.2
		_state = 63
	end,
	[63] = function(...)
		w6 = -0.7
		_state = 64
	end,
	[64] = function(...)
		T1["32_63_1"] = table.pack(w3(w4, w5, w6))
		w810001 = w3
		w3 = T1["32_63_1"][1]
		w800003 = w810001
		_state = 65
	end,
	[65] = function(...)
		w13[2] = w3
		_state = 66
	end,
	[66] = function(...)
		w3 = w800001
		_state = 67
	end,
	[67] = function(...)
		w3 += 76327788
		_state = 68
	end,
	[68] = function(...)
		w3 = w3 == 57881260
		_state = 69
	end,
	[69] = function(...)
		_state = 70
	end,
	[70] = function(...)
		_state = 71
	end,
	[71] = function(...)
		_state = 72
	end,
	[72] = function(...)
		w1 = 24
		_state = 73
	end,
	[73] = function(...)
		_state = 74
	end,
	[74] = function(...)
		_state = 75
	end,
	[75] = function(...)
		w3 = CFrame.new
		_state = 76
	end,
	[76] = function(...)
		w4 = 0
		w5 = -1
		_state = 77
	end,
	[77] = function(...)
		w6 = 0.8
		_state = 78
	end,
	[78] = function(...)
		w1 = 17
		_state = 79
	end,
	[79] = function(...)
		_state = 80
	end,
	[80] = function(...)
		_state = 81
	end,
	[81] = function(...)
		T1["18_80_1"] = table.pack(w3(w4, w5, w6))
		w810001 = w3
		w3 = T1["18_80_1"][1]
		w800003 = w810001
		_state = 82
	end,
	[82] = function(...)
		w13[3] = w3
		_state = 83
	end,
	[83] = function(...)
		_state = 84
	end,
	[84] = function(...)
		_state = 85
	end,
	[85] = function(...)
		w3 = cap_d0_1.CoconutsDickEn
		_state = 86
	end,
	[86] = function(...)
		if w3 then
			_state = 87
		else
			_state = 88
		end
	end,
	[87] = function(...)
		_state = 89
	end,
	[88] = function(...)
		_state = 90
	end,
	[89] = function(...)
		w3 = cap_d0_2.CoconutsDick
		_state = 91
	end,
	[90] = function(...)
		return table.pack()
	end,
	[91] = function(...)
		w3 = #w3
		_state = 92
	end,
	[92] = function(...)
		w4 = cap_d0_2.CocoLength
		_state = 93
	end,
	[93] = function(...)
		w4 += 2
		_state = 94
	end,
	[94] = function(...)
		if w3 ~= w4 then
			_state = 95
		else
			_state = 96
		end
	end,
	[95] = function(...)
		_state = 97
	end,
	[96] = function(...)
		_state = 98
	end,
	[97] = function(...)
		w3 = cap_d0_3.Root
		_state = 100
	end,
	[98] = function(...)
		_state = 99
	end,
	[99] = function(...)
		w1 = 57
		_state = 101
	end,
	[100] = function(...)
		if w3 then
			_state = 102
		else
			_state = 103
		end
	end,
	[101] = function(...)
		_state = 106
	end,
	[102] = function(...)
		_state = 104
	end,
	[103] = function(...)
		_state = 105
	end,
	[104] = function(...)
		w3 = cap_d0_4.SpawnToy
		_state = 108
	end,
	[105] = function(...)
		w3 = cap_d0_3.Root
		_state = 107
	end,
	[106] = function(...)
		_state = 109
	end,
	[107] = function(...)
		if w3 then
			_state = 110
		else
			_state = 111
		end
	end,
	[108] = function(...)
		w4 = cap_d0_3.Root
		_state = 114
	end,
	[109] = function(...)
		w1 = 192
		_state = 115
	end,
	[110] = function(...)
		_state = 112
	end,
	[111] = function(...)
		_state = 113
	end,
	[112] = function(...)
		w3 = cap_d0_2.CoconutsDick
		_state = 117
	end,
	[113] = function(...)
		w3 = task.wait
		_state = 116
	end,
	[114] = function(...)
		w4 = w4.CFrame
		_state = 118
	end,
	[115] = function(...)
		_state = 119
	end,
	[116] = function(...)
		T1["153_107_1"] = table.pack(w3(0.005))
		_state = 120
	end,
	[117] = function(...)
		w4 = #w3
		_state = 121
	end,
	[118] = function(...)
		T1["149_109_1"] = table.pack(w3("FoodCoconut", w4))
		_state = 122
	end,
	[119] = function(...)
		_state = 105
	end,
	[120] = function(...)
		w1 = 237
		_state = 123
	end,
	[121] = function(...)
		w3 = 1
		_state = 124
	end,
	[122] = function(...)
		w1 = 192
		_state = 125
	end,
	[123] = function(...)
		_state = 126
	end,
	[124] = function(...)
		w5 = 1
		_state = 127
	end,
	[125] = function(...)
		_state = 119
	end,
	[126] = function(...)
		_state = 85
	end,
	[127] = function(...)
		P1["D_1"] = w5 + 0
		P1["M_1"] = w4 + 0
		P1["G_1"] = w3 - P1["D_1"]
		_state = 128
	end,
	[128] = function(...)
		P1["G_1"] = P1["G_1"] + P1["D_1"]
		if P1["D_1"] <= 0 then
			_state = 129
		else
			_state = 130
		end
	end,
	[129] = function(...)
		if P1["G_1"] >= P1["M_1"] then
			_state = 131
		else
			_state = 132
		end
	end,
	[130] = function(...)
		if P1["G_1"] <= P1["M_1"] then
			_state = 135
		else
			_state = 136
		end
	end,
	[131] = function(...)
		w3 = P1["G_1"]
		_state = 133
	end,
	[132] = function(...)
		_state = 134
	end,
	[133] = function(...)
		w4 = cap_d0_2.CoconutsDick
		_state = 138
	end,
	[134] = function(...)
		P1["G_1"] = P1["G_0"]
		P1["M_1"] = P1["M_0"]
		P1["D_1"] = P1["D_0"]
		P1["t_1"] = P1["t_0"]
		_state = 137
	end,
	[135] = function(...)
		w3 = P1["G_1"]
		_state = 133
	end,
	[136] = function(...)
		_state = 134
	end,
	[137] = function(...)
		w1 = 151
		_state = 139
	end,
	[138] = function(...)
		w15 = w4[w3]
		_state = 140
	end,
	[139] = function(...)
		_state = 141
	end,
	[140] = function(...)
		w4 = not w15
		_state = 142
	end,
	[141] = function(...)
		_state = 113
	end,
	[142] = function(...)
		if w15 then
			_state = 143
		else
			_state = 144
		end
	end,
	[143] = function(...)
		_state = 145
	end,
	[144] = function(...)
		_state = 146
	end,
	[145] = function(...)
		w5 = w15.Parent
		_state = 151
	end,
	[146] = function(...)
		if w4 then
			_state = 147
		else
			_state = 148
		end
	end,
	[147] = function(...)
		_state = 149
	end,
	[148] = function(...)
		_state = 150
	end,
	[149] = function(...)
		w4 = table.remove
		_state = 156
	end,
	[150] = function(...)
		if w15 then
			_state = 152
		else
			_state = 153
		end
	end,
	[151] = function(...)
		w4 = not w5
		_state = 157
	end,
	[152] = function(...)
		_state = 154
	end,
	[153] = function(...)
		_state = 155
	end,
	[154] = function(...)
		w5 = w15
		w4 = w15.WaitForChild
		w800003 = w15
		_state = 164
	end,
	[155] = function(...)
		w4 = w15
		_state = 158
	end,
	[156] = function(...)
		w5 = cap_d0_2.CoconutsDick
		_state = 159
	end,
	[157] = function(...)
		if w4 then
			_state = 160
		else
			_state = 161
		end
	end,
	[158] = function(...)
		_state = 162
	end,
	[159] = function(...)
		T1["131_137_1"] = table.pack(w4(w5, w3))
		_state = 163
	end,
	[160] = function(...)
		_state = 149
	end,
	[161] = function(...)
		_state = 150
	end,
	[162] = function(...)
		w5 = w15
		_state = 165
	end,
	[163] = function(...)
		P1["G_1"] = P1["G_1"] + P1["D_1"]
		if P1["D_1"] <= 0 then
			_state = 166
		else
			_state = 167
		end
	end,
	[164] = function(...)
		w6 = "SoundPart"
		w7 = 2
		_state = 172
	end,
	[165] = function(...)
		_state = 173
	end,
	[166] = function(...)
		if P1["G_1"] >= P1["M_1"] then
			_state = 168
		else
			_state = 169
		end
	end,
	[167] = function(...)
		if P1["G_1"] <= P1["M_1"] then
			_state = 170
		else
			_state = 171
		end
	end,
	[168] = function(...)
		w3 = P1["G_1"]
		_state = 133
	end,
	[169] = function(...)
		_state = 134
	end,
	[170] = function(...)
		w3 = P1["G_1"]
		_state = 133
	end,
	[171] = function(...)
		_state = 134
	end,
	[172] = function(...)
		T1["204_143_1"] = table.pack(w4(w5, w6, w7))
		w4 = T1["204_143_1"][1]
		w800003 = 3
		_state = 174
	end,
	[173] = function(...)
		w6 = w5
		_state = 175
	end,
	[174] = function(...)
		_state = 176
	end,
	[175] = function(...)
		if w4 then
			_state = 177
		else
			_state = 178
		end
	end,
	[176] = function(...)
		w6 = w15
		w5 = w15.WaitForChild
		w800003 = w15
		_state = 181
	end,
	[177] = function(...)
		_state = 179
	end,
	[178] = function(...)
		_state = 180
	end,
	[179] = function(...)
		w8 = w4
		w7 = w4.FindFirstChild
		w800003 = w4
		_state = 195
	end,
	[180] = function(...)
		w7 = w4
		_state = 182
	end,
	[181] = function(...)
		w7 = "HoldPart"
		w8 = 2
		_state = 183
	end,
	[182] = function(...)
		if w15 then
			_state = 184
		else
			_state = 185
		end
	end,
	[183] = function(...)
		T1["158_151_1"] = table.pack(w5(w6, w7, w8))
		w5 = T1["158_151_1"][1]
		w800003 = 3
		_state = 188
	end,
	[184] = function(...)
		_state = 186
	end,
	[185] = function(...)
		_state = 187
	end,
	[186] = function(...)
		w8 = w4
		_state = 196
	end,
	[187] = function(...)
		w8 = w15
		_state = 189
	end,
	[188] = function(...)
		if w5 then
			_state = 190
		else
			_state = 191
		end
	end,
	[189] = function(...)
		_state = 193
	end,
	[190] = function(...)
		_state = 192
	end,
	[191] = function(...)
		_state = 173
	end,
	[192] = function(...)
		w7 = w5
		w6 = w5.WaitForChild
		w800003 = w5
		_state = 194
	end,
	[193] = function(...)
		w5 = w8
		_state = 197
	end,
	[194] = function(...)
		w8 = "RigidConstraint"
		w9 = 2
		_state = 198
	end,
	[195] = function(...)
		w9 = "PartOwner"
		_state = 199
	end,
	[196] = function(...)
		if w8 then
			_state = 200
		else
			_state = 201
		end
	end,
	[197] = function(...)
		_state = 203
	end,
	[198] = function(...)
		T1["69_163_1"] = table.pack(w6(w7, w8, w9))
		w6 = T1["69_163_1"][1]
		w800003 = 3
		_state = 204
	end,
	[199] = function(...)
		T1["83_164_1"] = table.pack(w7(w8, w9))
		w7 = T1["83_164_1"][1]
		w800003 = 2
		_state = 205
	end,
	[200] = function(...)
		_state = 202
	end,
	[201] = function(...)
		_state = 193
	end,
	[202] = function(...)
		if w5 then
			_state = 210
		else
			_state = 211
		end
	end,
	[203] = function(...)
		_state = 128
	end,
	[204] = function(...)
		if w4 then
			_state = 206
		else
			_state = 207
		end
	end,
	[205] = function(...)
		if w15 then
			_state = 208
		else
			_state = 209
		end
	end,
	[206] = function(...)
		_state = 179
	end,
	[207] = function(...)
		_state = 180
	end,
	[208] = function(...)
		_state = 186
	end,
	[209] = function(...)
		_state = 187
	end,
	[210] = function(...)
		_state = 212
	end,
	[211] = function(...)
		_state = 203
	end,
	[212] = function(...)
		w5 = w6
		_state = 213
	end,
	[213] = function(...)
		if w5 then
			_state = 214
		else
			_state = 215
		end
	end,
	[214] = function(...)
		_state = 216
	end,
	[215] = function(...)
		_state = 128
	end,
	[216] = function(...)
		if w7 then
			_state = 217
		else
			_state = 218
		end
	end,
	[217] = function(...)
		_state = 219
	end,
	[218] = function(...)
		_state = 220
	end,
	[219] = function(...)
		w5 = w7.Value
		_state = 225
	end,
	[220] = function(...)
		if w7 then
			_state = 221
		else
			_state = 222
		end
	end,
	[221] = function(...)
		_state = 223
	end,
	[222] = function(...)
		_state = 224
	end,
	[223] = function(...)
		_state = 234
	end,
	[224] = function(...)
		w3 = cap_d0_4.SNO
		_state = 226
	end,
	[225] = function(...)
		w8 = cap_d0_5.Name
		_state = 227
	end,
	[226] = function(...)
		T1["215_176_1"] = table.pack(w3(w4))
		_state = 228
	end,
	[227] = function(...)
		if w5 ~= w8 then
			_state = 229
		else
			_state = 230
		end
	end,
	[228] = function(...)
		w1 = 184
		_state = 232
	end,
	[229] = function(...)
		_state = 220
	end,
	[230] = function(...)
		_state = 231
	end,
	[231] = function(...)
		_state = 233
	end,
	[232] = function(...)
		_state = 235
	end,
	[233] = function(...)
		w1 = 132
		_state = 236
	end,
	[234] = function(...)
		w3 = w7.Value
		_state = 237
	end,
	[235] = function(...)
		_state = 238
	end,
	[236] = function(...)
		_state = 239
	end,
	[237] = function(...)
		w5 = cap_d0_5.Name
		_state = 240
	end,
	[238] = function(...)
		w3 = w6.Attachment1
		_state = 241
	end,
	[239] = function(...)
		_state = 242
	end,
	[240] = function(...)
		if w3 ~= w5 then
			_state = 243
		else
			_state = 244
		end
	end,
	[241] = function(...)
		if w3 then
			_state = 247
		else
			_state = 248
		end
	end,
	[242] = function(...)
		if w3 <= 2 then
			_state = 251
		else
			_state = 252
		end
	end,
	[243] = function(...)
		_state = 245
	end,
	[244] = function(...)
		_state = 246
	end,
	[245] = function(...)
		w3 = cap_d0_4.SNO
		_state = 256
	end,
	[246] = function(...)
		_state = 255
	end,
	[247] = function(...)
		_state = 249
	end,
	[248] = function(...)
		_state = 250
	end,
	[249] = function(...)
		w3 = cap_d0_4.DestroyToy
		_state = 258
	end,
	[250] = function(...)
		w4 = w15
		w3 = w15.GetChildren
		w800003 = w15
		_state = 257
	end,
	[251] = function(...)
		_state = 253
	end,
	[252] = function(...)
		_state = 254
	end,
	[253] = function(...)
		_state = 260
	end,
	[254] = function(...)
		w8 = cap_d0_3.Root
		_state = 259
	end,
	[255] = function(...)
		w1 = 224
		_state = 261
	end,
	[256] = function(...)
		T1["49_199_1"] = table.pack(w3(w4))
		_state = 262
	end,
	[257] = function(...)
		T1["245_200_1"] = table.pack(w3(w4))
		w3 = T1["245_200_1"][1]
		w4 = T1["245_200_1"][2]
		w5 = T1["245_200_1"][3]
		w800003 = 1
		_state = 263
	end,
	[258] = function(...)
		T1["63_201_1"] = table.pack(w3(w15))
		_state = 264
	end,
	[259] = function(...)
		w8 = w8.CFrame
		_state = 265
	end,
	[260] = function(...)
		w1 = 134
		_state = 266
	end,
	[261] = function(...)
		_state = 267
	end,
	[262] = function(...)
		w1 = 184
		_state = 268
	end,
	[263] = function(...)
		w800003 = 406891499
		_state = 269
	end,
	[264] = function(...)
		w1 = 243
		_state = 270
	end,
	[265] = function(...)
		w9 = w13[3]
		_state = 271
	end,
	[266] = function(...)
		_state = 272
	end,
	[267] = function(...)
		_state = 273
	end,
	[268] = function(...)
		_state = 235
	end,
	[269] = function(...)
		P1["t_2"] = 2
		P1["G_2"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w3, w4, w5)
		w800003 = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w3, w4, w5)
		_state = 274
	end,
	[270] = function(...)
		_state = 275
	end,
	[271] = function(...)
		w8 *= w9
		_state = 276
	end,
	[272] = function(...)
		_state = 277
	end,
	[273] = function(...)
		w1 = 184
		_state = 278
	end,
	[274] = function(...)
		w800003 = 474491171
		_state = 279
	end,
	[275] = function(...)
		_state = 250
	end,
	[276] = function(...)
		w9 = CFrame.new
		_state = 280
	end,
	[277] = function(...)
		w8 = cap_d0_3.Root
		_state = 281
	end,
	[278] = function(...)
		_state = 235
	end,
	[279] = function(...)
		w800003 = 18526661
		_state = 282
	end,
	[280] = function(...)
		w1 = 217
		_state = 283
	end,
	[281] = function(...)
		w8 = w8.CFrame
		_state = 284
	end,
	[282] = function(...)
		T1["125_225_1"] = table.pack(P1["G_2"]())
		if T1["125_225_1"][1] then
			_state = 285
		else
			_state = 286
		end
	end,
	[283] = function(...)
		_state = 289
	end,
	[284] = function(...)
		w9 = w13[w3]
		_state = 290
	end,
	[285] = function(...)
		w4 = T1["125_225_1"][2]
		w5 = T1["125_225_1"][3]
		w800003 = T1["125_225_1"][1]
		_state = 287
	end,
	[286] = function(...)
		w800003 = T1["125_225_1"][1]
		_state = 288
	end,
	[287] = function(...)
		w8 = w5
		w7 = w5.IsA
		w800003 = w5
		_state = 292
	end,
	[288] = function(...)
		P1["G_2"] = P1["G_1"]
		P1["M_2"] = P1["M_1"]
		P1["D_2"] = P1["D_1"]
		P1["t_2"] = P1["t_1"]
		_state = 291
	end,
	[289] = function(...)
		_state = 293
	end,
	[290] = function(...)
		w8 *= w9
		_state = 294
	end,
	[291] = function(...)
		P1["G_1"] = P1["G_1"] + P1["D_1"]
		if P1["D_1"] <= 0 then
			_state = 295
		else
			_state = 296
		end
	end,
	[292] = function(...)
		w9 = "BasePart"
		_state = 301
	end,
	[293] = function(...)
		w10 = cap_d0_3.Root
		_state = 302
	end,
	[294] = function(...)
		w9 = CFrame.new
		_state = 303
	end,
	[295] = function(...)
		if P1["G_1"] >= P1["M_1"] then
			_state = 297
		else
			_state = 298
		end
	end,
	[296] = function(...)
		if P1["G_1"] <= P1["M_1"] then
			_state = 299
		else
			_state = 300
		end
	end,
	[297] = function(...)
		w3 = P1["G_1"]
		_state = 133
	end,
	[298] = function(...)
		_state = 134
	end,
	[299] = function(...)
		w3 = P1["G_1"]
		_state = 133
	end,
	[300] = function(...)
		_state = 134
	end,
	[301] = function(...)
		T1["116_236_1"] = table.pack(w7(w8, w9))
		w7 = T1["116_236_1"][1]
		w800003 = 2
		_state = 304
	end,
	[302] = function(...)
		w10 = w10.Velocity
		_state = 305
	end,
	[303] = function(...)
		w1 = 226
		_state = 306
	end,
	[304] = function(...)
		if w7 then
			_state = 307
		else
			_state = 308
		end
	end,
	[305] = function(...)
		w10 /= 100
		_state = 311
	end,
	[306] = function(...)
		_state = 312
	end,
	[307] = function(...)
		_state = 309
	end,
	[308] = function(...)
		_state = 310
	end,
	[309] = function(...)
		w7 = w5.CanCollide
		_state = 317
	end,
	[310] = function(...)
		if w7 then
			_state = 313
		else
			_state = 314
		end
	end,
	[311] = function(...)
		T1["221_244_1"] = table.pack(w9(w10))
		w9 = T1["221_244_1"][1]
		_state = 318
	end,
	[312] = function(...)
		_state = 319
	end,
	[313] = function(...)
		_state = 315
	end,
	[314] = function(...)
		_state = 316
	end,
	[315] = function(...)
		w5.CanCollide = false
		_state = 328
	end,
	[316] = function(...)
		w8 = w5
		w7 = w5.IsA
		w800003 = w5
		_state = 320
	end,
	[317] = function(...)
		if w7 then
			_state = 321
		else
			_state = 322
		end
	end,
	[318] = function(...)
		w17 = w8 * w9
		_state = 324
	end,
	[319] = function(...)
		w10 = cap_d0_3.Root
		_state = 325
	end,
	[320] = function(...)
		w9 = "BasePart"
		_state = 326
	end,
	[321] = function(...)
		_state = 310
	end,
	[322] = function(...)
		_state = 323
	end,
	[323] = function(...)
		w7 = w5.CanQuery
		_state = 327
	end,
	[324] = function(...)
		w1 = 72
		_state = 329
	end,
	[325] = function(...)
		w10 = w10.Velocity
		_state = 330
	end,
	[326] = function(...)
		T1["103_255_1"] = table.pack(w7(w8, w9))
		w7 = T1["103_255_1"][1]
		w800003 = 2
		_state = 331
	end,
	[327] = function(...)
		if w7 then
			_state = 332
		else
			_state = 333
		end
	end,
	[328] = function(...)
		w5.CanQuery = false
		_state = 334
	end,
	[329] = function(...)
		_state = 335
	end,
	[330] = function(...)
		w10 /= 100
		_state = 336
	end,
	[331] = function(...)
		if w7 then
			_state = 337
		else
			_state = 338
		end
	end,
	[332] = function(...)
		_state = 315
	end,
	[333] = function(...)
		_state = 316
	end,
	[334] = function(...)
		T1["120_261_1"] = table.pack(P1["G_2"]())
		if T1["120_261_1"][1] then
			_state = 340
		else
			_state = 341
		end
	end,
	[335] = function(...)
		_state = 342
	end,
	[336] = function(...)
		T1["230_263_1"] = table.pack(w9(w10))
		w9 = T1["230_263_1"][1]
		_state = 343
	end,
	[337] = function(...)
		_state = 339
	end,
	[338] = function(...)
		_state = 274
	end,
	[339] = function(...)
		w6 = w5.Transparency
		_state = 344
	end,
	[340] = function(...)
		w4 = T1["120_261_1"][2]
		w5 = T1["120_261_1"][3]
		w800003 = T1["120_261_1"][1]
		_state = 287
	end,
	[341] = function(...)
		w800003 = T1["120_261_1"][1]
		_state = 288
	end,
	[342] = function(...)
		w8 = CFrame.new
		_state = 345
	end,
	[343] = function(...)
		w8 *= w9
		_state = 346
	end,
	[344] = function(...)
		w800003 = 239898329
		_state = 347
	end,
	[345] = function(...)
		w9 = w13[3]
		_state = 348
	end,
	[346] = function(...)
		w4.CFrame = w8
		_state = 349
	end,
	[347] = function(...)
		w800003 = 492626474
		_state = 350
	end,
	[348] = function(...)
		w9 = w9.Z
		_state = 351
	end,
	[349] = function(...)
		w800003 = 240073523
		_state = 352
	end,
	[350] = function(...)
		if w6 ~= 1 then
			_state = 353
		else
			_state = 354
		end
	end,
	[351] = function(...)
		w3 += 0.2
		_state = 357
	end,
	[352] = function(...)
		w1 = 70
		_state = 358
	end,
	[353] = function(...)
		_state = 355
	end,
	[354] = function(...)
		_state = 356
	end,
	[355] = function(...)
		w5.Transparency = 0
		_state = 360
	end,
	[356] = function(...)
		_state = 359
	end,
	[357] = function(...)
		w11 = w9 - w3
		_state = 361
	end,
	[358] = function(...)
		_state = 362
	end,
	[359] = function(...)
		w1 = 109
		_state = 363
	end,
	[360] = function(...)
		T1["112_281_1"] = table.pack(P1["G_2"]())
		if T1["112_281_1"][1] then
			_state = 364
		else
			_state = 365
		end
	end,
	[361] = function(...)
		w800003 = 395982168
		_state = 366
	end,
	[362] = function(...)
		_state = 367
	end,
	[363] = function(...)
		_state = 368
	end,
	[364] = function(...)
		w4 = T1["112_281_1"][2]
		w5 = T1["112_281_1"][3]
		w800003 = T1["112_281_1"][1]
		_state = 287
	end,
	[365] = function(...)
		w800003 = T1["112_281_1"][1]
		_state = 288
	end,
	[366] = function(...)
		w1 = 51
		_state = 369
	end,
	[367] = function(...)
		w1 = 84
		_state = 370
	end,
	[368] = function(...)
		_state = 371
	end,
	[369] = function(...)
		_state = 372
	end,
	[370] = function(...)
		_state = 373
	end,
	[371] = function(...)
		T1["110_290_1"] = table.pack(P1["G_2"]())
		if T1["110_290_1"][1] then
			_state = 374
		else
			_state = 375
		end
	end,
	[372] = function(...)
		_state = 376
	end,
	[373] = function(...)
		_state = 377
	end,
	[374] = function(...)
		w4 = T1["110_290_1"][2]
		w5 = T1["110_290_1"][3]
		w800003 = T1["110_290_1"][1]
		_state = 287
	end,
	[375] = function(...)
		w800003 = T1["110_290_1"][1]
		_state = 288
	end,
	[376] = function(...)
		w9 = 0
		w10 = 0
		_state = 378
	end,
	[377] = function(...)
		w4.Velocity = Vector3.zero
		_state = 379
	end,
	[378] = function(...)
		T1["53_295_1"] = table.pack(w8(w9, w10, w11))
		w8 = T1["53_295_1"][1]
		w800003 = 3
		_state = 380
	end,
	[379] = function(...)
		_state = 223
	end,
	[380] = function(...)
		w3 = w17 * w8
		_state = 381
	end,
	[381] = function(...)
		w4.CFrame = w3
		_state = 382
	end,
	[382] = function(...)
		w1 = 84
		_state = 383
	end,
	[383] = function(...)
		_state = 373
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v133, v129, v130, v134, v125)
v132 = 28627
v37.Callback = R[5][1]
T["28629_2468_1"] = table.pack(v35(v36, v37))
v35 = T["28629_2468_1"][1]
v800001 = 2
v2 = v127.Elm  -- [wired] alias dropped by the lift
v2.CocodickToggle = v35
v2 = v127.Elm
v4 = v2.CocodickToggle
R[3][1] = v4
v2 = v4.CreateSlider
v800001 = v4
v4 = {}
v4.Name = "Length"
v4.Min = 1
v4.Max = 100
v132 = 28333
v4.Increment = 1
R[12][1] = v129.CocoLength
v4.Default = R[12][1]
v4.Flag = "CocoLengthSlider"
R[12][1] = (function(cap_d0_1)
return function(...)
local w34
local T1, P1 = {}, {}
w34 = ...
cap_d0_1.CocoLength = w34
return
end
end)(v129)
v4.Callback = R[12][1]
T["28340_2504_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Elm
v4 = v127.Sect
v4 = v4.LocalPlayerToysSection
v36 = v4
v35 = v4.CreateToggle
v800001 = v4
v37 = {}
v37.Name = "Boombox"
v37.Flag = "BoomboxToggle"
R[5][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w5, w6, w7, w8, w9, w10, w11, w12
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w12 = ...
		_state = 2
	end,
	[2] = function(...)
		cap_d0_1.BoomboxEn = w12
		_state = 3
	end,
	[3] = function(...)
		_state = 4
	end,
	[4] = function(...)
		_state = 5
	end,
	[5] = function(...)
		w5 = cap_d0_1.BoomboxEn
		_state = 6
	end,
	[6] = function(...)
		if w5 then
			_state = 7
		else
			_state = 8
		end
	end,
	[7] = function(...)
		_state = 9
	end,
	[8] = function(...)
		_state = 10
	end,
	[9] = function(...)
		w5 = task.wait
		_state = 12
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		return table.pack()
	end,
	[12] = function(...)
		T1["39_9_1"] = table.pack(w5(0.1))
		_state = 13
	end,
	[13] = function(...)
		w5 = cap_d0_2.CheckPlotInventory
		_state = 14
	end,
	[14] = function(...)
		T1["41_11_1"] = table.pack(w5("BoomboxBack"))
		w5 = T1["41_11_1"][1]
		_state = 15
	end,
	[15] = function(...)
		_state = 16
	end,
	[16] = function(...)
		if w5 then
			_state = 17
		else
			_state = 18
		end
	end,
	[17] = function(...)
		_state = 5
	end,
	[18] = function(...)
		_state = 19
	end,
	[19] = function(...)
		w5 = cap_d0_3.MyToys
		_state = 20
	end,
	[20] = function(...)
		w11 = w5
		w10 = w5.FindFirstChild
		_state = 21
	end,
	[21] = function(...)
		w12 = "BoomboxBack"
		_state = 22
	end,
	[22] = function(...)
		T1["29_17_1"] = table.pack(w10(w11, w12))
		w10 = T1["29_17_1"][1]
		_state = 23
	end,
	[23] = function(...)
		if w10 then
			_state = 24
		else
			_state = 25
		end
	end,
	[24] = function(...)
		_state = 5
	end,
	[25] = function(...)
		_state = 26
	end,
	[26] = function(...)
		w5 = cap_d0_3.Root
		_state = 27
	end,
	[27] = function(...)
		if w5 then
			_state = 28
		else
			_state = 29
		end
	end,
	[28] = function(...)
		_state = 30
	end,
	[29] = function(...)
		_state = 5
	end,
	[30] = function(...)
		w5 = cap_d0_3.Hum
		_state = 31
	end,
	[31] = function(...)
		if w5 then
			_state = 32
		else
			_state = 33
		end
	end,
	[32] = function(...)
		_state = 34
	end,
	[33] = function(...)
		_state = 5
	end,
	[34] = function(...)
		w5 = cap_d0_3.Hum
		_state = 35
	end,
	[35] = function(...)
		w5 = w5.Health
		_state = 36
	end,
	[36] = function(...)
		if w5 ~= 0 then
			_state = 37
		else
			_state = 38
		end
	end,
	[37] = function(...)
		_state = 39
	end,
	[38] = function(...)
		_state = 40
	end,
	[39] = function(...)
		w10 = cap_d0_2.SpawnToy
		_state = 42
	end,
	[40] = function(...)
		w9 = 30
		_state = 41
	end,
	[41] = function(...)
		_state = 43
	end,
	[42] = function(...)
		w5 = cap_d0_3.Root
		_state = 44
	end,
	[43] = function(...)
		_state = 45
	end,
	[44] = function(...)
		w11 = w5.CFrame
		_state = 46
	end,
	[45] = function(...)
		w9 = 43
		_state = 47
	end,
	[46] = function(...)
		w5 = CFrame.new
		_state = 48
	end,
	[47] = function(...)
		_state = 49
	end,
	[48] = function(...)
		w6 = -5
		w7 = 0
		_state = 50
	end,
	[49] = function(...)
		_state = 5
	end,
	[50] = function(...)
		w8 = 10
		_state = 51
	end,
	[51] = function(...)
		T1["16_38_1"] = table.pack(w5(w6, w7, w8))
		w5 = T1["16_38_1"][1]
		_state = 52
	end,
	[52] = function(...)
		w5 = w11 * w5
		_state = 53
	end,
	[53] = function(...)
		T1["18_40_1"] = table.pack(w10("Boombox", w5))
		_state = 54
	end,
	[54] = function(...)
		_state = 55
	end,
	[55] = function(...)
		w9 = 21
		_state = 56
	end,
	[56] = function(...)
		_state = 57
	end,
	[57] = function(...)
		_state = 58
	end,
	[58] = function(...)
		w9 = 43
		_state = 59
	end,
	[59] = function(...)
		_state = 49
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v133, v134, v130)
v132 = 28802
v37.Callback = R[5][1]
T["28804_2530_1"] = table.pack(v35(v36, v37))
v35 = T["28804_2530_1"][1]
v800001 = 2
v2 = v127.Elm  -- [wired] alias dropped by the lift
v2.BoomboxToggle = v35
v2 = v127.Elm
v4 = v2.BoomboxToggle
R[3][1] = v4
v2 = v4.CreateToggle
v800001 = v4
v4 = {}
v132 = 27756
v4.Name = "Turn Off"
v4.Flag = "TurnOffBoomboxFlag"
R[12][1] = (function(cap_d0_1)
return function(...)
local w22
local T1, P1 = {}, {}
w22 = ...
cap_d0_1.TurnOffBoomboxEn = w22
return
end
end)(v133)
v4.Callback = R[12][1]
T["27761_2556_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v132 = 27506
v4 = v2.LocalPlayerToysSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["27509_2570_1"] = table.pack(v2(R[3][1]))
v2 = v127.Sect
v4 = v2.LocalPlayerToysSection
v132 = 27921
R[3][1] = v4
v2 = v4.CreateToggle
v800001 = v4
v4 = {}
v4.Name = "Basketball Aim"
v4.Flag = "BasketballAimToggle"
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5)
return function(...)
local w1, w2, w3, w4, w37
local T1, P1 = {}, {}
w37 = ...
cap_d0_1.BasketballSilentAimEn = w37
w1 = cap_d0_1.BasketballSilentAimEn
if w1 then
	w1 = cap_d0_2.AddConnection
	w3 = workspace.ChildAdded
	w4 = function(...)
	local u2, u3, u9, u14, u15, u16, u17, u18, u19, u20, u800001, u810001
	local R2 = { [1] = {} }
	local T2, P2 = {}, {}
	local _state = 1
	local _varargs = table.pack(...)
	local _handlers = {
		[1] = function(...)
			u14 = ...
			u800001 = 14
			_state = 2
		end,
		[2] = function(...)
			R2[1][1] = u14.Name
			_state = 3
		end,
		[3] = function(...)
			if R2[1][1] ~= "GrabParts" then
				_state = 4
			else
				_state = 5
			end
		end,
		[4] = function(...)
			_state = 6
		end,
		[5] = function(...)
			_state = 7
		end,
		[6] = function(...)
			_state = 9
		end,
		[7] = function(...)
			_state = 8
		end,
		[8] = function(...)
			u2 = 4
			_state = 10
		end,
		[9] = function(...)
			return table.pack()
		end,
		[10] = function(...)
			_state = 11
		end,
		[11] = function(...)
			_state = 12
		end,
		[12] = function(...)
			R2[1][1] = cap_d0_1.BasketballSilentAimEn
			_state = 13
		end,
		[13] = function(...)
			u800001 = 26906564
			_state = 14
		end,
		[14] = function(...)
			u800001 = 379774504
			_state = 15
		end,
		[15] = function(...)
			if R2[1][1] then
				_state = 16
			else
				_state = 17
			end
		end,
		[16] = function(...)
			_state = 18
		end,
		[17] = function(...)
			_state = 19
		end,
		[18] = function(...)
			u16 = u14
			u15 = u14.FindFirstChild
			u800001 = u14
			_state = 20
		end,
		[19] = function(...)
			_state = 9
		end,
		[20] = function(...)
			u17 = "GrabPart"
			_state = 21
		end,
		[21] = function(...)
			T2["14_16_1"] = table.pack(u15(u16, u17))
			u15 = T2["14_16_1"][1]
			u800001 = 2
			_state = 22
		end,
		[22] = function(...)
			R2[1][1] = u15
			_state = 23
		end,
		[23] = function(...)
			if R2[1][1] then
				_state = 24
			else
				_state = 25
			end
		end,
		[24] = function(...)
			_state = 26
		end,
		[25] = function(...)
			_state = 27
		end,
		[26] = function(...)
			_state = 29
		end,
		[27] = function(...)
			u800001 = 458266534
			_state = 28
		end,
		[28] = function(...)
			_state = 30
		end,
		[29] = function(...)
			u16 = R2[1][1]
			u15 = R2[1][1].FindFirstChild
			u800001 = R2[1][1]
			_state = 31
		end,
		[30] = function(...)
			_state = 32
		end,
		[31] = function(...)
			u17 = "WeldConstraint"
			_state = 33
		end,
		[32] = function(...)
			u3 = R2[1][1]
			_state = 34
		end,
		[33] = function(...)
			T2["39_26_1"] = table.pack(u15(u16, u17))
			u810001 = u15
			u15 = T2["39_26_1"][1]
			u800001 = u810001
			_state = 35
		end,
		[34] = function(...)
			_state = 36
		end,
		[35] = function(...)
			R2[1][1] = u15
			_state = 37
		end,
		[36] = function(...)
			_state = 38
		end,
		[37] = function(...)
			if R2[1][1] then
				_state = 39
			else
				_state = 40
			end
		end,
		[38] = function(...)
			_state = 42
		end,
		[39] = function(...)
			_state = 41
		end,
		[40] = function(...)
			_state = 32
		end,
		[41] = function(...)
			_state = 43
		end,
		[42] = function(...)
			return table.pack()
		end,
		[43] = function(...)
			R2[1][1] = R2[1][1].Part1
			_state = 44
		end,
		[44] = function(...)
			u3 = R2[1][1]
			_state = 45
		end,
		[45] = function(...)
			u800001 = 146868670
			_state = 46
		end,
		[46] = function(...)
			if u3 then
				_state = 47
			else
				_state = 48
			end
		end,
		[47] = function(...)
			_state = 49
		end,
		[48] = function(...)
			_state = 50
		end,
		[49] = function(...)
			R2[1][1] = u9
			_state = 51
		end,
		[50] = function(...)
			_state = 38
		end,
		[51] = function(...)
			u16 = u14
			u15 = u14.GetPropertyChangedSignal
			u800001 = u14
			_state = 52
		end,
		[52] = function(...)
			u17 = "Parent"
			_state = 53
		end,
		[53] = function(...)
			T2["20_42_1"] = table.pack(u15(u16, u17))
			u810001 = u15
			u15 = T2["20_42_1"][1]
			u800001 = u810001
			_state = 54
		end,
		[54] = function(...)
			u19 = u15
			u18 = u15.Connect
			u800001 = u15
			_state = 55
		end,
		[55] = function(...)
			_state = 56
		end,
		[56] = function(...)
			u2 = 26
			_state = 57
		end,
		[57] = function(...)
			_state = 58
		end,
		[58] = function(...)
			_state = 59
		end,
		[59] = function(...)
			u20 = (function(cap_d2_1, cap_d2_6, cap_d2_7)
			return function(...)
			local s2, s800001, s800002
			local T3, P3 = {}, {}
			local _state = 1
			local _varargs = table.pack(...)
			local _handlers = {
				[1] = function(...)
					s2 = 4288587932
					_state = 2
				end,
				[2] = function(...)
					_state = 3
				end,
				[3] = function(...)
					s2 = 391018580
					_state = 4
				end,
				[4] = function(...)
					s800001 = s2
					_state = 5
				end,
				[5] = function(...)
					s800002 = 390997356
					_state = 5
				end,
			}
			while true do
				local _f = _handlers[_state]
				if not _f then
					warn("[deobf] unreachable _state " .. tostring(_state))
					return
				end
				local _r = _f(table.unpack(_varargs, 1, _varargs.n))
				if _r then
					return table.unpack(_r, 1, _r.n)
				end
			end
			end
			end)(u14, u3, R2[1])
			_state = 60
		end,
		[60] = function(...)
			T2["28_49_1"] = table.pack(u18(u19, u20))
			u810001 = u18
			u18 = T2["28_49_1"][1]
			u800001 = u810001
			_state = 61
		end,
		[61] = function(...)
			R2[1][1] = u18
			_state = 62
		end,
		[62] = function(...)
			R2[1] = {R2[1][1]}
			_state = 63
		end,
		[63] = function(...)
			_state = 38
		end,
	}
	while true do
		local _f = _handlers[_state]
		if not _f then
			warn("[deobf] unreachable _state " .. tostring(_state))
			return
		end
		local _r = _f(table.unpack(_varargs, 1, _varargs.n))
		if _r then
			return table.unpack(_r, 1, _r.n)
		end
	end
	end
	w2 = "BasketballAimConn"
	T1["5_16_1"] = table.pack(w1(w2, w3, w4))
	return
else
	w1 = cap_d0_2.RemoveConnection
	T1["14_10_1"] = table.pack(w1("BasketballAimConn"))
	return
end
end
end)(v133, v134, v124, v128, v130)
v4.Callback = R[12][1]
v132 = 27478
T["27479_2600_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v127.Tabs
v4 = v4.MiscToysTab
v36 = v4
v35 = v4.CreateSection
v800001 = v4
v132 = 27453
v37 = {}
v37.Name = "Map"
v37.Side = "Left"
T["27457_2624_1"] = table.pack(v35(v36, v37))
v35 = T["27457_2624_1"][1]
v800001 = 2
v2.MapToysSection = v35
v132 = 28697
v2 = v127.Sect
v4 = v2.MapToysSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["28701_2640_1"] = table.pack(v2(R[3][1]))
v133.InstaDeleteToysEn = true
v132 = 28467
v133.MaxSpeedClearToysEn = false
v2 = v127.Sect
v4 = v2.MapToysSection
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v132 = 28536
v4.Name = "Clear Toys"
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6, cap_d0_7)
return function(...)
local w2, w4, w5, w6, w17, w34, w35, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w4 = 1327399343
		_state = 2
	end,
	[2] = function(...)
		w800001 = w4
		_state = 3
	end,
	[3] = function(...)
		w4 = 1056440530
		_state = 4
	end,
	[4] = function(...)
		w34 = 21
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		w800002 = w4
		_state = 8
	end,
	[8] = function(...)
		w2 = 123525482
		_state = 9
	end,
	[9] = function(...)
		w35 = w2
		_state = 10
	end,
	[10] = function(...)
		w4 = cap_d0_1.GetAllToys
		_state = 11
	end,
	[11] = function(...)
		T1["26_10_1"] = table.pack(w4(false))
		w4 = T1["26_10_1"][1]
		_state = 12
	end,
	[12] = function(...)
		w34 = 9
		_state = 13
	end,
	[13] = function(...)
		_state = 14
	end,
	[14] = function(...)
		_state = 15
	end,
	[15] = function(...)
		w5 = w800001
		_state = 16
	end,
	[16] = function(...)
		w6 = w800002
		_state = 17
	end,
	[17] = function(...)
		w5 = 1910931837
		_state = 18
	end,
	[18] = function(...)
		_state = 19
	end,
	[19] = function(...)
		w800002 = w5
		_state = 20
	end,
	[20] = function(...)
		w17 = {}
		_state = 21
	end,
	[21] = function(...)
		w5 = cap_d0_2.Char
		_state = 22
	end,
	[22] = function(...)
		if w5 then
			_state = 23
		else
			_state = 24
		end
	end,
	[23] = function(...)
		_state = 25
	end,
	[24] = function(...)
		_state = 26
	end,
	[25] = function(...)
		w800003 = 238182639
		_state = 27
	end,
	[26] = function(...)
		return table.pack()
	end,
	[27] = function(...)
		w800003 = 507481037
		_state = 28
	end,
	[28] = function(...)
		if w4 then
			_state = 29
		else
			_state = 30
		end
	end,
	[29] = function(...)
		_state = 31
	end,
	[30] = function(...)
		_state = 32
	end,
	[31] = function(...)
		w800003 = 1910982368
		_state = 31
	end,
	[32] = function(...)
		w800003 = 1910982368
		_state = 32
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v134, v130, v125, v124, v129, v133, v131)
v4.Callback = R[12][1]
T["28540_2672_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v127.Tabs
v4 = v4.MiscToysTab
v36 = v4
v35 = v4.CreateSection
v800001 = v4
v37 = {}
v37.Name = "Printer"
v37.Side = "Right"
T["28548_2688_1"] = table.pack(v35(v36, v37))
v35 = T["28548_2688_1"][1]
v800001 = 2
v2.PrinterToysSection = v35
v2 = v127.Sect
v4 = v2.PrinterToysSection
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["28553_2698_1"] = table.pack(v2(R[3][1]))
v129.TextToPrint = ""
R[3][1] = {}
v132 = 27339
v19 = {}
v20 = 12
v21 = 13
v22 = 19
v23 = 22
v24 = 26
v25 = 31
v26 = 34
v27 = 35
v132 = 27975
v28 = 36
v29 = 37
v30 = 38
v31 = 39
v32 = 42
v33 = 47
v34 = 50
v35 = 55
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v800001 = 16
R[3][1]["А"] = v19
v19 = {}
v20 = 10
v21 = 11
v132 = 27633
v22 = 12
v23 = 13
v24 = 18
v25 = 26
v26 = 27
v27 = 28
v28 = 29
v29 = 34
v30 = 38
v31 = 42
v132 = 27332
v32 = 46
v33 = 50
v34 = 51
v35 = 52
v36 = 53
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v19[17] = v36
v800001 = 17
R[3][1]["Б"] = v19
v132 = 28528
v19 = {}
v20 = 10
v21 = 11
v22 = 12
v23 = 13
v24 = 18
v25 = 22
v26 = 26
v27 = 27
v28 = 28
v29 = 29
v132 = 28575
v30 = 34
v31 = 38
v32 = 42
v33 = 46
v34 = 50
v35 = 51
v36 = 52
v37 = 53
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v19[17] = v36
v19[18] = v37
v800001 = 18
v132 = 27553
R[3][1]["В"] = v19
v19 = {}
v20 = 10
v21 = 11
v22 = 12
v23 = 13
v24 = 14
v25 = 18
v26 = 26
v27 = 34
v28 = 42
v29 = 50
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v800001 = 10
R[3][1]["Г"] = v19
v19 = {}
v20 = 12
v21 = 13
v22 = 19
v23 = 22
v132 = 27661
v24 = 27
v25 = 30
v26 = 35
v27 = 38
v28 = 42
v29 = 43
v30 = 44
v31 = 45
v32 = 46
v33 = 47
v34 = 50
v35 = 55
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v800001 = 16
R[3][1]["Д"] = v19
v19 = {}
v20 = 10
v21 = 11
v22 = 12
v23 = 13
v24 = 14
v25 = 18
v26 = 26
v27 = 27
v28 = 28
v29 = 29
v30 = 34
v31 = 42
v32 = 50
v33 = 51
v34 = 52
v35 = 53
v36 = 54
v132 = 27641
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v19[17] = v36
v800001 = 17
R[3][1]["Е"] = v19
v19 = {}
v20 = 10
v21 = 12
v22 = 14
v23 = 18
v24 = 20
v25 = 22
v26 = 27
v27 = 28
v28 = 29
v29 = 34
v30 = 36
v31 = 38
v32 = 42
v33 = 44
v34 = 46
v132 = 27608
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v800001 = 15
R[3][1]["Ж"] = v19
v19 = {}
v20 = 10
v21 = 11
v22 = 12
v23 = 13
v24 = 22
v25 = 28
v26 = 29
v27 = 38
v28 = 46
v29 = 50
v132 = 27774
v30 = 51
v31 = 52
v32 = 53
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v800001 = 13
R[3][1]["З"] = v19
v19 = {}
v20 = 10
v21 = 14
v132 = 28376
v22 = 18
v23 = 21
v24 = 22
v25 = 26
v26 = 28
v27 = 30
v28 = 34
v29 = 35
v30 = 38
v31 = 42
v32 = 46
v33 = 50
v34 = 54
v132 = 27286
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v800001 = 15
R[3][1]["И"] = v19
v19 = {}
v20 = 3
v21 = 4
v22 = 5
v23 = 10
v132 = 27906
v24 = 14
v25 = 18
v26 = 21
v27 = 22
v28 = 26
v29 = 28
v30 = 30
v31 = 34
v32 = 35
v33 = 38
v132 = 28770
v34 = 42
v35 = 46
v36 = 50
v37 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v19[17] = v36
v19[18] = v37
v800001 = 18
R[3][1]["Й"] = v19
v19 = {}
v132 = 28095
v20 = 10
v21 = 14
v22 = 18
v23 = 21
v24 = 26
v25 = 28
v26 = 34
v27 = 35
v28 = 36
v29 = 42
v30 = 45
v31 = 50
v32 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v800001 = 13
R[3][1]["К"] = v19
v132 = 28592
v19 = {}
v20 = 12
v21 = 13
v22 = 19
v23 = 22
v24 = 27
v25 = 30
v26 = 35
v27 = 38
v132 = 27985
v28 = 42
v29 = 46
v30 = 50
v31 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v800001 = 12
R[3][1]["Л"] = v19
v19 = {}
v20 = 10
v21 = 11
v22 = 13
v23 = 14
v24 = 18
v25 = 20
v132 = 27948
v26 = 22
v27 = 26
v28 = 28
v29 = 30
v30 = 34
v31 = 38
v32 = 42
v33 = 46
v34 = 50
v35 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v800001 = 16
R[3][1]["М"] = v19
v19 = {}
v132 = 28323
v20 = 10
v21 = 14
v22 = 18
v23 = 22
v24 = 26
v25 = 27
v26 = 28
v27 = 29
v28 = 30
v29 = 34
v30 = 38
v31 = 42
v32 = 46
v33 = 50
v34 = 54
v132 = 27800
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v800001 = 15
R[3][1]["Н"] = v19
v19 = {}
v20 = 11
v21 = 12
v22 = 13
v23 = 18
v132 = 27443
v24 = 22
v25 = 26
v26 = 30
v27 = 34
v28 = 38
v29 = 42
v30 = 46
v31 = 51
v32 = 52
v33 = 53
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v800001 = 14
R[3][1]["О"] = v19
v132 = 28022
v19 = {}
v20 = 10
v21 = 11
v22 = 12
v23 = 13
v24 = 14
v25 = 18
v26 = 22
v27 = 26
v28 = 30
v29 = 34
v132 = 27272
v30 = 38
v31 = 42
v32 = 46
v33 = 50
v34 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v800001 = 15
R[3][1]["П"] = v19
v19 = {}
v20 = 10
v21 = 11
v22 = 12
v23 = 13
v24 = 18
v25 = 22
v26 = 26
v27 = 27
v28 = 28
v29 = 29
v30 = 34
v31 = 42
v132 = 27958
v32 = 50
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v800001 = 13
R[3][1]["Р"] = v19
v19 = {}
v20 = 11
v21 = 12
v22 = 13
v23 = 14
v132 = 28394
v24 = 18
v25 = 26
v26 = 34
v27 = 42
v28 = 51
v29 = 52
v30 = 53
v31 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v800001 = 12
R[3][1]["С"] = v19
v19 = {}
v20 = 10
v21 = 11
v22 = 12
v23 = 13
v24 = 14
v25 = 20
v132 = 28129
v26 = 28
v27 = 36
v28 = 44
v29 = 52
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v800001 = 10
R[3][1]["Т"] = v19
v19 = {}
v20 = 2
v21 = 8
v132 = 27370
v22 = 10
v23 = 11
v24 = 15
v25 = 16
v26 = 19
v27 = 20
v28 = 22
v29 = 23
v30 = 28
v31 = 29
v32 = 37
v33 = 45
v132 = 28474
v34 = 53
v35 = 61
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v800001 = 16
R[3][1]["У"] = v19
v19 = {}
v20 = 12
v21 = 19
v22 = 20
v23 = 21
v24 = 26
v25 = 28
v132 = 27681
v26 = 30
v27 = 34
v28 = 36
v29 = 38
v30 = 43
v31 = 44
v32 = 45
v33 = 52
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v800001 = 14
R[3][1]["Ф"] = v19
v19 = {}
v132 = 28784
v20 = 10
v21 = 14
v22 = 18
v23 = 22
v24 = 27
v25 = 29
v26 = 36
v27 = 43
v28 = 45
v29 = 50
v132 = 28458
v30 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v800001 = 11
R[3][1]["Х"] = v19
v19 = {}
v20 = 11
v21 = 14
v132 = 27730
v22 = 19
v23 = 22
v24 = 27
v25 = 30
v26 = 35
v27 = 38
v28 = 43
v29 = 44
v30 = 45
v31 = 46
v32 = 47
v33 = 55
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v800001 = 14
v132 = 27619
R[3][1]["Ц"] = v19
v19 = {}
v20 = 10
v21 = 14
v22 = 18
v23 = 22
v24 = 26
v25 = 27
v132 = 28239
v26 = 28
v27 = 29
v28 = 30
v29 = 38
v30 = 46
v31 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v800001 = 12
R[3][1]["Ч"] = v19
v49 = {}
v132 = 28031
v50 = 10
v51 = 12
v52 = 14
v53 = 18
v54 = 20
v55 = 22
v56 = 26
v57 = 28
v58 = 30
v59 = 34
v60 = 36
v61 = 38
v132 = 28583
v62 = 42
v63 = 44
v64 = 46
v65 = 50
v66 = 51
v67 = 52
v68 = 53
v69 = 54
v49[1] = v50
v49[2] = v51
v49[3] = v52
v49[4] = v53
v49[5] = v54
v49[6] = v55
v49[7] = v56
v49[8] = v57
v49[9] = v58
v49[10] = v59
v49[11] = v60
v49[12] = v61
v49[13] = v62
v49[14] = v63
v49[15] = v64
v49[16] = v65
v49[17] = v66
v49[18] = v67
v49[19] = v68
v49[20] = v69
v800001 = 20
R[3][1]["Ш"] = v49
v19 = {}
v132 = 27887
v20 = 10
v21 = 12
v22 = 14
v23 = 18
v24 = 20
v25 = 22
v26 = 26
v27 = 28
v28 = 30
v29 = 34
v30 = 36
v31 = 38
v132 = 27938
v32 = 42
v33 = 43
v34 = 44
v35 = 45
v36 = 46
v37 = 54
v38 = 62
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v19[17] = v36
v19[18] = v37
v19[19] = v38
v800001 = 19
R[3][1]["Щ"] = v19
v19 = {}
v20 = 10
v21 = 11
v132 = 27361
v22 = 12
v23 = 20
v24 = 28
v25 = 29
v26 = 30
v27 = 36
v28 = 38
v29 = 44
v30 = 46
v31 = 52
v32 = 53
v33 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v800001 = 14
v132 = 27739
R[3][1]["Ъ"] = v19
v19 = {}
v20 = 10
v21 = 14
v22 = 18
v23 = 22
v24 = 26
v25 = 27
v132 = 28003
v26 = 28
v27 = 30
v28 = 34
v29 = 36
v30 = 38
v31 = 42
v32 = 44
v33 = 46
v34 = 50
v35 = 51
v36 = 52
v37 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v19[17] = v36
v19[18] = v37
v800001 = 18
R[3][1]["Ы"] = v19
v19 = {}
v20 = 10
v21 = 18
v132 = 28350
v22 = 26
v23 = 27
v24 = 28
v25 = 34
v26 = 36
v27 = 42
v28 = 44
v29 = 50
v30 = 51
v31 = 52
v132 = 27307
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v800001 = 12
R[3][1]["Ь"] = v19
v19 = {}
R[5][1] = v117 % 4294967296 - v117 % 4294967296 % 1
R[5][1] = v1 + R[5][1]
v132 = 28599
v1 = R[5][1] % 4294967296 - R[5][1] % 4294967296 % 1
v20 = 11
v21 = 12
v22 = 13
v23 = 22
v24 = 28
v25 = 29
v132 = 28117
v26 = 30
v27 = 38
v28 = 46
v29 = 51
v30 = 52
v31 = 53
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v800001 = 12
R[3][1]["Э"] = v19
v19 = {}
v20 = 10
v21 = 13
v22 = 14
v23 = 18
v24 = 20
v25 = 23
v132 = 27842
v26 = 26
v27 = 27
v28 = 28
v29 = 31
v30 = 34
v31 = 36
v32 = 39
v33 = 42
v34 = 44
v35 = 47
v36 = 50
v37 = 53
v132 = 28144
v38 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v19[17] = v36
v19[18] = v37
v19[19] = v38
v800001 = 19
R[3][1]["Ю"] = v19
v19 = {}
v20 = 10
v21 = 11
v132 = 28385
v22 = 12
v23 = 13
v24 = 18
v25 = 21
v26 = 26
v27 = 27
v28 = 28
v29 = 29
v30 = 35
v31 = 37
v32 = 42
v33 = 45
v34 = 49
v35 = 53
v132 = 28171
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v800001 = 16
R[3][1]["Я"] = v19
R[5][1] = {}
R[3][1][" "] = R[5][1]
v19 = {}
v132 = 28827
R[5][1] = v39 % 4294967296 - v39 % 4294967296 % 1
R[5][1] = v1 + R[5][1]
v1 = R[5][1] % 4294967296 - R[5][1] % 4294967296 % 1
v20 = 19
v21 = 20
v22 = 28
v23 = 36
v132 = 28566
v24 = 44
v25 = 51
v26 = 52
v27 = 53
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v800001 = 8
R[3][1]["1"] = v19
v19 = {}
v20 = 19
v21 = 20
v22 = 21
v23 = 22
v132 = 27995
v24 = 30
v25 = 37
v26 = 44
v27 = 51
v28 = 52
v29 = 53
v30 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v800001 = 11
R[3][1]["2"] = v19
v132 = 28359
v19 = {}
v20 = 19
v21 = 20
v22 = 21
v23 = 22
v24 = 30
v25 = 36
v26 = 37
v27 = 38
v132 = 27929
v28 = 46
v29 = 51
v30 = 52
v31 = 53
v32 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v800001 = 13
R[3][1]["3"] = v19
v19 = {}
v132 = 27539
v20 = 19
v21 = 22
v22 = 27
v23 = 30
v24 = 35
v25 = 36
v26 = 37
v27 = 38
v28 = 46
v29 = 54
v132 = 27966
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v800001 = 10
R[3][1]["4"] = v19
v19 = {}
v20 = 19
v21 = 20
v22 = 21
v23 = 22
v24 = 27
v25 = 30
v26 = 35
v27 = 38
v132 = 27712
v28 = 43
v29 = 46
v30 = 51
v31 = 52
v32 = 53
v33 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v800001 = 14
R[3][1]["0"] = v19
v19 = {}
v20 = 19
v21 = 20
v22 = 21
v23 = 22
v24 = 27
v25 = 35
v132 = 28690
v26 = 36
v27 = 37
v28 = 38
v29 = 46
v30 = 51
v31 = 52
v32 = 53
v33 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v800001 = 14
v132 = 27417
R[3][1]["5"] = v19
v19 = {}
v20 = 19
v21 = 20
v22 = 21
v23 = 22
v24 = 27
v25 = 35
v26 = 36
v27 = 37
v28 = 38
v29 = 43
v30 = 46
v31 = 51
v132 = 27347
v32 = 52
v33 = 53
v34 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v800001 = 15
R[3][1]["6"] = v19
v19 = {}
v132 = 28088
v20 = 19
v21 = 20
v22 = 21
v23 = 22
v24 = 23
v25 = 30
v26 = 37
v27 = 44
v28 = 52
v132 = 28704
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v800001 = 9
R[3][1]["7"] = v19
v19 = {}
v20 = 19
v21 = 20
v22 = 21
v23 = 22
v24 = 27
v25 = 30
v26 = 35
v27 = 36
v28 = 37
v29 = 38
v30 = 43
v31 = 46
v32 = 51
v33 = 52
v34 = 53
v35 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v19[16] = v35
v800001 = 16
v132 = 28811
R[3][1]["8"] = v19
v19 = {}
v20 = 19
v21 = 20
v22 = 21
v23 = 22
v24 = 27
v25 = 30
v26 = 35
v27 = 36
v28 = 37
v29 = 38
v132 = 27764
v30 = 46
v31 = 51
v32 = 52
v33 = 53
v34 = 54
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v19[9] = v28
v19[10] = v29
v19[11] = v30
v19[12] = v31
v19[13] = v32
v19[14] = v33
v19[15] = v34
v800001 = 15
R[3][1]["9"] = v19
v129.Alphabet = R[3][1]
R[3][1] = {}
R[3][1]["а"] = "А"
v132 = 27513
R[3][1]["б"] = "Б"
R[3][1]["в"] = "В"
R[3][1]["г"] = "Г"
R[3][1]["д"] = "Д"
R[3][1]["е"] = "Е"
R[3][1]["ё"] = "Е"
R[3][1]["ж"] = "Ж"
v132 = 27532
R[3][1]["з"] = "З"
R[3][1]["и"] = "И"
R[3][1]["й"] = "Й"
R[3][1]["к"] = "К"
R[3][1]["л"] = "Л"
v132 = 27723
R[3][1]["м"] = "М"
R[3][1]["н"] = "Н"
R[3][1]["о"] = "О"
R[3][1]["п"] = "П"
R[3][1]["р"] = "Р"
v132 = 27435
R[3][1]["с"] = "С"
R[3][1]["т"] = "Т"
R[3][1]["у"] = "У"
R[3][1]["ф"] = "Ф"
R[3][1]["х"] = "Х"
R[3][1]["ц"] = "Ц"
v132 = 28220
R[3][1]["ч"] = "Ч"
R[3][1]["ш"] = "Ш"
R[3][1]["щ"] = "Щ"
R[3][1]["ъ"] = "Ъ"
R[3][1]["ы"] = "Ы"
R[3][1]["ь"] = "Ь"
R[3][1]["э"] = "Э"
R[3][1]["ю"] = "Ю"
R[3][1]["я"] = "Я"
v132 = 27701
v129.UpperMap = R[3][1]
R[3][1] = {}
v129.MidiMakers = R[3][1]
v19 = {}
v20 = "A"
v21 = "B"
v22 = "C"
v23 = "D"
v132 = 27782
v24 = "E"
v25 = "F"
v26 = "G"
v27 = "H"
v19[1] = v20
v19[2] = v21
v19[3] = v22
v19[4] = v23
v19[5] = v24
v19[6] = v25
v19[7] = v26
v19[8] = v27
v800001 = 8
v129.PrinterRows = v19
v2 = v127.Sect
v132 = 28521
v4 = v2.PrinterToysSection
R[3][1] = v4
v2 = v4.CreateTextbox
v800001 = v4
v4 = {}
v4.Name = "Text"
v4.Flag = "PrintTextbox"
v132 = 27914
R[12][1] = (function(cap_d0_1)
return function(...)
local w6
local T1, P1 = {}, {}
w6 = ...
cap_d0_1.TextToPrint = w6
return
end
end)(v129)
v4.Callback = R[12][1]
T["27917_4200_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Sect
v4 = v2.PrinterToysSection
v132 = 28106
R[3][1] = v4
v2 = v4.CreateButton
v800001 = v4
v4 = {}
v4.Name = "Print"
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6, cap_d0_7)
return function(...)
local w1, w2, w3, w4, w5, w19, w23, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = 4036381530
		_state = 2
	end,
	[2] = function(...)
		w800001 = w2
		_state = 3
	end,
	[3] = function(...)
		w2 = 1675298794
		_state = 4
	end,
	[4] = function(...)
		_state = 5
	end,
	[5] = function(...)
		w23 = 43
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w800002 = w2
		_state = 9
	end,
	[9] = function(...)
		w1 = 77300990
		_state = 10
	end,
	[10] = function(...)
		w23 = 28
		_state = 11
	end,
	[11] = function(...)
		_state = 12
	end,
	[12] = function(...)
		_state = 13
	end,
	[13] = function(...)
		w2 = cap_d0_1
		_state = 14
	end,
	[14] = function(...)
		w4 = w800001
		_state = 15
	end,
	[15] = function(...)
		w5 = w800002
		_state = 16
	end,
	[16] = function(...)
		w4 = w5 - w4
		_state = 17
	end,
	[17] = function(...)
		w4 = w4 % 4294967296 - w4 % 4294967296 % 1
		_state = 18
	end,
	[18] = function(...)
		_state = 19
	end,
	[19] = function(...)
		w23 = 36
		_state = 20
	end,
	[20] = function(...)
		_state = 21
	end,
	[21] = function(...)
		_state = 22
	end,
	[22] = function(...)
		w800002 = w4
		_state = 23
	end,
	[23] = function(...)
		w4 = {}
		_state = 24
	end,
	[24] = function(...)
		w2.MidiMakers = w4
		_state = 25
	end,
	[25] = function(...)
		cap_d0_2.SpawningPrintMakers = false
		_state = 26
	end,
	[26] = function(...)
		w19 = {}
		_state = 27
	end,
	[27] = function(...)
		w23 = 47
		_state = 28
	end,
	[28] = function(...)
		_state = 29
	end,
	[29] = function(...)
		_state = 30
	end,
	[30] = function(...)
		w2 = cap_d0_3
		_state = 31
	end,
	[31] = function(...)
		w3 = w1 + 199478152
		_state = 32
	end,
	[32] = function(...)
		w3 = w3 ~= 276779142
		_state = 33
	end,
	[33] = function(...)
		_state = 34
	end,
	[34] = function(...)
		_state = 35
	end,
	[35] = function(...)
		_state = 36
	end,
	[36] = function(...)
		_state = 37
	end,
	[37] = function(...)
		w23 = 588
		_state = 38
	end,
	[38] = function(...)
		_state = 39
	end,
	[39] = function(...)
		_state = 40
	end,
	[40] = function(...)
		w2 = w2.Root
		_state = 41
	end,
	[41] = function(...)
		if w2 then
			_state = 42
		else
			_state = 43
		end
	end,
	[42] = function(...)
		_state = 44
	end,
	[43] = function(...)
		_state = 45
	end,
	[44] = function(...)
		w2 = cap_d0_1.TextToPrint
		_state = 46
	end,
	[45] = function(...)
		return table.pack()
	end,
	[46] = function(...)
		w800003 = 23
		_state = 46
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129, v133, v130, v127, v134, v125, v131)
v4.Callback = R[12][1]
T["28112_4222_1"] = table.pack(v2(R[3][1], v4))
v2 = v127.Tabs
v4 = v127.Windows
v4 = v4.ToysWindow
v132 = 27590
v36 = v4
v35 = v4.CreateTab
v800001 = v4
v37 = {}
v37.Name = "Anchor"
T["27594_4243_1"] = table.pack(v35(v36, v37))
v35 = T["27594_4243_1"][1]
v800001 = 2
v2.AnchorToysTab = v35
v2 = v127.Sect
v4 = v127.Tabs
v4 = v4.AnchorToysTab
v36 = v4
v35 = v4.CreateSection
v800001 = v4
v132 = 27895
v37 = {}
v37.Name = "Main"
v37.Side = "Left"
T["27899_4270_1"] = table.pack(v35(v36, v37))
v35 = T["27899_4270_1"][1]
v800001 = 2
v2.KeybindsAnchor = v35
v2 = v127.Sect
v4 = v2.KeybindsAnchor
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["27904_4280_1"] = table.pack(v2(R[3][1]))
v132 = 27546
v4 = v127.Elm
v2 = v127.Sect
v2 = v2.KeybindsAnchor
v36 = v2
v35 = v2.CreateButton
v800001 = v2
v37 = {}
v132 = 27243
v37.Name = "Autoclicker touch"
v37.Flag = "AutoclickTouchBind"
R[3][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4)
return function(...)
local w2, w3, w4, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		_state = 2
	end,
	[2] = function(...)
		w2 = 1987042163
		_state = 3
	end,
	[3] = function(...)
		w800002 = w2
		_state = 4
	end,
	[4] = function(...)
		w2 = 2305749315
		_state = 5
	end,
	[5] = function(...)
		w800001 = w2
		_state = 6
	end,
	[6] = function(...)
		w2 = cap_d0_1.Mouse
		_state = 7
	end,
	[7] = function(...)
		w4 = w2.Target
		_state = 8
	end,
	[8] = function(...)
		if w4 then
			_state = 9
		else
			_state = 10
		end
	end,
	[9] = function(...)
		_state = 11
	end,
	[10] = function(...)
		_state = 12
	end,
	[11] = function(...)
		w2 = table.find
		_state = 14
	end,
	[12] = function(...)
		cap_d0_3.AutoclickTouchEn = false
		_state = 13
	end,
	[13] = function(...)
		w800003 = 55
		_state = 13
	end,
	[14] = function(...)
		w3 = cap_d0_2.AutoclickItems
		_state = 15
	end,
	[15] = function(...)
		T1["10_12_1"] = table.pack(w2(w3, w4))
		w2 = T1["10_12_1"][1]
		w800003 = 2
		_state = 16
	end,
	[16] = function(...)
		if w2 then
			_state = 17
		else
			_state = 18
		end
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		_state = 20
	end,
	[19] = function(...)
		w800003 = 2305610992
		_state = 19
	end,
	[20] = function(...)
		w800003 = 400183098
		_state = 21
	end,
	[21] = function(...)
		_state = 22
	end,
	[22] = function(...)
		w2 = cap_d0_2.AutoclickItems
		_state = 23
	end,
	[23] = function(...)
		w800003 = 62
		_state = 23
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v130, v129, v133, v134)
v37.Callback = R[3][1]
T["27248_4315_1"] = table.pack(v35(v36, v37))
v35 = T["27248_4315_1"][1]
v800001 = 2
R[3][1] = v35
v2 = v35.CreateBind
v800001 = v35
T["27250_4319_1"] = table.pack(v2(R[3][1]))
v2 = T["27250_4319_1"][1]
v132 = 27601
v4.AutoTouch = v2
v4 = v127.Elm
v2 = v127.Sect
v2 = v2.KeybindsAnchor
v36 = v2
v35 = v2.CreateButton
v800001 = v2
v132 = 27789
v37 = {}
v37.Name = "Spin touch"
v37.Flag = "SpinTouchBind"
R[3][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w2, w3, w4, w6, w7, w9, w800001, w810001
local T1, P1 = {}, {}
w6 = cap_d0_1
w2 = w6.Mouse
w9 = w2.Target
if w9 then
	w4 = workspace
	w3 = w4
	w2 = w4.FindFirstChild
	w800001 = w4
	w4 = "GrabParts"
	T1["17_12_1"] = table.pack(w2(w3, w4))
	w810001 = w2
	w2 = T1["17_12_1"][1]
	w800001 = w810001
	if w2 then
	else
		w2 = cap_d0_2.SNO
		T1["10_16_1"] = table.pack(w2(w9))
		w2 = task.wait
		T1["12_20_1"] = table.pack(w2(0.1))
	end
	w3 = w9
	w2 = w9.FindFirstChild
	w800001 = w9
	w4 = "Spin"
	T1["34_21_1"] = table.pack(w2(w3, w4))
	w810001 = w2
	w2 = T1["34_21_1"][1]
	w800001 = w810001
	if w2 then
	else
		w2 = Instance.new
		T1["20_26_1"] = table.pack(w2("BodyThrust"))
		w2 = T1["20_26_1"][1]
	end
	w6 = not w6
	if w6 then
		w7 = 26
	else
		w7 = 35
		w2.Name = "Spin"
		w2.Parent = w9
		w2.Force = Vector3.new(100, 0, 100)
		w4 = w9.Position
		w7 = 26
	end
	w2.Location = w4
	w3 = task.spawn
	w4 = (function(cap_d1_1)
	return function(...)
	local u2, u3, u9
	local T2, P2 = {}, {}
	u2 = task.wait
	T2["9_1_1"] = table.pack(u2(60))
	u2 = cap_d1_1
	if u2 then
		u9 = cap_d1_1
		u3 = u9
		u2 = u9.Destroy
		T2["3_10_1"] = table.pack(u2(u3))
		return
	else
		return
	end
	end
	end)(w2)
	T1["30_47_1"] = table.pack(w3(w4))
	return
else
	return
end
end
end)(v130, v134)
v37.Callback = R[3][1]
T["27795_4360_1"] = table.pack(v35(v36, v37))
v35 = T["27795_4360_1"][1]
v800001 = 2
R[3][1] = v35
v2 = v35.CreateBind
v800001 = v35
T["27797_4369_1"] = table.pack(v2(R[3][1]))
v2 = T["27797_4369_1"][1]
v4.SpinTouch = v2
v132 = 28316
v2 = v127.Sect
v4 = v2.KeybindsAnchor
R[3][1] = v4
v2 = v4.CreateDividier
v800001 = v4
T["28320_4407_1"] = table.pack(v2(R[3][1]))
v4 = v127.Elm
v132 = 28151
v2 = v127.Sect
v2 = v2.KeybindsAnchor
v36 = v2
v35 = v2.CreateButton
v800001 = v2
v37 = {}
v37.Name = "Anchor"
v37.Flag = "AnchorTouchBind"
v132 = 27814
R[3][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w2, w3, w4, w5, w6, w8, w800001, w800002, w800003, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = 3266099484
		_state = 2
	end,
	[2] = function(...)
		w800003 = w2
		_state = 3
	end,
	[3] = function(...)
		w2 = 1460095641
		_state = 4
	end,
	[4] = function(...)
		w800002 = w2
		_state = 5
	end,
	[5] = function(...)
		w8 = 41
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w4 = workspace
		_state = 9
	end,
	[9] = function(...)
		w3 = w4
		w2 = w4.FindFirstChild
		w800001 = w4
		_state = 10
	end,
	[10] = function(...)
		w4 = "GrabParts"
		_state = 11
	end,
	[11] = function(...)
		T1["45_10_1"] = table.pack(w2(w3, w4))
		w2 = T1["45_10_1"][1]
		w800001 = 2
		_state = 12
	end,
	[12] = function(...)
		_state = 13
	end,
	[13] = function(...)
		_state = 14
	end,
	[14] = function(...)
		_state = 15
	end,
	[15] = function(...)
		if w2 then
			_state = 16
		else
			_state = 17
		end
	end,
	[16] = function(...)
		_state = 18
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		w3 = w2
		w810001 = w2
		w2 = w2.FindFirstChild
		w800001 = w810001
		_state = 20
	end,
	[19] = function(...)
		w800001 = 1460016769
		_state = 19
	end,
	[20] = function(...)
		w4 = "GrabPart"
		_state = 21
	end,
	[21] = function(...)
		T1["10_18_1"] = table.pack(w2(w3, w4))
		w2 = T1["10_18_1"][1]
		w800001 = 2
		_state = 22
	end,
	[22] = function(...)
		w5 = w2
		_state = 23
	end,
	[23] = function(...)
		if w5 then
			_state = 24
		else
			_state = 25
		end
	end,
	[24] = function(...)
		_state = 26
	end,
	[25] = function(...)
		_state = 27
	end,
	[26] = function(...)
		w3 = w5
		w2 = w5.FindFirstChild
		w800001 = w5
		_state = 29
	end,
	[27] = function(...)
		_state = 28
	end,
	[28] = function(...)
		_state = 30
	end,
	[29] = function(...)
		w4 = "WeldConstraint"
		_state = 31
	end,
	[30] = function(...)
		w800001 = 4241
		_state = 30
	end,
	[31] = function(...)
		T1["22_26_1"] = table.pack(w2(w3, w4))
		w2 = T1["22_26_1"][1]
		w800001 = 2
		_state = 32
	end,
	[32] = function(...)
		w5 = w2
		_state = 33
	end,
	[33] = function(...)
		w2 = w800002
		_state = 34
	end,
	[34] = function(...)
		_state = 35
	end,
	[35] = function(...)
		w800003 = w2
		_state = 36
	end,
	[36] = function(...)
		w2 = w800003
		_state = 37
	end,
	[37] = function(...)
		w2 += 1806003843
		_state = 38
	end,
	[38] = function(...)
		w800003 = w2
		_state = 39
	end,
	[39] = function(...)
		if w5 then
			_state = 40
		else
			_state = 41
		end
	end,
	[40] = function(...)
		_state = 42
	end,
	[41] = function(...)
		_state = 30
	end,
	[42] = function(...)
		w2 = w5.Part1
		_state = 43
	end,
	[43] = function(...)
		_state = 44
	end,
	[44] = function(...)
		if w2 then
			_state = 45
		else
			_state = 46
		end
	end,
	[45] = function(...)
		_state = 47
	end,
	[46] = function(...)
		_state = 30
	end,
	[47] = function(...)
		_state = 48
	end,
	[48] = function(...)
		_state = 49
	end,
	[49] = function(...)
		w3 = cap_d0_2.SNO
		_state = 50
	end,
	[50] = function(...)
		w4 = w800002
		_state = 51
	end,
	[51] = function(...)
		w4 += 330285516
		_state = 52
	end,
	[52] = function(...)
		w4 = w4 == 117918699
		_state = 53
	end,
	[53] = function(...)
		_state = 54
	end,
	[54] = function(...)
		_state = 55
	end,
	[55] = function(...)
		w8 = 66
		_state = 56
	end,
	[56] = function(...)
		_state = 57
	end,
	[57] = function(...)
		_state = 58
	end,
	[58] = function(...)
		T1["67_49_1"] = table.pack(w3(w2))
		_state = 59
	end,
	[59] = function(...)
		w3 = task.wait
		_state = 60
	end,
	[60] = function(...)
		w4 = w800002
		_state = 61
	end,
	[61] = function(...)
		w4 += 488682458
		_state = 62
	end,
	[62] = function(...)
		w4 = w4 == 390510789
		_state = 63
	end,
	[63] = function(...)
		_state = 64
	end,
	[64] = function(...)
		_state = 65
	end,
	[65] = function(...)
		w8 = 78
		_state = 66
	end,
	[66] = function(...)
		_state = 67
	end,
	[67] = function(...)
		_state = 68
	end,
	[68] = function(...)
		T1["79_59_1"] = table.pack(w3(0.1))
		_state = 69
	end,
	[69] = function(...)
		w8 = 90
		_state = 70
	end,
	[70] = function(...)
		_state = 71
	end,
	[71] = function(...)
		_state = 72
	end,
	[72] = function(...)
		w4 = w2
		w3 = w2.FindFirstChild
		w800001 = w2
		_state = 73
	end,
	[73] = function(...)
		w5 = "AnchorPosition"
		_state = 74
	end,
	[74] = function(...)
		T1["93_65_1"] = table.pack(w3(w4, w5))
		w810001 = w3
		w3 = T1["93_65_1"][1]
		w800001 = w810001
		_state = 75
	end,
	[75] = function(...)
		if w3 then
			_state = 76
		else
			_state = 77
		end
	end,
	[76] = function(...)
		_state = 78
	end,
	[77] = function(...)
		_state = 79
	end,
	[78] = function(...)
		w5 = w2
		w4 = w2.FindFirstChild
		w800001 = w2
		_state = 81
	end,
	[79] = function(...)
		w4 = Instance.new
		_state = 80
	end,
	[80] = function(...)
		T1["98_69_1"] = table.pack(w4("BodyPosition"))
		w3 = T1["98_69_1"][1]
		_state = 82
	end,
	[81] = function(...)
		w6 = "AnchorGyro"
		_state = 83
	end,
	[82] = function(...)
		w8 = 100
		_state = 84
	end,
	[83] = function(...)
		T1["103_72_1"] = table.pack(w4(w5, w6))
		w810001 = w4
		w4 = T1["103_72_1"][1]
		w800001 = w810001
		_state = 85
	end,
	[84] = function(...)
		_state = 86
	end,
	[85] = function(...)
		if w4 then
			_state = 87
		else
			_state = 88
		end
	end,
	[86] = function(...)
		_state = 78
	end,
	[87] = function(...)
		_state = 89
	end,
	[88] = function(...)
		_state = 90
	end,
	[89] = function(...)
		_state = 92
	end,
	[90] = function(...)
		w5 = Instance.new
		_state = 91
	end,
	[91] = function(...)
		T1["86_78_1"] = table.pack(w5("BodyGyro"))
		w4 = T1["86_78_1"][1]
		_state = 93
	end,
	[92] = function(...)
		w4.Name = "AnchorGyro"
		_state = 94
	end,
	[93] = function(...)
		w800001 = 3266294690
		_state = 93
	end,
	[94] = function(...)
		w4.Parent = w2
		_state = 95
	end,
	[95] = function(...)
		w6 = w2.CFrame
		_state = 96
	end,
	[96] = function(...)
		w4.CFrame = w6
		_state = 97
	end,
	[97] = function(...)
		w6 = cap_d0_3.VectorInf
		_state = 98
	end,
	[98] = function(...)
		w4.MaxTorque = w6
		_state = 99
	end,
	[99] = function(...)
		w4.D = 100
		_state = 100
	end,
	[100] = function(...)
		_state = 101
	end,
	[101] = function(...)
		w8 = 118
		_state = 102
	end,
	[102] = function(...)
		_state = 103
	end,
	[103] = function(...)
		_state = 104
	end,
	[104] = function(...)
		w3.Name = "AnchorPosition"
		_state = 105
	end,
	[105] = function(...)
		w5 = w800003
		_state = 106
	end,
	[106] = function(...)
		w6 = w800002
		_state = 107
	end,
	[107] = function(...)
		w5 = 2511074181
		_state = 108
	end,
	[108] = function(...)
		w800002 = w5
		_state = 109
	end,
	[109] = function(...)
		w8 = 107
		_state = 110
	end,
	[110] = function(...)
		_state = 111
	end,
	[111] = function(...)
		_state = 112
	end,
	[112] = function(...)
		w3.Parent = w2
		_state = 113
	end,
	[113] = function(...)
		w5 = w2.Position
		_state = 114
	end,
	[114] = function(...)
		w3.Position = w5
		_state = 115
	end,
	[115] = function(...)
		w3.D = 100
		_state = 116
	end,
	[116] = function(...)
		w5 = cap_d0_3.VectorInf
		_state = 117
	end,
	[117] = function(...)
		w3.MaxForce = w5
		_state = 118
	end,
	[118] = function(...)
		cap_d0_3.LastAnchored = w2
		_state = 119
	end,
	[119] = function(...)
		w3 = table.insert
		_state = 120
	end,
	[120] = function(...)
		_state = 121
	end,
	[121] = function(...)
		w8 = 125
		_state = 122
	end,
	[122] = function(...)
		_state = 123
	end,
	[123] = function(...)
		_state = 124
	end,
	[124] = function(...)
		w4 = cap_d0_3.AnchoredParts
		_state = 125
	end,
	[125] = function(...)
		T1["127_112_1"] = table.pack(w3(w4, w2))
		_state = 126
	end,
	[126] = function(...)
		w800001 = 2510923043
		_state = 126
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v130, v134, v129)
v37.Callback = R[3][1]
T["27817_4451_1"] = table.pack(v35(v36, v37))
v35 = T["27817_4451_1"][1]
v800001 = 2
R[3][1] = v35
v2 = v35.CreateBind
v800001 = v35
T["27819_4455_1"] = table.pack(v2(R[3][1]))
v2 = T["27819_4455_1"][1]
v4.AnchorTouch = v2
v4 = v127.Elm
v132 = 27690
v2 = v127.Sect
v2 = v2.KeybindsAnchor
v36 = v2
v35 = v2.CreateButton
v800001 = v2
v37 = {}
v37.Name = "Open Last Part"
v37.Flag = "OpenLastAnchorBind"
R[3][1] = (function(cap_d0_1)
return function(...)
local w2, w3, w4, w800001, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = cap_d0_1.LastAnchored
		_state = 2
	end,
	[2] = function(...)
		_state = 3
	end,
	[3] = function(...)
		_state = 4
	end,
	[4] = function(...)
		if w2 then
			_state = 5
		else
			_state = 6
		end
	end,
	[5] = function(...)
		_state = 7
	end,
	[6] = function(...)
		_state = 8
	end,
	[7] = function(...)
		_state = 10
	end,
	[8] = function(...)
		_state = 9
	end,
	[9] = function(...)
		return table.pack()
	end,
	[10] = function(...)
		w4 = cap_d0_1.LastAnchored
		_state = 11
	end,
	[11] = function(...)
		w3 = w4
		w2 = w4.FindFirstChild
		w800001 = w4
		_state = 12
	end,
	[12] = function(...)
		w4 = "AnchorGyro"
		_state = 13
	end,
	[13] = function(...)
		T1["10_10_1"] = table.pack(w2(w3, w4))
		w810001 = w2
		w2 = T1["10_10_1"][1]
		w800001 = w810001
		_state = 14
	end,
	[14] = function(...)
		if w2 then
			_state = 15
		else
			_state = 16
		end
	end,
	[15] = function(...)
		_state = 17
	end,
	[16] = function(...)
		_state = 18
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		_state = 9
	end,
	[19] = function(...)
		w2 = cap_d0_1.LastAnchored
		_state = 20
	end,
	[20] = function(...)
		w4 = w2.AnchorGyro
		_state = 21
	end,
	[21] = function(...)
		w3 = w4
		w2 = w4.Destroy
		w800001 = w4
		_state = 22
	end,
	[22] = function(...)
		T1["15_17_1"] = table.pack(w2(w3))
		_state = 23
	end,
	[23] = function(...)
		return table.pack()
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129)
v37.Callback = R[3][1]
T["27699_4489_1"] = table.pack(v35(v36, v37))
v35 = T["27699_4489_1"][1]
v800001 = 2
v132 = 27322
R[3][1] = v35
v2 = v35.CreateBind
v800001 = v35
T["27324_4499_1"] = table.pack(v2(R[3][1]))
v2 = T["27324_4499_1"][1]
v4.OpenLastAnchor = v2
v4 = v127.Elm
v2 = v127.Sect
v2 = v2.KeybindsAnchor
v36 = v2
v35 = v2.CreateButton
v800001 = v2
v37 = {}
v132 = 28513
v37.Name = "Open All Parts"
v37.Flag = "OpenAllAnchorBind"
R[3][1] = (function(cap_d0_1)
return function(...)
local w2, w3, w4, w8, w9, w10
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = cap_d0_1.AnchoredParts
		_state = 2
	end,
	[2] = function(...)
		w3 = w10
		w4 = w4
		_state = 3
	end,
	[3] = function(...)
		P1["t_1"] = 2
		P1["G_1"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w2, w3, w4)
		_state = 4
	end,
	[4] = function(...)
		_state = 5
	end,
	[5] = function(...)
		T1["2_4_1"] = table.pack(P1["G_1"]())
		if T1["2_4_1"][1] then
			_state = 6
		else
			_state = 7
		end
	end,
	[6] = function(...)
		w3 = T1["2_4_1"][2]
		w4 = T1["2_4_1"][3]
		_state = 8
	end,
	[7] = function(...)
		_state = 9
	end,
	[8] = function(...)
		if w4 then
			_state = 11
		else
			_state = 12
		end
	end,
	[9] = function(...)
		_state = 10
	end,
	[10] = function(...)
		return table.pack()
	end,
	[11] = function(...)
		_state = 13
	end,
	[12] = function(...)
		_state = 5
	end,
	[13] = function(...)
		w9 = w4
		w8 = w4.FindFirstChild
		_state = 14
	end,
	[14] = function(...)
		w10 = "AnchorGyro"
		_state = 15
	end,
	[15] = function(...)
		T1["21_10_1"] = table.pack(w8(w9, w10))
		w8 = T1["21_10_1"][1]
		_state = 16
	end,
	[16] = function(...)
		_state = 17
	end,
	[17] = function(...)
		if w8 then
			_state = 18
		else
			_state = 19
		end
	end,
	[18] = function(...)
		_state = 20
	end,
	[19] = function(...)
		_state = 5
	end,
	[20] = function(...)
		w10 = w4.AnchorGyro
		_state = 21
	end,
	[21] = function(...)
		w9 = w10
		w8 = w10.Destroy
		_state = 22
	end,
	[22] = function(...)
		T1["5_15_1"] = table.pack(w8(w9))
		_state = 23
	end,
	[23] = function(...)
		_state = 24
	end,
	[24] = function(...)
		T1["7_17_1"] = table.pack(P1["G_1"]())
		if T1["7_17_1"][1] then
			_state = 25
		else
			_state = 26
		end
	end,
	[25] = function(...)
		w3 = T1["7_17_1"][2]
		w4 = T1["7_17_1"][3]
		_state = 8
	end,
	[26] = function(...)
		_state = 27
	end,
	[27] = function(...)
		_state = 10
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129)
v37.Callback = R[3][1]
T["28518_4529_1"] = table.pack(v35(v36, v37))
v35 = T["28518_4529_1"][1]
v800001 = 2
R[3][1] = v35
v2 = v35.CreateBind
v800001 = v35
v132 = 28676
T["28677_4539_1"] = table.pack(v2(R[3][1]))
v2 = T["28677_4539_1"][1]
v4.OpenLastAnchorAll = v2
v4 = v127.Elm
v2 = v127.Sect
v2 = v2.KeybindsAnchor
v132 = 27471
v36 = v2
v35 = v2.CreateButton
v800001 = v2
v37 = {}
v37.Name = "Unanchor All"
v37.Flag = "UnanchorAllBind"
R[3][1] = (function(cap_d0_1)
return function(...)
local w2, w3, w4, w7, w8, w9, w10, w13, w800001, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = cap_d0_1.AnchoredParts
		_state = 2
	end,
	[2] = function(...)
		w3 = w4
		w4 = w13
		_state = 3
	end,
	[3] = function(...)
		P1["t_1"] = 2
		P1["G_1"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w2, w3, w4)
		w800001 = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w2, w3, w4)
		_state = 4
	end,
	[4] = function(...)
		_state = 5
	end,
	[5] = function(...)
		T1["12_4_1"] = table.pack(P1["G_1"]())
		if T1["12_4_1"][1] then
			_state = 6
		else
			_state = 7
		end
	end,
	[6] = function(...)
		w3 = T1["12_4_1"][2]
		w4 = T1["12_4_1"][3]
		w800001 = T1["12_4_1"][1]
		_state = 8
	end,
	[7] = function(...)
		w800001 = T1["12_4_1"][1]
		_state = 9
	end,
	[8] = function(...)
		_state = 11
	end,
	[9] = function(...)
		_state = 10
	end,
	[10] = function(...)
		return table.pack()
	end,
	[11] = function(...)
		w800001 = 235273655
		_state = 12
	end,
	[12] = function(...)
		w800001 = 358445045
		_state = 13
	end,
	[13] = function(...)
		if w4 then
			_state = 14
		else
			_state = 15
		end
	end,
	[14] = function(...)
		_state = 16
	end,
	[15] = function(...)
		_state = 17
	end,
	[16] = function(...)
		w9 = w4
		w8 = w4.FindFirstChild
		w800001 = w4
		_state = 19
	end,
	[17] = function(...)
		w8 = table.remove
		_state = 18
	end,
	[18] = function(...)
		w9 = cap_d0_1.AnchoredParts
		_state = 20
	end,
	[19] = function(...)
		w10 = "AnchorPosition"
		_state = 21
	end,
	[20] = function(...)
		T1["16_15_1"] = table.pack(w8(w9, w3))
		_state = 22
	end,
	[21] = function(...)
		T1["27_16_1"] = table.pack(w8(w9, w10))
		w810001 = w8
		w8 = T1["27_16_1"][1]
		w800001 = w810001
		_state = 23
	end,
	[22] = function(...)
		T1["17_17_1"] = table.pack(P1["G_1"]())
		if T1["17_17_1"][1] then
			_state = 24
		else
			_state = 25
		end
	end,
	[23] = function(...)
		w800001 = 365441226
		_state = 27
	end,
	[24] = function(...)
		w3 = T1["17_17_1"][2]
		w4 = T1["17_17_1"][3]
		w800001 = T1["17_17_1"][1]
		_state = 11
	end,
	[25] = function(...)
		w800001 = T1["17_17_1"][1]
		_state = 26
	end,
	[26] = function(...)
		_state = 10
	end,
	[27] = function(...)
		w800001 = 103049272
		_state = 28
	end,
	[28] = function(...)
		if w8 then
			_state = 29
		else
			_state = 30
		end
	end,
	[29] = function(...)
		_state = 31
	end,
	[30] = function(...)
		_state = 32
	end,
	[31] = function(...)
		w10 = w4.AnchorPosition
		_state = 34
	end,
	[32] = function(...)
		w9 = w4
		w8 = w4.FindFirstChild
		w800001 = w4
		_state = 33
	end,
	[33] = function(...)
		w10 = "AnchorGyro"
		_state = 35
	end,
	[34] = function(...)
		w9 = w10
		w8 = w10.Destroy
		w800001 = w10
		_state = 36
	end,
	[35] = function(...)
		T1["38_26_1"] = table.pack(w8(w9, w10))
		w810001 = w8
		w8 = T1["38_26_1"][1]
		w800001 = w810001
		_state = 37
	end,
	[36] = function(...)
		T1["22_27_1"] = table.pack(w8(w9))
		_state = 38
	end,
	[37] = function(...)
		if w8 then
			_state = 39
		else
			_state = 40
		end
	end,
	[38] = function(...)
		w7 = 35
		_state = 42
	end,
	[39] = function(...)
		_state = 41
	end,
	[40] = function(...)
		_state = 17
	end,
	[41] = function(...)
		w10 = w4.AnchorGyro
		_state = 43
	end,
	[42] = function(...)
		_state = 44
	end,
	[43] = function(...)
		w9 = w10
		w8 = w10.Destroy
		w800001 = w10
		_state = 45
	end,
	[44] = function(...)
		_state = 32
	end,
	[45] = function(...)
		T1["33_34_1"] = table.pack(w8(w9))
		_state = 46
	end,
	[46] = function(...)
		w7 = 13
		_state = 47
	end,
	[47] = function(...)
		_state = 48
	end,
	[48] = function(...)
		_state = 17
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129)
v132 = 28203
v37.Callback = R[3][1]
T["28205_4578_1"] = table.pack(v35(v36, v37))
v35 = T["28205_4578_1"][1]
v800001 = 2
R[3][1] = v35
v2 = v35.CreateBind
v800001 = v35
T["28207_4582_1"] = table.pack(v2(R[3][1]))
v2 = T["28207_4582_1"][1]
v4.UnanchorAll = v2
v2 = v127.Sect
v4 = v2.KeybindsAnchor
R[3][1] = v4
v2 = v4.CreateToggle
v800001 = v4
v132 = 27807
v4 = {}
v4.Name = "Auto Grab Anchored"
v4.Flag = "AutoGrabAnchoredThings"
R[12][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4)
return function(...)
local w1, w17, w37, w800001, w800002
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w37 = ...
		w800002 = 37
		_state = 2
	end,
	[2] = function(...)
		w1 = 819722814
		_state = 3
	end,
	[3] = function(...)
		w800001 = w1
		_state = 4
	end,
	[4] = function(...)
		_state = 5
	end,
	[5] = function(...)
		w17 = 85
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w1 = 83573913
		_state = 9
	end,
	[9] = function(...)
		_state = 10
	end,
	[10] = function(...)
		w1 = w800001
		_state = 11
	end,
	[11] = function(...)
		w1 += 14960890
		_state = 12
	end,
	[12] = function(...)
		_state = 13
	end,
	[13] = function(...)
		w1 = w1 ~= 184892163
		_state = 14
	end,
	[14] = function(...)
		_state = 15
	end,
	[15] = function(...)
		_state = 16
	end,
	[16] = function(...)
		_state = 17
	end,
	[17] = function(...)
		_state = 18
	end,
	[18] = function(...)
		w17 = 70
		_state = 19
	end,
	[19] = function(...)
		_state = 20
	end,
	[20] = function(...)
		_state = 21
	end,
	[21] = function(...)
		_state = 22
	end,
	[22] = function(...)
		cap_d0_1.AutoGrabAnchoredEn = w37
		_state = 23
	end,
	[23] = function(...)
		_state = 24
	end,
	[24] = function(...)
		w1 = cap_d0_1.AutoGrabAnchoredEn
		_state = 25
	end,
	[25] = function(...)
		if w1 then
			_state = 26
		else
			_state = 27
		end
	end,
	[26] = function(...)
		_state = 28
	end,
	[27] = function(...)
		_state = 29
	end,
	[28] = function(...)
		w1 = cap_d0_2.Root
		_state = 30
	end,
	[29] = function(...)
		return table.pack()
	end,
	[30] = function(...)
		_state = 31
	end,
	[31] = function(...)
		_state = 32
	end,
	[32] = function(...)
		if w1 then
			_state = 33
		else
			_state = 34
		end
	end,
	[33] = function(...)
		_state = 35
	end,
	[34] = function(...)
		_state = 36
	end,
	[35] = function(...)
		w1 = cap_d0_2.Root
		_state = 38
	end,
	[36] = function(...)
		_state = 37
	end,
	[37] = function(...)
		return table.pack()
	end,
	[38] = function(...)
		w800002 = 113
		_state = 38
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v133, v130, v129, v134)
v4.Callback = R[12][1]
v132 = 28777
T["28778_4630_1"] = table.pack(v2(R[3][1], v4))
v2 = print
R[3][1] = v122.TheWorstPrints
R[3][1] = R[3][1][6]
T["28782_4638_1"] = table.pack(v2(R[3][1]))
R[3][1] = v129.PlayingPlayers
if R[3][1] then
else
	R[3][1] = 0
	v132 = 27831
end
v129.PlayingPlayers = R[3][1]
R[3][1] = v129.LastPlayerPositions
if R[3][1] then
else
	R[3][1] = {}
	v132 = 28430
end
v129.LastPlayerPositions = R[3][1]
v2 = v134.AddConnection
R[3][1] = v124.Players
v4 = R[3][1].PlayerAdded
R[5][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6, cap_d0_7)
return function(...)
local w2, w3, w4, w5, w6, w9, w11, w12, w13, w800001, w800002, w800003, w810001
local R1 = { [7] = {}, [15] = {} }
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w9 = ...
		w800003 = 9
		_state = 2
	end,
	[2] = function(...)
		w2 = 3315689650
		_state = 3
	end,
	[3] = function(...)
		w800002 = w2
		_state = 4
	end,
	[4] = function(...)
		w2 = 3860952770
		_state = 5
	end,
	[5] = function(...)
		w6 = 1
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w800001 = w2
		_state = 9
	end,
	[9] = function(...)
		w2 = cap_d0_1.PlayersESP
		_state = 10
	end,
	[10] = function(...)
		w3 = cap_d0_1.PlayersESP
		_state = 11
	end,
	[11] = function(...)
		w3 = #w3
		_state = 12
	end,
	[12] = function(...)
		w4 = w800001
		_state = 13
	end,
	[13] = function(...)
		w4 = w4 ~= 475982257
		_state = 14
	end,
	[14] = function(...)
		_state = 15
	end,
	[15] = function(...)
		_state = 16
	end,
	[16] = function(...)
		_state = 17
	end,
	[17] = function(...)
		_state = 18
	end,
	[18] = function(...)
		_state = 19
	end,
	[19] = function(...)
		w6 = 257
		_state = 20
	end,
	[20] = function(...)
		_state = 21
	end,
	[21] = function(...)
		_state = 22
	end,
	[22] = function(...)
		w3 += 1
		_state = 23
	end,
	[23] = function(...)
		w6 = 39
		_state = 24
	end,
	[24] = function(...)
		_state = 25
	end,
	[25] = function(...)
		_state = 26
	end,
	[26] = function(...)
		w2[w3] = w9
		_state = 27
	end,
	[27] = function(...)
		w2 = cap_d0_1
		_state = 28
	end,
	[28] = function(...)
		w4 = cap_d0_1.PlayingPlayers
		_state = 29
	end,
	[29] = function(...)
		w4 += 1
		_state = 30
	end,
	[30] = function(...)
		w2.PlayingPlayers = w4
		_state = 31
	end,
	[31] = function(...)
		w6 = 46
		_state = 32
	end,
	[32] = function(...)
		_state = 33
	end,
	[33] = function(...)
		_state = 34
	end,
	[34] = function(...)
		w2 = cap_d0_2
		_state = 35
	end,
	[35] = function(...)
		_state = 36
	end,
	[36] = function(...)
		w4 = w800002
		_state = 37
	end,
	[37] = function(...)
		w4 = w4 == 379661509
		_state = 38
	end,
	[38] = function(...)
		_state = 39
	end,
	[39] = function(...)
		_state = 40
	end,
	[40] = function(...)
		_state = 41
	end,
	[41] = function(...)
		_state = 42
	end,
	[42] = function(...)
		w6 = 67
		_state = 43
	end,
	[43] = function(...)
		_state = 44
	end,
	[44] = function(...)
		_state = 45
	end,
	[45] = function(...)
		w2 = w2.Elm
		_state = 46
	end,
	[46] = function(...)
		w4 = w2.AllPlayersLabel
		_state = 47
	end,
	[47] = function(...)
		w3 = w4
		w2 = w4.Set
		w800003 = w4
		_state = 48
	end,
	[48] = function(...)
		w5 = tostring
		_state = 49
	end,
	[49] = function(...)
		w6 = 73
		_state = 50
	end,
	[50] = function(...)
		_state = 51
	end,
	[51] = function(...)
		_state = 52
	end,
	[52] = function(...)
		R1[7][1] = cap_d0_1.PlayingPlayers
		_state = 53
	end,
	[53] = function(...)
		T1["75_52_1"] = table.pack(w5(R1[7][1]))
		w5 = T1["75_52_1"][1]
		_state = 54
	end,
	[54] = function(...)
		w4 = "Playing People: " .. w5
		_state = 55
	end,
	[55] = function(...)
		T1["77_54_1"] = table.pack(w2(w3, w4))
		_state = 56
	end,
	[56] = function(...)
		w2 = cap_d0_2.Elm
		_state = 57
	end,
	[57] = function(...)
		w4 = w2.PlayerDefenseSelectDropdown
		_state = 58
	end,
	[58] = function(...)
		w3 = w4
		w2 = w4.Refresh
		w800003 = w4
		_state = 59
	end,
	[59] = function(...)
		w4 = cap_d0_3.UpdatePlayersList
		_state = 60
	end,
	[60] = function(...)
		w6 = 59
		_state = 61
	end,
	[61] = function(...)
		_state = 62
	end,
	[62] = function(...)
		_state = 63
	end,
	[63] = function(...)
		T1["60_62_1"] = table.pack(w4())
		w4 = table.pack(table.unpack(T1["60_62_1"], 1, T1["60_62_1"].n))
		_state = 64
	end,
	[64] = function(...)
		T1["61_63_1"] = table.pack(w2(w3, table.unpack(T1["60_62_1"], 1, T1["60_62_1"].n)))
		_state = 65
	end,
	[65] = function(...)
		w2 = cap_d0_2.Elm
		_state = 66
	end,
	[66] = function(...)
		w4 = w2.PlayerOwnershipSelectDropdown
		_state = 67
	end,
	[67] = function(...)
		w3 = w4
		w2 = w4.Refresh
		w800003 = w4
		_state = 68
	end,
	[68] = function(...)
		w4 = cap_d0_3.UpdatePlayersList
		_state = 69
	end,
	[69] = function(...)
		w6 = 248
		_state = 70
	end,
	[70] = function(...)
		_state = 71
	end,
	[71] = function(...)
		_state = 72
	end,
	[72] = function(...)
		T1["249_71_1"] = table.pack(w4())
		w4 = table.pack(table.unpack(T1["249_71_1"], 1, T1["249_71_1"].n))
		_state = 73
	end,
	[73] = function(...)
		T1["250_72_1"] = table.pack(w2(w3, table.unpack(T1["249_71_1"], 1, T1["249_71_1"].n)))
		_state = 74
	end,
	[74] = function(...)
		w2 = cap_d0_2.Elm
		_state = 75
	end,
	[75] = function(...)
		w4 = w2.PlayerBlobmanSelectDropdown
		_state = 76
	end,
	[76] = function(...)
		w3 = w4
		w2 = w4.Refresh
		w800003 = w4
		_state = 77
	end,
	[77] = function(...)
		w4 = cap_d0_3.UpdatePlayersList
		_state = 78
	end,
	[78] = function(...)
		_state = 79
	end,
	[79] = function(...)
		w6 = 234
		_state = 80
	end,
	[80] = function(...)
		_state = 81
	end,
	[81] = function(...)
		_state = 82
	end,
	[82] = function(...)
		T1["235_81_1"] = table.pack(w4())
		w4 = table.pack(table.unpack(T1["235_81_1"], 1, T1["235_81_1"].n))
		_state = 83
	end,
	[83] = function(...)
		T1["236_82_1"] = table.pack(w2(w3, table.unpack(T1["235_81_1"], 1, T1["235_81_1"].n)))
		_state = 84
	end,
	[84] = function(...)
		w2 = w9.DisplayName
		_state = 85
	end,
	[85] = function(...)
		w4 = w9.Name
		_state = 86
	end,
	[86] = function(...)
		w4 ..= "))"
		_state = 87
	end,
	[87] = function(...)
		w5 = w800001
		_state = 88
	end,
	[88] = function(...)
		_state = 89
	end,
	[89] = function(...)
		_state = 90
	end,
	[90] = function(...)
		R1[7][1] = w800002
		_state = 91
	end,
	[91] = function(...)
		T1["244_90_1"] = table.pack(bit32.band(R1[7][1], 4294967295))
		T1["244_90_2"] = table.pack(bit32.band(w5, 4294967295))
		T1["244_90_3"] = table.pack(bit32.band(T1["244_90_1"][1], 65535))
		T1["244_90_4"] = table.pack(bit32.rshift(T1["244_90_1"][1], 16))
		T1["244_90_5"] = table.pack(bit32.band(T1["244_90_2"][1], 65535))
		T1["244_90_6"] = table.pack(bit32.rshift(T1["244_90_2"][1], 16))
		T1["244_90_7"] = table.pack(bit32.band(T1["244_90_3"][1] * T1["244_90_6"][1] + T1["244_90_4"][1] * T1["244_90_5"][1], 65535))
		T1["244_90_8"] = table.pack(bit32.lshift(T1["244_90_7"][1], 16))
		T1["244_90_9"] = table.pack(bit32.band(T1["244_90_3"][1] * T1["244_90_5"][1] + T1["244_90_8"][1], 4294967295))
		w5 = T1["244_90_9"][1] % 4294967296 - T1["244_90_9"][1] % 4294967296 % 1
		_state = 92
	end,
	[92] = function(...)
		w800002 = w5
		_state = 93
	end,
	[93] = function(...)
		_state = 94
	end,
	[94] = function(...)
		w6 = 224
		_state = 95
	end,
	[95] = function(...)
		_state = 96
	end,
	[96] = function(...)
		_state = 97
	end,
	[97] = function(...)
		w3 = " ((" .. w4
		_state = 98
	end,
	[98] = function(...)
		w5 = w2 .. w3
		_state = 99
	end,
	[99] = function(...)
		w2 = cap_d0_1.FigureList
		_state = 100
	end,
	[100] = function(...)
		_state = 101
	end,
	[101] = function(...)
		w3 = #w2
		_state = 102
	end,
	[102] = function(...)
		w2 = 1
		_state = 103
	end,
	[103] = function(...)
		w6 = 232
		_state = 104
	end,
	[104] = function(...)
		_state = 105
	end,
	[105] = function(...)
		_state = 106
	end,
	[106] = function(...)
		w4 = 1
		_state = 107
	end,
	[107] = function(...)
		P1["D_1"] = w4 + 0
		P1["M_1"] = w3 + 0
		P1["G_1"] = w2 - P1["D_1"]
		_state = 108
	end,
	[108] = function(...)
		w2 = false
		_state = 109
	end,
	[109] = function(...)
		P1["G_1"] = P1["G_1"] + P1["D_1"]
		if P1["D_1"] <= 0 then
			_state = 110
		else
			_state = 111
		end
	end,
	[110] = function(...)
		if P1["G_1"] >= P1["M_1"] then
			_state = 112
		else
			_state = 113
		end
	end,
	[111] = function(...)
		if P1["G_1"] <= P1["M_1"] then
			_state = 116
		else
			_state = 117
		end
	end,
	[112] = function(...)
		w3 = P1["G_1"]
		_state = 114
	end,
	[113] = function(...)
		_state = 115
	end,
	[114] = function(...)
		w4 = cap_d0_1.FigureList
		_state = 119
	end,
	[115] = function(...)
		P1["G_1"] = P1["G_0"]
		P1["M_1"] = P1["M_0"]
		P1["D_1"] = P1["D_0"]
		P1["t_1"] = P1["t_0"]
		_state = 118
	end,
	[116] = function(...)
		w3 = P1["G_1"]
		_state = 114
	end,
	[117] = function(...)
		_state = 115
	end,
	[118] = function(...)
		_state = 120
	end,
	[119] = function(...)
		w3 = w4[w3]
		_state = 121
	end,
	[120] = function(...)
		w2 = cap_d0_1.FigureList
		_state = 122
	end,
	[121] = function(...)
		_state = 123
	end,
	[122] = function(...)
		w3 = cap_d0_1.FigureList
		_state = 124
	end,
	[123] = function(...)
		if w3 ~= w5 then
			_state = 125
		else
			_state = 126
		end
	end,
	[124] = function(...)
		w3 = #w3
		_state = 128
	end,
	[125] = function(...)
		_state = 108
	end,
	[126] = function(...)
		_state = 127
	end,
	[127] = function(...)
		_state = 129
	end,
	[128] = function(...)
		w3 += 1
		_state = 130
	end,
	[129] = function(...)
		w6 = 201
		_state = 131
	end,
	[130] = function(...)
		w2[w3] = w5
		_state = 132
	end,
	[131] = function(...)
		_state = 133
	end,
	[132] = function(...)
		w6 = 211
		_state = 134
	end,
	[133] = function(...)
		_state = 135
	end,
	[134] = function(...)
		_state = 136
	end,
	[135] = function(...)
		w2 = true
		_state = 137
	end,
	[136] = function(...)
		_state = 138
	end,
	[137] = function(...)
		w6 = 222
		_state = 139
	end,
	[138] = function(...)
		w2 = cap_d0_2.Elm
		_state = 140
	end,
	[139] = function(...)
		w800003 = 2508666104
		_state = 139
	end,
	[140] = function(...)
		w4 = w2.FigureListDropdown
		_state = 141
	end,
	[141] = function(...)
		w3 = w4
		w2 = w4.Refresh
		w800003 = w4
		_state = 142
	end,
	[142] = function(...)
		w4 = cap_d0_1.FigureList
		_state = 143
	end,
	[143] = function(...)
		T1["216_134_1"] = table.pack(w2(w3, w4))
		_state = 144
	end,
	[144] = function(...)
		w2 = task.spawn
		_state = 145
	end,
	[145] = function(...)
		R1[7][1] = 131704688
		_state = 146
	end,
	[146] = function(...)
		_state = 147
	end,
	[147] = function(...)
		_state = 148
	end,
	[148] = function(...)
		w3 = (function(cap_d1_1, cap_d1_7)
		return function(...)
		local u2, u3, u4, u5, u8, u10, u800001
		local T2, P2 = {}, {}
		u4 = workspace
		u3 = u4
		u2 = u4.WaitForChild
		u800001 = u4
		u4 = cap_d1_1.Name
		u4 ..= "SpawnedInToys"
		T2["12_4_1"] = table.pack(u2(u3, u4))
		u2 = T2["12_4_1"][1]
		u800001 = 2
		u3 = cap_d1_7[1]
		u8 = 16
		u3 = 218893101
		u10 = cap_d0_3.AddConnection
		u3 = cap_d1_1.Name
		u3 ..= "ToysChildAddedConn"
		u4 = u2.ChildAdded
		u5 = function(...)
		local s1, s31, s32, s33, s34, s800001, s800002, s800003
		local T3, P3 = {}, {}
		local _state = 1
		local _varargs = table.pack(...)
		local _handlers = {
			[1] = function(...)
				_state = 2
			end,
			[2] = function(...)
				s31 = ...
				s800001 = 31
				_state = 3
			end,
			[3] = function(...)
				s1 = 3323059482
				_state = 4
			end,
			[4] = function(...)
				s800002 = s1
				_state = 5
			end,
			[5] = function(...)
				s1 = 2212280097
				_state = 6
			end,
			[6] = function(...)
				s800003 = s1
				_state = 7
			end,
			[7] = function(...)
				s1 = cap_d0_4.ESPStickyEn
				_state = 8
			end,
			[8] = function(...)
				_state = 9
			end,
			[9] = function(...)
				_state = 10
			end,
			[10] = function(...)
				if s1 then
					_state = 11
				else
					_state = 12
				end
			end,
			[11] = function(...)
				_state = 13
			end,
			[12] = function(...)
				_state = 14
			end,
			[13] = function(...)
				s33 = s31
				s32 = s31.IsA
				s800001 = s31
				_state = 16
			end,
			[14] = function(...)
				_state = 15
			end,
			[15] = function(...)
				s1 = cap_d0_1.PalletUseCustom
				_state = 17
			end,
			[16] = function(...)
				s34 = "Model"
				_state = 18
			end,
			[17] = function(...)
				if s1 then
					_state = 19
				else
					_state = 20
				end
			end,
			[18] = function(...)
				T3["86_15_1"] = table.pack(s32(s33, s34))
				s32 = T3["86_15_1"][1]
				s800001 = 2
				_state = 23
			end,
			[19] = function(...)
				_state = 21
			end,
			[20] = function(...)
				_state = 22
			end,
			[21] = function(...)
				s1 = s31.Name
				_state = 25
			end,
			[22] = function(...)
				_state = 24
			end,
			[23] = function(...)
				if s32 then
					_state = 26
				else
					_state = 27
				end
			end,
			[24] = function(...)
				s1 = cap_d0_4.RemoveAllFoodEn
				_state = 30
			end,
			[25] = function(...)
				s800001 = 3323118929
				_state = 25
			end,
			[26] = function(...)
				_state = 28
			end,
			[27] = function(...)
				_state = 29
			end,
			[28] = function(...)
				s1 = s31.Name
				_state = 31
			end,
			[29] = function(...)
				_state = 15
			end,
			[30] = function(...)
				if s1 then
					_state = 32
				else
					_state = 33
				end
			end,
			[31] = function(...)
				s33 = s1
				s32 = s1.match
				s800001 = s1
				_state = 36
			end,
			[32] = function(...)
				_state = 34
			end,
			[33] = function(...)
				_state = 35
			end,
			[34] = function(...)
				s800001 = 3323118929
				_state = 34
			end,
			[35] = function(...)
				return table.pack()
			end,
			[36] = function(...)
				s34 = "Tool"
				_state = 37
			end,
			[37] = function(...)
				T3["160_28_1"] = table.pack(s32(s33, s34))
				s32 = T3["160_28_1"][1]
				s800001 = 2
				_state = 38
			end,
			[38] = function(...)
				s800001 = 2212411483
				_state = 38
			end,
		}
		while true do
			local _f = _handlers[_state]
			if not _f then
				warn("[deobf] unreachable _state " .. tostring(_state))
				return
			end
			local _r = _f(table.unpack(_varargs, 1, _varargs.n))
			if _r then
				return table.unpack(_r, 1, _r.n)
			end
		end
		end
		u2 = u10
		T2["33_21_1"] = table.pack(u2(u3, u4, u5))
		u800001 = 3
		return
		end
		end)(w9, R1[7])
		_state = 149
	end,
	[149] = function(...)
		R1[7][1] = 93927108
		_state = 150
	end,
	[150] = function(...)
		T1["129_141_1"] = table.pack(w2(w3))
		_state = 151
	end,
	[151] = function(...)
		w2 = cap_d0_3.AddConnection
		_state = 152
	end,
	[152] = function(...)
		w3 = w9.Name
		_state = 153
	end,
	[153] = function(...)
		w6 = 186
		_state = 154
	end,
	[154] = function(...)
		_state = 155
	end,
	[155] = function(...)
		_state = 156
	end,
	[156] = function(...)
		w3 ..= "CharacterAddedConn"
		_state = 157
	end,
	[157] = function(...)
		w4 = w9.CharacterAdded
		_state = 158
	end,
	[158] = function(...)
		R1[15][1] = 443072356
		_state = 159
	end,
	[159] = function(...)
		w5 = (function(cap_d1_3, cap_d1_5)
		return function(...)
		local u2, u3, u4, u5, u10, u11
		local T2, P2 = {}, {}
		u11 = ...
		u2 = task.spawn
		u3 = (function(cap_d2_5)
		return function(...)
		local s2, s5, s6, s7, s8, s10
		local T3, P3 = {}, {}
		local _state = 1
		local _varargs = table.pack(...)
		local _handlers = {
			[1] = function(...)
				s5 = task.wait
				_state = 2
			end,
			[2] = function(...)
				T3["8_1_1"] = table.pack(s5(0.1))
				_state = 3
			end,
			[3] = function(...)
				s5 = cap_d0_4.ESPPlayersEn
				_state = 4
			end,
			[4] = function(...)
				if s5 then
					_state = 5
				else
					_state = 6
				end
			end,
			[5] = function(...)
				_state = 7
			end,
			[6] = function(...)
				_state = 8
			end,
			[7] = function(...)
				_state = 9
			end,
			[8] = function(...)
				return table.pack()
			end,
			[9] = function(...)
				_state = 10
			end,
			[10] = function(...)
				s5 = cap_d0_1.PlayersESP
				_state = 11
			end,
			[11] = function(...)
				s6 = cap_d0_1.PlayersESP
				_state = 12
			end,
			[12] = function(...)
				s6 = #s6
				_state = 13
			end,
			[13] = function(...)
				s7 = s6 + 1
				_state = 14
			end,
			[14] = function(...)
				s8 = cap_d1_3
				_state = 15
			end,
			[15] = function(...)
				s2 = 44
				_state = 16
			end,
			[16] = function(...)
				_state = 17
			end,
			[17] = function(...)
				_state = 18
			end,
			[18] = function(...)
				s5[s7] = s8
				_state = 19
			end,
			[19] = function(...)
				s10 = cap_d0_3.CreateESP
				_state = 20
			end,
			[20] = function(...)
				s5 = string.format
				_state = 21
			end,
			[21] = function(...)
				s7 = cap_d1_3.DisplayName
				_state = 22
			end,
			[22] = function(...)
				s8 = cap_d1_3
				_state = 23
			end,
			[23] = function(...)
				s6 = not s6
				_state = 24
			end,
			[24] = function(...)
				s6 = not s6
				_state = 25
			end,
			[25] = function(...)
				if s6 then
					_state = 26
				else
					_state = 27
				end
			end,
			[26] = function(...)
				_state = 28
			end,
			[27] = function(...)
				_state = 29
			end,
			[28] = function(...)
				_state = 31
			end,
			[29] = function(...)
				_state = 30
			end,
			[30] = function(...)
				s2 = 54
				_state = 32
			end,
			[31] = function(...)
				s2 = 16
				_state = 33
			end,
			[32] = function(...)
				_state = 34
			end,
			[33] = function(...)
				_state = 35
			end,
			[34] = function(...)
				_state = 10
			end,
			[35] = function(...)
				_state = 36
			end,
			[36] = function(...)
				s8 = s8.Name
				_state = 37
			end,
			[37] = function(...)
				s6 = "%s (%s)"
				_state = 38
			end,
			[38] = function(...)
				_state = 39
			end,
			[39] = function(...)
				_state = 40
			end,
			[40] = function(...)
				T3["36_35_1"] = table.pack(s5(s6, s7, s8))
				s5 = table.pack(table.unpack(T3["36_35_1"], 1, T3["36_35_1"].n))
				_state = 41
			end,
			[41] = function(...)
				s6 = cap_d1_3
				_state = 42
			end,
			[42] = function(...)
				T3["38_37_1"] = table.pack(s10(s6, table.unpack(T3["36_35_1"], 1, T3["36_35_1"].n)))
				_state = 43
			end,
			[43] = function(...)
				s5 = cap_d2_5
				_state = 44
			end,
			[44] = function(...)
				_state = 45
			end,
			[45] = function(...)
				_state = 46
			end,
			[46] = function(...)
				_state = 47
			end,
			[47] = function(...)
				if s5 then
					_state = 48
				else
					_state = 49
				end
			end,
			[48] = function(...)
				_state = 50
			end,
			[49] = function(...)
				_state = 51
			end,
			[50] = function(...)
				s5 = cap_d0_3.GetHum
				_state = 53
			end,
			[51] = function(...)
				_state = 52
			end,
			[52] = function(...)
				return table.pack()
			end,
			[53] = function(...)
				s6 = cap_d2_5
				_state = 54
			end,
			[54] = function(...)
				T3["34_47_1"] = table.pack(s5(s6))
				s5 = T3["34_47_1"][1]
				_state = 55
			end,
			[55] = function(...)
				if s5 then
					_state = 56
				else
					_state = 57
				end
			end,
			[56] = function(...)
				_state = 58
			end,
			[57] = function(...)
				_state = 59
			end,
			[58] = function(...)
				_state = 60
			end,
			[59] = function(...)
				_state = 52
			end,
			[60] = function(...)
				s5 = cap_d0_3.GetHum
				_state = 61
			end,
			[61] = function(...)
				s6 = cap_d2_5
				_state = 62
			end,
			[62] = function(...)
				T3["28_53_1"] = table.pack(s5(s6))
				s5 = T3["28_53_1"][1]
				_state = 63
			end,
			[63] = function(...)
				s5.DisplayDistanceType = "None"
				_state = 64
			end,
			[64] = function(...)
				return table.pack()
			end,
		}
		while true do
			local _f = _handlers[_state]
			if not _f then
				warn("[deobf] unreachable _state " .. tostring(_state))
				return
			end
			local _r = _f(table.unpack(_varargs, 1, _varargs.n))
			if _r then
				return table.unpack(_r, 1, _r.n)
			end
		end
		end
		end)(u11)
		T2["27_5_1"] = table.pack(u2(u3))
		u2 = task.wait
		u10 = 2
		T2["3_10_1"] = table.pack(u2(0.45))
		u2 = cap_d0_3.AddConnection
		u3 = cap_d1_3.Name
		u4 = cap_d1_5[1]
		u4 += 75642106
		u10 = 30
		u3 ..= "PCLDAddedConn"
		u4 = workspace.ChildAdded
		u5 = function(...)
		local s2, s3, s4, s5, s6, s14, s800001, s810001
		local T3, P3 = {}, {}
		s14 = ...
		s800001 = 14
		s2 = s14.Name
		if s2 ~= "PlayerCharacterLocationDetector" then
			return
		else
			s6 = 20
			s2 = string.format
			s4 = cap_d1_3.DisplayName
			s5 = cap_d1_3.Name
			s3 = "%s (%s) PCLD"
			T3["7_15_1"] = table.pack(s2(s3, s4, s5))
			s810001 = s2
			s2 = T3["7_15_1"][1]
			s800001 = s810001
			s14.Name = s2
			s2 = cap_d0_3.RemoveConnection
			s3 = cap_d1_3.Name
			s3 ..= "PCLDAddedConn"
			T3["19_21_1"] = table.pack(s2(s3))
			return
		end
		end
		T2["36_28_1"] = table.pack(u2(u3, u4, u5))
		return
		end
		end)(w9, R1[15])
		_state = 160
	end,
	[160] = function(...)
		w11 = w800002
		_state = 161
	end,
	[161] = function(...)
		w11 = 264354501
		_state = 162
	end,
	[162] = function(...)
		w6 = 136
		_state = 163
	end,
	[163] = function(...)
		_state = 164
	end,
	[164] = function(...)
		_state = 165
	end,
	[165] = function(...)
		w12 = w800002
		_state = 166
	end,
	[166] = function(...)
		w12 += 524319110
		_state = 167
	end,
	[167] = function(...)
		w12 = w12 ~= 480591929
		_state = 168
	end,
	[168] = function(...)
		_state = 169
	end,
	[169] = function(...)
		_state = 170
	end,
	[170] = function(...)
		w6 = 157
		_state = 171
	end,
	[171] = function(...)
		_state = 172
	end,
	[172] = function(...)
		_state = 173
	end,
	[173] = function(...)
		w11 = 363398561
		_state = 174
	end,
	[174] = function(...)
		w6 = 116
		_state = 175
	end,
	[175] = function(...)
		_state = 176
	end,
	[176] = function(...)
		_state = 177
	end,
	[177] = function(...)
		R1[15][1] = w11
		_state = 178
	end,
	[178] = function(...)
		T1["118_169_1"] = table.pack(w2(w3, w4, w5))
		w800003 = 3
		_state = 179
	end,
	[179] = function(...)
		w2 = cap_d0_3.AddConnection
		_state = 180
	end,
	[180] = function(...)
		w3 = w9.Name
		_state = 181
	end,
	[181] = function(...)
		w3 ..= "CharRemovingConn"
		_state = 182
	end,
	[182] = function(...)
		w4 = w9.CharacterRemoving
		_state = 183
	end,
	[183] = function(...)
		w5 = (function(cap_d1_2)
		return function(...)
		local u1, u3, u5, u19, u20, u21, u22, u800001, u810001
		local T2, P2 = {}, {}
		local _state = 1
		local _varargs = table.pack(...)
		local _handlers = {
			[1] = function(...)
				u19 = ...
				u800001 = 19
				_state = 2
			end,
			[2] = function(...)
				if u19 then
					_state = 3
				else
					_state = 4
				end
			end,
			[3] = function(...)
				_state = 5
			end,
			[4] = function(...)
				_state = 6
			end,
			[5] = function(...)
				_state = 8
			end,
			[6] = function(...)
				_state = 7
			end,
			[7] = function(...)
				_state = 9
			end,
			[8] = function(...)
				u21 = u19
				u20 = u19.FindFirstChild
				u800001 = u19
				_state = 10
			end,
			[9] = function(...)
				return table.pack()
			end,
			[10] = function(...)
				u22 = "HumanoidRootPart"
				_state = 11
			end,
			[11] = function(...)
				T2["14_8_1"] = table.pack(u20(u21, u22))
				u810001 = u20
				u20 = T2["14_8_1"][1]
				u800001 = u810001
				_state = 12
			end,
			[12] = function(...)
				u19 = u20
				_state = 13
			end,
			[13] = function(...)
				_state = 14
			end,
			[14] = function(...)
				if u19 then
					_state = 15
				else
					_state = 16
				end
			end,
			[15] = function(...)
				_state = 17
			end,
			[16] = function(...)
				_state = 18
			end,
			[17] = function(...)
				_state = 19
			end,
			[18] = function(...)
				_state = 9
			end,
			[19] = function(...)
				u1 = cap_d0_1.LastPlayerPositions
				_state = 20
			end,
			[20] = function(...)
				u3 = cap_d1_2.Name
				_state = 21
			end,
			[21] = function(...)
				u5 = u19.CFrame
				_state = 22
			end,
			[22] = function(...)
				u1[u3] = u5
				_state = 23
			end,
			[23] = function(...)
				return table.pack()
			end,
		}
		while true do
			local _f = _handlers[_state]
			if not _f then
				warn("[deobf] unreachable _state " .. tostring(_state))
				return
			end
			local _r = _f(table.unpack(_varargs, 1, _varargs.n))
			if _r then
				return table.unpack(_r, 1, _r.n)
			end
		end
		end
		end)(w9)
		_state = 184
	end,
	[184] = function(...)
		T1["124_175_1"] = table.pack(w2(w3, w4, w5))
		w800003 = 3
		_state = 185
	end,
	[185] = function(...)
		w6 = 180
		_state = 186
	end,
	[186] = function(...)
		_state = 187
	end,
	[187] = function(...)
		_state = 188
	end,
	[188] = function(...)
		w5 = cap_d0_1.SelectedPlayer
		_state = 189
	end,
	[189] = function(...)
		w2 = table.find
		_state = 190
	end,
	[190] = function(...)
		w3 = cap_d0_1.BlobmanPlayers
		_state = 191
	end,
	[191] = function(...)
		w4 = w9.Name
		_state = 192
	end,
	[192] = function(...)
		T1["185_183_1"] = table.pack(w2(w3, w4))
		w810001 = w2
		w2 = T1["185_183_1"][1]
		w800003 = w810001
		_state = 193
	end,
	[193] = function(...)
		if w2 then
			_state = 194
		else
			_state = 195
		end
	end,
	[194] = function(...)
		_state = 196
	end,
	[195] = function(...)
		_state = 197
	end,
	[196] = function(...)
		w800003 = 2508666104
		_state = 196
	end,
	[197] = function(...)
		w2 = table.find
		_state = 198
	end,
	[198] = function(...)
		w3 = cap_d0_1.SelectedPlayersTargetNames
		_state = 199
	end,
	[199] = function(...)
		w4 = w9.Name
		_state = 200
	end,
	[200] = function(...)
		T1["110_189_1"] = table.pack(w2(w3, w4))
		w810001 = w2
		w2 = T1["110_189_1"][1]
		w800003 = w810001
		_state = 201
	end,
	[201] = function(...)
		_state = 202
	end,
	[202] = function(...)
		_state = 203
	end,
	[203] = function(...)
		if w2 then
			_state = 204
		else
			_state = 205
		end
	end,
	[204] = function(...)
		_state = 206
	end,
	[205] = function(...)
		_state = 207
	end,
	[206] = function(...)
		w800003 = 2508666104
		_state = 206
	end,
	[207] = function(...)
		if w5 then
			_state = 208
		else
			_state = 209
		end
	end,
	[208] = function(...)
		_state = 210
	end,
	[209] = function(...)
		_state = 211
	end,
	[210] = function(...)
		w2 = w5.Name
		_state = 212
	end,
	[211] = function(...)
		w800003 = 2508666104
		_state = 211
	end,
	[212] = function(...)
		if w2 then
			_state = 213
		else
			_state = 214
		end
	end,
	[213] = function(...)
		_state = 215
	end,
	[214] = function(...)
		_state = 216
	end,
	[215] = function(...)
		_state = 217
	end,
	[216] = function(...)
		w800003 = 2508666104
		_state = 216
	end,
	[217] = function(...)
		_state = 218
	end,
	[218] = function(...)
		w2 = w9.Name
		_state = 219
	end,
	[219] = function(...)
		w3 = w5.Name
		_state = 220
	end,
	[220] = function(...)
		w12 = w3
		w11 = w3.split
		w800003 = w3
		_state = 221
	end,
	[221] = function(...)
		w13 = " "
		_state = 222
	end,
	[222] = function(...)
		T1["166_205_1"] = table.pack(w11(w12, w13))
		w11 = T1["166_205_1"][1]
		w800003 = 2
		_state = 223
	end,
	[223] = function(...)
		w6 = 133
		_state = 224
	end,
	[224] = function(...)
		_state = 225
	end,
	[225] = function(...)
		_state = 226
	end,
	[226] = function(...)
		w3 = w11[1]
		_state = 227
	end,
	[227] = function(...)
		if w2 ~= w3 then
			_state = 228
		else
			_state = 229
		end
	end,
	[228] = function(...)
		_state = 230
	end,
	[229] = function(...)
		_state = 231
	end,
	[230] = function(...)
		return table.pack()
	end,
	[231] = function(...)
		_state = 232
	end,
	[232] = function(...)
		w6 = 89
		_state = 233
	end,
	[233] = function(...)
		_state = 234
	end,
	[234] = function(...)
		_state = 235
	end,
	[235] = function(...)
		w2 = cap_d0_7.TheWorstULogger
		_state = 236
	end,
	[236] = function(...)
		w4 = w2.Window
		_state = 237
	end,
	[237] = function(...)
		w3 = w4
		w2 = w4.CreateLabel
		w800003 = w4
		_state = 238
	end,
	[238] = function(...)
		w4 = w9.DisplayName
		_state = 239
	end,
	[239] = function(...)
		w4 ..= " <font color=\"rgb(111, 252, 46)\"><b>joined</b></font>"
		_state = 240
	end,
	[240] = function(...)
		T1["95_221_1"] = table.pack(w2(w3, w4))
		_state = 241
	end,
	[241] = function(...)
		w2 = cap_d0_7.TheWorstULogger
		_state = 242
	end,
	[242] = function(...)
		w3 = w800002
		_state = 243
	end,
	[243] = function(...)
		w800003 = 3861048905
		_state = 243
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129, v127, v134, v133, v130, v125, v122)
R[3][1] = "PlayerAddedConn"
T["28437_4671_1"] = table.pack(v2(R[3][1], v4, R[5][1]))
v800001 = 3
v2 = v134.AddConnection
R[3][1] = v124.Players
v132 = 28039
v4 = R[3][1].PlayerRemoving
R[5][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6)
return function(...)
local w1, w2, w3, w5, w7, w11, w20, w21, w22, w23, w25, w800001, w800002, w800003, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w20 = ...
		w800001 = 20
		_state = 2
	end,
	[2] = function(...)
		w1 = 4050250895
		_state = 3
	end,
	[3] = function(...)
		w800002 = w1
		_state = 4
	end,
	[4] = function(...)
		w1 = 2290316444
		_state = 5
	end,
	[5] = function(...)
		w800003 = w1
		_state = 6
	end,
	[6] = function(...)
		w11 = 257
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		_state = 9
	end,
	[9] = function(...)
		w1 = cap_d0_1
		_state = 10
	end,
	[10] = function(...)
		w3 = cap_d0_1.PlayingPlayers
		_state = 11
	end,
	[11] = function(...)
		w3 -= 1
		_state = 12
	end,
	[12] = function(...)
		w1.PlayingPlayers = w3
		_state = 13
	end,
	[13] = function(...)
		w1 = cap_d0_2.Elm
		_state = 14
	end,
	[14] = function(...)
		w11 = 0
		_state = 15
	end,
	[15] = function(...)
		_state = 16
	end,
	[16] = function(...)
		_state = 17
	end,
	[17] = function(...)
		w3 = w1.AllPlayersLabel
		_state = 18
	end,
	[18] = function(...)
		w2 = w3
		w1 = w3.Set
		w800001 = w3
		_state = 19
	end,
	[19] = function(...)
		w5 = tostring
		_state = 20
	end,
	[20] = function(...)
		w7 = cap_d0_1.PlayingPlayers
		_state = 21
	end,
	[21] = function(...)
		T1["5_20_1"] = table.pack(w5(w7))
		w5 = T1["5_20_1"][1]
		_state = 22
	end,
	[22] = function(...)
		w3 = "Playing People: " .. w5
		_state = 23
	end,
	[23] = function(...)
		_state = 24
	end,
	[24] = function(...)
		w11 = 239
		_state = 25
	end,
	[25] = function(...)
		_state = 26
	end,
	[26] = function(...)
		_state = 27
	end,
	[27] = function(...)
		T1["240_26_1"] = table.pack(w1(w2, w3))
		_state = 28
	end,
	[28] = function(...)
		w1 = cap_d0_2.Elm
		_state = 29
	end,
	[29] = function(...)
		w3 = w1.PlayerDefenseSelectDropdown
		_state = 30
	end,
	[30] = function(...)
		w2 = w3
		w1 = w3.Refresh
		w800001 = w3
		_state = 31
	end,
	[31] = function(...)
		w3 = cap_d0_3.UpdatePlayersList
		_state = 32
	end,
	[32] = function(...)
		T1["245_31_1"] = table.pack(w3())
		w3 = table.pack(table.unpack(T1["245_31_1"], 1, T1["245_31_1"].n))
		_state = 33
	end,
	[33] = function(...)
		T1["246_32_1"] = table.pack(w1(w2, table.unpack(T1["245_31_1"], 1, T1["245_31_1"].n)))
		_state = 34
	end,
	[34] = function(...)
		_state = 35
	end,
	[35] = function(...)
		w11 = 45
		_state = 36
	end,
	[36] = function(...)
		_state = 37
	end,
	[37] = function(...)
		_state = 38
	end,
	[38] = function(...)
		w1 = cap_d0_2.Elm
		_state = 39
	end,
	[39] = function(...)
		w3 = w1.PlayerOwnershipSelectDropdown
		_state = 40
	end,
	[40] = function(...)
		w2 = w3
		w1 = w3.Refresh
		w800001 = w3
		_state = 41
	end,
	[41] = function(...)
		w3 = cap_d0_3.UpdatePlayersList
		_state = 42
	end,
	[42] = function(...)
		T1["50_41_1"] = table.pack(w3())
		w3 = table.pack(table.unpack(T1["50_41_1"], 1, T1["50_41_1"].n))
		_state = 43
	end,
	[43] = function(...)
		T1["51_42_1"] = table.pack(w1(w2, table.unpack(T1["50_41_1"], 1, T1["50_41_1"].n)))
		_state = 44
	end,
	[44] = function(...)
		w1 = w800002
		_state = 45
	end,
	[45] = function(...)
		w1 += 90735195
		_state = 46
	end,
	[46] = function(...)
		w1 = w1 == 158722806
		_state = 47
	end,
	[47] = function(...)
		w11 = 232
		_state = 48
	end,
	[48] = function(...)
		_state = 49
	end,
	[49] = function(...)
		_state = 50
	end,
	[50] = function(...)
		_state = 51
	end,
	[51] = function(...)
		_state = 52
	end,
	[52] = function(...)
		_state = 53
	end,
	[53] = function(...)
		w11 = 27
		_state = 54
	end,
	[54] = function(...)
		_state = 55
	end,
	[55] = function(...)
		_state = 56
	end,
	[56] = function(...)
		w1 = cap_d0_2.Elm
		_state = 57
	end,
	[57] = function(...)
		w3 = w1.PlayerBlobmanSelectDropdown
		_state = 58
	end,
	[58] = function(...)
		w2 = w3
		w1 = w3.Refresh
		w800001 = w3
		_state = 59
	end,
	[59] = function(...)
		w3 = cap_d0_3.UpdatePlayersList
		_state = 60
	end,
	[60] = function(...)
		T1["32_59_1"] = table.pack(w3())
		w3 = table.pack(table.unpack(T1["32_59_1"], 1, T1["32_59_1"].n))
		_state = 61
	end,
	[61] = function(...)
		T1["33_60_1"] = table.pack(w1(w2, table.unpack(T1["32_59_1"], 1, T1["32_59_1"].n)))
		_state = 62
	end,
	[62] = function(...)
		w1 = cap_d0_1
		_state = 63
	end,
	[63] = function(...)
		w2 = w800002
		_state = 64
	end,
	[64] = function(...)
		w11 = 23
		_state = 65
	end,
	[65] = function(...)
		_state = 66
	end,
	[66] = function(...)
		_state = 67
	end,
	[67] = function(...)
		w3 = w800003
		_state = 68
	end,
	[68] = function(...)
		w2 = w3 // w2
		_state = 69
	end,
	[69] = function(...)
		w800003 = w2
		_state = 70
	end,
	[70] = function(...)
		_state = 71
	end,
	[71] = function(...)
		w1 = w1.FigureList
		_state = 72
	end,
	[72] = function(...)
		w1 = #w1
		_state = 73
	end,
	[73] = function(...)
		w2 = 1
		w3 = -1
		_state = 74
	end,
	[74] = function(...)
		_state = 75
	end,
	[75] = function(...)
		P1["D_1"] = w3 + 0
		P1["M_1"] = w2 + 0
		P1["G_1"] = w1 - P1["D_1"]
		_state = 76
	end,
	[76] = function(...)
		P1["G_1"] = P1["G_1"] + P1["D_1"]
		if P1["D_1"] <= 0 then
			_state = 77
		else
			_state = 78
		end
	end,
	[77] = function(...)
		if P1["G_1"] >= P1["M_1"] then
			_state = 79
		else
			_state = 80
		end
	end,
	[78] = function(...)
		if P1["G_1"] <= P1["M_1"] then
			_state = 83
		else
			_state = 84
		end
	end,
	[79] = function(...)
		w1 = P1["G_1"]
		_state = 81
	end,
	[80] = function(...)
		_state = 82
	end,
	[81] = function(...)
		w2 = cap_d0_1.FigureList
		_state = 86
	end,
	[82] = function(...)
		P1["G_1"] = P1["G_0"]
		P1["M_1"] = P1["M_0"]
		P1["D_1"] = P1["D_0"]
		P1["t_1"] = P1["t_0"]
		_state = 85
	end,
	[83] = function(...)
		w1 = P1["G_1"]
		_state = 81
	end,
	[84] = function(...)
		_state = 82
	end,
	[85] = function(...)
		w1 = cap_d0_2.Elm
		_state = 87
	end,
	[86] = function(...)
		w2 = w2[w1]
		_state = 88
	end,
	[87] = function(...)
		w2 = w800002
		_state = 89
	end,
	[88] = function(...)
		w3 = w20.DisplayName
		_state = 90
	end,
	[89] = function(...)
		w2 += 144576100
		_state = 91
	end,
	[90] = function(...)
		w7 = w20.Name
		_state = 92
	end,
	[91] = function(...)
		w2 = w2 == 476764489
		_state = 93
	end,
	[92] = function(...)
		w7 ..= "))"
		_state = 94
	end,
	[93] = function(...)
		_state = 95
	end,
	[94] = function(...)
		_state = 96
	end,
	[95] = function(...)
		_state = 97
	end,
	[96] = function(...)
		w11 = 226
		_state = 98
	end,
	[97] = function(...)
		_state = 99
	end,
	[98] = function(...)
		_state = 100
	end,
	[99] = function(...)
		_state = 101
	end,
	[100] = function(...)
		_state = 102
	end,
	[101] = function(...)
		w11 = 61
		_state = 103
	end,
	[102] = function(...)
		w5 = " ((" .. w7
		_state = 104
	end,
	[103] = function(...)
		_state = 105
	end,
	[104] = function(...)
		w3 ..= w5
		_state = 106
	end,
	[105] = function(...)
		_state = 107
	end,
	[106] = function(...)
		if w2 ~= w3 then
			_state = 108
		else
			_state = 109
		end
	end,
	[107] = function(...)
		w3 = w1.FigureListDropdown
		_state = 111
	end,
	[108] = function(...)
		_state = 76
	end,
	[109] = function(...)
		_state = 110
	end,
	[110] = function(...)
		w11 = 222
		_state = 112
	end,
	[111] = function(...)
		w11 = 179
		_state = 113
	end,
	[112] = function(...)
		_state = 114
	end,
	[113] = function(...)
		_state = 115
	end,
	[114] = function(...)
		_state = 116
	end,
	[115] = function(...)
		_state = 117
	end,
	[116] = function(...)
		w2 = table.remove
		_state = 118
	end,
	[117] = function(...)
		w2 = w3
		w1 = w3.Refresh
		w800001 = w3
		_state = 119
	end,
	[118] = function(...)
		w3 = cap_d0_1.FigureList
		_state = 120
	end,
	[119] = function(...)
		w3 = cap_d0_1.FigureList
		_state = 121
	end,
	[120] = function(...)
		w800001 = 83
		_state = 120
	end,
	[121] = function(...)
		T1["182_112_1"] = table.pack(w1(w2, w3))
		_state = 122
	end,
	[122] = function(...)
		w1 = cap_d0_3.RemoveConnection
		_state = 123
	end,
	[123] = function(...)
		w2 = w20.Name
		_state = 124
	end,
	[124] = function(...)
		w2 ..= "CharacterAddedConn"
		_state = 125
	end,
	[125] = function(...)
		T1["186_116_1"] = table.pack(w1(w2))
		_state = 126
	end,
	[126] = function(...)
		w1 = cap_d0_4.LeaveESPEn
		_state = 127
	end,
	[127] = function(...)
		_state = 128
	end,
	[128] = function(...)
		_state = 129
	end,
	[129] = function(...)
		if w1 then
			_state = 130
		else
			_state = 131
		end
	end,
	[130] = function(...)
		_state = 132
	end,
	[131] = function(...)
		_state = 133
	end,
	[132] = function(...)
		w1 = task.spawn
		_state = 135
	end,
	[133] = function(...)
		w5 = cap_d0_1.SelectedPlayer
		_state = 134
	end,
	[134] = function(...)
		w1 = table.find
		_state = 136
	end,
	[135] = function(...)
		w2 = 411776554
		_state = 137
	end,
	[136] = function(...)
		w2 = cap_d0_1.BlobmanPlayers
		_state = 138
	end,
	[137] = function(...)
		w800001 = 8732
		_state = 137
	end,
	[138] = function(...)
		w3 = w20.Name
		_state = 139
	end,
	[139] = function(...)
		T1["82_128_1"] = table.pack(w1(w2, w3))
		w810001 = w1
		w1 = T1["82_128_1"][1]
		w800001 = w810001
		_state = 140
	end,
	[140] = function(...)
		_state = 141
	end,
	[141] = function(...)
		w2 = w800003
		_state = 142
	end,
	[142] = function(...)
		w2 = w2 == 323559235
		_state = 143
	end,
	[143] = function(...)
		_state = 144
	end,
	[144] = function(...)
		_state = 145
	end,
	[145] = function(...)
		_state = 146
	end,
	[146] = function(...)
		_state = 147
	end,
	[147] = function(...)
		_state = 148
	end,
	[148] = function(...)
		_state = 149
	end,
	[149] = function(...)
		w11 = 145
		_state = 150
	end,
	[150] = function(...)
		_state = 151
	end,
	[151] = function(...)
		_state = 152
	end,
	[152] = function(...)
		_state = 153
	end,
	[153] = function(...)
		_state = 154
	end,
	[154] = function(...)
		if w1 then
			_state = 155
		else
			_state = 156
		end
	end,
	[155] = function(...)
		_state = 157
	end,
	[156] = function(...)
		_state = 158
	end,
	[157] = function(...)
		w1 = cap_d0_6.TheWorstULogger
		_state = 160
	end,
	[158] = function(...)
		w1 = table.find
		_state = 159
	end,
	[159] = function(...)
		w2 = cap_d0_1.SelectedPlayersTargetNames
		_state = 161
	end,
	[160] = function(...)
		w3 = w1.Window
		_state = 162
	end,
	[161] = function(...)
		w3 = w20.Name
		_state = 163
	end,
	[162] = function(...)
		w2 = w3
		w1 = w3.CreateLabel
		w800001 = w3
		_state = 164
	end,
	[163] = function(...)
		T1["135_150_1"] = table.pack(w1(w2, w3))
		w810001 = w1
		w1 = T1["135_150_1"][1]
		w800001 = w810001
		_state = 165
	end,
	[164] = function(...)
		_state = 166
	end,
	[165] = function(...)
		if w1 then
			_state = 167
		else
			_state = 168
		end
	end,
	[166] = function(...)
		w3 = w20.DisplayName
		_state = 170
	end,
	[167] = function(...)
		_state = 157
	end,
	[168] = function(...)
		_state = 169
	end,
	[169] = function(...)
		if w5 then
			_state = 171
		else
			_state = 172
		end
	end,
	[170] = function(...)
		w3 ..= " <font color=\"rgb(39, 78, 250)\"><b>left</b></font>"
		_state = 175
	end,
	[171] = function(...)
		_state = 173
	end,
	[172] = function(...)
		_state = 174
	end,
	[173] = function(...)
		w1 = w5.Name
		_state = 177
	end,
	[174] = function(...)
		_state = 176
	end,
	[175] = function(...)
		w800001 = 6
		_state = 175
	end,
	[176] = function(...)
		w1 = cap_d0_1.TWUsersList
		_state = 178
	end,
	[177] = function(...)
		if w1 then
			_state = 179
		else
			_state = 180
		end
	end,
	[178] = function(...)
		w2 = w25
		w3 = w25
		_state = 183
	end,
	[179] = function(...)
		_state = 181
	end,
	[180] = function(...)
		_state = 182
	end,
	[181] = function(...)
		w1 = w20.Name
		_state = 184
	end,
	[182] = function(...)
		w800001 = 4050266407
		_state = 182
	end,
	[183] = function(...)
		P1["t_1"] = 2
		P1["G_1"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w1, w2, w3)
		w800001 = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w1, w2, w3)
		_state = 185
	end,
	[184] = function(...)
		w2 = w800003
		_state = 186
	end,
	[185] = function(...)
		T1["172_166_1"] = table.pack(P1["G_1"]())
		if T1["172_166_1"][1] then
			_state = 187
		else
			_state = 188
		end
	end,
	[186] = function(...)
		w2 = w2 == 0
		_state = 191
	end,
	[187] = function(...)
		w2 = T1["172_166_1"][2]
		w3 = T1["172_166_1"][3]
		w800001 = T1["172_166_1"][1]
		_state = 189
	end,
	[188] = function(...)
		w800001 = T1["172_166_1"][1]
		_state = 190
	end,
	[189] = function(...)
		w5 = w20.Name
		_state = 192
	end,
	[190] = function(...)
		return table.pack()
	end,
	[191] = function(...)
		_state = 193
	end,
	[192] = function(...)
		w5 ..= " | Premium"
		_state = 194
	end,
	[193] = function(...)
		_state = 195
	end,
	[194] = function(...)
		w5 = w3 == w5
		_state = 196
	end,
	[195] = function(...)
		w11 = 139
		_state = 197
	end,
	[196] = function(...)
		if w5 then
			_state = 198
		else
			_state = 199
		end
	end,
	[197] = function(...)
		_state = 202
	end,
	[198] = function(...)
		_state = 200
	end,
	[199] = function(...)
		_state = 201
	end,
	[200] = function(...)
		w800001 = 0
		_state = 200
	end,
	[201] = function(...)
		w7 = w20.Name
		_state = 203
	end,
	[202] = function(...)
		_state = 204
	end,
	[203] = function(...)
		w7 ..= " | Free"
		_state = 205
	end,
	[204] = function(...)
		w2 = w5.Name
		_state = 206
	end,
	[205] = function(...)
		w5 = w3 == w7
		_state = 207
	end,
	[206] = function(...)
		w11 = 124
		_state = 208
	end,
	[207] = function(...)
		if w5 then
			_state = 209
		else
			_state = 210
		end
	end,
	[208] = function(...)
		_state = 212
	end,
	[209] = function(...)
		_state = 211
	end,
	[210] = function(...)
		_state = 185
	end,
	[211] = function(...)
		w5 = table.remove
		_state = 213
	end,
	[212] = function(...)
		_state = 214
	end,
	[213] = function(...)
		w800001 = 0
		_state = 213
	end,
	[214] = function(...)
		w22 = w2
		w21 = w2.split
		w800001 = w2
		_state = 215
	end,
	[215] = function(...)
		w23 = " "
		_state = 216
	end,
	[216] = function(...)
		T1["127_191_1"] = table.pack(w21(w22, w23))
		w810001 = w21
		w21 = T1["127_191_1"][1]
		w800001 = w810001
		_state = 217
	end,
	[217] = function(...)
		w2 = w21[1]
		_state = 218
	end,
	[218] = function(...)
		if w1 ~= w2 then
			_state = 219
		else
			_state = 220
		end
	end,
	[219] = function(...)
		_state = 221
	end,
	[220] = function(...)
		_state = 222
	end,
	[221] = function(...)
		_state = 176
	end,
	[222] = function(...)
		_state = 223
	end,
	[223] = function(...)
		w11 = 101
		_state = 224
	end,
	[224] = function(...)
		_state = 225
	end,
	[225] = function(...)
		_state = 157
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129, v127, v134, v133, v130, v122)
R[3][1] = "PlayerRemovingConn"
T["28043_4690_1"] = table.pack(v2(R[3][1], v4, R[5][1]))
v800001 = 3
R[3][1] = tick
T["28045_4696_1"] = table.pack(R[3][1]())
R[3][1] = T["28045_4696_1"][1]
v129.LastKickNotify = R[3][1]
v2 = v134.AddConnection
v132 = 27388
v4 = workspace.ChildAdded
R[5][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6, cap_d0_7, cap_d0_8, cap_d0_9, cap_d0_10)
return function(...)
local w2, w3, w4, w5, w6, w7, w11, w14, w15, w16, w17, w18, w19, w800001, w800002, w800003, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w11 = ...
		w800002 = 11
		_state = 2
	end,
	[2] = function(...)
		w4 = 3862834951
		_state = 3
	end,
	[3] = function(...)
		w800001 = w4
		_state = 4
	end,
	[4] = function(...)
		w3 = 408
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w4 = 689010868
		_state = 9
	end,
	[9] = function(...)
		w800003 = w4
		_state = 10
	end,
	[10] = function(...)
		w2 = 502010871
		_state = 11
	end,
	[11] = function(...)
		w3 = 772
		_state = 12
	end,
	[12] = function(...)
		_state = 13
	end,
	[13] = function(...)
		_state = 14
	end,
	[14] = function(...)
		w4 = w11.Name
		_state = 15
	end,
	[15] = function(...)
		if w4 ~= "GrabParts" then
			_state = 16
		else
			_state = 17
		end
	end,
	[16] = function(...)
		_state = 18
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		_state = 21
	end,
	[19] = function(...)
		_state = 20
	end,
	[20] = function(...)
		w3 = 756
		_state = 22
	end,
	[21] = function(...)
		_state = 23
	end,
	[22] = function(...)
		_state = 24
	end,
	[23] = function(...)
		w4 = w11.Name
		_state = 25
	end,
	[24] = function(...)
		_state = 26
	end,
	[25] = function(...)
		_state = 27
	end,
	[26] = function(...)
		w14 = cap_d0_1.FindWaitChild
		_state = 28
	end,
	[27] = function(...)
		_state = 29
	end,
	[28] = function(...)
		w16 = "GrabPart"
		w17 = 5
		_state = 30
	end,
	[29] = function(...)
		if w4 ~= "PlayerCharacterLocationDetector" then
			_state = 31
		else
			_state = 32
		end
	end,
	[30] = function(...)
		_state = 35
	end,
	[31] = function(...)
		_state = 33
	end,
	[32] = function(...)
		_state = 34
	end,
	[33] = function(...)
		w4 = w11.Name
		_state = 37
	end,
	[34] = function(...)
		_state = 36
	end,
	[35] = function(...)
		w15 = w11
		_state = 38
	end,
	[36] = function(...)
		w3 = 0
		_state = 39
	end,
	[37] = function(...)
		w18 = w4
		w17 = w4.match
		w800002 = w4
		_state = 40
	end,
	[38] = function(...)
		T1["761_33_1"] = table.pack(w14(w15, w16, w17))
		w14 = T1["761_33_1"][1]
		w800002 = 3
		_state = 41
	end,
	[39] = function(...)
		_state = 42
	end,
	[40] = function(...)
		w19 = "PCLD"
		_state = 43
	end,
	[41] = function(...)
		w7 = w14
		_state = 44
	end,
	[42] = function(...)
		_state = 45
	end,
	[43] = function(...)
		T1["391_38_1"] = table.pack(w17(w18, w19))
		w810001 = w17
		w17 = T1["391_38_1"][1]
		w800002 = w810001
		_state = 46
	end,
	[44] = function(...)
		w800002 = 346800680
		_state = 47
	end,
	[45] = function(...)
		w3 = 13
		_state = 48
	end,
	[46] = function(...)
		_state = 49
	end,
	[47] = function(...)
		w3 = 749
		_state = 50
	end,
	[48] = function(...)
		w800002 = 3862804465
		_state = 48
	end,
	[49] = function(...)
		if w17 then
			_state = 51
		else
			_state = 52
		end
	end,
	[50] = function(...)
		_state = 55
	end,
	[51] = function(...)
		_state = 53
	end,
	[52] = function(...)
		_state = 54
	end,
	[53] = function(...)
		w4 = cap_d0_3.UnusedPCLDS
		_state = 56
	end,
	[54] = function(...)
		w800002 = 3862804465
		_state = 54
	end,
	[55] = function(...)
		_state = 57
	end,
	[56] = function(...)
		w4[w11] = true
		_state = 58
	end,
	[57] = function(...)
		w14 = cap_d0_1.FindWaitChild
		_state = 59
	end,
	[58] = function(...)
		w5 = w800003
		_state = 60
	end,
	[59] = function(...)
		w16 = "DragPart"
		w17 = 5
		_state = 61
	end,
	[60] = function(...)
		T1["17_53_1"] = table.pack(bit32.rshift(w5, 1))
		w5 = T1["17_53_1"][1]
		_state = 62
	end,
	[61] = function(...)
		w15 = w11
		_state = 63
	end,
	[62] = function(...)
		w800003 = w5
		_state = 64
	end,
	[63] = function(...)
		w800002 = 689036531
		_state = 63
	end,
	[64] = function(...)
		w5 = tostring
		_state = 65
	end,
	[65] = function(...)
		_state = 66
	end,
	[66] = function(...)
		_state = 67
	end,
	[67] = function(...)
		T1["3_60_1"] = table.pack(w5(w11))
		w5 = T1["3_60_1"][1]
		_state = 68
	end,
	[68] = function(...)
		w5 = "PCLDDestroyed" .. w5
		_state = 69
	end,
	[69] = function(...)
		w4 = cap_d0_1.AddConnection
		_state = 70
	end,
	[70] = function(...)
		w6 = w11.AncestryChanged
		_state = 71
	end,
	[71] = function(...)
		w7 = (function(cap_d1_2, cap_d1_4)
		return function(...)
		local u1, u3, u14, u22, u23
		local T2, P2 = {}, {}
		u22 = ...
		u23 = select(2, ...)
		if u23 then
			return
		else
			u1 = cap_d0_3.UnusedPCLDS
			u3 = cap_d1_2
			u1[u3] = u14
			u1 = cap_d0_1.RemoveConnection
			u3 = cap_d1_4
			T2["13_12_1"] = table.pack(u1(u3))
			return
		end
		end
		end)(w11, w5)
		_state = 72
	end,
	[72] = function(...)
		T1["8_65_1"] = table.pack(w4(w5, w6, w7))
		w800002 = 3
		_state = 73
	end,
	[73] = function(...)
		w4 = cap_d0_1.ApplyPCLDStyle
		_state = 74
	end,
	[74] = function(...)
		T1["10_67_1"] = table.pack(w4(w11))
		_state = 75
	end,
	[75] = function(...)
		w4 = w800003
		_state = 76
	end,
	[76] = function(...)
		w3 = 21
		_state = 77
	end,
	[77] = function(...)
		_state = 78
	end,
	[78] = function(...)
		_state = 79
	end,
	[79] = function(...)
		w4 -= 3950461862
		_state = 80
	end,
	[80] = function(...)
		w4 = w4 % 4294967296 - w4 % 4294967296 % 1
		_state = 81
	end,
	[81] = function(...)
		w800003 = w4
		_state = 82
	end,
	[82] = function(...)
		_state = 83
	end,
	[83] = function(...)
		w3 = 51
		_state = 84
	end,
	[84] = function(...)
		_state = 85
	end,
	[85] = function(...)
		_state = 86
	end,
	[86] = function(...)
		w4 = cap_d0_7.Root
		_state = 87
	end,
	[87] = function(...)
		_state = 88
	end,
	[88] = function(...)
		_state = 89
	end,
	[89] = function(...)
		if w4 then
			_state = 90
		else
			_state = 91
		end
	end,
	[90] = function(...)
		_state = 92
	end,
	[91] = function(...)
		_state = 93
	end,
	[92] = function(...)
		w18 = w11
		w17 = w11.IsA
		w800002 = w11
		_state = 95
	end,
	[93] = function(...)
		_state = 94
	end,
	[94] = function(...)
		w4 = w11.Name
		_state = 96
	end,
	[95] = function(...)
		w19 = "Part"
		_state = 97
	end,
	[96] = function(...)
		if w4 ~= "BlackHoleKick" then
			_state = 98
		else
			_state = 99
		end
	end,
	[97] = function(...)
		T1["58_88_1"] = table.pack(w17(w18, w19))
		w810001 = w17
		w17 = T1["58_88_1"][1]
		w800002 = w810001
		_state = 102
	end,
	[98] = function(...)
		_state = 100
	end,
	[99] = function(...)
		_state = 101
	end,
	[100] = function(...)
		_state = 104
	end,
	[101] = function(...)
		_state = 103
	end,
	[102] = function(...)
		if w17 then
			_state = 105
		else
			_state = 106
		end
	end,
	[103] = function(...)
		w3 = 395
		_state = 108
	end,
	[104] = function(...)
		return table.pack()
	end,
	[105] = function(...)
		_state = 107
	end,
	[106] = function(...)
		_state = 93
	end,
	[107] = function(...)
		w800002 = 3862804465
		_state = 107
	end,
	[108] = function(...)
		_state = 109
	end,
	[109] = function(...)
		_state = 110
	end,
	[110] = function(...)
		w4 = cap_d0_4.Elm
		_state = 111
	end,
	[111] = function(...)
		w6 = w4.BlobmanKicksLabel
		_state = 112
	end,
	[112] = function(...)
		_state = 113
	end,
	[113] = function(...)
		w5 = w6
		w4 = w6.Set
		w800002 = w6
		_state = 114
	end,
	[114] = function(...)
		w800002 = 3862804465
		_state = 114
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v134, v133, v129, v127, v124, v128, v130, v131, v125, v122)
R[3][1] = "WorkspaceChildAddedConn"
T["27392_4725_1"] = table.pack(v2(R[3][1], v4, R[5][1]))
v800001 = 3
v2 = v134.AddConnection
v132 = 28557
R[3][1] = v130.MyToys
v4 = R[3][1].ChildAdded
R[5][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w1, w2, w11, w19
local T1, P1 = {}, {}
w19 = ...
w1 = cap_d0_1.PalletUseCustom
if w1 then
	w1 = w19.Name
	if w1 ~= "PalletLightBrown" then
	else
		w11 = 1
		w1 = task.spawn
		w2 = (function(cap_d1_1)
		return function(...)
		local u6, u7, u8, u9
		local T2, P2 = {}, {}
		u9 = cap_d1_1
		u7 = u9
		u6 = u9.FindFirstChild
		u8 = "SoundPart"
		T2["15_3_1"] = table.pack(u6(u7, u8))
		u6 = T2["15_3_1"][1]
		if u6 then
		else
			u9 = cap_d1_1
			u7 = u9
			u6 = u9.WaitForChild
			u8 = "SoundPart"
			u9 = 5
			T2["4_14_1"] = table.pack(u6(u7, u8, u9))
		end
		u6 = cap_d0_2.ApplyPalletStyle
		u7 = cap_d1_1
		T2["10_13_1"] = table.pack(u6(u7))
		return
		end
		end)(w19)
		T1["7_23_1"] = table.pack(w1(w2))
	end
	w1 = cap_d0_2.SpawnFunctions
	T1["16_17_1"] = table.pack(w1(w19))
	return
else
	w1 = cap_d0_2.SpawnFunctions
	T1["16_7_1"] = table.pack(w1(w19))
	return
end
end
end)(v129, v134)
R[3][1] = "MyToysChildAddedConn"
T["28562_4743_1"] = table.pack(v2(R[3][1], v4, R[5][1]))
v800001 = 3
R[3][1] = v125.PlayerGui
R[3][1] = R[3][1].MenuGui
v132 = 28231
R[3][1] = R[3][1].Menu
R[3][1] = R[3][1].TabContents
R[3][1] = R[3][1].ToyDestroy
R[3][1] = R[3][1].Contents
v129.ToyDestroyContents = R[3][1]
v2 = v134.AddConnection
v132 = 27626
R[3][1] = v129.ToyDestroyContents
v4 = R[3][1].ChildAdded
R[5][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w1, w2, w3, w4, w5, w6, w7, w8, w32, w34, w35, w36, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w32 = ...
		w800003 = 32
		_state = 2
	end,
	[2] = function(...)
		w1 = 1870073581
		_state = 3
	end,
	[3] = function(...)
		w800001 = w1
		_state = 4
	end,
	[4] = function(...)
		w1 = 3908469863
		_state = 5
	end,
	[5] = function(...)
		w800002 = w1
		_state = 6
	end,
	[6] = function(...)
		w1 = w800001
		_state = 7
	end,
	[7] = function(...)
		w1 = w1 == 255017861
		_state = 8
	end,
	[8] = function(...)
		_state = 9
	end,
	[9] = function(...)
		w3 = 230
		_state = 10
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		_state = 12
	end,
	[12] = function(...)
		_state = 13
	end,
	[13] = function(...)
		_state = 14
	end,
	[14] = function(...)
		_state = 15
	end,
	[15] = function(...)
		w3 = 197
		_state = 16
	end,
	[16] = function(...)
		_state = 17
	end,
	[17] = function(...)
		_state = 18
	end,
	[18] = function(...)
		w4 = w32.ViewItemButton
		_state = 19
	end,
	[19] = function(...)
		w1 = cap_d0_1
		_state = 20
	end,
	[20] = function(...)
		w5 = w800002
		_state = 21
	end,
	[21] = function(...)
		w6 = w800001
		_state = 22
	end,
	[22] = function(...)
		w3 = 115
		_state = 23
	end,
	[23] = function(...)
		_state = 24
	end,
	[24] = function(...)
		_state = 25
	end,
	[25] = function(...)
		w5 = w6 // w5
		_state = 26
	end,
	[26] = function(...)
		w800001 = w5
		_state = 27
	end,
	[27] = function(...)
		w1 = w1.AntiKickEn
		_state = 28
	end,
	[28] = function(...)
		w3 = 88
		_state = 29
	end,
	[29] = function(...)
		_state = 30
	end,
	[30] = function(...)
		_state = 31
	end,
	[31] = function(...)
		if w1 then
			_state = 32
		else
			_state = 33
		end
	end,
	[32] = function(...)
		_state = 34
	end,
	[33] = function(...)
		_state = 35
	end,
	[34] = function(...)
		w1 = w32.Name
		_state = 37
	end,
	[35] = function(...)
		_state = 36
	end,
	[36] = function(...)
		w1 = cap_d0_1.AutoRagdollEn
		_state = 38
	end,
	[37] = function(...)
		if w1 ~= "ToolPickaxe" then
			_state = 39
		else
			_state = 40
		end
	end,
	[38] = function(...)
		if w1 then
			_state = 43
		else
			_state = 44
		end
	end,
	[39] = function(...)
		_state = 41
	end,
	[40] = function(...)
		_state = 42
	end,
	[41] = function(...)
		w800003 = 3908380595
		_state = 41
	end,
	[42] = function(...)
		_state = 47
	end,
	[43] = function(...)
		_state = 45
	end,
	[44] = function(...)
		_state = 46
	end,
	[45] = function(...)
		w1 = w32.Name
		_state = 49
	end,
	[46] = function(...)
		w1 = cap_d0_1.AutoGucciEn
		_state = 48
	end,
	[47] = function(...)
		w3 = 130
		_state = 50
	end,
	[48] = function(...)
		if w1 then
			_state = 51
		else
			_state = 52
		end
	end,
	[49] = function(...)
		if w1 ~= "PalletLightBrown" then
			_state = 55
		else
			_state = 56
		end
	end,
	[50] = function(...)
		_state = 58
	end,
	[51] = function(...)
		_state = 53
	end,
	[52] = function(...)
		_state = 54
	end,
	[53] = function(...)
		w800003 = 0
		_state = 53
	end,
	[54] = function(...)
		w1 = cap_d0_1.InstaGucciEn
		_state = 59
	end,
	[55] = function(...)
		_state = 46
	end,
	[56] = function(...)
		_state = 57
	end,
	[57] = function(...)
		_state = 60
	end,
	[58] = function(...)
		_state = 61
	end,
	[59] = function(...)
		if w1 then
			_state = 62
		else
			_state = 63
		end
	end,
	[60] = function(...)
		w3 = 132
		_state = 65
	end,
	[61] = function(...)
		w3 = 91
		_state = 66
	end,
	[62] = function(...)
		_state = 53
	end,
	[63] = function(...)
		_state = 64
	end,
	[64] = function(...)
		_state = 67
	end,
	[65] = function(...)
		_state = 68
	end,
	[66] = function(...)
		_state = 69
	end,
	[67] = function(...)
		w1 = cap_d0_1.HouseRaidEn
		_state = 70
	end,
	[68] = function(...)
		_state = 71
	end,
	[69] = function(...)
		_state = 72
	end,
	[70] = function(...)
		_state = 73
	end,
	[71] = function(...)
		w800003 = 8168
		_state = 71
	end,
	[72] = function(...)
		w1 = cap_d0_2.ToyDestroyContents
		_state = 74
	end,
	[73] = function(...)
		if w1 then
			_state = 75
		else
			_state = 76
		end
	end,
	[74] = function(...)
		w35 = w1
		w34 = w1.FindFirstChild
		w800003 = w1
		_state = 79
	end,
	[75] = function(...)
		_state = 77
	end,
	[76] = function(...)
		_state = 78
	end,
	[77] = function(...)
		w1 = w32.Name
		_state = 81
	end,
	[78] = function(...)
		w1 = cap_d0_1.TractorGucciEn
		_state = 80
	end,
	[79] = function(...)
		w36 = "AntikickToy"
		_state = 82
	end,
	[80] = function(...)
		if w1 then
			_state = 83
		else
			_state = 84
		end
	end,
	[81] = function(...)
		w800003 = 35
		_state = 81
	end,
	[82] = function(...)
		T1["95_67_1"] = table.pack(w34(w35, w36))
		w34 = T1["95_67_1"][1]
		w800003 = 2
		_state = 87
	end,
	[83] = function(...)
		_state = 85
	end,
	[84] = function(...)
		_state = 86
	end,
	[85] = function(...)
		w2 = w32.Name
		_state = 89
	end,
	[86] = function(...)
		_state = 88
	end,
	[87] = function(...)
		w800003 = 172019286
		_state = 90
	end,
	[88] = function(...)
		_state = 91
	end,
	[89] = function(...)
		w800003 = 32
		_state = 89
	end,
	[90] = function(...)
		if w34 then
			_state = 92
		else
			_state = 93
		end
	end,
	[91] = function(...)
		w2 = cap_d0_1
		_state = 96
	end,
	[92] = function(...)
		_state = 94
	end,
	[93] = function(...)
		_state = 95
	end,
	[94] = function(...)
		w800003 = 3908380595
		_state = 94
	end,
	[95] = function(...)
		_state = 97
	end,
	[96] = function(...)
		w1 = not w1
		_state = 98
	end,
	[97] = function(...)
		w32.Name = "AntikickToy"
		_state = 99
	end,
	[98] = function(...)
		w1 = not w1
		_state = 100
	end,
	[99] = function(...)
		w5 = "Anti Kick"
		w6 = false
		_state = 101
	end,
	[100] = function(...)
		_state = 102
	end,
	[101] = function(...)
		w800003 = 0
		_state = 101
	end,
	[102] = function(...)
		_state = 103
	end,
	[103] = function(...)
		w3 = 107
		_state = 104
	end,
	[104] = function(...)
		_state = 105
	end,
	[105] = function(...)
		_state = 106
	end,
	[106] = function(...)
		w7 = w800002
		_state = 107
	end,
	[107] = function(...)
		w800001 = w7
		_state = 108
	end,
	[108] = function(...)
		w1 = w2.AntiInputLagEn
		_state = 109
	end,
	[109] = function(...)
		if w1 then
			_state = 110
		else
			_state = 111
		end
	end,
	[110] = function(...)
		_state = 112
	end,
	[111] = function(...)
		_state = 113
	end,
	[112] = function(...)
		w1 = w32.Name
		_state = 115
	end,
	[113] = function(...)
		_state = 114
	end,
	[114] = function(...)
		w1 = cap_d0_1.RagdollPlayerEn
		_state = 116
	end,
	[115] = function(...)
		w2 = cap_d0_2.InstrumentName
		_state = 117
	end,
	[116] = function(...)
		w5 = ""
		w6 = true
		_state = 118
	end,
	[117] = function(...)
		w800003 = 289108479
		_state = 119
	end,
	[118] = function(...)
		if w1 then
			_state = 120
		else
			_state = 121
		end
	end,
	[119] = function(...)
		w800003 = 19
		_state = 119
	end,
	[120] = function(...)
		_state = 122
	end,
	[121] = function(...)
		_state = 123
	end,
	[122] = function(...)
		w1 = w32.Name
		_state = 125
	end,
	[123] = function(...)
		w1 = w800001
		_state = 124
	end,
	[124] = function(...)
		w1 -= 3908469863
		_state = 126
	end,
	[125] = function(...)
		w5 = ""
		w6 = true
		_state = 127
	end,
	[126] = function(...)
		w800001 = w1
		_state = 128
	end,
	[127] = function(...)
		_state = 129
	end,
	[128] = function(...)
		_state = 130
	end,
	[129] = function(...)
		if w1 ~= "FoodBanana" then
			_state = 131
		else
			_state = 132
		end
	end,
	[130] = function(...)
		w3 = 21
		_state = 134
	end,
	[131] = function(...)
		_state = 123
	end,
	[132] = function(...)
		_state = 133
	end,
	[133] = function(...)
		_state = 135
	end,
	[134] = function(...)
		_state = 136
	end,
	[135] = function(...)
		w3 = 250
		_state = 137
	end,
	[136] = function(...)
		_state = 138
	end,
	[137] = function(...)
		_state = 139
	end,
	[138] = function(...)
		w3 = 102
		_state = 140
	end,
	[139] = function(...)
		_state = 141
	end,
	[140] = function(...)
		_state = 142
	end,
	[141] = function(...)
		w1 = cap_d0_2
		_state = 143
	end,
	[142] = function(...)
		_state = 144
	end,
	[143] = function(...)
		w2 = w1.ToyDestroyContents
		_state = 145
	end,
	[144] = function(...)
		w4.Text = w5
		_state = 146
	end,
	[145] = function(...)
		w7 = w800002
		_state = 147
	end,
	[146] = function(...)
		w4.TextSize = 24
		_state = 148
	end,
	[147] = function(...)
		w8 = w800001
		_state = 149
	end,
	[148] = function(...)
		w1 = w4.LowResImage
		_state = 150
	end,
	[149] = function(...)
		T1["255_124_1"] = table.pack(bit32.band(w8, w7))
		w7 = T1["255_124_1"][1]
		_state = 151
	end,
	[150] = function(...)
		w1.Visible = w6
		_state = 152
	end,
	[151] = function(...)
		w800001 = w7
		_state = 153
	end,
	[152] = function(...)
		return table.pack()
	end,
	[153] = function(...)
		w3 = 122
		_state = 154
	end,
	[154] = function(...)
		_state = 155
	end,
	[155] = function(...)
		_state = 156
	end,
	[156] = function(...)
		w1 = not w1
		_state = 157
	end,
	[157] = function(...)
		w1 = not w1
		_state = 158
	end,
	[158] = function(...)
		if w1 then
			_state = 159
		else
			_state = 160
		end
	end,
	[159] = function(...)
		_state = 161
	end,
	[160] = function(...)
		_state = 162
	end,
	[161] = function(...)
		_state = 164
	end,
	[162] = function(...)
		_state = 163
	end,
	[163] = function(...)
		w3 = 84
		_state = 165
	end,
	[164] = function(...)
		w3 = 153
		_state = 166
	end,
	[165] = function(...)
		_state = 167
	end,
	[166] = function(...)
		_state = 168
	end,
	[167] = function(...)
		_state = 169
	end,
	[168] = function(...)
		_state = 170
	end,
	[169] = function(...)
		w32.Name = "RagdollBanana"
		_state = 171
	end,
	[170] = function(...)
		w35 = w2
		w34 = w2.FindFirstChild
		w800003 = w2
		_state = 172
	end,
	[171] = function(...)
		w5 = "Ragdoll Players"
		w6 = false
		_state = 173
	end,
	[172] = function(...)
		w36 = "RagdollBanana"
		_state = 174
	end,
	[173] = function(...)
		w3 = 261
		_state = 175
	end,
	[174] = function(...)
		T1["156_147_1"] = table.pack(w34(w35, w36))
		w34 = T1["156_147_1"][1]
		w800003 = 2
		_state = 176
	end,
	[175] = function(...)
		_state = 177
	end,
	[176] = function(...)
		w800003 = 205400278
		_state = 178
	end,
	[177] = function(...)
		_state = 123
	end,
	[178] = function(...)
		w3 = 10
		_state = 179
	end,
	[179] = function(...)
		_state = 180
	end,
	[180] = function(...)
		_state = 181
	end,
	[181] = function(...)
		w5 = ""
		w6 = true
		_state = 182
	end,
	[182] = function(...)
		if w34 then
			_state = 183
		else
			_state = 184
		end
	end,
	[183] = function(...)
		_state = 123
	end,
	[184] = function(...)
		_state = 169
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v133, v129)
R[3][1] = "MyToysMenuChildAddedConn"
T["27631_4782_1"] = table.pack(v2(R[3][1], v4, R[5][1]))
v800001 = 3
v132 = 28015
v2 = v131.ExtendLineEvent
v4 = v2.OnClientEvent
R[3][1] = v4
v2 = v4.Connect
v800001 = v4
v4 = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6, cap_d0_7)
return function(...)
local w1, w14, w17, w18, w800001, w800002, w800003
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w17 = ...
		w18 = select(2, ...)
		w800003 = 17
		_state = 2
	end,
	[2] = function(...)
		w1 = 727554711
		_state = 3
	end,
	[3] = function(...)
		w800002 = w1
		_state = 4
	end,
	[4] = function(...)
		w14 = 22
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		w1 = 3572040928
		_state = 8
	end,
	[8] = function(...)
		w800001 = w1
		_state = 9
	end,
	[9] = function(...)
		w1 = cap_d0_1.PacketNotifyEn
		_state = 10
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		if w1 then
			_state = 12
		else
			_state = 13
		end
	end,
	[12] = function(...)
		_state = 14
	end,
	[13] = function(...)
		_state = 15
	end,
	[14] = function(...)
		w800003 = 29
		_state = 14
	end,
	[15] = function(...)
		return table.pack()
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v133, v125, v134, v129, v127, v131, v124)
T["28020_4801_1"] = table.pack(v2(R[3][1], v4))
v132 = 28752
v2 = v131.CreateLineEvent
v4 = v2.OnClientEvent
R[3][1] = v4
v2 = v4.Connect
v800001 = v4
v4 = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6)
return function(...)
local w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w16, w800001, w800002, w800003, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = ...
		w3 = select(2, ...)
		w4 = select(3, ...)
		w800002 = 2
		_state = 2
	end,
	[2] = function(...)
		w5 = 2016586947
		_state = 3
	end,
	[3] = function(...)
		w800003 = w5
		_state = 4
	end,
	[4] = function(...)
		w5 = 941981043
		_state = 5
	end,
	[5] = function(...)
		w800001 = w5
		_state = 6
	end,
	[6] = function(...)
		w10 = 5
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		_state = 9
	end,
	[9] = function(...)
		_state = 10
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		if w2 then
			_state = 12
		else
			_state = 13
		end
	end,
	[12] = function(...)
		_state = 14
	end,
	[13] = function(...)
		_state = 15
	end,
	[14] = function(...)
		w5 = w2.Name
		_state = 17
	end,
	[15] = function(...)
		w5 = typeof
		_state = 16
	end,
	[16] = function(...)
		T1["236_13_1"] = table.pack(w5(w4))
		w5 = T1["236_13_1"][1]
		_state = 18
	end,
	[17] = function(...)
		w6 = cap_d0_1.Name
		_state = 19
	end,
	[18] = function(...)
		w800002 = 19
		_state = 18
	end,
	[19] = function(...)
		_state = 20
	end,
	[20] = function(...)
		if w5 ~= w6 then
			_state = 21
		else
			_state = 22
		end
	end,
	[21] = function(...)
		_state = 23
	end,
	[22] = function(...)
		_state = 24
	end,
	[23] = function(...)
		w5 = cap_d0_2
		_state = 26
	end,
	[24] = function(...)
		_state = 25
	end,
	[25] = function(...)
		w10 = 234
		_state = 27
	end,
	[26] = function(...)
		w7 = cap_d0_2.LinesPerSec
		_state = 28
	end,
	[27] = function(...)
		_state = 29
	end,
	[28] = function(...)
		w7 += 1
		_state = 30
	end,
	[29] = function(...)
		_state = 15
	end,
	[30] = function(...)
		w5.LinesPerSec = w7
		_state = 31
	end,
	[31] = function(...)
		cap_d0_2.LineOwner = w2
		_state = 32
	end,
	[32] = function(...)
		w5 = w800001
		_state = 33
	end,
	[33] = function(...)
		w6 = w800003
		_state = 34
	end,
	[34] = function(...)
		w10 = 112
		_state = 35
	end,
	[35] = function(...)
		_state = 36
	end,
	[36] = function(...)
		_state = 37
	end,
	[37] = function(...)
		w5 = w6 + w5
		_state = 38
	end,
	[38] = function(...)
		w800003 = w5
		_state = 39
	end,
	[39] = function(...)
		w8 = w2.Character
		_state = 40
	end,
	[40] = function(...)
		w10 = 227
		_state = 41
	end,
	[41] = function(...)
		_state = 42
	end,
	[42] = function(...)
		_state = 43
	end,
	[43] = function(...)
		if w8 then
			_state = 44
		else
			_state = 45
		end
	end,
	[44] = function(...)
		_state = 46
	end,
	[45] = function(...)
		_state = 47
	end,
	[46] = function(...)
		_state = 49
	end,
	[47] = function(...)
		_state = 48
	end,
	[48] = function(...)
		w800002 = 941989349
		_state = 48
	end,
	[49] = function(...)
		w6 = w8
		w5 = w8.FindFirstChild
		w800002 = w8
		_state = 50
	end,
	[50] = function(...)
		w7 = "HumanoidRootPart"
		_state = 51
	end,
	[51] = function(...)
		T1["225_44_1"] = table.pack(w5(w6, w7))
		w810001 = w5
		w5 = T1["225_44_1"][1]
		w800002 = w810001
		_state = 52
	end,
	[52] = function(...)
		w8 = w5
		_state = 53
	end,
	[53] = function(...)
		if w8 then
			_state = 54
		else
			_state = 55
		end
	end,
	[54] = function(...)
		_state = 56
	end,
	[55] = function(...)
		_state = 57
	end,
	[56] = function(...)
		if w4 ~= w16 then
			_state = 58
		else
			_state = 59
		end
	end,
	[57] = function(...)
		w800002 = 2958748509
		_state = 57
	end,
	[58] = function(...)
		_state = 60
	end,
	[59] = function(...)
		_state = 61
	end,
	[60] = function(...)
		w5 = typeof
		_state = 63
	end,
	[61] = function(...)
		_state = 62
	end,
	[62] = function(...)
		w10 = 107
		_state = 64
	end,
	[63] = function(...)
		T1["129_52_1"] = table.pack(w5(w4))
		w5 = T1["129_52_1"][1]
		_state = 65
	end,
	[64] = function(...)
		_state = 66
	end,
	[65] = function(...)
		w800002 = 2958748509
		_state = 65
	end,
	[66] = function(...)
		_state = 67
	end,
	[67] = function(...)
		_state = 68
	end,
	[68] = function(...)
		w5 = w800003
		_state = 69
	end,
	[69] = function(...)
		w5 += 3352986253
		_state = 70
	end,
	[70] = function(...)
		w5 = w5 % 4294967296 - w5 % 4294967296 % 1
		_state = 71
	end,
	[71] = function(...)
		w800003 = w5
		_state = 72
	end,
	[72] = function(...)
		w10 = 244
		_state = 73
	end,
	[73] = function(...)
		_state = 74
	end,
	[74] = function(...)
		_state = 75
	end,
	[75] = function(...)
		w4 = cap_d0_4.PacketNotifyEn
		_state = 76
	end,
	[76] = function(...)
		_state = 77
	end,
	[77] = function(...)
		if w4 then
			_state = 78
		else
			_state = 79
		end
	end,
	[78] = function(...)
		_state = 80
	end,
	[79] = function(...)
		_state = 81
	end,
	[80] = function(...)
		_state = 82
	end,
	[81] = function(...)
		return table.pack()
	end,
	[82] = function(...)
		w7 = w2.Name
		_state = 83
	end,
	[83] = function(...)
		if w7 then
			_state = 84
		else
			_state = 85
		end
	end,
	[84] = function(...)
		_state = 86
	end,
	[85] = function(...)
		_state = 87
	end,
	[86] = function(...)
		w4 = typeof
		_state = 89
	end,
	[87] = function(...)
		w7 = "Unknown"
		_state = 88
	end,
	[88] = function(...)
		w10 = 46
		_state = 90
	end,
	[89] = function(...)
		T1["48_74_1"] = table.pack(w4(w3))
		w4 = T1["48_74_1"][1]
		_state = 91
	end,
	[90] = function(...)
		_state = 92
	end,
	[91] = function(...)
		if w4 ~= "string" then
			_state = 93
		else
			_state = 94
		end
	end,
	[92] = function(...)
		_state = 86
	end,
	[93] = function(...)
		_state = 95
	end,
	[94] = function(...)
		_state = 96
	end,
	[95] = function(...)
		w800002 = 247641012
		_state = 98
	end,
	[96] = function(...)
		_state = 97
	end,
	[97] = function(...)
		w10 = 13
		_state = 99
	end,
	[98] = function(...)
		_state = 100
	end,
	[99] = function(...)
		_state = 101
	end,
	[100] = function(...)
		return table.pack()
	end,
	[101] = function(...)
		_state = 102
	end,
	[102] = function(...)
		w4 = string.len
		_state = 103
	end,
	[103] = function(...)
		T1["15_86_1"] = table.pack(w4(w3))
		w5 = T1["15_86_1"][1]
		_state = 104
	end,
	[104] = function(...)
		if w5 < 300 then
			_state = 105
		else
			_state = 106
		end
	end,
	[105] = function(...)
		_state = 107
	end,
	[106] = function(...)
		_state = 108
	end,
	[107] = function(...)
		_state = 110
	end,
	[108] = function(...)
		_state = 109
	end,
	[109] = function(...)
		w4 = cap_d0_3.PacketNotifyQueue
		_state = 111
	end,
	[110] = function(...)
		w10 = 44
		_state = 112
	end,
	[111] = function(...)
		T1["71_92_1"] = table.pack(w4(w7))
		w4 = T1["71_92_1"][1]
		_state = 113
	end,
	[112] = function(...)
		_state = 114
	end,
	[113] = function(...)
		if w4 then
			_state = 115
		else
			_state = 116
		end
	end,
	[114] = function(...)
		_state = 119
	end,
	[115] = function(...)
		_state = 117
	end,
	[116] = function(...)
		_state = 118
	end,
	[117] = function(...)
		w11 = cap_d0_3.Notify
		_state = 120
	end,
	[118] = function(...)
		return table.pack()
	end,
	[119] = function(...)
		return table.pack()
	end,
	[120] = function(...)
		w4 = string.format
		_state = 121
	end,
	[121] = function(...)
		_state = 122
	end,
	[122] = function(...)
		w6 = w2.DisplayName
		_state = 123
	end,
	[123] = function(...)
		if w6 then
			_state = 124
		else
			_state = 125
		end
	end,
	[124] = function(...)
		_state = 126
	end,
	[125] = function(...)
		_state = 127
	end,
	[126] = function(...)
		w2 = tostring
		_state = 129
	end,
	[127] = function(...)
		w6 = "Unknown"
		_state = 128
	end,
	[128] = function(...)
		w10 = 76
		_state = 130
	end,
	[129] = function(...)
		w8 = cap_d0_3
		_state = 131
	end,
	[130] = function(...)
		_state = 132
	end,
	[131] = function(...)
		w9 = w800001
		_state = 133
	end,
	[132] = function(...)
		_state = 126
	end,
	[133] = function(...)
		w9 += 218236555
		_state = 134
	end,
	[134] = function(...)
		w9 = w9 ~= 306420415
		_state = 135
	end,
	[135] = function(...)
		_state = 136
	end,
	[136] = function(...)
		w800002 = 334239390
		_state = 137
	end,
	[137] = function(...)
		w10 = 66
		_state = 138
	end,
	[138] = function(...)
		_state = 139
	end,
	[139] = function(...)
		_state = 140
	end,
	[140] = function(...)
		w8 = w8.GetSizeMB
		_state = 141
	end,
	[141] = function(...)
		w10 = 54
		_state = 142
	end,
	[142] = function(...)
		_state = 143
	end,
	[143] = function(...)
		_state = 144
	end,
	[144] = function(...)
		T1["55_121_1"] = table.pack(w8(w5))
		w5 = table.pack(table.unpack(T1["55_121_1"], 1, T1["55_121_1"].n))
		_state = 145
	end,
	[145] = function(...)
		T1["56_122_1"] = table.pack(w2(table.unpack(T1["55_121_1"], 1, T1["55_121_1"].n)))
		w8 = T1["56_122_1"][1]
		_state = 146
	end,
	[146] = function(...)
		w2 = cap_d0_3.GetScriptByString
		_state = 147
	end,
	[147] = function(...)
		w5 = w800001
		_state = 148
	end,
	[148] = function(...)
		w9 = w800003
		_state = 149
	end,
	[149] = function(...)
		T1["60_126_1"] = table.pack(bit32.band(w9, w5))
		w5 = T1["60_126_1"][1]
		_state = 150
	end,
	[150] = function(...)
		w800003 = w5
		_state = 151
	end,
	[151] = function(...)
		w800002 = 174558261
		_state = 152
	end,
	[152] = function(...)
		w10 = 23
		_state = 153
	end,
	[153] = function(...)
		_state = 154
	end,
	[154] = function(...)
		_state = 155
	end,
	[155] = function(...)
		T1["24_132_1"] = table.pack(w2(w3))
		w9 = table.pack(table.unpack(T1["24_132_1"], 1, T1["24_132_1"].n))
		_state = 156
	end,
	[156] = function(...)
		w5 = "Source: %s (%s)\nSize: %s mb\nScript: %s"
		_state = 157
	end,
	[157] = function(...)
		T1["26_134_1"] = table.pack(w4(w5, w6, w7, w8, table.unpack(T1["24_132_1"], 1, T1["24_132_1"].n)))
		w4 = T1["26_134_1"][1]
		w800002 = 5
		_state = 158
	end,
	[158] = function(...)
		w3 = "Packet Lag"
		_state = 159
	end,
	[159] = function(...)
		w5 = 5
		_state = 160
	end,
	[160] = function(...)
		w2 = w11
		_state = 161
	end,
	[161] = function(...)
		T1["30_138_1"] = table.pack(w2(w3, w4, w5))
		w800002 = 3
		_state = 162
	end,
	[162] = function(...)
		w800002 = 97405459
		_state = 163
	end,
	[163] = function(...)
		w10 = 17
		_state = 164
	end,
	[164] = function(...)
		_state = 165
	end,
	[165] = function(...)
		_state = 166
	end,
	[166] = function(...)
		w2 = w800003
		_state = 167
	end,
	[167] = function(...)
		w2 += 1074954368
		_state = 168
	end,
	[168] = function(...)
		w800003 = w2
		_state = 169
	end,
	[169] = function(...)
		w10 = 22
		_state = 170
	end,
	[170] = function(...)
		_state = 171
	end,
	[171] = function(...)
		_state = 172
	end,
	[172] = function(...)
		return table.pack()
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v125, v129, v134, v133, v127, v131)
T["28757_4818_1"] = table.pack(v2(R[3][1], v4))
v4 = v131.ExtendLineEvent
R[3][1] = v4
v2 = v4.FireServer
v800001 = v4
v4 = v134.ObfModule
R[12][1] = v4.encrypt
v132 = 28745
v4 = v125.Name
R[5][1] = tostring
v13 = v125.UserId
T["28749_4840_1"] = table.pack(R[5][1](v13))
R[5][1] = T["28749_4840_1"][1]
R[14][1] = v4 .. R[5][1]
v132 = 28820
v13 = "TheWorstUserDetectorEzz----Premium"
T["28822_4852_1"] = table.pack(R[12][1](v13, R[14][1]))
R[12][1] = table.pack(table.unpack(T["28822_4852_1"], 1, T["28822_4852_1"].n))
v800001 = 2
T["28823_4854_1"] = table.pack(v2(R[3][1], table.unpack(T["28822_4852_1"], 1, T["28822_4852_1"].n)))
v2 = v84[10665960390]
v2 = v2[35243594181]
v132 = 28656
R[3][1] = Instance
T["28658_4869_1"] = table.pack(v2(R[3][1]))
v38 = T["28658_4869_1"][1]
v4 = v38.Event
R[3][1] = v4
v2 = v4.Connect
v800001 = v4
v4 = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w2, w3, w5, w800001
local T1, P1 = {}, {}
w2 = cap_d0_1.Hum
if w2 then
	w2 = task.spawn
	w3 = function(...)
	local u2, u3, u5, u7, u8
	local T2, P2 = {}, {}
	local _state = 1
	local _varargs = table.pack(...)
	local _handlers = {
		[1] = function(...)
			u2 = tick
			_state = 2
		end,
		[2] = function(...)
			T2["3_1_1"] = table.pack(u2())
			u2 = T2["3_1_1"][1]
			_state = 3
		end,
		[3] = function(...)
			u5 = u2 + 2
			_state = 4
		end,
		[4] = function(...)
			_state = 5
		end,
		[5] = function(...)
			_state = 6
		end,
		[6] = function(...)
			u2 = tick
			_state = 7
		end,
		[7] = function(...)
			T2["24_6_1"] = table.pack(u2())
			u2 = T2["24_6_1"][1]
			_state = 8
		end,
		[8] = function(...)
			if u2 < u5 then
				_state = 9
			else
				_state = 10
			end
		end,
		[9] = function(...)
			_state = 11
		end,
		[10] = function(...)
			_state = 12
		end,
		[11] = function(...)
			_state = 14
		end,
		[12] = function(...)
			_state = 13
		end,
		[13] = function(...)
			return table.pack()
		end,
		[14] = function(...)
			u7 = 14
			_state = 15
		end,
		[15] = function(...)
			_state = 16
		end,
		[16] = function(...)
			_state = 17
		end,
		[17] = function(...)
			u8 = cap_d0_2.StruggleEvent
			_state = 18
		end,
		[18] = function(...)
			u3 = u8
			u2 = u8.FireServer
			_state = 19
		end,
		[19] = function(...)
			u8 = cap_d0_3
			_state = 20
		end,
		[20] = function(...)
			T2["18_17_1"] = table.pack(u2(u3, u8))
			_state = 21
		end,
		[21] = function(...)
			u2 = task.wait
			_state = 22
		end,
		[22] = function(...)
			T2["20_19_1"] = table.pack(u2())
			_state = 23
		end,
		[23] = function(...)
			u7 = 12
			_state = 24
		end,
		[24] = function(...)
			_state = 25
		end,
		[25] = function(...)
			_state = 26
		end,
		[26] = function(...)
			u7 = 22
			_state = 27
		end,
		[27] = function(...)
			_state = 28
		end,
		[28] = function(...)
			_state = 6
		end,
	}
	while true do
		local _f = _handlers[_state]
		if not _f then
			warn("[deobf] unreachable _state " .. tostring(_state))
			return
		end
		local _r = _f(table.unpack(_varargs, 1, _varargs.n))
		if _r then
			return table.unpack(_r, 1, _r.n)
		end
	end
	end
	T1["11_8_1"] = table.pack(w2(w3))
	w5 = cap_d0_2.StruggleEvent
	w3 = w5
	w2 = w5.FireServer
	w800001 = w5
	w5 = cap_d0_3
	T1["16_13_1"] = table.pack(w2(w3, w5))
	w5 = cap_d0_1.Hum
	w3 = w5
	w2 = w5.ChangeState
	w800001 = w5
	w5 = Enum.HumanoidStateType
	w5 = w5.Dead
	T1["4_19_1"] = table.pack(w2(w3, w5))
	return
else
	return
end
end
end)(v130, v131, v125)
T["28662_4877_1"] = table.pack(v2(R[3][1], v4))
v2 = game
v36 = v2
v35 = v2.GetService
v800001 = v2
v37 = "StarterGui"
T["28667_4887_1"] = table.pack(v35(v36, v37))
v35 = T["28667_4887_1"][1]
v800001 = 2
v132 = 28499
v36 = v35
v810001 = v35
v35 = v35.SetCore
v800001 = v810001
v37 = "ResetButtonCallback"
T["28502_4900_1"] = table.pack(v35(v36, v37, v38))
v800001 = 3
v2 = task.spawn
R[3][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w2, w3, w4, w5, w6, w10
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = 1
		w3 = 5
		_state = 2
	end,
	[2] = function(...)
		_state = 3
	end,
	[3] = function(...)
		w4 = 1
		_state = 4
	end,
	[4] = function(...)
		P1["D_1"] = w4 + 0
		P1["M_1"] = w3 + 0
		P1["G_1"] = w2 - P1["D_1"]
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		P1["G_1"] = P1["G_1"] + P1["D_1"]
		if P1["D_1"] <= 0 then
			_state = 8
		else
			_state = 9
		end
	end,
	[8] = function(...)
		if P1["G_1"] >= P1["M_1"] then
			_state = 10
		else
			_state = 11
		end
	end,
	[9] = function(...)
		if P1["G_1"] <= P1["M_1"] then
			_state = 14
		else
			_state = 15
		end
	end,
	[10] = function(...)
		w2 = P1["G_1"]
		_state = 12
	end,
	[11] = function(...)
		_state = 13
	end,
	[12] = function(...)
		_state = 17
	end,
	[13] = function(...)
		_state = 16
	end,
	[14] = function(...)
		w2 = P1["G_1"]
		_state = 12
	end,
	[15] = function(...)
		_state = 13
	end,
	[16] = function(...)
		return table.pack()
	end,
	[17] = function(...)
		_state = 18
	end,
	[18] = function(...)
		w3 = workspace.PlotItems
		_state = 19
	end,
	[19] = function(...)
		w2 = "Plot" .. w2
		_state = 20
	end,
	[20] = function(...)
		w10 = w3[w2]
		_state = 21
	end,
	[21] = function(...)
		w2 = cap_d0_1.AddConnection
		_state = 22
	end,
	[22] = function(...)
		w4 = w10.ChildAdded
		_state = 23
	end,
	[23] = function(...)
		w6 = 12
		_state = 24
	end,
	[24] = function(...)
		_state = 25
	end,
	[25] = function(...)
		_state = 26
	end,
	[26] = function(...)
		w5 = (function(cap_d1_3)
		return function(...)
		local u2, u3, u4, u5, u6, u11, u31, u32, u33, u34, u35, u800001, u800002, u800003, u810001
		local T2, P2 = {}, {}
		local _state = 1
		local _varargs = table.pack(...)
		local _handlers = {
			[1] = function(...)
				u31 = ...
				u800003 = 31
				_state = 2
			end,
			[2] = function(...)
				u2 = 3207611937
				_state = 3
			end,
			[3] = function(...)
				u800001 = u2
				_state = 4
			end,
			[4] = function(...)
				u2 = 2907855456
				_state = 5
			end,
			[5] = function(...)
				u11 = 30
				_state = 6
			end,
			[6] = function(...)
				_state = 7
			end,
			[7] = function(...)
				_state = 8
			end,
			[8] = function(...)
				u800002 = u2
				_state = 9
			end,
			[9] = function(...)
				u2 = cap_d0_2.PalletUseCustom
				_state = 10
			end,
			[10] = function(...)
				if u2 then
					_state = 11
				else
					_state = 12
				end
			end,
			[11] = function(...)
				_state = 13
			end,
			[12] = function(...)
				_state = 14
			end,
			[13] = function(...)
				u2 = u31.Name
				_state = 16
			end,
			[14] = function(...)
				_state = 15
			end,
			[15] = function(...)
				u2 = cap_d1_3.Name
				_state = 17
			end,
			[16] = function(...)
				u800003 = 382546610
				_state = 18
			end,
			[17] = function(...)
				u3 = cap_d0_1.GetPlot
				_state = 19
			end,
			[18] = function(...)
				_state = 20
			end,
			[19] = function(...)
				T2["16_16_1"] = table.pack(u3())
				u3 = T2["16_16_1"][1]
				_state = 21
			end,
			[20] = function(...)
				u800003 = 59680956
				_state = 22
			end,
			[21] = function(...)
				if u2 ~= u3 then
					_state = 23
				else
					_state = 24
				end
			end,
			[22] = function(...)
				u800003 = 65
				_state = 22
			end,
			[23] = function(...)
				_state = 25
			end,
			[24] = function(...)
				_state = 26
			end,
			[25] = function(...)
				u33 = u31
				u32 = u31.WaitForChild
				u800003 = u31
				_state = 28
			end,
			[26] = function(...)
				_state = 27
			end,
			[27] = function(...)
				u11 = 110
				_state = 29
			end,
			[28] = function(...)
				u34 = "StickyPart"
				u35 = 3
				_state = 30
			end,
			[29] = function(...)
				_state = 31
			end,
			[30] = function(...)
				T2["25_25_1"] = table.pack(u32(u33, u34, u35))
				u810001 = u32
				u32 = T2["25_25_1"][1]
				u800003 = u810001
				_state = 32
			end,
			[31] = function(...)
				_state = 33
			end,
			[32] = function(...)
				_state = 34
			end,
			[33] = function(...)
				u800003 = 5130
				_state = 33
			end,
			[34] = function(...)
				_state = 35
			end,
			[35] = function(...)
				if u32 then
					_state = 36
				else
					_state = 37
				end
			end,
			[36] = function(...)
				_state = 38
			end,
			[37] = function(...)
				_state = 39
			end,
			[38] = function(...)
				_state = 41
			end,
			[39] = function(...)
				_state = 40
			end,
			[40] = function(...)
				u800003 = 73
				_state = 40
			end,
			[41] = function(...)
				u2 = cap_d0_2.StickyParts
				_state = 42
			end,
			[42] = function(...)
				u3 = cap_d0_2.StickyParts
				_state = 43
			end,
			[43] = function(...)
				u3 = #u3
				_state = 44
			end,
			[44] = function(...)
				u3 += 1
				_state = 45
			end,
			[45] = function(...)
				u2[u3] = u32
				_state = 46
			end,
			[46] = function(...)
				u2 = Instance.new
				_state = 47
			end,
			[47] = function(...)
				u11 = 85
				_state = 48
			end,
			[48] = function(...)
				_state = 49
			end,
			[49] = function(...)
				_state = 50
			end,
			[50] = function(...)
				T2["86_43_1"] = table.pack(u2("Highlight"))
				u2 = T2["86_43_1"][1]
				_state = 51
			end,
			[51] = function(...)
				u2.Adornee = u31
				_state = 52
			end,
			[52] = function(...)
				u2.Parent = u32
				_state = 53
			end,
			[53] = function(...)
				u4 = cap_d0_2
				_state = 54
			end,
			[54] = function(...)
				u5 = u800002
				_state = 55
			end,
			[55] = function(...)
				u11 = 59
				_state = 56
			end,
			[56] = function(...)
				_state = 57
			end,
			[57] = function(...)
				_state = 58
			end,
			[58] = function(...)
				u5 += 312089705
				_state = 59
			end,
			[59] = function(...)
				u5 = u5 == 228890686
				_state = 60
			end,
			[60] = function(...)
				_state = 61
			end,
			[61] = function(...)
				_state = 62
			end,
			[62] = function(...)
				u11 = 82
				_state = 63
			end,
			[63] = function(...)
				_state = 64
			end,
			[64] = function(...)
				_state = 65
			end,
			[65] = function(...)
				u4 = u4.ESPStickyColorOutline
				_state = 66
			end,
			[66] = function(...)
				u2.OutlineColor = u4
				_state = 67
			end,
			[67] = function(...)
				_state = 68
			end,
			[68] = function(...)
				u4 = cap_d0_2
				_state = 69
			end,
			[69] = function(...)
				u5 = u800001
				_state = 70
			end,
			[70] = function(...)
				u6 = u800002
				_state = 71
			end,
			[71] = function(...)
				T2["68_64_1"] = table.pack(bit32.bor(u6, u5))
				u5 = T2["68_64_1"][1]
				_state = 72
			end,
			[72] = function(...)
				_state = 73
			end,
			[73] = function(...)
				u11 = 49
				_state = 74
			end,
			[74] = function(...)
				_state = 75
			end,
			[75] = function(...)
				_state = 76
			end,
			[76] = function(...)
				u800002 = u5
				_state = 77
			end,
			[77] = function(...)
				u4 = u4.ESPStickyColorFill
				_state = 78
			end,
			[78] = function(...)
				u2.FillColor = u4
				_state = 79
			end,
			[79] = function(...)
				u4 = cap_d0_2.ESPStickyTransparencyOutline
				_state = 80
			end,
			[80] = function(...)
				u11 = 39
				_state = 81
			end,
			[81] = function(...)
				_state = 82
			end,
			[82] = function(...)
				_state = 83
			end,
			[83] = function(...)
				u2.OutlineTransparency = u4
				_state = 84
			end,
			[84] = function(...)
				u4 = cap_d0_2.ESPStickyTransparencyFill
				_state = 85
			end,
			[85] = function(...)
				u2.FillTransparency = u4
				_state = 86
			end,
			[86] = function(...)
				u2.Name = "StickyEspHighlight"
				_state = 87
			end,
			[87] = function(...)
				u2 = u800002
				_state = 88
			end,
			[88] = function(...)
				u11 = 46
				_state = 89
			end,
			[89] = function(...)
				_state = 90
			end,
			[90] = function(...)
				_state = 91
			end,
			[91] = function(...)
				u2 = 2907855456
				_state = 92
			end,
			[92] = function(...)
				u800002 = u2
				_state = 93
			end,
			[93] = function(...)
				return table.pack()
			end,
		}
		while true do
			local _f = _handlers[_state]
			if not _f then
				warn("[deobf] unreachable _state " .. tostring(_state))
				return
			end
			local _r = _f(table.unpack(_varargs, 1, _varargs.n))
			if _r then
				return table.unpack(_r, 1, _r.n)
			end
		end
		end
		end)(w10)
		_state = 27
	end,
	[27] = function(...)
		w3 = "PlotChildAddedConn"
		_state = 28
	end,
	[28] = function(...)
		T1["15_21_1"] = table.pack(w2(w3, w4, w5))
		_state = 29
	end,
	[29] = function(...)
		_state = 30
	end,
	[30] = function(...)
		_state = 31
	end,
	[31] = function(...)
		P1["G_1"] = P1["G_1"] + P1["D_1"]
		if P1["D_1"] <= 0 then
			_state = 32
		else
			_state = 33
		end
	end,
	[32] = function(...)
		if P1["G_1"] >= P1["M_1"] then
			_state = 34
		else
			_state = 35
		end
	end,
	[33] = function(...)
		if P1["G_1"] <= P1["M_1"] then
			_state = 38
		else
			_state = 39
		end
	end,
	[34] = function(...)
		w2 = P1["G_1"]
		_state = 36
	end,
	[35] = function(...)
		_state = 37
	end,
	[36] = function(...)
		w3 = workspace.PlotItems
		_state = 41
	end,
	[37] = function(...)
		_state = 40
	end,
	[38] = function(...)
		w2 = P1["G_1"]
		_state = 36
	end,
	[39] = function(...)
		_state = 37
	end,
	[40] = function(...)
		return table.pack()
	end,
	[41] = function(...)
		w2 = "Plot" .. w2
		_state = 42
	end,
	[42] = function(...)
		w10 = w3[w2]
		_state = 43
	end,
	[43] = function(...)
		w2 = cap_d0_1.AddConnection
		_state = 44
	end,
	[44] = function(...)
		w4 = w10.ChildAdded
		_state = 45
	end,
	[45] = function(...)
		w6 = 12
		_state = 46
	end,
	[46] = function(...)
		_state = 47
	end,
	[47] = function(...)
		_state = 48
	end,
	[48] = function(...)
		w5 = (function(cap_d1_3)
		return function(...)
		local u2, u3, u4, u5, u6, u11, u31, u32, u33, u34, u35, u800001, u800002, u800003, u810001
		local T2, P2 = {}, {}
		local _state = 1
		local _varargs = table.pack(...)
		local _handlers = {
			[1] = function(...)
				u31 = ...
				u800003 = 31
				_state = 2
			end,
			[2] = function(...)
				u2 = 3207611937
				_state = 3
			end,
			[3] = function(...)
				u800001 = u2
				_state = 4
			end,
			[4] = function(...)
				u2 = 2907855456
				_state = 5
			end,
			[5] = function(...)
				u11 = 30
				_state = 6
			end,
			[6] = function(...)
				_state = 7
			end,
			[7] = function(...)
				_state = 8
			end,
			[8] = function(...)
				u800002 = u2
				_state = 9
			end,
			[9] = function(...)
				u2 = cap_d0_2.PalletUseCustom
				_state = 10
			end,
			[10] = function(...)
				if u2 then
					_state = 11
				else
					_state = 12
				end
			end,
			[11] = function(...)
				_state = 13
			end,
			[12] = function(...)
				_state = 14
			end,
			[13] = function(...)
				u2 = u31.Name
				_state = 16
			end,
			[14] = function(...)
				_state = 15
			end,
			[15] = function(...)
				u2 = cap_d1_3.Name
				_state = 17
			end,
			[16] = function(...)
				u800003 = 382546610
				_state = 18
			end,
			[17] = function(...)
				u3 = cap_d0_1.GetPlot
				_state = 19
			end,
			[18] = function(...)
				_state = 20
			end,
			[19] = function(...)
				T2["16_16_1"] = table.pack(u3())
				u3 = T2["16_16_1"][1]
				_state = 21
			end,
			[20] = function(...)
				u800003 = 59680956
				_state = 22
			end,
			[21] = function(...)
				if u2 ~= u3 then
					_state = 23
				else
					_state = 24
				end
			end,
			[22] = function(...)
				u800003 = 65
				_state = 22
			end,
			[23] = function(...)
				_state = 25
			end,
			[24] = function(...)
				_state = 26
			end,
			[25] = function(...)
				u33 = u31
				u32 = u31.WaitForChild
				u800003 = u31
				_state = 28
			end,
			[26] = function(...)
				_state = 27
			end,
			[27] = function(...)
				u11 = 110
				_state = 29
			end,
			[28] = function(...)
				u34 = "StickyPart"
				u35 = 3
				_state = 30
			end,
			[29] = function(...)
				_state = 31
			end,
			[30] = function(...)
				T2["25_25_1"] = table.pack(u32(u33, u34, u35))
				u810001 = u32
				u32 = T2["25_25_1"][1]
				u800003 = u810001
				_state = 32
			end,
			[31] = function(...)
				_state = 33
			end,
			[32] = function(...)
				_state = 34
			end,
			[33] = function(...)
				u800003 = 5130
				_state = 33
			end,
			[34] = function(...)
				_state = 35
			end,
			[35] = function(...)
				if u32 then
					_state = 36
				else
					_state = 37
				end
			end,
			[36] = function(...)
				_state = 38
			end,
			[37] = function(...)
				_state = 39
			end,
			[38] = function(...)
				_state = 41
			end,
			[39] = function(...)
				_state = 40
			end,
			[40] = function(...)
				u800003 = 73
				_state = 40
			end,
			[41] = function(...)
				u2 = cap_d0_2.StickyParts
				_state = 42
			end,
			[42] = function(...)
				u3 = cap_d0_2.StickyParts
				_state = 43
			end,
			[43] = function(...)
				u3 = #u3
				_state = 44
			end,
			[44] = function(...)
				u3 += 1
				_state = 45
			end,
			[45] = function(...)
				u2[u3] = u32
				_state = 46
			end,
			[46] = function(...)
				u2 = Instance.new
				_state = 47
			end,
			[47] = function(...)
				u11 = 85
				_state = 48
			end,
			[48] = function(...)
				_state = 49
			end,
			[49] = function(...)
				_state = 50
			end,
			[50] = function(...)
				T2["86_43_1"] = table.pack(u2("Highlight"))
				u2 = T2["86_43_1"][1]
				_state = 51
			end,
			[51] = function(...)
				u2.Adornee = u31
				_state = 52
			end,
			[52] = function(...)
				u2.Parent = u32
				_state = 53
			end,
			[53] = function(...)
				u4 = cap_d0_2
				_state = 54
			end,
			[54] = function(...)
				u5 = u800002
				_state = 55
			end,
			[55] = function(...)
				u11 = 59
				_state = 56
			end,
			[56] = function(...)
				_state = 57
			end,
			[57] = function(...)
				_state = 58
			end,
			[58] = function(...)
				u5 += 312089705
				_state = 59
			end,
			[59] = function(...)
				u5 = u5 == 228890686
				_state = 60
			end,
			[60] = function(...)
				_state = 61
			end,
			[61] = function(...)
				_state = 62
			end,
			[62] = function(...)
				u11 = 82
				_state = 63
			end,
			[63] = function(...)
				_state = 64
			end,
			[64] = function(...)
				_state = 65
			end,
			[65] = function(...)
				u4 = u4.ESPStickyColorOutline
				_state = 66
			end,
			[66] = function(...)
				u2.OutlineColor = u4
				_state = 67
			end,
			[67] = function(...)
				_state = 68
			end,
			[68] = function(...)
				u4 = cap_d0_2
				_state = 69
			end,
			[69] = function(...)
				u5 = u800001
				_state = 70
			end,
			[70] = function(...)
				u6 = u800002
				_state = 71
			end,
			[71] = function(...)
				T2["68_64_1"] = table.pack(bit32.bor(u6, u5))
				u5 = T2["68_64_1"][1]
				_state = 72
			end,
			[72] = function(...)
				_state = 73
			end,
			[73] = function(...)
				u11 = 49
				_state = 74
			end,
			[74] = function(...)
				_state = 75
			end,
			[75] = function(...)
				_state = 76
			end,
			[76] = function(...)
				u800002 = u5
				_state = 77
			end,
			[77] = function(...)
				u4 = u4.ESPStickyColorFill
				_state = 78
			end,
			[78] = function(...)
				u2.FillColor = u4
				_state = 79
			end,
			[79] = function(...)
				u4 = cap_d0_2.ESPStickyTransparencyOutline
				_state = 80
			end,
			[80] = function(...)
				u11 = 39
				_state = 81
			end,
			[81] = function(...)
				_state = 82
			end,
			[82] = function(...)
				_state = 83
			end,
			[83] = function(...)
				u2.OutlineTransparency = u4
				_state = 84
			end,
			[84] = function(...)
				u4 = cap_d0_2.ESPStickyTransparencyFill
				_state = 85
			end,
			[85] = function(...)
				u2.FillTransparency = u4
				_state = 86
			end,
			[86] = function(...)
				u2.Name = "StickyEspHighlight"
				_state = 87
			end,
			[87] = function(...)
				u2 = u800002
				_state = 88
			end,
			[88] = function(...)
				u11 = 46
				_state = 89
			end,
			[89] = function(...)
				_state = 90
			end,
			[90] = function(...)
				_state = 91
			end,
			[91] = function(...)
				u2 = 2907855456
				_state = 92
			end,
			[92] = function(...)
				u800002 = u2
				_state = 93
			end,
			[93] = function(...)
				return table.pack()
			end,
		}
		while true do
			local _f = _handlers[_state]
			if not _f then
				warn("[deobf] unreachable _state " .. tostring(_state))
				return
			end
			local _r = _f(table.unpack(_varargs, 1, _varargs.n))
			if _r then
				return table.unpack(_r, 1, _r.n)
			end
		end
		end
		end)(w10)
		_state = 49
	end,
	[49] = function(...)
		w3 = "PlotChildAddedConn"
		_state = 50
	end,
	[50] = function(...)
		T1["15_37_1"] = table.pack(w2(w3, w4, w5))
		_state = 29
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v134, v129)
v132 = 28605
T["28606_4919_1"] = table.pack(v2(R[3][1]))
v2 = task.spawn
R[3][1] = (function(cap_d0_1)
return function(...)
local w1, w2, w3, w4, w5, w7, w800001
local T1, P1 = {}, {}
w4 = cap_d0_1.ReplicatedS
w3 = w4
w2 = w4.WaitForChild
w800001 = w4
w4 = "GrabEvents"
w5 = 9e9
T1["7_4_1"] = table.pack(w2(w3, w4, w5))
w2 = T1["7_4_1"][1]
w800001 = 3
w4 = w2
w3 = w2.FindFirstChild
w800001 = w2
w5 = "EndGrabEarly"
w1 = 16
T1["17_11_1"] = table.pack(w3(w4, w5))
w3 = T1["17_11_1"][1]
w800001 = 2
warn("[deobf] devirt-stub: devirt: unsupported assignment target")
return
end
end)(v124)
T["28609_4929_1"] = table.pack(v2(R[3][1]))
v2 = task.spawn
R[3][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w2, w3, w4, w6, w7, w8, w10, w11, w12, w14, w15, w16, w18, w19, w20, w21, w800001, w800002, w800003, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = 475694444
		_state = 2
	end,
	[2] = function(...)
		w800002 = w2
		_state = 3
	end,
	[3] = function(...)
		w2 = 1774732538
		_state = 4
	end,
	[4] = function(...)
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		w800001 = w2
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w2 = task.wait
		_state = 9
	end,
	[9] = function(...)
		T1["83_8_1"] = table.pack(w2(0.1))
		w2 = T1["83_8_1"][1]
		_state = 10
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		if w2 then
			_state = 12
		else
			_state = 13
		end
	end,
	[12] = function(...)
		_state = 14
	end,
	[13] = function(...)
		_state = 15
	end,
	[14] = function(...)
		w4 = cap_d0_1.Players
		_state = 17
	end,
	[15] = function(...)
		w800003 = 103827928
		_state = 16
	end,
	[16] = function(...)
		w800003 = 475722759
		_state = 16
	end,
	[17] = function(...)
		w3 = w4
		w2 = w4.GetPlayers
		w800003 = w4
		_state = 18
	end,
	[18] = function(...)
		T1["69_15_1"] = table.pack(w2(w3))
		w2 = T1["69_15_1"][1]
		w3 = T1["69_15_1"][2]
		w4 = T1["69_15_1"][3]
		w800003 = 1
		_state = 19
	end,
	[19] = function(...)
		P1["t_1"] = 2
		P1["G_1"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w2, w3, w4)
		w800003 = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w2, w3, w4)
		_state = 20
	end,
	[20] = function(...)
		T1["60_17_1"] = table.pack(P1["G_1"]())
		if T1["60_17_1"][1] then
			_state = 21
		else
			_state = 22
		end
	end,
	[21] = function(...)
		w3 = T1["60_17_1"][2]
		w4 = T1["60_17_1"][3]
		w800003 = T1["60_17_1"][1]
		_state = 23
	end,
	[22] = function(...)
		w800003 = T1["60_17_1"][1]
		_state = 24
	end,
	[23] = function(...)
		if w4 then
			_state = 26
		else
			_state = 27
		end
	end,
	[24] = function(...)
		P1["G_1"] = P1["G_0"]
		P1["M_1"] = P1["M_0"]
		P1["D_1"] = P1["D_0"]
		P1["t_1"] = P1["t_0"]
		_state = 25
	end,
	[25] = function(...)
		w15 = 81
		_state = 30
	end,
	[26] = function(...)
		_state = 28
	end,
	[27] = function(...)
		_state = 29
	end,
	[28] = function(...)
		w14 = w4.Character
		_state = 32
	end,
	[29] = function(...)
		w14 = w4
		_state = 31
	end,
	[30] = function(...)
		w800003 = 475722759
		_state = 30
	end,
	[31] = function(...)
		_state = 33
	end,
	[32] = function(...)
		if w14 then
			_state = 34
		else
			_state = 35
		end
	end,
	[33] = function(...)
		w800003 = 475722759
		_state = 33
	end,
	[34] = function(...)
		_state = 36
	end,
	[35] = function(...)
		_state = 33
	end,
	[36] = function(...)
		w11 = w14
		w10 = w14.FindFirstChild
		w800003 = w14
		_state = 37
	end,
	[37] = function(...)
		w12 = "HumanoidRootPart"
		_state = 38
	end,
	[38] = function(...)
		T1["56_29_1"] = table.pack(w10(w11, w12))
		w810001 = w10
		w10 = T1["56_29_1"][1]
		w800003 = w810001
		_state = 39
	end,
	[39] = function(...)
		w14 = w10
		_state = 40
	end,
	[40] = function(...)
		if w14 then
			_state = 41
		else
			_state = 42
		end
	end,
	[41] = function(...)
		_state = 43
	end,
	[42] = function(...)
		_state = 20
	end,
	[43] = function(...)
		w6 = pairs
		_state = 44
	end,
	[44] = function(...)
		w7 = cap_d0_2.UnusedPCLDS
		_state = 45
	end,
	[45] = function(...)
		T1["76_34_1"] = table.pack(w6(w7))
		w6 = T1["76_34_1"][1]
		w7 = T1["76_34_1"][2]
		w8 = T1["76_34_1"][3]
		w800003 = 1
		_state = 46
	end,
	[46] = function(...)
		P1["t_2"] = 1
		P1["G_2"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w6, w7, w8)
		w800003 = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w6, w7, w8)
		_state = 47
	end,
	[47] = function(...)
		_state = 48
	end,
	[48] = function(...)
		T1["72_37_1"] = table.pack(P1["G_2"]())
		if T1["72_37_1"][1] then
			_state = 49
		else
			_state = 50
		end
	end,
	[49] = function(...)
		w7 = T1["72_37_1"][2]
		w8 = T1["72_37_1"][3]
		w800003 = T1["72_37_1"][1]
		_state = 51
	end,
	[50] = function(...)
		w800003 = T1["72_37_1"][1]
		_state = 52
	end,
	[51] = function(...)
		if w7 then
			_state = 54
		else
			_state = 55
		end
	end,
	[52] = function(...)
		P1["G_2"] = P1["G_1"]
		P1["M_2"] = P1["M_1"]
		P1["D_2"] = P1["D_1"]
		P1["t_2"] = P1["t_1"]
		_state = 53
	end,
	[53] = function(...)
		T1["53_40_1"] = table.pack(P1["G_1"]())
		if T1["53_40_1"][1] then
			_state = 58
		else
			_state = 59
		end
	end,
	[54] = function(...)
		_state = 56
	end,
	[55] = function(...)
		_state = 57
	end,
	[56] = function(...)
		w10 = w7.Parent
		_state = 61
	end,
	[57] = function(...)
		w10 = cap_d0_2.UnusedPCLDS
		_state = 60
	end,
	[58] = function(...)
		w3 = T1["53_40_1"][2]
		w4 = T1["53_40_1"][3]
		w800003 = T1["53_40_1"][1]
		_state = 23
	end,
	[59] = function(...)
		w800003 = T1["53_40_1"][1]
		_state = 24
	end,
	[60] = function(...)
		w10[w7] = w20
		_state = 62
	end,
	[61] = function(...)
		if w10 then
			_state = 63
		else
			_state = 64
		end
	end,
	[62] = function(...)
		w800003 = 475722759
		_state = 62
	end,
	[63] = function(...)
		_state = 65
	end,
	[64] = function(...)
		_state = 66
	end,
	[65] = function(...)
		w10 = w7.Position
		_state = 68
	end,
	[66] = function(...)
		w10 = cap_d0_2.UnusedPCLDS
		_state = 67
	end,
	[67] = function(...)
		w10[w7] = w21
		_state = 69
	end,
	[68] = function(...)
		if w10 ~= Vector3.zero then
			_state = 70
		else
			_state = 71
		end
	end,
	[69] = function(...)
		w800003 = 475722759
		_state = 69
	end,
	[70] = function(...)
		_state = 72
	end,
	[71] = function(...)
		_state = 73
	end,
	[72] = function(...)
		w10 = w14.Position
		_state = 75
	end,
	[73] = function(...)
		_state = 74
	end,
	[74] = function(...)
		w15 = 35
		_state = 76
	end,
	[75] = function(...)
		w11 = w7.Position
		_state = 77
	end,
	[76] = function(...)
		_state = 78
	end,
	[77] = function(...)
		w10 -= w11
		_state = 79
	end,
	[78] = function(...)
		_state = 80
	end,
	[79] = function(...)
		w10 = w10.Magnitude
		_state = 81
	end,
	[80] = function(...)
		T1["36_59_1"] = table.pack(P1["G_2"]())
		if T1["36_59_1"][1] then
			_state = 82
		else
			_state = 83
		end
	end,
	[81] = function(...)
		if w10 > 5 then
			_state = 84
		else
			_state = 85
		end
	end,
	[82] = function(...)
		w7 = T1["36_59_1"][2]
		w8 = T1["36_59_1"][3]
		w800003 = T1["36_59_1"][1]
		_state = 51
	end,
	[83] = function(...)
		w800003 = T1["36_59_1"][1]
		_state = 52
	end,
	[84] = function(...)
		_state = 86
	end,
	[85] = function(...)
		_state = 87
	end,
	[86] = function(...)
		_state = 89
	end,
	[87] = function(...)
		w16 = string.format
		_state = 88
	end,
	[88] = function(...)
		w18 = w4.DisplayName
		_state = 90
	end,
	[89] = function(...)
		w15 = 39
		_state = 91
	end,
	[90] = function(...)
		w19 = w4.Name
		_state = 92
	end,
	[91] = function(...)
		_state = 93
	end,
	[92] = function(...)
		w800003 = 475722759
		_state = 92
	end,
	[93] = function(...)
		_state = 94
	end,
	[94] = function(...)
		w800003 = 475722759
		_state = 94
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v124, v129, v134)
T["28612_4935_1"] = table.pack(v2(R[3][1]))
v2 = task.spawn
R[3][1] = (function(cap_d0_1, cap_d0_2)
return function(...)
local w2, w3, w4, w5, w8, w9, w10, w11, w800001, w810001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w4 = workspace
		_state = 2
	end,
	[2] = function(...)
		w3 = w4
		w2 = w4.GetChildren
		w800001 = w4
		_state = 3
	end,
	[3] = function(...)
		T1["42_2_1"] = table.pack(w2(w3))
		w2 = T1["42_2_1"][1]
		w3 = T1["42_2_1"][2]
		w4 = T1["42_2_1"][3]
		w800001 = 1
		_state = 4
	end,
	[4] = function(...)
		P1["t_1"] = 2
		P1["G_1"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w2, w3, w4)
		w800001 = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w2, w3, w4)
		_state = 5
	end,
	[5] = function(...)
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		T1["17_6_1"] = table.pack(P1["G_1"]())
		if T1["17_6_1"][1] then
			_state = 8
		else
			_state = 9
		end
	end,
	[8] = function(...)
		w3 = T1["17_6_1"][2]
		w4 = T1["17_6_1"][3]
		w800001 = T1["17_6_1"][1]
		_state = 10
	end,
	[9] = function(...)
		w800001 = T1["17_6_1"][1]
		_state = 11
	end,
	[10] = function(...)
		_state = 13
	end,
	[11] = function(...)
		_state = 12
	end,
	[12] = function(...)
		return table.pack()
	end,
	[13] = function(...)
		w8 = w4.Name
		_state = 14
	end,
	[14] = function(...)
		w11 = w8 == "PlayerCharacterLocationDetector"
		_state = 15
	end,
	[15] = function(...)
		_state = 16
	end,
	[16] = function(...)
		if w11 then
			_state = 17
		else
			_state = 18
		end
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		_state = 20
	end,
	[19] = function(...)
		_state = 22
	end,
	[20] = function(...)
		w10 = w4.Name
		_state = 21
	end,
	[21] = function(...)
		w9 = w10
		w8 = w10.match
		w800001 = w10
		_state = 23
	end,
	[22] = function(...)
		w8 = cap_d0_1.UnusedPCLDS
		_state = 24
	end,
	[23] = function(...)
		w10 = "PCLD"
		_state = 25
	end,
	[24] = function(...)
		w8[w4] = true
		_state = 26
	end,
	[25] = function(...)
		T1["33_20_1"] = table.pack(w8(w9, w10))
		w810001 = w8
		w8 = T1["33_20_1"][1]
		w800001 = w810001
		_state = 27
	end,
	[26] = function(...)
		w9 = tostring
		_state = 28
	end,
	[27] = function(...)
		w11 = w8
		_state = 29
	end,
	[28] = function(...)
		T1["21_23_1"] = table.pack(w9(w4))
		w9 = T1["21_23_1"][1]
		_state = 30
	end,
	[29] = function(...)
		w5 = 2
		_state = 31
	end,
	[30] = function(...)
		w9 = "PCLDDestroyed" .. w9
		_state = 32
	end,
	[31] = function(...)
		_state = 33
	end,
	[32] = function(...)
		_state = 34
	end,
	[33] = function(...)
		_state = 35
	end,
	[34] = function(...)
		w5 = 5
		_state = 36
	end,
	[35] = function(...)
		if w11 then
			_state = 37
		else
			_state = 38
		end
	end,
	[36] = function(...)
		_state = 40
	end,
	[37] = function(...)
		_state = 22
	end,
	[38] = function(...)
		_state = 39
	end,
	[39] = function(...)
		_state = 41
	end,
	[40] = function(...)
		_state = 42
	end,
	[41] = function(...)
		T1["16_34_1"] = table.pack(P1["G_1"]())
		if T1["16_34_1"][1] then
			_state = 43
		else
			_state = 44
		end
	end,
	[42] = function(...)
		w8 = cap_d0_2.AddConnection
		_state = 46
	end,
	[43] = function(...)
		w3 = T1["16_34_1"][2]
		w4 = T1["16_34_1"][3]
		w800001 = T1["16_34_1"][1]
		_state = 13
	end,
	[44] = function(...)
		w800001 = T1["16_34_1"][1]
		_state = 45
	end,
	[45] = function(...)
		_state = 12
	end,
	[46] = function(...)
		w10 = w4.AncestryChanged
		_state = 47
	end,
	[47] = function(...)
		w11 = (function(cap_d1_2, cap_d1_4)
		return function(...)
		local u1, u3, u33, u36, u37
		local T2, P2 = {}, {}
		u36 = ...
		u37 = select(2, ...)
		if u37 then
			return
		else
			u1 = cap_d0_1.UnusedPCLDS
			u3 = cap_d1_2
			u1[u3] = u33
			u1 = cap_d0_2.RemoveConnection
			u3 = cap_d1_4
			T2["7_11_1"] = table.pack(u1(u3))
			return
		end
		end
		end)(w4, w9)
		_state = 48
	end,
	[48] = function(...)
		T1["9_39_1"] = table.pack(w8(w9, w10, w11))
		w800001 = 3
		_state = 49
	end,
	[49] = function(...)
		w8 = cap_d0_2.ApplyPCLDStyle
		_state = 50
	end,
	[50] = function(...)
		T1["11_41_1"] = table.pack(w8(w4))
		_state = 51
	end,
	[51] = function(...)
		_state = 52
	end,
	[52] = function(...)
		w5 = 14
		_state = 53
	end,
	[53] = function(...)
		_state = 54
	end,
	[54] = function(...)
		_state = 39
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v129, v134)
T["28615_4941_1"] = table.pack(v2(R[3][1]))
v132 = 27314
v2 = v84[1242898461]
v2 = v2[233774460614]
R[3][1] = game
T["27318_4955_1"] = table.pack(v2(R[3][1]))
v2 = T["27318_4955_1"][1]
v2 = v2.Network
v2 = v2.ServerStatsItem
v132 = 28725
v4 = v2["Data Ping"]
R[5][1] = 0
R[12][1] = 0
v2 = v84[10665960390]
v2 = v2[223345913223]
R[3][1] = os
T["28732_4979_1"] = table.pack(v2(R[3][1]))
v13 = T["28732_4979_1"][1]
v2 = tick
T["28734_4983_1"] = table.pack(v2())
R[14][1] = T["28734_4983_1"][1]
v2 = v124.RunS
v132 = 28415
v17 = v2.RenderStepped
R[3][1] = v17
v2 = v17.Connect
v800001 = v17
v17 = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4)
return function(...)
local w2, w3, w4, w6, w7, w10, w12, w800001
local T1, P1 = {}, {}
w6 = cap_d0_1
w10 = tonumber
w12 = cap_d0_2
w3 = w12
w2 = w12.GetValueString
w800001 = w12
T1["48_4_1"] = table.pack(w2(w3))
w4 = T1["48_4_1"][1]
w7 = 5
w3 = w4
w2 = w4.match
w800001 = w4
w4 = "%d+"
T1["9_12_1"] = table.pack(w2(w3, w4))
w2 = table.pack(table.unpack(T1["9_12_1"], 1, T1["9_12_1"].n))
w800001 = 2
T1["10_13_1"] = table.pack(w10(table.unpack(T1["9_12_1"], 1, T1["9_12_1"].n)))
w2 = T1["10_13_1"][1]
if w2 then
else
	w2 = 0
	w7 = 26
end
w6.Ping = w2
w2 = cap_d0_3[1]
w2 += 1
cap_d0_3[1] = w2
w2 = tick
T1["15_29_1"] = table.pack(w2())
w2 = T1["15_29_1"][1]
w3 = cap_d0_4[1]
w3 = w2 - w3
if w3 >= 1 then
	w7 = 20
	w6 = cap_d0_3[1]
	cap_d0_1.FPS = w6
	cap_d0_3[1] = 0
	cap_d0_4[1] = w2
	return
else
	return
end
end
end)(v129, v4, R[5], R[12])
T["28419_4999_1"] = table.pack(v2(R[3][1], v17))
v2 = task.spawn
v132 = 27522
R[3][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6)
return function(...)
local w3, w6, w7, w8, w9, w10, w11, w800001, w800002
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w6 = 467776940
		_state = 2
	end,
	[2] = function(...)
		w800001 = w6
		_state = 3
	end,
	[3] = function(...)
		w6 = 3977216557
		_state = 4
	end,
	[4] = function(...)
		w7 = w800001
		_state = 5
	end,
	[5] = function(...)
		w7 = w7 == 165371676
		_state = 6
	end,
	[6] = function(...)
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w3 = 10
		_state = 9
	end,
	[9] = function(...)
		_state = 10
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		_state = 12
	end,
	[12] = function(...)
		_state = 13
	end,
	[13] = function(...)
		_state = 14
	end,
	[14] = function(...)
		w6 = task.wait
		_state = 15
	end,
	[15] = function(...)
		T1["110_14_1"] = table.pack(w6(0.5))
		w6 = T1["110_14_1"][1]
		_state = 16
	end,
	[16] = function(...)
		if w6 then
			_state = 17
		else
			_state = 18
		end
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		_state = 20
	end,
	[19] = function(...)
		w6 = os.clock
		_state = 21
	end,
	[20] = function(...)
		w800002 = 467786283
		_state = 20
	end,
	[21] = function(...)
		T1["2_18_1"] = table.pack(w6())
		w6 = T1["2_18_1"][1]
		_state = 22
	end,
	[22] = function(...)
		_state = 23
	end,
	[23] = function(...)
		w7 = cap_d0_1
		_state = 24
	end,
	[24] = function(...)
		w6 -= w7
		_state = 25
	end,
	[25] = function(...)
		w7 = math.floor
		_state = 26
	end,
	[26] = function(...)
		w8 = w6 / 3600
		_state = 27
	end,
	[27] = function(...)
		_state = 28
	end,
	[28] = function(...)
		w3 = 84
		_state = 29
	end,
	[29] = function(...)
		_state = 30
	end,
	[30] = function(...)
		_state = 31
	end,
	[31] = function(...)
		T1["85_28_1"] = table.pack(w7(w8))
		w8 = T1["85_28_1"][1]
		_state = 32
	end,
	[32] = function(...)
		w7 = math.floor
		_state = 33
	end,
	[33] = function(...)
		w9 = w6 % 3600
		_state = 34
	end,
	[34] = function(...)
		w9 /= 60
		_state = 35
	end,
	[35] = function(...)
		T1["89_32_1"] = table.pack(w7(w9))
		w9 = T1["89_32_1"][1]
		_state = 36
	end,
	[36] = function(...)
		w7 = math.floor
		_state = 37
	end,
	[37] = function(...)
		w6 %= 60
		_state = 38
	end,
	[38] = function(...)
		_state = 39
	end,
	[39] = function(...)
		w3 = 34
		_state = 40
	end,
	[40] = function(...)
		_state = 41
	end,
	[41] = function(...)
		_state = 42
	end,
	[42] = function(...)
		T1["35_39_1"] = table.pack(w7(w6))
		w10 = T1["35_39_1"][1]
		_state = 43
	end,
	[43] = function(...)
		w6 = string.format
		_state = 44
	end,
	[44] = function(...)
		w7 = "%02d:%02d:%02d"
		_state = 45
	end,
	[45] = function(...)
		T1["38_42_1"] = table.pack(w6(w7, w8, w9, w10))
		w6 = T1["38_42_1"][1]
		w800002 = 4
		_state = 46
	end,
	[46] = function(...)
		w7 = cap_d0_2.Elm
		_state = 47
	end,
	[47] = function(...)
		w7 = w7.YourServerTime
		_state = 48
	end,
	[48] = function(...)
		if w7 then
			_state = 49
		else
			_state = 50
		end
	end,
	[49] = function(...)
		_state = 51
	end,
	[50] = function(...)
		_state = 52
	end,
	[51] = function(...)
		w7 = cap_d0_2.Elm
		_state = 54
	end,
	[52] = function(...)
		w6 = cap_d0_3.PingNotifyEn
		_state = 53
	end,
	[53] = function(...)
		if w6 then
			_state = 55
		else
			_state = 56
		end
	end,
	[54] = function(...)
		w9 = w7.YourServerTime
		_state = 59
	end,
	[55] = function(...)
		_state = 57
	end,
	[56] = function(...)
		_state = 58
	end,
	[57] = function(...)
		w6 = cap_d0_4.Ping
		_state = 61
	end,
	[58] = function(...)
		w6 = cap_d0_2.Elm
		_state = 60
	end,
	[59] = function(...)
		w8 = w9
		w7 = w9.Set
		w800002 = w9
		_state = 62
	end,
	[60] = function(...)
		w6 = w6.YourPing
		_state = 63
	end,
	[61] = function(...)
		w800002 = 9242
		_state = 61
	end,
	[62] = function(...)
		w6 = "Playtime: " .. w6
		_state = 64
	end,
	[63] = function(...)
		if w6 then
			_state = 65
		else
			_state = 66
		end
	end,
	[64] = function(...)
		T1["82_57_1"] = table.pack(w7(w8, w6))
		_state = 68
	end,
	[65] = function(...)
		_state = 67
	end,
	[66] = function(...)
		_state = 14
	end,
	[67] = function(...)
		w6 = cap_d0_2.Elm
		_state = 69
	end,
	[68] = function(...)
		w3 = 73
		_state = 70
	end,
	[69] = function(...)
		w8 = w6.YourPing
		_state = 71
	end,
	[70] = function(...)
		_state = 72
	end,
	[71] = function(...)
		w7 = w8
		w6 = w8.Set
		w800002 = w8
		_state = 73
	end,
	[72] = function(...)
		_state = 52
	end,
	[73] = function(...)
		w8 = string.format
		_state = 74
	end,
	[74] = function(...)
		w10 = cap_d0_4.FPS
		_state = 75
	end,
	[75] = function(...)
		_state = 76
	end,
	[76] = function(...)
		w3 = 64
		_state = 77
	end,
	[77] = function(...)
		_state = 78
	end,
	[78] = function(...)
		_state = 79
	end,
	[79] = function(...)
		w11 = cap_d0_4.Ping
		_state = 80
	end,
	[80] = function(...)
		w9 = "FPS: %s\nPing: %s"
		_state = 81
	end,
	[81] = function(...)
		T1["67_72_1"] = table.pack(w8(w9, w10, w11))
		w8 = table.pack(table.unpack(T1["67_72_1"], 1, T1["67_72_1"].n))
		w800002 = 3
		_state = 82
	end,
	[82] = function(...)
		T1["68_73_1"] = table.pack(w6(w7, table.unpack(T1["67_72_1"], 1, T1["67_72_1"].n)))
		_state = 83
	end,
	[83] = function(...)
		w3 = 108
		_state = 84
	end,
	[84] = function(...)
		w800002 = 467786283
		_state = 84
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v13, v127, v133, v129, R[14], v134)
T["27524_5011_1"] = table.pack(v2(R[3][1]))
R[5] = {R[5][1]}
R[12] = {R[12][1]}
R[14] = {R[14][1]}
v2 = task.spawn
R[3][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3, cap_d0_4, cap_d0_5, cap_d0_6)
return function(...)
local w1, w2, w3, w78, w97
local T1, P1 = {}, {}
w2 = cap_d0_1
w3 = not w2
if w3 then
	w1 = 36
else
	w1 = 36
end
T1["37_10_1"] = table.pack(table.unpack(w97, 1, w97.n))
T1["37_10_2"] = table.pack(w78(table.unpack(T1["37_10_1"], 1, T1["37_10_1"].n)))
warn("[deobf] devirt-stub: devirt: corrupt/encrypted register index 9087 (at 70:38)")
return
end
end)(v124, v125, v134, v133, v129, v130)
T["27529_5021_1"] = table.pack(v2(R[3][1]))
v2 = task.spawn
v132 = 28859
R[3][1] = function(...)
local w1, w2, w3, w4, w5, w7, w8, w14, w18, w19, w24, w25, w800001, w800002, w800003, w810001
local R1 = { [6] = {}, [9] = {}, [10] = {}, [12] = {}, [15] = {}, [16] = {}, [17] = {}, [22] = {} }
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		_state = 2
	end,
	[2] = function(...)
		w1 = 389828359
		_state = 3
	end,
	[3] = function(...)
		w800003 = w1
		_state = 4
	end,
	[4] = function(...)
		w1 = 195345769
		_state = 5
	end,
	[5] = function(...)
		w800001 = w1
		_state = 6
	end,
	[6] = function(...)
		w1 = getgenv
		_state = 7
	end,
	[7] = function(...)
		T1["13_6_1"] = table.pack(w1())
		w1 = T1["13_6_1"][1]
		_state = 8
	end,
	[8] = function(...)
		w18 = 184
		_state = 9
	end,
	[9] = function(...)
		_state = 10
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		w1 = w1.LoadedTeleporter
		_state = 12
	end,
	[12] = function(...)
		if w1 then
			_state = 13
		else
			_state = 14
		end
	end,
	[13] = function(...)
		_state = 15
	end,
	[14] = function(...)
		_state = 16
	end,
	[15] = function(...)
		w800002 = 195335163
		_state = 15
	end,
	[16] = function(...)
		w1 = loadstring
		_state = 17
	end,
	[17] = function(...)
		w4 = game
		_state = 18
	end,
	[18] = function(...)
		w3 = w4
		w2 = w4.HttpGet
		w800002 = w4
		_state = 19
	end,
	[19] = function(...)
		w4 = "https://gitlab.com/m1kp0/libraries/raw/main/TheWorstUI.lua"
		_state = 20
	end,
	[20] = function(...)
		T1["175_17_1"] = table.pack(w2(w3, w4))
		w2 = table.pack(table.unpack(T1["175_17_1"], 1, T1["175_17_1"].n))
		w800002 = 2
		_state = 21
	end,
	[21] = function(...)
		w18 = 15
		_state = 22
	end,
	[22] = function(...)
		_state = 23
	end,
	[23] = function(...)
		_state = 24
	end,
	[24] = function(...)
		T1["16_21_1"] = table.pack(w1(table.unpack(T1["175_17_1"], 1, T1["175_17_1"].n)))
		w1 = T1["16_21_1"][1]
		_state = 25
	end,
	[25] = function(...)
		T1["17_22_1"] = table.pack(w1())
		w1 = T1["17_22_1"][1]
		_state = 26
	end,
	[26] = function(...)
		warn("[deobf] devirt-stub: devirt: unsupported assignment target")
		return table.pack()
	end,
	[27] = function(...)
		w1 = TeleporterUI
		_state = 28
	end,
	[28] = function(...)
		R1[6][1] = w1
		w5 = w1.CreateWindow
		w800002 = w1
		_state = 29
	end,
	[29] = function(...)
		w7 = {}
		_state = 30
	end,
	[30] = function(...)
		w7.Name = "Teleport"
		_state = 31
	end,
	[31] = function(...)
		w7.SizeX = 150
		_state = 32
	end,
	[32] = function(...)
		w7.CanResize = "X"
		_state = 33
	end,
	[33] = function(...)
		T1["25_30_1"] = table.pack(w5(R1[6][1], w7))
		w5 = T1["25_30_1"][1]
		w800002 = 2
		_state = 34
	end,
	[34] = function(...)
		w4 = {}
		_state = 35
	end,
	[35] = function(...)
		_state = 36
	end,
	[36] = function(...)
		_state = 37
	end,
	[37] = function(...)
		w18 = 30
		_state = 38
	end,
	[38] = function(...)
		_state = 39
	end,
	[39] = function(...)
		_state = 40
	end,
	[40] = function(...)
		w1 = w800003
		_state = 41
	end,
	[41] = function(...)
		w2 = w800001
		_state = 42
	end,
	[42] = function(...)
		w1 = 479785582
		_state = 43
	end,
	[43] = function(...)
		w800001 = w1
		_state = 44
	end,
	[44] = function(...)
		_state = 45
	end,
	[45] = function(...)
		R1[6][1] = CFrame.new
		_state = 46
	end,
	[46] = function(...)
		w7 = -491
		w8 = -7
		_state = 47
	end,
	[47] = function(...)
		R1[9][1] = -166
		_state = 48
	end,
	[48] = function(...)
		T1["155_45_1"] = table.pack(R1[6][1](w7, w8, R1[9][1]))
		w810001 = R1[6][1]
		R1[6][1] = T1["155_45_1"][1]
		w800002 = w810001
		_state = 49
	end,
	[49] = function(...)
		w4["Pink House"] = R1[6][1]
		_state = 50
	end,
	[50] = function(...)
		_state = 51
	end,
	[51] = function(...)
		R1[6][1] = CFrame.new
		_state = 52
	end,
	[52] = function(...)
		w7 = -535
		w8 = -7
		_state = 53
	end,
	[53] = function(...)
		_state = 54
	end,
	[54] = function(...)
		w18 = 35
		_state = 55
	end,
	[55] = function(...)
		_state = 56
	end,
	[56] = function(...)
		_state = 57
	end,
	[57] = function(...)
		R1[9][1] = 93
		_state = 58
	end,
	[58] = function(...)
		T1["37_55_1"] = table.pack(R1[6][1](w7, w8, R1[9][1]))
		w810001 = R1[6][1]
		R1[6][1] = T1["37_55_1"][1]
		w800002 = w810001
		_state = 59
	end,
	[59] = function(...)
		w4["Green House"] = R1[6][1]
		_state = 60
	end,
	[60] = function(...)
		R1[6][1] = CFrame.new
		_state = 61
	end,
	[61] = function(...)
		_state = 62
	end,
	[62] = function(...)
		w7 = 250
		w8 = -6
		_state = 63
	end,
	[63] = function(...)
		R1[9][1] = 463
		_state = 64
	end,
	[64] = function(...)
		T1["43_61_1"] = table.pack(R1[6][1](w7, w8, R1[9][1]))
		w810001 = R1[6][1]
		R1[6][1] = T1["43_61_1"][1]
		w800002 = w810001
		_state = 65
	end,
	[65] = function(...)
		_state = 66
	end,
	[66] = function(...)
		w18 = 143
		_state = 67
	end,
	[67] = function(...)
		_state = 68
	end,
	[68] = function(...)
		_state = 69
	end,
	[69] = function(...)
		w4["Purple House"] = R1[6][1]
		_state = 70
	end,
	[70] = function(...)
		R1[6][1] = CFrame.new
		_state = 71
	end,
	[71] = function(...)
		w7 = 554
		w8 = 123
		_state = 72
	end,
	[72] = function(...)
		R1[9][1] = -72
		_state = 73
	end,
	[73] = function(...)
		_state = 74
	end,
	[74] = function(...)
		T1["149_71_1"] = table.pack(R1[6][1](w7, w8, R1[9][1]))
		w810001 = R1[6][1]
		R1[6][1] = T1["149_71_1"][1]
		w800002 = w810001
		_state = 75
	end,
	[75] = function(...)
		w18 = 46
		_state = 76
	end,
	[76] = function(...)
		_state = 77
	end,
	[77] = function(...)
		_state = 78
	end,
	[78] = function(...)
		w4["China House"] = R1[6][1]
		_state = 79
	end,
	[79] = function(...)
		R1[6][1] = CFrame.new
		_state = 80
	end,
	[80] = function(...)
		w7 = 510
		w8 = 83
		_state = 81
	end,
	[81] = function(...)
		R1[9][1] = -339
		_state = 82
	end,
	[82] = function(...)
		T1["51_79_1"] = table.pack(R1[6][1](w7, w8, R1[9][1]))
		w810001 = R1[6][1]
		R1[6][1] = T1["51_79_1"][1]
		w800002 = w810001
		_state = 83
	end,
	[83] = function(...)
		_state = 84
	end,
	[84] = function(...)
		w18 = 135
		_state = 85
	end,
	[85] = function(...)
		_state = 86
	end,
	[86] = function(...)
		_state = 87
	end,
	[87] = function(...)
		w4["Blue House"] = R1[6][1]
		_state = 88
	end,
	[88] = function(...)
		R1[6][1] = CFrame.new
		_state = 89
	end,
	[89] = function(...)
		w7 = 0
		w8 = -7
		_state = 90
	end,
	[90] = function(...)
		R1[9][1] = 0
		_state = 91
	end,
	[91] = function(...)
		T1["140_88_1"] = table.pack(R1[6][1](w7, w8, R1[9][1]))
		w810001 = R1[6][1]
		R1[6][1] = T1["140_88_1"][1]
		w800002 = w810001
		_state = 92
	end,
	[92] = function(...)
		w4.Spawn = R1[6][1]
		_state = 93
	end,
	[93] = function(...)
		R1[10][1] = "Purple House"
		_state = 94
	end,
	[94] = function(...)
		_state = 95
	end,
	[95] = function(...)
		R1[12][1] = false
		_state = 96
	end,
	[96] = function(...)
		w1 = game.Players
		_state = 97
	end,
	[97] = function(...)
		w14 = w1.LocalPlayer
		_state = 98
	end,
	[98] = function(...)
		R1[15][1] = w25
		R1[16][1] = w25
		_state = 99
	end,
	[99] = function(...)
		R1[17][1] = 393976611
		_state = 100
	end,
	[100] = function(...)
		w19 = (function(cap_d1_1, cap_d1_2, cap_d1_3, cap_d1_4, cap_d1_5, cap_d1_6)
		return function(...)
		local u2, u3, u4, u5, u6, u7, u10, u800001, u810001
		local T2, P2 = {}, {}
		local _state = 1
		local _varargs = table.pack(...)
		local _handlers = {
			[1] = function(...)
				u2 = ...
				u800001 = 2
				_state = 2
			end,
			[2] = function(...)
				cap_d1_1[1] = u2
				_state = 3
			end,
			[3] = function(...)
				u3 = cap_d1_2.Character
				_state = 4
			end,
			[4] = function(...)
				u800001 = 517376552
				_state = 5
			end,
			[5] = function(...)
				u800001 = 176444306
				_state = 6
			end,
			[6] = function(...)
				if u3 then
					_state = 7
				else
					_state = 8
				end
			end,
			[7] = function(...)
				_state = 9
			end,
			[8] = function(...)
				_state = 10
			end,
			[9] = function(...)
				cap_d1_3[1] = u3
				_state = 12
			end,
			[10] = function(...)
				u3 = cap_d1_2.CharacterAdded
				_state = 11
			end,
			[11] = function(...)
				u10 = 26
				_state = 13
			end,
			[12] = function(...)
				u3 = cap_d1_3[1]
				_state = 14
			end,
			[13] = function(...)
				_state = 15
			end,
			[14] = function(...)
				u6 = cap_d1_3[1]
				_state = 16
			end,
			[15] = function(...)
				_state = 9
			end,
			[16] = function(...)
				if u3 then
					_state = 17
				else
					_state = 18
				end
			end,
			[17] = function(...)
				_state = 19
			end,
			[18] = function(...)
				_state = 20
			end,
			[19] = function(...)
				_state = 22
			end,
			[20] = function(...)
				_state = 21
			end,
			[21] = function(...)
				cap_d1_4[1] = u6
				_state = 23
			end,
			[22] = function(...)
				u7 = cap_d1_3[1]
				_state = 24
			end,
			[23] = function(...)
				u3 = cap_d1_4[1]
				_state = 25
			end,
			[24] = function(...)
				u4 = u7
				u3 = u7.FindFirstChild
				u800001 = u7
				_state = 26
			end,
			[25] = function(...)
				if u3 then
					_state = 27
				else
					_state = 28
				end
			end,
			[26] = function(...)
				u5 = "HumanoidRootPart"
				_state = 31
			end,
			[27] = function(...)
				_state = 29
			end,
			[28] = function(...)
				_state = 30
			end,
			[29] = function(...)
				u800001 = 535802440
				_state = 32
			end,
			[30] = function(...)
				return table.pack()
			end,
			[31] = function(...)
				T2["34_24_1"] = table.pack(u3(u4, u5))
				u810001 = u3
				u3 = T2["34_24_1"][1]
				u800001 = u810001
				_state = 33
			end,
			[32] = function(...)
				_state = 34
			end,
			[33] = function(...)
				u6 = u3
				_state = 35
			end,
			[34] = function(...)
				u3 = cap_d1_4[1]
				_state = 36
			end,
			[35] = function(...)
				u10 = 70
				_state = 37
			end,
			[36] = function(...)
				u2 = cap_d1_5[u2]
				_state = 38
			end,
			[37] = function(...)
				_state = 39
			end,
			[38] = function(...)
				u5 = cap_d1_6[1]
				_state = 40
			end,
			[39] = function(...)
				_state = 21
			end,
			[40] = function(...)
				u5 += 1485386
				_state = 41
			end,
			[41] = function(...)
				_state = 42
			end,
			[42] = function(...)
				_state = 43
			end,
			[43] = function(...)
				u10 = 64
				_state = 44
			end,
			[44] = function(...)
				_state = 45
			end,
			[45] = function(...)
				_state = 46
			end,
			[46] = function(...)
				_state = 47
			end,
			[47] = function(...)
				u3.CFrame = u2
				_state = 48
			end,
			[48] = function(...)
				u5 = ipairs
				_state = 49
			end,
			[49] = function(...)
				u6 = cap_d1_3[1]
				_state = 50
			end,
			[50] = function(...)
				u3 = u6
				u2 = u6.GetDescendants
				u800001 = u6
				_state = 51
			end,
			[51] = function(...)
				T2["56_44_1"] = table.pack(u2(u3))
				u3 = table.pack(table.unpack(T2["56_44_1"], 1, T2["56_44_1"].n))
				_state = 52
			end,
			[52] = function(...)
				u2 = u5
				_state = 53
			end,
			[53] = function(...)
				T2["58_46_1"] = table.pack(u2(table.unpack(T2["56_44_1"], 1, T2["56_44_1"].n)))
				u2 = T2["58_46_1"][1]
				u3 = T2["58_46_1"][2]
				u4 = T2["58_46_1"][3]
				u800001 = 1
				_state = 54
			end,
			[54] = function(...)
				P2["t_1"] = 2
				P2["G_1"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(u2, u3, u4)
				u800001 = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(u2, u3, u4)
				_state = 55
			end,
			[55] = function(...)
				T2["47_48_1"] = table.pack(P2["G_1"]())
				if T2["47_48_1"][1] then
					_state = 56
				else
					_state = 57
				end
			end,
			[56] = function(...)
				u3 = T2["47_48_1"][2]
				u4 = T2["47_48_1"][3]
				u800001 = T2["47_48_1"][1]
				_state = 58
			end,
			[57] = function(...)
				u800001 = T2["47_48_1"][1]
				_state = 59
			end,
			[58] = function(...)
				u6 = u4
				u5 = u4.IsA
				u800001 = u4
				_state = 60
			end,
			[59] = function(...)
				return table.pack()
			end,
			[60] = function(...)
				u7 = "BasePart"
				_state = 61
			end,
			[61] = function(...)
				T2["62_52_1"] = table.pack(u5(u6, u7))
				u5 = T2["62_52_1"][1]
				u800001 = 2
				_state = 62
			end,
			[62] = function(...)
				u800001 = 31637563
				_state = 63
			end,
			[63] = function(...)
				if u5 then
					_state = 64
				else
					_state = 65
				end
			end,
			[64] = function(...)
				_state = 66
			end,
			[65] = function(...)
				_state = 55
			end,
			[66] = function(...)
				u4.Velocity = Vector3.zero
				_state = 67
			end,
			[67] = function(...)
				u4.RotVelocity = Vector3.zero
				_state = 68
			end,
			[68] = function(...)
				T2["46_57_1"] = table.pack(P2["G_1"]())
				if T2["46_57_1"][1] then
					_state = 69
				else
					_state = 70
				end
			end,
			[69] = function(...)
				u3 = T2["46_57_1"][2]
				u4 = T2["46_57_1"][3]
				u800001 = T2["46_57_1"][1]
				_state = 58
			end,
			[70] = function(...)
				u800001 = T2["46_57_1"][1]
				_state = 59
			end,
		}
		while true do
			local _f = _handlers[_state]
			if not _f then
				warn("[deobf] unreachable _state " .. tostring(_state))
				return
			end
			local _r = _f(table.unpack(_varargs, 1, _varargs.n))
			if _r then
				return table.unpack(_r, 1, _r.n)
			end
		end
		end
		end)(R1[10], w14, R1[15], R1[16], w4, R1[17])
		_state = 101
	end,
	[101] = function(...)
		w1 = w800003
		_state = 102
	end,
	[102] = function(...)
		_state = 103
	end,
	[103] = function(...)
		w18 = 109
		_state = 104
	end,
	[104] = function(...)
		_state = 105
	end,
	[105] = function(...)
		_state = 106
	end,
	[106] = function(...)
		w1 = w1 == 242839942
		_state = 107
	end,
	[107] = function(...)
		_state = 108
	end,
	[108] = function(...)
		_state = 109
	end,
	[109] = function(...)
		w18 = 81
		_state = 110
	end,
	[110] = function(...)
		_state = 111
	end,
	[111] = function(...)
		_state = 112
	end,
	[112] = function(...)
		w1 = w800003
		_state = 113
	end,
	[113] = function(...)
		w1 += 170805154
		_state = 114
	end,
	[114] = function(...)
		w1 = w1 == 391399446
		_state = 115
	end,
	[115] = function(...)
		_state = 116
	end,
	[116] = function(...)
		_state = 117
	end,
	[117] = function(...)
		w18 = 90
		_state = 118
	end,
	[118] = function(...)
		_state = 119
	end,
	[119] = function(...)
		_state = 120
	end,
	[120] = function(...)
		w1 = w800001
		_state = 121
	end,
	[121] = function(...)
		_state = 122
	end,
	[122] = function(...)
		w1 += 3864218430
		_state = 123
	end,
	[123] = function(...)
		w1 = w1 % 4294967296 - w1 % 4294967296 % 1
		_state = 124
	end,
	[124] = function(...)
		w18 = 75
		_state = 125
	end,
	[125] = function(...)
		_state = 126
	end,
	[126] = function(...)
		_state = 127
	end,
	[127] = function(...)
		w1 = 362260111
		_state = 128
	end,
	[128] = function(...)
		R1[17][1] = w1
		_state = 129
	end,
	[129] = function(...)
		w2 = w25
		w3 = w25
		_state = 130
	end,
	[130] = function(...)
		w1 = w4
		_state = 131
	end,
	[131] = function(...)
		P1["t_1"] = 2
		P1["G_1"] = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w1, w2, w3)
		w800002 = (function(f, s, var) local co = coroutine.wrap(function() coroutine.yield(); for k, v in f, s, var do coroutine.yield(true, k, v) end end); co(); return co end)(w1, w2, w3)
		_state = 132
	end,
	[132] = function(...)
		T1["81_129_1"] = table.pack(P1["G_1"]())
		if T1["81_129_1"][1] then
			_state = 133
		else
			_state = 134
		end
	end,
	[133] = function(...)
		w2 = T1["81_129_1"][2]
		w3 = T1["81_129_1"][3]
		w800002 = T1["81_129_1"][1]
		_state = 135
	end,
	[134] = function(...)
		w800002 = T1["81_129_1"][1]
		_state = 136
	end,
	[135] = function(...)
		R1[9][1] = w25
		_state = 137
	end,
	[136] = function(...)
		w800002 = 389813239
		_state = 136
	end,
	[137] = function(...)
		w7 = w5
		R1[6][1] = w5.CreateButton
		w800002 = w5
		_state = 138
	end,
	[138] = function(...)
		w8 = {}
		_state = 139
	end,
	[139] = function(...)
		w8.Name = w2
		_state = 140
	end,
	[140] = function(...)
		R1[22][1] = 160664307
		_state = 141
	end,
	[141] = function(...)
		w24 = (function(cap_d1_1, cap_d1_2, cap_d1_3)
		return function(...)
		local u2, u4, u6
		local T2, P2 = {}, {}
		u2 = cap_d1_2[1]
		u6 = cap_d1_3[1]
		u2 = u2.Name
		u4 = cap_d1_1
		T2["20_6_1"] = table.pack(u4(u2))
		return
		end
		end)(w19, R1[9], R1[22])
		_state = 142
	end,
	[142] = function(...)
		R1[22][1] = 387049440
		_state = 143
	end,
	[143] = function(...)
		w8.Callback = w24
		_state = 144
	end,
	[144] = function(...)
		T1["123_139_1"] = table.pack(R1[6][1](w7, w8))
		w810001 = R1[6][1]
		R1[6][1] = T1["123_139_1"][1]
		w800002 = w810001
		_state = 145
	end,
	[145] = function(...)
		w18 = 111
		_state = 146
	end,
	[146] = function(...)
		_state = 147
	end,
	[147] = function(...)
		_state = 148
	end,
	[148] = function(...)
		R1[9][1] = R1[6][1]
		_state = 149
	end,
	[149] = function(...)
		R1[9] = {R1[9][1]}
		R1[22] = {R1[22][1]}
		_state = 150
	end,
	[150] = function(...)
		T1["114_145_1"] = table.pack(P1["G_1"]())
		if T1["114_145_1"][1] then
			_state = 151
		else
			_state = 152
		end
	end,
	[151] = function(...)
		w2 = T1["114_145_1"][2]
		w3 = T1["114_145_1"][3]
		w800002 = T1["114_145_1"][1]
		_state = 135
	end,
	[152] = function(...)
		w800002 = T1["114_145_1"][1]
		_state = 153
	end,
	[153] = function(...)
		_state = 154
	end,
	[154] = function(...)
		P1["G_1"] = P1["G_0"]
		P1["M_1"] = P1["M_0"]
		P1["D_1"] = P1["D_0"]
		P1["t_1"] = P1["t_0"]
		_state = 155
	end,
	[155] = function(...)
		w2 = w5
		w1 = w5.CreateToggle
		w800002 = w5
		_state = 156
	end,
	[156] = function(...)
		w3 = {}
		_state = 157
	end,
	[157] = function(...)
		w3.Name = "Loop TP"
		_state = 158
	end,
	[158] = function(...)
		R1[6][1] = 294864448
		_state = 159
	end,
	[159] = function(...)
		w7 = (function(cap_d1_1, cap_d1_2, cap_d1_3, cap_d1_4)
		return function(...)
		local u2, u3, u12, u27
		local T2, P2 = {}, {}
		local _state = 1
		local _varargs = table.pack(...)
		local _handlers = {
			[1] = function(...)
				u27 = ...
				_state = 2
			end,
			[2] = function(...)
				cap_d1_1[1] = u27
				_state = 3
			end,
			[3] = function(...)
				u2 = cap_d1_4[1]
				_state = 4
			end,
			[4] = function(...)
				u2 = 303186029
				_state = 5
			end,
			[5] = function(...)
				_state = 6
			end,
			[6] = function(...)
				_state = 7
			end,
			[7] = function(...)
				_state = 8
			end,
			[8] = function(...)
				u12 = 12
				_state = 9
			end,
			[9] = function(...)
				_state = 10
			end,
			[10] = function(...)
				_state = 11
			end,
			[11] = function(...)
				_state = 12
			end,
			[12] = function(...)
				u2 = cap_d1_1[1]
				_state = 13
			end,
			[13] = function(...)
				if u2 then
					_state = 14
				else
					_state = 15
				end
			end,
			[14] = function(...)
				_state = 16
			end,
			[15] = function(...)
				_state = 17
			end,
			[16] = function(...)
				u2 = task.wait
				_state = 19
			end,
			[17] = function(...)
				_state = 18
			end,
			[18] = function(...)
				return table.pack()
			end,
			[19] = function(...)
				T2["3_16_1"] = table.pack(u2())
				u2 = T2["3_16_1"][1]
				_state = 20
			end,
			[20] = function(...)
				if u2 then
					_state = 21
				else
					_state = 22
				end
			end,
			[21] = function(...)
				_state = 23
			end,
			[22] = function(...)
				_state = 24
			end,
			[23] = function(...)
				u2 = cap_d1_2
				_state = 25
			end,
			[24] = function(...)
				_state = 18
			end,
			[25] = function(...)
				u3 = cap_d1_3[1]
				_state = 26
			end,
			[26] = function(...)
				T2["16_21_1"] = table.pack(u2(u3))
				_state = 27
			end,
			[27] = function(...)
				u12 = 6
				_state = 28
			end,
			[28] = function(...)
				_state = 29
			end,
			[29] = function(...)
				_state = 12
			end,
		}
		while true do
			local _f = _handlers[_state]
			if not _f then
				warn("[deobf] unreachable _state " .. tostring(_state))
				return
			end
			local _r = _f(table.unpack(_varargs, 1, _varargs.n))
			if _r then
				return table.unpack(_r, 1, _r.n)
			end
		end
		end
		end)(R1[12], w19, R1[10], R1[6])
		_state = 160
	end,
	[160] = function(...)
		w18 = 64
		_state = 161
	end,
	[161] = function(...)
		_state = 162
	end,
	[162] = function(...)
		_state = 163
	end,
	[163] = function(...)
		R1[6][1] = 373371282
		_state = 164
	end,
	[164] = function(...)
		w3.Callback = w7
		_state = 165
	end,
	[165] = function(...)
		T1["67_158_1"] = table.pack(w1(w2, w3))
		_state = 166
	end,
	[166] = function(...)
		w1 = w800001
		_state = 167
	end,
	[167] = function(...)
		w1 = 195345769
		_state = 168
	end,
	[168] = function(...)
		w18 = 103
		_state = 169
	end,
	[169] = function(...)
		_state = 170
	end,
	[170] = function(...)
		_state = 171
	end,
	[171] = function(...)
		w800001 = w1
		_state = 172
	end,
	[172] = function(...)
		R1[10] = {R1[10][1]}
		R1[12] = {R1[12][1]}
		_state = 173
	end,
	[173] = function(...)
		R1[15] = {R1[15][1]}
		R1[16] = {R1[16][1]}
		_state = 174
	end,
	[174] = function(...)
		R1[17] = {R1[17][1]}
		R1[6] = {R1[6][1]}
		_state = 175
	end,
	[175] = function(...)
		w18 = 0
		_state = 176
	end,
	[176] = function(...)
		_state = 177
	end,
	[177] = function(...)
		_state = 178
	end,
	[178] = function(...)
		w1 = getgenv
		_state = 179
	end,
	[179] = function(...)
		T1["2_172_1"] = table.pack(w1())
		w1 = T1["2_172_1"][1]
		_state = 180
	end,
	[180] = function(...)
		w1.LoadedTeleporter = true
		_state = 181
	end,
	[181] = function(...)
		return table.pack()
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
T["28861_5033_1"] = table.pack(v2(R[3][1]))
v2 = task.spawn
R[3][1] = (function(cap_d0_1)
return function(...)
local w1, w2, w3, w4, w6, w10, w800001, w810001
local T1, P1 = {}, {}
w2 = getgenv
T1["10_1_1"] = table.pack(w2())
w2 = T1["10_1_1"][1]
w2 = w2.LoadedLogger
if w2 then
else
	w6 = cap_d0_1
	w10 = loadstring
	w4 = game
	w3 = w4
	w2 = w4.HttpGet
	w800001 = w4
	w4 = "https://gitlab.com/m1kp0/libraries/raw/main/TheWorstUI.lua"
	T1["20_15_1"] = table.pack(w2(w3, w4))
	w2 = table.pack(table.unpack(T1["20_15_1"], 1, T1["20_15_1"].n))
	w800001 = 2
	T1["22_17_1"] = table.pack(w10(table.unpack(T1["20_15_1"], 1, T1["20_15_1"].n)))
	w2 = T1["22_17_1"][1]
	T1["23_18_1"] = table.pack(w2())
	w2 = T1["23_18_1"][1]
	w6.TheWorstULogger = w2
	w4 = cap_d0_1.TheWorstULogger
	w3 = w4
	w2 = w4.CreateWindow
	w800001 = w4
	w4 = {}
	w4.Name = "Join-Leave"
	w4.SizeX = 300
	w4.SizeY = 210
	T1["33_28_1"] = table.pack(w2(w3, w4))
	w810001 = w2
	w2 = T1["33_28_1"][1]
	w800001 = w810001
	w4 = w2
	w3 = w2.CreateLabel
	w800001 = w2
	T1["35_30_1"] = table.pack(w3(w4, "TheWorst UI: Join-Leave-Kick Logger"))
	w3 = w2
	w810001 = w2
	w2 = w2.ScrollToBottom
	w800001 = w810001
	w1 = 38
	T1["39_35_1"] = table.pack(w2(w3))
end
w2 = getgenv
T1["5_9_1"] = table.pack(w2())
w2 = T1["5_9_1"][1]
w2.LoadedLogger = true
return
end
end)(v122)
T["28864_5039_1"] = table.pack(v2(R[3][1]))
v4 = v127.SettingsWindow
v132 = 28285
R[3][1] = v4
v2 = v4.CreateWindow
v800001 = v4
v4 = {}
v4.Folder = "TheWorstSaves"
v4.GameName = "FTAP"
T["28290_5057_1"] = table.pack(v2(R[3][1], v4))
v4 = v127.SettingsWindow
R[3][1] = v4
v2 = v4.LoadAutoloadConfigs
v800001 = v4
T["28293_5063_1"] = table.pack(v2(R[3][1]))
v4 = v127.Taskbar
R[3][1] = v4
v2 = v4.Init
v800001 = v4
T["28296_5069_1"] = table.pack(v2(R[3][1]))
v132 = 28683
v2 = print
R[3][1] = v122.TheWorstPrints
R[3][1] = R[3][1][7]
T["28687_5083_1"] = table.pack(v2(R[3][1]))
v2 = task.spawn
v132 = 27834
R[3][1] = (function(cap_d0_1, cap_d0_2, cap_d0_3)
return function(...)
local w1, w2, w3, w5, w6, w7, w9, w13, w800001
local T1, P1 = {}, {}
local _state = 1
local _varargs = table.pack(...)
local _handlers = {
	[1] = function(...)
		w2 = cap_d0_1.LoadAutoloadPlugins
		_state = 2
	end,
	[2] = function(...)
		T1["12_1_1"] = table.pack(w2())
		_state = 3
	end,
	[3] = function(...)
		_state = 4
	end,
	[4] = function(...)
		w2 = getgenv
		_state = 5
	end,
	[5] = function(...)
		T1["15_4_1"] = table.pack(w2())
		w2 = T1["15_4_1"][1]
		_state = 6
	end,
	[6] = function(...)
		w2.TheWorstPluginsLoaded = true
		_state = 7
	end,
	[7] = function(...)
		_state = 8
	end,
	[8] = function(...)
		w1 = 54
		_state = 9
	end,
	[9] = function(...)
		_state = 10
	end,
	[10] = function(...)
		_state = 11
	end,
	[11] = function(...)
		w2 = task.wait
		_state = 12
	end,
	[12] = function(...)
		T1["56_11_1"] = table.pack(w2())
		_state = 13
	end,
	[13] = function(...)
		w2 = getgenv
		_state = 14
	end,
	[14] = function(...)
		T1["58_13_1"] = table.pack(w2())
		w2 = T1["58_13_1"][1]
		_state = 15
	end,
	[15] = function(...)
		w2 = w2.TheWorstPluginsLoaded
		_state = 16
	end,
	[16] = function(...)
		if w2 then
			_state = 17
		else
			_state = 18
		end
	end,
	[17] = function(...)
		_state = 19
	end,
	[18] = function(...)
		_state = 11
	end,
	[19] = function(...)
		_state = 20
	end,
	[20] = function(...)
		w2 = print
		_state = 21
	end,
	[21] = function(...)
		w5 = cap_d0_1.Round
		_state = 22
	end,
	[22] = function(...)
		w6 = tick
		_state = 23
	end,
	[23] = function(...)
		T1["44_20_1"] = table.pack(w6())
		w6 = T1["44_20_1"][1]
		_state = 24
	end,
	[24] = function(...)
		w7 = cap_d0_2.StartTime
		_state = 25
	end,
	[25] = function(...)
		w1 = 48
		_state = 26
	end,
	[26] = function(...)
		_state = 27
	end,
	[27] = function(...)
		_state = 28
	end,
	[28] = function(...)
		w6 -= w7
		_state = 29
	end,
	[29] = function(...)
		T1["50_26_1"] = table.pack(w5(w6))
		w5 = T1["50_26_1"][1]
		_state = 30
	end,
	[30] = function(...)
		w5 ..= "s"
		_state = 31
	end,
	[31] = function(...)
		w3 = "TheWorst HvH Loaded: " .. w5
		_state = 32
	end,
	[32] = function(...)
		T1["53_29_1"] = table.pack(w2(w3))
		_state = 33
	end,
	[33] = function(...)
		_state = 34
	end,
	[34] = function(...)
		w5 = cap_d0_3.Taskbar
		_state = 35
	end,
	[35] = function(...)
		w3 = w5
		w2 = w5.CreateNotification
		w800001 = w5
		_state = 36
	end,
	[36] = function(...)
		w9 = {}
		_state = 37
	end,
	[37] = function(...)
		w9.Name = "TheWorst"
		_state = 38
	end,
	[38] = function(...)
		w5 = string.format
		_state = 39
	end,
	[39] = function(...)
		_state = 40
	end,
	[40] = function(...)
		w1 = 19
		_state = 41
	end,
	[41] = function(...)
		_state = 42
	end,
	[42] = function(...)
		_state = 43
	end,
	[43] = function(...)
		w6 = cap_d0_1.Round
		_state = 44
	end,
	[44] = function(...)
		w7 = tick
		_state = 45
	end,
	[45] = function(...)
		T1["22_42_1"] = table.pack(w7())
		w7 = T1["22_42_1"][1]
		_state = 46
	end,
	[46] = function(...)
		w13 = cap_d0_2.StartTime
		_state = 47
	end,
	[47] = function(...)
		w7 -= w13
		_state = 48
	end,
	[48] = function(...)
		T1["25_45_1"] = table.pack(w6(w7))
		w7 = table.pack(table.unpack(T1["25_45_1"], 1, T1["25_45_1"].n))
		_state = 49
	end,
	[49] = function(...)
		w6 = "Loaded Successfully: %s seconds"
		_state = 50
	end,
	[50] = function(...)
		T1["27_47_1"] = table.pack(w5(w6, table.unpack(T1["25_45_1"], 1, T1["25_45_1"].n)))
		w5 = T1["27_47_1"][1]
		w800001 = 2
		_state = 51
	end,
	[51] = function(...)
		_state = 52
	end,
	[52] = function(...)
		w9.Description = w5
		_state = 53
	end,
	[53] = function(...)
		w9.Duration = 5
		_state = 54
	end,
	[54] = function(...)
		T1["31_51_1"] = table.pack(w2(w3, w9))
		_state = 55
	end,
	[55] = function(...)
		return table.pack()
	end,
}
while true do
	local _f = _handlers[_state]
	if not _f then
		warn("[deobf] unreachable _state " .. tostring(_state))
		return
	end
	local _r = _f(table.unpack(_varargs, 1, _varargs.n))
	if _r then
		return table.unpack(_r, 1, _r.n)
	end
end
end
end)(v134, v122, v127)
T["27836_5095_1"] = table.pack(v2(R[3][1]))
v2 = getgenv
T["27838_5099_1"] = table.pack(v2())
v2 = T["27838_5099_1"][1]
v2.LoadedTheWorstHvH = true
return
