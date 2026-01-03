http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
debris = game:GetService("Debris");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
NPC = "Gingerbread Man";
parentQid = "xmas2025_a";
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
            data = "Interaction,bat,Find the Frost Guard in the Lobby,1", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    {
                        "Take a picture, it'll last longer. Yes, I can see that my arm is missing! Are you gonna help me find it?!"
                    }, 
                    {
                        "Oh, you want these baubles, huh? Well, unless you can find my arm for me, I'll need them to buy myself a new arm."
                    }, 
                    {
                        "Baubles are our currency, dontya know? Can't use anything else. I just need 3 more and I can buy a new arm."
                    }, 
                    {
                        "Look, find me my arm and I'll give you these baubles. Otherwise, buzz off!"
                    }, 
                    {
                        "I think the Frost Guard knows where it is. I bet he's the one who took it in the first place! He thinks he's so funny!"
                    }
                }, 
                mid = {
                    {
                        "Find my arm, and I'll give you these baubles. I think the Frost Guard knows where it is, he's in the Lobby somewhere."
                    }
                }, 
                finish = {
                    {
                        "Have you found my arm yet?"
                    }
                }
            }, 
            hint = "Find the Gingerbread Man's arm from the Frost Guard in the Lobby"
        }, 
        {
            npc = NPC, 
            data = "Interaction,bat,Find the Gingerbread Man's Arm,1", 
            reward = "item,Meowy Christmas", 
            dialogue = {
                start = {
                    {
                        "Of course he put it there... What an unpleasant man, I'll have to get back at him one day..."
                    }, 
                    {
                        "I bet you can enter his domain by opening a portal by winning certain minigames."
                    }, 
                    {
                        "Try playing and winning Racing and Luck minigames, and a portal should open in the lobby for you to enter."
                    }
                }, 
                mid = {
                    {
                        "Try playing and winning Racing and Luck minigames, and a portal should open in the lobby for you to enter."
                    }
                }, 
                finish = {
                    {
                        "My arm! You found it! And it's intact too! Wonderful! Alright, you can have these baubles then. Take this as well, for your troubles."
                    }
                }
            }, 
            hint = "Win a Racing or Luck minigame to enter the Glacial Cave and find the Gingerbread Man's Arm.", 
            trigger = function(v7, _) --[[ Line: 83 ]] --[[ Name: trigger ]]
                local v9 = lobbyQuestStuff.NPCs:WaitForChild(NPC);
                v9:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                if not v7 then

                end;
                task.spawn(function() --[[ Line: 94 ]]
                    -- upvalues: v9 (copy)
                    v9:WaitForChild("Right Arm").Transparency = 0;
                end);
            end, 
            serverTriggerStart = function(v10, _, _) --[[ Line: 98 ]] --[[ Name: serverTriggerStart ]]
                local v13 = require(game.ReplicatedStorage.MinigameCategories);
                local v14 = nil;
                local v15 = nil;
                v14 = v10.leaderstats.Wins:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 102 ]]
                    -- upvalues: v10 (copy), v13 (copy)
                    local v16 = http:JSONDecode(v10.Misc.quests.Value);
                    if v16[script.Name] and (v16[script.Name][2] == 0 or v16[parentQid][1] == 2) then
                        local v17 = string.lower(v13.getCategory());
                        if v17 == "racing" or v17 == "luck" then
                            storageQuestStuff.QuestList.xmas2025.stuff.spawnPortal:Fire(v10, "create", v17);
                        end;
                    end;
                end);
                v15 = v10.AncestryChanged:Connect(function(_, v19) --[[ Line: 113 ]]
                    -- upvalues: v14 (ref), v15 (ref)
                    if not v19 then
                        v14:Disconnect();
                        v14 = nil;
                        v15:Disconnect();
                        v15 = nil;
                    end;
                end);
            end, 
            triggerServerEnd = function(v20, v21, v22) --[[ Line: 122 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v21[3]);
                if v22 then
                    local l_Misc_0 = v20:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v26 = http:JSONDecode(l_quests_1.Value);
                            local v27 = v26[parentQid];
                            if v27 and v27[1] == 1 and v27[2] > -1 and v27[2] < 1 then
                                v27[2] = v27[2] + 1;
                                l_quests_1.Value = http:JSONEncode(v26);
                                return;
                            end;
                        end;
                    end;
                else
                    task.delay(1, function() --[[ Line: 138 ]]
                        -- upvalues: v20 (copy)
                        local l_Misc_1 = v20:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v30 = http:JSONDecode(l_quests_2.Value);
                                local v31 = v30[parentQid];
                                if v31 and v31[1] == 1 and v31[2] > -1 and v31[2] < 1 then
                                    v31[2] = v31[2] + 1;
                                    l_quests_2.Value = http:JSONEncode(v30);
                                end;
                            end;
                        end;
                    end);
                end;
            end
        }
    }
};