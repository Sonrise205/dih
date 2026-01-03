http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
npcUserId = 26240548;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
parentQid = "10y";
return {
    Title = "The Balloon Issue", 
    QuestRequirement = {
        parentQid, 
        2
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 22 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild("worthyshiningkazoo"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 2 then
            local v5 = nil;
            do
                local l_v5_0 = v5;
                l_v5_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 32 ]]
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
            npc = "worthyshiningkazoo", 
            data = "ItemMinigame,Epic balloon,100,6", 
            reward = "item,Epic Balloon", 
            dialogue = {
                start = {
                    {
                        "Do you see them?! The Epic Balloons? No, not those balloons! They have EPIC FACES on them!"
                    }, 
                    {
                        "Of course you don't, that's precisely the problem! They're missing! They were here last time, why not now?!"
                    }, 
                    {
                        "I'll tell you why, someone untied them! They've blown away! Problem into some minigames!"
                    }, 
                    {
                        "Dinner party? No no no, first these balloons must be found! I cannot eat cake knowing they're no there!"
                    }, 
                    {
                        "Make yourself useful and play minigames until you find all six!"
                    }
                }, 
                start2 = {
                    {
                        "Woah, what is this? Am I talking to me? No, you're not the real me. I'm the real me!"
                    }, 
                    {
                        "Do you see them?! The Epic Balloons? No, not those balloons! They have EPIC FACES on them!"
                    }, 
                    {
                        "Of course you don't, that's precisely the problem! They're missing! They were here last time, why not now?!"
                    }, 
                    {
                        "I'll tell you why, someone untied them! They've blown away! Problem into some minigames!"
                    }, 
                    {
                        "Dinner party? No no no, first these balloons must be found! I cannot eat cake knowing they're no there!"
                    }, 
                    {
                        "Make yourself useful and play minigames until you find all six!"
                    }
                }, 
                mid = {
                    {
                        "WHERE ARE THE EPIC BALLOONS?!"
                    }
                }, 
                finish = {
                    {
                        "Ah, that is a good thing, minigamer. Now they just need to be placed back onto their ballasts, properly this time!"
                    }, 
                    {
                        "No no, don't you bother. I've got this! I'll be at the party shortly."
                    }
                }, 
                finish2 = {
                    {
                        "Ah, that is a good thing, minigamer. Now they just need to be placed back onto their ballasts, properly this time!"
                    }, 
                    {
                        "No no, you placed them last time. I've got this! I'll be at the party shortly."
                    }
                }
            }, 
            hint = "Play minigames and find 6 Epic Balloons", 
            trigger = function(v7, _) --[[ Line: 80 ]] --[[ Name: trigger ]]
                local l_worthyshiningkazoo_0 = lobbyQuestStuff.NPCs:WaitForChild("worthyshiningkazoo");
                local l_NPC_0 = l_worthyshiningkazoo_0:WaitForChild("NPC");
                l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                local l_worthyshiningkazoo_1 = lobbyQuestStuff.Sets.tableSet.worthyshiningkazoo;
                local l_epicBalloons_0 = lobbyQuestStuff.Sets.epicBalloons;
                local v13 = {
                    l_epicBalloons_0:WaitForChild("epicBalloom1"), 
                    l_epicBalloons_0:WaitForChild("epicBalloom2"), 
                    l_epicBalloons_0:WaitForChild("epicBalloom3"), 
                    l_epicBalloons_0:WaitForChild("epicBalloom4"), 
                    l_epicBalloons_0:WaitForChild("epicBalloom5"), 
                    l_epicBalloons_0:WaitForChild("epicBalloom6")
                };
                if v7 then
                    l_NPC_0.RootPart.CFrame = l_worthyshiningkazoo_1.CFrame;
                    l_NPC_0.Sit = true;
                    for _, v15 in ipairs(v13) do
                        local v16 = script.stuff.balloon:Clone();
                        local l_bloon_0 = v16.bloon;
                        local l_Part_0 = v16.Part;
                        local l_Ballast_0 = v15:WaitForChild("Ballast");
                        local l_RopeConstraint_0 = l_Ballast_0:WaitForChild("RopeConstraint");
                        l_bloon_0.CFrame = l_Ballast_0.CFrame * CFrame.Angles((math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.5) + Vector3.new(0, 10, 0, 0);
                        l_RopeConstraint_0.Attachment1 = l_bloon_0.Bot;
                        l_RopeConstraint_0.Visible = true;
                        l_bloon_0.AlignPosition.Attachment1 = l_Ballast_0.TargetA;
                        l_bloon_0.AlignOrientation.Attachment1 = l_Ballast_0.TargetA;
                        l_bloon_0.Transparency = 0;
                        l_bloon_0.CanCollide = true;
                        l_bloon_0.Anchored = false;
                        l_Part_0.face1.Transparency = 0.75;
                        l_Part_0.face2.Transparency = 0.75;
                        v16.Parent = v15;
                        l_Ballast_0:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                    end;
                    return;
                else
                    coroutine.wrap(function() --[[ Line: 121 ]]
                        -- upvalues: l_NPC_0 (copy), l_worthyshiningkazoo_0 (copy), v13 (copy), l_worthyshiningkazoo_1 (copy)
                        local _ = workspace.DistributedGameTime;
                        local l_TextChatService_0 = game:GetService("TextChatService");
                        local v23 = {
                            script.stuff:WaitForChild("epicBalloom1"), 
                            script.stuff:WaitForChild("epicBalloom2"), 
                            script.stuff:WaitForChild("epicBalloom3"), 
                            script.stuff:WaitForChild("epicBalloom4"), 
                            script.stuff:WaitForChild("epicBalloom5"), 
                            script.stuff:WaitForChild("epicBalloom6"), 
                            script.stuff:WaitForChild("table")
                        };
                        local v24 = {
                            "One!", 
                            "Two!", 
                            "Three!", 
                            "Four!", 
                            "Five!", 
                            "Six! I count good!"
                        };
                        l_NPC_0.RootPart.Anchored = false;
                        for v25, v26 in ipairs(v23) do
                            local l_v26_Children_0 = v26:GetChildren();
                            local v28 = 1;
                            local v29 = #l_v26_Children_0;
                            local l_DistributedGameTime_1 = workspace.DistributedGameTime;
                            while v28 <= v29 do
                                local v31 = v26["n" .. v28];
                                l_NPC_0:MoveTo(v31.Position);
                                l_NPC_0.MoveToFinished:Wait();
                                if (l_NPC_0.RootPart.Position - v31.Position).Magnitude > 5 then
                                    l_NPC_0.RootPart.CFrame = CFrame.new(v31.Position + Vector3.new(0, 2.5, 0, 0));
                                end;
                                v28 = v28 + 1;
                                l_DistributedGameTime_1 = workspace.DistributedGameTime;
                            end;
                            if v25 < 7 then
                                l_TextChatService_0:DisplayBubble(l_worthyshiningkazoo_0.Head, v24[v25]);
                                local v32 = v13[v25];
                                local v33 = CFrame.new(l_NPC_0.RootPart.Position, (Vector3.new(v32.PrimaryPart.Position.X, l_NPC_0.RootPart.Position.Y, v32.PrimaryPart.Position.Z)));
                                for _ = 1, 30 do
                                    l_NPC_0.RootPart.CFrame = l_NPC_0.RootPart.CFrame:Lerp(v33, 0.1);
                                    step:Wait();
                                end;
                                local v35 = script.stuff.balloon:Clone();
                                local l_bloon_1 = v35.bloon;
                                local l_Part_1 = v35.Part;
                                local l_Ballast_1 = v32:WaitForChild("Ballast");
                                local l_RopeConstraint_1 = l_Ballast_1:WaitForChild("RopeConstraint");
                                l_bloon_1.CFrame = l_Ballast_1.CFrame * CFrame.Angles((math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.5) + Vector3.new(0, 10, 0, 0);
                                l_RopeConstraint_1.Attachment1 = l_bloon_1.Bot;
                                l_RopeConstraint_1.Visible = true;
                                l_bloon_1.AlignPosition.Attachment1 = l_Ballast_1.TargetA;
                                l_bloon_1.AlignOrientation.Attachment1 = l_Ballast_1.TargetA;
                                l_bloon_1.Transparency = 0;
                                l_bloon_1.CanCollide = true;
                                l_bloon_1.Anchored = false;
                                l_Part_1.face1.Transparency = 0.75;
                                l_Part_1.face2.Transparency = 0.75;
                                v35.Parent = v32;
                                l_Ballast_1:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                                local l_ffx_0 = l_Ballast_1:FindFirstChild("ffx");
                                if l_ffx_0 then
                                    l_ffx_0:Destroy();
                                end;
                                l_bloon_1.Attachment.PE:Emit(10);
                                l_bloon_1.Attachment.ParticleEmitter:Emit(40);
                                local l_Sound_0 = Instance.new("Sound");
                                l_Sound_0.SoundId = "rbxassetid://14196960646";
                                l_Sound_0.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                                l_Sound_0.Volume = 1;
                                l_Sound_0.Playing = true;
                                l_Sound_0.Parent = v32.PrimaryPart;
                                local l_Sound_1 = Instance.new("Sound");
                                l_Sound_1.SoundId = "rbxassetid://14196960454";
                                l_Sound_1.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                                l_Sound_1.Playing = true;
                                l_Sound_1.Parent = v32.PrimaryPart;
                                task.wait(2);
                            end;
                        end;
                        l_NPC_0.RootPart.Anchored = true;
                        l_NPC_0.RootPart.CFrame = l_worthyshiningkazoo_1.CFrame;
                        l_NPC_0.Sit = true;
                    end)();
                    return;
                end;
            end, 
            triggerServerEnd = function(v43, v44, v45) --[[ Line: 216 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v44[3]);
                if v45 then
                    local l_Misc_0 = v43:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v49 = http:JSONDecode(l_quests_1.Value);
                            local v50 = v49[parentQid];
                            if v50 and v50[1] == 2 and v50[2] > -1 and v50[2] < 6 then
                                local v51 = http:JSONDecode(v50[3]);
                                if not v51[6].Completed then
                                    v51[6].Completed = true;
                                    v50[3] = http:JSONEncode(v51);
                                    v50[2] = v50[2] + 1;
                                    l_quests_1.Value = http:JSONEncode(v49);
                                    return;
                                end;
                            end;
                        end;
                    end;
                else
                    task.delay(78.2, function() --[[ Line: 237 ]]
                        -- upvalues: v43 (copy)
                        local l_Misc_1 = v43:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v54 = http:JSONDecode(l_quests_2.Value);
                                local v55 = v54[parentQid];
                                if v55 and v55[1] == 2 and v55[2] > -1 and v55[2] < 6 then
                                    local v56 = http:JSONDecode(v55[3]);
                                    if not v56[6].Completed then
                                        v56[6].Completed = true;
                                        v55[3] = http:JSONEncode(v56);
                                        v55[2] = v55[2] + 1;
                                        l_quests_2.Value = http:JSONEncode(v54);
                                    end;
                                end;
                            end;
                        end;
                    end);
                end;
            end, 
            alternativeStartCondition = function(v57) --[[ Line: 259 ]] --[[ Name: alternativeStartCondition ]]
                return v57.UserId == npcUserId;
            end, 
            alternativeFinishCondition = function(_, v59) --[[ Line: 262 ]] --[[ Name: alternativeFinishCondition ]]
                local l_2bil_0 = v59["2bil"];
                return l_2bil_0 and l_2bil_0[1] > 4;
            end
        }
    }
};