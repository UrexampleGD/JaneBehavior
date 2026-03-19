-- Script Path: game:GetService("ReplicatedStorage").Assets.Survivors.JaneDoe.Behavior
-- Took 0.05s to decompile.
-- Executor: A.T.K (1.1.711.876)
-- Copied on: PC

require(game.ReplicatedStorage.GlobalTypes)
local v1 = {}
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("TweenService")
local v_u_5 = game:GetService("Players")
local v_u_6 = game:GetService("Debris")
game:GetService("Lighting")
game:GetService("CollectionService")
game:GetService("UserInputService")
local v_u_7 = require(v2.Modules.Misc.Shake)
local v_u_8 = require(v2.Modules.Sounds)
local v_u_9 = require(v2.Modules.Actors)
require(v2.Modules.Ragdolls)
require(v2.Modules.Schematics.Lighting)
local v_u_10 = require(v2.Modules.Util)
require(v2.Systems.Character.Game.Sprinting)
local v_u_11 = require(v2.Modules.Hitboxes)
local v_u_12 = require(v2.Modules.Misc.Maid)
local v_u_13 = require(v2.Modules.Statuses)
local v_u_14 = require(v2.Modules.Network)
local v_u_15 = require(v2.Modules.AchievementUtil)
local v_u_16 = require(v2.Modules.Projectiles)
local v_u_17 = RaycastParams.new()
v_u_17.FilterType = Enum.RaycastFilterType.Exclude
v_u_17.FilterDescendantsInstances = { workspace.Players }
v_u_17.CollisionGroup = "Survivors"
v_u_17.RespectCanCollide = true
local _ = math.random
local _ = table.insert
local _ = table.sort
local _ = task.wait
local v_u_18 = task.spawn
local v_u_19 = task.delay
local _ = coroutine.close
local v_u_20 = v_u_3:IsClient()
local v_u_21 = v_u_3:IsServer()
local v_u_22 = v_u_3:IsStudio()
TweenInfo.new(1)
Random.new()
TweenInfo.new(0.2)
local v_u_23
if v_u_20 then
    v_u_23 = v_u_5.LocalPlayer
else
    v_u_23 = v_u_20
end
if v_u_20 then
    local _ = workspace.CurrentCamera
end
local function v_u_43(p24, p25, p26, p27)
    local v28 = p27 ^ 2
    local v29 = p25 * p27
    local v30 = 0.5 * p24 * v28 + v29 + p26
    local v31 = v30 - (p24 * v28 + v29) / 3
    local v32 = (0.125 * p24 * v28 + 0.5 * v29 + p26 - 0.125 * (p26 + v30)) / 0.375 - v31
    local v33 = (v32 - p26).magnitude
    local v34 = (v31 - v30).magnitude
    local v35 = (p26 - v30).unit
    local v36 = (v32 - p26).unit
    local v37 = v36:Cross(v35).unit
    local v38 = (v31 - v30).unit
    local v39 = v38:Cross(v35).unit
    local v40 = v37:Cross(v36).unit
    local v41 = CFrame.new(p26.x, p26.y, p26.z, v36.x, v37.x, v40.x, v36.y, v37.y, v40.y, v36.z, v37.z, v40.z)
    local v42 = CFrame.new(v30.x, v30.y, v30.z, v38.x, v39.x, v40.x, v38.y, v39.y, v40.y, v38.z, v39.z, v40.z)
    return v33, -v34, v41, v42
end
local function v_u_62(p44, p45, p46, p47)
    -- upvalues: (copy) v_u_43
    local v48 = p46
    local v49 = {}
    local v50 = 5
    for v51 = 0.05, 5, 0.05 do
        local v52 = v51 ^ 2
        local v53 = p45 * v51
        local v54 = p44 * 0.5 * v52 + v53 + p46
        local v55 = v54.x
        local v56 = v54.y
        local v57 = v54.z
        local v58 = vector.create(v55, v56, v57)
        local v59 = v58 - v48
        local v60 = workspace:Raycast(v48, v59, p47)
        if v60 then
            v50 = v51 - 0.05 + (v60.Position - v48).Magnitude / v59.Magnitude * 0.05
            local v61 = v60.Position
            table.insert(v49, v61)
            break
        end
        table.insert(v49, v58)
        v48 = v58
    end
    return v49, v_u_43(p44, p45, p46, v50)
end
local function v_u_68(p_u_63, p64, p_u_65, ...)
    local v66, v67 = pcall(function(...)
        -- upvalues: (copy) p_u_65, (copy) p_u_63
        if p_u_65.Behavior[p_u_63] then
            return p_u_65.Behavior[p_u_63](p_u_65.Behavior, p_u_65, ...)
        end
    end, ...)
    if v66 then
        return v67
    end
    warn((("[%*]: Failed to call .%*() due to: %*"):format(p64, p_u_63, v67)))
end
local function v_u_73(p69, p70)
    -- upvalues: (copy) v_u_13
    for v71, v72 in pairs(p70) do
        v_u_13:ApplyStatus(p69, v71, v72)
    end
end
local function v_u_78(p74, p75, p76)
    -- upvalues: (copy) v_u_10, (copy) v_u_8
    if p74.Rig and (p74.Rig.Parent and p74.Rig.PrimaryPart) then
        local v77 = v_u_10:CopyTable(p76 or {
            ["PlaybackSpeed"] = 0.975 + Random.new():NextNumber() * 0.04999999999999993,
            ["Volume"] = 0.35
        })
        v77.Parent = p74.Rig.PrimaryPart
        return v_u_8:Play(p74.Config.Sounds[p75], v77)
    end
end
local function v_u_83(p79)
    -- upvalues: (copy) v_u_9
    local v80 = 0
    for _, v81 in v_u_9.CurrentActors do
        local v82 = v81.Rig
        if v82 then
            v82 = v81.Rig:FindFirstChild("Humanoid")
        end
        if p79.ActorName == v81.ActorName and (v82 and v82.Health > 0) then
            v80 = v80 + 1
        end
    end
    return v80
