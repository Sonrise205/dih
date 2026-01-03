replicatedStorage = game:GetService("ReplicatedStorage");
players = game:GetService("Players");
httpService = game:GetService("HttpService");
tweenService = game:GetService("TweenService");
runService = game:GetService("RunService");
debris = game:GetService("Debris");
step = runService.RenderStepped;
remote = replicatedStorage:WaitForChild("spawnItem");
remote2 = replicatedStorage:WaitForChild("spawnItemAdvanced");
drops = replicatedStorage:WaitForChild("Drops");
getDDNumberString = function(v0) --[[ Line: 13 ]] --[[ Name: getDDNumberString ]]
    local v1 = string.sub(v0, 1, #v0 - 2);
    local v2 = string.sub(v0, #v0 - 1);
    return string.sub("00", #v1 + 1) .. v1 .. v2;
end;
getNumberString = function(v3) --[[ Line: 20 ]] --[[ Name: getNumberString ]]
    local v4 = tostring(v3 * 10);
    if string.sub(v4, #v4) == "0" then
        return tostring(v3) .. ".0";
    else
        return (tostring(v3));
    end;
end;
GetTime = function(v5) --[[ Line: 31 ]] --[[ Name: GetTime ]]
    local v6 = v5 % 60;
    v6 = floor(v6 * 10 + 0.5) / 10;
    local v7 = tostring(floor(v5 / 60));
    local v8 = getNumberString(v6);
    if v5 > 60 then
        return v7 .. ":" .. getDDNumberString(v8);
    else
        return v8;
    end;
end;
runStopwatch = function(v9, v10, v11, v12, v13) --[[ Line: 43 ]] --[[ Name: runStopwatch ]]
    local l_floor_0 = math.floor;
    local v15 = tick();
    local v16 = 0;
    repeat
        v16 = l_floor_0((tick() - v15) * 10) / 10;
        v10.Text = GetTime(v16);
        task.wait(0);
    until not v9.Parent or v9:GetAttribute("running") == false;
    if not v9.Parent then
        return;
    else
        local v17 = v12[v13];
        if not v17 or v16 < v17 then
            v11.Text = "NEW PERSONAL BEST!";
            v11.TextColor3 = Color3.new(0.5, 1, 0.5);
            replicatedStorage.questStuff.QuestList.xmas2025.stuff.multifunction:FireServer("submitPersonalBest", {
                id = v13, 
                pb = v16
            });
        else
            v11.Text = "Personal best: " .. GetTime(v17);
        end;
        for _ = 1, 5 do
            task.wait(0.3);
            v9.Enabled = false;
            task.wait(0.3);
            v9.Enabled = true;
        end;
        return;
    end;
end;
floor = math.floor;
sub = string.sub;
rad = math.rad;
min = math.min;
cfn = CFrame.new;
cfa = CFrame.Angles;
generateBigItem = function(v19, v20) --[[ Line: 79 ]] --[[ Name: generateBigItem ]]
    local v21 = drops[v19]:Clone();
    v21.Name = "Model";
    for _, v23 in next, v21:GetChildren() do
        if v23:IsA("BasePart") and v23 ~= v21.PrimaryPart then
            local l_Weld_0 = Instance.new("Weld");
            l_Weld_0.C1 = v23.CFrame:ToObjectSpace(v21.PrimaryPart.CFrame);
            l_Weld_0.Part0 = v21.PrimaryPart;
            l_Weld_0.Part1 = v23;
            l_Weld_0.Parent = v23;
            v23.Anchored = false;
        end;
    end;
    local v25 = drops._ItemBig:Clone();
    local l_Ro_0 = v25.Ro;
    local l_Weld_1 = l_Ro_0.Weld;
    local l_Attachment_0 = l_Ro_0.Attachment;
    local l_PointLight_0 = l_Ro_0.PointLight;
    v21.Parent = v25;
    l_Attachment_0.Parent = v21.PrimaryPart;
    l_PointLight_0.Parent = v21.PrimaryPart;
    v25.Parent = workspace;
    v21.PrimaryPart.CFrame = cfn(v20);
    l_Ro_0.CFrame = v21.PrimaryPart.CFrame;
    l_Weld_1.Part1 = v21.PrimaryPart;
    l_Weld_1.C0 = cfn(v21.Offset.Value);
    l_Weld_1.C1 = cfa(rad(0), 0, 0);
    v21.PrimaryPart.Anchored = false;
    l_PointLight_0.Brightness = 1;
    l_Attachment_0:WaitForChild("Appear"):Emit(5);
    l_Attachment_0:WaitForChild("Aura").Enabled = true;
    l_Attachment_0:WaitForChild("Shine").Enabled = true;
    spawn(function() --[[ Line: 112 ]]
        -- upvalues: l_Ro_0 (copy)
        local l_CFrame_0 = l_Ro_0.CFrame;
        local v31 = 0;
        local _ = 0.016666666666666666;
        local v33 = 1;
        while l_Ro_0.Parent do
            v31 = (v31 + v33) % 360;
            l_Ro_0.CFrame = l_CFrame_0 * cfa(0, rad(v31), 0);
            v33 = step:Wait() / 0.016666666666666666;
        end;
    end);
    tweenService:Create(l_Weld_1, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        C0 = cfn(0, v21.Offset.Value.Y + 1, 0)
    }):Play();
    return v25;
end;
standbyeggs = {};
itemAdvCache = {};
return function(v34, v35) --[[ Line: 130 ]]
    local function v53(v36, v37, v38) --[[ Line: 131 ]] --[[ Name: CreateAdvanced ]]
        -- upvalues: v34 (copy)
        if v37 == "big" then
            local v39 = generateBigItem(v36, v38.position);
            itemAdvCache[v38.id] = v39;
            local l_Ro_1 = v39.Ro;
            local l_PrimaryPart_0 = v39.Model.PrimaryPart;
            local _ = l_Ro_1.Weld;
            local _ = l_PrimaryPart_0.Attachment;
            local _ = l_PrimaryPart_0.PointLight;
            task.wait(v38.delay or 1);
            local v45 = false;
            do
                local l_v45_0 = v45;
                l_Ro_1.Touched:Connect(function(v47) --[[ Line: 144 ]]
                    -- upvalues: l_v45_0 (ref), v34 (ref), v36 (copy), v38 (copy)
                    if l_v45_0 then
                        return;
                    else
                        if v34.Character and v47:IsDescendantOf(v34.Character) then
                            print("triggered", v36);
                            l_v45_0 = true;
                            if remote2:InvokeServer(v38.id) then
                                return;
                            else
                                l_v45_0 = false;
                            end;
                        end;
                        return;
                    end;
                end);
                if v38.attachment == "minigame" then
                    local v48 = nil;
                    local l_workspace_FirstChild_0 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                    do
                        local l_v48_0 = v48;
                        if not l_workspace_FirstChild_0 then
                            v39:Destroy();
                        else
                            l_v48_0 = l_workspace_FirstChild_0.AncestryChanged:Connect(function(_, v52) --[[ Line: 162 ]]
                                -- upvalues: l_v48_0 (ref), v39 (copy), v38 (copy)
                                if not v52 then
                                    l_v48_0:Disconnect();
                                    v39:Destroy();
                                    itemAdvCache[v38.id] = nil;
                                end;
                            end);
                        end;
                    end;
                end;
            end;
        end;
    end;
    local function v75(v54, v55) --[[ Line: 173 ]] --[[ Name: CollectAdvanced ]]
        -- upvalues: v34 (copy)
        local v56 = itemAdvCache[v54];
        if v56 then
            itemAdvCache[v54] = nil;
            local l_Ro_2 = v56.Ro;
            local l_PrimaryPart_1 = v56.Model.PrimaryPart;
            local _ = l_Ro_2.Weld;
            local l_Attachment_2 = l_PrimaryPart_1.Attachment;
            local l_PointLight_2 = l_PrimaryPart_1.PointLight;
            l_Attachment_2.Shine.Enabled = false;
            if v55 == v34 then
                for _, v63 in next, v56:GetDescendants() do
                    if v63:IsA("BasePart") or v63:IsA("Decal") then
                        v63.Transparency = 1;
                    end;
                end;
                tweenService:Create(l_PointLight_2, TweenInfo.new(0.6), {
                    Brightness = 0
                }):Play();
                for _, v65 in next, v56.PrimaryPart:GetChildren() do
                    if v65:IsA("Attachment") then
                        for _, v67 in next, v65:GetChildren() do
                            v67.Enabled = false;
                        end;
                    end;
                end;
                l_Attachment_2.Take:Emit(5);
                l_Attachment_2.Appear:Emit(1);
                local v68 = l_Ro_2.Collect:Clone();
                v68.Parent = l_Ro_2;
                v68:Play();
                debris:AddItem(v56, 3);
                return;
            else
                for _, v70 in next, v56:GetDescendants() do
                    if v70:IsA("BasePart") or v70:IsA("Decal") then
                        v70.Transparency = 1;
                    end;
                end;
                tweenService:Create(l_PointLight_2, TweenInfo.new(0.6), {
                    Brightness = 0
                }):Play();
                for _, v72 in next, v56.PrimaryPart:GetChildren() do
                    if v72:IsA("Attachment") then
                        for _, v74 in next, v72:GetChildren() do
                            v74.Enabled = false;
                        end;
                    end;
                end;
                debris:AddItem(v56, 3);
            end;
        end;
    end;
    remote2.OnClientInvoke = function(v76, ...) --[[ Line: 232 ]]
        -- upvalues: v53 (copy), v75 (copy)
        if v76 == "create" then
            v53(...);
            return;
        else
            if v76 == "collect" then
                v75(...);
            end;
            return;
        end;
    end;
    remote.OnClientInvoke = function(v77, v78, v79) --[[ Line: 239 ]]
        -- upvalues: v34 (copy), v35 (copy)
        if v78 == "big" then
            local v80 = generateBigItem(v77, v79.position);
            local l_Ro_3 = v80.Ro;
            local l_PrimaryPart_2 = v80.Model.PrimaryPart;
            local _ = l_Ro_3.Weld;
            local l_Attachment_3 = l_PrimaryPart_2.Attachment;
            local l_PointLight_3 = l_PrimaryPart_2.PointLight;
            local v86 = nil;
            if v79.requirements and v79.requirements.stopWatch then
                local l_Name_0 = v79.requirements.stopWatch.Name;
                local v88 = httpService:JSONDecode(v34.Misc.xmasRoomsPersonalBests.Value);
                v86 = replicatedStorage.questStuff.QuestList.xmas2025.stuff.stopwatch:Clone();
                local l_pb_0 = v86.pb;
                local l_label_0 = v86.label;
                v86.Adornee = v79.requirements.stopWatch;
                v86.Enabled = true;
                coroutine.wrap(runStopwatch)(v86, l_label_0, l_pb_0, v88, l_Name_0);
                local l_stopwatch_0 = v34.PlayerGui:FindFirstChild("stopwatch");
                if l_stopwatch_0 then
                    l_stopwatch_0:Destroy();
                end;
                v86.Parent = v34.PlayerGui;
            end;
            task.wait(v79.delay or 1);
            local v92 = false;
            local v93 = nil;
            v93 = l_Ro_3.Touched:Connect(function(v94) --[[ Line: 269 ]]
                -- upvalues: v92 (ref), v34 (ref), v77 (copy), v93 (ref), v86 (ref), v80 (copy), l_PointLight_3 (copy), l_Attachment_3 (copy), l_Ro_3 (copy)
                if v92 then
                    return;
                else
                    if v34.Character and v94:IsDescendantOf(v34.Character) then
                        v92 = true;
                        if remote:InvokeServer(v77) then
                            v93:Disconnect();
                            if v86 then
                                v86:SetAttribute("running", false);
                            end;
                            for _, v96 in next, v80:GetDescendants() do
                                if v96:IsA("BasePart") or v96:IsA("Decal") then
                                    v96.Transparency = 1;
                                end;
                            end;
                            tweenService:Create(l_PointLight_3, TweenInfo.new(0.6), {
                                Brightness = 0
                            }):Play();
                            for _, v98 in next, v80.PrimaryPart:GetChildren() do
                                if v98:IsA("Attachment") then
                                    for _, v100 in next, v98:GetChildren() do
                                        v100.Enabled = false;
                                    end;
                                end;
                            end;
                            l_Attachment_3.Take:Emit(5);
                            l_Attachment_3.Appear:Emit(1);
                            local v101 = l_Ro_3.Collect:Clone();
                            v101.Parent = l_Ro_3;
                            v101:Play();
                            debris:AddItem(v80, 3);
                            return;
                        else
                            v92 = false;
                        end;
                    end;
                    return;
                end;
            end);
            if v79.attachment == "minigame" then
                local v102 = nil;
                local l_workspace_FirstChild_1 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                do
                    local l_v102_0 = v102;
                    if not l_workspace_FirstChild_1 then
                        v80:Destroy();
                    else
                        l_v102_0 = l_workspace_FirstChild_1.AncestryChanged:Connect(function(_, v106) --[[ Line: 313 ]]
                            -- upvalues: l_v102_0 (ref), v80 (copy)
                            if not v106 then
                                l_v102_0:Disconnect();
                                v80:Destroy();
                            end;
                        end);
                    end;
                end;
            elseif type(v79.attachment) == "userdata" then
                local v107 = nil;
                do
                    local l_v107_0 = v107;
                    l_v107_0 = v79.attachment.AncestryChanged:Connect(function(_, v110) --[[ Line: 322 ]]
                        -- upvalues: l_v107_0 (ref), v93 (ref), v86 (ref), v80 (copy)
                        if not v110 then
                            l_v107_0:Disconnect();
                            v93:Disconnect();
                            if v86 then
                                v86:Destroy();
                            end;
                            v80:Destroy();
                        end;
                    end);
                end;
            end;
            return;
        elseif v78 == "OPAL" then
            local l_FirstChild_0 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.Quartz:FindFirstChild(v77);
            local v112 = l_FirstChild_0:Clone();
            local l_A_PE_0 = v112.A_PE;
            local l_picking_0 = v112.picking;
            local l_picked_0 = v112.picked;
            local l_Size_0 = v112.Size;
            local v117 = drops._ItemSmall:Clone();
            v112.Parent = v117;
            local l_PrimaryPart_3 = v117.PrimaryPart;
            local l_Weld_5 = Instance.new("Weld");
            l_Weld_5.Part0 = l_PrimaryPart_3;
            l_Weld_5.Part1 = v112;
            l_Weld_5.Parent = v112;
            v112.Anchored = false;
            l_PrimaryPart_3.CFrame = CFrame.new(v79.position);
            v117.Parent = workspace.Stuff;
            l_PrimaryPart_3.Name = v77;
            local v120 = nil;
            if v79.requirements and v79.requirements.stopWatch then
                local l_Name_1 = v79.requirements.stopWatch.Parent.Parent.Name;
                local v122 = httpService:JSONDecode(v34.Misc.islandPersonalBests.Value);
                v120 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.stopwatch:Clone();
                local l_pb_1 = v120.pb;
                local l_label_1 = v120.label;
                v120.Adornee = v79.requirements.stopWatch;
                v120.Enabled = true;
                coroutine.wrap(runStopwatch)(v120, l_label_1, l_pb_1, v122, l_Name_1);
                local l_stopwatch_1 = v34.PlayerGui:FindFirstChild("stopwatch");
                if l_stopwatch_1 then
                    l_stopwatch_1:Destroy();
                end;
                v120.Parent = v34.PlayerGui;
            end;
            local v126 = false;
            local v127 = nil;
            l_PrimaryPart_3:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
            l_PrimaryPart_3:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = true;
            if not v79.adornee then
                coroutine.wrap(function() --[[ Line: 373 ]]
                    -- upvalues: l_PrimaryPart_3 (copy), v126 (ref), v127 (ref)
                    local v128 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                    local v129 = CFrame.Angles(0, 1.0471975511965976, 0);
                    while l_PrimaryPart_3.Parent and not v126 do
                        v127 = tweenService:Create(l_PrimaryPart_3, v128, {
                            CFrame = l_PrimaryPart_3.CFrame * v129
                        });
                        v127:Play();
                        task.wait(0.5);
                    end;
                end)();
            end;
            local v130 = tweenService:Create(l_Weld_5, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                C0 = CFrame.new(0, 0.6, 0)
            });
            v130:Play();
            task.wait(0.6);
            local v131 = nil;
            v131 = l_PrimaryPart_3.Touched:Connect(function(v132) --[[ Line: 388 ]]
                -- upvalues: v126 (ref), v34 (ref), v77 (copy), v131 (ref), v120 (ref), v127 (ref), v130 (copy), l_picking_0 (copy), v79 (copy), l_PrimaryPart_3 (copy), l_A_PE_0 (copy), l_Weld_5 (copy), l_Size_0 (copy), l_picked_0 (copy), v112 (copy), v117 (copy), l_FirstChild_0 (copy)
                if v126 then
                    return;
                else
                    if v34.Character and v132:IsDescendantOf(v34.Character) then
                        v126 = true;
                        if remote:InvokeServer(v77) then
                            v131:Disconnect();
                            if v120 then
                                v120:SetAttribute("running", false);
                            end;
                            v127:Cancel();
                            v130:Cancel();
                            l_picking_0:Play();
                            if v79.adornee then
                                l_PrimaryPart_3.Weld:Destroy();
                                l_PrimaryPart_3.Anchored = true;
                            end;
                            l_A_PE_0.Sparks.Enabled = true;
                            l_A_PE_0.Aura.Enabled = false;
                            l_A_PE_0.Aura2.Enabled = false;
                            local l_C0_0 = l_Weld_5.C0;
                            local v134 = CFrame.new();
                            local l_CFrame_1 = l_PrimaryPart_3.CFrame;
                            local l_HumanoidRootPart_0 = v34.Character.HumanoidRootPart;
                            local v137 = l_HumanoidRootPart_0.CFrame:Lerp(l_CFrame_1, 0.5) + Vector3.new(0, 10, 0, 0);
                            local v138 = cfa(0, rad(math.random(0, 359)), 0);
                            local v139 = 0;
                            local v140 = 0;
                            while v139 < 1 do
                                v139 = min(1, v139 + v140 / 0.3333333333333333);
                                local l_CFrame_2 = l_HumanoidRootPart_0.CFrame;
                                v137 = l_CFrame_2:Lerp(l_CFrame_1, 0.5) + Vector3.new(0, 10, 0, 0);
                                local v142 = l_CFrame_1:lerp(v137, v139);
                                local v143 = v137:lerp(l_CFrame_2, v139);
                                local v144 = v142:lerp(v143, v139);
                                l_PrimaryPart_3.CFrame = v144:lerp(v143:lerp(v144, v139), v139) * v138;
                                l_PrimaryPart_3.Size = l_Size_0 * (1 - v139);
                                l_Weld_5.C0 = l_C0_0:Lerp(v134, v139);
                                v138 = v138 * cfa(0, rad(90) * v140, 0);
                                v140 = step:Wait();
                            end;
                            l_A_PE_0.Sparks.Enabled = false;
                            task.delay(0, function() --[[ Line: 438 ]]
                                -- upvalues: l_PrimaryPart_3 (ref)
                                l_PrimaryPart_3:WaitForChild("Sound").Pitch = 1 + (math.random() - 0.5) * 0.2;
                                l_PrimaryPart_3:WaitForChild("Sound"):Play();
                            end);
                            l_picked_0:Play();
                            v112.Transparency = 1;
                            l_A_PE_0.Collect:Emit(18);
                            l_PrimaryPart_3:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = false;
                            debris:AddItem(v117, 1);
                            local v145 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.coinDrop:Clone();
                            local l_TextLabel_0 = v145.TextLabel;
                            l_TextLabel_0.TextColor3 = l_FirstChild_0.Color;
                            l_TextLabel_0.Text = "+" .. (v77 == "qOpal" and 1 or v77 == "qJade" and 2 or v77 == "qGarnet" and 3 or v77 == "qCyan" and 10);
                            v145.Parent = v117;
                            tweenService:Create(v145, TweenInfo.new(0.5), {
                                ExtentsOffsetWorldSpace = Vector3.new((math.random() - 0.5) * 5, 5 + math.random() * 5, (math.random() - 0.5) * 5)
                            }):Play();
                            task.delay(0.5, function() --[[ Line: 454 ]]
                                -- upvalues: v145 (copy)
                                tweenService:Create(v145, TweenInfo.new(0.25), {
                                    Size = UDim2.fromScale(0, 0)
                                }):Play();
                            end);
                            return;
                        else
                            v126 = false;
                        end;
                    end;
                    return;
                end;
            end);
            if v79.attachment == "minigame" then
                local v147 = nil;
                local l_workspace_FirstChild_2 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                do
                    local l_v147_0 = v147;
                    if not l_workspace_FirstChild_2 then
                        v131:Disconnect();
                        v117:Destroy();
                    else
                        l_v147_0 = l_workspace_FirstChild_2.AncestryChanged:Connect(function(_, v151) --[[ Line: 469 ]]
                            -- upvalues: l_v147_0 (ref), v131 (ref), v117 (copy)
                            if not v151 then
                                l_v147_0:Disconnect();
                                v131:Disconnect();
                                v117:Destroy();
                            end;
                        end);
                    end;
                end;
            elseif type(v79.attachment) == "userdata" then
                local v152 = nil;
                do
                    local l_v152_0 = v152;
                    l_v152_0 = v79.attachment.AncestryChanged:Connect(function(_, v155) --[[ Line: 479 ]]
                        -- upvalues: l_v152_0 (ref), v131 (ref), v120 (ref), v117 (copy)
                        if not v155 then
                            l_v152_0:Disconnect();
                            v131:Disconnect();
                            if v120 then
                                v120:Destroy();
                            end;
                            v117:Destroy();
                        end;
                    end);
                end;
            end;
            return;
        elseif v78 == "OPALPUZZLE" then
            standbyeggs = standbyeggs or {};
            if standbyeggs[v77] then
                standbyeggs[v77].tt1stop = true;
                standbyeggs[v77].tt:Cancel();
                if standbyeggs[v77].stopWatch then
                    standbyeggs[v77].stopWatch:SetAttribute("running", false);
                end;
                task.delay(0, function() --[[ Line: 518 ]]
                    -- upvalues: v77 (copy)
                    standbyeggs[v77].child:WaitForChild("appear").Pitch = 1.2 + (math.random() - 0.5) * 0.2;
                    standbyeggs[v77].child:WaitForChild("appear"):Play();
                end);
                local l_CFrame_3 = standbyeggs[v77].child.CFrame;
                local v157 = cfn(v79.position);
                local v158 = v157:Lerp(l_CFrame_3, 0.5) + Vector3.new(0, 5, 0, 0);
                local v159 = cfa(0, 0, 0);
                local v160 = 0;
                local v161 = 0;
                while v160 < 1 do
                    v160 = min(1, v160 + v161 / 0.3);
                    local v162 = l_CFrame_3:lerp(v158, v160);
                    local v163 = v158:lerp(v157, v160);
                    local v164 = v162:lerp(v163, v160);
                    local v165 = v164:lerp(v163:lerp(v164, v160), v160);
                    standbyeggs[v77].child.CFrame = v165 * v159;
                    v161 = step:Wait();
                end;
                standbyeggs[v77].child:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                coroutine.wrap(function() --[[ Line: 541 ]]
                    -- upvalues: v77 (copy)
                    local v166 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                    local v167 = CFrame.Angles(0, 1.0471975511965976, 0);
                    while standbyeggs[v77].child.Parent and not standbyeggs[v77].debounce do
                        standbyeggs[v77].tt = tweenService:Create(standbyeggs[v77].child, v166, {
                            CFrame = standbyeggs[v77].child.CFrame * v167
                        });
                        standbyeggs[v77].tt:Play();
                        task.wait(0.5);
                    end;
                end)();
                local v168 = nil;
                v168 = standbyeggs[v77].child.Touched:Connect(function(v169) --[[ Line: 553 ]]
                    -- upvalues: v77 (copy), v34 (ref), v168 (ref), v79 (copy)
                    if standbyeggs[v77].debounce then
                        return;
                    else
                        if v34.Character and v169:IsDescendantOf(v34.Character) then
                            standbyeggs[v77].debounce = true;
                            if remote:InvokeServer(v77) then
                                v168:Disconnect();
                                standbyeggs[v77].tt:Cancel();
                                standbyeggs[v77].tt2:Cancel();
                                standbyeggs[v77].snd:Play();
                                if v79.adornee then
                                    standbyeggs[v77].child.Weld:Destroy();
                                    standbyeggs[v77].child.Anchored = true;
                                end;
                                standbyeggs[v77].itemFX.Sparks.Enabled = true;
                                standbyeggs[v77].itemFX.Aura.Enabled = false;
                                standbyeggs[v77].itemFX.Aura2.Enabled = false;
                                local l_C0_1 = standbyeggs[v77].w.C0;
                                local v171 = CFrame.new();
                                local l_CFrame_4 = standbyeggs[v77].child.CFrame;
                                local l_HumanoidRootPart_1 = v34.Character.HumanoidRootPart;
                                local v174 = l_HumanoidRootPart_1.CFrame:Lerp(l_CFrame_4, 0.5) + Vector3.new(0, 10, 0, 0);
                                local v175 = cfa(0, rad(math.random(0, 359)), 0);
                                local v176 = 0;
                                local v177 = 0;
                                while v176 < 1 do
                                    v176 = min(1, v176 + v177 / 0.3333333333333333);
                                    local l_CFrame_5 = l_HumanoidRootPart_1.CFrame;
                                    v174 = l_CFrame_5:Lerp(l_CFrame_4, 0.5) + Vector3.new(0, 10, 0, 0);
                                    local v179 = l_CFrame_4:lerp(v174, v176);
                                    local v180 = v174:lerp(l_CFrame_5, v176);
                                    local v181 = v179:lerp(v180, v176);
                                    local v182 = v181:lerp(v180:lerp(v181, v176), v176);
                                    standbyeggs[v77].child.CFrame = v182 * v175;
                                    standbyeggs[v77].child.Size = standbyeggs[v77].meshScale * (1 - v176);
                                    standbyeggs[v77].w.C0 = l_C0_1:Lerp(v171, v176);
                                    v175 = v175 * cfa(0, rad(90) * v177, 0);
                                    v177 = step:Wait();
                                end;
                                standbyeggs[v77].snd2:Play();
                                standbyeggs[v77].itemFX.Sparks.Enabled = false;
                                task.delay(0, function() --[[ Line: 602 ]]
                                    -- upvalues: v77 (ref)
                                    standbyeggs[v77].child:WaitForChild("Sound").Pitch = 1 + (math.random() - 0.5) * 0.2;
                                    standbyeggs[v77].child:WaitForChild("Sound"):Play();
                                end);
                                standbyeggs[v77].itemPart.Transparency = 1;
                                standbyeggs[v77].itemFX.Collect:Emit(18);
                                standbyeggs[v77].child:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = false;
                                debris:AddItem(standbyeggs[v77].model, 1);
                                local v183 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.coinDrop:Clone();
                                local l_TextLabel_1 = v183.TextLabel;
                                l_TextLabel_1.TextColor3 = standbyeggs[v77].preDrop.Color;
                                l_TextLabel_1.Text = "+" .. (v77 == "qOpal" and 1 or v77 == "qJade" and 2 or v77 == "qGarnet" and 3 or v77 == "qCyan" and 10);
                                v183.Parent = standbyeggs[v77].model;
                                tweenService:Create(v183, TweenInfo.new(0.5), {
                                    ExtentsOffsetWorldSpace = Vector3.new((math.random() - 0.5) * 5, 5 + math.random() * 5, (math.random() - 0.5) * 5)
                                }):Play();
                                task.delay(0.5, function() --[[ Line: 617 ]]
                                    -- upvalues: v183 (copy)
                                    tweenService:Create(v183, TweenInfo.new(0.25), {
                                        Size = UDim2.fromScale(0, 0)
                                    }):Play();
                                end);
                                return;
                            else
                                standbyeggs[v77].debounce = false;
                            end;
                        end;
                        return;
                    end;
                end);
                return;
            else
                local l_FirstChild_1 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.Quartz:FindFirstChild(v77);
                local v186 = l_FirstChild_1:Clone();
                local l_A_PE_1 = v186.A_PE;
                local l_picking_1 = v186.picking;
                local l_picked_1 = v186.picked;
                local l_Size_1 = v186.Size;
                local v191 = drops._ItemSmall:Clone();
                v186.Parent = v191;
                local l_PrimaryPart_4 = v191.PrimaryPart;
                local l_Weld_6 = Instance.new("Weld");
                l_Weld_6.Part0 = l_PrimaryPart_4;
                l_Weld_6.Part1 = v186;
                l_Weld_6.Parent = v186;
                v186.Anchored = false;
                l_PrimaryPart_4.CFrame = CFrame.new(v79.position);
                v191.Parent = workspace.Stuff;
                l_PrimaryPart_4.Name = v77;
                local v194 = nil;
                if v79.requirements.stopWatch then
                    local l_Name_2 = v79.requirements.stopWatch.Parent.Parent.Name;
                    local v196 = httpService:JSONDecode(v34.Misc.islandPersonalBests.Value);
                    v194 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.stopwatch:Clone();
                    local l_pb_2 = v194.pb;
                    local l_label_2 = v194.label;
                    v194.Adornee = v79.requirements.stopWatch;
                    v194.Enabled = true;
                    coroutine.wrap(runStopwatch)(v194, l_label_2, l_pb_2, v196, l_Name_2);
                    local l_stopwatch_2 = v34.PlayerGui:FindFirstChild("stopwatch");
                    if l_stopwatch_2 then
                        l_stopwatch_2:Destroy();
                    end;
                    v194.Parent = v34.PlayerGui;
                end;
                standbyeggs[v77] = {
                    model = v191, 
                    child = l_PrimaryPart_4, 
                    snd = l_picking_1, 
                    snd2 = l_picked_1, 
                    w = l_Weld_6, 
                    itemFX = l_A_PE_1, 
                    itemPart = v186, 
                    meshScale = l_Size_1, 
                    preDrop = l_FirstChild_1, 
                    debounce = false, 
                    stopWatch = v194
                };
                if v79.adornee then
                    local l_adornee_0 = v79.adornee;
                    local l_Weld_7 = Instance.new("Weld");
                    l_Weld_7.Part0 = l_adornee_0;
                    l_Weld_7.Part1 = l_PrimaryPart_4;
                    l_Weld_7.Parent = l_PrimaryPart_4;
                    l_PrimaryPart_4.Anchored = false;
                    coroutine.wrap(function() --[[ Line: 680 ]]
                        -- upvalues: l_Weld_7 (copy), v77 (copy), l_PrimaryPart_4 (copy)
                        local v202 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                        local v203 = CFrame.Angles(0, 1.0471975511965976, 0);
                        while l_Weld_7.Parent and standbyeggs[v77] and not standbyeggs[v77].debounce and not l_PrimaryPart_4.Anchored do
                            standbyeggs[v77].tt = tweenService:Create(l_Weld_7, v202, {
                                C0 = l_Weld_7.C0 * v203
                            });
                            standbyeggs[v77].tt:Play();
                            task.wait(0.5);
                        end;
                    end)();
                end;
                l_PrimaryPart_4:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                l_PrimaryPart_4:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = true;
                if not v79.adornee then
                    coroutine.wrap(function() --[[ Line: 693 ]]
                        -- upvalues: l_PrimaryPart_4 (copy), v77 (copy)
                        local v204 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                        local v205 = CFrame.Angles(0, 1.0471975511965976, 0);
                        while l_PrimaryPart_4.Parent and not standbyeggs[v77].debounce and not standbyeggs[v77].tt1stop do
                            standbyeggs[v77].tt = tweenService:Create(l_PrimaryPart_4, v204, {
                                CFrame = l_PrimaryPart_4.CFrame * v205
                            });
                            standbyeggs[v77].tt:Play();
                            task.wait(0.5);
                        end;
                    end)();
                end;
                standbyeggs[v77].tt2 = tweenService:Create(l_Weld_6, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    C0 = CFrame.new(0, 0.2, 0)
                });
                standbyeggs[v77].tt2:Play();
                if type(v79.attachment) == "userdata" then
                    local v206 = nil;
                    do
                        local l_v206_0 = v206;
                        l_v206_0 = v79.attachment.AncestryChanged:Connect(function(_, v209) --[[ Line: 707 ]]
                            -- upvalues: l_v206_0 (ref), v194 (ref), v191 (copy), v77 (copy)
                            if not v209 then
                                l_v206_0:Disconnect();
                                if v194 then
                                    v194:Destroy();
                                end;
                                v191:Destroy();
                                standbyeggs[v77] = nil;
                            end;
                        end);
                    end;
                end;
                return;
            end;
        else
            if v78 == "EGGPUZZLE" then
                standbyeggs = standbyeggs or {};
                if standbyeggs[v77] then
                    if standbyeggs[v77].adornee then
                        standbyeggs[v77].adornee:Destroy();
                        standbyeggs[v77].child.Anchored = true;
                    end;
                    standbyeggs[v77].tt1stop = true;
                    standbyeggs[v77].tt:Cancel();
                    task.delay(0, function() --[[ Line: 728 ]]
                        -- upvalues: v77 (copy)
                        standbyeggs[v77].child:WaitForChild("appear").Pitch = 1.2 + (math.random() - 0.5) * 0.2;
                        standbyeggs[v77].child:WaitForChild("appear"):Play();
                    end);
                    local l_CFrame_6 = standbyeggs[v77].child.CFrame;
                    local v211 = cfn(v79.position);
                    local v212 = v211:Lerp(l_CFrame_6, 0.5) + Vector3.new(0, 5, 0, 0);
                    local v213 = cfa(0, 0, 0);
                    local v214 = 0;
                    local v215 = 0;
                    while v214 < 1 do
                        v214 = min(1, v214 + v215 / 0.3);
                        local v216 = l_CFrame_6:lerp(v212, v214);
                        local v217 = v212:lerp(v211, v214);
                        local v218 = v216:lerp(v217, v214);
                        local v219 = v218:lerp(v217:lerp(v218, v214), v214);
                        standbyeggs[v77].child.CFrame = v219 * v213;
                        v215 = step:Wait();
                    end;
                    standbyeggs[v77].child:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                    coroutine.wrap(function() --[[ Line: 751 ]]
                        -- upvalues: v77 (copy)
                        local v220 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                        local v221 = CFrame.Angles(0, 1.0471975511965976, 0);
                        while standbyeggs[v77].child.Parent and not standbyeggs[v77].debounce do
                            standbyeggs[v77].tt = tweenService:Create(standbyeggs[v77].child, v220, {
                                CFrame = standbyeggs[v77].child.CFrame * v221
                            });
                            standbyeggs[v77].tt:Play();
                            task.wait(0.5);
                        end;
                    end)();
                    local v222 = nil;
                    v222 = standbyeggs[v77].child.Touched:Connect(function(v223) --[[ Line: 763 ]]
                        -- upvalues: v77 (copy), v34 (ref), v222 (ref), v79 (copy)
                        if standbyeggs[v77].debounce then
                            return;
                        else
                            if v34.Character and v223:IsDescendantOf(v34.Character) then
                                standbyeggs[v77].debounce = true;
                                if remote:InvokeServer(v77) then
                                    v222:Disconnect();
                                    standbyeggs[v77].tt:Cancel();
                                    standbyeggs[v77].tt2:Cancel();
                                    standbyeggs[v77].snd:Play();
                                    if v79.adornee then
                                        standbyeggs[v77].child.Weld:Destroy();
                                        standbyeggs[v77].child.Anchored = true;
                                    end;
                                    standbyeggs[v77].itemFX.Sparks.Enabled = true;
                                    standbyeggs[v77].itemFX.Shine:Emit(24);
                                    standbyeggs[v77].itemFX.Appear:Emit(1);
                                    local v224 = nil;
                                    local v225 = false;
                                    coroutine.wrap(function() --[[ Line: 782 ]]
                                        -- upvalues: v77 (ref), v225 (ref), v224 (ref)
                                        local v226 = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                                        local v227 = CFrame.Angles(0, 1.0471975511965976, 0);
                                        while standbyeggs[v77].child.Parent and not v225 do
                                            v224 = tweenService:Create(standbyeggs[v77].child, v226, {
                                                CFrame = standbyeggs[v77].child.CFrame * v227
                                            });
                                            v224:Play();
                                            task.wait(0.15);
                                        end;
                                    end)();
                                    tweenService:Create(standbyeggs[v77].w, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                        C0 = CFrame.new(0, 1.2, 0)
                                    }):Play();
                                    task.wait(1.2);
                                    v225 = true;
                                    v224:Cancel();
                                    standbyeggs[v77].itemFX.Aura.Enabled = false;
                                    local l_C0_2 = standbyeggs[v77].w.C0;
                                    local v229 = CFrame.new();
                                    local l_CFrame_7 = standbyeggs[v77].child.CFrame;
                                    local l_HumanoidRootPart_2 = v34.Character.HumanoidRootPart;
                                    local v232 = l_HumanoidRootPart_2.CFrame:Lerp(l_CFrame_7, 0.5) + Vector3.new(0, 10, 0, 0);
                                    local v233 = cfa(0, rad(math.random(0, 359)), 0);
                                    local v234 = 0;
                                    local v235 = 0;
                                    while v234 < 1 do
                                        v234 = min(1, v234 + v235 / 0.3333333333333333);
                                        local l_CFrame_8 = l_HumanoidRootPart_2.CFrame;
                                        v232 = l_CFrame_8:Lerp(l_CFrame_7, 0.5) + Vector3.new(0, 10, 0, 0);
                                        local v237 = l_CFrame_7:lerp(v232, v234);
                                        local v238 = v232:lerp(l_CFrame_8, v234);
                                        local v239 = v237:lerp(v238, v234);
                                        local v240 = v239:lerp(v238:lerp(v239, v234), v234);
                                        standbyeggs[v77].child.CFrame = v240 * v233;
                                        standbyeggs[v77].itemMesh.Scale = standbyeggs[v77].meshScale * (1 - v234);
                                        standbyeggs[v77].w.C0 = l_C0_2:Lerp(v229, v234);
                                        v233 = v233 * cfa(0, rad(90) * v235, 0);
                                        v235 = step:Wait();
                                    end;
                                    standbyeggs[v77].itemFX.Sparks.Enabled = false;
                                    task.delay(0, function() --[[ Line: 825 ]]
                                        -- upvalues: v77 (ref)
                                        standbyeggs[v77].child:WaitForChild("Sound").Pitch = 1 + (math.random() - 0.5) * 0.2;
                                        standbyeggs[v77].child:WaitForChild("Sound"):Play();
                                    end);
                                    standbyeggs[v77].itemPart.Transparency = 1;
                                    standbyeggs[v77].itemFX.Take:Emit(18);
                                    standbyeggs[v77].child:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = false;
                                    debris:AddItem(standbyeggs[v77].model, 1);
                                    local l_BoolValue_0 = Instance.new("BoolValue");
                                    l_BoolValue_0.Name = "egg";
                                    local v242 = Instance.new("ObjectValue", l_BoolValue_0);
                                    v242.Name = "ref";
                                    v242.Value = standbyeggs[v77].preDrop;
                                    l_BoolValue_0.Parent = v34.obtaineditem;
                                    return;
                                else
                                    standbyeggs[v77].debounce = false;
                                end;
                            end;
                            return;
                        end;
                    end);
                    return;
                else
                    local l_FirstChild_2 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.eggModels:FindFirstChild(v77);
                    local v244 = l_FirstChild_2:Clone();
                    local v245 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.epicEgg.Attachment:Clone();
                    v245.Parent = v244;
                    local v246 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.epicEgg.sound:Clone();
                    v246.Parent = v244;
                    local l_Mesh_0 = v244.Mesh;
                    local l_Scale_0 = l_Mesh_0.Scale;
                    local v249 = drops._ItemSmall:Clone();
                    v244.Parent = v249;
                    local l_PrimaryPart_5 = v249.PrimaryPart;
                    local l_Weld_8 = Instance.new("Weld");
                    l_Weld_8.Part0 = l_PrimaryPart_5;
                    l_Weld_8.Part1 = v244;
                    l_Weld_8.Parent = v244;
                    v244.Anchored = false;
                    l_PrimaryPart_5.CFrame = CFrame.new(v79.position);
                    v249.Parent = workspace.Stuff;
                    l_PrimaryPart_5.Name = v77;
                    standbyeggs[v77] = {
                        model = v249, 
                        child = l_PrimaryPart_5, 
                        snd = v246, 
                        w = l_Weld_8, 
                        itemMesh = l_Mesh_0, 
                        itemFX = v245, 
                        itemPart = v244, 
                        meshScale = l_Scale_0, 
                        preDrop = l_FirstChild_2, 
                        debounce = false
                    };
                    if v79.adornee then
                        local l_adornee_1 = v79.adornee;
                        local l_Weld_9 = Instance.new("Weld");
                        l_Weld_9.Part0 = l_adornee_1;
                        l_Weld_9.Part1 = l_PrimaryPart_5;
                        l_Weld_9.Parent = l_PrimaryPart_5;
                        l_PrimaryPart_5.Anchored = false;
                        standbyeggs[v77].adornee = l_Weld_9;
                        coroutine.wrap(function() --[[ Line: 886 ]]
                            -- upvalues: l_Weld_9 (copy), v77 (copy), l_PrimaryPart_5 (copy)
                            local v254 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                            local v255 = CFrame.Angles(0, 1.0471975511965976, 0);
                            while l_Weld_9.Parent and standbyeggs[v77] and not standbyeggs[v77].debounce and not l_PrimaryPart_5.Anchored do
                                standbyeggs[v77].tt = tweenService:Create(l_Weld_9, v254, {
                                    C0 = l_Weld_9.C0 * v255
                                });
                                standbyeggs[v77].tt:Play();
                                task.wait(0.5);
                            end;
                        end)();
                    end;
                    l_PrimaryPart_5:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                    l_PrimaryPart_5:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = true;
                    if not v79.adornee then
                        coroutine.wrap(function() --[[ Line: 899 ]]
                            -- upvalues: l_PrimaryPart_5 (copy), v77 (copy)
                            local v256 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                            local v257 = CFrame.Angles(0, 1.0471975511965976, 0);
                            while l_PrimaryPart_5.Parent and not standbyeggs[v77].debounce and not standbyeggs[v77].tt1stop do
                                standbyeggs[v77].tt = tweenService:Create(l_PrimaryPart_5, v256, {
                                    CFrame = l_PrimaryPart_5.CFrame * v257
                                });
                                standbyeggs[v77].tt:Play();
                                task.wait(0.5);
                            end;
                        end)();
                    end;
                    standbyeggs[v77].tt2 = tweenService:Create(l_Weld_8, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                        C0 = CFrame.new(0, 0.6, 0)
                    });
                    standbyeggs[v77].tt2:Play();
                    if type(v79.attachment) == "userdata" then
                        local v258 = nil;
                        v258 = v79.attachment.AncestryChanged:Connect(function(_, v260) --[[ Line: 913 ]]
                            -- upvalues: v258 (ref), v249 (copy)
                            if not v260 then
                                v258:Disconnect();
                                v249:Destroy();
                            end;
                        end);
                        return;
                    end;
                end;
            elseif v78 == "EPICEGG" then
                standbyeggs = standbyeggs or {};
                if standbyeggs[v77] then
                    task.delay(0, function() --[[ Line: 924 ]]
                        -- upvalues: v77 (copy)
                        standbyeggs[v77].child:WaitForChild("appear").Pitch = 1.2 + (math.random() - 0.5) * 0.2;
                        standbyeggs[v77].child:WaitForChild("appear"):Play();
                    end);
                    standbyeggs[v77].child:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                    coroutine.wrap(function() --[[ Line: 929 ]]
                        -- upvalues: v77 (copy)
                        local v261 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                        local v262 = CFrame.Angles(0, 1.0471975511965976, 0);
                        while standbyeggs[v77].child.Parent and not standbyeggs[v77].debounce do
                            standbyeggs[v77].tt = tweenService:Create(standbyeggs[v77].child, v261, {
                                CFrame = standbyeggs[v77].child.CFrame * v262
                            });
                            standbyeggs[v77].tt:Play();
                            task.wait(0.5);
                        end;
                    end)();
                    local v263 = nil;
                    v263 = standbyeggs[v77].child.Touched:Connect(function(v264) --[[ Line: 941 ]]
                        -- upvalues: v77 (copy), v34 (ref), v263 (ref), v79 (copy)
                        if standbyeggs[v77].debounce then
                            return;
                        else
                            if v34.Character and v264:IsDescendantOf(v34.Character) then
                                standbyeggs[v77].debounce = true;
                                if remote:InvokeServer(v77) then
                                    v263:Disconnect();
                                    standbyeggs[v77].tt:Cancel();
                                    standbyeggs[v77].tt2:Cancel();
                                    standbyeggs[v77].snd:Play();
                                    if v79.adornee then
                                        standbyeggs[v77].child.Weld:Destroy();
                                        standbyeggs[v77].child.Anchored = true;
                                    end;
                                    standbyeggs[v77].itemFX.Sparks.Enabled = true;
                                    standbyeggs[v77].itemFX.Shine:Emit(24);
                                    standbyeggs[v77].itemFX.Appear:Emit(1);
                                    local v265 = nil;
                                    local v266 = false;
                                    coroutine.wrap(function() --[[ Line: 960 ]]
                                        -- upvalues: v77 (ref), v266 (ref), v265 (ref)
                                        local v267 = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                                        local v268 = CFrame.Angles(0, 1.0471975511965976, 0);
                                        while standbyeggs[v77].child.Parent and not v266 do
                                            v265 = tweenService:Create(standbyeggs[v77].child, v267, {
                                                CFrame = standbyeggs[v77].child.CFrame * v268
                                            });
                                            v265:Play();
                                            task.wait(0.15);
                                        end;
                                    end)();
                                    tweenService:Create(standbyeggs[v77].w, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                        C0 = CFrame.new(0, 1.2, 0)
                                    }):Play();
                                    task.wait(1.2);
                                    v266 = true;
                                    v265:Cancel();
                                    standbyeggs[v77].itemFX.Aura.Enabled = false;
                                    local l_C0_3 = standbyeggs[v77].w.C0;
                                    local v270 = CFrame.new();
                                    local l_CFrame_9 = standbyeggs[v77].child.CFrame;
                                    local l_HumanoidRootPart_3 = v34.Character.HumanoidRootPart;
                                    local v273 = l_HumanoidRootPart_3.CFrame:Lerp(l_CFrame_9, 0.5) + Vector3.new(0, 10, 0, 0);
                                    local v274 = cfa(0, rad(math.random(0, 359)), 0);
                                    local v275 = 0;
                                    local v276 = 0;
                                    while v275 < 1 do
                                        v275 = min(1, v275 + v276 / 0.3333333333333333);
                                        local l_CFrame_10 = l_HumanoidRootPart_3.CFrame;
                                        v273 = l_CFrame_10:Lerp(l_CFrame_9, 0.5) + Vector3.new(0, 10, 0, 0);
                                        local v278 = l_CFrame_9:lerp(v273, v275);
                                        local v279 = v273:lerp(l_CFrame_10, v275);
                                        local v280 = v278:lerp(v279, v275);
                                        local v281 = v280:lerp(v279:lerp(v280, v275), v275);
                                        standbyeggs[v77].child.CFrame = v281 * v274;
                                        standbyeggs[v77].itemMesh.Scale = standbyeggs[v77].meshScale * (1 - v275);
                                        standbyeggs[v77].w.C0 = l_C0_3:Lerp(v270, v275);
                                        for _, v283 in next, standbyeggs[v77].extraParts do
                                            v283[1].Scale = v283[2] * (1 - v275);
                                            v283[3].C0 = v283[4]:Lerp(cfn(), v275);
                                        end;
                                        v274 = v274 * cfa(0, rad(90) * v276, 0);
                                        v276 = step:Wait();
                                    end;
                                    standbyeggs[v77].itemFX.Sparks.Enabled = false;
                                    task.delay(0, function() --[[ Line: 1007 ]]
                                        -- upvalues: v77 (ref)
                                        standbyeggs[v77].child:WaitForChild("Sound").Pitch = 1 + (math.random() - 0.5) * 0.2;
                                        standbyeggs[v77].child:WaitForChild("Sound"):Play();
                                    end);
                                    standbyeggs[v77].itemPart.Transparency = 1;
                                    standbyeggs[v77].itemFX.Take:Emit(18);
                                    standbyeggs[v77].child:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = false;
                                    debris:AddItem(standbyeggs[v77].model, 1);
                                    workspace.REs.claim:FireServer("epicfab");
                                    local l_BoolValue_1 = Instance.new("BoolValue");
                                    l_BoolValue_1.Name = "egg";
                                    local v285 = Instance.new("ObjectValue", l_BoolValue_1);
                                    v285.Name = "ref";
                                    v285.Value = standbyeggs[v77].preDrop;
                                    l_BoolValue_1.Parent = v34.obtaineditem;
                                    local l_random_0 = math.random;
                                    local l_firework_0 = replicatedStorage.partystuff:WaitForChild("firework");
                                    local v288 = {
                                        Color3.new(1, 0, 0), 
                                        Color3.new(0, 1, 0), 
                                        Color3.new(0, 0.3, 1), 
                                        Color3.new(1, 0, 1), 
                                        Color3.new(1, 1, 0), 
                                        Color3.new(0, 1, 1), 
                                        Color3.new(1, 1, 1)
                                    };
                                    local function v300(v289, v290) --[[ Line: 1028 ]] --[[ Name: Firework ]]
                                        -- upvalues: l_firework_0 (copy), v288 (copy), l_random_0 (copy)
                                        v290 = v290 or 10;
                                        local v291 = l_firework_0:Clone();
                                        v291.CFrame = v289;
                                        local v292 = v288[l_random_0(1, #v288)];
                                        local v293 = ColorSequence.new({
                                            ColorSequenceKeypoint.new(0, v292), 
                                            ColorSequenceKeypoint.new(1, v292)
                                        });
                                        v291.AFX.Water.Color = v293;
                                        v291.AFX.P1.Color = v293;
                                        v291.AFX.Rayssmall.Color = v293;
                                        v291.Name = "f";
                                        v291.fireworkWhistle.Volume = l_random_0(5, 75) / 100;
                                        v291.fireworkWhistle.Pitch = 0.97 + l_random_0() * 0.12;
                                        v291.fireworkWhistle:Play();
                                        v291.Parent = workspace;
                                        local v294 = CFrame.Angles(0, 0, (math.rad((math.random(0, 359))))) * CFrame.Angles(math.rad((math.random(0, 15))), 0, 0);
                                        local v295 = v294 * CFrame.new(0, 0, -v290);
                                        local v296 = 0;
                                        local v297 = 0;
                                        local v298 = l_random_0(5, 7) / 12;
                                        while v297 < 1 do
                                            v297 = min(1, v297 + v296 / v298);
                                            v291.CFrame = (v289 * v294):Lerp(v289 * v294 * v295, v297);
                                            v296 = step:Wait();
                                        end;
                                        local v299 = v291["firework" .. l_random_0(1, 3)];
                                        v299.Pitch = 0.96 + l_random_0() * 0.08;
                                        v299:Play();
                                        v291.fireworkCrackle.Volume = l_random_0(1, 3) == 1 and 0.8 or 0;
                                        v291.fireworkCrackle:Play();
                                        v291.AFX.Water.Enabled = false;
                                        v291.AFX.P1:Emit(25);
                                        v291.AFX.Rayssmall:Emit(1);
                                        wait(2);
                                        v291:Destroy();
                                    end;
                                    local l_works_0 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.works;
                                    local v302 = {};
                                    for _, v304 in next, l_works_0:GetChildren() do
                                        if v304 ~= l_works_0.PrimaryPart then
                                            v302[#v302 + 1] = l_works_0.PrimaryPart.CFrame:ToObjectSpace(v304.CFrame);
                                        end;
                                    end;
                                    local l_Character_0 = v34.Character;
                                    local l_CFrame_11 = (l_Character_0 and l_Character_0:FindFirstChild("Humanoid")).RootPart.CFrame;
                                    local v307 = 0;
                                    for _ = 1, 6 do
                                        v307 = v307 % #v302 + 1;
                                        local v309 = v302[v307];
                                        coroutine.wrap(v300)(l_CFrame_11 * v309, math.random(5, 8));
                                        task.wait(math.random(2, 8) / 20);
                                    end;
                                    return;
                                else
                                    standbyeggs[v77].debounce = false;
                                end;
                            end;
                            return;
                        end;
                    end);
                    return;
                else
                    local l_FirstChild_3 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.eggModels:FindFirstChild(v77);
                    local v311 = l_FirstChild_3:Clone();
                    local v312 = {};
                    for _, v314 in next, v311:GetChildren() do
                        if v314:IsA("BasePart") then
                            local l_Mesh_1 = v314:FindFirstChild("Mesh");
                            local l_Weld_10 = v314:FindFirstChild("Weld");
                            v312[v314] = {
                                l_Mesh_1, 
                                l_Mesh_1.Scale, 
                                l_Weld_10, 
                                l_Weld_10.C0
                            };
                        end;
                    end;
                    local v317 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.epicEgg.Attachment:Clone();
                    v317.Parent = v311;
                    local v318 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.epicEgg.sound:Clone();
                    v318.Parent = v311;
                    local l_Mesh_2 = v311.Mesh;
                    local l_Scale_1 = l_Mesh_2.Scale;
                    local v321 = drops._ItemSmall:Clone();
                    v311.Parent = v321;
                    local l_PrimaryPart_6 = v321.PrimaryPart;
                    local l_Weld_11 = Instance.new("Weld");
                    l_Weld_11.Part0 = l_PrimaryPart_6;
                    l_Weld_11.Part1 = v311;
                    l_Weld_11.Parent = v311;
                    v311.Anchored = false;
                    l_PrimaryPart_6.CFrame = CFrame.new(v79.position);
                    v321.Parent = workspace.Stuff;
                    l_PrimaryPart_6.Name = v77;
                    standbyeggs[v77] = {
                        model = v321, 
                        child = l_PrimaryPart_6, 
                        snd = v318, 
                        w = l_Weld_11, 
                        itemMesh = l_Mesh_2, 
                        itemFX = v317, 
                        itemPart = v311, 
                        meshScale = l_Scale_1, 
                        preDrop = l_FirstChild_3, 
                        extraParts = v312, 
                        debounce = false
                    };
                    l_PrimaryPart_6:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                    l_PrimaryPart_6:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = true;
                    coroutine.wrap(function() --[[ Line: 1130 ]]
                        -- upvalues: l_PrimaryPart_6 (copy), v77 (copy)
                        local v324 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                        local v325 = CFrame.Angles(0, 1.0471975511965976, 0);
                        while l_PrimaryPart_6.Parent and not standbyeggs[v77].debounce and not standbyeggs[v77].tt1stop do
                            standbyeggs[v77].tt = tweenService:Create(l_PrimaryPart_6, v324, {
                                CFrame = l_PrimaryPart_6.CFrame * v325
                            });
                            standbyeggs[v77].tt:Play();
                            task.wait(0.5);
                        end;
                    end)();
                    standbyeggs[v77].tt2 = tweenService:Create(l_Weld_11, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                        C0 = CFrame.new(0, 0.6, 0)
                    });
                    standbyeggs[v77].tt2:Play();
                    if type(v79.attachment) == "userdata" then
                        local v326 = nil;
                        v326 = v79.attachment.AncestryChanged:Connect(function(_, v328) --[[ Line: 1143 ]]
                            -- upvalues: v326 (ref), v321 (copy)
                            if not v328 then
                                v326:Disconnect();
                                v321:Destroy();
                            end;
                        end);
                        return;
                    end;
                end;
            elseif v78 == "EGG" then
                local l_FirstChild_4 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.eggModels:FindFirstChild(v77);
                local v330 = l_FirstChild_4:Clone();
                local v331 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.epicEgg.Attachment:Clone();
                v331.Parent = v330;
                local v332 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.epicEgg.sound:Clone();
                v332.Parent = v330;
                local l_Mesh_3 = v330.Mesh;
                local l_Scale_2 = l_Mesh_3.Scale;
                local v335 = drops._ItemSmall:Clone();
                v330.Parent = v335;
                local l_PrimaryPart_7 = v335.PrimaryPart;
                local l_Weld_12 = Instance.new("Weld");
                l_Weld_12.Part0 = l_PrimaryPart_7;
                l_Weld_12.Part1 = v330;
                l_Weld_12.Parent = v330;
                v330.Anchored = false;
                l_PrimaryPart_7.CFrame = CFrame.new(v79.position);
                v335.Parent = workspace.Stuff;
                local v338 = false;
                local v339 = nil;
                if v79.adornee then
                    workspace.Lobby["CHOO CHOO"].ChildAdded:Connect(function(v340) --[[ Line: 1174 ]]
                        -- upvalues: v79 (copy), l_PrimaryPart_7 (copy), v338 (ref), v339 (ref)
                        local l_egg_0 = v340:WaitForChild("a"):WaitForChild("egg");
                        v79.adornee.Value = l_PrimaryPart_7;
                        local l_Weld_13 = Instance.new("Weld");
                        l_Weld_13.Part0 = l_egg_0;
                        l_Weld_13.Part1 = l_PrimaryPart_7;
                        l_Weld_13.Parent = l_PrimaryPart_7;
                        l_PrimaryPart_7.Anchored = false;
                        coroutine.wrap(function() --[[ Line: 1183 ]]
                            -- upvalues: l_Weld_13 (copy), v338 (ref), l_PrimaryPart_7 (ref), v339 (ref)
                            local v343 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                            local v344 = CFrame.Angles(0, 1.0471975511965976, 0);
                            while l_Weld_13.Parent and not v338 and not l_PrimaryPart_7.Anchored do
                                v339 = tweenService:Create(l_Weld_13, v343, {
                                    C0 = l_Weld_13.C0 * v344
                                });
                                v339:Play();
                                task.wait(0.5);
                            end;
                        end)();
                        v340.AncestryChanged:Connect(function(_, v346) --[[ Line: 1192 ]]
                            -- upvalues: l_PrimaryPart_7 (ref), l_Weld_13 (copy)
                            if not v346 then
                                l_PrimaryPart_7.Anchored = true;
                                l_Weld_13:Destroy();
                            end;
                        end);
                    end);
                end;
                if v79.endpos then
                    local v347 = cfn(v79.position);
                    local v348 = cfn(v79.endpos);
                    local v349 = v348:Lerp(v347, 0.5) + Vector3.new(0, 15, 0, 0);
                    local v350 = cfa(0, 0, 0);
                    local v351 = 0;
                    local v352 = 0;
                    while v351 < 1 do
                        v351 = min(1, v351 + v352 / 0.4);
                        local v353 = v347:lerp(v349, v351);
                        local v354 = v349:lerp(v348, v351);
                        local v355 = v353:lerp(v354, v351);
                        l_PrimaryPart_7.CFrame = v355:lerp(v354:lerp(v355, v351), v351) * v350;
                        l_Mesh_3.Scale = l_Scale_2 * v351;
                        v352 = step:Wait();
                    end;
                end;
                l_PrimaryPart_7.Name = v77;
                l_PrimaryPart_7:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                l_PrimaryPart_7:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = true;
                if not v79.adornee then
                    coroutine.wrap(function() --[[ Line: 1225 ]]
                        -- upvalues: l_PrimaryPart_7 (copy), v338 (ref), v339 (ref)
                        local v356 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                        local v357 = CFrame.Angles(0, 1.0471975511965976, 0);
                        while l_PrimaryPart_7.Parent and not v338 do
                            v339 = tweenService:Create(l_PrimaryPart_7, v356, {
                                CFrame = l_PrimaryPart_7.CFrame * v357
                            });
                            v339:Play();
                            task.wait(0.5);
                        end;
                    end)();
                end;
                local v358 = tweenService:Create(l_Weld_12, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    C0 = CFrame.new(0, 0.6, 0)
                });
                v358:Play();
                task.wait(0.6);
                local v359 = nil;
                v359 = l_PrimaryPart_7.Touched:Connect(function(v360) --[[ Line: 1240 ]]
                    -- upvalues: v338 (ref), v34 (ref), v77 (copy), v359 (ref), v339 (ref), v358 (copy), v332 (copy), v79 (copy), l_PrimaryPart_7 (copy), v331 (copy), l_Weld_12 (copy), l_Mesh_3 (copy), l_Scale_2 (copy), v330 (copy), v335 (copy), l_FirstChild_4 (copy)
                    if v338 then
                        return;
                    else
                        if v34.Character and v360:IsDescendantOf(v34.Character) then
                            v338 = true;
                            if remote:InvokeServer(v77) then
                                v359:Disconnect();
                                v339:Cancel();
                                v358:Cancel();
                                v332:Play();
                                if v79.adornee then
                                    l_PrimaryPart_7.Weld:Destroy();
                                    l_PrimaryPart_7.Anchored = true;
                                end;
                                v331.Sparks.Enabled = true;
                                v331.Shine:Emit(24);
                                v331.Appear:Emit(1);
                                local v361 = nil;
                                local v362 = false;
                                coroutine.wrap(function() --[[ Line: 1259 ]]
                                    -- upvalues: l_PrimaryPart_7 (ref), v362 (ref), v361 (ref)
                                    local v363 = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                                    local v364 = CFrame.Angles(0, 1.0471975511965976, 0);
                                    while l_PrimaryPart_7.Parent and not v362 do
                                        v361 = tweenService:Create(l_PrimaryPart_7, v363, {
                                            CFrame = l_PrimaryPart_7.CFrame * v364
                                        });
                                        v361:Play();
                                        task.wait(0.15);
                                    end;
                                end)();
                                tweenService:Create(l_Weld_12, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                    C0 = CFrame.new(0, 1.2, 0)
                                }):Play();
                                task.wait(1.2);
                                v362 = true;
                                v361:Cancel();
                                v331.Aura.Enabled = false;
                                local l_C0_4 = l_Weld_12.C0;
                                local v366 = CFrame.new();
                                local l_CFrame_12 = l_PrimaryPart_7.CFrame;
                                local l_HumanoidRootPart_4 = v34.Character.HumanoidRootPart;
                                local v369 = l_HumanoidRootPart_4.CFrame:Lerp(l_CFrame_12, 0.5) + Vector3.new(0, 10, 0, 0);
                                local v370 = cfa(0, rad(math.random(0, 359)), 0);
                                local v371 = 0;
                                local v372 = 0;
                                while v371 < 1 do
                                    v371 = min(1, v371 + v372 / 0.3333333333333333);
                                    local l_CFrame_13 = l_HumanoidRootPart_4.CFrame;
                                    v369 = l_CFrame_13:Lerp(l_CFrame_12, 0.5) + Vector3.new(0, 10, 0, 0);
                                    local v374 = l_CFrame_12:lerp(v369, v371);
                                    local v375 = v369:lerp(l_CFrame_13, v371);
                                    local v376 = v374:lerp(v375, v371);
                                    l_PrimaryPart_7.CFrame = v376:lerp(v375:lerp(v376, v371), v371) * v370;
                                    l_Mesh_3.Scale = l_Scale_2 * (1 - v371);
                                    l_Weld_12.C0 = l_C0_4:Lerp(v366, v371);
                                    v370 = v370 * cfa(0, rad(90) * v372, 0);
                                    v372 = step:Wait();
                                end;
                                v331.Sparks.Enabled = false;
                                task.delay(0, function() --[[ Line: 1302 ]]
                                    -- upvalues: l_PrimaryPart_7 (ref)
                                    l_PrimaryPart_7:WaitForChild("Sound").Pitch = 1 + (math.random() - 0.5) * 0.2;
                                    l_PrimaryPart_7:WaitForChild("Sound"):Play();
                                end);
                                v330.Transparency = 1;
                                v331.Take:Emit(18);
                                l_PrimaryPart_7:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = false;
                                debris:AddItem(v335, 1);
                                local l_BoolValue_2 = Instance.new("BoolValue");
                                l_BoolValue_2.Name = "egg";
                                local v378 = Instance.new("ObjectValue", l_BoolValue_2);
                                v378.Name = "ref";
                                v378.Value = l_FirstChild_4;
                                l_BoolValue_2.Parent = v34.obtaineditem;
                                return;
                            else
                                v338 = false;
                            end;
                        end;
                        return;
                    end;
                end);
                if v79.attachment == "minigame" then
                    local v379 = nil;
                    local l_workspace_FirstChild_3 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                    do
                        local l_v379_0 = v379;
                        if not l_workspace_FirstChild_3 then
                            v359:Disconnect();
                            v335:Destroy();
                        else
                            l_v379_0 = l_workspace_FirstChild_3.AncestryChanged:Connect(function(_, v383) --[[ Line: 1329 ]]
                                -- upvalues: l_v379_0 (ref), v359 (ref), v335 (copy)
                                if not v383 then
                                    l_v379_0:Disconnect();
                                    v359:Disconnect();
                                    v335:Destroy();
                                end;
                            end);
                        end;
                    end;
                elseif type(v79.attachment) == "userdata" then
                    local v384 = nil;
                    do
                        local l_v384_0 = v384;
                        l_v384_0 = v79.attachment.AncestryChanged:Connect(function(_, v387) --[[ Line: 1339 ]]
                            -- upvalues: l_v384_0 (ref), v359 (ref), v335 (copy)
                            if not v387 then
                                l_v384_0:Disconnect();
                                v359:Disconnect();
                                v335:Destroy();
                            end;
                        end);
                    end;
                end;
                return;
            elseif v78 == "obbycoin" then
                local v388 = drops:FindFirstChild(v77):Clone();
                local v389 = {};
                for _, v391 in next, v388:GetChildren() do
                    if v391:IsA("BasePart") then
                        local l_Mesh_4 = v391:FindFirstChild("Mesh");
                        local l_Weld_14 = v391:FindFirstChild("Weld");
                        v389[v391] = {
                            l_Mesh_4, 
                            l_Mesh_4.Scale, 
                            l_Weld_14, 
                            l_Weld_14.C1
                        };
                        l_Mesh_4.Scale = Vector3.new();
                        l_Weld_14.C1 = CFrame.new();
                    end;
                end;
                local l_Mesh_5 = v388.Mesh;
                local l_Value_0 = v388.angleOffset.Value;
                local l_Scale_3 = l_Mesh_5.Scale;
                local v397 = drops._ItemSmall:Clone();
                v388.Parent = v397;
                local l_PrimaryPart_8 = v397.PrimaryPart;
                local l_Weld_15 = Instance.new("Weld");
                l_Weld_15.Part0 = l_PrimaryPart_8;
                l_Weld_15.Part1 = v388;
                l_Weld_15.C0 = l_Value_0;
                l_Weld_15.Parent = v388;
                v388.Anchored = false;
                v397.Parent = workspace.Stuff;
                l_PrimaryPart_8.CFrame = cfn(v79.position);
                l_PrimaryPart_8.Name = v77;
                l_PrimaryPart_8:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                l_PrimaryPart_8:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = true;
                local v400 = false;
                local v401 = nil;
                coroutine.wrap(function() --[[ Line: 1400 ]]
                    -- upvalues: l_PrimaryPart_8 (copy), v400 (ref), v35 (ref), v401 (ref)
                    local v402 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                    local v403 = CFrame.Angles(0, 1.5707963267948966, 0);
                    while l_PrimaryPart_8.Parent and not v400 do
                        if v35.Value == false then
                            v401 = tweenService:Create(l_PrimaryPart_8, v402, {
                                CFrame = l_PrimaryPart_8.CFrame * v403
                            });
                            v401:Play();
                        end;
                        task.wait(0.5);
                    end;
                end)();
                task.wait(0.6);
                local v404 = nil;
                v404 = l_PrimaryPart_8.Touched:Connect(function(v405) --[[ Line: 1414 ]]
                    -- upvalues: v400 (ref), v34 (ref), v77 (copy), v404 (ref), v401 (ref), l_PrimaryPart_8 (copy), l_Mesh_5 (copy), l_Scale_3 (copy), v389 (copy), v388 (copy), v397 (copy)
                    if v400 then
                        return;
                    else
                        if v34.Character and v405:IsDescendantOf(v34.Character) then
                            v400 = true;
                            if remote:InvokeServer(v77) then
                                v404:Disconnect();
                                v401:Cancel();
                                task.delay(0, function() --[[ Line: 1422 ]]
                                    -- upvalues: l_PrimaryPart_8 (ref)
                                    l_PrimaryPart_8:WaitForChild("Sound").Pitch = 1 + (math.random() - 0.5) * 0.2;
                                    l_PrimaryPart_8:WaitForChild("Sound"):Play();
                                end);
                                local l_CFrame_14 = l_PrimaryPart_8.CFrame;
                                local l_HumanoidRootPart_5 = v34.Character.HumanoidRootPart;
                                local v408 = l_HumanoidRootPart_5.CFrame:Lerp(l_CFrame_14, 0.5) + Vector3.new(0, 10, 0, 0);
                                local v409 = cfa(0, rad(math.random(0, 359)), 0);
                                local v410 = 0;
                                local v411 = 0;
                                while v410 < 1 do
                                    v410 = min(1, v410 + v411 / 0.3333333333333333);
                                    local l_CFrame_15 = l_HumanoidRootPart_5.CFrame;
                                    v408 = l_CFrame_15:Lerp(l_CFrame_14, 0.5) + Vector3.new(0, 10, 0, 0);
                                    local v413 = l_CFrame_14:lerp(v408, v410);
                                    local v414 = v408:lerp(l_CFrame_15, v410);
                                    local v415 = v413:lerp(v414, v410);
                                    l_PrimaryPart_8.CFrame = v415:lerp(v414:lerp(v415, v410), v410) * v409;
                                    l_Mesh_5.Scale = l_Scale_3 * (1 - v410);
                                    v409 = v409 * cfa(0, rad(90) * v411, 0);
                                    for _, v417 in next, v389 do
                                        v417[1].Scale = v417[2] * (1 - v410);
                                        v417[3].C1 = v417[4]:Lerp(cfn(), v410);
                                    end;
                                    v411 = step:Wait();
                                end;
                                v388.Transparency = 1;
                                l_PrimaryPart_8:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = false;
                                debris:AddItem(v397, 1);
                                task.wait(0.6666666666666667);
                                local v418 = replicatedStorage.partystuff.TeleFX:Clone();
                                local l_TFX_0 = v418.TFX;
                                local l_teleportSound_0 = v418.teleportSound;
                                l_teleportSound_0.TimePosition = 1.6666666666666667;
                                l_teleportSound_0.Playing = true;
                                l_teleportSound_0.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.2;
                                l_teleportSound_0.Volume = l_teleportSound_0.Volume * 0.2;
                                v418.CFrame = v34.Character.HumanoidRootPart.CFrame;
                                v418.Parent = workspace.Stuff;
                                l_TFX_0.RunActive2:Emit(1);
                                l_TFX_0.Flare:Emit(1);
                                l_TFX_0.Boom:Emit(math.random(24, 36));
                                debris:AddItem(v418, 3);
                                for _ = 1, 15 do
                                    task.wait(0);
                                    v418.CFrame = v34.Character.HumanoidRootPart.CFrame;
                                end;
                                return;
                            else
                                v400 = false;
                            end;
                        end;
                        return;
                    end;
                end);
                return;
            elseif v78 == "FAKEEGG" then
                local l_FirstChild_5 = replicatedStorage.questStuff.QuestList.easter2025_main.stuff.eggModels:FindFirstChild(v77);
                local v423 = l_FirstChild_5:Clone();
                replicatedStorage.questStuff.QuestList.easter2025_main.stuff.epicEgg.Attachment:Clone().Parent = v423;
                local v424 = l_FirstChild_5:Clone();
                local l_Mesh_6 = v424.Mesh;
                local l_Scale_4 = l_Mesh_6.Scale;
                l_Mesh_6.Scale = Vector3.new();
                local v427 = drops._ItemSmall:Clone();
                v424.Parent = v427;
                local l_PrimaryPart_9 = v427.PrimaryPart;
                local l_Weld_16 = Instance.new("Weld");
                l_Weld_16.Part0 = l_PrimaryPart_9;
                l_Weld_16.Part1 = v424;
                l_Weld_16.Parent = v424;
                v424.Anchored = false;
                v427.Parent = workspace.Stuff;
                task.delay(0, function() --[[ Line: 1506 ]]
                    -- upvalues: l_PrimaryPart_9 (copy)
                    l_PrimaryPart_9:WaitForChild("appear").Pitch = 1.2 + (math.random() - 0.5) * 0.2;
                    l_PrimaryPart_9:WaitForChild("appear"):Play();
                end);
                local v430 = RaycastParams.new();
                v430.FilterType = Enum.RaycastFilterType.Include;
                local v431 = {
                    workspace.Lobby.other, 
                    workspace.Lobby.secretLair
                };
                if workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value) then
                    v431[#v431 + 1] = workspace[workspace.WorkspaceVals.mname.Value];
                end;
                v430.FilterDescendantsInstances = v431;
                local v432 = CFrame.new(v79.position);
                local v433 = v79.range or 1;
                if v79.rangeMin then
                    v433 = math.random(v79.rangeMin, v79.range);
                end;
                local v434 = nil;
                if v79.endpos then
                    v434 = CFrame.new(v79.endpos);
                else
                    v434 = v432 + Vector3.new(0, 10, 0, 0) + CFrame.Angles(0, math.rad((math.random(1, 360))), 0).LookVector * v433;
                    local v435 = v434.Position - v432.Position;
                    local v436 = workspace:Raycast(v432.Position, v435.Unit * v435.Magnitude, v430);
                    if v436 then
                        local v437 = v436.Position + v436.Normal * v433;
                        local v438 = workspace:Raycast(v437, Vector3.new(0, -50, 0, 0), v430);
                        if v438 then
                            v434 = CFrame.new(v438.Position + v438.Normal * 2.5);
                        end;
                    else
                        local v439 = workspace:Raycast(v434.Position, Vector3.new(0, -50, 0, 0), v430);
                        if v439 then
                            v434 = CFrame.new(v439.Position + v439.Normal * 2.5);
                        end;
                    end;
                end;
                local v440 = v434:Lerp(v432, 0.5) + Vector3.new(0, 15, 0, 0);
                local v441 = cfa(0, 0, 0);
                local v442 = 0;
                local v443 = 0;
                while v442 < 1 do
                    v442 = min(1, v442 + v443 / 0.4);
                    local v444 = v432:lerp(v440, v442);
                    local v445 = v440:lerp(v434, v442);
                    local v446 = v444:lerp(v445, v442);
                    l_PrimaryPart_9.CFrame = v446:lerp(v445:lerp(v446, v442), v442) * v441;
                    l_Mesh_6.Scale = l_Scale_4 * v442;
                    v443 = step:Wait();
                end;
                l_PrimaryPart_9.Name = v77;
                l_PrimaryPart_9:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                l_PrimaryPart_9:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = true;
                local v447 = false;
                local v448 = nil;
                coroutine.wrap(function() --[[ Line: 1566 ]]
                    -- upvalues: l_PrimaryPart_9 (copy), v447 (ref), v448 (ref)
                    local v449 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                    local v450 = CFrame.Angles(0, 1.5707963267948966, 0);
                    while l_PrimaryPart_9.Parent and not v447 do
                        v448 = tweenService:Create(l_PrimaryPart_9, v449, {
                            CFrame = l_PrimaryPart_9.CFrame * v450
                        });
                        v448:Play();
                        task.wait(0.5);
                    end;
                end)();
                tweenService:Create(l_Weld_16, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    C0 = CFrame.new(0, 0.6, 0)
                }):Play();
                task.wait(0.6);
                local v451 = nil;
                v451 = l_PrimaryPart_9.Touched:Connect(function(v452) --[[ Line: 1580 ]]
                    -- upvalues: v447 (ref), v34 (ref), v77 (copy), v451 (ref), v448 (ref), l_PrimaryPart_9 (copy), v424 (copy), v427 (copy)
                    if v447 then
                        return;
                    else
                        if v34.Character and v452:IsDescendantOf(v34.Character) then
                            v447 = true;
                            if remote:InvokeServer(v77) then
                                v451:Disconnect();
                                v448:Cancel();
                                task.delay(0, function() --[[ Line: 1588 ]]
                                    -- upvalues: l_PrimaryPart_9 (ref)
                                    l_PrimaryPart_9:WaitForChild("Sound").Pitch = 1 + (math.random() - 0.5) * 0.2;
                                    l_PrimaryPart_9:WaitForChild("Sound"):Play();
                                end);
                                v424.Transparency = 1;
                                l_PrimaryPart_9:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = false;
                                debris:AddItem(v427, 1);
                                return;
                            else
                                v447 = false;
                            end;
                        end;
                        return;
                    end;
                end);
                if v79.attachment == "minigame" then
                    local v453 = nil;
                    local l_workspace_FirstChild_4 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                    do
                        local l_v453_0 = v453;
                        if not l_workspace_FirstChild_4 then
                            v451:Disconnect();
                            v427:Destroy();
                        else
                            l_v453_0 = l_workspace_FirstChild_4.AncestryChanged:Connect(function(_, v457) --[[ Line: 1608 ]]
                                -- upvalues: l_v453_0 (ref), v451 (ref), v427 (copy)
                                if not v457 then
                                    l_v453_0:Disconnect();
                                    v451:Disconnect();
                                    v427:Destroy();
                                end;
                            end);
                        end;
                    end;
                end;
                return;
            elseif v78 == "small" then
                for _ = 1, v79.amount or 1 do
                    coroutine.wrap(function() --[[ Line: 1639 ]]
                        -- upvalues: v77 (copy), v79 (copy), v34 (ref)
                        local l_drops_FirstChild_0 = drops:FindFirstChild(v77);
                        if not l_drops_FirstChild_0 and workspace.WorkspaceVals.catalog:FindFirstChild(v77) then
                            local v460 = workspace.WorkspaceVals.catalog[v77];
                            local l_Value_1 = v460.cat.Value;
                            if l_Value_1 == "title" then
                                l_drops_FirstChild_0 = drops.titleDrop:Clone();
                                l_drops_FirstChild_0.Color = Color3.fromRGB(189, 55, 255);
                                replicatedStorage.titles[v77].title:Clone().Parent = l_drops_FirstChild_0.BillboardGui;
                            else
                                l_drops_FirstChild_0 = drops.itemDrop:Clone();
                                if l_Value_1 == "effect" then
                                    l_drops_FirstChild_0.Color = Color3.fromRGB(255, 178, 55);
                                elseif l_Value_1 == "pet" then
                                    l_drops_FirstChild_0.Color = Color3.fromRGB(55, 122, 255);
                                elseif l_Value_1 == "gear" then
                                    l_drops_FirstChild_0.Color = Color3.fromRGB(49, 255, 68);
                                elseif l_Value_1 == "death" then
                                    l_drops_FirstChild_0.Color = Color3.fromRGB(255, 88, 55);
                                end;
                                l_drops_FirstChild_0.BillboardGui.ImageLabel.Image = "rbxassetid://" .. v460.pic.Value;
                            end;
                        end;
                        local v462 = l_drops_FirstChild_0:Clone();
                        local v463 = {};
                        for _, v465 in next, v462:GetChildren() do
                            if v465:IsA("BasePart") then
                                local l_Mesh_7 = v465:FindFirstChild("Mesh");
                                local l_Weld_17 = v465:FindFirstChild("Weld");
                                v463[v465] = {
                                    l_Mesh_7, 
                                    l_Mesh_7.Scale, 
                                    l_Weld_17, 
                                    l_Weld_17.C1
                                };
                                l_Mesh_7.Scale = Vector3.new();
                                l_Weld_17.C1 = CFrame.new();
                            end;
                        end;
                        local l_Mesh_8 = v462.Mesh;
                        local l_Value_2 = v462.angleOffset.Value;
                        local l_Scale_5 = l_Mesh_8.Scale;
                        l_Mesh_8.Scale = Vector3.new();
                        local v471 = drops._ItemSmall:Clone();
                        v462.Parent = v471;
                        local l_PrimaryPart_10 = v471.PrimaryPart;
                        if v79.pickupRange then
                            l_PrimaryPart_10.Size = Vector3.new(v79.pickupRange, v79.pickupRange, v79.pickupRange);
                        end;
                        local l_Weld_18 = Instance.new("Weld");
                        l_Weld_18.Part0 = l_PrimaryPart_10;
                        l_Weld_18.Part1 = v462;
                        l_Weld_18.C0 = l_Value_2;
                        l_Weld_18.Parent = v462;
                        v462.Anchored = false;
                        v471.Parent = workspace.Stuff;
                        task.delay(0, function() --[[ Line: 1691 ]]
                            -- upvalues: l_PrimaryPart_10 (copy)
                            l_PrimaryPart_10:WaitForChild("appear").Pitch = 1.2 + (math.random() - 0.5) * 0.2;
                            l_PrimaryPart_10:WaitForChild("appear"):Play();
                        end);
                        local v474 = RaycastParams.new();
                        v474.FilterType = Enum.RaycastFilterType.Include;
                        local v475 = {
                            workspace.Lobby.other, 
                            workspace.Lobby.secretLair
                        };
                        if workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value) then
                            v475[#v475 + 1] = workspace[workspace.WorkspaceVals.mname.Value];
                        end;
                        v474.FilterDescendantsInstances = v475;
                        local v476 = CFrame.new(v79.position);
                        local v477 = v79.range or 1;
                        if v79.rangeMin then
                            v477 = math.random(v79.rangeMin, v79.range);
                        end;
                        local v478 = nil;
                        if v79.endpos then
                            v478 = CFrame.new(v79.endpos);
                        else
                            v478 = v476 + Vector3.new(0, 10, 0, 0) + CFrame.Angles(0, math.rad((math.random(1, 360))), 0).LookVector * v477;
                            local v479 = v478.Position - v476.Position;
                            local v480 = workspace:Raycast(v476.Position, v479.Unit * v479.Magnitude, v474);
                            if v480 then
                                local v481 = v480.Position + v480.Normal * v477;
                                local v482 = workspace:Raycast(v481, Vector3.new(0, -50, 0, 0), v474);
                                if v482 then
                                    v478 = CFrame.new(v482.Position + v482.Normal * 2.5);
                                end;
                            else
                                local v483 = workspace:Raycast(v478.Position, Vector3.new(0, -50, 0, 0), v474);
                                if v483 then
                                    v478 = CFrame.new(v483.Position + v483.Normal * 2.5);
                                end;
                            end;
                        end;
                        local v484 = v478:Lerp(v476, 0.5) + Vector3.new(0, 15, 0, 0);
                        local v485 = cfa(0, 0, 0);
                        local v486 = 0;
                        local v487 = 0;
                        while v486 < 1 do
                            v486 = min(1, v486 + v487 / 0.4);
                            local v488 = v476:lerp(v484, v486);
                            local v489 = v484:lerp(v478, v486);
                            local v490 = v488:lerp(v489, v486);
                            l_PrimaryPart_10.CFrame = v490:lerp(v489:lerp(v490, v486), v486) * v485;
                            l_Mesh_8.Scale = l_Scale_5 * v486;
                            for _, v492 in next, v463 do
                                v492[1].Scale = v492[2] * v486;
                                v492[3].C1 = cfn():Lerp(v492[4], v486);
                            end;
                            v487 = step:Wait();
                        end;
                        l_PrimaryPart_10.Name = v77;
                        l_PrimaryPart_10:WaitForChild("A_PE"):WaitForChild("Sparks"):Emit(10);
                        if v77 == "Spider Egg" then
                            l_PrimaryPart_10:WaitForChild("A_PE"):WaitForChild("BiggerAura").Enabled = true;
                        else
                            l_PrimaryPart_10:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = true;
                        end;
                        local v493 = false;
                        local v494 = nil;
                        coroutine.wrap(function() --[[ Line: 1759 ]]
                            -- upvalues: l_PrimaryPart_10 (copy), v493 (ref), v494 (ref)
                            local v495 = TweenInfo.new(0.6, Enum.EasingStyle.Linear);
                            local v496 = CFrame.Angles(0, 1.5707963267948966, 0);
                            while l_PrimaryPart_10.Parent and not v493 do
                                v494 = tweenService:Create(l_PrimaryPart_10, v495, {
                                    CFrame = l_PrimaryPart_10.CFrame * v496
                                });
                                v494:Play();
                                task.wait(0.5);
                            end;
                        end)();
                        task.wait(0.6);
                        local v497 = nil;
                        v497 = l_PrimaryPart_10.Touched:Connect(function(v498) --[[ Line: 1771 ]]
                            -- upvalues: v493 (ref), v34 (ref), v77 (ref), v497 (ref), v494 (ref), l_PrimaryPart_10 (copy), l_Mesh_8 (copy), l_Scale_5 (copy), v463 (copy), v462 (copy), v471 (copy)
                            if v493 then
                                return;
                            else
                                if v34.Character and v498:IsDescendantOf(v34.Character) then
                                    v493 = true;
                                    if remote:InvokeServer(v77) then
                                        v497:Disconnect();
                                        v494:Cancel();
                                        task.delay(0, function() --[[ Line: 1779 ]]
                                            -- upvalues: l_PrimaryPart_10 (ref)
                                            l_PrimaryPart_10:WaitForChild("Sound").Pitch = 1 + (math.random() - 0.5) * 0.2;
                                            l_PrimaryPart_10:WaitForChild("Sound"):Play();
                                        end);
                                        local l_CFrame_16 = l_PrimaryPart_10.CFrame;
                                        local l_HumanoidRootPart_6 = v34.Character.HumanoidRootPart;
                                        local v501 = l_HumanoidRootPart_6.CFrame:Lerp(l_CFrame_16, 0.5) + Vector3.new(0, 10, 0, 0);
                                        local v502 = cfa(0, rad(math.random(0, 359)), 0);
                                        local v503 = 0;
                                        local v504 = 0;
                                        while v503 < 1 do
                                            v503 = min(1, v503 + v504 / 0.3333333333333333);
                                            local l_CFrame_17 = l_HumanoidRootPart_6.CFrame;
                                            v501 = l_CFrame_17:Lerp(l_CFrame_16, 0.5) + Vector3.new(0, 10, 0, 0);
                                            local v506 = l_CFrame_16:lerp(v501, v503);
                                            local v507 = v501:lerp(l_CFrame_17, v503);
                                            local v508 = v506:lerp(v507, v503);
                                            l_PrimaryPart_10.CFrame = v508:lerp(v507:lerp(v508, v503), v503) * v502;
                                            l_Mesh_8.Scale = l_Scale_5 * (1 - v503);
                                            v502 = v502 * cfa(0, rad(90) * v504, 0);
                                            for _, v510 in next, v463 do
                                                v510[1].Scale = v510[2] * (1 - v503);
                                                v510[3].C1 = v510[4]:Lerp(cfn(), v503);
                                            end;
                                            v504 = step:Wait();
                                        end;
                                        v462.Transparency = 1;
                                        if v77 == "Spider Egg" then
                                            l_PrimaryPart_10:WaitForChild("A_PE"):WaitForChild("BiggerAura").Enabled = false;
                                        else
                                            l_PrimaryPart_10:WaitForChild("A_PE"):WaitForChild("Aura").Enabled = false;
                                        end;
                                        debris:AddItem(v471, 1);
                                        return;
                                    else
                                        v493 = false;
                                    end;
                                end;
                                return;
                            end;
                        end);
                        if v79.attachment == "minigame" then
                            local v511 = nil;
                            local l_workspace_FirstChild_5 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
                            do
                                local l_v511_0 = v511;
                                if not l_workspace_FirstChild_5 then
                                    v497:Disconnect();
                                    v471:Destroy();
                                else
                                    l_v511_0 = l_workspace_FirstChild_5.AncestryChanged:Connect(function(_, v515) --[[ Line: 1830 ]]
                                        -- upvalues: l_v511_0 (ref), v497 (ref), v471 (copy)
                                        if not v515 then
                                            l_v511_0:Disconnect();
                                            v497:Disconnect();
                                            v471:Destroy();
                                        end;
                                    end);
                                end;
                            end;
                        end;
                    end)();
                end;
            end;
            return;
        end;
    end;
end;