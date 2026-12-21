--!nocheck
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")
local LP = Players.LocalPlayer

local GEnv = (type(getgenv) == "function" and getgenv()) or _G
if type(GEnv.__GPTWIN_UNLOAD) == "function" then pcall(GEnv.__GPTWIN_UNLOAD) end

local CFG_FILE = "gptwin_cfg_v2.json"
local DEFAULTS = {
    bhop = true, auto = true, noShift = true, maxSpd = 50, accel = 1.5,
    aim = false, aimFov = 140, aimSmooth = 6, aimPart = "Head", aimVis = true, aimTeam = true,
    aimPredict = 0.08, aimDist = 400, aimSticky = true, aimFovShow = true,
    rs = true, rsLearn = true, rsMin = 0, rsOnly = true, rsMode = "Built-in", rsGlobal = true, rsSigma = 18, rsMissPen = 0.35, rsHitBoost = 1.6, rsMoveZero = true, rsDefHold = true, rsTick = 2,
    phRandSec = 4, phL = 84, phR = 84, phYawAmp = 30, phSpeed = 5, phShowFake = false, abStandYaw = 0, abStandL = 84, abStandR = 84, abStandInv = "Jitter", abMoveYaw = 0, abMoveL = 30, abMoveR = 30, abMoveInv = "Jitter", abAirYaw = 0, abAirL = 84, abAirR = 84, abAirInv = "Random", abDuckYaw = 0, abDuckL = 58, abDuckR = 58, abDuckInv = "Jitter", hudNet = false, hudGraph = false, hudTarget = false, hudAA = false, hudHit = false, hudBoxes = false, lagAbuse = false, laStyle = "Max Burst", laLimit = 14, laChoke = 24, laFlush = 2, laVar = 0, chinaHat = false, hatSpeed = 2, hatSize = 1.6, wings = false, wingSize = 1, showFake = false, godMod = "Spin", godSide = "Jitter", godAmt = 60, godSpin = 200, godTick = 2, godMin = 24, godMax = 84, nlFlickOn = true, nlMod = "Off", nlModAmt = 40, nlBody = "Jitter", nlBodyAmt = 84, nlAd = false, nlScout = true, nlDeagle = true, nlLow = false, nlBaimHp = 61, rxMaster = true, rxAirZero = true, rxStandReset = true, rxFlip = true, rxLock = 12, rxLockOn = true, rxHitMem = true, rxSweep = true, rxRand = true, rxNoRepeat = true, rxMoveBaim = false, rxAirBaim = false, rxDuckSafe = true, rxPitch = false, rxFast = 12,
    airStuck = false, asHold = 0.6, asAfter = 0.12, asCool = 0.5, asOnlyTarget = true, asApex = true, fly = false, flyMode = "Fly", flySpeed = 40, flyBtn = true, flyUp = 0, ifire = false, ifHc = 1, ifMd = 1, ifUnchoke = true, ifNoSafe = true, ff = false, ffMode = "Fast", ffInterval = 24, ffAmt = 90, ffSide = "Alternate", ffRamp = 8, ffHold = 2,
    rollMode = "Off", rollAmt = 45, rollSpeed = 4,
    js = false, jsCool = 0.35, noSlow = false, antiFireSlow = true, afsWindow = 0.6, spd = false, spdMul = 1.15, bhopMulOn = false, bhopMul = 1.15, ms = false, msPeriod = 6, msHold = 1.2, msAmt = 110, pd = false, pdStyle = "Orbit", pdDist = 12, pdSpeed = 6, pdChoke = 14, pdSnap = true, pdSnapHold = 6, pdStand = true, pdWall = true, pdPulse = 0, peek = false, peekDist = 7, peekHold = 0.35, peekRange = 300, peekOnce = false, peekReturn = true, ct = false, ctText = "gpt win", ctAnim = "Static", ctSpeed = 8, axPitchFlip = false, axPitchA = "Down", axPitchB = "Up", axPitchSpeed = 3, axManual = false, axManualSpeed = 20, axManualRand = true, axAB = true, axOverlap = true, axBJit = true, axBRand = true, axFree = false, axLagPulse = false, axLagLo = 1, axLagHi = 14, axLagSpeed = 12, axAir = false, axAirPitch = "Up", axAirYaw = 90, xSilent = false, xUnchoke = true, xFlick = true, xFlickAmt = 100, xFlickFrames = 5, xBrute = false, xBruteSpeed = 2, xPitch = "Off", xHeadDmg = 0, xBodyDmg = 0, xLegDmg = 0, prec = false, precHc = 70, precAir = true, xBaim = false, xSafe = false, xMulti = 0, xAwall = false, xMode = "Adaptive", xMiss = 1, xBaimMiss = 2, xAuto = true, autoBox = true, autoBoxMiss = 2, aa = false, aaPreset = "Manual", aaPresetSpeed = 6, aaMinLimit = 20, lethal = true, rsPersist = true, aaYaw = 180, aaAt = true, aaMod = "Center", aaModOff = 30, aaPitch = "Down", aaL = 84, aaR = 84, aaInv = "Jitter", aaSpeed = 4, aaFl = false, aaFlLim = 6, aaFlVar = 0, aaFlick = false, aaFlickEvery = 14, aaFlickAmt = 90,
    rage = false, rageHc = 60, rageMd = 20, rageAirOn = true, rageHcAir = 35, rageBaimMiss = 2, rageSafe = false, rageHead = true, rageBody = true, rageLegs = false,
    esp = false, espBox = true, espName = true, espHp = true, espDist = true, espTeam = true, espMax = 800,
}
local S = {}
for k, v in pairs(DEFAULTS) do S[k] = v end

if type(isfile) == "function" and type(readfile) == "function" then
    pcall(function()
        if isfile(CFG_FILE) then
            local data = HttpService:JSONDecode(readfile(CFG_FILE))
            for k, v in pairs(data) do
                if DEFAULTS[k] ~= nil and type(DEFAULTS[k]) == type(v) then S[k] = v end
            end
        end
    end)
end

local saveQueued = false
local function save()
    if saveQueued or type(writefile) ~= "function" then return end
    saveQueued = true
    task.delay(1, function()
        saveQueued = false
        pcall(writefile, CFG_FILE, HttpService:JSONEncode(S))
    end)
end

local conns, undo = {}, {}
local peekBubble, PK, setPeek, flyBubble
PK = { on = false, phase = "idle", side = 1, t = 0, origin = nil, tried = 0, want = nil, drive = false, cal = false, sign = 1, off = 0 }
local ST = { bhop = "loading..." }
local RZ = { hits = 0, miss = 0, last = "-" }

