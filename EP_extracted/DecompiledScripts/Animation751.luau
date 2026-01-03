return function(v0, v1) --[[ Line: 1 ]]
    local l_Humanoid_0 = v0:WaitForChild("Humanoid");
    local v3 = "Standing";
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 5 ]]
        return UserSettings():IsUserFeatureEnabled("UserNoUpdateOnLoop");
    end);
    local v6 = l_status_0 and l_result_0;
    local v7 = nil;
    local l_status_1, l_result_1 = pcall(function() --[[ Line: 9 ]]
        return UserSettings():IsUserFeatureEnabled("UserEmoteToRunThresholdChange");
    end);
    v7 = l_status_1 and l_result_1;
    l_status_1 = nil;
    local v10;
    l_result_1, v10 = pcall(function() --[[ Line: 16 ]]
        return UserSettings():IsUserFeatureEnabled("UserPlayEmoteByIdAnimTrackReturn2");
    end);
    l_status_1 = l_result_1 and v10;
    l_result_1, v10 = pcall(function() --[[ Line: 22 ]]
        return UserSettings():IsUserFeatureEnabled("UserAnimateScriptEmoteHook");
    end);
    local v11 = l_result_1 and v10;
    local l_ScaleDampeningPercent_0 = v1:FindFirstChild("ScaleDampeningPercent");
    local v13 = "";
    local v14 = nil;
    local v15 = nil;
    local v16 = nil;
    local v17 = 1;
    local v18 = nil;
    local v19 = nil;
    local v20 = {};
    local v21 = {};
    local v22 = {
        idle = {
            {
                id = "http://www.roblox.com/asset/?id=507766666", 
                weight = 1
            }, 
            {
                id = "http://www.roblox.com/asset/?id=507766951", 
                weight = 1
            }, 
            {
                id = "http://www.roblox.com/asset/?id=507766388", 
                weight = 9
            }
        }, 
        walk = {
            {
                id = "http://www.roblox.com/asset/?id=507777826", 
                weight = 10
            }
        }, 
        run = {
            {
                id = "http://www.roblox.com/asset/?id=507767714", 
                weight = 10
            }
        }, 
        swim = {
            {
                id = "http://www.roblox.com/asset/?id=507784897", 
                weight = 10
            }
        }, 
        swimidle = {
            {
                id = "http://www.roblox.com/asset/?id=507785072", 
                weight = 10
            }
        }, 
        jump = {
            {
                id = "http://www.roblox.com/asset/?id=507765000", 
                weight = 10
            }
        }, 
        fall = {
            {
                id = "http://www.roblox.com/asset/?id=507767968", 
                weight = 10
            }
        }, 
        climb = {
            {
                id = "http://www.roblox.com/asset/?id=507765644", 
                weight = 10
            }
        }, 
        sit = {
            {
                id = "http://www.roblox.com/asset/?id=2506281703", 
                weight = 10
            }
        }, 
        toolnone = {
            {
                id = "http://www.roblox.com/asset/?id=507768375", 
                weight = 10
            }
        }, 
        toolslash = {
            {
                id = "http://www.roblox.com/asset/?id=522635514", 
                weight = 10
            }
        }, 
        toollunge = {
            {
                id = "http://www.roblox.com/asset/?id=522638767", 
                weight = 10
            }
        }, 
        wave = {
            {
                id = "http://www.roblox.com/asset/?id=507770239", 
                weight = 10
            }
        }, 
        point = {
            {
                id = "http://www.roblox.com/asset/?id=507770453", 
                weight = 10
            }
        }, 
        dance = {
            {
                id = "http://www.roblox.com/asset/?id=507771019", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=507771955", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=507772104", 
                weight = 10
            }
        }, 
        dance2 = {
            {
                id = "http://www.roblox.com/asset/?id=507776043", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=507776720", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=507776879", 
                weight = 10
            }
        }, 
        dance3 = {
            {
                id = "http://www.roblox.com/asset/?id=507777268", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=507777451", 
                weight = 10
            }, 
            {
                id = "http://www.roblox.com/asset/?id=507777623", 
                weight = 10
            }
        }, 
        laugh = {
            {
                id = "http://www.roblox.com/asset/?id=507770818", 
                weight = 10
            }
        }, 
        cheer = {
            {
                id = "http://www.roblox.com/asset/?id=507770677", 
                weight = 10
            }
        }
    };
    local v23 = {
        wave = false, 
        point = false, 
        dance = true, 
        dance2 = true, 
        dance3 = true, 
        laugh = false, 
        cheer = false
    };
    math.randomseed(tick());
    local function _(v24, v25) --[[ Line: 117 ]] --[[ Name: findExistingAnimationInSet ]]
        if v24 == nil or v25 == nil then
            return 0;
        else
            for v26 = 1, v24.count do
                if v24[v26].anim.AnimationId == v25.AnimationId then
                    return v26;
                end;
            end;
            return 0;
        end;
    end;
    local function v28(v29, v30) --[[ Line: 131 ]] --[[ Name: configureAnimationSet ]]
        -- upvalues: v21 (copy), v1 (copy), v28 (copy), v20 (copy), l_Humanoid_0 (copy)
        if v21[v29] ~= nil then
            for _, v32 in pairs(v21[v29].connections) do
                v32:disconnect();
            end;
        end;
        v21[v29] = {};
        v21[v29].count = 0;
        v21[v29].totalWeight = 0;
        v21[v29].connections = {};
        local v33 = true;
        local l_status_2, _ = pcall(function() --[[ Line: 144 ]]
            -- upvalues: v33 (ref)
            v33 = game:GetService("StarterPlayer").AllowCustomAnimations;
        end);
        if not l_status_2 then
            v33 = true;
        end;
        local l_v1_FirstChild_0 = v1:FindFirstChild(v29);
        if v33 and l_v1_FirstChild_0 ~= nil then
            table.insert(v21[v29].connections, l_v1_FirstChild_0.ChildAdded:connect(function(_) --[[ Line: 152 ]]
                -- upvalues: v28 (ref), v29 (copy), v30 (copy)
                v28(v29, v30);
            end));
            table.insert(v21[v29].connections, l_v1_FirstChild_0.ChildRemoved:connect(function(_) --[[ Line: 153 ]]
                -- upvalues: v28 (ref), v29 (copy), v30 (copy)
                v28(v29, v30);
            end));
            local v39 = 0;
            for _, v41 in pairs(l_v1_FirstChild_0:GetChildren()) do
                if v41:IsA("Animation") then
                    local v42 = 1;
                    local l_Weight_0 = v41:FindFirstChild("Weight");
                    if l_Weight_0 ~= nil then
                        v42 = l_Weight_0.Value;
                    end;
                    v21[v29].count = v21[v29].count + 1;
                    v39 = v21[v29].count;
                    v21[v29][v39] = {};
                    v21[v29][v39].anim = v41;
                    v21[v29][v39].weight = v42;
                    v21[v29].totalWeight = v21[v29].totalWeight + v21[v29][v39].weight;
                    table.insert(v21[v29].connections, v41.Changed:connect(function(_) --[[ Line: 169 ]]
                        -- upvalues: v28 (ref), v29 (copy), v30 (copy)
                        v28(v29, v30);
                    end));
                    table.insert(v21[v29].connections, v41.ChildAdded:connect(function(_) --[[ Line: 170 ]]
                        -- upvalues: v28 (ref), v29 (copy), v30 (copy)
                        v28(v29, v30);
                    end));
                    table.insert(v21[v29].connections, v41.ChildRemoved:connect(function(_) --[[ Line: 171 ]]
                        -- upvalues: v28 (ref), v29 (copy), v30 (copy)
                        v28(v29, v30);
                    end));
                end;
            end;
        end;
        if v21[v29].count <= 0 then
            for v47, v48 in pairs(v30) do
                v21[v29][v47] = {};
                v21[v29][v47].anim = Instance.new("Animation");
                v21[v29][v47].anim.Name = v29;
                v21[v29][v47].anim.AnimationId = v48.id;
                v21[v29][v47].weight = v48.weight;
                v21[v29].count = v21[v29].count + 1;
                v21[v29].totalWeight = v21[v29].totalWeight + v48.weight;
            end;
        end;
        for _, v50 in pairs(v21) do
            for v51 = 1, v50.count do
                if v20[v50[v51].anim.AnimationId] == nil then
                    l_Humanoid_0:LoadAnimation(v50[v51].anim);
                    v20[v50[v51].anim.AnimationId] = true;
                end;
            end;
        end;
    end;
    local _ = function(v52, v53) --[[ Line: 202 ]] --[[ Name: configureAnimationSetOld ]]
        -- upvalues: v21 (copy), v1 (copy), v28 (copy), l_Humanoid_0 (copy)
        if v21[v52] ~= nil then
            for _, v55 in pairs(v21[v52].connections) do
                v55:disconnect();
            end;
        end;
        v21[v52] = {};
        v21[v52].count = 0;
        v21[v52].totalWeight = 0;
        v21[v52].connections = {};
        local v56 = true;
        local l_status_3, _ = pcall(function() --[[ Line: 215 ]]
            -- upvalues: v56 (ref)
            v56 = game:GetService("StarterPlayer").AllowCustomAnimations;
        end);
        if not l_status_3 then
            v56 = true;
        end;
        local l_v1_FirstChild_1 = v1:FindFirstChild(v52);
        if v56 and l_v1_FirstChild_1 ~= nil then
            table.insert(v21[v52].connections, l_v1_FirstChild_1.ChildAdded:connect(function(_) --[[ Line: 223 ]]
                -- upvalues: v28 (ref), v52 (copy), v53 (copy)
                v28(v52, v53);
            end));
            table.insert(v21[v52].connections, l_v1_FirstChild_1.ChildRemoved:connect(function(_) --[[ Line: 224 ]]
                -- upvalues: v28 (ref), v52 (copy), v53 (copy)
                v28(v52, v53);
            end));
            local v62 = 1;
            for _, v64 in pairs(l_v1_FirstChild_1:GetChildren()) do
                if v64:IsA("Animation") then
                    table.insert(v21[v52].connections, v64.Changed:connect(function(_) --[[ Line: 228 ]]
                        -- upvalues: v28 (ref), v52 (copy), v53 (copy)
                        v28(v52, v53);
                    end));
                    v21[v52][v62] = {};
                    v21[v52][v62].anim = v64;
                    local l_Weight_1 = v64:FindFirstChild("Weight");
                    if l_Weight_1 == nil then
                        v21[v52][v62].weight = 1;
                    else
                        v21[v52][v62].weight = l_Weight_1.Value;
                    end;
                    v21[v52].count = v21[v52].count + 1;
                    v21[v52].totalWeight = v21[v52].totalWeight + v21[v52][v62].weight;
                    v62 = v62 + 1;
                end;
            end;
        end;
        if v21[v52].count <= 0 then
            for v67, v68 in pairs(v53) do
                v21[v52][v67] = {};
                v21[v52][v67].anim = Instance.new("Animation");
                v21[v52][v67].anim.Name = v52;
                v21[v52][v67].anim.AnimationId = v68.id;
                v21[v52][v67].weight = v68.weight;
                v21[v52].count = v21[v52].count + 1;
                v21[v52].totalWeight = v21[v52].totalWeight + v68.weight;
            end;
        end;
        for _, v70 in pairs(v21) do
            for v71 = 1, v70.count do
                l_Humanoid_0:LoadAnimation(v70[v71].anim);
            end;
        end;
    end;
    local function v75(v73) --[[ Line: 267 ]] --[[ Name: scriptChildModified ]]
        -- upvalues: v22 (copy), v28 (copy)
        local v74 = v22[v73.Name];
        if v74 ~= nil then
            v28(v73.Name, v74);
        end;
    end;
    v1.ChildAdded:connect(v75);
    v1.ChildRemoved:connect(v75);
    for v76, v77 in pairs(v22) do
        v28(v76, v77);
    end;
    local v78 = "None";
    local v79 = 0;
    local v80 = 0;
    local v81 = false;
    local function v83() --[[ Line: 298 ]] --[[ Name: stopAllAnimations ]]
        -- upvalues: v13 (ref), v23 (copy), v11 (copy), v81 (ref), v14 (ref), v16 (ref), v15 (ref), v19 (ref), v18 (ref)
        local l_v13_0 = v13;
        if v23[l_v13_0] ~= nil and v23[l_v13_0] == false then
            l_v13_0 = "idle";
        end;
        if v11 and v81 then
            l_v13_0 = "idle";
            v81 = false;
        end;
        v13 = "";
        v14 = nil;
        if v16 ~= nil then
            v16:disconnect();
        end;
        if v15 ~= nil then
            v15:Stop();
            v15:Destroy();
            v15 = nil;
        end;
        if v19 ~= nil then
            v19:disconnect();
        end;
        if v18 ~= nil then
            v18:Stop();
            v18:Destroy();
            v18 = nil;
        end;
        return l_v13_0;
    end;
    local function _() --[[ Line: 337 ]] --[[ Name: getHeightScale ]]
        -- upvalues: l_Humanoid_0 (copy), l_ScaleDampeningPercent_0 (ref), v1 (copy)
        if l_Humanoid_0 then
            if not l_Humanoid_0.AutomaticScalingEnabled then
                return 1;
            else
                local v84 = l_Humanoid_0.HipHeight / 2;
                if l_ScaleDampeningPercent_0 == nil then
                    l_ScaleDampeningPercent_0 = v1:FindFirstChild("ScaleDampeningPercent");
                end;
                if l_ScaleDampeningPercent_0 ~= nil then
                    v84 = 1 + (l_Humanoid_0.HipHeight - 2) * l_ScaleDampeningPercent_0.Value / 2;
                end;
                return v84;
            end;
        else
            return 1;
        end;
    end;
    local function _(v86) --[[ Line: 355 ]] --[[ Name: rootMotionCompensation ]]
        -- upvalues: l_Humanoid_0 (copy), l_ScaleDampeningPercent_0 (ref), v1 (copy)
        local v87 = v86 * 1.25;
        local v88;
        if l_Humanoid_0 then
            if not l_Humanoid_0.AutomaticScalingEnabled then
                v88 = 1;
            else
                local v89 = l_Humanoid_0.HipHeight / 2;
                if l_ScaleDampeningPercent_0 == nil then
                    l_ScaleDampeningPercent_0 = v1:FindFirstChild("ScaleDampeningPercent");
                end;
                if l_ScaleDampeningPercent_0 ~= nil then
                    v89 = 1 + (l_Humanoid_0.HipHeight - 2) * l_ScaleDampeningPercent_0.Value / 2;
                end;
                v88 = v89;
            end;
        else
            v88 = 1;
        end;
        return v87 / v88;
    end;
    local function v99(v91) --[[ Line: 363 ]] --[[ Name: setRunSpeed ]]
        -- upvalues: l_Humanoid_0 (copy), l_ScaleDampeningPercent_0 (ref), v1 (copy), v15 (ref), v18 (ref)
        local v92 = v91 * 1.25;
        local v93;
        if l_Humanoid_0 then
            if not l_Humanoid_0.AutomaticScalingEnabled then
                v93 = 1;
            else
                local v94 = l_Humanoid_0.HipHeight / 2;
                if l_ScaleDampeningPercent_0 == nil then
                    l_ScaleDampeningPercent_0 = v1:FindFirstChild("ScaleDampeningPercent");
                end;
                if l_ScaleDampeningPercent_0 ~= nil then
                    v94 = 1 + (l_Humanoid_0.HipHeight - 2) * l_ScaleDampeningPercent_0.Value / 2;
                end;
                v93 = v94;
            end;
        else
            v93 = 1;
        end;
        local v95 = v92 / v93;
        v92 = 1.0E-4;
        v93 = 1.0E-4;
        local v96 = v95 / 0.5;
        local v97 = v95 / 1;
        if v95 <= 0.5 then
            v92 = 1;
        elseif v95 < 1 then
            local v98 = (v95 - 0.5) / 0.5;
            v92 = 1 - v98;
            v93 = v98;
            v96 = 1;
            v97 = 1;
        else
            v93 = 1;
        end;
        v15:AdjustWeight(v92);
        v18:AdjustWeight(v93);
        v15:AdjustSpeed(v96);
        v18:AdjustSpeed(v97);
    end;
    local function _(v100) --[[ Line: 390 ]] --[[ Name: setAnimationSpeed ]]
        -- upvalues: v13 (ref), v99 (copy), v17 (ref), v15 (ref)
        if v13 == "walk" then
            v99(v100);
            return;
        else
            if v100 ~= v17 then
                v17 = v100;
                v15:AdjustSpeed(v17);
            end;
            return;
        end;
    end;
    local v102 = nil;
    local function v106(v103) --[[ Line: 402 ]] --[[ Name: keyFrameReachedFunc ]]
        -- upvalues: v13 (ref), v6 (copy), v18 (ref), v15 (ref), v23 (copy), v11 (copy), v81 (ref), v17 (ref), v102 (ref), l_Humanoid_0 (copy), v99 (copy)
        if v103 == "End" then
            if v13 == "walk" then
                if v6 == true then
                    if v18.Looped ~= true then
                        v18.TimePosition = 0;
                    end;
                    if v15.Looped ~= true then
                        v15.TimePosition = 0;
                        return;
                    end;
                else
                    v18.TimePosition = 0;
                    v15.TimePosition = 0;
                    return;
                end;
            else
                local l_v13_1 = v13;
                if v23[l_v13_1] ~= nil and v23[l_v13_1] == false then
                    l_v13_1 = "idle";
                end;
                if v11 and v81 then
                    if v15.Looped then
                        return;
                    else
                        l_v13_1 = "idle";
                        v81 = false;
                    end;
                end;
                local l_v17_0 = v17;
                v102(l_v13_1, 0.15, l_Humanoid_0);
                if v13 == "walk" then
                    v99(l_v17_0);
                    return;
                elseif l_v17_0 ~= v17 then
                    v17 = l_v17_0;
                    v15:AdjustSpeed(v17);
                end;
            end;
        end;
    end;
    local function v111(v107) --[[ Line: 440 ]] --[[ Name: rollAnimation ]]
        -- upvalues: v21 (copy)
        local v108 = math.random(1, v21[v107].totalWeight);
        local _ = v108;
        local v110 = 1;
        while v21[v107][v110].weight < v108 do
            v108 = v108 - v21[v107][v110].weight;
            v110 = v110 + 1;
        end;
        return v110;
    end;
    local function v117(v112, v113, v114, v115) --[[ Line: 451 ]] --[[ Name: switchToAnim ]]
        -- upvalues: v14 (ref), v15 (ref), v18 (ref), v6 (copy), v17 (ref), v13 (ref), v16 (ref), v106 (copy), v111 (copy), v21 (copy), v19 (ref)
        if v112 ~= v14 then
            if v15 ~= nil then
                v15:Stop(v114);
                v15:Destroy();
            end;
            if v18 ~= nil then
                v18:Stop(v114);
                v18:Destroy();
                if v6 == true then
                    v18 = nil;
                end;
            end;
            v17 = 1;
            v15 = v115:LoadAnimation(v112);
            v15.Priority = Enum.AnimationPriority.Core;
            v15:Play(v114);
            v13 = v113;
            v14 = v112;
            if v16 ~= nil then
                v16:disconnect();
            end;
            v16 = v15.KeyframeReached:connect(v106);
            if v113 == "walk" then
                local v116 = v111("run");
                v18 = v115:LoadAnimation(v21.run[v116].anim);
                v18.Priority = Enum.AnimationPriority.Core;
                v18:Play(v114);
                if v19 ~= nil then
                    v19:disconnect();
                end;
                v19 = v18.KeyframeReached:connect(v106);
            end;
        end;
    end;
    v102 = function(v118, v119, v120) --[[ Line: 502 ]] --[[ Name: playAnimation ]]
        -- upvalues: v111 (copy), v21 (copy), v117 (copy), v81 (ref)
        local v121 = v111(v118);
        local l_anim_0 = v21[v118][v121].anim;
        v117(l_anim_0, v118, v119, v120);
        v81 = false;
    end;
    local function _(v123, v124, v125) --[[ Line: 510 ]] --[[ Name: playEmote ]]
        -- upvalues: v117 (copy), v81 (ref)
        v117(v123, v123.Name, v124, v125);
        v81 = true;
    end;
    local v127 = "";
    local v128 = nil;
    local v129 = nil;
    local v130 = nil;
    local v131 = nil;
    local function v133(v132) --[[ Line: 524 ]] --[[ Name: toolKeyFrameReachedFunc ]]
        -- upvalues: v131 (ref), v127 (ref), l_Humanoid_0 (copy)
        if v132 == "End" then
            v131(v127, 0, l_Humanoid_0);
        end;
    end;
    v131 = function(v134, v135, v136, v137) --[[ Line: 531 ]] --[[ Name: playToolAnimation ]]
        -- upvalues: v111 (copy), v21 (copy), v129 (ref), v128 (ref), v127 (ref), v130 (ref), v133 (copy)
        local v138 = v111(v134);
        local l_anim_1 = v21[v134][v138].anim;
        if v129 ~= l_anim_1 then
            if v128 ~= nil then
                v128:Stop();
                v128:Destroy();
                v135 = 0;
            end;
            v128 = v136:LoadAnimation(l_anim_1);
            if v137 then
                v128.Priority = v137;
            end;
            v128:Play(v135);
            v127 = v134;
            v129 = l_anim_1;
            v130 = v128.KeyframeReached:connect(v133);
        end;
    end;
    local function _() --[[ Line: 558 ]] --[[ Name: stopToolAnimations ]]
        -- upvalues: v127 (ref), v130 (ref), v129 (ref), v128 (ref)
        local l_v127_0 = v127;
        if v130 ~= nil then
            v130:disconnect();
        end;
        v127 = "";
        v129 = nil;
        if v128 ~= nil then
            v128:Stop();
            v128:Destroy();
            v128 = nil;
        end;
        return l_v127_0;
    end;
    local function v144(v142) --[[ Line: 580 ]] --[[ Name: onRunning ]]
        -- upvalues: v7 (ref), v81 (ref), l_Humanoid_0 (copy), v102 (ref), v13 (ref), v99 (copy), v17 (ref), v15 (ref), v3 (ref), v23 (copy)
        if (v7 and v81 and l_Humanoid_0.MoveDirection == Vector3.new(0, 0, 0, 0) and l_Humanoid_0.WalkSpeed or 0.75) < v142 then
            v102("walk", 0.2, l_Humanoid_0);
            local v143 = v142 / 16;
            if v13 == "walk" then
                v99(v143);
            elseif v143 ~= v17 then
                v17 = v143;
                v15:AdjustSpeed(v17);
            end;
            v3 = "Running";
            return;
        else
            if v23[v13] == nil and not v81 then
                v102("idle", 0.2, l_Humanoid_0);
                v3 = "Standing";
            end;
            return;
        end;
    end;
    local function v145() --[[ Line: 597 ]] --[[ Name: onDied ]]
        -- upvalues: v3 (ref)
        v3 = "Dead";
    end;
    local function v146() --[[ Line: 601 ]] --[[ Name: onJumping ]]
        -- upvalues: v102 (ref), l_Humanoid_0 (copy), v80 (ref), v3 (ref)
        v102("jump", 0.1, l_Humanoid_0);
        v80 = 0.31;
        v3 = "Jumping";
    end;
    local function v149(v147) --[[ Line: 607 ]] --[[ Name: onClimbing ]]
        -- upvalues: v102 (ref), l_Humanoid_0 (copy), v13 (ref), v99 (copy), v17 (ref), v15 (ref), v3 (ref)
        v102("climb", 0.1, l_Humanoid_0);
        local v148 = v147 / 5;
        if v13 == "walk" then
            v99(v148);
        elseif v148 ~= v17 then
            v17 = v148;
            v15:AdjustSpeed(v17);
        end;
        v3 = "Climbing";
    end;
    local function v150() --[[ Line: 614 ]] --[[ Name: onGettingUp ]]
        -- upvalues: v3 (ref)
        v3 = "GettingUp";
    end;
    local function v151() --[[ Line: 618 ]] --[[ Name: onFreeFall ]]
        -- upvalues: v80 (ref), v102 (ref), l_Humanoid_0 (copy), v3 (ref)
        if v80 <= 0 then
            v102("fall", 0.2, l_Humanoid_0);
        end;
        v3 = "FreeFall";
    end;
    local function v152() --[[ Line: 625 ]] --[[ Name: onFallingDown ]]
        -- upvalues: v3 (ref)
        v3 = "FallingDown";
    end;
    local function v153() --[[ Line: 629 ]] --[[ Name: onSeated ]]
        -- upvalues: v3 (ref)
        v3 = "Seated";
    end;
    local function v154() --[[ Line: 633 ]] --[[ Name: onPlatformStanding ]]
        -- upvalues: v3 (ref)
        v3 = "PlatformStanding";
    end;
    local function v157(v155) --[[ Line: 640 ]] --[[ Name: onSwimming ]]
        -- upvalues: v102 (ref), l_Humanoid_0 (copy), v13 (ref), v99 (copy), v17 (ref), v15 (ref), v3 (ref)
        if v155 > 1 then
            v102("swim", 0.4, l_Humanoid_0);
            local v156 = v155 / 10;
            if v13 == "walk" then
                v99(v156);
            elseif v156 ~= v17 then
                v17 = v156;
                v15:AdjustSpeed(v17);
            end;
            v3 = "Swimming";
            return;
        else
            v102("swimidle", 0.4, l_Humanoid_0);
            v3 = "Standing";
            return;
        end;
    end;
    local function v158() --[[ Line: 652 ]] --[[ Name: animateTool ]]
        -- upvalues: v78 (ref), v131 (ref), l_Humanoid_0 (copy)
        if v78 == "None" then
            v131("toolnone", 0.1, l_Humanoid_0, Enum.AnimationPriority.Idle);
            return;
        elseif v78 == "Slash" then
            v131("toolslash", 0, l_Humanoid_0, Enum.AnimationPriority.Action);
            return;
        elseif v78 == "Lunge" then
            v131("toollunge", 0, l_Humanoid_0, Enum.AnimationPriority.Action);
            return;
        else
            return;
        end;
    end;
    local function v162(v159) --[[ Line: 669 ]] --[[ Name: getToolAnim ]]
        for _, v161 in ipairs(v159:GetChildren()) do
            if v161.Name == "toolanim" and v161.className == "StringValue" then
                return v161;
            end;
        end;
        return nil;
    end;
    local v163 = 0;
    local _ = l_Humanoid_0.Torso.Position;
    local function v173(v165) --[[ Line: 689 ]] --[[ Name: stepAnimate ]]
        -- upvalues: v163 (ref), v80 (ref), v3 (ref), v102 (ref), l_Humanoid_0 (copy), v83 (copy), v0 (copy), v162 (copy), v78 (ref), v79 (ref), v158 (copy), v127 (ref), v130 (ref), v129 (ref), v128 (ref)
        local v166 = 1;
        local v167 = 1;
        local v168 = v165 - v163;
        v163 = v165;
        local v169 = false;
        if v80 > 0 then
            v80 = v80 - v168;
        end;
        if v3 == "FreeFall" and v80 <= 0 then
            v102("fall", 0.2, l_Humanoid_0);
        elseif v3 == "Seated" then
            v102("sit", 0.5, l_Humanoid_0);
            return;
        elseif v3 == "Running" then
            v102("walk", 0.2, l_Humanoid_0);
        elseif v3 == "Dead" or v3 == "GettingUp" or v3 == "FallingDown" or v3 == "Seated" or v3 == "PlatformStanding" then
            v83();
            v166 = 0.1;
            v167 = 1;
            v169 = true;
        end;
        local l_Tool_0 = v0:FindFirstChildOfClass("Tool");
        if l_Tool_0 and l_Tool_0:FindFirstChild("Handle") then
            local v171 = v162(l_Tool_0);
            if v171 then
                v78 = v171.Value;
                v171.Parent = nil;
                v79 = v165 + 0.3;
            end;
            if v79 < v165 then
                v79 = 0;
                v78 = "None";
            end;
            v158();
            return;
        else
            local _ = v127;
            if v130 ~= nil then
                v130:disconnect();
            end;
            v127 = "";
            v129 = nil;
            if v128 ~= nil then
                v128:Stop();
                v128:Destroy();
                v128 = nil;
            end;
            v78 = "None";
            v129 = nil;
            v79 = 0;
            return;
        end;
    end;
    l_Humanoid_0.Died:connect(v145);
    l_Humanoid_0.Running:connect(v144);
    l_Humanoid_0.Jumping:connect(v146);
    l_Humanoid_0.Climbing:connect(v149);
    l_Humanoid_0.GettingUp:connect(v150);
    l_Humanoid_0.FreeFalling:connect(v151);
    l_Humanoid_0.FallingDown:connect(v152);
    l_Humanoid_0.Seated:connect(v153);
    l_Humanoid_0.PlatformStanding:connect(v154);
    l_Humanoid_0.Swimming:connect(v157);
    game:GetService("Players").LocalPlayer.Chatted:connect(function(v174) --[[ Line: 761 ]]
        -- upvalues: v3 (ref), v23 (copy), v102 (ref), l_Humanoid_0 (copy)
        local v175 = "";
        if string.sub(v174, 1, 3) == "/e " then
            v175 = string.sub(v174, 4);
        elseif string.sub(v174, 1, 7) == "/emote " then
            v175 = string.sub(v174, 8);
        end;
        if v3 == "Standing" and v23[v175] ~= nil then
            v102(v175, 0.1, l_Humanoid_0);
        end;
    end);
    if v11 then
        v1:WaitForChild("PlayEmote").OnInvoke = function(v176) --[[ Line: 776 ]]
            -- upvalues: v3 (ref), v23 (copy), v102 (ref), l_Humanoid_0 (copy), l_status_1 (ref), v15 (ref), v117 (copy), v81 (ref)
            if v3 ~= "Standing" then
                return;
            elseif v23[v176] ~= nil then
                v102(v176, 0.1, l_Humanoid_0);
                if l_status_1 then
                    return true, v15;
                else
                    return true;
                end;
            elseif typeof(v176) == "Instance" and v176:IsA("Animation") then
                local l_l_Humanoid_0_0 = l_Humanoid_0;
                v117(v176, v176.Name, 0.1, l_l_Humanoid_0_0);
                v81 = true;
                if l_status_1 then
                    return true, v15;
                else
                    return true;
                end;
            else
                return false;
            end;
        end;
    end;
    v102("idle", 0.1, l_Humanoid_0);
    v3 = "Standing";
    while v0.Parent ~= nil do
        local _, v179 = wait(0.1);
        v173(v179);
    end;
end;