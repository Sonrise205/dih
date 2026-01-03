replicatedStorage = game:GetService("ReplicatedStorage");
players = game:GetService("Players");
debris = game:GetService("Debris");
tweenService = game:GetService("TweenService");
runService = game:GetService("RunService");
renderStepped = runService.Heartbeat;
ourPlayer = players.LocalPlayer;
ti = TweenInfo.new(2);
v3down = Vector3.new(0, -50, 0, 0);
stuff = workspace:WaitForChild("Stuff");
workspaceFolder = workspace:WaitForChild("Lobby"):WaitForChild("CHOOCHOO2ELECTRICBOOGALOO");
storageFolder = replicatedStorage:WaitForChild("CHOOCHOO2ELECTRICBOOGALOO");
baseTrain = storageFolder:WaitForChild("Train");
baseTracks = storageFolder:WaitForChild("Tracks10y");
mrandom = math.random;
mmin = math.min;
mrad = math.rad;
partystuff = replicatedStorage:WaitForChild("partystuff");
fireworkBase = partystuff:WaitForChild("firework");
fColors = {
    Color3.new(1, 0, 0), 
    Color3.new(0, 1, 0), 
    Color3.new(0, 0.3, 1), 
    Color3.new(1, 0, 1), 
    Color3.new(1, 1, 0), 
    Color3.new(0, 1, 1), 
    Color3.new(1, 1, 1)
};
Firework = function(v0, v1) --[[ Line: 26 ]] --[[ Name: Firework ]]
    v1 = v1 or 10;
    local v2 = fireworkBase:Clone();
    v2.CFrame = v0;
    local v3 = fColors[mrandom(1, #fColors)];
    local v4 = ColorSequence.new({
        ColorSequenceKeypoint.new(0, v3), 
        ColorSequenceKeypoint.new(1, v3)
    });
    v2.AFX.Water.Color = v4;
    v2.AFX.P1.Color = v4;
    v2.AFX.Rayssmall.Color = v4;
    v2.Name = "f";
    v2.fireworkWhistle.Volume = mrandom(5, 75) / 100;
    v2.fireworkWhistle.Pitch = 0.97 + mrandom() * 0.12;
    v2.fireworkWhistle:Play();
    v2.Parent = workspace.Stuff;
    local v5 = CFrame.Angles(0, 0, mrad(mrandom(0, 359))) * CFrame.Angles(mrad(mrandom(0, 15)), 0, 0);
    local v6 = v5 * CFrame.new(0, 0, -v1);
    local v7 = 0;
    local v8 = 0;
    local v9 = mrandom(5, 7) / 12;
    while v8 < 1 do
        v8 = mmin(1, v8 + v7 / v9);
        v2.CFrame = (v0 * v5):Lerp(v0 * v5 * v6, v8);
        v7 = renderStepped:Wait();
    end;
    local v10 = v2["firework" .. mrandom(1, 3)];
    v10.Pitch = 0.96 + mrandom() * 0.08;
    v10:Play();
    v2.fireworkCrackle.Volume = mrandom(1, 3) == 1 and 0.8 or 0;
    v2.fireworkCrackle:Play();
    v2.AFX.Water.Enabled = false;
    v2.AFX.P1:Emit(25);
    v2.AFX.Rayssmall:Emit(1);
    task.wait(2);
    v2:Destroy();
end;
bezierPoint = function(v11, v12, v13, v14, v15) --[[ Line: 63 ]] --[[ Name: bezierPoint ]]
    local v16 = 1 - v15;
    return v16 ^ 3 * v11 + 3 * v16 ^ 2 * v15 * v12 + 3 * v16 * v15 ^ 2 * v13 + v15 ^ 3 * v14;
end;
speed = 6;
trackOffset = -8;
trackDistanceMax = 50;
trackDistanceMin = 25;
trackDistanceMid = trackDistanceMax - trackDistanceMin;
totalDistance = 0;
segments = nil;
totalTime = 0;
lastBackHandle = nil;
accumulatedTime = 0;
bezierData = nil;
activeTrack = nil;
generateTrack = function(v17) --[[ Line: 81 ]] --[[ Name: generateTrack ]]
    if v17 then
        activeTrack = baseTracks["Track" .. v17];
    else
        local l_baseTracks_Children_0 = baseTracks:GetChildren();
        activeTrack = l_baseTracks_Children_0[Random.new(tick()):NextInteger(1, #l_baseTracks_Children_0)];
    end;
    totalDistance = 0;
    segments = {};
    for _, v20 in ipairs(activeTrack.Track:GetChildren()) do
        local v21 = tonumber((string.sub(v20.Name, 13)));
        segments[v21] = v20;
        totalDistance = totalDistance + v20:GetAttribute("arcLength");
    end;
    totalTime = totalDistance / speed;
    lastBackHandle = nil;
    accumulatedTime = 0;
    bezierData = {};
    for _, v23 in ipairs(segments) do
        local v24 = v23:GetAttribute("arcLength") / speed;
        accumulatedTime = accumulatedTime + v24;
        bezierData[v23] = {
            (lastBackHandle or v23.Handle_Back).Position, 
            v23.Handle_Control1.Position, 
            v23.Handle_Control2.Position, 
            v23.Handle_Front.Position
        };
        lastBackHandle = v23.Handle_Front;
    end;
end;
getTotalTrackTime = function(v25) --[[ Line: 111 ]] --[[ Name: getTotalTrackTime ]]
    local v26 = baseTracks["Track" .. v25];
    totalDistance = 0;
    segments = {};
    for _, v28 in ipairs(v26.Track:GetChildren()) do
        local v29 = tonumber((string.sub(v28.Name, 13)));
        segments[v29] = v28;
        totalDistance = totalDistance + v28:GetAttribute("arcLength");
    end;
    totalTime = totalDistance / speed;
    return totalTime;
end;
samples = 100;
getValues = function(v30, v31) --[[ Line: 125 ]] --[[ Name: getValues ]]
    local v32 = {
        0
    };
    local v33 = {
        0
    };
    local l_FirstChild_0 = activeTrack.Track:FindFirstChild("trackSegment" .. v31 - 1);
    local v35 = l_FirstChild_0 and l_FirstChild_0.Handle_Front.Position or v30.Handle_Back.Position;
    local l_Position_0 = v30.Handle_Control1.Position;
    local l_Position_1 = v30.Handle_Control2.Position;
    local l_Position_2 = v30.Handle_Front.Position;
    local v39 = bezierPoint(v35, l_Position_0, l_Position_1, l_Position_2, 0);
    local v40 = 0;
    for v41 = 1, samples do
        local v42 = v41 / samples;
        local v43 = bezierPoint(v35, l_Position_0, l_Position_1, l_Position_2, v42);
        v40 = v40 + (v43 - v39).Magnitude;
        v32[v41 + 1] = v40;
        v33[v41 + 1] = v42;
        v39 = v43;
    end;
    return v32, v33, v40;
end;
GetTrackSegment = function(v44, v45, v46, v47, v48) --[[ Line: 147 ]] --[[ Name: GetTrackSegment ]]
    local v49 = v46[v47];
    for v50 = v45 or 1, #segments do
        local v51 = segments[v50];
        local _ = v51:GetAttribute("arcLength");
        if v44 < v51:GetAttribute("totalLength") then
            if not v49 or v49[1] ~= v51 then
                local v53, v54, v55 = getValues(v51, v50);
                local v56 = {
                    folder = v51, 
                    arcLengths = v53, 
                    tValues = v54, 
                    totalLength = v55
                };
                if v48 then
                    local v57 = v51.parts:Clone();
                    local l_v57_Children_0 = v57:GetChildren();
                    for _, v60 in ipairs(l_v57_Children_0) do
                        v60.Transparency = 1;
                    end;
                    v57.Parent = workspaceFolder;
                    v56.physical = v57;
                    v56.parts = l_v57_Children_0;
                    v56.tweening = {};
                    debris:AddItem(v57, 30);
                end;
                v46[v47] = {
                    v51, 
                    v56
                };
                return v56, v50;
            else
                return v49[2], v50;
            end;
        end;
    end;
end;
GetTrackSegments = function(v61, v62, v63, v64) --[[ Line: 183 ]] --[[ Name: GetTrackSegments ]]
    v64 = v64 or 6;
    local v65 = nil;
    local v66 = 0;
    for v67 = v62 or 1, #segments do
        local v68 = segments[v67];
        if v61 < v68:GetAttribute("totalLength") then
            v66 = v66 + 1;
            if #v63 < v64 or v63[v66][1] ~= v68 then
                v65 = v65 or v67;
                if v63[v66] then
                    v63[v66][2].physical:Destroy();
                end;
                local v69, v70, v71 = getValues(v68, v67);
                local v72 = {
                    folder = v68, 
                    arcLengths = v69, 
                    tValues = v70, 
                    totalLength = v71
                };
                local v73 = v68.parts:Clone();
                local l_v73_Children_0 = v73:GetChildren();
                for _, v76 in ipairs(l_v73_Children_0) do
                    v76.Transparency = 1;
                end;
                v73.Parent = workspaceFolder;
                v72.physical = v73;
                v72.parts = l_v73_Children_0;
                v72.tweening = {};
                v63[v66] = {
                    v68, 
                    v72
                };
            end;
        end;
        if v64 <= v66 then
            break;
        end;
    end;
    return v63, v65 or v62;
end;
mmax = math.max;
mfloor = math.floor;
getTFromArcLength = function(v77, v78, v79, v80) --[[ Line: 225 ]] --[[ Name: getTFromArcLength ]]
    if v77 <= 0 then
        return 0;
    elseif v80 <= v77 then
        return 1;
    else
        local v81 = 1;
        local v82 = #v78;
        while v81 < v82 do
            local v83 = mfloor((v81 + v82) / 2);
            if v78[v83] < v77 then
                v81 = v83 + 1;
            else
                v82 = v83;
            end;
        end;
        local v84 = mmax(v81 - 1, 1);
        local v85 = v78[v84];
        local v86 = v78[v84 + 1];
        local v87 = v79[v84];
        local v88 = v79[v84 + 1];
        return v87 + (v77 - v85) / (v86 - v85) * (v88 - v87);
    end;
end;
mclamp = math.clamp;
Run = function(v89) --[[ Line: 247 ]] --[[ Name: Run ]]
    generateTrack();
    local v90 = baseTrain:Clone();
    local v91 = {
        v90.a, 
        v90.b, 
        v90.c, 
        v90.d
    };
    local l_Magnitude_0 = (v91[4].PrimaryPart.Position - v91[3].PrimaryPart.Position).Magnitude;
    local l_Magnitude_1 = (v91[4].PrimaryPart.Position - v91[2].PrimaryPart.Position).Magnitude;
    local v94 = {
        (v91[4].PrimaryPart.Position - v91[1].PrimaryPart.Position).Magnitude / speed, 
        l_Magnitude_1 / speed, 
        l_Magnitude_0 / speed, 
        0
    };
    local v95 = {};
    for v96, v97 in ipairs(v91) do
        v95[v96] = {};
        local l_PrimaryPart_0 = v97.PrimaryPart;
        for _, v100 in ipairs(v97:GetDescendants()) do
            if v100:IsA("BasePart") and v100 ~= l_PrimaryPart_0 then
                v95[v96][v100] = l_PrimaryPart_0.CFrame:ToObjectSpace(v100.CFrame);
            end;
        end;
    end;
    local l_Sound_0 = Instance.new("Sound");
    l_Sound_0.SoundId = "rbxassetid://138884017744308";
    l_Sound_0.Volume = 1;
    l_Sound_0.Parent = v91[1].PrimaryPart;
    l_Sound_0.RollOffMaxDistance = 50;
    l_Sound_0.RollOffMode = Enum.RollOffMode.Linear;
    l_Sound_0:Play();
    v90.Parent = workspaceFolder;
    l_Sound_0 = nil;
    local v102 = nil;
    local v103 = nil;
    local function v107() --[[ Line: 290 ]] --[[ Name: RaycastMovement ]]
        -- upvalues: v103 (ref), v102 (ref), l_Sound_0 (ref)
        if not v103 or not v102 or not v102.Parent then
            if ourPlayer.Character and ourPlayer.Character:FindFirstChild("HumanoidRootPart") then
                v102 = ourPlayer.Character.HumanoidRootPart;
                v103 = RaycastParams.new();
                v103.FilterType = Enum.RaycastFilterType.Exclude;
                v103.FilterDescendantsInstances = {
                    ourPlayer.Character, 
                    stuff
                };
            else
                return;
            end;
        end;
        local v104 = workspace:Raycast(v102.Position, v3down, v103);
        if v104 and v104.Instance and v104.Instance.Name == "rayIxxXxXxx" then
            local l_Instance_0 = v104.Instance;
            if l_Sound_0 == nil then
                l_Sound_0 = l_Instance_0.CFrame;
            end;
            local v106 = l_Instance_0.CFrame * l_Sound_0:Inverse();
            l_Sound_0 = l_Instance_0.CFrame;
            v102.CFrame = v106 * v102.CFrame;
            return;
        else
            l_Sound_0 = nil;
            return;
        end;
    end;
    local v108 = activeTrack.entrance:Clone();
    v108.Parent = workspaceFolder;
    local v109 = activeTrack.exit:Clone();
    v109.Parent = workspaceFolder;
    local function _(v110, v111) --[[ Line: 320 ]] --[[ Name: setTransparency ]]
        local l_Magnitude_2 = (v110.Position - v111).Magnitude;
        v110.Transparency = 1 - mclamp((trackDistanceMax - l_Magnitude_2) / trackDistanceMid, 0, 1);
        if v110:FindFirstChild("ParticleEmitter") then
            v110.ParticleEmitter.Enabled = v110.Transparency == 0;
        end;
    end;
    runService:BindToRenderStep("RayStep", Enum.RenderPriority.Input.Value, v107);
    local v114 = {};
    local v115 = {};
    local v116 = {};
    local v117 = {};
    local v118 = true;
    while v118 and v90.Parent do
        local v119 = math.min(totalTime, workspace.DistributedGameTime - v89);
        local _ = totalTime / v119;
        for v121, v122 in ipairs(v91) do
            local l_PrimaryPart_1 = v122.PrimaryPart;
            local v124 = (v119 + v94[v121]) * speed;
            local v125 = v116[v121] or 1;
            local v126, v127 = GetTrackSegment(v124, v125, v114, v121);
            if not v126 then
                v118 = false;
                break;
            else
                local v128 = getTFromArcLength(v126.folder:GetAttribute("arcLength") - (v126.folder:GetAttribute("totalLength") - v124), v126.arcLengths, v126.tValues, v126.totalLength);
                local v129 = bezierData[v126.folder];
                local v130 = bezierPoint(v129[1], v129[2], v129[3], v129[4], v128);
                local v131 = v115[v121] or l_PrimaryPart_1.Position - l_PrimaryPart_1.CFrame.LookVector;
                if v131 == v130 then
                    v131 = v130 - l_PrimaryPart_1.CFrame.LookVector;
                end;
                local l_Unit_0 = (v130 - v131).Unit;
                local v133 = CFrame.new(v130, v130 + l_Unit_0);
                l_PrimaryPart_1.CFrame = v133;
                for v134, v135 in v95[v121] do
                    v134.CFrame = v133 * v135;
                end;
                v116[v121] = v127;
                v115[v121] = l_PrimaryPart_1.Position;
            end;
        end;
        if v118 then
            local v136 = (v119 + trackOffset) * speed;
            local v137 = v116[5] or 1;
            local v138, _ = GetTrackSegments(v136, v137, v117);
            local l_Position_3 = v91[2].PrimaryPart.Position;
            for _, v142 in ipairs(v138) do
                if v142 and v142[2] then
                    for _, v144 in ipairs(v142[2].parts) do
                        local l_Magnitude_3 = (v144.Position - l_Position_3).Magnitude;
                        v144.Transparency = 1 - mclamp((trackDistanceMax - l_Magnitude_3) / trackDistanceMid, 0, 1);
                        if v144:FindFirstChild("ParticleEmitter") then
                            v144.ParticleEmitter.Enabled = v144.Transparency == 0;
                        end;
                    end;
                end;
            end;
            local l_Magnitude_4 = (v108.Position - l_Position_3).Magnitude;
            v108.Transparency = 1 - mclamp((trackDistanceMax - l_Magnitude_4) / trackDistanceMid, 0, 1);
            if v108:FindFirstChild("ParticleEmitter") then
                v108.ParticleEmitter.Enabled = v108.Transparency == 0;
            end;
            l_Magnitude_4 = (v109.Position - l_Position_3).Magnitude;
            v109.Transparency = 1 - mclamp((trackDistanceMax - l_Magnitude_4) / trackDistanceMid, 0, 1);
            if v109:FindFirstChild("ParticleEmitter") then
                v109.ParticleEmitter.Enabled = v109.Transparency == 0;
            end;
        else
            for _, v148 in ipairs(v117) do
                v148[2].physical:Destroy();
            end;
        end;
        renderStepped:Wait();
    end;
    v108:Destroy();
    v109:Destroy();
    runService:UnbindFromRenderStep("RayStep");
    v90:Destroy();
end;
currentCount = workspaceFolder:GetAttribute("train");
CheckTrainTick = function() --[[ Line: 413 ]] --[[ Name: CheckTrainTick ]]
    local l_workspaceFolder_Attribute_0 = workspaceFolder:GetAttribute("train");
    if l_workspaceFolder_Attribute_0 ~= 0 then
        local l_workspaceFolder_Attribute_1 = workspaceFolder:GetAttribute("track");
        if getTotalTrackTime(l_workspaceFolder_Attribute_1) > workspace.DistributedGameTime - l_workspaceFolder_Attribute_0 then
            Run(l_workspaceFolder_Attribute_0, l_workspaceFolder_Attribute_1);
        end;
    end;
end;
return function(_) --[[ Line: 424 ]]
    workspaceFolder:GetAttributeChangedSignal("train"):Connect(CheckTrainTick);
    CheckTrainTick();
end;