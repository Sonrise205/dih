replicatedStorage = game:GetService("ReplicatedStorage");
httpService = game:GetService("HttpService");
runService = game:GetService("RunService");
ts = game:GetService("TweenService");
startergui = game:GetService("StarterGui");
renderStepped = runService.RenderStepped;
camera = workspace.CurrentCamera;
lobbyQuestStuff = workspace:WaitForChild("Lobby"):WaitForChild("QuestStuff");
storageQuestStuff = replicatedStorage:WaitForChild("questStuff");
invoker = storageQuestStuff:WaitForChild("questInvoker");
cutsceneRemote = storageQuestStuff:WaitForChild("cutsceneHandler");
cutsceneGuiBase = storageQuestStuff:WaitForChild("CutsceneGui");
localNPCs = storageQuestStuff:WaitForChild("LocalNPCs");
easing = require(replicatedStorage:WaitForChild("Easing"));
v3n = Vector3.new;
udimScale = UDim2.fromScale;
clamp = math.clamp;
spd = 0.4;
r = 0;
currentMarkers = {};
markerImages = {
    ["0"] = {
        "rbxassetid://13676451311", 
        1
    }, 
    ["1"] = {
        "rbxassetid://13676451094", 
        0.66666666666667
    }, 
    ["2"] = {
        "rbxassetid://13676451094", 
        1
    }
};
animateMarkers = function(v0) --[[ Line: 31 ]] --[[ Name: animateMarkers ]]
    r = r + spd * v0;
    local v1 = clamp(r % 2, 0, 2);
    local v2 = v1 > 1 and 1 - (v1 - 1) or v1;
    v1 = inOutSine(v2, 0, 1, 1);
    v2 = clamp(r * 5 % 2, 0, 2);
    local v3 = v2 > 1 and 1 - (v2 - 1) or v2;
    v2 = inOutSine(v3, 0, 1, 1);
    for _, v5 in currentMarkers do
        v5.StudsOffsetWorldSpace = v3n(0, 2.4 + 0.2 * v1, 0);
        local v6 = 0.6 + v2 * 0.05;
        v5.marker1.Size = udimScale(v6, v6);
        local l_glow_0 = v5.glow;
        l_glow_0.Rotation = l_glow_0.Rotation + 60 * v0;
    end;
end;
questList = {};
for _, v9 in next, storageQuestStuff:WaitForChild("QuestList"):GetChildren() do
    questList[v9.Name] = {
        require(v9), 
        v9:GetAttribute("isEnabled")
    };
