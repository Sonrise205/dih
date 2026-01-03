http = game:GetService("HttpService");
tweenservice = game:GetService("TweenService");
runservice = game:GetService("RunService");
debris = game:GetService("Debris");
step = runservice.RenderStepped;
player = game.Players.LocalPlayer;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
storageQuestStuff = game.ReplicatedStorage.questStuff;
utl = require(storageQuestStuff:WaitForChild("Utl"));
whitelist = whitelist or {};
g = math.abs(workspace.Gravity);
fireBullet = function(v0, v1, v2, v3) --[[ Line: 26 ]] --[[ Name: fireBullet ]]
    local v4 = RaycastParams.new();
    v4.FilterType = Enum.RaycastFilterType.Include;
    v4.FilterDescendantsInstances = whitelist;
    local v5 = Vector3.new(0, v3 or g, 0);
    local l_v1_0 = v1;
    local l_v2_0 = v2;
    local v8 = tick();
    local v9 = 0;
    while true do
        if tick() - v8 < 10 then
            v9 = step:Wait();
            local v10 = workspace:Raycast(l_v1_0, l_v2_0 * v9, v4);
            if v10 and v10.Instance then
                v0.CFrame = CFrame.new(v10.Position, v10.Position + l_v2_0);
                return v10;
            else
                l_v1_0 = l_v1_0 + l_v2_0 * v9;
                v0.CFrame = CFrame.new(l_v1_0, l_v1_0 + l_v2_0);
                l_v2_0 = l_v2_0 - v5 * v9;
            end;
        else
            return;
        end;
    end;
