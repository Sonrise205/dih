http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
npcUserId = 43494818;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
parentQid = "10y";
return {
    Title = "The Wrench Dilemma", 
    QuestRequirement = {
        parentQid, 
        2
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 22 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild("Siriologist"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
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
            npc = "Siriologist", 
            data = "Interaction,IceBlock,Find the Wrench in the Lobby,1", 
            reward = "item,Party Horn", 
            dialogue = {
                start = {
                    {
                        "Oh hello there! A dinner party? Oh yes, I was just on my way there when something caught my ears..."
                    }, 
                    {
                        "There is a squeaky wheel on this up-turned minecart, being blown by the wind. It's driving me nuts!"
                    }, 
                    {
                        "I simply cannot enjoy a party knowing this wheel is squeaking away! I need a wrench to fix it! That's how you fix squeaky wheels, right?"
                    }, 
                    {
                        "Yes, that's definitely it. Go and find me a wrench and I'll happily join the party I agreed to join on time!"
                    }
                }, 
                start2 = {
                    {
                        "Woah, what is this? Am I talking to me? No, you're not the real me. I'm the real me!"
                    }, 
                    {
                        "Oh hello there! A dinner party? Oh yes, I was just on my way there when something caught my ears..."
                    }, 
                    {
                        "There is a squeaky wheel on this up-turned minecart, being blown by the wind. It's driving me nuts!"
                    }, 
                    {
                        "I simply cannot enjoy a party knowing this wheel is squeaking away! I need a wrench to fix it! That's how you fix squeaky wheels, right?"
                    }, 
                    {
                        "Yes, that's definitely it. Go and find me a wrench and I'll happily join the party I agreed to join on time!"
                    }
                }, 
                mid = {
                    {
                        "Found that wrench yet? It's somewhere in the lobby, I'm sure."
                    }
                }, 
                finish = {
                    {
                        "YES! Time to fix this bothersome thing... The party? Oh yes, I will go there when I'm done."
                    }
                }
            }, 
            hint = "Find the hidden Wrench in the lobby", 
            serverTriggerStart = function(_, v8, v9) --[[ Line: 73 ]] --[[ Name: serverTriggerStart ]]
                local _ = http:JSONDecode(v8[3]);
                if not v9 then

                end;
                if v8[1] ~= 1 or v8[2] == 0 then

                end;
            end, 
            triggerStart = function(_) --[[ Line: 85 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.Objects:WaitForChild("IceBlock").PrimaryPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
            end, 
            trigger = function(v12, _) --[[ Line: 92 ]] --[[ Name: trigger ]]
                local l_Siriologist_0 = lobbyQuestStuff.NPCs:WaitForChild("Siriologist");
                local l_NPC_0 = l_Siriologist_0:WaitForChild("NPC");
                l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                local l_Siriologist_1 = lobbyQuestStuff.Sets.tableSet.Siriologist;
                if v12 then
                    l_NPC_0.RootPart.CFrame = l_Siriologist_1.CFrame;
                    l_NPC_0.Sit = true;
                    task.spawn(function() --[[ Line: 104 ]]
                        lobbyQuestStuff.Objects:WaitForChild("IceBlock"):Destroy();
                    end);
                    return;
                else
                    local l_lookNode_0 = script.stuff.lookNode;
                    coroutine.wrap(function() --[[ Line: 110 ]]
                        -- upvalues: l_NPC_0 (copy), l_Siriologist_0 (copy), l_lookNode_0 (copy), l_Siriologist_1 (copy)
                        local v18 = {
                            "I'll take care of this!", 
                            "Take that, vile fiend!", 
                            "Almost got it!"
                        };
                        local _ = workspace.DistributedGameTime;
                        local l_TextChatService_0 = game:GetService("TextChatService");
                        local v21 = l_NPC_0.Animator:LoadAnimation(l_Siriologist_0.animations.repair);
                        l_Siriologist_0.Wrench.Transparency = 0;
                        local v22 = CFrame.new(l_NPC_0.RootPart.Position, (Vector3.new(l_lookNode_0.Position.X, l_NPC_0.RootPart.Position.Y, l_lookNode_0.Position.Z)));
                        for _ = 1, 30 do
                            l_NPC_0.RootPart.CFrame = l_NPC_0.RootPart.CFrame:Lerp(v22, 0.1);
                            step:Wait();
                        end;
                        v21:Play();
                        for v24 = 1, 3 do
                            l_TextChatService_0:DisplayBubble(l_Siriologist_0.Head, v18[v24]);
                            task.wait(7);
                        end;
                        v21:Stop();
                        l_Siriologist_0.Wrench.Transparency = 1;
                        l_NPC_0.RootPart.Anchored = false;
                        l_TextChatService_0:DisplayBubble(l_Siriologist_0.Head, "Ahh, that's better! Now to get to this party...");
                        task.wait(3);
                        local l_table_0 = script.stuff:WaitForChild("table");
                        local l_l_table_0_Children_0 = l_table_0:GetChildren();
                        local v27 = 1;
                        local v28 = #l_l_table_0_Children_0;
                        local l_DistributedGameTime_1 = workspace.DistributedGameTime;
                        while v27 <= v28 do
                            local v30 = l_table_0["n" .. v27];
                            l_NPC_0:MoveTo(v30.Position);
                            l_NPC_0.MoveToFinished:Wait();
                            if (l_NPC_0.RootPart.Position - v30.Position).Magnitude > 5 then
                                l_NPC_0.RootPart.CFrame = CFrame.new(v30.Position + Vector3.new(0, 2.5, 0, 0));
                            end;
                            v27 = v27 + 1;
                            l_DistributedGameTime_1 = workspace.DistributedGameTime;
                        end;
                        l_NPC_0.RootPart.Anchored = true;
                        l_NPC_0.RootPart.CFrame = l_Siriologist_1.CFrame;
                        l_NPC_0.Sit = true;
                    end)();
                    return;
                end;
            end, 
            triggerServerEnd = function(v31, v32, v33) --[[ Line: 163 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v32[3]);
                if v33 then
                    local l_Misc_0 = v31:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v37 = http:JSONDecode(l_quests_1.Value);
                            local v38 = v37[parentQid];
                            if v38 and v38[1] == 2 and v38[2] > -1 and v38[2] < 6 then
                                local v39 = http:JSONDecode(v38[3]);
                                if not v39[4].Completed then
                                    v39[4].Completed = true;
                                    v38[3] = http:JSONEncode(v39);
                                    v38[2] = v38[2] + 1;
                                    l_quests_1.Value = http:JSONEncode(v37);
                                    return;
                                end;
                            end;
                        end;
                    end;
                else
                    task.delay(51, function() --[[ Line: 184 ]]
                        -- upvalues: v31 (copy)
                        local l_Misc_1 = v31:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v42 = http:JSONDecode(l_quests_2.Value);
                                local v43 = v42[parentQid];
                                if v43 and v43[1] == 2 and v43[2] > -1 and v43[2] < 6 then
                                    local v44 = http:JSONDecode(v43[3]);
                                    if not v44[4].Completed then
                                        v44[4].Completed = true;
                                        v43[3] = http:JSONEncode(v44);
                                        v43[2] = v43[2] + 1;
                                        l_quests_2.Value = http:JSONEncode(v42);
                                    end;
                                end;
                            end;
                        end;
                    end);
                end;
            end, 
            alternativeStartCondition = function(v45) --[[ Line: 206 ]] --[[ Name: alternativeStartCondition ]]
                return v45.UserId == npcUserId;
            end
        }
    }
};