http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
stuff = script:WaitForChild("stuff");
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
inventory = require(game.ReplicatedStorage.Inventory);
local l_clamp_0 = math.clamp;
local l_inOutSine_0 = require(game.ReplicatedStorage.Easing).inOutSine;
animationModule = stuff:WaitForChild("AnimationR6");
return {
    Module = stuff, 
    Title = "Anniversary Anxiety", 
    LevelRequirement = 0, 
    StartingFunc = function(_) --[[ Line: 23 ]] --[[ Name: StartingFunc ]]
        local v3 = lobbyQuestStuff.NPCs:WaitForChild("Epic Guy");
        local l_NPC_0 = v3:WaitForChild("NPC");
        l_NPC_0:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
        l_NPC_0:ChangeState(Enum.HumanoidStateType.Running);
        local v5 = animationModule:Clone();
        coroutine.wrap(require(v5))(v3, v5);
        l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
        task.spawn(function() --[[ Line: 33 ]]
            local v6 = {
                lobbyQuestStuff.NPCs:WaitForChild("Azarctic"), 
                lobbyQuestStuff.NPCs:WaitForChild("oredude"), 
                lobbyQuestStuff.NPCs:WaitForChild("Siriologist"), 
                lobbyQuestStuff.NPCs:WaitForChild("ShamelessShady"), 
                lobbyQuestStuff.NPCs:WaitForChild("worthyshiningkazoo"), 
                lobbyQuestStuff.NPCs:WaitForChild("MikaZombie1670")
            };
            for _, v8 in ipairs(v6) do
                local l_NPC_1 = v8:WaitForChild("NPC");
                l_NPC_1:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
                l_NPC_1:ChangeState(Enum.HumanoidStateType.Running);
                local v10 = animationModule:Clone();
                coroutine.wrap(require(v10))(v8, v10);
                l_NPC_1.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
            end;
        end);
        local v11 = {
            Color3.new(1, 0, 1), 
            Color3.new(1, 1, 0), 
            Color3.new(0, 1, 0), 
            Color3.new(0, 1, 1), 
            Color3.new(0, 0, 1), 
            Color3.new(1, 0, 0)
        };
        local function v22(v12) --[[ Line: 61 ]] --[[ Name: Minigame ]]
            -- upvalues: v11 (copy)
            local v13 = v12:WaitForChild("ionLocation", 10);
            if v13 then
                local v14 = v11[v13:GetAttribute("ID")];
                local l_crystal_0 = v13:WaitForChild("crystal");
                local l_core_0 = l_crystal_0:WaitForChild("core");
                local l_PointLight_0 = l_crystal_0:WaitForChild("PointLight");
                local l_Attachment_0 = l_crystal_0:WaitForChild("Attachment");
                local l_glow_0 = l_Attachment_0:WaitForChild("glow");
                local l_star_0 = l_Attachment_0:WaitForChild("star");
                l_crystal_0.Color = v14;
                l_core_0.Color = v14;
                l_PointLight_0.Color = v14;
                l_glow_0.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, v14), 
                    ColorSequenceKeypoint.new(1, v14)
                });
                l_star_0.Color = l_glow_0.Color;
                task.spawn(function() --[[ Line: 76 ]]
                    -- upvalues: v13 (copy)
                    local l_Weld_0 = v13:WaitForChild("Weld");
                    while v13.Parent do
                        tweenservice:Create(l_Weld_0, TweenInfo.new(0.6, Enum.EasingStyle.Linear), {
                            C0 = l_Weld_0.C0 * CFrame.Angles(0, 1, 0)
                        }):Play();
                        task.wait(0.5);
                    end;
                end);
                v13:WaitForChild("remote").OnClientEvent:Connect(function() --[[ Line: 84 ]]
                    -- upvalues: v13 (copy)
                    v13:Destroy();
                end);
            end;
        end;
        workspace.ChildAdded:Connect(function(v23) --[[ Line: 89 ]]
            -- upvalues: v22 (copy)
            if v23.Name == workspace.WorkspaceVals.mname.Value then
                v22(v23);
            end;
        end);
        local l_baubles_0 = workspace.Lobby:WaitForChild("baubles");
        for _, v26 in next, l_baubles_0:GetChildren() do
            v26.ChildAdded:Connect(function(v27) --[[ Line: 97 ]]
                -- upvalues: v11 (copy), v26 (copy)
                if v27.Name == player.Name then
                    local v28 = game.ReplicatedStorage.Creatures.ionLocation:Clone();
                    local v29 = v11[v27:GetAttribute("ID")];
                    local l_crystal_1 = v28:WaitForChild("crystal");
                    local l_core_1 = l_crystal_1:WaitForChild("core");
                    local l_PointLight_1 = l_crystal_1:WaitForChild("PointLight");
                    local l_Attachment_1 = l_crystal_1:WaitForChild("Attachment");
                    local l_glow_1 = l_Attachment_1:WaitForChild("glow");
                    local l_star_1 = l_Attachment_1:WaitForChild("star");
                    l_crystal_1.Color = v29;
                    l_core_1.Color = v29;
                    l_PointLight_1.Color = v29;
                    l_glow_1.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, v29), 
                        ColorSequenceKeypoint.new(1, v29)
                    });
                    l_star_1.Color = l_glow_1.Color;
                    task.spawn(function() --[[ Line: 112 ]]
                        -- upvalues: v28 (copy)
                        local l_Weld_1 = v28:WaitForChild("Weld");
                        while v28.Parent do
                            tweenservice:Create(l_Weld_1, TweenInfo.new(0.6, Enum.EasingStyle.Linear), {
                                C0 = l_Weld_1.C0 * CFrame.Angles(0, 1, 0)
                            }):Play();
                            task.wait(0.5);
                        end;
                    end);
                    v28.CFrame = v26.CFrame;
                    v28.Parent = workspace.Stuff;
                    v27.AncestryChanged:Connect(function(_, v38) --[[ Line: 121 ]]
                        -- upvalues: v28 (copy)
                        if not v38 then
                            v28:Destroy();
                        end;
                    end);
                end;
            end);
        end;
        local v39 = {
            "Azarctic", 
            "MikaZombie1670", 
            "oredude", 
            "Siriologist", 
            "ShamelessShady", 
            "worthyshiningkazoo"
        };
        local v40 = {
            "Cheers!", 
            "Well that was weird...", 
            "What just happened?", 
            "I'm FREE!!", 
            "Where am I?", 
            "Thanks!"
        };
        local l_TextChatService_0 = game:GetService("TextChatService");
        local l_crystals_0 = lobbyQuestStuff.Sets:WaitForChild("crystals");
        local l_quests_0 = player:WaitForChild("Misc"):WaitForChild("quests");
        local v44 = http:JSONDecode(l_quests_0.Value);
        local v45 = http:JSONDecode(l_quests_0.Value);
        local function v54() --[[ Line: 152 ]] --[[ Name: UpdateCrystals ]]
            -- upvalues: v44 (ref), l_quests_0 (copy), v45 (ref), l_crystals_0 (copy), v39 (copy), l_TextChatService_0 (copy), v40 (copy)
            v44 = http:JSONDecode(l_quests_0.Value);
            local v46 = v44[script.Name];
            local v47 = v45[script.Name];
            if v46 and v47 then
                local v48 = http:JSONDecode(v46[3]);
                local v49 = http:JSONDecode(v47[3]);
                for _, v51 in ipairs(l_crystals_0:GetChildren()) do
                    local v52 = tonumber((string.sub(v51.Name, 8)));
                    if v46[1] == 3 or v46[1] == 2 and v46[2] == -1 or v46[1] == 4 and not v48[v52].Completed then
                        v51.Transparency = 0.5;
                    else
                        v51.Transparency = 1;
                        if v46[1] == 4 and v48[v52].Completed and v47[1] == 4 and not v49[v52].Completed then
                            v51.Plode:Emit(2);
                            v51.dfx:Emit(100);
                            v51["break"]:Play();
                            local v53 = lobbyQuestStuff.NPCs[v39[v52]];
                            l_TextChatService_0:DisplayBubble(v53.Head, v40[v52]);
                        end;
                    end;
                end;
            end;
            v45 = http:JSONDecode(l_quests_0.Value);
        end;
        l_quests_0:GetPropertyChangedSignal("Value"):Connect(v54);
        v54();
        task.spawn(function() --[[ Line: 180 ]]
            -- upvalues: v22 (copy)
            local l_workspace_FirstChild_0 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
            if l_workspace_FirstChild_0 then
                v22(l_workspace_FirstChild_0);
            end;
        end);
    end, 
    joinServerFunc = function(v56) --[[ Line: 187 ]] --[[ Name: joinServerFunc ]]
        local l_baubles_1 = workspace.Lobby:WaitForChild("baubles");
        local v58 = v56:WaitForChild("leaderstats", 5);
        if not v58 then
            return;
        else
            local v59 = v56:WaitForChild("Misc", 5);
            if not v59 then
                return;
            else
                local v60 = v58:WaitForChild("Wins", 5);
                if not v60 then
                    return;
                else
                    local v61 = v59:WaitForChild("ionStaffAttunement", 5);
                    if not v61 then
                        return;
                    else
                        local v62 = v59:WaitForChild("quests", 5);
                        if not v62 then
                            return;
                        else
                            local v63 = v56:WaitForChild("inround", 5);
                            if not v63 then
                                return;
                            else
                                local v64 = {
                                    ["200646698"] = 1, 
                                    ["545988514"] = 2, 
                                    ["136884168"] = 3, 
                                    ["43494818"] = 4, 
                                    ["212550361"] = 5, 
                                    ["26240548"] = 6
                                };
                                local v65 = false;
                                local v66 = 0;
                                local l_mname_0 = workspace.WorkspaceVals.mname;
                                local l_mapname_0 = workspace.WorkspaceVals.mapname;
                                local l_Maps_0 = game.ServerStorage:WaitForChild("Maps");
                                local l_ChosenMaps_0 = game.ServerStorage:WaitForChild("ChosenMaps");
                                local function v79() --[[ Line: 227 ]] --[[ Name: updateMakerId ]]
                                    -- upvalues: l_Maps_0 (copy), l_mname_0 (copy), l_ChosenMaps_0 (copy), l_mapname_0 (copy), v66 (ref), v64 (copy)
                                    local v71 = l_Maps_0:FindFirstChild(l_mname_0.Value) or l_ChosenMaps_0:FindFirstChild(l_mname_0.Value);
                                    if l_mname_0.Value ~= "" and v71 then
                                        local v72 = nil;
                                        for _, v74 in ipairs(v71:GetChildren()) do
                                            local v75 = v74:WaitForChild("mapn", 3);
                                            if v75 and v75.Value == l_mapname_0.Value then
                                                v72 = v74;
                                                break;
                                            end;
                                        end;
                                        if v72 then
                                            v66 = 0;
                                            local v76 = v72:WaitForChild("maker", 3);
                                            if v76 then
                                                for v77, v78 in v64 do
                                                    task.spawn(function() --[[ Line: 243 ]]
                                                        -- upvalues: v76 (copy), v77 (copy), v66 (ref), v78 (copy)
                                                        if v76:WaitForChild(v77, 3) then
                                                            v66 = v78;
                                                        end;
                                                    end);
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                                workspace.ChildAdded:Connect(function(v80) --[[ Line: 254 ]]
                                    -- upvalues: l_mname_0 (copy), v79 (copy)
                                    if v80.Name == l_mname_0.Value then
                                        v79();
                                    end;
                                end);
                                coroutine.wrap(v79)();
                                v60:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 260 ]]
                                    -- upvalues: v62 (copy), v65 (ref), v66 (ref), l_baubles_1 (copy), v56 (copy), v61 (copy)
                                    local v81 = http:JSONDecode(v62.Value)[script.Name];
                                    if not v81 or v81[1] < 4 then
                                        return;
                                    elseif v65 or v66 == 0 then
                                        return;
                                    else
                                        local l_v66_0 = v66;
                                        local v83 = {};
                                        for _, v85 in next, l_baubles_1:GetChildren() do
                                            if not v85:FindFirstChild(v56.Name) then
                                                v83[#v83 + 1] = v85;
                                            end;
                                        end;
                                        local v86 = v83[math.random(1, #v83)];
                                        local l_BoolValue_0 = Instance.new("BoolValue");
                                        l_BoolValue_0:SetAttribute("ID", l_v66_0);
                                        l_BoolValue_0.Name = v56.Name;
                                        l_BoolValue_0.Parent = v86;
                                        local l_BindableEvent_0 = Instance.new("BindableEvent");
                                        l_BindableEvent_0.Name = "extract";
                                        l_BindableEvent_0.Parent = l_BoolValue_0;
                                        local v89 = false;
                                        l_BindableEvent_0.Event:Connect(function() --[[ Line: 285 ]]
                                            -- upvalues: v89 (ref), v61 (ref), l_v66_0 (copy), l_BoolValue_0 (copy)
                                            if not v89 then
                                                v89 = true;
                                                pcall(function() --[[ Line: 288 ]]
                                                    -- upvalues: v61 (ref), l_v66_0 (ref)
                                                    v61.Value = l_v66_0;
                                                end);
                                                l_BoolValue_0:Destroy();
                                            end;
                                        end);
                                        return;
                                    end;
                                end);
                                v63:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 295 ]]
                                    -- upvalues: v63 (copy), v65 (ref)
                                    if v63.Value then
                                        v65 = false;
                                    end;
                                end);
                                return;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end, 
    Steps = {
        {
            npc = "Epic Guy", 
            data = "InteractionConditional,partyTable,Follow Epic Guy in the Lobby,1", 
            reward = "points,100", 
            dialogue = {
                start = {
                    "EPIC salutations, minigamer! Here to celebrate Epic Minigames' tenth anniversary, I presume?!", 
                    "I would be too, but I'm afraid I have a bit of a problem I need help with. I set up an EPIC dinner party, but my guests have yet to arrive!", 
                    "I'm worried they have gotten lost, or distracted by the EPICness of the celebrations... Can you help me find them?", 
                    "EPIC! Please, follow me and I will show you the problem..."
                }, 
                mid = {
                    "We're almost there."
                }, 
                finish = {
                    "Thank you for following me."
                }
            }, 
            hint = "Follow Epic Guy in the lobby.", 
            triggerStart = function(v90) --[[ Line: 321 ]] --[[ Name: triggerStart ]]
                -- upvalues: l_clamp_0 (copy), l_inOutSine_0 (copy)
                local l_epicGuyLoc_0 = stuff.epicGuyLoc;
                local l_epicGuyPath_0 = stuff.epicGuyPath;
                local _ = l_epicGuyPath_0.n8;
                local v94 = nil;
                local function _() --[[ Line: 326 ]] --[[ Name: getPlrHum ]]
                    local l_Character_0 = player.Character;
                    if not l_Character_0 then
                        player.CharacterAdded:Wait();
                        l_Character_0 = player.Character;
                    end;
                    return l_Character_0:WaitForChild("Humanoid", 3);
                end;
                local l_NPC_2 = lobbyQuestStuff.NPCs:WaitForChild("Epic Guy"):WaitForChild("NPC");
                l_NPC_2.RootPart.Anchored = false;
                local v98 = script.stuff.FXFloor:Clone();
                v98.CFrame = l_NPC_2.RootPart.CFrame - Vector3.new(0, 3 + v98.Size.Y / 2.1, 0);
                v98.Anchored = false;
                local v99 = Instance.new("WeldConstraint", v98);
                v99.Part0 = l_NPC_2.RootPart;
                v99.Part1 = v98;
                v98.Name = "ffx";
                local l_AFX_0 = v98.AFX;
                tweenservice:Create(l_AFX_0, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    Position = Vector3.new(0, 20, 0, 0)
                }):Play();
                local l_Beam_0 = v98.Beam;
                l_Beam_0.Enabled = true;
                local l_Gui_0 = v98.Gui;
                local l_ImageLabel_0 = l_Gui_0.ImageLabel;
                l_Gui_0.Enabled = true;
                v98.Parent = l_NPC_2.RootPart;
                coroutine.wrap(function() --[[ Line: 353 ]]
                    -- upvalues: v98 (copy), l_clamp_0 (ref), l_inOutSine_0 (ref), l_Beam_0 (copy), l_ImageLabel_0 (copy)
                    local v104 = 0;
                    local _ = 0.025;
                    local v106 = 1;
                    while v98.Parent do
                        v104 = v104 + v106 * 0.02;
                        local v107 = l_clamp_0(v104 % 2, 0, 2);
                        local v108 = v107 > 1 and 1 - (v107 - 1) or v107;
                        v107 = l_inOutSine_0(v108, 0, 1, 1);
                        l_Beam_0.Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, v107 * 0.2 + 0.75, 0), 
                            NumberSequenceKeypoint.new(1, v107 * 0.2 + 0.75, 0)
                        });
                        l_ImageLabel_0.ImageTransparency = v107 * 0.3 + 0.6;
                        v106 = step:Wait() / 0.025;
                    end;
                end)();
                coroutine.wrap(function() --[[ Line: 368 ]]
                    -- upvalues: v90 (copy), v94 (ref), l_NPC_2 (copy), l_epicGuyPath_0 (copy), l_epicGuyLoc_0 (copy), v98 (copy)
                    local v109 = false;
                    if v90[1] == 1 and v90[2] == 0 then
                        v109 = true;
                        local v110 = 1;
                        while v110 <= 8 do
                            if not v94 or not v94.Parent then
                                local l_Character_1 = player.Character;
                                if not l_Character_1 then
                                    player.CharacterAdded:Wait();
                                    l_Character_1 = player.Character;
                                end;
                                v94 = l_Character_1:WaitForChild("Humanoid", 3);
                            end;
                            local l_Position_0 = l_NPC_2.RootPart.Position;
                            local l_Position_1 = v94.RootPart.Position;
                            if (l_Position_1 - l_Position_0).Magnitude > 25 then
                                l_NPC_2:MoveTo(l_Position_0);
                                l_NPC_2.RootPart.CFrame = l_NPC_2.RootPart.CFrame:Lerp(CFrame.new(l_Position_0, (Vector3.new(l_Position_1.X, l_Position_0.Y, l_Position_1.Z))), 0.05);
                            else
                                local v114 = l_epicGuyPath_0["n" .. v110];
                                l_NPC_2:MoveTo(v114.Position);
                                if (l_Position_0 - v114.Position).Magnitude < 3 then
                                    v110 = v110 + 1;
                                end;
                            end;
                            task.wait(0);
                        end;
                    end;
                    l_NPC_2.RootPart.Anchored = true;
                    l_NPC_2.RootPart.CFrame = l_epicGuyLoc_0.CFrame;
                    v98:Destroy();
                end)();
            end, 
            serverTriggerStart = function(v115, v116) --[[ Line: 401 ]] --[[ Name: serverTriggerStart ]]
                local l_dinnerPartyLoc_0 = stuff.dinnerPartyLoc;
                local l_quests_1 = v115:WaitForChild("Misc"):WaitForChild("quests");
                if v116[1] == 1 and v116[2] == 0 then
                    local l_Character_2 = v115.Character;
                    repeat
                        if not l_Character_2 or not l_Character_2.Parent then
                            l_Character_2 = v115.Character;
                        end;
                        task.wait(0.5);
                    until l_Character_2 and l_Character_2.PrimaryPart and (l_Character_2.PrimaryPart.Position - l_dinnerPartyLoc_0.Position).Magnitude < 16;
                    local v120 = http:JSONDecode(l_quests_1.Value);
                    v120[script.Name][2] = 1;
                    l_quests_1.Value = http:JSONEncode(v120);
                end;
            end, 
            trigger = function(v121, _) --[[ Line: 417 ]] --[[ Name: trigger ]]
                local l_epicGuyLoc_1 = stuff.epicGuyLoc;
                if not v121 then

                end;
                lobbyQuestStuff.NPCs:WaitForChild("Epic Guy"):WaitForChild("NPC").RootPart.CFrame = l_epicGuyLoc_1.CFrame;
            end
        }, 
        {
            npc = "Epic Guy", 
            data = "ItemChecklist,findBuilders,Help the 6 Builders in the Lobby,6", 
            reward = "choice,1", 
            dialogue = {
                start = {
                    "This is the EPIC dinner party I set up. As you can see, there is not one guest in sight!", 
                    "I'm sure they are here in the lobby somewhere, but I have been unable to find them. Can you go look for them?"
                }, 
                mid = {
                    "Found them yet? Didn't think it was gonna be straight forward. They'd better have a good reason for not being here!"
                }, 
                finish = {
                    "EPIC! Everyone is here, the party can begin!"
                }
            }, 
            cutsceneFinish = "cutscene1", 
            hint = "Find and help the 6 lost builders in the lobby.", 
            triggerStart = function(_) --[[ Line: 447 ]] --[[ Name: triggerStart ]]

            end, 
            trigger = function(v125, v126) --[[ Line: 450 ]] --[[ Name: trigger ]]
                local _ = http:JSONDecode(v126[3]);
                if v125 then
                    return;
                else
                    return;
                end;
            end
        }, 
        {
            npc = "Epic Guy", 
            data = "Interaction,Ion Staff,Pick up the Ion Staff,1", 
            reward = "item,Ion Staff", 
            dialogue = {
                start = {
                    "WHO WAS THAT?! MY PARTY IS RUINED! MY GUESTS HAVE BEEN ENCASED IN COLOURED CRYSTALS!!", 
                    "NO! I will not let one bad apple ruin the fun for everyone! I know just the thing to break them free...", 
                    "That mysterious, hooded figure used an Ion Staff to summon those crystals. Luckily, I have one myself. You can use it to reverse the spell.", 
                    "Here, take my staff and we can begin..."
                }, 
                mid = {
                    "Pick up the Ion Staff I dropped and we can start freeing my guests."
                }, 
                finish = {
                    "Alright, let me explain how it works..."
                }
            }, 
            hint = "Pick up the Ion Staff near Epic Guy in the Lobby", 
            serverTriggerStart = function(v128, v129, _) --[[ Line: 479 ]] --[[ Name: serverTriggerStart ]]
                local _ = http:JSONDecode(v129[3]);
                if v129[1] == 3 and v129[2] == 0 then
                    game.ServerStorage.SpawnItem:Fire(v128.Name, "Ion Staff", "quest", "big", {
                        position = lobbyQuestStuff.Objects.staffLoc.Position, 
                        attachment = nil, 
                        requirements = {
                            qid = script.Name, 
                            step = 3, 
                            max = 1
                        }
                    });
                end;
            end, 
            trigger = function(_, _) --[[ Line: 485 ]] --[[ Name: trigger ]]

            end
        }, 
        {
            npc = "Epic Guy", 
            data = "ItemChecklist,freeBuilders,Free the 6 Builders in the Lobby,6", 
            reward = "item,Epic Popper", 
            dialogue = {
                start = {
                    "Now then, in order to break free the builders the staff will need to be attuned to match the colours of the crystals.", 
                    "To attune the staff, you must play minigame maps created by the builders and find a magic artifact.", 
                    "If you see a coloured, floating artifact in a minigame, use the staff to absorb it. Your staff will be attuned.", 
                    "Return here with the attuned staff and use it on the matching-coloured crystal. The crystal will shatter and the builder will be set free!", 
                    "You can use the Minigame Picker to speed things up if you have Minigame Choices to spare."
                }, 
                mid = {
                    "How's it going freeing my guests? Remember you can use the Minigame Picker to speed things up."
                }, 
                finish = {
                    "You've freed them all! Now we can celebrate!"
                }
            }, 
            cutsceneFinish = "cutscene2", 
            hint = "Use the Ion Staff and free all 6 builders by playing minigames.", 
            triggerStart = function(v134) --[[ Line: 510 ]] --[[ Name: triggerStart ]]
                if v134[2] == 6 or v134[2] == -1 then
                    return;
                else
                    local l_clamp_1 = math.clamp;
                    local l_inOutSine_1 = require(game.ReplicatedStorage.Easing).inOutSine;
                    local function v150(v137) --[[ Line: 516 ]] --[[ Name: Minigame ]]
                        -- upvalues: v134 (ref), l_clamp_1 (copy), l_inOutSine_1 (copy)
                        local v138 = v137:WaitForChild("ionLocation", 10);
                        if v138 then
                            v134 = http:JSONDecode(player.Misc.quests.Value)[script.Name];
                            local v139 = http:JSONDecode(v134[3]);
                            if v134[1] == 4 and v134[2] < 6 and v134[2] ~= -1 and not v139[v138:GetAttribute("ID")].Completed then
                                local v140 = script.stuff.staffWaypoint:Clone();
                                v140.CFrame = v138.CFrame - Vector3.new(0, v138.Size.Y / 2 + v140.Size.Y / 2, 0);
                                v140.Name = "ffx";
                                local l_AFX_1 = v140.AFX;
                                tweenservice:Create(l_AFX_1, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                                    Position = Vector3.new(0, 20, 0, 0)
                                }):Play();
                                local l_Beam_1 = v140.Beam;
                                l_Beam_1.Enabled = true;
                                local l_Gui_1 = v140.Gui;
                                local l_ImageLabel_1 = l_Gui_1.ImageLabel;
                                l_Gui_1.Enabled = true;
                                v140.Parent = v138;
                                coroutine.wrap(function() --[[ Line: 533 ]]
                                    -- upvalues: v140 (copy), l_clamp_1 (ref), l_inOutSine_1 (ref), l_Beam_1 (copy), l_ImageLabel_1 (copy)
                                    local v145 = 0;
                                    local _ = 0.025;
                                    local v147 = 1;
                                    while v140.Parent do
                                        v145 = v145 + v147 * 0.02;
                                        local v148 = l_clamp_1(v145 % 2, 0, 2);
                                        local v149 = v148 > 1 and 1 - (v148 - 1) or v148;
                                        v148 = l_inOutSine_1(v149, 0, 1, 1);
                                        l_Beam_1.Transparency = NumberSequence.new({
                                            NumberSequenceKeypoint.new(0, v148 * 0.2 + 0.75, 0), 
                                            NumberSequenceKeypoint.new(1, v148 * 0.2 + 0.75, 0)
                                        });
                                        l_ImageLabel_1.ImageTransparency = v148 * 0.3 + 0.6;
                                        v147 = step:Wait() / 0.025;
                                    end;
                                end)();
                            end;
                        end;
                    end;
                    workspace.ChildAdded:Connect(function(v151) --[[ Line: 550 ]]
                        -- upvalues: v150 (copy)
                        if v151.Name == workspace.WorkspaceVals.mname.Value then
                            v150(v151);
                        end;
                    end);
                    task.spawn(function() --[[ Line: 555 ]]
                        -- upvalues: v150 (copy)
                        local l_workspace_FirstChild_1 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                        if l_workspace_FirstChild_1 then
                            v150(l_workspace_FirstChild_1);
                        end;
                    end);
                    return;
                end;
            end, 
            serverTriggerStart = function(v153, _, v155) --[[ Line: 562 ]] --[[ Name: serverTriggerStart ]]
                if not v155 then
                    pcall(function() --[[ Line: 564 ]]
                        -- upvalues: v153 (copy)
                        local v156 = require(game.ReplicatedStorage.Inventory);
                        if not v156.getgearequipped(v153, "Ion Staff") then
                            v156.setgearequipped(v153, "Ion Staff", true);
                            local l_Character_3 = v153.Character;
                            if l_Character_3 then
                                local l_Humanoid_0 = l_Character_3:FindFirstChild("Humanoid");
                                if l_Humanoid_0 then
                                    l_Humanoid_0:UnequipTools();
                                    game.ServerStorage.Gears["Ion Staff"]:clone().Parent = l_Character_3;
                                    return;
                                else
                                    game.ServerStorage.Gears["Ion Staff"]:clone().Parent = v153.Backpack;
                                    return;
                                end;
                            else
                                game.ServerStorage.Gears["Ion Staff"]:clone().Parent = v153.Backpack;
                                return;
                            end;
                        else
                            local l_Character_4 = v153.Character;
                            if l_Character_4 then
                                local l_Humanoid_1 = l_Character_4:FindFirstChild("Humanoid");
                                if l_Humanoid_1 then
                                    local l_FirstChild_0 = v153.Backpack:FindFirstChild("Ion Staff");
                                    if l_FirstChild_0 then
                                        l_Humanoid_1:UnequipTools();
                                        l_FirstChild_0.Parent = l_Character_4;
                                    end;
                                end;
                            end;
                            return;
                        end;
                    end);
                end;
            end
        }, 
        {
            npc = "Epic Guy", 
            data = "ItemMinigameSpecific,Pinata Bat,Flee the Facility,100,1", 
            reward = "item,Pinata Bat", 
            dialogue = {
                start = {
                    "Well that was quite the conclusion...", 
                    "Anyway, the party was a great success! The guests are having a great time, and it's all thanks to you!", 
                    "Don't worry about who that Mysterious Figure was, he's gone now. Although he left behind something interesting...", 
                    "He left a note that reveals a Pinata Bat hidden somewhere in a Facility. Why don't you go looking for it as a final reward?"
                }, 
                start2 = {
                    "Well that was quite the conclusion...", 
                    "Anyway, the party was a great success! The guests are having a great time, and it's all thanks to you!", 
                    "Don't worry about who that Mysterious Figure was, he's gone now. Although he left behind something interesting...", 
                    "He left a note that reveals a Pinata Bat hidden somewhere in a Facility. Why don't you go looking for it as a final reward?", 
                    "I see that you have one already, but what's the harm in having another?"
                }, 
                mid = {
                    "Found that Pinata Bat yet? It's probably at the very end of the Facility."
                }, 
                finish = {
                    "You found it! Well done, EPIC minigamer! I bet you can use that on that Pinata over there!", 
                    "Thank you for all your help! You've made this 10 year anniversary truly EPIC! Farewell!"
                }
            }, 
            hint = "Find the Pinata Bat in the Flee the Facility minigame", 
            serverTriggerStart = function(_, _, _) --[[ Line: 625 ]] --[[ Name: serverTriggerStart ]]

            end, 
            trigger = function(v165, _) --[[ Line: 628 ]] --[[ Name: trigger ]]
                if not v165 then

                end;
                lobbyQuestStuff.NPCs:WaitForChild("Epic Guy"):WaitForChild("NPC").RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = false;
            end, 
            alternativeStartCondition = function(v167) --[[ Line: 640 ]] --[[ Name: alternativeStartCondition ]]
                return inventory.get(v167, "Pinata Bat");
            end, 
            triggerServerEnd = function(v168, _, _) --[[ Line: 643 ]] --[[ Name: triggerServerEnd ]]
                require(game.ReplicatedStorage.Inventory).setbadge(v168, "Anniversary Accomplishment");
            end
        }
    }
};