end
function v1.Created(_, p_u_84)
    -- upvalues: (copy) v_u_12, (copy) v_u_21, (copy) v_u_14, (copy) v_u_68, (copy) v_u_22, (copy) v_u_20, (copy) v_u_23, (copy) v_u_10, (copy) v_u_4, (copy) v_u_3, (copy) v_u_9, (copy) v_u_17, (copy) v_u_6
    p_u_84.Maid = v_u_12.new()
    p_u_84.Meta = {}
    p_u_84.Instances = {}
    p_u_84.State = {}
    p_u_84.NetworkConnections = {}
    p_u_84.ConnectionDictionary = {}
    p_u_84.State.Footsteps = {}
    p_u_84.State.TrackedFootsteps = {}
    p_u_84.State.IsCrystalEquipped = false
    p_u_84.State.CrystalMode = "Survivor"
    p_u_84.State.IsChargingCrystal = false
    p_u_84.State.KillerCrystalDisabled = false
    p_u_84.State.Shattered = false
    p_u_84.State.CrystalFullChargeTime = nil
    p_u_84.Rig:SetAttribute("ShatterpointHP", p_u_84.Config.Shatterpoint.Start)
    p_u_84.Rig:SetAttribute("ShatterpointResistance", p_u_84.Config.Shatterpoint.DamageMult)
    p_u_84.Rig:AddTag(p_u_84.Config.SilencedTag)
    if v_u_21 then
        p_u_84.DisabledAbilities = {}
        p_u_84.State.CrystalStoppers = {}
        p_u_84.State.LastCrystalEquipped = 0
        p_u_84.State.ResonanceCooldowns = {}
        function p_u_84.PCallAllClients(_, p85, ...)
            -- upvalues: (ref) v_u_14, (copy) p_u_84
            v_u_14:FireAllClientConnection(("%*PCallAllClients"):format(p_u_84.Player.Name), "REMOTE_EVENT", p85, ...)
        end
        function p_u_84.PCallLocal(_, p86, ...)
            -- upvalues: (ref) v_u_14, (copy) p_u_84
            v_u_14:FireClientConnection(p_u_84.Player, ("%*PCallLocal"):format(p_u_84.Player.Name), "REMOTE_EVENT", p86, ...)
        end
        p_u_84.NetworkConnections.CrystalInput = { ("%*CrystalInput"):format(p_u_84.Player.Name), "REMOTE_EVENT" }
        v_u_14:SetConnection(("%*CrystalInput"):format(p_u_84.Player.Name), "REMOTE_EVENT", function(p87, p88)
            -- upvalues: (copy) p_u_84, (ref) v_u_68, (ref) v_u_22
            if p87 == p_u_84.Player then
                if os.clock() - p_u_84.State.LastCrystalEquipped < p_u_84.Config.Crystal.ChannelTime then
                    return
                elseif p88 > 1 or p88 < 0 then
                    p87:Kick("Bloodbath is a 1.9-2.1 Extreme Demon mega-collaboration level hosted, verified and published by Riot on 12 August 2015.[1] Following its verification, it was initially placed at #1 on the Official Extreme and Insane Demon Records List (nowadays known as the Demonlist). Barely any other level would challenge this position for over a year until Sakupen Hell was released, marking the beginning of Bloodbath\'s descent in perceived difficulty. It is the second instalment of the community-designated \'Apocalyptic Trilogy\' of similarly-themed Extreme Demon levels, succeeding Cataclysm and preceding aftermath. A buffed and extended remake, Bloodlust, was verified by knobbelboy and released in 2.1.")
                    return
                elseif p_u_84.State.IsCrystalEquipped then
                    v_u_68("sv_OnCrystalFire", "JaneDoe/CrystalFire", p_u_84, p88)
                elseif v_u_22 then
                    warn("[Jane Doe]: Where yo crystal at?")
                end
            else
                return
            end
        end)
    elseif v_u_20 then
        local v89 = p_u_84.Player == v_u_23
        p_u_84.NetworkConnections.PCallAllClients = { ("%*PCallAllClients"):format(p_u_84.Player.Name), "REMOTE_EVENT" }
        v_u_14:SetConnection(("%*PCallAllClients"):format(p_u_84.Player.Name), "REMOTE_EVENT", function(p90, ...)
            -- upvalues: (ref) v_u_68, (copy) p_u_84
            v_u_68("cl_" .. p90, "JaneDoe", p_u_84, ...)
        end)
        if v89 then
            p_u_84.State.ShatterpointHP = p_u_84.Config.Shatterpoint.Max
            p_u_84.Cache.FootstepSpeed = v_u_10:CreateSpeedMultiplier(p_u_84.Rig, 1, "JaneDoeFootstepBoost")
            p_u_84.Cache.FootstepFOV = v_u_10:CreateFOVMultiplier(p_u_84.Rig, 1, "JaneDoeFootstepFOV")
            p_u_84.NetworkConnections.PCallLocal = { ("%*PCallLocal"):format(p_u_84.Player.Name), "REMOTE_EVENT" }
            v_u_14:SetConnection(("%*PCallLocal"):format(p_u_84.Player.Name), "REMOTE_EVENT", function(p91, ...)
                -- upvalues: (ref) v_u_68, (copy) p_u_84
                v_u_68("lcl_" .. p91, "JaneDoe", p_u_84, ...)
            end)
            local v_u_92 = v_u_23.PlayerGui
            local v_u_93 = nil
            local v_u_94 = nil
            local v_u_95 = nil
            task.spawn(function()
                -- upvalues: (copy) v_u_92, (ref) v_u_93, (copy) p_u_84, (ref) v_u_94, (ref) v_u_95
                local v96 = v_u_92.TemporaryUI:WaitForChild("PlayerInfo")
                v_u_93 = p_u_84.Config.UI.CrystalHeart:Clone()
                v_u_93.Parent = v96.Bars.Health
                v_u_94 = p_u_84.Config.UI.CrystallizedBar:Clone()
                v_u_94.Parent = v96.Bars.Health
                v_u_95 = p_u_84.Config.UI.BaseHealth:Clone()
                v_u_95.Parent = v96.Bars.Health
            end)
            local v_u_97 = nil
            local v_u_98 = false
            local function v_u_109(p99)
                -- upvalues: (copy) v_u_92, (copy) p_u_84, (ref) v_u_95, (ref) v_u_97, (ref) v_u_4, (ref) v_u_98
                if v_u_92.TemporaryUI:FindFirstChild("PlayerInfo") then
                    local v100 = v_u_92.TemporaryUI.PlayerInfo.Bars.Health:FindFirstChild("Overheal")
                    if v100 then
                        if p99 then
                            local v_u_101 = p_u_84.Rig:FindFirstChildOfClass("Humanoid")
                            if not v_u_101 then
                                return
                            end
                            v100.Position = UDim2.new(1, 0, -0.37, -4)
                            local v102 = v_u_95
                            local v103 = v_u_101.Health
                            v102.Text = ("%*/%*"):format(math.floor(v103), v_u_101.MaxHealth)
                            v_u_97 = v_u_101:GetPropertyChangedSignal("Health"):Connect(function()
                                -- upvalues: (ref) v_u_95, (copy) v_u_101
                                local v104 = v_u_95
                                local v105 = v_u_101.Health
                                v104.Text = ("%*/%*"):format(math.floor(v105), v_u_101.MaxHealth)
                            end)
                            v_u_95.TextTransparency = 1
                            v_u_95.TextStrokeTransparency = 1
                            v_u_95.Position = UDim2.fromScale(0.9, -0.01)
                            v_u_4:Create(v_u_95, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                ["Position"] = UDim2.fromScale(1, -0.01),
                                ["TextTransparency"] = 0,
                                ["TextStrokeTransparency"] = 0
                            }):Play()
                            p_u_84.Rig:SetAttribute("CustomHealthDisplay", true)
                        else
                            p_u_84.Rig:SetAttribute("CustomHealthDisplay", nil)
                            if v_u_97 then
                                v_u_97:Disconnect()
                                v_u_97 = nil
                            end
                            local v106 = v_u_92.TemporaryUI.PlayerInfo.Bars.Health.Amount
                            if not v106 then
                                return
                            end
                            local v107 = p_u_84.Rig:FindFirstChildOfClass("Humanoid")
                            if not v107 then
                                return
                            end
                            local v108 = v107.Health
                            v106.Text = ("%*/%*"):format(math.floor(v108), v107.MaxHealth)
                            v100.Position = UDim2.new(1, 0, 0.083, -4)
                            v_u_95.TextTransparency = 1
                            v_u_95.TextStrokeTransparency = 1
                        end
                        v_u_98 = p99
                    end
                else
                    return
                end
            end
            local v_u_110 = 0
            local v_u_111 = false
            local v_u_112 = p_u_84.Rig:GetAttribute("ShatterpointHP")
            local v_u_113 = NumberSequence.new(1)
            local function v_u_116()
                -- upvalues: (copy) v_u_92, (copy) p_u_84, (ref) v_u_112, (ref) v_u_111, (ref) v_u_110, (ref) v_u_94, (copy) v_u_109, (ref) v_u_98
                local v114 = v_u_92.TemporaryUI.PlayerInfo.Bars.Health.Amount
                p_u_84.State.ShatterpointHP = v_u_112
                if v_u_112 <= 0 then
                    v_u_111 = true
                    v_u_110 = 0
                    v114.TextColor3 = Color3.fromRGB(255, 111, 111)
                    v114.Text = ("0/%*"):format(p_u_84.Config.Shatterpoint.Max)
                    if v_u_94 then
                        v_u_94.Visible = false
                    end
                    v_u_109(false)
                else
                    if not v_u_98 then
                        v_u_109(true)
                    end
                    if v_u_94 then
                        v_u_94.Visible = true
                    end
                    v114.TextColor3 = Color3.fromRGB(221, 49, 172)
                    local v115 = v_u_112
                    v114.Text = ("%*/%*"):format(math.floor(v115), p_u_84.Config.Shatterpoint.Max)
                end
            end
            p_u_84.ConnectionDictionary.UpdateShatterpoint = p_u_84.Rig:GetAttributeChangedSignal("ShatterpointHP"):Connect(function()
                -- upvalues: (ref) v_u_112, (copy) p_u_84, (copy) v_u_116
                v_u_112 = p_u_84.Rig:GetAttribute("ShatterpointHP")
                v_u_116()
            end)
            task.spawn(function()
                -- upvalues: (copy) v_u_92, (copy) v_u_116
                v_u_92.TemporaryUI:WaitForChild("PlayerInfo")
                v_u_116()
            end)
            local v_u_117 = v_u_112 / p_u_84.Config.Shatterpoint.Max
            p_u_84.ConnectionDictionary.UpdateCrystalBar = v_u_3.Heartbeat:Connect(function(_)
                -- upvalues: (ref) v_u_117, (ref) v_u_112, (copy) p_u_84, (ref) v_u_94
                local v118 = v_u_117
                local v119 = v_u_112 / p_u_84.Config.Shatterpoint.Max
                v_u_117 = math.lerp(v118, v119, 0.2)
                local v120 = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(v_u_117, 0),
                    NumberSequenceKeypoint.new(v_u_117, 1),
                    NumberSequenceKeypoint.new(1, 1)
                })
                if v_u_94 and v_u_94.Bar then
                    v_u_94.Bar.UIGradient.Transparency = v120
                end
            end)
            p_u_84.ConnectionDictionary.UpdateCooldown = v_u_3.Heartbeat:Connect(function(p121)
                -- upvalues: (ref) v_u_93, (ref) v_u_112, (ref) v_u_111, (ref) v_u_110, (copy) v_u_113, (copy) p_u_84
                if v_u_93 then
                    if v_u_112 > 0 then
                        if v_u_111 then
                            v_u_111 = false
                            v_u_110 = 0
                            v_u_93.Fill.CrystalHeart.UIGradient.Transparency = v_u_113
                            v_u_93.Fill.CrystalHeart.UIGradient.Enabled = false
                            v_u_93.Cooldown.Visible = false
                        end
                        return
                    elseif v_u_111 then
                        v_u_110 = v_u_110 + p121
                        if v_u_110 >= p_u_84.Config.Shatterpoint.BrokenTime then
                            v_u_111 = false
                            v_u_110 = 0
                            v_u_93.Fill.CrystalHeart.UIGradient.Transparency = v_u_113
                            v_u_93.Fill.CrystalHeart.UIGradient.Enabled = false
                            v_u_93.Cooldown.Visible = false
                        else
                            if not v_u_93.Cooldown.Visible then
                                v_u_93.Cooldown.Visible = true
                                v_u_93.Fill.CrystalHeart.UIGradient.Enabled = true
                            end
                            local v122 = v_u_93.Cooldown
                            local v123 = p_u_84.Config.Shatterpoint.BrokenTime - v_u_110
                            v122.Text = math.ceil(v123)
                            local v124 = v_u_110 / p_u_84.Config.Shatterpoint.BrokenTime
                            v_u_93.Fill.CrystalHeart.UIGradient.Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0),
                                NumberSequenceKeypoint.new(v124, 0),
                                NumberSequenceKeypoint.new(v124, 1),
                                NumberSequenceKeypoint.new(1, 1)
                            })
                        end
                    else
                        return
                    end
                else
                    return
                end
            end)
            local v_u_125 = nil
            task.spawn(function()
                -- upvalues: (ref) v_u_23, (ref) v_u_125
                v_u_125 = v_u_23.PlayerGui.MainUI:WaitForChild("AbilityContainer"):WaitForChild("Axe")
            end)
            p_u_84.NetworkConnections.JaneDoeResonanceUpdate = { "JaneDoeResonanceUpdate", "REMOTE_EVENT" }
            v_u_14:SetConnection("JaneDoeResonanceUpdate", "REMOTE_EVENT", function(p126, p127)
                -- upvalues: (ref) v_u_125, (copy) p_u_84
                if v_u_125 then
                    local v_u_128 = p_u_84.Behavior.Abilities.Axe
                    if v_u_128 then
                        local function v_u_129()
                            -- upvalues: (copy) v_u_128, (ref) v_u_125, (ref) p_u_84
                            v_u_128.CurrentRecharge = 0
                            v_u_128.ChargeDuration = 0
                            if v_u_125 then
                                v_u_125.Charges.Text = ""
                                v_u_125.Charges.TextColor3 = Color3.new(1, 1, 1)
                            end
                            if p_u_84._ResonanceFlashConnection then
                                p_u_84._ResonanceFlashConnection:Disconnect()
                                p_u_84._ResonanceFlashConnection = nil
                            end
                            if p_u_84._ResonanceExpireThread then
                                task.cancel(p_u_84._ResonanceExpireThread)
                                p_u_84._ResonanceExpireThread = nil
                            end
                        end
                        if p126 <= 0 or p127 <= 0 then
                            v_u_129()
                        else
                            v_u_128.CurrentRecharge = 0
                            v_u_128.ChargeDuration = p127
                            v_u_125.Charges.Text = ("Lv. %*"):format(p126)
                            if p_u_84._ResonanceExpireThread then
                                task.cancel(p_u_84._ResonanceExpireThread)
                            end
                            p_u_84._ResonanceExpireThread = task.delay(p127, function()
                                -- upvalues: (ref) p_u_84, (copy) v_u_129
                                p_u_84._ResonanceExpireThread = nil
                                v_u_129()
                            end)
                            if p_u_84._ResonanceFlashConnection then
                                p_u_84._ResonanceFlashConnection:Disconnect()
                                p_u_84._ResonanceFlashConnection = nil
                            end
                            local v_u_130 = Color3.fromRGB(130, 220, 255)
                            local v_u_131 = Color3.new(1, 1, 1)
                            v_u_125.Charges.TextColor3 = v_u_130
                            local v_u_132 = os.clock()
                            p_u_84._ResonanceFlashConnection = game:GetService("RunService").RenderStepped:Connect(function()
                                -- upvalues: (copy) v_u_132, (ref) v_u_125, (copy) v_u_130, (copy) v_u_131, (ref) p_u_84
                                local v133 = (os.clock() - v_u_132) / 1.5
                                local v134 = math.clamp(v133, 0, 1)
                                local v135 = v134 * v134 * (3 - v134 * 2)
                                v_u_125.Charges.TextColor3 = v_u_130:Lerp(v_u_131, v135)
                                if v135 >= 1 then
                                    p_u_84._ResonanceFlashConnection:Disconnect()
                                    p_u_84._ResonanceFlashConnection = nil
                                end
                            end)
                        end
                    else
                        return
                    end
                else
                    return
                end
            end)
            p_u_84.NetworkConnections.JaneDoeResonanceCooldown = { "JaneDoeResonanceCooldown", "REMOTE_EVENT" }
            v_u_14:SetConnection("JaneDoeResonanceCooldown", "REMOTE_EVENT", function(p136)
                -- upvalues: (copy) p_u_84
                local v_u_137 = p_u_84.Behavior.Abilities.Axe
                if v_u_137 then
                    v_u_137._ResonanceOnCooldown = true
                    if p_u_84._ResonanceCDThread then
                        task.cancel(p_u_84._ResonanceCDThread)
                    end
                    p_u_84._ResonanceCDThread = task.delay(p136, function()
                        -- upvalues: (copy) v_u_137, (ref) p_u_84
                        v_u_137._ResonanceOnCooldown = false
                        p_u_84._ResonanceCDThread = nil
                    end)
                end
            end)
            p_u_84.ConnectionDictionary.Footsteps = v_u_3.Heartbeat:Connect(function(p138)
                -- upvalues: (copy) p_u_84, (ref) v_u_9, (ref) v_u_17, (ref) v_u_4, (ref) v_u_68, (ref) v_u_6
                local v_u_139 = p_u_84.Config.Follower
                local v140 = game.Players.LocalPlayer.Character
                if v140 then
                    v140:FindFirstChild("Humanoid")
                end
                if v140 and v140.Parent then
                    local _ = v140.Parent.Name
                end
                for _, v141 in ipairs(workspace.Players.Killers:GetChildren()) do
                    if not p_u_84.State.TrackedFootsteps[v141] then
                        local v142 = v141.PrimaryPart
                        local v143 = v141:FindFirstChild("Humanoid")
                        if v142 and (v143 and v143.Health > 0) then
                            local v144 = game.Players:GetPlayerFromCharacter(v141)
                            if v144 then
                                local _ = v_u_9.CurrentActors[v144]
                            end
                            p_u_84.State.TrackedFootsteps[v141] = {
                                ["LastFootstepPosition"] = v142.Position,
                                ["FootstepColor"] = Color3.new(1, 0, 0.0156863),
                                ["IsLeft"] = true
                            }
                        end
                    end
                end
                for v145, v146 in pairs(p_u_84.State.TrackedFootsteps) do
                    if v145 and (v145.Parent and (v145:FindFirstChild("Humanoid") and (v145.Humanoid.Health > 0 and v145.PrimaryPart))) then
                        local v147 = v145.PrimaryPart
                        if (v147.Position - v146.LastFootstepPosition).Magnitude >= v_u_139.FootstepDistance then
                            local v148 = workspace:Raycast(v147.Position, Vector3.new(0, -5, 0), v_u_17)
                            if v148 and v148.Instance then
                                local v149 = v147.CFrame.RightVector * (v146.IsLeft and -0.6 or 0.6)
                                local v_u_150 = v_u_139.FootstepTemplate:Clone()
                                v_u_150.Name = "Footstep"
                                v_u_150.Parent = workspace.Map.Ingame
                                v_u_150.CFrame = CFrame.lookAt(v148.Position, v148.Position + v148.Normal, v147.CFrame.LookVector) * (v_u_139.FootprintOffset or CFrame.Angles(-1.5707963267948966, 0, 0)) + v149
                                v_u_150.Color = v146.FootstepColor
                                local v_u_151 = v_u_139.FootstepLifetime / v_u_139.FootstepFadeSpeed / 2
                                local v152 = v_u_4:Create(v_u_150, TweenInfo.new(v_u_151, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    ["Color"] = Color3.fromRGB(255, 200, 0),
                                    ["Transparency"] = v_u_139.FootstepMaxTransparency * 0.4
                                })
                                v152.Completed:Connect(function()
                                    -- upvalues: (copy) v_u_150, (ref) v_u_4, (copy) v_u_151, (copy) v_u_139
                                    if v_u_150.Parent then
                                        v_u_4:Create(v_u_150, TweenInfo.new(v_u_151, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                            ["Color"] = Color3.fromRGB(90, 90, 95),
                                            ["Transparency"] = v_u_139.FootstepMaxTransparency
                                        }):Play()
                                    end
                                end)
                                v152:Play()
                                v_u_68("cl_DetailFootstep", "JaneDoe/Heartbeat", p_u_84, v_u_150, v146.FootstepColor)
                                p_u_84.State.Footsteps[v_u_150] = os.clock()
                                v_u_6:AddItem(v_u_150, v_u_139.FootstepDisappearLifetime)
                            end
                            v146.IsLeft = not v146.IsLeft
                            v146.LastFootstepPosition = v145.PrimaryPart.Position
                        end
                    else
                        v146[v145] = nil
                    end
                end
                local v153 = false
                for v154, v155 in pairs(p_u_84.State.Footsteps) do
                    if v154 and (v154.Parent and os.clock() - v155 <= v_u_139.FootstepLifetime) then
                        if (p_u_84.Rig.PrimaryPart.Position - v154.Position).Magnitude < 5 then
                            v153 = true
                            break
                        end
                    else
                        p_u_84.State.Footsteps[v154] = nil
                    end
                end
                local v156 = p_u_84.Cache.FootstepSpeed.Value + (v153 and p138 and p138 or -p138 * v_u_139.FootstepDecay) * v_u_139.FootstepAccel
                local v157 = v_u_139.FootstepSpeed
                local v158 = math.clamp(v156, 1, v157)
                p_u_84.Cache.FootstepSpeed.Value = v158
                p_u_84.Cache.FootstepFOV.Value = v158
            end)
        end
    end
