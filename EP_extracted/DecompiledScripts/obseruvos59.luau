http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
stuff = script:WaitForChild("stuff");
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
lvl = 12;
return {
    Module = stuff, 
    Title = "Odd Treasure Hunt", 
    StartingFunc = function(...) --[[ Line: 17 ]] --[[ Name: StartingFunc ]]
        local l_Level_0 = game.Players.LocalPlayer:WaitForChild("leaderstats"):WaitForChild("Level");
        local l_promptTalk_0 = lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk");
        if l_Level_0.Value < lvl then
            l_promptTalk_0.Enabled = false;
            return;
        else
            l_promptTalk_0.Enabled = true;
            return;
        end;
    end, 
    Requirement = lvl, 
    Steps = {
        {
            npc = "Odd Old Man", 
            data = "Item,Squid pirate head,1", 
            reward = "points,200", 
            dialogue = {
                start = {
                    "It's here... Just out of reach... I will find it...", 
                    "Oh, hello there, young one! I didn't see you there. Say, you seem to know your way around this place. Care to help an old man out?", 
                    "I am looking for...a particular piece of treasure. I have travelled further than you can imagine, and I have tracked it to here.", 
                    "I found a secret lair, hidden by a sliding stone door, but it requires a key. I know how to get the key, but I cannot acquire it alone.", 
                    "I need specific organic material to create it... But I am far too frail to acquire them. That's where you come in!", 
                    "I need you to find Squid, Bones, Spiders and Honey. We will then use these materials to forge the key.", 
                    "You can start by finding me a Squid pirate head. You can get one by vanquishing the undead in the minigame: Undead Aboard"
                }, 
                mid = {
                    "Get me a Squid pirate head in the minigame: Undead Aboard. You may need to kill a few of them to get it."
                }, 
                finish = {
                    "Well done!"
                }
            }, 
            hint = "Obtain a Squid pirate head by killing the enemies in Undead Aboard", 
            triggerStart = function(_) --[[ Line: 145 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
            end, 
            trigger = function(v3) --[[ Line: 150 ]] --[[ Name: trigger ]]
                if not v3 then

                end;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "ItemMinigame,Pest Hammer,35,1", 
            reward = "item,Pest Hammer", 
            dialogue = {
                start = {
                    "Did you see any large spiders while getting that squid head? We'll need quite a few of those...dead of course.", 
                    "First, you need something to dispatch them with. They are big spiders, so you'll need something big to crush them with!", 
                    "To my knowledge, there is a large Pest Hammer in one of these minigames... Go and play some until you find it. Then we can continue."
                }, 
                mid = {
                    "Look for a Pest Hammer in minigames. You may need to play a lot of them until you find it."
                }, 
                finish = {
                    "Excellent!"
                }
            }, 
            hint = "Find a Pest Hammer in minigames", 
            triggerStart = function(_) --[[ Line: 175 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
            end, 
            trigger = function(v5) --[[ Line: 180 ]] --[[ Name: trigger ]]
                if not v5 then

                end;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "Item,Big Spider,5", 
            reward = "points,500", 
            dialogue = {
                start = {
                    "You have it! Now comes the fun part for you, I'm sure.", 
                    "Go into the minigames and smash the big spiders with the Pest Hammer as you find them. I need five in total."
                }, 
                mid = {
                    "Go into the minigames and smash the big spiders with the Pest Hammer until you have five."
                }, 
                finish = {
                    "Well done! I am impressed with your continued performance."
                }
            }, 
            hint = "Use the Pest Hammer to smash the big spiders in minigames", 
            triggerStart = function(_) --[[ Line: 205 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "BuyItem,Big Flower,1", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    "Now for the honey... Have you noticed that large beehive nearby? We can gather the honey from there... We just need to distract the bees.", 
                    "We don't want them stinging you! You'll need a Big Flower to draw them out... After which you can collect the honey into a bottle.", 
                    "There is a Big Flower on sale in the shop right now! If you can afford it, buy it so you can use it."
                }, 
                mid = {
                    "Buy the Big Flower from the shop, we need it to distract the bees and collect their honey."
                }, 
                finish = {
                    "Very good."
                }
            }, 
            hint = "Buy the Big Flower from the shop", 
            triggerStart = function(_) --[[ Line: 229 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
            end, 
            trigger = function(v8) --[[ Line: 234 ]] --[[ Name: trigger ]]
                if not v8 then

                end;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "Item,Bottle of Honey,1", 
            reward = "points,200", 
            dialogue = {
                start = {
                    "Now that you have the Big Flower, go to the beehive in the lobby and drop it nearby. While the bees are distracted, take the honey."
                }, 
                mid = {
                    "Go to the beehive in the lobby and use the Big Flower to distract the bees. Take the honey before they return!"
                }, 
                finish = {
                    "Ahh, the sweet smell of freshly harvested honey!"
                }
            }, 
            hint = "Find the beehive in the lobby and use the Big Flower to collect the honey", 
            triggerStart = function(_) --[[ Line: 258 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.Sets.Beehive.promptPart.promptInteract.Enabled = true;
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
            end, 
            trigger = function(v10, _) --[[ Line: 266 ]] --[[ Name: trigger ]]
                if not v10 then

                end;
                lobbyQuestStuff.Sets.Beehive.promptPart.promptInteract.Enabled = false;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "ItemChecklist,bones,Find 5 Hidden Bones,5", 
            reward = "points,600", 
            dialogue = {
                start = {
                    "We are close... Just one more material I need... Bones.", 
                    "There are some hidden away in minigames, and hidden well they are... You will need to keep your eyes wide open while looking.", 
                    "I will provide you a checklist of all the minigames I think there could be bones, to make things easier for you.", 
                    "You can view this checklist by hovering over or tapping the question mark on the right in the Objectives window."
                }, 
                mid = {
                    "Use the checklist and find for me 5 sets of bones."
                }, 
                finish = {
                    "Incredible. We have everything we need... I am so close..."
                }
            }, 
            hint = "Play the minigames listed below to find the hidden bones", 
            triggerStart = function(_) --[[ Line: 295 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
            end, 
            trigger = function(v13) --[[ Line: 300 ]] --[[ Name: trigger ]]
                if not v13 then

                end;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "ItemChecklist,key,Obtain the Lair Key,5", 
            reward = "item,Watchful Eye", 
            dialogue = {
                start = {
                    "Now you must take all these materials and use them to forge the key in the secret lair.", 
                    "There is a hidden chamber nearby, the entrance is hidden in a bush, next to the main building.", 
                    "Find it, and in there you will see four basins. Place each of the materials in them, and a new key will be forged."
                }, 
                mid = {
                    "Find the secret chamber, underneath a bush next to the main building, and use the basins inside to obtain the key."
                }, 
                finish = {
                    "The key! It worked!"
                }
            }, 
            hint = "Find the secret chamber hidden beneath a bush next to the main building, and obtain the Lair key", 
            triggerStart = function(v14) --[[ Line: 326 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
                local v15 = 0;
                local v16 = http:JSONDecode(v14[3]);
                local l_keySummon_0 = lobbyQuestStuff.Sets.keySummon;
                for v18, v19 in next, {
                    l_keySummon_0:WaitForChild("pedestala"), 
                    l_keySummon_0:WaitForChild("pedestalb"), 
                    l_keySummon_0:WaitForChild("pedestalc"), 
                    l_keySummon_0:WaitForChild("pedestald")
                } do
                    if v14[1] == 7 and (not v16[v18] or not v16[v18].Completed) then
                        v19.PrimaryPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
                    else
                        local l_PrimaryPart_0 = v19.PrimaryPart;
                        l_PrimaryPart_0:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                        l_PrimaryPart_0.filled.Value = true;
                        v15 = v15 + 1;
                        if v14[1] == 7 and v14[2] < 5 then
                            local l_Value_0 = l_PrimaryPart_0.model.Value;
                            if l_Value_0:IsA("Model") then
                                for _, v23 in next, l_Value_0:GetChildren() do
                                    v23.Transparency = 0;
                                end;
                            else
                                l_Value_0.Transparency = 0;
                            end;
                        end;
                    end;
                end;
                if v15 ~= 4 or v14[1] ~= 7 or v14[2] == 4 then

                end;
            end, 
            trigger = function(v24) --[[ Line: 362 ]] --[[ Name: trigger ]]
                local v25 = if not v24 then lobbyQuestStuff.Sets.keySummon else lobbyQuestStuff.Sets.keySummon;
                for _, v27 in next, {
                    v25:WaitForChild("pedestala"), 
                    v25:WaitForChild("pedestalb"), 
                    v25:WaitForChild("pedestalc"), 
                    v25:WaitForChild("pedestald")
                } do
                    v27.PrimaryPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                end;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "Interaction,secretLair,Find Secret Lair entrance,1", 
            reward = "choice,2", 
            dialogue = {
                start = {
                    "You have the key, now you can access the secret lair. It is near the cannon. Go there and find the keyhole.", 
                    "Once you find it, insert the key. The door will open, and you will meet me inside."
                }, 
                mid = {
                    "Find the entrance to the secret lair by the cannon, and open it."
                }, 
                finish = {
                    "This is it... We made it.. I'd guess this place hasn't been visited for hundreds of years!"
                }
            }, 
            hint = "Find the entrance to the secret lair by the cannon", 
            triggerStart = function(v28) --[[ Line: 396 ]] --[[ Name: triggerStart ]]
                local v29 = lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man");
                v29:WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
                if v28[1] > 8 or v28[2] == 1 then
                    v29.PrimaryPart.CFrame = lobbyQuestStuff.Sets.OOMLoc.CFrame;
                    local l_cavedoor2_0 = workspace.Lobby.QuestStuff.Sets:WaitForChild("cavedoor2");
                    l_cavedoor2_0:WaitForChild("button");
                    l_cavedoor2_0:WaitForChild("door");
                    coroutine.wrap(function() --[[ Line: 406 ]]
                        -- upvalues: l_cavedoor2_0 (copy)
                        local l_Sound_0 = Instance.new("Sound");
                        l_Sound_0.SoundId = "rbxassetid://7091681359";
                        l_Sound_0.Volume = 1.5;
                        l_Sound_0.Parent = l_cavedoor2_0.button;
                        l_Sound_0:Play();
                        task.wait(5);
                        l_Sound_0:Destroy();
                    end)();
                    task.wait(0.15);
                    local l_Sound_1 = Instance.new("Sound");
                    l_Sound_1.SoundId = "rbxassetid://7094487131";
                    l_Sound_1.Volume = 0;
                    l_Sound_1.RollOffMaxDistance = 50;
                    l_Sound_1.RollOffMode = Enum.RollOffMode.Linear;
                    l_Sound_1.Looped = true;
                    l_Sound_1.Parent = l_cavedoor2_0.door;
                    l_Sound_1:Play();
                    tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                        Volume = 0.2
                    }):Play();
                    tweenservice:Create(l_cavedoor2_0.door, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
                        CFrame = l_cavedoor2_0.door.CFrame * CFrame.new(0, -0.3, 0)
                    }):Play();
                    task.wait(0.7);
                    tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                        Volume = 0
                    }):Play();
                    task.wait(1);
                    tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                        Volume = 0.3
                    }):Play();
                    tweenservice:Create(l_cavedoor2_0.door, TweenInfo.new(5, Enum.EasingStyle.Linear), {
                        CFrame = l_cavedoor2_0.door.CFrame * CFrame.new(0, 0, 9.1)
                    }):Play();
                    task.wait(5);
                    tweenservice:Create(l_Sound_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                        Volume = 0
                    }):Play();
                    task.wait(5);
                    l_Sound_1:Stop();
                    l_Sound_1:Destroy();
                    return;
                else
                    lobbyQuestStuff.Sets:WaitForChild("cavedoor2"):WaitForChild("button"):WaitForChild("promptInteract").Enabled = true;
                    return;
                end;
            end, 
            trigger = function(v33) --[[ Line: 442 ]] --[[ Name: trigger ]]
                if v33 then

                end;
                lobbyQuestStuff.Sets:WaitForChild("cavedoor2"):WaitForChild("button"):WaitForChild("promptInteract").Enabled = false;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "ItemChecklist,bosses,Defeat all 3 Colossal Assault bosses,3", 
            reward = "points,1000", 
            dialogue = {
                start = {
                    "There is a lot to take in here, I know. But stay focused. Do you see that spherical object with a strange sceptre inside it?", 
                    "That sceptre will lead us to the lost treasure I am searching for... It is securely locked, but there is a way to open it.", 
                    "You see the three pedestals in front of it? We must place particular items to activate the locking mechanism.", 
                    "These are not easy items to acquire... You must defeat the three colossal titans to acquire them!", 
                    "We need Arbigrok's horn, Volcanon's fist and the E.M.K. Core from Colossal Assault. Think you can get those?", 
                    "I will hand you a checklist to keep you focused. Good luck!"
                }, 
                mid = {
                    "Defeat the three Colossal Assault bosses and take their items."
                }, 
                finish = {
                    "You did it! Most impressive..."
                }
            }, 
            hint = "Defeat the 3 Colossal Assault bosses and obtain their items to retrieve the Otherworldly Sceptre", 
            triggerStart = function(_) --[[ Line: 477 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "ItemChecklist,sceptre,Obtain Otherworldly Sceptre,4", 
            reward = "item,Otherworldly Sceptre", 
            dialogue = {
                start = {
                    "Now that you have all three boss items, place them on the pedestals. And take the sceptre!"
                }, 
                mid = {
                    "Place all three boss items on the pedestals, and take the sceptre."
                }, 
                finish = {
                    "You...you have it. I can taste the treasure!"
                }
            }, 
            hint = "Place the 3 items on the pedestals and take the Otherworldly Sceptre", 
            triggerStart = function(v35) --[[ Line: 499 ]] --[[ Name: triggerStart ]]
                local l_inOutQuad_0 = require(game.ReplicatedStorage:WaitForChild("Easing")).inOutQuad;
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
                local v37 = 0;
                local v38 = http:JSONDecode(v35[3]);
                local l_bossPedestals_0 = lobbyQuestStuff.Sets:WaitForChild("bossPedestals");
                for v40, v41 in next, {
                    l_bossPedestals_0:WaitForChild("pedestala"), 
                    l_bossPedestals_0:WaitForChild("pedestalb"), 
                    l_bossPedestals_0:WaitForChild("pedestalc")
                } do
                    if v35[1] == 10 and (not v38[v40] or not v38[v40].Completed) then
                        v41.PrimaryPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
                    else
                        local l_PrimaryPart_1 = v41.PrimaryPart;
                        l_PrimaryPart_1:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                        v37 = v37 + 1;
                        local l_model_0 = v41.model;
                        if l_model_0:IsA("Model") then
                            for _, v45 in next, l_model_0:GetChildren() do
                                v45.Transparency = 0;
                            end;
                        else
                            l_model_0.Transparency = 0;
                        end;
                        l_PrimaryPart_1.filled.Value = true;
                        v41.line.Color = Color3.new(0.3, 1, 0.3);
                    end;
                end;
                if v37 == 3 and v35[1] == 10 and v35[2] == 3 then
                    task.wait(5);
                    local l_min_0 = math.min;
                    local l_device_0 = workspace.Lobby.secretLair.case.device;
                    local l_Union2_0 = l_device_0.Union2;
                    local l_CFrame_0 = l_Union2_0.CFrame;
                    local l_dome2_0 = l_device_0.dome2;
                    local v51 = l_Union2_0.CFrame:ToObjectSpace(l_dome2_0.CFrame);
                    local v52 = l_CFrame_0 * CFrame.Angles(0, -3.141592653589793, 0);
                    local v53 = 0;
                    local v54 = 0;
                    while v54 < 1 do
                        v54 = l_min_0(1, v54 + v53 / 6);
                        l_Union2_0.CFrame = l_CFrame_0:Lerp(v52, l_inOutQuad_0(v54, 0, 1, 1));
                        l_dome2_0.CFrame = l_Union2_0.CFrame * v51;
                        v53 = step:Wait();
                    end;
                    l_device_0.Model.Handle.promptInteract.Enabled = true;
                    return;
                else
                    if v35[1] > 10 or v35[2] == 5 then
                        local l_min_1 = math.min;
                        local l_device_1 = workspace.Lobby.secretLair.case.device;
                        local l_Union2_1 = l_device_1.Union2;
                        local l_CFrame_1 = l_Union2_1.CFrame;
                        local l_dome2_1 = l_device_1.dome2;
                        local v60 = l_Union2_1.CFrame:ToObjectSpace(l_dome2_1.CFrame);
                        local v61 = l_CFrame_1 * CFrame.Angles(0, -3.141592653589793, 0);
                        local v62 = 0;
                        local v63 = 0;
                        while v63 < 1 do
                            v63 = l_min_1(1, v63 + v62 / 0.6);
                            l_Union2_1.CFrame = l_CFrame_1:Lerp(v61, l_inOutQuad_0(v63, 0, 1, 1));
                            l_dome2_1.CFrame = l_Union2_1.CFrame * v60;
                            v62 = step:Wait();
                        end;
                        l_device_1.Model.Handle.Transparency = 1;
                        l_device_1.Model.Handle.RightGripAttachment.Aura.Enabled = false;
                        for _, v65 in next, l_device_1:GetChildren() do
                            if v65.Name == "Node" then
                                for _, v67 in next, v65:GetChildren() do
                                    if v67.Name == "Beam" then
                                        v67.Enabled = false;
                                    elseif v67.Name == "Attachment" then
                                        for _, v69 in next, v67:GetChildren() do
                                            v69.Enabled = false;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    return;
                end;
            end
        }, 
        {
            npc = "Odd Old Man", 
            data = "Item,Odd Old Man's Treasure,1", 
            reward = "item,Big Friendly Bee", 
            dialogue = {
                start = {
                    "You have the sceptre, but do you know how to use it? Let me show you...", 
                    "When you hold it, you will notice a counter. This is the sceptre's charge... You can charge it by winning minigames while it is equipped.", 
                    "Now, were you wondering what that big horn over there was for? You can power it with the sceptre.", 
                    "With enough charges, the horn will shout out to the void! And call the Overseers...", 
                    "When they arrive, you must enter their realm, and all treasure you find is yours! However, there is one more thing you could do for me...", 
                    "The treasure I mentioned, can you get it for me? It won't look valuable to you, but it will stand out. Like it doesn't belong there...", 
                    "Find it... Take it by any means necessary... And bring it to me... I must have it..."
                }, 
                mid = {
                    "Use the Otherworldly Sceptre to power the horn here. It will summon the Overseers...then you can take whatever treasure you find."
                }, 
                finish = {
                    "T-That's it... You found it! I... I have no words... You cannot fathom how long I have been searching for this...", 
                    "I am eternally grateful for everything you have done, but now I must hurry back to my homeland.", 
                    "Take this as a final gift from me... A big friendly critter to keep you company! Long life, young one..."
                }
            }, 
            hint = "Use the Overseer Sceptre, charged by winning minigames, to summon the Overseers and recover the treasure for the Odd Old Man", 
            triggerStart = function(_) --[[ Line: 612 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man"):WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = true;
            end, 
            trigger = function(v71) --[[ Line: 617 ]] --[[ Name: trigger ]]
                local v72 = lobbyQuestStuff.NPCs:WaitForChild("Odd Old Man");
                v72:WaitForChild("HumanoidRootPart"):WaitForChild("promptTalk").Enabled = false;
                if not v71 then
                    local l_HumanoidRootPart_0 = v72.HumanoidRootPart;
                    l_HumanoidRootPart_0.Sound:Play();
                    l_HumanoidRootPart_0.VFX:Emit(50);
                    l_HumanoidRootPart_0.PE:Emit(1);
                    l_HumanoidRootPart_0.ParticleEmitter:Emit(40);
                    task.wait(0.6);
                    utl.hideNPC(v72);
                    return;
                else
                    utl.hideNPC(v72);
                    return;
                end;
            end
        }
    }
};