runService = game:GetService("RunService");
replicatedStorage = game:GetService("ReplicatedStorage");
tweenService = game:GetService("TweenService");
httpService = game:GetService("HttpService");
players = game:GetService("Players");
player = players.LocalPlayer;
camera = workspace.CurrentCamera;
lobbyQuestStuff = workspace:WaitForChild("Lobby"):WaitForChild("QuestStuff");
lobbyModel = lobbyQuestStuff:WaitForChild("Sets"):WaitForChild("WorkshopRoom");
destination = lobbyModel:WaitForChild("destination");
loc = script:WaitForChild("shop");
qid = "xmas2025_e";
qid2 = "xmas2025_a";
renderStepped = runService.RenderStepped;
heartbeat = runService.Heartbeat;
return function(v0, v1, v2) --[[ Line: 20 ]]
    pcall(function() --[[ Line: 21 ]]
        local l_PhysicsService_0 = game:GetService("PhysicsService");
        l_PhysicsService_0:RegisterCollisionGroup("Blocker");
        l_PhysicsService_0:RegisterCollisionGroup("GiftStack");
        l_PhysicsService_0:CollisionGroupSetCollidable("Blocker", "Blocker", false);
        l_PhysicsService_0:CollisionGroupSetCollidable("GiftStack", "Blocker", false);
    end);
    if runService:IsClient() then
        for _, v5 in ipairs(lobbyModel:GetDescendants()) do
            local l_v5_Attribute_0 = v5:GetAttribute("OriginalTransparency");
            if l_v5_Attribute_0 then
                v5.Transparency = l_v5_Attribute_0;
            end;
        end;
        local v7 = {};
        local v8 = {};
        local v9 = script.pushables:Clone();
        local l_v9_Children_0 = v9:GetChildren();
        local v11 = {};
        local v12 = {};
        for _, v14 in ipairs(l_v9_Children_0) do
            if v14:FindFirstChild("Blocker") then
                v11[#v11 + 1] = v14.Blocker;
            end;
            v12[#v12 + 1] = v14.PrimaryPart;
        end;
        local function v23(v15) --[[ Line: 47 ]] --[[ Name: AddCollisionConstraints ]]
            -- upvalues: l_v9_Children_0 (copy)
            local v16 = {};
            local v17 = {
                v15:FindFirstChild("CollisionPart"), 
                v15:FindFirstChild("HumanoidRootPart"), 
                v15:FindFirstChild("Torso"), 
                v15:FindFirstChild("Head"), 
                v15:FindFirstChild("UpperTorso"), 
                v15:FindFirstChild("LowerTorso")
            };
            for _, v19 in ipairs(l_v9_Children_0) do
                task.spawn(function() --[[ Line: 58 ]]
                    -- upvalues: v19 (copy), v15 (copy), v17 (copy), v16 (copy)
                    if v19.Parent then
                        print("adding filters to", v15);
                        for _, v21 in v17 do
                            local l_NoCollisionConstraint_0 = Instance.new("NoCollisionConstraint");
                            l_NoCollisionConstraint_0.Part0 = v19:WaitForChild("Part");
                            l_NoCollisionConstraint_0.Part1 = v21;
                            l_NoCollisionConstraint_0.Parent = v19.Part;
                            v16[#v16 + 1] = l_NoCollisionConstraint_0;
                        end;
                    end;
                end);
            end;
            return v16;
        end;
        local function v31(v24, v25) --[[ Line: 72 ]] --[[ Name: Tag ]]
            -- upvalues: v23 (copy), v7 (copy)
            local v26 = v23(v25);
            v7[v25] = v24.AncestryChanged:Connect(function(_, v28) --[[ Line: 74 ]]
                -- upvalues: v7 (ref), v25 (copy), v26 (copy)
                if not v28 then
                    v7[v25]:Disconnect();
                    for _, v30 in ipairs(v26) do
                        v30:Destroy();
                    end;
                end;
            end);
        end;
        for _, v33 in workspace:GetChildren() do
            if players:GetPlayerFromCharacter(v33) and v33 ~= v1 then
                local l_atIsland_0 = v33:FindFirstChild("atIsland");
                if l_atIsland_0 and l_atIsland_0.Name == "atIsland" and l_atIsland_0.Value == destination then
                    coroutine.wrap(v31)(l_atIsland_0, v33);
                end;
                v8[v33] = v33.ChildAdded:Connect(function(v35) --[[ Line: 89 ]]
                    -- upvalues: v33 (copy), v23 (copy), v7 (copy)
                    if v35.Name == "atIsland" and v35.Value == destination then
                        local l_v33_0 = v33;
                        local v37 = v23(l_v33_0);
                        v7[l_v33_0] = v35.AncestryChanged:Connect(function(_, v39) --[[ Line: 74 ]]
                            -- upvalues: v7 (ref), l_v33_0 (copy), v37 (copy)
                            if not v39 then
                                v7[l_v33_0]:Disconnect();
                                for _, v41 in ipairs(v37) do
                                    v41:Destroy();
                                end;
                            end;
                        end);
                    end;
                end);
            end;
        end;
        local v42 = nil;
        local v43 = nil;
        local v44 = nil;
        local v45 = nil;
        local v46 = script.decorations:Clone();
        v46.Parent = lobbyModel;
        local v47 = script.platforms:Clone();
        for _, v49 in ipairs(v47:GetChildren()) do
            v12[#v12 + 1] = v49;
        end;
        v47.Parent = lobbyModel;
        v9.Parent = lobbyModel;
        v44 = workspace.ChildAdded:Connect(function(v50) --[[ Line: 105 ]]
            -- upvalues: v1 (copy), v8 (copy), v23 (copy), v7 (copy)
            if players:GetPlayerFromCharacter(v50) and v50 ~= v1 then
                v8[v50] = v50.ChildAdded:Connect(function(v51) --[[ Line: 107 ]]
                    -- upvalues: v50 (copy), v23 (ref), v7 (ref)
                    if v51.Name == "atIsland" and v51.Value == destination then
                        local l_v50_0 = v50;
                        local v53 = v23(l_v50_0);
                        v7[l_v50_0] = v51.AncestryChanged:Connect(function(_, v55) --[[ Line: 74 ]]
                            -- upvalues: v7 (ref), l_v50_0 (copy), v53 (copy)
                            if not v55 then
                                v7[l_v50_0]:Disconnect();
                                for _, v57 in ipairs(v53) do
                                    v57:Destroy();
                                end;
                            end;
                        end);
                    end;
                end);
            end;
        end);
        local v58 = 0;
        v42 = v2.AncestryChanged:Connect(function(_, v60) --[[ Line: 116 ]]
            -- upvalues: v58 (ref), v42 (ref), v44 (ref), v43 (ref), v45 (ref), v7 (copy), v8 (copy), v46 (copy), v47 (copy), v9 (copy)
            if not v60 then
                v58 = v58 + 1;
                camera.CameraType = Enum.CameraType.Custom;
                v42:Disconnect();
                v44:Disconnect();
                v43:Disconnect();
                v45:Disconnect();
                for _, v62 in ipairs(v7) do
                    v62:Disconnect();
                end;
                for _, v64 in ipairs(v8) do
                    v64:Disconnect();
                end;
                v46:Destroy();
                v47:Destroy();
                v9:Destroy();
                for _, v66 in ipairs(lobbyModel:GetDescendants()) do
                    if v66:GetAttribute("OriginalTransparency") then
                        v66.Transparency = 1;
                    end;
                end;
                local v67 = string.split(game.Players.LocalPlayer.hidebackpack.Value, ",");
                v67[22] = "0";
                game.Players.LocalPlayer.hidebackpack.Value = table.concat(v67, ",");
                tweenService:Create(lobbyModel.musicloop, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                    Volume = 0
                }):Play();
                tweenService:Create(player.introvol, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                    Value = 1
                }):Play();
                task.wait(1);
                lobbyModel.musicloop:Stop();
            end;
        end);
        v43 = player.Misc.musicvol:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 152 ]]
            lobbyModel.musicloop.Volume = player.Misc.musicvol.Value * 0.5;
        end);
        task.spawn(function() --[[ Line: 155 ]]
            -- upvalues: v12 (copy), v1 (copy), v45 (ref), v11 (copy)
            local v68 = RaycastParams.new();
            v68.FilterType = Enum.RaycastFilterType.Include;
            v68.FilterDescendantsInstances = v12;
            local v69 = 0;
            local l_Humanoid_0 = v1:WaitForChild("Humanoid");
            v45 = l_Humanoid_0:GetPropertyChangedSignal("Jump"):Connect(function() --[[ Line: 162 ]]
                -- upvalues: l_Humanoid_0 (copy), v68 (copy), v69 (ref), v11 (ref)
                local l_RootPart_0 = l_Humanoid_0.RootPart;
                if l_Humanoid_0.Jump and l_RootPart_0 then
                    local v72 = workspace:Blockcast(l_RootPart_0.CFrame, Vector3.new(4, 1, 4, 0), Vector3.new(0, -12, 0, 0), v68);
                    if not v72 or not v72.Instance then
                        v69 = v69 + 1;
                        local l_v69_0 = v69;
                        for _, v75 in ipairs(v11) do
                            v75.CanCollide = true;
                        end;
                        task.wait(0.4);
                        if l_v69_0 == v69 then
                            for _, v77 in ipairs(v11) do
                                v77.CanCollide = false;
                            end;
                        end;
                    end;
                end;
            end);
        end);
        local v78 = string.split(game.Players.LocalPlayer.hidebackpack.Value, ",");
        v78[22] = "1";
        game.Players.LocalPlayer.hidebackpack.Value = table.concat(v78, ",");
        player.Character.Humanoid:UnequipTools();
        tweenService:Create(player.introvol, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
            Value = 0
        }):Play();
        lobbyModel.musicloop.Volume = player.Misc.musicvol.Value * 0.5;
        lobbyModel.musicloop:Play();
        local v79 = camera.CFrame.p - camera.Focus.p;
        local v80 = script.shop.Position - camera.CFrame.Position;
        task.wait(0);
        camera.CFrame = CFrame.new(camera.Focus.p + Vector3.new(0, v79.Y, 0) - v80.Unit * math.sqrt(v79.X ^ 2 + v79.Z ^ 2), camera.Focus.p);
        return;
    else
        local l_Misc_0 = v0:FindFirstChild("Misc");
        if l_Misc_0 then
            local l_quests_0 = l_Misc_0:FindFirstChild("quests");
            if l_quests_0 then
                local v83 = httpService:JSONDecode(l_quests_0.Value);
                local v84 = v83[qid];
                local v85 = v83[qid2];
                if v84 and v84[1] == 1 and v84[2] == 0 then
                    game.ServerStorage.SpawnItem:Fire(v0.Name, "GiftSack", "quest", "big", {
                        set = "shop", 
                        position = loc.Position, 
                        attachment = v2, 
                        requirements = {
                            qid = qid, 
                            step = 1, 
                            max = 1, 
                            clearPortalOnPickup = true
                        }
                    });
                    return;
                elseif v85 and v85[1] == 2 and v85[2] ~= 0 then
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