end
function v1.Destroyed(_, p159)
    -- upvalues: (copy) v_u_21, (copy) v_u_22, (copy) v_u_14
    p159.Maid:Destroy()
    local v160 = ("%* | Destroyed Maid!"):format(v_u_21 and "SERVER" or "CLIENT")
    if v_u_22 then
        warn((("[Jane Doe]: %*"):format(v160)))
    end
    for v161, v162 in p159.ConnectionDictionary do
        local v163 = ("%* | Disconnected connection: %*"):format(v_u_21 and "SERVER" or "CLIENT", v162)
        if v_u_22 then
            warn((("[Jane Doe]: %*"):format(v163)))
        end
        v162:Disconnect()
        p159.ConnectionDictionary[v161] = nil
    end
    for v164, v165 in p159.NetworkConnections do
        local v166 = ("%* | Disconnected network connection: %*/%*"):format(v_u_21 and "SERVER" or "CLIENT", v165[2], v165[1])
        if v_u_22 then
            warn((("[Jane Doe]: %*"):format(v166)))
        end
        v_u_14:RemoveConnection(v165[1], v165[2])
        p159.NetworkConnections[v164] = nil
    end
    if not v_u_21 then
    end
end
if v_u_21 then
    function v1.sv_OnCrystalImpact(_, p_u_167, p_u_168, p169, p_u_170)
        -- upvalues: (copy) v_u_11, (copy) v_u_10, (copy) v_u_14, (copy) v_u_13, (copy) v_u_15, (copy) v_u_78, (copy) v_u_9, (copy) v_u_73, (copy) v_u_6, (copy) v_u_68
        local v_u_171 = p_u_167.Config.Crystal
        local v_u_172 = { 0, 0 }
        local v_u_173 = 0
        local v_u_174 = false
        v_u_11:CreateHitbox(p_u_167.Player, {
            ["Size"] = Vector3.new(1, 1, 1) * p169 * 2,
            ["Damage"] = function(p175)
                -- upvalues: (copy) v_u_171
                local v176 = p175.Parent
                return tostring(v176) == "Survivors" and 0 or v_u_171.Damage
            end,
            ["Shape"] = Enum.PartType.Ball,
            ["Time"] = 0.01,
            ["HitMultiple"] = true,
            ["CFrame"] = CFrame.new(p_u_168),
            ["FriendlyFire"] = true,
            ["OnlyHitPlayers"] = true,
            ["Connections"] = {
                ["Hit"] = function(p177)
                    -- upvalues: (ref) v_u_10, (copy) p_u_167, (copy) v_u_171, (ref) v_u_14, (ref) v_u_172, (ref) v_u_173, (ref) v_u_174, (copy) p_u_168, (ref) v_u_13, (copy) p_u_170, (ref) v_u_15, (ref) v_u_78, (ref) v_u_9, (ref) v_u_73, (ref) v_u_6
                    local v178 = p177.Parent
                    if tostring(v178) == "Killers" then
                        if p177:GetAttribute("StunnedDisabled") then
                            v_u_10:RevealPlayerAuraTo(p177, p_u_167.Rig, v_u_171.SelfHighlightTime)
                            return
                        end
                        local v179 = os.clock()
                        if v179 - (p_u_167.State.ResonanceCooldowns[p177] or 0) < 10 then
                            return
                        end
                        p_u_167.State.ResonanceCooldowns[p177] = v179
                        v_u_14:FireAllClientConnection("JaneDoeResonanceCooldown", "REMOTE_EVENT", 10)
                        v_u_172 = { v_u_172[1] + 1, v_u_172[2] }
                        local v180 = v_u_173
                        local v181 = string.format
                        local v182 = v_u_171.HitKillerRecharge / v_u_172[1]
                        v_u_173 = v180 + tonumber(v181("%.1f", v182))
                        v_u_174 = true
                        local v183 = (p_u_167.Rig.PrimaryPart.Position - p_u_168).Magnitude
                        local v184 = v_u_171.StatusMaxDuration
                        local v185 = v_u_13:PlayerHasStatus(p177, "Resonance")
                        local v186
                        if v185 then
                            local v187 = v185.TimeRequired - v185.TimePast
                            local v188 = v185.Level + 1
                            local v189 = v_u_171.StatusMaxLevel
                            v186 = math.clamp(v188, 1, v189)
                            local v190 = v187 + v_u_171.StatusAddDuration
                            local v191 = v_u_171.StatusAddDuration
                            local v192 = v_u_171.StatusMaxDuration
                            v184 = math.clamp(v190, v191, v192)
                        else
                            v186 = 1
                        end
                        if p_u_170 and v183 >= 110 then
                            local v193 = v186 + 1
                            local v194 = v_u_171.StatusMaxLevel
                            v186 = math.clamp(v193, 1, v194)
                            v_u_15:IncrementAchievementProgress(p_u_167.Player, "JaneDoeFootball")
                        end
                        v_u_13:ApplyStatus(p177, "Resonance", {
                            ["Level"] = v186,
                            ["Duration"] = v184,
                            ["Applier"] = p_u_167.Player
                        })
                        v_u_78(p_u_167, "CrystalNotif", {
                            ["Parent"] = p177.PrimaryPart
                        })
                        v_u_14:FireAllClientConnection("JaneDoeResonanceUpdate", "REMOTE_EVENT", v186, v184)
                        local v195 = (p_u_167.Rig.PrimaryPart.Position - p_u_168).Magnitude
                        if p_u_170 then
                            if v195 >= 110 then
                                v_u_9:IncrementActorStats(p_u_167.Player, {
                                    ["Action"] = "Applied Resonance from Far Away as Jane Doe",
                                    ["RewardType"] = "DifficultKillerAction"
                                })
                            else
                                v_u_9:IncrementActorStats(p_u_167.Player, {
                                    ["Action"] = "Applied Resonance to Killer as Jane Doe",
                                    ["RewardType"] = "RegularKillerAction"
                                })
                            end
                        else
                            v_u_9:IncrementActorStats(p_u_167.Player, {
                                ["Action"] = "Applied Resonance Indirectly as Jane Doe",
                                ["RewardType"] = "EasyKillerAction"
                            })
                        end
                        v_u_10:RevealPlayerAuraTo(p177, p_u_167.Rig, v_u_171.SelfHighlightTime)
                    else
                        v_u_172 = { v_u_172[1], v_u_172[2] + 1 }
                        if v_u_172[2] == 1 then
                            local v196 = v_u_173
                            local v197 = string.format
                            local v198 = v_u_171.HitSurvivorRecharge / v_u_172[2]
                            v_u_173 = v196 + tonumber(v197("%.1f", v198))
                        end
                        v_u_73(p177, v_u_171.SurvivorBuffs)
                        v_u_10:Heal(p177.Humanoid, v_u_171.SurvivorHeal, p_u_167.Player)
                        v_u_10:RevealPlayerAuraTo(p177, p_u_167.Rig, v_u_171.SelfHighlightTime)
                        for _, v199 in ipairs(workspace.Players.Survivors:GetChildren()) do
                            if v199 ~= p177 then
                                v_u_10:RevealPlayerAuraTo(v199, p177, v_u_171.SurvivorHighlightTime)
                            end
                        end
                    end
                    local v200 = Instance.new("Part")
                    v200.Anchored = true
                    v200.CanCollide = false
                    v200.CanQuery = false
                    v200.CanTouch = false
                    v200.Transparency = 1
                    v200.Size = Vector3.new(1, 1, 1)
                    v200.CFrame = CFrame.new(p_u_168)
                    v200.Name = "ExplosionVFX"
                    v200.Parent = workspace.Map.Ingame
                    local v201 = p_u_167.Config.Crystal.CrystalExplosionVFX:Clone()
                    v201.Parent = v200
                    v_u_10:EmitParticles(v201)
                    v_u_6:AddItem(v200, 1)
                end
            }
        })
        local v202 = v_u_68
        local v203 = v_u_174 and v_u_171.HitKillerRecharge or v_u_171.HitSurvivorRecharge
        local v204 = v_u_173
        v202("sv_RestoreCrystalHP", "crystal", p_u_167, (math.clamp(v204, 0, v203)))
    end
    function v1.sv_SwitchCrystalAppearance(_, p205, p206)
        local v207 = p205.Rig.Crystal.Crystal
        local v208
        if p206 == "Survivor" then
            v208 = Color3.fromRGB(4, 175, 236)
        else
            v208 = Color3.fromRGB(255, 0, 0)
        end
        v207.Color = v208
    end
    function v1.sv_SwitchCrystalMode(_, p209, p210)
        -- upvalues: (copy) v_u_68
        if p210 ~= p209.State.CrystalMode then
            p209.State.CrystalMode = p210
            v_u_68("sv_SwitchCrystalAppearance", "", p209, p210)
        end
    end
    function v1.sv_OnCrystalEquipped(_, p211)
        -- upvalues: (copy) v_u_78
        for _, v212 in p211.Rig.Crystal:GetChildren() do
            if v212:IsA("BasePart") and v212.Name ~= "Root" then
                v212.Transparency = 0
            end
        end
        p211.State.WindupSound = v_u_78(p211, "CrystalWindup")
        p211.Config.Crystal.CrystalChargeVFX:Clone().Parent = p211.Rig.Crystal.PrimaryPart
    end
    function v1.sv_OnCrystalUnequipped(_, p213)
        for _, v214 in p213.Rig.Crystal:GetChildren() do
            if v214:IsA("BasePart") and v214.Name ~= "Root" then
                v214.Transparency = 1
            end
        end
        p213.Rig.Crystal.PrimaryPart:ClearAllChildren()
        if p213.State.WindupSound and p213.State.WindupSound.Parent then
            p213.State.WindupSound:Stop()
            p213.State.WindupSound:Destroy()
            p213.State.WindupSound = nil
        end
    end
    function v1.sv_OnCrystalFire(_, p_u_215, p216)
        -- upvalues: (copy) v_u_68, (copy) v_u_19, (copy) v_u_78, (copy) v_u_14, (copy) v_u_10, (copy) v_u_8, (copy) v_u_5, (copy) v_u_16
        if typeof(p216) == "number" then
            v_u_68("sv_OnCrystalUnequipped", "why is this even here", p_u_215)
            p_u_215:PCallLocal("OnCrystalFire")
            local v217 = p_u_215.Config.Crystal
            local v218 = p_u_215.State.CrystalMode
            p_u_215.State.IsCrystalEquipped = false
            p_u_215.AbilitiesDisabled = true
            v_u_19(v217.Endlag, function()
                -- upvalues: (copy) p_u_215
                p_u_215.AbilitiesDisabled = false
                p_u_215.DisabledAbilities.Axe = nil
            end)
            v_u_78(p_u_215, "CrystalFire")
            p_u_215:SetCooldownOf("Crystal", 16)
            local _ = (p_u_215.Rig.PrimaryPart.CFrame * CFrame.new(0, 0, -20)).Position
            local v219
            if p_u_215.Player:GetAttribute("Device") == "Mobile" then
                local v220 = v_u_14:FireClientConnection(p_u_215.Player, "GetCameraCF", "REMOTE_FUNCTION")
                v219 = p_u_215.Rig.PrimaryPart.CFrame.Position + v220.LookVector + v220.UpVector / 3
            else
                v219 = v_u_10:GetPlayerMousePosition(p_u_215.Player)
            end
            local v221 = CFrame.lookAt(p_u_215.Rig.PrimaryPart.Position, v219) * CFrame.new(0, 0, -500)
            local v222 = p_u_215.Rig.PrimaryPart
            local v223 = v217.MinSpeed
            local v224 = v217.MaxSpeed
            local v225 = math.lerp(v223, v224, p216)
            local v226 = v217.MinSplash
            local v227 = v217.MaxSplash
            local v_u_228 = math.lerp(v226, v227, p216)
            local v229 = v217[("CrystalTemplate%*"):format(v218)]:Clone()
            v229.Name = "CrystalProjectile"
            for _, v230 in v229:GetDescendants() do
                if v230:IsA("BasePart") then
                    v230.Anchored = true
                    v230.CanCollide = false
                    v230.CanQuery = false
                    v230.CanTouch = false
                    if not v230:GetAttribute("IgnoreTransparency") then
                        v230.Transparency = 0
                    end
                end
            end
            local v231 = v222.CFrame
            local v232 = (p_u_215.Rig.Humanoid.HipHeight + v222.Size.Y / 2) / 2
            local v_u_233 = v231 + Vector3.new(0, v232, 0)
            local v234 = (v221.Position - v_u_233.Position).Unit * v225
            v_u_8:Play(p_u_215.Config.Sounds.CrystalAmbience, {
                ["Parent"] = v229.PrimaryPart,
                ["Looped"] = true
            })
            local v235 = {
                ["Size"] = Vector3.new(4, 4, 4),
                ["Damage"] = 0,
                ["Time"] = v217.ProjectileLifetime,
                ["Knockback"] = 0.5,
                ["HitMultiple"] = false,
                ["OnlyHitPlayers"] = true,
                ["Connections"] = {}
            }
            local v236 = math.random(-36, 36)
            local v237 = math.random(-36, 36)
            local v238 = math.random
            local v239 = vector.create(v236, v237, v238(-36, 36))
            local v240 = RaycastParams.new()
            v240.RespectCanCollide = true
            v240.CollisionGroup = "Killers"
            v240.FilterType = Enum.RaycastFilterType.Exclude
            v240.FilterDescendantsInstances = { workspace.Players }
            local v247 = {
                ["Owner"] = p_u_215.Player,
                ["HitboxConfig"] = v235,
                ["Lifetime"] = v217.ProjectileLifetime,
                ["InitialCFrame"] = v_u_233,
                ["InitialVelocity"] = v234,
                ["Gravity"] = -v217.ProjectileArc,
                ["Model"] = v229,
                ["CastParams"] = v240,
                ["Callbacks"] = {
                    ["HitOther"] = function(p241)
                        -- upvalues: (copy) v_u_233, (ref) v_u_78, (copy) p_u_215, (ref) v_u_68, (copy) v_u_228
                        local v242 = p241.PreviousCFrame.Position or v_u_233.Position
                        v_u_78(p_u_215, "CrystalImpact", {
                            ["Position"] = v242
                        })
                        v_u_68("sv_OnCrystalImpact", "JaneDoe/CrystalFire", p_u_215, v242, v_u_228, false)
                        p241:Destroy()
                    end,
                    ["HitHuman"] = function(p243, p244)
                        -- upvalues: (copy) v_u_233, (ref) v_u_10, (ref) v_u_78, (copy) p_u_215, (ref) v_u_68, (copy) v_u_228, (ref) v_u_5
                        local v245 = p243.PreviousCFrame.Position or v_u_233.Position
                        if v_u_10:GetEntityType(p244) then
                            v_u_78(p_u_215, "CrystalImpact", {
                                ["Parent"] = p244.PrimaryPart
                            })
                            v_u_78(p_u_215, "CrystalHitKiller", {
                                ["Parent"] = p244.PrimaryPart
                            })
                            v_u_78(p_u_215, "CrystalNotif", {
                                ["Parent"] = p244.PrimaryPart
                            })
                            v_u_68("sv_OnCrystalImpact", "JaneDoe/CrystalFire", p_u_215, p244.PrimaryPart.Position, v_u_228, true)
                            p243:Destroy()
                        elseif not v_u_5:GetPlayerFromCharacter(p244) then
                            v_u_78(p_u_215, "CrystalImpact", {
                                ["Position"] = v245
                            })
                            v_u_68("sv_OnCrystalImpact", "JaneDoe/CrystalFire", p_u_215, v245, v_u_228, false)
                            p243:Destroy()
                        end
                    end,
                    ["Validate"] = function(_, p246)
                        if p246 then
                            p246 = p246.Instance
                        end
                        return (not p246 or p246.Transparency <= 0.9) and true or false
                    end
                }
            }
            local v248 = {}
            local v249 = {
                ["Rotation"] = {
                    ["rotation"] = v239
                }
            }
            v248.OnHeartbeat = v249
            v247.ClientCallbackData = v248
            v_u_16.new(v247):Launch()
        end
    end
    function v1.sv_ToggleCrystalEnabled(_, p250, p251, p252)
        -- upvalues: (copy) v_u_68
        p250.State.CrystalStoppers[p251] = not p252 and true or nil
        local v253 = 0
        for _, v254 in pairs(p250.State.CrystalStoppers) do
            v253 = v253 + (v254 and 1 or 0)
        end
        local v255 = v253 > 0
        if p250.State.KillerCrystalDisabled ~= v255 then
            v_u_68("sv_SwitchCrystalMode", "JaneDoe/sv_ToggleCrystalEnabled", p250, "Survivor")
            p250.State.KillerCrystalDisabled = v255
        end
    end
    function v1.sv_ToggleAxeVisible(_, p256, p257)
        p256.Rig.Axe.Transparency = p257 and 0 or 1
        p256.Rig.BackAxe.Transparency = p257 and 1 or 0
    end
    function v1.sv_RepairCrystalShield(_, p258, _)
        -- upvalues: (copy) v_u_78
        v_u_78(p258, "ShatterRepair")
        p258:PCallLocal("OnCrystalHPRecharged")
        p258.State.Shattered = false
        p258.Rig:SetAttribute("ShatterpointHP", 5)
    end
    function v1.sv_RestoreCrystalHP(_, p259, p260)
        -- upvalues: (copy) v_u_78
        if p259.State.Shattered then
            return
        elseif p259.Rig:GetAttribute("ShatterpointHP") <= 0 then
            return
        elseif p260 > 0 then
            local v261 = p259.Config.Shatterpoint
            local v262 = p259.Rig:GetAttribute("ShatterpointHP")
            local v263 = v262 + p260
            local v264 = v261.Max
            local v265 = math.clamp(v263, 0, v264)
            if v262 < v265 then
                v_u_78(p259, "ShatterCharge")
            end
            p259.Rig:SetAttribute("ShatterpointHP", v265)
        end
    end
    function v1.sv_DamageCrystalHP(_, p_u_266, p267)
        -- upvalues: (copy) v_u_78, (copy) v_u_19, (copy) v_u_68
        if p_u_266.State.Shattered then
            if (p_u_266.Rig:GetAttribute("ShatterpointHP") or 0) > 0 then
                p_u_266.Rig:SetAttribute("ShatterpointHP", 0)
            end
        else
            local v268 = p_u_266.Config.Shatterpoint
            local v269 = p_u_266.Rig:GetAttribute("ShatterpointHP") - p267
            local v270 = v268.Max
            local v271 = math.clamp(v269, 0, v270)
            v_u_78(p_u_266, "ShatterDamaged" .. (p267 > 6 and "Big" or "Small"))
            if v271 <= 0 then
                v_u_78(p_u_266, "ShatterBroken")
                p_u_266:SetCooldownOf("Shatterpoint", v268.BrokenTime)
                p_u_266:PCallLocal("OnCrystalHPBroken")
                p_u_266.State.Shattered = true
                if p_u_266.ShatterpointThread then
                    task.cancel(p_u_266.ShatterpointThread)
                end
                p_u_266.ShatterpointThread = v_u_19(v268.BrokenTime, function()
                    -- upvalues: (ref) v_u_68, (copy) p_u_266
                    v_u_68("sv_RepairCrystalShield", "lol", p_u_266)
                end)
            end
            p_u_266.Rig:SetAttribute("ShatterpointHP", v271)
        end
    end
