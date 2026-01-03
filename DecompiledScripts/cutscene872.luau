runService = game:GetService("RunService");
replicatedStorage = game:GetService("ReplicatedStorage");
textChatService = game:GetService("TextChatService");
debris = game:GetService("Debris");
tweenService = game:GetService("TweenService");
userInputService = game:GetService("UserInputService");
player = game.Players.LocalPlayer;
camera = workspace.CurrentCamera;
storageQuestStuff = replicatedStorage.questStuff;
lobbyQuestStuff = workspace.Lobby.QuestStuff;
questStuff = script.Parent;
qid = "hallo2025";
qStuff = storageQuestStuff.QuestList[qid].stuff;
mmin = math.min;
easing = require(replicatedStorage:WaitForChild("Easing"));
lcm = require(replicatedStorage:WaitForChild("LoadCharacterModule"));
cgui = script:WaitForChild("CalGUI");
renderStepped = runService.RenderStepped;
tweenCam = function(v0, v1, v2, v3) --[[ Line: 26 ]] --[[ Name: tweenCam ]]
    local v4 = easing[v3] or easing.inOutSine;
    local v5 = 0;
    local v6 = 0;
    while v6 < 1 do
        v6 = mmin(1, v6 + v5 / v2);
        camera.CFrame = v0:Lerp(v1, v4(v6, 0, 1, 1));
        v5 = renderStepped:Wait();
    end;
end;
speech = function(v7, v8) --[[ Line: 37 ]] --[[ Name: speech ]]
    textChatService:DisplayBubble(v7.Head, v8);
end;
cfn = CFrame.new;
getWeld = function(v9, v10) --[[ Line: 43 ]] --[[ Name: getWeld ]]
    for _, v12 in ipairs(v9:GetChildren()) do
        if v12:IsA("Weld") and v12.Part0 == v9 and v12.Part1 == v10 then
            return v12;
        end;
    end;
