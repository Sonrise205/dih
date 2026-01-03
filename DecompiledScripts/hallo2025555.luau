http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
debris = game:GetService("Debris");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
stuff = script:WaitForChild("stuff");
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage:WaitForChild("Inventory"));
cfn = CFrame.new;
getWeld = function(v0, v1) --[[ Line: 16 ]] --[[ Name: getWeld ]]
    for _, v3 in ipairs(v0:GetChildren()) do
        if v3:IsA("Weld") and v3.Part0 == v0 and v3.Part1 == v1 then
            return v3;
        end;
    end;
end;
r6sCache = {};
scaleR6 = function(v4, v5) --[[ Line: 25 ]] --[[ Name: scaleR6 ]]
    if not r6sCache[v4] then
        r6sCache[v4] = {};
        local v6 = {
            v4.HumanoidRootPart.RootJoint, 
            v4.Torso.Neck, 
            v4.Torso["Left Shoulder"], 
            v4.Torso["Right Shoulder"], 
            v4.Torso["Left Hip"], 
            v4.Torso["Right Hip"]
        };
        for _, v8 in next, v6 do
            local v9 = {};
            local l_Part1_0 = v8.Part1;
            local l_OriginalSize_0 = l_Part1_0:FindFirstChild("OriginalSize");
            if not l_OriginalSize_0 then
                l_OriginalSize_0 = Instance.new("Vector3Value");
                l_OriginalSize_0.Name = "OriginalSize";
                l_OriginalSize_0.Value = l_Part1_0.Size;
                l_OriginalSize_0.Parent = l_Part1_0;
            end;
            v9[1] = {
                l_Part1_0, 
                l_OriginalSize_0
            };
            v9[2] = {
                v8, 
                v8.C0, 
                v8.C1
            };
            r6sCache[v4][#r6sCache[v4] + 1] = v9;
        end;
        for _, v13 in next, v4:GetChildren() do
            if (v13:IsA("Accessory") or v13:IsA("Hat")) and v13:FindFirstChild("Handle") then
                local v14 = {};
                local l_OriginalSize_1 = v13.Handle:FindFirstChild("OriginalSize");
                if not l_OriginalSize_1 then
                    l_OriginalSize_1 = Instance.new("Vector3Value");
                    l_OriginalSize_1.Name = "OriginalSize";
                    l_OriginalSize_1.Value = v13.Handle.Size;
                    l_OriginalSize_1.Parent = v13.Handle;
                end;
                v14[1] = {
                    v13.Handle, 
                    l_OriginalSize_1
                };
                local v16 = getWeld(v4.Head, v13.Handle);
                if v16 then
                    v14[2] = {
                        v16, 
                        v16.C0, 
                        v16.C1
                    };
                end;
                local l_SpecialMesh_0 = v13.Handle:FindFirstChildOfClass("SpecialMesh");
                if l_SpecialMesh_0 then
                    local l_OriginalSize_2 = l_SpecialMesh_0:FindFirstChild("OriginalSize");
                    if not l_OriginalSize_2 then
                        l_OriginalSize_2 = Instance.new("Vector3Value");
                        l_OriginalSize_2.Name = "OriginalSize";
                        l_OriginalSize_2.Value = l_SpecialMesh_0.Scale;
                        l_OriginalSize_2.Parent = l_SpecialMesh_0;
                    end;
                    v14[3] = {
                        l_SpecialMesh_0, 
                        l_OriginalSize_2
                    };
                end;
                r6sCache[v4][#r6sCache[v4] + 1] = v14;
            end;
        end;
    end;
    for _, v20 in next, r6sCache[v4] do
        if v20[3] then
            v20[1][1].Size = v20[1][2].Value * v5;
            local v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32 = v20[2][2]:components();
            v21 = v21 * v5.X;
            v22 = v22 * v5.Y;
            v23 = v23 * v5.Z;
            v20[2][1].C0 = cfn(v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32);
            local v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44 = v20[2][3]:components();
            v33 = v33 * v5.X;
            v34 = v34 * v5.Y;
            v35 = v35 * v5.Z;
            v20[2][1].C1 = cfn(v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44);
            v20[3][1].Scale = v20[3][2].Value * v5;
        else
            v20[1][1].Size = v20[1][2].Value * v5;
            local v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56 = v20[2][2]:components();
            v45 = v45 * v5.X;
            v46 = v46 * v5.Y;
            v47 = v47 * v5.Z;
            v20[2][1].C0 = cfn(v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56);
            local v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68 = v20[2][3]:components();
            v57 = v57 * v5.X;
            v58 = v58 * v5.Y;
            v59 = v59 * v5.Z;
            v20[2][1].C1 = cfn(v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68);
        end;
    end;
end;
hatTex = "rbxassetid://35624587";
pantsTex = "rbxassetid://8451641";
Morph = function(v69, v70) --[[ Line: 114 ]] --[[ Name: Morph ]]
    for _, v72 in ipairs(v69:GetChildren()) do
        if v72:IsA("CharacterMesh") then
            v72:Destroy();
        end;
    end;
    v69:SetAttribute("OriginalCFrame", v69:GetAttribute("OriginalCFrame") or v69.HumanoidRootPart.CFrame);
    v69.Head.Handle.Transparency = 1;
    v69.ears3.Transparency = 0;
    v69.Head.Transparency = 0;
    v69.Head.face.Transparency = 0;
    local l_brasstophat_0 = v69:FindFirstChild("brasstophat");
    if l_brasstophat_0 then
        v69.brasstophat.Handle.Mesh.TextureId = hatTex;
        v69.brasstophat.Handle.Transparency = 0;
    else
        v69.Handle.Mesh.TextureId = hatTex;
        v69.Handle.Transparency = 0;
    end;
    v69.Pants.PantsTemplate = pantsTex;
    for _, v75 in ipairs(v69:GetChildren()) do
        if v75:IsA("BasePart") and v75.Name ~= "HumanoidRootPart" then
            v75.BrickColor = BrickColor.new("Bright green");
            v75.Transparency = 0;
        end;
    end;
    if v70 == 1 then
        scaleR6(v69, (Vector3.new(1, 0.6000000238418579, 1, 0)));
        for _, v77 in ipairs(stuff.original:GetChildren()) do
            v77:Clone().Parent = v69;
        end;
        v69.HumanoidRootPart.CFrame = v69:GetAttribute("OriginalCFrame") * CFrame.new(0, -1.25, 0);
        return;
    elseif v70 == 2 then
        scaleR6(v69, (Vector3.new(1, 1, 1, 0)));
        for _, v79 in ipairs(stuff.skeleton:GetChildren()) do
            v79:Clone().Parent = v69;
        end;
        v69.Head.Handle.Transparency = 0;
        v69.Head.Transparency = 1;
        v69.Head.face.Transparency = 1;
        v69.ears3.Transparency = 1;
        v69.HumanoidRootPart.CFrame = v69:GetAttribute("OriginalCFrame");
        return;
    else
        if v70 == 3 then
            scaleR6(v69, (Vector3.new(1, 1, 1, 0)));
            for _, v81 in ipairs(stuff.original:GetChildren()) do
                v81:Clone().Parent = v69;
            end;
            v69.Head.face.Transparency = 1;
            if l_brasstophat_0 then
                v69.brasstophat.Handle.Mesh.TextureId = "";
                v69.brasstophat.Handle.Transparency = 0.6;
            else
                v69.Handle.Mesh.TextureId = "";
                v69.Handle.Transparency = 0.6;
            end;
            v69.Pants.PantsTemplate = "";
            for _, v83 in ipairs(v69:GetChildren()) do
                if v83:IsA("BasePart") and v83.Name ~= "HumanoidRootPart" then
                    v83.BrickColor = BrickColor.new("Mint");
                    v83.Transparency = 0.6;
                end;
            end;
            v69.HumanoidRootPart.CFrame = v69:GetAttribute("OriginalCFrame");
        end;
        return;
    end;
end;
animationModule = stuff:WaitForChild("AnimationR6");
return {
    Module = stuff, 
    Title = "2 Tricks 2 Treats", 
    LevelRequirement = 0, 
    joinServerFunc = function(v84) --[[ Line: 185 ]] --[[ Name: joinServerFunc ]]
        local l_UserId_0 = v84.UserId;
        local v86 = {
            "1", 
            "2", 
            "3"
        };
        local v87 = {};
        for v88 = 1, 3 do
            local v89 = Random.new(game.GameId + l_UserId_0 + v88):NextInteger(1, #v86);
            local v90 = v86[v89];
            v87[#v87 + 1] = v90;
            table.remove(v86, v89);
        end;
        local l_StringValue_0 = Instance.new("StringValue");
        l_StringValue_0.Name = "salad";
        l_StringValue_0.Value = table.concat(v87, ",");
        l_StringValue_0.Parent = v84;
    end, 
    StartingFunc = function(...) --[[ Line: 200 ]] --[[ Name: StartingFunc ]]
        local l_Steve_0 = lobbyQuestStuff.NPCs:WaitForChild("Steve");
        local l_NPC_0 = l_Steve_0:WaitForChild("NPC");
        l_NPC_0:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
        l_NPC_0:ChangeState(Enum.HumanoidStateType.Running);
        local v94 = animationModule:Clone();
        coroutine.wrap(require(v94))(l_Steve_0, v94);
        l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
        lobbyQuestStuff.Sets.Cauldron.FX.Souls.Enabled = false;
        local function v116(v95) --[[ Line: 214 ]] --[[ Name: Minigame ]]
            local v96 = nil;
            local v97 = nil;
            local function v110(v98) --[[ Line: 216 ]] --[[ Name: HandleCage ]]
                -- upvalues: v95 (copy)
                local l_v98_Attribute_0 = v98:GetAttribute("team");
                if l_v98_Attribute_0 then
                    if player.inround.Value then
                        if player.team.Value == l_v98_Attribute_0 then
                            v98.attackers.ChildAdded:Connect(function(v100) --[[ Line: 222 ]]
                                -- upvalues: v98 (copy)
                                if v100.Name == player.Name then
                                    local v101 = v98.PrimaryPart["break"]:Clone();
                                    v101.Name = "a";
                                    v101.PlaybackSpeed = v101.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                                    v101.Playing = true;
                                    v101.Parent = v98.PrimaryPart;
                                    debris:AddItem(v101, 1);
                                    v98.PrimaryPart.Transparency = 1;
                                    v98.PrimaryPart.CanCollide = false;
                                    v98.PrimaryPart.VFX:Emit(200);
                                    v98.PrimaryPart.Success:Emit(50);
                                    v98.PrimaryPart.AFX.PE:Emit(5);
                                    v98.redBauble:Destroy();
                                end;
                            end);
                            return;
                        else
                            v98:WaitForChild("Head").Transparency = 1;
                            v98:WaitForChild("redBauble").Transparency = 1;
                            return;
                        end;
                    else
                        v98:WaitForChild("Head").Transparency = 1;
                        v98:WaitForChild("redBauble").Transparency = 1;
                        local v102 = nil;
                        local v103 = nil;
                        v102 = player.inround:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 247 ]]
                            -- upvalues: v102 (ref), v103 (ref), l_v98_Attribute_0 (copy), v98 (copy)
                            if player.inround.Value then
                                v102:Disconnect();
                                v103:Disconnect();
                                if player.team.Value == l_v98_Attribute_0 then
                                    v98.Head.Transparency = 0.5;
                                    v98.redBauble.Transparency = 0;
                                    v98.attackers.ChildAdded:Connect(function(v104) --[[ Line: 255 ]]
                                        -- upvalues: v98 (ref)
                                        if v104.Name == player.Name then
                                            local v105 = v98.PrimaryPart["break"]:Clone();
                                            v105.Name = "a";
                                            v105.PlaybackSpeed = v105.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                                            v105.Playing = true;
                                            v105.Parent = v98.PrimaryPart;
                                            debris:AddItem(v105, 1);
                                            v98.PrimaryPart.Transparency = 1;
                                            v98.PrimaryPart.CanCollide = false;
                                            v98.PrimaryPart.VFX:Emit(200);
                                            v98.PrimaryPart.Success:Emit(50);
                                            v98.PrimaryPart.AFX.PE:Emit(5);
                                            v98.redBauble:Destroy();
                                        end;
                                    end);
                                end;
                            end;
                        end);
                        v103 = v95.AncestryChanged:Connect(function(_, v107) --[[ Line: 275 ]]
                            -- upvalues: v102 (ref), v103 (ref)
                            if not v107 then
                                v102:Disconnect();
                                v103:Disconnect();
                            end;
                        end);
                        return;
                    end;
                else
                    v98:WaitForChild("attackers").ChildAdded:Connect(function(v108) --[[ Line: 284 ]]
                        -- upvalues: v98 (copy)
                        if v108.Name == player.Name then
                            local v109 = v98.PrimaryPart["break"]:Clone();
                            v109.Name = "a";
                            v109.PlaybackSpeed = v109.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                            v109.Playing = true;
                            v109.Parent = v98.PrimaryPart;
                            debris:AddItem(v109, 1);
                            v98.PrimaryPart.Transparency = 1;
                            v98.PrimaryPart.CanCollide = false;
                            v98.PrimaryPart.VFX:Emit(200);
                            v98.PrimaryPart.Success:Emit(50);
                            v98.PrimaryPart.AFX.PE:Emit(5);
                            v98.redBauble:Destroy();
                        end;
                    end);
                    return;
                end;
            end;
            v96 = v95.AncestryChanged:Connect(function(_, v112) --[[ Line: 303 ]]
                -- upvalues: v96 (ref), v97 (ref)
                if not v112 then
                    v96:Disconnect();
                    v97:Disconnect();
                end;
            end);
            v97 = v95.ChildAdded:Connect(function(v113) --[[ Line: 309 ]]
                -- upvalues: v110 (copy)
                if v113.Name == "cagedCandy" then
                    v110(v113);
                end;
            end);
            for _, v115 in ipairs(v95:GetChildren()) do
                if v115.Name == "cagedCandy" then
                    v110(v115);
                end;
            end;
        end;
        workspace.ChildAdded:Connect(function(v117) --[[ Line: 320 ]]
            -- upvalues: v116 (copy)
            if v117.Name == workspace.WorkspaceVals.mname.Value then
                v116(v117);
            end;
        end);
        local l_workspace_FirstChild_0 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
        if l_workspace_FirstChild_0 then
            coroutine.wrap(v116)(l_workspace_FirstChild_0);
        end;
        local function v158(v119) --[[ Line: 330 ]] --[[ Name: Soul ]]
            local v120 = nil;
            if v119.Name == "PurpleGhost" then
                local l_HumanoidRootPart_0 = v119:WaitForChild("HumanoidRootPart");
                local l_tracking_0 = v119:WaitForChild("tracking");
                local l_Head_0 = v119:WaitForChild("Head");
                local l_Cry_0 = l_Head_0:WaitForChild("Cry");
                task.spawn(function() --[[ Line: 337 ]]
                    -- upvalues: l_Cry_0 (copy), v119 (copy)
                    local l_PlaybackSpeed_0 = l_Cry_0.PlaybackSpeed;
                    repeat
                        l_Cry_0.PlaybackSpeed = l_PlaybackSpeed_0 + (math.random() - 0.5) * 0.2;
                        l_Cry_0:Play();
                        task.wait(math.random(5, 15));
                    until not v119 or not v119.Parent;
                end);
                local _ = player.Misc.quests.Value;
                v120 = l_tracking_0.ChildAdded:Connect(function(v127) --[[ Line: 346 ]]
                    -- upvalues: l_Head_0 (copy), l_HumanoidRootPart_0 (copy)
                    print(v127, player);
                    local l_Character_0 = game.Players:FindFirstChild(v127.Name).Character;
                    local l_l_Character_0_FirstChild_0 = l_Character_0:FindFirstChild("Soul Lantern");
                    local l_FlameEmitter_0 = l_l_Character_0_FirstChild_0:FindFirstChild("FlameEmitter");
                    if l_l_Character_0_FirstChild_0 and l_FlameEmitter_0 then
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
                        local v132 = l_FlameEmitter_0.StealHealthVFX:Clone();
                        v132.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, l_Head_0.Color), 
                            ColorSequenceKeypoint.new(1, l_Head_0.Color)
                        });
                        v132.Enabled = true;
                        v132.Parent = l_Part_0;
                        local v133 = l_FlameEmitter_0.StealHealthVFX2:Clone();
                        v133.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, l_Head_0.Color), 
                            ColorSequenceKeypoint.new(1, l_Head_0.Color)
                        });
                        v133.Enabled = true;
                        v133.Parent = l_Part_0;
                        l_Part_0.CFrame = CFrame.new(l_HumanoidRootPart_0.Position);
                        l_Part_0.Parent = workspace.Stuff;
                        local _ = (l_Part_0.Position - l_FlameEmitter_0.Position).magnitude;
                        local v135 = 0.03333333333333333;
                        local _ = 0.03333333333333333;
                        while (l_Part_0.Position - l_FlameEmitter_0.Position).magnitude > v135 / 0.03333333333333333 * 2 and l_l_Character_0_FirstChild_0.Parent == l_Character_0 do
                            local l_unit_0 = (l_FlameEmitter_0.Position - l_Part_0.Position).unit;
                            l_Part_0.CFrame = CFrame.new(l_Part_0.Position + l_unit_0 * (v135 / 0.03333333333333333 * 2));
                            v135 = step:wait();
                        end;
                        v132.Enabled = false;
                        v133.Enabled = false;
                        l_Part_0.Transparency = 1;
                        game:GetService("Debris"):AddItem(l_Part_0, 0.2);
                    end;
                end);
                print("ghost added, ready");
            else
                local l_HumanoidRootPart_1 = v119:WaitForChild("HumanoidRootPart");
                local l_captured_0 = v119:WaitForChild("captured");
                local l_Head_1 = v119:WaitForChild("Head");
                local l_Hit_0 = l_Head_1:WaitForChild("Hit");
                task.spawn(function() --[[ Line: 399 ]]
                    -- upvalues: l_Hit_0 (copy), v119 (copy), l_captured_0 (copy)
                    local l_PlaybackSpeed_1 = l_Hit_0.PlaybackSpeed;
                    repeat
                        l_Hit_0.PlaybackSpeed = l_PlaybackSpeed_1 + (math.random() - 0.5) * 0.2;
                        l_Hit_0:Play();
                        task.wait(math.random(5, 15));
                    until not v119 or not v119.Parent or l_captured_0:FindFirstChild(player.Name);
                end);
                local _ = player.Misc.quests.Value;
                v120 = l_captured_0.ChildAdded:Connect(function(v144) --[[ Line: 408 ]]
                    -- upvalues: v120 (ref), v119 (copy), l_HumanoidRootPart_1 (copy), l_Head_1 (copy)
                    if v144.Name == player.Name then
                        v120:Disconnect();
                        v120 = nil;
                        local v145 = v119.cap:Clone();
                        for _, v147 in next, v119:GetChildren() do
                            if v147:IsA("BasePart") and v147 ~= l_HumanoidRootPart_1 then
                                v147.Transparency = 1;
                                local v148 = v145:Clone();
                                v148.Parent = v147;
                                task.delay(0, function() --[[ Line: 419 ]]
                                    -- upvalues: v148 (copy)
                                    v148:Emit(50);
                                end);
                            end;
                        end;
                        l_HumanoidRootPart_1.Attachment.ParticleEmitter.Enabled = false;
                        l_HumanoidRootPart_1.PointLight.Enabled = false;
                        local l_FirstChild_0 = player.Character:FindFirstChild("Soul Lantern");
                        local l_FlameEmitter_1 = l_FirstChild_0:FindFirstChild("FlameEmitter");
                        if l_FirstChild_0 and l_FlameEmitter_1 then
                            local l_Part_1 = Instance.new("Part");
                            l_Part_1.Color = l_Head_1.Color;
                            l_Part_1.Transparency = 0;
                            l_Part_1.Name = "HealOrb";
                            l_Part_1.Anchored = true;
                            l_Part_1.CanCollide = false;
                            l_Part_1.Locked = true;
                            l_Part_1.Shape = Enum.PartType.Ball;
                            l_Part_1.Size = Vector3.new(0.5, 0.5, 0.5, 0);
                            l_Part_1.TopSurface = Enum.SurfaceType.Smooth;
                            l_Part_1.BottomSurface = Enum.SurfaceType.Smooth;
                            l_Part_1.Material = Enum.Material.Neon;
                            local v152 = l_FlameEmitter_1.StealHealthVFX:Clone();
                            v152.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, l_Head_1.Color), 
                                ColorSequenceKeypoint.new(1, l_Head_1.Color)
                            });
                            v152.Enabled = true;
                            v152.Parent = l_Part_1;
                            local v153 = l_FlameEmitter_1.StealHealthVFX2:Clone();
                            v153.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, l_Head_1.Color), 
                                ColorSequenceKeypoint.new(1, l_Head_1.Color)
                            });
                            v153.Enabled = true;
                            v153.Parent = l_Part_1;
                            l_Part_1.CFrame = CFrame.new(l_HumanoidRootPart_1.Position);
                            l_Part_1.Parent = workspace.Stuff;
                            local _ = (l_Part_1.Position - l_FlameEmitter_1.Position).magnitude;
                            local v155 = 0.03333333333333333;
                            local _ = 0.03333333333333333;
                            while (l_Part_1.Position - l_FlameEmitter_1.Position).magnitude > v155 / 0.03333333333333333 * 1 do
                                local l_unit_1 = (l_FlameEmitter_1.Position - l_Part_1.Position).unit;
                                l_Part_1.CFrame = CFrame.new(l_Part_1.Position + l_unit_1 * (v155 / 0.03333333333333333 * 1));
                                v155 = step:wait();
                            end;
                            v152.Enabled = false;
                            v153.Enabled = false;
                            l_Part_1.Transparency = 1;
                            game:GetService("Debris"):AddItem(l_Part_1, 0.2);
                        end;
                    end;
                end);
                print("ghost added, ready");
            end;
        end;
        workspace.Lobby.Souls.ChildAdded:Connect(v158);
        if workspace.Lobby.Souls:GetChildren()[1] then
            coroutine.wrap(v158)(workspace.Lobby.Souls:GetChildren()[1]);
        end;
    end, 
    Steps = {
        {
            npc = "Steve", 
            data = "ItemMinigame,Spooky Recipe,100,1", 
            reward = "points,100", 
            dialogue = {
                start = {
                    "Hello human. Me am Steve. Am big good inventor, and me like spooky thing too. This place look very spooky all a sudden.", 
                    "Me have idea for invent spooky items and thing, but me no have ingredient or recipe. Human help me?", 
                    "Is good thing, human! First me need find recipe for spooky magic brew. Me lost it on way here, me think minigamer stole it.", 
                    "First thing: Human play minigames until find spooky recipe, yes?"
                }, 
                mid = {
                    "Human play minigames until find spooky recipe, yes?"
                }, 
                finish = {
                    "Human found recipe, good thing!"
                }
            }, 
            hint = "Play minigames and find the Spooky Recipe.", 
            triggerStart = function(_) --[[ Line: 499 ]] --[[ Name: triggerStart ]]

            end, 
            trigger = function(v160, v161) --[[ Line: 502 ]] --[[ Name: trigger ]]
                local _ = http:JSONDecode(v161[3]);
                if v160 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "Steve", 
            data = "ItemChecklist,ingredients,Obtain 3 ingredients in minigames,3", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    "Next thing, me need ingredient. Three ingredient me need for spooky magic brew. Spooky scary skeleton herbs, they in minigames.", 
                    "Me give human checklist so can find easy! Human go look for three ingredients, yes?"
                }, 
                mid = {
                    "Human go look for three ingredients, yes?"
                }, 
                finish = {
                    "Human got all ingredient! Good thing!"
                }
            }, 
            hint = "Obtain 3 ingredients in minigames.", 
            trigger = function(v163, _) --[[ Line: 534 ]] --[[ Name: trigger ]]
                if v163 then
                    local l_Value_2 = player:WaitForChild("Misc"):WaitForChild("hallo2025Consequence").Value;
                    if l_Value_2 ~= 0 then
                        coroutine.wrap(Morph)(lobbyQuestStuff.NPCs.Steve, l_Value_2);
                        coroutine.wrap(Morph)(storageQuestStuff.Talkers.Steve, l_Value_2);
                        return;
                    end;
                end;
            end
        }, 
        {
            npc = "Steve", 
            data = "Interaction,Cauldron,Mix the ingredients in the Cauldron,1", 
            reward = "item,Monster", 
            dialogue = {
                start = {
                    "Spooky recipe say have put ingredient in correct order. Useless thing not say which order. Human will have to figure out.", 
                    "Human go to cauldron and put ingredients in brew, yes? May need try multiple time to get right."
                }, 
                mid = {
                    "Human go to cauldron and put ingredients in brew, yes? May need try multiple time to get right."
                }, 
                finish = {
                    "Human good thing! Spook magic brew done, now me can invent spooky items!"
                }
            }, 
            hint = "Go to the cauldron next to Steve and put the ingredients in.", 
            serverTriggerStart = function(_, _) --[[ Line: 564 ]] --[[ Name: serverTriggerStart ]]

            end, 
            triggerStart = function(v168) --[[ Line: 567 ]] --[[ Name: triggerStart ]]
                local l_Cauldron_0 = lobbyQuestStuff.Sets.Cauldron;
                l_Cauldron_0.PrimaryPart.promptInteract.Enabled = true;
                if v168[1] == 3 and v168[2] == 0 then
                    local l_inOutSine_0 = require(game.ReplicatedStorage.Easing).inOutSine;
                    local l_clamp_0 = math.clamp;
                    local l_PrimaryPart_0 = l_Cauldron_0.PrimaryPart;
                    local v173 = script.stuff.FXFloor:Clone();
                    v173.CFrame = l_PrimaryPart_0.CFrame - Vector3.new(0, 3, 0, 0);
                    v173.Name = "ffx";
                    local l_AFX_0 = v173.AFX;
                    tweenservice:Create(l_AFX_0, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                        Position = Vector3.new(0, 20, 0, 0)
                    }):Play();
                    local l_Beam_0 = v173.Beam;
                    l_Beam_0.Enabled = true;
                    local l_Gui_0 = v173.Gui;
                    local l_ImageLabel_0 = l_Gui_0.ImageLabel;
                    l_Gui_0.Enabled = true;
                    v173.Parent = l_PrimaryPart_0;
                    coroutine.wrap(function() --[[ Line: 586 ]]
                        -- upvalues: v173 (copy), l_clamp_0 (copy), l_inOutSine_0 (copy), l_Beam_0 (copy), l_ImageLabel_0 (copy)
                        local v178 = 0;
                        local _ = 0.025;
                        local v180 = 1;
                        while v173.Parent do
                            v178 = v178 + v180 * 0.02;
                            local v181 = l_clamp_0(v178 % 2, 0, 2);
                            local v182 = v181 > 1 and 1 - (v181 - 1) or v181;
                            v181 = l_inOutSine_0(v182, 0, 1, 1);
                            l_Beam_0.Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, v181 * 0.2 + 0.75, 0), 
                                NumberSequenceKeypoint.new(1, v181 * 0.2 + 0.75, 0)
                            });
                            l_ImageLabel_0.ImageTransparency = v181 * 0.3 + 0.6;
                            v180 = step:Wait() / 0.025;
                        end;
                    end)();
                end;
            end, 
            triggerServerEnd = function(v183, _, v185) --[[ Line: 602 ]] --[[ Name: triggerServerEnd ]]
                pcall(function() --[[ Line: 603 ]]
                    -- upvalues: v183 (copy)
                    game:GetService("BadgeService"):AwardBadge(v183.UserId, 3.347031295720451E15);
                end);
                if not v185 then
                    local l_StringValue_1 = Instance.new("StringValue");
                    l_StringValue_1.Name = "rune";
                    l_StringValue_1.Value = "";
                    l_StringValue_1.Parent = v183.obtaineditem;
                end;
                inventory.setbadge(v183, "Spooky Alchemist");
            end, 
            trigger = function(v187, _) --[[ Line: 614 ]] --[[ Name: trigger ]]
                local l_Cauldron_1 = lobbyQuestStuff.Sets.Cauldron;
                if v187 then
                    l_Cauldron_1.Dip.Color = Color3.new(0, 1, 1);
                    return;
                else
                    if l_Cauldron_1.PrimaryPart:FindFirstChild("ffx") then
                        l_Cauldron_1.PrimaryPart.ffx:Destroy();
                    end;
                    return;
                end;
            end
        }, 
        {
            npc = "Steve", 
            data = "ItemChecklist,npcs,Assist the 3 Monsters,3", 
            reward = "item,Pumpkin Lollipops", 
            dialogue = {
                start = {
                    "Next thing, me need candies to invent spooky item. Me not know of ways to get candies, but spooky friends do.", 
                    "Spooky friends hang out in lobby. Human go find them and ask how to get candies, yes?"
                }, 
                mid = {
                    "Spooky friends hang out in lobby. Human go find them and ask how to get candies, yes?"
                }, 
                finish = {
                    "Human know how get candy now?!"
                }
            }, 
            hint = "Find and help the 3 monsters in the Lobby.", 
            triggerStart = function(_) --[[ Line: 642 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.Sets.Cauldron.PrimaryPart.promptInteract.Enabled = false;
            end
        }, 
        {
            npc = "Steve", 
            data = "Interaction,cauldron,Obtain an item from the Cauldron,1", 
            reward = "item,Ghost Cat", 
            dialogue = {
                start = {
                    "Spooky magic brew ready, now me need candies to invent spooky item. Human found some yet?", 
                    "When human have enough, put in cauldron and me make spooky item, just for human!"
                }, 
                mid = {
                    "Human put candies in cauldron and me make spooky item, just for human!"
                }, 
                finish = {
                    "That it, good thing! Human like spooky item me invent?! Me make more if human keep brining candies, yes?"
                }
            }, 
            hint = "Bring 25 candies to the cauldron next to Steve.", 
            serverTriggerStart = function(_, _) --[[ Line: 664 ]] --[[ Name: serverTriggerStart ]]

            end, 
            triggerStart = function(_) --[[ Line: 666 ]] --[[ Name: triggerStart ]]
                rig = lobbyQuestStuff.Sets.Cauldron;
                local l_ProximityPrompt_0 = rig.PrimaryPart:FindFirstChildOfClass("ProximityPrompt");
                local l_hallo2025CauldronState_0 = player.Misc.hallo2025CauldronState;
                local l_hallo2025Candies_0 = player.Misc.hallo2025Candies;
                local l_quests_0 = player.Misc.quests;
                local v198 = http:JSONDecode(l_quests_0.Value);
                local v199 = require(rig.items);
                local v200 = v199.getNextItem(player, l_hallo2025CauldronState_0.Value);
                l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 676 ]]
                    -- upvalues: v198 (ref), l_quests_0 (copy), l_hallo2025Candies_0 (copy), v200 (ref), l_ProximityPrompt_0 (copy)
                    v198 = http:JSONDecode(l_quests_0.Value);
                    local v201 = l_hallo2025Candies_0.Value >= v200[2];
                    l_ProximityPrompt_0.Enabled = v198[script.Name] and v198[script.Name][1] > 2 and v201;
                end);
                if v200 then
                    local _ = workspace.WorkspaceVals.catalog[v200[1]];
                    local v203 = l_hallo2025Candies_0.Value >= v200[2];
                    rig.PrimaryPart.counterPoint.counter.Enabled = true;
                    rig.PrimaryPart.counterPoint.counter.label.Text = l_hallo2025Candies_0.Value .. " / " .. (v200[1] == "Devil Spider" and "???" or v200[2]);
                    rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v203 and Color3.new(0.25, 1, 0.25) or Color3.new(1, 1, 1);
                    l_ProximityPrompt_0.Enabled = v198[script.Name] and v198[script.Name][1] > 2 and v203;
                    l_ProximityPrompt_0.ActionText = "Take item";
                    l_hallo2025CauldronState_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 691 ]]
                        -- upvalues: l_hallo2025CauldronState_0 (copy), v200 (ref), v199 (copy), l_ProximityPrompt_0 (copy), l_hallo2025Candies_0 (copy), v198 (ref)
                        local v204 = rig.PrimaryPart.ping:Clone();
                        v204.Name = "snd";
                        v204.PlaybackSpeed = 0.7 + l_hallo2025CauldronState_0.Value / v200[2] * 1.1 + (math.random() - 0.5) * 0.05;
                        v204.Playing = true;
                        v204.Parent = rig.PrimaryPart;
                        game:GetService("Debris"):AddItem(v204, 2);
                        rig.Dip.Attachment.Plode:Emit(5);
                        rig.Dip.Attachment.ParticleEmitter:Emit(50);
                        v200 = v199.getNextItem(player, l_hallo2025CauldronState_0.Value);
                        if not v200 or l_hallo2025CauldronState_0.Value == v200[2] or l_hallo2025CauldronState_0.Value == -1 then
                            rig.PrimaryPart.counterPoint.counter.Enabled = false;
                            l_ProximityPrompt_0.Enabled = false;
                            return;
                        else
                            if v200 then
                                local _ = workspace.WorkspaceVals.catalog[v200[1]];
                                local v206 = l_hallo2025Candies_0.Value >= v200[2];
                                rig.PrimaryPart.counterPoint.counter.label.Text = l_hallo2025Candies_0.Value .. " / " .. (v200[1] == "Devil Spider" and "???" or v200[2]);
                                rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v206 and Color3.new(0.2, 1, 0.2) or Color3.new(1, 1, 1);
                                l_ProximityPrompt_0.Enabled = v198[script.Name] and v198[script.Name][1] > 2 and v206;
                                l_ProximityPrompt_0.ActionText = "Take item";
                                rig.PrimaryPart.counterPoint.counter.Enabled = true;
                            end;
                            return;
                        end;
                    end);
                    l_hallo2025Candies_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 735 ]]
                        -- upvalues: v200 (ref), l_hallo2025Candies_0 (copy), l_ProximityPrompt_0 (copy), v198 (ref)
                        if v200 then
                            local v207 = l_hallo2025Candies_0.Value >= v200[2];
                            rig.PrimaryPart.counterPoint.counter.label.Text = l_hallo2025Candies_0.Value .. " / " .. (v200[1] == "Devil Spider" and "???" or v200[2]);
                            rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v207 and Color3.new(0.2, 1, 0.2) or Color3.new(1, 1, 1);
                            l_ProximityPrompt_0.Enabled = v198[script.Name] and v198[script.Name][1] > 2 and v207;
                        end;
                    end);
                else
                    rig.PrimaryPart.counterPoint.counter.Enabled = false;
                end;
            end, 
            trigger = function(_, _) --[[ Line: 749 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.NPCs:WaitForChild("Steve"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
            end, 
            triggerServerEnd = function(v210, _, v212) --[[ Line: 757 ]] --[[ Name: triggerServerEnd ]]
                pcall(function() --[[ Line: 758 ]]
                    -- upvalues: v210 (copy)
                    game:GetService("BadgeService"):AwardBadge(v210.UserId, 3.500166559266577E15);
                end);
                if not v212 then
                    local l_StringValue_2 = Instance.new("StringValue");
                    l_StringValue_2.Name = "key";
                    l_StringValue_2.Value = "";
                    l_StringValue_2.Parent = v210.obtaineditem;
                end;
                inventory.setbadge(v210, "Steve's Little Helper");
            end
        }
    }
};