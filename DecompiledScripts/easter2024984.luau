http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
return {
    Title = "Epic Egg Hunt", 
    LevelRequirement = 0, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(...) --[[ Line: 32 ]] --[[ Name: StartingFunc ]]
        local l_NPC_0 = lobbyQuestStuff.NPCs:WaitForChild("Easter Bunny"):WaitForChild("NPC");
        local _ = Instance.new("Animator", l_NPC_0);
        l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
        localother = workspace.Lobby:WaitForChild("localother");
        task.spawn(function() --[[ Line: 41 ]]
            game:GetService("ContentProvider"):PreloadAsync(script:WaitForChild("stuff"):GetChildren());
        end);
        local function _(v2) --[[ Line: 45 ]] --[[ Name: Minigame ]]
            local v3 = v2:WaitForChild("cageLocation", 10);
            if v3 then
                v3:WaitForChild("remote").OnClientEvent:Connect(function() --[[ Line: 49 ]]

                end);
            end;
        end;
        workspace.ChildAdded:Connect(function(v5) --[[ Line: 54 ]]
            if v5.Name == workspace.WorkspaceVals.mname.Value then
                local v6 = v5:WaitForChild("cageLocation", 10);
                if v6 then
                    v6:WaitForChild("remote").OnClientEvent:Connect(function() --[[ Line: 49 ]]

                    end);
                end;
            end;
        end);
        local l_workspace_FirstChild_0 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
        if l_workspace_FirstChild_0 then
            local v8 = l_workspace_FirstChild_0:WaitForChild("cageLocation", 10);
            if v8 then
                v8:WaitForChild("remote").OnClientEvent:Connect(function() --[[ Line: 49 ]]

                end);
            end;
        end;
        local l_cages_0 = lobbyQuestStuff.Objects:WaitForChild("cages");
        for _, v11 in next, l_cages_0:GetChildren() do
            v11.ChildAdded:Connect(function(v12) --[[ Line: 66 ]]
                -- upvalues: v11 (copy)
                if v12.Name == player.Name then
                    local v13 = game.ReplicatedStorage.Creatures.cageLocation:Clone();
                    v13.CFrame = v11.CFrame;
                    v13.Parent = workspace.Stuff;
                    v12.AncestryChanged:Connect(function(_, v15) --[[ Line: 71 ]]
                        -- upvalues: v13 (copy)
                        if not v15 then
                            v13:Destroy();
                        end;
                    end);
                end;
            end);
        end;
        for _, v17 in next, lobbyQuestStuff.Objects.eggs1:GetChildren() do
            v17.Transparency = 1;
            v17.Size = Vector3.new();
        end;
        for _, v19 in next, lobbyQuestStuff.Objects.eggs3:GetChildren() do
            v19.Transparency = 1;
            v19.Size = Vector3.new();
        end;
        for _, v21 in next, lobbyQuestStuff.Objects.eggs4:GetChildren() do
            v21.Transparency = 1;
        end;
        lobbyQuestStuff.Objects.locater.Transparency = 1;
        lobbyQuestStuff.Objects.locater.Size = Vector3.new();
        local function v26(v22) --[[ Line: 95 ]] --[[ Name: Hit ]]
            local v23 = script.stuff.HitFX:Clone();
            local v24 = v23["hit" .. math.random(1, 3)];
            v24.PlaybackSpeed = v24.PlaybackSpeed + (math.random() - 0.5) * 0.2;
            v24.Playing = true;
            local l_ParticleEmitter_0 = v23.AFX.ParticleEmitter;
            v23.CFrame = v22;
            v23.Parent = workspace.Stuff;
            l_ParticleEmitter_0:Emit(1);
            game:GetService("Debris"):AddItem(v23, 1.2);
        end;
        local _ = lobbyQuestStuff.Sets.Obb1;
        local l_Obb2_0 = lobbyQuestStuff.Sets.Obb2;
        local l_Obb3_0 = lobbyQuestStuff.Sets.Obb3;
        local v30 = false;
        l_Obb2_0.Mover.Spinner.Touched:Connect(function(v31) --[[ Line: 110 ]]
            -- upvalues: v30 (ref), v26 (copy)
            if not v31:IsDescendantOf(player.Character) then
                return;
            else
                if string.find(v31.Name, "Leg") or string.find(v31.Name, "Foot") then
                    if v30 then
                        return;
                    else
                        v30 = true;
                        coroutine.wrap(v26)(player.Character.HumanoidRootPart.CFrame);
                        player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown);
                        task.wait(0);
                        player.Character.Humanoid.RootPart.AssemblyAngularVelocity = Vector3.new(math.random(-50, 50), math.random(-50, 50), math.random(-50, 50));
                        task.wait(0.3);
                        v30 = false;
                    end;
                end;
                return;
            end;
        end);
        for _, v33 in next, {
            l_Obb2_0.Spinner.Hose1.WaterKillbrick, 
            l_Obb2_0.Spinner.Hose2.WaterKillbrick, 
            l_Obb2_0.Spinner.Hose3.WaterKillbrick, 
            l_Obb2_0.Spinner.Hose4.WaterKillbrick
        } do
            v33.Touched:Connect(function(v34) --[[ Line: 128 ]]
                -- upvalues: v30 (ref), v26 (copy)
                if not v34:IsDescendantOf(player.Character) then
                    return;
                else
                    if string.find(v34.Name, "Torso") then
                        if v30 then
                            return;
                        else
                            v30 = true;
                            coroutine.wrap(v26)(player.Character.HumanoidRootPart.CFrame);
                            player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown);
                            task.wait(0);
                            player.Character.Humanoid.RootPart.AssemblyLinearVelocity = Vector3.new(0, -60, 0, 0);
                            task.wait(0);
                            v30 = false;
                        end;
                    end;
                    return;
                end;
            end);
        end;
        l_Obb3_0:WaitForChild("allbullets").ChildAdded:Connect(function(v35) --[[ Line: 148 ]]
            -- upvalues: v30 (ref), v26 (copy)
            if player.inround.Value then
                return;
            else
                if v35.BrickColor == BrickColor.new("Bright red") then
                    v35.Touched:Connect(function(v36) --[[ Line: 153 ]]
                        -- upvalues: v30 (ref), v26 (ref)
                        if not v36:IsDescendantOf(player.Character) then
                            return;
                        else
                            if string.find(v36.Name, "Leg") or string.find(v36.Name, "Foot") then
                                if v30 then
                                    return;
                                else
                                    v30 = true;
                                    coroutine.wrap(v26)(player.Character.HumanoidRootPart.CFrame);
                                    player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown);
                                    task.wait(0);
                                    player.Character.Humanoid.RootPart.AssemblyAngularVelocity = Vector3.new(math.random(-50, 50), math.random(-50, 50), math.random(-50, 50));
                                    task.wait(0.3);
                                    v30 = false;
                                end;
                            end;
                            return;
                        end;
                    end);
                end;
                local l_Value_0 = v35:WaitForChild("distance").Value;
                local v38 = l_Value_0 / (v35.BrickColor == BrickColor.new("Bright red") and 20 or 10);
                tweenservice:Create(v35, TweenInfo.new(v38, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    CFrame = v35.CFrame * CFrame.new(0, -l_Value_0, 0)
                }):Play();
                task.delay(v38, function() --[[ Line: 175 ]]
                    -- upvalues: v35 (copy)
                    v35.Size = Vector3.new();
                    v35.Transparency = 1;
                    v35.CanCollide = false;
                    v35.Fire.Enabled = false;
                    local v39 = game.ReplicatedStorage.DeathFX.Boom:Clone();
                    local l_Boom_0 = v39.Boom;
                    local l_Boom_1 = l_Boom_0.Boom;
                    local l_Fire_0 = l_Boom_0.Fire;
                    local l_Smoke_0 = l_Boom_0.Smoke;
                    local l_fx_0 = l_Boom_0.fx;
                    v39.CFrame = v35.CFrame;
                    v39.Parent = workspace.Stuff;
                    l_Fire_0:Emit(35);
                    l_Boom_1:Emit(2);
                    l_Smoke_0:Emit(9);
                    l_fx_0:Emit(18);
                    game:GetService("Debris"):AddItem(v39, 2);
                    game:GetService("Debris"):AddItem(v35, 3);
                end);
                return;
            end;
        end);
        task.spawn(function() --[[ Line: 197 ]]
            local v45 = false;
            local l_Debris_0 = game:GetService("Debris");
            local v47 = BrickColor.new("Sand blue");
            local v48 = BrickColor.new("Really black");
            local l_Value_1 = script:WaitForChild("stuff"):WaitForChild("tickStart").Value;
            local l_Value_2 = script:WaitForChild("stuff"):WaitForChild("tickMod").Value;
            local v51 = 0;
            while l_Value_1 > 0.05 do
                v51 = v51 + l_Value_1;
                l_Value_1 = l_Value_1 * l_Value_2;
            end;
            l_Value_1 = script.stuff.tickStart.Value;
            local l_quests_0 = player:WaitForChild("Misc"):WaitForChild("quests");
            local v53 = http:JSONDecode(l_quests_0.Value)[script.Name];
            local v54 = v53 and http:JSONDecode(v53[3]);
            local l_Children_0 = lobbyQuestStuff.Objects.cages:GetChildren();
            for _, v57 in next, l_Children_0 do
                local l_LampEgg_0 = v57:WaitForChild("LampEgg");
                if v53 and (v53[1] > 6 or v53[1] == 6 and v54.e3) then
                    l_LampEgg_0.Attachment.ParticleEmitter.Enabled = true;
                    l_LampEgg_0.Highlight.OutlineColor = Color3.fromRGB(85, 255, 255);
                    l_LampEgg_0.BrickColor = v47;
                else
                    local l_hitted_0 = l_LampEgg_0:WaitForChild("hitted");
                    local l_hitTick_0 = l_LampEgg_0:WaitForChild("hitTick");
                    l_hitted_0.OnClientEvent:Connect(function(v61) --[[ Line: 223 ]]
                        -- upvalues: l_hitTick_0 (copy)
                        l_hitTick_0.Value = v61;
                    end);
                    l_hitTick_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 226 ]]
                        -- upvalues: l_LampEgg_0 (copy), l_Children_0 (copy), v57 (copy), v47 (copy), v45 (ref), l_Value_1 (ref), l_Debris_0 (copy), l_Value_2 (copy), v48 (copy)
                        l_LampEgg_0.gong.PlaybackSpeed = 4 + (math.random() - 0.5) * 0.25;
                        l_LampEgg_0.gong:Play();
                        l_LampEgg_0.Attachment.ParticleEmitter.Enabled = true;
                        l_LampEgg_0.Highlight.OutlineColor = Color3.fromRGB(85, 255, 255);
                        l_LampEgg_0.BrickColor = BrickColor.new("Sand blue");
                        local v62 = true;
                        for _, v64 in next, l_Children_0 do
                            if v64 ~= v57 and v64.LampEgg.BrickColor == v47 then
                                v62 = false;
                            end;
                        end;
                        if v62 then
                            v45 = true;
                            local l_l_Value_1_0 = l_Value_1;
                            while l_l_Value_1_0 > 0.05 and v45 do
                                local v66 = l_LampEgg_0.tick:Clone();
                                v66.Name = "snd";
                                v66.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.05;
                                v66.Playing = true;
                                v66.Parent = l_LampEgg_0;
                                l_Debris_0:AddItem(v66, 1);
                                task.wait(l_l_Value_1_0);
                                l_l_Value_1_0 = l_l_Value_1_0 * l_Value_2;
                            end;
                            local v67 = true;
                            for _, v69 in next, l_Children_0 do
                                if v69.LampEgg.BrickColor == v48 then
                                    v67 = false;
                                end;
                            end;
                            if not v67 then
                                l_LampEgg_0.failure:Play();
                                for _, v71 in next, l_Children_0 do
                                    v71.LampEgg.Attachment.ParticleEmitter.Enabled = false;
                                    v71.LampEgg.Highlight.OutlineColor = Color3.fromRGB(51, 51, 51);
                                    v71.LampEgg.BrickColor = v48;
                                end;
                                return;
                            end;
                        else
                            local v72 = true;
                            for _, v74 in next, l_Children_0 do
                                if v74.LampEgg.BrickColor == v48 then
                                    v72 = false;
                                end;
                            end;
                            if v72 then
                                l_LampEgg_0.solved:Play();
                                v45 = false;
                            end;
                        end;
                    end);
                end;
            end;
        end);
    end, 
    Items = {
        itemname = "imageid"
    }, 
    Steps = {
        {
            npc = "Easter Bunny", 
            data = "Interaction,Egg Locater,Pick up the Egg Locater,1", 
            reward = "item,Egg Locater", 
            dialogue = {
                start = {
                    {
                        "Hello there, esteemed minigamer! Scrambling to go on an epic egg hunt?!"
                    }, 
                    {
                        "Of course you are! Now, before you crack on, you're going to need an Egg Locater. It will help you find and keep track of all the eggs to find!"
                    }, 
                    {
                        "Here, I will drop it for you to pick up."
                    }
                }, 
                mid = {
                    {
                        "It's right there, pick it up!"
                    }
                }, 
                finish = {
                    {
                        "Eggcellent! Now the fun begins!"
                    }
                }
            }, 
            hint = "Pick up the Egg Locater near the Easter Bunny", 
            serverTriggerStart = function(v75, v76, _) --[[ Line: 306 ]] --[[ Name: serverTriggerStart ]]
                local _ = http:JSONDecode(v76[3]);
                if v76[1] == 1 and v76[2] == 0 then
                    game.ServerStorage.SpawnItem:Fire(v75.Name, "Egg Locater", "quest", "big", {
                        position = lobbyQuestStuff.Objects.locater.Position, 
                        attachment = nil, 
                        requirements = {
                            qid = script.Name, 
                            step = 1, 
                            max = 1
                        }
                    });
                end;
            end
        }, 
        {
            npc = "Easter Bunny", 
            data = "Interaction,Egg,Find 15 Eggs in the Lobby,15", 
            reward = "item,Chick Magnet", 
            dialogue = {
                start = {
                    {
                        "Now then, let's get you started on your first wave of eggs, shall we? Your new Egg Locater will help you hunt!"
                    }, 
                    {
                        "All you need to do is equip it, and it will start tracking a nearby egg! It will beep faster the closer you are to one."
                    }, 
                    {
                        "You'll also notice a button while holding it, activate it to view a log of all the eggs you can find! It also has clues to help you along."
                    }, 
                    {
                        "There are 15 eggs for you to find in the Lobby. Go and look around for them! Good luck, egg hunter!"
                    }
                }, 
                mid = {
                    {
                        "Have you found the eggs yet?"
                    }
                }, 
                finish = {
                    {
                        "Good yolk!"
                    }
                }
            }, 
            hint = "Use the Egg Locater and find 15 eggs in the Lobby", 
            serverTriggerStart = function(v79, v80, v81) --[[ Line: 332 ]] --[[ Name: serverTriggerStart ]]
                local v82 = http:JSONDecode(v80[3]);
                if v80[1] == 2 then
                    local l_eggs1_0 = lobbyQuestStuff.Objects.eggs1;
                    for _, v85 in next, l_eggs1_0:GetChildren() do
                        local _ = tonumber((string.sub(v85.Name, 2)));
                        if not v82[v85.Name] then
                            game.ServerStorage.SpawnItem:Fire(v79.Name, v85.Name, "EGG", "EGG", {
                                set = 1, 
                                position = v85.Position, 
                                attachment = nil, 
                                requirements = {
                                    qid = script.Name, 
                                    step = 2, 
                                    max = 15
                                }, 
                                oneatatime = true, 
                                adornee = v85:FindFirstChild("adornee")
                            });
                        end;
                    end;
                end;
                if not v81 then
                    pcall(function() --[[ Line: 345 ]]
                        -- upvalues: v79 (copy)
                        local v87 = require(game.ReplicatedStorage.Inventory);
                        if not v87.getgearequipped(v79, "Egg Locater") then
                            v87.setgearequipped(v79, "Egg Locater", true);
                            local l_Character_0 = v79.Character;
                            if l_Character_0 then
                                local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
                                if l_Humanoid_0 then
                                    l_Humanoid_0:UnequipTools();
                                    game.ServerStorage.Gears["Egg Locater"]:clone().Parent = l_Character_0;
                                    return;
                                else
                                    game.ServerStorage.Gears["Egg Locater"]:clone().Parent = v79.Backpack;
                                    return;
                                end;
                            else
                                game.ServerStorage.Gears["Egg Locater"]:clone().Parent = v79.Backpack;
                            end;
                        end;
                    end);
                end;
            end
        }, 
        {
            npc = "Easter Bunny", 
            data = "Interaction,eggs1,Find 6 Eggs in Minigames,6", 
            reward = "item,Chick Horde", 
            dialogue = {
                start = {
                    {
                        "Let's make things a litte more eggteresting, shall we?"
                    }, 
                    {
                        "Play some minigames and find 6 more eggs! Good luck!"
                    }
                }, 
                mid = {
                    {
                        "Found them eggs yet?"
                    }
                }, 
                finish = {
                    {
                        "You found them! Eggslemplary!"
                    }
                }
            }, 
            hint = "Use the Egg Locater and find 6 eggs in minigames", 
            serverTriggerStart = function(v90, v91) --[[ Line: 384 ]] --[[ Name: serverTriggerStart ]]
                if v91[1] == 3 then
                    local v92 = nil;
                    do
                        local l_v92_0 = v92;
                        l_v92_0 = workspace.ChildAdded:Connect(function(v94) --[[ Line: 387 ]]
                            -- upvalues: v91 (ref), v90 (copy), l_v92_0 (ref)
                            if v94.Name == workspace.WorkspaceVals.mname.Value then
                                v91 = http:JSONDecode(v90.Misc.quests.Value)[script.Name];
                                if v91[1] == 3 then
                                    local v95 = http:JSONDecode(v91[3]);
                                    for _, v97 in next, {
                                        "eOther", 
                                        "eLuck", 
                                        "eController", 
                                        "eTeam", 
                                        "eRacing", 
                                        "eVersus"
                                    } do
                                        task.spawn(function() --[[ Line: 393 ]]
                                            -- upvalues: v94 (copy), v97 (copy), v95 (copy), v90 (ref)
                                            local v98 = v94:WaitForChild(v97, 10);
                                            if v98 and not v95[v97] then
                                                game.ServerStorage.SpawnItem:Fire(v90.Name, v97, "EGG", "EGG", {
                                                    set = 2, 
                                                    position = v98.Position, 
                                                    attachment = "minigame", 
                                                    requirements = {
                                                        qid = script.Name, 
                                                        step = 3, 
                                                        max = 6
                                                    }, 
                                                    oneatatime = true
                                                });
                                            end;
                                        end);
                                    end;
                                    return;
                                else
                                    l_v92_0:Disconnect();
                                end;
                            end;
                        end);
                    end;
                end;
            end, 
            trigger = function(_) --[[ Line: 407 ]] --[[ Name: trigger ]]

            end
        }, 
        {
            npc = "Easter Bunny", 
            data = "Interaction,eggs2,Find 5 Eggs in the Lobby,5", 
            reward = "item,Easter Aura", 
            dialogue = {
                start = {
                    {
                        "These next eggs will be even harder to obtain! They have been locked away behind egg-shaped doors."
                    }, 
                    {
                        "Once you find a door, it will open for you to pass, revealing a challenge room for you to overcome for an egg!"
                    }, 
                    {
                        "You must use your wits and dexterity to retrieve these eggs! Up for the task? Good for you!"
                    }
                }, 
                mid = {
                    {
                        "Have you found the eggs yet?"
                    }
                }, 
                finish = {
                    {
                        "Eggtastic!"
                    }
                }
            }, 
            hint = "Use the Egg Locater and find 5 eggs in the Lobby", 
            serverTriggerStart = function(v100, v101) --[[ Line: 429 ]] --[[ Name: serverTriggerStart ]]
                local v102 = http:JSONDecode(v101[3]);
                if v101[1] == 4 then
                    local l_eggs3_0 = lobbyQuestStuff.Objects.eggs3;
                    for _, v105 in next, l_eggs3_0:GetChildren() do
                        local _ = tonumber((string.sub(v105.Name, 2)));
                        if not v102[v105.Name] then
                            if v105:FindFirstChild("puzzle") then
                                game.ServerStorage.SpawnItem:Fire(v100.Name, v105.Name, "EGG", "EGGPUZZLE", {
                                    set = 3, 
                                    position = v105.Position, 
                                    attachment = nil, 
                                    requirements = {
                                        qid = script.Name, 
                                        step = 4, 
                                        max = 5
                                    }
                                });
                            else
                                game.ServerStorage.SpawnItem:Fire(v100.Name, v105.Name, "EGG", "EGG", {
                                    set = 3, 
                                    position = v105.Position, 
                                    attachment = nil, 
                                    requirements = {
                                        qid = script.Name, 
                                        step = 4, 
                                        max = 5
                                    }, 
                                    oneatatime = true
                                });
                            end;
                        end;
                    end;
                end;
            end, 
            triggerStart = function(v107) --[[ Line: 445 ]] --[[ Name: triggerStart ]]
                local v108 = BrickColor.new("Lime green");
                local v109 = BrickColor.new("Gold");
                local v110 = http:JSONDecode(v107[3]);
                local l_Puzzle1_0 = lobbyQuestStuff.Sets.Puzzle1;
                local l_PrimaryPart_0 = l_Puzzle1_0.PrimaryPart;
                local l_Puzzle_0 = l_Puzzle1_0.Puzzle;
                if v107[1] == 4 and not v110[l_PrimaryPart_0.egg.Value.Name] then
                    for _, v115 in next, l_Puzzle_0:GetChildren() do
                        local l_MeshPart_0 = v115:FindFirstChild("MeshPart");
                        if l_MeshPart_0 then
                            l_MeshPart_0.promptInteract.Enabled = true;
                        end;
                    end;
                elseif v107[1] > 4 or v107[1] == 4 and v110[l_PrimaryPart_0.egg.Value.Name] then
                    for _, v118 in next, l_Puzzle_0:GetChildren() do
                        local l_MeshPart_1 = v118:FindFirstChild("MeshPart");
                        if l_MeshPart_1 then
                            l_MeshPart_1.BrickColor = v108;
                            l_MeshPart_1.Attachment.galaxy.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(51, 255, 51)), 
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(51, 255, 51))
                            });
                            l_MeshPart_1.Attachment.ParticleEmitter.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(127, 255, 127)), 
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(127, 255, 127))
                            });
                            l_MeshPart_1.Attachment.shock.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 0)), 
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 0))
                            });
                            l_MeshPart_1.Attachment.wave.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(127, 255, 127)), 
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(127, 255, 127))
                            });
                        end;
                    end;
                end;
                local l_Puzzle2_0 = lobbyQuestStuff.Sets.Puzzle2;
                local l_PrimaryPart_1 = l_Puzzle2_0.PrimaryPart;
                local l_Puzzle_1 = l_Puzzle2_0.Puzzle;
                if v107[1] == 4 and not v110[l_PrimaryPart_1.egg.Value.Name] then
                    for _, v124 in next, l_Puzzle_1:GetChildren() do
                        if v124:IsA("Part") then
                            v124.promptInteract.Enabled = true;
                        end;
                    end;
                elseif v107[1] > 4 or v107[1] == 4 and v110[l_PrimaryPart_1.egg.Value.Name] then
                    for _, v126 in next, l_Puzzle_1:GetChildren() do
                        if v126:IsA("Part") then
                            v126.BrickColor = v109;
                            v126.Attachment.ParticleEmitter.Enabled = true;
                            v126.Attachment.galaxy.Enabled = true;
                        end;
                    end;
                end;
                task.spawn(function() --[[ Line: 489 ]]
                    -- upvalues: v107 (copy)
                    local l_doors_0 = lobbyQuestStuff.Objects.doors;
                    local v128 = {};
                    for _, v130 in next, l_doors_0:GetChildren() do
                        local l_Handle_0 = v130:WaitForChild("Handle");
                        local l_Egg_0 = v130:WaitForChild("Egg");
                        v128[v130] = {
                            [l_Handle_0] = v130.CFrame:ToObjectSpace(l_Handle_0.CFrame), 
                            [l_Egg_0] = v130.CFrame:ToObjectSpace(l_Egg_0.CFrame)
                        };
                    end;
                    if v107[1] == 4 then
                        local l_inOutSine_0 = require(game.ReplicatedStorage.Easing).inOutSine;
                        local l_min_0 = math.min;
                        local v135 = {};
                        local v136 = nil;
                        while task.wait(1) do
                            if not v136 or not v136.Parent then
                                local l_Character_1 = player.Character;
                                if l_Character_1 then
                                    v136 = l_Character_1:FindFirstChild("HumanoidRootPart");
                                end;
                            end;
                            if v136 then
                                for _, v139 in next, l_doors_0:GetChildren() do
                                    if (v136.Position - v139.Position).Magnitude < 10 and not v135[v139] then
                                        v135[v139] = true;
                                        v139.egg.Value.door.Value = nil;
                                        v139.eggtree.PlaybackSpeed = 1.5 + (math.random() - 0.5) * 0.25;
                                        v139.eggtree:Play();
                                        v139.AFX.wave:Emit(1);
                                        v139.Egg.Sparks.Enabled = true;
                                        v139.Egg.Attachment.Appear.Enabled = true;
                                        v139.Egg.Attachment.Take:Emit(20);
                                        task.wait(0.6);
                                        v139.Smoke.Enabled = true;
                                        v139.rumble:Play();
                                        v139.dirt:Play();
                                        v139.dirt.Volume = 0;
                                        tweenservice:Create(v139.dirt, TweenInfo.new(0.6), {
                                            Volume = 0.5
                                        }):Play();
                                        local l_Position_0 = v139.Position;
                                        local l_CFrame_0 = v139.CFrame;
                                        local v142 = l_CFrame_0 - Vector3.new(0, 11, 0, 0);
                                        local v143 = 0;
                                        local v144 = 0;
                                        while v144 < 1 do
                                            v144 = l_min_0(1, v144 + v143 / 5);
                                            v139.CFrame = l_CFrame_0:Lerp(v142, l_inOutSine_0(v144, 0, 1, 1));
                                            local v145 = v139.Position - l_Position_0;
                                            v139.rumble.Volume = v145.Magnitude * 4;
                                            l_Position_0 = v139.Position;
                                            for v146, v147 in next, v128[v139] do
                                                v146.CFrame = v139.CFrame * v147;
                                            end;
                                            v143 = step:Wait();
                                        end;
                                        v139.Smoke.Enabled = false;
                                        v139.rumble:Stop();
                                        v139.Egg.Sparks.Enabled = false;
                                        v139.Egg.Attachment.Appear.Enabled = false;
                                    end;
                                end;
                            end;
                        end;
                    elseif v107[1] > 4 then
                        for _, v149 in next, l_doors_0:GetChildren() do
                            v149.CFrame = v149.CFrame - Vector3.new(0, 11, 0, 0);
                            for v150, v151 in next, v128[v149] do
                                v150.CFrame = v149.CFrame * v151;
                            end;
                        end;
                    end;
                end);
                local l_inround_0 = player.inround;
                local l_Angles_0 = CFrame.Angles;
                local _ = Vector3.new;
                local l_cos_0 = math.cos;
                local l_clamp_0 = math.clamp;
                local function _(v157, v158, v159, v160) --[[ Line: 571 ]] --[[ Name: inOutSine ]]
                    -- upvalues: l_cos_0 (copy)
                    return -v159 / 2 * (l_cos_0(3.141592653589793 * v157 / v160) - 1) + v158;
                end;
                task.spawn(function() --[[ Line: 574 ]]
                    local l_Obb1_1 = lobbyQuestStuff:WaitForChild("Sets"):WaitForChild("Obb1");
                    local v163 = {
                        l_Obb1_1:WaitForChild("Mover1"):WaitForChild("Mover"), 
                        l_Obb1_1:WaitForChild("Mover3"):WaitForChild("Mover2"), 
                        l_Obb1_1:WaitForChild("Mover4"):WaitForChild("Mover1"), 
                        l_Obb1_1:WaitForChild("Mover2"):WaitForChild("Mover"), 
                        l_Obb1_1:WaitForChild("Mover3"):WaitForChild("Mover1"), 
                        l_Obb1_1:WaitForChild("Mover4"):WaitForChild("Mover2"), 
                        l_Obb1_1:WaitForChild("Mover5"):WaitForChild("Mover")
                    };
                    for _, v165 in next, v163 do
                        local l_CFrame_1 = v165.CFrame;
                        local l_inv_0 = v165:WaitForChild("inv");
                        l_inv_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 588 ]]
                            -- upvalues: l_inv_0 (copy), v165 (copy), l_CFrame_1 (copy)
                            if not player.inround.Value then
                                if l_inv_0.Value then
                                    v165.ins.PlaybackSpeed = 1.2 + (math.random() - 0.5) * 0.2;
                                    v165.ins:Play();
                                    tweenservice:Create(v165, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {
                                        CFrame = l_CFrame_1 * CFrame.new(0, 0, v165.Size.Z - 0.2)
                                    }):Play();
                                    task.wait(0.35);
                                    v165.CanCollide = false;
                                    return;
                                else
                                    v165.out.PlaybackSpeed = 0.5 + (math.random() - 0.5) * 0.05;
                                    v165.out:Play();
                                    tweenservice:Create(v165, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {
                                        CFrame = l_CFrame_1
                                    }):Play();
                                    v165.CanCollide = true;
                                end;
                            end;
                        end);
                    end;
                end);
                task.spawn(function() --[[ Line: 606 ]]
                    -- upvalues: l_inround_0 (copy), l_clamp_0 (copy), l_cos_0 (copy), l_Angles_0 (copy)
                    local l_Obb2_1 = lobbyQuestStuff:WaitForChild("Sets"):WaitForChild("Obb2");
                    local l_Mover1_0 = l_Obb2_1:WaitForChild("Movers"):WaitForChild("Mover1");
                    local l_Mover2_0 = l_Obb2_1:WaitForChild("Movers"):WaitForChild("Mover2");
                    local l_Mover3_0 = l_Obb2_1:WaitForChild("Movers"):WaitForChild("Mover3");
                    local l_Mover4_0 = l_Obb2_1:WaitForChild("Movers"):WaitForChild("Mover4");
                    local l_Long_0 = l_Obb2_1:WaitForChild("Mover"):WaitForChild("Long");
                    local l_Ring1_0 = l_Obb2_1:WaitForChild("Spinner"):WaitForChild("Ring1");
                    local l_Ring2_0 = l_Obb2_1:WaitForChild("Spinner"):WaitForChild("Ring2");
                    local v176 = {};
                    for _, v178 in next, {
                        l_Mover1_0:WaitForChild("Mover"), 
                        l_Mover2_0:WaitForChild("Mover"), 
                        l_Mover3_0:WaitForChild("Mover"), 
                        l_Mover4_0:WaitForChild("Mover"), 
                        l_Ring1_0, 
                        l_Ring2_0, 
                        l_Long_0
                    } do
                        v176[v178.PrimaryPart] = {};
                        for _, v180 in next, v178:GetChildren() do
                            if v180 ~= v178.PrimaryPart then
                                v176[v178.PrimaryPart][v180] = v178.PrimaryPart.CFrame:ToObjectSpace(v180.CFrame);
                            end;
                        end;
                    end;
                    local function v272() --[[ Line: 626 ]] --[[ Name: InitiateObb2 ]]
                        -- upvalues: l_Long_0 (copy), l_inround_0 (ref), l_clamp_0 (ref), l_cos_0 (ref), v176 (copy), l_Mover1_0 (copy), l_Mover2_0 (copy), l_Mover3_0 (copy), l_Mover4_0 (copy), l_Ring1_0 (copy), l_Obb2_1 (copy), l_Angles_0 (ref), l_Ring2_0 (copy)
                        local l_DistributedGameTime_0 = workspace.DistributedGameTime;
                        task.spawn(function() --[[ Line: 628 ]]
                            -- upvalues: l_Long_0 (ref), l_DistributedGameTime_0 (copy), l_inround_0 (ref), l_clamp_0 (ref), l_cos_0 (ref), v176 (ref)
                            local l_PrimaryPart_2 = l_Long_0.PrimaryPart;
                            local l_CFrame_2 = l_PrimaryPart_2.CFrame;
                            local l_Position_1 = l_PrimaryPart_2.Position;
                            local l_CFrame_3 = l_PrimaryPart_2.CFrame;
                            local v186 = l_CFrame_3 * CFrame.new(0, 0, 12);
                            local l_l_DistributedGameTime_0_0 = l_DistributedGameTime_0;
                            local v188 = 0;
                            while not l_inround_0.Value do
                                l_l_DistributedGameTime_0_0 = l_l_DistributedGameTime_0_0 + v188 * 0.5;
                                local v189 = l_clamp_0(l_l_DistributedGameTime_0_0 % 2, 0, 2);
                                l_PrimaryPart_2.CFrame = l_CFrame_3:Lerp(v186, -0.5 * (l_cos_0(3.141592653589793 * (v189 > 1 and 1 - (v189 - 1) or v189) / 1) - 1) + 0);
                                l_PrimaryPart_2.AssemblyLinearVelocity = (l_PrimaryPart_2.Position - l_Position_1) / v188 - l_PrimaryPart_2.CFrame.RightVector * 10;
                                l_Position_1 = l_PrimaryPart_2.Position;
                                for v190, v191 in next, v176[l_PrimaryPart_2] do
                                    v190.CFrame = l_PrimaryPart_2.CFrame * v191;
                                end;
                                v188 = step:Wait();
                            end;
                            l_PrimaryPart_2.CFrame = l_CFrame_2;
                            for v192, v193 in next, v176[l_PrimaryPart_2] do
                                v192.CFrame = l_PrimaryPart_2.CFrame * v193;
                            end;
                        end);
                        task.spawn(function() --[[ Line: 658 ]]
                            -- upvalues: l_Mover1_0 (ref), l_DistributedGameTime_0 (copy), l_inround_0 (ref), l_clamp_0 (ref), l_cos_0 (ref), v176 (ref)
                            local l_PrimaryPart_3 = l_Mover1_0.Mover.PrimaryPart;
                            local l_CFrame_4 = l_PrimaryPart_3.CFrame;
                            local l_Position_2 = l_PrimaryPart_3.Position;
                            local v197 = l_Mover1_0.Part.Size.X - l_PrimaryPart_3.Size.X - 0.4;
                            local l_CFrame_5 = l_PrimaryPart_3.CFrame;
                            local v199 = l_CFrame_5 * CFrame.new(-v197, 0, 0);
                            local l_l_DistributedGameTime_0_1 = l_DistributedGameTime_0;
                            local v201 = 0;
                            while not l_inround_0.Value do
                                l_l_DistributedGameTime_0_1 = l_l_DistributedGameTime_0_1 + v201 * 0.4;
                                local v202 = l_clamp_0(l_l_DistributedGameTime_0_1 % 2, 0, 2);
                                l_PrimaryPart_3.CFrame = l_CFrame_5:Lerp(v199, -0.5 * (l_cos_0(3.141592653589793 * (v202 > 1 and 1 - (v202 - 1) or v202) / 1) - 1) + 0);
                                l_PrimaryPart_3.AssemblyLinearVelocity = (l_PrimaryPart_3.Position - l_Position_2) / v201;
                                l_Position_2 = l_PrimaryPart_3.Position;
                                for v203, v204 in next, v176[l_PrimaryPart_3] do
                                    v203.CFrame = l_PrimaryPart_3.CFrame * v204;
                                end;
                                v201 = step:Wait();
                            end;
                            l_PrimaryPart_3.CFrame = l_CFrame_4;
                            for v205, v206 in next, v176[l_PrimaryPart_3] do
                                v205.CFrame = l_PrimaryPart_3.CFrame * v206;
                            end;
                        end);
                        task.spawn(function() --[[ Line: 688 ]]
                            -- upvalues: l_Mover2_0 (ref), l_DistributedGameTime_0 (copy), l_inround_0 (ref), l_clamp_0 (ref), l_cos_0 (ref), v176 (ref)
                            local l_PrimaryPart_4 = l_Mover2_0.Mover.PrimaryPart;
                            local l_CFrame_6 = l_PrimaryPart_4.CFrame;
                            local l_Position_3 = l_PrimaryPart_4.Position;
                            local v210 = l_Mover2_0.Part.Size.X - l_PrimaryPart_4.Size.X - 0.4;
                            local l_CFrame_7 = l_PrimaryPart_4.CFrame;
                            local v212 = l_CFrame_7 * CFrame.new(v210, 0, 0);
                            local l_l_DistributedGameTime_0_2 = l_DistributedGameTime_0;
                            local v214 = 0;
                            while not l_inround_0.Value do
                                l_l_DistributedGameTime_0_2 = l_l_DistributedGameTime_0_2 + v214 * 0.3;
                                local v215 = l_clamp_0(l_l_DistributedGameTime_0_2 % 2, 0, 2);
                                l_PrimaryPart_4.CFrame = l_CFrame_7:Lerp(v212, -0.5 * (l_cos_0(3.141592653589793 * (v215 > 1 and 1 - (v215 - 1) or v215) / 1) - 1) + 0);
                                l_PrimaryPart_4.AssemblyLinearVelocity = (l_PrimaryPart_4.Position - l_Position_3) / v214;
                                l_Position_3 = l_PrimaryPart_4.Position;
                                for v216, v217 in next, v176[l_PrimaryPart_4] do
                                    v216.CFrame = l_PrimaryPart_4.CFrame * v217;
                                end;
                                v214 = step:Wait();
                            end;
                            l_PrimaryPart_4.CFrame = l_CFrame_6;
                            for v218, v219 in next, v176[l_PrimaryPart_4] do
                                v218.CFrame = l_PrimaryPart_4.CFrame * v219;
                            end;
                        end);
                        task.spawn(function() --[[ Line: 718 ]]
                            -- upvalues: l_Mover3_0 (ref), l_DistributedGameTime_0 (copy), l_inround_0 (ref), l_clamp_0 (ref), l_cos_0 (ref), v176 (ref)
                            local l_PrimaryPart_5 = l_Mover3_0.Mover.PrimaryPart;
                            local l_CFrame_8 = l_PrimaryPart_5.CFrame;
                            local l_Position_4 = l_PrimaryPart_5.Position;
                            local v223 = l_Mover3_0.Part.Size.X - l_PrimaryPart_5.Size.X - 0.4;
                            local l_CFrame_9 = l_PrimaryPart_5.CFrame;
                            local v225 = l_CFrame_9 * CFrame.new(-v223, 0, 0);
                            local l_l_DistributedGameTime_0_3 = l_DistributedGameTime_0;
                            local v227 = 0;
                            while not l_inround_0.Value do
                                l_l_DistributedGameTime_0_3 = l_l_DistributedGameTime_0_3 + v227 * 0.6;
                                local v228 = l_clamp_0(l_l_DistributedGameTime_0_3 % 2, 0, 2);
                                l_PrimaryPart_5.CFrame = l_CFrame_9:Lerp(v225, -0.5 * (l_cos_0(3.141592653589793 * (v228 > 1 and 1 - (v228 - 1) or v228) / 1) - 1) + 0);
                                l_PrimaryPart_5.AssemblyLinearVelocity = (l_PrimaryPart_5.Position - l_Position_4) / v227;
                                l_Position_4 = l_PrimaryPart_5.Position;
                                for v229, v230 in next, v176[l_PrimaryPart_5] do
                                    v229.CFrame = l_PrimaryPart_5.CFrame * v230;
                                end;
                                v227 = step:Wait();
                            end;
                            l_PrimaryPart_5.CFrame = l_CFrame_8;
                            for v231, v232 in next, v176[l_PrimaryPart_5] do
                                v231.CFrame = l_PrimaryPart_5.CFrame * v232;
                            end;
                        end);
                        task.spawn(function() --[[ Line: 748 ]]
                            -- upvalues: l_Mover4_0 (ref), l_DistributedGameTime_0 (copy), l_inround_0 (ref), l_clamp_0 (ref), l_cos_0 (ref), v176 (ref)
                            local l_PrimaryPart_6 = l_Mover4_0.Mover.PrimaryPart;
                            local l_CFrame_10 = l_PrimaryPart_6.CFrame;
                            local l_Position_5 = l_PrimaryPart_6.Position;
                            local v236 = l_Mover4_0.Part.Size.X - l_PrimaryPart_6.Size.X - 0.4;
                            local l_CFrame_11 = l_PrimaryPart_6.CFrame;
                            local v238 = l_CFrame_11 * CFrame.new(v236, 0, 0);
                            local l_l_DistributedGameTime_0_4 = l_DistributedGameTime_0;
                            local v240 = 0;
                            while not l_inround_0.Value do
                                l_l_DistributedGameTime_0_4 = l_l_DistributedGameTime_0_4 + v240 * 0.8;
                                local v241 = l_clamp_0(l_l_DistributedGameTime_0_4 % 2, 0, 2);
                                l_PrimaryPart_6.CFrame = l_CFrame_11:Lerp(v238, -0.5 * (l_cos_0(3.141592653589793 * (v241 > 1 and 1 - (v241 - 1) or v241) / 1) - 1) + 0);
                                l_PrimaryPart_6.AssemblyLinearVelocity = (l_PrimaryPart_6.Position - l_Position_5) / v240;
                                l_Position_5 = l_PrimaryPart_6.Position;
                                for v242, v243 in next, v176[l_PrimaryPart_6] do
                                    v242.CFrame = l_PrimaryPart_6.CFrame * v243;
                                end;
                                v240 = step:Wait();
                            end;
                            l_PrimaryPart_6.CFrame = l_CFrame_10;
                            for v244, v245 in next, v176[l_PrimaryPart_6] do
                                v244.CFrame = l_PrimaryPart_6.CFrame * v245;
                            end;
                        end);
                        task.spawn(function() --[[ Line: 778 ]]
                            -- upvalues: l_Ring1_0 (ref), l_Obb2_1 (ref), l_DistributedGameTime_0 (copy), l_inround_0 (ref), l_Angles_0 (ref), v176 (ref)
                            local l_PrimaryPart_7 = l_Ring1_0.PrimaryPart;
                            local l_Hose2_0 = l_Obb2_1.Spinner.Hose2;
                            local l_Hose3_0 = l_Obb2_1.Spinner.Hose3;
                            local v249 = false;
                            local l_CFrame_12 = l_PrimaryPart_7.CFrame;
                            local l_CFrame_13 = l_PrimaryPart_7.CFrame;
                            l_PrimaryPart_7.AssemblyAngularVelocity = Vector3.new(0, -0.6000000238418579, 0, 0);
                            local l_l_DistributedGameTime_0_5 = l_DistributedGameTime_0;
                            local v253 = 0;
                            while not l_inround_0.Value do
                                l_l_DistributedGameTime_0_5 = l_l_DistributedGameTime_0_5 + v253 * 0.6;
                                local v254 = (l_l_DistributedGameTime_0_5 + 1.5707963267948966) % 3.141592653589793;
                                if v254 < 0.5235987755982988 or v254 > 2.6179938779914944 then
                                    if not v249 then
                                        v249 = true;
                                        l_Hose2_0.WaterKillbrick.Sound.TimePosition = 0;
                                        l_Hose2_0.Working.WaterHit.Stream.Enabled = true;
                                        l_Hose2_0.Working.WaterHit2.Stream.Enabled = false;
                                        l_Hose2_0.Working.WaterSpout2.Stream.Enabled = false;
                                        l_Hose2_0.Working.WaterSpoutThin2.Stream2.Enabled = false;
                                        l_Hose3_0.WaterKillbrick.Sound.TimePosition = 1;
                                        l_Hose3_0.Working.WaterHit.Stream.Enabled = true;
                                        l_Hose3_0.Working.WaterHit2.Stream.Enabled = false;
                                        l_Hose3_0.Working.WaterSpout2.Stream.Enabled = false;
                                        l_Hose3_0.Working.WaterSpoutThin2.Stream2.Enabled = false;
                                    end;
                                elseif v249 then
                                    v249 = false;
                                    l_Hose2_0.Working.WaterHit2.Stream.Enabled = true;
                                    l_Hose2_0.Working.WaterHit.Stream.Enabled = false;
                                    l_Hose2_0.Working.WaterSpout2.Stream.Enabled = true;
                                    l_Hose2_0.Working.WaterSpoutThin2.Stream2.Enabled = true;
                                    l_Hose3_0.Working.WaterHit2.Stream.Enabled = true;
                                    l_Hose3_0.Working.WaterHit.Stream.Enabled = false;
                                    l_Hose3_0.Working.WaterSpout2.Stream.Enabled = true;
                                    l_Hose3_0.Working.WaterSpoutThin2.Stream2.Enabled = true;
                                end;
                                l_PrimaryPart_7.CFrame = l_CFrame_13 * l_Angles_0(l_l_DistributedGameTime_0_5, 0, 0);
                                for v255, v256 in next, v176[l_PrimaryPart_7] do
                                    v255.CFrame = l_PrimaryPart_7.CFrame * v256;
                                end;
                                v253 = step:Wait();
                            end;
                            l_PrimaryPart_7.CFrame = l_CFrame_12;
                            for v257, v258 in next, v176[l_PrimaryPart_7] do
                                v257.CFrame = l_PrimaryPart_7.CFrame * v258;
                            end;
                        end);
                        task.spawn(function() --[[ Line: 835 ]]
                            -- upvalues: l_Ring2_0 (ref), l_Obb2_1 (ref), l_DistributedGameTime_0 (copy), l_inround_0 (ref), l_Angles_0 (ref), v176 (ref)
                            local l_PrimaryPart_8 = l_Ring2_0.PrimaryPart;
                            local l_Hose1_0 = l_Obb2_1.Spinner.Hose1;
                            local l_Hose4_0 = l_Obb2_1.Spinner.Hose4;
                            local v262 = false;
                            local l_CFrame_14 = l_PrimaryPart_8.CFrame;
                            local l_CFrame_15 = l_PrimaryPart_8.CFrame;
                            l_PrimaryPart_8.AssemblyAngularVelocity = Vector3.new(0, 0.4000000059604645, 0, 0);
                            local l_l_DistributedGameTime_0_6 = l_DistributedGameTime_0;
                            local v266 = 0;
                            while not l_inround_0.Value do
                                l_l_DistributedGameTime_0_6 = l_l_DistributedGameTime_0_6 + v266 * -0.4;
                                local v267 = l_l_DistributedGameTime_0_6 % 3.141592653589793;
                                if v267 < 0.2617993877991494 or v267 > 2.8797932657906435 then
                                    if not v262 then
                                        v262 = true;
                                        l_Hose1_0.WaterKillbrick.Sound.TimePosition = 2;
                                        l_Hose1_0.Working.WaterHit.Stream.Enabled = true;
                                        l_Hose1_0.Working.WaterHit2.Stream.Enabled = false;
                                        l_Hose1_0.Working.WaterSpout2.Stream.Enabled = false;
                                        l_Hose1_0.Working.WaterSpoutThin2.Stream2.Enabled = false;
                                        l_Hose4_0.WaterKillbrick.Sound.TimePosition = 3;
                                        l_Hose4_0.Working.WaterHit.Stream.Enabled = true;
                                        l_Hose4_0.Working.WaterHit2.Stream.Enabled = false;
                                        l_Hose4_0.Working.WaterSpout2.Stream.Enabled = false;
                                        l_Hose4_0.Working.WaterSpoutThin2.Stream2.Enabled = false;
                                    end;
                                elseif v262 then
                                    v262 = false;
                                    l_Hose1_0.Working.WaterHit2.Stream.Enabled = true;
                                    l_Hose1_0.Working.WaterHit.Stream.Enabled = false;
                                    l_Hose1_0.Working.WaterSpout2.Stream.Enabled = true;
                                    l_Hose1_0.Working.WaterSpoutThin2.Stream2.Enabled = true;
                                    l_Hose4_0.Working.WaterHit2.Stream.Enabled = true;
                                    l_Hose4_0.Working.WaterHit.Stream.Enabled = false;
                                    l_Hose4_0.Working.WaterSpout2.Stream.Enabled = true;
                                    l_Hose4_0.Working.WaterSpoutThin2.Stream2.Enabled = true;
                                end;
                                l_PrimaryPart_8.CFrame = l_CFrame_15 * l_Angles_0(l_l_DistributedGameTime_0_6, 0, 0);
                                for v268, v269 in next, v176[l_PrimaryPart_8] do
                                    v268.CFrame = l_PrimaryPart_8.CFrame * v269;
                                end;
                                v266 = step:Wait();
                            end;
                            l_PrimaryPart_8.CFrame = l_CFrame_14;
                            for v270, v271 in next, v176[l_PrimaryPart_8] do
                                v270.CFrame = l_PrimaryPart_8.CFrame * v271;
                            end;
                        end);
                    end;
                    v272();
                    player.inround:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 893 ]]
                        -- upvalues: v272 (copy)
                        if not player.inround.Value then
                            v272();
                        end;
                    end);
                end);
            end
        }, 
        {
            npc = "Easter Bunny", 
            data = "InteractionConditional,Egg Hammer,Obtain the Egg Hammer,1", 
            reward = "choice,2", 
            dialogue = {
                start = {
                    {
                        "Now it's time for some advanced egg hunting! You'll need an extra tool to find these next eggs!"
                    }, 
                    {
                        "Sometimes you just need to smash stuff to get the job done, amiright?! An Egg Hammer will do short work of this!"
                    }, 
                    {
                        "There seems to be an Egg Hammer being given away as a prize in a minigame called \"Collection Contention\"."
                    }, 
                    {
                        "Play this minigame and collect at least 30 eggs, and the hammer will be yours!"
                    }
                }, 
                mid = {
                    {
                        "Have you got the hammer yet? Maybe a minigame choice can help speed things along."
                    }
                }, 
                finish = {
                    {
                        "You've got it! Eggmazing!"
                    }
                }
            }, 
            hint = "Obtain the Egg Hammer by playing Collection Contention and collecting at least 30 eggs."
        }, 
        {
            npc = "Easter Bunny", 
            data = "Interaction,eggs3,Find the 3 Rare Eggs,3", 
            reward = "item,Mini Easter Bunny", 
            dialogue = {
                start = {
                    {
                        "Now that you have the Egg Hammer, you can use it to hunt for these rarest eggs! Your Egg Locater cannot find these eggs, but I believe in you!"
                    }, 
                    {
                        "Look for anything out-of-the-ordinary, and hit it with your hammer until you get those eggs!"
                    }
                }, 
                mid = {
                    {
                        "Having trouble?"
                    }
                }, 
                finish = {
                    {
                        "Eggtacular! You truly are a master egg hunter! You eggsolutely deserve this final reward!"
                    }, 
                    {
                        "Oh, I see there is one final egg left according to your Egg Locater. I'm afraid I can't help you crack that one... Good luck if you choose to go for it!"
                    }, 
                    {
                        "Before you go, keep smashing any Evil Eggs you find! There is a contest going on for the most smashed eggs!"
                    }, 
                    {
                        "Have a very happy Easter, my friend! Ta-ta for now!"
                    }
                }
            }, 
            hint = "Find 3 eggs in the Lobby and minigames using the Egg Hammer", 
            serverTriggerStart = function(v273, v274, v275) --[[ Line: 941 ]] --[[ Name: serverTriggerStart ]]
                local l_quests_1 = v273.Misc.quests;
                local v277 = http:JSONDecode(v274[3]);
                if v274[1] == 6 then
                    if not v277.e1 then
                        local v278 = 1;
                        local l_BindableFunction_0 = Instance.new("BindableFunction");
                        l_BindableFunction_0.Name = "rocketEggRemote";
                        l_BindableFunction_0.Parent = v273;
                        local l_IntValue_0 = Instance.new("IntValue");
                        l_IntValue_0.Name = "hits";
                        l_IntValue_0.Parent = l_BindableFunction_0;
                        local l_l_IntValue_0_0 = l_IntValue_0 --[[ copy: 7 -> 19 ]];
                        do
                            local l_v278_0 = v278;
                            l_BindableFunction_0.OnInvoke = function(v283, v284) --[[ Line: 953 ]]
                                -- upvalues: v273 (copy), l_v278_0 (ref), l_l_IntValue_0_0 (copy), l_quests_1 (copy)
                                if v283 ~= v273 then
                                    return;
                                else
                                    local l_Character_2 = v283.Character;
                                    if not l_Character_2 or not l_Character_2.Parent then
                                        return;
                                    else
                                        local l_Humanoid_1 = l_Character_2:FindFirstChild("Humanoid");
                                        if not l_Humanoid_1 or l_Humanoid_1.Health == 0 or not l_Humanoid_1.RootPart then
                                            return;
                                        else
                                            local v287 = lobbyQuestStuff.Objects.eggs4["e" .. l_v278_0];
                                            if (v287.Position - l_Humanoid_1.RootPart.Position).Magnitude < 21 and v284 == v287 then
                                                l_v278_0 = l_v278_0 + 1;
                                                l_l_IntValue_0_0.Value = l_v278_0;
                                                if l_v278_0 > 7 then
                                                    local v288 = http:JSONDecode(l_quests_1.Value);
                                                    local v289 = http:JSONDecode(v288[script.Name][3]);
                                                    if v288[script.Name][1] == 6 and not v289.e1 then
                                                        game.ServerStorage.SpawnItem:Fire(v273.Name, "e1", "EGG", "EGG", {
                                                            set = 4, 
                                                            position = lobbyQuestStuff.Objects.eggs4.e7.Position, 
                                                            attachment = nil, 
                                                            requirements = {
                                                                qid = script.Name, 
                                                                step = 6, 
                                                                max = 3
                                                            }
                                                        });
                                                    end;
                                                end;
                                                return true;
                                            else
                                                return;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    if not v277.e2 then
                        local v290 = 0;
                        local l_BindableFunction_1 = Instance.new("BindableFunction");
                        l_BindableFunction_1.Name = "evilEggRemote";
                        l_BindableFunction_1.Parent = v273;
                        do
                            local l_v290_0 = v290;
                            l_BindableFunction_1.OnInvoke = function(v293) --[[ Line: 987 ]]
                                -- upvalues: v273 (copy), l_v290_0 (ref), l_quests_1 (copy)
                                if v293 ~= v273 then
                                    return;
                                else
                                    local l_Character_3 = v293.Character;
                                    if not l_Character_3 or not l_Character_3.Parent then
                                        return;
                                    else
                                        local l_Humanoid_2 = l_Character_3:FindFirstChild("Humanoid");
                                        if not l_Humanoid_2 or l_Humanoid_2.Health == 0 or not l_Humanoid_2.RootPart then
                                            return;
                                        else
                                            local l_workspace_FirstChild_1 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                                            if l_workspace_FirstChild_1 then
                                                local l_EvilEgg_0 = l_workspace_FirstChild_1:FindFirstChild("EvilEgg");
                                                if l_EvilEgg_0 and (l_EvilEgg_0.Position - l_Humanoid_2.RootPart.Position).Magnitude < 21 then
                                                    l_v290_0 = l_v290_0 + 1;
                                                    if l_v290_0 >= 5 or v273.Misc.eggsmashes.Value >= 5 then
                                                        local v298 = http:JSONDecode(l_quests_1.Value);
                                                        local v299 = http:JSONDecode(v298[script.Name][3]);
                                                        if v298[script.Name][1] == 6 and not v299.e2 then
                                                            game.ServerStorage.SpawnItem:Fire(v273.Name, "e2", "EGG", "EGG", {
                                                                set = 4, 
                                                                position = l_EvilEgg_0.Position, 
                                                                attachment = "minigame", 
                                                                requirements = {
                                                                    qid = script.Name, 
                                                                    step = 6, 
                                                                    max = 3
                                                                }
                                                            });
                                                        end;
                                                    end;
                                                    return true;
                                                end;
                                            end;
                                            return;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    if not v277.e3 then
                        local l_Value_3 = script:WaitForChild("stuff"):WaitForChild("tickStart").Value;
                        local l_Value_4 = script:WaitForChild("stuff"):WaitForChild("tickMod").Value;
                        local v302 = 0;
                        while l_Value_3 > 0.05 do
                            v302 = v302 + l_Value_3;
                            l_Value_3 = l_Value_3 * l_Value_4;
                        end;
                        local l_cages_1 = lobbyQuestStuff.Objects.cages;
                        local v304 = {};
                        local v305 = nil;
                        local l_BindableEvent_0 = Instance.new("BindableEvent");
                        l_BindableEvent_0.Name = "timeEggRemote";
                        l_BindableEvent_0.Parent = v273;
                        local l_v304_0 = v304 --[[ copy: 9 -> 16 ]];
                        local l_l_cages_1_0 = l_cages_1 --[[ copy: 8 -> 17 ]];
                        local l_l_BindableEvent_0_0 = l_BindableEvent_0 --[[ copy: 11 -> 18 ]];
                        do
                            local l_v302_0, l_v305_0 = v302, v305;
                            l_BindableEvent_0.Event:Connect(function(v312, v313) --[[ Line: 1038 ]]
                                -- upvalues: v273 (copy), l_v304_0 (copy), l_v305_0 (ref), l_v302_0 (ref), l_l_cages_1_0 (copy), l_l_BindableEvent_0_0 (copy)
                                if v312 ~= v273 then
                                    return;
                                else
                                    local l_Character_4 = v312.Character;
                                    if not l_Character_4 or not l_Character_4.Parent then
                                        return;
                                    else
                                        local l_Humanoid_3 = l_Character_4:FindFirstChild("Humanoid");
                                        if not l_Humanoid_3 or l_Humanoid_3.Health == 0 or not l_Humanoid_3.RootPart then
                                            return;
                                        else
                                            local l_DistributedGameTime_1 = workspace.DistributedGameTime;
                                            local l_Magnitude_0 = (v313.Position - l_Humanoid_3.RootPart.Position).Magnitude;
                                            if (not l_v304_0[v313] or l_DistributedGameTime_1 - l_v305_0 >= l_v302_0 + 2) and l_Magnitude_0 < 21 then
                                                if l_v305_0 then
                                                    if l_DistributedGameTime_1 - l_v305_0 >= l_v302_0 then
                                                        l_v305_0 = workspace.DistributedGameTime;
                                                        for v318, _ in next, l_v304_0 do
                                                            l_v304_0[v318] = false;
                                                        end;
                                                    end;
                                                else
                                                    l_v305_0 = workspace.DistributedGameTime;
                                                end;
                                                l_v304_0[v313] = true;
                                                v313.LampEgg.hitted:FireClient(v273, l_v305_0);
                                                local v320 = true;
                                                for _, v322 in next, l_l_cages_1_0:GetChildren() do
                                                    if not l_v304_0[v322] or l_DistributedGameTime_1 - l_v305_0 >= l_v302_0 then
                                                        v320 = false;
                                                        break;
                                                    end;
                                                end;
                                                if v320 then
                                                    l_l_BindableEvent_0_0:Destroy();
                                                    game.ServerStorage.SpawnItem:Fire(v273.Name, "e3", "EGG", "EGG", {
                                                        set = 4, 
                                                        position = (v313.CFrame * CFrame.new(0, 4, 0)).Position, 
                                                        attachment = nil, 
                                                        requirements = {
                                                            qid = script.Name, 
                                                            step = 6, 
                                                            max = 3
                                                        }
                                                    });
                                                end;
                                            end;
                                            return;
                                        end;
                                    end;
                                end;
                            end);
                        end;
                    end;
                    if not v277.e4 then
                        local l_egg_0 = lobbyQuestStuff.Objects.epicnest.egg;
                        local _ = lobbyQuestStuff.Sets.Puzzle3;
                        local l_BindableEvent_1 = Instance.new("BindableEvent");
                        l_BindableEvent_1.Name = "secretEggRemote";
                        l_BindableEvent_1.Parent = v273;
                        local l_RemoteEvent_0 = Instance.new("RemoteEvent");
                        l_RemoteEvent_0.Name = "keyRemote";
                        l_RemoteEvent_0.Parent = l_BindableEvent_1;
                        l_RemoteEvent_0.OnServerEvent:Connect(function(v327) --[[ Line: 1096 ]]
                            -- upvalues: v273 (copy), l_BindableEvent_1 (copy)
                            if v327 ~= v273 then
                                return;
                            else
                                local l_Character_5 = v327.Character;
                                if not l_Character_5 or not l_Character_5.Parent then
                                    return;
                                else
                                    local l_Humanoid_4 = l_Character_5:FindFirstChild("Humanoid");
                                    if not l_Humanoid_4 or l_Humanoid_4.Health == 0 or not l_Humanoid_4.RootPart then
                                        return;
                                    else
                                        local _ = game.ReplicatedStorage.questStuff.QuestList[script.Name].stuff.ObbS.key;
                                        l_BindableEvent_1:Fire(v327, "key");
                                        return;
                                    end;
                                end;
                            end;
                        end);
                        local l_RemoteEvent_1 = Instance.new("RemoteEvent");
                        l_RemoteEvent_1.Name = "puzComs";
                        l_RemoteEvent_1.Parent = l_BindableEvent_1;
                        local v332 = false;
                        local l_BindableEvent_2 = Instance.new("BindableEvent");
                        l_BindableEvent_2.Name = "puzRemote";
                        l_BindableEvent_2.Parent = l_BindableEvent_1;
                        do
                            local l_v332_0 = v332;
                            l_BindableEvent_2.Event:Connect(function(v335, v336) --[[ Line: 1120 ]]
                                -- upvalues: v273 (copy), l_v332_0 (ref), l_BindableEvent_1 (copy)
                                if v335 ~= v273 then
                                    return;
                                elseif not l_v332_0 then
                                    return;
                                else
                                    local l_Character_6 = v335.Character;
                                    if not l_Character_6 or not l_Character_6.Parent then
                                        return;
                                    else
                                        local l_Humanoid_5 = l_Character_6:FindFirstChild("Humanoid");
                                        if not l_Humanoid_5 or l_Humanoid_5.Health == 0 or not l_Humanoid_5.RootPart then
                                            return;
                                        else
                                            local v339 = l_BindableEvent_1.sequence.Value:split(",");
                                            local l_newsequence_0 = l_BindableEvent_1:FindFirstChild("newsequence");
                                            if not l_newsequence_0 then
                                                return;
                                            else
                                                local v341 = l_newsequence_0.Value:split(",");
                                                local v342 = v341[1] == "" and #v341 or #v341 + 1;
                                                v341[v342] = string.sub(v336, 11);
                                                l_BindableEvent_1.newsequence.Value = table.concat(v341, ",");
                                                if v339[v342] ~= v341[v342] then
                                                    l_v332_0 = false;
                                                    l_BindableEvent_1:Fire(v335, "failed");
                                                    return;
                                                elseif #v339 == #v341 then
                                                    l_v332_0 = false;
                                                    l_BindableEvent_1:Fire(v335, "solved");
                                                    return;
                                                else
                                                    return;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end);
                            local l_IntValue_1 = Instance.new("IntValue");
                            l_IntValue_1.Name = "stage";
                            l_IntValue_1.Parent = l_BindableEvent_1;
                            local l_IntValue_2 = Instance.new("IntValue");
                            l_IntValue_2.Name = "shake";
                            l_IntValue_2.Parent = l_BindableEvent_1;
                            local v345 = false;
                            l_BindableEvent_1.Event:Connect(function(v346, v347) --[[ Line: 1167 ]]
                                -- upvalues: v345 (ref), v273 (copy), l_egg_0 (copy), l_IntValue_1 (copy), l_IntValue_2 (copy), l_BindableEvent_1 (copy), l_v332_0 (ref)
                                if v345 and v347 ~= "failed" and v347 ~= "solved" then
                                    return;
                                elseif v346 ~= v273 then
                                    return;
                                else
                                    local l_Character_7 = v346.Character;
                                    if not l_Character_7 or not l_Character_7.Parent then
                                        return;
                                    else
                                        local l_Humanoid_6 = l_Character_7:FindFirstChild("Humanoid");
                                        if not l_Humanoid_6 or l_Humanoid_6.Health == 0 or not l_Humanoid_6.RootPart then
                                            return;
                                        else
                                            local _ = workspace.DistributedGameTime;
                                            if (l_egg_0.Position - l_Humanoid_6.RootPart.Position).Magnitude < 21 or v347 == "key" or v347 == "failed" or v347 == "solved" then
                                                if l_IntValue_1.Value == 0 then
                                                    local l_l_IntValue_2_0 = l_IntValue_2;
                                                    l_l_IntValue_2_0.Value = l_l_IntValue_2_0.Value + 1;
                                                    v345 = true;
                                                    task.delay(3, function() --[[ Line: 1192 ]]
                                                        -- upvalues: v345 (ref)
                                                        v345 = false;
                                                    end);
                                                    l_l_IntValue_2_0 = v273:FindFirstChild("puzzle3data");
                                                    if not l_l_IntValue_2_0 or l_l_IntValue_2_0.Value ~= "1,1,1,1,1,1" then
                                                        task.wait(2.4);
                                                        require(lobbyQuestStuff.Sets.Puzzle3.Puzzle["function"]).Server(v273, lobbyQuestStuff.Sets.Puzzle3.Puzzle.node1.MeshPart.promptInteract, v273.Misc.quests);
                                                        return;
                                                    else
                                                        task.wait(2.4);
                                                        local l_l_IntValue_1_0 = l_IntValue_1;
                                                        l_l_IntValue_1_0.Value = l_l_IntValue_1_0.Value + 1;
                                                        return;
                                                    end;
                                                elseif l_IntValue_1.Value == 1 then
                                                    if v347 == "key" then
                                                        local l_l_IntValue_1_1 = l_IntValue_1;
                                                        l_l_IntValue_1_1.Value = l_l_IntValue_1_1.Value + 1;
                                                        return;
                                                    else
                                                        local l_l_IntValue_2_1 = l_IntValue_2;
                                                        l_l_IntValue_2_1.Value = l_l_IntValue_2_1.Value + 1;
                                                        v345 = true;
                                                        task.delay(3, function() --[[ Line: 1210 ]]
                                                            -- upvalues: v345 (ref)
                                                            v345 = false;
                                                        end);
                                                        return;
                                                    end;
                                                elseif l_IntValue_1.Value == 2 then
                                                    if v345 then
                                                        if v347 == "solved" then
                                                            task.wait(3);
                                                            local l_l_IntValue_1_2 = l_IntValue_1;
                                                            l_l_IntValue_1_2.Value = l_l_IntValue_1_2.Value + 1;
                                                            game.ServerStorage.SpawnItem:Fire(v273.Name, "e4", "EPICEGG", "EPICEGG", {
                                                                set = 4, 
                                                                position = l_egg_0.Position, 
                                                                attachment = nil, 
                                                                requirements = {
                                                                    qid = script.Name, 
                                                                    step = 6, 
                                                                    max = 4
                                                                }
                                                            });
                                                            return;
                                                        elseif v347 == "failed" then
                                                            task.wait(2);
                                                            v345 = false;
                                                            return;
                                                        end;
                                                    else
                                                        v345 = true;
                                                        if not l_BindableEvent_1:FindFirstChild("sequence") then
                                                            local v356 = {
                                                                "1", 
                                                                "2", 
                                                                "3", 
                                                                "4", 
                                                                "5"
                                                            };
                                                            for _ = 1, 4 do
                                                                v356[#v356 + 1] = tostring(math.random(1, 5));
                                                            end;
                                                            for v358 = 1, #v356 - 1 do
                                                                local v359 = math.random(1, #v356);
                                                                local v360 = v356[v359];
                                                                local v361 = v356[v358];
                                                                v356[v358] = v360;
                                                                v356[v359] = v361;
                                                            end;
                                                            local l_StringValue_0 = Instance.new("StringValue");
                                                            l_StringValue_0.Name = "sequence";
                                                            l_StringValue_0.Value = table.concat(v356, ",");
                                                            l_StringValue_0.Parent = l_BindableEvent_1;
                                                        end;
                                                        local l_l_IntValue_2_2 = l_IntValue_2;
                                                        l_l_IntValue_2_2.Value = l_l_IntValue_2_2.Value + 1;
                                                        task.wait(7);
                                                        l_l_IntValue_2_2 = l_BindableEvent_1:FindFirstChild("newsequence");
                                                        if not l_l_IntValue_2_2 then
                                                            l_l_IntValue_2_2 = Instance.new("StringValue");
                                                            l_l_IntValue_2_2.Name = "newsequence";
                                                            l_l_IntValue_2_2.Parent = l_BindableEvent_1;
                                                        end;
                                                        l_l_IntValue_2_2.Value = "";
                                                        l_v332_0 = true;
                                                    end;
                                                end;
                                            end;
                                            return;
                                        end;
                                    end;
                                end;
                            end);
                            game.ServerStorage.SpawnItem:Fire(v273.Name, "e4", "EPICEGG", "EPICEGG", {
                                set = 4, 
                                position = l_egg_0.Position, 
                                attachment = nil, 
                                requirements = {
                                    qid = script.Name, 
                                    step = 6, 
                                    max = 4
                                }
                            });
                        end;
                    end;
                end;
                if not v275 then
                    pcall(function() --[[ Line: 1263 ]]
                        -- upvalues: v273 (copy)
                        local v364 = require(game.ReplicatedStorage.Inventory);
                        if not v364.getgearequipped(v273, "Egg Hammer") then
                            v364.setgearequipped(v273, "Egg Hammer", true);
                            local l_Character_8 = v273.Character;
                            if l_Character_8 then
                                local l_Humanoid_7 = l_Character_8:FindFirstChild("Humanoid");
                                if l_Humanoid_7 then
                                    l_Humanoid_7:UnequipTools();
                                    game.ServerStorage.Gears["Egg Hammer"]:clone().Parent = l_Character_8;
                                    return;
                                else
                                    game.ServerStorage.Gears["Egg Hammer"]:clone().Parent = v273.Backpack;
                                    return;
                                end;
                            else
                                game.ServerStorage.Gears["Egg Hammer"]:clone().Parent = v273.Backpack;
                            end;
                        end;
                    end);
                end;
            end, 
            triggerStart = function(v367) --[[ Line: 1284 ]] --[[ Name: triggerStart ]]
                if v367[1] > 6 then
                    return;
                else
                    local v368 = http:JSONDecode(v367[3]);
                    if v367[1] == 6 and not v368.e1 then
                        local l_inOutSine_1 = require(game.ReplicatedStorage.Easing).inOutSine;
                        local l_CurrentCamera_0 = workspace.CurrentCamera;
                        local l_min_1 = math.min;
                        local l_eggs4_0 = lobbyQuestStuff.Objects.eggs4;
                        local v373 = script.stuff.eggModels4.e1:Clone();
                        v373.Name = "RocketEgg";
                        local l_Mesh_0 = v373.Mesh;
                        l_Mesh_0.Scale = l_Mesh_0.Scale * 1.2;
                        v373.CFrame = l_eggs4_0.e1.CFrame;
                        v373.Parent = workspace.Stuff;
                        l_Mesh_0 = player.rocketEggRemote.hits;
                        local l_l_CurrentCamera_0_0 = l_CurrentCamera_0 --[[ copy: 3 -> 8 ]];
                        local l_l_inOutSine_1_0 = l_inOutSine_1 --[[ copy: 2 -> 9 ]];
                        l_Mesh_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1302 ]]
                            -- upvalues: l_Mesh_0 (copy), v373 (copy), l_min_1 (copy), l_l_CurrentCamera_0_0 (copy), l_eggs4_0 (copy), l_l_inOutSine_1_0 (copy)
                            if l_Mesh_0.Value == 8 then
                                local l_Explosion_0 = Instance.new("Explosion");
                                l_Explosion_0.BlastPressure = 0;
                                l_Explosion_0.Position = v373.Position;
                                l_Explosion_0.Parent = workspace;
                                v373.Transparency = 1;
                                v373.explode:Play();
                                return;
                            else
                                v373.hit.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.15;
                                v373.hit:Play();
                                task.delay(0.4, function() --[[ Line: 1313 ]]
                                    -- upvalues: v373 (ref)
                                    v373.sound:Play();
                                    v373.Attachment.wave:Emit(1);
                                    v373.Attachment.smoke2.Enabled = true;
                                    v373.Attachment.fire.Enabled = true;
                                    v373.Attachment.smoke1.Enabled = true;
                                end);
                                local l_CFrame_16 = v373.CFrame;
                                local v379 = 0;
                                local v380 = 0;
                                while v380 < 1 do
                                    v380 = l_min_1(1, v380 + v379 / 0.9);
                                    v373.CFrame = l_CFrame_16 + Vector3.new(math.random(-100, 100) / 1000, math.random(-100, 100) / 1000, math.random(-100, 100) / 1000) * (1 - v380);
                                    v379 = step:Wait();
                                end;
                                v373.Attachment.smoke1.Enabled = false;
                                local _ = l_l_CurrentCamera_0_0.CFrame;
                                if not player.inround.Value then
                                    l_l_CurrentCamera_0_0.CameraType = Enum.CameraType.Scriptable;
                                end;
                                local v382 = l_eggs4_0["e" .. l_Mesh_0.Value];
                                local l_CFrame_18 = v382.CFrame;
                                local v384 = l_CFrame_18.Position - l_CFrame_16.Position;
                                local l_Magnitude_1 = v384.Magnitude;
                                local v386 = (l_CFrame_16.Position + l_CFrame_18.Position) / 2 + Vector3.new(0, l_Magnitude_1 * v382.arc.Value, 0);
                                local v387 = CFrame.new(v386, v386 + v384.Unit);
                                local v388 = l_Magnitude_1 / 50;
                                local v389 = 0;
                                local v390 = 0;
                                local l_Position_6 = v373.Position;
                                local v392 = nil;
                                while v390 < 1 do
                                    v390 = l_min_1(1, v390 + v389 / v388);
                                    local v393 = l_l_inOutSine_1_0(v390, 0, 1, 1);
                                    local v394 = l_min_1(1, v393 / 0.015);
                                    local v395 = l_CFrame_16:lerp(v387, v393);
                                    local v396 = v387:lerp(l_CFrame_18, v393);
                                    local v397 = v395:lerp(v396, v393);
                                    v373.CFrame = v397:lerp(v396:lerp(v397, v393), v393);
                                    local v398 = v373.Position - l_Position_6;
                                    v373.CFrame = v373.CFrame:Lerp(CFrame.new(v373.Position, v373.Position + v398) * CFrame.Angles(-1.5707963267948966, v393 * 3.141592653589793 * 12, 0), v394);
                                    l_Position_6 = v373.Position;
                                    if not player.inround.Value then
                                        if v390 > 0.85 then
                                            if not v392 then
                                                v392 = true;
                                                l_l_CurrentCamera_0_0.CameraType = Enum.CameraType.Custom;
                                            end;
                                        else
                                            l_l_CurrentCamera_0_0.CFrame = l_l_CurrentCamera_0_0.CFrame:Lerp(CFrame.new(l_l_CurrentCamera_0_0.CFrame.Position, v373.Position), 0.025);
                                        end;
                                    end;
                                    v389 = step:Wait();
                                end;
                                v373.Attachment.smoke2.Enabled = false;
                                v373.Attachment.fire.Enabled = false;
                                v373.Attachment.smoke1.Enabled = false;
                                v373.CFrame = v382.CFrame;
                                v373.sound:Stop();
                                l_l_CurrentCamera_0_0.CameraType = Enum.CameraType.Custom;
                                return;
                            end;
                        end);
                    end;
                    local function v408(v399) --[[ Line: 1380 ]] --[[ Name: Minigame ]]
                        local v400 = v399:WaitForChild("EvilEgg", 10);
                        if v400 then
                            local v401 = nil;
                            local l_crushed_0 = v400:WaitForChild("crushed");
                            local _ = v400:WaitForChild("Hit");
                            do
                                local l_v401_0 = v401;
                                l_v401_0 = l_crushed_0.ChildAdded:Connect(function(v405) --[[ Line: 1386 ]]
                                    -- upvalues: l_v401_0 (ref), v400 (copy)
                                    if v405.Name == player.Name then
                                        l_v401_0:Disconnect();
                                        l_v401_0 = nil;
                                        v400.CanCollide = false;
                                        v400.Transparency = 1;
                                        v400.Attachment.ParticleEmitter.Enabled = false;
                                        v400.Highlight.Enabled = false;
                                        v400.Hit:Play();
                                        v400.Attachment.Splat:Emit(10);
                                        v400.Attachment.Shrap:Emit(10);
                                        local l_eggsmashes_0 = player.Misc.eggsmashes;
                                        local l_bGui_0 = v400.bGui;
                                        l_bGui_0.label.Text = l_eggsmashes_0.Value + 1;
                                        tweenservice:Create(l_bGui_0, TweenInfo.new(1, Enum.EasingStyle.Back), {
                                            StudsOffsetWorldSpace = Vector3.new(0, 5, 0, 0)
                                        }):Play();
                                        l_bGui_0.Enabled = true;
                                        task.wait(1.5);
                                        l_bGui_0.Enabled = false;
                                    end;
                                end);
                            end;
                        end;
                    end;
                    workspace.ChildAdded:Connect(function(v409) --[[ Line: 1411 ]]
                        -- upvalues: v408 (copy)
                        if v409.Name == workspace.WorkspaceVals.mname.Value then
                            v408(v409);
                        end;
                    end);
                    local l_workspace_FirstChild_2 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                    if l_workspace_FirstChild_2 then
                        coroutine.wrap(v408)(l_workspace_FirstChild_2);
                    end;
                    return;
                end;
            end, 
            trigger = function() --[[ Line: 1421 ]] --[[ Name: trigger ]]
                task.spawn(function() --[[ Line: 1422 ]]
                    lobbyQuestStuff.NPCs:WaitForChild("Easter Bunny"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                end);
                local l_quests_2 = player.Misc.quests;
                local v412 = http:JSONDecode(l_quests_2.Value)[script.Name];
                local v413 = BrickColor.new("Lime green");
                local v414 = BrickColor.new("Really red");
                local l_Puzzle3_1 = lobbyQuestStuff.Sets.Puzzle3;
                local l_epicnest_0 = lobbyQuestStuff.Objects.epicnest;
                local l_egg_1 = l_epicnest_0.egg;
                local v418 = http:JSONDecode(v412[3]);
                local _ = l_Puzzle3_1.PrimaryPart;
                local l_Puzzle_2 = l_Puzzle3_1.Puzzle;
                if v412[1] == 6 and v412[2] == -1 and not v418.e4 then
                    for _, v422 in next, l_Puzzle_2:GetChildren() do
                        local l_MeshPart_2 = v422:FindFirstChild("MeshPart");
                        if l_MeshPart_2 then
                            l_MeshPart_2.promptInteract.Enabled = true;
                            l_MeshPart_2.PointLight.Enabled = true;
                            if l_MeshPart_2.PointLight.Color == Color3.new(1, 0, 0) then
                                l_MeshPart_2.BrickColor = v414;
                                l_MeshPart_2.Attachment.galaxy.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 51, 51)), 
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 51, 51))
                                });
                                l_MeshPart_2.Attachment.ParticleEmitter.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 127, 127)), 
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 127, 127))
                                });
                                l_MeshPart_2.Attachment.shock.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)), 
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
                                });
                                l_MeshPart_2.Attachment.wave.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 127, 127)), 
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 127, 127))
                                });
                            else
                                l_MeshPart_2.BrickColor = v413;
                                l_MeshPart_2.Attachment.galaxy.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(51, 255, 51)), 
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(51, 255, 51))
                                });
                                l_MeshPart_2.Attachment.ParticleEmitter.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(127, 255, 127)), 
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(127, 255, 127))
                                });
                                l_MeshPart_2.Attachment.shock.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 0)), 
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 0))
                                });
                                l_MeshPart_2.Attachment.wave.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(127, 255, 127)), 
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(127, 255, 127))
                                });
                            end;
                        end;
                    end;
                elseif v412[1] == 6 and v418.e4 then
                    l_epicnest_0.Egg1.Transparency = 1;
                    l_epicnest_0.Egg1.CanCollide = false;
                    l_epicnest_0.Egg2.Transparency = 1;
                    l_epicnest_0.Egg2.CanCollide = false;
                    l_epicnest_0.Egg3.Transparency = 1;
                    l_epicnest_0.Egg3.CanCollide = false;
                    l_epicnest_0.Egg3.Attachment.Sparks.Enabled = false;
                    l_epicnest_0.Egg1.Sparks.Enabled = false;
                    for _, v425 in next, l_Puzzle_2:GetChildren() do
                        local l_MeshPart_3 = v425:FindFirstChild("MeshPart");
                        if l_MeshPart_3 then
                            l_MeshPart_3.PointLight.Enabled = true;
                            l_MeshPart_3.PointLight.Color = Color3.new(0, 1, 0);
                            l_MeshPart_3.BrickColor = v413;
                            l_MeshPart_3.Attachment.galaxy.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(51, 255, 51)), 
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(51, 255, 51))
                            });
                            l_MeshPart_3.Attachment.ParticleEmitter.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(127, 255, 127)), 
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(127, 255, 127))
                            });
                            l_MeshPart_3.Attachment.shock.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 0)), 
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 0))
                            });
                            l_MeshPart_3.Attachment.wave.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(127, 255, 127)), 
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(127, 255, 127))
                            });
                        end;
                    end;
                end;
                task.spawn(function() --[[ Line: 1483 ]]
                    -- upvalues: l_epicnest_0 (copy), l_egg_1 (copy), l_Puzzle_2 (copy)
                    local _ = BrickColor.new("Really red");
                    local v428 = BrickColor.new("Lime green");
                    local l_max_0 = math.max;
                    local l_min_2 = math.min;
                    local l_random_0 = math.random;
                    local l_secretEggRemote_0 = player:WaitForChild("secretEggRemote");
                    local l_stage_0 = l_secretEggRemote_0:WaitForChild("stage");
                    local l_shake_0 = l_secretEggRemote_0:WaitForChild("shake");
                    l_stage_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1492 ]]
                        -- upvalues: l_stage_0 (copy), l_epicnest_0 (ref), l_egg_1 (ref)
                        if l_stage_0.Value == 1 then
                            l_epicnest_0.Egg1.Transparency = 1;
                            l_epicnest_0.Egg1.CanCollide = false;
                            l_epicnest_0.Egg1.Sparks.Enabled = false;
                            l_epicnest_0.Egg2.Sparks.Enabled = true;
                        elseif l_stage_0.Value == 2 then
                            l_epicnest_0.Egg2.Transparency = 1;
                            l_epicnest_0.Egg2.CanCollide = false;
                            l_epicnest_0.Egg2.Sparks.Enabled = false;
                            l_epicnest_0.Egg3.Sparks.Enabled = true;
                        elseif l_stage_0.Value == 3 then
                            l_epicnest_0.Egg3.Transparency = 1;
                            l_epicnest_0.Egg3.CanCollide = false;
                            l_epicnest_0.Egg3.Sparks.Enabled = false;
                            l_epicnest_0.Egg3.Attachment.Sparks.Enabled = false;
                        end;
                        l_egg_1.explode:Play();
                        l_egg_1.shatter:Play();
                        l_egg_1.Attachment.wave:Emit(1);
                        l_egg_1.Attachment.smoke1:Emit(20);
                        l_egg_1.Attachment.fx:Emit(30);
                        l_egg_1.Attachment.flare:Emit(10);
                    end);
                    local v435 = 0;
                    local v436 = false;
                    l_shake_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1524 ]]
                        -- upvalues: l_egg_1 (ref), l_random_0 (copy), l_epicnest_0 (ref), l_stage_0 (copy), v435 (ref), v436 (ref), l_max_0 (copy), l_Puzzle_2 (ref), v428 (copy), l_min_2 (copy)
                        task.spawn(function() --[[ Line: 1525 ]]
                            -- upvalues: l_egg_1 (ref), l_random_0 (ref), l_epicnest_0 (ref), l_stage_0 (ref), v435 (ref), v436 (ref), l_max_0 (ref)
                            l_egg_1.hit.PlaybackSpeed = 0.9 + (l_random_0() - 0.5) * 0.1;
                            l_egg_1.hit:Play();
                            local v437 = l_epicnest_0["Egg" .. l_stage_0.Value + 1];
                            local l_CFrame_19 = v437.CFrame;
                            v435 = 1;
                            if not v436 then
                                v436 = true;
                                local v439 = 0;
                                while v435 > 0 and v436 do
                                    v435 = l_max_0(0, v435 - v439);
                                    v437.CFrame = l_CFrame_19 + Vector3.new(l_random_0(-100, 100) / 1000, l_random_0(-100, 100) / 1000, l_random_0(-100, 100) / 1000) * v435;
                                    v439 = step:Wait();
                                end;
                                v436 = false;
                            end;
                        end);
                        if l_stage_0.Value == 0 then
                            local v440 = true;
                            local _ = {};
                            for v442 = 1, 6 do
                                local v443 = l_epicnest_0.EggLight:Clone();
                                local l_MeshPart_4 = l_Puzzle_2["node" .. v442].MeshPart;
                                v443.Color = l_MeshPart_4.Color;
                                v443.Attachment.galaxy.Color = l_MeshPart_4.Attachment.galaxy.Color;
                                v443.Attachment.ParticleEmitter.Color = l_MeshPart_4.Attachment.ParticleEmitter.Color;
                                v443.Attachment.shock.Color = l_MeshPart_4.Attachment.shock.Color;
                                v443.Attachment.wave.Color = l_MeshPart_4.Attachment.wave.Color;
                                if v443.BrickColor == v428 then
                                    v443.on.PlaybackSpeed = 1 + (l_random_0() - 0.5) * 0.1;
                                    v443.on.Playing = true;
                                else
                                    v443.off.PlaybackSpeed = 1 + (l_random_0() - 0.5) * 0.1;
                                    v443.off.Playing = true;
                                    v440 = false;
                                end;
                                v443.Parent = workspace.Stuff;
                                tweenservice:Create(v443, TweenInfo.new(0.25), {
                                    CFrame = l_egg_1.CFrame * CFrame.Angles(0, math.rad(v442 / 6 * 360), 0) * CFrame.new(12, 0, 0)
                                }):Play();
                                task.delay(1.8, function() --[[ Line: 1563 ]]
                                    -- upvalues: v443 (copy), l_egg_1 (ref)
                                    tweenservice:Create(v443, TweenInfo.new(0.25), {
                                        CFrame = l_egg_1.CFrame
                                    }):Play();
                                    task.wait(0.25);
                                    v443:Destroy();
                                end);
                                task.wait(0);
                            end;
                            if v440 then
                                l_egg_1.solved:Play();
                                for _, v446 in next, l_Puzzle_2:GetChildren() do
                                    local l_MeshPart_5 = v446:FindFirstChild("MeshPart");
                                    if l_MeshPart_5 then
                                        l_MeshPart_5.promptInteract.Enabled = false;
                                    end;
                                end;
                                return;
                            else
                                task.wait(2.4);
                                require(lobbyQuestStuff.Sets.Puzzle3.Puzzle["function"]).Client(player, lobbyQuestStuff.Sets.Puzzle3.Puzzle.node1.MeshPart.promptInteract, player.Misc.quests);
                                return;
                            end;
                        elseif l_stage_0.Value == 1 then
                            if obb then
                                obb:Destroy();
                            end;
                            task.delay(0.5, function() --[[ Line: 1586 ]]
                                -- upvalues: l_epicnest_0 (ref), l_min_2 (ref)
                                local l_CurrentCamera_1 = workspace.CurrentCamera;
                                local _ = l_CurrentCamera_1.CFrame;
                                l_CurrentCamera_1.CameraType = Enum.CameraType.Scriptable;
                                local l_floor_0 = math.floor;
                                obb = game.ReplicatedStorage.questStuff.QuestList[script.Name].stuff.ObbS:Clone();
                                local l_key_1 = obb.key;
                                l_CurrentCamera_1.CFrame = obb.campart.CFrame;
                                task.spawn(function() --[[ Line: 1595 ]]
                                    -- upvalues: l_key_1 (copy), l_CurrentCamera_1 (copy), l_epicnest_0 (ref), l_min_2 (ref)
                                    if key then
                                        return;
                                    else
                                        local l_Drops_0 = game.ReplicatedStorage.Drops;
                                        local l_l_Drops_0_FirstChild_0 = l_Drops_0:FindFirstChild("Chest Key");
                                        local v454 = l_l_Drops_0_FirstChild_0:Clone();
                                        local v455 = game.ReplicatedStorage.questStuff.QuestList.easter2025_main.stuff.epicEgg.Attachment:Clone();
                                        v455.Parent = v454;
                                        local v456 = game.ReplicatedStorage.questStuff.QuestList.easter2025_main.stuff.epicEgg.sound:Clone();
                                        v456.Parent = v454;
                                        local _ = v454.Mesh.Scale;
                                        key = l_Drops_0._ItemSmall:Clone();
                                        v454.Parent = key;
                                        local l_PrimaryPart_10 = key.PrimaryPart;
                                        local l_Weld_0 = Instance.new("Weld");
                                        l_Weld_0.C1 = l_l_Drops_0_FirstChild_0.angleOffset.Value;
                                        l_Weld_0.Part0 = l_PrimaryPart_10;
                                        l_Weld_0.Part1 = v454;
                                        l_Weld_0.Parent = v454;
                                        v454.Anchored = false;
                                        l_PrimaryPart_10.CFrame = CFrame.new(l_key_1.position);
                                        key.Parent = workspace.Stuff;
                                        l_PrimaryPart_10.Name = "key";
                                        local v460 = false;
                                        local v461 = nil;
                                        l_PrimaryPart_10:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                                        l_PrimaryPart_10:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = true;
                                        coroutine.wrap(function() --[[ Line: 1624 ]]
                                            -- upvalues: l_PrimaryPart_10 (copy), v460 (ref), v461 (ref)
                                            local v462 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                                            local v463 = CFrame.Angles(0, 1.0471975511965976, 0);
                                            while l_PrimaryPart_10.Parent and not v460 do
                                                v461 = tweenservice:Create(l_PrimaryPart_10, v462, {
                                                    CFrame = l_PrimaryPart_10.CFrame * v463
                                                });
                                                v461:Play();
                                                task.wait(0.5);
                                            end;
                                        end)();
                                        local v464 = tweenservice:Create(l_Weld_0, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                                            C0 = CFrame.new(0, 0.6, 0)
                                        });
                                        v464:Play();
                                        task.wait(0.6);
                                        local v465 = nil;
                                        v465 = l_PrimaryPart_10.Touched:Connect(function(v466) --[[ Line: 1638 ]]
                                            -- upvalues: v460 (ref), v465 (ref), v461 (ref), v464 (copy), v456 (copy), v455 (copy), l_PrimaryPart_10 (copy), l_Weld_0 (copy), l_CurrentCamera_1 (ref), l_key_1 (ref), l_epicnest_0 (ref), l_min_2 (ref), v454 (copy)
                                            if v460 then
                                                return;
                                            else
                                                if player.Character and v466:IsDescendantOf(player.Character) then
                                                    v460 = true;
                                                    v465:Disconnect();
                                                    v461:Cancel();
                                                    v464:Cancel();
                                                    v456:Play();
                                                    v455.Sparks.Enabled = true;
                                                    v455.Shine:Emit(24);
                                                    v455.Appear:Emit(1);
                                                    local v467 = nil;
                                                    local v468 = false;
                                                    do
                                                        local l_v467_0, l_v468_0 = v467, v468;
                                                        coroutine.wrap(function() --[[ Line: 1653 ]]
                                                            -- upvalues: l_PrimaryPart_10 (ref), l_v468_0 (ref), l_v467_0 (ref)
                                                            local v471 = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                                                            local v472 = CFrame.Angles(0, 1.0471975511965976, 0);
                                                            while l_PrimaryPart_10.Parent and not l_v468_0 do
                                                                l_v467_0 = tweenservice:Create(l_PrimaryPart_10, v471, {
                                                                    CFrame = l_PrimaryPart_10.CFrame * v472
                                                                });
                                                                l_v467_0:Play();
                                                                task.wait(0.15);
                                                            end;
                                                        end)();
                                                        tweenservice:Create(l_Weld_0, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                                            C0 = CFrame.new(0, 1.2, 0)
                                                        }):Play();
                                                        task.wait(0.5);
                                                        l_v468_0 = true;
                                                        l_v467_0:Cancel();
                                                        local _ = l_CurrentCamera_1.CFrame;
                                                        if not player.inround.Value then
                                                            l_CurrentCamera_1.CameraType = Enum.CameraType.Scriptable;
                                                        end;
                                                        local l_inOutSine_2 = require(game.ReplicatedStorage.Easing).inOutSine;
                                                        local l_CFrame_22 = l_key_1.CFrame;
                                                        local l_CFrame_23 = l_epicnest_0.keyEndLoc.CFrame;
                                                        local v477 = l_CFrame_23.Position - l_CFrame_22.Position;
                                                        local l_Magnitude_2 = v477.Magnitude;
                                                        local v479 = (l_CFrame_22.Position + l_CFrame_23.Position) / 2 + Vector3.new(0, l_Magnitude_2 * 0.2, 0);
                                                        local v480 = CFrame.new(v479, v479 + v477.Unit);
                                                        local v481 = l_Magnitude_2 / 50;
                                                        local v482 = 0;
                                                        local v483 = 0;
                                                        local l_Position_7 = l_PrimaryPart_10.Position;
                                                        local l_Position_8 = l_CurrentCamera_1.CFrame.Position;
                                                        local l_Position_9 = l_epicnest_0.campart.Position;
                                                        local v487 = (l_Position_8 + l_Position_9) / 2 + Vector3.new(0, l_Magnitude_2 * 0.2, 0);
                                                        while v483 < 1 do
                                                            v483 = l_min_2(1, v483 + v482 / v481);
                                                            local v488 = l_inOutSine_2(v483, 0, 1, 1);
                                                            local v489 = l_min_2(1, v488 / 0.015);
                                                            local v490 = l_CFrame_22:lerp(v480, v488);
                                                            local v491 = v480:lerp(l_CFrame_23, v488);
                                                            local v492 = v490:lerp(v491, v488);
                                                            l_PrimaryPart_10.CFrame = v492:lerp(v491:lerp(v492, v488), v488);
                                                            local v493 = l_PrimaryPart_10.Position - l_Position_7;
                                                            l_PrimaryPart_10.CFrame = l_PrimaryPart_10.CFrame:Lerp(CFrame.new(l_PrimaryPart_10.Position, l_PrimaryPart_10.Position + v493) * CFrame.Angles(0, v488 * 3.141592653589793 * 12, 0), v489);
                                                            l_Position_7 = l_PrimaryPart_10.Position;
                                                            if not player.inround.Value then
                                                                local v494 = l_Position_8:lerp(v487, v488);
                                                                local v495 = v487:lerp(l_Position_9, v488);
                                                                local v496 = v494:lerp(v495, v488);
                                                                local v497 = v496:lerp(v495:lerp(v496, v488), v488);
                                                                l_CurrentCamera_1.CFrame = l_CurrentCamera_1.CFrame:Lerp(CFrame.new(v497, l_PrimaryPart_10.Position), 0.025);
                                                            end;
                                                            v482 = step:Wait();
                                                        end;
                                                        v455.Sparks.Enabled = false;
                                                        task.delay(0, function() --[[ Line: 1715 ]]
                                                            -- upvalues: l_PrimaryPart_10 (ref)
                                                            l_PrimaryPart_10:WaitForChild("Sound").Pitch = 1 + (math.random() - 0.5) * 0.2;
                                                            l_PrimaryPart_10:WaitForChild("Sound"):Play();
                                                        end);
                                                        v454.Transparency = 1;
                                                        v455.Take:Emit(18);
                                                        l_PrimaryPart_10:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = false;
                                                        game:GetService("Debris"):AddItem(key, 1);
                                                        player.secretEggRemote.keyRemote:FireServer();
                                                        for _ = 1, 120 do
                                                            l_CurrentCamera_1.CFrame = l_CurrentCamera_1.CFrame:Lerp(CFrame.new(l_Position_9, l_PrimaryPart_10.Position), 0.025);
                                                            step:Wait();
                                                        end;
                                                        task.wait(0.5);
                                                        l_CurrentCamera_1.CameraType = Enum.CameraType.Custom;
                                                        task.wait(3);
                                                        local l_Platform_green_0 = obb.platforms.Platform_green;
                                                        local l_disappear_0 = l_Platform_green_0.disappear;
                                                        l_disappear_0.PlaybackSpeed = l_disappear_0.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                                                        l_Platform_green_0.disappear:Play();
                                                        l_Platform_green_0.AFX.ParticleEmitter.Enabled = false;
                                                        tweenservice:Create(l_Platform_green_0, TweenInfo.new(0.6), {
                                                            Size = Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0)
                                                        }):Play();
                                                        task.wait(0.6);
                                                        obb:Destroy();
                                                    end;
                                                end;
                                                return;
                                            end;
                                        end);
                                        return;
                                    end;
                                end);
                                local l_outBack_0 = require(game.ReplicatedStorage.Easing).outBack;
                                local function v512(v502, v503, v504) --[[ Line: 1748 ]] --[[ Name: Tween ]]
                                    -- upvalues: l_min_2 (ref), l_outBack_0 (copy)
                                    local l_CFrame_24 = v502.CFrame;
                                    local v506 = 0;
                                    local _ = 0.016666666666666666;
                                    local v508 = 1;
                                    local v509 = 0.016666666666666666 / v504;
                                    while v506 < 1 do
                                        v506 = l_min_2(1, v506 + v509 * v508);
                                        if v506 < 0.3333333333333333 then
                                            local v510 = v506 / 0.3333333333333333;
                                            v502.CFrame = l_CFrame_24:lerp(v503, l_outBack_0(v510, 0, 1, 1, 9));
                                        else
                                            local v511 = (v506 - 0.3333333333333333) / 0.6666666666666667;
                                            v502.CFrame = v503:lerp(l_CFrame_24, l_outBack_0(v511, 0, 1, 1, 3));
                                        end;
                                        v508 = step:Wait() / 0.016666666666666666;
                                    end;
                                end;
                                local l_platforms_0 = obb.platforms;
                                for v514, v515 in next, l_platforms_0:GetChildren() do
                                    local v516 = l_key_1.impact:Clone();
                                    v516.PlaybackSpeed = string.sub(v515.Name, 10) == "small" and 1.5 or 1;
                                    v516.Volume = string.sub(v515.Name, 10) == "small" and 0.15 or 0.25;
                                    v516.Parent = v515;
                                    l_key_1.disappear:Clone().Parent = v515;
                                    local l_Size_0 = v515.Size;
                                    v515.Size = Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0);
                                    local l_Transparency_0 = v515.Transparency;
                                    v515.Transparency = 1;
                                    v515.AFX.ParticleEmitter.Enabled = false;
                                    task.delay(l_floor_0(v514 / 3) / 60, function() --[[ Line: 1779 ]]
                                        -- upvalues: v515 (copy), l_Size_0 (copy), l_Transparency_0 (copy)
                                        v515.AFX.ParticleEmitter.Enabled = true;
                                        tweenservice:Create(v515, TweenInfo.new(0.6), {
                                            Size = l_Size_0, 
                                            Transparency = l_Transparency_0
                                        }):Play();
                                    end);
                                    local v519 = nil;
                                    do
                                        local l_v519_0 = v519;
                                        v515.Touched:Connect(function(v521) --[[ Line: 1784 ]]
                                            -- upvalues: l_v519_0 (ref), v515 (copy), v512 (copy)
                                            if l_v519_0 or not v521.Parent then
                                                return;
                                            else
                                                if v521:IsDescendantOf(player.Character) and v521.Parent:FindFirstChildOfClass("Humanoid") then
                                                    l_v519_0 = true;
                                                    local l_impact_0 = v515.impact;
                                                    l_impact_0.PlaybackSpeed = l_impact_0.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                                                    v515.impact:Play();
                                                    coroutine.wrap(v512)(v515, v515.CFrame - Vector3.new(0, 0.25, 0, 0), string.sub(v515.Name, 10) == "small" and 0.3333333333333333 or 0.5);
                                                    if string.sub(v515.Name, 10) ~= "green" then
                                                        task.wait(string.sub(v515.Name, 10) == "small" and 0.45 or 0.9);
                                                        l_impact_0 = v515.disappear;
                                                        l_impact_0.PlaybackSpeed = l_impact_0.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                                                        v515.disappear:Play();
                                                        v515.AFX.ParticleEmitter.Enabled = false;
                                                        tweenservice:Create(v515, TweenInfo.new(0.6), {
                                                            Size = Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0)
                                                        }):Play();
                                                        task.wait(0.6);
                                                        v515:Destroy();
                                                    end;
                                                end;
                                                return;
                                            end;
                                        end);
                                    end;
                                end;
                                obb.Parent = workspace.Lobby.QuestStuff.Sets;
                                task.wait(2.4);
                                l_CurrentCamera_1.CameraType = Enum.CameraType.Custom;
                            end);
                            return;
                        else
                            if l_stage_0.Value == 2 then
                                local v523 = nil;
                                local v524 = {
                                    Color3.new(1, 0, 0), 
                                    Color3.new(0, 1, 0), 
                                    Color3.new(1, 1, 0), 
                                    Color3.new(1, 0, 1), 
                                    Color3.new(0, 0.3333333333333333, 1)
                                };
                                local v525 = {};
                                for v526 = 1, 5 do
                                    local v527 = v524[v526];
                                    local v528 = Color3.new(l_min_2(1, v527.R + 0.3), l_min_2(1, v527.G + 0.3), (l_min_2(1, v527.B + 0.3)));
                                    local v529 = l_epicnest_0.LampEgg:Clone();
                                    v529.Name = "secretLamp" .. v526;
                                    v529.PointLight.Color = v527;
                                    v529.Attachment.ParticleEmitter.Color = ColorSequence.new({
                                        ColorSequenceKeypoint.new(0, v528), 
                                        ColorSequenceKeypoint.new(1, v528)
                                    });
                                    v529.gong.PlaybackSpeed = 1 + v526;
                                    v529.Parent = workspace.Stuff;
                                    v525[#v525 + 1] = v529;
                                    tweenservice:Create(v529, TweenInfo.new(0.25), {
                                        CFrame = l_egg_1.CFrame * CFrame.Angles(0, math.rad(v526 / 5 * 360), 0) * CFrame.new(12, -1, 0)
                                    }):Play();
                                    task.wait(0);
                                end;
                                task.wait(0.6);
                                local v530 = string.split(player.secretEggRemote.sequence.Value, ",");
                                for _, v532 in next, v530 do
                                    local v533 = v525[tonumber(v532)];
                                    local l_Color_0 = v533.PointLight.Color;
                                    local v535 = Color3.new(l_min_2(1, l_Color_0.R + 0.3), l_min_2(1, l_Color_0.G + 0.3), (l_min_2(1, l_Color_0.B + 0.3)));
                                    v533.Color = l_Color_0;
                                    v533.Attachment.ParticleEmitter.Enabled = true;
                                    v533.Attachment.ParticleEmitter.Rate = 400;
                                    v533.PointLight.Enabled = true;
                                    v533.PointLight.Range = 9;
                                    v533.Highlight.OutlineColor = v535;
                                    v533.gong:Play();
                                    tweenservice:Create(v533, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        Color = Color3.new(0, 0, 0)
                                    }):Play();
                                    tweenservice:Create(v533.Highlight, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        OutlineColor = Color3.new(0.2, 0.2, 0.2)
                                    }):Play();
                                    tweenservice:Create(v533.Attachment.ParticleEmitter, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        Rate = 0
                                    }):Play();
                                    tweenservice:Create(v533.PointLight, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        Range = 0
                                    }):Play();
                                    task.wait(0.75);
                                end;
                                for _, v537 in next, v525 do
                                    v537.Highlight.OutlineColor = Color3.new(1, 1, 1);
                                    v537.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                                    v537.Name = "r" .. v537.Name;
                                end;
                                local l_newsequence_1 = player.secretEggRemote.newsequence;
                                do
                                    local l_v523_0 = v523;
                                    l_v523_0 = l_newsequence_1:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1860 ]]
                                        -- upvalues: l_newsequence_1 (copy), v525 (copy), l_min_2 (ref), v530 (copy), l_v523_0 (ref), l_epicnest_0 (ref), l_egg_1 (ref)
                                        local v540 = string.split(l_newsequence_1.Value, ",");
                                        local v541 = v525[tonumber(v540[#v540])];
                                        local l_Color_1 = v541.PointLight.Color;
                                        local _ = Color3.new(l_min_2(1, l_Color_1.R + 0.3), l_min_2(1, l_Color_1.G + 0.3), (l_min_2(1, l_Color_1.B + 0.3)));
                                        v541.Color = l_Color_1;
                                        v541.Attachment.ParticleEmitter.Enabled = true;
                                        v541.Attachment.ParticleEmitter.Rate = 400;
                                        v541.PointLight.Enabled = true;
                                        v541.PointLight.Range = 9;
                                        v541.gong:Play();
                                        tweenservice:Create(v541, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                            Color = Color3.new(0, 0, 0)
                                        }):Play();
                                        tweenservice:Create(v541.Attachment.ParticleEmitter, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                            Rate = 0
                                        }):Play();
                                        tweenservice:Create(v541.PointLight, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                            Range = 0
                                        }):Play();
                                        if v530[#v540] ~= v540[#v540] then
                                            l_v523_0:Disconnect();
                                            task.wait(0.375);
                                            l_epicnest_0.LampEgg.failure:Play();
                                            for _, v545 in next, v525 do
                                                v545.Highlight.OutlineColor = Color3.new(0.2, 0.2, 0.2);
                                                v545.Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                                                v545.Name = string.sub(v545.Name, 2);
                                            end;
                                            task.wait(0.9);
                                            for _, v547 in next, v525 do
                                                tweenservice:Create(v547, TweenInfo.new(0.25), {
                                                    CFrame = l_egg_1.CFrame
                                                }):Play();
                                                task.delay(0.25, function() --[[ Line: 1893 ]]
                                                    -- upvalues: v547 (copy)
                                                    v547:Destroy();
                                                end);
                                            end;
                                            return;
                                        elseif #v540 == #v530 then
                                            l_v523_0:Disconnect();
                                            task.wait(0.375);
                                            l_epicnest_0.LampEgg.solved:Play();
                                            for _, v549 in next, v525 do
                                                local v550 = Color3.new(0, 1, 0);
                                                local v551 = Color3.new(l_min_2(1, v550.R + 0.3), l_min_2(1, v550.G + 0.3), (l_min_2(1, v550.B + 0.3)));
                                                tweenservice:Create(v549, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                                    Color = v550
                                                }):Play();
                                                tweenservice:Create(v549.Attachment.ParticleEmitter, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                                    Rate = 400
                                                }):Play();
                                                tweenservice:Create(v549.PointLight, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                                    Range = 9
                                                }):Play();
                                                v549.Attachment.ParticleEmitter.Color = ColorSequence.new({
                                                    ColorSequenceKeypoint.new(0, v551), 
                                                    ColorSequenceKeypoint.new(1, v551)
                                                });
                                                v549.Highlight.OutlineColor = v550;
                                                v549.Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                                                v549.Name = string.sub(v549.Name, 2);
                                            end;
                                            task.wait(1.8);
                                            for _, v553 in next, v525 do
                                                tweenservice:Create(v553, TweenInfo.new(0.25), {
                                                    CFrame = l_egg_1.CFrame
                                                }):Play();
                                                task.delay(0.25, function() --[[ Line: 1916 ]]
                                                    -- upvalues: v553 (copy)
                                                    v553:Destroy();
                                                end);
                                            end;
                                            return;
                                        else
                                            return;
                                        end;
                                    end);
                                end;
                            end;
                            return;
                        end;
                    end);
                end);
            end
        }
    }
};