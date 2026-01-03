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
    Title = "The Extractor", 
    QuestRequirement = {
        parentQid, 
        4
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 20 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild("Mr. Monster"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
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
            npc = "Mr. Monster", 
            data = "ItemMinigame,Trafigurator,100,1", 
            reward = "item,Trafigurator", 
            dialogue = {
                start = {
                    {
                        "Uuuurrrgghh... You want candy? Me can help. Call me Mr. Monster; Frankenstein is father!"
                    }, 
                    {
                        "You seen candy buckets stuck in crystal? Special weapon can break it out. It called Trafigurator."
                    }, 
                    {
                        "You can find in minigames. You play minigames and you find Trafigurator. Uuuuhhhh...."
                    }
                }, 
                mid = {
                    {
                        "Find Trafigurator in minigames..."
                    }
                }, 
                finish = {
                    {
                        "MMMmmmm... Very good propeller of ballistic energy..."
                    }
                }
            }, 
            hint = "Find the Trafigurator in minigames", 
            triggerServerEnd = function(_, _, v9) --[[ Line: 63 ]] --[[ Name: triggerServerEnd ]]
                if v9 then
                    return;
                else
                    return;
                end;
            end, 
            trigger = function(_, _) --[[ Line: 70 ]] --[[ Name: trigger ]]

            end
        }, 
        {
            npc = "Mr. Monster", 
            data = "Interaction,candylocation,Extract 3 Candy Buckets,3", 
            reward = "points,250", 
            dialogue = {
                start = {
                    "UUUUHHHHH... You have Trafigurator! Now you use to break crystals with candy bucket!", 
                    "Go now! Get candy! Break 3 crystal! MMmmmmm..."
                }, 
                mid = {
                    "Go now! Get candy! Break 3 crystal! MMmmmmm..."
                }, 
                finish = {
                    "UUURRRGGGHH... You good with energistic hand cannon! Have extra reward!"
                }
            }, 
            hint = "Extract 3 Candy Buckets", 
            trigger = function(v12, _) --[[ Line: 90 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.NPCs:WaitForChild("Mr. Monster"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                if v12 then
                    return;
                else
                    return;
                end;
            end, 
            triggerServerEnd = function(v14, v15, v16) --[[ Line: 106 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v15[3]);
                if v16 then
                    local l_Misc_0 = v14:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v20 = http:JSONDecode(l_quests_1.Value);
                            local v21 = v20[parentQid];
                            if v21 and v21[1] == 4 and v21[2] > -1 and v21[2] < 3 then
                                local v22 = http:JSONDecode(v21[3]);
                                if not v22[2].Completed then
                                    v22[2].Completed = true;
                                    v21[3] = http:JSONEncode(v22);
                                    v21[2] = v21[2] + 1;
                                    l_quests_1.Value = http:JSONEncode(v20);
                                    return;
                                end;
                            end;
                        end;
                    end;
                else
                    task.delay(1, function() --[[ Line: 127 ]]
                        -- upvalues: v14 (copy)
                        local l_Misc_1 = v14:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v25 = http:JSONDecode(l_quests_2.Value);
                                local v26 = v25[parentQid];
                                if v26 and v26[1] == 4 and v26[2] > -1 and v26[2] < 3 then
                                    local v27 = http:JSONDecode(v26[3]);
                                    if not v27[2].Completed then
                                        v27[2].Completed = true;
                                        v26[3] = http:JSONEncode(v27);
                                        v26[2] = v26[2] + 1;
                                        l_quests_2.Value = http:JSONEncode(v25);
                                    end;
                                end;
                            end;
                        end;
                    end);
                end;
            end, 
            serverTriggerStart = function(v28, _, v30) --[[ Line: 149 ]] --[[ Name: serverTriggerStart ]]
                if not v30 then
                    pcall(function() --[[ Line: 151 ]]
                        -- upvalues: v28 (copy)
                        local v31 = require(game.ReplicatedStorage.Inventory);
                        if not v31.getgearequipped(v28, "Trafigurator") then
                            v31.setgearequipped(v28, "Trafigurator", true);
                            local l_Character_0 = v28.Character;
                            if l_Character_0 then
                                local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
                                if l_Humanoid_0 then
                                    l_Humanoid_0:UnequipTools();
                                    game.ServerStorage.Gears.Trafigurator:clone().Parent = l_Character_0;
                                    return;
                                else
                                    game.ServerStorage.Gears.Trafigurator:clone().Parent = v28.Backpack;
                                    return;
                                end;
                            else
                                game.ServerStorage.Gears.Trafigurator:clone().Parent = v28.Backpack;
                                return;
                            end;
                        else
                            local l_Character_1 = v28.Character;
                            if l_Character_1 then
                                local l_Humanoid_1 = l_Character_1:FindFirstChild("Humanoid");
                                if l_Humanoid_1 then
                                    local l_Trafigurator_0 = v28.Backpack:FindFirstChild("Trafigurator");
                                    if l_Trafigurator_0 then
                                        l_Humanoid_1:UnequipTools();
                                        l_Trafigurator_0.Parent = l_Character_1;
                                    end;
                                end;
                            end;
                            return;
                        end;
                    end);
                end;
            end
        }
    }
};