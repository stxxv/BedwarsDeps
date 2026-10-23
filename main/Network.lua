-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local v1, v2, v3, v4, v5, v6, v7
local v8 = nil
local v9
local _ = {
    CFrame.Angles(0, 0, 0),
    CFrame.Angles(1.5707963267948966, 0, 0),
    CFrame.Angles(0, 3.141592653589793, 3.141592653589793),
    CFrame.Angles(-1.5707963267948966, 0, 0),
    CFrame.Angles(0, 3.141592653589793, 1.5707963267948966),
    CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966),
    CFrame.Angles(0, 0, 1.5707963267948966),
    CFrame.Angles(0, -1.5707963267948966, 1.5707963267948966),
    CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0),
    CFrame.Angles(0, -1.5707963267948966, 0),
    CFrame.Angles(1.5707963267948966, -1.5707963267948966, 0),
    CFrame.Angles(0, 1.5707963267948966, 3.141592653589793),
    CFrame.Angles(0, -1.5707963267948966, 3.141592653589793),
    CFrame.Angles(0, 3.141592653589793, 0),
    CFrame.Angles(-1.5707963267948966, -3.141592653589793, 0),
    CFrame.Angles(0, 0, 3.141592653589793),
    CFrame.Angles(1.5707963267948966, 3.141592653589793, 0),
    CFrame.Angles(0, 0, -1.5707963267948966),
    CFrame.Angles(0, -1.5707963267948966, -1.5707963267948966),
    CFrame.Angles(0, -3.141592653589793, -1.5707963267948966),
    CFrame.Angles(0, 1.5707963267948966, -1.5707963267948966),
    CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
    CFrame.Angles(0, 1.5707963267948966, 0),
    CFrame.Angles(-1.5707963267948966, 1.5707963267948966, 0)
}

local function alloc(p1) -- line: 49
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v5 (ref)
    if v2 + p1 > v3 then
        while v2 + p1 > v3 do
            v3 *= 2
        end

        local v10 = buffer.create(v3)

        buffer.copy(v10, 0, v1, 0, v2)
        v1 = v10
    end

    v5 = v2
    v2 += p1

    return v5
end

local function read(p2) -- line: 67
    -- upvalues: v7 (ref)
    local v11 = v7

    v7 += p2

    return v11
end

local function save() -- line: 74
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref)
    return {
        buff = v1,
        used = v2,
        size = v3,
        inst = v4
    }
end

local function load(p3) -- line: 83
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref)
    v1 = p3.buff
    v2 = p3.used
    v3 = p3.size
    v4 = p3.inst
end

local function load_empty() -- line: 95
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref)
    v1 = buffer.create(64)
    v2 = 0
    v3 = 64
    v4 = {}
end

v1 = buffer.create(64)
v2 = 0
v3 = 64
v4 = {}

local t1 = {}

