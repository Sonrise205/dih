http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
return {
    Title = "Snowman's Plight", 
    LevelRequirement = 0, 
    StartingFunc = function(...) --[[ Line: 62 ]] --[[ Name: StartingFunc ]]
        local l_NPC_0 = lobbyQuestStuff.NPCs:WaitForChild("Snowman"):WaitForChild("NPC");
        local _ = Instance.new("Animator", l_NPC_0);
        l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
        localother = workspace.Lobby:WaitForChild("localother");
        task.spawn(function() --[[ Line: 71 ]]
            game:GetService("ContentProvider"):PreloadAsync(script:WaitForChild("stuff"):GetChildren());
        end);
        local function _(v2) --[[ Line: 75 ]] --[[ Name: Minigame ]]
            local v3 = v2:WaitForChild("baubleLocation", 10);
            if v3 then
                v3:WaitForChild("remote").OnClientEvent:Connect(function() --[[ Line: 79 ]]
                    -- upvalues: v3 (copy)
                    v3.Attachment.glow.Enabled = false;
                    v3.Attachment.star.Enabled = false;
                    if v3:FindFirstChild("ffx") then
                        v3.ffx:Destroy();
                    end;
                end);
            end;
        end;
        workspace.ChildAdded:Connect(function(v5) --[[ Line: 88 ]]
            if v5.Name == workspace.WorkspaceVals.mname.Value then
                local v6 = v5:WaitForChild("baubleLocation", 10);
                if v6 then
                    v6:WaitForChild("remote").OnClientEvent:Connect(function() --[[ Line: 79 ]]
                        -- upvalues: v6 (copy)
                        v6.Attachment.glow.Enabled = false;
                        v6.Attachment.star.Enabled = false;
                        if v6:FindFirstChild("ffx") then
                            v6.ffx:Destroy();
                        end;
                    end);
                end;
            end;
        end);
        local l_workspace_FirstChild_0 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
        if l_workspace_FirstChild_0 then
            local v8 = l_workspace_FirstChild_0:WaitForChild("baubleLocation", 10);
            if v8 then
                local l_v8_0 = v8 --[[ copy: 6 -> 12 ]];
                v8:WaitForChild("remote").OnClientEvent:Connect(function() --[[ Line: 79 ]]
                    -- upvalues: l_v8_0 (copy)
                    l_v8_0.Attachment.glow.Enabled = false;
                    l_v8_0.Attachment.star.Enabled = false;
                    if l_v8_0:FindFirstChild("ffx") then
                        l_v8_0.ffx:Destroy();
                    end;
                end);
            end;
        end;
        local l_baubles_0 = workspace.Lobby:WaitForChild("baubles");
        for _, v12 in next, l_baubles_0:GetChildren() do
            v12.ChildAdded:Connect(function(v13) --[[ Line: 100 ]]
                -- upvalues: v12 (copy)
                if v13.Name == player.Name then
                    local v14 = game.ReplicatedStorage.Creatures.baubleLocation:Clone();
                    v14.CFrame = v12.CFrame;
                    v14.Parent = workspace.Stuff;
                    v13.AncestryChanged:Connect(function(_, v16) --[[ Line: 105 ]]
                        -- upvalues: v14 (copy)
                        if not v16 then
                            v14:Destroy();
                        end;
                    end);
                end;
            end);
        end;
    end, 
    Items = {
        itemname = "imageid"
    }, 
    Steps = {
        {
            npc = "Snowman", 
            data = "ItemMinigame,Present,100,5", 
            reward = "points,125", 
            dialogue = {
                start = {
                    {
                        "Oh, hello there. I didn't see you there. I am Snowman and Santa needs your help!", 
                        nil, 
                        {
                            15548792407, 
                            0, 
                            4.7
                        }
                    }, 
                    {
                        "As you can see, Santa's Sleigh has burnt to a crisp and all the presents are missing! And before you say it, I am absolutely certain that I am definitely not at fault!", 
                        nil, 
                        {
                            15548792407, 
                            4.7, 
                            9.4
                        }
                    }, 
                    {
                        "I was on my way to return the Sleigh to Santa after a lengthy rescue mission, but all of a sudden a big portal opened and I was whisked away here!", 
                        nil, 
                        {
                            15548792407, 
                            14.1, 
                            8.1
                        }
                    }, 
                    {
                        "The ordeal caused the Sleigh to catch on fire and I was forced to make an emergency landing! With many flaming presents falling from the sky!", 
                        nil, 
                        {
                            15548792407, 
                            22.2, 
                            7.9
                        }
                    }, 
                    {
                        "I need help to retrieve all the presents and get the sleigh back to Santa in perfect condition! Will you help me?", 
                        nil, 
                        {
                            15548792407, 
                            30.1, 
                            8
                        }
                    }, 
                    {
                        "Thank you, kind stranger! I am glad the people in this world are just as helpful as from my own! First, we must recover the presents that aren't on fire.", 
                        nil, 
                        {
                            15548792407, 
                            36.4, 
                            10
                        }
                    }, 
                    {
                        "Go and play some minigames and you should find the missing presents. Collect them and in the meantime I will start cleaning up the sleigh.", 
                        nil, 
                        {
                            15548792407, 
                            46.4, 
                            7.3
                        }
                    }
                }, 
                mid = {
                    {
                        "Play some minigames, and find 5 of the missing presents for me, while I attempt to clean up the sleigh.", 
                        nil, 
                        {
                            15548792407, 
                            53.7, 
                            5.9
                        }
                    }
                }, 
                finish = {
                    {
                        "You found them, hooray! Look, I have made some progress on the restoration of the sleigh!", 
                        nil, 
                        {
                            15548792407, 
                            59.6, 
                            5.5
                        }
                    }
                }
            }, 
            hint = "Play Minigames and find 5 missing Presents", 
            triggerStart = function(v17) --[[ Line: 141 ]] --[[ Name: triggerStart ]]
                if v17[1] > 1 or v17[2] == 5 or v17[2] == -1 then
                    local l_SleighRig_0 = lobbyQuestStuff.Sets.SleighRig;
                    for _, v20 in next, l_SleighRig_0:GetChildren() do
                        if v20.Name == "Ash" then
                            v20.Transparency = 1;
                        end;
                    end;
                    l_SleighRig_0.Burned.Transparency = 0.4;
                    l_SleighRig_0.Part.ParticleEmitter.Enabled = false;
                    return;
                else
                    if v17[1] == 1 and v17[2] < 5 then
                        tempCon1 = player.Misc.quests:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 152 ]]
                            local v21 = http:JSONDecode(player.Misc.quests.Value);
                            if v21.xmas2023[1] == 1 and v21.xmas2023[2] == 5 then
                                tempCon1:Disconnect();
                                local l_SleighRig_1 = lobbyQuestStuff.Sets.SleighRig;
                                for _, v24 in next, l_SleighRig_1:GetChildren() do
                                    if v24.Name == "Ash" then
                                        v24.Transparency = 1;
                                    end;
                                end;
                                l_SleighRig_1.Burned.Transparency = 0.4;
                                l_SleighRig_1.Part.ParticleEmitter.Enabled = false;
                            end;
                        end);
                    end;
                    return;
                end;
            end
        }, 
        {
            npc = "Snowman", 
            data = "ItemMinigame,Slush Cannon,35,1", 
            reward = "item,Slush Cannon", 
            dialogue = {
                start = {
                    {
                        "Now, we must recover the presents that are on fire. You may have seen some already here and there.", 
                        nil, 
                        {
                            15557208424, 
                            0, 
                            5.4
                        }
                    }, 
                    {
                        "Don't worry, the presents aren't ruined. They are protected by Christmas magic. We just need to put them out.", 
                        nil, 
                        {
                            15557208424, 
                            5.45, 
                            6.51
                        }
                    }, 
                    {
                        "But first, we need a Slush Cannon. It dropped out of the sleigh with the presents, so you should be able to find it while playing minigames.", 
                        nil, 
                        {
                            15557208424, 
                            11.96, 
                            7.9
                        }
                    }, 
                    {
                        "Go and play some minigames until you find the Slush Cannon, while I finish cleaning the sleigh.", 
                        nil, 
                        {
                            15557208424, 
                            19.86, 
                            5.56
                        }
                    }
                }, 
                mid = {
                    {
                        "Have you found the Slush Cannon yet?", 
                        nil, 
                        {
                            15557208424, 
                            25.42, 
                            2.02
                        }
                    }
                }, 
                finish = {
                    {
                        "Hey, this gadget looks familiar... Anyway! Look, the sleigh is good as new!", 
                        nil, 
                        {
                            15557208424, 
                            27.44, 
                            4.81
                        }
                    }
                }
            }, 
            hint = "Play minigames until you find the Slush Cannon", 
            triggerStart = function(v25) --[[ Line: 188 ]] --[[ Name: triggerStart ]]
                if v25[1] > 2 or v25[2] == 1 or v25[2] == -1 then
                    lobbyQuestStuff.Sets.SleighRig.Burned.Transparency = 1;
                    return;
                else
                    if v25[1] == 2 and v25[2] < 1 then
                        tempCon1 = player.Misc.quests:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 193 ]]
                            local v26 = http:JSONDecode(player.Misc.quests.Value);
                            if v26.xmas2023[1] == 2 and v26.xmas2023[2] == 1 then
                                tempCon1:Disconnect();
                                lobbyQuestStuff.Sets.SleighRig.Burned.Transparency = 1;
                            end;
                        end);
                    end;
                    return;
                end;
            end
        }, 
        {
            npc = "Snowman", 
            data = "InteractionConditional,pressie,Collect 9 Flaming Presents,9", 
            reward = "points,150", 
            dialogue = {
                start = {
                    {
                        "Now that you have the Slush Cannon, you can use it on the flaming presents to put them out and recover them!", 
                        nil, 
                        {
                            15557314299, 
                            0, 
                            5.5
                        }
                    }, 
                    {
                        "There are 9 flaming presents scattered around the lobby. Go and get them while I stand here and think about our next move.", 
                        nil, 
                        {
                            15557314299, 
                            5.5, 
                            7.24
                        }
                    }
                }, 
                mid = {
                    {
                        "*Thinking noises*", 
                        nil, 
                        {
                            9113894671, 
                            0, 
                            21.333, 
                            10
                        }
                    }
                }, 
                finish = {
                    {
                        "You found them all! We are quite the team, aren't we?", 
                        nil, 
                        {
                            15557314299, 
                            32.68, 
                            3.39
                        }
                    }
                }
            }, 
            hint = "Use the Slush Cannon to put out the Flaming Presents and collect them in the Lobby", 
            triggerStart = function(v27) --[[ Line: 221 ]] --[[ Name: triggerStart ]]
                local l_clamp_0 = math.clamp;
                local l_inOutSine_0 = require(game.ReplicatedStorage.Easing).inOutSine;
                local v30 = http:JSONDecode(v27[3]);
                local l_Objects_0 = workspace.Lobby.QuestStuff.Objects;
                for _, v33 in next, {
                    l_Objects_0:WaitForChild("Burning1"), 
                    l_Objects_0:WaitForChild("Burning2"), 
                    l_Objects_0:WaitForChild("Burning3"), 
                    l_Objects_0:WaitForChild("Burning4"), 
                    l_Objects_0:WaitForChild("Burning5"), 
                    l_Objects_0:WaitForChild("Burning6"), 
                    l_Objects_0:WaitForChild("Burning7"), 
                    l_Objects_0:WaitForChild("Burning8"), 
                    l_Objects_0:WaitForChild("Burning9")
                } do
                    if v27[1] == 3 and not v30[v33.Name] then
                        local v34 = script.stuff.cannonWaypoint:Clone();
                        v34.CFrame = v33.CFrame - Vector3.new(0, v33.Size.Y / 2 + v34.Size.Y / 2, 0);
                        v34.Name = "ffx";
                        local l_AFX_0 = v34.AFX;
                        tweenservice:Create(l_AFX_0, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                            Position = Vector3.new(0, 20, 0, 0)
                        }):Play();
                        local l_Beam_0 = v34.Beam;
                        l_Beam_0.Enabled = true;
                        local l_Gui_0 = v34.Gui;
                        local l_ImageLabel_0 = l_Gui_0.ImageLabel;
                        l_Gui_0.Enabled = true;
                        v34.Parent = v33;
                        coroutine.wrap(function() --[[ Line: 240 ]]
                            -- upvalues: v34 (copy), l_clamp_0 (copy), l_inOutSine_0 (copy), l_Beam_0 (copy), l_ImageLabel_0 (copy)
                            local v39 = 0;
                            local _ = 0.025;
                            local v41 = 1;
                            while v34.Parent do
                                v39 = v39 + v41 * 0.02;
                                local v42 = l_clamp_0(v39 % 2, 0, 2);
                                local v43 = v42 > 1 and 1 - (v42 - 1) or v42;
                                v42 = l_inOutSine_0(v43, 0, 1, 1);
                                l_Beam_0.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, v42 * 0.2 + 0.75, 0), 
                                    NumberSequenceKeypoint.new(1, v42 * 0.2 + 0.75, 0)
                                });
                                l_ImageLabel_0.ImageTransparency = v42 * 0.3 + 0.6;
                                v41 = step:Wait() / 0.025;
                            end;
                        end)();
                    end;
                end;
                for _, v45 in next, l_Objects_0:GetChildren() do
                    if string.sub(v45.Name, 1, 7) == "Burning" then
                        local l_IntValue_0 = Instance.new("IntValue");
                        l_IntValue_0.Name = "level";
                        l_IntValue_0.Value = (not (v27[1] <= 3) or v30[v45.Name]) and 0 or 100;
                        l_IntValue_0.Parent = v45;
                        if l_IntValue_0.Value == 0 then
                            v45.Glow.Size = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0), 
                                NumberSequenceKeypoint.new(0.5, 0), 
                                NumberSequenceKeypoint.new(1, 0)
                            });
                            v45.Ember.Rate = 0;
                            v45.Attachment.PointLight.Range = 0;
                            v45.Attachment.ParticleEmitter.Rate = 0;
                            v45.Attachment.ParticleEmitter.Size = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0), 
                                NumberSequenceKeypoint.new(1, 0)
                            });
                            v45.Attachment.VFX.Size = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0, 0), 
                                NumberSequenceKeypoint.new(0.5, 0, 0), 
                                NumberSequenceKeypoint.new(1, 0)
                            });
                            v45.Transparency = 1;
                        end;
                        local l_Sound_0 = Instance.new("Sound");
                        l_Sound_0.SoundId = "rbxassetid://9119623080";
                        l_Sound_0.RollOffMaxDistance = 200;
                        l_Sound_0.Parent = v45;
                        local l_Sound_1 = Instance.new("Sound");
                        l_Sound_1.SoundId = "rbxassetid://3997124966";
                        l_Sound_1.PlaybackSpeed = 3;
                        l_Sound_1.RollOffMaxDistance = 200;
                        l_Sound_1.Parent = v45;
                        local l_quench_0 = v45:WaitForChild("quench");
                        l_quench_0.OnClientEvent:Connect(function() --[[ Line: 283 ]]
                            -- upvalues: l_IntValue_0 (copy), v45 (copy), l_Sound_0 (copy), l_Sound_1 (copy), l_quench_0 (copy)
                            if l_IntValue_0.Value > 0 then
                                l_IntValue_0.Value = math.max(0, l_IntValue_0.Value - 4);
                                local v50 = l_IntValue_0.Value / 100;
                                v45.Glow.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 10 * v50), 
                                    NumberSequenceKeypoint.new(0.5, 8.75 * v50), 
                                    NumberSequenceKeypoint.new(1, 10 * v50)
                                });
                                v45.Ember.Rate = 10 * v50;
                                v45.Attachment.PointLight.Range = 8 * v50;
                                v45.Attachment.ParticleEmitter.Rate = 8 * v50;
                                v45.Attachment.ParticleEmitter.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, v50), 
                                    NumberSequenceKeypoint.new(1, 3 * v50)
                                });
                                v45.Attachment.VFX.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 3 * v50, v50), 
                                    NumberSequenceKeypoint.new(0.5, 1.2 * v50, 0.3 * v50), 
                                    NumberSequenceKeypoint.new(1, 0.5 * v50)
                                });
                                local v51 = script.stuff.Steam:Clone();
                                v51.Enabled = true;
                                v51.Parent = v45.Attachment;
                                task.delay(0.25, function() --[[ Line: 296 ]]
                                    -- upvalues: v51 (copy)
                                    v51.Enabled = false;
                                    task.wait(6);
                                    v51:Destroy();
                                end);
                                local v52 = l_Sound_0:Clone();
                                v52.Name = "nsnd";
                                v52.Parent = l_Sound_0.Parent;
                                v52.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                                v52:Play();
                                task.delay(1, function() --[[ Line: 306 ]]
                                    -- upvalues: v52 (copy)
                                    v52:Destroy();
                                end);
                                if l_IntValue_0.Value < 15 then
                                    l_IntValue_0.Value = 0;
                                    v50 = 0;
                                    v45.Glow.Size = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 10 * v50), 
                                        NumberSequenceKeypoint.new(0.5, 8.75 * v50), 
                                        NumberSequenceKeypoint.new(1, 10 * v50)
                                    });
                                    v45.Ember.Rate = 10 * v50;
                                    v45.Attachment.PointLight.Range = 8 * v50;
                                    v45.Attachment.ParticleEmitter.Rate = 8 * v50;
                                    v45.Attachment.ParticleEmitter.Size = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, v50), 
                                        NumberSequenceKeypoint.new(1, 3 * v50)
                                    });
                                    v45.Attachment.VFX.Size = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 3 * v50, v50), 
                                        NumberSequenceKeypoint.new(0.5, 1.2 * v50, 0.3 * v50), 
                                        NumberSequenceKeypoint.new(1, 0.5 * v50)
                                    });
                                    v45.Transparency = 1;
                                    local v53 = script.stuff.PE:Clone();
                                    v53.Enabled = true;
                                    v53.Parent = v45.Attachment;
                                    task.delay(0.2, function() --[[ Line: 322 ]]
                                        -- upvalues: v53 (copy)
                                        v53.Enabled = false;
                                        task.wait(6);
                                        v53:Destroy();
                                    end);
                                    local v54 = script.stuff.Success:Clone();
                                    v54.Enabled = true;
                                    v54.Parent = v45.Attachment;
                                    task.delay(0.2, function() --[[ Line: 330 ]]
                                        -- upvalues: v54 (copy)
                                        v54.Enabled = false;
                                        task.wait(6);
                                        v54:Destroy();
                                    end);
                                    local v55 = l_Sound_1:Clone();
                                    v55.Name = "nsnd";
                                    v55.Parent = l_Sound_0.Parent;
                                    v55.PlaybackSpeed = 3 + (math.random() - 0.5) * 0.1;
                                    v55:Play();
                                    task.delay(1, function() --[[ Line: 340 ]]
                                        -- upvalues: v55 (copy)
                                        v55:Destroy();
                                    end);
                                    l_quench_0:FireServer();
                                    if v45:FindFirstChild("ffx") then
                                        v45.ffx:Destroy();
                                    end;
                                end;
                            end;
                        end);
                    end;
                end;
                local function v81(v56) --[[ Line: 354 ]] --[[ Name: Minigame ]]
                    -- upvalues: v27 (ref), l_clamp_0 (copy), l_inOutSine_0 (copy)
                    local v57 = v56:WaitForChild("Burning", 10);
                    if v57 then
                        v27 = http:JSONDecode(player.Misc.quests.Value)[script.Name];
                        local _ = http:JSONDecode(v27[3]);
                        if v27[1] == 4 and v27[2] < 5 and v27[2] ~= -1 then
                            local v59 = script.stuff.cannonWaypoint:Clone();
                            v59.CFrame = v57.CFrame - Vector3.new(0, v57.Size.Y / 2 + v59.Size.Y / 2, 0);
                            v59.Name = "ffx";
                            local l_AFX_1 = v59.AFX;
                            tweenservice:Create(l_AFX_1, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                                Position = Vector3.new(0, 20, 0, 0)
                            }):Play();
                            local l_Beam_1 = v59.Beam;
                            l_Beam_1.Enabled = true;
                            local l_Gui_1 = v59.Gui;
                            local l_ImageLabel_1 = l_Gui_1.ImageLabel;
                            l_Gui_1.Enabled = true;
                            v59.Parent = v57;
                            local l_v59_0 = v59 --[[ copy: 3 -> 8 ]];
                            local l_l_Beam_1_0 = l_Beam_1 --[[ copy: 5 -> 9 ]];
                            coroutine.wrap(function() --[[ Line: 371 ]]
                                -- upvalues: l_v59_0 (copy), l_clamp_0 (ref), l_inOutSine_0 (ref), l_l_Beam_1_0 (copy), l_ImageLabel_1 (copy)
                                local v66 = 0;
                                local _ = 0.025;
                                local v68 = 1;
                                while l_v59_0.Parent do
                                    v66 = v66 + v68 * 0.02;
                                    local v69 = l_clamp_0(v66 % 2, 0, 2);
                                    local v70 = v69 > 1 and 1 - (v69 - 1) or v69;
                                    v69 = l_inOutSine_0(v70, 0, 1, 1);
                                    l_l_Beam_1_0.Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, v69 * 0.2 + 0.75, 0), 
                                        NumberSequenceKeypoint.new(1, v69 * 0.2 + 0.75, 0)
                                    });
                                    l_ImageLabel_1.ImageTransparency = v69 * 0.3 + 0.6;
                                    v68 = step:Wait() / 0.025;
                                end;
                            end)();
                        end;
                        local l_IntValue_1 = Instance.new("IntValue");
                        l_IntValue_1.Name = "level";
                        l_IntValue_1.Value = 100;
                        l_IntValue_1.Parent = v57;
                        local l_Sound_2 = Instance.new("Sound");
                        l_Sound_2.SoundId = "rbxassetid://9119623080";
                        l_Sound_2.RollOffMaxDistance = 200;
                        l_Sound_2.Parent = v57;
                        local l_Sound_3 = Instance.new("Sound");
                        l_Sound_3.SoundId = "rbxassetid://3997124966";
                        l_Sound_3.PlaybackSpeed = 3;
                        l_Sound_3.RollOffMaxDistance = 200;
                        l_Sound_3.Parent = v57;
                        local l_quench_1 = v57:WaitForChild("quench");
                        l_quench_1.OnClientEvent:Connect(function() --[[ Line: 400 ]]
                            -- upvalues: l_IntValue_1 (copy), v57 (copy), l_Sound_2 (copy), l_Sound_3 (copy), l_quench_1 (copy)
                            if l_IntValue_1.Value > 0 then
                                l_IntValue_1.Value = math.max(0, l_IntValue_1.Value - 4);
                                local v75 = l_IntValue_1.Value / 100;
                                v57.Glow.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 10 * v75), 
                                    NumberSequenceKeypoint.new(0.5, 8.75 * v75), 
                                    NumberSequenceKeypoint.new(1, 10 * v75)
                                });
                                v57.Ember.Rate = 10 * v75;
                                v57.Attachment.PointLight.Range = 8 * v75;
                                v57.Attachment.ParticleEmitter.Rate = 8 * v75;
                                v57.Attachment.ParticleEmitter.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, v75), 
                                    NumberSequenceKeypoint.new(1, 3 * v75)
                                });
                                v57.Attachment.VFX.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 3 * v75, v75), 
                                    NumberSequenceKeypoint.new(0.5, 1.2 * v75, 0.3 * v75), 
                                    NumberSequenceKeypoint.new(1, 0.5 * v75)
                                });
                                local v76 = script.stuff.Steam:Clone();
                                v76.Enabled = true;
                                v76.Parent = v57.Attachment;
                                task.delay(0.25, function() --[[ Line: 413 ]]
                                    -- upvalues: v76 (copy)
                                    v76.Enabled = false;
                                    task.wait(6);
                                    v76:Destroy();
                                end);
                                local v77 = l_Sound_2:Clone();
                                v77.Name = "nsnd";
                                v77.Parent = l_Sound_2.Parent;
                                v77.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                                v77:Play();
                                task.delay(1, function() --[[ Line: 423 ]]
                                    -- upvalues: v77 (copy)
                                    v77:Destroy();
                                end);
                                if l_IntValue_1.Value < 15 then
                                    l_IntValue_1.Value = 0;
                                    v75 = 0;
                                    v57.Glow.Size = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 10 * v75), 
                                        NumberSequenceKeypoint.new(0.5, 8.75 * v75), 
                                        NumberSequenceKeypoint.new(1, 10 * v75)
                                    });
                                    v57.Ember.Rate = 10 * v75;
                                    v57.Attachment.PointLight.Range = 8 * v75;
                                    v57.Attachment.ParticleEmitter.Rate = 8 * v75;
                                    v57.Attachment.ParticleEmitter.Size = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, v75), 
                                        NumberSequenceKeypoint.new(1, 3 * v75)
                                    });
                                    v57.Attachment.VFX.Size = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 3 * v75, v75), 
                                        NumberSequenceKeypoint.new(0.5, 1.2 * v75, 0.3 * v75), 
                                        NumberSequenceKeypoint.new(1, 0.5 * v75)
                                    });
                                    v57.Transparency = 1;
                                    local v78 = script.stuff.PE:Clone();
                                    v78.Enabled = true;
                                    v78.Parent = v57.Attachment;
                                    task.delay(0.2, function() --[[ Line: 439 ]]
                                        -- upvalues: v78 (copy)
                                        v78.Enabled = false;
                                        task.wait(6);
                                        v78:Destroy();
                                    end);
                                    local v79 = script.stuff.Success:Clone();
                                    v79.Enabled = true;
                                    v79.Parent = v57.Attachment;
                                    task.delay(0.2, function() --[[ Line: 447 ]]
                                        -- upvalues: v79 (copy)
                                        v79.Enabled = false;
                                        task.wait(6);
                                        v79:Destroy();
                                    end);
                                    local v80 = l_Sound_3:Clone();
                                    v80.Name = "nsnd";
                                    v80.Parent = l_Sound_2.Parent;
                                    v80.PlaybackSpeed = 3 + (math.random() - 0.5) * 0.1;
                                    v80:Play();
                                    task.delay(1, function() --[[ Line: 457 ]]
                                        -- upvalues: v80 (copy)
                                        v80:Destroy();
                                    end);
                                    l_quench_1:FireServer();
                                    if v57:FindFirstChild("ffx") then
                                        v57.ffx:Destroy();
                                    end;
                                end;
                            end;
                        end);
                    end;
                end;
                workspace.ChildAdded:Connect(function(v82) --[[ Line: 470 ]]
                    -- upvalues: v81 (copy)
                    if v82.Name == workspace.WorkspaceVals.mname.Value then
                        v81(v82);
                    end;
                end);
                local l_workspace_FirstChild_1 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                if l_workspace_FirstChild_1 then
                    v81(l_workspace_FirstChild_1);
                end;
            end, 
            trigger = function(_) --[[ Line: 480 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.Sets.SleighRig.Sack1.Transparency = 0;
            end
        }, 
        {
            npc = "Snowman", 
            data = "InteractionConditional,pressie2,Collect 5 Flaming Presents in minigames,5", 
            reward = "choice,3", 
            dialogue = {
                start = {
                    {
                        "There are still some flaming presents that landed in some of the minigames here.", 
                        nil, 
                        {
                            15557208238, 
                            0, 
                            4.37
                        }
                    }, 
                    {
                        "Go out and play some minigames until you find flaming presents. Put them out using the Slush Cannon and bring them here.", 
                        nil, 
                        {
                            15557208238, 
                            4.37, 
                            7.05
                        }
                    }, 
                    {
                        "Do that while I will stand here catastrophizing about as many things as possible, thank you.", 
                        nil, 
                        {
                            15557208238, 
                            11.42, 
                            5.84
                        }
                    }
                }, 
                mid = {
                    {
                        "How's it going finding those 5 flaming presents?", 
                        nil, 
                        {
                            15557208238, 
                            17.26, 
                            3.05
                        }
                    }
                }, 
                finish = {
                    {
                        "That should be enough, Santa will be pleased!", 
                        nil, 
                        {
                            15557208238, 
                            20.31, 
                            2.63
                        }
                    }
                }
            }, 
            hint = "Use the Slush Cannon to put out the Flaming Presents and collect them in minigames", 
            triggerStart = function(_) --[[ Line: 503 ]] --[[ Name: triggerStart ]]

            end, 
            trigger = function(_) --[[ Line: 506 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.Sets.SleighRig.Sack2.Transparency = 0;
            end
        }, 
        {
            npc = "Snowman", 
            data = "InteractionConditional,Bauble Staff,Obtain the Bauble Staff,1", 
            reward = "points,250", 
            dialogue = {
                start = {
                    {
                        "We have recovered enough presents to save Christmas, but the sleigh requires power before I can take off.", 
                        nil, 
                        {
                            15557208095, 
                            0, 
                            5.97
                        }
                    }, 
                    {
                        "We can power it, but we need a particular tool to do so. Have you heard of the Bauble Staff?", 
                        nil, 
                        {
                            15557208095, 
                            5.97, 
                            5.68
                        }
                    }, 
                    {
                        "You can use it to find hidden baubles and collect them. These baubles contain Christmas magic and can power the sleigh.", 
                        nil, 
                        {
                            15557208095, 
                            11.65, 
                            6.73
                        }
                    }, 
                    {
                        "I hear there is one up for grabs in a minigame called 'Collection Contention', if you do well enough in it.", 
                        nil, 
                        {
                            15557208095, 
                            18.38, 
                            5.59
                        }
                    }, 
                    {
                        "You must play this Collection Contention and collect at least 30 toys. Win the staff so we can finish off this quest!", 
                        nil, 
                        {
                            15557208095, 
                            23.97, 
                            6.9
                        }
                    }
                }, 
                mid = {
                    {
                        "Have you got the staff yet? Maybe a minigame choice can help speed things along.", 
                        nil, 
                        {
                            15557208095, 
                            30.87, 
                            4.88
                        }
                    }
                }, 
                finish = {
                    {
                        "You did it! We are almost done!", 
                        nil, 
                        {
                            15557208095, 
                            35.75, 
                            2.6
                        }
                    }
                }
            }, 
            hint = "Obtain the Bauble Staff by playing Collection Contention and collecting at least 30 toys.", 
            triggerStart = function(v87) --[[ Line: 531 ]] --[[ Name: triggerStart ]]
                if v87[1] > 6 then
                    return;
                else
                    local l_clamp_1 = math.clamp;
                    local l_inOutSine_1 = require(game.ReplicatedStorage.Easing).inOutSine;
                    local function v103(v90) --[[ Line: 537 ]] --[[ Name: Minigame ]]
                        -- upvalues: v87 (ref), l_clamp_1 (copy), l_inOutSine_1 (copy)
                        local v91 = v90:WaitForChild("baubleLocation", 10);
                        if v91 then
                            v87 = http:JSONDecode(player.Misc.quests.Value)[script.Name];
                            local _ = http:JSONDecode(v87[3]);
                            if v87[1] == 6 and v87[2] < 20 and v87[2] ~= -1 then
                                local v93 = script.stuff.staffWaypoint:Clone();
                                v93.CFrame = v91.CFrame - Vector3.new(0, v91.Size.Y / 2 + v93.Size.Y / 2, 0);
                                v93.Name = "ffx";
                                local l_AFX_2 = v93.AFX;
                                tweenservice:Create(l_AFX_2, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                                    Position = Vector3.new(0, 20, 0, 0)
                                }):Play();
                                local l_Beam_2 = v93.Beam;
                                l_Beam_2.Enabled = true;
                                local l_Gui_2 = v93.Gui;
                                local l_ImageLabel_2 = l_Gui_2.ImageLabel;
                                l_Gui_2.Enabled = true;
                                v93.Parent = v91;
                                coroutine.wrap(function() --[[ Line: 554 ]]
                                    -- upvalues: v93 (copy), l_clamp_1 (ref), l_inOutSine_1 (ref), l_Beam_2 (copy), l_ImageLabel_2 (copy)
                                    local v98 = 0;
                                    local _ = 0.025;
                                    local v100 = 1;
                                    while v93.Parent do
                                        v98 = v98 + v100 * 0.02;
                                        local v101 = l_clamp_1(v98 % 2, 0, 2);
                                        local v102 = v101 > 1 and 1 - (v101 - 1) or v101;
                                        v101 = l_inOutSine_1(v102, 0, 1, 1);
                                        l_Beam_2.Transparency = NumberSequence.new({
                                            NumberSequenceKeypoint.new(0, v101 * 0.2 + 0.75, 0), 
                                            NumberSequenceKeypoint.new(1, v101 * 0.2 + 0.75, 0)
                                        });
                                        l_ImageLabel_2.ImageTransparency = v101 * 0.3 + 0.6;
                                        v100 = step:Wait() / 0.025;
                                    end;
                                end)();
                            end;
                        end;
                    end;
                    workspace.ChildAdded:Connect(function(v104) --[[ Line: 571 ]]
                        -- upvalues: v103 (copy)
                        if v104.Name == workspace.WorkspaceVals.mname.Value then
                            v103(v104);
                        end;
                    end);
                    local l_workspace_FirstChild_2 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                    if l_workspace_FirstChild_2 then
                        v103(l_workspace_FirstChild_2);
                    end;
                    return;
                end;
            end
        }, 
        {
            npc = "Snowman", 
            data = "InteractionConditional,bauble,Collect 20 Bauble Charges,20", 
            reward = "item,Top of Tree", 
            dialogue = {
                start = {
                    {
                        "Now that you have the staff, you can use it to collect Baubles and charge the sleigh.", 
                        nil, 
                        {
                            15557207728, 
                            0, 
                            4.65
                        }
                    }, 
                    {
                        "Have you noticed any glowing stars appearing sometimes? Those are where baubles can be found.", 
                        nil, 
                        {
                            15557207728, 
                            4.65, 
                            5.81
                        }
                    }, 
                    {
                        "When you find a glowing star, use the Bauble staff when you're near it, and it will extract a bauble.", 
                        nil, 
                        {
                            15557207728, 
                            10.46, 
                            5.95
                        }
                    }, 
                    {
                        "Some baubles are more powerful than others and will charge the staff with even more power!", 
                        nil, 
                        {
                            15557207728, 
                            16.41, 
                            4.94
                        }
                    }, 
                    {
                        "Gather 20 charges and that should be enough to power the sleigh.", 
                        nil, 
                        {
                            15557207728, 
                            21.35, 
                            3.55
                        }
                    }
                }, 
                mid = {
                    {
                        "Found enough Baubles yet?", 
                        nil, 
                        {
                            15557207728, 
                            24.9, 
                            1.79
                        }
                    }
                }, 
                finish = {
                    {
                        "You have enough charges! Yay!", 
                        nil, 
                        {
                            15557207728, 
                            26.69, 
                            2.18
                        }
                    }
                }
            }, 
            hint = "Find glowing stars in minigames and use the Bauble Staff to extract Baubles from them"
        }, 
        {
            npc = "Snowman", 
            data = "InteractionConditional,sleighCharge,Charge Santa's Sleigh,20", 
            reward = "item,Snow Fiend", 
            dialogue = {
                start = {
                    {
                        "Now that you have 20 charges, use the staff near the sleigh to charge it up.", 
                        nil, 
                        {
                            15557207573, 
                            0, 
                            4
                        }
                    }
                }, 
                mid = {
                    {
                        "The sleigh is right there what are you doing all you have to do is stand near it and use the staff to unload the charges do it, do it now!", 
                        nil, 
                        {
                            15557207573, 
                            4, 
                            6.73
                        }
                    }
                }, 
                finish = {
                    {
                        "You did it! Now I can take the sleigh and the presents back to santa! You saved Christmas, kind stranger!", 
                        nil, 
                        {
                            15557207573, 
                            10.73, 
                            6.4
                        }
                    }, 
                    {
                        "Before I go, I must reward you for your help! I will leave this magic sack of presents in my place.", 
                        nil, 
                        {
                            15557207573, 
                            17.13, 
                            5.88
                        }
                    }, 
                    {
                        "It is full of super cool items that are all yours. You just need to charge it up with some baubles. No more questions okay thank you bye!", 
                        nil, 
                        {
                            15557207573, 
                            23.01, 
                            7.8
                        }
                    }
                }
            }, 
            hint = "Use the Bauble Staff near Santa's Sleigh to charge it up", 
            triggerStart = function(v106) --[[ Line: 631 ]] --[[ Name: triggerStart ]]
                local l_quests_0 = player:WaitForChild("Misc"):WaitForChild("quests");
                local _ = player:WaitForChild("Misc"):WaitForChild("sackcharge");
                local l_SleighRig_2 = lobbyQuestStuff.Sets.SleighRig;
                if v106[1] == 7 and v106[2] < 20 and v106[2] ~= -1 then
                    l_SleighRig_2.PrimaryPart.Attachment.counter.Enabled = true;
                    l_SleighRig_2.PrimaryPart.Attachment.counter.label.Text = 20 - v106[2];
                end;
                local v110 = nil;
                v110 = l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 641 ]]
                    -- upvalues: l_quests_0 (copy), v106 (ref), v110 (ref), l_SleighRig_2 (copy)
                    v106 = http:JSONDecode(l_quests_0.Value)[script.Name];
                    if v106[1] > 7 or v106[2] == 20 or v106[2] == -1 then
                        v110:Disconnect();
                        l_SleighRig_2.PrimaryPart.Attachment.counter.Enabled = false;
                        local l_Sound_4 = Instance.new("Sound");
                        l_Sound_4.SoundId = "rbxassetid://3997124966";
                        l_Sound_4.PlaybackSpeed = 3;
                        l_Sound_4.RollOffMaxDistance = 200;
                        l_Sound_4.Playing = true;
                        game:GetService("Debris"):AddItem(l_Sound_4, 2);
                        l_Sound_4.Parent = l_SleighRig_2.PrimaryPart;
                        l_SleighRig_2.Body.firePoint.fx:Emit(50);
                        l_SleighRig_2.Body.firePoint.Bubble:Emit(5);
                        return;
                    else
                        l_SleighRig_2.PrimaryPart.Attachment.counter.label.Text = 20 - v106[2];
                        local v112 = l_SleighRig_2.Body.ping:Clone();
                        v112.Name = "snd";
                        v112.PlaybackSpeed = 0.7 + v106[2] / 20 * 1.1 + (math.random() - 0.5) * 0.05;
                        v112.Playing = true;
                        v112.Parent = l_SleighRig_2.Body;
                        game:GetService("Debris"):AddItem(v112, 2);
                        return;
                    end;
                end);
            end, 
            trigger = function(v113) --[[ Line: 667 ]] --[[ Name: trigger ]]
                local l_SleighRig_3 = lobbyQuestStuff.Sets.SleighRig;
                l_SleighRig_3.PrimaryPart.Attachment.counter.Enabled = false;
                l_SleighRig_3.Body.Transparency = 1;
                l_SleighRig_3.Sack1.Transparency = 1;
                l_SleighRig_3.Sack2.Transparency = 1;
                local l_Snowman_0 = lobbyQuestStuff.NPCs:WaitForChild("Snowman");
                l_Snowman_0:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                for _, v117 in next, l_Snowman_0:GetChildren() do
                    if v117:IsA("BasePart") and v117.Name ~= "HumanoidRootPart" then
                        v117.Transparency = 1;
                    end;
                end;
                task.spawn(function() --[[ Line: 684 ]]
                    -- upvalues: v113 (copy), l_SleighRig_3 (ref)
                    if not v113 then
                        local l_SleighRig2_0 = script.stuff.SleighRig2;
                        local l_Model_0 = l_SleighRig2_0.Model;
                        l_Model_0.MagicLeft.IceTrail.Enabled = true;
                        l_Model_0.MagicRight.IceTrail.Enabled = true;
                        local _ = l_SleighRig2_0.SeatedSnowman;
                        local l_Body_0 = l_Model_0.Body;
                        local _ = l_Body_0.Velocity.unit + l_Body_0.CFrame.lookVector;
                        local l_BodyGyro_0 = Instance.new("BodyGyro");
                        l_BodyGyro_0.MaxTorque = Vector3.new(1e999, 1e999, 1e999, 0);
                        l_BodyGyro_0.P = 1000;
                        l_BodyGyro_0.CFrame = l_Body_0.CFrame;
                        l_BodyGyro_0.Parent = l_Body_0;
                        local v124 = Instance.new("BodyVelocity", l_Body_0);
                        v124.maxForce = Vector3.new(1e999, 1e999, 1e999, 0);
                        v124.velocity = Vector3.new();
                        v124.P = 5000;
                        l_SleighRig2_0.Parent = lobbyQuestStuff.Sets;
                        l_Body_0.Anchored = false;
                        l_Body_0.sleighBells:Play();
                        local v125 = nil;
                        do
                            local l_v125_0 = v125;
                            local _ = function(v127, v128) --[[ Line: 710 ]] --[[ Name: getClosestWaypoint ]]
                                -- upvalues: l_v125_0 (ref)
                                local v129 = nil;
                                local v130 = 999;
                                for _, v132 in next, v128 do
                                    local l_magnitude_0 = (v127 - v132.Position).magnitude;
                                    if l_magnitude_0 < v130 and (not l_v125_0 or v132.Position.Y > l_v125_0.Position.Y) then
                                        v130 = l_magnitude_0;
                                        v129 = v132;
                                    end;
                                end;
                                l_v125_0 = v129;
                                return v129;
                            end;
                            local l_l_Body_0_0 = l_Body_0 --[[ copy: 3 -> 10 ]];
                            local l_l_Model_0_0 = l_Model_0 --[[ copy: 1 -> 11 ]];
                            task.spawn(function() --[[ Line: 724 ]]
                                -- upvalues: l_l_Body_0_0 (copy), v124 (copy), l_BodyGyro_0 (copy), l_l_Model_0_0 (copy)
                                local l_Path_0 = script.stuff.Path;
                                for v138 = 1, #l_Path_0:GetChildren() do
                                    repeat
                                        local v139 = l_Path_0["p" .. v138].Position - l_l_Body_0_0.Position;
                                        local v140 = math.min(100, math.sqrt(v139.magnitude) * 10);
                                        local l_magnitude_1 = v124.velocity.magnitude;
                                        local v142 = nil;
                                        v142 = if l_magnitude_1 < v140 then math.min(v140, l_magnitude_1 + 0.8333333333333334) else math.max(v140, l_magnitude_1 - 0.8333333333333334);
                                        v124.velocity = v139.unit * v142;
                                        l_BodyGyro_0.CFrame = CFrame.new(l_l_Body_0_0.Position, l_l_Body_0_0.Position + v139.unit) * CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966);
                                        task.wait(0.03333333333333333);
                                    until (l_l_Body_0_0.Position - l_Path_0["p" .. v138].Position).magnitude < 5;
                                end;
                                l_l_Model_0_0:Destroy();
                            end);
                            task.wait(2);
                        end;
                    end;
                    l_SleighRig_3 = lobbyQuestStuff.Sets.BigSack;
                    local l_sackcharge_1 = player.Misc.sackcharge;
                    local v144 = require(l_SleighRig_3.items);
                    l_SleighRig_3.PrimaryPart.Transparency = 0;
                    local l_Mesh_0 = l_SleighRig_3.PrimaryPart.Mesh;
                    local l_Scale_0 = l_Mesh_0.Scale;
                    if not v113 then
                        local l_min_0 = math.min;
                        l_Mesh_0.Scale = Vector3.new();
                        local l_l_min_0_0 = l_min_0 --[[ copy: 4 -> 9 ]];
                        task.spawn(function() --[[ Line: 763 ]]
                            -- upvalues: l_l_min_0_0 (copy), l_Mesh_0 (copy), l_Scale_0 (copy), l_SleighRig_3 (ref)
                            local v149 = 0;
                            local v150 = 0;
                            while v149 < 1 do
                                v149 = l_l_min_0_0(1, v149 + v150 / 1.5);
                                l_Mesh_0.Scale = l_Scale_0 * v149;
                                l_Mesh_0.Offset = Vector3.new(0, 0, -(1 - v149) * 2.5);
                                v150 = step:Wait();
                            end;
                            l_SleighRig_3.PrimaryPart.effect.Enabled = true;
                            local l_Sound_5 = Instance.new("Sound");
                            l_Sound_5.SoundId = "rbxassetid://3997124966";
                            l_Sound_5.PlaybackSpeed = 3;
                            l_Sound_5.RollOffMaxDistance = 200;
                            l_Sound_5.Playing = true;
                            l_Sound_5.Parent = l_SleighRig_3.PrimaryPart;
                            game:GetService("Debris"):AddItem(l_Sound_5, 2);
                            l_SleighRig_3.PrimaryPart.firePoint.fx:Emit(50);
                            l_SleighRig_3.PrimaryPart.firePoint.Bubble:Emit(5);
                        end);
                    else
                        l_SleighRig_3.PrimaryPart.effect.Enabled = true;
                    end;
                    local v152 = v144.getNextItem(player);
                    if v152 then
                        l_SleighRig_3.PrimaryPart.Attachment.counter.Enabled = l_sackcharge_1.Value ~= -1;
                        l_SleighRig_3.PrimaryPart.Attachment.counter.label.Text = v152[2] == 2500 and "???" or v152[2] - l_sackcharge_1.Value;
                        l_sackcharge_1:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 792 ]]
                            -- upvalues: v152 (ref), v144 (copy), l_sackcharge_1 (copy), l_SleighRig_3 (ref), l_Mesh_0 (copy), l_Scale_0 (copy)
                            v152 = v144.getNextItem(player);
                            if not v152 or l_sackcharge_1.Value == v152[2] or l_sackcharge_1.Value == -1 then
                                l_SleighRig_3.PrimaryPart.Attachment.counter.Enabled = false;
                                if l_sackcharge_1.Value == -1 then
                                    local l_Sound_6 = Instance.new("Sound");
                                    l_Sound_6.SoundId = "rbxassetid://3997124966";
                                    l_Sound_6.PlaybackSpeed = 3;
                                    l_Sound_6.RollOffMaxDistance = 200;
                                    l_Sound_6.Playing = true;
                                    l_Sound_6.Parent = l_SleighRig_3.PrimaryPart;
                                    game:GetService("Debris"):AddItem(l_Sound_6, 2);
                                    l_SleighRig_3.PrimaryPart.firePoint.fx:Emit(50);
                                    l_SleighRig_3.PrimaryPart.firePoint.Bubble:Emit(5);
                                    if not v152 then
                                        l_SleighRig_3.PrimaryPart.effect.Enabled = false;
                                        l_SleighRig_3.PrimaryPart.VFX.Enabled = true;
                                        local l_min_1 = math.min;
                                        local v155 = 0;
                                        local v156 = 0;
                                        while v155 < 1 do
                                            v155 = l_min_1(1, v155 + v156 / 1.5);
                                            l_Mesh_0.Scale = l_Scale_0 * (1 - v155);
                                            l_Mesh_0.Offset = Vector3.new(0, 0, -v155 * 2.5);
                                            l_SleighRig_3.PrimaryPart.VFX.Rate = (1 - v155) * 250;
                                            v156 = step:Wait();
                                        end;
                                        l_SleighRig_3.PrimaryPart.VFX.Enabled = false;
                                    end;
                                end;
                                return;
                            else
                                if v152 then
                                    l_SleighRig_3.PrimaryPart.Attachment.counter.label.Text = v152[2] == 2500 and "???" or v152[2] - l_sackcharge_1.Value;
                                    local v157 = l_SleighRig_3.PrimaryPart.ping:Clone();
                                    v157.Name = "snd";
                                    v157.PlaybackSpeed = 0.7 + l_sackcharge_1.Value / v152[2] * 1.1 + (math.random() - 0.5) * 0.05;
                                    v157.Playing = true;
                                    v157.Parent = l_SleighRig_3.PrimaryPart;
                                    game:GetService("Debris"):AddItem(v157, 2);
                                    l_SleighRig_3.PrimaryPart.Attachment.counter.Enabled = true;
                                end;
                                return;
                            end;
                        end);
                    else
                        l_SleighRig_3.PrimaryPart.effect.Enabled = false;
                        l_SleighRig_3.PrimaryPart.Mesh.Scale = Vector3.new();
                    end;
                end);
            end
        }
    }
};