return function(v0, v1) --[[ Line: 1 ]]
    local l_Torso_0 = v0:WaitForChild("Torso");
    local v3 = l_Torso_0:WaitForChild("Right Shoulder");
    local v4 = l_Torso_0:WaitForChild("Left Shoulder");
    local v5 = l_Torso_0:WaitForChild("Right Hip");
    local v6 = l_Torso_0:WaitForChild("Left Hip");
    local _ = l_Torso_0:WaitForChild("Neck");
    local l_NPC_0 = v0:WaitForChild("NPC");
    local v9 = "Standing";
    local v10 = "";
    local v11 = nil;
    local v12 = nil;
    local v13 = nil;
    local v14 = 1;
    local v15 = {};
    local v16 = {
        idle = {
            {
                id = "http://www.roblox.com/asset/?id=180435571", 
                weight = 9
            }, 
            {
                id = "http://www.roblox.com/asset/?id=180435792", 
                weight = 1
            }
        }, 
        walk = {
            {
                id = "http://www.roblox.com/asset/?id=180426354", 
                weight = 10
            }
        }, 
        run = {
            {
                id = "run.xml", 
                weight = 10
            }
        }, 
        jump = {
            {
                id = "http://www.roblox.com/asset/?id=125750702", 
                weight = 10
            }
        }, 
        fall = {
            {
                id = "http://www.roblox.com/asset/?id=180436148", 
                weight = 10
            }
        }, 
        climb = {
            {
                id = "http://www.roblox.com/asset/?id=180436334", 
                weight = 10
            }
        }, 
        sit = {
            {
                id = "http://www.roblox.com/asset/?id=178130996", 
                weight = 10
            }
        }, 
        toolnone = {
            {
                id = "http://www.roblox.com/asset/?id=182393478", 
                weight = 10
            }
        }, 
        toolslash = {
            {
                id = "http://www.roblox.com/asset/?id=129967390", 
                weight = 10
            }
        }, 
        toollunge = {
            {
                id = "http://www.roblox.com/asset/?id=129967478", 
                weight = 10
            }
        }, 
        wave = {
            {
                id = "http://www.roblox.com/asset/?id=128777973", 
                weight = 10
            }
        }, 
        point = {
            {
                id = "http://www.roblox.com/asset/?id=128853357", 
                weight = 10
            }
        }, 
        dance1 = {
            {
                id = "http://www.roblox.com/asset/?id=182435998", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=182491037", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=182491065", 
                weight = 10
            }
        }, 
        dance2 = {
            {
                id = "http://www.roblox.com/asset/?id=182436842", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=182491248", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=182491277", 
                weight = 10
            }
        }, 
        dance3 = {
            {
                id = "http://www.roblox.com/asset/?id=182436935", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=182491368", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=182491423", 
                weight = 10
            }
        }, 
        laugh = {
            {
                id = "http://www.roblox.com/asset/?id=129423131", 
                weight = 10
            }
        }, 
        cheer = {
            {
                id = "http://www.roblox.com/asset/?id=129423030", 
                weight = 10
            }
        }
    };
    local v17 = {
        "dance1", 
        "dance2", 
        "dance3"
    };
    local v18 = {
        wave = false, 
        point = false, 
        dance1 = true, 
        dance2 = true, 
        dance3 = true, 
        laugh = false, 
        cheer = false
    };
    local function v19(v20, v21) --[[ Line: 83 ]] --[[ Name: configureAnimationSet ]]
        -- upvalues: v15 (copy), v1 (copy), v19 (copy)
        if v15[v20] ~= nil then
            for _, v23 in pairs(v15[v20].connections) do
                v23:disconnect();
            end;
        end;
        v15[v20] = {};
        v15[v20].count = 0;
        v15[v20].totalWeight = 0;
        v15[v20].connections = {};
        local l_v1_FirstChild_0 = v1:FindFirstChild(v20);
        if l_v1_FirstChild_0 ~= nil then
            table.insert(v15[v20].connections, l_v1_FirstChild_0.ChildAdded:connect(function(_) --[[ Line: 98 ]]
                -- upvalues: v19 (ref), v20 (copy), v21 (copy)
                v19(v20, v21);
            end));
            table.insert(v15[v20].connections, l_v1_FirstChild_0.ChildRemoved:connect(function(_) --[[ Line: 99 ]]
                -- upvalues: v19 (ref), v20 (copy), v21 (copy)
                v19(v20, v21);
            end));
            local v27 = 1;
            for _, v29 in pairs(l_v1_FirstChild_0:GetChildren()) do
                if v29:IsA("Animation") then
                    table.insert(v15[v20].connections, v29.Changed:connect(function(_) --[[ Line: 103 ]]
                        -- upvalues: v19 (ref), v20 (copy), v21 (copy)
                        v19(v20, v21);
                    end));
                    v15[v20][v27] = {};
                    v15[v20][v27].anim = v29;
                    local l_Weight_0 = v29:FindFirstChild("Weight");
                    if l_Weight_0 == nil then
                        v15[v20][v27].weight = 1;
                    else
                        v15[v20][v27].weight = l_Weight_0.Value;
                    end;
                    v15[v20].count = v15[v20].count + 1;
                    v15[v20].totalWeight = v15[v20].totalWeight + v15[v20][v27].weight;
                    v27 = v27 + 1;
                end;
            end;
        end;
        if v15[v20].count <= 0 then
            for v32, v33 in pairs(v21) do
                v15[v20][v32] = {};
                v15[v20][v32].anim = Instance.new("Animation");
                v15[v20][v32].anim.Name = v20;
                v15[v20][v32].anim.AnimationId = v33.id;
                v15[v20][v32].weight = v33.weight;
                v15[v20].count = v15[v20].count + 1;
                v15[v20].totalWeight = v15[v20].totalWeight + v33.weight;
            end;
        end;
    end;
    local function v36(v34) --[[ Line: 136 ]] --[[ Name: scriptChildModified ]]
        -- upvalues: v16 (copy), v19 (copy)
        local v35 = v16[v34.Name];
        if v35 ~= nil then
            v19(v34.Name, v35);
        end;
    end;
    v1.ChildAdded:connect(v36);
    v1.ChildRemoved:connect(v36);
    for v37, v38 in pairs(v16) do
        v19(v37, v38);
    end;
    local v39 = "None";
    local v40 = 0;
    local v41 = 0;
    local function _() --[[ Line: 166 ]] --[[ Name: stopAllAnimations ]]
        -- upvalues: v10 (ref), v18 (copy), v11 (ref), v13 (ref), v12 (ref)
        local l_v10_0 = v10;
        if v18[l_v10_0] ~= nil and v18[l_v10_0] == false then
            l_v10_0 = "idle";
        end;
        v10 = "";
        v11 = nil;
        if v13 ~= nil then
            v13:disconnect();
        end;
        if v12 ~= nil then
            v12:Stop();
            v12:Destroy();
            v12 = nil;
        end;
        return l_v10_0;
    end;
    local function _(v44) --[[ Line: 188 ]] --[[ Name: setAnimationSpeed ]]
        -- upvalues: v14 (ref), v12 (ref)
        if v44 ~= v14 then
            v14 = v44;
            v12:AdjustSpeed(v14);
        end;
    end;
    local v46 = nil;
    local function v50(v47) --[[ Line: 196 ]] --[[ Name: keyFrameReachedFunc ]]
        -- upvalues: v10 (ref), v18 (copy), v14 (ref), v46 (ref), l_NPC_0 (copy), v12 (ref)
        if v47 == "End" then
            local l_v10_1 = v10;
            if v18[l_v10_1] ~= nil and v18[l_v10_1] == false then
                l_v10_1 = "idle";
            end;
            local l_v14_0 = v14;
            v46(l_v10_1, 0, l_NPC_0);
            if l_v14_0 ~= v14 then
                v14 = l_v14_0;
                v12:AdjustSpeed(v14);
            end;
        end;
    end;
    v46 = function(v51, v52, v53) --[[ Line: 212 ]] --[[ Name: playAnimation ]]
        -- upvalues: v15 (copy), v11 (ref), v12 (ref), v14 (ref), v10 (ref), v13 (ref), v50 (copy)
        local v54 = math.random(1, v15[v51].totalWeight);
        local _ = v54;
        local v56 = 1;
        while v15[v51][v56].weight < v54 do
            v54 = v54 - v15[v51][v56].weight;
            v56 = v56 + 1;
        end;
        local l_anim_0 = v15[v51][v56].anim;
        if l_anim_0 ~= v11 then
            if v12 ~= nil then
                v12:Stop(v52);
                v12:Destroy();
            end;
            v14 = 1;
            v12 = v53:LoadAnimation(l_anim_0);
            v12.Priority = Enum.AnimationPriority.Core;
            v12:Play(v52);
            v10 = v51;
            v11 = l_anim_0;
            if v13 ~= nil then
                v13:disconnect();
            end;
            v13 = v12.KeyframeReached:connect(v50);
        end;
    end;
    local v58 = "";
    local v59 = nil;
    local v60 = nil;
    local v61 = nil;
    local v62 = nil;
    local function v64(v63) --[[ Line: 262 ]] --[[ Name: toolKeyFrameReachedFunc ]]
        -- upvalues: v62 (ref), v58 (ref), l_NPC_0 (copy)
        if v63 == "End" then
            v62(v58, 0, l_NPC_0);
        end;
    end;
    v62 = function(v65, v66, v67, v68) --[[ Line: 270 ]] --[[ Name: playToolAnimation ]]
        -- upvalues: v15 (copy), v60 (ref), v59 (ref), v58 (ref), v61 (ref), v64 (copy)
        local v69 = math.random(1, v15[v65].totalWeight);
        local _ = v69;
        local v71 = 1;
        while v15[v65][v71].weight < v69 do
            v69 = v69 - v15[v65][v71].weight;
            v71 = v71 + 1;
        end;
        local l_anim_1 = v15[v65][v71].anim;
        if v60 ~= l_anim_1 then
            if v59 ~= nil then
                v59:Stop();
                v59:Destroy();
                v66 = 0;
            end;
            v59 = v67:LoadAnimation(l_anim_1);
            if v68 then
                v59.Priority = v68;
            end;
            v59:Play(v66);
            v58 = v65;
            v60 = l_anim_1;
            v61 = v59.KeyframeReached:connect(v64);
        end;
    end;
    local function _() --[[ Line: 305 ]] --[[ Name: stopToolAnimations ]]
        -- upvalues: v58 (ref), v61 (ref), v60 (ref), v59 (ref)
        local l_v58_0 = v58;
        if v61 ~= nil then
            v61:disconnect();
        end;
        v58 = "";
        v60 = nil;
        if v59 ~= nil then
            v59:Stop();
            v59:Destroy();
            v59 = nil;
        end;
        return l_v58_0;
    end;
    local function v77(v75) --[[ Line: 328 ]] --[[ Name: onRunning ]]
        -- upvalues: v46 (ref), l_NPC_0 (copy), v11 (ref), v14 (ref), v12 (ref), v9 (ref), v18 (copy), v10 (ref)
        if v75 > 0.01 then
            v46("walk", 0.1, l_NPC_0);
            if v11 and v11.AnimationId == "http://www.roblox.com/asset/?id=180426354" then
                local v76 = v75 / 14.5;
                if v76 ~= v14 then
                    v14 = v76;
                    v12:AdjustSpeed(v14);
                end;
            end;
            v9 = "Running";
            return;
        else
            if v18[v10] == nil then
                v46("idle", 0.1, l_NPC_0);
                v9 = "Standing";
            end;
            return;
        end;
    end;
    local function v78() --[[ Line: 343 ]] --[[ Name: onDied ]]
        -- upvalues: v9 (ref)
        v9 = "Dead";
    end;
    local function v79() --[[ Line: 347 ]] --[[ Name: onJumping ]]
        -- upvalues: v46 (ref), l_NPC_0 (copy), v41 (ref), v9 (ref)
        v46("jump", 0.1, l_NPC_0);
        v41 = 0.3;
        v9 = "Jumping";
    end;
    local function v82(v80) --[[ Line: 353 ]] --[[ Name: onClimbing ]]
        -- upvalues: v46 (ref), l_NPC_0 (copy), v14 (ref), v12 (ref), v9 (ref)
        v46("climb", 0.1, l_NPC_0);
        local v81 = v80 / 12;
        if v81 ~= v14 then
            v14 = v81;
            v12:AdjustSpeed(v14);
        end;
        v9 = "Climbing";
    end;
    local function v83() --[[ Line: 359 ]] --[[ Name: onGettingUp ]]
        -- upvalues: v9 (ref)
        v9 = "GettingUp";
    end;
    local function v84() --[[ Line: 363 ]] --[[ Name: onFreeFall ]]
        -- upvalues: v41 (ref), v46 (ref), l_NPC_0 (copy), v9 (ref)
        if v41 <= 0 then
            v46("fall", 0.3, l_NPC_0);
        end;
        v9 = "FreeFall";
    end;
    local function v85() --[[ Line: 370 ]] --[[ Name: onFallingDown ]]
        -- upvalues: v9 (ref)
        v9 = "FallingDown";
    end;
    local function v86() --[[ Line: 374 ]] --[[ Name: onSeated ]]
        -- upvalues: v9 (ref)
        v9 = "Seated";
    end;
    local function v87() --[[ Line: 378 ]] --[[ Name: onPlatformStanding ]]
        -- upvalues: v9 (ref)
        v9 = "PlatformStanding";
    end;
    local function v89(v88) --[[ Line: 382 ]] --[[ Name: onSwimming ]]
        -- upvalues: v9 (ref)
        if v88 > 0 then
            v9 = "Running";
            return;
        else
            v9 = "Standing";
            return;
        end;
    end;
    local _ = function() --[[ Line: 390 ]] --[[ Name: getTool ]]
        -- upvalues: v0 (copy)
        for _, v91 in ipairs(v0:GetChildren()) do
            if v91.className == "Tool" then
                return v91;
            end;
        end;
        return nil;
    end;
    local function v96(v93) --[[ Line: 397 ]] --[[ Name: getToolAnim ]]
        for _, v95 in ipairs(v93:GetChildren()) do
            if v95.Name == "toolanim" and v95.className == "StringValue" then
                return v95;
            end;
        end;
        return nil;
    end;
    local function v97() --[[ Line: 406 ]] --[[ Name: animateTool ]]
        -- upvalues: v39 (ref), v62 (ref), l_NPC_0 (copy)
        if v39 == "None" then
            v62("toolnone", 0.1, l_NPC_0, Enum.AnimationPriority.Idle);
            return;
        elseif v39 == "Slash" then
            v62("toolslash", 0, l_NPC_0, Enum.AnimationPriority.Action);
            return;
        elseif v39 == "Lunge" then
            v62("toollunge", 0, l_NPC_0, Enum.AnimationPriority.Action);
            return;
        else
            return;
        end;
    end;
    local function _() --[[ Line: 424 ]] --[[ Name: moveSit ]]
        -- upvalues: v3 (copy), v4 (copy), v5 (copy), v6 (copy)
        v3.MaxVelocity = 0.15;
        v4.MaxVelocity = 0.15;
        v3:SetDesiredAngle(1.57);
        v4:SetDesiredAngle(-1.57);
        v5:SetDesiredAngle(1.57);
        v6:SetDesiredAngle(-1.57);
    end;
    local v99 = 0;
    local function v113(v100) --[[ Line: 435 ]] --[[ Name: move ]]
        -- upvalues: v99 (ref), v41 (ref), v9 (ref), v46 (ref), l_NPC_0 (copy), v10 (ref), v18 (copy), v11 (ref), v13 (ref), v12 (ref), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v0 (copy), v96 (copy), v39 (ref), v40 (ref), v97 (copy), v58 (ref), v61 (ref), v60 (ref), v59 (ref)
        local v101 = false;
        local v102 = 1;
        local v103 = 1;
        local v104 = v100 - v99;
        v99 = v100;
        local v105 = false;
        if v41 > 0 then
            v41 = v41 - v104;
        end;
        if v9 == "FreeFall" and v41 <= 0 then
            v46("fall", 0.3, l_NPC_0);
        elseif v9 == "Seated" then
            v46("sit", 0.5, l_NPC_0);
            return;
        elseif v9 == "Running" then
            v46("walk", 0.1, l_NPC_0);
        elseif v9 == "Dead" or v9 == "GettingUp" or v9 == "FallingDown" or v9 == "Seated" or v9 == "PlatformStanding" then
            local l_v10_2 = v10;
            if v18[l_v10_2] ~= nil and v18[l_v10_2] == false then
                l_v10_2 = "idle";
            end;
            v10 = "";
            v11 = nil;
            if v13 ~= nil then
                v13:disconnect();
            end;
            if v12 ~= nil then
                v12:Stop();
                v12:Destroy();
                v12 = nil;
            end;
            v102 = 0.1;
            v103 = 1;
            v105 = true;
        end;
        if v105 then
            local v107 = v102 * math.sin(v100 * v103);
            v3:SetDesiredAngle(v107 + 0);
            v4:SetDesiredAngle(v107 - 0);
            v5:SetDesiredAngle(-v107);
            v6:SetDesiredAngle(-v107);
        end;
        local v108;
        for _, v110 in ipairs(v0:GetChildren()) do
            if v110.className == "Tool" then
                v108 = v110;
                v101 = true;
            end;
            if v101 then
                break;
            end;
        end;
        if not v101 then
            v108 = nil;
        end;
        v101 = false;
        if v108 and v108:FindFirstChild("Handle") then
            local v111 = v96(v108);
            if v111 then
                v39 = v111.Value;
                v111.Parent = nil;
                v40 = v100 + 0.3;
            end;
            if v40 < v100 then
                v40 = 0;
                v39 = "None";
            end;
            v97();
            return;
        else
            local _ = v58;
            if v61 ~= nil then
                v61:disconnect();
            end;
            v58 = "";
            v60 = nil;
            if v59 ~= nil then
                v59:Stop();
                v59:Destroy();
                v59 = nil;
            end;
            v39 = "None";
            v60 = nil;
            v40 = 0;
            return;
        end;
    end;
    l_NPC_0.Died:connect(v78);
    l_NPC_0.Running:connect(v77);
    l_NPC_0.Jumping:connect(v79);
    l_NPC_0.Climbing:connect(v82);
    l_NPC_0.GettingUp:connect(v83);
    l_NPC_0.FreeFalling:connect(v84);
    l_NPC_0.FallingDown:connect(v85);
    l_NPC_0.Seated:connect(v86);
    l_NPC_0.PlatformStanding:connect(v87);
    l_NPC_0.Swimming:connect(v89);
    l_NPC_0.RootPart:GetPropertyChangedSignal("Anchored"):Connect(function() --[[ Line: 511 ]]
        -- upvalues: l_NPC_0 (copy), v46 (ref), v9 (ref)
        if l_NPC_0.RootPart and l_NPC_0.RootPart.Anchored then
            v46("idle", 0.1, l_NPC_0);
            v9 = "Standing";
        end;
    end);
    game:GetService("Players").LocalPlayer.Chatted:connect(function(v114) --[[ Line: 519 ]]
        -- upvalues: v17 (copy), v9 (ref), v18 (copy), v46 (ref), l_NPC_0 (copy)
        local v115 = "";
        if v114 == "/e dance" then
            v115 = v17[math.random(1, #v17)];
        elseif string.sub(v114, 1, 3) == "/e " then
            v115 = string.sub(v114, 4);
        elseif string.sub(v114, 1, 7) == "/emote " then
            v115 = string.sub(v114, 8);
        end;
        if v9 == "Standing" and v18[v115] ~= nil then
            v46(v115, 0.1, l_NPC_0);
        end;
    end);
    v46("idle", 0.1, l_NPC_0);
    v9 = "Standing";
    while v0.Parent ~= nil do
        local _, v117 = wait(0.1);
        v113(v117);
    end;
end;