if RunService:IsRunning() then
    if RunService:IsServer() then
        error("Cannot use the client module on the server!")
    end

    local v12 = ReplicatedStorage:WaitForChild("ZAP", 10)

    assert(v12, "Timed out waiting for ReplicatedStorage.ZAP")

    local v13 = v12:WaitForChild("ZAP_RELIABLE", 10)

    assert(v13, "Timed out waiting for ReplicatedStorage.ZAP.ZAP_RELIABLE")
    assert(v13:IsA("RemoteEvent"), "Expected ZAP_RELIABLE to be a RemoteEvent")

    local function SendEvents() -- line: 157
        -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref), v13 (copy)
        if v2 == 0 then
            return
        end

        local v14 = buffer.create(v2)

        buffer.copy(v14, 0, v1, 0, v2)
        v13:FireServer(v14, v4)
        v1 = buffer.create(64)
        v2 = 0
        v3 = 64
        table.clear(v4)
    end

    RunService.Heartbeat:Connect(SendEvents)

    local v16 = table.create(11)
    local v17 = table.create(11)
    local n1 = 0

    v16[0] = {}
    v17[0] = {}
    v16[1] = {}
    v17[1] = {}
    v16[2] = {}
    v17[2] = {}
    v16[3] = {}
    v17[3] = {}
    v16[4] = {}
    v17[4] = {}
    v16[5] = {}
    v17[5] = {}
    v16[6] = {}
    v17[6] = {}
    v16[7] = {}
    v17[7] = {}
    v16[8] = {}
    v17[8] = {}
    v16[9] = {}
    v17[9] = {}
    v17[10] = table.create(255)
    v13.OnClientEvent:Connect(function(p4, p5) -- line: 197
        -- upvalues: v6 (ref), v7 (ref), v8 (ref), v9 (ref), v16 (copy), v17 (copy)
        v6 = p4
        v8 = p5
        v7 = 0
        v9 = 0

        local v18 = buffer.len(p4)

        while v7 < v18 do
            local v19 = v7

            v7 += 1

            local v20 = buffer.readu8(p4, v19)

            if v20 == 0 then
                v9 += 1

                local v21 = v8[v9]

                assert(v21 ~= nil)
                assert(v21:IsA("Model"))

                local v23 = v6
                local v24 = v7

                v7 += 8

                local v25 = buffer.readf64(v23, v24)

                v23 = v6
                v24 = v7
                v7 += 1

                local v26 = buffer.readu8(v23, v24)

                v23 = v6
                v24 = v7
                v7 += 1

                local v27, v28

                if buffer.readu8(v23, v24) == 1 then
                    v24 = v6
                    v27 = v7
                    v7 += 4
                    v23 = buffer.readf32(v24, v27)
                    v27 = v6

                    local v29 = v7

                    v7 += 4
                    v24 = buffer.readf32(v27, v29)
                    v29 = v6

                    local v30 = v7

                    v7 += 4
                    v27 = buffer.readf32(v29, v30)
                    v28 = vector.create(v23, v24, v27)
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local v31

                if buffer.readu8(v23, v24) == 1 then
                    v9 += 1
                    v31 = v8[v9]
                    assert(v31 == nil or v31:IsA("Model"))
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local t2

                if buffer.readu8(v23, v24) == 1 then
                    t2 = {}
                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v23 = v6
                        v24 = v7
                        v7 += 8
                        t2.horizontal = buffer.readf64(v23, v24)
                    else
                        t2.horizontal = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v23 = v6
                        v24 = v7
                        v7 += 8
                        t2.vertical = buffer.readf64(v23, v24)
                    else
                        t2.vertical = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t2.disabled = buffer.readu8(v24, v27) == 1
                    else
                        t2.disabled = nil
                    end
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local v34

                if buffer.readu8(v23, v24) == 1 then
                    v23 = v6
                    v24 = v7
                    v7 += 2
                    v34 = buffer.readu16(v23, v24)
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local v35, t4

                if buffer.readu8(v23, v24) == 1 then
                    local t5 = {}

                    t4 = t5
                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v23 = v6
                        v24 = v7
                        v7 += 2
                        v35 = buffer.readu16(v23, v24)
                        v23 = buffer.readstring
                        v24 = v6
                        v27 = v7
                        v7 += v35
                        t5.itemUsed = v23(v24, v27, v35)
                    else
                        t5.itemUsed = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v23 = v6
                        v24 = v7
                        v7 += 4
                        t5.swingTimeRatio = buffer.readf32(v23, v24)
                    else
                        t5.swingTimeRatio = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        t5.projectileData = {}
                        v35 = t5.projectileData
                        v24 = v6
                        v27 = v7
                        v7 += 2
                        v35.projectileType = buffer.readu16(v24, v27)
                        v9 += 1
                        t5.projectileData.projectileModel = v8[v9]
                        assert(t5.projectileData.projectileModel ~= nil)
                        v23 = t5.projectileData.projectileModel
                        assert(v23:IsA("Model"))
                    else
                        t5.projectileData = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v23 = v6
                        v24 = v7
                        v7 += 1
                        t5.guidedProjectile = buffer.readu8(v23, v24)
                    else
                        t5.guidedProjectile = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.paintBlast = buffer.readu8(v24, v27) == 1
                    else
                        t5.paintBlast = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.pyroBrittleAttack = buffer.readu8(v24, v27) == 1
                    else
                        t5.pyroBrittleAttack = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v23 = v6
                        v24 = v7
                        v7 += 4
                        t5.chargeRatio = buffer.readf32(v23, v24)
                    else
                        t5.chargeRatio = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.isVoidAttack = buffer.readu8(v24, v27) == 1
                    else
                        t5.isVoidAttack = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.isDoubleHit = buffer.readu8(v24, v27) == 1
                    else
                        t5.isDoubleHit = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.halloweenEventFog = buffer.readu8(v24, v27) == 1
                    else
                        t5.halloweenEventFog = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.halloweenLaser = buffer.readu8(v24, v27) == 1
                    else
                        t5.halloweenLaser = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.seahorseAttack = buffer.readu8(v24, v27) == 1
                    else
                        t5.seahorseAttack = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.headshot = buffer.readu8(v24, v27) == 1
                    else
                        t5.headshot = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.damageOverTime = buffer.readu8(v24, v27) == 1
                    else
                        t5.damageOverTime = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.ignorePurgatoryDisable = buffer.readu8(v24, v27) == 1
                    else
                        t5.ignorePurgatoryDisable = nil
                    end

                    v23 = v6
                    v24 = v7
                    v7 += 1

                    if buffer.readu8(v23, v24) == 1 then
                        v24 = v6
                        v27 = v7
                        v7 += 1
                        t5.spiderKill = buffer.readu8(v24, v27) == 1
                    else
                        t5.spiderKill = nil
                    end
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local v37

                if buffer.readu8(v23, v24) == 1 then
                    v23 = v6
                    v24 = v7
                    v7 += 1
                    v37 = buffer.readu8(v23, v24) == 1
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local v38

                if buffer.readu8(v23, v24) == 1 then
                    v23 = v6
                    v24 = v7
                    v7 += 2
                    v38 = buffer.readu16(v23, v24)
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local t6

                if buffer.readu8(v23, v24) == 1 then
                    t6 = {}
                    v23 = v6
                    v24 = v7
                    v7 += 2
                    v35 = buffer.readu16(v23, v24)

                    for i = 1, v35 do
                        local v39 = v6
                        local v40 = v7

                        v7 += 2
                        t6[i] = buffer.readu16(v39, v40)
                    end
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local v41

                if buffer.readu8(v23, v24) == 1 then
                    v23 = v6
                    v24 = v7
                    v7 += 1
                    v41 = buffer.readu8(v23, v24) == 1
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local v42

                if buffer.readu8(v23, v24) == 1 then
                    v23 = v6
                    v24 = v7
                    v7 += 1
                    v42 = buffer.readu8(v23, v24) == 1
                end

                v23 = v6
                v24 = v7
                v7 += 1

                local v43

                if buffer.readu8(v23, v24) == 1 then
                    v23 = v6
                    v24 = v7
                    v7 += 1
                    v43 = buffer.readu8(v23, v24)
                end

                if v16[0][1] then
                    for _, v44 in v16[0] do
                        task.spawn(v44, v21, v25, v26, v28, v31, t2, v34, t4, v37, v38, t6, v41, v42, v43)
                    end
                else
                    v23 = v17[0]
                    v24 = {
                        v21,
                        v25,
                        v26,
                        v28,
                        v31,
                        t2,
                        v34,
                        t4,
                        v37,
                        v38,
                        t6,
                        v41,
                        v42,
                        v43
                    }
                    table.insert(v23, v24)

                    if #v17[0] > 64 then
                        warn((`[ZAP] {#v17[0]} events in queue for EntityDamageEventZap. Did you forget to attach a listener?`))
                    end
                end
            else
                local v45, v46, v47, v48, v49, v50, v51

                if v20 == 1 then
                    v47 = v6
                    v48 = v7
                    v7 += 2
                    v46 = buffer.readu16(v47, v48)
                    v48 = v6
                    v49 = v7
                    v7 += 4
                    v47 = buffer.readf32(v48, v49)
                    v49 = v6
                    v50 = v7
                    v7 += 4
                    v48 = buffer.readf32(v49, v50)
                    v50 = v6
                    v51 = v7
                    v7 += 4
                    v49 = buffer.readf32(v50, v51)
                    v45 = vector.create(v47, v48, v49)

                    if v16[1][1] then
                        for _, v52 in v16[1] do
                            task.spawn(v52, v46, v45)
                        end
                    else
                        v47 = v17[1]
                        v48 = {
                            v46,
                            v45
                        }
                        table.insert(v47, v48)

                        if #v17[1] > 64 then
                            warn((`[ZAP] {#v17[1]} events in queue for PickupItemEventZap. Did you forget to attach a listener?`))
                        end
                    end
                else
                    local v53, v54, v55, v56, v57, v58, v59, v60

                    if v20 == 2 then
                        v58 = v6
                        v59 = v7
                        v7 += 1

                        if buffer.readu8(v58, v59) == 1 then
                            v9 += 1
                            v60 = v8[v9]
                        end

                        v59 = v6
                        v53 = v7
                        v7 += 4
                        v58 = buffer.readf32(v59, v53)
                        v53 = v6

                        local v61 = v7

                        v7 += 4
                        v59 = buffer.readf32(v53, v61)
                        v61 = v6

                        local v62 = v7

                        v7 += 4
                        v53 = buffer.readf32(v61, v62)
                        v55 = vector.create(v58, v59, v53)
                        v9 += 1
                        v46 = v8[v9]
                        v58 = v46 ~= nil
                        assert(v58)
                        assert(v46:IsA("Model"))

                        local v63 = buffer.readstring

                        v58 = v6
                        v59 = v7
                        v7 += 8
                        v63 = v63(v58, v59, 8)
                        v58 = v6
                        v59 = v7
                        v7 += 1

                        if buffer.readu8(v58, v59) == 1 then
                            v9 += 1
                            v48 = v8[v9]
                            assert(v48 == nil or v48:IsA("Accessory"))
                        else
                            v48 = nil
                        end

                        v58 = v6
                        v59 = v7
                        v7 += 1

                        if buffer.readu8(v58, v59) == 1 then
                            v9 += 1
                            v49 = v8[v9]
                            assert(v49 == nil or v49:IsA("BasePart"))
                        else
                            v49 = nil
                        end

                        v58 = v6
                        v59 = v7
                        v7 += 1

                        if buffer.readu8(v58, v59) == 1 then
                            v9 += 1
                            v50 = v8[v9]
                            assert(v50 == nil or v50:IsA("Model"))
                        else
                            v50 = nil
                        end

                        v58 = v6
                        v59 = v7
                        v7 += 1

                        if buffer.readu8(v58, v59) == 1 then
                            v51 = {}
                            v58 = v6
                            v59 = v7
                            v7 += 1

                            if buffer.readu8(v58, v59) == 1 then
                                v58 = v6
                                v59 = v7
                                v7 += 4
                                v51.drawDurationSec = buffer.readf32(v58, v59)
                            else
                                v51.drawDurationSec = nil
                            end

                            v58 = v6
                            v59 = v7
                            v7 += 1

                            if buffer.readu8(v58, v59) == 1 then
                                local readstring = buffer.readstring

                                v58 = v6
                                v59 = v7
                                v7 += 8
                                v51.shotId = readstring(v58, v59, 8)
                            else
                                v51.shotId = nil
                            end
                        else
                            v51 = nil
                        end

                        v58 = v6
                        v59 = v7
                        v7 += 1

                        if buffer.readu8(v58, v59) == 1 then
                            v58 = v6
                            v59 = v7
                            v7 += 1
                            v57 = buffer.readu8(v58, v59) == 1
                        end

                        v58 = v6
                        v59 = v7
                        v7 += 1

                        if buffer.readu8(v58, v59) == 1 then
                            v58 = v6
                            v59 = v7
                            v7 += 1
                            v56 = buffer.readu8(v58, v59) == 1
                        end

                        v58 = v6
                        v59 = v7
                        v7 += 1

                        if buffer.readu8(v58, v59) == 1 then
                            v54 = {}
                            v58 = v6
                            v59 = v7
                            v7 += 1

                            if buffer.readu8(v58, v59) == 1 then
                                v59 = v6
                                v53 = v7
                                v7 += 1
                                v54.detectHitTerrain = buffer.readu8(v59, v53) == 1
                            else
                                v54.detectHitTerrain = nil
                            end
                        end

                        if v16[2][1] then
                            for _, v70 in v16[2] do
                                task.spawn(v70, v60, v55, v46, v63, v48, v49, v50, v51, v57, v56, v54)
                            end
                        else
                            v58 = v17[2]
                            v59 = {
                                v60,
                                v55,
                                v46,
                                v63,
                                v48,
                                v49,
                                v50,
                                v51,
                                v57,
                                v56,
                                v54
                            }
                            table.insert(v58, v59)

                            if #v17[2] > 64 then
                                warn((`[ZAP] {#v17[2]} events in queue for ProjectileLaunchZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v20 == 3 then
                        v54 = v6
                        v55 = v7
                        v7 += 4
                        v56 = buffer.readf32(v54, v55)
                        v55 = v6
                        v58 = v7
                        v7 += 4
                        v54 = buffer.readf32(v55, v58)
                        v58 = v6
                        v59 = v7
                        v7 += 4
                        v55 = buffer.readf32(v58, v59)
                        v57 = vector.create(v56, v54, v55)
                        v56 = v6
                        v54 = v7
                        v7 += 1

                        local v71 = buffer.readu8(v56, v54)

                        v9 += 1
                        v46 = v8[v9]
                        v56 = v46 ~= nil
                        assert(v56)
                        assert(v46:IsA("Model"))
                        v56 = v6
                        v54 = v7
                        v7 += 1

                        if buffer.readu8(v56, v54) == 1 then
                            v9 += 1
                            v47 = v8[v9]
                            assert(v47 == nil or v47:IsA("Accessory"))
                        else
                            v47 = nil
                        end

                        v56 = v6
                        v54 = v7
                        v7 += 1

                        if buffer.readu8(v56, v54) == 1 then
                            v9 += 1
                            v48 = v8[v9]
                            assert(v48 == nil or v48:IsA("BasePart"))
                        else
                            v48 = nil
                        end

                        v56 = v6
                        v54 = v7
                        v7 += 1

                        if buffer.readu8(v56, v54) == 1 then
                            v9 += 1
                            v49 = v8[v9]
                            assert(v49 == nil or v49:IsA("Player"))
                        else
                            v49 = nil
                        end

                        v56 = v6
                        v54 = v7
                        v7 += 1

                        if buffer.readu8(v56, v54) == 1 then
                            v9 += 1
                            v50 = v8[v9]
                            assert(v50 == nil or v50:IsA("Model"))
                        else
                            v50 = nil
                        end

                        v56 = v6
                        v54 = v7
                        v7 += 1

                        if buffer.readu8(v56, v54) == 1 then
                            v56 = v6
                            v54 = v7
                            v7 += 1
                            v51 = buffer.readu8(v56, v54) == 1
                        else
                            v51 = nil
                        end

                        if v16[3][1] then
                            for _, v80 in v16[3] do
                                task.spawn(v80, v57, v71, v46, v47, v48, v49, v50, v51)
                            end
                        else
                            v56 = v17[3]
                            v54 = {
                                v57,
                                v71,
                                v46,
                                v47,
                                v48,
                                v49,
                                v50,
                                v51
                            }
                            table.insert(v56, v54)

                            if #v17[3] > 64 then
                                warn((`[ZAP] {#v17[3]} events in queue for ProjectileImpactZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v20 == 4 then
                        v60 = {}
                        v47 = v6
                        v48 = v7
                        v7 += 2
                        v46 = buffer.readu16(v47, v48)

                        for i = 1, v46 do
                            v50 = {}
                            v56 = v6
                            v54 = v7
                            v7 += 2
                            v57 = buffer.readu16(v56, v54)
                            v54 = v6
                            v55 = v7
                            v7 += 2
                            v56 = buffer.readu16(v54, v55)
                            v55 = v6
                            v58 = v7
                            v7 += 2
                            v54 = buffer.readu16(v55, v58)
                            v50.center = vector.create(v57, v56, v54)
                            v56 = v6
                            v54 = v7
                            v7 += 1
                            v57 = buffer.readu8(v56, v54)
                            v54 = v6
                            v55 = v7
                            v7 += 1
                            v56 = buffer.readu8(v54, v55)
                            v50.radius = vector.create(v57, v56, 0)
                            v56 = v6
                            v54 = v7
                            v7 += 1
                            v50.box = buffer.readu8(v56, v54) == 1
                            v57 = v6
                            v56 = v7
                            v7 += 1

                            if buffer.readu8(v57, v56) == 1 then
                                v57 = v6
                                v56 = v7
                                v7 += 2
                                v51 = buffer.readu16(v57, v56)
                                v57 = buffer.readstring
                                v56 = v6
                                v54 = v7
                                v7 += v51
                                v50.whiteListTeamId = v57(v56, v54, v51)
                            else
                                v50.whiteListTeamId = nil
                            end

                            v60[i] = v50
                        end

                        v48 = v6
                        v49 = v7
                        v7 += 1
                        v19 = buffer.readu8(v48, v49) == 1

                        if v16[4][1] then
                            for _, v81 in v16[4] do
                                task.spawn(v81, v60, v19)
                            end
                        else
                            v48 = v17[4]
                            v49 = {
                                v60,
                                v19
                            }
                            table.insert(v48, v49)

                            if #v17[4] > 64 then
                                warn((`[ZAP] {#v17[4]} events in queue for UpdateMapDataZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v20 == 5 then
                        v48 = v6
                        v49 = v7
                        v7 += 2
                        v47 = buffer.readu16(v48, v49)
                        v49 = v6
                        v50 = v7
                        v7 += 2
                        v48 = buffer.readu16(v49, v50)
                        v50 = v6
                        v51 = v7
                        v7 += 2
                        v49 = buffer.readu16(v50, v51)
                        v46 = vector.create(v47, v48, v49)
                        v47 = v6
                        v48 = v7
                        v7 += 2
                        v45 = buffer.readu16(v47, v48)
                        v47 = buffer.readstring
                        v48 = v6
                        v49 = v7
                        v7 += v45
                        v47 = v47(v48, v49, v45)

                        if v16[5][1] then
                            for _, v82 in v16[5] do
                                task.spawn(v82, v46, v47)
                            end
                        else
                            v48 = v17[5]
                            v49 = {
                                v46,
                                v47
                            }
                            table.insert(v48, v49)

                            if #v17[5] > 64 then
                                warn((`[ZAP] {#v17[5]} events in queue for PlaceBlockEventZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v20 == 6 then
                        v51 = v6
                        v57 = v7
                        v7 += 2
                        v50 = buffer.readu16(v51, v57)
                        v57 = v6
                        v56 = v7
                        v7 += 2
                        v51 = buffer.readu16(v57, v56)
                        v56 = v6
                        v54 = v7
                        v7 += 2
                        v57 = buffer.readu16(v56, v54)
                        v49 = vector.create(v50, v51, v57)
                        v50 = v6
                        v51 = v7
                        v7 += 2

                        local v83 = buffer.readu16(v50, v51)

                        v50 = buffer.readstring
                        v51 = v6
                        v57 = v7
                        v7 += v83
                        v50 = v50(v51, v57, v83)
                        v57 = v6
                        v56 = v7
                        v7 += 4
                        v51 = buffer.readf32(v57, v56)
                        v56 = v6
                        v54 = v7
                        v7 += 4
                        v57 = buffer.readf32(v56, v54)
                        v54 = v6
                        v55 = v7
                        v7 += 4
                        v56 = buffer.readf32(v54, v55)

                        local v84 = vector.create(v51, v57, v56)

                        v51 = v6
                        v57 = v7
                        v7 += 1

                        if buffer.readu8(v51, v57) == 1 then
                            v57 = v6
                            v56 = v7
                            v7 += 1
                            v51 = buffer.readu8(v57, v56)
                            v56 = v6
                            v54 = v7
                            v7 += 1
                            v57 = buffer.readu8(v56, v54)
                            v54 = v6
                            v55 = v7
                            v7 += 1
                            v56 = buffer.readu8(v54, v55)
                            v47 = vector.create(v51, v57, v56)
                        else
                            v47 = nil
                        end

                        v51 = v6
                        v57 = v7
                        v7 += 1

                        if buffer.readu8(v51, v57) == 1 then
                            v9 += 1
                            v48 = v8[v9]
                            assert(v48 == nil or v48:IsA("Player"))
                        else
                            v48 = nil
                        end

                        if v16[6][1] then
                            for _, v87 in v16[6] do
                                task.spawn(v87, v49, v50, v84, v47, v48)
                            end
                        else
                            v51 = v17[6]
                            v57 = {
                                v49,
                                v50,
                                v84,
                                v47,
                                v48
                            }
                            table.insert(v51, v57)

                            if #v17[6] > 64 then
                                warn((`[ZAP] {#v17[6]} events in queue for BreakBlockEventZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v20 == 7 then
                        v9 += 1
                        v60 = v8[v9]
                        v49 = v60 ~= nil
                        assert(v49)
                        assert(v60:IsA("Model"))
                        v49 = v6
                        v50 = v7
                        v7 += 8
                        v48 = buffer.readf64(v49, v50)
                        v49 = v6
                        v50 = v7
                        v7 += 1

                        if buffer.readu8(v49, v50) == 1 then
                            v49 = v6
                            v50 = v7
                            v7 += 2

                            local v88 = buffer.readu16(v49, v50)

                            v49 = buffer.readstring
                            v50 = v6
                            v51 = v7
                            v7 += v88
                            v46 = v49(v50, v51, v88)
                        else
                            v46 = nil
                        end

                        v49 = v6
                        v50 = v7
                        v7 += 1

                        if buffer.readu8(v49, v50) == 1 then
                            v49 = v6
                            v50 = v7
                            v7 += 1
                            v47 = buffer.readu8(v49, v50) == 1
                        else
                            v47 = nil
                        end

                        if v16[7][1] then
                            for _, v89 in v16[7] do
                                task.spawn(v89, v60, v48, v46, v47)
                            end
                        else
                            v49 = v17[7]
                            v50 = {
                                v60,
                                v48,
                                v46,
                                v47
                            }
                            table.insert(v49, v50)

                            if #v17[7] > 64 then
                                warn((`[ZAP] {#v17[7]} events in queue for EntityHealEventZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v20 == 8 then
                        v56 = v6
                        v54 = v7
                        v7 += 2
                        v57 = buffer.readu16(v56, v54)
                        v56 = buffer.readstring
                        v54 = v6
                        v55 = v7
                        v7 += v57
                        v56 = v56(v54, v55, v57)

                        local v90 = v6

                        v54 = v7
                        v7 += 2
                        v57 = buffer.readu16(v90, v54)
                        v90 = buffer.readstring
                        v54 = v6
                        v55 = v7
                        v7 += v57
                        v90 = v90(v54, v55, v57)

                        local v91 = v6

                        v54 = v7
                        v7 += 2
                        v57 = buffer.readu16(v91, v54)
                        v91 = buffer.readstring
                        v54 = v6
                        v55 = v7
                        v7 += v57
                        v91 = v91(v54, v55, v57)
                        v54 = v6
                        v55 = v7
                        v7 += 8

                        local v92 = buffer.readf64(v54, v55)

                        v48 = {}
                        v55 = v6
                        v58 = v7
                        v7 += 1
                        v48.shouldDisplay = buffer.readu8(v55, v58) == 1
                        v54 = v6
                        v55 = v7
                        v7 += 1

                        if buffer.readu8(v54, v55) == 1 then
                            v55 = v6
                            v58 = v7
                            v7 += 1
                            v48.permanentDisplay = buffer.readu8(v55, v58) == 1
                        else
                            v48.permanentDisplay = nil
                        end

                        v54 = v6
                        v55 = v7
                        v7 += 1

                        local fromRGB

                        if buffer.readu8(v54, v55) == 1 then
                            fromRGB = Color3.fromRGB
                            v55 = v6
                            v58 = v7
                            v7 += 1
                            v54 = buffer.readu8(v55, v58)
                            v58 = v6
                            v59 = v7
                            v7 += 1
                            v55 = buffer.readu8(v58, v59)
                            v59 = v6
                            v53 = v7
                            v7 += 1
                            v49 = fromRGB(v54, v55, (buffer.readu8(v59, v53)))
                        else
                            v49 = nil
                        end

                        v54 = v6
                        v55 = v7
                        v7 += 1

                        if buffer.readu8(v54, v55) == 1 then
                            fromRGB = Color3.fromRGB
                            v55 = v6
                            v58 = v7
                            v7 += 1
                            v54 = buffer.readu8(v55, v58)
                            v58 = v6
                            v59 = v7
                            v7 += 1
                            v55 = buffer.readu8(v58, v59)
                            v59 = v6
                            v53 = v7
                            v7 += 1
                            v50 = fromRGB(v54, v55, (buffer.readu8(v59, v53)))
                        else
                            v50 = nil
                        end

                        v54 = v6
                        v55 = v7
                        v7 += 1

                        if buffer.readu8(v54, v55) == 1 then
                            v54 = v6
                            v55 = v7
                            v7 += 4
                            v51 = buffer.readf32(v54, v55)
                        else
                            v51 = nil
                        end

                        if v16[8][1] then
                            for _, v93 in v16[8] do
                                task.spawn(v93, v56, v90, v91, v92, v48, v49, v50, v51)
                            end
                        else
                            v54 = v17[8]
                            v55 = {
                                v56,
                                v90,
                                v91,
                                v92,
                                v48,
                                v49,
                                v50,
                                v51
                            }
                            table.insert(v54, v55)

                            if #v17[8] > 64 then
                                warn((`[ZAP] {#v17[8]} events in queue for AddMatchEventCountdownZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v20 == 9 then
                        v47 = v6
                        v48 = v7
                        v7 += 8
                        v46 = buffer.readf64(v47, v48)
                        v47 = v6
                        v48 = v7
                        v7 += 2
                        v45 = buffer.readu16(v47, v48)
                        v47 = buffer.readstring
                        v48 = v6
                        v49 = v7
                        v7 += v45
                        v47 = v47(v48, v49, v45)

                        if v16[9][1] then
                            for _, v94 in v16[9] do
                                task.spawn(v94, v46, v47)
                            end
                        else
                            v48 = v17[9]
                            v49 = {
                                v46,
                                v47
                            }
                            table.insert(v48, v49)

                            if #v17[9] > 64 then
                                warn((`[ZAP] {#v17[9]} events in queue for KitsUpdateEventZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v20 == 10 then
                        v19 = v6
                        v46 = v7
                        v7 += 1
                        v60 = buffer.readu8(v19, v46)
                        v19 = {}
                        v47 = v6
                        v48 = v7
                        v7 += 2
                        v46 = buffer.readu16(v47, v48)

                        for i = 1, v46 do
                            v50 = {}
                            v56 = v6
                            v54 = v7
                            v7 += 2
                            v57 = buffer.readu16(v56, v54)
                            v54 = v6
                            v55 = v7
                            v7 += 2
                            v56 = buffer.readu16(v54, v55)
                            v55 = v6
                            v58 = v7
                            v7 += 2
                            v54 = buffer.readu16(v55, v58)
                            v50.center = vector.create(v57, v56, v54)
                            v56 = v6
                            v54 = v7
                            v7 += 1
                            v57 = buffer.readu8(v56, v54)
                            v54 = v6
                            v55 = v7
                            v7 += 1
                            v56 = buffer.readu8(v54, v55)
                            v50.radius = vector.create(v57, v56, 0)
                            v56 = v6
                            v54 = v7
                            v7 += 1
                            v50.box = buffer.readu8(v56, v54) == 1
                            v57 = v6
                            v56 = v7
                            v7 += 1

                            if buffer.readu8(v57, v56) == 1 then
                                v57 = v6
                                v56 = v7
                                v7 += 2
                                v51 = buffer.readu16(v57, v56)
                                v57 = buffer.readstring
                                v56 = v6
                                v54 = v7
                                v7 += v51
                                v50.whiteListTeamId = v57(v56, v54, v51)
                            else
                                v50.whiteListTeamId = nil
                            end

                            v19[i] = v50
                        end

                        v46 = v17[10][v60]

                        if v46 then
                            task.spawn(v46, v19)
                        end

                        v17[10][v60] = nil
                    else
                        error("Unknown event id")
                    end
                end
            end
        end
    end)
    table.freeze(t1)

    return {
        SendEvents = SendEvents,
        EntityDamageEventZap = {
            On = function(p6) -- On | line: 723
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[0], p6)

                for _, v96 in v17[0] do
                    task.spawn(p6, unpack(v96))
                end

                v17[0] = {}

                return function() -- line: 753
                    -- upvalues: p6 (copy), v16 (copy)
                    table.remove(v16[0], table.find(v16[0], p6))
                end
            end
        },
        PickupItemEventZap = {
            On = function(p7) -- On | line: 759
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[1], p7)

                for _, v98 in v17[1] do
                    task.spawn(p7, unpack(v98))
                end

                v17[1] = {}

                return function() -- line: 765
                    -- upvalues: p7 (copy), v16 (copy)
                    table.remove(v16[1], table.find(v16[1], p7))
                end
            end
        },
        ProjectileLaunchZap = {
            On = function(p8) -- On | line: 771
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[2], p8)

                for _, v100 in v17[2] do
                    task.spawn(p8, unpack(v100))
                end

                v17[2] = {}

                return function() -- line: 782
                    -- upvalues: p8 (copy), v16 (copy)
                    table.remove(v16[2], table.find(v16[2], p8))
                end
            end
        },
        ProjectileImpactZap = {
            On = function(p9) -- On | line: 788
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[3], p9)

                for _, v102 in v17[3] do
                    task.spawn(p9, unpack(v102))
                end

                v17[3] = {}

                return function() -- line: 794
                    -- upvalues: p9 (copy), v16 (copy)
                    table.remove(v16[3], table.find(v16[3], p9))
                end
            end
        },
        UpdateMapDataZap = {
            On = function(p10) -- On | line: 800
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[4], p10)

                for _, v104 in v17[4] do
                    task.spawn(p10, unpack(v104))
                end

                v17[4] = {}

                return function() -- line: 811
                    -- upvalues: p10 (copy), v16 (copy)
                    table.remove(v16[4], table.find(v16[4], p10))
                end
            end
        },
        PlaceBlockEventZap = {
            On = function(p11) -- On | line: 817
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[5], p11)

                for _, v106 in v17[5] do
                    task.spawn(p11, unpack(v106))
                end

                v17[5] = {}

                return function() -- line: 823
                    -- upvalues: p11 (copy), v16 (copy)
                    table.remove(v16[5], table.find(v16[5], p11))
                end
            end
        },
        BreakBlockEventZap = {
            On = function(p12) -- On | line: 829
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[6], p12)

                for _, v108 in v17[6] do
                    task.spawn(p12, unpack(v108))
                end

                v17[6] = {}

                return function() -- line: 835
                    -- upvalues: p12 (copy), v16 (copy)
                    table.remove(v16[6], table.find(v16[6], p12))
                end
            end
        },
        EntityHealEventZap = {
            On = function(p13) -- On | line: 841
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[7], p13)

                for _, v110 in v17[7] do
                    task.spawn(p13, unpack(v110))
                end

                v17[7] = {}

                return function() -- line: 847
                    -- upvalues: p13 (copy), v16 (copy)
                    table.remove(v16[7], table.find(v16[7], p13))
                end
            end
        },
        AddMatchEventCountdownZap = {
            On = function(p14) -- On | line: 853
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[8], p14)

                for _, v112 in v17[8] do
                    task.spawn(p14, unpack(v112))
                end

                v17[8] = {}

                return function() -- line: 862
                    -- upvalues: p14 (copy), v16 (copy)
                    table.remove(v16[8], table.find(v16[8], p14))
                end
            end
        },
        KitsUpdateEventZap = {
            On = function(p15) -- On | line: 868
                -- upvalues: v16 (copy), v17 (copy)
                table.insert(v16[9], p15)

                for _, v114 in v17[9] do
                    task.spawn(p15, unpack(v114))
                end

                v17[9] = {}

                return function() -- line: 874
                    -- upvalues: p15 (copy), v16 (copy)
                    table.remove(v16[9], table.find(v16[9], p15))
                end
            end
        },
        FetchMapDataFuncZap = {
            Call = function() -- Call | line: 880
                -- upvalues: v1 (ref), v5 (ref), alloc (copy), v17 (copy), n1 (ref)
                alloc(1)
                buffer.writeu8(v1, v5, 0)
                n1 += 1
                n1 %= 256

                if v17[10][n1] then
                    n1 -= 1
                    error("Zap has more than 256 calls awaiting a response, and therefore this packet has been dropped")
                end

                alloc(1)
                buffer.writeu8(v1, v5, n1)

                local v120 = v17[10]
                local v121 = n1

                v120[v121] = coroutine.running()

                return coroutine.yield()
            end
        }
    }
end

local function v122() -- line: 108
end

return (table.freeze({
    SendEvents = v122,
    EntityDamageEventZap = table.freeze({
        On = v122
    }),
    PickupItemEventZap = table.freeze({
        On = v122
    }),
    ProjectileLaunchZap = table.freeze({
        On = v122
    }),
    ProjectileImpactZap = table.freeze({
        On = v122
    }),
    UpdateMapDataZap = table.freeze({
        On = v122
    }),
    PlaceBlockEventZap = table.freeze({
        On = v122
    }),
    BreakBlockEventZap = table.freeze({
        On = v122
    }),
    EntityHealEventZap = table.freeze({
        On = v122
    }),
    AddMatchEventCountdownZap = table.freeze({
        On = v122
    }),
    KitsUpdateEventZap = table.freeze({
        On = v122
    }),
    FetchMapDataFuncZap = table.freeze({
        Call = v122
    })
}))
