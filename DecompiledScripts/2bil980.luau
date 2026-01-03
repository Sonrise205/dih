http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
stuff = script:WaitForChild("stuff");
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
return {
    Module = stuff, 
    Title = "Rescue Party", 
    LevelRequirement = 0, 
    StartingFunc = function(...) --[[ Line: 17 ]] --[[ Name: StartingFunc ]]
        local l_Azarctic_0 = lobbyQuestStuff.NPCs:WaitForChild("Azarctic");
        local l_NPC_0 = l_Azarctic_0:WaitForChild("NPC");
        azarAnim = Instance.new("Animator", l_NPC_0):LoadAnimation(l_Azarctic_0:WaitForChild("Cry"));
        azarAnim.Looped = true;
        azarAnim:Play();
        l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
        local l_epicBalloons_0 = lobbyQuestStuff.Sets:WaitForChild("epicBalloons");
        for _, v4 in next, {
            l_epicBalloons_0:WaitForChild("epicBalloom1"), 
            l_epicBalloons_0:WaitForChild("epicBalloom2"), 
            l_epicBalloons_0:WaitForChild("epicBalloom3"), 
            l_epicBalloons_0:WaitForChild("epicBalloom4"), 
            l_epicBalloons_0:WaitForChild("epicBalloom5"), 
            l_epicBalloons_0:WaitForChild("epicBalloom6")
        } do
            local l_Ballast_0 = v4:WaitForChild("Ballast");
            l_Ballast_0:WaitForChild("RopeConstraint").Visible = false;
            l_Ballast_0:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
        end;
        localother = workspace.Lobby:WaitForChild("localother");
    end, 
    Items = {
        itemname = "imageid"
    }, 
    Steps = {
        {
            npc = "Azarctic", 
            data = "ItemMinigame,Epic balloon,100,6", 
            reward = "points,100", 
            dialogue = {
                start = {
                    {
                        "Cor blimey! What am I going to do? This is not EPIC at all!", 
                        "Tantrum"
                    }, 
                    {
                        "What's the matter? Well, I set up all these decorations for the big 2 billion update. But it is just not EPIC enough!", 
                        "Sad"
                    }, 
                    {
                        "I lost the EPIC balloons, the confetti cannons are broken and my Pinata bat was stolen!", 
                        "Confused"
                    }, 
                    {
                        "You what? You will help me?! Streuth, you're a life saver! We better get started right away!", 
                        "Jumping Cheer"
                    }, 
                    {
                        "Okay, let's start with the EPIC balloons! I got quite carried away and I lost them while playing some EPIC minigames.", 
                        "Thinking"
                    }, 
                    "If you play some EPIC minigames, you should come across them. Can you find all 6 and then bring them back to me?"
                }, 
                mid = {
                    {
                        "Play some EPIC minigames and find all 6 EPIC balloons.", 
                        "Confused"
                    }
                }, 
                finish = {
                    {
                        "You found them! This is most fortuitous!", 
                        "Jumping Cheer"
                    }
                }
            }, 
            hint = "Find 6 Epic Balloons in minigames", 
            triggerStart = function(_) --[[ Line: 71 ]] --[[ Name: triggerStart ]]
                local l_Azarctic_1 = lobbyQuestStuff.NPCs:WaitForChild("Azarctic");
                local l_NPC_1 = l_Azarctic_1:WaitForChild("NPC");
                local v9 = Instance.new("Animator", l_NPC_1);
                azarAnim:Stop();
                azarAnim = v9:LoadAnimation(l_Azarctic_1:WaitForChild("Idle"));
                azarAnim.Looped = true;
                azarAnim:Play();
            end, 
            trigger = function(v10, v11) --[[ Line: 80 ]] --[[ Name: trigger ]]
                local v12 = http:JSONDecode(v11[3]);
                local l_epicBalloons_1 = lobbyQuestStuff.Sets.epicBalloons;
                if not v10 then

                end;
                for _, v15 in next, {
                    l_epicBalloons_1:WaitForChild("epicBalloom1"), 
                    l_epicBalloons_1:WaitForChild("epicBalloom2"), 
                    l_epicBalloons_1:WaitForChild("epicBalloom3"), 
                    l_epicBalloons_1:WaitForChild("epicBalloom4"), 
                    l_epicBalloons_1:WaitForChild("epicBalloom5"), 
                    l_epicBalloons_1:WaitForChild("epicBalloom6")
                } do
                    if v11[1] > 2 or v12[v15.Name] then
                        local v16 = script.stuff.balloon:Clone();
                        local l_bloon_0 = v16.bloon;
                        local l_Part_0 = v16.Part;
                        local l_Ballast_1 = v15:WaitForChild("Ballast");
                        local l_RopeConstraint_0 = l_Ballast_1:WaitForChild("RopeConstraint");
                        l_bloon_0.CFrame = l_Ballast_1.CFrame * CFrame.Angles((math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.5) + Vector3.new(0, 10, 0, 0);
                        l_RopeConstraint_0.Attachment1 = l_bloon_0.Bot;
                        l_RopeConstraint_0.Visible = true;
                        l_bloon_0.AlignPosition.Attachment1 = l_Ballast_1.TargetA;
                        l_bloon_0.AlignOrientation.Attachment1 = l_Ballast_1.TargetA;
                        l_bloon_0.Transparency = 0;
                        l_bloon_0.CanCollide = true;
                        l_bloon_0.Anchored = false;
                        l_Part_0.face1.Transparency = 0.75;
                        l_Part_0.face2.Transparency = 0.75;
                        v16.Parent = v15;
                        l_Ballast_1:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                    end;
                end;
            end
        }, 
        {
            npc = "Azarctic", 
            data = "InteractionConditional,epicBalloons,Tie down Epic Balloons,6", 
            reward = "item,Epic Balloon", 
            dialogue = {
                start = {
                    "Now that you have recovered the EPIC balloons, they must be tied down. Conveniently, I have already placed all the ballasts around the lobby!", 
                    "Walk around the lobby and tie down all the EPIC balloons to the red ballasts."
                }, 
                mid = {
                    {
                        "Walk around the lobby and tie down all the EPIC balloons to the red ballasts.", 
                        "Confused"
                    }
                }, 
                finish = {
                    {
                        "That was easy, wasn't it?!", 
                        "Jumping Cheer"
                    }
                }
            }, 
            hint = "Tie down all 6 Epic Balloons in the lobby", 
            triggerStart = function(v21) --[[ Line: 129 ]] --[[ Name: triggerStart ]]
                local l_clamp_0 = math.clamp;
                local l_inOutSine_0 = require(game.ReplicatedStorage.Easing).inOutSine;
                local v24 = http:JSONDecode(v21[3]);
                local l_epicBalloons_2 = lobbyQuestStuff.Sets.epicBalloons;
                for _, v27 in next, {
                    l_epicBalloons_2:WaitForChild("epicBalloom1"), 
                    l_epicBalloons_2:WaitForChild("epicBalloom2"), 
                    l_epicBalloons_2:WaitForChild("epicBalloom3"), 
                    l_epicBalloons_2:WaitForChild("epicBalloom4"), 
                    l_epicBalloons_2:WaitForChild("epicBalloom5"), 
                    l_epicBalloons_2:WaitForChild("epicBalloom6")
                } do
                    if v21[1] == 2 and not v24[v27.Name] then
                        local l_Ballast_2 = v27:WaitForChild("Ballast");
                        l_Ballast_2:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
                        local v29 = script.stuff.FXFloor:Clone();
                        v29.CFrame = l_Ballast_2.CFrame - Vector3.new(0, l_Ballast_2.Size.Y / 2 + v29.Size.Y / 2, 0);
                        v29.Name = "ffx";
                        local l_AFX_0 = v29.AFX;
                        tweenservice:Create(l_AFX_0, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                            Position = Vector3.new(0, 20, 0, 0)
                        }):Play();
                        local l_Beam_0 = v29.Beam;
                        l_Beam_0.Enabled = true;
                        local l_Gui_0 = v29.Gui;
                        local l_ImageLabel_0 = l_Gui_0.ImageLabel;
                        l_Gui_0.Enabled = true;
                        v29.Parent = l_Ballast_2;
                        coroutine.wrap(function() --[[ Line: 152 ]]
                            -- upvalues: v29 (copy), l_clamp_0 (copy), l_inOutSine_0 (copy), l_Beam_0 (copy), l_ImageLabel_0 (copy)
                            local v34 = 0;
                            local _ = 0.025;
                            local v36 = 1;
                            while v29.Parent do
                                v34 = v34 + v36 * 0.02;
                                local v37 = l_clamp_0(v34 % 2, 0, 2);
                                local v38 = v37 > 1 and 1 - (v37 - 1) or v37;
                                v37 = l_inOutSine_0(v38, 0, 1, 1);
                                l_Beam_0.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, v37 * 0.2 + 0.75, 0), 
                                    NumberSequenceKeypoint.new(1, v37 * 0.2 + 0.75, 0)
                                });
                                l_ImageLabel_0.ImageTransparency = v37 * 0.3 + 0.6;
                                v36 = step:Wait() / 0.025;
                            end;
                        end)();
                    end;
                end;
            end, 
            trigger = function(v39, _) --[[ Line: 169 ]] --[[ Name: trigger ]]
                if v39 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "Azarctic", 
            data = "BuyItem,Metal Detector,1", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    {
                        "This party is already getting EPIC! Now we must mend the confetti cannons!", 
                        "Jumping Cheer"
                    }, 
                    {
                        "I don't know how I managed it, but every single one of them exploded and dislodged a cog! I couldn't find any of them!", 
                        "Confused"
                    }, 
                    {
                        "We need something that will help us find them... Something like a... Metal Detector!", 
                        "Thinking"
                    }, 
                    "Luckily there is one being sold in the shop right now! Go and buy one and we can get started on finding those cogs."
                }, 
                mid = {
                    {
                        "Buy a Metal Detector so you can use it to find those cogs!", 
                        "Confused"
                    }
                }, 
                finish = {
                    {
                        "You have it!", 
                        "Jumping Cheer"
                    }
                }
            }, 
            hint = "Buy a Metal Detector from the shop", 
            trigger = function(v41, _) --[[ Line: 196 ]] --[[ Name: trigger ]]
                if v41 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "Azarctic", 
            data = "Item,Cog,5", 
            reward = "points,500", 
            dialogue = {
                start = {
                    "Now that you have the Metal Detector, you can use it around the lobby to find the cogs.", 
                    "Equip the gear and follow its nose to all 5 cogs!"
                }, 
                mid = {
                    {
                        "Use the Metal Detector you bought and find those 5 Cogs in the lobby.", 
                        "Confused"
                    }
                }, 
                finish = {
                    {
                        "That didn't take too long!", 
                        "Jumping Cheer"
                    }
                }
            }, 
            hint = "Use the Metal Detector to find 5 Cogs in the lobby", 
            trigger = function(v43, v44) --[[ Line: 221 ]] --[[ Name: trigger ]]
                local v45 = http:JSONDecode(v44[3]);
                local l_Canno_0 = lobbyQuestStuff.Sets.Canno;
                if not v43 then

                end;
                for _, v48 in next, {
                    l_Canno_0:WaitForChild("cannon1"), 
                    l_Canno_0:WaitForChild("cannon2"), 
                    l_Canno_0:WaitForChild("cannon3"), 
                    l_Canno_0:WaitForChild("cannon4"), 
                    l_Canno_0:WaitForChild("cannon5")
                } do
                    if v44[1] > 5 or v45[v48.Name] then
                        local l_PrimaryPart_0 = v48.PrimaryPart;
                        l_PrimaryPart_0.afx.smoke.Enabled = false;
                        l_PrimaryPart_0:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                    end;
                end;
            end
        }, 
        {
            npc = "Azarctic", 
            data = "InteractionConditional,cannon,Repair confetti cannons,5", 
            reward = "item,Epic Popper", 
            dialogue = {
                start = {
                    "Now that you have the Cogs, you can install them and mend all the confetti cannons!", 
                    "Go around the lobby and repair all the cannons, and we're halfway to saving this whole party!"
                }, 
                mid = {
                    {
                        "What you after then? Go repair the confetti cannons with those Cogs you found!", 
                        "Confused"
                    }
                }, 
                finish = {
                    {
                        "Absolutely spiffing! Confetti is already raining from the sky!", 
                        "Jumping Cheer"
                    }
                }
            }, 
            hint = "Repair all the confetti cannons in the lobby", 
            triggerStart = function(v50) --[[ Line: 256 ]] --[[ Name: triggerStart ]]
                local l_clamp_1 = math.clamp;
                local l_inOutSine_1 = require(game.ReplicatedStorage.Easing).inOutSine;
                local v53 = http:JSONDecode(v50[3]);
                local l_Canno_1 = lobbyQuestStuff.Sets.Canno;
                for _, v56 in next, {
                    l_Canno_1:WaitForChild("cannon1"), 
                    l_Canno_1:WaitForChild("cannon2"), 
                    l_Canno_1:WaitForChild("cannon3"), 
                    l_Canno_1:WaitForChild("cannon4"), 
                    l_Canno_1:WaitForChild("cannon5")
                } do
                    if v50[1] == 5 and not v53[v56.Name] then
                        local l_PrimaryPart_1 = v56.PrimaryPart;
                        l_PrimaryPart_1:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
                        local v58 = script.stuff.FXFloor:Clone();
                        v58.CFrame = l_PrimaryPart_1.CFrame - Vector3.new(0, l_PrimaryPart_1.Size.Y / 2 + v58.Size.Y / 2, 0);
                        v58.Name = "ffx";
                        local l_AFX_1 = v58.AFX;
                        tweenservice:Create(l_AFX_1, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                            Position = Vector3.new(0, 20, 0, 0)
                        }):Play();
                        local l_Beam_1 = v58.Beam;
                        l_Beam_1.Enabled = true;
                        local l_Gui_1 = v58.Gui;
                        local l_ImageLabel_1 = l_Gui_1.ImageLabel;
                        l_Gui_1.Enabled = true;
                        v58.Parent = l_PrimaryPart_1;
                        coroutine.wrap(function() --[[ Line: 279 ]]
                            -- upvalues: v58 (copy), l_clamp_1 (copy), l_inOutSine_1 (copy), l_Beam_1 (copy), l_ImageLabel_1 (copy)
                            local v63 = 0;
                            local _ = 0.025;
                            local v65 = 1;
                            while v58.Parent do
                                v63 = v63 + v65 * 0.02;
                                local v66 = l_clamp_1(v63 % 2, 0, 2);
                                local v67 = v66 > 1 and 1 - (v66 - 1) or v66;
                                v66 = l_inOutSine_1(v67, 0, 1, 1);
                                l_Beam_1.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, v66 * 0.2 + 0.75, 0), 
                                    NumberSequenceKeypoint.new(1, v66 * 0.2 + 0.75, 0)
                                });
                                l_ImageLabel_1.ImageTransparency = v66 * 0.3 + 0.6;
                                v65 = step:Wait() / 0.025;
                            end;
                        end)();
                    end;
                end;
            end, 
            trigger = function(v68, _) --[[ Line: 296 ]] --[[ Name: trigger ]]
                if v68 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "Azarctic", 
            data = "ItemMinigameSpecific,Pinata Bat_Note,Flee the Facility,100,1", 
            reward = "points,500", 
            dialogue = {
                start = {
                    {
                        "Now then, the final thing. Probably the most important of them all! I NEED TO GET MY PINATA BAT BACK!", 
                        "Sad"
                    }, 
                    {
                        "That no good Dr. Thanatos stole it from me while I was having fun playing the EPIC minigame: Flee the Facility!", 
                        "Tantrum"
                    }, 
                    {
                        "I'm too frightened to face him again! I don't remember what facility it was...but can you go to one of his facilities and get it back for me?!", 
                        "Confused"
                    }
                }, 
                mid = {
                    {
                        "How goes the search for my Pinata Bat? It should be in the minigame: Flee the Facility.", 
                        "Confused"
                    }
                }, 
                finish = {
                    {
                        "That doesn't look like my bat...", 
                        "Confused"
                    }
                }
            }, 
            hint = "Find the Pinata Bat in the Flee the Facility minigame", 
            trigger = function(v70, _) --[[ Line: 322 ]] --[[ Name: trigger ]]
                if v70 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "Azarctic", 
            data = "InteractionConditional,Note,Find Chest in Lobby,1", 
            reward = "choice,2", 
            dialogue = {
                start = {
                    "This note you found was written by Dr. Thanatos, my bat is hidden in a chest somewhere in the lobby. Figures he wouldn't make it easy...", 
                    "He's left a clue: \"At the foot of the place where a beacon guides those lost at sea.\"", 
                    "Hmm... I can't work it out. Can you understand it? If you do, can you go and look for the chest? Talk to me if you need the clue again."
                }, 
                mid = {
                    {
                        "The clue reads: \"At the foot of the place where a beacon guides those lost at sea.\"", 
                        "Confused"
                    }
                }, 
                finish = {
                    {
                        "Another note?! Perposterous!!", 
                        "Tantrum"
                    }
                }
            }, 
            hint = "Find the hidden chest in the lobby using Azarctic's clue", 
            triggerStart = function(_) --[[ Line: 348 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.Sets.Chest.PrimaryPart.promptInteract.Enabled = true;
            end, 
            trigger = function(v73, _) --[[ Line: 352 ]] --[[ Name: trigger ]]
                if not v73 then

                end;
                lobbyQuestStuff.Sets.Chest.PrimaryPart.promptInteract.Enabled = false;
            end
        }, 
        {
            npc = "Azarctic", 
            data = "ItemMinigameCustom,Chest Key,25,1", 
            reward = "item,Billion Trail", 
            dialogue = {
                start = {
                    {
                        "AGH! WHEN WILL THE NIGHTMARE END?!! We have to find the key to the chest to open it and get my Pinata Bat back!", 
                        "Tantrum"
                    }, 
                    "Dr. Thanatos wrote that he buried it in a minigame, and we'll have to work out which! Looks like you'll need your Metal Detector again.", 
                    "We're almost done! Go and play some minigames and use the Metal Detector until you find the key to the chest."
                }, 
                mid = {
                    {
                        "Go and play some minigames and use the Metal Detector until you find the key to the chest.", 
                        "Confused"
                    }
                }, 
                finish = {
                    {
                        "You found it! Miraculous!!", 
                        "Jumping Cheer"
                    }
                }
            }, 
            hint = "Use the Metal Detector in minigames to find the Chest Key", 
            trigger = function(v75, _) --[[ Line: 380 ]] --[[ Name: trigger ]]
                if v75 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "Azarctic", 
            data = "Item,Pinata Bat,1", 
            reward = "item,Pinata Bat", 
            dialogue = {
                start = {
                    "Now that you have the key, you can use it to unlock the chest!", 
                    "Go back to the chest you found, unlock it and get my Pinata Bat back!"
                }, 
                mid = {
                    {
                        "Go back to the chest you found, unlock it and get my Pinata Bat back!", 
                        "Confused"
                    }
                }, 
                finish = {
                    {
                        "YOU FOUND IT!! I am complete once again! Oh happy days! Jolly good show!", 
                        "Jumping Cheer"
                    }, 
                    {
                        "...", 
                        "Thinking"
                    }, 
                    "You know what, you've done so much to help me out. Why don't you have it? My final gift to you!", 
                    {
                        "Thank you ever so much for helping me and playing these EPIC minigames! We're all grateful that you're here. HAPPY 2 BILLION!!", 
                        "Salute"
                    }
                }
            }, 
            hint = "Open the chest by the lighthouse and obtain the Pinata Bat", 
            triggerStart = function(_) --[[ Line: 408 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.Sets.Chest.PrimaryPart.promptInteract.Enabled = true;
            end, 
            trigger = function(v78, _) --[[ Line: 412 ]] --[[ Name: trigger ]]
                if not v78 then

                end;
                lobbyQuestStuff.Sets.Chest.PrimaryPart.promptInteract.Enabled = false;
                local l_Azarctic_2 = lobbyQuestStuff.NPCs:WaitForChild("Azarctic");
                l_Azarctic_2:WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = false;
                local l_NPC_2 = l_Azarctic_2:WaitForChild("NPC");
                local v82 = Instance.new("Animator", l_NPC_2);
                azarAnim:Stop();
                azarAnim = v82:LoadAnimation(l_Azarctic_2:WaitForChild("Dance"));
                azarAnim.Looped = true;
                azarAnim:Play();
            end
        }
    }
};