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
    Title = "Neira's Favour", 
    QuestRequirement = {
        "easter2025_main", 
        2
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 34 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_Neira_0 = lobbyQuestStuff.NPCs:WaitForChild("Neira");
        local l_ProximityPrompt_0 = l_Neira_0:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 2 then
            local v6 = nil;
            do
                local l_v6_0 = v6;
                l_v6_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 44 ]]
                    -- upvalues: v2 (ref), l_quests_0 (copy), v3 (ref), l_v6_0 (ref), l_ProximityPrompt_0 (copy), l_Neira_0 (copy)
                    v2 = http:JSONDecode(l_quests_0.Value);
                    v3 = v2[parentQid];
                    if v3 and v3[1] == 2 then
                        l_v6_0:Disconnect();
                        l_ProximityPrompt_0.Enabled = true;
                        l_Neira_0.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8) * CFrame.Angles(0, 0, 1.3089969389957472);
                    end;
                end);
            end;
        elseif not v0 or v0[2] ~= -1 then
            l_ProximityPrompt_0.Enabled = true;
            l_Neira_0.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8) * CFrame.Angles(0, 0, 1.3089969389957472);
        end;
    end, 
    Steps = {
        {
            npc = "Neira", 
            data = "Interaction,goblin,Bash 5 Goblins in the Lobby,5", 
            reward = "item,Chick Horde", 
            dialogue = {
                start = {
                    {
                        "Greetings esteemed minigamer, I see you spotted my fancy egg! You want it?"
                    }, 
                    {
                        "Do something for me, and I'll gladly hand it over. Have you seen those nasty Goblins running around the Lobby?"
                    }, 
                    {
                        "They like Opals, and like teasing us with their possession. They're quite annoying, but you could deal with them!"
                    }, 
                    {
                        "You'll need an Egg Hammer to set them straight! You can get one by collecting 30 toys in the minigame Collection Contention."
                    }, 
                    {
                        "Sort out 5 Goblins for me and I'll give you this egg."
                    }
                }, 
                mid = {
                    {
                        "Remember, you'll need an Egg Hammer to get those Goblins! You can win one by collecting 30 toys in the minigame Collection Contention"
                    }
                }, 
                mid2 = {
                    {
                        "Remember, use your Egg Hammer to ba-uh.. I mean, take care of those pesky Goblins!"
                    }
                }, 
                finish = {
                    {
                        "Ah, thank you very much friend! The Lobby is peaceful once again!"
                    }
                }
            }, 
            hint = "Bash 5 Goblins in the Lobby with the Egg Hammer. Get the Egg Hammer by collecting 30 toys in the minigame Collection Contention", 
            triggerServerEnd = function(v8, _, v10) --[[ Line: 82 ]] --[[ Name: triggerServerEnd ]]
                if v10 then
                    return;
                else
                    local l_quests_1 = v8.Misc.quests;
                    local v12 = http:JSONDecode(l_quests_1.Value)[parentQid];
                    local v13 = http:JSONDecode(v12[3]);
                    if v12[1] == 2 and v12[2] ~= -1 and v12[2] < 30 and not v13.e29 then
                        local l_questEggs_0 = lobbyQuestStuff.Objects.questEggs;
                        game.ServerStorage.SpawnItem:Fire(v8.Name, "e29", "EGG", "EGGPUZZLE", {
                            set = 3, 
                            position = l_questEggs_0.e29.Position, 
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
            trigger = function(_, _) --[[ Line: 98 ]] --[[ Name: trigger ]]
                local l_Neira_1 = lobbyQuestStuff.NPCs:WaitForChild("Neira");
                l_Neira_1:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                l_Neira_1.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8);
            end, 
            alternativeMidCondition = function(v18) --[[ Line: 106 ]] --[[ Name: alternativeMidCondition ]]
                return inventory.get(v18, "Egg Hammer");
            end
        }
    }
};