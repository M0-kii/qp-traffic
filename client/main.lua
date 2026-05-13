local tunedVehicles = {}

-- =========================
-- CONFIG
-- =========================

local TUNE_CHANCE = 35 -- % chance an NPC traffic vehicle gets tuned

-- Vehicle classes:
-- 0 Compacts
-- 1 Sedans
-- 2 SUVs
-- 3 Coupes
-- 4 Muscle
-- 5 Sports Classics
-- 6 Sports
-- 7 Super
-- 8 Motorcycles
-- etc...

local allowedClasses = {
    [4] = true, -- Muscle
    [5] = true, -- Sports Classics
    [6] = true, -- Sports
    [7] = true, -- Super
}

-- =========================
-- HELPERS
-- =========================

local function RandomColor()
    return math.random(0, 159)
end

local function SetMaxPerformanceMods(vehicle)
    local performanceMods = {
        11, -- Engine
        12, -- Brakes
        13, -- Transmission
        15, -- Suspension
        16  -- Armor
    }

    for _, modType in ipairs(performanceMods) do
        local maxMod = GetNumVehicleMods(vehicle, modType) - 1

        if maxMod >= 0 then
            SetVehicleMod(vehicle, modType, maxMod, false)
        end
    end
end

local function RandomCosmeticMods(vehicle)
    for modType = 0, 16 do
        local maxMod = GetNumVehicleMods(vehicle, modType) - 1

        if maxMod > 0 then
            SetVehicleMod(
                vehicle,
                modType,
                math.random(0, maxMod),
                false
            )
        end
    end
end

local function ApplyTunerStyle(vehicle)
    SetVehicleModKit(vehicle, 0)

    -- Performance
    SetMaxPerformanceMods(vehicle)

    -- Cosmetics
    RandomCosmeticMods(vehicle)

    -- Turbo / Xenons
    ToggleVehicleMod(vehicle, 18, true)
    ToggleVehicleMod(vehicle, 22, true)

    -- Xenon color
    SetVehicleXenonLightsColor(vehicle, math.random(0, 12))

    -- Neon
    SetVehicleNeonLightEnabled(vehicle, 0, true)
    SetVehicleNeonLightEnabled(vehicle, 1, true)
    SetVehicleNeonLightEnabled(vehicle, 2, true)
    SetVehicleNeonLightEnabled(vehicle, 3, true)

    SetVehicleNeonLightsColour(
        vehicle,
        math.random(0, 255),
        math.random(0, 255),
        math.random(0, 255)
    )

    -- Tire smoke
    ToggleVehicleMod(vehicle, 20, true)

    SetVehicleTyreSmokeColor(
        vehicle,
        math.random(0, 255),
        math.random(0, 255),
        math.random(0, 255)
    )

    -- Paint
    SetVehicleColours(vehicle, RandomColor(), RandomColor())
    SetVehicleExtraColours(vehicle, RandomColor(), RandomColor())

    -- Wheels
    SetVehicleWheelType(vehicle, math.random(0, 12))

    -- Window tint
    SetVehicleWindowTint(vehicle, math.random(1, 5))

    -- Dirt level lower
    SetVehicleDirtLevel(vehicle, 0.0)

    -- Plate style
    SetVehicleNumberPlateTextIndex(vehicle, math.random(0, 5))
end

-- =========================
-- MAIN SYSTEM
-- =========================

AddEventHandler('entityCreated', function(entity)
    CreateThread(function()
        -- Give entity time to fully initialize
        Wait(1500)

        if not DoesEntityExist(entity) then
            return
        end

        -- Must be vehicle
        if GetEntityType(entity) ~= 2 then
            return
        end

        local vehicle = entity

        -- Only ambient traffic vehicles
        local populationType = GetEntityPopulationType(vehicle)

        -- 6/7 are usually ambient traffic
        if populationType ~= 6 and populationType ~= 7 then
            return
        end

        -- Vehicle class filter
        local class = GetVehicleClass(vehicle)

        if not allowedClasses[class] then
            return
        end

        -- Must have NPC driver
        local driver = GetPedInVehicleSeat(vehicle, -1)

        if driver == 0 then
            return
        end

        if IsPedAPlayer(driver) then
            return
        end

        -- Prevent duplicate tuning
        local netId = VehToNet(vehicle)

        if tunedVehicles[netId] then
            return
        end

        -- Random chance
        if math.random(100) > TUNE_CHANCE then
            return
        end

        -- Tune it
        ApplyTunerStyle(vehicle)

        tunedVehicles[netId] = true
    end)
end)

-- =========================
-- CLEANUP
-- =========================

CreateThread(function()
    while true do
        Wait(60000)

        for netId, _ in pairs(tunedVehicles) do
            if not NetworkDoesNetworkIdExist(netId) then
                tunedVehicles[netId] = nil
            end
        end
    end
end)
