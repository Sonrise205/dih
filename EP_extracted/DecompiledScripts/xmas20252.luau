http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
debris = game:GetService("Debris");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage:WaitForChild("Inventory"));
NPC = "Yeti";
return {
    Title = NPC .. "'s Favour", 
    LevelRequirement = 0, 
    StartingFunc = function(...) --[[ Line: 87 ]] --[[ Name: StartingFunc ]]
        local l_NPC_0 = lobbyQuestStuff.NPCs:WaitForChild(NPC):WaitForChild("NPC");
        local _ = Instance.new("Animator", l_NPC_0);
        l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
        localother = workspace.Lobby:WaitForChild("localother");
        task.spawn(function() --[[ Line: 96 ]]
            game:GetService("ContentProvider"):PreloadAsync(script:WaitForChild("stuff"):GetChildren());
        end);
        local v2 = nil;
        local l_multifunction_0 = script.stuff.multifunction;
        local l_roomRemote_0 = script.stuff.roomRemote;
        l_multifunction_0.OnClientEvent:Connect(function(v5, v6) --[[ Line: 103 ]]
            -- upvalues: v2 (ref), l_multifunction_0 (copy)
            if v5 == "createPortal" then
                local v7 = script.stuff.portals[v6.id .. "Portal"]:Clone();
                v2 = v7;
                local l_PrimaryPart_0 = v7.PrimaryPart;
                local l_countdown_0 = l_PrimaryPart_0.Parent.floorPart.countdown;
                l_countdown_0.Enabled = true;
                local l_TextLabel_0 = l_countdown_0.TextLabel;
                l_TextLabel_0.Text = "30";
                local l_touchpart_0 = v7.touchpart;
                local _ = l_touchpart_0.destination.Value;
                local _ = l_PrimaryPart_0.CFrame:ToObjectSpace(l_touchpart_0.CFrame);
                local v14 = nil;
                local v15 = nil;
                v14 = l_touchpart_0.Touched:Connect(function(v16) --[[ Line: 117 ]]
                    -- upvalues: v15 (ref), l_multifunction_0 (ref)
                    if not v15 and player.Character and v16:IsDescendantOf(player.Character) then
                        v15 = true;
                        l_multifunction_0:FireServer("portal");
                        task.wait(1);
                        v15 = false;
                    end;
                end);
                v7.Parent = workspace.Stuff;
                debris:AddItem(v7, 30);
                local v17 = tick();
                local v18 = nil;
                repeat
                    v18 = tick();
                    l_TextLabel_0.Text = math.ceil(30 - (v18 - v17));
                    task.wait(0.1);
                until not v7.Parent or v18 - v17 >= 30;
                v14:Disconnect();
                return;
            else
                if v5 == "clearPortal" and v2 then
                    v2:Destroy();
                end;
                return;
            end;
        end);
        l_roomRemote_0.OnClientInvoke = function(v19, v20) --[[ Line: 145 ]]
            if v19 == "runRoom" then
                local l_Character_0 = player.Character;
                local l_tag_0 = v20.tag;
                return require(v20.module)(player, l_Character_0, l_tag_0);
            else
                return;
            end;
        end;
        local l_IceRoom_0 = lobbyQuestStuff:WaitForChild("Sets"):WaitForChild("IceRoom");
        for _, v25 in ipairs(l_IceRoom_0:GetDescendants()) do
            if v25:IsA("BasePart") and v25.Transparency < 1 then
                v25:SetAttribute("OriginalTransparency", v25.Transparency);
                v25.Transparency = 1;
            end;
        end;
        local l_WorkshopRoom_0 = lobbyQuestStuff:WaitForChild("Sets"):WaitForChild("WorkshopRoom");
        for _, v28 in ipairs(l_WorkshopRoom_0:GetDescendants()) do
            if v28:IsA("BasePart") and v28.Transparency < 1 then
                v28:SetAttribute("OriginalTransparency", v28.Transparency);
                v28.Transparency = 1;
            end;
        end;
        rig = lobbyQuestStuff.Sets.GiftGlobe;
        local l_ProximityPrompt_0 = rig.PrimaryPart:FindFirstChildOfClass("ProximityPrompt");
        local l_xmas2025Baubles_0 = player.Misc.xmas2025Baubles;
        if not inventory.getawarded(player, "Living Snowball") then
            local v31 = workspace.WorkspaceVals.catalog["Living Snowball"];
            rig.PrimaryPart.itemPoint.counter.Enabled = true;
            rig.PrimaryPart.itemPoint.counter.ImageLabel.Image = "rbxassetid://" .. v31.pic.Value;
            local v32 = l_xmas2025Baubles_0.Value >= 1000;
            rig.PrimaryPart.counterPoint.counter.Enabled = true;
            rig.PrimaryPart.counterPoint.counter.label.Text = l_xmas2025Baubles_0.Value .. " / 1000";
            rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v32 and Color3.new(0.25, 1, 0.25) or Color3.new(1, 1, 1);
            l_ProximityPrompt_0.Enabled = v32;
            local v33 = nil;
            do
                local l_v33_0 = v33;
                l_v33_0 = player.Misc.inventory:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 183 ]]
                    -- upvalues: l_v33_0 (ref), l_ProximityPrompt_0 (copy)
                    if inventory.getawarded(player, "Living Snowball") then
                        l_v33_0:Disconnect();
                        local v35 = rig.PrimaryPart.ping:Clone();
                        v35.Name = "snd";
                        v35.PlaybackSpeed = 2 + (math.random() - 0.5) * 0.2;
                        v35.Playing = true;
                        v35.Parent = rig.PrimaryPart;
                        game:GetService("Debris"):AddItem(v35, 2);
                        rig.PrimaryPart.itemPoint.Bubble:Emit(5);
                        rig.PrimaryPart.itemPoint.fx:Emit(50);
                        rig.PrimaryPart.counterPoint.counter.Enabled = false;
                        rig.PrimaryPart.itemPoint.counter.Enabled = false;
                        rig.PrimaryPart.itemPoint.VFX.Enabled = false;
                        l_ProximityPrompt_0.Enabled = false;
                    end;
                end);
                l_xmas2025Baubles_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 201 ]]
                    -- upvalues: l_xmas2025Baubles_0 (copy), l_ProximityPrompt_0 (copy)
                    if not inventory.getawarded(player, "Living Snowball") then
                        local v36 = l_xmas2025Baubles_0.Value >= 1000;
                        rig.PrimaryPart.counterPoint.counter.label.Text = l_xmas2025Baubles_0.Value .. " / 1000";
                        rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v36 and Color3.new(0.2, 1, 0.2) or Color3.new(1, 1, 1);
                        l_ProximityPrompt_0.Enabled = v36;
                    end;
                end);
            end;
        else
            rig.PrimaryPart.counterPoint.counter.Enabled = false;
            rig.PrimaryPart.itemPoint.counter.Enabled = false;
            rig.PrimaryPart.itemPoint.VFX.Enabled = false;
            l_ProximityPrompt_0.Enabled = false;
        end;
    end, 
    Steps = {
        {
            npc = NPC, 
            data = "Interaction,bat,Find the Crazed Elf,1", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    {
                        "Henlo, human. This bad time for friend speak. Unless you cans help me?"
                    }, 
                    {
                        "Me icy bat gone. Very good for hits thing with. Me left for one second and gones! Me thinks the Crazed Elf tooks it!"
                    }, 
                    {
                        "You cans help me find it, yes?! You helpful human! Me thanks! I will stand heres and look for it, yes. You goes talk to Crazed Elf!"
                    }
                }, 
                mid = {
                    {
                        "You goes find my bat, yes? Me not sure where is... Me thinks Crazed Elf has it!"
                    }
                }, 
                finish = {
                    {
                        "Me see no bat! But wait, you know where is?"
                    }
                }
            }, 
            hint = "Find the Yeti's Bat from the Crazed Elf in the Lobby"
        }, 
        {
            npc = NPC, 
            data = "Interaction,bat,Find Yeti's Bat in Monster Melee,1", 
            reward = "item,Wooden Dreidel", 
            dialogue = {
                start = {
                    {
                        "Scary ice golem has it? Frosting Warble? Why he has? Very well, human. You goes gets it from scary golem!"
                    }, 
                    {
                        "Me reckons you can summon him by playing minigames. Looks for glowy eye crystals, they summons him!"
                    }
                }, 
                mid = {
                    {
                        "Scary Ice Golem has it? Why he has? Very well, human. You goes gets it from scary golem!"
                    }
                }, 
                finish = {
                    {
                        "You founds my icy bat! Many thanks, human! Here, take this thing I made! Have goods holidays, yes?"
                    }
                }
            }, 
            hint = "Find the Yeti's bat by winning Monster Melee - Frostenwarden. If you have no choices left, play minigames and collect the Crystal Eye to queue the minigame.", 
            serverTriggerStart = function(_, _, v39) --[[ Line: 253 ]] --[[ Name: serverTriggerStart ]]
                if not v39 then

                end;
            end, 
            trigger = function(v40, _) --[[ Line: 258 ]] --[[ Name: trigger ]]
                local v42 = lobbyQuestStuff.NPCs:WaitForChild(NPC);
                v42:WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
                if not v40 then

                end;
                task.spawn(function() --[[ Line: 269 ]]
                    -- upvalues: v42 (copy)
                    v42:WaitForChild("Handle").Transparency = 0;
                end);
            end, 
            triggerServerEnd = function(v43, _, _) --[[ Line: 273 ]] --[[ Name: triggerServerEnd ]]
                require(game.ReplicatedStorage.Inventory).setbadge(v43, "Abominable Christmas");
            end
        }
    }
};