end;
inOutSine = easing.inOutSine;
return function(v10) --[[ Line: 53 ]]
    task.spawn(function() --[[ Line: 54 ]]
        for _, v12 in ipairs(localNPCs:GetChildren()) do
            v12.Parent = lobbyQuestStuff.NPCs;
        end;
    end);
    local l_hideprompts_0 = v10:WaitForChild("hideprompts");
    local l_hidebackpack_0 = v10:WaitForChild("hidebackpack");
    local function v21(v15, v16, v17, v18) --[[ Line: 61 ]] --[[ Name: setMarker ]]
        -- upvalues: v10 (copy)
        local l_QuestMarkers_0 = v10.PlayerGui:FindFirstChild("QuestMarkers");
        if not l_QuestMarkers_0 then
            l_QuestMarkers_0 = Instance.new("ScreenGui");
            l_QuestMarkers_0.Name = "QuestMarkers";
            l_QuestMarkers_0.ResetOnSpawn = false;
            l_QuestMarkers_0.Parent = v10.PlayerGui;
        end;
        local v20 = currentMarkers[v15];
        if not v20 and v16 then
            v20 = storageQuestStuff.marker:Clone();
            v20.Enabled = true;
            v20.Adornee = v16.PrimaryPart;
            v20.Parent = l_QuestMarkers_0;
            currentMarkers[v15] = v20;
        end;
        if not v16 then
            v20:Destroy();
            currentMarkers[v15] = nil;
            return;
        elseif v17 == "-1" then
            v20.marker1.Image = "";
            v20.marker2.Visible = true;
            v20.Character.Visible = true;
            v20.Character.Text = "Lv. " .. v18;
            v20.glare.Visible = false;
            v20.glow.Visible = false;
            v20.core.Visible = false;
            return;
        else
            v20.marker1.Image = markerImages[v17][1];
            v20.marker1.ImageColor3 = Color3.new(markerImages[v17][2], markerImages[v17][2], markerImages[v17][2]);
            v20.marker2.Visible = false;
            v20.Character.Visible = false;
            if v17 == "0" or v17 == "2" then
                v20.glare.Visible = true;
                v20.glow.Visible = true;
                v20.core.Visible = true;
                return;
            else
                v20.glare.Visible = false;
                v20.glow.Visible = false;
                v20.core.Visible = false;
                return;
            end;
        end;
    end;
    local l_quests_0 = v10:WaitForChild("Misc"):WaitForChild("quests");
    local l_Level_0 = v10:WaitForChild("leaderstats"):WaitForChild("Level");
    local v24 = {};
    local function v55(v25) --[[ Line: 109 ]] --[[ Name: updateQuests ]]
        -- upvalues: l_quests_0 (copy), l_Level_0 (copy), v21 (copy), v24 (copy)
        local v26 = httpService:JSONDecode(l_quests_0.Value);
        if v25 then
            for v27, v28 in next, questList do
                if v28[2] then
                    local v29 = v26[v27];
                    v28[1].StartingFunc(v29);
                    if not v29 then
                        local v30 = lobbyQuestStuff.NPCs[v28[1].Steps[1].npc];
                        if v28[1].Requirement and l_Level_0.Value < v28[1].Requirement then
                            v21(v27, v30, "-1", v28[1].Requirement);
                        elseif v28[1].QuestRequirement then
                            local l_QuestRequirement_0 = v28[1].QuestRequirement;
                            if v26[l_QuestRequirement_0[1]] and v26[l_QuestRequirement_0[1]][1] >= l_QuestRequirement_0[2] then
                                v21(v27, v30, "0");
                            end;
                        else
                            v21(v27, v30, "0");
                        end;
                    elseif v29[1] ~= #v28[1].Steps or v29[2] ~= -1 then
                        local v32 = v28[1].Steps[v29[1]];
                        local v33 = lobbyQuestStuff.NPCs[v32.npc];
                        local v34 = v32.data:split(",");
                        local v35 = "2";
                        if v29[2] == -1 then
                            v35 = "0";
                        elseif v29[2] < tonumber(v34[#v34]) then
                            v35 = "1";
                        end;
                        v21(v27, v33, v35);
                    end;
                end;
            end;
            for v36, v37 in next, v26 do
                local v38 = questList[v36];
                if v38 and v38[2] then
                    v24[v36] = tostring(v37[1]) .. tostring(v37[2]);
                    for v39 = 1, v37[1] do
                        local l_triggerStart_0 = v38[1].Steps[v39].triggerStart;
                        if l_triggerStart_0 then
                            l_triggerStart_0(v37);
                        end;
                        local l_trigger_0 = v38[1].Steps[v39].trigger;
                        if l_trigger_0 and (v39 < v37[1] or v37[2] == -1) then
                            l_trigger_0(true, v37);
                        end;
                    end;
                end;
            end;
            return;
        else
            for v42, v43 in next, v26 do
                if (not v24[v42] or tostring(v43[1]) .. tostring(v43[2]) ~= v24[v42]) and questList[v42] and questList[v42][2] then
                    local v44 = questList[v42][1];
                    local v45 = v44.Steps[v43[1]];
                    if v43[2] == -1 then
                        local l_trigger_1 = v45.trigger;
                        if l_trigger_1 then
                            l_trigger_1(false, v43);
                        end;
                    elseif v43[2] == 0 then
                        local l_triggerStart_1 = v45.triggerStart;
                        if l_triggerStart_1 then
                            l_triggerStart_1(v43);
                        end;
                    end;
                    v24[v42] = tostring(v43[1]) .. tostring(v43[2]);
                    if v43[1] == #v44.Steps and v43[2] == -1 then
                        v21(v42);
                        break;
                    else
                        local v48 = lobbyQuestStuff.NPCs[v45.npc];
                        local v49 = v45.data:split(",");
                        local v50 = "2";
                        if v43[2] == -1 then
                            v50 = "0";
                        elseif v43[2] < tonumber(v49[#v49]) then
                            v50 = "1";
                        end;
                        v21(v42, v48, v50);
                        break;
                    end;
                end;
            end;
            for v51, v52 in next, questList do
                if v52[2] and not v26[v51] then
                    local v53 = lobbyQuestStuff.NPCs[v52[1].Steps[1].npc];
                    if v52[1].QuestRequirement then
                        local l_QuestRequirement_1 = v52[1].QuestRequirement;
                        if v26[l_QuestRequirement_1[1]] and v26[l_QuestRequirement_1[1]][1] >= l_QuestRequirement_1[2] then
                            v21(v51, v53, "0");
                        end;
                    end;
                end;
            end;
            return;
        end;
    end;
    l_quests_0:GetPropertyChangedSignal("Value"):Connect(v55);
    l_Level_0:GetPropertyChangedSignal("Value"):Connect(v55);
    v55(true);
    runService:BindToRenderStep("markers", Enum.RenderPriority.Camera.Value, animateMarkers);
    invoker.OnClientInvoke = function(v56, v57, v58, v59) --[[ Line: 217 ]]
        -- upvalues: v10 (copy)
        if v56 == "talk" then
            storageQuestStuff.dialogue:Fire("open", v57, v59, storageQuestStuff.Talkers:FindFirstChild(v58.talker) or v58.talker);
            return;
        elseif v56 == "caption" then
            storageQuestStuff.dialogue:Fire("caption", v57, nil, v58.title);
            return;
        else
            if v56 == "interact" then
                require(v57.module).Client(v10, v57.prompt, v57.questsKey);
            end;
            return;
        end;
    end;
    local v60 = nil;
    local v61 = nil;
    local function v96(v62) --[[ Line: 227 ]] --[[ Name: HandleAddedMinigame ]]
        -- upvalues: v61 (ref), v10 (copy), v60 (ref)
        if v62.Name == workspace.WorkspaceVals.mname.Value then
            v61 = v62;
            local v63 = v62:WaitForChild("spiderLocs", 5);
            local v64 = v62:WaitForChild("spider", 5);
            if v63 and v64 then
                local l_HumanoidRootPart_0 = v64:WaitForChild("HumanoidRootPart");
                local l_crushed_0 = v64:WaitForChild("crushed");
                local l_Value_0 = v10.Misc.quests.Value;
                local v68 = httpService:JSONDecode(l_Value_0);
                if not v68.obseruvos or v68.obseruvos[1] > 3 and not v10.Backpack:FindFirstChild("Pest Hammer") and not v10.Character:FindFirstChild("Pest Hammer") then
                    for _, v70 in next, v64:GetDescendants() do
                        if v70:IsA("BasePart") then
                            v70.Transparency = 1;
                        end;
                    end;
                else
                    local l_l_HumanoidRootPart_0_0 = l_HumanoidRootPart_0 --[[ copy: 3 -> 12 ]];
                    v60 = l_crushed_0.ChildAdded:Connect(function(v72) --[[ Line: 289 ]]
                        -- upvalues: v10 (ref), v60 (ref), l_l_HumanoidRootPart_0_0 (copy), v64 (copy)
                        if v72.Name == v10.Name then
                            v60:Disconnect();
                            v60 = nil;
                            l_l_HumanoidRootPart_0_0.squish:Play();
                            l_l_HumanoidRootPart_0_0.A_RootJoint_A.Splat:Emit(10);
                            l_l_HumanoidRootPart_0_0.A_RootJoint_A.Shrap:Emit(10);
                            for _, v74 in next, v64:GetChildren() do
                                if v74:IsA("BasePart") then
                                    v74.Transparency = 1;
                                end;
                            end;
                        end;
                    end);
                end;
            end;
            if not v64 and v63 then
                local v75 = v62:FindFirstChild("RedGhost") or v62:FindFirstChild("BlueGhost") or v62:FindFirstChild("YellowGhost") or v62:FindFirstChild("Shade");
                local l_HumanoidRootPart_1 = v75:WaitForChild("HumanoidRootPart");
                local l_captured_0 = v75:WaitForChild("captured");
                local l_Head_0 = v75:WaitForChild("Head");
                local l_Hit_0 = l_Head_0:WaitForChild("Hit");
                task.spawn(function() --[[ Line: 311 ]]
                    -- upvalues: l_Hit_0 (copy), v75 (copy), l_captured_0 (copy), v10 (ref)
                    local l_PlaybackSpeed_0 = l_Hit_0.PlaybackSpeed;
                    repeat
                        l_Hit_0.PlaybackSpeed = l_PlaybackSpeed_0 + (math.random() - 0.5) * 0.2;
                        l_Hit_0:Play();
                        task.wait(math.random(5, 15));
                    until not v75 or not v75.Parent or l_captured_0:FindFirstChild(v10.Name);
                end);
                local _ = v10.Misc.quests.Value;
                v60 = l_captured_0.ChildAdded:Connect(function(v82) --[[ Line: 320 ]]
                    -- upvalues: v10 (ref), v60 (ref), v75 (copy), l_HumanoidRootPart_1 (copy), l_Head_0 (copy)
                    if v82.Name == v10.Name then
                        v60:Disconnect();
                        v60 = nil;
                        local v83 = v75.cap:Clone();
                        for _, v85 in next, v75:GetChildren() do
                            if v85:IsA("BasePart") and v85 ~= l_HumanoidRootPart_1 then
                                v85.Transparency = 1;
                                local v86 = v83:Clone();
                                v86.Parent = v85;
                                task.delay(0, function() --[[ Line: 331 ]]
                                    -- upvalues: v86 (copy)
                                    v86:Emit(50);
                                end);
                            end;
                        end;
                        l_HumanoidRootPart_1.Attachment.ParticleEmitter.Enabled = false;
                        l_HumanoidRootPart_1.PointLight.Enabled = false;
                        local l_FirstChild_0 = v10.Character:FindFirstChild("Soul Lantern");
                        local l_FlameEmitter_0 = l_FirstChild_0:FindFirstChild("FlameEmitter");
                        if l_FirstChild_0 and l_FlameEmitter_0 then
                            local l_Part_0 = Instance.new("Part");
                            l_Part_0.Color = l_Head_0.Color;
                            l_Part_0.Transparency = 0;
                            l_Part_0.Name = "HealOrb";
                            l_Part_0.Anchored = true;
                            l_Part_0.CanCollide = false;
                            l_Part_0.Locked = true;
                            l_Part_0.Shape = Enum.PartType.Ball;
                            l_Part_0.Size = Vector3.new(0.5, 0.5, 0.5, 0);
                            l_Part_0.TopSurface = Enum.SurfaceType.Smooth;
                            l_Part_0.BottomSurface = Enum.SurfaceType.Smooth;
                            l_Part_0.Material = Enum.Material.Neon;
                            local v90 = l_FlameEmitter_0.StealHealthVFX:Clone();
                            v90.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, l_Head_0.Color), 
                                ColorSequenceKeypoint.new(1, l_Head_0.Color)
                            });
                            v90.Enabled = true;
                            v90.Parent = l_Part_0;
                            local v91 = l_FlameEmitter_0.StealHealthVFX2:Clone();
                            v91.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, l_Head_0.Color), 
                                ColorSequenceKeypoint.new(1, l_Head_0.Color)
                            });
                            v91.Enabled = true;
                            v91.Parent = l_Part_0;
                            l_Part_0.CFrame = CFrame.new(l_HumanoidRootPart_1.Position);
                            l_Part_0.Parent = workspace.Stuff;
                            local _ = (l_Part_0.Position - l_FlameEmitter_0.Position).magnitude;
                            local v93 = 0.03333333333333333;
                            local _ = 0.03333333333333333;
                            while (l_Part_0.Position - l_FlameEmitter_0.Position).magnitude > v93 / 0.03333333333333333 * 1 do
                                local l_unit_0 = (l_FlameEmitter_0.Position - l_Part_0.Position).unit;
                                l_Part_0.CFrame = CFrame.new(l_Part_0.Position + l_unit_0 * (v93 / 0.03333333333333333 * 1));
                                v93 = renderStepped:Wait();
                            end;
                            v90.Enabled = false;
                            v91.Enabled = false;
                            l_Part_0.Transparency = 1;
                            game:GetService("Debris"):AddItem(l_Part_0, 0.2);
                        end;
                    end;
                end);
            end;
        end;
    end;
    workspace.ChildAdded:Connect(v96);
    for _, v98 in pairs(workspace:GetChildren()) do
        if v98.Name == workspace.WorkspaceVals.mname.Value then
            coroutine.wrap(v96)(v98);
        end;
    end;
    workspace.ChildRemoved:Connect(function(v99) --[[ Line: 393 ]]
        -- upvalues: v61 (ref), v60 (ref)
        if v99 == v61 and v60 then
            v60:Disconnect();
            v60 = nil;
        end;
    end);
    cutsceneRemote.OnClientInvoke = function(v100) --[[ Line: 399 ]]
        -- upvalues: v10 (copy), l_hideprompts_0 (copy), l_hidebackpack_0 (copy)
        local v101 = nil;
        local l_PlayerGui_0 = v10.PlayerGui;
        local l_GameGui_0 = l_PlayerGui_0.GameGui;
        local l_FrontGui_0 = l_PlayerGui_0.FrontGui;
        local l_SpectateGui_0 = l_PlayerGui_0.SpectateGui;
        local l_inround_0 = v10.inround;
        if l_inround_0.Value then
            return false;
        else
            local v107 = cutsceneGuiBase:Clone();
            local l_fader_0 = v107.fader;
            local l_bottom_0 = v107.bottom;
            local l_top_0 = v107.top;
            v107.Parent = l_PlayerGui_0;
            local v111 = true;
            local function v115(v112) --[[ Line: 417 ]] --[[ Name: restore ]]
                -- upvalues: v101 (ref), v111 (ref), v107 (copy), l_GameGui_0 (copy), l_FrontGui_0 (copy), l_SpectateGui_0 (copy), l_hideprompts_0 (ref), l_hidebackpack_0 (ref), v10 (ref)
                v101:Disconnect();
                v101 = nil;
                v111 = false;
                v107:Destroy();
                l_GameGui_0.Enabled = true;
                l_FrontGui_0.Enabled = true;
                l_SpectateGui_0.Enabled = true;
                local v113 = string.split(l_hideprompts_0.Value, ",");
                v113[8] = "0";
                l_hideprompts_0.Value = table.concat(v113, ",");
                local v114 = string.split(l_hidebackpack_0.Value, ",");
                v114[20] = "0";
                l_hidebackpack_0.Value = table.concat(v114, ",");
                camera.CFrame = v112;
                camera.CameraType = Enum.CameraType.Custom;
                pcall(function() --[[ Line: 435 ]]
                    startergui:SetCore("ResetButtonCallback", true);
                end);
                v10.introvol.Value = 1;
            end;
            local l_CFrame_0 = camera.CFrame;
            local v117 = require(v100);
            v101 = l_inround_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 443 ]]
                -- upvalues: l_inround_0 (copy), v115 (copy), l_CFrame_0 (copy), v117 (copy)
                if l_inround_0.Value then
                    v115(l_CFrame_0);
                    task.spawn(v117.deload);
                end;
            end);
            l_GameGui_0.Enabled = false;
            l_FrontGui_0.Enabled = false;
            l_SpectateGui_0.Enabled = false;
            pcall(function() --[[ Line: 453 ]]
                startergui:SetCore("ResetButtonCallback", false);
            end);
            local v118 = string.split(l_hideprompts_0.Value, ",");
            v118[8] = "1";
            l_hideprompts_0.Value = table.concat(v118, ",");
            local v119 = string.split(l_hidebackpack_0.Value, ",");
            v119[20] = "1";
            l_hidebackpack_0.Value = table.concat(v119, ",");
            ts:Create(v10.introvol, TweenInfo.new(0.6, Enum.EasingStyle.Linear), {
                Value = 0
            }):Play();
            l_bottom_0.Position = UDim2.fromScale(0, 1);
            l_top_0.Position = UDim2.fromScale(0, 0);
            ts:Create(l_fader_0, TweenInfo.new(0.6), {
                BackgroundTransparency = 0
            }):Play();
            v117.preload();
            camera.CameraType = Enum.CameraType.Scriptable;
            task.wait(0.6);
            l_bottom_0.Position = UDim2.fromScale(0, 0.9);
            l_top_0.Position = UDim2.fromScale(0, 0.1);
            ts:Create(l_fader_0, TweenInfo.new(0.6), {
                BackgroundTransparency = 1
            }):Play();
            local v120 = v117.sequence();
            if v120 then
                ts:Create(l_fader_0, TweenInfo.new(1.2), {
                    BackgroundTransparency = 0
                }):Play();
                task.wait(1.2);
                task.spawn(v117.deload);
                l_bottom_0.Position = UDim2.fromScale(0, 1);
                l_top_0.Position = UDim2.fromScale(0, 0);
                ts:Create(l_fader_0, TweenInfo.new(1.2), {
                    BackgroundTransparency = 1
                }):Play();
                v115(l_CFrame_0);
            elseif v101 then
                v115(l_CFrame_0);
                task.spawn(v117.deload);
            end;
            return v120;
        end;
    end;
end;