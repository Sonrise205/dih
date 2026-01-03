http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
parentQid = "easter2025_main";
return {
    Title = "Barney's Favour", 
    QuestRequirement = {
        "easter2025_main", 
        2
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 34 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_Barnabus_0 = lobbyQuestStuff.NPCs:WaitForChild("Barnabus");
        local l_ProximityPrompt_0 = l_Barnabus_0:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 2 then
            local v6 = nil;
            do
                local l_v6_0 = v6;
                l_v6_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 44 ]]
                    -- upvalues: v2 (ref), l_quests_0 (copy), v3 (ref), l_v6_0 (ref), l_ProximityPrompt_0 (copy), l_Barnabus_0 (copy)
                    v2 = http:JSONDecode(l_quests_0.Value);
                    v3 = v2[parentQid];
                    if v3 and v3[1] == 2 then
                        l_v6_0:Disconnect();
                        l_ProximityPrompt_0.Enabled = true;
                        l_Barnabus_0.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8) * CFrame.Angles(0, 0, 1.3089969389957472);
                    end;
                end);
            end;
        elseif not v0 or v0[2] ~= -1 then
            l_ProximityPrompt_0.Enabled = true;
            l_Barnabus_0.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8) * CFrame.Angles(0, 0, 1.3089969389957472);
        end;
    end, 
    Steps = {
        {
            npc = "Barnabus", 
            data = "WinAnyMinigame,10", 
            reward = "item,Chick Magnet", 
            dialogue = {
                start = {
                    {
                        "Oh hi, seems like even here I can never get any peace and quiet... Let me guess, you want this egg I found?"
                    }, 
                    {
                        "I will only give it to you if I think you're worthy of it. Go out and win 10 minigames, and I'll relinquish my egg to you."
                    }
                }, 
                mid = {
                    {
                        "You are not yet worthy. Win 10 minigames and I will give this egg to you."
                    }
                }, 
                finish = {
                    {
                        "Ah, well done! You are indeed an acomplished minigamer! Here's the egg."
                    }
                }
            }, 
            hint = "Win 10 Minigames", 
            triggerServerEnd = function(v8, _, v10) --[[ Line: 76 ]] --[[ Name: triggerServerEnd ]]
                if v10 then
                    return;
                else
                    local l_quests_1 = v8.Misc.quests;
                    local v12 = http:JSONDecode(l_quests_1.Value)[parentQid];
                    local v13 = http:JSONDecode(v12[3]);
                    if v12[1] == 2 and v12[2] ~= -1 and v12[2] < 30 and not v13.e30 then
                        local l_questEggs_0 = lobbyQuestStuff.Objects.questEggs;
                        game.ServerStorage.SpawnItem:Fire(v8.Name, "e30", "EGG", "EGGPUZZLE", {
                            set = 3, 
                            position = l_questEggs_0.e30.Position, 
                            attachment = nil, 
                            requirements = {
                                qid = parentQid, 
                                step = 2, 
                                max = 30
                            }
                        });
                    end;
                    return;
                end;
            end, 
            trigger = function(_, _) --[[ Line: 92 ]] --[[ Name: trigger ]]
                local l_Barnabus_1 = lobbyQuestStuff.NPCs:WaitForChild("Barnabus");
                l_Barnabus_1:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                l_Barnabus_1.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8);
            end, 
            alternativeMidCondition = function(v18) --[[ Line: 100 ]] --[[ Name: alternativeMidCondition ]]
                return inventory.get(v18, "Egg Hammer");
            end
        }
    }
};