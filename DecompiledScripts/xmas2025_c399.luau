http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
debris = game:GetService("Debris");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
NPC = "Frost Guard";
parentQid = "xmas2025_b";
return {
    Title = NPC .. "'s Favour", 
    QuestRequirement = {
        parentQid, 
        1
    }, 
    LevelRequirement = 0, 
    StartingFunc = function(v0) --[[ Line: 19 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild(NPC):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 1 then
            local v5 = nil;
            do
                local l_v5_0 = v5;
                l_v5_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 29 ]]
                    -- upvalues: v2 (ref), l_quests_0 (copy), v3 (ref), l_v5_0 (ref), l_ProximityPrompt_0 (copy)
                    v2 = http:JSONDecode(l_quests_0.Value);
                    v3 = v2[parentQid];
                    if v3 and v3[1] == 1 then
                        l_v5_0:Disconnect();
                        l_ProximityPrompt_0.Enabled = true;
                    end;
                end);
            end;
        elseif not v0 or v0[1] == 1 or v0[2] ~= -1 then
            l_ProximityPrompt_0.Enabled = true;
        end;
    end, 
    Steps = {
        {
            npc = NPC, 
            data = "Interaction,bat,Find the Evil Snowman,1", 
            reward = "points,250", 
            dialogue = {
                start = {
                    {
                        "Stop right there, citizen! Have you seen my sword? Some gremlin stole it and I need it back! It is part of my attire."
                    }, 
                    {
                        "Oh, you're looking for a Gingerbread Man's arm? I found it unattended a while back. I stored it in my home for my dinner."
                    }, 
                    {
                        "Oh dear, well if he was more careful with it, he would still have it! Hmm, how about this... You scratch my back I scratch yours."
                    }, 
                    {
                        "Find my Ice Sword for me, and I'll tell you where to find that tasty gingerbread snack! Is it a deal?"
                    }, 
                    {
                        "Very good! I believe a certain snowman stole my sword, he's a mischievous one... Find the Evil Snowman, and I bet you'll have a lead!"
                    }
                }, 
                mid = {
                    {
                        "Find the Evil Snowman, and I bet you'll have a lead to my sword!"
                    }
                }, 
                finish = {
                    {
                        "Have you found my sword?!"
                    }
                }
            }, 
            hint = "Find Evil Snowman in the Lobby"
        }, 
        {
            npc = NPC, 
            data = "Interaction,bat,Find the Frost Guard's Sword,1", 
            reward = "item,Hanukiah", 
            dialogue = {
                start = {
                    {
                        "That Evil Snowman, always knows how to pull your leg. Alright, at least we know where it is."
                    }, 
                    {
                        "Go and play Versus or Team minigames until you find it!"
                    }
                }, 
                mid = {
                    {
                        "Go and play Versus or Team minigames until you find my sword!"
                    }
                }, 
                finish = {
                    {
                        "There it is! I thank you, citizen! You can find the gingerbread arm in my home, the Glacial Caves."
                    }, 
                    {
                        "You can open a portal by playing certain minigames, tell this to the Gingerbread Man. Also, take this."
                    }
                }
            }, 
            hint = "Find the Ice Sword in Versus or Team minigames", 
            trigger = function(v7, _) --[[ Line: 83 ]] --[[ Name: trigger ]]
                local v9 = lobbyQuestStuff.NPCs:WaitForChild(NPC);
                v9:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                if not v7 then

                end;
                task.spawn(function() --[[ Line: 94 ]]
                    -- upvalues: v9 (copy)
                    v9:WaitForChild("Handle").Transparency = 0;
                end);
            end, 
            triggerServerEnd = function(v10, v11, v12) --[[ Line: 98 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v11[3]);
                if v12 then
                    local l_Misc_0 = v10:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v16 = http:JSONDecode(l_quests_1.Value);
                            local v17 = v16[parentQid];
                            if v17 and v17[1] == 1 and v17[2] > -1 and v17[2] < 1 then
                                v17[2] = v17[2] + 1;
                                l_quests_1.Value = http:JSONEncode(v16);
                                return;
                            end;
                        end;
                    end;
                else
                    task.delay(1, function() --[[ Line: 114 ]]
                        -- upvalues: v10 (copy)
                        local l_Misc_1 = v10:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v20 = http:JSONDecode(l_quests_2.Value);
                                local v21 = v20[parentQid];
                                if v21 and v21[1] == 1 and v21[2] > -1 and v21[2] < 1 then
                                    v21[2] = v21[2] + 1;
                                    l_quests_2.Value = http:JSONEncode(v20);
                                end;
                            end;
                        end;
                    end);
                end;
            end
        }
    }
};