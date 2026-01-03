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
    Title = "Dane's Favour", 
    QuestRequirement = {
        parentQid, 
        2
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 34 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_Dane_0 = lobbyQuestStuff.NPCs:WaitForChild("Dane");
        local l_ProximityPrompt_0 = l_Dane_0:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 2 then
            local v6 = nil;
            do
                local l_v6_0 = v6;
                l_v6_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 44 ]]
                    -- upvalues: v2 (ref), l_quests_0 (copy), v3 (ref), l_v6_0 (ref), l_ProximityPrompt_0 (copy), l_Dane_0 (copy)
                    v2 = http:JSONDecode(l_quests_0.Value);
                    v3 = v2[parentQid];
                    if v3 and v3[1] == 2 then
                        l_v6_0:Disconnect();
                        l_ProximityPrompt_0.Enabled = true;
                        l_Dane_0.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8) * CFrame.Angles(0, 0, 1.3089969389957472);
                    end;
                end);
            end;
        elseif not v0 or v0[2] ~= -1 then
            l_ProximityPrompt_0.Enabled = true;
            l_Dane_0.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8) * CFrame.Angles(0, 0, 1.3089969389957472);
        end;
    end, 
    Steps = {
        {
            npc = "Dane", 
            data = "Interaction,eggCrystal,Break 3 crystal eggs in minigames,3", 
            reward = "item,Easter Aura", 
            dialogue = {
                start = {
                    {
                        "G'day mate, what can I do for ya?"
                    }, 
                    {
                        "Oh you wantin' this egg? Nah mate, finder's keepers. Unless...yous willin' to do me a favour?"
                    }, 
                    {
                        "You seen any Red Opals yet? You'll find 'em while playing minigames sometimes, stuck inside a crystal egg."
                    }, 
                    {
                        "You'll need an Egg Hammer to break 'em free. You can get one by collecting at least 30 toys while playing Collection Contention."
                    }
                }, 
                mid = {
                    {
                        "Remember mate, you'll need the Egg Hammer. You can get one by collecting at least 30 toys in the minigame Collection Contention."
                    }
                }, 
                mid2 = {
                    {
                        "Remember mate, use your Egg Hammer to smash the crystal eggs that spawn in minigames."
                    }
                }, 
                finish = {
                    {
                        "Well done, mate! Alrighty, here ya go!"
                    }
                }
            }, 
            hint = "Use the Egg Hammer to break open 3 crystal eggs in minigames. Get the Egg Hammer by collecting 30 toys in the minigame Collection Contention", 
            triggerServerEnd = function(v8, _, v10) --[[ Line: 81 ]] --[[ Name: triggerServerEnd ]]
                if v10 then
                    return;
                else
                    local l_quests_1 = v8.Misc.quests;
                    local v12 = http:JSONDecode(l_quests_1.Value)[parentQid];
                    local v13 = http:JSONDecode(v12[3]);
                    if v12[1] == 2 and v12[2] ~= -1 and v12[2] < 30 and not v13.e28 then
                        local l_questEggs_0 = lobbyQuestStuff.Objects.questEggs;
                        game.ServerStorage.SpawnItem:Fire(v8.Name, "e28", "EGG", "EGGPUZZLE", {
                            set = 3, 
                            position = l_questEggs_0.e28.Position, 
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
            trigger = function(_, _) --[[ Line: 97 ]] --[[ Name: trigger ]]
                local l_Dane_1 = lobbyQuestStuff.NPCs:WaitForChild("Dane");
                l_Dane_1:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                l_Dane_1.Torso["Right Shoulder"].C0 = CFrame.new(1, 0.5, 0, -4.37113883E-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883E-8);
            end, 
            alternativeMidCondition = function(v18) --[[ Line: 105 ]] --[[ Name: alternativeMidCondition ]]
                return inventory.get(v18, "Egg Hammer");
            end
        }
    }
};