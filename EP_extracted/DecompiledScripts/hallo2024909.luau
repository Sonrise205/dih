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
    Title = "Soul Extractor", 
    LevelRequirement = 0, 
    StartingFunc = function(...) --[[ Line: 17 ]] --[[ Name: StartingFunc ]]
        local l_NPC_0 = lobbyQuestStuff.NPCs:WaitForChild("Strange Witch"):WaitForChild("NPC");
        local _ = Instance.new("Animator", l_NPC_0);
        l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
        lobbyQuestStuff.Sets.Cauldron.FX.Souls.Enabled = false;
        localother = workspace.Lobby:WaitForChild("localother");
        local l_Handle_0 = lobbyQuestStuff.Sets:WaitForChild("ghostChest"):WaitForChild("Handle");
        l_Handle_0:WaitForChild("PointLight").Enabled = false;
        l_Handle_0.Transparency = 1;
        l_Handle_0.CanCollide = false;
        lobbyQuestStuff.Sets:WaitForChild("hallowedBasin").honey.Transparency = 1;
    end, 
    Items = {
        itemname = "imageid"
    }, 
    Steps = {
        {
            npc = "Strange Witch", 
            data = "ItemChecklist,ingredients,Obtain 3 Ingredients in minigames,3", 
            reward = "points,100", 
            dialogue = {
                start = {
                    "Well, well, well, what do we have here, deary? A young adventurer, I presume?", 
                    "Just in time for a spooky little quest! Hhehehehehehe!", 
                    "I have a special task for you, deary. You see, I'm in a bit of a bind. I'm a witch on a mission, and I need your help to find something... precious.", 
                    "Something that was stolen by those wandering souls. They've taken my ingredients! And I simply must have them to brew a special potion", 
                    "A potion that will reveal a hidden ghostly chest filled with treasures. Oh, the secrets it holds!", 
                    "I can't tell you why I want this treasure. It's a witch's secret, you know. But if you help me, I promise I'll make it worth your while, deary.", 
                    "Find the 3 ingredients I require, and you will see the power of my spooky magic! Hehehehehehe!"
                }, 
                mid = {
                    "Find the 3 ingredients I require, and you will see the power of my spooky magic! Hehehehehehe!"
                }, 
                finish = {
                    "You youngsters take your time, don't you? My head was starting to rot!"
                }
            }, 
            hint = "Play some minigames and find all 3 ingredients", 
            triggerStart = function(_) --[[ Line: 70 ]] --[[ Name: triggerStart ]]

            end, 
            trigger = function(v4, v5) --[[ Line: 73 ]] --[[ Name: trigger ]]
                local _ = http:JSONDecode(v5[3]);
                if not v4 then

                end;
                local l_Cauldron_0 = lobbyQuestStuff.Sets.Cauldron;
                l_Cauldron_0.Col.Transparency = 0.7;
                l_Cauldron_0.Dip.Transparency = 0;
                l_Cauldron_0.Dip.PointLight.Enabled = true;
                l_Cauldron_0.Dip.VFX.Enabled = true;
                l_Cauldron_0.Col.Ghosts.Enabled = true;
            end
        }, 
        {
            npc = "Strange Witch", 
            data = "BuyItem,Soul Lantern,1", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    "The next ingredients you must find were stolen by one of those pesky coloured souls wandering around! What a handful they are...", 
                    "You'll need a Soul Lantern to capture those mischievous Souls and take back what once was mine!", 
                    "Luckily for us, deary, there's a special sale happening in this spooky realm today, and I heard that a peculiar vendor has Soul Lanterns for a bargain!", 
                    "Go and buy one, and return to me. Then you will find for me the last of the ingredients I need..."
                }, 
                mid = {
                    "Get the lantern, deary."
                }, 
                finish = {
                    "Now, deary, this is where the fun begins..."
                }
            }, 
            hint = "Buy a Soul Lantern from the Gear section of shop", 
            trigger = function(v8, _) --[[ Line: 107 ]] --[[ Name: trigger ]]
                if v8 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "Strange Witch", 
            data = "Item,Doman Flower,Obtain Doman Flower from Green Soul,1", 
            reward = "points,250", 
            dialogue = {
                start = {
                    "With your Soul Lantern in-hand, find for me a Doman Flower from the Green Souls wandering around the lobby.", 
                    "Once you have it, deary. Bring it to me!"
                }, 
                mid = {
                    "Those Doman Flowers aren't going to find themselves deary! Find Green Souls in the lobby and use the Soul Lantern!"
                }, 
                finish = {
                    "Ah! Very good, deary!"
                }
            }, 
            hint = "Find a Green Soul wandering the lobby and use the Soul Lantern to capture it and retrieve the stolen Doman Flower.", 
            serverTriggerStart = function(_, _) --[[ Line: 132 ]] --[[ Name: serverTriggerStart ]]

            end, 
            triggerStart = function(_) --[[ Line: 135 ]] --[[ Name: triggerStart ]]

            end
        }, 
        {
            npc = "Strange Witch", 
            data = "Interaction,cauldron,Use the Cauldron,1", 
            reward = "item,Vampiric Epic faces", 
            dialogue = {
                start = {
                    "And that's one ingredient closer to the final mixutre! Throw it into the Cauldron, deary. And I will instruct you next.", 
                    "The concoction will be DEATHLY! Hehehehehhe!"
                }, 
                mid = {
                    "Do it."
                }, 
                finish = {
                    "Hehhhehehehe! What a ghastly stench!"
                }
            }, 
            hint = "Use the cauldron next to the Strange Witch to complete the concoction", 
            serverTriggerStart = function(_, _) --[[ Line: 155 ]] --[[ Name: serverTriggerStart ]]

            end, 
            triggerStart = function(_) --[[ Line: 158 ]] --[[ Name: triggerStart ]]
                workspace.Lobby.QuestStuff.Sets.Cauldron.FX.promptInteract.Enabled = true;
            end, 
            trigger = function(_, _) --[[ Line: 162 ]] --[[ Name: trigger ]]
                workspace.Lobby.QuestStuff.Sets.Cauldron.FX.promptInteract.Enabled = false;
            end
        }, 
        {
            npc = "Strange Witch", 
            data = "ItemChecklist,souls2,Find Bones from Souls in Minigames,3", 
            reward = "points,250", 
            dialogue = {
                start = {
                    "The final ingredients I need are of a bony nature! The souls that stole them seem to have retreated into the minigames.", 
                    "There are different kinds of souls that roam minigames. Red, Yellow and Blue. They will each have the different bones I require!", 
                    "Find them, and the treasure will be within reach! HEhehehheehe!"
                }, 
                mid = {
                    "Find and capture a Red, Yellow and Blue soul in minigames. And bring the stolen bones to me!"
                }, 
                finish = {
                    "Ah ha! You are turning out to be my favourite honourary grandchild, deary!"
                }
            }, 
            hint = "Find and capture a Red, Yellow and Blue Soul in minigames using the Soul Lantern, and retrieve the stolen bones from them.", 
            serverTriggerStart = function(_, _) --[[ Line: 185 ]] --[[ Name: serverTriggerStart ]]

            end, 
            triggerStart = function(_) --[[ Line: 188 ]] --[[ Name: triggerStart ]]

            end
        }, 
        {
            npc = "Strange Witch", 
            data = "Item,Foul Flask,Use the Cauldron and obtain Foul Flask,1", 
            reward = "item,Epic Pumpkin", 
            dialogue = {
                start = {
                    "Finally, throw these bones into the mixture. Take this flask, and scoop the foul liquid up for me, deary.", 
                    "Bring the Foul Flask to me, and I will tell you where this mysterious phantom chest resides!"
                }, 
                mid = {
                    "Go on, deary."
                }, 
                finish = {
                    "HEEhehehehhehe! You have it, deary!"
                }
            }, 
            hint = "Use the cauldron next to the Strange Witch and retrieve the Foul Flask", 
            serverTriggerStart = function(_, _) --[[ Line: 208 ]] --[[ Name: serverTriggerStart ]]

            end, 
            triggerStart = function(_) --[[ Line: 211 ]] --[[ Name: triggerStart ]]
                workspace.Lobby.QuestStuff.Sets.Cauldron.FX.promptInteract.Enabled = true;
            end, 
            trigger = function(_) --[[ Line: 215 ]] --[[ Name: trigger ]]
                workspace.Lobby.QuestStuff.Sets.Cauldron.FX.promptInteract.Enabled = false;
            end
        }, 
        {
            npc = "Strange Witch", 
            data = "Interaction,basin,Pour Foul Flask into the Basin,1", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    "The ghostly chest is hidden near a flight of stairs, in front of a building of paintings... But you will not see it...", 
                    "You will find a tall basin nearby. Pour the foul liquid into it, and the chest will be revealed!"
                }, 
                mid = {
                    "The ghostly chest is hidden near a flight of stairs, in front of a building of paintings... But you will not see it...", 
                    "You will find a tall basin nearby. Pour the foul liquid into it, and the chest will be revealed!"
                }, 
                finish = {
                    "Ah, of course it is locked, deary! Did you expect it to be that easy? HEhehehhe!"
                }
            }, 
            hint = "Find the Basin in the lobby and pour the Foul Flask liquid into it.", 
            serverTriggerStart = function(_, _) --[[ Line: 238 ]] --[[ Name: serverTriggerStart ]]

            end, 
            triggerStart = function(v27) --[[ Line: 241 ]] --[[ Name: triggerStart ]]
                local l_clamp_0 = math.clamp;
                local l_inOutSine_0 = require(game.ReplicatedStorage.Easing).inOutSine;
                local l_hallowedBasin_0 = lobbyQuestStuff.Sets:WaitForChild("hallowedBasin");
                l_hallowedBasin_0.basin.promptInteract.Enabled = true;
                if v27[1] == 7 and v27[2] < 1 then
                    local l_MeshPart_0 = l_hallowedBasin_0.MeshPart;
                    local v32 = script.stuff.FXFloor:Clone();
                    v32.CFrame = l_MeshPart_0.CFrame - Vector3.new(0, l_MeshPart_0.Size.Y / 2 + v32.Size.Y / 2, 0);
                    v32.Name = "ffx";
                    local l_AFX_0 = v32.AFX;
                    tweenservice:Create(l_AFX_0, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                        Position = Vector3.new(0, 20, 0, 0)
                    }):Play();
                    local l_Beam_0 = v32.Beam;
                    l_Beam_0.Enabled = true;
                    local l_Gui_0 = v32.Gui;
                    local l_ImageLabel_0 = l_Gui_0.ImageLabel;
                    l_Gui_0.Enabled = true;
                    v32.Parent = l_MeshPart_0;
                    coroutine.wrap(function() --[[ Line: 261 ]]
                        -- upvalues: v32 (copy), l_clamp_0 (copy), l_inOutSine_0 (copy), l_Beam_0 (copy), l_ImageLabel_0 (copy)
                        local v37 = 0;
                        local _ = 0.025;
                        local v39 = 1;
                        while v32.Parent do
                            v37 = v37 + v39 * 0.02;
                            local v40 = l_clamp_0(v37 % 2, 0, 2);
                            local v41 = v40 > 1 and 1 - (v40 - 1) or v40;
                            v40 = l_inOutSine_0(v41, 0, 1, 1);
                            l_Beam_0.Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, v40 * 0.2 + 0.75, 0), 
                                NumberSequenceKeypoint.new(1, v40 * 0.2 + 0.75, 0)
                            });
                            l_ImageLabel_0.ImageTransparency = v40 * 0.3 + 0.6;
                            v39 = step:Wait() / 0.025;
                        end;
                    end)();
                end;
            end, 
            trigger = function() --[[ Line: 277 ]] --[[ Name: trigger ]]
                local l_Handle_1 = lobbyQuestStuff.Sets:WaitForChild("ghostChest"):WaitForChild("Handle");
                l_Handle_1:WaitForChild("PointLight").Enabled = true;
                l_Handle_1.Transparency = 0.6;
                l_Handle_1.CanCollide = true;
                l_Handle_1.promptInteract.Enabled = true;
                local l_hallowedBasin_1 = lobbyQuestStuff.Sets:WaitForChild("hallowedBasin");
                l_hallowedBasin_1.honey.Transparency = 0;
                l_hallowedBasin_1.basin.promptInteract.Enabled = false;
                l_hallowedBasin_1.basin.Attachment.Beam.Enabled = true;
            end
        }, 
        {
            npc = "Strange Witch", 
            data = "Item,Ghostly Key,Find Purple Soul and obtain Ghostly key,1", 
            reward = "points,250", 
            dialogue = {
                start = {
                    "Now then, one more stolen good we require: The Ghostly Key!", 
                    "The big, bad purple one stole it from me! I am far too frail and important to challenge it...", 
                    "But you, deary, are more than able! The purple soul will be weary, but its presence will fervently be known!", 
                    "It will find its way into the lobby, but you must have patience... Once it arrives, bring some friends; it will be a great fight!", 
                    "Defeat the great purple phantom, and retrieve the Ghostly Key. Once you have it, the treasure is yours!"
                }, 
                mid = {
                    "Bide your time, deary, and wait for the Purple Soul to appear in the lobby. Defeat it, and retrieve for me the Ghostly Key!"
                }, 
                finish = {
                    "You did it, hehhhehehhe! Most impressive..."
                }
            }, 
            hint = "Wait for a Purple Soul to spawn in the lobby and use the Soul Lantern to capture it and obtain the Ghostly Key", 
            serverTriggerStart = function(_, _) --[[ Line: 311 ]] --[[ Name: serverTriggerStart ]]

            end, 
            triggerStart = function(_) --[[ Line: 314 ]] --[[ Name: triggerStart ]]

            end
        }, 
        {
            npc = "Strange Witch", 
            data = "Interaction,ghostlyChest,Open the Ghostly Chest,1", 
            reward = "item,Spider Flinger", 
            dialogue = {
                start = {
                    "Why are you standing here talking to me, deary?! Go and unlock that spooky chest and take its spooktacular loot!"
                }, 
                mid = {
                    "Why are you standing here talking to me, deary?! Go and unlock that spooky chest and take its spooktacular loot!"
                }, 
                finish = {
                    "HHehehhehehe!! The great hallowed blade is mine! HEEHEHEHHEHEhehehehehe!", 
                    "Oh, of course, deary. How could I forget? Your reward!", 
                    "Here, you youngsters like pranks, right? Take this...it's a device of my own making.", 
                    "It has brought many spooks and frights! And brought me many cackles! May it serve you well, deary.", 
                    "Run along now! I have business of my own to attend to. Oh, and Happy Halloween! HHEehehhehehhe!"
                }
            }, 
            hint = "Open the Ghostly Chest in the lobby and retrieve its loot.", 
            serverTriggerStart = function(_, _) --[[ Line: 337 ]] --[[ Name: serverTriggerStart ]]

            end, 
            triggerStart = function(_) --[[ Line: 340 ]] --[[ Name: triggerStart ]]
                lobbyQuestStuff.Sets:WaitForChild("ghostChest"):WaitForChild("Handle"):WaitForChild("promptInteract").Enabled = true;
            end, 
            trigger = function() --[[ Line: 345 ]] --[[ Name: trigger ]]
                lobbyQuestStuff.Sets:WaitForChild("ghostChest"):WaitForChild("Handle"):WaitForChild("promptInteract").Enabled = false;
                lobbyQuestStuff.NPCs:WaitForChild("Strange Witch"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
            end
        }
    }
};