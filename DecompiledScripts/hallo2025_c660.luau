http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
mrandom = math.random;
parentQid = "hallo2025";
return {
    Title = "The Spider", 
    QuestRequirement = {
        parentQid, 
        4
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 20 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild("Count Tenance"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 2 then
            local v5 = nil;
            do
                local l_v5_0 = v5;
                l_v5_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 30 ]]
                    -- upvalues: v2 (ref), l_quests_0 (copy), v3 (ref), l_v5_0 (ref), l_ProximityPrompt_0 (copy)
                    v2 = http:JSONDecode(l_quests_0.Value);
                    v3 = v2[parentQid];
                    if v3 and v3[1] == 4 then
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
            npc = "Count Tenance", 
            data = "ItemChecklist,eggs,Find 3 spider eggs,3", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    {
                        "BLEH! Your face, it burns me! Ah, but wait... Maybe your visage can assist mine..."
                    }, 
                    {
                        "You are in search of candy, correct? I can help there, but it will not be easy... Or safe."
                    }, 
                    {
                        "There is a big spider haunting these grounds. It likes to eat...the people with their facades...who have the candies."
                    }, 
                    {
                        "Thus, she has indirectly become a hoarder of such treats. So you can face her yourself, and retrieve said delectables."
                    }, 
                    {
                        "But first, I need to be sure your appearance and handle it. There are several spider nests located in this area."
                    }, 
                    {
                        "Find for me 3 regular eggs in the lobby... If you can handle that, then you can face the spider queen."
                    }
                }, 
                mid = {
                    {
                        "Find for me 3 regular eggs in the lobby... If you can handle that, then you can face the spider queen."
                    }
                }, 
                finish = {
                    {
                        "Very good."
                    }
                }
            }, 
            hint = "Find 3 spider eggs in the Lobby", 
            triggerServerEnd = function(_, _, v9) --[[ Line: 66 ]] --[[ Name: triggerServerEnd ]]
                if v9 then
                    return;
                else
                    return;
                end;
            end, 
            trigger = function(_, _) --[[ Line: 73 ]] --[[ Name: trigger ]]

            end, 
            serverTriggerStart = function(v12, v13) --[[ Line: 76 ]] --[[ Name: serverTriggerStart ]]
                local l_eggLocs_0 = lobbyQuestStuff.Objects.eggLocs;
                local v15 = http:JSONDecode(v13[3]);
                if v13[1] == 1 and v13[2] > -1 and v13[2] < 3 then
                    for v16, v17 in ipairs(v15) do
                        if not v17.Completed then
                            game.ServerStorage.SpawnItem:Fire(v12.Name, "Spider Egg" .. v16, "checklist", "small", {
                                position = l_eggLocs_0["l" .. v16].Position, 
                                endpos = l_eggLocs_0["l" .. v16].Position, 
                                attachment = nil, 
                                requirements = {
                                    qid = script.Name, 
                                    step = 1, 
                                    max = 3, 
                                    iid = v16
                                }
                            });
                        end;
                    end;
                end;
            end
        }, 
        {
            npc = "Count Tenance", 
            data = "WinMinigame,Monster Melee,1", 
            reward = "points,500", 
            dialogue = {
                start = {
                    "You are now ready to face Venarak, the great spider beneath the earth.", 
                    "Use the choice I gave you to summon her; Monster Melee. Open the 'Choose minigame' interface, you'll find the minigame there.", 
                    "If you fail, keep playing minigames until you find a spider egg to summon her again."
                }, 
                mid = {
                    "Use the choice I gave you to summon her; Monster Melee. Open the 'Choose minigame' interface, you'll find the minigame there.", 
                    "If you fail, keep playing minigames until you find a spider egg to summon her again."
                }, 
                finish = {
                    "You carry a mask of bravery, master minigamer! A special reward, I have for you!"
                }
            }, 
            hint = "Win Monster Melee", 
            trigger = function(v18, _) --[[ Line: 107 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.NPCs:WaitForChild("Count Tenance"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                if v18 then
                    return;
                else
                    return;
                end;
            end, 
            triggerServerEnd = function(v20, v21, v22) --[[ Line: 123 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v21[3]);
                if v22 then
                    local l_Misc_0 = v20:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v26 = http:JSONDecode(l_quests_1.Value);
                            local v27 = v26[parentQid];
                            if v27 and v27[1] == 4 and v27[2] > -1 and v27[2] < 3 then
                                local v28 = http:JSONDecode(v27[3]);
                                if not v28[3].Completed then
                                    v28[3].Completed = true;
                                    v27[3] = http:JSONEncode(v28);
                                    v27[2] = v27[2] + 1;
                                    l_quests_1.Value = http:JSONEncode(v26);
                                    return;
                                end;
                            end;
                        end;
                    end;
                else
                    task.delay(1, function() --[[ Line: 144 ]]
                        -- upvalues: v20 (copy)
                        local l_Misc_1 = v20:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v31 = http:JSONDecode(l_quests_2.Value);
                                local v32 = v31[parentQid];
                                if v32 and v32[1] == 4 and v32[2] > -1 and v32[2] < 3 then
                                    local v33 = http:JSONDecode(v32[3]);
                                    if not v33[3].Completed then
                                        v33[3].Completed = true;
                                        v32[3] = http:JSONEncode(v33);
                                        v32[2] = v32[2] + 1;
                                        l_quests_2.Value = http:JSONEncode(v31);
                                    end;
                                end;
                            end;
                        end;
                    end);
                end;
            end
        }
    }
};