elseif v_u_20 then
    function v1.lcl_OnCrystalHPBroken(_, p272)
        p272.State.Shattered = false
    end
    function v1.lcl_OnCrystalHPRecharged(_, p273)
        p273.State.Shattered = true
    end
    function v1.lcl_createCrystalIndicator(_, p274)
        if p274.Instances.CrystalIndicator then
            for _, v275 in p274.Instances.CrystalIndicator do
                v275:Destroy()
            end
            p274.Instances.CrystalIndicator = nil
        end
        local v276 = Instance.new("Attachment")
        local v277 = Instance.new("Attachment")
        local v278 = p274.Config.Crystal.ChargeVFX.Beam:Clone()
        local v279 = p274.Config.Crystal.ChargeVFX.EndPoint:Clone()
        v276.Position = Vector3.new(0, 0, 0)
        v277.Position = Vector3.new(0, 0, 0)
        v278.Attachment0 = v276
        v278.Attachment1 = v277
        v279.CFrame = p274.Rig.Crystal.PrimaryPart.CFrame
        v279.Transparency = 0.85
        v279.Size = Vector3.new(0, 0, 0)
        v276.Parent = p274.Rig.PrimaryPart
        v277.Parent = workspace.Terrain
        v278.Parent = workspace.Map.Ingame
        v279.Parent = workspace.Map.Ingame
        p274.Instances.CrystalIndicator = {}
        p274.Instances.CrystalIndicator.AttachmentStart = v276
        p274.Instances.CrystalIndicator.AttachmentEnd = v277
        p274.Instances.CrystalIndicator.Beam = v278
        p274.Instances.CrystalIndicator.Target = v279
        return p274.Instances.CrystalIndicator
    end
    function v1.destroyCrystalIndicator(_, p280)
        if p280.Instances.CrystalIndicator then
            for _, v281 in p280.Instances.CrystalIndicator do
                v281:Destroy()
            end
            p280.Instances.CrystalIndicator = nil
        end
    end
    function v1.lcl_OnCrystalEquipped(_, _) end
    function v1.lcl_OnCrystalUnequipped(_, p282)
        local v283 = p282.ConnectionDictionary.CrystalIndicator
        if v283 then
            v283:Disconnect()
            p282.ConnectionDictionary.CrystalIndicator = nil
        end
        local v284 = p282.Instances.CrystalIndicator
        if v284 then
            for _, v285 in v284 do
                v285:Destroy()
            end
            p282.Instances.CrystalIndicator = nil
        end
    end
    function v1.lcl_OnCrystalFire(_, p286)
        -- upvalues: (copy) v_u_10, (copy) v_u_68
        local _ = p286.Config.Crystal
        p286.State.IsCrystalEquipped = false
        v_u_10:ToggleLockForAbilityIcon("Axe", "JaneDoeCrystalEquipped", false)
        v_u_68("lcl_OnCrystalUnequipped", "JaneDoe/CrystalEquip", p286)
        p286.Animations.CrystalThrowCharge:Stop()
        p286.Animations.CrystalThrow:Play()
    end
    function v1.lcl_ToggleCrystalEnabled(_, _, p287)
        -- upvalues: (copy) v_u_10
        v_u_10:ToggleLockForAbilityIcon("Crystal", "CrystalDisablerGlobal", not p287)
    end
    function v1.lcl_OnAxeHit(_, _)
        -- upvalues: (copy) v_u_19, (copy) v_u_10
        v_u_19(0.5, function()
            -- upvalues: (ref) v_u_10
            v_u_10:ToggleSprinting("JaneAxe", true)
        end)
    end
    function v1.lcl_OnAxeMiss(_, _)
        -- upvalues: (copy) v_u_19, (copy) v_u_10
        v_u_19(0.5, function()
            -- upvalues: (ref) v_u_10
            v_u_10:ToggleSprinting("JaneAxe", true)
        end)
    end
    function v1.lcl_OnAxeChargeStart(_, _) end