end;
local v11 = {
    "19326853", 
    "19326880", 
    "19326891"
};
local v12 = {
    "19003948", 
    "19003957", 
    "19003971", 
    "19003978", 
    "19003982", 
    "19003990", 
    "19003998"
};
local v13 = {
    "19323823", 
    "19323854"
};
Snowface = function(v14) --[[ Line: 51 ]] --[[ Name: Snowface ]]
    -- upvalues: v13 (copy), v12 (copy)
    local l_inround_0 = v14:FindFirstChild("inround");
    if not l_inround_0 then
        return;
    else
        if not l_inround_0.Value and not v14.PlayerGui:FindFirstChild("GuiMain") then
            local l_GuiMain_0 = Instance.new("GuiMain");
            l_GuiMain_0.DisplayOrder = -10;
            l_GuiMain_0.Parent = v14.PlayerGui;
            local l_Frame_0 = Instance.new("Frame");
            l_Frame_0.Name = "SnowfaceEffect";
            l_Frame_0.Position = UDim2.new(0, 0, 0, 0);
            l_Frame_0.Size = UDim2.new(1, 0, 1, 0);
            l_Frame_0.BackgroundColor = BrickColor.new(1, 1, 1);
            l_Frame_0.Transparency = 1;
            l_Frame_0.BorderColor = BrickColor.new(1, 1, 1);
            l_Frame_0.Parent = l_GuiMain_0;
            debris:AddItem(l_GuiMain_0, 10);
            local l_ImageLabel_0 = Instance.new("ImageLabel");
            local v19 = math.random() * 0.2 + 0.5;
            l_ImageLabel_0.Size = UDim2.new(v19, 0, v19, 0);
            l_ImageLabel_0.Position = UDim2.new(math.random() - v19 / 2, 0, math.random() - v19 / 2, 0);
            l_ImageLabel_0.SizeConstraint = Enum.SizeConstraint.RelativeXX;
            l_ImageLabel_0.Transparency = 1;
            l_ImageLabel_0.Image = "http://www.roblox.com/asset/?id=" .. v13[math.random(1, #v13)];
            l_ImageLabel_0.Parent = l_Frame_0;
            debris:AddItem(l_ImageLabel_0, 5 + math.random() * 2);
            for _ = 1, 20 do
                local l_ImageLabel_1 = Instance.new("ImageLabel");
                local v22 = math.random() * 0.05 + 0.05;
                l_ImageLabel_1.Size = UDim2.new(v22, 0, v22, 0);
                l_ImageLabel_1.Position = UDim2.new(math.random() - v22 / 2, 0, math.random() - v22 / 2, 0);
                l_ImageLabel_1.SizeConstraint = Enum.SizeConstraint.RelativeXX;
                l_ImageLabel_1.Transparency = 1;
                l_ImageLabel_1.Image = "http://www.roblox.com/asset/?id=" .. v12[math.random(1, #v12)];
                l_ImageLabel_1.Parent = l_Frame_0;
                debris:AddItem(l_ImageLabel_1, 3 + math.random() * 6);
            end;
        end;
        return;
    end;
end;
NPC = "Elf";
return {
    Title = "Christmas in Peril", 
    LevelRequirement = 0, 
    StartingFunc = function(...) --[[ Line: 102 ]] --[[ Name: StartingFunc ]]
        -- upvalues: v11 (copy)
        local l_NPC_0 = lobbyQuestStuff.NPCs:WaitForChild(NPC):WaitForChild("NPC");
        local _ = Instance.new("Animator", l_NPC_0);
        l_NPC_0.RootPart:FindFirstChildOfClass("ProximityPrompt").Enabled = true;
        localother = workspace.Lobby:WaitForChild("localother");
        task.spawn(function() --[[ Line: 111 ]]
            game:GetService("ContentProvider"):PreloadAsync(script:WaitForChild("stuff"):GetChildren());
        end);
        for _, v26 in next, workspace.Lobby:GetDescendants() do
            if v26:IsA("BasePart") and (v26.CanCollide or v26.CanQuery) then
                whitelist[#whitelist + 1] = v26;
            end;
        end;
        task.spawn(function() --[[ Line: 120 ]]
            local function v35(v27) --[[ Line: 121 ]] --[[ Name: handlePlrChr ]]
                local v28 = v27:WaitForChild("Humanoid", 3);
                if v28 and v28.Health > 0 then
                    if v28.RigType == Enum.HumanoidRigType.R15 then
                        for _, v30 in next, {
                            "Head", 
                            "UpperTorso", 
                            "LowerTorso", 
                            "LeftUpperArm", 
                            "LeftLowerArm", 
                            "LeftHand", 
                            "RightUpperArm", 
                            "RightLowerArm", 
                            "RightHand", 
                            "LeftUpperLeg", 
                            "LeftLowerLeg", 
                            "LeftFoot", 
                            "RightUpperLeg", 
                            "RightLowerLeg", 
                            "RightFoot"
                        } do
                            local v31 = v27:WaitForChild(v30, 3);
                            if v31 then
                                whitelist[#whitelist + 1] = v31;
                            end;
                        end;
                        return;
                    else
                        for _, v33 in next, {
                            "Head", 
                            "Torso", 
                            "Left Arm", 
                            "Right Arm", 
                            "Left Leg", 
                            "Right Leg"
                        } do
                            local v34 = v27:WaitForChild(v33, 3);
                            if v34 then
                                whitelist[#whitelist + 1] = v34;
                            end;
                        end;
                    end;
                end;
            end;
            for _, v37 in next, game:GetService("Players"):GetChildren() do
                v37.CharacterAdded:Connect(v35);
                if v37.Character then
                    v35(v37.Character);
                end;
            end;
            game.Players.ChildAdded:Connect(function(v38) --[[ Line: 148 ]]
                -- upvalues: v35 (copy)
                v38.CharacterAdded:Connect(v35);
            end);
        end);
        baubleProjectilesFolder = workspace:WaitForChild("BaubleProjectiles");
        baubleProjectilesFolder.ChildAdded:Connect(function(v39) --[[ Line: 154 ]]
            -- upvalues: v11 (ref)
            if v39.Name == "Snowball" then
                local l_v39_Attribute_0 = v39:GetAttribute("Velocity");
                local v41 = fireBullet(v39, v39.Position, l_v39_Attribute_0, v39:GetAttribute("Gravity"));
                if v41 then
                    local l_Parent_0 = v41.Instance.Parent;
                    local l_Humanoid_0 = l_Parent_0:FindFirstChild("Humanoid");
                    local l_FirstChild_0 = game:GetService("Players"):FindFirstChild(l_Parent_0.Name);
                    if l_Humanoid_0 and l_FirstChild_0 then
                        local l_thrower_0 = v39:FindFirstChild("thrower");
                        if l_thrower_0 and l_thrower_0.Value then
                            local l_Head_0 = l_thrower_0.Value:FindFirstChild("Head");
                            if l_Head_0 and l_Head_0:FindFirstChild("Laugh") then
                                local v47 = l_Head_0.Laugh:Clone();
                                v47.Name = "a";
                                v47.PlaybackSpeed = v47.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                                v47.Playing = true;
                                v47.Parent = l_Head_0;
                                debris:AddItem(v47, 2);
                            else
                                local l_RootPart_0 = l_Humanoid_0.RootPart;
                                l_RootPart_0.AssemblyLinearVelocity = l_RootPart_0.AssemblyLinearVelocity + (l_v39_Attribute_0 / 5 + Vector3.new(0, 10, 0, 0));
                            end;
                            pcall(function() --[[ Line: 182 ]]
                                -- upvalues: l_thrower_0 (copy), l_FirstChild_0 (copy)
                                local l_attackers_0 = l_thrower_0.Value:FindFirstChild("attackers");
                                if l_FirstChild_0 == player and l_attackers_0 and l_attackers_0:FindFirstChild(l_FirstChild_0.Name) then
                                    Snowface(l_FirstChild_0);
                                end;
                            end);
                        end;
                    end;
                end;
                local l_Sound_0 = Instance.new("Sound");
                l_Sound_0.RollOffMaxDistance = 300;
                l_Sound_0.SoundId = "rbxassetid://" .. v11[math.random(1, #v11)];
                l_Sound_0.Playing = true;
                l_Sound_0.Volume = 0.5;
                l_Sound_0.Parent = v39;
                v39.Transparency = 1;
                v39.splash:Emit(12);
                v39.AFX.VFX.Enabled = false;
                debris:AddItem(v39, 0.6);
                return;
            else
                if v39.Name == "homingBauble" then
                    local v51 = v39:WaitForChild("hit1", 3);
                    local v52 = v39:WaitForChild("hit2", 3);
                    local v53 = v39:WaitForChild("Highlight", 3);
                    local v54 = v39:WaitForChild("PointLight", 3);
                    local v55 = v39:WaitForChild("VFX", 3);
                    local v56 = v39:WaitForChild("Attachment", 3);
                    local v57 = v56:WaitForChild("Plode", 3);
                    local v58 = v56:WaitForChild("Trail", 3);
                    local v59 = v39:WaitForChild("Mesh", 3);
                    local l_RaigSnowman_0 = workspace.Lobby.Souls:FindFirstChild("RaigSnowman");
                    local v61 = v39:WaitForChild("target", 3);
                    if l_RaigSnowman_0 and v61 and v61.Value then
                        v61 = v61.Value;
                        if workspace.WorkspaceVals.is36.Value and v61.Parent.Name ~= player.Name then
                            debris:AddItem(v39, 0);
                            return;
                        else
                            local l_hv_0 = l_RaigSnowman_0:FindFirstChild("hv");
                            if l_hv_0 and l_hv_0.Value > 0 then
                                tweenservice:Create(v59, TweenInfo.new(1), {
                                    Scale = Vector3.new(1, 1, 1, 0)
                                }):Play();
                                local v63 = CFrame.Angles(1.5707963267948966, 0, 0);
                                local l_Position_0 = v39.Position;
                                local l_Magnitude_0 = (v61.Position - l_Position_0).Magnitude;
                                local v66 = math.clamp(l_Magnitude_0 / 2, 35, 140) * 2;
                                local l_Unit_0 = (v61.Position - l_Position_0).Unit;
                                local v68 = tick();
                                local _ = Ray.new;
                                local v70 = {};
                                for _, v72 in next, v61.Parent:GetChildren() do
                                    if v72:IsA("BasePart") then
                                        v70[#v70 + 1] = v72;
                                    end;
                                end;
                                local v73 = RaycastParams.new();
                                v73.FilterType = Enum.RaycastFilterType.Include;
                                v73.FilterDescendantsInstances = v70;
                                local v74 = 0;
                                local v75 = nil;
                                local v76 = 0;
                                local v77 = 0;
                                while v61.Parent and v39.Parent and tick() - v68 < 8 and v77 < l_Magnitude_0 + 20 and l_hv_0.Value > 0 do
                                    local l_Position_1 = v39.Position;
                                    l_Unit_0 = l_Unit_0:lerp((v61.Position - l_Position_0).Unit * v66 * v76, 0.035);
                                    v75 = workspace:Spherecast(l_Position_1, 3, l_Unit_0, v73);
                                    if not v75 then
                                        v39.CFrame = CFrame.new(l_Position_1 + l_Unit_0, l_Position_1 + l_Unit_0 * 2) * v63 * CFrame.Angles(0, v74, 0);
                                        v77 = (v39.Position - l_Position_0).Magnitude;
                                        v74 = v74 + v76 * 3.141592653589793 * 2;
                                        v76 = step:Wait();
                                    else
                                        break;
                                    end;
                                end;
                                if v75 and v75.Instance and v75.Instance.Parent then
                                    local l_Humanoid_1 = v75.Instance.Parent:FindFirstChild("Humanoid");
                                    if v75.Instance.Parent.Name == player.Name and l_Humanoid_1 and l_Humanoid_1.RootPart and l_Humanoid_1.Health > 0 then
                                        if l_Humanoid_1.RootPart:FindFirstChild("power") then
                                            l_Humanoid_1.RootPart.power.Enabled = false;
                                        end;
                                        l_Humanoid_1:ChangeState(Enum.HumanoidStateType.FallingDown);
                                        l_Humanoid_1.RootPart.AssemblyLinearVelocity = ((Vector3.new(l_Humanoid_1.RootPart.Position.X, 0, l_Humanoid_1.RootPart.Position.Z) - Vector3.new(l_Position_0.X, 0, l_Position_0.Z)).Unit + Vector3.new(0, 0.800000011920929, 0, 0)) * (100 + math.random(-50, 50) / 20);
                                        l_Humanoid_1.RootPart.AssemblyAngularVelocity = Vector3.new(math.random(-15, 15), math.random(-15, 15), math.random(-15, 15));
                                    end;
                                end;
                                v51:Stop();
                                v52:Play();
                                v39.Transparency = 1;
                                v53.Enabled = false;
                                v55.Enabled = false;
                                v54.Enabled = false;
                                v58.Enabled = false;
                                v57:Emit(20);
                                debris:AddItem(v39, 2);
                                return;
                            else
                                debris:AddItem(v39, 0);
                                return;
                            end;
                        end;
                    else
                        debris:AddItem(v39, 0);
                    end;
                end;
                return;
            end;
        end);
        local function _(v80) --[[ Line: 295 ]] --[[ Name: Minigame ]]
            local v81 = v80:WaitForChild("cagedBauble", 10);
            if v81 then
                v81:WaitForChild("attackers").ChildAdded:Connect(function(v82) --[[ Line: 299 ]]
                    -- upvalues: v81 (copy)
                    if v82.Name == player.Name then
                        local v83 = v81.PrimaryPart["break"]:Clone();
                        v83.Name = "a";
                        v83.PlaybackSpeed = v83.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                        v83.Playing = true;
                        v83.Parent = v81.PrimaryPart;
                        debris:AddItem(v83, 1);
                        v81.PrimaryPart.Transparency = 1;
                        v81.PrimaryPart.CanCollide = false;
                        v81.PrimaryPart.VFX:Emit(200);
                        v81.PrimaryPart.Success:Emit(50);
                        v81.PrimaryPart.AFX.PE:Emit(5);
                        v81.redBauble:Destroy();
                    end;
                end);
            end;
        end;
        workspace.ChildAdded:Connect(function(v85) --[[ Line: 318 ]]
            if v85.Name == workspace.WorkspaceVals.mname.Value then
                local v86 = v85:WaitForChild("cagedBauble", 10);
                if v86 then
                    v86:WaitForChild("attackers").ChildAdded:Connect(function(v87) --[[ Line: 299 ]]
                        -- upvalues: v86 (copy)
                        if v87.Name == player.Name then
                            local v88 = v86.PrimaryPart["break"]:Clone();
                            v88.Name = "a";
                            v88.PlaybackSpeed = v88.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                            v88.Playing = true;
                            v88.Parent = v86.PrimaryPart;
                            debris:AddItem(v88, 1);
                            v86.PrimaryPart.Transparency = 1;
                            v86.PrimaryPart.CanCollide = false;
                            v86.PrimaryPart.VFX:Emit(200);
                            v86.PrimaryPart.Success:Emit(50);
                            v86.PrimaryPart.AFX.PE:Emit(5);
                            v86.redBauble:Destroy();
                        end;
                    end);
                end;
            end;
        end);
        local l_workspace_FirstChild_0 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
        if l_workspace_FirstChild_0 then
            local v90 = l_workspace_FirstChild_0:WaitForChild("cagedBauble", 10);
            if v90 then
                local l_v90_0 = v90 --[[ copy: 6 -> 17 ]];
                v90:WaitForChild("attackers").ChildAdded:Connect(function(v92) --[[ Line: 299 ]]
                    -- upvalues: l_v90_0 (copy)
                    if v92.Name == player.Name then
                        local v93 = l_v90_0.PrimaryPart["break"]:Clone();
                        v93.Name = "a";
                        v93.PlaybackSpeed = v93.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                        v93.Playing = true;
                        v93.Parent = l_v90_0.PrimaryPart;
                        debris:AddItem(v93, 1);
                        l_v90_0.PrimaryPart.Transparency = 1;
                        l_v90_0.PrimaryPart.CanCollide = false;
                        l_v90_0.PrimaryPart.VFX:Emit(200);
                        l_v90_0.PrimaryPart.Success:Emit(50);
                        l_v90_0.PrimaryPart.AFX.PE:Emit(5);
                        l_v90_0.redBauble:Destroy();
                    end;
                end);
            end;
        end;
        bigBaublesFolder = workspace:WaitForChild("Lobby"):WaitForChild("BigBaubles");
        local function v98(v94) --[[ Line: 329 ]] --[[ Name: Lobby ]]
            local l_appear_0 = v94:WaitForChild("Head"):WaitForChild("appear");
            l_appear_0.PlaybackSpeed = l_appear_0.PlaybackSpeed + (math.random() - 0.5) * 0.1;
            l_appear_0:Play();
            v94:WaitForChild("attackers").ChildAdded:Connect(function(v96) --[[ Line: 334 ]]
                -- upvalues: v94 (copy)
                if v96.Name == player.Name then
                    local v97 = v94.PrimaryPart["break"]:Clone();
                    v97.Name = "a";
                    v97.PlaybackSpeed = v97.PlaybackSpeed + (math.random() - 0.5) * 0.05;
                    v97.Playing = true;
                    v97.Parent = v94.PrimaryPart;
                    debris:AddItem(v97, 1);
                    v94.PrimaryPart.Transparency = 1;
                    v94.PrimaryPart.CanCollide = false;
                    v94.PrimaryPart.VFX:Emit(200);
                    v94.PrimaryPart.Success:Emit(50);
                    v94.PrimaryPart.AFX.PE:Emit(5);
                    v94.redBauble:Destroy();
                end;
            end);
        end;
        bigBaublesFolder.ChildAdded:Connect(function(v99) --[[ Line: 352 ]]
            -- upvalues: v98 (copy)
            v98(v99);
        end);
        for _, v101 in next, bigBaublesFolder:GetChildren() do
            v98(v101);
        end;
        rig = lobbyQuestStuff.Sets.GiftGlobe;
        local l_ProximityPrompt_0 = rig.PrimaryPart:FindFirstChildOfClass("ProximityPrompt");
        local l_sackcharge24_0 = player.Misc.sackcharge24;
        local l_baublecharge24_0 = player.Misc.baublecharge24;
        local l_quests_0 = player.Misc.quests;
        local v106 = http:JSONDecode(l_quests_0.Value);
        local v107 = require(rig.items);
        local v108 = v107.getNextItem(player, l_sackcharge24_0.Value);
        l_quests_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 383 ]]
            -- upvalues: v106 (ref), l_quests_0 (copy), l_baublecharge24_0 (copy), v108 (ref), l_ProximityPrompt_0 (copy)
            v106 = http:JSONDecode(l_quests_0.Value);
            local v109 = l_baublecharge24_0.Value >= v108[2];
            l_ProximityPrompt_0.Enabled = v106[script.Name] and v106[script.Name][1] > 2 and v109;
        end);
        if v108 then
            local v110 = workspace.WorkspaceVals.catalog[v108[1]];
            rig.PrimaryPart.itemPoint.counter.Enabled = true;
            rig.PrimaryPart.itemPoint.counter.ImageLabel.Image = "rbxassetid://" .. v110.pic.Value;
            local v111 = l_baublecharge24_0.Value >= v108[2];
            rig.PrimaryPart.counterPoint.counter.Enabled = true;
            rig.PrimaryPart.counterPoint.counter.label.Text = l_baublecharge24_0.Value .. " / " .. (v108[1] == "Baubillionaire" and "???" or v108[2]);
            rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v111 and Color3.new(0.25, 1, 0.25) or Color3.new(1, 1, 1);
            l_ProximityPrompt_0.Enabled = v106[script.Name] and v106[script.Name][1] > 2 and v111;
            l_sackcharge24_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 397 ]]
                -- upvalues: l_sackcharge24_0 (copy), v108 (ref), v107 (copy), l_ProximityPrompt_0 (copy), l_baublecharge24_0 (copy), v106 (ref)
                local v112 = rig.PrimaryPart.ping:Clone();
                v112.Name = "snd";
                v112.PlaybackSpeed = 0.7 + l_sackcharge24_0.Value / v108[2] * 1.1 + (math.random() - 0.5) * 0.05;
                v112.Playing = true;
                v112.Parent = rig.PrimaryPart;
                game:GetService("Debris"):AddItem(v112, 2);
                rig.PrimaryPart.itemPoint.Bubble:Emit(5);
                rig.PrimaryPart.itemPoint.fx:Emit(50);
                v108 = v107.getNextItem(player, l_sackcharge24_0.Value);
                if not v108 or l_sackcharge24_0.Value == v108[2] or l_sackcharge24_0.Value == -1 then
                    rig.PrimaryPart.counterPoint.counter.Enabled = false;
                    rig.PrimaryPart.itemPoint.counter.Enabled = false;
                    rig.PrimaryPart.itemPoint.VFX.Enabled = false;
                    l_ProximityPrompt_0.Enabled = false;
                    return;
                else
                    if v108 then
                        local v113 = workspace.WorkspaceVals.catalog[v108[1]];
                        local v114 = l_baublecharge24_0.Value >= v108[2];
                        rig.PrimaryPart.itemPoint.counter.Enabled = true;
                        local l_title_0 = rig.PrimaryPart.itemPoint.counter:FindFirstChild("title");
                        if l_title_0 then
                            l_title_0:Destroy();
                        end;
                        if v108[1] == "Baubillionaire" then
                            rig.PrimaryPart.itemPoint.counter.ImageLabel.Image = "";
                            rig.PrimaryPart.itemPoint.counter.label.Visible = true;
                        elseif v113.cat.Value == "title" then
                            rig.PrimaryPart.itemPoint.counter.ImageLabel.Image = "";
                            rig.PrimaryPart.itemPoint.counter.label.Visible = false;
                            game.ReplicatedStorage.titles[v108[1]]:Clone().Parent = rig.PrimaryPart.itemPoint.counter;
                        else
                            rig.PrimaryPart.itemPoint.counter.ImageLabel.Image = "rbxassetid://" .. v113.pic.Value;
                            rig.PrimaryPart.itemPoint.counter.label.Visible = false;
                        end;
                        rig.PrimaryPart.counterPoint.counter.label.Text = l_baublecharge24_0.Value .. " / " .. (v108[1] == "Baubillionaire" and "???" or v108[2]);
                        rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v114 and Color3.new(0.2, 1, 0.2) or Color3.new(1, 1, 1);
                        l_ProximityPrompt_0.Enabled = v106[script.Name] and v106[script.Name][1] > 2 and v114;
                        rig.PrimaryPart.counterPoint.counter.Enabled = true;
                    end;
                    return;
                end;
            end);
            l_baublecharge24_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 440 ]]
                -- upvalues: v108 (ref), l_baublecharge24_0 (copy), l_ProximityPrompt_0 (copy), v106 (ref)
                if v108 then
                    local v116 = l_baublecharge24_0.Value >= v108[2];
                    rig.PrimaryPart.counterPoint.counter.label.Text = l_baublecharge24_0.Value .. " / " .. (v108[1] == "Baubillionaire" and "???" or v108[2]);
                    rig.PrimaryPart.counterPoint.counter.label.TextColor3 = v116 and Color3.new(0.2, 1, 0.2) or Color3.new(1, 1, 1);
                    l_ProximityPrompt_0.Enabled = v106[script.Name] and v106[script.Name][1] > 2 and v116;
                end;
            end);
        else
            rig.PrimaryPart.counterPoint.counter.Enabled = false;
            rig.PrimaryPart.itemPoint.counter.Enabled = false;
            rig.PrimaryPart.itemPoint.VFX.Enabled = false;
        end;
    end, 
    Steps = {
        {
            npc = NPC, 
            data = "ItemMinigame,Bauble Detector,100,1", 
            reward = "item,Bauble Detector", 
            dialogue = {
                start = {
                    {
                        "Felicitations, player of minigames! Looking to participate in the local festivities? I have games to play and gifts to award!"
                    }, 
                    {
                        "There are magic baubles hidden throughout this place! If you can find them, they will charge up this Gift Globe next to me."
                    }, 
                    {
                        "Collect enough baubles and exclusive items shall be your reward!"
                    }, 
                    {
                        "Let's start with a game of Hide and Seek. There are baubles hidden beneath the ground... You will need a special tool to find them - the Bauble Detector!"
                    }, 
                    {
                        "You can obtain the Bauble Detector by playing minigames. So go out there and play! Good luck!"
                    }
                }, 
                mid = {
                    {
                        "Find the Bauble Detector, it should be in a minigame somewhere."
                    }
                }, 
                finish = {
                    {
                        "Not too heavy for you, I hope!"
                    }
                }
            }, 
            hint = "Play minigames until you find the Bauble Detector."
        }, 
        {
            npc = NPC, 
            data = "Interaction,blueBauble,Collect 5 Baubles,5", 
            reward = "choice,2", 
            dialogue = {
                start = {
                    {
                        "Now then, it's pretty straight forward to use that thing. It will ping faster the closer you are to a bauble. When you get close enough, it will be extracted!"
                    }, 
                    {
                        "Let's get you started then. Find 5 Baubles, and your first reward is yours!"
                    }
                }, 
                mid = {
                    {
                        "Look around using the Bauble Detector and find 5 Baubles for me."
                    }
                }, 
                finish = {
                    {
                        "Excellent!"
                    }
                }
            }, 
            hint = "Use the Bauble Detector and look for 5 Baubles.", 
            serverTriggerStart = function(v117, _, v119) --[[ Line: 525 ]] --[[ Name: serverTriggerStart ]]
                if not v119 then
                    pcall(function() --[[ Line: 527 ]]
                        -- upvalues: v117 (copy)
                        local v120 = require(game.ReplicatedStorage.Inventory);
                        if not v120.getgearequipped(v117, "Bauble Detector") then
                            v120.setgearequipped(v117, "Bauble Detector", true);
                            local l_Character_0 = v117.Character;
                            if l_Character_0 then
                                local l_Humanoid_2 = l_Character_0:FindFirstChild("Humanoid");
                                if l_Humanoid_2 then
                                    l_Humanoid_2:UnequipTools();
                                    game.ServerStorage.Gears["Bauble Detector"]:clone().Parent = l_Character_0;
                                    return;
                                else
                                    game.ServerStorage.Gears["Bauble Detector"]:clone().Parent = v117.Backpack;
                                    return;
                                end;
                            else
                                game.ServerStorage.Gears["Bauble Detector"]:clone().Parent = v117.Backpack;
                            end;
                        end;
                    end);
                end;
            end
        }, 
        {
            npc = NPC, 
            data = "Interaction,sack,Retrieve your reward,1", 
            reward = "points,250", 
            dialogue = {
                start = {
                    {
                        "As you can see, the baubles have automatically charged up the globe! All you need to do is walk up and take what's now yours!"
                    }
                }, 
                mid = {
                    {
                        "As you can see, the baubles have automatically charged up the globe! All you need to do is walk up and take what's now yours!"
                    }
                }, 
                finish = {
                    {
                        "Let's get on to the fun stuff, shall we?"
                    }
                }
            }, 
            hint = "Collect your reward from the Gift Globe next to the Elf"
        }, 
        {
            npc = NPC, 
            data = "Item,Snowball Cannon,Obtain the Snowball Cannon in Collection Contention,1", 
            reward = "points,500", 
            dialogue = {
                start = {
                    {
                        "You been pelted by those Gingerbread Men yet? They're causing quite the riot, aren't they? You can set them straight, and take their bauble to boot!"
                    }, 
                    {
                        "I hear a Snowball Cannon is being awarded as a prize in a minigame called Collection Contention. That would be perfect to get back at those pesky biscuits!"
                    }, 
                    {
                        "I believe if you collect 30 toys in that minigame, you will win the weapon. Can you do this? Good!"
                    }
                }, 
                mid = {
                    {
                        "Play Collection Contention and win that Snowball Cannon! You can do so by collecting at least 30 toys."
                    }
                }, 
                finish = {
                    {
                        "Now the fun begins!"
                    }
                }
            }, 
            hint = "Play Collection Contention and collect 30 toys to win the Snowball Cannon"
        }, 
        {
            npc = NPC, 
            data = "Interaction,blueBauble,Shoot 5 Gingerbread Men in Lobby,5", 
            reward = "choice,3", 
            dialogue = {
                start = {
                    {
                        "Now then, use your new cannon to fire back at those Gingerbread Men!"
                    }, 
                    {
                        "They won't make it easy, you'll probably need to give chase, but that adds to the fun, doesn't it?"
                    }, 
                    {
                        "Go out and obtain 10 more Baubles, from either shooting Gingerbread Men or using the Bauble Detector. Your next award awaits!"
                    }
                }, 
                mid = {
                    {
                        "Found those baubles yet?"
                    }
                }, 
                finish = {
                    {
                        "That's another one! Remember to retrieve your reward from the Gift Globe!"
                    }
                }
            }, 
            hint = "Shoot 5 Gingerbread Men in the Lobby", 
            triggerStart = function(_) --[[ Line: 603 ]] --[[ Name: triggerStart ]]

            end, 
            trigger = function(_) --[[ Line: 606 ]] --[[ Name: trigger ]]

            end, 
            serverTriggerStart = function(v125, _, v127) --[[ Line: 609 ]] --[[ Name: serverTriggerStart ]]
                if not v127 then
                    pcall(function() --[[ Line: 611 ]]
                        -- upvalues: v125 (copy)
                        local v128 = require(game.ReplicatedStorage.Inventory);
                        if not v128.getgearequipped(v125, "Snowball Cannon") then
                            v128.setgearequipped(v125, "Snowball Cannon", true);
                            local l_Character_1 = v125.Character;
                            if l_Character_1 then
                                local l_Humanoid_3 = l_Character_1:FindFirstChild("Humanoid");
                                if l_Humanoid_3 then
                                    l_Humanoid_3:UnequipTools();
                                    game.ServerStorage.Gears["Snowball Cannon"]:clone().Parent = l_Character_1;
                                    return;
                                else
                                    game.ServerStorage.Gears["Snowball Cannon"]:clone().Parent = v125.Backpack;
                                    return;
                                end;
                            else
                                game.ServerStorage.Gears["Snowball Cannon"]:clone().Parent = v125.Backpack;
                            end;
                        end;
                    end);
                end;
            end
        }, 
        {
            npc = NPC, 
            data = "Interaction,redBauble,Find 3 Red Baubles in Minigames,3", 
            reward = "item,Top of Tree", 
            dialogue = {
                start = {
                    {
                        "Have you seen any Red Baubles yet? They are worth 5 baubles, and appear stuck inside a glass sphere which can be found in minigames sometimes. You can use your Snowball Cannon to break free and collect them!"
                    }, 
                    {
                        "Let's give that a go, shall we? Play some minigames to find 3 Red Baubles. Use your cannon to get to them!"
                    }
                }, 
                mid = {
                    {
                        "Have you got the baubles yet?"
                    }
                }, 
                finish = {
                    {
                        "You did it! Now for the final game..."
                    }
                }
            }, 
            hint = "Break free 3 Red Baubles found in minigames.", 
            triggerStart = function(_) --[[ Line: 650 ]] --[[ Name: triggerStart ]]

            end
        }, 
        {
            npc = NPC, 
            data = "Interaction,goldBauble,Defeat the Evil Snowman in Lobby,1", 
            reward = "item,Snow Fiend", 
            dialogue = {
                start = {
                    {
                        "Have you seen the Evil Snowman yet? He will sometimes show himself in the Lobby. If you come across a magical crystal, shooting it with your Snowball Cannon to break it open!"
                    }, 
                    {
                        "Evil Snowman will break free, and begin the ultimate snowball fight! Defeat him, and a super rare Gold Bauble - worth 25 baubles - will be your reward!"
                    }, 
                    {
                        "Up to the task? Well then good luck, epic minigamer!"
                    }
                }, 
                mid = {
                    {
                        "Have you defeated him yet?"
                    }
                }, 
                finish = {
                    {
                        "Jolly Christmas! You've had a taste of all the games I have to offer! Now you're free to use any means necessary to obtain more baubles and earn more rewards from the Gift Globe!"
                    }, 
                    {
                        "There's also an uber rare reward that will be given away at the end of the event! Climb the leaderboard of baubles and it could be yours! Merry Christmas, epic minigamer!"
                    }
                }
            }, 
            hint = "Find and defeat the Evil Snowman in the Lobby", 
            triggerStart = function(_) --[[ Line: 673 ]] --[[ Name: triggerStart ]]

            end
        }
    }
};