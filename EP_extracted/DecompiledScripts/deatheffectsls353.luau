plyrs = game:GetService("Players");
storage = game:GetService("ReplicatedStorage");
runService = game:GetService("RunService");
hb = runService.RenderStepped;
ts = game:GetService("TweenService");
step = runService.RenderStepped;
debris = game:GetService("Debris");
cp = game:GetService("ContentProvider");
mname = workspace.WorkspaceVals.mname;
me = plyrs.LocalPlayer;
deathpack = storage.DeathFX;
min = math.min;
max = math.max;
random = math.random;
rad = math.rad;
cfn = CFrame.new;
cfa = CFrame.Angles;
v3n = Vector3.new;
Ragdolls = Instance.new("Folder");
Ragdolls.Name = "Ragdolls";
Ragdolls.Parent = workspace;
Ragdolls.ChildAdded:Connect(function(v0) --[[ Line: 25 ]]
    local l_Humanoid_0 = v0:WaitForChild("Humanoid");
    if v0.Name == me.Name and workspace.CurrentCamera.CameraType == Enum.CameraType.Custom then
        workspace.CurrentCamera.CameraSubject = v0;
    end;
    l_Humanoid_0.BreakJointsOnDeath = false;
    l_Humanoid_0.Health = 0;
    v0.AncestryChanged:connect(function() --[[ Line: 32 ]]
        -- upvalues: v0 (copy)
        if v0.Name == me.Name then
            wait(0);
        end;
    end);
    task.wait(0);
    l_Humanoid_0:ChangeState(Enum.HumanoidStateType.Dead);
    task.wait(0);
    l_Humanoid_0:ChangeState(Enum.HumanoidStateType.Dead);
end);
workspace.ChildAdded:Connect(function(v2) --[[ Line: 44 ]]
    if v2:IsA("Model") then
        local l_Ragdolls_FirstChild_0 = Ragdolls:FindFirstChild(v2.Name);
        if l_Ragdolls_FirstChild_0 then
            l_Ragdolls_FirstChild_0:Destroy();
        end;
    end;
end);
lcm = require(storage.LoadCharacterModule);
build = require(storage.buildRagdoll);
eas = require(storage.Easing);
mc = require(storage.MinigameCategories);
headsCache = {};
scaleHead = function(v4, v5) --[[ Line: 59 ]] --[[ Name: scaleHead ]]
    if not headsCache[v4] then
        headsCache[v4] = {};
        v4.Humanoid.AutomaticScalingEnabled = false;
        local v6 = {
            v4.Head:FindFirstChild("Neck") or v4.Torso:FindFirstChild("Neck")
        };
        for _, v8 in next, v6 do
            local v9 = {};
            local l_Head_0 = v4.Head;
            local l_OriginalSize2_0 = l_Head_0:FindFirstChild("OriginalSize2");
            if not l_OriginalSize2_0 then
                l_OriginalSize2_0 = Instance.new("Vector3Value");
                l_OriginalSize2_0.Name = "OriginalSize2";
                l_OriginalSize2_0.Value = l_Head_0.Size;
                l_OriginalSize2_0.Parent = l_Head_0;
            end;
            v9[1] = {
                l_Head_0, 
                l_OriginalSize2_0
            };
            v9[2] = {
                v8, 
                v8.C0, 
                v8.C1
            };
            local v12 = l_Head_0:FindFirstChild("RagdollAttachment1_Neck") or l_Head_0:FindFirstChild("NeckRigAttachment");
            if v12 then
                v9[4] = {
                    v12, 
                    v12.Position
                };
            end;
            headsCache[v4][#headsCache[v4] + 1] = v9;
        end;
        for _, v14 in next, v4:GetChildren() do
            if (v14:IsA("Accessory") or v14:IsA("Hat")) and v14:FindFirstChild("Handle") then
                local v15 = {};
                local l_Weld_0 = v14.Handle:FindFirstChildOfClass("Weld");
                if l_Weld_0 and (l_Weld_0.Part0 == v4.Head or l_Weld_0.Part1 == v4.Head) then
                    local l_OriginalSize2_1 = v14.Handle:FindFirstChild("OriginalSize2");
                    if not l_OriginalSize2_1 then
                        l_OriginalSize2_1 = Instance.new("Vector3Value");
                        l_OriginalSize2_1.Name = "OriginalSize2";
                        l_OriginalSize2_1.Value = v14.Handle.Size;
                        l_OriginalSize2_1.Parent = v14.Handle;
                    end;
                    v15[1] = {
                        v14.Handle, 
                        l_OriginalSize2_1
                    };
                    v15[2] = {
                        l_Weld_0, 
                        l_Weld_0.C0, 
                        l_Weld_0.C1
                    };
                    local l_SpecialMesh_0 = v14.Handle:FindFirstChildOfClass("SpecialMesh");
                    if l_SpecialMesh_0 then
                        local l_OriginalSize2_2 = l_SpecialMesh_0:FindFirstChild("OriginalSize2");
                        if not l_OriginalSize2_2 then
                            l_OriginalSize2_2 = Instance.new("Vector3Value");
                            l_OriginalSize2_2.Name = "OriginalSize2";
                            l_OriginalSize2_2.Value = l_SpecialMesh_0.Scale;
                            l_OriginalSize2_2.Parent = l_SpecialMesh_0;
                        end;
                        v15[3] = {
                            l_SpecialMesh_0, 
                            l_OriginalSize2_2
                        };
                    end;
                    headsCache[v4][#headsCache[v4] + 1] = v15;
                end;
            end;
        end;
    end;
    for _, v21 in next, headsCache[v4] do
        if v21[3] then
            v21[1][1].Size = v21[1][2].Value * v5;
            local v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33 = v21[2][2]:components();
            v22 = v22 * v5.X;
            v23 = v23 * v5.Y;
            v24 = v24 * v5.Z;
            v21[2][1].C0 = cfn(v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33);
            local v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45 = v21[2][3]:components();
            v34 = v34 * v5.X;
            v35 = v35 * v5.Y;
            v36 = v36 * v5.Z;
            v21[2][1].C1 = cfn(v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45);
            v21[3][1].Scale = v21[3][2].Value * v5;
        else
            v21[1][1].Size = v21[1][2].Value * v5;
            local v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57 = v21[2][2]:components();
            v46 = v46 * v5.X;
            v47 = v47 * v5.Y;
            v48 = v48 * v5.Z;
            v21[2][1].C0 = cfn(v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57);
            local v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69 = v21[2][3]:components();
            v58 = v58 * v5.X;
            v59 = v59 * v5.Y;
            v60 = v60 * v5.Z;
            v21[2][1].C1 = cfn(v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69);
            if v21[4] then
                v21[4][1].Position = v21[2][1].C1.Position;
            end;
        end;
    end;
end;
r15sCache = {};
scaleR15 = function(v70, v71) --[[ Line: 151 ]] --[[ Name: scaleR15 ]]
    if not r15sCache[v70] then
        r15sCache[v70] = {};
        v70.Humanoid.AutomaticScalingEnabled = false;
        local v72 = {
            v70.LowerTorso.Root, 
            v70.UpperTorso.Waist, 
            v70.Head.Neck, 
            v70.LeftFoot.LeftAnkle, 
            v70.LeftLowerLeg.LeftKnee, 
            v70.LeftUpperLeg.LeftHip, 
            v70.RightFoot.RightAnkle, 
            v70.RightLowerLeg.RightKnee, 
            v70.RightUpperLeg.RightHip, 
            v70.LeftHand.LeftWrist, 
            v70.LeftLowerArm.LeftElbow, 
            v70.LeftUpperArm.LeftShoulder, 
            v70.RightHand.RightWrist, 
            v70.RightLowerArm.RightElbow, 
            v70.RightUpperArm.RightShoulder
        };
        for _, v74 in next, v72 do
            local v75 = {};
            local l_Part1_0 = v74.Part1;
            local l_OriginalSize2_3 = l_Part1_0:FindFirstChild("OriginalSize2");
            if not l_OriginalSize2_3 then
                l_OriginalSize2_3 = Instance.new("Vector3Value");
                l_OriginalSize2_3.Name = "OriginalSize2";
                l_OriginalSize2_3.Value = l_Part1_0.Size;
                l_OriginalSize2_3.Parent = l_Part1_0;
            end;
            v75[1] = {
                l_Part1_0, 
                l_OriginalSize2_3
            };
            v75[2] = {
                v74, 
                v74.C0, 
                v74.C1
            };
            r15sCache[v70][#r15sCache[v70] + 1] = v75;
        end;
        for _, v79 in next, v70:GetChildren() do
            if (v79:IsA("Accessory") or v79:IsA("Hat")) and v79:FindFirstChild("Handle") then
                local v80 = {};
                local l_OriginalSize2_4 = v79.Handle:FindFirstChild("OriginalSize2");
                if not l_OriginalSize2_4 then
                    l_OriginalSize2_4 = Instance.new("Vector3Value");
                    l_OriginalSize2_4.Name = "OriginalSize2";
                    l_OriginalSize2_4.Value = v79.Handle.Size;
                    l_OriginalSize2_4.Parent = v79.Handle;
                end;
                v80[1] = {
                    v79.Handle, 
                    l_OriginalSize2_4
                };
                local l_Weld_1 = v79.Handle:FindFirstChildOfClass("Weld");
                if l_Weld_1 then
                    v80[2] = {
                        l_Weld_1, 
                        l_Weld_1.C0, 
                        l_Weld_1.C1
                    };
                end;
                local l_SpecialMesh_1 = v79.Handle:FindFirstChildOfClass("SpecialMesh");
                if l_SpecialMesh_1 then
                    local l_OriginalSize2_5 = l_SpecialMesh_1:FindFirstChild("OriginalSize2");
                    if not l_OriginalSize2_5 then
                        l_OriginalSize2_5 = Instance.new("Vector3Value");
                        l_OriginalSize2_5.Name = "OriginalSize2";
                        l_OriginalSize2_5.Value = l_SpecialMesh_1.Scale;
                        l_OriginalSize2_5.Parent = l_SpecialMesh_1;
                    end;
                    v80[3] = {
                        l_SpecialMesh_1, 
                        l_OriginalSize2_5
                    };
                end;
                r15sCache[v70][#r15sCache[v70] + 1] = v80;
            end;
        end;
    end;
    for _, v86 in next, r15sCache[v70] do
        if v86[3] then
            v86[1][1].Size = v86[1][2].Value * v71;
            local v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98 = v86[2][2]:components();
            v87 = v87 * v71.X;
            v88 = v88 * v71.Y;
            v89 = v89 * v71.Z;
            v86[2][1].C0 = cfn(v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98);
            local v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110 = v86[2][3]:components();
            v99 = v99 * v71.X;
            v100 = v100 * v71.Y;
            v101 = v101 * v71.Z;
            v86[2][1].C1 = cfn(v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110);
            v86[3][1].Scale = v86[3][2].Value * v71;
        else
            v86[1][1].Size = v86[1][2].Value * v71;
            local v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122 = v86[2][2]:components();
            v111 = v111 * v71.X;
            v112 = v112 * v71.Y;
            v113 = v113 * v71.Z;
            v86[2][1].C0 = cfn(v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122);
            local v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134 = v86[2][3]:components();
            v123 = v123 * v71.X;
            v124 = v124 * v71.Y;
            v125 = v125 * v71.Z;
            v86[2][1].C1 = cfn(v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134);
        end;
    end;
end;
r6sCache = {};
scaleR6 = function(v135, v136) --[[ Line: 250 ]] --[[ Name: scaleR6 ]]
    if not r6sCache[v135] then
        r6sCache[v135] = {};
        local v137 = {
            v135.HumanoidRootPart.RootJoint, 
            v135.Torso.Neck, 
            v135.Torso["Left Shoulder"], 
            v135.Torso["Right Shoulder"], 
            v135.Torso["Left Hip"], 
            v135.Torso["Right Hip"]
        };
        for _, v139 in next, v137 do
            local v140 = {};
            local l_Part1_1 = v139.Part1;
            local l_OriginalSize_0 = l_Part1_1:FindFirstChild("OriginalSize");
            if not l_OriginalSize_0 then
                l_OriginalSize_0 = Instance.new("Vector3Value");
                l_OriginalSize_0.Name = "OriginalSize";
                l_OriginalSize_0.Value = l_Part1_1.Size;
                l_OriginalSize_0.Parent = l_Part1_1;
            end;
            v140[1] = {
                l_Part1_1, 
                l_OriginalSize_0
            };
            v140[2] = {
                v139, 
                v139.C0, 
                v139.C1
            };
            r6sCache[v135][#r6sCache[v135] + 1] = v140;
        end;
        for _, v144 in next, v135:GetChildren() do
            if (v144:IsA("Accessory") or v144:IsA("Hat")) and v144:FindFirstChild("Handle") then
                local v145 = {};
                local l_OriginalSize_1 = v144.Handle:FindFirstChild("OriginalSize");
                if not l_OriginalSize_1 then
                    l_OriginalSize_1 = Instance.new("Vector3Value");
                    l_OriginalSize_1.Name = "OriginalSize";
                    l_OriginalSize_1.Value = v144.Handle.Size;
                    l_OriginalSize_1.Parent = v144.Handle;
                end;
                v145[1] = {
                    v144.Handle, 
                    l_OriginalSize_1
                };
                local l_Weld_2 = v144.Handle:FindFirstChildOfClass("Weld");
                if l_Weld_2 then
                    v145[2] = {
                        l_Weld_2, 
                        l_Weld_2.C0, 
                        l_Weld_2.C1
                    };
                end;
                local l_SpecialMesh_2 = v144.Handle:FindFirstChildOfClass("SpecialMesh");
                if l_SpecialMesh_2 then
                    local l_OriginalSize_2 = l_SpecialMesh_2:FindFirstChild("OriginalSize");
                    if not l_OriginalSize_2 then
                        l_OriginalSize_2 = Instance.new("Vector3Value");
                        l_OriginalSize_2.Name = "OriginalSize";
                        l_OriginalSize_2.Value = l_SpecialMesh_2.Scale;
                        l_OriginalSize_2.Parent = l_SpecialMesh_2;
                    end;
                    v145[3] = {
                        l_SpecialMesh_2, 
                        l_OriginalSize_2
                    };
                end;
                r6sCache[v135][#r6sCache[v135] + 1] = v145;
            end;
        end;
    end;
    for _, v151 in next, r6sCache[v135] do
        if v151[3] then
            v151[1][1].Size = v151[1][2].Value * v136;
            local v152, v153, v154, v155, v156, v157, v158, v159, v160, v161, v162, v163 = v151[2][2]:components();
            v152 = v152 * v136.X;
            v153 = v153 * v136.Y;
            v154 = v154 * v136.Z;
            v151[2][1].C0 = cfn(v152, v153, v154, v155, v156, v157, v158, v159, v160, v161, v162, v163);
            local v164, v165, v166, v167, v168, v169, v170, v171, v172, v173, v174, v175 = v151[2][3]:components();
            v164 = v164 * v136.X;
            v165 = v165 * v136.Y;
            v166 = v166 * v136.Z;
            v151[2][1].C1 = cfn(v164, v165, v166, v167, v168, v169, v170, v171, v172, v173, v174, v175);
            v151[3][1].Scale = v151[3][2].Value * v136;
        else
            v151[1][1].Size = v151[1][2].Value * v136;
            local v176, v177, v178, v179, v180, v181, v182, v183, v184, v185, v186, v187 = v151[2][2]:components();
            v176 = v176 * v136.X;
            v177 = v177 * v136.Y;
            v178 = v178 * v136.Z;
            v151[2][1].C0 = cfn(v176, v177, v178, v179, v180, v181, v182, v183, v184, v185, v186, v187);
            local v188, v189, v190, v191, v192, v193, v194, v195, v196, v197, v198, v199 = v151[2][3]:components();
            v188 = v188 * v136.X;
            v189 = v189 * v136.Y;
            v190 = v190 * v136.Z;
            v151[2][1].C1 = cfn(v188, v189, v190, v191, v192, v193, v194, v195, v196, v197, v198, v199);
        end;
    end;
end;
respawnTime = plyrs.RespawnTime;
localDeath = storage.LocalDeath;
Death = function(v200, v201, v202, v203) --[[ Line: 339 ]] --[[ Name: Death ]]
    if v202.inround.Value and table.find(mc.CustomDeathBlacklist, mname.Value) then
        return;
    else
        local v204 = v200 and v200.Name;
        local v205 = v200 and v200.Character;
        if not v205 then
            warn(v200, "character nil");
            return;
        else
            local l_HumanoidRootPart_0 = v205:FindFirstChild("HumanoidRootPart");
            if not l_HumanoidRootPart_0 then
                warn(v200, "root nil");
                return;
            elseif v201 == "Ragdoll" then
                local v207 = lcm(v200, nil);
                local l_HumanoidRootPart_1 = v207.HumanoidRootPart;
                pcall(function() --[[ Line: 358 ]]
                    -- upvalues: v207 (copy)
                    for _, v210 in next, v207:GetDescendants() do
                        if v210:IsA("BasePart") then
                            v210.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local _ = v207.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_1.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v207.Humanoid);
                l_HumanoidRootPart_1.Anchored = false;
                task.spawn(function() --[[ Line: 369 ]]
                    -- upvalues: v200 (copy), l_HumanoidRootPart_1 (copy)
                    if v200.deathvel.Value == 0 or v200.deathorigin.Value == Vector3.new() then
                        for _ = 1, 5 do
                            l_HumanoidRootPart_1.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                            task.wait(0.016666666666666666);
                        end;
                        return;
                    else
                        local l_BodyVelocity_0 = Instance.new("BodyVelocity");
                        l_BodyVelocity_0.Name = "power";
                        l_BodyVelocity_0.MaxForce = Vector3.new(10000000000, 10000000000, 10000000000, 0);
                        l_BodyVelocity_0.Velocity = (l_HumanoidRootPart_1.Position - v200.deathorigin.Value).Unit * (v200.deathvel.Value * 0.9);
                        l_BodyVelocity_0.Parent = l_HumanoidRootPart_1;
                        delay(0.2, function() --[[ Line: 381 ]]
                            -- upvalues: l_BodyVelocity_0 (copy)
                            l_BodyVelocity_0:Destroy();
                        end);
                        return;
                    end;
                end);
                v207.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 387 ]]

                end);
                for _, v217 in next, v202.bodyparts do
                    if v217.Name == "capem" then
                        for _, v219 in pairs(v217.Cape:GetChildren()) do
                            if v219:IsA("Decal") then
                                v219:Destroy();
                            end;
                        end;
                        v217.Cape.Transparency = 1;
                    elseif v217:IsA("BasePart") then
                        for _, v221 in pairs(v217:GetChildren()) do
                            if v221:IsA("Decal") then
                                v221:Destroy();
                            end;
                        end;
                        v217.Transparency = 1;
                    elseif (v217:IsA("Accoutrement") or v217:IsA("Tool")) and v217:FindFirstChild("Handle") then
                        v217.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v207, respawnTime * 2);
                return;
            elseif v201 == "Cupid's Arrow" then
                local v222 = lcm(v200, nil);
                local l_HumanoidRootPart_2 = v222.HumanoidRootPart;
                pcall(function() --[[ Line: 422 ]]
                    -- upvalues: v222 (copy)
                    for _, v225 in next, v222:GetDescendants() do
                        if v225:IsA("BasePart") then
                            v225.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local _ = v222.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_2.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v222.Humanoid);
                task.spawn(function() --[[ Line: 433 ]]
                    -- upvalues: v200 (copy), l_HumanoidRootPart_2 (copy)
                    if v200.deathvel.Value == 0 or v200.deathorigin.Value == Vector3.new() then
                        for _ = 1, 5 do
                            l_HumanoidRootPart_2.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                            task.wait(0.016666666666666666);
                        end;
                        return;
                    else
                        local l_BodyVelocity_1 = Instance.new("BodyVelocity");
                        l_BodyVelocity_1.Name = "power";
                        l_BodyVelocity_1.MaxForce = Vector3.new(10000000000, 10000000000, 10000000000, 0);
                        l_BodyVelocity_1.Velocity = (l_HumanoidRootPart_2.Position - v200.deathorigin.Value).Unit * (v200.deathvel.Value * 0.9);
                        l_BodyVelocity_1.Parent = l_HumanoidRootPart_2;
                        delay(0.2, function() --[[ Line: 445 ]]
                            -- upvalues: l_BodyVelocity_1 (copy)
                            l_BodyVelocity_1:Destroy();
                        end);
                        return;
                    end;
                end);
                v222.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 451 ]]

                end);
                for _, v232 in next, v202.bodyparts do
                    if v232.Name == "capem" then
                        for _, v234 in pairs(v232.Cape:GetChildren()) do
                            if v234:IsA("Decal") then
                                v234:Destroy();
                            end;
                        end;
                        v232.Cape.Transparency = 1;
                    elseif v232:IsA("BasePart") then
                        for _, v236 in pairs(v232:GetChildren()) do
                            if v236:IsA("Decal") then
                                v236:Destroy();
                            end;
                        end;
                        v232.Transparency = 1;
                    elseif (v232:IsA("Accoutrement") or v232:IsA("Tool")) and v232:FindFirstChild("Handle") then
                        v232.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v222, respawnTime * 2);
                local v237 = random(150, 300);
                local v238 = CFrame.Angles(0, 3.141592653589793, 0);
                local v239 = deathpack.loveArrow:Clone();
                local l_ParticleEmitter_0 = v239.ParticleEmitter;
                l_ParticleEmitter_0.Enabled = true;
                local l_leftEye_0 = v239.leftEye;
                local l_ParticleEmitter_1 = l_leftEye_0.ParticleEmitter;
                local l_rightEye_0 = v239.rightEye;
                local l_ParticleEmitter_2 = l_rightEye_0.ParticleEmitter;
                local l_fire_0 = v239.fire;
                l_fire_0.PlaybackSpeed = l_fire_0.PlaybackSpeed + (random() - 0.5) * 0.1;
                v239.fire.Playing = true;
                l_fire_0 = l_HumanoidRootPart_2.Position;
                local v246 = (cfn(l_fire_0) * cfa(0, rad(random() * 360), 0) * cfn(75, 0, 0)).Position + v3n(0, random(0, 120) / 10, 0);
                local l_Unit_0 = (l_fire_0 - v246).Unit;
                local v248 = cfn(v246, v246 + l_Unit_0) * v238;
                local v249 = cfn(l_fire_0, l_fire_0 + l_Unit_0) * v238;
                v239.CFrame = v248;
                v239.Parent = workspace.Stuff;
                debris:AddItem(v239, 3.5);
                ts:Create(v239, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                    CFrame = v249
                }):Play();
                task.delay(0.3, function() --[[ Line: 504 ]]
                    -- upvalues: v239 (copy), l_HumanoidRootPart_2 (copy), l_ParticleEmitter_0 (copy), l_Unit_0 (copy), v237 (copy), l_leftEye_0 (copy), v222 (copy), l_rightEye_0 (copy), l_ParticleEmitter_1 (copy), l_ParticleEmitter_2 (copy)
                    v239.Anchored = false;
                    local v250 = Instance.new("WeldConstraint", v239);
                    v250.Part0 = l_HumanoidRootPart_2;
                    v250.Part1 = v239;
                    local l_l_ParticleEmitter_0_0 = l_ParticleEmitter_0;
                    l_l_ParticleEmitter_0_0.Rate = l_l_ParticleEmitter_0_0.Rate / 10;
                    l_l_ParticleEmitter_0_0 = v239.hit;
                    l_l_ParticleEmitter_0_0.PlaybackSpeed = l_l_ParticleEmitter_0_0.PlaybackSpeed + (random() - 0.5) * 0.1;
                    v239.hit:Play();
                    if random() > 0.5 then
                        local l_gliss1_0 = v239.gliss1;
                        l_gliss1_0.PlaybackSpeed = l_gliss1_0.PlaybackSpeed + (random() - 0.5) * 0.1;
                        v239.gliss1:Play();
                    else
                        local l_gliss2_0 = v239.gliss2;
                        l_gliss2_0.PlaybackSpeed = l_gliss2_0.PlaybackSpeed + (random() - 0.5) * 0.1;
                        v239.gliss2:Play();
                    end;
                    local v254 = deathpack.LovelyBoom:Clone();
                    local l_Boom_0 = v254.Boom;
                    local l_Fire_0 = v254.Fire;
                    local l_Hearts1_0 = v254.Hearts1;
                    local l_fx_0 = v254.fx;
                    local l_Expld_0 = v254.Expld;
                    l_Expld_0.SoundGroup = game:GetService("SoundService").Mute;
                    l_Expld_0.Volume = 0.05;
                    l_Expld_0.PlaybackSpeed = l_Expld_0.PlaybackSpeed + (random() - 0.5) * 0.2;
                    v254.CFrame = cfn(l_HumanoidRootPart_2.Position);
                    v254.Parent = workspace.Stuff;
                    debris:AddItem(v254, 5);
                    l_Expld_0:Play();
                    l_Fire_0:Emit(35);
                    l_Boom_0:Emit(2);
                    l_Hearts1_0:Emit(9);
                    l_fx_0:Emit(18);
                    l_HumanoidRootPart_2.Anchored = false;
                    l_HumanoidRootPart_2.Velocity = l_Unit_0 * v237;
                    l_leftEye_0.Parent = v222.Head;
                    l_rightEye_0.Parent = v222.Head;
                    l_ParticleEmitter_1.Enabled = true;
                    l_ParticleEmitter_2.Enabled = true;
                end);
                return;
            elseif v201 == "Bullet Barrage" then
                local v260 = lcm(v200, nil);
                local l_Humanoid_1 = v260.Humanoid;
                local l_HumanoidRootPart_3 = v260.HumanoidRootPart;
                pcall(function() --[[ Line: 551 ]]
                    -- upvalues: v260 (copy)
                    for _, v264 in next, v260:GetDescendants() do
                        if v264:IsA("BasePart") then
                            v264.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local _ = v260.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_3.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v260.Humanoid);
                l_HumanoidRootPart_3.Anchored = false;
                task.spawn(function() --[[ Line: 562 ]]
                    -- upvalues: l_Humanoid_1 (copy), l_HumanoidRootPart_3 (copy)
                    for _ = 1, 5 do
                        l_Humanoid_1:ChangeState(Enum.HumanoidStateType.Dead);
                        l_HumanoidRootPart_3.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                        task.wait(0.016666666666666666);
                    end;
                end);
                v260.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 570 ]]

                end);
                for _, v270 in next, v202.bodyparts do
                    if v270.Name == "capem" then
                        for _, v272 in pairs(v270.Cape:GetChildren()) do
                            if v272:IsA("Decal") then
                                v272:Destroy();
                            end;
                        end;
                        v270.Cape.Transparency = 1;
                    elseif v270:IsA("BasePart") then
                        for _, v274 in pairs(v270:GetChildren()) do
                            if v274:IsA("Decal") then
                                v274:Destroy();
                            end;
                        end;
                        v270.Transparency = 1;
                    elseif (v270:IsA("Accoutrement") or v270:IsA("Tool")) and v270:FindFirstChild("Handle") then
                        v270.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v260, respawnTime * 2);
                local v275 = cfa(1.5707963267948966, 0, 0);
                for _ = 1, random(9, 18) do
                    local v277 = deathpack.bullet:Clone();
                    local l_fire_1 = v277.fire;
                    l_fire_1.PlaybackSpeed = l_fire_1.PlaybackSpeed + (random() - 0.5) * 0.1;
                    v277.fire.Playing = true;
                    l_fire_1 = v277.Fire;
                    l_fire_1.Enabled = true;
                    local l_Position_0 = l_HumanoidRootPart_3.Position;
                    local v280 = (cfn(l_Position_0) * cfa(0, rad(random() * 360), 0) * cfn(random(1, 750) / 10, 0, 0)).Position - v3n(0, 75, 0);
                    local l_Unit_1 = (l_Position_0 - v280).Unit;
                    local v282 = cfn(v280, v280 + l_Unit_1) * v275;
                    local v283 = cfn(l_Position_0, l_Position_0 + l_Unit_1) * v275;
                    v277.CFrame = v282;
                    v277.Parent = workspace.Stuff;
                    debris:AddItem(v277, 2);
                    ts:Create(v277, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                        CFrame = v283
                    }):Play();
                    task.delay(0.2, function() --[[ Line: 620 ]]
                        -- upvalues: v277 (copy), l_fire_1 (copy), l_HumanoidRootPart_3 (copy), l_Unit_1 (copy)
                        v277.Transparency = 1;
                        l_fire_1.Enabled = false;
                        local l_hit_0 = v277.hit;
                        l_hit_0.PlaybackSpeed = l_hit_0.PlaybackSpeed + (random() - 0.5) * 0.1;
                        v277.hit:Play();
                        l_hit_0 = deathpack.Boom:Clone();
                        local l_Boom_1 = l_hit_0.Boom;
                        local l_Boom_2 = l_Boom_1.Boom;
                        local l_Fire_1 = l_Boom_1.Fire;
                        local l_Smoke_0 = l_Boom_1.Smoke;
                        local l_fx_1 = l_Boom_1.fx;
                        local l_Expld_1 = l_hit_0.Expld;
                        l_Expld_1.SoundGroup = game:GetService("SoundService").Mute;
                        l_Expld_1.Volume = 0.05;
                        l_Expld_1.PlaybackSpeed = l_Expld_1.PlaybackSpeed + (random() - 0.5) * 0.2;
                        l_hit_0.CFrame = cfn(l_HumanoidRootPart_3.Position);
                        l_hit_0.Parent = workspace.Stuff;
                        debris:AddItem(l_hit_0, 5);
                        l_Expld_1:Play();
                        l_Fire_1:Emit(35);
                        l_Boom_2:Emit(2);
                        l_Smoke_0:Emit(9);
                        l_fx_1:Emit(18);
                        l_HumanoidRootPart_3.Velocity = l_Unit_1 * 150;
                    end);
                    task.wait(0.05 + random() * 0.25);
                end;
                return;
            elseif v201 == "Carrot Attack" then
                local v291 = lcm(v200, nil);
                local l_Humanoid_2 = v291.Humanoid;
                local l_HumanoidRootPart_4 = v291.HumanoidRootPart;
                pcall(function() --[[ Line: 652 ]]
                    -- upvalues: v291 (copy)
                    for _, v295 in next, v291:GetDescendants() do
                        if v295:IsA("BasePart") then
                            v295.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local _ = v291.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_4.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v291.Humanoid);
                l_HumanoidRootPart_4.Anchored = false;
                task.spawn(function() --[[ Line: 664 ]]
                    -- upvalues: l_Humanoid_2 (copy), l_HumanoidRootPart_4 (copy)
                    for _ = 1, 5 do
                        l_Humanoid_2:ChangeState(Enum.HumanoidStateType.Dead);
                        l_HumanoidRootPart_4.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                        task.wait(0.016666666666666666);
                    end;
                end);
                v291.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 672 ]]

                end);
                for _, v301 in next, v202.bodyparts do
                    if v301.Name == "capem" then
                        for _, v303 in pairs(v301.Cape:GetChildren()) do
                            if v303:IsA("Decal") then
                                v303:Destroy();
                            end;
                        end;
                        v301.Cape.Transparency = 1;
                    elseif v301:IsA("BasePart") then
                        for _, v305 in pairs(v301:GetChildren()) do
                            if v305:IsA("Decal") then
                                v305:Destroy();
                            end;
                        end;
                        v301.Transparency = 1;
                    elseif (v301:IsA("Accoutrement") or v301:IsA("Tool")) and v301:FindFirstChild("Handle") then
                        v301.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v291, respawnTime * 2);
                local v306 = cfa(1.5707963267948966, 0, 0);
                for _ = 1, random(5, 7) do
                    local v308 = deathpack.CarrotSmall:Clone();
                    local l_fire_2 = v308.fire;
                    l_fire_2.PlaybackSpeed = l_fire_2.PlaybackSpeed + (random() - 0.5) * 0.1;
                    v308.fire.Playing = true;
                    l_fire_2 = v308.Fire;
                    l_fire_2.Enabled = true;
                    local l_Position_1 = l_HumanoidRootPart_4.Position;
                    local v311 = (cfn(l_Position_1) * cfa(0, rad(random() * 360), 0) * cfn(random(1, 750) / 10, 0, 0)).Position - v3n(0, 75, 0);
                    local l_Unit_2 = (l_Position_1 - v311).Unit;
                    local v313 = cfn(v311, v311 + l_Unit_2) * v306;
                    local v314 = cfn(l_Position_1, l_Position_1 + l_Unit_2) * v306;
                    v308.CFrame = v313;
                    v308.Parent = workspace.Stuff;
                    debris:AddItem(v308, 5);
                    ts:Create(v308, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                        CFrame = v314
                    }):Play();
                    task.delay(0.2, function() --[[ Line: 722 ]]
                        -- upvalues: l_fire_2 (copy), v308 (copy), l_HumanoidRootPart_4 (copy), v291 (copy), l_Unit_2 (copy)
                        l_fire_2.Enabled = false;
                        local l_hit_1 = v308.hit;
                        l_hit_1.PlaybackSpeed = l_hit_1.PlaybackSpeed + (random() - 0.5) * 0.1;
                        v308.hit:Play();
                        v308.Anchored = false;
                        v308.Position = l_HumanoidRootPart_4.Position + (v308.Position - l_HumanoidRootPart_4.Position).Unit;
                        v308.Parent = v291;
                        l_hit_1 = Instance.new("WeldConstraint", v308);
                        l_hit_1.Part0 = l_HumanoidRootPart_4;
                        l_hit_1.Part1 = v308;
                        local v316 = deathpack.Boom:Clone();
                        local l_Boom_3 = v316.Boom;
                        local _ = l_Boom_3.Boom;
                        local _ = l_Boom_3.Fire;
                        local _ = l_Boom_3.Smoke;
                        local l_fx_2 = l_Boom_3.fx;
                        v316.CFrame = cfn(l_HumanoidRootPart_4.Position);
                        v316.Parent = workspace.Stuff;
                        debris:AddItem(v316, 5);
                        l_fx_2:Emit(18);
                        l_HumanoidRootPart_4.Velocity = l_Unit_2 * 150;
                    end);
                    task.wait(0.05 + random() * 0.25);
                end;
                local v322 = deathpack.CarrotBig:Clone();
                local l_Y_0 = v322.Size.Y;
                local l_Position_2 = l_HumanoidRootPart_4.Position;
                local v325 = (cfn(l_Position_2) * cfa(0, rad(random() * 360), 0) * cfn(random(1, 750) / 100, 0, 0)).Position + v3n(0, 150, 0);
                local l_Unit_3 = (l_Position_2 - v325).Unit;
                local v327 = cfn(v325, v325 + l_Unit_3) * v306;
                local _ = cfn(l_Position_2, l_Position_2 + l_Unit_3) * v306;
                local v329 = RaycastParams.new();
                v329.FilterType = Enum.RaycastFilterType.Include;
                v329.FilterDescendantsInstances = {
                    workspace.Lobby, 
                    workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value)
                };
                local v330 = RaycastParams.new();
                v330.FilterType = Enum.RaycastFilterType.Include;
                v330.FilterDescendantsInstances = {
                    l_HumanoidRootPart_4
                };
                v322.CFrame = v327;
                v322.Parent = workspace.Stuff;
                debris:AddItem(v322, 5);
                local v331 = nil;
                v331 = v291.AncestryChanged:Connect(function(_, v333) --[[ Line: 777 ]]
                    -- upvalues: v322 (copy), v331 (ref)
                    if not v333 and v322 and v322.Parent then
                        v331:Disconnect();
                        v322:Destroy();
                    end;
                end);
                local v334 = 0;
                local v335 = false;
                local v336 = false;
                while v291.Parent and not v335 do
                    local l_Position_3 = v322.Position;
                    local v338 = v336 and -v322.CFrame.UpVector or (l_HumanoidRootPart_4.Position - l_Position_3).Unit;
                    local v339 = v338 * l_Y_0 / 3;
                    local v340 = l_Position_3 + v338 * 250 * v334;
                    local v341 = cfn(v340, v340 + v338) * v306;
                    if v336 then
                        local v342 = workspace:Raycast(l_Position_3, v340 + v339 - l_Position_3, v329);
                        if v342 then
                            v335 = true;
                            local v343 = v342.Position - v339;
                            v341 = cfn(v343, v343 + v338) * v306;
                        end;
                    end;
                    local v344 = nil;
                    if not v336 then
                        v344 = workspace:Shapecast(v322, v341.Position - v322.Position, v330);
                    end;
                    v322.CFrame = v341;
                    if v344 then
                        v336 = true;
                        for _, v346 in ipairs(v291:GetChildren()) do
                            if v346:IsA("BasePart") then
                                local v347 = Instance.new("WeldConstraint", v322);
                                v347.Part0 = v322;
                                v347.Part1 = v346;
                            end;
                        end;
                        local l_impact_0 = v322.impact;
                        l_impact_0.PlaybackSpeed = l_impact_0.PlaybackSpeed + (random() - 0.5) * 0.1;
                        v322.impact:Play();
                        if v200 == me then
                            workspace.Camera.CameraSubject = v322;
                        end;
                    end;
                    v334 = step:Wait();
                end;
                if not v291.Parent then
                    v322:Destroy();
                    return;
                else
                    local l_thump_0 = v322.thump;
                    l_thump_0.PlaybackSpeed = l_thump_0.PlaybackSpeed + (random() - 0.5) * 0.1;
                    v322.thump:Play();
                    l_thump_0 = deathpack.Boom:Clone();
                    local l_Boom_5 = l_thump_0.Boom;
                    local l_Boom_6 = l_Boom_5.Boom;
                    local _ = l_Boom_5.Fire;
                    local l_Smoke_2 = l_Boom_5.Smoke;
                    local l_fx_3 = l_Boom_5.fx;
                    l_thump_0.CFrame = cfn(l_HumanoidRootPart_4.Position);
                    l_thump_0.Parent = workspace.Stuff;
                    debris:AddItem(l_thump_0, 5);
                    l_Boom_6:Emit(2);
                    l_Smoke_2:Emit(9);
                    l_fx_3:Emit(18);
                    return;
                end;
            elseif v201 == "Mined" then
                local v355 = lcm(v200, nil);
                local l_HumanoidRootPart_5 = v355.HumanoidRootPart;
                pcall(function() --[[ Line: 844 ]]
                    -- upvalues: v355 (copy)
                    for _, v358 in next, v355:GetDescendants() do
                        if v358:IsA("BasePart") then
                            v358.CollisionGroup = "p1";
                        end;
                    end;
                end);
                l_HumanoidRootPart_5.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                l_HumanoidRootPart_5.Anchored = false;
                l_HumanoidRootPart_5.Velocity = l_HumanoidRootPart_0.Velocity + Vector3.new(0, 15, 0, 0);
                local v359 = v355.Humanoid.RigType == Enum.HumanoidRigType.R15;
                local v360 = v359 and v355.LowerTorso.Root or l_HumanoidRootPart_5.RootJoint;
                ts:Create(v360, TweenInfo.new(0.5), {
                    C0 = v360.C0 * (v359 and CFrame.Angles(0, 0, 1.5707963267948966) or CFrame.Angles(0, 1.5707963267948966, 0))
                }):Play();
                ts:Create(l_HumanoidRootPart_5, TweenInfo.new(0.5), {
                    Size = v3n()
                }):Play();
                local v361 = Instance.new("Highlight", v355);
                v361.DepthMode = Enum.HighlightDepthMode.Occluded;
                v361.OutlineTransparency = 1;
                v355.Parent = workspace.Ragdolls;
                local v362 = deathpack.MinedFX:Clone();
                local l_AlignOrientation_0 = v362.AlignOrientation;
                l_AlignOrientation_0.CFrame = cfa(0, rad(l_HumanoidRootPart_5.Orientation.Y), 0);
                l_AlignOrientation_0.Parent = l_HumanoidRootPart_5;
                l_AlignOrientation_0.Attachment0 = l_HumanoidRootPart_5:FindFirstChildWhichIsA("Attachment");
                local l_smoke_0 = v362.AFX.smoke;
                v362.CFrame = l_HumanoidRootPart_5.CFrame;
                v362.Parent = workspace.Stuff;
                for _, v366 in next, v202.bodyparts do
                    if v366.Name == "capem" then
                        for _, v368 in pairs(v366.Cape:GetChildren()) do
                            if v368:IsA("Decal") then
                                v368:Destroy();
                            end;
                        end;
                        v366.Cape.Transparency = 1;
                    elseif v366:IsA("BasePart") then
                        for _, v370 in pairs(v366:GetChildren()) do
                            if v370:IsA("Decal") then
                                v370:Destroy();
                            end;
                        end;
                        v366.Transparency = 1;
                    elseif (v366:IsA("Accoutrement") or v366:IsA("Tool")) and v366:FindFirstChild("Handle") then
                        v366.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v355, respawnTime * 2);
                local v371 = {
                    v355.Head, 
                    v355:FindFirstChild("Torso"), 
                    v355:FindFirstChild("LowerTorso"), 
                    v355:FindFirstChild("UpperTorso")
                };
                runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 902 ]]
                    -- upvalues: v371 (copy)
                    for _, v373 in next, v371 do
                        if v373:IsA("BasePart") then
                            v373.CanCollide = false;
                        end;
                    end;
                end);
                local v374 = nil;
                v374 = v355.AncestryChanged:Connect(function(_, v376) --[[ Line: 910 ]]
                    -- upvalues: v374 (ref), v204 (copy)
                    if not v376 then
                        v374:Disconnect();
                        runService:UnbindFromRenderStep("phase" .. v204);
                    end;
                end);
                task.wait(1.2);
                debris:AddItem(v362, 3);
                v362.CFrame = l_HumanoidRootPart_5.CFrame;
                l_smoke_0:Emit(30);
                v355:Destroy();
                return;
            elseif v201 == "Caked" then
                local v377 = lcm(v200, nil);
                local l_HumanoidRootPart_6 = v377.HumanoidRootPart;
                pcall(function() --[[ Line: 925 ]]
                    -- upvalues: v377 (copy)
                    for _, v380 in next, v377:GetDescendants() do
                        if v380:IsA("BasePart") then
                            v380.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local v381 = v377.Humanoid.RigType == Enum.HumanoidRigType.R15;
                local v382 = v381 and v377.Humanoid.HipHeight + v377.Humanoid.BodyHeightScale.Value or 3;
                l_HumanoidRootPart_6.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                local v383 = l_HumanoidRootPart_6.CFrame.Position - Vector3.new(0, v382, 0);
                local l_LookVector_0 = l_HumanoidRootPart_6.CFrame.LookVector;
                local v385 = deathpack.big_cake:Clone();
                v385.Down.TimePosition = 0.6;
                v385.Down.Playing = true;
                v385.CFrame = l_HumanoidRootPart_6.CFrame * CFrame.new(0, 50, 0);
                task.spawn(function() --[[ Line: 942 ]]
                    -- upvalues: v385 (copy), l_HumanoidRootPart_6 (copy), v382 (copy)
                    local v386 = ts:Create(v385, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                        CFrame = l_HumanoidRootPart_6.CFrame - Vector3.new(0, v382 * 0.95, 0) + Vector3.new(0, v385.Size.Y / 2, 0)
                    });
                    v386:Play();
                    v386.Completed:Wait();
                    v385.Down:Stop();
                    v385.Attachment.PE:Emit(1);
                    v385.Attachment.ParticleEmitter:Emit(40);
                    local l_Anvil_0 = v385.Anvil;
                    l_Anvil_0.PlaybackSpeed = l_Anvil_0.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                    v385.Anvil.TimePosition = 0.4;
                    v385.Anvil:Play();
                    l_Anvil_0 = v385.Impact;
                    l_Anvil_0.PlaybackSpeed = l_Anvil_0.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                    v385.Impact:Play();
                end);
                v385.Parent = workspace.Stuff;
                debris:AddItem(v385, respawnTime + 0.5);
                v377.Parent = workspace.Ragdolls;
                for _, v389 in next, v202.bodyparts do
                    if v389.Name == "capem" then
                        for _, v391 in pairs(v389.Cape:GetChildren()) do
                            if v391:IsA("Decal") then
                                v391:Destroy();
                            end;
                        end;
                        v389.Cape.Transparency = 1;
                    elseif v389:IsA("BasePart") then
                        for _, v393 in pairs(v389:GetChildren()) do
                            if v393:IsA("Decal") then
                                v393:Destroy();
                            end;
                        end;
                        v389.Transparency = 1;
                    elseif (v389:IsA("Accoutrement") or v389:IsA("Tool")) and v389:FindFirstChild("Handle") then
                        v389.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v377, respawnTime * 2);
                task.wait(0.2);
                if v381 then
                    local v394 = v3n(1, 1, 1);
                    local v395 = v3n(2, 0.05, 2);
                    local v396 = 0;
                    local v397 = 0;
                    while v396 < 1 do
                        v396 = min(1, v396 + v397 / 0.05);
                        local v398 = v394:Lerp(v395, v396);
                        scaleR15(v377, v398);
                        v377.HumanoidRootPart.CFrame = cfn(v383, v383 + l_LookVector_0) + v3n(0, v382 * v398.Y, 0);
                        v397 = step:Wait();
                    end;
                else
                    local v399 = v3n(1, 1, 1);
                    local v400 = v3n(2, 0.05, 2);
                    local v401 = 0;
                    local v402 = 0;
                    while v401 < 1 do
                        v401 = min(1, v401 + v402 / 0.05);
                        local v403 = v399:Lerp(v400, v401);
                        scaleR6(v377, v403);
                        v377.HumanoidRootPart.CFrame = cfn(v383, v383 + l_LookVector_0) + v3n(0, 3 * v403.Y, 0);
                        v402 = step:Wait();
                    end;
                end;
                v377.Head.face:Destroy();
                v377.Head.Transparency = 1;
                return;
            elseif v201 == "Flatten" then
                local v404 = lcm(v200, nil);
                local l_HumanoidRootPart_7 = v404.HumanoidRootPart;
                pcall(function() --[[ Line: 1019 ]]
                    -- upvalues: v404 (copy)
                    for _, v407 in next, v404:GetDescendants() do
                        if v407:IsA("BasePart") then
                            v407.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local v408 = v404.Humanoid.RigType == Enum.HumanoidRigType.R15;
                local v409 = v408 and v404.Humanoid.HipHeight + v404.Humanoid.BodyHeightScale.Value or 3;
                l_HumanoidRootPart_7.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                local v410 = l_HumanoidRootPart_7.CFrame.Position - Vector3.new(0, v409, 0);
                local l_LookVector_1 = l_HumanoidRootPart_7.CFrame.LookVector;
                local v412 = deathpack.anvil:Clone();
                v412.Down.TimePosition = 0.6;
                v412.Down.Playing = true;
                v412.CFrame = l_HumanoidRootPart_7.CFrame * CFrame.new(0, 50, 0);
                task.spawn(function() --[[ Line: 1036 ]]
                    -- upvalues: v412 (copy), l_HumanoidRootPart_7 (copy), v409 (copy)
                    local v413 = ts:Create(v412, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                        CFrame = l_HumanoidRootPart_7.CFrame - Vector3.new(0, v409 * 0.95, 0) + Vector3.new(0, v412.Size.Y / 2, 0)
                    });
                    v413:Play();
                    v413.Completed:Wait();
                    v412.Down:Stop();
                    v412.Attachment.PE:Emit(1);
                    v412.Attachment.ParticleEmitter:Emit(40);
                    local l_Anvil_1 = v412.Anvil;
                    l_Anvil_1.PlaybackSpeed = l_Anvil_1.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                    v412.Anvil:Play();
                    l_Anvil_1 = v412.Impact;
                    l_Anvil_1.PlaybackSpeed = l_Anvil_1.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                    v412.Impact:Play();
                end);
                v412.Parent = workspace.Stuff;
                debris:AddItem(v412, respawnTime + 0.5);
                v404.Parent = workspace.Ragdolls;
                for _, v416 in next, v202.bodyparts do
                    if v416.Name == "capem" then
                        for _, v418 in pairs(v416.Cape:GetChildren()) do
                            if v418:IsA("Decal") then
                                v418:Destroy();
                            end;
                        end;
                        v416.Cape.Transparency = 1;
                    elseif v416:IsA("BasePart") then
                        for _, v420 in pairs(v416:GetChildren()) do
                            if v420:IsA("Decal") then
                                v420:Destroy();
                            end;
                        end;
                        v416.Transparency = 1;
                    elseif (v416:IsA("Accoutrement") or v416:IsA("Tool")) and v416:FindFirstChild("Handle") then
                        v416.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v404, respawnTime * 2);
                task.wait(0.2);
                if v408 then
                    local v421 = v3n(1, 1, 1);
                    local v422 = v3n(2, 0.05, 2);
                    local v423 = 0;
                    local v424 = 0;
                    while v423 < 1 do
                        v423 = min(1, v423 + v424 / 0.05);
                        local v425 = v421:Lerp(v422, v423);
                        scaleR15(v404, v425);
                        v404.HumanoidRootPart.CFrame = cfn(v410, v410 + l_LookVector_1) + v3n(0, v409 * v425.Y, 0);
                        v424 = step:Wait();
                    end;
                else
                    local v426 = v3n(1, 1, 1);
                    local v427 = v3n(2, 0.05, 2);
                    local v428 = 0;
                    local v429 = 0;
                    while v428 < 1 do
                        v428 = min(1, v428 + v429 / 0.05);
                        local v430 = v426:Lerp(v427, v428);
                        scaleR6(v404, v430);
                        v404.HumanoidRootPart.CFrame = cfn(v410, v410 + l_LookVector_1) + v3n(0, 3 * v430.Y, 0);
                        v429 = step:Wait();
                    end;
                end;
                v404.Head.face:Destroy();
                v404.Head.Transparency = 1;
                return;
            elseif v201 == "Big Bunny" then
                local v431 = lcm(v200, nil);
                local l_HumanoidRootPart_8 = v431.HumanoidRootPart;
                pcall(function() --[[ Line: 1112 ]]
                    -- upvalues: v431 (copy)
                    for _, v434 in next, v431:GetDescendants() do
                        if v434:IsA("BasePart") then
                            v434.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local v435 = v431.Humanoid.RigType == Enum.HumanoidRigType.R15;
                local v436 = v435 and v431.Humanoid.HipHeight + v431.Humanoid.BodyHeightScale.Value or 3;
                l_HumanoidRootPart_8.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                local v437 = l_HumanoidRootPart_8.CFrame.Position - Vector3.new(0, v436, 0);
                local l_LookVector_2 = l_HumanoidRootPart_8.CFrame.LookVector;
                local v439 = deathpack.BigBun:Clone();
                local l_Anims_0 = v439.Anims;
                local l_Hare_0 = v439.Hare;
                local l_tip_0 = l_Hare_0.tip;
                local l_Animator_0 = v439.NPC.Animator;
                local l_bunJump_0 = l_Hare_0.bunJump;
                l_bunJump_0.PlaybackSpeed = l_bunJump_0.PlaybackSpeed + (math.random() - 0.5) * 0.2;
                l_bunJump_0.Playing = true;
                local l_bunLand_0 = l_Hare_0.bunLand;
                l_bunLand_0.PlaybackSpeed = l_bunLand_0.PlaybackSpeed + (math.random() - 0.5) * 0.2;
                local v446 = CFrame.Angles(0, math.rad((math.random(1, 360))), 0);
                local l_LookVector_3 = v446.LookVector;
                l_Hare_0.CFrame = CFrame.new(l_HumanoidRootPart_8.Position, l_HumanoidRootPart_8.Position + l_LookVector_3) * v446 * CFrame.new(0, 50, 12);
                v439.Parent = workspace.Stuff;
                local v448 = l_Animator_0:LoadAnimation(l_Anims_0.idle);
                local v449 = l_Animator_0:LoadAnimation(l_Anims_0.jump);
                task.spawn(function() --[[ Line: 1141 ]]
                    -- upvalues: l_Hare_0 (copy), l_HumanoidRootPart_8 (copy), l_LookVector_3 (copy), v446 (copy), v436 (copy), l_bunLand_0 (copy), l_tip_0 (copy), v449 (copy), l_bunJump_0 (copy), v439 (copy)
                    local v450 = ts:Create(l_Hare_0, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                        CFrame = CFrame.new(l_HumanoidRootPart_8.Position, l_HumanoidRootPart_8.Position + l_LookVector_3) * v446 - Vector3.new(0, v436 * 0.95, 0) + Vector3.new(0, l_Hare_0.Size.Y / 2, 0)
                    });
                    v450:Play();
                    v450.Completed:Wait();
                    l_bunLand_0:Play();
                    l_tip_0.Steam:Emit(30);
                    l_tip_0.Boom2:Emit(2);
                    v449:Stop();
                    task.wait(0.6);
                    v449:Play();
                    local l_l_bunJump_0_0 = l_bunJump_0;
                    l_l_bunJump_0_0.PlaybackSpeed = l_l_bunJump_0_0.PlaybackSpeed + (math.random() - 0.5) * 0.2;
                    l_bunJump_0:Play();
                    l_l_bunJump_0_0 = ts:Create(l_Hare_0, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                        CFrame = CFrame.new(l_HumanoidRootPart_8.Position, l_HumanoidRootPart_8.Position + l_LookVector_3) * v446 * CFrame.new(0, 50, -12)
                    });
                    l_l_bunJump_0_0:Play();
                    l_l_bunJump_0_0.Completed:Wait();
                    v439:Destroy();
                end);
                v449:Play(0);
                v448:Play(0);
                debris:AddItem(v439, respawnTime + 0.5);
                v431.Parent = workspace.Ragdolls;
                for _, v453 in next, v202.bodyparts do
                    if v453.Name == "capem" then
                        for _, v455 in pairs(v453.Cape:GetChildren()) do
                            if v455:IsA("Decal") then
                                v455:Destroy();
                            end;
                        end;
                        v453.Cape.Transparency = 1;
                    elseif v453:IsA("BasePart") then
                        for _, v457 in pairs(v453:GetChildren()) do
                            if v457:IsA("Decal") then
                                v457:Destroy();
                            end;
                        end;
                        v453.Transparency = 1;
                    elseif (v453:IsA("Accoutrement") or v453:IsA("Tool")) and v453:FindFirstChild("Handle") then
                        v453.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v431, respawnTime * 2);
                task.wait(0.225);
                if v435 then
                    local v458 = v3n(1, 1, 1);
                    local v459 = v3n(2, 0.05, 2);
                    local v460 = 0;
                    local v461 = 0;
                    while v460 < 1 do
                        v460 = min(1, v460 + v461 / 0.05);
                        local v462 = v458:Lerp(v459, v460);
                        scaleR15(v431, v462);
                        v431.HumanoidRootPart.CFrame = cfn(v437, v437 + l_LookVector_2) + v3n(0, v436 * v462.Y, 0);
                        v461 = step:Wait();
                    end;
                else
                    local v463 = v3n(1, 1, 1);
                    local v464 = v3n(2, 0.05, 2);
                    local v465 = 0;
                    local v466 = 0;
                    while v465 < 1 do
                        v465 = min(1, v465 + v466 / 0.05);
                        local v467 = v463:Lerp(v464, v465);
                        scaleR6(v431, v467);
                        v431.HumanoidRootPart.CFrame = cfn(v437, v437 + l_LookVector_2) + v3n(0, 3 * v467.Y, 0);
                        v466 = step:Wait();
                    end;
                end;
                v431.Head.face:Destroy();
                v431.Head.Transparency = 1;
                return;
            elseif v201 == "Gravestone" then
                local v468 = lcm(v200, nil);
                local l_HumanoidRootPart_9 = v468.HumanoidRootPart;
                pcall(function() --[[ Line: 1224 ]]
                    -- upvalues: v468 (copy)
                    for _, v471 in next, v468:GetDescendants() do
                        if v471:IsA("BasePart") then
                            v471.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local _ = v468.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_9.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v468.Humanoid);
                l_HumanoidRootPart_9.Anchored = false;
                task.spawn(function() --[[ Line: 1235 ]]
                    -- upvalues: l_HumanoidRootPart_9 (copy)
                    for _ = 1, 5 do
                        l_HumanoidRootPart_9.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                        task.wait(0.016666666666666666);
                    end;
                end);
                v468.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 1242 ]]

                end);
                for _, v477 in next, v202.bodyparts do
                    if v477.Name == "capem" then
                        for _, v479 in pairs(v477.Cape:GetChildren()) do
                            if v479:IsA("Decal") then
                                v479:Destroy();
                            end;
                        end;
                        v477.Cape.Transparency = 1;
                    elseif v477:IsA("BasePart") then
                        for _, v481 in pairs(v477:GetChildren()) do
                            if v481:IsA("Decal") then
                                v481:Destroy();
                            end;
                        end;
                        v477.Transparency = 1;
                    elseif (v477:IsA("Accoutrement") or v477:IsA("Tool")) and v477:FindFirstChild("Handle") then
                        v477.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v468, respawnTime * 2);
                local v482 = {
                    Color3.fromRGB(91, 93, 105), 
                    Color3.fromRGB(105, 91, 91), 
                    Color3.fromRGB(105, 102, 89), 
                    Color3.fromRGB(105, 105, 105), 
                    Color3.fromRGB(132, 148, 140)
                };
                local v483 = deathpack.Grave:Clone();
                v483.NamePart.SurfaceGui.TextLabel.Text = v200.DisplayName;
                v483.PrimaryPart.Color = v482[random(1, #v482)];
                local v484 = {};
                for _, v486 in next, v483:GetChildren() do
                    if v486 ~= v483.PrimaryPart then
                        v484[v486] = v483.PrimaryPart.CFrame:ToObjectSpace(v486.CFrame);
                    end;
                end;
                local v487 = RaycastParams.new();
                v487.FilterType = Enum.RaycastFilterType.Include;
                v487.FilterDescendantsInstances = {
                    workspace.Lobby.other, 
                    workspace.Lobby.invisinround, 
                    workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value)
                };
                local v488 = nil;
                local v489 = workspace:Raycast(l_HumanoidRootPart_0.Position + v3n(0, 100, 0), v3n(0, -2048, 0), v487);
                v488 = if v489 then v489.Position + v3n(0, 2.25, 0) else l_HumanoidRootPart_0.Position - v3n(0, 1.5, 0);
                local v490 = cfn(v488 + v3n(0, 100, 0)) * cfa(rad(random(-5, 5)), rad(random(1, 360)), rad(random(-0, 10)));
                local v491 = cfn(v488) * cfa(rad(random(-5, 5)), rad(random(1, 360)), rad(random(-0, 10)));
                v483.PrimaryPart.CFrame = v490;
                v483.Parent = workspace.Stuff;
                debris:AddItem(v483, 4);
                v483.PrimaryPart.Down.PlaybackSpeed = 1.2 + (random() - 0.5) * 0.1;
                v483.PrimaryPart.Down.TimePosition = 0.5;
                v483.PrimaryPart.Down:Play();
                local v492 = 0;
                local v493 = 0;
                while v492 < 1 do
                    v492 = min(1, v492 + v493 / 0.3);
                    v483.PrimaryPart.CFrame = v490:lerp(v491, v492);
                    for v494, v495 in next, v484 do
                        v494.CFrame = v483.PrimaryPart.CFrame * v495;
                    end;
                    v493 = step:Wait();
                end;
                v483.PrimaryPart.Down:Stop();
                if workspace.CurrentCamera.CameraType == Enum.CameraType.Custom and v200 == me then
                    workspace.CurrentCamera.CameraSubject = v483;
                end;
                v483.PrimaryPart.AFX.smoke:Emit(90);
                v483.PrimaryPart.FX.PlaybackSpeed = 1 + (random() - 0.5) * 0.1;
                v483.PrimaryPart.FX:Play();
                v483.PrimaryPart.Impact.PlaybackSpeed = 0.5 + (random() - 0.5) * 0.1;
                v483.PrimaryPart.Impact:Play();
                v483.PrimaryPart.Spooky.PlaybackSpeed = 0.1 + (random() - 0.5) * 0.025;
                v483.PrimaryPart.Spooky:Play();
                for _, v497 in next, v468:GetChildren() do
                    if v497:IsA("BasePart") then
                        v497.CanCollide = false;
                    end;
                end;
                return;
            elseif v201 == "Shark Attack" then
                local v498 = deathpack.Shark:Clone();
                local v499 = false;
                task.delay(0.05, function() --[[ Line: 1338 ]]
                    -- upvalues: v202 (copy), v200 (copy), v498 (copy), v499 (ref)
                    for _, v501 in next, v202.bodyparts do
                        if v501.Name == "capem" then
                            v501.Cape.Anchored = true;
                            v501.Cape.Transparency = 1;
                        elseif v501:IsA("BasePart") then
                            v501.Anchored = true;
                            v501.Transparency = 1;
                            if v501:FindFirstChildOfClass("Decal") then
                                v501:Destroy();
                            end;
                        elseif (v501:IsA("Accoutrement") or v501:IsA("Tool")) and v501:FindFirstChild("Handle") then
                            v501.Handle.Anchored = true;
                            v501.Handle.Transparency = 1;
                        end;
                    end;
                    if workspace.CurrentCamera.CameraType == Enum.CameraType.Custom and v200 == me then
                        workspace.CurrentCamera.CameraSubject = v498;
                        v499 = true;
                    end;
                end);
                local v502 = deathpack.SharkFX:Clone();
                v502.Splash.Playing = true;
                v502.Splash.PlaybackSpeed = 1 + (random() - 0.5) * 0.1;
                v498.Chomp.Playing = true;
                v498.Chomp.PlaybackSpeed = 0.9 + (random() - 0.5) * 0.1;
                v498.Chomp.TimePosition = 0.4;
                v502.CFrame = cfn(l_HumanoidRootPart_0.Position - v3n(0, 3, 0));
                local l_emitter_0 = v502.emitter;
                local l_Drops_0 = v502.Drops;
                local l_Spray_0 = v502.Spray;
                v502.Parent = workspace.Stuff;
                debris:AddItem(v502, 6);
                local v506 = deathpack.SharkFX:Clone();
                local l_emitter_1 = v506.emitter;
                local l_Drops_1 = v506.Drops;
                local l_Spray_1 = v506.Spray;
                v506.Parent = workspace.Stuff;
                debris:AddItem(v506, 6);
                l_emitter_0:Emit(50);
                l_Drops_0:Emit(20);
                l_Spray_0:Emit(12);
                v498.CFrame = cfn(l_HumanoidRootPart_0.Position - v3n(0, 5, 0)) * cfa(rad(180), rad(random(1, 360)), rad(0)) * cfn(0, 0, -3);
                v498.Parent = workspace.Stuff;
                debris:AddItem(v498, 6);
                local v510 = v498.CFrame * cfn(0, 0, 36);
                v506.CFrame = cfn((v498.CFrame * cfn(0, 0, 72)).Position);
                v506.Parent = workspace.Stuff;
                local v511 = RaycastParams.new();
                v511.FilterType = Enum.RaycastFilterType.Include;
                v511.FilterDescendantsInstances = {
                    workspace.Lobby.other, 
                    workspace.Lobby.invisinround, 
                    workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value)
                };
                local v512 = false;
                local v513 = false;
                local _ = 1.2;
                local v515 = 0;
                local v516 = 0;
                while v515 < 1 do
                    v515 = min(1, v515 + v516 / 1.2);
                    local l_Position_4 = v498.Position;
                    v498.CFrame = v510 * cfa(rad(-225 * (v515 - 0.025)), 0, 0) * cfn(0, 0, -36) * cfa(-0.4, 0, 0);
                    if v200 == me and v499 and v515 > 0.3 and not v513 then
                        local v518 = v498.Position - l_Position_4;
                        if workspace:Raycast(l_Position_4, v518.Unit * (v518.Magnitude * 2), v511) then
                            v513 = true;
                            local v519 = deathpack.SharkFX:Clone();
                            v519.CFrame = v498.CFrame;
                            v519.Parent = workspace.Stuff;
                            debris:AddItem(v519, 2);
                            workspace.CurrentCamera.CameraSubject = v519;
                        end;
                    end;
                    if v515 > 0.82 and not v512 then
                        v512 = true;
                        l_emitter_1:Emit(50);
                        l_Drops_1:Emit(20);
                        l_Spray_1:Emit(12);
                    end;
                    v516 = step:Wait();
                end;
                v498:Destroy();
                return;
            elseif v201 == "Skeletonize" then
                if game.Players.LocalPlayer:FindFirstChild("Misc") and game.Players.LocalPlayer.Misc.gearmute.Value == false then
                    l_HumanoidRootPart_0.Died.Volume = 0;
                end;
                for _, v521 in next, v202.bodyparts do
                    if v521.Name == "capem" then
                        local v522 = script.smoke:Clone();
                        v522.Parent = v521.Cape;
                        v522:Emit(7);
                    elseif v521:IsA("BasePart") then
                        local v523 = script.smoke:Clone();
                        v523.Parent = v521;
                        v523:Emit(7);
                    elseif (v521:IsA("Accoutrement") or v521:IsA("Tool")) and v521:FindFirstChild("Handle") then
                        local v524 = script.smoke:Clone();
                        v524.Parent = v521.Handle;
                        v524:Emit(7);
                    end;
                end;
                local v525 = lcm(v200, nil, true);
                local l_HumanoidRootPart_10 = v525.HumanoidRootPart;
                local l_Sound_0 = Instance.new("Sound");
                l_Sound_0.SoundGroup = game.SoundService.Mute;
                l_Sound_0.SoundId = "rbxassetid://15999547685";
                l_Sound_0.RollOffMaxDistance = 500;
                l_Sound_0.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                l_Sound_0.Volume = 0.7;
                l_Sound_0.Playing = true;
                l_Sound_0.Parent = l_HumanoidRootPart_10;
                pcall(function() --[[ Line: 1446 ]]
                    -- upvalues: v525 (copy)
                    for _, v529 in next, v525:GetDescendants() do
                        if v529:IsA("BasePart") then
                            v529.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local _ = v525.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_10.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v525.Humanoid);
                l_HumanoidRootPart_10.Anchored = false;
                task.spawn(function() --[[ Line: 1457 ]]
                    -- upvalues: l_HumanoidRootPart_10 (copy)
                    for _ = 1, 5 do
                        l_HumanoidRootPart_10.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                        task.wait(0.016666666666666666);
                    end;
                end);
                v525.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 1464 ]]

                end);
                for _, v535 in next, v202.bodyparts do
                    if v535.Name == "capem" then
                        for _, v537 in pairs(v535.Cape:GetChildren()) do
                            if v537:IsA("Decal") then
                                v537:Destroy();
                            end;
                        end;
                        v535.Cape.Transparency = 1;
                    elseif v535:IsA("BasePart") then
                        for _, v539 in pairs(v535:GetChildren()) do
                            if v539:IsA("Decal") then
                                v539:Destroy();
                            end;
                        end;
                        v535.Transparency = 1;
                    elseif (v535:IsA("Accoutrement") or v535:IsA("Tool")) and v535:FindFirstChild("Handle") then
                        v535.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v525, respawnTime * 2);
                return;
            elseif v201 == "Comic Thwack" then
                local v540 = lcm(v200, nil);
                local l_HumanoidRootPart_11 = v540.HumanoidRootPart;
                pcall(function() --[[ Line: 1499 ]]
                    -- upvalues: v540 (copy)
                    for _, v543 in next, v540:GetDescendants() do
                        if v543:IsA("BasePart") then
                            v543.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local _ = v540.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_11.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v540.Humanoid);
                l_HumanoidRootPart_11.Anchored = false;
                task.spawn(function() --[[ Line: 1510 ]]
                    -- upvalues: l_HumanoidRootPart_11 (copy)
                    local v545 = v3n(0, random(30, 150), 0);
                    local v546 = random(1, 360);
                    local l_LookVector_4 = cfa(0, v546, 0).LookVector;
                    for _ = 1, 2 do
                        l_HumanoidRootPart_11.Velocity = l_LookVector_4 * 60 + v545;
                        l_HumanoidRootPart_11.RotVelocity = Vector3.new((random() - 0.5) * 150, (random() - 0.5) * 150, (random() - 0.5) * 150);
                        task.wait(0.016666666666666666);
                    end;
                end);
                local v549 = {
                    "rbxassetid://15933837172", 
                    "rbxassetid://15933837076", 
                    "rbxassetid://15933836985"
                };
                task.spawn(function() --[[ Line: 1525 ]]
                    -- upvalues: l_HumanoidRootPart_11 (copy), v549 (copy)
                    local l_Part_0 = Instance.new("Part");
                    l_Part_0.Name = "tek";
                    l_Part_0.Size = v3n();
                    l_Part_0.Anchored = true;
                    l_Part_0.CanCollide = false;
                    l_Part_0.CFrame = l_HumanoidRootPart_11.CFrame;
                    local v551 = deathpack.thwacksounds.Pop:Clone();
                    v551.Parent = l_Part_0;
                    local v552 = deathpack.thwacksounds.Star:Clone();
                    v552.Parent = l_Part_0;
                    local v553 = deathpack.thwacksounds["thwack" .. random(1, 3)]:Clone();
                    v553.PlaybackSpeed = 1 + (random() - 0.5) * 0.1;
                    v553.Playing = true;
                    v553.Parent = l_Part_0;
                    local v554 = deathpack.thwacksounds["sting" .. random(1, 2)]:Clone();
                    v554.PlaybackSpeed = 1 + (random() - 0.5) * 0.1;
                    v554.Parent = l_Part_0;
                    local v555 = deathpack.thwackGui:Clone();
                    local l_ImageLabel_0 = v555.ImageLabel;
                    l_ImageLabel_0.Size = UDim2.fromScale(0, 0);
                    l_ImageLabel_0.Image = v549[random(1, #v549)];
                    l_ImageLabel_0.Rotation = (random() - 0.5) * 30;
                    ts:Create(l_ImageLabel_0, TweenInfo.new(0.15), {
                        Size = UDim2.fromScale(1, 1)
                    }):Play();
                    v555.Parent = l_Part_0;
                    l_Part_0.Parent = workspace.Stuff;
                    v551:Emit(1);
                    v552:Emit(7);
                    debris:AddItem(l_Part_0, 2);
                    task.delay(0.075, function() --[[ Line: 1554 ]]
                        -- upvalues: v554 (copy)
                        v554:Play();
                    end);
                    task.wait(1.2);
                    ts:Create(l_ImageLabel_0, TweenInfo.new(0.15), {
                        Size = UDim2.fromScale(0, 0)
                    }):Play();
                end);
                v540.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 1561 ]]

                end);
                for _, v560 in next, v202.bodyparts do
                    if v560.Name == "capem" then
                        for _, v562 in pairs(v560.Cape:GetChildren()) do
                            if v562:IsA("Decal") then
                                v562:Destroy();
                            end;
                        end;
                        v560.Cape.Transparency = 1;
                    elseif v560:IsA("BasePart") then
                        for _, v564 in pairs(v560:GetChildren()) do
                            if v564:IsA("Decal") then
                                v564:Destroy();
                            end;
                        end;
                        v560.Transparency = 1;
                    elseif (v560:IsA("Accoutrement") or v560:IsA("Tool")) and v560:FindFirstChild("Handle") then
                        v560.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v540, respawnTime * 2);
                return;
            elseif v201 == "Pop" then
                for _, v566 in pairs(v205:GetDescendants()) do
                    if v566:IsA("BillboardGui") then
                        v566.Enabled = false;
                    end;
                end;
                return;
            elseif v201 == "Drop Robux" then
                for _, v568 in pairs(v205:GetDescendants()) do
                    if v568:IsA("BillboardGui") then
                        v568.Enabled = false;
                    end;
                end;
                for _ = 1, 5 do
                    local v570 = deathpack.RobuxIcon:Clone();
                    v570.Anchored = false;
                    v570.Massless = true;
                    v570.CFrame = l_HumanoidRootPart_0.CFrame * CFrame.new(math.random() * 3 - 1.5, math.random() * 1 - 0.5, math.random() * 3 - 1.5) * CFrame.Angles(math.random(), math.random(), math.random());
                    v570.Velocity = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 2;
                    v570.RotVelocity = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 3;
                    v570.Parent = v205;
                    pcall(function() --[[ Line: 1612 ]]
                        -- upvalues: v570 (copy)
                        v570.CollisionGroup = "p1";
                    end);
                end;
                return;
            elseif v201 == "Drop Stars" then
                for _, v572 in pairs(v205:GetDescendants()) do
                    if v572:IsA("BillboardGui") then
                        v572.Enabled = false;
                    end;
                end;
                for _ = 1, 5 do
                    local v574 = deathpack.Star:Clone();
                    v574.Anchored = false;
                    v574.Massless = true;
                    v574.CFrame = l_HumanoidRootPart_0.CFrame * CFrame.new(math.random() * 3 - 1.5, math.random() * 1 - 0.5, math.random() * 3 - 1.5) * CFrame.Angles(math.random(), math.random(), math.random());
                    v574.Velocity = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 2;
                    v574.RotVelocity = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 3;
                    v574.Parent = v205;
                    pcall(function() --[[ Line: 1630 ]]
                        -- upvalues: v574 (copy)
                        v574.CollisionGroup = "p1";
                    end);
                end;
                return;
            elseif v201 == "Drop Coins" then
                for _, v576 in pairs(v205:GetDescendants()) do
                    if v576:IsA("BillboardGui") then
                        v576.Enabled = false;
                    end;
                end;
                for _ = 1, 5 do
                    local v578 = deathpack.DropCoin:Clone();
                    v578.Anchored = false;
                    v578.Massless = true;
                    v578.CFrame = l_HumanoidRootPart_0.CFrame * CFrame.new(math.random() * 3 - 1.5, math.random() * 1 - 0.5, math.random() * 3 - 1.5) * CFrame.Angles(math.random(), math.random(), math.random());
                    v578.Velocity = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 2;
                    v578.RotVelocity = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 3;
                    v578.Parent = v205;
                    pcall(function() --[[ Line: 1648 ]]
                        -- upvalues: v578 (copy)
                        v578.CollisionGroup = "p1";
                    end);
                end;
                return;
            elseif v201 == "Drop Tokens" then
                for _, v580 in pairs(v205:GetDescendants()) do
                    if v580:IsA("BillboardGui") then
                        v580.Enabled = false;
                    end;
                end;
                for _ = 1, 5 do
                    local v582 = deathpack.DropToken:Clone();
                    v582.Anchored = false;
                    v582.Massless = true;
                    v582.CFrame = l_HumanoidRootPart_0.CFrame * CFrame.new(math.random() * 3 - 1.5, math.random() * 1 - 0.5, math.random() * 3 - 1.5) * CFrame.Angles(math.random(), math.random(), math.random());
                    v582.Velocity = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 2;
                    v582.RotVelocity = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 3;
                    v582.Parent = v205;
                    pcall(function() --[[ Line: 1666 ]]
                        -- upvalues: v582 (copy)
                        v582.CollisionGroup = "p1";
                    end);
                end;
                return;
            elseif v201 == "Shatter" then
                for _, v584 in pairs(v205:GetDescendants()) do
                    if v584:IsA("BasePart") then
                        if v584.Parent == v205 and v584.Name ~= "HumanoidRootPart" and v584.Name ~= "CollisionPart" then
                            local v585 = Vector3.new();
                            if v205:FindFirstChild("HumanoidRootPart") then
                                v585 = v205.HumanoidRootPart.Velocity;
                            end;
                            local v586 = nil;
                            local v587 = nil;
                            local v588 = nil;
                            local v589 = nil;
                            if v584.Size.X <= v584.Size.Y and v584.Size.X <= v584.Size.Z then
                                v586 = "X";
                                v589 = v584.Size.X;
                                v587 = v584.Size.Y;
                                v588 = v584.Size.Z;
                            elseif v584.Size.Y <= v584.Size.X and v584.Size.Y <= v584.Size.Z then
                                v586 = "Y";
                                v589 = v584.Size.Y;
                                v587 = v584.Size.Z;
                                v588 = v584.Size.X;
                            else
                                v586 = "Z";
                                v589 = v584.Size.Z;
                                v587 = v584.Size.Y;
                                v588 = v584.Size.X;
                            end;
                            local v590 = {};
                            for _ = 1, 8 do
                                local l_WedgePart_0 = Instance.new("WedgePart");
                                l_WedgePart_0.Name = "brokenglass";
                                l_WedgePart_0.Anchored = false;
                                l_WedgePart_0.CanCollide = true;
                                l_WedgePart_0.CollisionGroup = "p1";
                                l_WedgePart_0.Color = Color3.fromRGB(198, 245, 255);
                                l_WedgePart_0.Material = Enum.Material.Glass;
                                l_WedgePart_0.Transparency = 0.4;
                                l_WedgePart_0.Reflectance = 0;
                                l_WedgePart_0.TopSurface = Enum.SurfaceType.Smooth;
                                l_WedgePart_0.BottomSurface = Enum.SurfaceType.Smooth;
                                l_WedgePart_0.FrontSurface = Enum.SurfaceType.Smooth;
                                l_WedgePart_0.BackSurface = Enum.SurfaceType.Smooth;
                                l_WedgePart_0.LeftSurface = Enum.SurfaceType.Smooth;
                                l_WedgePart_0.RightSurface = Enum.SurfaceType.Smooth;
                                if v586 == "X" then
                                    l_WedgePart_0.Size = Vector3.new(v584.Size.X, v584.Size.Y / 2, v584.Size.Z / 2);
                                elseif v586 == "Y" then
                                    l_WedgePart_0.Size = Vector3.new(v584.Size.Y, v584.Size.X / 2, v584.Size.Z / 2);
                                elseif v586 == "Z" then
                                    l_WedgePart_0.Size = Vector3.new(v584.Size.Z, v584.Size.Y / 2, v584.Size.X / 2);
                                end;
                                v590[#v590 + 1] = l_WedgePart_0;
                            end;
                            v590[1].CFrame = v584.CFrame * CFrame.new(-v584.Size.X / 4, -v584.Size.Y / 4, 0) * CFrame.Angles(0, 1.5707963267948966, 0);
                            v590[2].CFrame = v584.CFrame * CFrame.new(-v584.Size.X / 4, -v584.Size.Y / 4, 0) * CFrame.Angles(0, 1.5707963267948966, 0) * CFrame.Angles(3.141592653589793, 0, 0);
                            v590[3].CFrame = v584.CFrame * CFrame.new(v584.Size.X / 4, -v584.Size.Y / 4, 0) * CFrame.Angles(0, 1.5707963267948966, 0);
                            v590[4].CFrame = v584.CFrame * CFrame.new(v584.Size.X / 4, -v584.Size.Y / 4, 0) * CFrame.Angles(0, 1.5707963267948966, 0) * CFrame.Angles(3.141592653589793, 0, 0);
                            v590[5].CFrame = v584.CFrame * CFrame.new(-v584.Size.X / 4, v584.Size.Y / 4, 0) * CFrame.Angles(0, 1.5707963267948966, 0);
                            v590[6].CFrame = v584.CFrame * CFrame.new(-v584.Size.X / 4, v584.Size.Y / 4, 0) * CFrame.Angles(0, 1.5707963267948966, 0) * CFrame.Angles(3.141592653589793, 0, 0);
                            v590[7].CFrame = v584.CFrame * CFrame.new(v584.Size.X / 4, v584.Size.Y / 4, 0) * CFrame.Angles(0, 1.5707963267948966, 0);
                            v590[8].CFrame = v584.CFrame * CFrame.new(v584.Size.X / 4, v584.Size.Y / 4, 0) * CFrame.Angles(0, 1.5707963267948966, 0) * CFrame.Angles(3.141592653589793, 0, 0);
                            for _, v594 in pairs(v590) do
                                v594.Velocity = Vector3.new(-15 + math.random() * 30, -15 + math.random() * 30, -15 + math.random() * 30);
                                v594.RotVelocity = Vector3.new(-5 + math.random() * 10, -5 + math.random() * 10, -5 + math.random() * 10);
                                if v585 then
                                    v594.Velocity = v594.Velocity + v585;
                                end;
                                v594.Parent = v205;
                            end;
                        else
                            v584.Transparency = 1;
                        end;
                    elseif v584:IsA("BillboardGui") then
                        v584.Enabled = false;
                    end;
                end;
                return;
            elseif v201 == "Zero Gravity Ragdoll" then
                local v595 = lcm(v200, nil);
                local l_HumanoidRootPart_12 = v595.HumanoidRootPart;
                pcall(function() --[[ Line: 1754 ]]
                    -- upvalues: v595 (copy)
                    for _, v598 in next, v595:GetDescendants() do
                        if v598:IsA("BasePart") then
                            v598.CollisionGroup = "p1";
                            if v598.Name == "Handle" then
                                v598.Massless = true;
                            end;
                        end;
                    end;
                end);
                local _ = v595.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_12.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v595.Humanoid);
                l_HumanoidRootPart_12.Anchored = false;
                task.spawn(function() --[[ Line: 1768 ]]
                    for _ = 1, 5 do
                        task.wait(0.016666666666666666);
                    end;
                end);
                v595.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 1775 ]]

                end);
                for _, v604 in next, v202.bodyparts do
                    if v604.Name == "capem" then
                        for _, v606 in pairs(v604.Cape:GetChildren()) do
                            if v606:IsA("Decal") then
                                v606:Destroy();
                            end;
                        end;
                        v604.Cape.Transparency = 1;
                    elseif v604:IsA("BasePart") then
                        for _, v608 in pairs(v604:GetChildren()) do
                            if v608:IsA("Decal") then
                                v608:Destroy();
                            end;
                        end;
                        v604.Transparency = 1;
                    elseif (v604:IsA("Accoutrement") or v604:IsA("Tool")) and v604:FindFirstChild("Handle") then
                        v604.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v595, respawnTime * 2);
                task.delay(0, function() --[[ Line: 1806 ]]
                    -- upvalues: v595 (copy), v202 (copy)
                    for _, v610 in next, v595:GetChildren() do
                        if v610:IsA("BasePart") then
                            local l_BodyForce_0 = Instance.new("BodyForce");
                            l_BodyForce_0.Force = v3n(0, v610:GetMass() * workspace.Gravity * 1, 0);
                            l_BodyForce_0.Parent = v610;
                            task.spawn(function() --[[ Line: 1812 ]]
                                -- upvalues: v610 (copy), v202 (ref)
                                for _ = 1, 5 do
                                    v610.RotVelocity = v3n((math.random() - 0.5) * 75, (math.random() - 0.5) * 75, (math.random() - 0.5) * 75);
                                    v610.Velocity = v202.force;
                                    task.wait(0);
                                end;
                            end);
                        end;
                    end;
                end);
                return;
            elseif v201 == "Jellied" then
                local v613 = {
                    BrickColor.new("Alder"), 
                    BrickColor.new("Medium red"), 
                    BrickColor.new("Medium blue"), 
                    BrickColor.new("Medium green"), 
                    BrickColor.new("Medium orange")
                };
                local v614 = cfn((v203 or l_HumanoidRootPart_0.CFrame).Position);
                local v615 = v614 + v3n(0, 120, 0);
                local v616 = v3n(10, 11.015, 10);
                local v617 = v3n(11.015, 7.229, 11.015);
                local v618 = v3n(15, 5, 15);
                local v619 = deathpack.jelly:Clone();
                v619.Name = "drop";
                v619.Size = v616;
                v619.BrickColor = v613[random(1, #v613)];
                v619.CFrame = v615;
                local v620 = deathpack.Splat:Clone();
                v620.PlaybackSpeed = v620.PlaybackSpeed + (random() - 0.5) * 0.1;
                v620.Parent = v619;
                local v621 = deathpack.bubbleImpact:Clone();
                v621.PlaybackSpeed = v621.PlaybackSpeed + (random() - 0.5) * 0.1;
                v621.Parent = v619;
                local v622 = deathpack.bubbleFX:Clone();
                v622.PlaybackSpeed = v622.PlaybackSpeed + (random() - 0.5) * 0.1;
                v622.Parent = v619;
                local v623 = deathpack.bubbleBloops:Clone();
                v623.PlaybackSpeed = v623.PlaybackSpeed + (random() - 0.5) * 0.1;
                v623.Parent = v619;
                v623.Playing = true;
                local v624 = Instance.new("Attachment", v619);
                v619.Parent = workspace.Stuff;
                local v625 = lcm(v200, nil);
                local l_HumanoidRootPart_13 = v625.HumanoidRootPart;
                local l_AlignPosition_0 = Instance.new("AlignPosition");
                l_AlignPosition_0.Attachment0 = l_HumanoidRootPart_13:FindFirstChildOfClass("Attachment");
                l_AlignPosition_0.Attachment1 = v624;
                l_AlignPosition_0.MaxForce = 5000;
                l_AlignPosition_0.Responsiveness = 200;
                l_AlignPosition_0.Parent = l_HumanoidRootPart_13;
                local _ = v625.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_13.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                pcall(function() --[[ Line: 1867 ]]
                    -- upvalues: v625 (copy)
                    for _, v630 in next, v625:GetDescendants() do
                        if v630:IsA("BasePart") then
                            v630.CollisionGroup = "p1";
                            if v630.Name == "Handle" then
                                v630.Massless = true;
                            end;
                        end;
                    end;
                end);
                build(v625.Humanoid);
                task.spawn(function() --[[ Line: 1879 ]]
                    for _ = 1, 5 do
                        task.wait(0.016666666666666666);
                    end;
                end);
                v625.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 1886 ]]

                end);
                for _, v635 in next, v202.bodyparts do
                    if v635.Name == "capem" then
                        for _, v637 in pairs(v635.Cape:GetChildren()) do
                            if v637:IsA("Decal") then
                                v637:Destroy();
                            end;
                        end;
                        v635.Cape.Transparency = 1;
                    elseif v635:IsA("BasePart") then
                        for _, v639 in pairs(v635:GetChildren()) do
                            if v639:IsA("Decal") then
                                v639:Destroy();
                            end;
                        end;
                        v635.Transparency = 1;
                    elseif (v635:IsA("Accoutrement") or v635:IsA("Tool")) and v635:FindFirstChild("Handle") then
                        v635.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v625, respawnTime * 2);
                debris:AddItem(v619, respawnTime * 2);
                ts:Create(v619, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                    CFrame = v614 + v3n(0, 6, 0)
                }):Play();
                task.wait(0.3);
                task.spawn(function() --[[ Line: 1921 ]]
                    -- upvalues: v625 (copy), v202 (copy)
                    for _, v641 in next, v625:GetDescendants() do
                        if v641:IsA("BasePart") then
                            v641.Anchored = false;
                            local l_BodyForce_1 = Instance.new("BodyForce");
                            l_BodyForce_1.Force = v3n(0, v641:GetMass() * workspace.Gravity * 1, 0);
                            l_BodyForce_1.Parent = v641;
                            task.spawn(function() --[[ Line: 1928 ]]
                                -- upvalues: v641 (copy), v202 (ref)
                                for _ = 1, 5 do
                                    v641.RotVelocity = v3n((math.random() - 0.5) * 75, (math.random() - 0.5) * 75, (math.random() - 0.5) * 75);
                                    v641.Velocity = v202.force;
                                    task.wait(0);
                                end;
                            end);
                        end;
                    end;
                end);
                v620:Play();
                v621:Play();
                v622:Play();
                ts:Create(v619, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v614 - v3n(0, 4.5, 0), 
                    Size = v618
                }):Play();
                task.wait(0.2);
                ts:Create(v619, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    CFrame = v614 + v3n(0, 3, 0), 
                    Size = v616:Lerp(v617, 0.5)
                }):Play();
                task.wait(0.2);
                ts:Create(v619, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v614 - v3n(0, 0.75, 0), 
                    Size = v618:Lerp(v617, 0.5)
                }):Play();
                task.wait(0.2);
                ts:Create(v619, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    CFrame = v614, 
                    Size = v617
                }):Play();
                v625.AncestryChanged:Wait();
                v619:Destroy();
                return;
            elseif v201 == "Water Drop" then
                local v644 = cfn((v203 or l_HumanoidRootPart_0.CFrame).Position);
                local v645 = v644 + v3n(0, 120, 0);
                local l_Part_1 = Instance.new("Part");
                l_Part_1.Name = "drop";
                l_Part_1.Material = Enum.Material.Glass;
                l_Part_1.BrickColor = BrickColor.new("Medium blue");
                l_Part_1.Transparency = 0.5;
                l_Part_1.Size = v3n(1, 1, 1);
                l_Part_1.Anchored = true;
                l_Part_1.CanCollide = false;
                l_Part_1.CanTouch = false;
                l_Part_1.CFrame = v645;
                local v647 = deathpack.bubbleSplash:Clone();
                v647.PlaybackSpeed = v647.PlaybackSpeed + (random() - 0.5) * 0.1;
                v647.Parent = l_Part_1;
                local v648 = deathpack.bubbleImpact:Clone();
                v648.PlaybackSpeed = v648.PlaybackSpeed + (random() - 0.5) * 0.1;
                v648.Parent = l_Part_1;
                local v649 = deathpack.bubbleFX:Clone();
                v649.PlaybackSpeed = v649.PlaybackSpeed + (random() - 0.5) * 0.1;
                v649.Parent = l_Part_1;
                local v650 = deathpack.bubbleBloops:Clone();
                v650.PlaybackSpeed = v650.PlaybackSpeed + (random() - 0.5) * 0.1;
                v650.Parent = l_Part_1;
                v650.Playing = true;
                Instance.new("PointLight", l_Part_1).Color = Color3.new(0.7, 0.8, 1);
                local v651 = Instance.new("SpecialMesh", l_Part_1);
                v651.MeshType = Enum.MeshType.Sphere;
                v651.Scale = v3n(6, 24, 6);
                local v652 = Instance.new("Attachment", l_Part_1);
                l_Part_1.Parent = workspace.Stuff;
                local v653 = lcm(v200, nil);
                local l_HumanoidRootPart_14 = v653.HumanoidRootPart;
                local l_AlignPosition_1 = Instance.new("AlignPosition");
                l_AlignPosition_1.Attachment0 = l_HumanoidRootPart_14:FindFirstChildOfClass("Attachment");
                l_AlignPosition_1.Attachment1 = v652;
                l_AlignPosition_1.MaxForce = 5000;
                l_AlignPosition_1.Responsiveness = 200;
                l_AlignPosition_1.Parent = l_HumanoidRootPart_14;
                local _ = v653.Humanoid.RigType == Enum.HumanoidRigType.R6;
                l_HumanoidRootPart_14.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                pcall(function() --[[ Line: 1996 ]]
                    -- upvalues: v653 (copy)
                    for _, v658 in next, v653:GetDescendants() do
                        if v658:IsA("BasePart") then
                            v658.CollisionGroup = "p1";
                            if v658.Name == "Handle" then
                                v658.Massless = true;
                            end;
                        end;
                    end;
                end);
                build(v653.Humanoid);
                task.spawn(function() --[[ Line: 2008 ]]
                    for _ = 1, 5 do
                        task.wait(0.016666666666666666);
                    end;
                end);
                v653.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 2015 ]]

                end);
                for _, v663 in next, v202.bodyparts do
                    if v663.Name == "capem" then
                        for _, v665 in pairs(v663.Cape:GetChildren()) do
                            if v665:IsA("Decal") then
                                v665:Destroy();
                            end;
                        end;
                        v663.Cape.Transparency = 1;
                    elseif v663:IsA("BasePart") then
                        for _, v667 in pairs(v663:GetChildren()) do
                            if v667:IsA("Decal") then
                                v667:Destroy();
                            end;
                        end;
                        v663.Transparency = 1;
                    elseif (v663:IsA("Accoutrement") or v663:IsA("Tool")) and v663:FindFirstChild("Handle") then
                        v663.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v653, respawnTime * 2);
                debris:AddItem(l_Part_1, respawnTime * 2);
                ts:Create(l_Part_1, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                    CFrame = v644 + v3n(0, 6, 0)
                }):Play();
                task.wait(0.3);
                task.spawn(function() --[[ Line: 2050 ]]
                    -- upvalues: v653 (copy), v202 (copy)
                    for _, v669 in next, v653:GetDescendants() do
                        if v669:IsA("BasePart") then
                            v669.Anchored = false;
                            local l_BodyForce_2 = Instance.new("BodyForce");
                            l_BodyForce_2.Force = v3n(0, v669:GetMass() * workspace.Gravity * 1, 0);
                            l_BodyForce_2.Parent = v669;
                            task.spawn(function() --[[ Line: 2057 ]]
                                -- upvalues: v669 (copy), v202 (ref)
                                for _ = 1, 5 do
                                    v669.RotVelocity = v3n((math.random() - 0.5) * 75, (math.random() - 0.5) * 75, (math.random() - 0.5) * 75);
                                    v669.Velocity = v202.force;
                                    task.wait(0);
                                end;
                            end);
                        end;
                    end;
                end);
                v647:Play();
                v648:Play();
                v649:Play();
                ts:Create(l_Part_1, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v644 - v3n(0, 4.5, 0)
                }):Play();
                ts:Create(v651, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = v3n(24, 3, 24)
                }):Play();
                task.wait(0.2);
                ts:Create(l_Part_1, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    CFrame = v644 + v3n(0, 3, 0)
                }):Play();
                ts:Create(v651, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Scale = v3n(9, 18, 9)
                }):Play();
                task.wait(0.2);
                ts:Create(l_Part_1, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v644 - v3n(0, 0.75, 0)
                }):Play();
                ts:Create(v651, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = v3n(14, 10.5, 14)
                }):Play();
                task.wait(0.2);
                ts:Create(l_Part_1, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    CFrame = v644
                }):Play();
                ts:Create(v651, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Scale = v3n(12, 12, 12)
                }):Play();
                v653.AncestryChanged:Wait();
                l_Part_1:Destroy();
                return;
            elseif v201 == "Sleigh of Prey" then
                local v672 = lcm(v200, nil);
                local l_HumanoidRootPart_15 = v672.HumanoidRootPart;
                pcall(function() --[[ Line: 2088 ]]
                    -- upvalues: v672 (copy)
                    for _, v675 in next, v672:GetDescendants() do
                        if v675:IsA("BasePart") then
                            v675.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local v676 = v672.Humanoid.RigType == Enum.HumanoidRigType.R6 and {
                    v672["Left Arm"].LeftGripAttachment, 
                    v672["Right Arm"].RightGripAttachment, 
                    v672["Left Leg"].LeftFootAttachment, 
                    v672["Right Leg"].RightFootAttachment, 
                    v672.Torso.WaistBackAttachment
                } or {
                    v672.LeftHand.LeftGripAttachment, 
                    v672.RightHand.RightGripAttachment, 
                    v672.LeftFoot.LeftAnkleRigAttachment, 
                    v672.RightFoot.RightAnkleRigAttachment, 
                    v672.LowerTorso.WaistBackAttachment
                };
                l_HumanoidRootPart_15.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v672.Humanoid);
                l_HumanoidRootPart_15.Anchored = false;
                task.spawn(function() --[[ Line: 2113 ]]
                    -- upvalues: l_HumanoidRootPart_15 (copy)
                    for _ = 1, 5 do
                        l_HumanoidRootPart_15.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                        task.wait(0.016666666666666666);
                    end;
                end);
                v672.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 2120 ]]

                end);
                for _, v681 in next, v202.bodyparts do
                    if v681.Name == "capem" then
                        for _, v683 in pairs(v681.Cape:GetChildren()) do
                            if v683:IsA("Decal") then
                                v683:Destroy();
                            end;
                        end;
                        v681.Cape.Transparency = 1;
                    elseif v681:IsA("BasePart") then
                        for _, v685 in pairs(v681:GetChildren()) do
                            if v685:IsA("Decal") then
                                v685:Destroy();
                            end;
                        end;
                        v681.Transparency = 1;
                    elseif (v681:IsA("Accoutrement") or v681:IsA("Tool")) and v681:FindFirstChild("Handle") then
                        v681.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v672, respawnTime * 2);
                local v686 = deathpack.Sleigh:Clone();
                local l_PrimaryPart_0 = v686.PrimaryPart;
                local l_RopeConstraint_0 = l_PrimaryPart_0.RopeConstraint;
                local l_SFX_0 = l_PrimaryPart_0.SFX;
                l_SFX_0.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.2;
                l_SFX_0.Playing = true;
                local v690 = random() > 0.5 and 1 or 0;
                local v691 = v690 > 0 and 0 or 1;
                local v692 = random() > 0.5 and 1 or -1;
                local v693 = v202.rootCF.Position + v3n(30 * v690 * v692, 36, 30 * v691 * v692);
                local v694 = v202.rootCF.Position + v3n(0, 36, 0);
                local v695 = v202.rootCF.Position + v3n(-30 * v690 * v692, 24, -30 * v691 * v692) * 6;
                local v696 = CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966);
                local l_Unit_4 = (v694 - v693).Unit;
                local v698 = cfn(v693, v693 + l_Unit_4) * v696;
                local v699 = cfn(v695, v695 + l_Unit_4) * v696;
                l_PrimaryPart_0.CFrame = v698;
                v686.Parent = workspace.Stuff;
                debris:AddItem(v686, 10);
                local v700 = v676[math.random(1, #v676)];
                local v701 = 0;
                local v702 = 0;
                while v702 < 1 do
                    v702 = min(1, v702 + v701 / 0.6);
                    l_PrimaryPart_0.CFrame = v698:Lerp(cfn(v700.WorldPosition + Vector3.new(0, 4, 0, 0), v700.WorldPosition + Vector3.new(0, 4, 0, 0) + l_Unit_4) * v696, v702);
                    v701 = step:Wait();
                end;
                local l_CFrame_0 = l_PrimaryPart_0.CFrame;
                l_RopeConstraint_0.Attachment1 = v700;
                local l_v672_Children_0 = v672:GetChildren();
                runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 2194 ]]
                    -- upvalues: l_v672_Children_0 (copy)
                    for _, v706 in next, l_v672_Children_0 do
                        if v706:IsA("BasePart") then
                            v706.CanCollide = false;
                        end;
                    end;
                end);
                local v707 = nil;
                v707 = v672.AncestryChanged:Connect(function(_, v709) --[[ Line: 2202 ]]
                    -- upvalues: v707 (ref), v204 (copy)
                    if not v709 then
                        v707:Disconnect();
                        runService:UnbindFromRenderStep("phase" .. v204);
                    end;
                end);
                l_PrimaryPart_0.AlignOrientation.CFrame = l_PrimaryPart_0.CFrame;
                l_PrimaryPart_0.AlignOrientation.Enabled = true;
                l_PrimaryPart_0.LinearVelocity.VectorVelocity = (v695 - l_PrimaryPart_0.Position).Unit * 100;
                l_PrimaryPart_0.LinearVelocity.Enabled = true;
                l_PrimaryPart_0.Anchored = false;
                local v710 = 0;
                local v711 = 0;
                while v711 < 1 do
                    v711 = min(1, v711 + v710 / 3.5999999999999996);
                    l_PrimaryPart_0.CFrame = l_CFrame_0:Lerp(v699, v711);
                    v710 = step:Wait();
                end;
                v686:Destroy();
                v672:Destroy();
                return;
            elseif v201 == "Bird of Prey" then
                local v712 = lcm(v200, nil);
                local l_HumanoidRootPart_16 = v712.HumanoidRootPart;
                pcall(function() --[[ Line: 2230 ]]
                    -- upvalues: v712 (copy)
                    for _, v715 in next, v712:GetDescendants() do
                        if v715:IsA("BasePart") then
                            v715.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local v716 = v712.Humanoid.RigType == Enum.HumanoidRigType.R6 and {
                    v712["Left Arm"].LeftGripAttachment, 
                    v712["Right Arm"].RightGripAttachment, 
                    v712["Left Leg"].LeftFootAttachment, 
                    v712["Right Leg"].RightFootAttachment, 
                    v712.Torso.WaistBackAttachment
                } or {
                    v712.LeftHand.LeftGripAttachment, 
                    v712.RightHand.RightGripAttachment, 
                    v712.LeftFoot.LeftAnkleRigAttachment, 
                    v712.RightFoot.RightAnkleRigAttachment, 
                    v712.LowerTorso.WaistBackAttachment
                };
                l_HumanoidRootPart_16.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v712.Humanoid);
                l_HumanoidRootPart_16.Anchored = false;
                task.spawn(function() --[[ Line: 2255 ]]
                    -- upvalues: l_HumanoidRootPart_16 (copy)
                    for _ = 1, 5 do
                        l_HumanoidRootPart_16.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                        task.wait(0.016666666666666666);
                    end;
                end);
                v712.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 2262 ]]

                end);
                for _, v721 in next, v202.bodyparts do
                    if v721.Name == "capem" then
                        for _, v723 in pairs(v721.Cape:GetChildren()) do
                            if v723:IsA("Decal") then
                                v723:Destroy();
                            end;
                        end;
                        v721.Cape.Transparency = 1;
                    elseif v721:IsA("BasePart") then
                        for _, v725 in pairs(v721:GetChildren()) do
                            if v725:IsA("Decal") then
                                v725:Destroy();
                            end;
                        end;
                        v721.Transparency = 1;
                    elseif (v721:IsA("Accoutrement") or v721:IsA("Tool")) and v721:FindFirstChild("Handle") then
                        v721.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v712, respawnTime * 2);
                local v726 = deathpack.Eagle:Clone();
                local l_Grabber_0 = v726.Grabber;
                local l_PrimaryPart_1 = v726.PrimaryPart;
                local l_SFX_1 = l_PrimaryPart_1.SFX;
                l_SFX_1.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.2;
                l_SFX_1.Playing = true;
                local v730 = random() > 0.5 and 1 or 0;
                local v731 = v730 > 0 and 0 or 1;
                local v732 = random() > 0.5 and 1 or -1;
                local v733 = v202.rootCF.Position + v3n(30 * v730 * v732, 36, 30 * v731 * v732);
                local v734 = v202.rootCF.Position + v3n(0, 36, 0);
                local v735 = v202.rootCF.Position + v3n(-30 * v730 * v732, 24, -30 * v731 * v732) * 6;
                local l_Unit_5 = (v734 - v733).Unit;
                local v737 = cfn(v733, v733 + l_Unit_5);
                local v738 = cfn(v735, v735 + l_Unit_5);
                l_PrimaryPart_1.CFrame = v737;
                v726.Parent = workspace.Stuff;
                debris:AddItem(v726, 10);
                local v739 = v716[math.random(1, #v716)];
                local v740 = 0;
                local v741 = 0;
                while v741 < 1 do
                    v741 = min(1, v741 + v740 / 0.6);
                    l_PrimaryPart_1.CFrame = v737:Lerp(cfn(v739.WorldPosition, v739.WorldPosition + l_Unit_5), v741);
                    v740 = step:Wait();
                end;
                local l_CFrame_1 = l_PrimaryPart_1.CFrame;
                l_Grabber_0.Attachment1 = v739;
                local l_C1_0 = v726.LeftWingWeld.C1;
                local l_C1_1 = v726.RightWingWeld.C1;
                v726.LeftWingWeld.C1 = l_C1_0 * cfa(0, 0, 0.8);
                v726.RightWingWeld.C1 = l_C1_1 * cfa(0, 0, -0.8);
                local v745 = l_C1_0 * cfa(0, 0, -0.8);
                local v746 = l_C1_1 * cfa(0, 0, 0.8);
                local v747 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true);
                ts:Create(v726.LeftWingWeld, v747, {
                    C1 = v745
                }):Play();
                ts:Create(v726.RightWingWeld, v747, {
                    C1 = v746
                }):Play();
                local l_v712_Children_0 = v712:GetChildren();
                runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 2343 ]]
                    -- upvalues: l_v712_Children_0 (copy)
                    for _, v750 in next, l_v712_Children_0 do
                        if v750:IsA("BasePart") then
                            v750.CanCollide = false;
                        end;
                    end;
                end);
                local v751 = nil;
                v751 = v712.AncestryChanged:Connect(function(_, v753) --[[ Line: 2351 ]]
                    -- upvalues: v751 (ref), v204 (copy)
                    if not v753 then
                        v751:Disconnect();
                        runService:UnbindFromRenderStep("phase" .. v204);
                    end;
                end);
                l_PrimaryPart_1.AlignOrientation.CFrame = l_PrimaryPart_1.CFrame;
                l_PrimaryPart_1.AlignOrientation.Enabled = true;
                l_PrimaryPart_1.LinearVelocity.VectorVelocity = (v735 - l_PrimaryPart_1.Position).Unit * 100;
                l_PrimaryPart_1.LinearVelocity.Enabled = true;
                l_PrimaryPart_1.Anchored = false;
                local v754 = 0;
                local v755 = 0;
                while v755 < 1 do
                    v755 = min(1, v755 + v754 / 3.5999999999999996);
                    l_PrimaryPart_1.CFrame = l_CFrame_1:Lerp(v738, v755);
                    v754 = step:Wait();
                end;
                v726:Destroy();
                v712:Destroy();
                return;
            elseif v201 == "Halrog of Prey" then
                local v756 = lcm(v200, nil);
                local l_HumanoidRootPart_17 = v756.HumanoidRootPart;
                pcall(function() --[[ Line: 2379 ]]
                    -- upvalues: v756 (copy)
                    for _, v759 in next, v756:GetDescendants() do
                        if v759:IsA("BasePart") then
                            v759.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local v760 = v756.Humanoid.RigType == Enum.HumanoidRigType.R6 and {
                    v756["Left Arm"].LeftGripAttachment, 
                    v756["Right Arm"].RightGripAttachment, 
                    v756["Left Leg"].LeftFootAttachment, 
                    v756["Right Leg"].RightFootAttachment, 
                    v756.Torso.WaistBackAttachment
                } or {
                    v756.LeftHand.LeftGripAttachment, 
                    v756.RightHand.RightGripAttachment, 
                    v756.LeftFoot.LeftAnkleRigAttachment, 
                    v756.RightFoot.RightAnkleRigAttachment, 
                    v756.LowerTorso.WaistBackAttachment
                };
                l_HumanoidRootPart_17.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v756.Humanoid);
                l_HumanoidRootPart_17.Anchored = false;
                task.spawn(function() --[[ Line: 2404 ]]
                    -- upvalues: l_HumanoidRootPart_17 (copy)
                    for _ = 1, 5 do
                        l_HumanoidRootPart_17.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                        task.wait(0.016666666666666666);
                    end;
                end);
                v756.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 2411 ]]

                end);
                for _, v765 in next, v202.bodyparts do
                    if v765.Name == "capem" then
                        for _, v767 in pairs(v765.Cape:GetChildren()) do
                            if v767:IsA("Decal") then
                                v767:Destroy();
                            end;
                        end;
                        v765.Cape.Transparency = 1;
                    elseif v765:IsA("BasePart") then
                        for _, v769 in pairs(v765:GetChildren()) do
                            if v769:IsA("Decal") then
                                v769:Destroy();
                            end;
                        end;
                        v765.Transparency = 1;
                    elseif (v765:IsA("Accoutrement") or v765:IsA("Tool")) and v765:FindFirstChild("Handle") then
                        v765.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v756, respawnTime * 2);
                local v770 = deathpack.Halrog:Clone();
                local l_Grabber_1 = v770.Grabber;
                local l_PrimaryPart_2 = v770.PrimaryPart;
                local l_Jaw_0 = l_PrimaryPart_2.Head.Jaw;
                local l_SFX_2 = l_PrimaryPart_2.SFX;
                l_SFX_2.PlaybackSpeed = 0.9 + (math.random() - 0.5) * 0.1;
                l_SFX_2.Playing = true;
                local v775 = random() > 0.5 and 1 or 0;
                local v776 = v775 > 0 and 0 or 1;
                local v777 = random() > 0.5 and 1 or -1;
                local v778 = v202.rootCF.Position + v3n(30 * v775 * v777, 36, 30 * v776 * v777);
                local v779 = v202.rootCF.Position + v3n(0, 36, 0);
                local v780 = v202.rootCF.Position + v3n(-30 * v775 * v777, 24, -30 * v776 * v777) * 6;
                local l_Unit_6 = (v779 - v778).Unit;
                local v782 = cfn(v778, v778 + l_Unit_6) * CFrame.Angles(-0.8, 0, 0);
                local v783 = cfn(v780, v780 + l_Unit_6) * CFrame.Angles(-0.8, 0, 0);
                l_PrimaryPart_2.CFrame = v782;
                v770.Parent = workspace.Stuff;
                debris:AddItem(v770, 10);
                local l_C0_0 = l_Jaw_0.C0;
                l_Jaw_0.C0 = l_Jaw_0.C0 * CFrame.Angles(-1, 0, 0);
                local v785 = v760[math.random(1, #v760)];
                local v786 = 0;
                local v787 = 0;
                while v787 < 1 do
                    v787 = min(1, v787 + v786 / 0.6);
                    l_PrimaryPart_2.CFrame = v782:Lerp(cfn(v785.WorldPosition, v785.WorldPosition + l_Unit_6) * CFrame.Angles(-0.8, 0, 0), v787);
                    v786 = step:Wait();
                end;
                local l_CFrame_2 = l_PrimaryPart_2.CFrame;
                l_Grabber_1.Attachment1 = v785;
                l_PrimaryPart_2.Bite:Play();
                local l_C1_2 = v770.LeftWingWeld.C1;
                local l_C1_3 = v770.RightWingWeld.C1;
                v770.LeftWingWeld.C1 = l_C1_2 * cfa(0, 0.8, 0);
                v770.RightWingWeld.C1 = l_C1_3 * cfa(0, -0.8, 0);
                local v791 = l_C1_2 * cfa(0, -0.8, 0);
                local v792 = l_C1_3 * cfa(0, 0.8, 0);
                local v793 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true);
                ts:Create(v770.LeftWingWeld, v793, {
                    C1 = v791
                }):Play();
                ts:Create(v770.RightWingWeld, v793, {
                    C1 = v792
                }):Play();
                ts:Create(l_Jaw_0, TweenInfo.new(0.06), {
                    C0 = l_C0_0
                }):Play();
                local l_v756_Children_0 = v756:GetChildren();
                runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 2499 ]]
                    -- upvalues: l_v756_Children_0 (copy)
                    for _, v796 in next, l_v756_Children_0 do
                        if v796:IsA("BasePart") then
                            v796.CanCollide = false;
                        end;
                    end;
                end);
                local v797 = nil;
                v797 = v756.AncestryChanged:Connect(function(_, v799) --[[ Line: 2507 ]]
                    -- upvalues: v797 (ref), v204 (copy)
                    if not v799 then
                        v797:Disconnect();
                        runService:UnbindFromRenderStep("phase" .. v204);
                    end;
                end);
                l_PrimaryPart_2.AlignOrientation.CFrame = l_PrimaryPart_2.CFrame;
                l_PrimaryPart_2.AlignOrientation.Enabled = true;
                l_PrimaryPart_2.LinearVelocity.VectorVelocity = (v780 - l_PrimaryPart_2.Position).Unit * 100;
                l_PrimaryPart_2.LinearVelocity.Enabled = true;
                l_PrimaryPart_2.Anchored = false;
                local v800 = 0;
                local v801 = 0;
                while v801 < 1 do
                    v801 = min(1, v801 + v800 / 3.5999999999999996);
                    l_PrimaryPart_2.CFrame = l_CFrame_2:Lerp(v783, v801);
                    v800 = step:Wait();
                end;
                v770:Destroy();
                v756:Destroy();
                return;
            elseif v201 == "Top of Tree" then
                local v802 = lcm(v200, nil);
                local l_HumanoidRootPart_18 = v802.HumanoidRootPart;
                pcall(function() --[[ Line: 2535 ]]
                    -- upvalues: v802 (copy)
                    for _, v805 in next, v802:GetDescendants() do
                        if v805:IsA("BasePart") then
                            v805.CollisionGroup = "p1";
                        end;
                    end;
                end);
                local v806 = v802.Humanoid.RigType == Enum.HumanoidRigType.R6 and {
                    v802.Torso.WaistBackAttachment
                } or {
                    v802.UpperTorso.BodyBackAttachment, 
                    v802.LowerTorso.WaistBackAttachment
                };
                l_HumanoidRootPart_18.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                build(v802.Humanoid);
                l_HumanoidRootPart_18.Anchored = false;
                task.spawn(function() --[[ Line: 2560 ]]
                    -- upvalues: l_HumanoidRootPart_18 (copy)
                    for _ = 1, 5 do
                        l_HumanoidRootPart_18.RotVelocity = Vector3.new((math.random() - 0.5) * 15, (math.random() - 0.5) * 15, (math.random() - 0.5) * 15);
                        task.wait(0.016666666666666666);
                    end;
                end);
                v802.Parent = workspace.Ragdolls;
                local _, _ = pcall(function() --[[ Line: 2567 ]]

                end);
                for _, v811 in next, v202.bodyparts do
                    if v811.Name == "capem" then
                        for _, v813 in pairs(v811.Cape:GetChildren()) do
                            if v813:IsA("Decal") then
                                v813:Destroy();
                            end;
                        end;
                        v811.Cape.Transparency = 1;
                    elseif v811:IsA("BasePart") then
                        for _, v815 in pairs(v811:GetChildren()) do
                            if v815:IsA("Decal") then
                                v815:Destroy();
                            end;
                        end;
                        v811.Transparency = 1;
                    elseif (v811:IsA("Accoutrement") or v811:IsA("Tool")) and v811:FindFirstChild("Handle") then
                        v811.Handle.Transparency = 1;
                    end;
                end;
                debris:AddItem(v802, respawnTime * 2);
                local v816 = deathpack.ChristmasTree:Clone();
                local l_TreeTopper_0 = v816.TreeTopper;
                local _ = l_TreeTopper_0.Motor;
                local l_Weld_3 = l_TreeTopper_0.Weld;
                l_Weld_3.C0 = math.random(1, 2) == 1 and CFrame.Angles(1.5707963267948966, 0, 0) or CFrame.Angles(-1.5707963267948966, 0, 0);
                local l_SFX_3 = v816.SFX;
                l_SFX_3.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.2;
                l_SFX_3.Playing = true;
                local v821 = random() > 0.5 and 1 or 0;
                local v822 = v821 > 0 and 0 or 1;
                local v823 = random() > 0.5 and 1 or -1;
                local v824 = v202.rootCF.Position + v3n(30 * v821 * v823, 36, 30 * v822 * v823);
                local v825 = v202.rootCF.Position + v3n(0, 36, 0);
                local _ = v202.rootCF.Position + v3n(-30 * v821 * v823, 24, -30 * v822 * v823) * 6;
                local _ = (v825 - v824).Unit;
                local v828 = cfn(l_HumanoidRootPart_0.Position - Vector3.new(0, 9, 0, 0)) * CFrame.Angles(1.5707963267948966, 0, 0);
                local v829 = v828 + Vector3.new(0, 10.5, 0, 0);
                v816.CFrame = v828;
                v816.Parent = workspace.Stuff;
                debris:AddItem(v816, 3.5);
                local v830 = v806[math.random(1, #v806)];
                local v831 = 0;
                local v832 = 0;
                while v832 < 1 do
                    v832 = min(1, v832 + v831 / 0.4);
                    v816.CFrame = v828:Lerp(v829 * CFrame.Angles(0, 0, 3.12413936106985), v832);
                    if v832 > 0.5 and not l_Weld_3.Part1 then
                        l_Weld_3.Part1 = v830.Parent;
                    end;
                    v831 = step:Wait();
                end;
                local _ = v816.CFrame;
                local l_v802_Children_0 = v802:GetChildren();
                runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 2645 ]]
                    -- upvalues: l_v802_Children_0 (copy)
                    for _, v836 in next, l_v802_Children_0 do
                        if v836:IsA("BasePart") then

                        end;
                    end;
                end);
                local v837 = nil;
                v837 = v802.AncestryChanged:Connect(function(_, v839) --[[ Line: 2653 ]]
                    -- upvalues: v837 (ref), v204 (copy)
                    if not v839 then
                        v837:Disconnect();
                        runService:UnbindFromRenderStep("phase" .. v204);
                    end;
                end);
                task.wait(3);
                v816:Destroy();
                v802:Destroy();
                return;
            else
                if v201 == "Ascend" then
                    if game.Players.LocalPlayer:FindFirstChild("Misc") and game.Players.LocalPlayer.Misc.gearmute.Value == false then
                        l_HumanoidRootPart_0.Died.Volume = 0;
                        return;
                    end;
                elseif v201 == "Firecracker" then
                    local _ = {
                        Color3.fromRGB(13, 105, 172), 
                        Color3.fromRGB(196, 40, 28), 
                        Color3.fromRGB(245, 205, 48), 
                        Color3.fromRGB(75, 151, 75)
                    };
                    local v841 = lcm(v200, nil);
                    local l_HumanoidRootPart_19 = v841.HumanoidRootPart;
                    local v843 = 0;
                    pcall(function() --[[ Line: 2678 ]]
                        -- upvalues: v841 (copy), v843 (ref)
                        for _, v845 in next, v841:GetDescendants() do
                            if v845:IsA("BasePart") then
                                v845.CollisionGroup = "p1";
                                v843 = v843 + v845:GetMass();
                            end;
                        end;
                    end);
                    local v846 = v841.Humanoid.RigType == Enum.HumanoidRigType.R6;
                    l_HumanoidRootPart_19.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                    build(v841.Humanoid);
                    l_HumanoidRootPart_19.Anchored = false;
                    v841.Parent = workspace.Ragdolls;
                    pcall(function() --[[ Line: 2691 ]]

                    end);
                    for _, v848 in next, v202.bodyparts do
                        if v848.Name == "capem" then
                            for _, v850 in pairs(v848.Cape:GetChildren()) do
                                if v850:IsA("Decal") then
                                    v850:Destroy();
                                end;
                            end;
                            v848.Cape.Transparency = 1;
                        elseif v848:IsA("BasePart") then
                            for _, v852 in pairs(v848:GetChildren()) do
                                if v852:IsA("Decal") then
                                    v852:Destroy();
                                end;
                            end;
                            v848.Transparency = 1;
                        elseif (v848:IsA("Accoutrement") or v848:IsA("Tool")) and v848:FindFirstChild("Handle") then
                            v848.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v841, respawnTime * 2);
                    local v853 = v846 and {
                        v841["Left Arm"].LeftGripAttachment, 
                        v841["Right Arm"].RightGripAttachment, 
                        v841["Left Leg"].LeftFootAttachment, 
                        v841["Right Leg"].RightFootAttachment, 
                        v841.Torso.BodyBackAttachment, 
                        v841.Torso.WaistBackAttachment
                    } or {
                        v841.LeftHand.LeftGripAttachment, 
                        v841.RightHand.RightGripAttachment, 
                        v841.LeftFoot.LeftAnkleRigAttachment, 
                        v841.RightFoot.RightAnkleRigAttachment, 
                        v841.UpperTorso.BodyBackAttachment, 
                        v841.LowerTorso.WaistBackAttachment
                    };
                    local v854 = v853[math.random(1, #v853)];
                    local v855 = deathpack.Firework:Clone();
                    v855.fireworkWhistle.SoundGroup = game:GetService("SoundService").Mute;
                    v855.fireworkWhistle.Volume = random(50, 75) / 100;
                    v855.fireworkWhistle.Pitch = 0.97 + random() * 0.06;
                    v855.fireworkWhistle.Playing = true;
                    v855.CanCollide = false;
                    v855.CFrame = v841.HumanoidRootPart.CFrame + Vector3.new(0, 7.5, 0, 0);
                    local v856 = Instance.new("VectorForce", v855);
                    v856.Force = script.vf.Value;
                    v856.Attachment0 = v855.Bottom;
                    local v857 = Instance.new("AlignOrientation", v855);
                    v857.Mode = Enum.OrientationAlignmentMode.OneAttachment;
                    v857.MaxTorque = script.ao.Value;
                    v857.ReactionTorqueEnabled = true;
                    v857.Responsiveness = script.r.Value;
                    v857.Attachment0 = v855.Bottom;
                    local v858 = Instance.new("Weld", v855);
                    v858.Part0 = v855;
                    v858.C0 = v855.Bottom.CFrame;
                    v858.Part1 = v854.Parent;
                    v858.C1 = v854.CFrame;
                    v855.Anchored = false;
                    v855.CustomPhysicalProperties = PhysicalProperties.new(1, 0, 0, 0, 0);
                    v855.CFrame = v841.HumanoidRootPart.CFrame + Vector3.new(0, 7.5, 0, 0);
                    v855.Parent = v841;
                    local _ = eas.outQuint;
                    local v860 = 0;
                    local _ = 0.6;
                    local v862 = 0;
                    while v860 < 1 do
                        v860 = math.min(1, v860 + v862 / 0.6);
                        v862 = task.wait(0.016666666666666666);
                    end;
                    local l_v841_Children_0 = v841:GetChildren();
                    task.wait(1.2);
                    local l_Position_5 = v855.Position;
                    for _, v866 in next, v841:GetDescendants() do
                        if v866:IsA("HingeConstraint") or v866:IsA("BallSocketConstraint") then
                            v866.Enabled = false;
                        end;
                    end;
                    for _, v868 in next, l_v841_Children_0 do
                        if v868:IsA("BasePart") then
                            v868.Velocity = (v868.Position - l_Position_5).Unit * 250;
                            v868.RotVelocity = Vector3.new(math.random(-180, 180), math.random(-180, 180), math.random(-180, 180));
                        end;
                    end;
                    local l_Explosion_0 = Instance.new("Explosion");
                    l_Explosion_0.BlastPressure = 0;
                    l_Explosion_0.Position = v855.Position;
                    l_Explosion_0.Parent = workspace;
                    local v870 = v855["firework" .. random(1, 3)];
                    v855.Anchored = true;
                    v855.fx:Destroy();
                    v855.Transparency = 1;
                    v870.SoundGroup = game:GetService("SoundService").Mute;
                    v870.Pitch = 0.95 + random() * 0.1;
                    v870:Play();
                    v855.fireworkCrackle.SoundGroup = game:GetService("SoundService").Mute;
                    v855.fireworkCrackle.Pitch = 1;
                    v855.fireworkCrackle.Volume = random(1, 3) == 1 and 0.8 or 0;
                    v855.fireworkCrackle:Play();
                    debris:AddItem(v855, 2);
                    return;
                elseif v201 == "Balloon" then
                    local v871 = {
                        Color3.fromRGB(13, 105, 172), 
                        Color3.fromRGB(196, 40, 28), 
                        Color3.fromRGB(245, 205, 48), 
                        Color3.fromRGB(75, 151, 75)
                    };
                    local v872 = lcm(v200, nil);
                    local l_HumanoidRootPart_20 = v872.HumanoidRootPart;
                    local l_Sound_1 = Instance.new("Sound");
                    l_Sound_1.SoundId = "rbxassetid://14196960293";
                    l_Sound_1.SoundGroup = game:GetService("SoundService").Mute;
                    l_Sound_1.RollOffMaxDistance = 500;
                    l_Sound_1.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                    l_Sound_1.Volume = 0.6;
                    l_Sound_1.Playing = true;
                    l_Sound_1.Parent = l_HumanoidRootPart_20;
                    local v875 = 0;
                    pcall(function() --[[ Line: 2837 ]]
                        -- upvalues: v872 (copy), v875 (ref)
                        for _, v877 in next, v872:GetDescendants() do
                            if v877:IsA("BasePart") then
                                v877.CollisionGroup = "p1";
                                v875 = v875 + v877:GetMass();
                            end;
                        end;
                    end);
                    local v878 = v872.Humanoid.RigType == Enum.HumanoidRigType.R6;
                    l_HumanoidRootPart_20.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                    build(v872.Humanoid);
                    l_HumanoidRootPart_20.Anchored = false;
                    v872.Parent = workspace.Ragdolls;
                    pcall(function() --[[ Line: 2850 ]]

                    end);
                    for _, v880 in next, v202.bodyparts do
                        if v880.Name == "capem" then
                            for _, v882 in pairs(v880.Cape:GetChildren()) do
                                if v882:IsA("Decal") then
                                    v882:Destroy();
                                end;
                            end;
                            v880.Cape.Transparency = 1;
                        elseif v880:IsA("BasePart") then
                            for _, v884 in pairs(v880:GetChildren()) do
                                if v884:IsA("Decal") then
                                    v884:Destroy();
                                end;
                            end;
                            v880.Transparency = 1;
                        elseif (v880:IsA("Accoutrement") or v880:IsA("Tool")) and v880:FindFirstChild("Handle") then
                            v880.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v872, respawnTime * 2);
                    local v885 = v878 and {
                        v872["Left Arm"].LeftGripAttachment, 
                        v872["Right Arm"].RightGripAttachment, 
                        v872["Left Leg"].LeftFootAttachment, 
                        v872["Right Leg"].RightFootAttachment, 
                        v872.Torso.BodyBackAttachment, 
                        v872.Torso.WaistBackAttachment
                    } or {
                        v872.LeftHand.LeftGripAttachment, 
                        v872.RightHand.RightGripAttachment, 
                        v872.LeftFoot.LeftAnkleRigAttachment, 
                        v872.RightFoot.RightAnkleRigAttachment, 
                        v872.UpperTorso.BodyBackAttachment, 
                        v872.LowerTorso.WaistBackAttachment
                    };
                    local v886 = v885[math.random(1, #v885)];
                    local v887 = deathpack.Balloon:Clone();
                    v887.Color = v871[math.random(1, #v871)];
                    v887.CanCollide = false;
                    v887.CFrame = v872.HumanoidRootPart.CFrame + Vector3.new(0, 7.5, 0, 0);
                    local l_Size_0 = v887.Size;
                    v887.Size = l_Size_0 / 10;
                    local l_BodyVelocity_2 = v887.BodyVelocity;
                    l_BodyVelocity_2.MaxForce = Vector3.new(0, 500000, 0, 0);
                    local l_RopeConstraint_1 = v887.RopeConstraint;
                    l_RopeConstraint_1.Attachment1 = v886;
                    l_RopeConstraint_1.Attachment0 = v887.Bottom;
                    v887.Anchored = false;
                    v887.CustomPhysicalProperties = PhysicalProperties.new(1, 0, 0, 0, 0);
                    v887.CFrame = v872.HumanoidRootPart.CFrame + Vector3.new(0, 7.5, 0, 0);
                    v887.Parent = v872;
                    local l_outQuint_1 = eas.outQuint;
                    local v892 = 0;
                    local _ = 2;
                    local v894 = 0;
                    while v892 < 1 do
                        v892 = math.min(1, v892 + v894 / 2);
                        v887.Size = l_Size_0 * 1.8 * l_outQuint_1(v892, 0, 1, 1);
                        v887.Bottom.Position = Vector3.new(0, -v887.Size.Y / 2 - 0.05, 0);
                        l_BodyVelocity_2.Velocity = Vector3.new(0, v892 * 25, 0);
                        v894 = task.wait(0.016666666666666666);
                    end;
                    local l_v872_Children_0 = v872:GetChildren();
                    runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 2922 ]]
                        -- upvalues: l_v872_Children_0 (copy)
                        for _, v897 in next, l_v872_Children_0 do
                            if v897:IsA("BasePart") then
                                v897.CanCollide = false;
                            end;
                        end;
                    end);
                    local v898 = nil;
                    v898 = v872.AncestryChanged:Connect(function(_, v900) --[[ Line: 2930 ]]
                        -- upvalues: v898 (ref), v204 (copy)
                        if not v900 then
                            v898:Disconnect();
                            runService:UnbindFromRenderStep("phase" .. v204);
                        end;
                    end);
                    return;
                elseif v201 == "Bats" then
                    local v901 = lcm(v200, nil);
                    local l_HumanoidRootPart_21 = v901.HumanoidRootPart;
                    local v903 = 0;
                    pcall(function() --[[ Line: 2940 ]]
                        -- upvalues: v901 (copy), v903 (ref)
                        for _, v905 in next, v901:GetDescendants() do
                            if v905:IsA("BasePart") then
                                v905.CollisionGroup = "p1";
                                v903 = v903 + v905:GetMass();
                            end;
                        end;
                    end);
                    local _ = v901.Humanoid.RigType == Enum.HumanoidRigType.R6;
                    l_HumanoidRootPart_21.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                    build(v901.Humanoid);
                    l_HumanoidRootPart_21.Anchored = false;
                    v901.Parent = workspace.Ragdolls;
                    for _, v908 in next, v202.bodyparts do
                        if v908.Name == "capem" then
                            for _, v910 in pairs(v908.Cape:GetChildren()) do
                                if v910:IsA("Decal") then
                                    v910:Destroy();
                                end;
                            end;
                            v908.Cape.Transparency = 1;
                        elseif v908:IsA("BasePart") then
                            for _, v912 in pairs(v908:GetChildren()) do
                                if v912:IsA("Decal") then
                                    v912:Destroy();
                                end;
                            end;
                            v908.Transparency = 1;
                        elseif (v908:IsA("Accoutrement") or v908:IsA("Tool")) and v908:FindFirstChild("Handle") then
                            v908.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v901, respawnTime * 2);
                    local function _(v913) --[[ Line: 2976 ]] --[[ Name: Create ]]
                        return function(v914) --[[ Line: 2977 ]]
                            -- upvalues: v913 (copy)
                            local v915 = Instance.new(v913);
                            for v916, v917 in pairs(v914) do
                                if type(v916) == "number" then
                                    v917.Parent = v915;
                                else
                                    v915[v916] = v917;
                                end;
                            end;
                            return v915;
                        end;
                    end;
                    local v919 = game.ReplicatedStorage.DeathFX.Yell:Clone();
                    local v920 = game.ReplicatedStorage.DeathFX.BatSwarm:Clone();
                    v919.Parent = l_HumanoidRootPart_21;
                    v920.Parent = l_HumanoidRootPart_21;
                    local v921 = {
                        63693995, 
                        63694839, 
                        63694853
                    };
                    local v922 = {
                        Vector3.new(0, 0, 0, 0), 
                        Vector3.new(0, 0, -0.3100000023841858, 0), 
                        (Vector3.new(0, 0, 0.20000000298023224, 0))
                    };
                    local v923 = "Part";
                    local l_v923_0 = v923 --[[ copy: 17 -> 55 ]];
                    local v929 = (function(v925) --[[ Line: 2977 ]]
                        -- upvalues: l_v923_0 (copy)
                        local v926 = Instance.new(l_v923_0);
                        for v927, v928 in pairs(v925) do
                            if type(v927) == "number" then
                                v928.Parent = v926;
                            else
                                v926[v927] = v928;
                            end;
                        end;
                        return v926;
                    end)({
                        Size = Vector3.new(0.6000000238418579, 0.6000000238418579, 0.6000000238418579, 0), 
                        CanCollide = false, 
                        Anchored = false, 
                        CastShadow = true, 
                        Locked = true, 
                        Transparency = 0, 
                        Name = "Bat"
                    });
                    v923 = nil;
                    coroutine.wrap(function() --[[ Line: 3009 ]]
                        -- upvalues: l_HumanoidRootPart_21 (copy), v923 (ref)
                        pcall(function() --[[ Line: 3010 ]]
                            -- upvalues: l_HumanoidRootPart_21 (ref), v923 (ref)
                            local v930 = "BodyAngularVelocity";
                            local v935 = (function(v931) --[[ Line: 2977 ]]
                                -- upvalues: v930 (copy)
                                local v932 = Instance.new(v930);
                                for v933, v934 in pairs(v931) do
                                    if type(v933) == "number" then
                                        v934.Parent = v932;
                                    else
                                        v932[v933] = v934;
                                    end;
                                end;
                                return v932;
                            end)({
                                MaxTorque = Vector3.new(100000000, 100000000, 100000000, 0), 
                                AngularVelocity = Vector3.new(0, 0, 0, 0), 
                                Parent = l_HumanoidRootPart_21
                            });
                            local v936 = "BodyVelocity";
                            v923 = (function(v937) --[[ Line: 2977 ]]
                                -- upvalues: v936 (copy)
                                local v938 = Instance.new(v936);
                                for v939, v940 in pairs(v937) do
                                    if type(v939) == "number" then
                                        v940.Parent = v938;
                                    else
                                        v938[v939] = v940;
                                    end;
                                end;
                                return v938;
                            end)({
                                MaxForce = Vector3.new(1, 1, 1, 0) * 1e999, 
                                Velocity = Vector3.new(math.random(-1, 1), 1, math.random(-1, 1)) * 20, 
                                Parent = l_HumanoidRootPart_21
                            });
                            while wait(0.5) do
                                if v935 then
                                    v935.AngularVelocity = Vector3.new(math.random(-10, 10), math.random(-10, 10), math.random(-10, 10));
                                end;
                            end;
                        end);
                    end)();
                    for _ = 1, 20 do
                        local v942 = v929:Clone();
                        v942.CFrame = l_HumanoidRootPart_21.CFrame * CFrame.Angles(math.rad((math.random(1, 360))), math.rad((math.random(1, 360))), (math.rad((math.random(1, 360)))));
                        v942.Parent = v901;
                        local v943 = "SpecialMesh";
                        local l_v943_0 = v943 --[[ copy: 23 -> 56 ]];
                        local v949 = (function(v945) --[[ Line: 2977 ]]
                            -- upvalues: l_v943_0 (copy)
                            local v946 = Instance.new(l_v943_0);
                            for v947, v948 in pairs(v945) do
                                if type(v947) == "number" then
                                    v948.Parent = v946;
                                else
                                    v946[v947] = v948;
                                end;
                            end;
                            return v946;
                        end)({
                            MeshType = Enum.MeshType.FileMesh, 
                            MeshId = "http://www.roblox.com/asset/?id=63693995", 
                            TextureId = "http://www.roblox.com/asset/?id=63694777", 
                            Scale = Vector3.new(2, 2, 2, 0), 
                            Parent = v942
                        });
                        local v950 = "BodyVelocity";
                        v943 = (function(v951) --[[ Line: 2977 ]]
                            -- upvalues: v950 (copy)
                            local v952 = Instance.new(v950);
                            for v953, v954 in pairs(v951) do
                                if type(v953) == "number" then
                                    v954.Parent = v952;
                                else
                                    v952[v953] = v954;
                                end;
                            end;
                            return v952;
                        end)({
                            MaxForce = Vector3.new(1, 1, 1, 0) * 1e999, 
                            Velocity = Vector3.new(0, 0, 0, 0), 
                            Parent = v942
                        });
                        coroutine.wrap(function() --[[ Line: 3047 ]]
                            -- upvalues: v921 (copy), v949 (copy), v922 (copy)
                            repeat
                                for v955 = 1, #v921 do
                                    if v949 and v949.Parent then
                                        v949.MeshId = "http://www.roblox.com/asset/?id=" .. v921[v955];
                                        v949.Offset = v922[v955] / 2;
                                        wait(0.06666666666666667);
                                    end;
                                end;
                                runService.Heartbeat:Wait();
                            until not v949 or not v949.Parent;
                        end)();
                        coroutine.wrap(function() --[[ Line: 3059 ]]
                            -- upvalues: v942 (copy), l_HumanoidRootPart_21 (copy), v923 (ref), v943 (copy)
                            repeat
                                if v942 and l_HumanoidRootPart_21 and v923 then
                                    v943.Velocity = CFrame.new(v942.Position, l_HumanoidRootPart_21.Position + v923.Velocity.Unit * v923.Velocity.Magnitude).LookVector * v923.Velocity.Magnitude + Vector3.new(math.random(-20, 20), math.random(-20, 20), math.random(-20, 20));
                                    v942.RotVelocity = Vector3.new(math.random(-5, 5), math.random(-5, 5), math.random(-5, 5));
                                end;
                                wait(math.random(0.2, 0.5));
                            until not v942 or not l_HumanoidRootPart_21;
                        end)();
                    end;
                    v920:Play();
                    v919:Play();
                    local l_v901_Children_0 = v901:GetChildren();
                    runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 3074 ]]
                        -- upvalues: l_v901_Children_0 (copy)
                        for _, v958 in next, l_v901_Children_0 do
                            if v958:IsA("BasePart") then
                                v958.CanCollide = false;
                            end;
                        end;
                    end);
                    local v959 = nil;
                    v959 = v901.AncestryChanged:Connect(function(_, v961) --[[ Line: 3082 ]]
                        -- upvalues: v959 (ref), v204 (copy)
                        if not v961 then
                            v959:Disconnect();
                            runService:UnbindFromRenderStep("phase" .. v204);
                        end;
                    end);
                    return;
                elseif v201 == "Helium Head" then
                    local v962 = lcm(v200, nil);
                    local l_HumanoidRootPart_22 = v962.HumanoidRootPart;
                    local l_Sound_2 = Instance.new("Sound");
                    l_Sound_2.SoundId = "rbxassetid://14196960293";
                    l_Sound_2.SoundGroup = game:GetService("SoundService").Mute;
                    l_Sound_2.RollOffMaxDistance = 500;
                    l_Sound_2.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                    l_Sound_2.Volume = 0.6;
                    l_Sound_2.Playing = true;
                    l_Sound_2.Parent = l_HumanoidRootPart_22;
                    local v965 = 0;
                    pcall(function() --[[ Line: 3100 ]]
                        -- upvalues: v962 (copy), v965 (ref)
                        for _, v967 in next, v962:GetDescendants() do
                            if v967:IsA("BasePart") then
                                v967.CollisionGroup = "p1";
                                v965 = v965 + v967:GetMass();
                            end;
                        end;
                    end);
                    local _ = v962.Humanoid.RigType == Enum.HumanoidRigType.R6;
                    l_HumanoidRootPart_22.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                    build(v962.Humanoid);
                    l_HumanoidRootPart_22.Anchored = false;
                    v962.Parent = workspace.Ragdolls;
                    pcall(function() --[[ Line: 3113 ]]

                    end);
                    for _, v970 in next, v202.bodyparts do
                        if v970.Name == "capem" then
                            for _, v972 in pairs(v970.Cape:GetChildren()) do
                                if v972:IsA("Decal") then
                                    v972:Destroy();
                                end;
                            end;
                            v970.Cape.Transparency = 1;
                        elseif v970:IsA("BasePart") then
                            for _, v974 in pairs(v970:GetChildren()) do
                                if v974:IsA("Decal") then
                                    v974:Destroy();
                                end;
                            end;
                            v970.Transparency = 1;
                        elseif (v970:IsA("Accoutrement") or v970:IsA("Tool")) and v970:FindFirstChild("Handle") then
                            v970.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v962, respawnTime * 2);
                    task.wait(0);
                    local l_Head_1 = v962.Head;
                    local v976 = Instance.new("Attachment", l_Head_1);
                    local l_LinearVelocity_0 = Instance.new("LinearVelocity");
                    l_LinearVelocity_0.Attachment0 = v976;
                    l_LinearVelocity_0.ForceLimitMode = Enum.ForceLimitMode.PerAxis;
                    l_LinearVelocity_0.MaxAxesForce = Vector3.new(0, 0, 0, 0);
                    l_LinearVelocity_0.VectorVelocity = Vector3.new(0, 0, 0, 0);
                    l_LinearVelocity_0.Parent = l_Head_1;
                    local l_LookVector_5 = cfa(0, rad(random(1, 360)), 0).LookVector;
                    local l_outQuint_2 = eas.outQuint;
                    local v980 = 0;
                    local _ = 2;
                    local v982 = 0;
                    while v980 < 1 do
                        v980 = min(1, v980 + v982 / 2);
                        local v983 = 1 + l_outQuint_2(v980, 0, 1, 1) * 1.5;
                        scaleHead(v962, v3n(v983, v983, v983));
                        l_LinearVelocity_0.VectorVelocity = v3n(0, v980 * 35, 0) + l_LookVector_5 * random() * 5;
                        l_LinearVelocity_0.MaxAxesForce = Vector3.new(0, v980 * 33333, 0);
                        v982 = task.wait(0.016666666666666666);
                    end;
                    local l_v962_Children_0 = v962:GetChildren();
                    runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 3165 ]]
                        -- upvalues: l_v962_Children_0 (copy)
                        for _, v986 in next, l_v962_Children_0 do
                            if v986:IsA("BasePart") then
                                v986.CanCollide = false;
                            end;
                        end;
                    end);
                    local v987 = nil;
                    v987 = v962.AncestryChanged:Connect(function(_, v989) --[[ Line: 3173 ]]
                        -- upvalues: v987 (ref), v204 (copy)
                        if not v989 then
                            v987:Disconnect();
                            runService:UnbindFromRenderStep("phase" .. v204);
                        end;
                    end);
                    return;
                elseif v201 == "Rocket Head" then
                    local v990 = deathpack.rocketFX:Clone();
                    local _ = v990.sound;
                    local _ = v990.explode;
                    local l_Attachment_0 = v990.Attachment;
                    local v994 = lcm(v200, nil);
                    local l_HumanoidRootPart_23 = v994.HumanoidRootPart;
                    local l_Sound_3 = Instance.new("Sound");
                    l_Sound_3.SoundId = "rbxassetid://5199136449";
                    l_Sound_3.SoundGroup = game:GetService("SoundService").Mute;
                    l_Sound_3.RollOffMaxDistance = 500;
                    l_Sound_3.PlaybackSpeed = 1.6 + (math.random() - 0.5) * 0.1;
                    l_Sound_3.Volume = 0.2;
                    l_Sound_3.Playing = true;
                    l_Sound_3.Parent = l_HumanoidRootPart_23;
                    local v997 = 0;
                    pcall(function() --[[ Line: 3195 ]]
                        -- upvalues: v994 (copy), v997 (ref)
                        for _, v999 in next, v994:GetDescendants() do
                            if v999:IsA("BasePart") then
                                v999.CollisionGroup = "p1";
                                v997 = v997 + v999:GetMass();
                            end;
                        end;
                    end);
                    local _ = v994.Humanoid.RigType == Enum.HumanoidRigType.R6;
                    l_HumanoidRootPart_23.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                    build(v994.Humanoid);
                    l_HumanoidRootPart_23.Anchored = false;
                    v994.Parent = workspace.Ragdolls;
                    pcall(function() --[[ Line: 3208 ]]

                    end);
                    for _, v1002 in next, v202.bodyparts do
                        if v1002.Name == "capem" then
                            for _, v1004 in pairs(v1002.Cape:GetChildren()) do
                                if v1004:IsA("Decal") then
                                    v1004:Destroy();
                                end;
                            end;
                            v1002.Cape.Transparency = 1;
                        elseif v1002:IsA("BasePart") then
                            for _, v1006 in pairs(v1002:GetChildren()) do
                                if v1006:IsA("Decal") then
                                    v1006:Destroy();
                                end;
                            end;
                            v1002.Transparency = 1;
                        elseif (v1002:IsA("Accoutrement") or v1002:IsA("Tool")) and v1002:FindFirstChild("Handle") then
                            v1002.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v994, respawnTime * 2);
                    task.wait(0);
                    local l_Head_2 = v994.Head;
                    l_Sound_3.PlaybackSpeed = 1.6 + (random() - 0.5) * 0.25;
                    l_Sound_3.Playing = true;
                    l_Sound_3.Parent = l_Head_2;
                    l_Attachment_0.fire.Enabled = true;
                    l_Attachment_0.smoke2.Enabled = true;
                    l_Attachment_0.Parent = l_Head_2;
                    local l_LinearVelocity_1 = Instance.new("LinearVelocity");
                    l_LinearVelocity_1.Attachment0 = l_Attachment_0;
                    l_LinearVelocity_1.ForceLimitMode = Enum.ForceLimitMode.PerAxis;
                    l_LinearVelocity_1.MaxAxesForce = Vector3.new(0, 0, 0, 0);
                    l_LinearVelocity_1.VectorVelocity = Vector3.new(0, 0, 0, 0);
                    l_LinearVelocity_1.Parent = l_Head_2;
                    local l_LookVector_6 = cfa(0, rad(random(1, 360)), 0).LookVector;
                    local l_BodyGyro_0 = Instance.new("BodyGyro");
                    l_BodyGyro_0.MaxTorque = v3n(1000, 0, 1000);
                    l_BodyGyro_0.CFrame = l_Head_2.CFrame + l_LookVector_6;
                    l_BodyGyro_0.Parent = l_Head_2;
                    task.delay(0, function() --[[ Line: 3258 ]]
                        -- upvalues: v994 (copy)
                        v994.RagdollConstraints.NeckRagdollConstraint:Destroy();
                    end);
                    local v1011 = cfa(rad(-90), 0, 0);
                    task.spawn(function() --[[ Line: 3262 ]]
                        -- upvalues: l_Head_2 (copy), l_BodyGyro_0 (copy), v1011 (copy)
                        local v1012 = random() - 0.5;
                        local v1013 = 0;
                        local v1014 = 0;
                        while l_Head_2.Parent do
                            v1013 = v1013 + v1014;
                            l_Head_2.AssemblyAngularVelocity = v3n(0, v1012 * 10, 0);
                            l_BodyGyro_0.CFrame = cfn(l_Head_2.Position, l_Head_2.Position + l_Head_2.AssemblyLinearVelocity) * v1011;
                            v1014 = task.wait(0);
                        end;
                    end);
                    local v1015 = random() * 5;
                    local _ = eas.outQuint;
                    local v1017 = 0;
                    local v1018 = 1;
                    local v1019 = 0;
                    while v1017 < 1 do
                        v1017 = min(1, v1017 + v1019 / v1018);
                        l_LinearVelocity_1.VectorVelocity = v3n(0, v1017 * 35, 0) + l_LookVector_6 * v1015 * v1017;
                        l_LinearVelocity_1.MaxAxesForce = Vector3.new(v1017 * 33333, v1017 * 33333, v1017 * 33333);
                        v1019 = task.wait(0);
                    end;
                    local _ = v994:GetChildren();
                    runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 3283 ]]
                        -- upvalues: l_Head_2 (copy)
                        l_Head_2.CanCollide = false;
                    end);
                    local v1021 = nil;
                    v1021 = v994.AncestryChanged:Connect(function(_, v1023) --[[ Line: 3287 ]]
                        -- upvalues: v1021 (ref), v204 (copy)
                        if not v1023 then
                            v1021:Disconnect();
                            runService:UnbindFromRenderStep("phase" .. v204);
                        end;
                    end);
                    return;
                elseif v201 == "Frostbite" then
                    local l_Humanoid_3 = v205:FindFirstChild("Humanoid");
                    if l_Humanoid_3.RigType ~= Enum.HumanoidRigType.R15 or not (l_Humanoid_3.HipHeight + l_Humanoid_3.BodyHeightScale.Value) then
                        local _ = 3;
                    end;
                    local v1026 = lcm(v200);
                    v1026.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false);
                    local _ = v1026.HumanoidRootPart;
                    local v1028 = 0;
                    local v1029 = {};
                    pcall(function() --[[ Line: 3302 ]]
                        -- upvalues: v1026 (copy), v202 (copy), v1028 (ref), v1029 (copy)
                        for _, v1031 in next, v1026:GetDescendants() do
                            if v1031:IsA("BasePart") then
                                v1031.CollisionGroup = "p1";
                                v1031.CanCollide = false;
                                if v1031.Parent == v1026 then
                                    local v1032 = nil;
                                    for _, v1034 in next, v202.bodyparts do
                                        if v1034.Name == v1031.Name then
                                            v1032 = v1034;
                                            break;
                                        end;
                                    end;
                                    if v1032 then
                                        v1031.Anchored = true;
                                        v1031.CFrame = v1032.CFrame;
                                    end;
                                end;
                                v1028 = v1028 + v1031:GetMass();
                                v1029[#v1029 + 1] = v1031;
                            elseif v1031:IsA("Motor6D") then
                                v1031.Enabled = false;
                            end;
                        end;
                    end);
                    v1026.Parent = workspace.Ragdolls;
                    for _, v1036 in next, v202.bodyparts do
                        if v1036.Name == "capem" then
                            v1036.Cape.Transparency = 1;
                            if v1036.Cape:FindFirstChildWhichIsA("SurfaceGui") then
                                v1036.Cape:FindFirstChildWhichIsA("SurfaceGui"):Destroy();
                            end;
                        elseif v1036:IsA("BasePart") then
                            for _, v1038 in pairs(v1036:GetChildren()) do
                                if v1038:IsA("Decal") then
                                    v1038:Destroy();
                                end;
                            end;
                            v1036.Transparency = 1;
                        elseif (v1036:IsA("Accoutrement") or v1036:IsA("Tool")) and v1036:FindFirstChild("Handle") then
                            v1036.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v1026, respawnTime * 2);
                    if v1026.Name == me.Name then
                        workspace.CurrentCamera.CameraSubject = v205.Humanoid;
                    end;
                    local v1039 = v1026:FindFirstChild("Torso") or v1026:FindFirstChild("UpperTorso");
                    local l_Humanoid_4 = v1026:FindFirstChildOfClass("Humanoid");
                    local v1041 = false;
                    coroutine.wrap(function() --[[ Line: 3362 ]]
                        -- upvalues: v1041 (ref)
                        repeat
                            game:GetService("RunService").Heartbeat:Wait();
                        until v1041;
                    end)();
                    local v1042 = {
                        Players = game:FindService("Players") or game:GetService("Players"), 
                        Debris = game:FindService("Debris") or game:GetService("Debris"), 
                        RunService = game:FindService("RunService") or game:GetService("RunService")
                    };
                    local function _(v1043) --[[ Line: 3374 ]] --[[ Name: Create ]]
                        return function(v1044) --[[ Line: 3375 ]]
                            -- upvalues: v1043 (copy)
                            local v1045 = Instance.new(v1043);
                            for v1046, v1047 in pairs(v1044) do
                                if type(v1046) == "number" then
                                    v1047.Parent = v1045;
                                else
                                    v1045[v1046] = v1047;
                                end;
                            end;
                            return v1045;
                        end;
                    end;
                    local v1049 = "Part";
                    local l_v1049_0 = v1049 --[[ copy: 20 -> 49 ]];
                    local v1055 = (function(v1051) --[[ Line: 3375 ]]
                        -- upvalues: l_v1049_0 (copy)
                        local v1052 = Instance.new(l_v1049_0);
                        for v1053, v1054 in pairs(v1051) do
                            if type(v1053) == "number" then
                                v1054.Parent = v1052;
                            else
                                v1052[v1053] = v1054;
                            end;
                        end;
                        return v1052;
                    end)({
                        Shape = "Block", 
                        Size = Vector3.new(0, 0, 0, 0), 
                        CanCollide = false, 
                        Anchored = true, 
                        Locked = true, 
                        Name = "Ice Block", 
                        CFrame = v1039.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0), 
                        Transparency = 0.4, 
                        Parent = game.Workspace.Stuff
                    });
                    local v1056 = "Sound";
                    local l_v1056_0 = v1056 --[[ copy: 21 -> 50 ]];
                    v1049 = (function(v1058) --[[ Line: 3375 ]]
                        -- upvalues: l_v1056_0 (copy)
                        local v1059 = Instance.new(l_v1056_0);
                        for v1060, v1061 in pairs(v1058) do
                            if type(v1060) == "number" then
                                v1061.Parent = v1059;
                            else
                                v1059[v1060] = v1061;
                            end;
                        end;
                        return v1059;
                    end)({
                        SoundId = "rbxassetid://32788850", 
                        Volume = 1, 
                        PlaybackSpeed = 1, 
                        SoundGroup = game.SoundService.Mute, 
                        Name = "IceCrack", 
                        Parent = v1055
                    });
                    local v1062 = "Sound";
                    local l_v1062_0 = v1062 --[[ copy: 22 -> 51 ]];
                    v1056 = (function(v1064) --[[ Line: 3375 ]]
                        -- upvalues: l_v1062_0 (copy)
                        local v1065 = Instance.new(l_v1062_0);
                        for v1066, v1067 in pairs(v1064) do
                            if type(v1066) == "number" then
                                v1067.Parent = v1065;
                            else
                                v1065[v1066] = v1067;
                            end;
                        end;
                        return v1065;
                    end)({
                        SoundId = "http://www.roblox.com/Asset?ID=87015121", 
                        Volume = 1, 
                        PlaybackSpeed = 1, 
                        SoundGroup = game.SoundService.Mute, 
                        Name = "Shatter", 
                        Parent = v1055
                    });
                    local v1068 = "SpecialMesh";
                    local l_v1068_0 = v1068 --[[ copy: 23 -> 52 ]];
                    v1062 = (function(v1070) --[[ Line: 3375 ]]
                        -- upvalues: l_v1068_0 (copy)
                        local v1071 = Instance.new(l_v1068_0);
                        for v1072, v1073 in pairs(v1070) do
                            if type(v1072) == "number" then
                                v1073.Parent = v1071;
                            else
                                v1071[v1072] = v1073;
                            end;
                        end;
                        return v1071;
                    end)({
                        MeshType = Enum.MeshType.FileMesh, 
                        MeshId = "http://www.roblox.com/asset/?id=66876751", 
                        TextureId = "http://www.roblox.com/asset/?id=66876766", 
                        Scale = Vector3.new(0, 0, 0, 0), 
                        Parent = v1055
                    });
                    local v1074 = "ParticleEmitter";
                    local l_v1074_0 = v1074 --[[ copy: 24 -> 53 ]];
                    v1068 = (function(v1076) --[[ Line: 3375 ]]
                        -- upvalues: l_v1074_0 (copy)
                        local v1077 = Instance.new(l_v1074_0);
                        for v1078, v1079 in pairs(v1076) do
                            if type(v1078) == "number" then
                                v1079.Parent = v1077;
                            else
                                v1077[v1078] = v1079;
                            end;
                        end;
                        return v1077;
                    end)({
                        Brightness = 1, 
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.new(0.666667, 1, 1)), 
                            ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))
                        }), 
                        LightEmission = 0, 
                        LightInfluence = 0.5, 
                        Orientation = Enum.ParticleOrientation.FacingCamera, 
                        Size = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 2.75), 
                            NumberSequenceKeypoint.new(1, 1.94)
                        }), 
                        Squash = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0), 
                            NumberSequenceKeypoint.new(1, 0)
                        }), 
                        Texture = "rbxassetid://258128463", 
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1), 
                            NumberSequenceKeypoint.new(0.2, 0.494), 
                            NumberSequenceKeypoint.new(0.502, 0.494), 
                            NumberSequenceKeypoint.new(0.641, 0.524), 
                            NumberSequenceKeypoint.new(0.748, 0.55), 
                            NumberSequenceKeypoint.new(0.837, 0.623), 
                            NumberSequenceKeypoint.new(0.91, 0.71), 
                            NumberSequenceKeypoint.new(0.958, 0.801), 
                            NumberSequenceKeypoint.new(1, 1)
                        }), 
                        EmissionDirection = Enum.NormalId.Top, 
                        Enabled = false, 
                        Lifetime = NumberRange.new(1, 2), 
                        Rate = 10, 
                        Rotation = NumberRange.new(0, 0), 
                        RotSpeed = NumberRange.new(-60, 60), 
                        Speed = NumberRange.new(1, 2), 
                        SpreadAngle = Vector2.new(-180, 180), 
                        Drag = 0, 
                        VelocityInheritance = 0.5, 
                        Parent = v1055
                    });
                    local v1080 = "ParticleEmitter";
                    local l_v1080_0 = v1080 --[[ copy: 25 -> 54 ]];
                    v1074 = (function(v1082) --[[ Line: 3375 ]]
                        -- upvalues: l_v1080_0 (copy)
                        local v1083 = Instance.new(l_v1080_0);
                        for v1084, v1085 in pairs(v1082) do
                            if type(v1084) == "number" then
                                v1085.Parent = v1083;
                            else
                                v1083[v1084] = v1085;
                            end;
                        end;
                        return v1083;
                    end)({
                        Brightness = 1, 
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.new(0.666667, 1, 1)), 
                            ColorSequenceKeypoint.new(1, Color3.new(0.666667, 1, 1))
                        }), 
                        LightEmission = 1, 
                        LightInfluence = 0, 
                        Orientation = Enum.ParticleOrientation.FacingCamera, 
                        Size = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.563), 
                            NumberSequenceKeypoint.new(0.05, 0), 
                            NumberSequenceKeypoint.new(0.104, 0.625), 
                            NumberSequenceKeypoint.new(0.15, 0), 
                            NumberSequenceKeypoint.new(0.199, 0.688), 
                            NumberSequenceKeypoint.new(0.25, 0), 
                            NumberSequenceKeypoint.new(0.301, 0.688), 
                            NumberSequenceKeypoint.new(0.35, 0), 
                            NumberSequenceKeypoint.new(0.405, 0.688), 
                            NumberSequenceKeypoint.new(0.45, 0), 
                            NumberSequenceKeypoint.new(0.502, 0.75), 
                            NumberSequenceKeypoint.new(0.55, 0), 
                            NumberSequenceKeypoint.new(0.6, 0.813), 
                            NumberSequenceKeypoint.new(0.65, 0), 
                            NumberSequenceKeypoint.new(0.701, 0.688), 
                            NumberSequenceKeypoint.new(0.75, 0), 
                            NumberSequenceKeypoint.new(0.801, 0.75), 
                            NumberSequenceKeypoint.new(0.85, 0), 
                            NumberSequenceKeypoint.new(0.926, 0.688), 
                            NumberSequenceKeypoint.new(1, 0)
                        }), 
                        Squash = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0), 
                            NumberSequenceKeypoint.new(1, 0)
                        }), 
                        Texture = "rbxassetid://298984512", 
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0), 
                            NumberSequenceKeypoint.new(1, 1)
                        }), 
                        EmissionDirection = Enum.NormalId.Top, 
                        Enabled = false, 
                        Lifetime = NumberRange.new(1, 2), 
                        Rate = 300, 
                        Rotation = NumberRange.new(-180, 180), 
                        RotSpeed = NumberRange.new(-200, 200), 
                        Speed = NumberRange.new(20, 40), 
                        SpreadAngle = Vector2.new(-180, 180), 
                        Drag = 2, 
                        VelocityInheritance = 0, 
                        Parent = nil
                    });
                    v1049.PlaybackSpeed = v1049.PlaybackSpeed / (respawnTime / 3);
                    v1049:Play();
                    v1068.Enabled = true;
                    v1080 = {};
                    for _, v1087 in pairs(v1026:GetChildren()) do
                        if v1087:IsA("BasePart") and l_Humanoid_4:GetLimb(v1087) then
                            v1087.Anchored = true;
                            v1080[#v1080 + 1] = v1087;
                        end;
                    end;
                    local v1088 = 0;
                    while v1088 < respawnTime / 3 do
                        local v1089 = nil;
                        do
                            local l_v1089_0 = v1089;
                            l_v1089_0 = game:GetService("RunService").Heartbeat:Connect(function(v1091) --[[ Line: 3539 ]]
                                -- upvalues: v1088 (ref), v1055 (copy), v1062 (copy), v1039 (copy), l_v1089_0 (ref)
                                v1088 = v1088 + v1091;
                                v1055.Size = Vector3.new(0.41999998688697815, 0.4000000059604645, 0.6300000548362732, 0):lerp(Vector3.new(4.199999809265137, 4, 6.300000190734863, 0), v1088 / (respawnTime / 3));
                                v1062.Scale = Vector3.new(0.10000000149011612, 0.10000000149011612, 0.10000000149011612, 0):lerp(Vector3.new(1, 1, 1, 0), v1088 / (respawnTime / 3));
                                v1055.CFrame = v1039.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0);
                                l_v1089_0:Disconnect();
                            end);
                            task.wait();
                        end;
                    end;
                    local v1092 = 5.5;
                    local v1093 = tick();
                    repeat
                        v1042.RunService.Heartbeat:Wait();
                    until v1092 <= tick() - v1093 or l_Humanoid_4.Health <= 0;
                    v1041 = true;
                    wait(respawnTime / 4);
                    v1056.Parent = v1039;
                    v1056.PlaybackSpeed = v1056.PlaybackSpeed / (respawnTime / 3);
                    v1056:Play();
                    v1042.Debris:AddItem(v1056, v1056.TimeLength + 1);
                    local v1094 = Random.new(tick());
                    for _, v1096 in pairs(v1080) do
                        if v1096 then
                            v1096.Anchored = false;
                            local v1097 = "Part";
                            local v1102 = (function(v1098) --[[ Line: 3375 ]]
                                -- upvalues: v1097 (copy)
                                local v1099 = Instance.new(v1097);
                                for v1100, v1101 in pairs(v1098) do
                                    if type(v1100) == "number" then
                                        v1101.Parent = v1099;
                                    else
                                        v1099[v1100] = v1101;
                                    end;
                                end;
                                return v1099;
                            end)({
                                Size = Vector3.new(v1094:NextNumber(1, 2), v1094:NextNumber(1, 2), v1094:NextNumber(1, 2)), 
                                Locked = true, 
                                Anchored = false, 
                                Name = "Broken Ice", 
                                CFrame = v1096.CFrame, 
                                Transparency = 0.3, 
                                Material = Enum.Material.Glass, 
                                TopSurface = Enum.SurfaceType.Smooth, 
                                BottomSurface = Enum.SurfaceType.Smooth, 
                                Color = v1094:NextInteger(1, 3) == 1 and Color3.fromRGB(170, 255, 255) or Color3.fromRGB(0, 170, 255), 
                                Parent = game.Workspace.Stuff
                            });
                            v1042.Debris:AddItem(v1102, v1094:NextNumber(respawnTime / 1.66, respawnTime));
                            v1102.CollisionGroup = "p1";
                        end;
                    end;
                    v1026:BreakJoints();
                    for _, v1104 in pairs(v1026:GetDescendants()) do
                        if v1104:IsA("BasePart") then
                            v1104.Transparency = 1;
                        end;
                        if v1104:IsA("Decal") then
                            v1104.Texture = "";
                        end;
                    end;
                    v1074.Parent = v1039;
                    v1074:Emit(v1074.Rate);
                    v1042.Debris:AddItem(v1074, v1074.Lifetime.Max);
                    v1055:Destroy();
                    return;
                elseif v201 == "The Claw" then
                    local v1105 = lcm(v200, nil);
                    local l_HumanoidRootPart_25 = v1105.HumanoidRootPart;
                    local v1107 = 0;
                    pcall(function() --[[ Line: 3615 ]]
                        -- upvalues: v1105 (copy), v1107 (ref)
                        for _, v1109 in next, v1105:GetDescendants() do
                            if v1109:IsA("BasePart") then
                                v1109.CollisionGroup = "p1";
                                v1107 = v1107 + v1109:GetMass();
                                warn(v1107);
                            end;
                        end;
                    end);
                    local v1110 = v1105.Humanoid.RigType == Enum.HumanoidRigType.R6;
                    l_HumanoidRootPart_25.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                    build(v1105.Humanoid);
                    l_HumanoidRootPart_25.Anchored = false;
                    v1105.Parent = workspace.Ragdolls;
                    for _, v1112 in next, v202.bodyparts do
                        if v1112.Name == "capem" then
                            for _, v1114 in pairs(v1112.Cape:GetChildren()) do
                                if v1114:IsA("Decal") then
                                    v1114:Destroy();
                                end;
                            end;
                            v1112.Cape.Transparency = 1;
                        elseif v1112:IsA("BasePart") then
                            for _, v1116 in pairs(v1112:GetChildren()) do
                                if v1116:IsA("Decal") then
                                    v1116:Destroy();
                                end;
                            end;
                            v1112.Transparency = 1;
                        elseif (v1112:IsA("Accoutrement") or v1112:IsA("Tool")) and v1112:FindFirstChild("Handle") then
                            v1112.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v1105, respawnTime * 2);
                    local v1117 = v1110 and {
                        v1105["Left Arm"].LeftGripAttachment, 
                        v1105["Right Arm"].RightGripAttachment, 
                        v1105["Left Leg"].LeftFootAttachment, 
                        v1105["Right Leg"].RightFootAttachment, 
                        v1105.Torso.BodyBackAttachment, 
                        v1105.Torso.WaistBackAttachment
                    } or {
                        v1105.LeftHand.LeftGripAttachment, 
                        v1105.RightHand.RightGripAttachment, 
                        v1105.LeftFoot.LeftAnkleRigAttachment, 
                        v1105.RightFoot.RightAnkleRigAttachment, 
                        v1105.UpperTorso.BodyBackAttachment, 
                        v1105.LowerTorso.WaistBackAttachment
                    };
                    local v1118 = v1117[math.random(1, #v1117)];
                    local v1119 = v3n(0, 2000, 0);
                    local v1120 = v3n(0, 30, 0);
                    local v1121 = v3n(0, 5, 0);
                    local v1122 = cfa(0, 0, rad(90));
                    local v1123 = cfn(v1118.WorldPosition + v1120) * v1122;
                    local v1124 = cfn(v1118.WorldPosition + v1121) * v1122;
                    local v1125 = deathpack.Claw:Clone();
                    v1125.Root.servo.PlaybackSpeed = 1 + (random() - 0.5) * 0.1;
                    v1125.Root.servo.Playing = true;
                    v1125.Root.Anchored = true;
                    local l_Grabber_2 = v1125.Root.Grabber;
                    local l_Animator_1 = v1125.AnimationController.Animator;
                    local l_Open_0 = v1125.AnimationController.Open;
                    local l_CraneHead_0 = v1125.CraneHead;
                    local l_CraneRope_0 = v1125.CraneRope;
                    v1125.Root.CFrame = v1123;
                    l_CraneHead_0.CFrame = v1123 + v1119;
                    v1125.Root.RodConstraint.Length = 2000;
                    v1125.Parent = workspace.Stuff;
                    local v1131 = l_Animator_1:LoadAnimation(l_Open_0);
                    v1131:Play();
                    local v1132 = false;
                    local l_outQuad_0 = eas.outQuad;
                    local v1134 = 0;
                    local v1135 = 0.8;
                    local v1136 = 0;
                    while v1134 < 1 do
                        v1134 = min(1, v1134 + v1136 / v1135);
                        v1123 = cfn(v1118.WorldPosition + v1120) * v1122;
                        v1124 = cfn(v1118.WorldPosition + v1121) * v1122;
                        l_CraneHead_0.CFrame = v1123 + v1119;
                        v1125.Root.RodConstraint.Length = 2000 + 25 * l_outQuad_0(v1134, 0, 1, 1);
                        v1125.Root.CFrame = v1123:lerp(v1124, l_outQuad_0(v1134, 0, 1, 1));
                        l_CraneRope_0.Size = v3n(0.478, 0.478, (v1125.Root.Position - l_CraneHead_0.Position).Magnitude);
                        l_CraneRope_0.CFrame = cfn((v1125.Root.Position + l_CraneHead_0.Position) / 2, v1125.Root.Position);
                        if v1134 > 0.8 and not v1132 then
                            v1132 = true;
                            v1131:Stop(0.24);
                        end;
                        v1136 = step:Wait();
                    end;
                    l_Grabber_2.Attachment1 = v1118;
                    local l_v1105_Children_0 = v1105:GetChildren();
                    task.delay(0.5, function() --[[ Line: 3710 ]]
                        -- upvalues: v204 (copy), l_v1105_Children_0 (copy), v1105 (copy)
                        runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 3711 ]]
                            -- upvalues: l_v1105_Children_0 (ref)
                            for _, v1139 in next, l_v1105_Children_0 do
                                if v1139:IsA("BasePart") then
                                    v1139.CanCollide = false;
                                end;
                            end;
                        end);
                        local v1140 = nil;
                        v1140 = v1105.AncestryChanged:Connect(function(_, v1142) --[[ Line: 3719 ]]
                            -- upvalues: v1140 (ref), v204 (ref)
                            if not v1142 then
                                v1140:Disconnect();
                                runService:UnbindFromRenderStep("phase" .. v204);
                            end;
                        end);
                    end);
                    v1125.Root.Anchored = false;
                    v1125.Root.gearrattle.PlaybackSpeed = 1 + random() * 0.1;
                    v1125.Root.gearrattle:Play();
                    local l_inQuad_0 = eas.inQuad;
                    local v1144 = 0;
                    local v1145 = 3.2;
                    local v1146 = 0;
                    while v1144 < 1 do
                        v1144 = min(1, v1144 + v1146 / v1145);
                        v1125.Root.RodConstraint.Length = 2025 - 375 * l_inQuad_0(v1144, 0, 1, 1);
                        l_CraneRope_0.Size = v3n(0.478, 0.478, (v1125.Root.Position - l_CraneHead_0.Position).Magnitude);
                        l_CraneRope_0.CFrame = cfn((v1125.Root.Position + l_CraneHead_0.Position) / 2, v1125.Root.Position);
                        v1146 = step:Wait();
                    end;
                    v1125:Destroy();
                    return;
                elseif v201 == "Pedestrian" then
                    local l_Humanoid_5 = v205:FindFirstChild("Humanoid");
                    local v1148 = l_Humanoid_5.RigType == Enum.HumanoidRigType.R15 and l_Humanoid_5.HipHeight + l_Humanoid_5.BodyHeightScale.Value or 3;
                    local v1149 = lcm(v200, nil);
                    local l_HumanoidRootPart_26 = v1149.HumanoidRootPart;
                    local v1151 = 0;
                    pcall(function() --[[ Line: 3746 ]]
                        -- upvalues: v1149 (copy), v1151 (ref)
                        for _, v1153 in next, v1149:GetDescendants() do
                            if v1153:IsA("BasePart") then
                                v1153.CollisionGroup = "p1";
                                v1151 = v1151 + v1153:GetMass();
                                warn(v1151);
                            end;
                        end;
                    end);
                    local _ = v1149.Humanoid.RigType == Enum.HumanoidRigType.R6;
                    l_HumanoidRootPart_26.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                    build(v1149.Humanoid);
                    l_HumanoidRootPart_26.Anchored = false;
                    v1149.Parent = workspace.Ragdolls;
                    for _, v1156 in next, v202.bodyparts do
                        if v1156.Name == "capem" then
                            for _, v1158 in pairs(v1156.Cape:GetChildren()) do
                                if v1158:IsA("Decal") then
                                    v1158:Destroy();
                                end;
                            end;
                            v1156.Cape.Transparency = 1;
                        elseif v1156:IsA("BasePart") then
                            for _, v1160 in pairs(v1156:GetChildren()) do
                                if v1160:IsA("Decal") then
                                    v1160:Destroy();
                                end;
                            end;
                            v1156.Transparency = 1;
                        elseif (v1156:IsA("Accoutrement") or v1156:IsA("Tool")) and v1156:FindFirstChild("Handle") then
                            v1156.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v1149, respawnTime * 2);
                    local v1161 = cfa(0, rad(180), 0);
                    local v1162 = deathpack.car1:Clone();
                    local _ = v1162.Size;
                    local v1164 = v1162.Size.Y / 2;
                    local l_LookVector_7 = cfa(0, rad(random() * 360), 0).LookVector;
                    local v1166 = v3n(v202.rootCF.Position.X, v202.rootCF.Position.Y - v1148 + v1164, v202.rootCF.Position.Z);
                    local v1167 = cfn(v1166 + l_LookVector_7 * 90, v1166) * v1161;
                    local _ = cfn(v1166, v1166 - l_LookVector_7) * v1161;
                    local v1169 = cfn(v1166 - l_LookVector_7 * 90, v1166 - l_LookVector_7 * 91) * v1161;
                    v1162.honk.PlaybackSpeed = 1 + (random() - 0.5) * 0.2;
                    v1162.honk.Playing = true;
                    v1162.sound.PlaybackSpeed = 2 + (random() - 0.5) * 0.25;
                    v1162.sound.Playing = true;
                    v1162.CFrame = v1167;
                    v1162.Parent = workspace.Stuff;
                    task.delay(0.45, function() --[[ Line: 3803 ]]
                        -- upvalues: l_HumanoidRootPart_26 (copy), l_LookVector_7 (copy)
                        local v1170 = deathpack.HitFX:Clone();
                        local v1171 = v1170["hit" .. random(1, 3)];
                        v1171.PlaybackSpeed = v1171.PlaybackSpeed + (random() - 0.5) * 0.2;
                        v1171.Playing = true;
                        local l_ParticleEmitter_3 = v1170.AFX.ParticleEmitter;
                        v1170.CFrame = l_HumanoidRootPart_26.CFrame;
                        v1170.Parent = workspace.Stuff;
                        l_ParticleEmitter_3:Emit(1);
                        debris:AddItem(v1170, 1.2);
                        local v1173 = v3n(0, random(30, 150), 0);
                        for _ = 1, 2 do
                            l_HumanoidRootPart_26.Velocity = -l_LookVector_7 * 90 * 10 + v1173;
                            l_HumanoidRootPart_26.RotVelocity = v3n((random() - 0.5) * 150, (random() - 0.5) * 150, (random() - 0.5) * 150);
                            step:Wait();
                        end;
                    end);
                    local v1175 = 0;
                    local v1176 = 0;
                    while v1176 < 1 do
                        v1176 = min(1, v1176 + v1175 / 0.9);
                        v1162.CFrame = v1167:Lerp(v1169, v1176);
                        v1175 = step:Wait();
                    end;
                    v1162:Destroy();
                    return;
                elseif v201 == "Bowl Over" then
                    local l_Humanoid_6 = v205:FindFirstChild("Humanoid");
                    local v1178 = l_Humanoid_6.RigType == Enum.HumanoidRigType.R15 and l_Humanoid_6.HipHeight + l_Humanoid_6.BodyHeightScale.Value or 3;
                    local v1179 = lcm(v200);
                    local l_Humanoid_7 = v1179.Humanoid;
                    l_Humanoid_7:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false);
                    local l_HumanoidRootPart_27 = v1179.HumanoidRootPart;
                    local v1182 = 0;
                    local v1183 = {};
                    pcall(function() --[[ Line: 3840 ]]
                        -- upvalues: v1179 (copy), v202 (copy), v1182 (ref), v1183 (copy)
                        for _, v1185 in next, v1179:GetDescendants() do
                            if v1185:IsA("BasePart") then
                                v1185.CollisionGroup = "p1";
                                if v1185.Parent == v1179 then
                                    local v1186 = nil;
                                    for _, v1188 in next, v202.bodyparts do
                                        if v1188.Name == v1185.Name then
                                            v1186 = v1188;
                                            break;
                                        end;
                                    end;
                                    if v1186 then
                                        v1185.Anchored = true;
                                        v1185.CFrame = v1186.CFrame;
                                    end;
                                end;
                                v1182 = v1182 + v1185:GetMass();
                                v1183[#v1183 + 1] = v1185;
                            elseif v1185:IsA("Motor6D") then
                                v1185.Enabled = false;
                            end;
                        end;
                    end);
                    v1179.Parent = workspace.Ragdolls;
                    for _, v1190 in next, v202.bodyparts do
                        if v1190.Name == "capem" then
                            for _, v1192 in pairs(v1190.Cape:GetChildren()) do
                                if v1192:IsA("Decal") then
                                    v1192:Destroy();
                                end;
                            end;
                            v1190.Cape.Transparency = 1;
                        elseif v1190:IsA("BasePart") then
                            for _, v1194 in pairs(v1190:GetChildren()) do
                                if v1194:IsA("Decal") then
                                    v1194:Destroy();
                                end;
                            end;
                            v1190.Transparency = 1;
                        elseif (v1190:IsA("Accoutrement") or v1190:IsA("Tool")) and v1190:FindFirstChild("Handle") then
                            v1190.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v1179, respawnTime * 2);
                    local v1195 = v3n(0, 12, 0);
                    local v1196 = v3n(0, 4, 0);
                    local v1197 = deathpack.Ball:Clone();
                    local _ = v1197.Size;
                    local v1199 = v1197.Size.Y / 2;
                    local l_LookVector_8 = cfa(0, rad(random() * 360), 0).LookVector;
                    local v1201 = v3n(v202.rootCF.Position.X, v202.rootCF.Position.Y - v1178 + v1199, v202.rootCF.Position.Z);
                    local v1202 = cfn(v1201 + l_LookVector_8 * 90 + v1195, v1201);
                    local v1203 = cfn(v1201, v1201 - l_LookVector_8);
                    local v1204 = cfn(v1201 - l_LookVector_8 * 90 + v1196, v1201 - l_LookVector_8 * 91);
                    v1197.CFrame = v1202;
                    v1197.Parent = workspace.Stuff;
                    task.delay(0.45, function() --[[ Line: 3909 ]]
                        -- upvalues: v1197 (copy), l_HumanoidRootPart_27 (copy), l_Humanoid_7 (copy), v1183 (copy), l_LookVector_8 (copy)
                        local v1205 = deathpack.HitFX:Clone();
                        local v1206 = v1197["hit" .. random(2, 3)]:Clone();
                        v1206.PlaybackSpeed = v1206.PlaybackSpeed + (random() - 0.5) * 0.2;
                        v1206.Playing = true;
                        v1206.Volume = 0.5;
                        v1206.Parent = v1205;
                        local l_ParticleEmitter_4 = v1205.AFX.ParticleEmitter;
                        v1205.CFrame = l_HumanoidRootPart_27.CFrame;
                        v1205.Parent = workspace.Stuff;
                        l_ParticleEmitter_4:Emit(1);
                        debris:AddItem(v1205, 1.2);
                        l_Humanoid_7:ChangeState(Enum.HumanoidStateType.Ragdoll);
                        for _ = 1, 2 do
                            for _, v1210 in next, v1183 do
                                if v1210 ~= l_HumanoidRootPart_27 then
                                    v1210.Anchored = false;
                                    local v1211 = v3n(0, random(10, 50), 0);
                                    v1210.Velocity = -l_LookVector_8 * 90 * 3 + v1211;
                                    v1210.RotVelocity = v3n((random() - 0.5) * 50, (random() - 0.5) * 50, (random() - 0.5) * 50);
                                end;
                            end;
                            step:Wait();
                        end;
                    end);
                    local v1212 = CFrame.Angles(0, 0, 0);
                    local v1213 = 0;
                    local v1214 = 0;
                    while v1214 < 1 do
                        v1214 = min(1, v1214 + v1213 / 0.45);
                        v1212 = v1212 * CFrame.Angles(0, 0, v1214 * 5);
                        v1197.CFrame = v1202:Lerp(v1203, v1214) * v1212;
                        v1213 = step:Wait();
                    end;
                    local v1215 = 0;
                    local v1216 = 0;
                    while v1216 < 1 do
                        v1216 = min(1, v1216 + v1215 / 0.45);
                        v1212 = v1212 * (CFrame.Angles(0, 0, v1216 * 5) * v1212);
                        v1197.CFrame = v1203:Lerp(v1204, v1216);
                        v1215 = step:Wait();
                    end;
                    v1197:Destroy();
                    return;
                elseif v201 == "Teleport Away" then
                    local l_Humanoid_8 = v205:FindFirstChild("Humanoid");
                    local v1218 = l_Humanoid_8.RigType == Enum.HumanoidRigType.R15 and l_Humanoid_8.HipHeight + l_Humanoid_8.BodyHeightScale.Value or 3;
                    local v1219 = lcm(v200);
                    v1219.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false);
                    local l_HumanoidRootPart_28 = v1219.HumanoidRootPart;
                    local v1221 = 0;
                    local v1222 = {};
                    pcall(function() --[[ Line: 3968 ]]
                        -- upvalues: v1219 (copy), v202 (copy), v1221 (ref), v1222 (copy)
                        for _, v1224 in next, v1219:GetDescendants() do
                            if v1224:IsA("BasePart") then
                                v1224.CollisionGroup = "p1";
                                if v1224.Parent == v1219 then
                                    local v1225 = nil;
                                    for _, v1227 in next, v202.bodyparts do
                                        if v1227.Name == v1224.Name then
                                            v1225 = v1227;
                                            break;
                                        end;
                                    end;
                                    if v1225 then
                                        v1224.Anchored = true;
                                        v1224.CFrame = v1225.CFrame;
                                    end;
                                end;
                                v1221 = v1221 + v1224:GetMass();
                                v1222[#v1222 + 1] = v1224;
                            elseif v1224:IsA("Motor6D") then
                                v1224.Enabled = false;
                            end;
                        end;
                    end);
                    v1219.Parent = workspace.Ragdolls;
                    for _, v1229 in next, v202.bodyparts do
                        if v1229.Name == "capem" then
                            for _, v1231 in pairs(v1229.Cape:GetChildren()) do
                                if v1231:IsA("Decal") then
                                    v1231:Destroy();
                                end;
                            end;
                            v1229.Cape.Transparency = 1;
                        elseif v1229:IsA("BasePart") then
                            for _, v1233 in pairs(v1229:GetChildren()) do
                                if v1233:IsA("Decal") then
                                    v1233:Destroy();
                                end;
                            end;
                            v1229.Transparency = 1;
                        elseif (v1229:IsA("Accoutrement") or v1229:IsA("Tool")) and v1229:FindFirstChild("Handle") then
                            v1229.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v1219, respawnTime * 2);
                    local v1234 = game.ReplicatedStorage.partystuff.TeleFX:Clone();
                    v1234.CFrame = cfn(l_HumanoidRootPart_28.Position - v3n(0, v1218, 0));
                    v1234.Parent = workspace.Stuff;
                    v1234.TFX.RunActive3.Enabled = true;
                    v1234.TFX.RunActive1.Enabled = true;
                    v1234.teleportSound.SoundGroup = game.SoundService.Mute;
                    task.delay(0, function() --[[ Line: 4026 ]]
                        -- upvalues: v1234 (copy)
                        v1234.teleportSound:Play();
                    end);
                    local v1235 = 0;
                    local v1236 = 0.016666666666666666;
                    local v1237 = 1;
                    while v1235 < 1 do
                        v1235 = min(1, v1235 + 0.008333333333333333 * v1237);
                        v1234.TFX.RunActive3.Rate = v1235 * 50;
                        v1234.TFX.RunActive1.Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1, 0), 
                            NumberSequenceKeypoint.new(0.1, 1 - v1235, 0), 
                            NumberSequenceKeypoint.new(1, 1, 0)
                        });
                        if v1235 >= 0.333 then
                            v1234.RingFX.RunActive2.Enabled = true;
                        end;
                        v1237 = step:Wait() / v1236;
                    end;
                    v1234.RingFX.RunActive2.Enabled = false;
                    v1234.TFX.RunActive3.Enabled = false;
                    v1234.TFX.RunActive1.Enabled = false;
                    v1234.TFX.RunActive2:Emit(1);
                    v1234.TFX.Flare:Emit(1);
                    v1234.TFX.Boom:Emit(random(24, 36));
                    v1219:Destroy();
                    task.wait(2);
                    v1234:Destroy();
                    return;
                elseif v201 == "Baublify" then
                    local v1238 = math.random();
                    local v1239 = v1238 < 0.067 and "gold" or v1238 < 0.333 and "red" or "blue";
                    local v1240 = deathpack[v1239 .. "Bauble"]:Clone();
                    local l_Sound_4 = v1240.Sound;
                    local l_Size_3 = v1240.Size;
                    v1240.Size = v1240.Size / 20;
                    v1240.CFrame = l_HumanoidRootPart_0.CFrame;
                    v1240.Parent = v205;
                    pcall(function() --[[ Line: 4060 ]]
                        -- upvalues: v1240 (copy)
                        v1240.CollisionGroup = "p1";
                    end);
                    ts:Create(v1240, TweenInfo.new(0.4), {
                        Size = l_Size_3
                    }):Play();
                    for _, v1244 in next, v205:GetChildren() do
                        do
                            local l_v1244_0 = v1244;
                            if l_v1244_0:IsA("BasePart") and l_v1244_0 ~= l_HumanoidRootPart_0 and l_v1244_0 ~= v1240 then
                                local v1246 = l_HumanoidRootPart_0.Position - l_v1244_0.Position;
                                ts:Create(l_v1244_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                    Size = l_v1244_0.Size / 20, 
                                    CFrame = l_v1244_0.CFrame + v1246
                                }):Play();
                                task.delay(0.4, function() --[[ Line: 4068 ]]
                                    -- upvalues: l_v1244_0 (ref)
                                    l_v1244_0:Destroy();
                                end);
                            elseif l_v1244_0.Name == "capem" then
                                l_v1244_0 = l_v1244_0.Cape;
                                local v1247 = l_HumanoidRootPart_0.Position - l_v1244_0.Position;
                                ts:Create(l_v1244_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                    Size = l_v1244_0.Size / 20, 
                                    CFrame = l_v1244_0.CFrame + v1247
                                }):Play();
                                task.delay(0.4, function() --[[ Line: 4075 ]]
                                    -- upvalues: l_v1244_0 (ref)
                                    l_v1244_0:Destroy();
                                end);
                            elseif l_v1244_0:IsA("Accoutrement") or l_v1244_0:IsA("Tool") then
                                l_v1244_0 = l_v1244_0.Handle;
                                if l_v1244_0:IsA("MeshPart") then
                                    local v1248 = l_HumanoidRootPart_0.Position - l_v1244_0.Position;
                                    ts:Create(l_v1244_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                        Size = l_v1244_0.Size / 20, 
                                        CFrame = l_v1244_0.CFrame + v1248
                                    }):Play();
                                    task.delay(0.4, function() --[[ Line: 4083 ]]
                                        -- upvalues: l_v1244_0 (ref)
                                        l_v1244_0:Destroy();
                                    end);
                                elseif l_v1244_0 and l_v1244_0.Parent then
                                    local l_SpecialMesh_3 = l_v1244_0:FindFirstChildOfClass("SpecialMesh");
                                    local v1250 = l_HumanoidRootPart_0.Position - l_v1244_0.Position;
                                    ts:Create(l_v1244_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                        CFrame = l_v1244_0.CFrame + v1250
                                    }):Play();
                                    if l_SpecialMesh_3 and l_SpecialMesh_3.Parent then
                                        ts:Create(l_SpecialMesh_3, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                            Scale = Vector3.new()
                                        }):Play();
                                    end;
                                    task.delay(0.4, function() --[[ Line: 4093 ]]
                                        -- upvalues: l_v1244_0 (ref)
                                        l_v1244_0:Destroy();
                                    end);
                                end;
                            end;
                        end;
                    end;
                    task.wait(0.4);
                    v1240.Touched:Connect(function(_) --[[ Line: 4100 ]]
                        -- upvalues: v1240 (copy), l_Sound_4 (copy)
                        local l_Magnitude_0 = v1240.Velocity.Magnitude;
                        if l_Magnitude_0 > 5 then
                            local v1253 = l_Sound_4:Clone();
                            v1253.SoundGroup = game.SoundService.Mute;
                            v1253.PlaybackSpeed = 1.8 + l_Magnitude_0 / 250 + math.random() * 0.1;
                            v1253.Volume = l_Magnitude_0 / 450;
                            v1253.Playing = true;
                            v1253.Parent = v1240;
                            debris:AddItem(v1253, 0.6);
                        end;
                    end);
                    v1240.Velocity = Vector3.new(0, -75, 0, 0);
                    v1240.Anchored = false;
                    if v200 == me and workspace.CurrentCamera.CameraType == Enum.CameraType.Custom then
                        workspace.CurrentCamera.CameraSubject = v1240;
                    end;
                    v200.CharacterAdded:Wait();
                    v1240:Destroy();
                    return;
                elseif v201 == "Eggify" then
                    local v1254 = deathpack.egg:Clone();
                    local l_Size_4 = v1254.Size;
                    v1254.Size = v1254.Size / 20;
                    v1254.CFrame = l_HumanoidRootPart_0.CFrame;
                    v1254.Parent = v205;
                    pcall(function() --[[ Line: 4125 ]]
                        -- upvalues: v1254 (copy)
                        v1254.CollisionGroup = "p1";
                    end);
                    ts:Create(v1254, TweenInfo.new(0.4), {
                        Size = l_Size_4
                    }):Play();
                    for _, v1257 in next, v205:GetChildren() do
                        do
                            local l_v1257_0 = v1257;
                            if l_v1257_0:IsA("BasePart") and l_v1257_0 ~= l_HumanoidRootPart_0 and l_v1257_0 ~= v1254 then
                                local v1259 = l_HumanoidRootPart_0.Position - l_v1257_0.Position;
                                ts:Create(l_v1257_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                    Size = l_v1257_0.Size / 20, 
                                    CFrame = l_v1257_0.CFrame + v1259
                                }):Play();
                                task.delay(0.4, function() --[[ Line: 4133 ]]
                                    -- upvalues: l_v1257_0 (ref)
                                    l_v1257_0:Destroy();
                                end);
                            elseif l_v1257_0.Name == "capem" then
                                l_v1257_0 = l_v1257_0.Cape;
                                local v1260 = l_HumanoidRootPart_0.Position - l_v1257_0.Position;
                                ts:Create(l_v1257_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                    Size = l_v1257_0.Size / 20, 
                                    CFrame = l_v1257_0.CFrame + v1260
                                }):Play();
                                task.delay(0.4, function() --[[ Line: 4140 ]]
                                    -- upvalues: l_v1257_0 (ref)
                                    l_v1257_0:Destroy();
                                end);
                            elseif l_v1257_0:IsA("Accoutrement") or l_v1257_0:IsA("Tool") then
                                l_v1257_0 = l_v1257_0.Handle;
                                if l_v1257_0:IsA("MeshPart") then
                                    local v1261 = l_HumanoidRootPart_0.Position - l_v1257_0.Position;
                                    ts:Create(l_v1257_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                        Size = l_v1257_0.Size / 20, 
                                        CFrame = l_v1257_0.CFrame + v1261
                                    }):Play();
                                    task.delay(0.4, function() --[[ Line: 4148 ]]
                                        -- upvalues: l_v1257_0 (ref)
                                        l_v1257_0:Destroy();
                                    end);
                                elseif l_v1257_0 and l_v1257_0.Parent then
                                    local l_SpecialMesh_4 = l_v1257_0:FindFirstChildOfClass("SpecialMesh");
                                    local v1263 = l_HumanoidRootPart_0.Position - l_v1257_0.Position;
                                    ts:Create(l_v1257_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                        CFrame = l_v1257_0.CFrame + v1263
                                    }):Play();
                                    if l_SpecialMesh_4 and l_SpecialMesh_4.Parent then
                                        ts:Create(l_SpecialMesh_4, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                            Scale = Vector3.new()
                                        }):Play();
                                    end;
                                    task.delay(0.4, function() --[[ Line: 4158 ]]
                                        -- upvalues: l_v1257_0 (ref)
                                        l_v1257_0:Destroy();
                                    end);
                                end;
                            end;
                        end;
                    end;
                    task.wait(0.4);
                    v1254.Velocity = Vector3.new(0, -75, 0, 0);
                    v1254.Anchored = false;
                    if v200 == me and workspace.CurrentCamera.CameraType == Enum.CameraType.Custom then
                        workspace.CurrentCamera.CameraSubject = v1254;
                    end;
                    v200.CharacterAdded:Wait();
                    v1254:Destroy();
                    return;
                elseif v201 == "Avalanche" then
                    local l_bodyparts_0 = v202.bodyparts;
                    local v1265 = deathpack.Snowfall:Clone();
                    local l_v1265_Children_0 = v1265:GetChildren();
                    local v1267 = {};
                    for _, v1269 in next, l_v1265_Children_0 do
                        if v1269 ~= v1265.PrimaryPart then
                            v1267[v1269] = v1265.PrimaryPart.CFrame:ToObjectSpace(v1269.CFrame);
                            v1269.ParticleEmitter.Enabled = true;
                        end;
                    end;
                    v1265.PrimaryPart.ParticleEmitter.Enabled = true;
                    v1265.PrimaryPart.CFrame = cfn(l_HumanoidRootPart_0.Position + Vector3.new(0, 21, 0, 0));
                    for v1270, v1271 in next, v1267 do
                        v1270.CFrame = v1265.PrimaryPart.CFrame * v1271;
                    end;
                    v1265.Parent = workspace.Stuff;
                    debris:AddItem(v1265, 10);
                    task.spawn(function() --[[ Line: 4192 ]]
                        -- upvalues: v1265 (copy), l_HumanoidRootPart_0 (copy), v1267 (copy)
                        local _ = 0.35;
                        local v1273 = 0;
                        local v1274 = 0;
                        while v1274 < 1 do
                            v1274 = min(1, v1274 + v1273 / 0.35);
                            v1265.PrimaryPart.CFrame = cfn(l_HumanoidRootPart_0.Position + Vector3.new(0, (1 - v1274) * 21 + -1, 0));
                            for v1275, v1276 in next, v1267 do
                                v1275.CFrame = v1265.PrimaryPart.CFrame * v1276;
                            end;
                            v1273 = hb:Wait();
                        end;
                        v1265.PrimaryPart.Attachment.ParticleEmitter:Emit(40);
                    end);
                    task.wait(0.25);
                    task.delay(0, function() --[[ Line: 4207 ]]
                        -- upvalues: v1265 (copy)
                        v1265.PrimaryPart.hit.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                        v1265.PrimaryPart.hit:Play();
                    end);
                    for _, v1278 in next, l_bodyparts_0 do
                        do
                            local l_v1278_0 = v1278;
                            if l_v1278_0:IsA("BasePart") and l_v1278_0 ~= l_HumanoidRootPart_0 then
                                local v1280 = l_v1278_0.CFrame + Vector3.new(0, -4, 0, 0);
                                ts:Create(l_v1278_0, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                    Size = Vector3.new(l_v1278_0.Size.X / 20, l_v1278_0.Size.Y / 20, l_v1278_0.Size.Z / 20), 
                                    CFrame = v1280
                                }):Play();
                                if l_v1278_0.Name ~= "Head" then
                                    task.delay(0.4, function() --[[ Line: 4219 ]]
                                        -- upvalues: l_v1278_0 (ref)
                                        l_v1278_0:Destroy();
                                    end);
                                else
                                    task.delay(0.4, function() --[[ Line: 4223 ]]
                                        -- upvalues: l_v1278_0 (ref)
                                        l_v1278_0.Transparency = 1;
                                        for _, v1282 in pairs(l_v1278_0:GetChildren()) do
                                            if v1282:IsA("Decal") then
                                                v1282:Destroy();
                                            end;
                                        end;
                                    end);
                                end;
                            elseif l_v1278_0.Name == "capem" then
                                l_v1278_0 = l_v1278_0.Cape;
                                local v1283 = l_v1278_0.CFrame + Vector3.new(0, -4, 0, 0);
                                ts:Create(l_v1278_0, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                    Size = Vector3.new(l_v1278_0.Size.X / 20, l_v1278_0.Size.Y / 20, l_v1278_0.Size.Z / 20), 
                                    CFrame = v1283
                                }):Play();
                                task.delay(0.4, function() --[[ Line: 4237 ]]
                                    -- upvalues: l_v1278_0 (ref)
                                    l_v1278_0:Destroy();
                                end);
                            elseif l_v1278_0:IsA("Accoutrement") or l_v1278_0:IsA("Tool") then
                                l_v1278_0 = l_v1278_0.Handle;
                                local v1284 = l_v1278_0.CFrame + Vector3.new(0, -4, 0, 0);
                                if l_v1278_0:IsA("MeshPart") then
                                    ts:Create(l_v1278_0, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                        Size = Vector3.new(l_v1278_0.Size.X / 20, l_v1278_0.Size.Y / 20, l_v1278_0.Size.Z / 20), 
                                        CFrame = v1284
                                    }):Play();
                                elseif l_v1278_0 and l_v1278_0.Parent then
                                    local l_SpecialMesh_5 = l_v1278_0:FindFirstChildOfClass("SpecialMesh");
                                    ts:Create(l_v1278_0, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                        CFrame = v1284
                                    }):Play();
                                    if l_SpecialMesh_5 and l_SpecialMesh_5.Parent then
                                        ts:Create(l_SpecialMesh_5, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                            Scale = Vector3.new(l_SpecialMesh_5.Scale.X / 20, l_SpecialMesh_5.Scale.Y / 20, l_SpecialMesh_5.Scale.Z / 20)
                                        }):Play();
                                    end;
                                end;
                                task.delay(0.4, function() --[[ Line: 4253 ]]
                                    -- upvalues: l_v1278_0 (ref)
                                    l_v1278_0:Destroy();
                                end);
                            end;
                        end;
                    end;
                    task.wait(1.8);
                    task.spawn(function() --[[ Line: 4262 ]]
                        -- upvalues: v1265 (copy), v1267 (copy), l_v1265_Children_0 (copy)
                        local l_clamp_0 = math.clamp;
                        local v1287 = {
                            [v1265.PrimaryPart] = {
                                v1265.PrimaryPart.Size, 
                                v1265.PrimaryPart.CFrame
                            }
                        };
                        for v1288, _ in next, v1267 do
                            v1287[v1288] = {
                                v1288.Size, 
                                v1288.CFrame
                            };
                        end;
                        local l_outSine_0 = eas.outSine;
                        local _ = 1.2;
                        local v1292 = 0;
                        local v1293 = 0;
                        while v1293 < 1 do
                            v1293 = min(1, v1293 + v1292 / 1.2);
                            local v1294 = 1 - l_outSine_0(v1293, 0, 1, 1);
                            for _, v1296 in next, l_v1265_Children_0 do
                                v1296.ParticleEmitter.Enabled = false;
                                v1296.CFrame = v1287[v1296][2] - v3n(0, (1 - v1294) * 1.5, 0);
                                v1296.Transparency = l_clamp_0((v1293 - 0.25) / 0.75, 0, 1);
                            end;
                            v1292 = hb:Wait();
                        end;
                        v1265:Destroy();
                    end);
                    return;
                elseif v201 == "Spaghettificate" then
                    local l_bodyparts_1 = v202.bodyparts;
                    local v1298 = deathpack.Blackhole:Clone();
                    v1298.Size = UDim2.new(0, 0, 0, 0);
                    local l_ImageLabel_1 = v1298.ImageLabel;
                    l_ImageLabel_1.Visible = true;
                    task.spawn(function() --[[ Line: 4292 ]]
                        -- upvalues: l_ImageLabel_1 (copy)
                        local v1300 = 0;
                        while l_ImageLabel_1.Parent do
                            local l_l_ImageLabel_1_0 = l_ImageLabel_1;
                            l_l_ImageLabel_1_0.Rotation = l_l_ImageLabel_1_0.Rotation + v1300 * 90;
                            v1300 = hb:Wait();
                        end;
                    end);
                    local l_Part_2 = Instance.new("Part");
                    l_Part_2.Name = "bh";
                    l_Part_2.Anchored = true;
                    l_Part_2.CanCollide = false;
                    l_Part_2.CanTouch = false;
                    l_Part_2.CanQuery = false;
                    l_Part_2.Size = Vector3.new(1, 1, 1, 0);
                    l_Part_2.Transparency = 1;
                    l_Part_2.CFrame = v202.rootCF + Vector3.new(0, 10, 0, 0);
                    local _ = Instance.new("Attachment", l_Part_2);
                    local v1304 = deathpack.bheffect:Clone();
                    v1304.Enabled = true;
                    v1304.Parent = l_Part_2;
                    local v1305 = deathpack.bhsound:Clone();
                    v1305.Playing = true;
                    v1305.Parent = l_Part_2;
                    v1298.Parent = l_Part_2;
                    l_Part_2.Parent = workspace;
                    debris:AddItem(l_Part_2, 10);
                    task.spawn(function() --[[ Line: 4319 ]]
                        -- upvalues: v1298 (copy), v1304 (copy)
                        local l_outSine_1 = eas.outSine;
                        local _ = 0.75;
                        local v1308 = 0;
                        local v1309 = 0;
                        while v1309 < 1 do
                            v1309 = min(1, v1309 + v1308 / 0.75);
                            local v1310 = l_outSine_1(v1309, 0, 1, 1);
                            v1298.Size = UDim2.new(v1310 * 7, 0, v1310 * 7, 0);
                            v1304.Size = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 4.5 * v1310, 0.5), 
                                NumberSequenceKeypoint.new(1, 4.5 * v1310, 0.5)
                            });
                            v1308 = hb:Wait();
                        end;
                    end);
                    task.wait(0.5);
                    local v1311 = 1.5 / #l_bodyparts_1;
                    for _, v1313 in next, l_bodyparts_1 do
                        do
                            local l_v1313_0 = v1313;
                            if l_v1313_0:IsA("BasePart") and l_v1313_0 ~= l_HumanoidRootPart_0 then
                                local v1315 = l_Part_2.Position - l_v1313_0.Position;
                                local v1316 = CFrame.new(l_v1313_0.Position + v1315, l_v1313_0.Position + v1315 + v1315.Unit) * CFrame.Angles(-1.5707963267948966, math.rad(l_v1313_0.Orientation.Y), 0);
                                ts:Create(l_v1313_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                    Size = Vector3.new(l_v1313_0.Size.X / 20, l_v1313_0.Size.Y * 3, l_v1313_0.Size.Z / 20), 
                                    CFrame = v1316
                                }):Play();
                                if l_v1313_0.Name ~= "Head" then
                                    task.delay(0.4, function() --[[ Line: 4340 ]]
                                        -- upvalues: l_v1313_0 (ref)
                                        l_v1313_0:Destroy();
                                    end);
                                else
                                    task.delay(0.4, function() --[[ Line: 4344 ]]
                                        -- upvalues: l_v1313_0 (ref)
                                        l_v1313_0.Transparency = 1;
                                        for _, v1318 in pairs(l_v1313_0:GetChildren()) do
                                            if v1318:IsA("Decal") then
                                                v1318:Destroy();
                                            end;
                                        end;
                                    end);
                                end;
                            elseif l_v1313_0.Name == "capem" then
                                l_v1313_0 = l_v1313_0.Cape;
                                local v1319 = l_Part_2.Position - l_v1313_0.Position;
                                local v1320 = CFrame.new(l_v1313_0.Position + v1319, l_v1313_0.Position + v1319 + v1319.Unit) * CFrame.Angles(-1.5707963267948966, math.rad(l_v1313_0.Orientation.Y), 0);
                                ts:Create(l_v1313_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                    Size = Vector3.new(l_v1313_0.Size.X / 20, l_v1313_0.Size.Y * 3, l_v1313_0.Size.Z / 20), 
                                    CFrame = v1320
                                }):Play();
                                task.delay(0.4, function() --[[ Line: 4358 ]]
                                    -- upvalues: l_v1313_0 (ref)
                                    l_v1313_0:Destroy();
                                end);
                            elseif l_v1313_0:IsA("Accoutrement") or l_v1313_0:IsA("Tool") then
                                l_v1313_0 = l_v1313_0.Handle;
                                local v1321 = l_Part_2.Position - l_v1313_0.Position;
                                local v1322 = CFrame.new(l_v1313_0.Position + v1321, l_v1313_0.Position + v1321 + v1321.Unit) * CFrame.Angles(-1.5707963267948966, math.rad(l_v1313_0.Orientation.Y), 0);
                                if l_v1313_0:IsA("MeshPart") then
                                    ts:Create(l_v1313_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                        Size = Vector3.new(l_v1313_0.Size.X / 20, l_v1313_0.Size.Y * 3, l_v1313_0.Size.Z / 20), 
                                        CFrame = v1322
                                    }):Play();
                                elseif l_v1313_0 and l_v1313_0.Parent then
                                    local l_SpecialMesh_6 = l_v1313_0:FindFirstChildOfClass("SpecialMesh");
                                    ts:Create(l_v1313_0, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                        CFrame = v1322
                                    }):Play();
                                    if l_SpecialMesh_6 and l_SpecialMesh_6.Parent then
                                        ts:Create(l_SpecialMesh_6, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                            Scale = Vector3.new(l_SpecialMesh_6.Scale.X / 20, l_SpecialMesh_6.Scale.Y * 3, l_SpecialMesh_6.Scale.Z / 20)
                                        }):Play();
                                    end;
                                end;
                                task.delay(0.4, function() --[[ Line: 4374 ]]
                                    -- upvalues: l_v1313_0 (ref)
                                    l_v1313_0:Destroy();
                                end);
                            end;
                            task.wait(v1311);
                        end;
                    end;
                    task.wait(0.5);
                    task.spawn(function() --[[ Line: 4383 ]]
                        -- upvalues: v1298 (copy), v1304 (copy), l_Part_2 (copy)
                        local l_inSine_0 = eas.inSine;
                        local _ = 1;
                        local v1326 = 0;
                        local v1327 = 0;
                        while v1327 < 1 do
                            v1327 = min(1, v1327 + v1326 / 1);
                            local v1328 = 1 - l_inSine_0(v1327, 0, 1, 1);
                            v1298.Size = UDim2.new(v1328 * 7, 0, v1328 * 7, 0);
                            v1304.Size = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 4.5 * v1328, 0.5), 
                                NumberSequenceKeypoint.new(1, 4.5 * v1328, 0.5)
                            });
                            v1326 = hb:Wait();
                        end;
                        l_Part_2:Destroy();
                    end);
                    return;
                elseif v201 == "Abduct" then
                    local l_bodyparts_2 = v202.bodyparts;
                    local v1330 = random() > 0.5 and 1 or 0;
                    local v1331 = v1330 > 0 and 0 or 1;
                    local v1332 = random() > 0.5 and 1 or -1;
                    local v1333 = v202.rootCF.Position + v3n(30 * v1330 * v1332, 36, 30 * v1331 * v1332);
                    local v1334 = v202.rootCF.Position + v3n(0, 9, 0);
                    local v1335 = v202.rootCF.Position + v3n(-30 * v1330 * v1332, 36, -30 * v1331 * v1332);
                    local v1336 = deathpack.ufo:Clone();
                    local l_saucer_0 = v1336.saucer;
                    l_saucer_0.sound.Playing = true;
                    local l_beam_0 = v1336.beam;
                    local l_Beam_0 = l_beam_0.Beam;
                    local l_Emitter_0 = l_beam_0.B.Emitter;
                    local v1341 = l_saucer_0.CFrame:ToObjectSpace(l_beam_0.CFrame);
                    l_saucer_0.CFrame = cfn(v1333);
                    l_beam_0.CFrame = l_saucer_0.CFrame * v1341;
                    v1336.Parent = workspace;
                    debris:AddItem(v1336, 10);
                    local v1342 = TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                    local v1343 = TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                    ts:Create(l_saucer_0, v1342, {
                        CFrame = cfn(v1334)
                    }):Play();
                    ts:Create(l_beam_0, v1342, {
                        CFrame = cfn(v1334) * v1341
                    }):Play();
                    task.wait(0.375);
                    task.spawn(function() --[[ Line: 4426 ]]
                        -- upvalues: l_beam_0 (copy), l_Emitter_0 (copy), l_Beam_0 (copy)
                        local _ = 0.4;
                        local v1345 = 0;
                        local v1346 = 0;
                        while v1346 < 1 do
                            v1346 = min(1, v1346 + v1345 / 0.4);
                            l_beam_0.Transparency = 1 - v1346 * 0.2;
                            l_Emitter_0.Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1 - v1346 * 0.4), 
                                NumberSequenceKeypoint.new(1, 1 - v1346 * 0.4)
                            });
                            l_Beam_0.Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1), 
                                NumberSequenceKeypoint.new(1, 1 - v1346)
                            });
                            v1345 = hb:Wait();
                        end;
                    end);
                    task.wait(0.2);
                    for _, v1348 in next, l_bodyparts_2 do
                        do
                            local l_v1348_0 = v1348;
                            if l_v1348_0:IsA("BasePart") and l_v1348_0 ~= l_HumanoidRootPart_0 then
                                local v1350 = v1334 - l_v1348_0.Position;
                                ts:Create(l_v1348_0, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                    Size = l_v1348_0.Size / 20, 
                                    CFrame = l_v1348_0.CFrame + v1350
                                }):Play();
                                if l_v1348_0.Name ~= "Head" then
                                    task.delay(0.25, function() --[[ Line: 4444 ]]
                                        -- upvalues: l_v1348_0 (ref)
                                        l_v1348_0:Destroy();
                                    end);
                                else
                                    task.delay(0.25, function() --[[ Line: 4448 ]]
                                        -- upvalues: l_v1348_0 (ref)
                                        l_v1348_0.Transparency = 1;
                                        for _, v1352 in pairs(l_v1348_0:GetChildren()) do
                                            if v1352:IsA("Decal") then
                                                v1352:Destroy();
                                            end;
                                        end;
                                    end);
                                end;
                            elseif l_v1348_0.Name == "capem" then
                                l_v1348_0 = l_v1348_0.Cape;
                                local v1353 = v1334 - l_v1348_0.Position;
                                ts:Create(l_v1348_0, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                    Size = l_v1348_0.Size / 20, 
                                    CFrame = l_v1348_0.CFrame + v1353
                                }):Play();
                                task.delay(0.25, function() --[[ Line: 4461 ]]
                                    -- upvalues: l_v1348_0 (ref)
                                    l_v1348_0:Destroy();
                                end);
                            elseif l_v1348_0:IsA("Accoutrement") or l_v1348_0:IsA("Tool") then
                                l_v1348_0 = l_v1348_0.Handle;
                                if l_v1348_0:IsA("MeshPart") then
                                    local v1354 = v1334 - l_v1348_0.Position;
                                    ts:Create(l_v1348_0, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                        Size = l_v1348_0.Size / 20, 
                                        CFrame = l_v1348_0.CFrame + v1354
                                    }):Play();
                                    task.delay(0.25, function() --[[ Line: 4469 ]]
                                        -- upvalues: l_v1348_0 (ref)
                                        l_v1348_0:Destroy();
                                    end);
                                elseif l_v1348_0 and l_v1348_0.Parent then
                                    local l_SpecialMesh_7 = l_v1348_0:FindFirstChildOfClass("SpecialMesh");
                                    local v1356 = v1334 - l_v1348_0.Position;
                                    ts:Create(l_v1348_0, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                        CFrame = l_v1348_0.CFrame + v1356
                                    }):Play();
                                    if l_SpecialMesh_7 and l_SpecialMesh_7.Parent then
                                        ts:Create(l_SpecialMesh_7, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                            Scale = Vector3.new()
                                        }):Play();
                                    end;
                                    task.delay(0.25, function() --[[ Line: 4479 ]]
                                        -- upvalues: l_v1348_0 (ref)
                                        l_v1348_0:Destroy();
                                    end);
                                end;
                            end;
                        end;
                    end;
                    task.wait(0.25);
                    task.spawn(function() --[[ Line: 4488 ]]
                        -- upvalues: l_beam_0 (copy), l_Emitter_0 (copy), l_Beam_0 (copy)
                        local _ = 0.2;
                        local v1358 = 0;
                        local v1359 = 0;
                        while v1359 < 1 do
                            v1359 = min(1, v1359 + v1358 / 0.2);
                            l_beam_0.Transparency = v1359 * 0.2 + 0.8;
                            l_Emitter_0.Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, v1359 * 0.4 + 0.6), 
                                NumberSequenceKeypoint.new(1, v1359 * 0.4 + 0.6)
                            });
                            l_Beam_0.Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1), 
                                NumberSequenceKeypoint.new(1, v1359)
                            });
                            v1358 = hb:Wait();
                        end;
                    end);
                    task.wait(0.16666666666666666);
                    ts:Create(l_saucer_0, v1343, {
                        CFrame = cfn(v1335)
                    }):Play();
                    ts:Create(l_beam_0, v1343, {
                        CFrame = cfn(v1335) * v1341
                    }):Play();
                    task.wait(0.4);
                    v1336:Destroy();
                    return;
                elseif v201 == "Coffin" then
                    local l_Humanoid_9 = v205:FindFirstChild("Humanoid");
                    local v1361 = l_Humanoid_9.RigType == Enum.HumanoidRigType.R15 and l_Humanoid_9.HipHeight + l_Humanoid_9.BodyHeightScale.Value or 3;
                    local v1362 = lcm(v200, nil);
                    local _ = v1362.Humanoid;
                    local l_HumanoidRootPart_29 = v1362.HumanoidRootPart;
                    pcall(function() --[[ Line: 4513 ]]
                        -- upvalues: v1362 (copy)
                        for _, v1366 in next, v1362:GetDescendants() do
                            if v1366:IsA("BasePart") then
                                v1366.CollisionGroup = "p2";
                            end;
                        end;
                    end);
                    local v1367 = 0;
                    local v1368 = {};
                    pcall(function() --[[ Line: 4522 ]]
                        -- upvalues: v1362 (copy), v202 (copy), v1367 (ref), v1368 (copy)
                        for _, v1370 in next, v1362:GetDescendants() do
                            if v1370:IsA("BasePart") then
                                v1370.CollisionGroup = "p2";
                                v1370.CanCollide = false;
                                if v1370.Parent == v1362 then
                                    local v1371 = nil;
                                    for _, v1373 in next, v202.bodyparts do
                                        if v1373.Name == v1370.Name then
                                            v1371 = v1373;
                                            break;
                                        end;
                                    end;
                                    if v1371 then
                                        v1370.CFrame = v1371.CFrame;
                                    end;
                                end;
                                v1367 = v1367 + v1370:GetMass();
                                v1368[#v1368 + 1] = v1370;
                            elseif v1370:IsA("Motor6D") then
                                v1370.Enabled = false;
                            end;
                        end;
                    end);
                    local v1374 = v1362.Humanoid.RigType == Enum.HumanoidRigType.R6;
                    local _ = l_HumanoidRootPart_29.CFrame.LookVector;
                    l_HumanoidRootPart_29.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                    build(v1362.Humanoid);
                    l_HumanoidRootPart_29.Anchored = true;
                    for _, v1377 in next, v202.bodyparts do
                        if v1377.Name == "capem" then
                            v1377.Cape.Transparency = 1;
                            if v1377.Cape:FindFirstChildWhichIsA("SurfaceGui") then
                                v1377.Cape:FindFirstChildWhichIsA("SurfaceGui"):Destroy();
                            end;
                        elseif v1377:IsA("BasePart") then
                            for _, v1379 in pairs(v1377:GetChildren()) do
                                if v1379:IsA("Decal") then
                                    v1379:Destroy();
                                end;
                            end;
                            v1377.Transparency = 1;
                        elseif (v1377:IsA("Accoutrement") or v1377:IsA("Tool")) and v1377:FindFirstChild("Handle") then
                            v1377.Handle.Transparency = 1;
                        end;
                    end;
                    v1362.Parent = workspace.Ragdolls;
                    debris:AddItem(v1362, respawnTime * 2);
                    local v1380 = v3n(0, 0, 0);
                    local v1381 = deathpack.Coffin:Clone();
                    local v1382 = v1381.PrimaryPart.Size.X / 2 + 0.75;
                    local v1383 = -l_HumanoidRootPart_29.CFrame.LookVector;
                    local v1384 = v3n(v202.rootCF.Position.X, v202.rootCF.Position.Y - v1361 + v1382, v202.rootCF.Position.Z);
                    local v1385 = cfn(v1384 + v1383 * 2.5 + v1380, v1384) * cfa(rad(16.875), rad(0), rad(90));
                    for _, v1387 in pairs(v1381:GetDescendants()) do
                        if v1387:IsA("BasePart") then
                            v1387.CollisionGroup = "p1";
                            v1387.CanCollide = false;
                        end;
                    end;
                    v1381.CaseCollision.CanCollide = true;
                    v1381.CaseCollision.CollisionGroup = "p2";
                    v1381.CaseCollision.Anchored = true;
                    v1381.Lid.LidCollision.CanCollide = true;
                    v1381.Lid.LidCollision.CollisionGroup = "p2";
                    v1381.Case.Anchored = true;
                    local l_WeldConstraint_0 = Instance.new("WeldConstraint");
                    l_WeldConstraint_0.Parent = v1381.Case;
                    l_WeldConstraint_0.Part0 = v1381.Lid.Lid;
                    l_WeldConstraint_0.Part1 = v1381.LidWeld;
                    local l_WeldConstraint_1 = Instance.new("WeldConstraint");
                    l_WeldConstraint_1.Parent = v1381.Lid.LidCollision;
                    l_WeldConstraint_1.Part0 = v1381.Lid.LidCollision;
                    l_WeldConstraint_1.Part1 = v1381.Lid.Lid;
                    local l_WeldConstraint_2 = Instance.new("WeldConstraint");
                    l_WeldConstraint_2.Parent = v1381.Lid.LidDecor;
                    l_WeldConstraint_2.Part0 = v1381.Lid.LidDecor;
                    l_WeldConstraint_2.Part1 = v1381.Lid.Lid;
                    local l_WeldConstraint_3 = Instance.new("WeldConstraint");
                    l_WeldConstraint_3.Parent = v1381.Lid.Skull;
                    l_WeldConstraint_3.Part0 = v1381.Lid.Skull;
                    l_WeldConstraint_3.Part1 = v1381.Lid.Lid;
                    v1381:PivotTo(v1385);
                    v1381.Lid:PivotTo(v1381.Lid.PrimaryPart:GetPivot() * cfa(rad(-135), 0, 0));
                    v1381.Parent = game.Workspace.Stuff;
                    debris:AddItem(v1381, respawnTime * 1.5);
                    local v1392 = TweenInfo.new(respawnTime / 12.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                    for _, v1394 in pairs(v1381:GetDescendants()) do
                        if v1394:IsA("BasePart") and v1394.Name ~= "CharacterPos" and v1394.Name ~= "LidWeld" and v1394.Name ~= "CaseCollision" and v1394.Name ~= "LidCollision" then
                            v1394.Transparency = 1;
                            ts:Create(v1394, v1392, {
                                Transparency = 0
                            }):Play();
                        end;
                    end;
                    local v1395 = v1374 and {
                        v1362.Head.FaceCenterAttachment
                    } or {
                        v1362.Head.FaceCenterAttachment
                    };
                    local v1396 = v1395[math.random(1, #v1395)];
                    local v1397 = deathpack.CoffinBoost:Clone();
                    v1397.CanCollide = false;
                    v1397.CFrame = v1362.HumanoidRootPart.CFrame + Vector3.new(0, 7.5, 0, 0);
                    v1397.CollisionGroup = "p1";
                    local v1398 = Instance.new("VectorForce", v1397);
                    v1398.Force = script.vf.Value * -1 / 2.5;
                    v1398.RelativeTo = Enum.ActuatorRelativeTo.World;
                    v1398.Attachment0 = v1397.Bottom;
                    v1398.Enabled = true;
                    local v1399 = Instance.new("AlignOrientation", v1397);
                    v1399.Mode = Enum.OrientationAlignmentMode.OneAttachment;
                    v1399.MaxTorque = script.ao.Value;
                    v1399.ReactionTorqueEnabled = true;
                    v1399.Responsiveness = script.r.Value * 100;
                    v1399.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0, 0), l_HumanoidRootPart_29.CFrame.RightVector, (Vector3.new(0, 1, 0, 0)));
                    v1399.Attachment0 = v1397.Bottom;
                    v1399.Enabled = true;
                    local v1400 = Instance.new("Weld", v1397);
                    v1400.Part0 = v1397;
                    v1400.C0 = v1397.Bottom.CFrame;
                    v1400.Part1 = v1396.Parent;
                    v1400.C1 = v1396.CFrame;
                    v1397.Anchored = false;
                    v1397.CustomPhysicalProperties = PhysicalProperties.new(1, 0, 0, 0, 0);
                    v1397.CFrame = v1362.HumanoidRootPart.CFrame * CFrame.Angles(90, 0, 0) + Vector3.new(0, 1.5, 0, 0);
                    v1397.Parent = v1362;
                    v1397.Anchored = true;
                    v1397.Transparency = 0;
                    task.wait(respawnTime / 12.5);
                    l_HumanoidRootPart_29.Anchored = false;
                    local l_CFrameValue_0 = Instance.new("CFrameValue");
                    local v1402 = nil;
                    v1402 = l_CFrameValue_0.Changed:Connect(function(v1403) --[[ Line: 4677 ]]
                        -- upvalues: v1397 (copy)
                        v1397:PivotTo(v1403);
                    end);
                    l_CFrameValue_0.Value = v1397:GetPivot();
                    local v1404 = TweenInfo.new(respawnTime / 4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                    local v1405 = ts:Create(l_CFrameValue_0, v1404, {
                        Value = v1381.CharacterPos.CFrame
                    });
                    v1405:Play();
                    local v1406 = nil;
                    v1406 = v1405.Completed:Connect(function() --[[ Line: 4686 ]]
                        -- upvalues: v1406 (ref), v200 (copy), v1381 (copy)
                        v1406:Disconnect();
                        v1406 = nil;
                        if v200 == me and workspace.CurrentCamera.CameraType == Enum.CameraType.Custom then
                            workspace.CurrentCamera.CameraSubject = v1381.CharacterPos;
                        end;
                    end);
                    v1381.Lid.Lid.Close.SoundGroup = game.SoundService.Mute;
                    v1381.Lid.Lid.Close:Play();
                    task.delay(respawnTime / 6, function() --[[ Line: 4709 ]]
                        -- upvalues: v1362 (copy), v1406 (ref), v200 (copy), v1381 (copy)
                        local v1407 = TweenInfo.new(respawnTime / 12.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        for _, v1409 in pairs(v1362:GetDescendants()) do
                            if v1409:IsA("BasePart") or v1409:IsA("Decal") then
                                local v1410 = ts:Create(v1409, v1407, {
                                    Transparency = 1
                                });
                                v1410:Play();
                                local v1411 = nil;
                                do
                                    local l_v1411_0 = v1411;
                                    l_v1411_0 = v1410.Completed:Connect(function() --[[ Line: 4716 ]]
                                        -- upvalues: l_v1411_0 (ref), v1406 (ref), v200 (ref), v1381 (ref), v1362 (ref)
                                        l_v1411_0:Disconnect();
                                        l_v1411_0 = nil;
                                        if v1406 ~= nil then
                                            v1406:Disconnect();
                                            v1406 = nil;
                                        end;
                                        if v200 == me and workspace.CurrentCamera.CameraType == Enum.CameraType.Custom then
                                            workspace.CurrentCamera.CameraSubject = v1381.CharacterPos;
                                        end;
                                        v1362:Destroy();
                                    end);
                                end;
                            end;
                        end;
                    end);
                    local l_Pivot_0 = v1381.Lid.PrimaryPart:GetPivot();
                    local v1414 = v1381.Lid.PrimaryPart:GetPivot() * cfa(rad(135), 0, 0);
                    local v1415 = 0;
                    while v1415 < 0.5833333333333334 do
                        local v1416 = nil;
                        local _ = CFrame.new();
                        do
                            local l_v1416_0 = v1416;
                            l_v1416_0 = game:GetService("RunService").Heartbeat:Connect(function(v1419) --[[ Line: 4740 ]]
                                -- upvalues: v1415 (ref), v1381 (copy), l_Pivot_0 (copy), l_v1416_0 (ref)
                                v1415 = v1415 + v1419;
                                v1381.Lid:PivotTo(l_Pivot_0 * cfa(rad(math.clamp(v1415 / 35 * 60, 0, 1) * 135), 0, 0));
                                l_v1416_0:Disconnect();
                            end);
                            task.wait();
                        end;
                    end;
                    v1381.Lid:PivotTo(v1414);
                    l_WeldConstraint_0.Part1 = v1381.Case;
                    v1381.Case.CanCollide = false;
                    v1381.Lid.Lid.CanCollide = false;
                    v1381.Lid.LidDecor.CanCollide = false;
                    v1381.Lid.Skull.CanCollide = false;
                    v1381.CaseCollision:Destroy();
                    v1381.Lid.LidCollision:Destroy();
                    v1381.Case.Anchored = false;
                    v1381.Case.CanCollide = true;
                    v1381.Lid.Lid.CanCollide = true;
                    v1381.Lid.LidDecor.CanCollide = true;
                    v1381.Lid.Skull.CanCollide = true;
                    local l_Attachment_1 = Instance.new("Attachment");
                    l_Attachment_1.Parent = v1381.Case;
                    local l_AlignOrientation_1 = Instance.new("AlignOrientation");
                    l_AlignOrientation_1.Parent = v1381.Case;
                    l_AlignOrientation_1.Mode = Enum.OrientationAlignmentMode.OneAttachment;
                    l_AlignOrientation_1.Attachment0 = l_Attachment_1;
                    l_AlignOrientation_1.Responsiveness = 25;
                    l_AlignOrientation_1.CFrame = cfa(0, rad(v1381.Case.Orientation.Y), rad(0));
                    debris:AddItem(l_AlignOrientation_1, respawnTime / 3);
                    task.wait(respawnTime / 4.5);
                    v1381.Lid.Lid.ClockGong.SoundGroup = game.SoundService.Mute;
                    v1381.Lid.Lid.ClockGong:Play();
                    task.wait(respawnTime / 2.25);
                    local v1422 = TweenInfo.new(respawnTime / 12.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                    for _, v1424 in pairs(v1381:GetDescendants()) do
                        if v1424:IsA("BasePart") and v1424.Name ~= "CharacterPos" and v1424.Name ~= "LidWeld" and v1424.Name ~= "CaseCollision" and v1424.Name ~= "LidCollision" then
                            ts:Create(v1424, v1422, {
                                Transparency = 1
                            }):Play();
                        end;
                    end;
                    return;
                elseif v201 == "Spider" then
                    local v1425 = lcm(v200, nil);
                    local l_HumanoidRootPart_30 = v1425.HumanoidRootPart;
                    local v1427 = 0;
                    pcall(function() --[[ Line: 4796 ]]
                        -- upvalues: v1425 (copy), v1427 (ref)
                        for _, v1429 in next, v1425:GetDescendants() do
                            if v1429:IsA("BasePart") then
                                v1429.CollisionGroup = "p1";
                                v1427 = v1427 + v1429:GetMass();
                                warn(v1427);
                            end;
                        end;
                    end);
                    local v1430 = v1425.Humanoid.RigType == Enum.HumanoidRigType.R6;
                    l_HumanoidRootPart_30.CFrame = v203 or l_HumanoidRootPart_0.CFrame;
                    build(v1425.Humanoid);
                    l_HumanoidRootPart_30.Anchored = false;
                    v1425.Parent = workspace.Ragdolls;
                    for _, v1432 in next, v202.bodyparts do
                        if v1432.Name == "capem" then
                            v1432.Cape.Transparency = 1;
                            if v1432.Cape:FindFirstChildWhichIsA("SurfaceGui") then
                                v1432.Cape:FindFirstChildWhichIsA("SurfaceGui"):Destroy();
                            end;
                        elseif v1432:IsA("BasePart") then
                            for _, v1434 in pairs(v1432:GetChildren()) do
                                if v1434:IsA("Decal") then
                                    v1434:Destroy();
                                end;
                            end;
                            v1432.Transparency = 1;
                        elseif (v1432:IsA("Accoutrement") or v1432:IsA("Tool")) and v1432:FindFirstChild("Handle") then
                            v1432.Handle.Transparency = 1;
                        end;
                    end;
                    debris:AddItem(v1425, respawnTime * 2);
                    local v1435 = deathpack.Cobweb:Clone();
                    v1435.Position = l_HumanoidRootPart_30.Position + v3n(0, -2.709, 0);
                    v1435.Orientation = v3n(90, l_HumanoidRootPart_30.Orientation.Y + 315, 0);
                    v1435.CFrame = v1435.CFrame + v1435.CFrame.RightVector * -1 + v1435.CFrame.UpVector * -1;
                    v1435.Transparency = 1;
                    local l_Size_5 = v1435.Size;
                    v1435.Size = Vector3.new(0, 0, 0, 0);
                    v1435.Parent = workspace.Stuff;
                    debris:AddItem(v1435, respawnTime);
                    local v1437 = TweenInfo.new(respawnTime / 12.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                    ts:Create(v1435, v1437, {
                        Transparency = 0.25, 
                        Size = l_Size_5
                    }):Play();
                    v1435.WebShoot.Pitch = 1 + random() * 0.06;
                    v1435.WebShoot.SoundGroup = game.SoundService.Mute;
                    v1435.WebShoot:Play();
                    local v1438 = v1430 and {
                        v1425["Left Arm"].LeftGripAttachment, 
                        v1425["Right Arm"].RightGripAttachment, 
                        v1425["Left Leg"].LeftFootAttachment, 
                        v1425["Right Leg"].RightFootAttachment, 
                        v1425.Torso.BodyBackAttachment, 
                        v1425.Torso.WaistBackAttachment
                    } or {
                        v1425.LeftHand.LeftGripAttachment, 
                        v1425.RightHand.RightGripAttachment, 
                        v1425.LeftFoot.LeftAnkleRigAttachment, 
                        v1425.RightFoot.RightAnkleRigAttachment, 
                        v1425.UpperTorso.BodyBackAttachment, 
                        v1425.LowerTorso.WaistBackAttachment
                    };
                    local v1439 = v1438[math.random(1, #v1438)];
                    local v1440 = v3n(0, 2000, 0);
                    local v1441 = v3n(0, 30, 0);
                    local v1442 = v3n(0, 5, 0);
                    local v1443 = -l_HumanoidRootPart_30.Orientation.Y + 90;
                    local v1444 = cfa(0, rad(v1443), rad(0));
                    local v1445 = cfn(v1439.WorldPosition + v1441) * v1444;
                    local v1446 = cfn(v1439.WorldPosition + v1442) * v1444;
                    local v1447 = deathpack.Spider:Clone();
                    v1447.Root.Anchored = true;
                    local l_Grabber_3 = v1447.Root.Grabber;
                    local l_Animator_2 = v1447.AnimationController.Animator;
                    local l_Open_1 = v1447.AnimationController.Open;
                    local l_SpiderWebHead_0 = v1447.SpiderWebHead;
                    local l_SpiderWeb_0 = v1447.SpiderWeb;
                    v1447.Root.CFrame = v1445;
                    l_SpiderWebHead_0.CFrame = v1445 + v1440;
                    v1447.Root.RodConstraint.Length = 2000;
                    v1447.Parent = workspace.Stuff;
                    local v1453 = l_Animator_2:LoadAnimation(l_Open_1);
                    v1453:Play();
                    local v1454 = false;
                    local l_outQuad_1 = eas.outQuad;
                    local v1456 = 0;
                    local v1457 = 0.8;
                    local v1458 = 0;
                    while v1456 < 1 do
                        v1456 = min(1, v1456 + v1458 / v1457);
                        v1445 = cfn(v1439.WorldPosition + v1441) * v1444;
                        v1446 = cfn(v1439.WorldPosition + v1442) * v1444;
                        l_SpiderWebHead_0.CFrame = v1445 + v1440;
                        v1447.Root.RodConstraint.Length = 2000 + 25 * l_outQuad_1(v1456, 0, 1, 1);
                        v1447.Root.CFrame = v1445:lerp(v1446, l_outQuad_1(v1456, 0, 1, 1));
                        l_SpiderWeb_0.Size = v3n((v1447.Root.B.WorldPosition - l_SpiderWebHead_0.Position).Magnitude, 0.478, 0.478);
                        l_SpiderWeb_0.CFrame = cfn((v1447.Root.B.WorldPosition + l_SpiderWebHead_0.Position) / 2, v1447.Root.B.WorldPosition) * CFrame.fromOrientation(0, rad(90), 0);
                        if v1456 > 0.8 and not v1454 then
                            v1454 = true;
                            v1453:Stop(0.24);
                        end;
                        v1458 = step:Wait();
                    end;
                    l_Grabber_3.Attachment1 = v1439;
                    v1447.Root.Grab.PlaybackSpeed = 0.65 + (random() - 0.5) * 0.1;
                    v1447.Root.Grab.SoundGroup = game.SoundService.Mute;
                    v1447.Root.Grab.Playing = true;
                    local l_v1425_Children_0 = v1425:GetChildren();
                    task.delay(0.5, function() --[[ Line: 4909 ]]
                        -- upvalues: v204 (copy), l_v1425_Children_0 (copy), v1425 (copy)
                        runService:BindToRenderStep("phase" .. v204, Enum.RenderPriority.Camera.Value, function() --[[ Line: 4910 ]]
                            -- upvalues: l_v1425_Children_0 (ref)
                            for _, v1461 in next, l_v1425_Children_0 do
                                if v1461:IsA("BasePart") then
                                    v1461.CanCollide = false;
                                end;
                            end;
                        end);
                        local v1462 = nil;
                        v1462 = v1425.AncestryChanged:Connect(function(_, v1464) --[[ Line: 4918 ]]
                            -- upvalues: v1462 (ref), v204 (ref)
                            if not v1464 then
                                v1462:Disconnect();
                                runService:UnbindFromRenderStep("phase" .. v204);
                            end;
                        end);
                    end);
                    v1447.Root.Anchored = false;
                    v1447.Root.AlignOrientation.CFrame = cfa(0, rad(v1443), 0);
                    v1447.Root.AlignOrientation.Enabled = true;
                    v1447.Root.WebPull.PlaybackSpeed = 1.666 + random() * 0.1;
                    v1447.Root.WebPull.SoundGroup = game.SoundService.Mute;
                    v1447.Root.WebPull:Play();
                    task.delay(1, function() --[[ Line: 4932 ]]
                        -- upvalues: v1435 (copy), v1437 (copy)
                        ts:Create(v1435, v1437, {
                            Transparency = 1
                        }):Play();
                    end);
                    local l_inQuad_1 = eas.inQuad;
                    local v1466 = 0;
                    local v1467 = 3.2;
                    local v1468 = 0;
                    while v1466 < 1 do
                        v1466 = min(1, v1466 + v1468 / v1467);
                        v1447.Root.RodConstraint.Length = 2025 - 375 * l_inQuad_1(v1466, 0, 1, 1);
                        l_SpiderWeb_0.Size = v3n((v1447.Root.B.WorldPosition - l_SpiderWebHead_0.Position).Magnitude, 0.478, 0.478);
                        l_SpiderWeb_0.CFrame = cfn((v1447.Root.B.WorldPosition + l_SpiderWebHead_0.Position) / 2, v1447.Root.B.WorldPosition) * CFrame.fromOrientation(0, rad(90), 0);
                        v1468 = step:Wait();
                    end;
                    v1447:Destroy();
                    return;
                elseif v201 == "Gifted" then
                    local l_Humanoid_11 = v205:FindFirstChild("Humanoid");
                    local v1470 = l_Humanoid_11.RigType == Enum.HumanoidRigType.R15 and l_Humanoid_11.HipHeight + l_Humanoid_11.BodyHeightScale.Value or 3;
                    local v1471 = lcm(v200);
                    v1471.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false);
                    local l_HumanoidRootPart_31 = v1471.HumanoidRootPart;
                    local v1473 = 0;
                    local v1474 = {};
                    do
                        local l_v1473_0 = v1473;
                        pcall(function() --[[ Line: 4957 ]]
                            -- upvalues: v1471 (copy), v202 (copy), l_v1473_0 (ref), v1474 (copy)
                            for _, v1477 in next, v1471:GetDescendants() do
                                if v1477:IsA("BasePart") then
                                    v1477.CollisionGroup = "p1";
                                    if v1477.Parent == v1471 then
                                        local v1478 = nil;
                                        for _, v1480 in next, v202.bodyparts do
                                            if v1480.Name == v1477.Name then
                                                v1478 = v1480;
                                                break;
                                            end;
                                        end;
                                        if v1478 then
                                            v1477.Anchored = true;
                                            v1477.CFrame = v1478.CFrame;
                                        end;
                                    end;
                                    l_v1473_0 = l_v1473_0 + v1477:GetMass();
                                    v1474[#v1474 + 1] = v1477;
                                elseif v1477:IsA("Motor6D") then
                                    v1477.Enabled = false;
                                end;
                            end;
                        end);
                        v1471.Parent = workspace.Ragdolls;
                        for _, v1482 in next, v202.bodyparts do
                            if v1482.Name == "capem" then
                                v1482.Cape.Transparency = 1;
                                if v1482.Cape:FindFirstChildWhichIsA("SurfaceGui") then
                                    v1482.Cape:FindFirstChildWhichIsA("SurfaceGui"):Destroy();
                                end;
                            elseif v1482:IsA("BasePart") then
                                for _, v1484 in pairs(v1482:GetChildren()) do
                                    if v1484:IsA("Decal") then
                                        v1484:Destroy();
                                    end;
                                end;
                                v1482.Transparency = 1;
                            elseif (v1482:IsA("Accoutrement") or v1482:IsA("Tool")) and v1482:FindFirstChild("Handle") then
                                v1482.Handle.Transparency = 1;
                            end;
                        end;
                        debris:AddItem(v1471, respawnTime * 2);
                        local v1485 = v3n(0, 0, 0);
                        local v1486 = deathpack.Gift:Clone();
                        local v1487 = v1486.PrimaryPart.Size.X / 2 + 3.7;
                        local l_LookVector_10 = l_HumanoidRootPart_31.CFrame.LookVector;
                        local v1489 = v3n(v202.rootCF.Position.X, v202.rootCF.Position.Y - v1470 + v1487, v202.rootCF.Position.Z);
                        v1486:PivotTo(cfn(v1489 + l_LookVector_10 * 1 + v1485, v1489) * cfa(rad(0), rad(0), rad(0)));
                        local v1490 = {
                            BrickColor.new("Eggplant"), 
                            BrickColor.new("Gold"), 
                            BrickColor.new("Lily white"), 
                            BrickColor.new("Black metallic"), 
                            BrickColor.new("Bright red"), 
                            BrickColor.new("Bright yellow"), 
                            BrickColor.new("Bright blue"), 
                            BrickColor.new("Br. yellowish green")
                        };
                        local v1491 = math.random(1, #v1490);
                        local v1492 = v1490[v1491];
                        table.remove(v1490, v1491);
                        v1491 = math.random(1, #v1490);
                        local v1493 = v1490[v1491];
                        table.remove(v1490, v1491);
                        for _, v1495 in pairs(v1486:GetDescendants()) do
                            if v1495:IsA("BasePart") then
                                if v1495:FindFirstChild("OpenOrientation") then
                                    v1495:PivotTo(v1495:GetPivot() * cfa(rad(v1495.OpenOrientation.Value.X), rad(v1495.OpenOrientation.Value.Y), rad(v1495.OpenOrientation.Value.Z)));
                                    v1495.OpenOrientation.Value = v3n(v1495.OpenOrientation.Value.X * -1, v1495.OpenOrientation.Value.Y * -1, v1495.OpenOrientation.Value.Z * -1);
                                elseif v1495.Name == "Top" or v1495.Name == "Bow" then
                                    v1495.Position = v1495.Position + v3n(0, 100, 0);
                                end;
                                if v1495.Parent.Name == "Sides" then
                                    v1495.BrickColor = v1492;
                                elseif v1495.Parent.Name == "Ribbons" or v1495.Name == "Bow" then
                                    v1495.BrickColor = v1493;
                                end;
                            end;
                        end;
                        v1486.Bow.Down.TimePosition = 0.6;
                        v1486.Bow.Down.SoundGroup = game.SoundService.Mute;
                        v1486.Bow.Down.Playing = true;
                        v1486.Parent = game.Workspace.Stuff;
                        debris:AddItem(v1486, respawnTime * 1.5);
                        local v1496 = TweenInfo.new(respawnTime / 12.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        for _, v1498 in pairs(v1486:GetDescendants()) do
                            if v1498:IsA("BasePart") and v1498.Name ~= "BoxCollision" then
                                v1498.Transparency = 1;
                                ts:Create(v1498, v1496, {
                                    Transparency = 0
                                }):Play();
                            end;
                        end;
                        task.wait(respawnTime / 12);
                        local function _(v1499) --[[ Line: 5079 ]] --[[ Name: easeOutCubic ]]
                            return 1 - math.pow(1 - v1499, 3);
                        end;
                        local v1501 = false;
                        local v1502 = false;
                        for _, v1504 in pairs(v1486:GetDescendants()) do
                            if v1504:IsA("BasePart") then
                                if v1504:FindFirstChild("OpenOrientation") then
                                    coroutine.wrap(function() --[[ Line: 5089 ]]
                                        -- upvalues: v1504 (copy), v1486 (copy), v1501 (ref)
                                        local l_v1504_Pivot_0 = v1504:GetPivot();
                                        local v1506 = l_v1504_Pivot_0 * cfa(rad(v1504.OpenOrientation.Value.X), rad(v1504.OpenOrientation.Value.Y), rad(v1504.OpenOrientation.Value.Z));
                                        local v1507 = 0;
                                        while v1507 < 0.5833333333333334 and v1486.Parent == game.Workspace.Stuff do
                                            local v1508 = math.clamp(v1507 / 35 * 60, 0, 1);
                                            local v1509 = nil;
                                            do
                                                local l_v1509_0 = v1509;
                                                l_v1509_0 = game:GetService("RunService").Heartbeat:Connect(function(v1511) --[[ Line: 5100 ]]
                                                    -- upvalues: v1507 (ref), v1504 (ref), l_v1504_Pivot_0 (copy), v1508 (copy), l_v1509_0 (ref)
                                                    v1507 = v1507 + v1511;
                                                    v1504:PivotTo(l_v1504_Pivot_0 * cfa(rad(v1504.OpenOrientation.Value.X * (1 - math.pow(1 - v1508, 3))), rad(v1504.OpenOrientation.Value.Y * (1 - math.pow(1 - v1508, 3))), rad(v1504.OpenOrientation.Value.Z * (1 - math.pow(1 - v1508, 3)))));
                                                    l_v1509_0:Disconnect();
                                                end);
                                                task.wait();
                                            end;
                                        end;
                                        v1504:PivotTo(v1506);
                                        v1501 = true;
                                    end)();
                                elseif v1504.Name == "Top" or v1504.Name == "Bow" then
                                    coroutine.wrap(function() --[[ Line: 5114 ]]
                                        -- upvalues: v1504 (copy), v1486 (copy), v1502 (ref)
                                        local l_CFrame_4 = v1504.CFrame;
                                        local v1513 = l_CFrame_4 - v3n(0, 100, 0);
                                        local v1514 = 0;
                                        while v1514 < 0.6 and v1486.Parent == game.Workspace.Stuff do
                                            local v1515 = math.clamp(v1514 / 0.6, 0, 1);
                                            local v1516 = nil;
                                            do
                                                local l_v1516_0 = v1516;
                                                l_v1516_0 = game:GetService("RunService").Heartbeat:Connect(function(v1518) --[[ Line: 5125 ]]
                                                    -- upvalues: v1514 (ref), v1504 (ref), l_CFrame_4 (copy), v1515 (copy), l_v1516_0 (ref)
                                                    v1514 = v1514 + v1518;
                                                    v1504:PivotTo(l_CFrame_4 - v3n(0, math.clamp(v1515 * 100, 0, 100), 0));
                                                    l_v1516_0:Disconnect();
                                                end);
                                                task.wait();
                                            end;
                                        end;
                                        v1504.CFrame = v1513;
                                        v1486.Bow.Down:Stop();
                                        local l_Impact_0 = v1486.Bow.Impact;
                                        l_Impact_0.PlaybackSpeed = l_Impact_0.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                                        v1486.Bow.Impact.SoundGroup = game.SoundService.Mute;
                                        v1486.Bow.Impact:Play();
                                        v1502 = true;
                                    end)();
                                end;
                            end;
                        end;
                        repeat
                            task.wait();
                        until v1501 and v1502;
                        v1471:Destroy();
                        for _, v1521 in pairs(v1486:GetDescendants()) do
                            if v1521:IsA("BasePart") and v1521.Name ~= "BoxCollision" then
                                local l_WeldConstraint_4 = Instance.new("WeldConstraint");
                                l_WeldConstraint_4.Part0 = v1521;
                                l_WeldConstraint_4.Part1 = v1486.BoxCollision;
                                l_WeldConstraint_4.Parent = v1521;
                                v1521.Anchored = false;
                            end;
                        end;
                        v1486.BoxCollision.CollisionGroup = "p1";
                        v1486.BoxCollision.CanCollide = true;
                        v1486.BoxCollision.Anchored = false;
                        local l_LookVector_11 = cfa(0, rad(random() * 15), 0).LookVector;
                        local v1524 = v3n(0, random(5, 5), 0);
                        v1486.BoxCollision.Velocity = -l_LookVector_11 * 1.6666666666666667 * 3 + v1524;
                        v1486.BoxCollision.RotVelocity = v3n((random() - 0.5) * 50, (random() - 0.5) * 50, (random() - 0.5) * 50);
                        local l_Sound_5 = Instance.new("Sound");
                        l_Sound_5.Name = "jinglebells";
                        l_Sound_5.SoundId = "rbxassetid://11688178365";
                        l_Sound_5.Volume = random(50, 75) / 100;
                        l_Sound_5.PlaybackSpeed = 1 + random() * 0.06;
                        l_Sound_5.SoundGroup = game.SoundService.Mute;
                        l_Sound_5.Parent = v1486.BoxCollision;
                        l_Sound_5:Play();
                        task.wait(respawnTime / 2);
                        local v1526 = TweenInfo.new(respawnTime / 12.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        for _, v1528 in pairs(v1486:GetDescendants()) do
                            if v1528:IsA("BasePart") and v1528.Name ~= "BoxCollision" then
                                ts:Create(v1528, v1526, {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;
                    end;
                end;
                return;
            end;
        end;
    end;
end;
localDeath.OnClientEvent:Connect(function(v1529, v1530, v1531) --[[ Line: 5194 ]]
    if v1529 ~= me then
        Death(v1529, v1530, v1531);
    end;
end);
require(script:WaitForChild("RagdollHandler"));
HandlePlayer = function(v1532) --[[ Line: 5202 ]] --[[ Name: HandlePlayer ]]
    local v1533 = nil;
    local v1534 = nil;
    local v1535 = v1532:WaitForChild("Misc", 300);
    if v1535 then
        local l_inround_0 = v1532:WaitForChild("inround");
        local l_deathselected_0 = v1535:WaitForChild("deathselected");
        local function v1553(v1538) --[[ Line: 5208 ]] --[[ Name: HandleCharacter ]]
            -- upvalues: l_inround_0 (copy), v1532 (copy), l_deathselected_0 (copy)
            local l_Humanoid_12 = v1538:WaitForChild("Humanoid");
            local l_HumanoidRootPart_32 = v1538:WaitForChild("HumanoidRootPart");
            local _ = v1538:WaitForChild("Head");
            local v1542 = nil;
            v1542 = if l_Humanoid_12.RigType == Enum.HumanoidRigType.R15 then v1538:WaitForChild("UpperTorso") else v1538:WaitForChild("Torso");
            local v1543 = nil;
            local v1544 = nil;
            v1543 = l_Humanoid_12.Died:Connect(function() --[[ Line: 5219 ]]
                -- upvalues: l_HumanoidRootPart_32 (copy), v1538 (copy), l_inround_0 (ref), v1532 (ref), l_deathselected_0 (ref)
                storage.questStuff.dialogue:Fire("close");
                local l_lastCFrame_0 = l_HumanoidRootPart_32:FindFirstChild("lastCFrame");
                local v1546 = l_lastCFrame_0 and l_lastCFrame_0.Value or l_HumanoidRootPart_32.CFrame;
                local v1547 = {};
                for _, v1549 in pairs(v1538:GetChildren()) do
                    if v1549.Name == "capem" then
                        v1547[#v1547 + 1] = v1549;
                    elseif v1549:IsA("BasePart") then
                        v1547[#v1547 + 1] = v1549;
                    elseif (v1549:IsA("Accoutrement") or v1549:IsA("Tool")) and v1549:FindFirstChild("Handle") then
                        v1547[#v1547 + 1] = v1549;
                    end;
                end;
                local v1550 = {
                    rootCF = v1546, 
                    bodyparts = v1547, 
                    inround = l_inround_0, 
                    force = l_HumanoidRootPart_32.Velocity
                };
                if game.PlaceId == 4968555438 and workspace.WorkspaceVals.vipserverid.Value == "22bfb5c7-e5a3-43aa-a02b-9d933fa804ff" or workspace.PrivateServerStuff.itemsdisabled.Value then
                    localDeath:FireServer("none", v1550);
                    Death(v1532, "none", v1550, v1546);
                    return;
                elseif v1532.overridedeath.Value ~= "" then
                    localDeath:FireServer(v1532.overridedeath.Value, v1550);
                    Death(v1532, v1532.overridedeath.Value, v1550, v1546);
                    return;
                else
                    localDeath:FireServer(l_deathselected_0.Value, v1550);
                    Death(v1532, l_deathselected_0.Value, v1550, v1546);
                    return;
                end;
            end);
            v1544 = l_Humanoid_12.AncestryChanged:Connect(function(v1551, v1552) --[[ Line: 5252 ]]
                -- upvalues: v1544 (ref), v1543 (ref)
                if not v1551 or not v1552 then
                    v1544:Disconnect();
                    v1543:Disconnect();
                end;
            end);
        end;
        v1533 = v1532.CharacterAdded:Connect(v1553);
        if v1532.Character then
            v1553(v1532.Character);
        end;
        v1534 = v1532.AncestryChanged:Connect(function(v1554, v1555) --[[ Line: 5263 ]]
            -- upvalues: v1533 (ref), v1534 (ref)
            if not v1554 or not v1555 then
                v1533:Disconnect();
                v1534:Disconnect();
            end;
        end);
    end;
end;
coroutine.wrap(HandlePlayer)(me);
cp:PreloadAsync({
    deathpack
});