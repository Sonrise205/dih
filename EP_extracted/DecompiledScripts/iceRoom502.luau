runService = game:GetService("RunService");
replicatedStorage = game:GetService("ReplicatedStorage");
tweenService = game:GetService("TweenService");
httpService = game:GetService("HttpService");
players = game:GetService("Players");
player = players.LocalPlayer;
lobbyQuestStuff = workspace:WaitForChild("Lobby"):WaitForChild("QuestStuff");
lobbyModel = lobbyQuestStuff:WaitForChild("Sets"):WaitForChild("IceRoom");
destination = lobbyModel:WaitForChild("destination");
loc = script:WaitForChild("ice");
qid = "xmas2025_b";
qid2 = "xmas2025_a";
renderStepped = runService.RenderStepped;
heartbeat = runService.Heartbeat;
return function(v0, v1, v2) --[[ Line: 19 ]]
    if runService:IsClient() then
        for _, v4 in ipairs(lobbyModel:GetDescendants()) do
            local l_v4_Attribute_0 = v4:GetAttribute("OriginalTransparency");
            if l_v4_Attribute_0 then
                v4.Transparency = l_v4_Attribute_0;
            end;
        end;
        local v6 = {};
        local v7 = {};
        local v8 = nil;
        local v9 = nil;
        local v10 = nil;
        local v11 = nil;
        local v12 = nil;
        local v13 = nil;
        local v14 = script.slipperies:Clone();
        local l_v14_Children_0 = v14:GetChildren();
        local function v27(v16) --[[ Line: 33 ]] --[[ Name: AddCollisionConstraints ]]
            -- upvalues: l_v14_Children_0 (copy)
            local v17 = {};
            local v18 = {
                v16:FindFirstChild("CollisionPart"), 
                v16:FindFirstChild("HumanoidRootPart"), 
                v16:FindFirstChild("Torso"), 
                v16:FindFirstChild("Head"), 
                v16:FindFirstChild("UpperTorso"), 
                v16:FindFirstChild("LowerTorso")
            };
            for _, v20 in ipairs(l_v14_Children_0) do
                if v20.Name == "tilter" then
                    task.spawn(function() --[[ Line: 45 ]]
                        -- upvalues: v20 (copy), v16 (copy), v18 (copy), v17 (copy)
                        if v20.Parent then
                            print("adding filters to", v16);
                            for _, v22 in v18 do
                                local l_NoCollisionConstraint_0 = Instance.new("NoCollisionConstraint");
                                l_NoCollisionConstraint_0.Part0 = v20:WaitForChild("platform");
                                l_NoCollisionConstraint_0.Part1 = v22;
                                l_NoCollisionConstraint_0.Parent = v20.platform;
                                print("filter added");
                                v17[#v17 + 1] = l_NoCollisionConstraint_0;
                            end;
                        end;
                    end);
                elseif v20.Anchored == false then
                    task.spawn(function() --[[ Line: 57 ]]
                        -- upvalues: v20 (copy), v16 (copy), v18 (copy), v17 (copy)
                        if v20.Parent then
                            print("adding filters to", v16);
                            for _, v25 in v18 do
                                local l_NoCollisionConstraint_1 = Instance.new("NoCollisionConstraint");
                                l_NoCollisionConstraint_1.Part0 = v20;
                                l_NoCollisionConstraint_1.Part1 = v25;
                                l_NoCollisionConstraint_1.Parent = v20;
                                v17[#v17 + 1] = l_NoCollisionConstraint_1;
                            end;
                        end;
                    end);
                end;
            end;
            return v17;
        end;
        local function v35(v28, v29) --[[ Line: 72 ]] --[[ Name: Tag ]]
            -- upvalues: v27 (copy), v6 (copy)
            print("tagging", v29);
            local v30 = v27(v29);
            v6[v29] = v28.AncestryChanged:Connect(function(_, v32) --[[ Line: 74 ]]
                -- upvalues: v6 (ref), v29 (copy), v30 (copy)
                if not v32 then
                    v6[v29]:Disconnect();
                    for _, v34 in ipairs(v30) do
                        v34:Destroy();
                    end;
                end;
            end);
        end;
        for _, v37 in workspace:GetChildren() do
            if players:GetPlayerFromCharacter(v37) and v37 ~= v1 then
                local l_atIsland_0 = v37:FindFirstChild("atIsland");
                if l_atIsland_0 and l_atIsland_0.Name == "atIsland" and l_atIsland_0.Value == destination then
                    coroutine.wrap(v35)(l_atIsland_0, v37);
                end;
                v7[v37] = v37.ChildAdded:Connect(function(v39) --[[ Line: 89 ]]
                    -- upvalues: v37 (copy), v27 (copy), v6 (copy)
                    if v39.Name == "atIsland" and v39.Value == destination then
                        local l_v37_0 = v37;
                        print("tagging", l_v37_0);
                        local v41 = v27(l_v37_0);
                        v6[l_v37_0] = v39.AncestryChanged:Connect(function(_, v43) --[[ Line: 74 ]]
                            -- upvalues: v6 (ref), l_v37_0 (copy), v41 (copy)
                            if not v43 then
                                v6[l_v37_0]:Disconnect();
                                for _, v45 in ipairs(v41) do
                                    v45:Destroy();
                                end;
                            end;
                        end);
                    end;
                end);
            end;
        end;
        v14.Parent = lobbyModel;
        v11 = workspace.ChildAdded:Connect(function(v46) --[[ Line: 97 ]]
            -- upvalues: v1 (copy), v7 (copy), v27 (copy), v6 (copy)
            if players:GetPlayerFromCharacter(v46) and v46 ~= v1 then
                v7[v46] = v46.ChildAdded:Connect(function(v47) --[[ Line: 99 ]]
                    -- upvalues: v46 (copy), v27 (ref), v6 (ref)
                    print(v47);
                    if v47.Name == "atIsland" and v47.Value == destination then
                        local l_v46_0 = v46;
                        print("tagging", l_v46_0);
                        local v49 = v27(l_v46_0);
                        v6[l_v46_0] = v47.AncestryChanged:Connect(function(_, v51) --[[ Line: 74 ]]
                            -- upvalues: v6 (ref), l_v46_0 (copy), v49 (copy)
                            if not v51 then
                                v6[l_v46_0]:Disconnect();
                                for _, v53 in ipairs(v49) do
                                    v53:Destroy();
                                end;
                            end;
                        end);
                    end;
                end);
            end;
        end);
        task.spawn(function() --[[ Line: 106 ]]
            -- upvalues: v1 (copy), v12 (ref), v13 (ref), v14 (copy)
            local l_Humanoid_0 = v1:WaitForChild("Humanoid");
            local l_RootPart_0 = l_Humanoid_0.RootPart;
            local l_sin_0 = math.sin;
            local _ = math.min;
            local _ = l_Humanoid_0.MoveDirection.X < 0 and -1 or l_Humanoid_0.MoveDirection.X > 0 and 1 or 0;
            local _ = l_Humanoid_0.MoveDirection.Z < 0 and -1 or l_Humanoid_0.MoveDirection.Z > 0 and 1 or 0;
            v12 = Instance.new("Attachment", l_RootPart_0);
            v13 = Instance.new("LinearVelocity");
            v13.Attachment0 = v12;
            v13.ForceLimitMode = Enum.ForceLimitMode.PerAxis;
            v13.MaxAxesForce = Vector3.new(10000000, 0, 10000000, 0);
            v13.Parent = l_Humanoid_0;
            local v60 = nil;
            local function v64(v61) --[[ Line: 131 ]] --[[ Name: initTouch ]]
                -- upvalues: v1 (ref), v60 (ref)
                v61.Touched:Connect(function(v62) --[[ Line: 132 ]]
                    -- upvalues: v1 (ref), v60 (ref), v61 (copy)
                    if v62.Name == "HumanoidRootPart" and v62:IsDescendantOf(v1) and v60 ~= v61 then
                        v60 = v61;
                    end;
                end);
                v61.TouchEnded:Connect(function(v63) --[[ Line: 137 ]]
                    -- upvalues: v1 (ref), v60 (ref), v61 (copy)
                    if v63.Name == "HumanoidRootPart" and v63:IsDescendantOf(v1) and v60 == v61 then
                        v60 = nil;
                    end;
                end);
            end;
            local v65 = {};
            for _, v67 in ipairs(v14:GetChildren()) do
                if v67.Name == "tilter" then
                    v65[#v65 + 1] = {
                        v67.platform, 
                        v67.hinge.AttachmentHinge, 
                        (Vector3.new())
                    };
                    v64(v67.platform);
                else
                    if string.sub(v67.Name, 1, 5) == "mover" then
                        v67.AlignPosition.Position = v67.Attachment.WorldPosition;
                        tweenService:Create(v67.AlignPosition, TweenInfo.new(v67:GetAttribute("speed"), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                            Position = v67.AlignPosition.Position + v67:GetAttribute("moveTO")
                        }):Play();
                        task.spawn(function() --[[ Line: 153 ]]
                            -- upvalues: v67 (copy)
                            while task.wait(1) and v67.Parent do
                                tweenService:Create(v67.AlignOrientation, TweenInfo.new(3, Enum.EasingStyle.Linear), {
                                    CFrame = v67.AlignOrientation.CFrame * CFrame.Angles(0, v67:GetAttribute("spin"), 0)
                                }):Play();
                            end;
                        end);
                        v67.Anchored = false;
                    end;
                    v64(v67);
                end;
            end;
            local v68 = RaycastParams.new();
            v68.FilterType = Enum.RaycastFilterType.Include;
            v68.FilterDescendantsInstances = v14:GetChildren();
            local l_clamp_0 = math.clamp;
            local _ = math.deg;
            local v71 = Vector3.new();
            local v72 = 0;
            while v14.Parent do
                local v73 = 0;
                local v74 = 0;
                local v75 = v60 and v60.Parent;
                if v75 and v75.Name == "tilter" then
                    v73 = -l_sin_0(v75.hinge.AttachmentHinge.Orientation.Z / 30);
                    v74 = l_sin_0(v75.hinge.AttachmentHinge.Orientation.X / 30);
                elseif v60 and v60.Name == "normal" then
                    local v76 = workspace:Raycast(l_RootPart_0.Position, Vector3.new(0, -10, 0, 0), v68);
                    if v76 then
                        v73 = v76.Normal.X;
                        v74 = v76.Normal.Z;
                    end;
                end;
                local l_MoveDirection_0 = l_Humanoid_0.MoveDirection;
                v13.VectorVelocity = v13.VectorVelocity:Lerp(Vector3.new(l_MoveDirection_0.X * 22 + v73 * 39, 0, l_MoveDirection_0.Z * 22 + v74 * 39), v72 * 1);
                for _, v79 in ipairs(v65) do
                    local v80 = v79[1];
                    local v81 = v79[2];
                    local v82 = v60 == v80;
                    local l_WorldPosition_0 = v81.WorldPosition;
                    local l_Position_0 = l_RootPart_0.Position;
                    local v85 = Vector3.new(l_WorldPosition_0.X, 0, l_WorldPosition_0.Z) - Vector3.new(l_Position_0.X, 0, l_Position_0.Z);
                    if v82 then
                        v79[3] = v79[3]:lerp(Vector3.new(l_clamp_0(-v85.Z / 0.5, -12.5, 12.5), 0, (l_clamp_0(v85.X / 0.5, -12.5, 12.5))), v72 * 1);
                    else
                        v79[3] = v79[3]:lerp(v71, v72 * 1 / 3);
                    end;
                    v81.Orientation = v79[3];
                end;
                v72 = heartbeat:wait();
            end;
        end);
        local v86 = script.waters:Clone();
        v86.Parent = lobbyModel;
        task.spawn(function() --[[ Line: 219 ]]
            -- upvalues: v86 (copy)
            local v87 = {};
            for v88, v89 in ipairs(v86:GetChildren()) do
                local v90 = Random.new(1 + v88);
                v87[#v87 + 1] = {
                    v89, 
                    v89.CFrame, 
                    (v90:NextNumber() - 0.5) * 0.02
                };
            end;
            local v91 = tick();
            while renderStepped:Wait() and v86.Parent do
                local v92 = tick() - v91;
                for _, v94 in v87 do
                    v94[1].CFrame = v94[2] * CFrame.Angles(0, v94[3] * v92, 0);
                end;
            end;
        end);
        v8 = v2.AncestryChanged:Connect(function(_, v96) --[[ Line: 235 ]]
            -- upvalues: v8 (ref), v9 (ref), v11 (ref), v10 (ref), v6 (copy), v7 (copy), v12 (ref), v13 (ref), v14 (copy), v86 (copy)
            if not v96 then
                v8:Disconnect();
                v9:Disconnect();
                v11:Disconnect();
                v10:Disconnect();
                for _, v98 in ipairs(v6) do
                    v98:Disconnect();
                end;
                for _, v100 in ipairs(v7) do
                    v100:Disconnect();
                end;
                v12:Destroy();
                v13:Destroy();
                v14:Destroy();
                v86:Destroy();
                for _, v102 in ipairs(lobbyModel:GetDescendants()) do
                    if v102:GetAttribute("OriginalTransparency") then
                        v102.Transparency = 1;
                    end;
                end;
                local v103 = string.split(game.Players.LocalPlayer.hidebackpack.Value, ",");
                v103[22] = "0";
                game.Players.LocalPlayer.hidebackpack.Value = table.concat(v103, ",");
                tweenService:Create(lobbyModel.musicloop, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                    Volume = 0
                }):Play();
                tweenService:Create(player.introvol, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                    Value = 1
                }):Play();
                task.wait(1);
                lobbyModel.musicloop:Stop();
                game.Lighting.EnvironmentSpecularScale = 0;
            end;
        end);
        v9 = lobbyModel.water.Touched:Connect(function(v104) --[[ Line: 268 ]]
            local l_Character_0 = player.Character;
            if l_Character_0 and v104:IsDescendantOf(l_Character_0) and l_Character_0:FindFirstChild("atIsland") then
                l_Character_0.HumanoidRootPart.CFrame = l_Character_0.atIsland.Value.CFrame + Vector3.new(0, 3, 0, 0);
            end;
        end);
        v10 = player.Misc.musicvol:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 274 ]]
            lobbyModel.musicloop.Volume = player.Misc.musicvol.Value * 0.5;
        end);
        local v106 = string.split(game.Players.LocalPlayer.hidebackpack.Value, ",");
        v106[22] = "1";
        game.Players.LocalPlayer.hidebackpack.Value = table.concat(v106, ",");
        player.Character.Humanoid:UnequipTools();
        tweenService:Create(player.introvol, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
            Value = 0
        }):Play();
        lobbyModel.musicloop.Volume = player.Misc.musicvol.Value * 0.5;
        lobbyModel.musicloop:Play();
        game.Lighting.EnvironmentSpecularScale = 1;
        return;
    else
        local l_Misc_0 = v0:FindFirstChild("Misc");
        if l_Misc_0 then
            local l_quests_0 = l_Misc_0:FindFirstChild("quests");
            if l_quests_0 then
                local v109 = httpService:JSONDecode(l_quests_0.Value);
                local v110 = v109[qid];
                local v111 = v109[qid2];
                if v110 and v110[1] == 2 and v110[2] == 0 then
                    game.ServerStorage.SpawnItem:Fire(v0.Name, "GingerbreadArm", "quest", "big", {
                        set = "ice", 
                        position = loc.Position, 
                        attachment = v2, 
                        requirements = {
                            qid = qid, 
                            step = 2, 
                            max = 1, 
                            clearPortalOnPickup = true
                        }
                    });
                    return;
                elseif v111 and v111[1] == 2 and v111[2] ~= 0 then
                    game.ServerStorage.SpawnItem:Fire(v0.Name, "goldBauble", "bauble", "big", {
                        set = 1, 
                        position = loc.Position, 
                        attachment = v2, 
                        requirements = {
                            clearPortalOnPickup = true, 
                            stopWatch = loc
                        }
                    });
                end;
            end;
        end;
        return;
    end;
end;