local function bind(signal, fn)
    local c = signal:Connect(fn)
    conns[#conns + 1] = c
    return c
end

local function hookField(tbl, name, factory)
    local orig = tbl[name]
    if type(orig) ~= "function" then return false end
    local wrapper = factory(orig)
    local ok = pcall(function() tbl[name] = wrapper end)
    if not ok and type(setreadonly) == "function" then
        pcall(setreadonly, tbl, false)
        ok = pcall(function() tbl[name] = wrapper end)
    end
    if not ok then return false end
    undo[#undo + 1] = function() pcall(function() tbl[name] = orig end) end
    return true
end

local function findMod(...)
    local node = RS
    for _, part in ipairs({ ... }) do
        node = node and node:WaitForChild(part, 5)
    end
    return node
end

task.spawn(function()
    local ok, err = pcall(function()
        if type(require) ~= "function" then ST.bhop = "require() unavailable" return end
        local ev = findMod("SharedEngine", "ev")
        local cI = ev and ev:WaitForChild("ef", 5)
        local dd = ev and ev:WaitForChild("dd", 5)
        local mI = dd and dd:WaitForChild("u", 5)
        if not (cI and mI) then ST.bhop = "MoveEngine path not found" return end
        local consts, ME = require(cI), require(mI)
        RZ.ME = ME
        if type(ME) ~= "table" then ST.bhop = "MoveEngine is not a table" return end
        local BASE = (type(consts) == "table" and consts.MAX_BHOP_SPEED) or 29

        local a = hookField(ME, "SetMovementOptions", function(orig)
            return function(autoBhop, wide, fastStop, fastStopAir, fastLadder)
                if S.bhop then return orig(true, wide, S.prec or fastStop, S.prec or fastStopAir, fastLadder) end
                return orig(autoBhop, wide, S.prec or fastStop, S.prec or fastStopAir, fastLadder)
            end
        end)
        local b = hookField(ME, "Step", function(orig)
            return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21)
                if PK and PK.drive then
                    local ch0 = LP.Character
                    local hum0 = ch0 and ch0:FindFirstChildOfClass("Humanoid")
                    if not PK.driving and a2 == true and hum0 and hum0.MoveDirection.Magnitude > 0.5 and type(a3) == "number" then
                        local md = hum0.MoveDirection
                        local phi = math.atan2(md.X, md.Z)
                        local last = PK.sample
                        if last then
                            local dth = (a3 - last.th + math.pi) % (2 * math.pi) - math.pi
                            local dph = (phi - last.ph + math.pi) % (2 * math.pi) - math.pi
                            if math.abs(dph) > 0.6 and math.abs(dth) > 0.6 then
                                PK.sign = (dth * dph > 0) and 1 or -1
                                PK.off = a3 - PK.sign * phi
                                PK.cal = true
                            end
                        end
                        if not last or math.abs(((a3 - last.th + math.pi) % (2 * math.pi)) - math.pi) > 0.6 then
                            PK.sample = { th = a3, ph = phi }
                        end
                    end
                    if PK.want and PK.cal then
                        a2 = true
                        a3 = (PK.sign * PK.want + PK.off) % (2 * math.pi)
                        PK.driving = true
                    else
                        PK.driving = false
                    end
                end
                do
                    local now = os.clock()
                    if S.js and a5 ~= true and RZ.hasTarget and ME.IsInitialized() and ME.IsOnGround() and now - (ST.jsLast or 0) > S.jsCool then
                        a5 = true
                        ST.jsLast = now
                    end
                    if type(a9) == "number" and a9 < 1 then
                        if S.noSlow then a9 = 1
                        elseif S.antiFireSlow and now - (RZ.fired or 0) < S.afsWindow then a9 = 1 end
                    end
                    if S.spd and S.spdMul ~= 1 then
                        local b9 = (type(a9) == "number" and a9 > 0) and a9 or 1
                        a9 = b9 * S.spdMul
                    end
                end
                if S.bhop and ME.IsInitialized() then
                    if S.auto and a2 == true and a5 ~= true then a5 = true end
                    if S.noShift and a5 == true and not ME.IsOnGround() then a7 = false end
                    if a5 == true then
                        local base = (type(a9) == "number" and a9 > 0) and a9 or 1
                        a9 = base * S.accel
                        local target = S.maxSpd / BASE
                        local cur = (type(a10) == "number" and a10 > 0) and a10 or 1
                        if cur < target then a10 = target end
                    end
                end
                if S.bhopMulOn and S.bhopMul ~= 1 and (a5 == true or not ME.IsOnGround()) then
                    local b10 = (type(a10) == "number" and a10 > 0) and a10 or 1
                    a10 = b10 * S.bhopMul
                end
                return orig(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21)
            end
        end)
        ST.bhop = (a and b) and "hooked OK" or "hook failed (Step/Options missing)"
    end)
    if not ok then ST.bhop = "error: " .. tostring(err):sub(1, 60) end
end)

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

local function isEnemy(plr)
    if plr == LP then return false end
    if LP.Team ~= nil and plr.Team == LP.Team then return false end
    return true
end

local function charParts(plr)
    local c = plr.Character
    if not c then return nil end
    local hum = c:FindFirstChildOfClass("Humanoid")
    local hrp = c:FindFirstChild("HumanoidRootPart")
    if not (hum and hrp) or hum.Health <= 0 then return nil end
    return c, hum, hrp
end

local PART_CHOICES = { "Head", "Torso", "Closest" }

local function pickPart(c, hrp, cam, center)
    local choice = S.aimPart
    if choice == "Head" then return c:FindFirstChild("Head") or hrp end
    if choice == "Torso" then return c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso") or hrp end
    local best, bd = nil, math.huge
    for _, name in ipairs({ "Head", "UpperTorso", "Torso", "HumanoidRootPart", "LowerTorso" }) do
        local p = c:FindFirstChild(name)
        if p then
            local v, on = cam:WorldToViewportPoint(p.Position)
            if on then
                local d = (Vector2.new(v.X, v.Y) - center).Magnitude
                if d < bd then best, bd = p, d end
            end
        end
    end
    return best or hrp
end

local function visible(cam, part, c)
    local my = LP.Character
    rayParams.FilterDescendantsInstances = my and { my } or {}
    local origin = cam.CFrame.Position
    local res = Workspace:Raycast(origin, part.Position - origin, rayParams)
    return res == nil or (res.Instance and res.Instance:IsDescendantOf(c))
end

local aimTarget = nil
local function findTarget(cam)
    local size = cam.ViewportSize
    local center = Vector2.new(size.X / 2, size.Y / 2)
    local myChar = LP.Character
    local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if aimTarget and S.aimSticky then
        local c, hum, hrp = charParts(aimTarget)
        if c then
            local part = pickPart(c, hrp, cam, center)
            local v, on = cam:WorldToViewportPoint(part.Position)
            if on and (Vector2.new(v.X, v.Y) - center).Magnitude <= S.aimFov * 1.15 and (not S.aimVis or visible(cam, part, c)) then
                return aimTarget, part
            end
        end
        aimTarget = nil
    end
    local bestPlr, bestPart, bestD = nil, nil, S.aimFov
    for _, plr in ipairs(Players:GetPlayers()) do
        if isEnemy(plr) or (not S.aimTeam and plr ~= LP) then
            local c, hum, hrp = charParts(plr)
            if c then
                if not myHrp or (hrp.Position - myHrp.Position).Magnitude <= S.aimDist then
                    local part = pickPart(c, hrp, cam, center)
                    local v, on = cam:WorldToViewportPoint(part.Position)
                    if on then
                        local d = (Vector2.new(v.X, v.Y) - center).Magnitude
                        if d < bestD and (not S.aimVis or visible(cam, part, c)) then
                            bestPlr, bestPart, bestD = plr, part, d
                        end
                    end
                end
            end
        end
    end
    aimTarget = bestPlr
    return bestPlr, bestPart
end

bind(RunService.RenderStepped, function(dt)
    if not S.aim then aimTarget = nil return end
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local plr, part = findTarget(cam)
    if not (plr and part) then return end
    local vel = part.AssemblyLinearVelocity or Vector3.zero
    local aimPos = part.Position + vel * S.aimPredict
    local goal = CFrame.lookAt(cam.CFrame.Position, aimPos)
    local alpha = math.clamp((dt * 60) / math.max(S.aimSmooth, 1), 0, 1)
    cam.CFrame = cam.CFrame:Lerp(goal, alpha)
end)

local espObjects = {}

local function clearEsp(plr)
    local o = espObjects[plr]
    if not o then return end
    for _, inst in pairs(o) do
        if typeof(inst) == "Instance" then pcall(function() inst:Destroy() end) end
    end
    espObjects[plr] = nil
end

local guiParent
do
    local ok, h = pcall(function() return type(gethui) == "function" and gethui() or nil end)
    if ok and h then guiParent = h end
    if not guiParent then
        local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
        if ok2 and cg then guiParent = cg end
    end
    guiParent = guiParent or LP:WaitForChild("PlayerGui")
end

local function mk(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end

local gui = mk("ScreenGui", {
    Name = "gptwin" .. math.random(1000, 9999), ResetOnSpawn = false, DisplayOrder = 999, IgnoreGuiInset = true,
}, guiParent)

local function ensureEsp(plr, c)
    local o = espObjects[plr]
    if o and o.char ~= c then clearEsp(plr) o = nil end
    if o then return o end
    o = { char = c }
    o.hl = mk("Highlight", {
        Adornee = c, FillTransparency = 0.75, OutlineTransparency = 0,
        FillColor = Color3.fromRGB(255, 105, 180), OutlineColor = Color3.fromRGB(255, 255, 255),
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
    }, gui)
    local head = c:FindFirstChild("Head")
    if head then
        o.bb = mk("BillboardGui", {
            Adornee = head, Size = UDim2.fromOffset(120, 34), StudsOffset = Vector3.new(0, 2.4, 0), AlwaysOnTop = true,
        }, gui)
        o.txt = mk("TextLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 11,
            TextColor3 = Color3.fromRGB(255, 255, 255), TextStrokeTransparency = 0.4, Text = "",
        }, o.bb)
    end
    espObjects[plr] = o
    return o
end

local espAcc = 0
bind(RunService.Heartbeat, function(dt)
    espAcc = espAcc + dt
    if espAcc < 0.15 then return end
    espAcc = 0
    if not S.esp then
        for plr in pairs(espObjects) do clearEsp(plr) end
        return
    end
    local myChar = LP.Character
    local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            local c, hum, hrp = charParts(plr)
            local enemy = isEnemy(plr)
            local dist = (myHrp and hrp) and (hrp.Position - myHrp.Position).Magnitude or 0
            if c and (enemy or not S.espTeam) and dist <= S.espMax then
                local o = ensureEsp(plr, c)
                o.hl.Enabled = S.espBox
                o.hl.FillColor = enemy and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(90, 200, 255)
                if o.txt then
                    local parts = {}
                    if S.espName then parts[#parts + 1] = plr.DisplayName end
                    if S.espHp then parts[#parts + 1] = math.floor(hum.Health) .. "hp" end
                    if S.espDist then parts[#parts + 1] = math.floor(dist) .. "st" end
                    o.txt.Text = table.concat(parts, "  ")
                    o.bb.Enabled = #parts > 0
                end
            else
                clearEsp(plr)
            end
        end
    end
end)

bind(Players.PlayerRemoving, clearEsp)

local function dumpModules()
    local SE = RS:FindFirstChild("SharedEngine")
    if not SE then return "SharedEngine not found" end
    local out = {}
    for _, n in ipairs({ "m", "r", "p", "ap", "aa" }) do
        local inst = SE:FindFirstChild(n)
        if inst and inst:IsA("ModuleScript") then
            local ok, mod = pcall(require, inst)
            out[#out + 1] = "[" .. n .. "] " .. (ok and type(mod) or "require failed")
            if ok and type(mod) == "table" then
                local okK, keys = pcall(function()
                    local list = {}
                    for k in pairs(mod) do list[#list + 1] = k end
                    table.sort(list, function(x, y) return tostring(x) < tostring(y) end)
                    return list
                end)
                if okK then
                    for _, k in ipairs(keys) do
                        local okV, v = pcall(function() return mod[k] end)
                        out[#out + 1] = " " .. tostring(k) .. ":" .. (okV and type(v) or "locked")
                    end
                else
                    out[#out + 1] = " (module is locked)"
                end
            end
        else
            out[#out + 1] = "[" .. n .. "] missing"
        end
    end
    return table.concat(out, "\n")
end

local C = {
    bg = Color3.fromRGB(9, 13, 26), panel = Color3.fromRGB(13, 19, 38), item = Color3.fromRGB(19, 28, 52),
    acc = Color3.fromRGB(32, 156, 255), txt = Color3.fromRGB(226, 236, 252), dim = Color3.fromRGB(120, 138, 170),
    off = Color3.fromRGB(46, 62, 96),
}
local function round(o, r) mk("UICorner", { CornerRadius = UDim.new(0, r) }, o) end

local panel = mk("Frame", { Size = UDim2.fromOffset(460, 290), Position = UDim2.fromOffset(62, 40), BackgroundColor3 = C.bg, Visible = false }, gui)
round(panel, 14)
mk("UIStroke", { Color = C.acc, Thickness = 1.4, Transparency = 0.25 }, panel)
mk("UIGradient", {
    Rotation = 90,
    Color = ColorSequence.new(Color3.fromRGB(14, 22, 44), Color3.fromRGB(7, 10, 20)),
}, panel)

local bubble = mk("TextButton", {
    Size = UDim2.fromOffset(46, 46), Position = UDim2.fromOffset(8, 40), BackgroundColor3 = Color3.fromRGB(12, 20, 44),
    Text = "gw", TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBlack, TextSize = 17, AutoButtonColor = false,
}, gui)
round(bubble, 23)
mk("UIGradient", {
    Rotation = 45,
    Color = ColorSequence.new(Color3.fromRGB(32, 156, 255), Color3.fromRGB(90, 70, 255)),
}, bubble)
local bubbleStroke = mk("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Thickness = 2, Transparency = 0.35 }, bubble)

local aimBubble = mk("TextButton", {
    Size = UDim2.fromOffset(38, 38), Position = UDim2.fromOffset(12, 94), BackgroundColor3 = C.bg,
    Text = "A", TextColor3 = C.dim, Font = Enum.Font.GothamBold, TextSize = 16, AutoButtonColor = false,
}, gui)
round(aimBubble, 19)
local aimStroke = mk("UIStroke", { Color = C.off, Thickness = 1.5 }, aimBubble)

local fovRing = mk("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1, Visible = false,
}, gui)
round(fovRing, 1000)
mk("UIStroke", { Color = C.acc, Thickness = 1, Transparency = 0.5 }, fovRing)

local function makeDraggable(handle, target, onTap)
    local dragging, startPos, startIn, moved = false, nil, nil, false
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging, moved = true, false
            startIn, startPos = i.Position, target.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if onTap and not moved then onTap() end
                end
            end)
        end
    end)
    bind(UIS.InputChanged, function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = i.Position - startIn
            if d.Magnitude > 6 then moved = true end
            target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

local refreshers = {}
local function refreshAll()
    if flyBubble then flyBubble.Visible = S.flyBtn flyBubble.TextColor3 = S.fly and C.acc or C.dim end
    if peekBubble then peekBubble.Visible = S.peek if not S.peek and PK.on then setPeek(false) end end
    for _, fn in ipairs(refreshers) do fn() end
    aimBubble.TextColor3 = S.aim and C.acc or C.dim
    aimStroke.Color = S.aim and C.acc or C.off
    fovRing.Visible = S.aim and S.aimFovShow
    fovRing.Size = UDim2.fromOffset(S.aimFov * 2, S.aimFov * 2)
end

makeDraggable(bubble, bubble, function()
    panel.Visible = not panel.Visible
    local TS = game:GetService("TweenService")
    bubble.Size = UDim2.fromOffset(40, 40)
    TS:Create(bubble, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(46, 46) }):Play()
    TS:Create(bubbleStroke, TweenInfo.new(0.25), { Transparency = panel.Visible and 0 or 0.35 }):Play()
end)
makeDraggable(aimBubble, aimBubble, function() S.aim = not S.aim refreshAll() save() end)

flyBubble = mk("TextButton", {
    Size = UDim2.fromOffset(44, 44), Position = UDim2.fromOffset(12, 190), BackgroundColor3 = C.bg, Visible = false,
    Text = "FLY", TextColor3 = C.dim, Font = Enum.Font.GothamBlack, TextSize = 12, AutoButtonColor = false,
}, gui)
round(flyBubble, 22)
local flyStroke = mk("UIStroke", { Color = C.off, Thickness = 2 }, flyBubble)
makeDraggable(flyBubble, flyBubble, function()
    S.fly = not S.fly
    flyBubble.TextColor3 = S.fly and C.acc or C.dim
    flyStroke.Color = S.fly and C.acc or C.off
    refreshAll()
    save()
end)

peekBubble = mk("TextButton", {
    Size = UDim2.fromOffset(44, 44), Position = UDim2.fromOffset(12, 140), BackgroundColor3 = C.bg, Visible = false,
    Text = "PEEK", TextColor3 = C.dim, Font = Enum.Font.GothamBlack, TextSize = 11, AutoButtonColor = false,
}, gui)
round(peekBubble, 22)
local peekStroke = mk("UIStroke", { Color = C.off, Thickness = 2 }, peekBubble)
setPeek = function(v)
    PK.on = v
    PK.drive = v
    PK.want = nil
    PK.phase = "idle"
    PK.origin = nil
    peekBubble.TextColor3 = v and C.acc or C.dim
    peekStroke.Color = v and C.acc or C.off
    if not v then
        local ch = LP.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if hum then hum:Move(Vector3.zero, false) end
    end
end
makeDraggable(peekBubble, peekBubble, function() setPeek(not PK.on) end)
undo[#undo + 1] = function() setPeek(false) end

local header = mk("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = C.panel }, panel)
round(header, 10)
mk("TextLabel", {
    Size = UDim2.new(1, -60, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1, Text = "GPT WIN  \226\128\162  injector v36",
    TextColor3 = C.acc, Font = Enum.Font.GothamBlack, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
}, header)
local btnMin = mk("TextButton", { Size = UDim2.fromOffset(26, 22), Position = UDim2.new(1, -58, 0, 6), BackgroundColor3 = C.item, Text = "-", TextColor3 = C.txt, Font = Enum.Font.GothamBold, TextSize = 14 }, header)
local btnX = mk("TextButton", { Size = UDim2.fromOffset(26, 22), Position = UDim2.new(1, -30, 0, 6), BackgroundColor3 = C.item, Text = "x", TextColor3 = C.acc, Font = Enum.Font.GothamBold, TextSize = 13 }, header)
round(btnMin, 5) round(btnX, 5)
makeDraggable(header, panel)
btnMin.MouseButton1Click:Connect(function() panel.Visible = false end)

local sideBg = mk("Frame", { Size = UDim2.new(0, 118, 1, -42), Position = UDim2.fromOffset(6, 38), BackgroundColor3 = C.panel }, panel)
round(sideBg, 10)
local tabBar = mk("ScrollingFrame", { Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y }, sideBg)
local tabLayout = mk("UIListLayout", { Padding = UDim.new(0, 3) }, tabBar)
tabBar.ScrollingEnabled = true
tabBar.Active = true
tabBar.ScrollBarThickness = 2
tabBar.ScrollBarImageColor3 = Color3.fromRGB(32, 156, 255)
tabBar.AutomaticCanvasSize = Enum.AutomaticSize.None
local function syncTab() tabBar.CanvasSize = UDim2.fromOffset(0, tabLayout.AbsoluteContentSize.Y + 8) end
tabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(syncTab)
local pages, tabBtns, tabCount = {}, {}, 8

local function showPage(name)
    for n, p in pairs(pages) do p.Visible = (n == name) end
    for n, b in pairs(tabBtns) do
        b.BackgroundColor3 = (n == name) and C.item or C.panel
        b.TextColor3 = (n == name) and C.acc or C.dim
        local bar = b:FindFirstChild("AccentBar")
        if bar then bar.Visible = (n == name) end
    end
end

local function newPage(name)
    local b = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = C.panel, Text = name, TextColor3 = C.dim,
        Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false, TextXAlignment = Enum.TextXAlignment.Left,
    }, tabBar)
    mk("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 6) }, b)
    round(b, 7)
    local accBar = mk("Frame", { Name = "AccentBar", Size = UDim2.fromOffset(3, 16), Position = UDim2.new(0, -10, 0.5, -8), BackgroundColor3 = C.acc, Visible = false, BorderSizePixel = 0 }, b)
    round(accBar, 2)
    local p = mk("ScrollingFrame", {
        Size = UDim2.new(1, -138, 1, -48), Position = UDim2.fromOffset(130, 42), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 3, ScrollBarImageColor3 = C.acc, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
    }, panel)
    local lay = mk("UIListLayout", { Padding = UDim.new(0, 4) }, p)
    p.ScrollingEnabled = true
    p.Active = true
    p.ScrollingDirection = Enum.ScrollingDirection.Y
    p.AutomaticCanvasSize = Enum.AutomaticSize.None
    lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() p.CanvasSize = UDim2.fromOffset(0, lay.AbsoluteContentSize.Y + 12) end)
    pages[name], tabBtns[name] = p, b
    b.MouseButton1Click:Connect(function() showPage(name) end)
    return p
end

local function row(page, height)
    local r = mk("Frame", { Size = UDim2.new(1, -4, 0, height or 30), BackgroundColor3 = C.item }, page)
    round(r, 8)
    return r
end

local function rowLabel(r, text, width)
    return mk("TextLabel", {
        Size = UDim2.new(1, -width, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1, Text = text,
        TextColor3 = C.txt, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
    }, r)
end

local function addToggle(page, label, key)
    local r = row(page)
    rowLabel(r, label, 50)
    local hit = mk("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "" }, r)
    local pill = mk("Frame", { Size = UDim2.fromOffset(32, 16), Position = UDim2.new(1, -40, 0.5, -8), BackgroundColor3 = C.off }, r)
    round(pill, 8)
    local dot = mk("Frame", { Size = UDim2.fromOffset(12, 12), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = C.txt }, pill)
    round(dot, 6)
    local function refresh()
        pill.BackgroundColor3 = S[key] and C.acc or C.off
        dot.Position = S[key] and UDim2.fromOffset(18, 2) or UDim2.fromOffset(2, 2)
    end
    refresh()
    refreshers[#refreshers + 1] = refresh
    hit.MouseButton1Click:Connect(function() S[key] = not S[key] refreshAll() save() end)
end

local function addStepper(page, label, key, lo, hi, step, decimals)
    local r = row(page)
    rowLabel(r, label, 96)
    local minus = mk("TextButton", { Size = UDim2.fromOffset(22, 20), Position = UDim2.new(1, -90, 0.5, -10), BackgroundColor3 = C.off, Text = "-", TextColor3 = C.txt, Font = Enum.Font.GothamBold, TextSize = 14 }, r)
    local val = mk("TextLabel", { Size = UDim2.fromOffset(38, 20), Position = UDim2.new(1, -66, 0.5, -10), BackgroundTransparency = 1, Text = "", TextColor3 = C.acc, Font = Enum.Font.GothamBold, TextSize = 11 }, r)
    local plus = mk("TextButton", { Size = UDim2.fromOffset(22, 20), Position = UDim2.new(1, -28, 0.5, -10), BackgroundColor3 = C.off, Text = "+", TextColor3 = C.txt, Font = Enum.Font.GothamBold, TextSize = 14 }, r)
    round(minus, 5) round(plus, 5)
    local fmt = "%." .. (decimals or 0) .. "f"
    local function refresh() val.Text = string.format(fmt, S[key]) end
    refresh()
    refreshers[#refreshers + 1] = refresh
    local function bump(d)
        S[key] = tonumber(string.format("%.3f", math.clamp(S[key] + d * step, lo, hi)))
        refreshAll() save()
    end
    minus.MouseButton1Click:Connect(function() bump(-1) end)
    plus.MouseButton1Click:Connect(function() bump(1) end)
end

local function addChoice(page, label, key, options)
    local r = row(page)
    rowLabel(r, label, 90)
    local b = mk("TextButton", { Size = UDim2.fromOffset(78, 20), Position = UDim2.new(1, -84, 0.5, -10), BackgroundColor3 = C.off, Text = "", TextColor3 = C.acc, Font = Enum.Font.GothamBold, TextSize = 11 }, r)
    round(b, 5)
    local function refresh() b.Text = tostring(S[key]) end
    refresh()
    refreshers[#refreshers + 1] = refresh
    b.MouseButton1Click:Connect(function()
        local idx = table.find(options, S[key]) or 0
        S[key] = options[(idx % #options) + 1]
        refreshAll() save()
    end)
end

local function addLabel(page, text, height)
    return mk("TextLabel", {
        Size = UDim2.new(1, -4, 0, height or 30), BackgroundColor3 = C.panel, Text = text, TextColor3 = C.dim,
        Font = Enum.Font.Gotham, TextSize = 10, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
    }, page)
end

local function addButton(page, label, fn)
    local b = mk("TextButton", { Size = UDim2.new(1, -4, 0, 26), BackgroundColor3 = C.item, Text = label, TextColor3 = C.acc, Font = Enum.Font.GothamBold, TextSize = 11 }, page)
    round(b, 6)
    b.MouseButton1Click:Connect(fn)
    return b
end

local pMove = newPage("Move")
addToggle(pMove, "Faster Bhop", "bhop")
addToggle(pMove, "Auto Jump (always hop)", "auto")
addToggle(pMove, "Ignore Shift in Air", "noShift")
addStepper(pMove, "Max Speed", "maxSpd", 29, 80, 1, 0)
addStepper(pMove, "Accel Mult", "accel", 1, 4, 0.05, 2)
local lblBhop = addLabel(pMove, "", 24)

local pPeek = newPage("AI Peek")
addToggle(pPeek, "AI Peek (screen button)", "peek")
addStepper(pPeek, "Peek distance", "peekDist", 2, 20, 1, 0)
addStepper(pPeek, "Hold time (s)", "peekHold", 0.1, 1.5, 0.05, 2)
addStepper(pPeek, "Enemy range", "peekRange", 50, 800, 25, 0)
addToggle(pPeek, "Return to start after shot", "peekReturn")
addToggle(pPeek, "Turn off after one peek", "peekOnce")
local lblPeek = addLabel(pPeek, "", 30)
addLabel(pPeek, "With AI Peek on, tap the PEEK button on screen. The character peeks sideways until an enemy is visible, holds for the shot, then returns.", 56)

local pAim = newPage("Aim")
addToggle(pAim, "Aim Assist (A bubble)", "aim")
addToggle(pAim, "Show FOV Ring", "aimFovShow")
addStepper(pAim, "FOV Radius", "aimFov", 30, 400, 10, 0)
addStepper(pAim, "Smoothing", "aimSmooth", 1, 20, 1, 0)
addChoice(pAim, "Target Part", "aimPart", PART_CHOICES)
addToggle(pAim, "Visible Only", "aimVis")
addToggle(pAim, "Enemies Only", "aimTeam")
addToggle(pAim, "Sticky Target", "aimSticky")
addStepper(pAim, "Prediction (s)", "aimPredict", 0, 0.3, 0.01, 2)
addStepper(pAim, "Max Distance", "aimDist", 50, 1000, 50, 0)

local pVis = newPage("ESP")
addToggle(pVis, "ESP", "esp")
addToggle(pVis, "Highlight", "espBox")
addToggle(pVis, "Name", "espName")
addToggle(pVis, "Health", "espHp")
addToggle(pVis, "Distance", "espDist")
addToggle(pVis, "Enemies Only", "espTeam")
addStepper(pVis, "Max Distance", "espMax", 100, 2000, 100, 0)

local pGame = newPage("Game")
local GM = { win = nil, cats = {}, order = {}, cur = nil, rows = {}, status = "searching for the game menu..." }
local lblGame = addLabel(pGame, "", 44)
local catBtn
local listFrame = mk("Frame", { Size = UDim2.new(1, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, pGame)
mk("UIListLayout", { Padding = UDim.new(0, 4) }, listFrame)

GM.setValue = function(win, flag, el, value)
    local flags = type(win.Flags) == "table" and win.Flags or nil
    local function read()
        if flags and flags[flag] ~= nil then return flags[flag] end
        local t = el.Type
        if t == "Toggle" then return el.State end
        if t == "Slider" then return el.Value end
        return el.Selected
    end
    local function same(v)
        if type(value) == "number" then return type(v) == "number" and math.abs(v - value) < 1e-6 end
        return v == value
    end
    local before = read()
    local errs = {}
    local function try(label, fn)
        local ok, err = pcall(fn)
        if not ok then errs[#errs + 1] = label .. ": " .. tostring(err):sub(1, 50) end
        return ok
    end
    if flags then flags[flag] = value end
    local called = {}
    local function attempt(label, fn)
        if try(label, fn) then called[#called + 1] = label end
    end
    if type(el.SetValue) == "function" then
        attempt("el:SetValue", function() el:SetValue(value, false) end)
    end
    if type(el.Set) == "function" then
        attempt("el:Set", function() el:Set(value, false) end)
    end
    if type(win.Set) == "function" then
        attempt("win:Set", function() win:Set(flag, value, false) end)
    end
    if el.Type == "Toggle" and not same(read()) and type(el.Toggle) == "function" then
        attempt("el:Toggle", function() el:Toggle() end)
    end
    if flags then flags[flag] = value end
    local after = read()
    GM.status = (same(after) and "ok" or "NOT APPLIED") .. " [" .. table.concat(called, ",") .. "] " .. tostring(flag) .. ": " .. tostring(before) .. " -> " .. tostring(after) .. (errs[1] and (" | " .. errs[1]) or "")
end

local function elementTab(el)
    local sec = el.Section
    local tab = sec and sec.Tab
    local name = tab and (tab.Name or tab.Title)
    return (type(name) == "string" and name ~= "") and name or "Other"
end

local function elementValue(el, win)
    local t = el.Type
    if t == "Toggle" then return el.State == true or win.Flags[el.Flag or ""] == true end
    if t == "Slider" then return el.Value or win.Flags[el.Flag or ""] or 0 end
    return el.Selected or ""
end

local function clearList()
    for _, ch in ipairs(listFrame:GetChildren()) do
        if not ch:IsA("UIListLayout") then ch:Destroy() end
    end
end

local function gameToggle(flag, el, win)
    local r = row(listFrame)
    rowLabel(r, tostring(el.Name or flag), 50)
    local hit = mk("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "" }, r)
    local pill = mk("Frame", { Size = UDim2.fromOffset(32, 16), Position = UDim2.new(1, -40, 0.5, -8), BackgroundColor3 = C.off }, r)
    round(pill, 8)
    local dot = mk("Frame", { Size = UDim2.fromOffset(12, 12), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = C.txt }, pill)
    round(dot, 6)
    local function paint()
        local on = elementValue(el, win) == true
        pill.BackgroundColor3 = on and C.acc or C.off
        dot.Position = on and UDim2.fromOffset(18, 2) or UDim2.fromOffset(2, 2)
    end
    paint()
    hit.MouseButton1Click:Connect(function()
        GM.setValue(win, flag, el, not (elementValue(el, win) == true))
        paint()
    end)
end

local function gameSlider(flag, el, win)
    local r = row(listFrame)
    rowLabel(r, tostring(el.Name or flag), 96)
    local minus = mk("TextButton", { Size = UDim2.fromOffset(22, 20), Position = UDim2.new(1, -90, 0.5, -10), BackgroundColor3 = C.off, Text = "-", TextColor3 = C.txt, Font = Enum.Font.GothamBold, TextSize = 14 }, r)
    local val = mk("TextLabel", { Size = UDim2.fromOffset(38, 20), Position = UDim2.new(1, -66, 0.5, -10), BackgroundTransparency = 1, Text = "", TextColor3 = C.acc, Font = Enum.Font.GothamBold, TextSize = 11 }, r)
    local plus = mk("TextButton", { Size = UDim2.fromOffset(22, 20), Position = UDim2.new(1, -28, 0.5, -10), BackgroundColor3 = C.off, Text = "+", TextColor3 = C.txt, Font = Enum.Font.GothamBold, TextSize = 14 }, r)
    round(minus, 5) round(plus, 5)
    local lo, hi = tonumber(el.Min) or 0, tonumber(el.Max) or 100
    local step = tonumber(el.Step)
    if not step or step <= 0 then step = math.max((hi - lo) / 50, 0.01) end
    local function paint()
        local v = tonumber(elementValue(el, win)) or 0
        val.Text = (math.abs(v) >= 100 or v % 1 == 0) and string.format("%d", math.floor(v + 0.5)) or string.format("%.2f", v)
    end
    paint()
    local function bump(d)
        local v = math.clamp((tonumber(elementValue(el, win)) or 0) + d * step, lo, hi)
        GM.setValue(win, flag, el, v)
        paint()
    end
    minus.MouseButton1Click:Connect(function() bump(-1) end)
    plus.MouseButton1Click:Connect(function() bump(1) end)
end

local function gameDropdown(flag, el, win)
    local items = el.Items or el.Options
    if type(items) ~= "table" or #items == 0 then return end
    local r = row(listFrame)
    rowLabel(r, tostring(el.Name or flag), 100)
    local b = mk("TextButton", { Size = UDim2.fromOffset(88, 20), Position = UDim2.new(1, -94, 0.5, -10), BackgroundColor3 = C.off, Text = "", TextColor3 = C.acc, Font = Enum.Font.GothamBold, TextSize = 10 }, r)
    round(b, 5)
    local function paint() b.Text = tostring(elementValue(el, win)) end
    paint()
    b.MouseButton1Click:Connect(function()
        local cur = tostring(elementValue(el, win))
        local idx = 0
        for i, it in ipairs(items) do if tostring(it) == cur then idx = i break end end
        local nextItem = items[(idx % #items) + 1]
        GM.setValue(win, flag, el, nextItem)
        paint()
    end)
end

local function showCategory(name)
    GM.cur = name
    clearList()
    local win = GM.win
    if not win then return end
    if catBtn then catBtn.Text = name or "-" end
    local entries = {}
    for flag, el in pairs(win.Elements or {}) do
        if type(el) == "table" and elementTab(el) == name then entries[#entries + 1] = { flag = flag, el = el } end
    end
    table.sort(entries, function(a, b) return tostring(a.el.Name or a.flag) < tostring(b.el.Name or b.flag) end)
    for _, e in ipairs(entries) do
        local t = e.el.Type
        if t == "Toggle" then gameToggle(e.flag, e.el, win)
        elseif t == "Slider" then gameSlider(e.flag, e.el, win)
        elseif t == "Dropdown" or t == "Droplet" then gameDropdown(e.flag, e.el, win) end
    end
end

local function buildCategories()
    local win = GM.win
    GM.cats, GM.order = {}, {}
    for _, el in pairs(win.Elements or {}) do
        if type(el) == "table" and (el.Type == "Toggle" or el.Type == "Slider" or el.Type == "Dropdown" or el.Type == "Droplet") then
            local n = elementTab(el)
            if not GM.cats[n] then GM.cats[n] = true GM.order[#GM.order + 1] = n end
        end
    end
    table.sort(GM.order)
    GM.status = "game menu found: " .. #GM.order .. " tabs"
    showCategory(GM.order[1])
end

do
    local r = row(pGame)
    rowLabel(r, "Game tab", 100)
    catBtn = mk("TextButton", { Size = UDim2.fromOffset(88, 20), Position = UDim2.new(1, -94, 0.5, -10), BackgroundColor3 = C.off, Text = "-", TextColor3 = C.acc, Font = Enum.Font.GothamBold, TextSize = 10 }, r)
    round(catBtn, 5)
    catBtn.MouseButton1Click:Connect(function()
        if #GM.order == 0 then return end
        local idx = table.find(GM.order, GM.cur) or 0
        showCategory(GM.order[(idx % #GM.order) + 1])
    end)
end
addButton(pGame, "Copy game diagnostics", function()
    local out = { "status: " .. tostring(GM.status) }
    local win = GM.win
    if win then
        local n = 0
        for flag, el in pairs(win.Elements or {}) do
            n = n + 1
            if n <= 6 then
                local keys = {}
                if type(el) == "table" then
                    for k, v in pairs(el) do if type(v) == "function" then keys[#keys + 1] = tostring(k) end end
                    table.sort(keys)
                end
                out[#out + 1] = tostring(flag) .. " type=" .. tostring(type(el) == "table" and el.Type) .. " flagval=" .. tostring(win.Flags and win.Flags[flag]) .. " methods=" .. table.concat(keys, ",")
            end
        end
        out[#out + 1] = "elements: " .. n
        local wk = {}
        for k, v in pairs(win) do wk[#wk + 1] = tostring(k) .. ":" .. type(v) end
        table.sort(wk)
        out[#out + 1] = "window keys: " .. table.concat(wk, ",")
    else
        out[#out + 1] = "window not found"
    end
    local text = table.concat(out, "\n")
    if type(setclipboard) == "function" then pcall(setclipboard, text) end
    GM.status = "diagnostics copied to clipboard"
end)
addButton(pGame, "Rescan game menu", function()
    GM.win = nil
    GM.status = "searching for the game menu..."
end)

local function findWindow()
    if type(getgc) ~= "function" then return nil, "getgc unavailable" end
    local ok, list = pcall(getgc, true)
    if not ok then return nil, "getgc failed" end
    for _, t in ipairs(list) do
        if type(t) == "table" then
            local okF, flags = pcall(rawget, t, "Flags")
            if okF and type(flags) == "table" then
                local elements = rawget(t, "Elements")
                if type(elements) == "table" and type(rawget(t, "Set")) == "function" and next(elements) ~= nil then
                    return t
                end
            end
        end
    end
    return nil, "game menu not found"
end

task.spawn(function()
    while gui.Parent do
        if not GM.win then
            local win, why = findWindow()
            if win then
                GM.win = win
                pcall(buildCategories)
            else
                GM.status = why or "searching..."
            end
        end
        task.wait(GM.win and 5 or 3)
    end
end)


local pRes = newPage("Resolver")
addChoice(pRes, "Resolver mode", "rsMode", { "Smart", "Custom", "Hybrid", "Built-in" })
addToggle(pRes, "Share learning across enemies", "rsGlobal")
addToggle(pRes, "Learn from hit/miss", "rsLearn")
addToggle(pRes, "Save learning to file", "rsPersist")
addToggle(pRes, "Moving = offset 0", "rsMoveZero")
addToggle(pRes, "Hold on defensive flick", "rsDefHold")
addStepper(pRes, "Min confidence %", "rsMin", 0, 90, 5, 0)
addStepper(pRes, "Twist sigma", "rsSigma", 6, 45, 2, 0)
addStepper(pRes, "Miss penalty", "rsMissPen", 0.1, 0.9, 0.05, 2)
addStepper(pRes, "Hit boost", "rsHitBoost", 1, 3, 0.1, 1)
addStepper(pRes, "Tick every N frames", "rsTick", 1, 6, 1, 0)
local lblRes = addLabel(pRes, "", 40)
addButton(pRes, "Reset learning", function() if RZ.reset then RZ.reset() end end)

local pGod = newPage("God Mode AA")
addLabel(pGod, "Choose God Mode in AA > Preset.", 20)
addChoice(pGod, "Yaw modifier", "godMod", { "None", "Spin", "3-Way", "5-Way", "Sway", "Light Speed" })
addStepper(pGod, "Modifier amount", "godAmt", 0, 180, 5, 0)
addStepper(pGod, "Spin speed (deg/s)", "godSpin", 1, 720, 10, 0)
addChoice(pGod, "Side mode", "godSide", { "Static", "Jitter", "Random", "Drift", "LBY", "Phase", "Per Shift" })
addStepper(pGod, "Side flip interval", "godTick", 1, 16, 1, 0)
addStepper(pGod, "Min limit", "godMin", 10, 84, 2, 0)
addStepper(pGod, "Max limit", "godMax", 10, 84, 2, 0)

local pNL = newPage("NL AA and Rage")
addLabel(pNL, "NL AA: choose NL AA in AA > Preset.", 20)
addToggle(pNL, "Yaw flick (1 of 14 ticks sideways)", "nlFlickOn")
addChoice(pNL, "Yaw modifier pattern", "nlMod", { "Off", "Center", "Offset", "Random", "5-Way Spin" })
addStepper(pNL, "Modifier amount", "nlModAmt", 0, 180, 5, 0)
addChoice(pNL, "Body yaw pattern", "nlBody", { "Off", "Opposite", "Jitter", "Random" })
addStepper(pNL, "Body yaw amount", "nlBodyAmt", 0, 84, 2, 0)
addLabel(pNL, "Weapon adaptive rage (Scout and Deagle):", 20)
addToggle(pNL, "Adaptive config", "nlAd")
addToggle(pNL, "Adaptive: Scout", "nlScout")
addToggle(pNL, "Adaptive: Deagle", "nlDeagle")
addToggle(pNL, "Low damage mode", "nlLow")
addStepper(pNL, "Scout baim below HP", "nlBaimHp", 0, 100, 1, 0)

local pRX = newPage("Resolver X")
addToggle(pRX, "Resolver exploits master", "rxMaster")
addToggle(pRX, "Zero offset in air", "rxAirZero")
addToggle(pRX, "Zero right after stop", "rxStandReset")
addToggle(pRX, "Flip side on miss", "rxFlip")
addToggle(pRX, "Stable lock (hold working offset)", "rxLockOn")
addStepper(pRX, "Lock ticks", "rxLock", 4, 40, 2, 0)
addToggle(pRX, "Hit memory boost", "rxHitMem")
addToggle(pRX, "Sweep search after 3 misses", "rxSweep")
addToggle(pRX, "Random brute after 5 misses", "rxRand")
addToggle(pRX, "Never repeat missed offset", "rxNoRepeat")
addToggle(pRX, "Pitch cycle on misses (enemy)", "rxPitch")
addToggle(pRX, "Body aim while target moves fast", "rxMoveBaim")
addStepper(pRX, "Fast move speed", "rxFast", 4, 30, 1, 0)
addToggle(pRX, "Body aim in air", "rxAirBaim")
addToggle(pRX, "Safe point on duck", "rxDuckSafe")
addLabel(pRX, "Resolver X works with resolver mode Smart, Custom or Hybrid. Body aim and safe point rules work in any mode.", 52)

local pIF = newPage("Instant Fire")
addToggle(pIF, "Instant fire (min shot delay)", "ifire")
addStepper(pIF, "Max hitchance", "ifHc", 0, 100, 1, 0)
addStepper(pIF, "Max min damage", "ifMd", 1, 100, 1, 0)
addToggle(pIF, "Unchoke when target appears", "ifUnchoke")
addToggle(pIF, "Drop safe point", "ifNoSafe")
addLabel(pIF, "Instant fire caps hitchance and min damage at these values and flushes fake lag the moment a target appears, so the first shot goes out immediately. More shots will miss: use it with the resolver on Custom.", 84)

local pPrec = newPage("Precision")
addToggle(pPrec, "Precision mode", "prec")
addStepper(pPrec, "Min hitchance", "precHc", 0, 100, 5, 0)
addToggle(pPrec, "Block shots in air", "precAir")
addLabel(pPrec, "Precision: instant stop (fast stop on ground and in air), shoots only above min hitchance, waits for landing. Needs Rage overrides on.", 56)

local pCT = newPage("Clantag")
addToggle(pCT, "Clantag", "ct")
addChoice(pCT, "Text", "ctText", { "gpt win", "gptwin", "gpt.win", "GPT WIN", "femboy" })
addChoice(pCT, "Animation", "ctAnim", { "Static", "Type", "Scroll", "Blink" })
addStepper(pCT, "Speed (frames)", "ctSpeed", 2, 60, 2, 0)
local lblCT = addLabel(pCT, "", 40)

local pAB = newPage("AA Builder")
addLabel(pAB, "Choose Builder in AA > Preset. Each movement state has its own yaw, limits and inverter.", 44)
addLabel(pAB, "STAND", 18)
addStepper(pAB, "Stand: yaw add", "abStandYaw", -180, 180, 5, 0)
addStepper(pAB, "Stand: left limit", "abStandL", 0, 84, 2, 0)
addStepper(pAB, "Stand: right limit", "abStandR", 0, 84, 2, 0)
addChoice(pAB, "Stand: inverter", "abStandInv", { "Static", "Jitter", "Random", "Hold" })
addLabel(pAB, "MOVE", 18)
addStepper(pAB, "Move: yaw add", "abMoveYaw", -180, 180, 5, 0)
addStepper(pAB, "Move: left limit", "abMoveL", 0, 84, 2, 0)
addStepper(pAB, "Move: right limit", "abMoveR", 0, 84, 2, 0)
addChoice(pAB, "Move: inverter", "abMoveInv", { "Static", "Jitter", "Random", "Hold" })
addLabel(pAB, "AIR", 18)
addStepper(pAB, "Air: yaw add", "abAirYaw", -180, 180, 5, 0)
addStepper(pAB, "Air: left limit", "abAirL", 0, 84, 2, 0)
addStepper(pAB, "Air: right limit", "abAirR", 0, 84, 2, 0)
addChoice(pAB, "Air: inverter", "abAirInv", { "Static", "Jitter", "Random", "Hold" })
addLabel(pAB, "DUCK", 18)
addStepper(pAB, "Duck: yaw add", "abDuckYaw", -180, 180, 5, 0)
addStepper(pAB, "Duck: left limit", "abDuckL", 0, 84, 2, 0)
addStepper(pAB, "Duck: right limit", "abDuckR", 0, 84, 2, 0)
addChoice(pAB, "Duck: inverter", "abDuckInv", { "Static", "Jitter", "Random", "Hold" })

local pHUD = newPage("Diagnostics")
addToggle(pHUD, "Network: ping, jitter, loss", "hudNet")
addToggle(pHUD, "Latency graph", "hudGraph")
addToggle(pHUD, "Target analyzer", "hudTarget")
addToggle(pHUD, "AA diagnostics", "hudAA")
addToggle(pHUD, "Hitbox state display", "hudHit")
addToggle(pHUD, "Hitbox overlay on target", "hudBoxes")
addLabel(pHUD, "Panels appear on the left side of the screen. Drag the panel to move it.", 36)

local pVis = newPage("Visuals")
addToggle(pVis, "China hat", "chinaHat")
addStepper(pVis, "Hat size", "hatSize", 0.8, 3, 0.1, 1)
addStepper(pVis, "Hat spin speed", "hatSpeed", 0, 10, 0.5, 1)
addToggle(pVis, "Wings", "wings")
addStepper(pVis, "Wing size", "wingSize", 0.5, 2.5, 0.1, 1)
addToggle(pVis, "Show fake position", "showFake")

local pPH = newPage("Phantom AA")
addLabel(pPH, "Pick a Phantom profile in AA > Preset: Phantom Adaptive (switches profile by damage taken), Phantom Unstable (irregular pattern), Phantom Random (random profile on a timer), Phantom Custom (settings below).", 70)
addStepper(pPH, "Random: switch every (s)", "phRandSec", 1, 20, 1, 0)
addStepper(pPH, "Custom: left limit", "phL", 0, 84, 2, 0)
addStepper(pPH, "Custom: right limit", "phR", 0, 84, 2, 0)
addStepper(pPH, "Custom: yaw sway", "phYawAmp", 0, 180, 5, 0)
addStepper(pPH, "Custom: speed", "phSpeed", 1, 30, 1, 0)
addToggle(pPH, "Desync visualizer: show fake model", "phShowFake")
local lblPHV = addLabel(pPH, "", 70)

local pFly = newPage("Fly")
addToggle(pFly, "Fly", "fly")
addToggle(pFly, "Screen button", "flyBtn")
addChoice(pFly, "Mode", "flyMode", { "Fly", "Noclip" })
addStepper(pFly, "Speed (studs/s)", "flySpeed", 10, 120, 5, 0)
addLabel(pFly, "Move with the stick: you fly along where the camera looks. The server may snap you back; test on a private server first.", 56)

local pFF = newPage("Fake Flick")
addToggle(pFF, "Fake flick", "ff")
addChoice(pFF, "Mode", "ffMode", { "Fast", "Slow" })
addStepper(pFF, "Interval (ticks)", "ffInterval", 4, 120, 2, 0)
addStepper(pFF, "Flick angle", "ffAmt", 10, 180, 10, 0)
addChoice(pFF, "Side", "ffSide", { "Alternate", "Left", "Right", "Random" })
addStepper(pFF, "Fast: hold ticks", "ffHold", 1, 8, 1, 0)
addStepper(pFF, "Slow: ramp ticks", "ffRamp", 2, 40, 1, 0)

local pMV = newPage("Move+")
addToggle(pMV, "Air stuck (hover to shoot)", "airStuck")
addToggle(pMV, "Air stuck: only with target", "asOnlyTarget")
addToggle(pMV, "Air stuck: at jump apex", "asApex")
addStepper(pMV, "Air stuck: max hold (s)", "asHold", 0.2, 2, 0.05, 2)
addStepper(pMV, "Air stuck: release after shot (s)", "asAfter", 0.05, 0.6, 0.05, 2)
addStepper(pMV, "Air stuck: cooldown (s)", "asCool", 0.1, 3, 0.1, 1)
addToggle(pMV, "Jump scout", "js")
addStepper(pMV, "Jump scout cooldown (s)", "jsCool", 0.1, 1.5, 0.05, 2)
addToggle(pMV, "No slow", "noSlow")
addToggle(pMV, "Anti fire slow", "antiFireSlow")
addStepper(pMV, "Fire slow window (s)", "afsWindow", 0.1, 1.5, 0.05, 2)
addToggle(pMV, "Speed multiplier", "spd")
addStepper(pMV, "Speed x", "spdMul", 0.5, 2, 0.05, 2)
addToggle(pMV, "Bhop speed multiplier", "bhopMulOn")
addStepper(pMV, "Bhop speed x", "bhopMul", 0.5, 2, 0.05, 2)
addLabel(pMV, "Jump scout jumps when the ragebot has a target; shots in air use the air hitchance from Rage. Speed values are applied on your client; the server may correct large values.", 70)

local pPD = newPage("Pos Desync")
addToggle(pPD, "Position desync", "pd")
addChoice(pPD, "Style", "pdStyle", { "Orbit", "Zigzag", "Figure 8", "Teleport Hop" })
addStepper(pPD, "Distance", "pdDist", 2, 40, 1, 0)
addStepper(pPD, "Speed", "pdSpeed", 1, 20, 1, 0)
addStepper(pPD, "Choke ticks", "pdChoke", 2, 14, 1, 0)
addToggle(pPD, "Snap back to shoot", "pdSnap")
addStepper(pPD, "Snap hold (frames)", "pdSnapHold", 1, 30, 1, 0)
addToggle(pPD, "Only when standing", "pdStand")
addToggle(pPD, "Stop at walls", "pdWall")
addStepper(pPD, "Hop pulse (frames, 0=off)", "pdPulse", 0, 60, 2, 0)
local lblPD = addLabel(pPD, "", 30)

local pAX = newPage("AA Exploits")
addToggle(pAX, "Fake lag abuse", "lagAbuse")
addChoice(pAX, "Abuse style", "laStyle", { "Max Burst", "Peek Flush", "Shot Sync", "Random Burst" })
addStepper(pAX, "Abuse lag limit", "laLimit", 2, 14, 1, 0)
addStepper(pAX, "Burst choke frames", "laChoke", 4, 90, 2, 0)
addStepper(pAX, "Flush frames", "laFlush", 1, 8, 1, 0)
addStepper(pAX, "Abuse variability", "laVar", 0, 100, 5, 0)
addChoice(pAX, "Roll", "rollMode", { "Off", "Static", "Jitter", "Spin", "Random" })
addStepper(pAX, "Roll angle", "rollAmt", 5, 180, 5, 0)
addStepper(pAX, "Roll speed (frames)", "rollSpeed", 1, 30, 1, 0)
addToggle(pAX, "Model spoof", "ms")
addStepper(pAX, "Spoof period (choke ticks)", "msPeriod", 2, 14, 1, 0)
addStepper(pAX, "Spoof side hold (s)", "msHold", 0.2, 4, 0.1, 1)
addStepper(pAX, "Spoof yaw offset", "msAmt", 30, 180, 10, 0)
addToggle(pAX, "Pitch flip (real/fake pitch)", "axPitchFlip")
addChoice(pAX, "Pitch A", "axPitchA", { "Down", "Up", "Zero" })
addChoice(pAX, "Pitch B", "axPitchB", { "Up", "Down", "Zero" })
addStepper(pAX, "Pitch flip speed", "axPitchSpeed", 1, 20, 1, 0)
addToggle(pAX, "Manual sway (L/R/Back)", "axManual")
addStepper(pAX, "Manual speed (frames)", "axManualSpeed", 4, 90, 2, 0)
addToggle(pAX, "Manual random order", "axManualRand")
addToggle(pAX, "Engine anti-bruteforce", "axAB")
addToggle(pAX, "Engine avoid overlap", "axOverlap")
addToggle(pAX, "Engine body jitter", "axBJit")
addToggle(pAX, "Engine random jitter", "axBRand")
addToggle(pAX, "Freestanding", "axFree")
addToggle(pAX, "Fake lag pulse", "axLagPulse")
addStepper(pAX, "Lag low", "axLagLo", 1, 14, 1, 0)
addStepper(pAX, "Lag high", "axLagHi", 1, 14, 1, 0)
addStepper(pAX, "Lag pulse frames", "axLagSpeed", 2, 60, 2, 0)
addToggle(pAX, "Air AA (pitch + yaw in air)", "axAir")
addChoice(pAX, "Air pitch", "axAirPitch", { "Up", "Down", "Zero" })
addStepper(pAX, "Air yaw add", "axAirYaw", -180, 180, 15, 0)

local pE = newPage("Exploits")
addToggle(pE, "Silent aim override", "xSilent")
addToggle(pE, "Unchoke fake lag on shot", "xUnchoke")
addToggle(pE, "Shot flick (AA flips on fire)", "xFlick")
addStepper(pE, "Flick yaw amount", "xFlickAmt", 0, 180, 10, 0)
addStepper(pE, "Flick frames", "xFlickFrames", 1, 12, 1, 0)
addToggle(pE, "Brute scan on locked target", "xBrute")
addStepper(pE, "Brute speed (frames)", "xBruteSpeed", 1, 10, 1, 0)
addChoice(pE, "Force enemy pitch", "xPitch", { "Off", "Zero", "Down", "Up" })
addStepper(pE, "Head min dmg (0=off)", "xHeadDmg", 0, 150, 5, 0)
addStepper(pE, "Body min dmg (0=off)", "xBodyDmg", 0, 150, 5, 0)
addStepper(pE, "Legs min dmg (0=off)", "xLegDmg", 0, 150, 5, 0)

local pX = newPage("Rage+")
addToggle(pX, "Force body aim", "xBaim")
addToggle(pX, "Force safe point", "xSafe")
addStepper(pX, "Multipoint scale (0=off)", "xMulti", 0, 100, 5, 0)
addToggle(pX, "Autowall override", "xAwall")
addStepper(pX, "Resolver miss limit", "xMiss", 1, 8, 1, 0)
addStepper(pX, "Baim after misses", "xBaimMiss", 0, 8, 1, 0)
addToggle(pX, "Apply on change only", "xAuto")
local lblX = addLabel(pX, "", 28)

local pRage = newPage("Rage")
addToggle(pRage, "Rage overrides", "rage")
addStepper(pRage, "Hitchance", "rageHc", 0, 100, 5, 0)
addStepper(pRage, "Min damage", "rageMd", 0, 150, 5, 0)
addToggle(pRage, "Lower hitchance in air", "rageAirOn")
addStepper(pRage, "Air hitchance", "rageHcAir", 0, 100, 5, 0)
addToggle(pRage, "Hitbox: Head", "rageHead")
addToggle(pRage, "Hitbox: Body", "rageBody")
addToggle(pRage, "Hitbox: Legs", "rageLegs")
addToggle(pRage, "Force safe point", "rageSafe")
addToggle(pRage, "Lethal-aware min damage", "lethal")
addToggle(pRage, "Auto body after misses", "autoBox")
addStepper(pRage, "Auto body misses", "autoBoxMiss", 1, 6, 1, 0)
addStepper(pRage, "Baim after misses", "rageBaimMiss", 0, 6, 1, 0)
local lblRage = addLabel(pRage, "", 30)


RZ.status = "bb: loading..."
RZ.reset = function() end
task.spawn(function()
    local ok, err = pcall(function()
        if type(require) ~= "function" then RZ.status = "require() unavailable" return end
        local se = RS:WaitForChild("SharedEngine", 10)
        local bbm = se and se:WaitForChild("bb", 10)
        if not bbm then RZ.status = "bb module not found" return end
        local Bb = require(bbm)
        RZ.Bb = Bb
        if type(Bb) ~= "table" or type(Bb.SetPlist) ~= "function" then RZ.status = "bb API missing" return end
        local OFFS = { -86, -72, -58, -43, -29, -14, 0, 14, 29, 43, 58, 72, 86 }
        local N = #OFFS
        local ZERO = 7
        local W, applied, misses, active = {}, {}, {}, {}
        local function stateOf(plr, rs)
            local ch = plr and plr.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if hum then
                if hum.FloorMaterial == Enum.Material.Air then return 3 end
                if hum.HipHeight and ch:FindFirstChild("Head") and hum:GetState() == Enum.HumanoidStateType.Running and hum.MoveDirection.Magnitude > 0.1 then return 2 end
            end
            local hd, rt = ch and ch:FindFirstChild("Head"), ch and ch:FindFirstChild("HumanoidRootPart")
            if hd and rt and (hd.Position.Y - rt.Position.Y) < 1.2 then return 4 end
            local pr = ch and ch:FindFirstChild("HumanoidRootPart")
            if pr and pr.AssemblyLinearVelocity.Magnitude > 4 then return 2 end
            if rs and rs.isMoving then return 2 end
            return 1
        end
        local function bucket(slot, st)
            local w = W[slot]
            if not w then w = {} W[slot] = w end
            local b = w[st]
            if not b then
                b = {}
                local g = S.rsGlobal and RZ.G and RZ.G[st]
                for i = 1, N do b[i] = g and (0.5 / N + 0.5 * g[i]) or (1 / N) end
                w[st] = b
            end
            return b
        end
        local function normalize(b)
            local s = 0
            for i = 1, N do if b[i] < 0.002 then b[i] = 0.002 end s = s + b[i] end
            for i = 1, N do b[i] = b[i] / s end
        end
        local function toDeg(v)
            if type(v) ~= "number" or v ~= v then return nil end
            if math.abs(v) <= 6.5 then return math.deg(v) end
            return v
        end
        local function wrap(a)
            a = (a + 180) % 360 - 180
            return a
        end
        local function pick(slot, plr)
            local rs = Bb.GetResolverState and Bb.GetResolverState(slot)
            local st = stateOf(plr, rs)
            local b = bucket(slot, st)
            local score = table.create(N, 0)
            local twist = rs and toDeg(rs.lastTwist)
            local sig = math.max(S.rsSigma, 4)
            local best, bestV, second, secondV = 1, -1, nil, -1
            for i = 1, N do
                local v = b[i]
                if twist and math.abs(twist) >= 7 and st ~= 2 then
                    local d = wrap(OFFS[i] - (-twist))
                    v = v * (0.15 + math.exp(-(d * d) / (2 * sig * sig)))
                end
                if not (twist and math.abs(twist) >= 7) and st ~= 2 then
                    local ao = math.abs(OFFS[i])
                    v = v * ((i == ZERO) and 3 or (ao <= 29 and 1.5 or 0.6))
                end
                if st == 2 and S.rsMoveZero then
                    v = v * ((i == ZERO) and 4 or 0.4)
                end
                score[i] = v
            end
            if S.rxMaster then
                local X = RZ.RX and RZ.RX[slot]
                local prt = plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                local spd = prt and Vector3.new(prt.AssemblyLinearVelocity.X, 0, prt.AssemblyLinearVelocity.Z).Magnitude or 0
                RZ.stopT = RZ.stopT or {}
                if spd > 3 then RZ.stopT[slot] = nil
                elseif RZ.prevSpd and RZ.prevSpd[slot] and RZ.prevSpd[slot] > 3 then RZ.stopT[slot] = os.clock() end
                RZ.prevSpd = RZ.prevSpd or {}
                RZ.prevSpd[slot] = spd
                if S.rxAirZero and st == 3 then score[ZERO] = score[ZERO] * 6 end
                if S.rxStandReset and RZ.stopT[slot] and os.clock() - RZ.stopT[slot] < 0.4 then score[ZERO] = score[ZERO] * 5 end
                if X then
                    if S.rxLockOn and X.lockLeft and X.lockLeft > 0 and X.lastHit then
                        score[X.lastHit] = score[X.lastHit] * 12
                        X.lockLeft = X.lockLeft - 1
                    elseif S.rxHitMem and X.lastHit then
                        score[X.lastHit] = score[X.lastHit] * 2.5
                    end
                    if S.rxFlip and X.lastMiss then
                        local mi = N + 1 - X.lastMiss
                        score[mi] = score[mi] * 2.2
                    end
                end
                local ms = misses[slot] or 0
                if S.rxSweep and ms >= 3 and ms < 5 then
                    local si = ((ms - 3) % N) + 1
                    score[si] = score[si] * 8
                elseif S.rxRand and ms >= 5 then
                    RZ.rrng = RZ.rrng or Random.new()
                    local ri = RZ.rrng:NextInteger(1, N)
                    score[ri] = score[ri] * 8
                end
            end
            local fl = RZ.fails and RZ.fails[slot]
            if fl and S.rxNoRepeat ~= false then
                for _, fi in ipairs(fl) do score[fi] = score[fi] * 0.03 end
            end
            if rs and type(rs.lastResolvedOffsetDeg) == "number" and (misses[slot] or 0) >= 1 then
                local g = rs.lastResolvedOffsetDeg
                for i = 1, N do
                    if math.abs(OFFS[i] + g) < 16 then score[i] = score[i] * 1.8 end
                end
            end
            local total = 0
            for i = 1, N do total = total + score[i] end
            local pen = 0
            for i = 1, N do
                local v = score[i]
                if v > bestV then second, secondV = best, bestV best, bestV = i, v
                elseif v > secondV then second, secondV = i, v end
            end
            local chosen = best
            if pen >= 1 and second then chosen = (pen % 2 == 1) and second or best end
            local conf = total > 0 and (score[chosen] / total * 100) or 0
            return chosen, conf, st, rs
        end
        local smart = {}
        RZ.smart = smart
        local function apply(slot, plr)
            if S.rsMode == "Smart" then
                local sm = smart[slot]
                if not sm or os.clock() - sm > 12 then
                    smart[slot] = nil
                    if active[slot] then Bb.SetPlist(slot, "Override yaw offset", nil) active[slot] = nil end
                    return
                end
            end
            local idx, conf, st, rs = pick(slot, plr)
            if S.xBrute and RZ.tslot == slot then return end
            if S.rsDefHold and rs and (rs.defensiveActive or rs.lbyFlickActive) then
                return
            end
            if conf >= S.rsMin or S.rsOnly then
                Bb.SetPlist(slot, "Override yaw offset", OFFS[idx])
                applied[slot] = { st = st, i = idx }
                active[slot] = true
                RZ.last = string.format("slot %d  off %d  conf %d%%  st %d", slot, OFFS[idx], conf, st)
            else
                if active[slot] then Bb.SetPlist(slot, "Override yaw offset", nil) active[slot] = nil end
                applied[slot] = nil
            end
        end
        local builtinOff = false
        local function setBuiltin()
            local want = not (S.rs and S.rsOnly)
            if builtinOff == want then
                builtinOff = not want
                pcall(Bb.SetResolverEnabled, want)
            end
        end
        undo[#undo + 1] = function() pcall(Bb.SetResolverEnabled, true) end
        local frame = 0
        bind(RunService.Heartbeat, function()
            local m = S.rsMode
            S.rs = m ~= "Built-in"
            S.rsOnly = m == "Custom"
            if m == "Smart" then S.rsMin = 0 end
            if m == "Hybrid" and S.rsMin < 20 then S.rsMin = 25 end
            setBuiltin()
            if not S.rs then
                for slot in pairs(active) do Bb.SetPlist(slot, "Override yaw offset", nil) active[slot] = nil end
                return
            end
            frame = frame + 1
            if frame % math.max(1, S.rsTick) ~= 0 then return end
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LP and plr.Team ~= LP.Team or (plr ~= LP and plr.Team == nil) then
                    local slot = Bb.ResolveSlotId(plr)
                    if slot ~= nil then pcall(apply, slot, plr) end
                end
            end
        end)
        local function learn(ev, hit)
            if not S.rsLearn or type(ev) ~= "table" then return end
            local slot = ev.target
            local a = slot and applied[slot]
            if not a and slot ~= nil then
                local rs0 = Bb.GetResolverState and Bb.GetResolverState(slot)
                local g = rs0 and rs0.lastResolvedOffsetDeg
                if type(g) == "number" then
                    local bi, bd = 1, math.huge
                    for i = 1, N do
                        local d = math.abs(OFFS[i] - g)
                        if d < bd then bi, bd = i, d end
                    end
                    local pl = Bb.GetSlotPlayer and Bb.GetSlotPlayer(slot)
                    a = { st = stateOf(pl, rs0), i = bi, builtin = true }
                end
            end
            if not a then return end
            RZ.fails = RZ.fails or {}
            RZ.RX = RZ.RX or {}
            RZ.RX[slot] = RZ.RX[slot] or {}
            local b = bucket(slot, a.st)
            if hit then
                RZ.RX[slot].lastHit = a.i
                RZ.RX[slot].lockLeft = S.rxLock
                RZ.RX[slot].lastMiss = nil
                b[a.i] = b[a.i] * S.rsHitBoost
                for k = -2, 2 do
                    local j = a.i + k
                    if k ~= 0 and j >= 1 and j <= N then b[j] = b[j] * (1 + (S.rsHitBoost - 1) * (k % 2 == 0 and 0.15 or 0.45)) end
                end
                if RZ.slotMiss then RZ.slotMiss[slot] = 0 end
                misses[slot] = 0
                RZ.fails[slot] = nil
                if smart[slot] then smart[slot] = os.clock() end
                RZ.hits = RZ.hits + 1
            else
                local reason = tostring(ev.reason or ""):lower()
                if reason:find("resolv") then
                    b[a.i] = b[a.i] * S.rsMissPen
                    for k = -1, 1, 2 do
                        local j = a.i + k
                        if j >= 1 and j <= N then b[j] = b[j] * (1 - (1 - S.rsMissPen) * 0.25) end
                    end
                    misses[slot] = (misses[slot] or 0) + 1
                    RZ.RX[slot].lastMiss = a.i
                    RZ.RX[slot].lockLeft = 0
                    local fl = RZ.fails[slot]
                    if not fl then fl = {} RZ.fails[slot] = fl end
                    fl[#fl + 1] = a.i
                    if #fl > 3 then table.remove(fl, 1) end
                    smart[slot] = os.clock()
                    RZ.slotMiss = RZ.slotMiss or {}
                    RZ.slotMiss[slot] = (RZ.slotMiss[slot] or 0) + 1
                    RZ.miss = RZ.miss + 1
                    if S.rxMaster and S.rxPitch then
                        local PC = { 0, 89, -89 }
                        RZ.RX[slot].pc = ((RZ.RX[slot].pc or 0) % 3) + 1
                        pcall(Bb.SetPlist, slot, "Force pitch", PC[RZ.RX[slot].pc])
                    end
                end
            end
            normalize(b)
            if S.rsGlobal then
                RZ.G = RZ.G or {}
                local g = RZ.G[a.st]
                if not g then
                    g = {}
                    for i = 1, N do g[i] = 1 / N end
                    RZ.G[a.st] = g
                end
                for i = 1, N do g[i] = g[i] * 0.9 + b[i] * 0.1 end
            end
        end
        RZ.hits, RZ.miss = RZ.hits or 0, RZ.miss or 0
        if type(Bb.RegisterEventListener) == "function" then
            local u1 = Bb.RegisterEventListener("aim_hit", function(ev) learn(ev, true) end)
            local u2 = Bb.RegisterEventListener("aim_miss", function(ev) learn(ev, false) end)
            undo[#undo + 1] = function() if type(u1) == "function" then u1() end if type(u2) == "function" then u2() end end
        end
        local PFILE = "gptwin_rs_w.json"
        if S.rsPersist and type(isfile) == "function" and type(readfile) == "function" then
            pcall(function()
                if isfile(PFILE) then
                    local d = HttpService:JSONDecode(readfile(PFILE))
                    local byName = d and d.n or {}
                    for _, plr in ipairs(Players:GetPlayers()) do
                        local blob = byName[plr.Name]
                        local slot = blob and Bb.ResolveSlotId(plr)
                        if slot ~= nil then
                            for st, arr in pairs(blob) do
                                if type(arr) == "table" and #arr == N then W[slot] = W[slot] or {} W[slot][tonumber(st)] = arr end
                            end
                        end
                    end
                end
            end)
        end
        local function persist()
            if not S.rsPersist or type(writefile) ~= "function" then return end
            local out = { n = {} }
            for _, plr in ipairs(Players:GetPlayers()) do
                local slot = Bb.ResolveSlotId(plr)
                local w = slot ~= nil and W[slot]
                if w then
                    local blob = {}
                    for st, arr in pairs(w) do blob[tostring(st)] = arr end
                    out.n[plr.Name] = blob
                end
            end
            pcall(writefile, PFILE, HttpService:JSONEncode(out))
        end
        task.spawn(function()
            while gui and gui.Parent do task.wait(20) persist() end
        end)
        undo[#undo + 1] = persist
        RZ.reset = function()
            table.clear(W) table.clear(applied) table.clear(misses)
            RZ.hits, RZ.miss = 0, 0
        end
        undo[#undo + 1] = function()
            for slot in pairs(active) do pcall(Bb.SetPlist, slot, "Override yaw offset", nil) end
        end

        local lastRage = ""
        local rf = 0
        bind(RunService.Heartbeat, function()
            rf = rf + 1
            if rf % 6 ~= 0 then return end
            if not (S.rage or S.ifire or S.nlAd) then
                if lastRage ~= "off" then
                    pcall(Bb.OverrideHitchance, nil) pcall(Bb.OverrideMinDmg, nil) pcall(Bb.OverrideHitboxes, nil)
                    if Bb.OverrideForceSafePoint then pcall(Bb.OverrideForceSafePoint, nil) end
                    lastRage = "off"
                end
                return
            end
            local hc = S.rageHc
            local ch = LP.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if S.rageAirOn and hum and hum.FloorMaterial == Enum.Material.Air then hc = S.rageHcAir end
            if S.prec then hc = math.max(hc, S.precHc) end
            if S.prec and S.precAir and hum and hum.FloorMaterial == Enum.Material.Air then hc = 100 end
            if S.ifire then hc = math.min(hc, S.ifHc) end
            local nlMd
            RZ.nlBaim = false
            if S.nlAd then
                local tool = ch and ch:FindFirstChildOfClass("Tool")
                local lid = tool and tool.Name:lower() or ""
                local ct1 = Bb.GetCurrentTarget and Bb.GetCurrentTarget()
                local th1 = ct1 and ct1.player and ct1.player.Character and ct1.player.Character:FindFirstChildOfClass("Humanoid")
                local hp = th1 and th1.Health
                local list
                if S.nlScout and (lid:find("scout", 1, true) or lid:find("ssg", 1, true)) then
                    hc = 80
                    if hp then
                        nlMd = S.nlLow and (math.floor(hp / 10) + 1) or (math.floor(hp + 1) + 1)
                        RZ.nlBaim = hp < S.nlBaimHp
                    end
                    list = { "Head", "UpperTorso", "LowerTorso", "LeftArm", "LeftLeg" }
                elseif S.nlDeagle and (lid:find("deagle", 1, true) or lid:find("desert", 1, true)) then
                    hc = 70
                    if hp then nlMd = S.nlLow and math.floor(hp / 5) or 100 end
                    list = { "LowerTorso", "LeftLeg", "UpperTorso", "LeftArm", "Head" }
                end
                if Bb.OverrideHitboxPriority then pcall(Bb.OverrideHitboxPriority, list) end
            end
            pcall(Bb.OverrideHitchance, hc)
            local md = S.ifire and math.min(S.rageMd, S.ifMd) or S.rageMd
            if S.lethal then
                local ct = Bb.GetCurrentTarget and Bb.GetCurrentTarget() or Bb.CurrentTarget
                local tp = ct and ct.player
                local th = tp and tp.Character and tp.Character:FindFirstChildOfClass("Humanoid")
                if th and th.Health > 0 and th.Health < md then md = math.max(1, math.floor(th.Health)) end
            end
            if nlMd then md = nlMd end
            pcall(Bb.OverrideMinDmg, md)
            local boxes = {}
            if S.rageHead then boxes[#boxes + 1] = "Head" end
            if S.rageBody then boxes[#boxes + 1] = "UpperTorso" boxes[#boxes + 1] = "LowerTorso" end
            if S.rageLegs then
                boxes[#boxes + 1] = "LeftLeg" boxes[#boxes + 1] = "RightLeg"
            end
            if S.autoBox and RZ.slotMiss then
                local ct = Bb.GetCurrentTarget and Bb.GetCurrentTarget() or Bb.CurrentTarget
                local sl = ct and ct.slot
                if sl ~= nil and (RZ.slotMiss[sl] or 0) >= S.autoBoxMiss then
                    boxes = { "UpperTorso", "LowerTorso" }
                end
            end
            if #boxes > 0 then pcall(Bb.OverrideHitboxes, boxes) end
            if Bb.OverrideForceSafePoint then pcall(Bb.OverrideForceSafePoint, (S.rageSafe and not (S.ifire and S.ifNoSafe)) and true or nil) end
            if Bb.SetResolverBaimAfterMisses and S.rageBaimMiss > 0 then pcall(Bb.SetResolverBaimAfterMisses, S.rageBaimMiss) end
            lastRage = "on"
        end)
        undo[#undo + 1] = function()
            pcall(Bb.OverrideHitchance, nil) pcall(Bb.OverrideMinDmg, nil) pcall(Bb.OverrideHitboxes, nil)
            if Bb.OverrideForceSafePoint then pcall(Bb.OverrideForceSafePoint, nil) end
        end
        do
            local xf, xs = 0, ""
            bind(RunService.Heartbeat, function()
                xf = xf + 1
                if xf % 10 ~= 0 then return end
                local sig = table.concat({ tostring(S.xBaim), tostring(S.xSafe), tostring(RZ.rxBaim), tostring(RZ.rxSafe), tostring(RZ.nlBaim), S.xMulti, tostring(S.xAwall), S.xMode, S.xMiss, S.xBaimMiss, tostring(S.rage) }, "|")
                if S.xAuto and sig == xs then return end
                xs = sig
                pcall(Bb.OverrideForceBAim, (S.xBaim or RZ.rxBaim or RZ.nlBaim) and true or nil)
                if not S.rageSafe then pcall(Bb.OverrideForceSafePoint, (S.xSafe or RZ.rxSafe) and true or nil) end
                pcall(Bb.OverrideMultipointScale, S.xMulti > 0 and S.xMulti or nil)
                pcall(Bb.OverrideAutowall, S.xAwall and true or nil)
                pcall(Bb.SetResolverMissLimit, S.xMiss)
                if S.xBaimMiss > 0 and Bb.SetResolverBaimAfterMisses then pcall(Bb.SetResolverBaimAfterMisses, S.xBaimMiss) end
                RZ.xStatus = "applied: " .. sig
            end)
            undo[#undo + 1] = function()
                pcall(Bb.OverrideForceBAim, nil) pcall(Bb.OverrideMultipointScale, nil)
                pcall(Bb.OverrideAutowall, nil) pcall(Bb.SetResolverMode, "Adaptive")
            end
        end
        if type(Bb.RegisterEventListener) == "function" then
            local u3 = Bb.RegisterEventListener("aim_fire", function()
                RZ.fired = os.clock()
                if S.xFlick then RZ.shotFlick = S.xFlickFrames end
                if S.xUnchoke and RZ.Ep and type(RZ.Ep.UnchokeFakeLag) == "function" then pcall(RZ.Ep.UnchokeFakeLag) end
            end)
            undo[#undo + 1] = function() if type(u3) == "function" then u3() end end
        end
        do
            local bf, pitched = 0, {}
            local PV = { Zero = 0, Down = 89, Up = -89 }
            bind(RunService.Heartbeat, function()
                bf = bf + 1
                local ct = Bb.GetCurrentTarget and Bb.GetCurrentTarget() or Bb.CurrentTarget
                local sl = ct and ct.slot
                local had = (ct and ct.player ~= nil) or sl ~= nil
                if S.ifire and S.ifUnchoke and had and not RZ.hadTarget and RZ.Ep and type(RZ.Ep.UnchokeFakeLag) == "function" then
                    pcall(RZ.Ep.UnchokeFakeLag)
                end
                RZ.hadTarget = had
                do
                    local rb, rsf = false, false
                    if S.rxMaster and had and ct and ct.player and ct.player.Character then
                        local tch = ct.player.Character
                        local trt = tch:FindFirstChild("HumanoidRootPart")
                        local thm = tch:FindFirstChildOfClass("Humanoid")
                        local hd = tch:FindFirstChild("Head")
                        if trt then
                            local v = trt.AssemblyLinearVelocity
                            if S.rxMoveBaim and Vector3.new(v.X, 0, v.Z).Magnitude > S.rxFast then rb = true end
                            if S.rxAirBaim and thm and thm.FloorMaterial == Enum.Material.Air then rb = true end
                            if S.rxDuckSafe and hd and (hd.Position.Y - trt.Position.Y) < 1.2 then rsf = true end
                        end
                    end
                    RZ.rxBaim, RZ.rxSafe = rb, rsf
                end
                RZ.hasTarget = had
                RZ.tslot = (S.xBrute and sl ~= nil) and sl or nil
                if RZ.tslot ~= nil then
                    local idx = (bf // math.max(1, S.xBruteSpeed)) % N + 1
                    pcall(Bb.SetPlist, RZ.tslot, "Override yaw offset", OFFS[idx])
                end
                if bf % 6 == 0 then
                    pcall(Bb.OverrideSilentAim, S.xSilent and true or nil)
                    local pv = PV[S.xPitch]
                    for _, plr in ipairs(Players:GetPlayers()) do
                        if plr ~= LP then
                            local slot = Bb.ResolveSlotId(plr)
                            if slot ~= nil then
                                if pv ~= nil then pcall(Bb.SetPlist, slot, "Force pitch", pv) pitched[slot] = true
                                elseif pitched[slot] then pcall(Bb.SetPlist, slot, "Force pitch", nil) pitched[slot] = nil end
                            end
                        end
                    end
                    pcall(Bb.OverrideHitboxMinDmg, "Head", S.xHeadDmg > 0 and S.xHeadDmg or nil)
                    pcall(Bb.OverrideHitboxMinDmg, "UpperTorso", S.xBodyDmg > 0 and S.xBodyDmg or nil)
                    pcall(Bb.OverrideHitboxMinDmg, "LowerTorso", S.xBodyDmg > 0 and S.xBodyDmg or nil)
                    for _, n in ipairs({ "LeftLeg", "RightLeg" }) do
                        pcall(Bb.OverrideHitboxMinDmg, n, S.xLegDmg > 0 and S.xLegDmg or nil)
                    end
                end
            end)
            undo[#undo + 1] = function()
                pcall(Bb.OverrideSilentAim, nil)
                for slot in pairs(pitched) do pcall(Bb.SetPlist, slot, "Force pitch", nil) end
                for _, n in ipairs({ "Head", "UpperTorso", "LowerTorso", "LeftLeg", "RightLeg" }) do pcall(Bb.OverrideHitboxMinDmg, n, nil) end
            end
        end
        RZ.status = "bb: ready"
    end)
    if not ok then RZ.status = "bb error: " .. tostring(err):sub(1, 80) end
end)


local pAA = newPage("AA")
addToggle(pAA, "Anti-Aim", "aa")
addChoice(pAA, "Preset", "aaPreset", { "Manual", "Sway", "Brute Break", "LBY Break", "Chaos", "Static Safe", "Ultra Jitter", "Spin Sync", "Dual Phase", "Edge Flip", "Phantom Adaptive", "Phantom Unstable", "Phantom Random", "Phantom Custom", "Builder", "God Mode", "NL AA", "Auto" })
addStepper(pAA, "Preset speed", "aaPresetSpeed", 1, 30, 1, 0)
addStepper(pAA, "Preset min limit", "aaMinLimit", 0, 84, 2, 0)
addStepper(pAA, "Yaw offset", "aaYaw", -180, 180, 15, 0)
addToggle(pAA, "At targets", "aaAt")
addChoice(pAA, "Yaw modifier", "aaMod", { "Disabled", "Center", "Offset", "Random", "Spin" })
addStepper(pAA, "Modifier offset", "aaModOff", 0, 180, 5, 0)
addChoice(pAA, "Pitch", "aaPitch", { "Disabled", "Down", "Up", "Zero" })
addStepper(pAA, "Desync left", "aaL", 0, 84, 2, 0)
addStepper(pAA, "Desync right", "aaR", 0, 84, 2, 0)
addChoice(pAA, "Inverter", "aaInv", { "Static", "Jitter", "Random", "Hold" })
addStepper(pAA, "Inverter speed (frames)", "aaSpeed", 1, 30, 1, 0)
addToggle(pAA, "Yaw flick", "aaFlick")
addStepper(pAA, "Flick every N ticks", "aaFlickEvery", 4, 40, 1, 0)
addStepper(pAA, "Flick amount", "aaFlickAmt", 30, 180, 10, 0)
addToggle(pAA, "Fake lag", "aaFl")
addStepper(pAA, "Lag limit", "aaFlLim", 1, 14, 1, 0)
addStepper(pAA, "Lag variability", "aaFlVar", 0, 100, 5, 0)
local lblAA = addLabel(pAA, "", 30)

RZ.aaStatus = "ep: loading..."
task.spawn(function()
    local ok, err = pcall(function()
        local se = RS:WaitForChild("SharedEngine", 10)
        local epm = se and se:WaitForChild("ep", 10)
        if not epm then RZ.aaStatus = "ep module not found" return end
        local Ep = require(epm)
        if type(Ep) ~= "table" or type(Ep.SetYawOffset) ~= "function" then RZ.aaStatus = "ep API missing" return end
        local MAP = {
            SetYawOffset = "OverrideYawOffset", SetYawModifier = "OverrideYawModifier", SetBodyYawEnabled = "OverrideBodyYaw",
            SetBodyYawInverter = "OverrideInverter", SetBodyYawLimits = "OverrideDesyncLimits", SetFakeLagEnabled = "OverrideFakeLag",
            SetFakeLagLimit = "OverrideFakeLagLimit", SetFakeLagVariability = "OverrideFakeLagVariability", SetPitch = "OverridePitch",
        }
        local function call(name, ...)
            if name == "SetYawModifierOffset" then return end
            do
                local V = RZ.vis
                if not V then V = {} RZ.vis = V end
                if name == "SetBodyYawLimits" then V.l, V.r = ... elseif name == "SetYawOffset" then V.yaw = ... elseif name == "SetBodyYawInverter" then V.inv = ... end
            end
            local m = MAP[name]
            local f = Ep[m or name]
            if type(f) ~= "function" and m then f = Ep[name] end
            if type(f) ~= "function" then return end
            if name == "SetYawModifier" then
                local mode = ...
                pcall(f, mode, S.aaModOff)
            else
                local args = { ... }
                if name == "SetBodyYawLimits" then
                    args[1] = math.clamp(tonumber(args[1]) or 0, 0, 84)
                    args[2] = math.clamp(tonumber(args[2]) or 0, 0, 84)
                end
                pcall(f, table.unpack(args))
            end
        end
        local function off()
            if type(Ep.ResetOverrides) == "function" then pcall(Ep.ResetOverrides) end
        end
        local f, inv, tick, rng = 0, false, 0, Random.new()
        local wasOn = false
        bind(RunService.Heartbeat, function()
            if not S.aa then
                if wasOn then off() wasOn = false end
                return
            end
            wasOn = true
            f = f + 1
            tick = tick + 1
            local yaw = S.aaYaw
            if S.aaFlick and tick % math.max(2, S.aaFlickEvery) == 0 then yaw = yaw + S.aaFlickAmt end
            if S.ff then
                local FF = RZ.ff
                if not FF then FF = { t = 0, k = nil, dir = 1, alt = 1 } RZ.ff = FF end
                FF.t = FF.t + 1
                if FF.t >= S.ffInterval then
                    FF.t = 0
                    FF.k = 0
                    if S.ffSide == "Left" then FF.dir = -1
                    elseif S.ffSide == "Right" then FF.dir = 1
                    elseif S.ffSide == "Random" then FF.dir = rng:NextInteger(0, 1) == 1 and 1 or -1
                    else FF.alt = -FF.alt FF.dir = FF.alt end
                end
                if FF.k then
                    local add = 0
                    if S.ffMode == "Fast" then
                        if FF.k < S.ffHold then add = S.ffAmt * FF.dir else FF.k = nil end
                    else
                        local r = math.max(2, S.ffRamp)
                        if FF.k <= r * 2 then
                            local p = FF.k <= r and (FF.k / r) or (2 - FF.k / r)
                            add = S.ffAmt * FF.dir * p
                        else
                            FF.k = nil
                        end
                    end
                    if FF.k then FF.k = FF.k + 1 end
                    yaw = yaw + add
                end
            end
            if S.rollMode ~= "Off" then
                local rv = S.rollAmt
                local sp = math.max(1, S.rollSpeed)
                if S.rollMode == "Jitter" then rv = (f // sp) % 2 == 0 and rv or -rv
                elseif S.rollMode == "Spin" then rv = ((f * sp) % 360) - 180
                elseif S.rollMode == "Random" then
                    if f % sp == 0 then RZ.rollR = rng:NextInteger(-S.rollAmt, S.rollAmt) end
                    rv = RZ.rollR or 0
                end
                call("OverrideRoll", rv)
                RZ.rollOn = true
            elseif RZ.rollOn then
                call("OverrideRoll", nil)
                RZ.rollOn = false
            end
            if S.ms then
                local now = os.clock()
                if now >= (RZ.msTo or 0) then
                    RZ.msSide = (rng:NextNumber() > 0.5) and 1 or -1
                    RZ.msTo = now + S.msHold * (0.5 + rng:NextNumber())
                end
                local ct = 0
                if type(Ep.GetChokedTicks) == "function" then
                    local okc, c = pcall(Ep.GetChokedTicks)
                    if okc and type(c) == "number" then ct = c end
                end
                local per = S.msPeriod
                local spoofTick = (ct + 1 >= per) or (ct + 2 >= per)
                local side = RZ.msSide or 1
                yaw = spoofTick and (S.aaYaw + side * S.msAmt) or S.aaYaw
                RZ.msInv = side > 0
                call("SetFakeLagEnabled", true)
                call("SetFakeLagLimit", per)
                call("SetFakeLagVariability", 0)
            end
            call("OverrideShowFake", S.phShowFake and true or nil)
            call("SetYawEnabled", true)
            call("SetYawOffset", yaw)
            call("SetAtTargets", S.aaAt)
            call("SetYawModifier", S.aaMod)
            call("SetYawModifierOffset", S.aaModOff)
            call("SetPitch", S.aaPitch)
            call("SetBodyYawEnabled", true)
            call("SetBodyYawLimits", math.clamp(S.aaL, 0, 84), math.clamp(S.aaR, 0, 84))
            if S.aaInv == "Static" then
                inv = false
            elseif S.aaInv == "Jitter" then
                if f % math.max(1, S.aaSpeed) == 0 then inv = not inv end
            elseif S.aaInv == "Random" then
                if f % math.max(1, S.aaSpeed) == 0 then inv = rng:NextInteger(0, 1) == 1 end
            else
                if f % math.max(1, S.aaSpeed * 8) == 0 then inv = not inv end
            end
            do
                local p = S.aaPreset
                RZ.vis = RZ.vis or {}
                RZ.vis.preset = p
                if p == "Phantom Adaptive" then
                    p = "Auto"
                elseif p == "Phantom Random" then
                    local R = RZ.phr
                    if not R then R = { names = { "Sway", "Brute Break", "LBY Break", "Chaos", "Ultra Jitter", "Spin Sync", "Dual Phase", "Edge Flip", "Phantom Unstable" }, cur = "Chaos", to = 0 } RZ.phr = R end
                    local nowp = os.clock()
                    if nowp >= R.to then
                        R.cur = R.names[rng:NextInteger(1, #R.names)]
                        R.to = nowp + S.phRandSec * (0.6 + rng:NextNumber() * 0.8)
                    end
                    p = R.cur
                    RZ.vis.preset = "Phantom Random -> " .. p
                end
                if p == "Auto" then
                    local A = RZ.auto
                    if not A then
                        A = { names = { "Sway", "Brute Break", "LBY Break", "Chaos", "Static Safe", "Ultra Jitter", "Spin Sync", "Dual Phase", "Edge Flip", "Phantom Unstable" }, hit = {}, n = {}, cur = 1, t = 0 }
                        for i = 1, #A.names do A.hit[i] = 0 A.n[i] = 1 end
                        RZ.auto = A
                    end
                    A.t = A.t + 1
                    if A.t % 120 == 0 then
                        local bi, bv = 1, math.huge
                        for i = 1, #A.names do
                            local v = A.hit[i] / A.n[i] + rng:NextNumber() * 0.15
                            if v < bv then bi, bv = i, v end
                        end
                        A.cur = bi
                    end
                    A.n[A.cur] = A.n[A.cur] + 1 / 120
                    p = A.names[A.cur]
                    RZ.autoName = p
                end
                local sp = math.max(1, S.aaPresetSpeed)
                local lo, hi = S.aaMinLimit, 84
                if p == "Sway" then
                    local t = math.sin(f / (sp * 2))
                    local lim = lo + (hi - lo) * (t * 0.5 + 0.5)
                    call("SetBodyYawLimits", lim, lim)
                    inv = t > 0
                elseif p == "Brute Break" then
                    if f % sp == 0 then
                        local step = rng:NextInteger(0, 4)
                        RZ.bb = ((RZ.bb or 0) + 1 + step) % 5
                        inv = RZ.bb % 2 == 0
                        local lim = ({ 84, 58, 29, 72, 43 })[RZ.bb + 1]
                        RZ.bbLim = math.max(lim, lo)
                    end
                    local l = RZ.bbLim or 84
                    call("SetBodyYawLimits", l, l)
                    call("SetYawOffset", yaw + (RZ.bb or 0) * 7 - 14)
                elseif p == "LBY Break" then
                    local ph = (f // sp) % 9
                    if ph == 0 then
                        call("SetBodyYawLimits", 84, 84) inv = true
                        call("SetYawOffset", yaw + 110)
                    elseif ph < 5 then
                        call("SetBodyYawLimits", lo, lo) inv = false
                    else
                        call("SetBodyYawLimits", hi, hi) inv = (ph % 2 == 0)
                    end
                elseif p == "Chaos" then
                    if f % sp == 0 then
                        RZ.cL = rng:NextInteger(lo, hi)
                        RZ.cR = rng:NextInteger(lo, hi)
                        RZ.cI = rng:NextInteger(0, 1) == 1
                        RZ.cY = rng:NextInteger(-35, 35)
                    end
                    call("SetBodyYawLimits", RZ.cL or 84, RZ.cR or 84)
                    call("SetYawOffset", yaw + (RZ.cY or 0))
                    inv = RZ.cI or false
                elseif p == "Ultra Jitter" then
                    local flip = f % 2 == 0
                    call("SetBodyYawLimits", flip and 84 or lo, flip and lo or 84)
                    call("SetYawOffset", yaw + (flip and 8 or -8))
                    inv = flip
                elseif p == "Spin Sync" then
                    local a = (f * sp * 3) % 360
                    call("SetYawOffset", a - 180)
                    local lim = 40 + 44 * (0.5 + 0.5 * math.sin(f / sp))
                    call("SetBodyYawLimits", lim, lim)
                    inv = math.sin(f / (sp * 1.5)) > 0
                elseif p == "Dual Phase" then
                    local ch = LP.Character
                    local rt = ch and ch:FindFirstChild("HumanoidRootPart")
                    local spd = rt and rt.AssemblyLinearVelocity.Magnitude or 0
                    if spd > 3 then
                        call("SetBodyYawLimits", math.max(lo, 30), math.max(lo, 30))
                        inv = f % (sp * 2) < sp
                    else
                        call("SetBodyYawLimits", 84, 84)
                        inv = (f // (sp * 6)) % 2 == 0
                        if f % (sp * 18) == 0 then call("SetYawOffset", yaw + 120) end
                    end
                elseif p == "Edge Flip" then
                    local ph = f % (sp * 4)
                    if ph < sp then call("SetBodyYawLimits", 84, 0) inv = true
                    elseif ph < sp * 2 then call("SetBodyYawLimits", 0, 84) inv = false
                    elseif ph < sp * 3 then call("SetBodyYawLimits", 58, 58) inv = true
                    else call("SetBodyYawLimits", 84, 84) inv = false end
                elseif p == "Phantom Unstable" then
                    local U = RZ.un
                    if not U then U = { n = 0, l = 84, r = 84, y = 0, i = false } RZ.un = U end
                    if U.n <= 0 then
                        U.n = rng:NextInteger(1, 6)
                        U.l = rng:NextInteger(math.max(0, lo - 10), hi)
                        U.r = rng:NextInteger(math.max(0, lo - 10), hi)
                        U.y = rng:NextInteger(-28, 28)
                        U.i = rng:NextInteger(0, 1) == 1
                    end
                    U.n = U.n - 1
                    call("SetBodyYawLimits", U.l, U.r)
                    call("SetYawOffset", yaw + U.y)
                    inv = U.i
                elseif p == "God Mode" then
                    local tk = math.max(1, S.godTick)
                    local gm, amt = S.godMod, S.godAmt
                    local mv = 0
                    if gm == "Spin" then mv = ((f * S.godSpin / 60) % 360) - 180
                    elseif gm == "3-Way" then mv = ({ -1, 0, 1 })[(f // tk) % 3 + 1] * amt
                    elseif gm == "5-Way" then mv = ({ -2, -1, 0, 1, 2 })[(f // tk) % 5 + 1] * amt / 2
                    elseif gm == "Sway" then mv = math.sin(f / (tk * 3)) * amt
                    elseif gm == "Light Speed" then mv = ((f * 18) % 360) - 180 end
                    call("SetYawOffset", yaw + mv)
                    local sm, lim = S.godSide, S.godMax
                    if sm == "Static" then inv = false
                    elseif sm == "Jitter" then inv = (f // tk) % 2 == 0
                    elseif sm == "Random" then
                        if f % tk == 0 then RZ.gR = rng:NextInteger(0, 1) == 1 end
                        inv = RZ.gR or false
                    elseif sm == "Drift" then
                        local w = math.sin(f / 20)
                        lim = S.godMin + (S.godMax - S.godMin) * (0.5 + 0.5 * w)
                        inv = w > 0
                    elseif sm == "LBY" then
                        inv = (f // 66) % 2 == 0
                        if f % 66 < 8 then lim = S.godMax else lim = S.godMin end
                    elseif sm == "Phase" then
                        inv = (f // (tk * 3)) % 2 == 0
                        lim = ((f // (tk * 3)) % 2 == 0) and S.godMax or S.godMin
                    else
                        if (RZ.fired or 0) > (RZ.gFire or 0) then RZ.gFire = RZ.fired RZ.gInv = not RZ.gInv end
                        inv = RZ.gInv or false
                    end
                    call("SetBodyYawLimits", lim, lim)
                elseif p == "NL AA" then
                    local base = S.aaYaw
                    if S.nlFlickOn then
                        if f % 14 == 0 then base = (f % 3 == 0) and 90 or -90 end
                    end
                    local a, m, mv = S.nlModAmt, S.nlMod, 0
                    if m == "Center" then mv = (f % 2 == 0) and -a or a
                    elseif m == "Offset" then mv = (f % 2 == 0) and 0 or a
                    elseif m == "Random" then mv = rng:NextInteger(-math.max(1, math.abs(a)), math.max(1, math.abs(a)))
                    elseif m == "5-Way Spin" then
                        local PAT = { -1, 1, 0, -1, 1, -1, 0, 1, -1, 0, 1, 0 }
                        mv = PAT[(f % 12) + 1] * math.max(20, math.min(90, math.abs(a)))
                    end
                    call("SetYawOffset", ((base + mv / 2 + 180) % 360) - 180)
                    local ba = S.nlBodyAmt
                    if S.nlBody == "Opposite" then call("SetBodyYawLimits", ba, ba) inv = true
                    elseif S.nlBody == "Jitter" then call("SetBodyYawLimits", ba, ba) inv = f % 2 == 0
                    elseif S.nlBody == "Random" then
                        call("SetBodyYawLimits", ba, ba)
                        inv = rng:NextInteger(0, 1) == 1
                    end
                elseif p == "Builder" then
                    local ch = LP.Character
                    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                    local rt = ch and ch:FindFirstChild("HumanoidRootPart")
                    local hd = ch and ch:FindFirstChild("Head")
                    local stn = "Stand"
                    if hum and hum.FloorMaterial == Enum.Material.Air then stn = "Air"
                    elseif hd and rt and (hd.Position.Y - rt.Position.Y) < 1.2 then stn = "Duck"
                    elseif rt and rt.AssemblyLinearVelocity.Magnitude > 3 then stn = "Move" end
                    local ly, ll, lr, li = S["ab" .. stn .. "Yaw"], S["ab" .. stn .. "L"], S["ab" .. stn .. "R"], S["ab" .. stn .. "Inv"]
                    local spd2 = math.max(1, S.aaSpeed)
                    call("SetBodyYawLimits", ll, lr)
                    call("SetYawOffset", yaw + ly)
                    if li == "Static" then inv = false
                    elseif li == "Jitter" then inv = (f // spd2) % 2 == 0
                    elseif li == "Random" then
                        if f % spd2 == 0 then RZ.abR = rng:NextInteger(0, 1) == 1 end
                        inv = RZ.abR or false
                    else inv = (f // (spd2 * 8)) % 2 == 0 end
                    RZ.vis.preset = "Builder: " .. stn
                elseif p == "Phantom Custom" then
                    local spd = math.max(1, S.phSpeed)
                    local w = math.sin(f / spd)
                    call("SetBodyYawLimits", S.phL, S.phR)
                    call("SetYawOffset", yaw + S.phYawAmp * w)
                    inv = math.sin(f / (spd * 1.7)) > 0
                elseif p == "Static Safe" then
                    call("SetBodyYawLimits", 58, 58)
                    inv = (f // (sp * 10)) % 2 == 0
                end
            end
            if (RZ.shotFlick or 0) > 0 then
                RZ.shotFlick = RZ.shotFlick - 1
                inv = not inv
                call("SetYawOffset", yaw + S.xFlickAmt)
            end
            if S.ms and RZ.msInv ~= nil then inv = RZ.msInv end
            call("SetBodyYawInverter", inv)
            local lagCtl = S.axLagPulse or S.ms or RZ.pdOn or S.lagAbuse
            if not lagCtl then call("SetFakeLagEnabled", S.aaFl) end
            if S.aaFl and not lagCtl then
                call("SetFakeLagLimit", S.aaFlLim)
                call("SetFakeLagVariability", S.aaFlVar)
            end
        end)
        do
            local last
            local function watch(ch)
                local hum = ch:WaitForChild("Humanoid", 10)
                if not hum then return end
                last = hum.Health
                bind(hum.HealthChanged, function(h)
                    if last and h < last and RZ.auto then
                        RZ.auto.hit[RZ.auto.cur] = RZ.auto.hit[RZ.auto.cur] + (last - h) / 100
                    end
                    last = h
                end)
            end
            if LP.Character then task.spawn(watch, LP.Character) end
            bind(LP.CharacterAdded, function(ch) task.spawn(watch, ch) end)
        end
        RZ.Ep = Ep
        do
            local PD = { on = false, truePos = nil, placed = nil, phase = 0, moveAge = 0, snapUntil = 0, f = 0, hop = Vector3.new(0, 0, 0), side = 1, t = 0 }
            local rp = RaycastParams.new()
            rp.FilterType = Enum.RaycastFilterType.Exclude
            local function offset(dt)
                local d = S.pdDist
                if S.pdStyle == "Orbit" then
                    PD.phase = PD.phase + S.pdSpeed * dt
                    return Vector3.new(math.cos(PD.phase) * d, 0, math.sin(PD.phase) * d)
                elseif S.pdStyle == "Zigzag" then
                    PD.phase = PD.phase + S.pdSpeed * dt
                    PD.side = math.sin(PD.phase * 2) > 0 and 1 or -1
                    return Vector3.new(PD.side * d, 0, math.cos(PD.phase) * d * 0.4)
                elseif S.pdStyle == "Figure 8" then
                    PD.phase = PD.phase + S.pdSpeed * dt
                    return Vector3.new(math.sin(PD.phase) * d, 0, math.sin(PD.phase * 2) * d * 0.6)
                else
                    return PD.hop
                end
            end
            local function place(hrp, pos)
                pcall(function() hrp.CFrame = hrp.CFrame + (pos - hrp.Position) end)
                PD.placed = pos
            end
            local function release(hrp)
                if hrp and PD.truePos then place(hrp, PD.truePos) end
                PD.truePos, PD.placed = nil, nil
                RZ.pdOn = false
                PD.on = false
            end
            bind(RunService.Heartbeat, function(dt)
                local ch = LP.Character
                local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                if not (S.pd and hum and hrp and hum.Health > 0) then
                    if PD.on then release(hrp) call("SetFakeLagEnabled", false) end
                    return
                end
                PD.f = PD.f + 1
                if not PD.on then PD.on = true PD.truePos, PD.placed = nil, nil PD.phase = math.random() * 6.28 end
                RZ.pdOn = true
                if PD.placed and PD.truePos then
                    local delta = hrp.Position - PD.placed
                    PD.truePos = PD.truePos + delta
                    if delta.Magnitude > 0.05 then PD.moveAge = 0 else PD.moveAge = PD.moveAge + dt end
                else
                    PD.truePos = hrp.Position
                end
                local standing = PD.moveAge > 0.15
                if S.pdStand and not standing then
                    place(hrp, PD.truePos)
                    call("SetFakeLagEnabled", false)
                    return
                end
                if S.pdSnap and RZ.Bb then
                    local ct = RZ.Bb.GetCurrentTarget and RZ.Bb.GetCurrentTarget() or RZ.Bb.CurrentTarget
                    if ct and ct.player then PD.snapUntil = PD.f + S.pdSnapHold end
                end
                if (RZ.fired or 0) > (PD.lastFire or 0) then
                    PD.lastFire = RZ.fired
                    PD.snapUntil = PD.f + S.pdSnapHold
                end
                if S.pdPulse > 0 and PD.f % S.pdPulse == 0 then
                    PD.phase = PD.phase + 2.2
                    local a = math.random() * 6.28
                    PD.hop = Vector3.new(math.cos(a) * S.pdDist, 0, math.sin(a) * S.pdDist)
                end
                if PD.f < PD.snapUntil then
                    place(hrp, PD.truePos)
                    call("SetFakeLagEnabled", false)
                    call("UnchokeFakeLag")
                    return
                end
                local off = offset(dt)
                local target = PD.truePos + off
                if S.pdWall then
                    rp.FilterDescendantsInstances = { ch }
                    local from = PD.truePos + Vector3.new(0, 2, 0)
                    local hit = Workspace:Raycast(from, off, rp)
                    if hit then
                        local frac = math.max((hit.Position - from).Magnitude / math.max(off.Magnitude, 0.01) - 0.08, 0.02)
                        target = PD.truePos + off * math.min(frac, 1)
                    end
                end
                place(hrp, target)
                call("SetFakeLagEnabled", true)
                call("SetFakeLagLimit", S.pdChoke)
                call("SetFakeLagVariability", 0)
            end)
            undo[#undo + 1] = function() local c = LP.Character release(c and c:FindFirstChild("HumanoidRootPart")) end
            RZ.pdState = PD
        end
        do
            local xf, rng2, mi = 0, Random.new(), 0
            local MAN = { "Left", "Right", "Back" }
            local touched = {}
            local function air()
                local ch = LP.Character
                local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                return hum and hum.FloorMaterial == Enum.Material.Air
            end
            bind(RunService.Heartbeat, function()
                xf = xf + 1
                if not S.aa then
                    if touched.any then
                        call("OverridePitch", nil) call("OverrideFakePitch", nil) call("SetManualsEnabled", false)
                        call("SetFreestanding", false) touched = {}
                    end
                    return
                end
                if S.axPitchFlip or (S.axAir and air()) then
                    local a, b = S.axPitchA, S.axPitchB
                    if S.axAir and air() then a, b = S.axAirPitch, S.axAirPitch end
                    local flip = (xf // math.max(1, S.axPitchSpeed)) % 2 == 0
                    call("OverridePitch", flip and a or b, flip and b or a)
                    touched.any, touched.pitch = true, true
                elseif touched.pitch then
                    call("OverridePitch", nil) call("OverrideFakePitch", nil) touched.pitch = nil
                end
                if S.axManual then
                    call("SetManualsEnabled", true)
                    if xf % math.max(2, S.axManualSpeed) == 0 then
                        mi = S.axManualRand and rng2:NextInteger(1, 3) or (mi % 3 + 1)
                        call("SetActiveManual", MAN[mi])
                    end
                    touched.any, touched.man = true, true
                elseif touched.man then
                    call("SetManualsEnabled", false) call("SetActiveManual", nil) touched.man = nil
                end
                call("SetBodyYawOptions", { Jitter = S.axBJit, RandomizeJitter = S.axBRand, AntiBruteforce = S.axAB, AvoidOverlap = S.axOverlap })
                call("SetFreestanding", S.axFree)
                if S.lagAbuse and not (S.ms or RZ.pdOn or S.axLagPulse) then
                    local LA = RZ.la
                    if not LA then LA = { t = 0, flush = 0, len = S.laChoke, lastTarget = false, lastFire = 0 } RZ.la = LA end
                    local style = S.laStyle
                    local lim = S.laLimit
                    LA.t = LA.t + 1
                    if style == "Max Burst" or style == "Random Burst" then
                        if LA.flush > 0 then
                            LA.flush = LA.flush - 1
                            lim = 1
                            if LA.flush == 0 then LA.t = 0 LA.len = (style == "Random Burst") and rng2:NextInteger(3, math.max(4, S.laChoke)) or S.laChoke end
                        elseif LA.t >= LA.len then
                            LA.flush = S.laFlush
                            call("UnchokeFakeLag")
                            lim = 1
                        end
                        if style == "Random Burst" then lim = math.max(2, rng2:NextInteger(2, S.laLimit)) end
                    elseif style == "Peek Flush" then
                        local has = RZ.hasTarget == true
                        if has and not LA.lastTarget then LA.flush = S.laFlush call("UnchokeFakeLag") end
                        LA.lastTarget = has
                        if LA.flush > 0 then LA.flush = LA.flush - 1 lim = 1 end
                    else
                        if (RZ.fired or 0) > LA.lastFire then
                            LA.lastFire = RZ.fired
                            LA.flush = S.laFlush
                            call("UnchokeFakeLag")
                        end
                        if LA.flush > 0 then LA.flush = LA.flush - 1 lim = 1 end
                    end
                    call("SetFakeLagEnabled", true)
                    call("SetFakeLagLimit", lim)
                    call("SetFakeLagVariability", S.laVar)
                    touched.any = true
                end
                if S.axLagPulse then
                    local hi = (xf // math.max(2, S.axLagSpeed)) % 2 == 0
                    call("SetFakeLagEnabled", true)
                    call("SetFakeLagLimit", hi and S.axLagHi or S.axLagLo)
                    touched.any = true
                end
            end)
        end
        undo[#undo + 1] = off
        RZ.aaStatus = "ep: ready"
    end)
    if not ok then RZ.aaStatus = "ep error: " .. tostring(err):sub(1, 80) end
end)

do
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local function nearestEnemy(hrp)
        local best, bd
        for _, plr in ipairs(Players:GetPlayers()) do
            if isEnemy(plr) then
                local c, hum, eh = charParts(plr)
                if c then
                    local d = (eh.Position - hrp.Position).Magnitude
                    if d <= S.peekRange and (not bd or d < bd) then best, bd = c, d end
                end
            end
        end
        return best
    end
    local function visible(from, c)
        local head = c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart")
        if not head then return false end
        rp.FilterDescendantsInstances = { LP.Character, c }
        local dir = head.Position - from
        local hit = Workspace:Raycast(from, dir, rp)
        return hit == nil
    end
    local lastFired = 0
    local function drive(dir)
        local c = LP.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if dir == nil or dir.Magnitude < 0.01 then
            PK.want = nil
            if h then h:Move(Vector3.zero, false) end
            return
        end
        if PK.cal then
            PK.want = math.atan2(dir.X, dir.Z)
        elseif h then
            h:Move(dir, false)
        end
    end
    bind(RunService.RenderStepped, function(dt)
        if not (S.peek and PK.on) then return end
        local ch = LP.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        local head = ch and ch:FindFirstChild("Head")
        if not (hum and hrp and head) or hum.Health <= 0 then return end
        if (RZ.fired or 0) > lastFired then
            lastFired = RZ.fired
            if PK.phase == "out" or PK.phase == "hold" then PK.phase = "back" end
        end
        local target = nearestEnemy(hrp)
        if PK.phase == "idle" then
            if not target then drive(nil) return end
            PK.origin = hrp.Position
            PK.phase, PK.t, PK.tried = "out", 0, 0
            if visible(head.Position, target) then PK.phase = "hold" end
        end
        if PK.phase == "out" then
            if not target then PK.phase = "back" return end
            PK.t = PK.t + dt
            local toE = target:FindFirstChild("HumanoidRootPart").Position - hrp.Position
            local flat = Vector3.new(toE.X, 0, toE.Z)
            if flat.Magnitude < 0.1 then return end
            local side = Vector3.new(-flat.Z, 0, flat.X).Unit * PK.side
            drive(side)
            if visible(head.Position, target) then
                PK.phase, PK.t = "hold", 0
                drive(nil)
            elseif (hrp.Position - PK.origin).Magnitude >= S.peekDist or PK.t > 1.2 then
                PK.side = -PK.side
                PK.tried = PK.tried + 1
                PK.phase = "back"
            end
        elseif PK.phase == "hold" then
            drive(nil)
            PK.t = PK.t + dt
            if not target or PK.t >= S.peekHold then PK.phase = S.peekReturn and "back" or "idle" end
        elseif PK.phase == "back" then
            local o = PK.origin or hrp.Position
            local d = Vector3.new(o.X - hrp.Position.X, 0, o.Z - hrp.Position.Z)
            if d.Magnitude < 1.2 or not S.peekReturn then
                drive(nil)
                PK.phase = "idle"
                if S.peekOnce then setPeek(false) end
            else
                drive(d.Unit)
            end
        end
    end)
end

do
    local Camera = Workspace.CurrentCamera
    local was = false
    bind(RunService.Heartbeat, function(dt)
        local ch = LP.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if not (S.fly and hum and hrp and hum.Health > 0) then
            if was then was = false end
            return
        end
        was = true
        Camera = Workspace.CurrentCamera or Camera
        local look = Camera.CFrame.LookVector
        local md = hum.MoveDirection
        local flat = Vector3.new(look.X, 0, look.Z)
        local fwd = flat.Magnitude > 0.01 and md:Dot(flat.Unit) or 0
        local v = md * S.flySpeed
        if S.flyMode == "Fly" and fwd > 0.1 then v = v + Vector3.new(0, look.Y * fwd * S.flySpeed, 0) end
        if S.flyMode == "Noclip" then
            for _, part in ipairs(ch:GetChildren()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
        pcall(function()
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.CFrame = hrp.CFrame + v * dt
        end)
    end)
end

do
    local folder = Instance.new("Folder")
    folder.Name = "gw_vis"
    folder.Parent = Workspace
    undo[#undo + 1] = function() folder:Destroy() end
    local hat = Instance.new("ConeHandleAdornment")
    hat.AlwaysOnTop = true
    hat.ZIndex = 1
    hat.Transparency = 0.35
    hat.Color3 = C.acc
    hat.Parent = folder
    local wingParts = {}
    for side = 1, 2 do
        for i = 1, 4 do
            local p = Instance.new("Part")
            p.Size = Vector3.new(0.2, 2.4 - i * 0.35, 0.8)
            p.Anchored = true
            p.CanCollide = false
            p.CanQuery = false
            p.CanTouch = false
            p.Massless = true
            p.Material = Enum.Material.Neon
            p.Color = C.acc
            p.Transparency = 0.25
            p.Parent = folder
            wingParts[#wingParts + 1] = { part = p, side = side == 1 and -1 or 1, i = i }
        end
    end
    local fakeBox = Instance.new("BoxHandleAdornment")
    fakeBox.Size = Vector3.new(2, 5, 1)
    fakeBox.AlwaysOnTop = true
    fakeBox.ZIndex = 1
    fakeBox.Transparency = 0.5
    fakeBox.Color3 = Color3.fromRGB(255, 80, 80)
    fakeBox.Parent = folder
    local ang = 0
    bind(RunService.RenderStepped, function(dt)
        local ch = LP.Character
        local head = ch and ch:FindFirstChild("Head")
        local torso = ch and (ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") or ch:FindFirstChild("HumanoidRootPart"))
        if S.chinaHat and head then
            ang = ang + S.hatSpeed * dt * 2
            hat.Adornee = head
            hat.Height = 0.9 * S.hatSize
            hat.Radius = 1.6 * S.hatSize
            hat.CFrame = CFrame.new(0, 0.9, 0) * CFrame.Angles(-math.pi / 2, ang, 0)
            hat.Visible = true
        else
            hat.Adornee = nil
        end
        for _, w in ipairs(wingParts) do
            if S.wings and torso then
                local flap = math.sin(os.clock() * 4) * 0.25
                local cf = torso.CFrame * CFrame.new(w.side * (0.6 + w.i * 0.55 * S.wingSize), 0.6 - w.i * 0.15, 0.7)
                    * CFrame.Angles(0, w.side * (0.5 + flap), w.side * (-0.3 - w.i * 0.12))
                w.part.CFrame = cf
                w.part.Transparency = 0.25
            else
                w.part.Transparency = 1
            end
        end
        local pd = RZ.pdState
        if S.showFake and pd and pd.on and pd.truePos then
            fakeBox.Adornee = Workspace.Terrain
            fakeBox.CFrame = CFrame.new(pd.truePos)
            fakeBox.Visible = true
        else
            fakeBox.Adornee = nil
        end
    end)
end

do
    local hud = mk("Frame", { Size = UDim2.fromOffset(210, 10), Position = UDim2.fromOffset(8, 250), BackgroundColor3 = Color3.fromRGB(10, 10, 16), BackgroundTransparency = 0.25, AutomaticSize = Enum.AutomaticSize.Y, Visible = false }, gui)
    round(hud, 8)
    mk("UIStroke", { Color = C.acc, Thickness = 1, Transparency = 0.5 }, hud)
    mk("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, hud)
    mk("UIListLayout", { Padding = UDim.new(0, 4) }, hud)
    local txt = mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = "",
        TextColor3 = C.txt, Font = Enum.Font.Code, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 1,
    }, hud)
    local graph = mk("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, LayoutOrder = 2, Visible = false }, hud)
    local bars = {}
    for i = 1, 30 do
        bars[i] = mk("Frame", { Size = UDim2.new(1 / 30, -1, 0, 2), Position = UDim2.new((i - 1) / 30, 0, 1, 0), AnchorPoint = Vector2.new(0, 1), BackgroundColor3 = C.acc, BorderSizePixel = 0 }, graph)
    end
    makeDraggable(hud, hud, function() end)
    local hist, last, acc = {}, os.clock(), 0
    local frames, drops = 0, 0
    local overlay = Instance.new("Folder")
    overlay.Name = "gw_hit"
    overlay.Parent = Workspace
    undo[#undo + 1] = function() overlay:Destroy() end
    local boxes = {}
    local function pingMs()
        local ok, v = pcall(function() return LP:GetNetworkPing() * 1000 end)
        return ok and v or 0
    end
    local function targetInfo(hrp)
        local Bb = RZ.Bb
        local ct = Bb and (Bb.GetCurrentTarget and Bb.GetCurrentTarget() or Bb.CurrentTarget)
        local plr = ct and ct.player
        if plr then return plr, ct end
        local best, bd
        for _, p in ipairs(Players:GetPlayers()) do
            if isEnemy(p) then
                local c, h, eh = charParts(p)
                if c then
                    local d = (eh.Position - hrp.Position).Magnitude
                    if not bd or d < bd then best, bd = p, d end
                end
            end
        end
        return best, nil
    end
    bind(RunService.Heartbeat, function(dt)
        frames = frames + 1
        if dt > 0.05 then drops = drops + 1 end
        acc = acc + dt
        if acc < 0.2 then return end
        acc = 0
        local any = S.hudNet or S.hudGraph or S.hudTarget or S.hudAA or S.hudHit
        hud.Visible = any and true or false
        graph.Visible = S.hudGraph
        local lines = {}
        local ping = pingMs()
        hist[#hist + 1] = ping
        if #hist > 30 then table.remove(hist, 1) end
        local ch = LP.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if S.hudNet or S.hudGraph then
            local mn, mx, sum = math.huge, 0, 0
            for _, v in ipairs(hist) do mn = math.min(mn, v) mx = math.max(mx, v) sum = sum + v end
            local avg = #hist > 0 and sum / #hist or 0
            local jit = 0
            for i = 2, #hist do jit = jit + math.abs(hist[i] - hist[i - 1]) end
            jit = #hist > 1 and jit / (#hist - 1) or 0
            if S.hudNet then
                local loss = "n/a"
                local okS, st = pcall(function() return RZ.ME and RZ.ME.GetStats and RZ.ME.GetStats() end)
                if okS and type(st) == "table" then
                    for k, v in pairs(st) do
                        if tostring(k):lower():find("loss") or tostring(k):lower():find("drop") then loss = tostring(v) end
                    end
                end
                lines[#lines + 1] = string.format("PING %.0f ms  AVG %.0f", ping, avg)
                lines[#lines + 1] = string.format("JITTER %.1f ms  MAX %.0f", jit, mx)
                lines[#lines + 1] = string.format("LOSS %s  FRAME DROPS %d", loss, drops)
            end
            if S.hudGraph then
                local top = math.max(mx, 50)
                for i = 1, 30 do
                    local v = hist[i] or 0
                    bars[i].Size = UDim2.new(1 / 30, -1, 0, math.max(2, 36 * v / top))
                end
            end
        end
        local plr, ct
        if (S.hudTarget or S.hudHit or S.hudBoxes) and hrp then plr, ct = targetInfo(hrp) end
        local tc = plr and plr.Character
        local trt = tc and tc:FindFirstChild("HumanoidRootPart")
        local thum = tc and tc:FindFirstChildOfClass("Humanoid")
        if S.hudTarget then
            if plr and trt then
                local vel = trt.AssemblyLinearVelocity
                local spd = Vector3.new(vel.X, 0, vel.Z).Magnitude
                local stn = "STAND"
                if thum and thum.FloorMaterial == Enum.Material.Air then stn = "AIR"
                elseif tc:FindFirstChild("Head") and (tc.Head.Position.Y - trt.Position.Y) < 1.2 then stn = "DUCK"
                elseif spd > 3 then stn = "MOVE" end
                lines[#lines + 1] = "TARGET " .. plr.Name
                lines[#lines + 1] = string.format("DIST %.0f  SPD %.1f  VY %.1f", hrp and (trt.Position - hrp.Position).Magnitude or 0, spd, vel.Y)
                lines[#lines + 1] = string.format("STATE %s  HP %.0f", stn, thum and thum.Health or 0)
                local Bb = RZ.Bb
                local slot = Bb and Bb.ResolveSlotId(plr)
                local rs = slot ~= nil and Bb.GetResolverState and Bb.GetResolverState(slot)
                if rs then
                    lines[#lines + 1] = string.format("RES %s  OFF %s", tostring(rs.detectedMode or "-"), type(rs.lastResolvedOffsetDeg) == "number" and string.format("%.0f", rs.lastResolvedOffsetDeg) or "-")
                    lines[#lines + 1] = string.format("LBY %s  DEF %s  MISS %s", tostring(rs.lbyFlickActive == true), tostring(rs.defensiveActive == true), tostring(rs.misses or 0))
                end
            else
                lines[#lines + 1] = "TARGET none"
            end
        end
        if S.hudAA then
            local V = RZ.vis or {}
            local ct2 = 0
            if RZ.Ep and RZ.Ep.GetChokedTicks then
                local okc, c = pcall(RZ.Ep.GetChokedTicks)
                if okc then ct2 = c end
            end
            lines[#lines + 1] = "AA " .. (S.aa and "ON" or "OFF") .. "  " .. tostring(V.preset or S.aaPreset)
            lines[#lines + 1] = string.format("YAW %s  INV %s", V.yaw and string.format("%.0f", V.yaw) or "-", tostring(V.inv))
            lines[#lines + 1] = string.format("LIMIT L %s / R %s", V.l and string.format("%.0f", V.l) or "-", V.r and string.format("%.0f", V.r) or "-")
            lines[#lines + 1] = string.format("CHOKE %s  PDESYNC %s  SPOOF %s", tostring(ct2), tostring(RZ.pdOn == true), tostring(S.ms))
            local mst = "STAND"
            local hum0 = ch and ch:FindFirstChildOfClass("Humanoid")
            if hum0 and hum0.FloorMaterial == Enum.Material.Air then mst = "AIR"
            elseif hrp and hrp.AssemblyLinearVelocity.Magnitude > 3 then mst = "MOVE" end
            lines[#lines + 1] = "MY STATE " .. mst
        end
        if S.hudHit then
            local hb = {}
            if S.rageHead then hb[#hb + 1] = "Head" .. (S.xHeadDmg > 0 and ("(" .. S.xHeadDmg .. ")") or "") end
            if S.rageBody then hb[#hb + 1] = "Body" .. (S.xBodyDmg > 0 and ("(" .. S.xBodyDmg .. ")") or "") end
            if S.rageLegs then hb[#hb + 1] = "Legs" .. (S.xLegDmg > 0 and ("(" .. S.xLegDmg .. ")") or "") end
            lines[#lines + 1] = "HITBOX " .. (#hb > 0 and table.concat(hb, ",") or "none")
            lines[#lines + 1] = "SAFE " .. tostring(S.rageSafe or S.xSafe) .. "  BAIM " .. tostring(S.xBaim) .. "  MP " .. tostring(S.xMulti)
        end
        txt.Text = table.concat(lines, "\n")
        for _, b in pairs(boxes) do b.Adornee = nil end
        if S.hudBoxes and tc then
            local want = {
                Head = S.rageHead, UpperTorso = S.rageBody, LowerTorso = S.rageBody,
                LeftUpperLeg = S.rageLegs, RightUpperLeg = S.rageLegs, LeftLowerLeg = S.rageLegs, RightLowerLeg = S.rageLegs,
                LeftFoot = S.rageLegs, RightFoot = S.rageLegs,
            }
            for _, part in ipairs(tc:GetChildren()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    local b = boxes[part]
                    if not b or not b.Parent then
                        b = Instance.new("BoxHandleAdornment")
                        b.AlwaysOnTop = true
                        b.ZIndex = 1
                        b.Transparency = 0.6
                        b.Parent = overlay
                        boxes[part] = b
                    end
                    b.Adornee = part
                    b.Size = part.Size
                    local on = want[part.Name]
                    b.Color3 = on and Color3.fromRGB(80, 255, 120) or Color3.fromRGB(255, 80, 80)
                end
            end
        end
    end)
end

do
    local AS = { on = false, pos = nil, t0 = 0, last = 0, shotAt = nil }
    bind(RunService.Heartbeat, function()
        local ch = LP.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if not (S.airStuck and hum and hrp and hum.Health > 0) then
            AS.on = false
            return
        end
        local now = os.clock()
        local air = hum.FloorMaterial == Enum.Material.Air
        if not AS.on then
            if air and now - AS.last > S.asCool and (not S.asOnlyTarget or RZ.hasTarget) and (not S.asApex or hrp.AssemblyLinearVelocity.Y < 4) then
                AS.on, AS.pos, AS.t0, AS.shotAt = true, hrp.Position, now, nil
            end
            return
        end
        if (RZ.fired or 0) > AS.t0 and not AS.shotAt then AS.shotAt = now end
        local done = not air and now - AS.t0 > 0.1
        if now - AS.t0 > S.asHold or (AS.shotAt and now - AS.shotAt > S.asAfter) or done then
            AS.on, AS.last = false, now
            return
        end
        pcall(function()
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.CFrame = hrp.CFrame + (AS.pos - hrp.Position)
        end)
    end)
end

RZ.ctStatus = "clantag: loading..."
task.spawn(function()
    local ok, err = pcall(function()
        local se = RS:WaitForChild("SharedEngine", 10)
        local p = se and se:WaitForChild("p", 10)
        local ce = p and p:WaitForChild("ce", 10)
        local fw = ce and ce:WaitForChild("fw", 10)
        if not fw then RZ.ctStatus = "clantag: fw module not found" return end
        local eng = require(fw).ClantagEngine
        if type(eng) ~= "table" or type(eng.Set) ~= "function" then RZ.ctStatus = "clantag: engine unavailable" return end
        local f, last, on = 0, nil, false
        local function frameText()
            local t = S.ctText
            local sp = math.max(1, S.ctSpeed)
            local step = f // sp
            if S.ctAnim == "Type" then
                local n = step % (#t * 2 + 2)
                if n > #t then n = #t * 2 - n + 1 end
                return t:sub(1, math.max(n, 1))
            elseif S.ctAnim == "Scroll" then
                local pad = t .. " "
                local k = step % #pad
                return (pad:sub(k + 1) .. pad:sub(1, k))
            elseif S.ctAnim == "Blink" then
                return (step % 2 == 0) and t or " "
            end
            return t
        end
        bind(RunService.Heartbeat, function()
            f = f + 1
            if not S.ct then
                if on then pcall(eng.Reset) on = false last = nil end
                return
            end
            local txt = frameText()
            if txt ~= last and f % math.max(1, math.min(S.ctSpeed, 10)) == 0 or last == nil then
                local okS = pcall(eng.Set, txt)
                last = txt
                on = true
                local cur = type(eng.Get) == "function" and select(2, pcall(eng.Get)) or nil
                RZ.ctStatus = okS and ("clantag set: [" .. txt .. "]  engine: [" .. tostring(cur) .. "]") or "clantag: Set failed"
            end
        end)
        undo[#undo + 1] = function() pcall(eng.Reset) end
        RZ.ctStatus = "clantag: engine found"
    end)
    if not ok then RZ.ctStatus = "clantag error: " .. tostring(err):sub(1, 80) end
end)

local pTools = newPage("Tools")
local lblCaps = addLabel(pTools, "", 44)
local dumpLbl
addButton(pTools, "Self-test (copy report)", function()
    local out = {}
    local function add(t) out[#out + 1] = t end
    add("bb: " .. tostring(RZ.status) .. " | ep: " .. tostring(RZ.aaStatus))
    add("movement hook: " .. tostring(ST.bhop))
    add("settings: aa=" .. tostring(S.aa) .. " preset=" .. tostring(S.aaPreset) .. " rage=" .. tostring(S.rage) .. " prec=" .. tostring(S.prec) .. " ifire=" .. tostring(S.ifire) .. " rsMode=" .. tostring(S.rsMode))
    local Bb, Ep = RZ.Bb, RZ.Ep
    if Bb then
        local ov = Bb.Overrides
        if type(ov) == "table" then
            for k, v in pairs(ov) do
                local sv = type(v) == "table" and "{table}" or tostring(v)
                add("bb.Overrides." .. tostring(k) .. " = " .. sv)
            end
        else
            add("bb.Overrides: " .. tostring(ov))
        end
        local ct = Bb.GetCurrentTarget and Bb.GetCurrentTarget()
        add("ragebot target now: " .. tostring(ct and ct.player and ct.player.Name))
        if Bb.GetResolverEnabled then add("builtin resolver enabled: " .. tostring(select(2, pcall(Bb.GetResolverEnabled)))) end
    else
        add("bb not loaded")
    end
    if Ep then
        for _, n in ipairs({ "GetFakeLagEnabled", "GetEffectiveFakeLagLimit", "GetChokedTicks", "IsFakeLagActive" }) do
            if type(Ep[n]) == "function" then add("ep." .. n .. " = " .. tostring(select(2, pcall(Ep[n])))) end
        end
        local okl, l, r = pcall(Ep.GetBodyYawLimits)
        if okl then add("ep body limits: " .. tostring(l) .. " / " .. tostring(r)) end
    else
        add("ep not loaded")
    end
    local text = table.concat(out, "\n")
    if type(setclipboard) == "function" then pcall(setclipboard, text) end
    GM.status = "self-test copied (" .. #out .. " lines)"
end)
addButton(pTools, "Dump modules -> clipboard", function()
    local text = dumpModules()
    if type(setclipboard) == "function" then
        pcall(setclipboard, text)
        dumpLbl.Text = "Copied " .. #text .. " chars."
    else
        for i = 1, #text, 800 do print(text:sub(i, i + 799)) end
        dumpLbl.Text = "No clipboard: printed to console (" .. #text .. " chars)."
    end
end)
dumpLbl = addLabel(pTools, "Dumps the key names of the game's engine modules (locked ones are marked).")
for _, slot in ipairs({ "A", "B", "C" }) do
    addButton(pTools, "Save profile " .. slot, function()
        if type(writefile) == "function" then
            pcall(writefile, "gptwin_profile_" .. slot .. ".json", HttpService:JSONEncode(S))
            GM.status = "profile " .. slot .. " saved"
        end
    end)
    addButton(pTools, "Load profile " .. slot, function()
        if type(isfile) == "function" and type(readfile) == "function" and isfile("gptwin_profile_" .. slot .. ".json") then
            local ok, d = pcall(function() return HttpService:JSONDecode(readfile("gptwin_profile_" .. slot .. ".json")) end)
            if ok and type(d) == "table" then
                for k, v in pairs(d) do
                    if DEFAULTS[k] ~= nil and type(DEFAULTS[k]) == type(v) then S[k] = v end
                end
                refreshAll() save()
                GM.status = "profile " .. slot .. " loaded"
            end
        else
            GM.status = "profile " .. slot .. " not found"
        end
    end)
end
addButton(pTools, "Reset Settings", function()
    for k, v in pairs(DEFAULTS) do S[k] = v end
    refreshAll() save()
end)
addButton(pTools, "Unload", function()
    if type(GEnv.__GPTWIN_UNLOAD) == "function" then GEnv.__GPTWIN_UNLOAD() end
end)

do
    local caps = {}
    local function c(n, v) caps[#caps + 1] = n .. (v and "+" or "-") end
    c("require", type(require) == "function")
    c("hookfunction", type(hookfunction) == "function")
    c("getgc", type(getgc) == "function")
    c("clipboard", type(setclipboard) == "function")
    c("writefile", type(writefile) == "function")
    c("gethui", type(gethui) == "function")
    lblCaps.Text = table.concat(caps, "  ")
end

S.rsMode = "Built-in"
task.spawn(function()
    local TS = game:GetService("TweenService")
    local ov = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, ZIndex = 50, Active = true }, gui)
    local card = mk("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(360, 84), BackgroundColor3 = Color3.fromRGB(214, 232, 255), BackgroundTransparency = 1, ZIndex = 51 }, ov)
    round(card, 16)
    mk("UIGradient", { Rotation = 20, Color = ColorSequence.new(Color3.fromRGB(235, 244, 255), Color3.fromRGB(150, 200, 255)) }, card)
    local lbl = mk("TextLabel", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "ᥕᥱᥣᥴ𐔖ⲙᥱ t𐔖 ⳋρt ᥕιᥒ!", TextColor3 = Color3.new(0, 0, 0),
        Font = Enum.Font.GothamBlack, TextSize = 24, TextTransparency = 1, ZIndex = 52,
    }, card)
    local fast = TweenInfo.new(0.5, Enum.EasingStyle.Quad)
    TS:Create(ov, fast, { BackgroundTransparency = 0.4 }):Play()
    TS:Create(card, fast, { BackgroundTransparency = 0 }):Play()
    TS:Create(lbl, fast, { TextTransparency = 0 }):Play()
    task.wait(2.1)
    local out = TweenInfo.new(0.6, Enum.EasingStyle.Quad)
    TS:Create(ov, out, { BackgroundTransparency = 1 }):Play()
    TS:Create(card, out, { BackgroundTransparency = 1 }):Play()
    TS:Create(lbl, out, { TextTransparency = 1 }):Play()
    task.wait(0.7)
    ov:Destroy()
end)
showPage("Move")
refreshAll()

local tick = 0
bind(RunService.Heartbeat, function()
    tick = tick + 1
    if not panel.Visible or tick % 15 ~= 0 then return end
    lblBhop.Text = "bhop: " .. ST.bhop
    lblGame.Text = GM.status
    lblRes.Text = RZ.status .. "\n" .. RZ.last .. "  hit " .. RZ.hits .. " miss " .. RZ.miss
    lblRage.Text = RZ.status
    lblX.Text = RZ.xStatus or "-"
    do
        local V = RZ.vis or {}
        lblPHV.Text = string.format("preset: %s\nyaw: %s   inverter: %s\nlimits L/R: %s / %s\nreal vs fake gap: %s",
            tostring(V.preset or "-"), V.yaw and string.format("%.0f", V.yaw) or "-", tostring(V.inv),
            V.l and string.format("%.0f", V.l) or "-", V.r and string.format("%.0f", V.r) or "-",
            (V.l and V.r) and string.format("%.0f deg", (V.inv and V.r or V.l)) or "-")
    end
    lblPD.Text = (RZ.pdState and RZ.pdState.on) and ("pos desync active, standing: " .. tostring((RZ.pdState.moveAge or 0) > 0.15)) or "pos desync off"
    lblPeek.Text = PK.cal and "movement calibrated" or "walk around once (change direction) to calibrate"
    lblCT.Text = RZ.ctStatus
    lblAA.Text = RZ.aaStatus .. (RZ.autoName and ("  auto: " .. RZ.autoName) or "")
end)

GEnv.__GPTWIN_UNLOAD = function()
    S.aim, S.esp = false, false
    for plr in pairs(espObjects) do clearEsp(plr) end
    for _, fn in ipairs(undo) do pcall(fn) end
    table.clear(undo)
    for _, cn in ipairs(conns) do pcall(function() cn:Disconnect() end) end
    table.clear(conns)
    pcall(function() gui:Destroy() end)
    GEnv.__GPTWIN_UNLOAD = nil
end
btnX.MouseButton1Click:Connect(function() GEnv.__GPTWIN_UNLOAD() end)