end;
r6sCache = {};
scaleR6 = function(v13, v14) --[[ Line: 52 ]] --[[ Name: scaleR6 ]]
    if not r6sCache[v13] then
        r6sCache[v13] = {};
        local v15 = {
            v13.HumanoidRootPart.RootJoint, 
            v13.Torso.Neck, 
            v13.Torso["Left Shoulder"], 
            v13.Torso["Right Shoulder"], 
            v13.Torso["Left Hip"], 
            v13.Torso["Right Hip"]
        };
        for _, v17 in next, v15 do
            local v18 = {};
            local l_Part1_0 = v17.Part1;
            local l_OriginalSize_0 = l_Part1_0:FindFirstChild("OriginalSize");
            if not l_OriginalSize_0 then
                l_OriginalSize_0 = Instance.new("Vector3Value");
                l_OriginalSize_0.Name = "OriginalSize";
                l_OriginalSize_0.Value = l_Part1_0.Size;
                l_OriginalSize_0.Parent = l_Part1_0;
            end;
            v18[1] = {
                l_Part1_0, 
                l_OriginalSize_0
            };
            v18[2] = {
                v17, 
                v17.C0, 
                v17.C1
            };
            r6sCache[v13][#r6sCache[v13] + 1] = v18;
        end;
        for _, v22 in next, v13:GetChildren() do
            if (v22:IsA("Accessory") or v22:IsA("Hat")) and v22:FindFirstChild("Handle") then
                local v23 = {};
                local l_OriginalSize_1 = v22.Handle:FindFirstChild("OriginalSize");
                if not l_OriginalSize_1 then
                    l_OriginalSize_1 = Instance.new("Vector3Value");
                    l_OriginalSize_1.Name = "OriginalSize";
                    l_OriginalSize_1.Value = v22.Handle.Size;
                    l_OriginalSize_1.Parent = v22.Handle;
                end;
                v23[1] = {
                    v22.Handle, 
                    l_OriginalSize_1
                };
                local v25 = getWeld(v13.Head, v22.Handle);
                if v25 then
                    v23[2] = {
                        v25, 
                        v25.C0, 
                        v25.C1
                    };
                end;
                local l_SpecialMesh_0 = v22.Handle:FindFirstChildOfClass("SpecialMesh");
                if l_SpecialMesh_0 then
                    local l_OriginalSize_2 = l_SpecialMesh_0:FindFirstChild("OriginalSize");
                    if not l_OriginalSize_2 then
                        l_OriginalSize_2 = Instance.new("Vector3Value");
                        l_OriginalSize_2.Name = "OriginalSize";
                        l_OriginalSize_2.Value = l_SpecialMesh_0.Scale;
                        l_OriginalSize_2.Parent = l_SpecialMesh_0;
                    end;
                    v23[3] = {
                        l_SpecialMesh_0, 
                        l_OriginalSize_2
                    };
                end;
                r6sCache[v13][#r6sCache[v13] + 1] = v23;
            end;
        end;
    end;
    for _, v29 in next, r6sCache[v13] do
        if v29[3] then
            v29[1][1].Size = v29[1][2].Value * v14;
            local v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41 = v29[2][2]:components();
            v30 = v30 * v14.X;
            v31 = v31 * v14.Y;
            v32 = v32 * v14.Z;
            v29[2][1].C0 = cfn(v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41);
            local v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53 = v29[2][3]:components();
            v42 = v42 * v14.X;
            v43 = v43 * v14.Y;
            v44 = v44 * v14.Z;
            v29[2][1].C1 = cfn(v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53);
            v29[3][1].Scale = v29[3][2].Value * v14;
        else
            v29[1][1].Size = v29[1][2].Value * v14;
            local v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65 = v29[2][2]:components();
            v54 = v54 * v14.X;
            v55 = v55 * v14.Y;
            v56 = v56 * v14.Z;
            v29[2][1].C0 = cfn(v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65);
            local v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77 = v29[2][3]:components();
            v66 = v66 * v14.X;
            v67 = v67 * v14.Y;
            v68 = v68 * v14.Z;
            v29[2][1].C1 = cfn(v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77);
        end;
    end;
end;
hatTex = "rbxassetid://35624587";
pantsTex = "rbxassetid://8451641";
Morph = function(v78, v79) --[[ Line: 141 ]] --[[ Name: Morph ]]
    for _, v81 in ipairs(v78:GetChildren()) do
        if v81:IsA("CharacterMesh") then
            v81:Destroy();
        end;
    end;
    v78:SetAttribute("OriginalCFrame", v78:GetAttribute("OriginalCFrame") or v78.HumanoidRootPart.CFrame);
    v78:SetAttribute("Offset", CFrame.new(0, 0, 0));
    v78.Head.Handle.Transparency = 1;
    v78.ears3.Transparency = 0;
    v78.Head.Transparency = 0;
    v78.Head.face.Transparency = 0;
    local l_brasstophat_0 = v78:FindFirstChild("brasstophat");
    if l_brasstophat_0 then
        v78.brasstophat.Handle.Mesh.TextureId = hatTex;
        v78.brasstophat.Handle.Transparency = 0;
    else
        v78.Handle.Mesh.TextureId = hatTex;
        v78.Handle.Transparency = 0;
    end;
    v78.Pants.PantsTemplate = pantsTex;
    for _, v84 in ipairs(v78:GetChildren()) do
        if v84:IsA("BasePart") and v84.Name ~= "HumanoidRootPart" then
            v84.BrickColor = BrickColor.new("Bright green");
            v84.Transparency = 0;
        end;
    end;
    if v79 == 1 then
        scaleR6(v78, (Vector3.new(1, 0.6000000238418579, 1, 0)));
        for _, v86 in ipairs(qStuff.original:GetChildren()) do
            v86:Clone().Parent = v78;
        end;
        v78.HumanoidRootPart.CFrame = v78:GetAttribute("OriginalCFrame") * CFrame.new(0, -1.25, 0);
        v78:SetAttribute("Offset", CFrame.new(0, -1.5, 0));
        return;
    elseif v79 == 2 then
        scaleR6(v78, (Vector3.new(1, 1, 1, 0)));
        for _, v88 in ipairs(qStuff.skeleton:GetChildren()) do
            v88:Clone().Parent = v78;
        end;
        v78.Head.Handle.Transparency = 0;
        v78.Head.Transparency = 1;
        v78.Head.face.Transparency = 1;
        v78.ears3.Transparency = 1;
        v78.HumanoidRootPart.CFrame = v78:GetAttribute("OriginalCFrame");
        return;
    else
        if v79 == 3 then
            scaleR6(v78, (Vector3.new(1, 1, 1, 0)));
            for _, v90 in ipairs(qStuff.original:GetChildren()) do
                v90:Clone().Parent = v78;
            end;
            v78.Head.face.Transparency = 1;
            if l_brasstophat_0 then
                v78.brasstophat.Handle.Mesh.TextureId = "";
                v78.brasstophat.Handle.Transparency = 0.6;
            else
                v78.Handle.Mesh.TextureId = "";
                v78.Handle.Transparency = 0.6;
            end;
            v78.Pants.PantsTemplate = "";
            for _, v92 in ipairs(v78:GetChildren()) do
                if v92:IsA("BasePart") and v92.Name ~= "HumanoidRootPart" then
                    v92.BrickColor = BrickColor.new("Mint");
                    v92.Transparency = 0.6;
                end;
            end;
            v78.HumanoidRootPart.CFrame = v78:GetAttribute("OriginalCFrame");
        end;
        return;
    end;
end;
getCFrameOffsets = function(v93, v94) --[[ Line: 209 ]] --[[ Name: getCFrameOffsets ]]
    v94 = v94 or v93.PrimaryPart;
    local v95 = {};
    for _, v97 in next, v93:GetDescendants() do
        if v97:IsA("BasePart") and v97 ~= v94 then
            v95[v97] = v94.CFrame:ToObjectSpace(v97.CFrame);
        end;
    end;
    return v95;
end;
setCFrameOffsets = function(v98, v99, v100) --[[ Line: 220 ]] --[[ Name: setCFrameOffsets ]]
    v100 = v100 or v98.PrimaryPart;
    for v101, v102 in next, v99 do
        v101.CFrame = v100.CFrame * v102;
    end;
end;
cache = {};
return {
    preload = function() --[[ Line: 229 ]] --[[ Name: preload ]]
        local l_Value_0 = player.Misc.hallo2025Consequence.Value;
        cache.map = questStuff.cutsceneSet:Clone();
        cache.npcs = {};
        cache.npcs.steve = cache.map.QuestStuff.NPCs.Steve;
        if l_Value_0 ~= 0 then
            coroutine.wrap(Morph)(cache.npcs.steve, l_Value_0);
        end;
        cache.npcs.player = lcm(player, nil);
        cache.map.Parent = workspace.Stuff;
    end, 
    deload = function() --[[ Line: 240 ]] --[[ Name: deload ]]
        cache.npcs = nil;
        cache.map:Destroy();
    end, 
    sequence = function(_) --[[ Line: 244 ]] --[[ Name: sequence ]]
        local l_random_0 = math.random;
        local l_min_0 = math.min;
        local _ = userInputService.TouchEnabled;
        if userInputService.GamepadEnabled then
            local _ = player.lastinputtype.Value ~= "pc";
        end;
        local l_Value_1 = player.salad.Value;
        local v110 = string.split(player.Misc.hallo2025PotionRoll.Value, ",");
        local l_hallo2025Consequence_0 = player.Misc.hallo2025Consequence;
        local v112 = {
            1, 
            2, 
            3
        };
        if l_hallo2025Consequence_0.Value ~= 0 then
            table.remove(v112, l_hallo2025Consequence_0.Value);
        end;
        local v113 = v112[l_random_0(1, #v112)];
        local v114 = {
            false, 
            player.Misc.hallo2025PotionRoll.Value, 
            0
        };
        local l_CFrame_0 = cache.npcs.steve.HumanoidRootPart.CFrame;
        local v116 = CFrame.new(cache.npcs.steve.HumanoidRootPart.Position, (Vector3.new(cache.map.QuestStuff.Sets.Cauldron.PrimaryPart.Position.X, cache.npcs.steve.HumanoidRootPart.Position.Y, cache.map.QuestStuff.Sets.Cauldron.PrimaryPart.Position.Z)));
        local l_Cauldron_0 = cache.map.QuestStuff.Sets.Cauldron;
        local l_PrimaryPart_0 = l_Cauldron_0.PrimaryPart;
        local v119 = getCFrameOffsets(l_Cauldron_0, l_PrimaryPart_0);
        local v120 = cgui:Clone();
        local l_buttons_0 = v120.buttons;
        local l_ingredients_0 = l_buttons_0.ingredients;
        local l_selected_0 = l_buttons_0.selected;
        local l_cancelmbutton_0 = l_buttons_0.cancelmbutton;
        local l_TextLabel_0 = l_buttons_0.TextLabel;
        l_TextLabel_0.Text = "Choose the first ingredient";
        local v126 = {
            l_ingredients_0.b1.Image, 
            l_ingredients_0.b2.Image, 
            l_ingredients_0.b3.Image
        };
        local v127 = {
            Color3.new(1, 1, 0), 
            Color3.new(0, 1, 0), 
            Color3.new(1, 0, 0)
        };
        local v128 = string.split(l_Value_1);
        for v129, v130 in ipairs(v110) do
            if tonumber(v130) and v130 ~= "0" then
                l_selected_0["b" .. v129].ingr.Image = v126[tonumber(v128[v129])];
                l_selected_0["b" .. v129].ingr.ImageTransparency = 0.5;
                l_selected_0["b" .. v129].mark.Visible = false;
            end;
        end;
        l_selected_0.b1.highlight.Visible = true;
        l_selected_0.b1.arrow.Visible = true;
        local v131 = {};
        local v132 = 1;
        local v133 = {};
        local v134 = nil;
        local function v157() --[[ Line: 313 ]] --[[ Name: Try ]]
            -- upvalues: v133 (ref), v116 (copy), v126 (copy), l_PrimaryPart_0 (copy), l_random_0 (copy), l_Cauldron_0 (copy), v127 (copy), l_Value_1 (copy), v114 (copy), v120 (copy), v134 (ref), v113 (ref), l_min_0 (copy), v119 (copy), v112 (ref), l_CFrame_0 (copy), v132 (ref), l_ingredients_0 (copy), l_selected_0 (copy), l_cancelmbutton_0 (copy)
            local v135 = table.concat(v133, ",");
            task.spawn(function() --[[ Line: 315 ]]
                -- upvalues: v116 (ref)
                for _ = 1, 30 do
                    cache.npcs.steve.HumanoidRootPart.CFrame = cache.npcs.steve.HumanoidRootPart.CFrame:Lerp(v116 * (cache.npcs.steve:GetAttribute("Offset") or cfn()), 0.1);
                    renderStepped:Wait();
                end;
            end);
            tweenCam(script.camPart1.CFrame, script.camPart2.CFrame, 0.5);
            for _, v138 in ipairs(v133) do
                local v139 = script.ingr:Clone();
                local l_ingr_0 = v139.ingr;
                l_ingr_0.img.Image = v126[v138];
                l_ingr_0.Enabled = true;
                v139.CFrame = l_PrimaryPart_0.CFrame + Vector3.new(0, 3, 0, 0);
                v139.Parent = cache.map.QuestStuff.Objects;
                task.wait(0.5);
                tweenService:Create(v139, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                    CFrame = l_PrimaryPart_0.CFrame
                }):Play();
                task.wait(0.5);
                l_PrimaryPart_0.poof.PlaybackSpeed = 0.5 + (l_random_0() - 0.5) * 0.05;
                l_PrimaryPart_0.poof:Play();
                local v141 = l_Cauldron_0.Dip.Attachment.Plode:Clone();
                v141.Name = "nfx1";
                v141.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, v127[v138]), 
                    ColorSequenceKeypoint.new(1, v127[v138])
                });
                v141.Parent = l_Cauldron_0.Dip.Attachment;
                v141:Emit(25);
                debris:AddItem(v141, 3);
                local v142 = l_Cauldron_0.Dip.Attachment.ParticleEmitter:Clone();
                v142.Name = "nfx2";
                v142.Color = v141.Color;
                v142.Parent = l_Cauldron_0.Dip.Attachment;
                v142:Emit(25);
                debris:AddItem(v142, 3);
                l_Cauldron_0.Dip.Color = v127[v138];
                v139:Destroy();
                task.wait(0.5);
            end;
            if v135 == l_Value_1 then
                v114[1] = true;
                task.wait(1);
                l_Cauldron_0.Dip.Color = Color3.new(0, 1, 1);
                v120.success:Play();
                task.wait(1);
                speech(cache.npcs.steve, "Me think that right! Human done good thing!");
                task.wait(5);
                v134 = true;
                pcall(function() --[[ Line: 361 ]]
                    local l_Cauldron_1 = lobbyQuestStuff.Sets.Cauldron;
                    l_Cauldron_1.PrimaryPart.ffx:Destroy();
                    l_Cauldron_1.PrimaryPart.promptInteract.Enabled = false;
                end);
                return;
            else
                local v144 = {
                    0, 
                    0, 
                    0
                };
                local v145 = string.split(l_Value_1);
                for v146, v147 in ipairs(v133) do
                    if tostring(v147) == v145[v146] then
                        v144[v146] = 1;
                    end;
                end;
                v133 = {};
                v114[1] = false;
                v114[2] = table.concat(v144, ",");
                v114[3] = v113;
                task.wait(1);
                speech(cache.npcs.steve, "Hmmm...that not look righ-");
                l_PrimaryPart_0.rumble:Play();
                l_PrimaryPart_0.rumble.PlaybackSpeed = 0.5;
                local l_CFrame_1 = l_PrimaryPart_0.CFrame;
                local v149 = 0;
                local v150 = 0;
                while v150 < 1 do
                    v150 = l_min_0(1, v150 + v149 / 2);
                    l_PrimaryPart_0.CFrame = l_CFrame_1 + Vector3.new((l_random_0() - 0.5) * v150, (l_random_0() - 0.5) * v150, (l_random_0() - 0.5) * v150);
                    l_PrimaryPart_0.rumble.PlaybackSpeed = 0.5 + easing.inExpo(v150, 0, 1, 1) * 5;
                    setCFrameOffsets(l_Cauldron_0, v119, l_PrimaryPart_0);
                    v149 = renderStepped:Wait();
                end;
                l_PrimaryPart_0.rumble:Stop();
                l_PrimaryPart_0.CFrame = l_CFrame_1;
                setCFrameOffsets(l_Cauldron_0, v119, l_PrimaryPart_0);
                local l_Explosion_0 = Instance.new("Explosion");
                l_Explosion_0.BlastRadius = 0;
                l_Explosion_0.Position = cache.map.QuestStuff.Sets.Cauldron.PrimaryPart.Position;
                l_Explosion_0.Parent = workspace;
                v120.explode:Play();
                l_Cauldron_0.Dip.Color = Color3.new(0, 0, 0);
                coroutine.wrap(Morph)(cache.npcs.steve, v113);
                coroutine.wrap(Morph)(lobbyQuestStuff.NPCs.Steve, v113);
                coroutine.wrap(Morph)(storageQuestStuff.Talkers.Steve, v113);
                v112 = {
                    1, 
                    2, 
                    3
                };
                table.remove(v112, v113);
                v113 = v112[l_random_0(1, #v112)];
                task.wait(4);
                if not table.find(v144, 1) then
                    speech(cache.npcs.steve, "Me think none correct. Try different order.");
                else
                    speech(cache.npcs.steve, "Me think one correct. Try different order.");
                end;
                task.spawn(function() --[[ Line: 424 ]]
                    -- upvalues: l_CFrame_0 (ref)
                    for _ = 1, 30 do
                        cache.npcs.steve.HumanoidRootPart.CFrame = cache.npcs.steve.HumanoidRootPart.CFrame:Lerp(l_CFrame_0 * (cache.npcs.steve:GetAttribute("Offset") or cfn()), 0.1);
                        renderStepped:Wait();
                    end;
                end);
                task.wait(5);
                tweenCam(script.camPart2.CFrame, script.camPart1.CFrame, 0.5);
                v132 = 1;
                for v153, v154 in ipairs({
                    l_ingredients_0.b1, 
                    l_ingredients_0.b2, 
                    l_ingredients_0.b3
                }) do
                    l_selected_0["b" .. v153].ingr.Image = "";
                    l_selected_0["b" .. v153].ingr.ImageTransparency = 0;
                    l_selected_0["b" .. v153].mark.Visible = true;
                    l_selected_0["b" .. v153].highlight.Visible = false;
                    l_selected_0["b" .. v153].highlight.ImageColor3 = Color3.new(1, 1, 1);
                    v154.Visible = true;
                end;
                for v155, v156 in ipairs(v144) do
                    if v156 == 1 then
                        l_selected_0["b" .. v155].ingr.Image = v126[tonumber(v145[v155])];
                        l_selected_0["b" .. v155].ingr.ImageTransparency = 0.5;
                        l_selected_0["b" .. v155].mark.Visible = false;
                    end;
                end;
                l_selected_0.b1.highlight.Visible = true;
                l_selected_0.b1.arrow.Visible = true;
                v120.Enabled = true;
                l_cancelmbutton_0.Visible = true;
                return;
            end;
        end;
        for v158, v159 in ipairs({
            l_ingredients_0.b1, 
            l_ingredients_0.b2, 
            l_ingredients_0.b3
        }) do
            v131[#v131 + 1] = v159.InputBegan:Connect(function(v160) --[[ Line: 455 ]]
                -- upvalues: v120 (copy), l_selected_0 (copy), v132 (ref), v126 (copy), v158 (copy), v159 (copy), v133 (ref), l_TextLabel_0 (copy), l_cancelmbutton_0 (copy), v157 (copy)
                if v160.UserInputType == Enum.UserInputType.MouseButton1 or v160.UserInputType == Enum.UserInputType.Touch then
                    v120.select:Play();
                    l_selected_0["b" .. v132].ingr.Image = v126[tonumber(v158)];
                    l_selected_0["b" .. v132].ingr.ImageTransparency = 0;
                    l_selected_0["b" .. v132].mark.Visible = false;
                    l_selected_0["b" .. v132].highlight.ImageColor3 = Color3.new(1, 1, 0.5);
                    l_selected_0["b" .. v132].arrow.Visible = false;
                    v159.Visible = false;
                    v133[#v133 + 1] = v158;
                    v132 = v132 + 1;
                    if v132 > 3 then
                        v120.done:Play();
                        l_TextLabel_0.Text = "";
                        l_cancelmbutton_0.Visible = false;
                        task.wait(1.5);
                        v120.Enabled = false;
                        v157();
                        return;
                    else
                        l_selected_0["b" .. v132].highlight.ImageColor3 = Color3.new(1, 1, 1);
                        l_selected_0["b" .. v132].highlight.Visible = true;
                        l_selected_0["b" .. v132].arrow.Visible = true;
                        if v132 == 2 then
                            l_TextLabel_0.Text = "Choose the second ingredient";
                            return;
                        else
                            l_TextLabel_0.Text = "Choose the third ingredient";
                        end;
                    end;
                end;
            end);
        end;
        v131[#v131 + 1] = l_cancelmbutton_0.InputBegan:Connect(function(v161) --[[ Line: 486 ]]
            -- upvalues: v134 (ref)
            if v161.UserInputType == Enum.UserInputType.MouseButton1 or v161.UserInputType == Enum.UserInputType.Touch then
                v134 = true;
            end;
        end);
        local l_steve_0 = cache.npcs.steve;
        local l_Animation_0 = Instance.new("Animation");
        l_Animation_0.AnimationId = "rbxassetid://7611702707";
        l_steve_0:FindFirstChildOfClass("Humanoid"):WaitForChild("Animator"):LoadAnimation(l_Animation_0):Play();
        camera.CFrame = script.camPart2.CFrame;
        task.wait(1);
        speech(cache.npcs.steve, "Human need put ingredient in correct order. Better get right...");
        task.wait(5);
        tweenCam(script.camPart2.CFrame, script.camPart1.CFrame, 0.5);
        task.wait(0.1);
        v120.Parent = player.PlayerGui;
        repeat
            task.wait(0.1);
        until v134;
        v120:Destroy();
        return v114;
    end
};