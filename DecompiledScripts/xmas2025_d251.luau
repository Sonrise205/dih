http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
debris = game:GetService("Debris");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
NPC = "Evil Snowman";
parentQid = "xmas2025_c";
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
        elseif not v0 or v0[1] == 1 and v0[2] ~= -1 then
            l_ProximityPrompt_0.Enabled = true;
        end;
    end, 
    Steps = {
        {
            npc = NPC, 
            data = "Interaction,bat,Obtain a Pardon Letter from Santa,1", 
            reward = "item,Festive Dog", 
            dialogue = {
                start = {
                    {
                        "Hey, how you doin'? Looking for somethin'?"
                    }, 
                    {
                        "Ice Sword? Don't know about nothin' about no sword... Unless..."
                    }, 
                    {
                        "You look like a practical individual, hows about you help me out? Might jog my memory."
                    }, 
                    {
                        "Santa Claus has banned me from the North Pole. Completely unjustified, of course! I've done nothin' wrong!"
                    }, 
                    {
                        "Go find the jolly fella and get a Pardon Letter from him. If you do, I might remember the location of that sword..."
                    }
                }, 
                mid = {
                    {
                        "Go find Santa Claus and get a Pardon Letter from him. If you do, I might remember the location of that sword..."
                    }
                }, 
                finish = {
                    {
                        "Ah, excellent! You done good, friend! Alright, you can find your coveted sword in particular minigames."
                    }, 
                    {
                        "Last I saw, it can be found in Versus and Team minigames, see?"
                    }
                }
            }, 
            hint = "Find Santa Claus in the Lobby and get a Pardon Letter from him", 
            trigger = function(v7, _) --[[ Line: 65 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.NPCs:WaitForChild(NPC):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                if v7 then
                    return;
                else
                    return;
                end;
            end, 
            triggerServerEnd = function(v9, v10, v11) --[[ Line: 77 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v10[3]);
                if v11 then
                    local l_Misc_0 = v9:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v15 = http:JSONDecode(l_quests_1.Value);
                            local v16 = v15[parentQid];
                            if v16 and v16[1] == 1 and v16[2] > -1 and v16[2] < 1 then
                                v16[2] = v16[2] + 1;
                                l_quests_1.Value = http:JSONEncode(v15);
                                return;
                            end;
                        end;
                    end;
                else
                    task.delay(1, function() --[[ Line: 93 ]]
                        -- upvalues: v9 (copy)
                        local l_Misc_1 = v9:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v19 = http:JSONDecode(l_quests_2.Value);
                                local v20 = v19[parentQid];
                                if v20 and v20[1] == 1 and v20[2] > -1 and v20[2] < 1 then
                                    v20[2] = v20[2] + 1;
                                    l_quests_2.Value = http:JSONEncode(v19);
                                end;
                            end;
                        end;
                    end);
                end;
            end
        }
    }
};