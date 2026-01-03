http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
npcUserId = 545988514;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
mrandom = math.random;
parentQid = "10y";
return {
    Title = "The Confetti Problem", 
    QuestRequirement = {
        parentQid, 
        2
    }, 
    Module = script:WaitForChild("stuff"), 
    StartingFunc = function(v0) --[[ Line: 24 ]] --[[ Name: StartingFunc ]]
        local l_quests_0 = player.Misc.quests;
        local v2 = http:JSONDecode(l_quests_0.Value);
        local v3 = v2[parentQid];
        local l_ProximityPrompt_0 = lobbyQuestStuff.NPCs:WaitForChild("MikaZombie1670"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt");
        if not v3 or v3[1] < 2 then
            local v5 = nil;
            do
                local l_v5_0 = v5;
                l_v5_0 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 34 ]]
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
            npc = "MikaZombie1670", 
            data = "BuyItem,Metal Detector,1", 
            reward = "points,100", 
            dialogue = {
                start = {
                    {
                        "Dinner party?! How can I party when there's no confetti?! Look at these Confetti Cannons, they're all broken! AGAIN!"
                    }, 
                    {
                        "We need GEARS!! Only GEARS can fix these things. And I know just where to get them... Well, sort of."
                    }, 
                    {
                        "GEARS are buried in the ground, but I don't have the Metal Detector to retrieve them. I can't seem to access the shop, but you can!"
                    }, 
                    {
                        "Buy a Metal Detector from the shop, and then you can find those GEARS!!"
                    }
                }, 
                start2 = {
                    {
                        "Woah, what is this? Am I talking to me? No, you're not the real me. I'm the real me!"
                    }, 
                    {
                        "Dinner party?! How can I party when there's no confetti?! Look at these Confetti Cannons, they're all broken! AGAIN!"
                    }, 
                    {
                        "We need GEARS!! Only GEARS can fix these things. And I know just where to get them... Well, sort of."
                    }, 
                    {
                        "GEARS are buried in the ground, but I don't have the Metal Detector to retrieve them. I can't seem to access the shop, but you can!"
                    }, 
                    {
                        "Buy a Metal Detector from the shop, and then you can find those GEARS!!"
                    }
                }, 
                mid = {
                    {
                        "Buy a Metal Detector from the shop. We need to find those GEARS!"
                    }
                }, 
                finish = {
                    {
                        "Good, you have it."
                    }
                }
            }, 
            hint = "Buy a Metal Detector from the shop", 
            triggerServerEnd = function(_, _, v9) --[[ Line: 75 ]] --[[ Name: triggerServerEnd ]]
                if v9 then
                    return;
                else
                    return;
                end;
            end, 
            trigger = function(_, _) --[[ Line: 82 ]] --[[ Name: trigger ]]

            end, 
            alternativeStartCondition = function(v12) --[[ Line: 84 ]] --[[ Name: alternativeStartCondition ]]
                return v12.UserId == npcUserId;
            end
        }, 
        {
            npc = "MikaZombie1670", 
            data = "ItemLobby,GEAR,4", 
            reward = "item,Confetti", 
            dialogue = {
                start = {
                    "Now that you have the Metal Detector, you can use it around the lobby to find the GEARS!", 
                    "Equip the gear and follow its nose to all 4 GEARS!"
                }, 
                mid = {
                    "Use the Metal Detector you bought and find those 4 GEARS in the lobby."
                }, 
                finish = {
                    "GEEEEEAAAAARRRSSSS!!!!", 
                    "What? No no, don't you worry about fixing them yourself, I can do this. One moment please, I will attend the party once I am finished."
                }, 
                finish2 = {
                    "GEEEEEAAAAARRRSSSS!!!!", 
                    "What? No no, you fixed them last time, I can do this. One moment please, I will attend the party once I am finished."
                }
            }, 
            hint = "Use the Metal Detector to find 4 GEARS in the lobby", 
            trigger = function(v13, v14) --[[ Line: 110 ]] --[[ Name: trigger ]]
                local l_MikaZombie1670_0 = lobbyQuestStuff.Sets.tableSet.MikaZombie1670;
                local l_MikaZombie1670_1 = lobbyQuestStuff.NPCs:WaitForChild("MikaZombie1670");
                local l_NPC_0 = l_MikaZombie1670_1:WaitForChild("NPC");
                l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                local _ = http:JSONDecode(v14[3]);
                local l_Canno_0 = lobbyQuestStuff.Sets.Canno;
                if v13 then
                    l_NPC_0.RootPart.CFrame = l_MikaZombie1670_0.CFrame;
                    l_NPC_0.Sit = true;
                    local v20 = {
                        l_Canno_0:WaitForChild("cannon1"), 
                        l_Canno_0:WaitForChild("cannon2"), 
                        l_Canno_0:WaitForChild("cannon3"), 
                        l_Canno_0:WaitForChild("cannon4")
                    };
                    for _, v22 in ipairs(v20) do
                        v22.PrimaryPart.afx.smoke.Enabled = false;
                    end;
                    local l_inround_0 = player:WaitForChild("inround");
                    task.spawn(function() --[[ Line: 134 ]]
                        -- upvalues: v20 (copy), l_inround_0 (copy)
                        while task.wait(1) do
                            for _, v25 in ipairs(v20) do
                                if not l_inround_0.Value then
                                    v25.FirePart.confettiBurst.PlaybackSpeed = 0.8 + (mrandom() - 0.5) * 0.25;
                                    v25.FirePart.confettiBurst:Play();
                                    for _, v27 in next, v25.FirePart.Attachment:GetChildren() do
                                        v27:Emit(100);
                                    end;
                                end;
                                task.wait(mrandom(5, 60) / 10);
                            end;
                        end;
                    end);
                    return;
                else
                    local v28 = 0;
                    local l_inround_1 = player:WaitForChild("inround");
                    task.spawn(function() --[[ Line: 151 ]]
                        -- upvalues: l_Canno_0 (copy), v28 (ref), l_inround_1 (copy)
                        local v30 = {
                            l_Canno_0:WaitForChild("cannon1"), 
                            l_Canno_0:WaitForChild("cannon2"), 
                            l_Canno_0:WaitForChild("cannon3"), 
                            l_Canno_0:WaitForChild("cannon4")
                        };
                        while task.wait(1) do
                            for v31, v32 in ipairs(v30) do
                                if v31 <= v28 and not l_inround_1.Value then
                                    v32.FirePart.confettiBurst.PlaybackSpeed = 0.8 + (mrandom() - 0.5) * 0.25;
                                    v32.FirePart.confettiBurst:Play();
                                    for _, v34 in next, v32.FirePart.Attachment:GetChildren() do
                                        v34:Emit(100);
                                    end;
                                end;
                                task.wait(mrandom(5, 60) / 10);
                            end;
                        end;
                    end);
                    coroutine.wrap(function() --[[ Line: 172 ]]
                        -- upvalues: l_NPC_0 (copy), l_MikaZombie1670_1 (copy), l_Canno_0 (copy), v28 (ref), l_MikaZombie1670_0 (copy)
                        local _ = workspace.DistributedGameTime;
                        local l_TextChatService_0 = game:GetService("TextChatService");
                        local v37 = l_NPC_0.Animator:LoadAnimation(l_MikaZombie1670_1.animations.repair);
                        local v38 = {
                            script.stuff:WaitForChild("cannon1"), 
                            script.stuff:WaitForChild("cannon2"), 
                            script.stuff:WaitForChild("cannon3"), 
                            script.stuff:WaitForChild("cannon4"), 
                            script.stuff:WaitForChild("table")
                        };
                        local v39 = {
                            "I'll make short work of this!", 
                            "Two down, two to go!", 
                            "This is easy!", 
                            "Last one!"
                        };
                        l_NPC_0.RootPart.Anchored = false;
                        for v40, v41 in ipairs(v38) do
                            local l_v41_Children_0 = v41:GetChildren();
                            local v43 = 1;
                            local v44 = #l_v41_Children_0;
                            local l_DistributedGameTime_1 = workspace.DistributedGameTime;
                            while v43 <= v44 do
                                local v46 = v41["n" .. v43];
                                l_NPC_0:MoveTo(v46.Position);
                                l_NPC_0.MoveToFinished:Wait();
                                if (l_NPC_0.RootPart.Position - v46.Position).Magnitude > 5 then
                                    l_NPC_0.RootPart.CFrame = CFrame.new(v46.Position + Vector3.new(0, 2.5, 0, 0));
                                end;
                                v43 = v43 + 1;
                                l_DistributedGameTime_1 = workspace.DistributedGameTime;
                            end;
                            if v40 < 5 then
                                l_TextChatService_0:DisplayBubble(l_MikaZombie1670_1.Head, v39[v40]);
                                local v47 = l_Canno_0[v41.Name];
                                local v48 = CFrame.new(l_NPC_0.RootPart.Position, (Vector3.new(v47.PrimaryPart.Position.X, l_NPC_0.RootPart.Position.Y, v47.PrimaryPart.Position.Z)));
                                for _ = 1, 30 do
                                    l_NPC_0.RootPart.CFrame = l_NPC_0.RootPart.CFrame:Lerp(v48, 0.1);
                                    step:Wait();
                                end;
                                v37:Play();
                                v28 = v28 + 1;
                                local l_PrimaryPart_0 = v47.PrimaryPart;
                                l_PrimaryPart_0.afx.smoke.Enabled = false;
                                local l_ffx_0 = l_PrimaryPart_0:FindFirstChild("ffx");
                                if l_ffx_0 then
                                    l_ffx_0:Destroy();
                                end;
                                l_PrimaryPart_0.afx.PE:Emit(10);
                                local l_Sound_0 = Instance.new("Sound");
                                l_Sound_0.SoundId = "rbxassetid://14196960130";
                                l_Sound_0.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                                l_Sound_0.Volume = 1;
                                l_Sound_0.Playing = true;
                                l_Sound_0.Parent = l_PrimaryPart_0;
                                local l_Sound_1 = Instance.new("Sound");
                                l_Sound_1.SoundId = "rbxassetid://14196960454";
                                l_Sound_1.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                                l_Sound_1.Playing = true;
                                l_Sound_1.Parent = l_PrimaryPart_0;
                                task.wait(3);
                                v37:Stop(0.5);
                                task.wait(1);
                            end;
                        end;
                        l_NPC_0.RootPart.Anchored = true;
                        l_NPC_0.RootPart.CFrame = l_MikaZombie1670_0.CFrame;
                        l_NPC_0.Sit = true;
                    end)();
                    return;
                end;
            end, 
            triggerServerEnd = function(v54, v55, v56) --[[ Line: 250 ]] --[[ Name: triggerServerEnd ]]
                local _ = http:JSONDecode(v55[3]);
                if v56 then
                    local l_Misc_0 = v54:FindFirstChild("Misc");
                    if l_Misc_0 then
                        local l_quests_1 = l_Misc_0:FindFirstChild("quests");
                        if l_quests_1 then
                            local v60 = http:JSONDecode(l_quests_1.Value);
                            local v61 = v60[parentQid];
                            if v61 and v61[1] == 2 and v61[2] > -1 and v61[2] < 6 then
                                local v62 = http:JSONDecode(v61[3]);
                                if not v62[2].Completed then
                                    v62[2].Completed = true;
                                    v61[3] = http:JSONEncode(v62);
                                    v61[2] = v61[2] + 1;
                                    l_quests_1.Value = http:JSONEncode(v60);
                                    return;
                                end;
                            end;
                        end;
                    end;
                else
                    task.delay(50, function() --[[ Line: 271 ]]
                        -- upvalues: v54 (copy)
                        local l_Misc_1 = v54:FindFirstChild("Misc");
                        if l_Misc_1 then
                            local l_quests_2 = l_Misc_1:FindFirstChild("quests");
                            if l_quests_2 then
                                local v65 = http:JSONDecode(l_quests_2.Value);
                                local v66 = v65[parentQid];
                                if v66 and v66[1] == 2 and v66[2] > -1 and v66[2] < 6 then
                                    local v67 = http:JSONDecode(v66[3]);
                                    if not v67[2].Completed then
                                        v67[2].Completed = true;
                                        v66[3] = http:JSONEncode(v67);
                                        v66[2] = v66[2] + 1;
                                        l_quests_2.Value = http:JSONEncode(v65);
                                    end;
                                end;
                            end;
                        end;
                    end);
                end;
            end, 
            serverTriggerStart = function(v68, _, v70) --[[ Line: 293 ]] --[[ Name: serverTriggerStart ]]
                if not v70 then
                    pcall(function() --[[ Line: 295 ]]
                        -- upvalues: v68 (copy)
                        local v71 = require(game.ReplicatedStorage.Inventory);
                        if not v71.getgearequipped(v68, "Metal Detector") then
                            v71.setgearequipped(v68, "Metal Detector", true);
                            local l_Character_0 = v68.Character;
                            if l_Character_0 then
                                local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
                                if l_Humanoid_0 then
                                    l_Humanoid_0:UnequipTools();
                                    game.ServerStorage.Gears["Metal Detector"]:clone().Parent = l_Character_0;
                                    return;
                                else
                                    game.ServerStorage.Gears["Metal Detector"]:clone().Parent = v68.Backpack;
                                    return;
                                end;
                            else
                                game.ServerStorage.Gears["Metal Detector"]:clone().Parent = v68.Backpack;
                                return;
                            end;
                        else
                            local l_Character_1 = v68.Character;
                            if l_Character_1 then
                                local l_Humanoid_1 = l_Character_1:FindFirstChild("Humanoid");
                                if l_Humanoid_1 then
                                    local l_FirstChild_0 = v68.Backpack:FindFirstChild("Metal Detector");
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
            end, 
            alternativeFinishCondition = function(_, v78) --[[ Line: 328 ]] --[[ Name: alternativeFinishCondition ]]
                local l_2bil_0 = v78["2bil"];
                return l_2bil_0 and l_2bil_0[1] > 4;
            end
        }
    }
};