end
local v288 = {}
local v342 = {
    ["Name"] = "Crystal Pitch",
    ["Icon"] = "rbxassetid://78300818529287",
    ["LayoutOrder"] = 1,
    ["KeybindType"] = "AltAbility1",
    ["DeviceToFlavorText"] = {
        ["Mobile"] = "[Hold]",
        ["PC"] = "[Use Twice]",
        ["Console"] = "[Use Twice]"
    },
    ["DeviceToButtonType"] = {
        ["Mobile"] = "Sensitive",
        ["PC"] = "Toggle",
        ["Console"] = "Toggle"
    },
    ["Cooldown"] = 16,
    ["Callback"] = function(p_u_289, p290)
        -- upvalues: (copy) v_u_21, (copy) v_u_68, (copy) v_u_20, (copy) v_u_10, (copy) v_u_18, (copy) v_u_7, (copy) v_u_4, (copy) v_u_14, (copy) v_u_62, (copy) v_u_3, (copy) v_u_6
        local v291
        if v_u_21 then
            v291 = not p_u_289.State.IsCrystalEquipped
        else
            v291 = p290
        end
        local v_u_292 = p_u_289.Config.Crystal
        if v_u_21 then
            if p_u_289.State.IsCrystalEquipped then
                return "Cancelled"
            end
            p_u_289.State.IsCrystalEquipped = v291
            p_u_289:SetCooldownOf("Crystal", 0)
            p_u_289.State.LastCrystalEquipped = os.clock()
            p_u_289.DisabledAbilities.Axe = true
            v_u_68(("sv_OnCrystal%*"):format(v291 and "Equipped" or "Unequipped"), "JaneDoe/sv_CrystalCallback", p_u_289)
            return v291
        end
        if v_u_20 then
            if p290 == "Cancelled" or not v291 then
                return
            end
            p_u_289.State.IsCrystalEquipped = v291
            v_u_10:ToggleLockForAbilityIcon("Axe", "JaneDoeCrystalEquipped", v291)
            v_u_68(("lcl_OnCrystal%*"):format(v291 and "Equipped" or "Unequipped"), "JaneDoe/CrystalEquip", p_u_289)
            if v291 then
                v_u_18(function()
                    -- upvalues: (copy) v_u_292, (ref) v_u_10, (copy) p_u_289, (ref) v_u_68, (ref) v_u_7, (ref) v_u_4, (ref) v_u_14, (ref) v_u_62, (ref) v_u_3, (ref) v_u_6
                    local v_u_293 = workspace.CurrentCamera
                    local v294 = v_u_292.MinChargeTime
                    local v295 = v_u_292.MaxChargeTime
                    local v_u_296 = 0
                    local v297 = 0
                    local v298 = v294 / v295
                    local v299 = false
                    local v300 = os.clock()
                    local v_u_301 = v_u_10:CreateSpeedMultiplier(p_u_289.Rig, 1, "JDCrystalCharging")
                    local v_u_302 = v_u_10:CreateFOVMultiplier(p_u_289.Rig, 1, "JDCrystalChargeFOV")
                    local v303 = v_u_68("lcl_createCrystalIndicator", "CrystalPitch", p_u_289)
                    local v304 = v_u_7.new()
                    v304.FadeInTime = 2
                    v304.Frequency = 0.15
                    v304.Amplitude = 0.2
                    v304.Sustain = true
                    v304.PositionInfluence = Vector3.new(0.05, 0.05, 0.05)
                    v304.RotationInfluence = Vector3.new(0.1, 0.1, 0.1)
                    p_u_289.Maid:GiveTask(v304)
                    v304:Start()
                    p_u_289.Animations.CrystalThrowCharge:Play()
                    local v305 = v_u_292.ChargeUI:Clone()
                    local v306 = v305.Bar
                    local v307 = v306.Percent
                    v305.Parent = p_u_289.Player.PlayerGui.TemporaryUI
                    local v_u_308 = v_u_293.CFrame
                    v304:BindToRenderStep(v_u_7.NextRenderName(), Enum.RenderPriority.Camera.Value, function(p309, p310, _)
                        -- upvalues: (ref) v_u_308, (copy) v_u_293, (ref) v_u_296
                        v_u_308 = v_u_293.CFrame
                        local v311 = v_u_296
                        local v312 = math.min(v311, 0.75)
                        local v313 = v_u_293
                        v313.CFrame = v313.CFrame * (CFrame.new(p309) * CFrame.Angles(p310.X * v312, p310.Y * v312, p310.Z * v312))
                    end)
                    local v314 = v_u_296
                    local v315 = v_u_308
                    while p_u_289 and (p_u_289.State and p_u_289.State.IsCrystalEquipped) do
                        if os.clock() - v300 > v_u_292.ChannelTime then
                            v_u_296 = v314 + v297
                            if not v299 then
                                v_u_4:Create(v_u_301, TweenInfo.new(0.3), {
                                    ["Value"] = v_u_292.ChargeSpeedMult
                                }):Play()
                                v299 = true
                            end
                            local v316 = v_u_296 / v295
                            local v317 = math.clamp(v316, 0, 1)
                            local v318 = v317 * 100
                            v307.Text = ("%*%%"):format((math.floor(v318)))
                            v306.ImageColor3 = Color3.new(1, 0, 0):Lerp(Color3.new(0, 1, 0), v317)
                            v_u_302.Value = 1 - v317 * 0.04
                            local v319 = p_u_289.HeldAbilities
                            if v319 then
                                v319 = p_u_289.HeldAbilities.Crystal
                            end
                            if v317 >= 1 and not p_u_289.State.CrystalFullChargeTime then
                                p_u_289.State.CrystalFullChargeTime = os.clock()
                            end
                            local v320 = p_u_289.State.CrystalFullChargeTime and os.clock() - p_u_289.State.CrystalFullChargeTime or 0
                            local v321 = v294 < v_u_296 and not v319
                            if not v321 then
                                if v317 >= 1 then
                                    v321 = p_u_289.Config.Crystal.MaximumHoldTime <= v320
                                else
                                    v321 = false
                                end
                            end
                            local v322 = v_u_296 / v295
                            local v323 = v294 / v295
                            v298 = math.clamp(v322, v323, 1)
                            if v321 then
                                v305:Destroy()
                                v_u_10:CreateSpeedMultiplier(p_u_289.Rig, v_u_292.ChargeSpeedMult, "JDCrystalCharging", 1.5, true)
                                v_u_14:FireServerConnection(("%*CrystalInput"):format(p_u_289.Player.Name), "REMOTE_EVENT", v298)
                                p_u_289.State.CrystalFullChargeTime = nil
                                break
                            end
                            v314 = v_u_296
                        end
                        local _ = (p_u_289.Rig.PrimaryPart.CFrame * CFrame.new(0, 0, -20)).Position
                        local v324
                        if p_u_289.Player:GetAttribute("Device") == "Mobile" then
                            v324 = p_u_289.Rig.PrimaryPart.CFrame.Position + v_u_293.CFrame.LookVector + v_u_293.CFrame.UpVector / 3
                        else
                            v324 = v_u_10:GetPlayerMousePosition(p_u_289.Player)
                        end
                        local v325 = CFrame.lookAt(p_u_289.Rig.PrimaryPart.Position, v324) * CFrame.new(0, 0, -500)
                        local v326 = p_u_289.Rig.PrimaryPart
                        local v327 = v_u_292.MinSpeed
                        local v328 = v_u_292.MaxSpeed
                        local v329 = math.lerp(v327, v328, v298)
                        local v330 = v326.CFrame
                        local v331 = (p_u_289.Rig.Humanoid.HipHeight + v326.Size.Y / 2) / 2
                        local v332 = v330 + Vector3.new(0, v331, 0)
                        local v333 = (v325.Position - v332.Position).Unit * v329
                        local v334 = v_u_292.ProjectileArc
                        local v335 = RaycastParams.new()
                        v335.RespectCanCollide = true
                        v335.CollisionGroup = "Killers"
                        v335.FilterType = Enum.RaycastFilterType.Exclude
                        v335.FilterDescendantsInstances = workspace.Players:GetDescendants()
                        local _, v336, v337, v338, v339 = v_u_62(Vector3.new(0, 1, 0) * -v334, v333, v332.Position, v335)
                        if v303 and (v303.AttachmentStart and (v303.AttachmentEnd and v303.Beam)) then
                            v303.Beam.CurveSize0 = v336
                            v303.Beam.CurveSize1 = v337
                            v303.AttachmentStart.CFrame = v303.AttachmentStart.Parent.CFrame:inverse() * v338
                            v303.AttachmentEnd.CFrame = v303.AttachmentEnd.Parent.CFrame:inverse() * v339
                            v303.Target:PivotTo(v339)
                        end
                        v297 = v_u_3.Heartbeat:Wait()
                        v_u_293.CFrame = v315
                    end
                    task.delay(0.5, function()
                        -- upvalues: (copy) v_u_301, (ref) v_u_4, (ref) v_u_6
                        if v_u_301 then
                            v_u_4:Create(v_u_301, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                                ["Value"] = 1
                            }):Play()
                            v_u_6:AddItem(v_u_301, 0.5)
                        end
                    end)
                    v_u_68("lcl_destroyCrystalIndicator", "CrystalPitch", p_u_289)
                    for _, v340 in p_u_289.Rig.PrimaryPart:GetChildren() do
                        if v340:IsA("Sound") and v340.Name == "CrystalWindup" then
                            v340:Stop()
                            v340:Destroy()
                        end
                    end
                    if typeof(v305) == "Instance" and v305.Parent then
                        v305:Destroy()
                    end
                    if v304 then
                        v304:Destroy()
                        v_u_293.CFrame = v315
                    end
                    v_u_4:Create(v_u_302, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        ["Value"] = 1
                    }):Play()
                    task.delay(0.25, function()
                        -- upvalues: (copy) v_u_302
                        if v_u_302 and v_u_302.Parent then
                            v_u_302:Destroy()
                        end
                    end)
                    if v298 > 0.75 then
                        task.delay(0.75, function()
                            -- upvalues: (ref) v_u_10, (ref) p_u_289, (ref) v_u_4
                            local v_u_341 = v_u_10:CreateFOVMultiplier(p_u_289.Rig, 1, "JDCrystalThrowBump")
                            v_u_4:Create(v_u_341, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                ["Value"] = 1.03
                            }):Play()
                            task.delay(0.08, function()
                                -- upvalues: (ref) v_u_4, (copy) v_u_341
                                v_u_4:Create(v_u_341, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    ["Value"] = 1
                                }):Play()
                                task.delay(0.22, function()
                                    -- upvalues: (ref) v_u_341
                                    if v_u_341 and v_u_341.Parent then
                                        v_u_341:Destroy()
                                    end
                                end)
                            end)
                        end)
                    end
                    v_u_68("lcl_OnCrystalUnequipped", "JaneDoe/CrystalEquip", p_u_289)
                end)
            end
        end
    end
}
v288.Crystal = v342
v288.Axe = {
    ["Name"] = "Hatchet",
    ["Icon"] = "rbxassetid://132860556350463",
    ["LayoutOrder"] = 2,
    ["KeybindType"] = "AltAbility2",
    ["Cooldown"] = 35,
    ["CurrentRecharge"] = 0,
    ["ChargeDuration"] = 0,
    ["RechargeInverted"] = true,
    ["Callback"] = function(p_u_343, _)
        -- upvalues: (copy) v_u_21, (copy) v_u_78, (copy) v_u_68, (copy) v_u_13, (copy) v_u_10, (copy) v_u_19, (copy) v_u_4, (copy) v_u_6, (copy) v_u_11, (copy) v_u_83, (copy) v_u_15, (copy) v_u_14, (copy) v_u_9, (copy) v_u_73, (copy) v_u_20
        local v_u_344 = p_u_343.Config.Axe
        if v_u_21 then
            p_u_343.AbilitiesDisabled = true
            v_u_78(p_u_343, "Draw")
            task.delay(0.4, function()
                -- upvalues: (ref) v_u_78, (copy) p_u_343
                v_u_78(p_u_343, "Swing")
            end)
            v_u_68("sv_ToggleAxeVisible", "JaneDoe/Axe", p_u_343, true)
            v_u_13:ApplyStatus(p_u_343.Rig, "Resistance", {
                ["Duration"] = v_u_344.Windup,
                ["Level"] = 1
            })
            v_u_10:CreateSpeedMultiplier(p_u_343.Rig, v_u_344.WindupSpeed, "jdaw", v_u_344.Windup)
            v_u_19(v_u_344.Windup, function()
                -- upvalues: (copy) p_u_343, (ref) v_u_10, (copy) v_u_344, (ref) v_u_4, (ref) v_u_6, (ref) v_u_11, (ref) v_u_13, (ref) v_u_78, (ref) v_u_83, (ref) v_u_15, (ref) v_u_14, (ref) v_u_9, (ref) v_u_73, (ref) v_u_68, (ref) v_u_19
                p_u_343:PCallLocal("OnAxeChargeStart")
                local v_u_345 = false
                local v_u_346 = v_u_10:ApplyVelocity(p_u_343.Rig.PrimaryPart, v_u_344.DashSpeed)
                v_u_4:Create(v_u_346, TweenInfo.new(v_u_344.DashLength), {
                    ["LineVelocity"] = v_u_346.LineVelocity / 3
                }):Play()
                v_u_6:AddItem(v_u_346, v_u_344.DashLength)
                local v347 = v_u_11
                local v348 = p_u_343.Player
                local v358 = {
                    ["Size"] = Vector3.new(5, 7, 5),
                    ["CFrameOffset"] = CFrame.new(0, 0, -2.5),
                    ["Damage"] = function(p349)
                        -- upvalues: (ref) v_u_344
                        if p349.Name == "JohnDoe" then
                            return v_u_344.DamageWife
                        else
                            return v_u_344.Damage
                        end
                    end,
                    ["Time"] = v_u_344.DashLength,
                    ["Knockback"] = 0,
                    ["HitMultiple"] = false,
                    ["Connections"] = {
                        ["Hit"] = function(p350)
                            -- upvalues: (ref) v_u_13, (ref) v_u_78, (ref) p_u_343, (copy) v_u_346, (ref) v_u_345, (ref) v_u_83, (ref) v_u_344, (ref) v_u_15, (ref) v_u_14, (ref) v_u_9, (ref) v_u_73, (ref) v_u_68, (ref) v_u_10, (ref) v_u_19
                            local v351 = v_u_13:PlayerHasStatus(p350, "Resonance")
                            v_u_78(p_u_343, v351 and "ResonanceHit" or "DefaultHit")
                            p_u_343:PCallLocal("OnAxeHit")
                            v_u_346:Destroy()
                            v_u_345 = true
                            local v352 = 0
                            if v351 and not p350:GetAttribute("StunnedDisabled") then
                                local v353 = v351.Data.StunDurations[v351.Level]
                                local v354 = v_u_83(p_u_343) - 1
                                local v355 = v353 - v354 * v_u_344.StunStackPenalty
                                if v354 >= 1 then
                                    v355 = v355 * v_u_344.StaticStunPenalty
                                end
                                v352 = v351.Level
                                if v352 == 3 then
                                    v_u_15:IncrementAchievementProgress(p_u_343.Player, "JaneDoeSuper3")
                                end
                                local v356 = { "ResonanceStun1", "ResonanceStun2", "ResonanceStun3" }
                                if v356[v352] then
                                    v_u_78(p_u_343, v356[v352], {
                                        ["Parent"] = p350.PrimaryPart
                                    })
                                end
                                v_u_13:ApplyStatus(p350, "Stunned", {
                                    ["Duration"] = v355
                                })
                                v_u_13:RemoveStatus(p350, "Resonance")
                                v_u_14:FireAllClientConnection("JaneDoeResonanceUpdate", "REMOTE_EVENT", 0, 0)
                                v_u_9:IncrementActorStats(p_u_343.Player, {
                                    ["Action"] = "Hit Killer with Resonance as Jane Doe",
                                    ["RewardType"] = "RegularKillerAction"
                                })
                            else
                                v_u_73(p350, v_u_344.NoResonanceStatuses)
                                v_u_9:IncrementActorStats(p_u_343.Player, {
                                    ["Action"] = "Hit Killer with Hatchet as Jane Doe",
                                    ["RewardType"] = "EasyKillerAction"
                                })
                            end
                            local v357 = v_u_344.HitRechargeLevels[v352 + 1]
                            v_u_68("sv_RestoreCrystalHP", "axe", p_u_343, v357 - v357 * 0.08 * (v_u_83(p_u_343) - 1))
                            v_u_10:CreateSpeedMultiplier(p_u_343.Rig, v_u_344.EndlagSlowness, "JDEndlagAxe", v_u_344.EndlagHit, true)
                            v_u_19(v_u_344.EndlagHit, function()
                                -- upvalues: (ref) p_u_343
                                p_u_343.AbilitiesDisabled = false
                            end)
                        end,
                        ["Ended"] = function()
                            -- upvalues: (ref) v_u_19, (ref) v_u_68, (ref) p_u_343, (ref) v_u_345, (ref) v_u_10, (ref) v_u_344
                            v_u_19(0.3, function()
                                -- upvalues: (ref) v_u_68, (ref) p_u_343
                                v_u_68("sv_ToggleAxeVisible", "JaneDoe/Axe", p_u_343, false)
                            end)
                            if not v_u_345 then
                                p_u_343:PCallLocal("OnAxeMiss")
                                v_u_10:CreateSpeedMultiplier(p_u_343.Rig, v_u_344.EndlagSlowness, "JDEndlagAxe", v_u_344.EndlagMiss, true)
                                v_u_19(v_u_344.EndlagMiss, function()
                                    -- upvalues: (ref) p_u_343
                                    p_u_343.AbilitiesDisabled = false
                                end)
                            end
                        end
                    }
                }
                v347:CreateHitbox(v348, v358)
            end)
        elseif v_u_20 then
            p_u_343.Animations.Axe:Play()
            v_u_10:ToggleSprinting("JaneAxe", false)
        end
    end
}
v1.Abilities = v288
return v1
