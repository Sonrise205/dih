Players = game:GetService("Players");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
ContentsFolder = script:WaitForChild("Contents");
Contents = {};
for _, v1 in pairs(ContentsFolder:GetChildren()) do
    local v2 = v1:Clone();
    if v1:IsA("ModuleScript") then
        Contents[v1.Name] = require(v2);
    else
        Contents[v1.Name] = v2;
    end;
end;
Limbs = Contents.Limbs;
Joints = Contents.Joints;
BasePart = Create("Part")({
    Shape = Enum.PartType.Block, 
    Material = Enum.Material.Plastic, 
    TopSurface = Enum.SurfaceType.Smooth, 
    BottomSurface = Enum.SurfaceType.Smooth, 
    FormFactor = Enum.FormFactor.Custom, 
    Anchored = false, 
    Locked = true, 
    CanCollide = true
});
MeshPart = Create("MeshPart")({
    Material = Enum.Material.Plastic, 
    Anchored = false, 
    Locked = true, 
    CanCollide = true
});
SetProperties = function(v3) --[[ Line: 49 ]] --[[ Name: SetProperties ]]
    local l_Object_0 = v3.Object;
    local l_Properties_0 = v3.Properties;
    if not l_Object_0 or not l_Properties_0 then
        return;
    else
        for v6, v7 in pairs(l_Properties_0) do
            pcall(function() --[[ Line: 56 ]]
                -- upvalues: l_Object_0 (copy), v6 (copy), v7 (copy)
                l_Object_0[v6] = v7;
            end);
        end;
        return l_Object_0;
    end;
