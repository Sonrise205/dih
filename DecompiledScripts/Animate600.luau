local l_Parent_0 = script.Parent;
local l_Torso_0 = l_Parent_0:WaitForChild("Torso");
local v2 = l_Torso_0:WaitForChild("Right Shoulder");
local v3 = l_Torso_0:WaitForChild("Left Shoulder");
local v4 = l_Torso_0:WaitForChild("Right Hip");
local v5 = l_Torso_0:WaitForChild("Left Hip");
local _ = l_Torso_0:WaitForChild("Neck");
local l_Humanoid_0 = l_Parent_0:WaitForChild("Humanoid");
local v8 = "Standing";
local v9 = "";
local v10 = nil;
local v11 = nil;
local v12 = nil;
local v13 = 1;
local v14 = {};
local v15 = {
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
local v16 = {
    "dance1", 
    "dance2", 
    "dance3"
};
local v17 = {
    wave = false, 
    point = false, 
    dance1 = true, 
    dance2 = true, 
    dance3 = true, 
    laugh = false, 
    cheer = false
};
configureAnimationSet = function(v18, v19) --[[ Line: 83 ]] --[[ Name: configureAnimationSet ]]
    -- upvalues: v14 (copy)
    if v14[v18] ~= nil then
        for _, v21 in pairs(v14[v18].connections) do
            v21:disconnect();
        end;
    end;
    v14[v18] = {};
    v14[v18].count = 0;
    v14[v18].totalWeight = 0;
    v14[v18].connections = {};
    local l_script_FirstChild_0 = script:FindFirstChild(v18);
    if l_script_FirstChild_0 ~= nil then
        table.insert(v14[v18].connections, l_script_FirstChild_0.ChildAdded:connect(function(_) --[[ Line: 98 ]]
            -- upvalues: v18 (copy), v19 (copy)
            configureAnimationSet(v18, v19);
        end));
        table.insert(v14[v18].connections, l_script_FirstChild_0.ChildRemoved:connect(function(_) --[[ Line: 99 ]]
            -- upvalues: v18 (copy), v19 (copy)
            configureAnimationSet(v18, v19);
        end));
        local v25 = 1;
        for _, v27 in pairs(l_script_FirstChild_0:GetChildren()) do
            if v27:IsA("Animation") then
                table.insert(v14[v18].connections, v27.Changed:connect(function(_) --[[ Line: 103 ]]
                    -- upvalues: v18 (copy), v19 (copy)
                    configureAnimationSet(v18, v19);
                end));
                v14[v18][v25] = {};
                v14[v18][v25].anim = v27;
                local l_Weight_0 = v27:FindFirstChild("Weight");
                if l_Weight_0 == nil then
                    v14[v18][v25].weight = 1;
                else
                    v14[v18][v25].weight = l_Weight_0.Value;
                end;
                v14[v18].count = v14[v18].count + 1;
                v14[v18].totalWeight = v14[v18].totalWeight + v14[v18][v25].weight;
                v25 = v25 + 1;
            end;
        end;
    end;
    if v14[v18].count <= 0 then
        for v30, v31 in pairs(v19) do
            v14[v18][v30] = {};
            v14[v18][v30].anim = Instance.new("Animation");
            v14[v18][v30].anim.Name = v18;
            v14[v18][v30].anim.AnimationId = v31.id;
            v14[v18][v30].weight = v31.weight;
            v14[v18].count = v14[v18].count + 1;
            v14[v18].totalWeight = v14[v18].totalWeight + v31.weight;
        end;
    end;
end;
scriptChildModified = function(v32) --[[ Line: 136 ]] --[[ Name: scriptChildModified ]]
    -- upvalues: v15 (copy)
    local v33 = v15[v32.Name];
    if v33 ~= nil then
        configureAnimationSet(v32.Name, v33);
    end;
end;
script.ChildAdded:connect(scriptChildModified);
script.ChildRemoved:connect(scriptChildModified);
for v34, v35 in pairs(v15) do
    configureAnimationSet(v34, v35);
end;
local v36 = "None";
local v37 = 0;
local v38 = 0;
stopAllAnimations = function() --[[ Line: 166 ]] --[[ Name: stopAllAnimations ]]
    -- upvalues: v9 (ref), v17 (copy), v10 (ref), v12 (ref), v11 (ref)
    local l_v9_0 = v9;
    if v17[l_v9_0] ~= nil and v17[l_v9_0] == false then
        l_v9_0 = "idle";
    end;
    v9 = "";
    v10 = nil;
    if v12 ~= nil then
        v12:disconnect();
    end;
    if v11 ~= nil then
        v11:Stop();
        v11:Destroy();
        v11 = nil;
    end;
    return l_v9_0;
end;
setAnimationSpeed = function(v40) --[[ Line: 188 ]] --[[ Name: setAnimationSpeed ]]
    -- upvalues: v13 (ref), v11 (ref)
    if v40 ~= v13 then
        v13 = v40;
        v11:AdjustSpeed(v13);
    end;
end;
keyFrameReachedFunc = function(v41) --[[ Line: 195 ]] --[[ Name: keyFrameReachedFunc ]]
    -- upvalues: v9 (ref), v17 (copy), v13 (ref), l_Humanoid_0 (copy)
    if v41 == "End" then
        local l_v9_1 = v9;
        if v17[l_v9_1] ~= nil and v17[l_v9_1] == false then
            l_v9_1 = "idle";
        end;
        local l_v13_0 = v13;
        playAnimation(l_v9_1, 0, l_Humanoid_0);
        setAnimationSpeed(l_v13_0);
    end;
end;
playAnimation = function(v44, v45, v46) --[[ Line: 211 ]] --[[ Name: playAnimation ]]
    -- upvalues: v14 (copy), v10 (ref), v11 (ref), v13 (ref), v9 (ref), v12 (ref)
    local v47 = math.random(1, v14[v44].totalWeight);
    local _ = v47;
    local v49 = 1;
    while v14[v44][v49].weight < v47 do
        v47 = v47 - v14[v44][v49].weight;
        v49 = v49 + 1;
    end;
    local l_anim_0 = v14[v44][v49].anim;
    if l_anim_0 ~= v10 then
        if v11 ~= nil then
            v11:Stop(v45);
            v11:Destroy();
        end;
        v13 = 1;
        v11 = v46:LoadAnimation(l_anim_0);
        v11.Priority = Enum.AnimationPriority.Core;
        v11:Play(v45);
        v9 = v44;
        v10 = l_anim_0;
        if v12 ~= nil then
            v12:disconnect();
        end;
        v12 = v11.KeyframeReached:connect(keyFrameReachedFunc);
    end;
end;
local v51 = "";
local v52 = nil;
local v53 = nil;
local v54 = nil;
toolKeyFrameReachedFunc = function(v55) --[[ Line: 260 ]] --[[ Name: toolKeyFrameReachedFunc ]]
    -- upvalues: v51 (ref), l_Humanoid_0 (copy)
    if v55 == "End" then
        playToolAnimation(v51, 0, l_Humanoid_0);
    end;
end;
playToolAnimation = function(v56, v57, v58, v59) --[[ Line: 268 ]] --[[ Name: playToolAnimation ]]
    -- upvalues: v14 (copy), v53 (ref), v52 (ref), v51 (ref), v54 (ref)
    local v60 = math.random(1, v14[v56].totalWeight);
    local _ = v60;
    local v62 = 1;
    while v14[v56][v62].weight < v60 do
        v60 = v60 - v14[v56][v62].weight;
        v62 = v62 + 1;
    end;
    local l_anim_1 = v14[v56][v62].anim;
    if v53 ~= l_anim_1 then
        if v52 ~= nil then
            v52:Stop();
            v52:Destroy();
            v57 = 0;
        end;
        v52 = v58:LoadAnimation(l_anim_1);
        if v59 then
            v52.Priority = v59;
        end;
        v52:Play(v57);
        v51 = v56;
        v53 = l_anim_1;
        v54 = v52.KeyframeReached:connect(toolKeyFrameReachedFunc);
    end;
end;
stopToolAnimations = function() --[[ Line: 303 ]] --[[ Name: stopToolAnimations ]]
    -- upvalues: v51 (ref), v54 (ref), v53 (ref), v52 (ref)
    local l_v51_0 = v51;
    if v54 ~= nil then
        v54:disconnect();
    end;
    v51 = "";
    v53 = nil;
    if v52 ~= nil then
        v52:Stop();
        v52:Destroy();
        v52 = nil;
    end;
    return l_v51_0;
end;
onRunning = function(v65) --[[ Line: 326 ]] --[[ Name: onRunning ]]
    -- upvalues: l_Humanoid_0 (copy), v10 (ref), v8 (ref), v17 (copy), v9 (ref)
    if v65 > 0.01 then
        playAnimation("walk", 0.1, l_Humanoid_0);
        if v10 and v10.AnimationId == "http://www.roblox.com/asset/?id=180426354" then
            setAnimationSpeed(v65 / 14.5);
        end;
        v8 = "Running";
        return;
    else
        if v17[v9] == nil then
            playAnimation("idle", 0.1, l_Humanoid_0);
            v8 = "Standing";
        end;
        return;
    end;
end;
onDied = function() --[[ Line: 341 ]] --[[ Name: onDied ]]
    -- upvalues: v8 (ref)
    v8 = "Dead";
end;
onJumping = function() --[[ Line: 345 ]] --[[ Name: onJumping ]]
    -- upvalues: l_Humanoid_0 (copy), v38 (ref), v8 (ref)
    playAnimation("jump", 0.1, l_Humanoid_0);
    v38 = 0.3;
    v8 = "Jumping";
end;
onClimbing = function(v66) --[[ Line: 351 ]] --[[ Name: onClimbing ]]
    -- upvalues: l_Humanoid_0 (copy), v8 (ref)
    playAnimation("climb", 0.1, l_Humanoid_0);
    setAnimationSpeed(v66 / 12);
    v8 = "Climbing";
end;
onGettingUp = function() --[[ Line: 357 ]] --[[ Name: onGettingUp ]]
    -- upvalues: v8 (ref)
    v8 = "GettingUp";
end;
onFreeFall = function() --[[ Line: 361 ]] --[[ Name: onFreeFall ]]
    -- upvalues: v38 (ref), l_Humanoid_0 (copy), v8 (ref)
    if v38 <= 0 then
        playAnimation("fall", 0.3, l_Humanoid_0);
    end;
    v8 = "FreeFall";
end;
onFallingDown = function() --[[ Line: 368 ]] --[[ Name: onFallingDown ]]
    -- upvalues: v8 (ref)
    v8 = "FallingDown";
end;
onSeated = function() --[[ Line: 372 ]] --[[ Name: onSeated ]]
    -- upvalues: v8 (ref)
    v8 = "Seated";
end;
onPlatformStanding = function() --[[ Line: 376 ]] --[[ Name: onPlatformStanding ]]
    -- upvalues: v8 (ref)
    v8 = "PlatformStanding";
end;
onSwimming = function(v67) --[[ Line: 380 ]] --[[ Name: onSwimming ]]
    -- upvalues: v8 (ref)
    if v67 > 0 then
        v8 = "Running";
        return;
    else
        v8 = "Standing";
        return;
    end;
end;
getTool = function() --[[ Line: 388 ]] --[[ Name: getTool ]]
    -- upvalues: l_Parent_0 (copy)
    for _, v69 in ipairs(l_Parent_0:GetChildren()) do
        if v69.className == "Tool" then
            return v69;
        end;
    end;
    return nil;
end;
getToolAnim = function(v70) --[[ Line: 395 ]] --[[ Name: getToolAnim ]]
    for _, v72 in ipairs(v70:GetChildren()) do
        if v72.Name == "toolanim" and v72.className == "StringValue" then
            return v72;
        end;
    end;
    return nil;
end;
animateTool = function() --[[ Line: 404 ]] --[[ Name: animateTool ]]
    -- upvalues: v36 (ref), l_Humanoid_0 (copy)
    if v36 == "None" then
        playToolAnimation("toolnone", 0.1, l_Humanoid_0, Enum.AnimationPriority.Idle);
        return;
    elseif v36 == "Slash" then
        playToolAnimation("toolslash", 0, l_Humanoid_0, Enum.AnimationPriority.Action);
        return;
    elseif v36 == "Lunge" then
        playToolAnimation("toollunge", 0, l_Humanoid_0, Enum.AnimationPriority.Action);
        return;
    else
        return;
    end;
end;
moveSit = function() --[[ Line: 422 ]] --[[ Name: moveSit ]]
    -- upvalues: v2 (copy), v3 (copy), v4 (copy), v5 (copy)
    v2.MaxVelocity = 0.15;
    v3.MaxVelocity = 0.15;
    v2:SetDesiredAngle(1.57);
    v3:SetDesiredAngle(-1.57);
    v4:SetDesiredAngle(1.57);
    v5:SetDesiredAngle(-1.57);
end;
local v73 = 0;
move = function(v74) --[[ Line: 433 ]] --[[ Name: move ]]
    -- upvalues: v73 (ref), v38 (ref), v8 (ref), l_Humanoid_0 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v36 (ref), v37 (ref), v53 (ref)
    local v75 = 1;
    local v76 = 1;
    local v77 = v74 - v73;
    v73 = v74;
    local v78 = false;
    if v38 > 0 then
        v38 = v38 - v77;
    end;
    if v8 == "FreeFall" and v38 <= 0 then
        playAnimation("fall", 0.3, l_Humanoid_0);
    elseif v8 == "Seated" then
        playAnimation("sit", 0.5, l_Humanoid_0);
        return;
    elseif v8 == "Running" then
        playAnimation("walk", 0.1, l_Humanoid_0);
    elseif v8 == "Dead" or v8 == "GettingUp" or v8 == "FallingDown" or v8 == "Seated" or v8 == "PlatformStanding" then
        stopAllAnimations();
        v75 = 0.1;
        v76 = 1;
        v78 = true;
    end;
    if v78 then
        local v79 = v75 * math.sin(v74 * v76);
        v2:SetDesiredAngle(v79 + 0);
        v3:SetDesiredAngle(v79 - 0);
        v4:SetDesiredAngle(-v79);
        v5:SetDesiredAngle(-v79);
    end;
    local v80 = getTool();
    if v80 and v80:FindFirstChild("Handle") then
        local v81 = getToolAnim(v80);
        if v81 then
            v36 = v81.Value;
            v81.Parent = nil;
            v37 = v74 + 0.3;
        end;
        if v37 < v74 then
            v37 = 0;
            v36 = "None";
        end;
        animateTool();
        return;
    else
        stopToolAnimations();
        v36 = "None";
        v53 = nil;
        v37 = 0;
        return;
    end;
end;
l_Humanoid_0.Died:connect(onDied);
l_Humanoid_0.Running:connect(onRunning);
l_Humanoid_0.Jumping:connect(onJumping);
l_Humanoid_0.Climbing:connect(onClimbing);
l_Humanoid_0.GettingUp:connect(onGettingUp);
l_Humanoid_0.FreeFalling:connect(onFreeFall);
l_Humanoid_0.FallingDown:connect(onFallingDown);
l_Humanoid_0.Seated:connect(onSeated);
l_Humanoid_0.PlatformStanding:connect(onPlatformStanding);
l_Humanoid_0.Swimming:connect(onSwimming);
game:GetService("Players").LocalPlayer.Chatted:connect(function(v82) --[[ Line: 510 ]]
    -- upvalues: v16 (copy), v8 (ref), v17 (copy), l_Humanoid_0 (copy)
    local v83 = "";
    if v82 == "/e dance" then
        v83 = v16[math.random(1, #v16)];
    elseif string.sub(v82, 1, 3) == "/e " then
        v83 = string.sub(v82, 4);
    elseif string.sub(v82, 1, 7) == "/emote " then
        v83 = string.sub(v82, 8);
    end;
    if v8 == "Standing" and v17[v83] ~= nil then
        playAnimation(v83, 0.1, l_Humanoid_0);
    end;
end);
playAnimation("idle", 0.1, l_Humanoid_0);
v8 = "Standing";
while l_Parent_0.Parent ~= nil do
    local _, v85 = wait(0.1);
    move(v85);
end;