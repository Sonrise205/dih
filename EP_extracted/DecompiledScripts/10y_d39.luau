http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
npcUserId = 136884168;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
parentQid = "10y";
return {
    Title = "The Bloxy Botheration", 
    QuestRequirement = {
        parentQid, 
        2
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 22 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild("oredude"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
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
            npc = "oredude", 
            data = "ItemChecklist,bloxies,Find the 2 stolen Bloxies,2", 
            reward = "item,Partygoer", 
            dialogue = {
                start = {
                    {
                        "Dinner party? What party? You mean the one that's in shambles?! Don't you notice something odd here?"
                    }, 
                    {
                        "No? THE BLOXIES ARE GONE?! They're supposed to be here, and someone's gotta find them! And it certainly isn't gonna be me!"
                    }, 
                    {
                        "Someone has to guard this place in case the thief comes back, yes that's the reason! Go and find the two bloxies quick!"
                    }
                }, 
                start2 = {
                    {
                        "Woah, what is this? Am I talking to me? No, you're not the real me. I'm the real me!"
                    }, 
                    {
                        "Dinner party? What party? You mean the one that's in shambles?! Don't you notice something odd here?"
                    }, 
                    {
                        "No? THE BLOXIES ARE GONE?! They're supposed to be here, and someone's gotta find them! And it certainly isn't gonna be me!"
                    }, 
                    {
                        "Someone has to guard this place in case the thief comes back, yes that's the reason! Go and find the two bloxies quick!"
                    }
                }, 
                mid = {
                    {
                        "They have to be here somewhere! Try looking in minigames as well as the lobby!"
                    }
                }, 
                finish = {
                    {
                        "You found them! And I found some superglue! Now they cannot be stolen from here on out."
                    }, 
                    {
                        "Oh yes, the party. I will join shortly!"
                    }
                }
            }, 
            hint = "Find the two lost Bloxies", 
            serverTriggerStart = function(v7, v8, v9) --[[ Line: 72 ]] --[[ Name: serverTriggerStart ]]
                local v10 = http:JSONDecode(v8[3]);
                if not v9 then

                end;
                if v8[1] == 1 and not v10[1].Completed then
                    game.ServerStorage.SpawnItem:Fire(v7.Name, "First Bloxy", "checklist", "small", {
                        position = lobbyQuestStuff.Objects.bloxyLocation.Position, 
                        endpos = lobbyQuestStuff.Objects.bloxyLocation.Position, 
                        attachment = nil, 
                        requirements = {
                            qid = script.Name, 
                            step = 1, 
                            max = 2, 
                            iid = 1
                        }, 
                        oneatatime = true
                    });
                end;
            end, 
            trigger = function(v11, _) --[[ Line: 84 ]] --[[ Name: trigger ]]
                local l_oredude_0 = lobbyQuestStuff.NPCs:WaitForChild("oredude");
                local l_NPC_0 = l_oredude_0:WaitForChild("NPC");
                l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                local l_bloxy1_0 = workspace.Lobby.localother.OtherParts.bloxy1;
                local l_bloxy2_0 = workspace.Lobby.localother.OtherParts.bloxy2;
                local l_oredude_1 = lobbyQuestStuff.Sets.tableSet.oredude;
                if v11 then
                    l_bloxy1_0.Transparency = 0;
                    l_bloxy2_0.Transparency = 0;
                    l_NPC_0.RootPart.CFrame = l_oredude_1.CFrame;
                    l_NPC_0.Sit = true;
                    return;
                else
                    coroutine.wrap(function() --[[ Line: 100 ]]
                        -- upvalues: l_NPC_0 (copy), l_bloxy1_0 (copy), l_bloxy2_0 (copy), l_oredude_0 (copy), l_oredude_1 (copy)
                        local l_TextChatService_0 = game:GetService("TextChatService");
                        l_NPC_0.RootPart.Anchored = false;
                        local _ = workspace.DistributedGameTime;
                        local l_b1_0 = script.stuff.b1;
                        local l_b2_0 = script.stuff.b2;
                        local v22 = CFrame.new(l_NPC_0.RootPart.Position, (Vector3.new(l_b1_0.Position.X, l_NPC_0.RootPart.Position.Y, l_b1_0.Position.Z)));
                        for _ = 1, 30 do
                            l_NPC_0.RootPart.CFrame = l_NPC_0.RootPart.CFrame:Lerp(v22, 0.1);
                            step:Wait();
                        end;
                        l_bloxy1_0.Transparency = 0;
                        l_bloxy1_0.Attachment.PE:Emit(10);
                        l_bloxy1_0.Attachment.ParticleEmitter:Emit(40);
                        local l_Sound_0 = Instance.new("Sound");
                        l_Sound_0.SoundId = "rbxassetid://14196960646";
                        l_Sound_0.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                        l_Sound_0.Volume = 1;
                        l_Sound_0.Playing = true;
                        l_Sound_0.Parent = l_bloxy1_0;
                        local l_Sound_1 = Instance.new("Sound");
                        l_Sound_1.SoundId = "rbxassetid://14196960454";
                        l_Sound_1.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                        l_Sound_1.Playing = true;
                        l_Sound_1.Parent = l_bloxy1_0;
                        task.wait(2);
                        l_NPC_0:MoveTo(script.stuff.n.Position);
                        task.wait(1.5);
                        local v26 = CFrame.new(l_NPC_0.RootPart.Position, (Vector3.new(l_b2_0.Position.X, l_NPC_0.RootPart.Position.Y, l_b2_0.Position.Z)));
                        for _ = 1, 30 do
                            l_NPC_0.RootPart.CFrame = l_NPC_0.RootPart.CFrame:Lerp(v26, 0.1);
                            step:Wait();
                        end;
                        l_bloxy2_0.Transparency = 0;
                        l_bloxy2_0.Attachment.PE:Emit(10);
                        l_bloxy2_0.Attachment.ParticleEmitter:Emit(40);
                        local l_Sound_2 = Instance.new("Sound");
                        l_Sound_2.SoundId = "rbxassetid://14196960646";
                        l_Sound_2.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                        l_Sound_2.Volume = 1;
                        l_Sound_2.Playing = true;
                        l_Sound_2.Parent = l_bloxy2_0;
                        local l_Sound_3 = Instance.new("Sound");
                        l_Sound_3.SoundId = "rbxassetid://14196960454";
                        l_Sound_3.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                        l_Sound_3.Playing = true;
                        l_Sound_3.Parent = l_bloxy2_0;
                        task.wait(2);
                        l_TextChatService_0:DisplayBubble(l_oredude_0.Head, "There we are, now time to party!");
                        task.wait(3);
                        local l_table_0 = script.stuff:WaitForChild("table");
                        local l_l_table_0_Children_0 = l_table_0:GetChildren();
                        local v32 = 1;
                        local v33 = #l_l_table_0_Children_0;
                        local l_DistributedGameTime_1 = workspace.DistributedGameTime;
                        while v32 <= v33 do
                            local v35 = l_table_0["n" .. v32];
                            l_NPC_0:MoveTo(v35.Position);
                            l_NPC_0.MoveToFinished:Wait();
                            if (l_NPC_0.RootPart.Position - v35.Position).Magnitude > 5 then
                                l_NPC_0.RootPart.CFrame = CFrame.new(v35.Position + Vector3.new(0, 2.5, 0, 0));
                            end;
                            v32 = v32 + 1;
                            l_DistributedGameTime_1 = workspace.DistributedGameTime;
                        end;
                        l_NPC_0.RootPart.Anchored = true;
                        l_NPC_0.RootPart.CFrame = l_oredude_1.CFrame;
                        l_NPC_0.Sit = true;
                    end)();
                    return;
                end;
            end, 
            triggerServerEnd = function(v36, v37, v38) --[[ Line: 178 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v37[3]);
                if v38 then
                    local l_Misc_0 = v36:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v42 = http:JSONDecode(l_quests_1.Value);
                            local v43 = v42[parentQid];
                            if v43 and v43[1] == 2 and v43[2] > -1 and v43[2] < 6 then
                                local v44 = http:JSONDecode(v43[3]);
                                if not v44[3].Completed then
                                    v44[3].Completed = true;
                                    v43[3] = http:JSONEncode(v44);
                                    v43[2] = v43[2] + 1;
                                    l_quests_1.Value = http:JSONEncode(v42);
                                    return;
                                end;
                            end;
                        end;
                    end;
                else
                    task.delay(26.7, function() --[[ Line: 199 ]]
                        -- upvalues: v36 (copy)
                        local l_Misc_1 = v36:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v47 = http:JSONDecode(l_quests_2.Value);
                                local v48 = v47[parentQid];
                                if v48 and v48[1] == 2 and v48[2] > -1 and v48[2] < 6 then
                                    local v49 = http:JSONDecode(v48[3]);
                                    if not v49[3].Completed then
                                        v49[3].Completed = true;
                                        v48[3] = http:JSONEncode(v49);
                                        v48[2] = v48[2] + 1;
                                        l_quests_2.Value = http:JSONEncode(v47);
                                    end;
                                end;
                            end;
                        end;
                    end);
                end;
            end, 
            alternativeStartCondition = function(v50) --[[ Line: 221 ]] --[[ Name: alternativeStartCondition ]]
                return v50.UserId == npcUserId;
            end
        }
    }
};