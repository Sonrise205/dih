http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
npcUserId = 212550361;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
parentQid = "10y";
return {
    Title = "The Course Obstacle", 
    QuestRequirement = {
        parentQid, 
        2
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 23 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild("ShamelessShady"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 2 then
            local v5 = nil;
            do
                local l_v5_0 = v5;
                l_v5_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 33 ]]
                    -- upvalues: v2 (ref), l_quests_0 (copy), v3 (ref), l_v5_0 (ref), l_ProximityPrompt_0 (copy)
                    v2 = http:JSONDecode(l_quests_0.Value);
                    v3 = v2[parentQid];
                    if v3 and v3[1] == 2 then
                        l_v5_0:Disconnect();
                        l_ProximityPrompt_0.Enabled = true;
                    end;
                end);
            end;
        elseif not v0 or v0[2] ~= -1 then
            l_ProximityPrompt_0.Enabled = true;
        end;
    end, 
    Steps = {
        {
            npc = "ShamelessShady", 
            data = "ItemMinigameCustom,Teleport Device,1", 
            reward = "item,Epiczza", 
            dialogue = {
                start = {
                    {
                        "Oh hello, didn't expect anyone to find me down here. Party? Oh yes, that's where I was going..."
                    }, 
                    {
                        "I seem to be in a bit of a pickle, unfortunately. I seem to be stuck here with no way out. Quite frankly I don't know how I got here in the first place..."
                    }, 
                    {
                        "Who are you again? Oh right, a dinner party. Well, if I had a way out of here I would happily attend. Do you have any ideas?"
                    }, 
                    {
                        "A teleportation device? Genius! Where do I get one? Oh, you don't know? That's a problem. Who are you again?"
                    }, 
                    {
                        "Look, I think I have a party to go right about now. If you can find me a teleportation device I can leave here and join in."
                    }
                }, 
                start2 = {
                    {
                        "Woah, what is this? Am I talking to me? No, you're not the real me. I'm the real me!"
                    }, 
                    {
                        "Oh hello, didn't expect anyone to find me down here. Party? Oh yes, that's where I was going..."
                    }, 
                    {
                        "I seem to be in a bit of a pickle, unfortunately. I seem to be stuck here with no way out. Quite frankly I don't know how I got here in the first place..."
                    }, 
                    {
                        "Who are you again? Oh right, a dinner party. Well, if I had a way out of here I would happily attend. Do you have any ideas?"
                    }, 
                    {
                        "A teleportation device? Genius! Where do I get one? Oh, you don't know? That's a problem. Who are you again?"
                    }, 
                    {
                        "Look, I think I have a party to go right about now. If you can find me a teleportation device I can leave here and join in."
                    }
                }, 
                mid = {
                    {
                        "Oh hello there, don't suppose you know the way out? I seem to be lost. Someone was here earlier helping me, but I don't know where they went off to."
                    }, 
                    {
                        "I think they were supposed to be finding me some sort of teleportation device..."
                    }
                }, 
                finish = {
                    {
                        "Oh hello there, wasn't expecting anyone else to be down here. Oh, what's that? A teleportation device? Thanks, I could use that! I think I have a party to go right now."
                    }
                }
            }, 
            hint = "Find a Teleport Device in Minigames", 
            triggerServerEnd = function(v7, v8, v9) --[[ Line: 77 ]] --[[ Name: triggerServerEnd ]]
                print("running trigger end");
                local _ = http:JSONDecode(v8[3]);
                if v9 then
                    task.delay(0.6, function() --[[ Line: 80 ]]
                        -- upvalues: v7 (copy)
                        local l_Misc_0 = v7:FindFirstChild("Misc");
                        if l_Misc_0 then
                            local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                            if l_quests_1 then
                                local v13 = http:JSONDecode(l_quests_1.Value);
                                local v14 = v13[parentQid];
                                if v14 and v14[1] == 2 and v14[2] > -1 and v14[2] < 6 then
                                    local v15 = http:JSONDecode(v14[3]);
                                    if not v15[5].Completed then
                                        v15[5].Completed = true;
                                        v14[3] = http:JSONEncode(v15);
                                        v14[2] = v14[2] + 1;
                                        l_quests_1.Value = http:JSONEncode(v13);
                                    end;
                                end;
                            end;
                        end;
                    end);
                    return;
                else
                    task.delay(5, function() --[[ Line: 100 ]]
                        -- upvalues: v7 (copy)
                        local l_Misc_1 = v7:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v18 = http:JSONDecode(l_quests_2.Value);
                                local v19 = v18[parentQid];
                                if v19 and v19[1] == 2 and v19[2] > -1 and v19[2] < 6 then
                                    local v20 = http:JSONDecode(v19[3]);
                                    if not v20[5].Completed then
                                        v20[5].Completed = true;
                                        v19[3] = http:JSONEncode(v20);
                                        v19[2] = v19[2] + 1;
                                        l_quests_2.Value = http:JSONEncode(v18);
                                    end;
                                end;
                            end;
                        end;
                    end);
                    return;
                end;
            end, 
            trigger = function(v21, _) --[[ Line: 123 ]] --[[ Name: trigger ]]
                local l_ShamelessShady_0 = lobbyQuestStuff.NPCs:WaitForChild("ShamelessShady");
                local l_NPC_0 = l_ShamelessShady_0:WaitForChild("NPC");
                l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                local l_ShamelessShady_1 = lobbyQuestStuff.Sets.tableSet.ShamelessShady;
                if v21 then
                    l_NPC_0.RootPart.CFrame = l_ShamelessShady_1.CFrame;
                    l_NPC_0.Sit = true;
                    return;
                else
                    coroutine.wrap(function() --[[ Line: 135 ]]
                        -- upvalues: l_ShamelessShady_0 (copy), l_NPC_0 (copy), l_ShamelessShady_1 (copy)
                        local l_TextChatService_0 = game:GetService("TextChatService");
                        local l_min_0 = math.min;
                        local l_random_0 = math.random;
                        local function v34(v29) --[[ Line: 139 ]] --[[ Name: TeleFX ]]
                            -- upvalues: l_min_0 (copy), l_random_0 (copy)
                            local v30 = game.ReplicatedStorage.partystuff.TeleFX:Clone();
                            v30.teleportSound.Playing = true;
                            v30.CFrame = v29;
                            v30.Parent = workspace.Stuff;
                            v30.TFX.RunActive3.Enabled = true;
                            v30.TFX.RunActive1.Enabled = true;
                            task.delay(0, function() --[[ Line: 146 ]]
                                -- upvalues: v30 (copy)
                                if player.inround.Value or player.viewinground.Value then
                                    v30.teleportSound:Play();
                                end;
                            end);
                            local v31 = 0;
                            local _ = 0.016666666666666666;
                            local v33 = 1;
                            while v31 < 1 do
                                v31 = l_min_0(1, v31 + v33 * 0.008333333333333333);
                                v30.TFX.RunActive3.Rate = v31 * 50;
                                v30.TFX.RunActive1.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1, 0), 
                                    NumberSequenceKeypoint.new(0.1, 1 - v31, 0), 
                                    NumberSequenceKeypoint.new(1, 1, 0)
                                });
                                if v31 >= 0.333 then
                                    v30.RingFX.RunActive2.Enabled = true;
                                end;
                                v33 = step:Wait() / 0.016666666666666666;
                            end;
                            v30.RingFX.RunActive2.Enabled = false;
                            v30.TFX.RunActive3.Enabled = false;
                            v30.TFX.RunActive1.Enabled = false;
                            v30.TFX.RunActive2:Emit(1);
                            v30.TFX.Flare:Emit(1);
                            v30.TFX.Boom:Emit(l_random_0(24, 36));
                        end;
                        l_TextChatService_0:DisplayBubble(l_ShamelessShady_0.Head, "How does this thing work?");
                        l_ShamelessShady_0.Item.Transparency = 0;
                        local v35 = l_ShamelessShady_0.Torso["Right Shoulder"];
                        v35.C0 = v35.C0 * CFrame.Angles(0, 0, 1.5707963267948966);
                        task.wait(5);
                        l_TextChatService_0:DisplayBubble(l_ShamelessShady_0.Head, "AAAHHHHHHHHHH!!!!!");
                        v34(l_NPC_0.RootPart.CFrame - Vector3.new(0, 2.5, 0, 0));
                        l_NPC_0.RootPart.CFrame = l_ShamelessShady_1.CFrame;
                        l_NPC_0.Sit = true;
                        l_ShamelessShady_0.Item.Transparency = 1;
                        v35 = l_ShamelessShady_0.Torso["Right Shoulder"];
                        v35.C0 = v35.C0 * CFrame.Angles(0, 0, -1.5707963267948966);
                    end)();
                    return;
                end;
            end, 
            alternativeStartCondition = function(v36) --[[ Line: 184 ]] --[[ Name: alternativeStartCondition ]]
                return v36.UserId == npcUserId;
            end
        }
    }
};