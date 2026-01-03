http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
npcUserId = 200646698;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
parentQid = "10y";
return {
    Title = "The Dog Predicament", 
    QuestRequirement = {
        parentQid, 
        2
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 22 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild("Azarctic"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 2 then
            local v5 = nil;
            do
                local l_v5_0 = v5;
                l_v5_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 32 ]]
                    -- upvalues: v2 (ref), l_quests_0 (copy), v3 (ref), l_v5_0 (ref), l_ProximityPrompt_0 (copy)
                    v2 = http:JSONDecode(l_quests_0.Value);
                    v3 = v2[parentQid];
                    if v3 and v3[1] == 2 then
                        l_v5_0:Disconnect();
                        l_ProximityPrompt_0.Enabled = true;
                    end;
                end);
            end;
        elseif not v0 or v0[2] ~= -1 then
            l_ProximityPrompt_0.Enabled = true;
        end;
    end, 
    Steps = {
        {
            npc = "Azarctic", 
            data = "BuyItem,Tom's Beans,1", 
            reward = "points,100", 
            dialogue = {
                start = {
                    {
                        "Oh this is awful! This is so SAD!! Party? How can I party when this poor dog HAS NO FOOD LEFT!"
                    }, 
                    {
                        "I know what'll do the trick, BEANS! Yes, that's it! Beans and FISH! That's my favourite...I mean the dog's favourite!"
                    }, 
                    {
                        "Do you know where to get beans? There's a can of them in the shop, Tom's Beans. Buy a can of them quick, the dog is definitely starving!"
                    }
                }, 
                start2 = {
                    {
                        "Woah, what is this? Am I talking to me? No, you're not the real me. I'm the real me!"
                    }, 
                    {
                        "Oh this is awful! This is so SAD!! Party? How can I party when this poor dog HAS NO FOOD LEFT!"
                    }, 
                    {
                        "I know what'll do the trick, BEANS! Yes, that's it! Beans and FISH! That's my favourite...I mean the dog's favourite!"
                    }, 
                    {
                        "Do you know where to get beans? There's a can of them in the shop, Tom's Beans. Buy a can of them quick, the dog is definitely starving!"
                    }
                }, 
                mid = {
                    {
                        "Buy a can of Tom's Beans from the shop! It's good dog food, I swear!"
                    }
                }, 
                finish = {
                    {
                        "Scrumptious!"
                    }
                }
            }, 
            hint = "Buy Tom's Beans from the shop", 
            triggerServerEnd = function(_, _, v9) --[[ Line: 71 ]] --[[ Name: triggerServerEnd ]]
                if v9 then
                    return;
                else
                    return;
                end;
            end, 
            trigger = function(_, v11) --[[ Line: 78 ]] --[[ Name: trigger ]]
                if v11[1] == 1 and v11[2] == -1 or v11[2] ~= -1 then
                    lobbyQuestStuff.Objects.BeanMound.Transparency = 0;
                end;
            end, 
            alternativeStartCondition = function(v12) --[[ Line: 83 ]] --[[ Name: alternativeStartCondition ]]
                return v12.UserId == npcUserId;
            end
        }, 
        {
            npc = "Azarctic", 
            data = "ItemLobby,Fish,1", 
            reward = "item,Blue Balloon Animal", 
            dialogue = {
                start = {
                    {
                        "What are beans without fish? I can see some swimming in the beach water nearby! Go and catch a fish and...the dog's meal will be ready!"
                    }
                }, 
                mid = {
                    {
                        "Caught that fish yet? I-uh, the dog's starving! Quick!"
                    }
                }, 
                finish = {
                    {
                        "Delicious! Cook it? Uhh, no that shouldn't be necessary. Thanks for your help! I will join the party...uh, shortly!"
                    }
                }
            }, 
            hint = "Catch a fish in the Lobby water", 
            serverTriggerStart = function(v13, v14, v15) --[[ Line: 103 ]] --[[ Name: serverTriggerStart ]]
                local _ = http:JSONDecode(v14[3]);
                if not v15 then

                end;
                if v14[1] == 2 and v14[2] == 0 then
                    game.ServerStorage.SpawnItem:Fire(v13.Name, "Fish", "quest", "small", {
                        position = lobbyQuestStuff.Objects.fishLocation.Position, 
                        endpos = lobbyQuestStuff.Objects.fishLocation.Position, 
                        attachment = nil, 
                        requirements = {
                            qid = script.Name, 
                            step = 2, 
                            max = 1
                        }, 
                        oneatatime = true
                    });
                end;
            end, 
            trigger = function(v17, _) --[[ Line: 115 ]] --[[ Name: trigger ]]
                local l_Azarctic_0 = lobbyQuestStuff.NPCs:WaitForChild("Azarctic");
                local l_NPC_0 = l_Azarctic_0:WaitForChild("NPC");
                l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                local l_Azarctic_1 = lobbyQuestStuff.Sets.tableSet.Azarctic;
                if v17 then
                    l_NPC_0.RootPart.CFrame = l_Azarctic_1.CFrame;
                    l_NPC_0.Sit = true;
                    return;
                else
                    local l_BeanMound_0 = lobbyQuestStuff.Objects.BeanMound;
                    local l_Fish_0 = lobbyQuestStuff.Objects.Fish;
                    l_Fish_0.Transparency = 0;
                    coroutine.wrap(function() --[[ Line: 130 ]]
                        -- upvalues: l_NPC_0 (copy), l_Azarctic_0 (copy), l_Fish_0 (copy), l_BeanMound_0 (copy), l_Azarctic_1 (copy)
                        local l_DistributedGameTime_0 = workspace.DistributedGameTime;
                        local v25 = false;
                        local l_TextChatService_0 = game:GetService("TextChatService");
                        l_NPC_0.RootPart.Anchored = false;
                        local l_MeshPart_0 = workspace.Lobby.other.dogset.MeshPart;
                        local l_MeshPart_1 = l_Azarctic_0.MeshPart;
                        local v29 = l_NPC_0.Animator:LoadAnimation(l_Azarctic_0.animations.Eat);
                        local v30 = player.Character and player.Character:FindFirstChild("Humanoid");
                        while v30 and v30.Parent and v30.RootPart and (v30.RootPart.Position - l_NPC_0.RootPart.Position).Magnitude < 75 do
                            local l_Position_0 = l_NPC_0.RootPart.Position;
                            local l_Position_1 = v30.RootPart.Position;
                            if (l_Position_1 - l_Position_0).Magnitude < 75 then
                                l_NPC_0:MoveTo(l_Position_0);
                                l_NPC_0.RootPart.CFrame = l_NPC_0.RootPart.CFrame:Lerp(CFrame.new(l_Position_0, (Vector3.new(l_Position_1.X, l_Position_0.Y, l_Position_1.Z))), 0.05);
                                if workspace.DistributedGameTime - l_DistributedGameTime_0 > 10 and not v25 then
                                    v25 = true;
                                    l_TextChatService_0:DisplayBubble(l_Azarctic_0.Head, "You go on ahead, I'm gonna make sure the dog eats...");
                                end;
                            end;
                            task.wait(0);
                        end;
                        local _ = workspace.DistributedGameTime;
                        local v34 = CFrame.new(l_NPC_0.RootPart.Position, (Vector3.new(l_Fish_0.Position.X, l_NPC_0.RootPart.Position.Y, l_Fish_0.Position.Z)));
                        for _ = 1, 30 do
                            l_NPC_0.RootPart.CFrame = l_NPC_0.RootPart.CFrame:Lerp(v34, 0.1);
                            step:Wait();
                        end;
                        l_MeshPart_0.Transparency = 1;
                        l_Fish_0.Transparency = 1;
                        l_BeanMound_0.Transparency = 1;
                        l_MeshPart_1.Transparency = 0;
                        v29:Play();
                        task.wait(2.5);
                        l_MeshPart_1.Transparency = 1;
                        l_MeshPart_0.Transparency = 0;
                        task.wait(3);
                        local l_table_0 = script.stuff:WaitForChild("table");
                        local l_l_table_0_Children_0 = l_table_0:GetChildren();
                        local v38 = 1;
                        local v39 = #l_l_table_0_Children_0;
                        local l_DistributedGameTime_2 = workspace.DistributedGameTime;
                        while v38 <= v39 do
                            local v41 = l_table_0["n" .. v38];
                            l_NPC_0:MoveTo(v41.Position);
                            l_NPC_0.MoveToFinished:Wait();
                            if (l_NPC_0.RootPart.Position - v41.Position).Magnitude > 5 then
                                l_NPC_0.RootPart.CFrame = CFrame.new(v41.Position + Vector3.new(0, 2.5, 0, 0));
                            end;
                            v38 = v38 + 1;
                            l_DistributedGameTime_2 = workspace.DistributedGameTime;
                        end;
                        l_NPC_0.RootPart.Anchored = true;
                        l_NPC_0.RootPart.CFrame = l_Azarctic_1.CFrame;
                        l_NPC_0.Sit = true;
                    end)();
                    return;
                end;
            end, 
            triggerServerEnd = function(v42, v43, v44) --[[ Line: 197 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v43[3]);
                if v44 then
                    local l_Misc_0 = v42:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v48 = http:JSONDecode(l_quests_1.Value);
                            local v49 = v48[parentQid];
                            if v49 and v49[1] == 2 and v49[2] > -1 and v49[2] < 6 then
                                local v50 = http:JSONDecode(v49[3]);
                                if not v50[1].Completed then
                                    v50[1].Completed = true;
                                    v49[3] = http:JSONEncode(v50);
                                    v49[2] = v49[2] + 1;
                                    l_quests_1.Value = http:JSONEncode(v48);
                                    return;
                                end;
                            end;
                        end;
                    end;
                else
                    coroutine.wrap(function() --[[ Line: 218 ]]
                        -- upvalues: v42 (copy)
                        local l_NPC_1 = storageQuestStuff.LocalNPCs:WaitForChild("Azarctic"):WaitForChild("NPC");
                        local v52 = v42.Character and v42.Character:FindFirstChild("Humanoid");
                        while v52 and v52.Parent and v52.RootPart and (v52.RootPart.Position - l_NPC_1.RootPart.Position).Magnitude < 75 do
                            task.wait(0.2);
                        end;
                        task.wait(25.8);
                        local l_Misc_1 = v42:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v55 = http:JSONDecode(l_quests_2.Value);
                                local v56 = v55[parentQid];
                                if v56 and v56[1] == 2 and v56[2] > -1 and v56[2] < 6 then
                                    local v57 = http:JSONDecode(v56[3]);
                                    if not v57[1].Completed then
                                        v57[1].Completed = true;
                                        v56[3] = http:JSONEncode(v57);
                                        v56[2] = v56[2] + 1;
                                        l_quests_2.Value = http:JSONEncode(v55);
                                    end;
                                end;
                            end;
                        end;
                    end)();
                end;
            end
        }
    }
};