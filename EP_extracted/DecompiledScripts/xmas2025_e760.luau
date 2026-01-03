http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
debris = game:GetService("Debris");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
NPC = "Santa Claus";
parentQid = "xmas2025_d";
qid2 = "xmas2025_a";
return {
    Title = NPC .. "' Favour", 
    QuestRequirement = {
        parentQid, 
        1
    }, 
    LevelRequirement = 0, 
    StartingFunc = function(v0) --[[ Line: 20 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild(NPC):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 1 then
            local v5 = nil;
            do
                local l_v5_0 = v5;
                l_v5_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 30 ]]
                    -- upvalues: v2 (ref), l_quests_0 (copy), v3 (ref), l_v5_0 (ref), l_ProximityPrompt_0 (copy)
                    v2 = http:JSONDecode(l_quests_0.Value);
                    v3 = v2[parentQid];
                    if v3 and v3[1] == 1 then
                        l_v5_0:Disconnect();
                        l_ProximityPrompt_0.Enabled = true;
                    end;
                end);
            end;
        elseif not v0 or v0[1] == 1 and v0[2] ~= -1 then
            l_ProximityPrompt_0.Enabled = true;
        end;
    end, 
    Steps = {
        {
            npc = NPC, 
            data = "Interaction,bat,Find the stolen Toy Sack,1", 
            reward = "item,Wood Cabin Snowglobe", 
            dialogue = {
                start = {
                    {
                        "Greetings, young one! What can I do for you?"
                    }, 
                    {
                        "Bah, that Evil Snowman! He's nothing but trouble! Do you know the reason I'm here, little one?"
                    }, 
                    {
                        "That fiend thought it'd be funny to lock away the key to the Gift Workshop into the many minigames in this area!"
                    }, 
                    {
                        "My magic sack of presents is in there! Without it, I won't be able to deliver presents to all the children of the world!"
                    }, 
                    {
                        "That snowman has pulled many pranks, but this time he's gone too far! I will not let him back into the North Pole!"
                    }, 
                    {
                        "Ah, I see your plight. Without that Pardon Letter, you cannot help these other citizens in need. Very well, I will write the letter."
                    }, 
                    {
                        "In the meantime, how about you help me find my magic sack of presents? I cannot leave here without it!"
                    }, 
                    {
                        "He's hidden the portal key in certain minigames, Survival and Controller minigames, last I heard."
                    }
                }, 
                mid = {
                    {
                        "Find my magic sack of presents in the Gift Workshop. You can open a portal to there by winning Survival and Controller minigames."
                    }
                }, 
                finish = {
                    {
                        "You've recovered it! You've done a great thing, young one! Christmas is saved! Here, I've written the Pardon Letter."
                    }
                }
            }, 
            hint = "Win a Survival or Controller minigame to enter the Gift Workshop and find the stolen Toy Sack.", 
            trigger = function(v7, _) --[[ Line: 68 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.NPCs:WaitForChild(NPC):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                if not v7 then

                end;
                task.spawn(function() --[[ Line: 79 ]]
                    lobbyQuestStuff:WaitForChild("Sets"):WaitForChild("SleighModel"):WaitForChild("Handle").Transparency = 0;
                end);
            end, 
            serverTriggerStart = function(v9, _, _) --[[ Line: 83 ]] --[[ Name: serverTriggerStart ]]
                local v12 = require(game.ReplicatedStorage.MinigameCategories);
                local v13 = nil;
                local v14 = nil;
                v13 = v9.leaderstats.Wins:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 87 ]]
                    -- upvalues: v9 (copy), v12 (copy)
                    local v15 = http:JSONDecode(v9.Misc.quests.Value);
                    if v15[script.Name] and (v15[script.Name][2] == 0 or v15[qid2][1] == 2) then
                        local v16 = string.lower(v12.getCategory());
                        if v16 == "other" or v16 == "controller" then
                            storageQuestStuff.QuestList.xmas2025.stuff.spawnPortal:Fire(v9, "create", v16);
                        end;
                    end;
                end);
                v14 = v9.AncestryChanged:Connect(function(_, v18) --[[ Line: 98 ]]
                    -- upvalues: v13 (ref), v14 (ref)
                    if not v18 then
                        v13:Disconnect();
                        v13 = nil;
                        v14:Disconnect();
                        v14 = nil;
                    end;
                end);
            end, 
            triggerServerEnd = function(v19, v20, v21) --[[ Line: 107 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v20[3]);
                if v21 then
                    local l_Misc_0 = v19:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v25 = http:JSONDecode(l_quests_1.Value);
                            local v26 = v25[parentQid];
                            if v26 and v26[1] == 1 and v26[2] > -1 and v26[2] < 1 then
                                v26[2] = v26[2] + 1;
                                l_quests_1.Value = http:JSONEncode(v25);
                                return;
                            end;
                        end;
                    end;
                else
                    task.delay(1, function() --[[ Line: 123 ]]
                        -- upvalues: v19 (copy)
                        local l_Misc_1 = v19:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v29 = http:JSONDecode(l_quests_2.Value);
                                local v30 = v29[parentQid];
                                if v30 and v30[1] == 1 and v30[2] > -1 and v30[2] < 1 then
                                    v30[2] = v30[2] + 1;
                                    l_quests_2.Value = http:JSONEncode(v29);
                                end;
                            end;
                        end;
                    end);
                end;
            end
        }
    }
};