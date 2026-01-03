http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
debris = game:GetService("Debris");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
NPC = "Crazed Elf";
parentQid = "xmas2025";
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
            data = "Interaction,bat,Find the Gingerbread Man,1", 
            reward = "points,500", 
            dialogue = {
                start = {
                    {
                        "HEHEHEHEHEHEH! BAUBLES GONE! WE DON'TS LIKES IT! SOMEONES TAKES THEM! HIDES THEM FROM US!"
                    }, 
                    {
                        "YOU WANTS THIS BAT?! HEHEHEH! IT'S MINE! WE MUST HAVE SOMETHING TO DECORATE THE TREE! TREE IS NOTHING WITHOUT DECORATIONS!"
                    }, 
                    {
                        "YOU REALLY WANTS IT? FIND US OUR BAUBLES! OUR TREE DECORATIONS! SANTA WILL NOT BE PLEASED IF WE DON'TS HAVE DECORATIONS FOR TREE!"
                    }, 
                    {
                        "WE THINKS THE MAN OF GINGER HAS THEM! FINDS HIM! THE THIEF OF BISCUIT! GET OUR BAUBLES, YES?!"
                    }
                }, 
                mid = {
                    {
                        "FINDS THE THIEF OF BISCUIT! GET OUR BAUBLES, YES?!"
                    }
                }, 
                finish = {
                    {
                        "YOU FOUND SOME OF OUR BAUBLES! HOORAY! BUT IS NOT ALL OF THEM! WE NEEDS THEM ALL!"
                    }
                }
            }, 
            hint = "Find the lost baubles from the Gingerbread Man."
        }, 
        {
            npc = NPC, 
            data = "Interaction,baubles,Find 25 Baubles in minigames,25", 
            reward = "item,Festive Narwhal", 
            dialogue = {
                start = {
                    {
                        "YOU MUST FIND FOR US THE LAST TWENTY FIVE BAUBLES! THEY ARE OURS! OURRRSSSSS!!"
                    }, 
                    {
                        "YOU KNOWS WHERE THEY ARE, SOMEONE HAS PLACED THEM OUT OF REACH! FRUSTRATING! HEHEHEHEH!"
                    }
                }, 
                mid = {
                    {
                        "WE CAN SEES THEM. BUT WE CANNOT REACH THEM! YOU CANS GET! YOU MUST!"
                    }
                }, 
                finish = {
                    {
                        "HEHEHEHEHEHEH!! FINALLY, OUR DECORATIONS! WE PLACE ON TREE QUICK! FROSTENWARDEN HAS YETI BAT!"
                    }, 
                    {
                        "YOUS MUST FIGHTS IT TO GET IT BACK, YES! HERE, YOU CANS HAVE THIS TOY WE MADE!"
                    }
                }
            }, 
            hint = "Find 25 baubles while playing minigames", 
            trigger = function(v7, _) --[[ Line: 82 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.NPCs:WaitForChild(NPC):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                if v7 then
                    return;
                else
                    return;
                end;
            end, 
            triggerServerEnd = function(v9, v10, v11) --[[ Line: 94 ]] --[[ Name: triggerServerEnd ]]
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
                    task.delay(1, function() --[[ Line: 110 ]]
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