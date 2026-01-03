http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
debris = game:GetService("Debris");
collectionService = game:GetService("CollectionService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
return {
    Title = "2025 Egg Hunt", 
    LevelRequirement = 0, 
    Module = script:WaitForChild("stuff"), 
    joinServerFunc = function(v0) --[[ Line: 35 ]] --[[ Name: joinServerFunc ]]
        local v1 = require(game.ReplicatedStorage.MinigameCategories);
        local l_UserId_0 = v0.UserId;
        local v3 = Random.new(l_UserId_0 + 1):NextInteger(1, 10) - 1;
        local v4 = Random.new(l_UserId_0 + 2):NextInteger(1, 10) - 1;
        local v5 = Random.new(l_UserId_0 + 3):NextInteger(1, 10) - 1;
        local v6 = Random.new(l_UserId_0 + 4):NextInteger(1, 10) - 1;
        local v7 = Random.new(l_UserId_0 + 5):NextInteger(1, 10) - 1;
        local l_StringValue_0 = Instance.new("StringValue");
        l_StringValue_0.Name = "salad";
        l_StringValue_0.Value = tostring(v3) .. "," .. tostring(v4) .. "," .. tostring(v5) .. "," .. tostring(v6) .. "," .. tostring(v7);
        l_StringValue_0.Parent = v0;
        local v9 = nil;
        local v10 = nil;
        v9 = v0.leaderstats.Wins:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 80 ]]
            -- upvalues: v0 (copy), v1 (copy)
            if http:JSONDecode(v0.Misc.quests.Value)[script.Name] then
                local v11 = string.lower(v1.getCategory());
                script.stuff.spawnPortal:Fire(v0, "create", v11);
            end;
        end);
        v10 = v0.AncestryChanged:Connect(function(_, v13) --[[ Line: 87 ]]
            -- upvalues: v9 (ref), v10 (ref)
            if not v13 then
                v9:Disconnect();
                v9 = nil;
                v10:Disconnect();
                v10 = nil;
            end;
        end);
        local l_eggVendingMachine_0 = lobbyQuestStuff.Sets.eggVendingMachine;
        local v15 = require(l_eggVendingMachine_0.items);
        local v16 = v0:WaitForChild("Misc", 5);
        local v17 = v16:WaitForChild("quests", 5);
        local v18 = http:JSONDecode(v17.Value)[script.Name];
        local l_eggDispenserState_0 = v16:FindFirstChild("eggDispenserState");
        if v16:FindFirstChild("opals") and l_eggDispenserState_0 then
            local v20 = v18 and http:JSONDecode(v18[3]);
            local _, v22 = v15.getNextItem(v0, l_eggDispenserState_0.Value, v20);
            if v22 then
                if v22[1] == "Opalionaire" and not inventory.getawarded(v0, "Opalionaire") then
                    game.ServerStorage.SpawnItem:Fire(v0.Name, v22[1], "item", "small", {
                        set = 1, 
                        position = l_eggVendingMachine_0.cannon.FirePart.Position, 
                        endpos = l_eggVendingMachine_0.Pos.Position, 
                        attachment = nil, 
                        requirements = nil, 
                        oneatatime = true
                    });
                elseif v22[1] ~= "Opalionaire" and not v20[v22[1]] and v18[1] == 2 then
                    game.ServerStorage.SpawnItem:Fire(v0.Name, v22[1], "EGG", "EGG", {
                        set = 1, 
                        position = l_eggVendingMachine_0.cannon.FirePart.Position, 
                        endpos = l_eggVendingMachine_0.Pos.Position, 
                        attachment = nil, 
                        requirements = {
                            qid = script.Name, 
                            step = 2, 
                            max = 30
                        }, 
                        oneatatime = true
                    });
                end;
            end;
        end;
    end, 
    StartingFunc = function(v23) --[[ Line: 115 ]] --[[ Name: StartingFunc ]]
        local l_NPC_0 = lobbyQuestStuff.NPCs:WaitForChild("Easter Bunny"):WaitForChild("NPC");
        local _ = Instance.new("Animator", l_NPC_0);
        l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
        localother = workspace.Lobby:WaitForChild("localother");
        task.spawn(function() --[[ Line: 124 ]]
            game:GetService("ContentProvider"):PreloadAsync(script:WaitForChild("stuff"):GetChildren());
        end);
        local v26 = nil;
        local l_multifunction_0 = script.stuff.multifunction;
        l_multifunction_0.OnClientEvent:Connect(function(v28, v29) --[[ Line: 130 ]]
            -- upvalues: v26 (ref), l_multifunction_0 (copy)
            if v28 == "createPortal" then
                local v30 = script.stuff.portals[v29.id .. "Portal"]:Clone();
                v26 = v30;
                local l_PrimaryPart_0 = v30.PrimaryPart;
                local l_countdown_0 = l_PrimaryPart_0.countdown;
                l_countdown_0.Enabled = true;
                local l_TextLabel_0 = l_countdown_0.TextLabel;
                l_TextLabel_0.Text = "30";
                local l_touchpart_0 = v30.touchpart;
                local _ = l_touchpart_0.destination.Value;
                local v36 = l_PrimaryPart_0.CFrame:ToObjectSpace(l_touchpart_0.CFrame);
                local v37 = nil;
                local v38 = nil;
                v37 = l_touchpart_0.Touched:Connect(function(v39) --[[ Line: 144 ]]
                    -- upvalues: v38 (ref), l_multifunction_0 (ref)
                    if not v38 and player.Character and v39:IsDescendantOf(player.Character) then
                        v38 = true;
                        l_multifunction_0:FireServer("portal");
                        task.wait(1);
                        v38 = false;
                    end;
                end);
                v29.CFrame = v29.CFrame * CFrame.Angles(0, 0, 1.5707963267948966);
                l_PrimaryPart_0.CFrame = v29.CFrame;
                l_touchpart_0.CFrame = v29.CFrame * v36;
                v30.Parent = workspace.Stuff;
                debris:AddItem(v30, 30);
                local v40 = tick();
                local v41 = nil;
                repeat
                    v41 = tick();
                    l_TextLabel_0.Text = math.ceil(30 - (v41 - v40));
                    task.wait(0.1);
                until not v30.Parent or v41 - v40 >= 30;
                v37:Disconnect();
                return;
            else
                if v28 == "clearPortal" then
                    if v26 then
                        v26:Destroy();
                        return;
                    end;
                elseif v28 == "runIslandFunction" then
                    local l_Character_0 = player.Character;
                    local l_tag_0 = v29.tag;
                    require(v29.module)(player, l_Character_0, l_tag_0);
                    return;
                elseif v28 == "launcherEggAwarded" then
                    local l_BoolValue_0 = Instance.new("BoolValue");
                    l_BoolValue_0.Name = "egg";
                    local v45 = Instance.new("ObjectValue", l_BoolValue_0);
                    v45.Name = "ref";
                    v45.Value = script.stuff.eggModels.e1;
                    l_BoolValue_0.Parent = player.obtaineditem;
                end;
                return;
            end;
        end);
        local l_cloudUpper_0 = lobbyQuestStuff.Sets:WaitForChild("easterIsland"):WaitForChild("cloudUpper");
        l_cloudUpper_0.Touched:Connect(function(v47) --[[ Line: 186 ]]
            -- upvalues: l_multifunction_0 (copy)
            local l_Character_1 = player.Character;
            if l_Character_1 and v47:IsDescendantOf(l_Character_1) and l_Character_1:FindFirstChild("atIsland") then
                l_multifunction_0:FireServer("recoverCloud");
            end;
        end);
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        local l_Y_0 = l_cloudUpper_0.Position.Y;
        l_CurrentCamera_0:GetPropertyChangedSignal("CFrame"):Connect(function() --[[ Line: 194 ]]
            -- upvalues: l_CurrentCamera_0 (copy), l_Y_0 (copy), l_cloudUpper_0 (copy)
            if l_CurrentCamera_0.CFrame.Position.Y > l_Y_0 then
                l_cloudUpper_0.Transparency = 0;
                return;
            else
                l_cloudUpper_0.Transparency = 1;
                return;
            end;
        end);
        local function _(v51) --[[ Line: 202 ]] --[[ Name: Minigame ]]
            local v52 = v51:WaitForChild("cagedOpal", 10);
            if v52 then
                v52:WaitForChild("attackers").ChildAdded:Connect(function(v53) --[[ Line: 206 ]]
                    -- upvalues: v52 (copy)
                    if v53.Name == player.Name then
                        local v54 = v52.PrimaryPart["break"]:Clone();
                        v54.Name = "a";
                        v54.PlaybackSpeed = v54.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                        v54.Playing = true;
                        v54.Parent = v52.PrimaryPart;
                        debris:AddItem(v54, 1);
                        v52.PrimaryPart.Transparency = 1;
                        v52.PrimaryPart.CanCollide = false;
                        v52.PrimaryPart.VFX:Emit(200);
                        v52.PrimaryPart.Success:Emit(50);
                        v52.PrimaryPart.AFX.PE:Emit(5);
                        v52.redBauble:Destroy();
                    end;
                end);
            end;
        end;
        workspace.ChildAdded:Connect(function(v56) --[[ Line: 225 ]]
            if v56.Name == workspace.WorkspaceVals.mname.Value then
                local v57 = v56:WaitForChild("cagedOpal", 10);
                if v57 then
                    v57:WaitForChild("attackers").ChildAdded:Connect(function(v58) --[[ Line: 206 ]]
                        -- upvalues: v57 (copy)
                        if v58.Name == player.Name then
                            local v59 = v57.PrimaryPart["break"]:Clone();
                            v59.Name = "a";
                            v59.PlaybackSpeed = v59.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                            v59.Playing = true;
                            v59.Parent = v57.PrimaryPart;
                            debris:AddItem(v59, 1);
                            v57.PrimaryPart.Transparency = 1;
                            v57.PrimaryPart.CanCollide = false;
                            v57.PrimaryPart.VFX:Emit(200);
                            v57.PrimaryPart.Success:Emit(50);
                            v57.PrimaryPart.AFX.PE:Emit(5);
                            v57.redBauble:Destroy();
                        end;
                    end);
                end;
            end;
        end);
        local l_workspace_FirstChild_0 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
        if l_workspace_FirstChild_0 then
            local v61 = l_workspace_FirstChild_0:WaitForChild("cagedOpal", 10);
            if v61 then
                local l_v61_0 = v61 --[[ copy: 13 -> 33 ]];
                v61:WaitForChild("attackers").ChildAdded:Connect(function(v63) --[[ Line: 206 ]]
                    -- upvalues: l_v61_0 (copy)
                    if v63.Name == player.Name then
                        local v64 = l_v61_0.PrimaryPart["break"]:Clone();
                        v64.Name = "a";
                        v64.PlaybackSpeed = v64.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                        v64.Playing = true;
                        v64.Parent = l_v61_0.PrimaryPart;
                        debris:AddItem(v64, 1);
                        l_v61_0.PrimaryPart.Transparency = 1;
                        l_v61_0.PrimaryPart.CanCollide = false;
                        l_v61_0.PrimaryPart.VFX:Emit(200);
                        l_v61_0.PrimaryPart.Success:Emit(50);
                        l_v61_0.PrimaryPart.AFX.PE:Emit(5);
                        l_v61_0.redBauble:Destroy();
                    end;
                end);
            end;
        end;
        for _, v66 in next, lobbyQuestStuff.Objects.eggs1:GetChildren() do
            v66.Transparency = 1;
            v66.Size = Vector3.new();
        end;
        lobbyQuestStuff.Objects.locater.Transparency = 1;
        lobbyQuestStuff.Objects.locater.Size = Vector3.new();
        lobbyQuestStuff.Objects.portalSpawn.Transparency = 1;
        lobbyQuestStuff.Objects.portalSpawn.Size = Vector3.new();
        lobbyQuestStuff.Objects.returnPortal.Transparency = 1;
        lobbyQuestStuff.Objects.returnPortal.Size = Vector3.new();
        local function _(v67) --[[ Line: 246 ]] --[[ Name: Hit ]]
            local v68 = script.stuff.HitFX:Clone();
            local v69 = v68["hit" .. math.random(1, 3)];
            v69.PlaybackSpeed = v69.PlaybackSpeed + (math.random() - 0.5) * 0.2;
            v69.Playing = true;
            local l_ParticleEmitter_0 = v68.AFX.ParticleEmitter;
            v68.CFrame = v67;
            v68.Parent = workspace.Stuff;
            l_ParticleEmitter_0:Emit(1);
            game:GetService("Debris"):AddItem(v68, 1.2);
        end;
        rig = lobbyQuestStuff.Sets.eggVendingMachine;
        local _ = rig.PrimaryPart;
        local l_promptInteract_0 = rig.Base.promptInteract;
        local l_eggDispenserState_1 = player.Misc.eggDispenserState;
        local l_opals_0 = player.Misc.opals;
        local l_quests_0 = player.Misc.quests;
        local v77 = v23 and http:JSONDecode(v23[3]);
        local v78 = require(rig.items);
        local v79 = v78.getNextItem(player, l_eggDispenserState_1.Value, v77);
        local function v84() --[[ Line: 357 ]] --[[ Name: updateDispenser ]]
            -- upvalues: v79 (ref), v78 (copy), l_eggDispenserState_1 (copy), v77 (ref), l_promptInteract_0 (copy), l_opals_0 (copy)
            v79 = v78.getNextItem(player, l_eggDispenserState_1.Value, v77);
            if not v79 or l_eggDispenserState_1.Value == 7 or l_eggDispenserState_1.Value == -1 then
                rig.PrimaryPart.counterPoint.counter.Enabled = false;
                rig.PrimaryPart.itemPoint.counter.Enabled = false;
                rig.PrimaryPart.itemPoint.VFX.Enabled = false;
                l_promptInteract_0.Enabled = false;
                return;
            else
                if v79 then
                    local l_FirstChild_0 = rig.PrimaryPart:FindFirstChild(v79[1]);
                    if l_FirstChild_0 then
                        l_FirstChild_0:Destroy();
                    end;
                    local v81 = nil;
                    do
                        local l_v81_0 = v81;
                        if v79[1] == "Opalionaire" then
                            rig.PrimaryPart.itemPoint.counter.Enabled = true;
                            rig.PrimaryPart.itemPoint.counter.ImageLabel.Image = "";
                            rig.PrimaryPart.itemPoint.counter.label.Visible = true;
                            l_promptInteract_0.ActionText = "Buy Item";
                        else
                            l_v81_0 = script.stuff.eggModels[v79[1]]:Clone();
                            l_v81_0.CFrame = rig.PrimaryPart.itemPoint.WorldCFrame;
                            l_v81_0.Parent = rig.PrimaryPart;
                            task.spawn(function() --[[ Line: 383 ]]
                                -- upvalues: l_v81_0 (ref)
                                repeat
                                    tweenservice:Create(l_v81_0, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                                        CFrame = l_v81_0.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                                    }):Play();
                                    task.wait(0.5);
                                until not l_v81_0.Parent;
                            end);
                            rig.PrimaryPart.itemPoint.counter.Enabled = false;
                        end;
                        local v83 = l_opals_0.Value >= v79[2];
                        rig.PrimaryPart.counterPoint.counter.label.Text = l_opals_0.Value .. " / " .. (v79[1] == "Opalionaire" and "???" or v79[2]);
                        rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v83 and Color3.new(0.2, 1, 0.2) or Color3.new(1, 1, 1);
                        l_promptInteract_0.Enabled = true;
                        rig.PrimaryPart.counterPoint.counter.Enabled = true;
                    end;
                end;
                return;
            end;
        end;
        if v79 then
            v84();
        else
            rig.PrimaryPart.counterPoint.counter.Enabled = false;
            rig.PrimaryPart.itemPoint.counter.Enabled = false;
            rig.PrimaryPart.itemPoint.VFX.Enabled = false;
        end;
        l_eggDispenserState_1:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 405 ]]
            -- upvalues: l_eggDispenserState_1 (copy), v79 (ref), v84 (copy)
            local v85 = rig.PrimaryPart.ping:Clone();
            v85.Name = "snd";
            v85.PlaybackSpeed = 0.7 + l_eggDispenserState_1.Value / v79[2] * 1.1 + (math.random() - 0.5) * 0.05;
            v85.Playing = true;
            v85.Parent = rig.PrimaryPart;
            game:GetService("Debris"):AddItem(v85, 2);
            rig.PrimaryPart.itemPoint.Bubble:Emit(5);
            rig.PrimaryPart.itemPoint.fx:Emit(50);
            rig.cannon.FirePart.confettiBurst:Play();
            for _, v87 in ipairs(rig.cannon.FirePart.Attachment:GetChildren()) do
                v87:Emit(20);
            end;
            local l_FirstChild_1 = rig.PrimaryPart:FindFirstChild(v79[1]);
            if l_FirstChild_1 then
                l_FirstChild_1:Destroy();
            end;
            v84();
        end);
        l_opals_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 425 ]]
            -- upvalues: v79 (ref), l_opals_0 (copy), l_promptInteract_0 (copy)
            if v79 then
                local v89 = l_opals_0.Value >= v79[2];
                rig.PrimaryPart.counterPoint.counter.label.Text = l_opals_0.Value .. " / " .. (v79[1] == "Opalionaire" and "???" or v79[2]);
                rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v89 and Color3.new(0.2, 1, 0.2) or Color3.new(1, 1, 1);
                l_promptInteract_0.Enabled = true;
            end;
        end);
        l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 433 ]]
            -- upvalues: v23 (ref), l_quests_0 (copy), v77 (ref), v84 (copy)
            v23 = http:JSONDecode(l_quests_0.Value)[script.Name];
            v77 = v23 and http:JSONDecode(v23[3]);
            v84();
        end);
        local l_Value_1 = player:WaitForChild("salad").Value;
        local v91 = string.split(l_Value_1, ",");
        local l_codePlates_0 = lobbyQuestStuff.Sets.codePlates;
        for v93 = 1, #v91 do
            local v94 = Random.new(player.UserId + v93 * 10):NextInteger(1, #v91);
            local v95 = l_codePlates_0["code" .. v93];
            v95.SurfaceGui.code.Text = v91[v93];
            local v96 = l_codePlates_0["code" .. v94];
            local l_CFrame_0 = v95.CFrame;
            v95.CFrame = v96.CFrame;
            v96.CFrame = l_CFrame_0;
        end;
    end, 
    Steps = {
        {
            npc = "Easter Bunny", 
            data = "Interaction,Egg Locater,Pick up the Egg Locater,1", 
            reward = "item,Egg Locater", 
            dialogue = {
                start = {
                    {
                        "Hello Epic Minigamer! Up for an epic egg hunt? Of course you are! I've got a real hum-dinger for you this year!"
                    }, 
                    {
                        "I've scattered 30 eggs around this place, all for you to have fun and find! But wait, there's a complication that has come up!"
                    }, 
                    {
                        "It seems some locals have already found some of the eggs and taken them for themselves. You will need to be creative to get these ones..."
                    }, 
                    {
                        "Here, take this Egg Locater. You can use it to find the nearest egg, and keep track of all the eggs you need to find. Good luck!"
                    }
                }, 
                start2 = {
                    {
                        "Hello Epic Minigamer! Up for an epic egg hunt? Of course you are! I've got a real hum-dinger for you this year!"
                    }, 
                    {
                        "I've scattered 30 eggs around this place, all for you to have fun and find! But wait, there's a complication that has come up!"
                    }, 
                    {
                        "It seems some locals have already found some of the eggs and taken them for themselves. You will need to be creative to get these ones..."
                    }, 
                    {
                        "Ah, I see you already have an Egg Compass, great! Then you'll already know how to use it! Get cracking and find those eggs! Good luck!"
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
            serverTriggerStart = function(v98, v99, _) --[[ Line: 480 ]] --[[ Name: serverTriggerStart ]]
                local _ = http:JSONDecode(v99[3]);
                if v99[1] == 1 and v99[2] == 0 then
                    game.ServerStorage.SpawnItem:Fire(v98.Name, "Egg Locater", "quest", "big", {
                        position = lobbyQuestStuff.Objects.locater.Position, 
                        attachment = nil, 
                        requirements = {
                            qid = script.Name, 
                            step = 1, 
                            max = 1
                        }
                    });
                end;
            end, 
            alternativeStartCondition = function(v102) --[[ Line: 486 ]] --[[ Name: alternativeStartCondition ]]
                return inventory.get(v102, "Egg Locater");
            end
        }, 
        {
            npc = "Easter Bunny", 
            data = "Interaction,Egg,Find 30 Eggs around the game,30", 
            reward = "choice,5", 
            dialogue = {
                start = {
                    {
                        "Now the fun begins! Let me tell you how the Egg Locater works..."
                    }, 
                    {
                        "All you need to do is equip it, and it will start tracking a nearby egg! It will ping faster the closer you are to one."
                    }, 
                    {
                        "You'll also notice a button while holding it, press it to view a log of all the eggs you have to find! It also has clues to help you along."
                    }, 
                    {
                        "There are 30 eggs for you to find, plus an extra secret one which I will tell you about later... Good luck, egg hunter!"
                    }
                }, 
                mid = {
                    {
                        "Have you found the eggs yet? Remember to equip the Egg Compass and press the egg button to check on your progress!"
                    }
                }, 
                finish = {
                    {
                        "You did it! You truly are a master egg hunter! Congratulations epic minigamer, but wait... There's more!"
                    }
                }
            }, 
            hint = "Use the Egg Locater to check your progress and look for eggs", 
            serverTriggerStart = function(v103, v104, v105) --[[ Line: 509 ]] --[[ Name: serverTriggerStart ]]
                local v106 = http:JSONDecode(v104[3]);
                if v104[1] == 2 then
                    local l_eggs1_0 = lobbyQuestStuff.Objects.eggs1;
                    for _, v109 in next, l_eggs1_0:GetChildren() do
                        local _ = tonumber((string.sub(v109.Name, 2)));
                        if not v106[v109.Name] then
                            local v111 = collectionService:HasTag(v109, "clearPortalOnPickup");
                            if v109:FindFirstChild("puzzle") then
                                game.ServerStorage.SpawnItem:Fire(v103.Name, v109.Name, "EGG", "EGGPUZZLE", {
                                    set = 1, 
                                    position = v109.Position, 
                                    attachment = nil, 
                                    requirements = {
                                        qid = script.Name, 
                                        step = 2, 
                                        max = 30, 
                                        clearPortalOnPickup = v111
                                    }
                                });
                            else
                                game.ServerStorage.SpawnItem:Fire(v103.Name, v109.Name, "EGG", "EGG", {
                                    set = 1, 
                                    position = v109.Position, 
                                    attachment = nil, 
                                    requirements = {
                                        qid = script.Name, 
                                        step = 2, 
                                        max = 30, 
                                        clearPortalOnPickup = v111
                                    }, 
                                    oneatatime = true
                                });
                            end;
                        end;
                    end;
                    local v112 = http:JSONDecode(v103.Misc.quests.Value);
                    local l_questEggs_0 = lobbyQuestStuff.Objects.questEggs;
                    for _, v115 in next, l_questEggs_0:GetChildren() do
                        local l_Name_0 = v115.questModule.Value.Name;
                        if not v106[v115.Name] then
                            local v117 = v112[l_Name_0];
                            if not v117 or v117[2] ~= -1 then
                                game.ServerStorage.SpawnItem:Fire(v103.Name, v115.Name, "EGG", "EGGPUZZLE", {
                                    set = 1, 
                                    position = v115.Position, 
                                    attachment = nil, 
                                    requirements = {
                                        qid = script.Name, 
                                        step = 2, 
                                        max = 30
                                    }, 
                                    adornee = v115.adornee.Value
                                });
                            else
                                game.ServerStorage.SpawnItem:Fire(v103.Name, v115.Name, "EGG", "EGG", {
                                    set = 1, 
                                    position = v115.Position, 
                                    attachment = nil, 
                                    requirements = {
                                        qid = script.Name, 
                                        step = 2, 
                                        max = 30
                                    }
                                });
                            end;
                        end;
                    end;
                end;
                task.spawn(function() --[[ Line: 540 ]]
                    -- upvalues: v103 (copy), v104 (copy), v106 (copy)
                    local l_Value_2 = v103.Misc.claimedepicfab.Value;
                    if v104[1] >= 2 and (not v106.e31 or not l_Value_2) then
                        local l_epicVault_0 = lobbyQuestStuff.Sets.epicVault;
                        local l_epicVaultCamera_0 = lobbyQuestStuff.Sets.epicVaultCamera;
                        if v103.Misc.solvedEpicVault.Value then
                            game.ServerStorage.SpawnItem:Fire(v103.Name, "e31", "EPICEGG", "EPICEGG", {
                                set = 1, 
                                position = l_epicVault_0.Egg.Position, 
                                attachment = nil, 
                                requirements = {
                                    qid = script.Name, 
                                    step = 3, 
                                    max = 1
                                }
                            });
                            task.wait(2);
                        end;
                        game.ServerStorage.SpawnItem:Fire(v103.Name, "e31", "EPICEGG", "EPICEGG", {
                            set = 1, 
                            position = l_epicVault_0.Egg.Position, 
                            attachment = nil, 
                            requirements = {
                                qid = script.Name, 
                                step = 3, 
                                max = 1
                            }
                        });
                        game.ServerStorage.SpawnItem:Fire(v103.Name, "e31", "FAKEEGG", "FAKEEGG", {
                            set = 1, 
                            position = l_epicVaultCamera_0.Egg.Position, 
                            endpos = l_epicVaultCamera_0.Egg.Position, 
                            attachment = nil, 
                            requirements = nil
                        });
                    end;
                end);
                if not v105 then
                    pcall(function() --[[ Line: 556 ]]
                        -- upvalues: v103 (copy)
                        local v121 = require(game.ReplicatedStorage.Inventory);
                        if not v121.getgearequipped(v103, "Egg Locater") then
                            v121.setgearequipped(v103, "Egg Locater", true);
                            local l_Character_2 = v103.Character;
                            if l_Character_2 then
                                local l_Humanoid_0 = l_Character_2:FindFirstChild("Humanoid");
                                if l_Humanoid_0 then
                                    l_Humanoid_0:UnequipTools();
                                    game.ServerStorage.Gears["Egg Locater"]:clone().Parent = l_Character_2;
                                    return;
                                else
                                    game.ServerStorage.Gears["Egg Locater"]:clone().Parent = v103.Backpack;
                                    return;
                                end;
                            else
                                game.ServerStorage.Gears["Egg Locater"]:clone().Parent = v103.Backpack;
                                return;
                            end;
                        else
                            local l_Character_3 = v103.Character;
                            if l_Character_3 then
                                local l_Humanoid_1 = l_Character_3:FindFirstChild("Humanoid");
                                if l_Humanoid_1 then
                                    local l_FirstChild_2 = v103.Backpack:FindFirstChild("Egg Locater");
                                    if l_FirstChild_2 then
                                        l_Humanoid_1:UnequipTools();
                                        l_FirstChild_2.Parent = l_Character_3;
                                    end;
                                end;
                            end;
                            return;
                        end;
                    end);
                end;
            end, 
            triggerStart = function(_) --[[ Line: 589 ]] --[[ Name: triggerStart ]]
                local v128 = http:JSONDecode(player.Misc.quests.Value);
                local v129 = {
                    lobbyQuestStuff.NPCs.Dane, 
                    lobbyQuestStuff.NPCs.Neira, 
                    lobbyQuestStuff.NPCs.Barnabus
                };
                for _, v131 in ipairs(v129) do
                    local l_v131_Attribute_0 = v131:GetAttribute("questId");
                    local l_NPC_1 = v131:WaitForChild("NPC");
                    if not v128[l_v131_Attribute_0] then
                        l_NPC_1.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
                        v131.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8) * CFrame.Angles(0, 0, 1.3089969389957472);
                    end;
                end;
            end, 
            triggerServerEnd = function(_, v135, v136) --[[ Line: 602 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v135[3]);
                if v136 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "Easter Bunny", 
            data = "Interaction,Egg,Find the Epic Faberg\195\169 Egg,1", 
            reward = "item,Mini Easter Bunny", 
            dialogue = {
                start = {
                    {
                        "There is one more egg to find: The Epic Faberg\195\169 Egg. Some say is has been locked inside a secure vault on this island..."
                    }, 
                    {
                        "Use your Egg Locater to first find the vault, then you must enter a five digit code to unlock it. What is this code, you ask?"
                    }, 
                    {
                        "Search around the game to find the five pieces of the code, then use your potent mind to order them true. Think you can do it?"
                    }
                }, 
                mid = {
                    {
                        "Having trouble? Keep both eyes open, observe the clues closely, you can do it!"
                    }
                }, 
                finish = {
                    {
                        "Excellent job! Here is one final present for your efforts. Happy Easter, esteemed epic minigamer!"
                    }
                }
            }, 
            hint = "Use the Egg Locater to find the Epic Faberg\195\169 Egg", 
            triggerStart = function(v138, v139) --[[ Line: 630 ]] --[[ Name: triggerStart ]]
                local v140 = http:JSONDecode(v138[3]);
                if not v139 then

                end;
                local _ = require(game.ReplicatedStorage.Easing).inOutCubic;
                local _ = math.min;
                local l_epicVault_1 = lobbyQuestStuff.Sets.epicVault;
                local l_promptInteract_1 = l_epicVault_1.prompt.promptInteract;
                l_epicVault_1.Cage.CanCollide = false;
                l_epicVault_1.Cage.CanQuery = false;
                l_epicVault_1.Cage.Transparency = 1;
                l_promptInteract_1.Enabled = true;
                if player.Misc.solvedEpicVault.Value then
                    l_promptInteract_1.Enabled = false;
                    local l_Door_0 = l_epicVault_1.Door;
                    local l_PrimaryPart_2 = l_Door_0.PrimaryPart;
                    local _ = l_PrimaryPart_2.CFrame;
                    local v148 = {};
                    for _, v150 in ipairs(l_Door_0:GetDescendants()) do
                        if v150 ~= l_PrimaryPart_2 and v150:IsA("BasePart") then
                            v148[v150] = l_PrimaryPart_2.CFrame:ToObjectSpace(v150.CFrame);
                        end;
                    end;
                    l_PrimaryPart_2.CFrame = l_PrimaryPart_2.CFrame * CFrame.Angles(0, -2, 0);
                    for v151, v152 in v148 do
                        v151.CFrame = l_PrimaryPart_2.CFrame * v152;
                    end;
                    for _, v154 in ipairs(collectionService:GetTagged("vaultCollide")) do
                        v154.CanCollide = false;
                    end;
                end;
                if v140.e31 then

                end;
            end
        }
    }
};