end;
RegenerateLimb = function(v8, v9) --[[ Line: 63 ]] --[[ Name: RegenerateLimb ]]
    local v10 = nil;
    local v11 = v8:FindFirstChild("Torso") or v8:FindFirstChild("UpperTorso");
    if v11 then
        v10 = v11.CFrame;
    end;
    local v12 = Limbs[v9];
    if not v12 then
        return;
    else
        local v13 = Joints[v12.Joint];
        if not v13 then
            return;
        else
            local v14 = BasePart:Clone();
            local l_Humanoid_0 = v8:FindFirstChild("Humanoid");
            if l_Humanoid_0 then
                if l_Humanoid_0.RigType == Enum.HumanoidRigType.R15 then
                    if v9 == "Head" then
                        v12.Joint = "R15Neck";
                        v13 = Joints[v12.Joint];
                    end;
                    v14 = MeshPart:Clone();
                elseif l_Humanoid_0.RigType == Enum.HumanoidRigType.R6 and v9 == "Head" then
                    v12.Joint = "Neck";
                    v13 = Joints[v12.Joint];
                end;
            end;
            v14.Name = v9;
            for v16, v17 in pairs(v12.Properties) do
                pcall(function() --[[ Line: 107 ]]
                    -- upvalues: v14 (ref), v16 (copy), v17 (copy)
                    v14[v16] = v17;
                end);
            end;
            local v18 = v9 == v13.Part0 and v14 or v8:FindFirstChild(v13.Part0);
            local v19 = v9 == v13.Part1 and v14 or v8:FindFirstChild(v13.Part1);
            local v20 = v13.Parent == v14.Name and v14 or v8:FindFirstChild(v13.Parent);
            if not v18 or not v19 or not v20 then
                return;
            else
                local v21 = {};
                local v22 = {};
                local v23 = {};
                local l_v8_FirstChild_0 = v8:FindFirstChild(v9);
                if l_v8_FirstChild_0 then
                    for _, v26 in pairs(l_v8_FirstChild_0:GetConnectedParts()) do
                        local v27 = Limbs[v26.Name];
                        if v27 then
                            local v28 = Joints[v27.Joint];
                            if v28 and v28 ~= v13 then
                                local v29 = {
                                    ClassName = "Motor6D", 
                                    Properties = {
                                        Name = v27.Joint, 
                                        Part0 = v28.Part0 == l_v8_FirstChild_0.Name and v14 or v26, 
                                        Part1 = v28.Part1 == l_v8_FirstChild_0.Name and v14 or v26, 
                                        C0 = v28.C0, 
                                        C1 = v28.C1, 
                                        Parent = v28.Parent == v14.Name and v14 or v8:FindFirstChild(v28.Parent) and v8:FindFirstChild(v28.Parent), 
                                        MaxVelocity = v28.MaxVelocity, 
                                        CurrentAngle = v28.CurrentAngle, 
                                        DesiredAngle = v28.DesiredAngle
                                    }
                                };
                                if v29.Properties.Part0 ~= v29.Properties.Part1 then
                                    table.insert(v21, v29);
                                end;
                                table.insert(v23, v26);
                            end;
                        end;
                    end;
                    for _, v31 in pairs(l_v8_FirstChild_0:GetChildren()) do
                        if not v31:IsA("BasePart") and not v31:IsA("JointInstance") then
                            table.insert(v22, v31:Clone());
                        end;
                    end;
                end;
                for _, v33 in pairs(v8:GetChildren()) do
                    if v33:IsA("BasePart") and v33.Name == v9 then
                        v33:Destroy();
                    end;
                end;
                for _, v35 in pairs(v21) do
                    local _ = SetProperties({
                        Object = Instance.new(v35.ClassName), 
                        Properties = v35.Properties
                    });
                end;
                if #v22 > 0 then
                    for _, v38 in pairs(v22) do
                        v38.Parent = v14;
                    end;
                elseif v12.DefaultInstances then
                    for _, v40 in pairs(v12.DefaultInstances) do
                        pcall(function() --[[ Line: 173 ]]
                            -- upvalues: v40 (copy), v14 (ref)
                            SetProperties({
                                Object = Instance.new(v40.ClassName), 
                                Properties = v40.Properties
                            }).Parent = v14;
                        end);
                    end;
                end;
                local _ = Create("Motor6D")({
                    Name = v12.Joint, 
                    Part0 = v18, 
                    Part1 = v19, 
                    C0 = v13.C0, 
                    C1 = v13.C1, 
                    Parent = v20
                });
                v14.Parent = v8;
                local l_Humanoid_1 = v8:FindFirstChild("Humanoid");
                if l_Humanoid_1 then
                    if v9 == "Head" then
                        v8.PrimaryPart = v14;
                    end;
                    if v9 == "Head" or v9 == "Torso" or v9 == "UpperTorso" or v9 == "HumanoidRootPart" then
                        local l_Animate_0 = v8:FindFirstChild("Animate");
                        local v44 = l_Humanoid_1:Clone();
                        l_Humanoid_1:Destroy();
                        v44.Parent = v8;
                        if l_Animate_0 then
                            local l_l_Animate_0_0 = l_Animate_0 --[[ copy: 17 -> 24 ]];
                            Spawn(function() --[[ Line: 202 ]]
                                -- upvalues: l_l_Animate_0_0 (copy)
                                l_l_Animate_0_0.Disabled = true;
                                wait();
                                l_l_Animate_0_0.Disabled = false;
                            end);
                        end;
                    end;
                    for _, v47 in pairs(v8:GetChildren()) do
                        if v47:IsA("Accoutrement") then
                            v47.Parent = nil;
                            v47.Parent = v8;
                        elseif v47:IsA("Tool") then
                            l_Humanoid_1:EquipTool(v47);
                        end;
                    end;
                end;
                local l_v8_FirstChild_1 = v8:FindFirstChild("Body Colors");
                if l_v8_FirstChild_1 then
                    local v49 = string.gsub(v9, " ", "") .. "Color";
                    local l_v49_0 = v49 --[[ copy: 18 -> 23 ]];
                    pcall(function() --[[ Line: 223 ]]
                        -- upvalues: v14 (ref), l_v8_FirstChild_1 (copy), l_v49_0 (copy)
                        v14.BrickColor = l_v8_FirstChild_1[l_v49_0];
                    end);
                end;
                local v51 = v8:FindFirstChild("Torso") or v8:FindFirstChild("UpperTorso");
                if v51 and v10 then
                    v51.CFrame = v10;
                end;
                return;
            end;
        end;
    end;
