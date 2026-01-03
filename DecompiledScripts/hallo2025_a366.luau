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
    Title = "The Souls", 
    QuestRequirement = {
        parentQid, 
        4
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 20 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild("The Werewolf"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 3 then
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
            npc = "The Werewolf", 
            data = "BuyItem,Soul Lantern,1", 
            reward = "points,100", 
            dialogue = {
                start = {
                    {
                        "'Allo, guv! I 'ear yor lookin' for some Candy... I can 'elp yer wiv that."
                    }, 
                    {
                        "'ave yer seen them ghosts flyin' 'round? They're 'oldin' some. This lantern can banish them, right, and recover the bleedin' candies."
                    }, 
                    {
                        "Buy yorself a Soul Lantern from the chuffin' shop and the candies are yors..."
                    }
                }, 
                mid = {
                    {
                        "Failure of translation? Buy a Soul Lantern from the shop. Then you can use it to extract candies from wandering ghosts."
                    }
                }, 
                finish = {
                    {
                        "Cor blimey, that were fast!"
                    }
                }
            }, 
            hint = "Buy a Soul Lantern from the shop", 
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
            npc = "The Werewolf", 
            data = "Interaction,soul,Extract Candies from 5 ghosts,5", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    "Wiv that Soul Lantern in yor 'and, walk up ter the ghosts and send them back ter the afterlife! Honest, guv!", 
                    "Yor'll be rewarded wiv them candies yor lookin' for, savvy?", 
                    "Extract 5 souls, and I may 'ave sumfink extra for yer!"
                }, 
                mid = {
                    "Extract 5 souls, and I may 'ave sumfink extra for yer!"
                }, 
                finish = {
                    "Fun, wasn't it, eh?"
                }
            }, 
            hint = "Use the Soul Lantern to extract Candies from 5 ghosts", 
            trigger = function(v12, _) --[[ Line: 91 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.NPCs:WaitForChild("The Werewolf"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                if v12 then
                    return;
                else
                    return;
                end;
            end, 
            triggerServerEnd = function(v14, v15, v16) --[[ Line: 107 ]] --[[ Name: triggerServerEnd ]]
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
                                if not v22[1].Completed then
                                    v22[1].Completed = true;
                                    v21[3] = http:JSONEncode(v22);
                                    v21[2] = v21[2] + 1;
                                    l_quests_1.Value = http:JSONEncode(v20);
                                    return;
                                end;
                            end;
                        end;
                    end;
                else
                    task.delay(1, function() --[[ Line: 128 ]]
                        -- upvalues: v14 (copy)
                        local l_Misc_1 = v14:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v25 = http:JSONDecode(l_quests_2.Value);
                                local v26 = v25[parentQid];
                                if v26 and v26[1] == 4 and v26[2] > -1 and v26[2] < 3 then
                                    local v27 = http:JSONDecode(v26[3]);
                                    if not v27[1].Completed then
                                        v27[1].Completed = true;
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
            serverTriggerStart = function(v28, _, v30) --[[ Line: 150 ]] --[[ Name: serverTriggerStart ]]
                if not v30 then
                    pcall(function() --[[ Line: 152 ]]
                        -- upvalues: v28 (copy)
                        local v31 = require(game.ReplicatedStorage.Inventory);
                        if not v31.getgearequipped(v28, "Soul Lantern") then
                            v31.setgearequipped(v28, "Soul Lantern", true);
                            local l_Character_0 = v28.Character;
                            if l_Character_0 then
                                local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
                                if l_Humanoid_0 then
                                    l_Humanoid_0:UnequipTools();
                                    game.ServerStorage.Gears["Soul Lantern"]:clone().Parent = l_Character_0;
                                    return;
                                else
                                    game.ServerStorage.Gears["Soul Lantern"]:clone().Parent = v28.Backpack;
                                    return;
                                end;
                            else
                                game.ServerStorage.Gears["Soul Lantern"]:clone().Parent = v28.Backpack;
                                return;
                            end;
                        else
                            local l_Character_1 = v28.Character;
                            if l_Character_1 then
                                local l_Humanoid_1 = l_Character_1:FindFirstChild("Humanoid");
                                if l_Humanoid_1 then
                                    local l_FirstChild_0 = v28.Backpack:FindFirstChild("Soul Lantern");
                                    if l_FirstChild_0 then
                                        l_Humanoid_1:UnequipTools();
                                        l_FirstChild_0.Parent = l_Character_1;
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