end;
ScaleCharacter = function(v52, v53, v54) --[[ Line: 235 ]] --[[ Name: ScaleCharacter ]]
    local v55 = v54 or {};
    if not v52 then
        return;
    else
        local l_Humanoid_2 = v52:FindFirstChild("Humanoid");
        if l_Humanoid_2 and l_Humanoid_2.RigType == Enum.HumanoidRigType.R15 then
            l_Humanoid_2.HipHeight = l_Humanoid_2.HipHeight * v53;
        end;
        if not Players:GetPlayerFromCharacter(v52) and not v55.ResizeModels then
            return;
        else
            local _ = {};
            local _ = {};
            local _ = {};
            local _ = {};
            local _ = {};
            local v62 = {};
            local v63 = {};
            local v64 = {};
            local function v138(v65, v66) --[[ Line: 265 ]] --[[ Name: ScaleObjects ]]
                -- upvalues: l_Humanoid_2 (copy)
                local v67 = {};
                local v68 = {};
                local v69 = {};
                local v70 = {};
                local v71 = {};
                local function v72(v73) --[[ Line: 272 ]] --[[ Name: GetScaleObjects ]]
                    -- upvalues: v65 (copy), v68 (copy), v67 (copy), v70 (copy), v71 (copy), v69 (copy), v72 (copy)
                    local l_v73_Children_0 = v73:GetChildren();
                    if v73 == v65 then
                        table.insert(l_v73_Children_0, v65);
                    end;
                    for _, v76 in pairs(l_v73_Children_0) do
                        if v76:IsA("JointInstance") then
                            table.insert(v68, {
                                Joint = v76:Clone(), 
                                Part0 = v76.Part0, 
                                Part1 = v76.Part1, 
                                Parent = v76.Parent
                            });
                        elseif v76:IsA("BasePart") then
                            table.insert(v67, v76);
                        elseif v76:IsA("Accoutrement") then
                            table.insert(v70, v76);
                        elseif v76:IsA("Tool") then
                            table.insert(v71, v76);
                        elseif v76:IsA("DataModelMesh") then
                            table.insert(v69, v76);
                        end;
                        if v76 ~= v65 then
                            v72(v76);
                        end;
                    end;
                end;
                v72(v65);
                for _, v78 in pairs(v69) do
                    if v78:IsA("FileMesh") then
                        if v78:IsA("SpecialMesh") and v78.MeshType == Enum.MeshType.Head then
                            v78.Scale = Vector3.new(1.25, 1.25, 1.25, 0);
                        else
                            v78.Scale = v78.Scale * v66;
                        end;
                    end;
                end;
                for _, v80 in pairs(v67) do
                    pcall(function() --[[ Line: 315 ]]
                        -- upvalues: v80 (copy)
                        v80.FormFactor = Enum.FormFactor.Custom;
                    end);
                    v80.Size = v80.Size * v66;
                end;
                for _, v82 in pairs(v70) do
                    local v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94 = v82.AttachmentPoint:components();
                    v82.AttachmentPoint = CFrame.new(v83 * v66, v84 * v66, v85 * v66, v86, v87, v88, v89, v90, v91, v92, v93, v94);
                    v82.AttachmentPoint = v82.AttachmentPoint + Vector3.new(0, 1, 0, 0) * -(0.5 * (v66 - 1));
                end;
                for _, v96 in pairs(v71) do
                    local v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108 = v96.Grip:components();
                    v96.Grip = CFrame.new(v97 * v66, v98 * v66, v99 * v66, v100, v101, v102, v103, v104, v105, v106, v107, v108);
                    v96.Grip = v96.Grip + v96.Grip.lookVector * -(v66 - 1);
                    if l_Humanoid_2 then

                    end;
                end;
                for _, v110 in pairs(v68) do
                    local v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122 = v110.Joint.C0:components();
                    local v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134 = v110.Joint.C1:components();
                    local v135 = SetProperties({
                        Object = v110.Joint:Clone(), 
                        Properties = {
                            Part0 = v110.Part0, 
                            Part1 = v110.Part1, 
                            C0 = CFrame.new(v111 * v66, v112 * v66, v113 * v66, v114, v115, v116, v117, v118, v119, v120, v121, v122), 
                            C1 = CFrame.new(v123 * v66, v124 * v66, v125 * v66, v126, v127, v128, v129, v130, v131, v132, v133, v134), 
                            Parent = v110.Parent
                        }
                    });
                    for _, v137 in pairs(v110.Parent:GetChildren()) do
                        if v137:IsA("JointInstance") and v137.Part0 == v110.Part0 and v137.Part1 == v110.Part1 and v137 ~= v135 then
                            v137:Destroy();
                        end;
                    end;
                end;
                return {
                    Tools = v71, 
                    Hats = v70
                };
            end;
            local v139 = v138(v52, v53);
            for _, v141 in pairs(v139.Tools) do
                table.insert(v62, {
                    Object = v141, 
                    Connections = {}
                });
            end;
            for _, v143 in pairs(v139.Hats) do
                table.insert(v63, {
                    Object = v143, 
                    Connections = {}
                });
            end;
            if v55.ScaleTools then
                v64.ToolAdded = v52.ChildAdded:connect(function(v144) --[[ Line: 370 ]]
                    -- upvalues: v62 (copy), v138 (copy), v53 (copy)
                    if v144:IsA("Tool") then
                        local v145 = nil;
                        for _, v147 in pairs(v62) do
                            if v147 and v147.Object and v147.Object == v144 then
                                v145 = v147;
                            end;
                        end;
                        if not v145 then
                            table.insert(v62, {
                                Object = v144, 
                                Connections = {}
                            });
                            v138(v144, v53);
                        end;
                    end;
                end);
                v64.ToolRemoved = v52.ChildRemoved:connect(function(v148) --[[ Line: 384 ]]
                    -- upvalues: v62 (copy), v138 (copy), v53 (copy)
                    if v148:IsA("Tool") then
                        local v149 = nil;
                        for _, v151 in pairs(v62) do
                            if v151 and v151.Object and v151.Object == v148 then
                                v149 = v151;
                            end;
                        end;
                        if not v149 then
                            return;
                        else
                            for v152, v153 in pairs(v62) do
                                if v153.Object == v148 then
                                    for _, v155 in pairs(v153.Connections) do
                                        if v155 then
                                            v155:disconnect();
                                        end;
                                    end;
                                    table.remove(v62, v152);
                                end;
                            end;
                            v138(v148, 1 / v53);
                        end;
                    end;
                end);
            end;
            if v55.ScaleHats then
                v64.HatAdded = v52.ChildAdded:connect(function(v156) --[[ Line: 411 ]]
                    -- upvalues: v63 (copy), v138 (copy), v53 (copy)
                    if v156:IsA("Accoutrement") then
                        local v157 = nil;
                        for _, v159 in pairs(v63) do
                            if v159 and v159.Object and v159.Object == v156 then
                                v157 = v159;
                            end;
                        end;
                        if not v157 then
                            table.insert(v63, {
                                Object = v156, 
                                Connections = {}
                            });
                            v138(v156, v53);
                        end;
                    end;
                end);
                v64.HatRemoved = v52.ChildRemoved:connect(function(v160) --[[ Line: 425 ]]
                    -- upvalues: v63 (copy), v138 (copy), v53 (copy)
                    if v160:IsA("Accoutrement") then
                        local v161 = nil;
                        for _, v163 in pairs(v63) do
                            if v163 and v163.Object and v163.Object == v160 then
                                v161 = v163;
                            end;
                        end;
                        if not v161 then
                            return;
                        else
                            for v164, v165 in pairs(v63) do
                                if v165.Object == v160 then
                                    for _, v167 in pairs(v165.Connections) do
                                        if v167 then
                                            v167:disconnect();
                                        end;
                                    end;
                                    table.remove(v63, v164);
                                end;
                            end;
                            v138(v160, 1 / v53);
                        end;
                    end;
                end);
            end;
            local l_Head_0 = v52:FindFirstChild("Head");
            local v169 = v52:FindFirstChild("Torso") or v52:FindFirstChild("UpperTorso");
            local v170 = Create("BoolValue")({
                Value = true
            });
            Delay(0.1, function() --[[ Line: 457 ]]
                -- upvalues: v170 (copy)
                v170.Value = false;
            end);
            if l_Head_0 and v169 then
                if l_Humanoid_2 then
                    l_Humanoid_2.WalkSpeed = 16 * v53;
                    l_Humanoid_2.CameraOffset = Vector3.new(0, l_Head_0.Position.Y - v169.Position.Y - 0.75, 0);
                end;
                if not v55.MaintainCFrame then
                    v169.CFrame = v169.CFrame + Vector3.new(0, v169.Size.Y, 0);
                end;
            end;
            local l_ScaleBack_0 = v55.ScaleBack;
            if l_ScaleBack_0 and type(l_ScaleBack_0) == "table" and tonumber(l_ScaleBack_0.Delay) then
                Delay(l_ScaleBack_0.Delay, function() --[[ Line: 473 ]]
                    -- upvalues: v64 (copy), v62 (copy), v63 (copy), v52 (copy), v55 (copy), v53 (copy), v170 (copy)
                    for _, v173 in pairs(v64) do
                        if v173 then
                            v173:disconnect();
                        end;
                    end;
                    for _, v175 in pairs({
                        v62, 
                        v63
                    }) do
                        for _, v177 in pairs(v175) do
                            for _, v179 in pairs(v177.Connections) do
                                if v179 then
                                    v179:disconnect();
                                end;
                            end;
                        end;
                    end;
                    local v180 = {
                        ScaleBack = false, 
                        ScaleHats = false, 
                        ScaleTools = false
                    };
                    if v52 then
                        for v181, v182 in pairs(v180) do
                            v55[v181] = v182;
                        end;
                        ScaleCharacter(v52, 1 / v53, v55);
                    end;
                    v170.Value = true;
                end);
            end;
            return {
                Connections = v64, 
                StateChanged = v170
            };
        end;
    end;
end;
return {
    RegenerateLimb = RegenerateLimb, 
    ScaleCharacter = ScaleCharacter
};