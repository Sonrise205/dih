local v0 = {};
PlaneIntersection = function(v1) --[[ Line: 10 ]] --[[ Name: PlaneIntersection ]]
    local v2 = false;
    local l_CurrentCamera_0 = game:GetService("Workspace").CurrentCamera;
    local v4 = Vector3.new(l_CurrentCamera_0.CoordinateFrame.p.X, l_CurrentCamera_0.CoordinateFrame.p.Y, l_CurrentCamera_0.CoordinateFrame.p.Z);
    local v5 = Vector3.new(v1.X, v1.Y, v1.Z);
    local v6 = Vector3.new(0, 1, 0, 0):Dot(v5 - v4);
    local l_v1_0 = v1;
    if v6 ~= 0 then
        local v8 = Vector3.new(0, 1, 0, 0):Dot(Vector3.new(0, 0, 0, 0) - v4) / v6;
        if v8 >= 0 and v8 <= 1 then
            local v9 = (v5 - v4) * v8 + v4;
            l_v1_0 = game:GetService("Workspace").Terrain:WorldToCell(v9);
            v2 = true;
        end;
    end;
    return l_v1_0, v2;
end;
GetTerrainForMouse = function(v10) --[[ Line: 40 ]] --[[ Name: GetTerrainForMouse ]]
    local v11 = game:GetService("Workspace").Terrain:WorldToCellPreferSolid((Vector3.new(v10.hit.x, v10.hit.y, v10.hit.z)));
    local v12 = nil;
    local _ = nil;
    if game:GetService("Workspace").Terrain:GetCell(v11.X, v11.Y, v11.Z).Value == 0 then
        v11 = nil;
        local v14, v15 = PlaneIntersection((Vector3.new(v10.hit.x, v10.hit.y, v10.hit.z)));
        v12 = v14;
        if v15 then
            v11 = v12;
        end;
    end;
    return v11;
end;
local function v16(v17, v18, v19) --[[ Line: 61 ]] --[[ Name: rotatePartAndChildren ]]
    -- upvalues: v16 (copy)
    if v17:IsA("BasePart") then
        v17.CFrame = v18 * (v17.CFrame - v19) + v19;
    end;
    local l_v17_Children_0 = v17:GetChildren();
    for v21 = 1, #l_v17_Children_0 do
        v16(l_v17_Children_0[v21], v18, v19);
    end;
end;
local function _(v22, v23) --[[ Line: 72 ]] --[[ Name: modelRotate ]]
    -- upvalues: v16 (copy)
    local v24 = CFrame.Angles(0, v23, 0);
    local l_p_0 = v22:GetModelCFrame().p;
    v16(v22, v24, l_p_0);
end;
local function v27(v28, v29, v30, v31) --[[ Line: 80 ]] --[[ Name: collectParts ]]
    -- upvalues: v27 (copy)
    if v28:IsA("BasePart") then
        v29[#v29 + 1] = v28;
    elseif v28:IsA("Script") then
        v30[#v30 + 1] = v28;
    elseif v28:IsA("Decal") then
        v31[#v31 + 1] = v28;
    end;
    for _, v33 in pairs(v28:GetChildren()) do
        v27(v33, v29, v30, v31);
    end;
end;
local function v48(v34, v35) --[[ Line: 94 ]] --[[ Name: clusterPartsInRegion ]]
    local l_Terrain_0 = game:GetService("Workspace"):FindFirstChild("Terrain");
    local v37 = l_Terrain_0:WorldToCell(v34);
    local v38 = l_Terrain_0:WorldToCell(v35);
    local l_X_0 = v37.X;
    local l_Y_0 = v37.Y;
    local l_Z_0 = v37.Z;
    local l_X_1 = v38.X;
    local l_Y_1 = v38.Y;
    local l_Z_1 = v38.Z;
    if l_X_0 < l_Terrain_0.MaxExtents.Min.X then
        l_X_0 = l_Terrain_0.MaxExtents.Min.X;
    end;
    if l_Y_0 < l_Terrain_0.MaxExtents.Min.Y then
        l_Y_0 = l_Terrain_0.MaxExtents.Min.Y;
    end;
    if l_Z_0 < l_Terrain_0.MaxExtents.Min.Z then
        l_Z_0 = l_Terrain_0.MaxExtents.Min.Z;
    end;
    if l_Terrain_0.MaxExtents.Max.X < l_X_1 then
        l_X_1 = l_Terrain_0.MaxExtents.Max.X;
    end;
    if l_Terrain_0.MaxExtents.Max.Y < l_Y_1 then
        l_Y_1 = l_Terrain_0.MaxExtents.Max.Y;
    end;
    if l_Terrain_0.MaxExtents.Max.Z < l_Z_1 then
        l_Z_1 = l_Terrain_0.MaxExtents.Max.Z;
    end;
    for v45 = l_X_0, l_X_1 do
        for v46 = l_Y_0, l_Y_1 do
            for v47 = l_Z_0, l_Z_1 do
                if l_Terrain_0:GetCell(v45, v46, v47).Value > 0 then
                    return true;
                end;
            end;
        end;
    end;
    return false;
end;
local function v49(v50, v51) --[[ Line: 127 ]] --[[ Name: findSeatsInModel ]]
    -- upvalues: v49 (copy)
    if not v50 then
        return;
    else
        if v50.className == "Seat" or v50.className == "VehicleSeat" then
            table.insert(v51, v50);
        end;
        local l_v50_Children_0 = v50:GetChildren();
        for v53 = 1, #l_v50_Children_0 do
            v49(l_v50_Children_0[v53], v51);
        end;
        return;
    end;
end;
local function v61(v54, v55) --[[ Line: 139 ]] --[[ Name: setSeatEnabledStatus ]]
    -- upvalues: v49 (copy)
    local v56 = {};
    v49(v54, v56);
    if v55 then
        for v57 = 1, #v56 do
            local l_SeatWeld_0 = v56[v57]:FindFirstChild("SeatWeld");
            while l_SeatWeld_0 do
                l_SeatWeld_0:Remove();
                l_SeatWeld_0 = v56[v57]:FindFirstChild("SeatWeld");
            end;
        end;
        return;
    else
        for v59 = 1, #v56 do
            local l_Weld_0 = Instance.new("Weld");
            l_Weld_0.Name = "SeatWeld";
            l_Weld_0.Parent = v56[v59];
        end;
        return;
    end;
end;
local function _(v62) --[[ Line: 160 ]] --[[ Name: autoAlignToFace ]]
    local l_AutoAlignToFace_0 = v62:FindFirstChild("AutoAlignToFace");
    if l_AutoAlignToFace_0 then
        return l_AutoAlignToFace_0.Value;
    else
        return false;
    end;
end;
local function v69(v65) --[[ Line: 165 ]] --[[ Name: getClosestAlignedWorldDirection ]]
    local v66 = v65.x * Vector3.new(1, 0, 0, 0).x + v65.y * Vector3.new(1, 0, 0, 0).y + v65.z * Vector3.new(1, 0, 0, 0).z;
    local v67 = v65.x * Vector3.new(0, 1, 0, 0).x + v65.y * Vector3.new(0, 1, 0, 0).y + v65.z * Vector3.new(0, 1, 0, 0).z;
    local v68 = v65.x * Vector3.new(0, 0, 1, 0).x + v65.y * Vector3.new(0, 0, 1, 0).y + v65.z * Vector3.new(0, 0, 1, 0).z;
    if math.abs(v66) > math.abs(v67) and math.abs(v66) > math.abs(v68) then
        if v66 > 0 then
            return 0;
        else
            return 3;
        end;
    elseif math.abs(v67) > math.abs(v66) and math.abs(v67) > math.abs(v68) then
        if v67 > 0 then
            return 1;
        else
            return 4;
        end;
    elseif v68 > 0 then
        return 2;
    else
        return 5;
    end;
end;
local function v73(v70, v71) --[[ Line: 194 ]] --[[ Name: positionPartsAtCFrame3 ]]
    local v72 = nil;
    if not v71 then
        return v71;
    elseif v71 and (v71:IsA("Model") or v71:IsA("Tool")) then
        v72 = v71:GetModelCFrame();
        v71:TranslateBy(v70.p - v72.p);
        return v71;
    else
        v71.CFrame = v70;
        return v71;
    end;
end;
local function _(v74, v75, v76) --[[ Line: 206 ]] --[[ Name: calcRayHitTime ]]
    if math.abs(v75) < 0.01 then
        return 0;
    else
        return (v76 - v74) / v75;
    end;
end;
local function v94(v78, v79, v80) --[[ Line: 211 ]] --[[ Name: modelTargetSurface ]]
    if not v78 then
        return 0;
    else
        local v81 = nil;
        local v82 = nil;
        if v78:IsA("Model") then
            v81 = v78:GetModelCFrame();
            v82 = v78:GetModelSize();
        else
            v81 = v78.CFrame;
            v82 = v78.Size;
        end;
        local v83 = v81:pointToObjectSpace(v79);
        local v84 = v81:pointToObjectSpace(v80) - v83;
        local v85 = 1;
        local v86 = 1;
        local v87 = 1;
        if v84.X > 0 then
            v85 = -1;
        end;
        if v84.Y > 0 then
            v86 = -1;
        end;
        if v84.Z > 0 then
            v87 = -1;
        end;
        local l_X_2 = v83.X;
        local l_X_3 = v84.X;
        local v90 = v82.X / 2 * v85;
        local v91 = math.abs(l_X_3) < 0.01 and 0 or (v90 - l_X_2) / l_X_3;
        l_X_3 = v83.Y;
        v90 = v84.Y;
        local v92 = v82.Y / 2 * v86;
        l_X_2 = math.abs(v90) < 0.01 and 0 or (v92 - l_X_3) / v90;
        v90 = v83.Z;
        v92 = v84.Z;
        local v93 = v82.Z / 2 * v87;
        l_X_3 = math.abs(v92) < 0.01 and 0 or (v93 - v90) / v92;
        v90 = 0;
        if l_X_2 < v91 then
            if l_X_3 < v91 then
                return v85 * 1;
            else
                return v87 * 3;
            end;
        elseif l_X_3 < l_X_2 then
            return v86 * 2;
        else
            return v87 * 3;
        end;
    end;
end;
local function v102(v95) --[[ Line: 266 ]] --[[ Name: getBoundingBox2 ]]
    local v96 = Vector3.new(1e999, 1e999, 1e999, 0);
    local v97 = Vector3.new(-1e999, -1e999, -1e999, 0);
    if v95:IsA("Terrain") then
        v96 = Vector3.new(-2, -2, -2, 0);
        v97 = Vector3.new(2, 2, 2, 0);
    elseif v95:IsA("BasePart") then
        v96 = -0.5 * v95.Size;
        v97 = -v96;
    else
        v97 = v95:GetModelSize() * 0.5;
        v96 = -v97;
    end;
    local l_Justification_0 = v95:FindFirstChild("Justification");
    if l_Justification_0 ~= nil then
        local l_Value_0 = l_Justification_0.Value;
        local v100 = v97 - v96 - Vector3.new(0.009999999776482582, 0.009999999776482582, 0.009999999776482582, 0);
        local v101 = Vector3.new(math.ceil(v100.x / 4) * 4, math.ceil(v100.y / 4) * 4, math.ceil(v100.z / 4) * 4) - v100;
        v96 = v96 - 0.5 * v101 * l_Value_0;
        v97 = v97 + 0.5 * v101 * (Vector3.new(2, 2, 2, 0) - l_Value_0);
    end;
    return v96, v97;
end;
local function v110(v103) --[[ Line: 300 ]] --[[ Name: getBoundingBoxInWorldCoordinates ]]
    local v104 = Vector3.new(1e999, 1e999, 1e999, 0);
    local v105 = Vector3.new(-1e999, -1e999, -1e999, 0);
    if v103:IsA("BasePart") and not v103:IsA("Terrain") then
        local v106 = v103.CFrame:pointToWorldSpace(-0.5 * v103.Size);
        local v107 = v103.CFrame:pointToWorldSpace(0.5 * v103.Size);
        return Vector3.new(math.min(v106.X, v107.X), math.min(v106.Y, v107.Y), (math.min(v106.Z, v107.Z))), (Vector3.new(math.max(v106.X, v107.X), math.max(v106.Y, v107.Y), (math.max(v106.Z, v107.Z))));
    elseif v103:IsA("Terrain") then
        return v104, v105;
    else
        local v108 = v103:GetModelCFrame():pointToWorldSpace(-0.5 * v103:GetModelSize());
        local v109 = v103:GetModelCFrame():pointToWorldSpace(0.5 * v103:GetModelSize());
        return Vector3.new(math.min(v108.X, v109.X), math.min(v108.Y, v109.Y), (math.min(v108.Z, v109.Z))), (Vector3.new(math.max(v108.X, v109.X), math.max(v108.Y, v109.Y), (math.max(v108.Z, v109.Z))));
    end;
end;
local function _(v111) --[[ Line: 323 ]] --[[ Name: getTargetPartBoundingBox ]]
    -- upvalues: v102 (copy)
    if v111.Parent:FindFirstChild("RobloxModel") ~= nil then
        return v102(v111.Parent);
    else
        return v102(v111);
    end;
end;
local function _(v113) --[[ Line: 331 ]] --[[ Name: getMouseTargetCFrame ]]
    if v113.Parent:FindFirstChild("RobloxModel") ~= nil then
        if v113.Parent:IsA("Tool") then
            return v113.Parent.Handle.CFrame;
        else
            return v113.Parent:GetModelCFrame();
        end;
    else
        return v113.CFrame;
    end;
end;
local function v115(v116) --[[ Line: 340 ]] --[[ Name: isBlocker ]]
    -- upvalues: v115 (copy)
    if not v116 then
        return false;
    elseif not v116.Parent then
        return false;
    elseif v116:FindFirstChild("Humanoid") then
        return false;
    elseif v116:FindFirstChild("RobloxStamper") or v116:FindFirstChild("RobloxModel") then
        return true;
    elseif v116:IsA("Part") and not v116.CanCollide then
        return false;
    elseif v116 == game:GetService("Lighting") then
        return false;
    else
        return v115(v116.Parent);
    end;
end;
local function v122(v117, v118, v119) --[[ Line: 352 ]] --[[ Name: spaceAboveCharacter ]]
    -- upvalues: v48 (copy)
    local l_PartsInRegion3_0 = game:GetService("Workspace"):FindPartsInRegion3(Region3.new(Vector3.new(v117.Position.X, v118, v117.Position.Z) - Vector3.new(0.75, 2.75, 0.75, 0), Vector3.new(v117.Position.X, v118, v117.Position.Z) + Vector3.new(0.75, 1.75, 0.75, 0)), v117.Parent, 100);
    for v121 = 1, #l_PartsInRegion3_0 do
        if l_PartsInRegion3_0[v121].CanCollide and not l_PartsInRegion3_0[v121]:IsDescendantOf(v119.CurrentParts) then
            return false;
        end;
    end;
    if v48(Vector3.new(v117.Position.X, v118, v117.Position.Z) - Vector3.new(0.75, 2.75, 0.75, 0), Vector3.new(v117.Position.X, v118, v117.Position.Z) + Vector3.new(0.75, 1.75, 0.75, 0)) then
        return false;
    else
        return true;
    end;
end;
local function v163(v123, v124) --[[ Line: 372 ]] --[[ Name: findConfigAtMouseTarget ]]
    -- upvalues: v102 (copy), v69 (copy)
    if not v123 then
        return nil;
    elseif not v124 then
        error("findConfigAtMouseTarget: stampData is nil");
        return nil;
    elseif not v124.CurrentParts then
        return nil;
    else
        local v125 = false;
        local v126 = CFrame.new(0, 0, 0);
        local v127, v128 = v102(v124.CurrentParts);
        local v129 = v128 - v127;
        local v130 = nil;
        v130 = if not not v124.CurrentParts:IsA("Model") or v124.CurrentParts:IsA("Tool") then v124.CurrentParts:GetModelCFrame() else v124.CurrentParts.CFrame;
        if v123 then
            if v124.CurrentParts:IsA("Tool") then
                v123.TargetFilter = v124.CurrentParts.Handle;
            else
                v123.TargetFilter = v124.CurrentParts;
            end;
        end;
        local v131 = false;
        local v132 = nil;
        if not pcall(function() --[[ Line: 407 ]]
            -- upvalues: v132 (ref), v123 (copy)
            v132 = v123.Target;
        end) then
            return v125, v126;
        else
            local v133 = Vector3.new(0, 0, 0, 0);
            if v123 then
                v133 = Vector3.new(v123.Hit.x, v123.Hit.y, v123.Hit.z);
            end;
            local v134 = nil;
            if v132 == nil then
                v134 = GetTerrainForMouse(v123);
                if v134 == nil then
                    v131 = false;
                    return v125, v126;
                else
                    v132 = game:GetService("Workspace").Terrain;
                    v131 = true;
                    v134 = Vector3.new(v134.X - 1, v134.Y, v134.Z);
                    v133 = game:GetService("Workspace").Terrain:CellCenterToWorld(v134.x, v134.y, v134.z);
                end;
            end;
            local l_v132_0 = v132;
            local v136, v137;
            if l_v132_0.Parent:FindFirstChild("RobloxModel") ~= nil then
                local v138, v139 = v102(l_v132_0.Parent);
                v137 = v138;
                v136 = v139;
            else
                local v140, v141 = v102(l_v132_0);
                v137 = v140;
                v136 = v141;
            end;
            l_v132_0 = v136 - v137;
            local l_v132_1 = v132;
            local v143 = if l_v132_1.Parent:FindFirstChild("RobloxModel") ~= nil then if l_v132_1.Parent:IsA("Tool") then l_v132_1.Parent.Handle.CFrame else l_v132_1.Parent:GetModelCFrame() else l_v132_1.CFrame;
            if v132:IsA("Terrain") then
                local v144 = game:GetService("Workspace"):FindFirstChild("Terrain"):WorldToCellPreferSolid(v133);
                if v131 then
                    v144 = v134;
                end;
                v143 = CFrame.new(game:GetService("Workspace").Terrain:CellCenterToWorld(v144.x, v144.y, v144.z));
            end;
            l_v132_1 = v143:pointToObjectSpace(v133);
            local v145 = Vector3.new(0, 0, 0, 0);
            if v123 then
                v145 = v132.CFrame:vectorToWorldSpace(Vector3.FromNormalId(v123.TargetSurface));
            end;
            local v146 = nil;
            local v147 = nil;
            local v148 = nil;
            if v69(v145) == 0 then
                v146 = v143:vectorToObjectSpace((Vector3.new(1, -1, 1, 0)));
                v148 = v130:vectorToObjectSpace((Vector3.new(-1, -1, 1, 0)));
                v147 = Vector3.new(0, 1, 1, 0);
            elseif v69(v145) == 3 then
                v146 = v143:vectorToObjectSpace((Vector3.new(-1, -1, -1, 0)));
                v148 = v130:vectorToObjectSpace((Vector3.new(1, -1, -1, 0)));
                v147 = Vector3.new(0, 1, 1, 0);
            elseif v69(v145) == 1 then
                v146 = v143:vectorToObjectSpace((Vector3.new(-1, 1, 1, 0)));
                v148 = v130:vectorToObjectSpace((Vector3.new(-1, -1, 1, 0)));
                v147 = Vector3.new(1, 0, 1, 0);
            elseif v69(v145) == 4 then
                v146 = v143:vectorToObjectSpace((Vector3.new(-1, -1, 1, 0)));
                v148 = v130:vectorToObjectSpace((Vector3.new(-1, 1, 1, 0)));
                v147 = Vector3.new(1, 0, 1, 0);
            elseif v69(v145) == 2 then
                v146 = v143:vectorToObjectSpace((Vector3.new(-1, -1, 1, 0)));
                v148 = v130:vectorToObjectSpace((Vector3.new(-1, -1, -1, 0)));
                v147 = Vector3.new(1, 1, 0, 0);
            else
                v146 = v143:vectorToObjectSpace((Vector3.new(1, -1, -1, 0)));
                v148 = v130:vectorToObjectSpace((Vector3.new(1, -1, 1, 0)));
                v147 = Vector3.new(1, 1, 0, 0);
            end;
            v146 = v146 * (0.5 * l_v132_0) + 0.5 * (v136 + v137);
            v148 = v148 * (0.5 * v129) + 0.5 * (v128 + v127);
            local v149 = l_v132_1 - v146;
            local v150 = v143:pointToWorldSpace(Vector3.new(math.modf(v149.x / 4) * 4, math.modf(v149.y / 4) * 4, math.modf(v149.z / 4) * 4) * v147 + v146) - v130:vectorToWorldSpace(v148);
            local _, _, _, v154, v155, v156, v157, v158, v159, v160, v161, v162 = v130:components();
            return true, CFrame.new(v150.x, v150.y, v150.z, v154, v155, v156, v157, v158, v159, v160, v161, v162), (v69(v145));
        end;
    end;
end;
local function _(v164, v165) --[[ Line: 521 ]] --[[ Name: truncateToCircleEighth ]]
    local v166 = math.abs(v164);
    local v167 = math.abs(v165);
    local v168 = math.sqrt(v166 * v166 + v167 * v167);
    local v169 = v167 / v168;
    local v170 = 1;
    local v171 = 1;
    if v164 < 0 then
        v170 = -1;
    end;
    if v165 < 0 then
        v171 = -1;
    end;
    if v169 > 0.382683432 then
        return v168 * 0.707106781 * v170, v168 * 0.707106781 * v171;
    else
        return v168 * v170, 0;
    end;
end;
local function v173(v174, v175, v176) --[[ Line: 542 ]] --[[ Name: saveTheWelds ]]
    -- upvalues: v173 (copy)
    if v174:IsA("ManualWeld") or v174:IsA("Rotate") then
        table.insert(v175, v174);
        table.insert(v176, v174.Parent);
        return;
    else
        local l_v174_Children_0 = v174:GetChildren();
        for v178 = 1, #l_v174_Children_0 do
            v173(l_v174_Children_0[v178], v175, v176);
        end;
        return;
    end;
end;
local function _(v179, v180) --[[ Line: 554 ]] --[[ Name: restoreTheWelds ]]
    for v181 = 1, #v179 do
        v179[v181].Parent = v180[v181];
    end;
end;
v0.CanEditRegion = function(v183, v184) --[[ Line: 560 ]]
    -- upvalues: v110 (copy)
    if not v184 then
        return true, false;
    else
        local v185, v186 = v110(v183);
        if v185.X < v184.CFrame.p.X - v184.Size.X / 2 or v185.Y < v184.CFrame.p.Y - v184.Size.Y / 2 or v185.Z < v184.CFrame.p.Z - v184.Size.Z / 2 then
            return false, false;
        elseif v186.X > v184.CFrame.p.X + v184.Size.X / 2 or v186.Y > v184.CFrame.p.Y + v184.Size.Y / 2 or v186.Z > v184.CFrame.p.Z + v184.Size.Z / 2 then
            return false, false;
        else
            return true, false;
        end;
    end;
end;
v0.GetStampModel = function(v187, v188, v189) --[[ Line: 580 ]]
    if v187 == 0 then
        return nil, "No Asset";
    elseif v187 < 0 then
        return nil, "Negative Asset";
    else
        local function v190(v191) --[[ Line: 588 ]] --[[ Name: UnlockInstances ]]
            -- upvalues: v190 (copy)
            if v191:IsA("BasePart") then
                v191.Locked = false;
            end;
            for _, v193 in pairs(v191:GetChildren()) do
                v190(v193);
            end;
        end;
        local function v195(v194) --[[ Line: 597 ]] --[[ Name: getClosestColorToTerrainMaterial ]]
            if v194 == 1 then
                return BrickColor.new("Bright green");
            elseif v194 == 2 then
                return BrickColor.new("Bright yellow");
            elseif v194 == 3 then
                return BrickColor.new("Bright red");
            elseif v194 == 4 then
                return BrickColor.new("Sand red");
            elseif v194 == 5 then
                return BrickColor.new("Black");
            elseif v194 == 6 then
                return BrickColor.new("Dark stone grey");
            elseif v194 == 7 then
                return BrickColor.new("Sand blue");
            elseif v194 == 8 then
                return BrickColor.new("Deep orange");
            elseif v194 == 9 then
                return BrickColor.new("Dark orange");
            elseif v194 == 10 then
                return BrickColor.new("Reddish brown");
            elseif v194 == 11 then
                return BrickColor.new("Light orange");
            elseif v194 == 12 then
                return BrickColor.new("Light stone grey");
            elseif v194 == 13 then
                return BrickColor.new("Sand green");
            elseif v194 == 14 then
                return BrickColor.new("Medium stone grey");
            elseif v194 == 15 then
                return BrickColor.new("Really red");
            elseif v194 == 16 then
                return BrickColor.new("Really blue");
            elseif v194 == 17 then
                return BrickColor.new("Bright blue");
            else
                return BrickColor.new("Bright green");
            end;
        end;
        local function v204(v196, v197, v198) --[[ Line: 637 ]] --[[ Name: setupFakeTerrainPart ]]
            -- upvalues: v195 (copy)
            local v199 = nil;
            v199 = if not (v197 ~= 1) or v197 == 4 then Instance.new("WedgePart") else if v197 == 2 then Instance.new("CornerWedgePart") else Instance.new("Part");
            v199.Name = "MegaClusterCube";
            v199.Size = Vector3.new(4, 4, 4, 0);
            v199.BottomSurface = "Smooth";
            v199.TopSurface = "Smooth";
            v199.BrickColor = v195(v196);
            local v200 = 0;
            local v201 = 3.141592653589793;
            if v197 == 4 then
                v200 = -1.5707963267948966;
            end;
            if v197 == 2 or v197 == 3 then
                v201 = 0;
            end;
            v199.CFrame = CFrame.Angles(0, 1.5707963267948966 * v198 + v201, v200);
            if v197 == 3 then
                local l_SpecialMesh_0 = Instance.new("SpecialMesh");
                l_SpecialMesh_0.MeshType = "FileMesh";
                l_SpecialMesh_0.MeshId = "https://www.roblox.com/asset/?id=66832495";
                l_SpecialMesh_0.Scale = Vector3.new(2, 2, 2, 0);
                l_SpecialMesh_0.Parent = v199;
            end;
            local l_Vector3Value_0 = Instance.new("Vector3Value");
            l_Vector3Value_0.Value = Vector3.new(v196, v197, v198);
            l_Vector3Value_0.Name = "ClusterMaterial";
            l_Vector3Value_0.Parent = v199;
            return v199;
        end;
        local v205 = nil;
        local v206 = nil;
        loading = true;
        if v189 then
            v206 = coroutine.create(function() --[[ Line: 678 ]]
                -- upvalues: v205 (ref), v187 (copy)
                v205 = game:GetService("InsertService"):LoadAssetVersion(v187);
                loading = false;
            end);
            coroutine.resume(v206);
        else
            v206 = coroutine.create(function() --[[ Line: 684 ]]
                -- upvalues: v205 (ref), v187 (copy)
                v205 = game:GetService("InsertService"):LoadAsset(v187);
                loading = false;
            end);
            coroutine.resume(v206);
        end;
        local v207 = 0;
        local v208 = 0;
        while loading and v208 < 8 do
            v207 = tick();
            wait(1);
            v208 = v208 + tick() - v207;
        end;
        loading = false;
        if v208 >= 8 then
            return nil, "Load Time Fail";
        elseif v205 == nil then
            return nil, "Load Asset Fail";
        elseif not v205:IsA("Model") then
            return nil, "Load Type Fail";
        else
            local l_v205_Children_0 = v205:GetChildren();
            if #l_v205_Children_0 == 0 then
                return nil, "Empty Model Fail";
            else
                v190(v205);
                v205 = v205:GetChildren()[1];
                for _, v211 in pairs(l_v205_Children_0) do
                    if v211:IsA("Team") then
                        v211.Parent = game:GetService("Teams");
                    elseif v211:IsA("Sky") then
                        local l_Lighting_0 = game:GetService("Lighting");
                        for _, v214 in pairs(l_Lighting_0:GetChildren()) do
                            if v214:IsA("Sky") then
                                v214:Remove();
                            end;
                        end;
                        v211.Parent = l_Lighting_0;
                        return;
                    end;
                end;
                if v205:FindFirstChild("RobloxModel") == nil then
                    Instance.new("BoolValue", v205).Name = "RobloxModel";
                    if v205:FindFirstChild("RobloxStamper") == nil then
                        Instance.new("BoolValue", v205).Name = "RobloxStamper";
                    end;
                end;
                if v188 and v205.Name == "MegaClusterCube" then
                    if v188 == 6 then
                        local l_BoolValue_0 = Instance.new("BoolValue");
                        l_BoolValue_0.Name = "AutoWedge";
                        l_BoolValue_0.Parent = v205;
                    else
                        local l_ClusterMaterial_0 = v205:FindFirstChild("ClusterMaterial");
                        v205 = if l_ClusterMaterial_0 then if l_ClusterMaterial_0:IsA("Vector3Value") then v204(l_ClusterMaterial_0.Value.X, v188, l_ClusterMaterial_0.Value.Z) else v204(l_ClusterMaterial_0.Value, v188, 0) else v204(1, v188, 0);
                    end;
                end;
                return v205;
            end;
        end;
    end;
end;
v0.SetupStamperDragger = function(v217, v218, v219, v220, v221) --[[ Line: 779 ]]
    -- upvalues: v163 (copy), v16 (copy), v110 (copy), v48 (copy), v73 (copy), v94 (copy), v27 (copy), v61 (copy), v115 (copy), v122 (copy), v0 (copy), v173 (copy)
    if not v217 then
        error("SetupStamperDragger: modelToStamp (first arg) is nil!  Should be a stamper model");
        return nil;
    elseif not v217:IsA("Model") and not v217:IsA("BasePart") then
        error("SetupStamperDragger: modelToStamp (first arg) is neither a Model or Part!");
        return nil;
    elseif not v218 then
        error("SetupStamperDragger: Mouse (second arg) is nil!  Should be a mouse object");
        return nil;
    elseif not v218:IsA("Mouse") then
        error("SetupStamperDragger: Mouse (second arg) is not of type Mouse!");
        return nil;
    else
        local v222 = nil;
        local v223 = nil;
        local v224 = nil;
        if v219 then
            if not v219:IsA("Model") then
                error("SetupStamperDragger: StampInModel (optional third arg) is not of type 'Model'");
                return nil;
            elseif not v220 then
                error("SetupStamperDragger: AllowedStampRegion (optional fourth arg) is nil when StampInModel (optional third arg) is defined");
                return nil;
            else
                v224 = v221;
                v222 = v219;
                v223 = v220;
            end;
        end;
        local v225 = 0;
        local v226 = nil;
        local v227 = nil;
        local l_SelectionBox_0 = Instance.new("SelectionBox");
        l_SelectionBox_0.Color = BrickColor.new("Bright red");
        l_SelectionBox_0.Transparency = 0;
        l_SelectionBox_0.Archivable = false;
        local l_Part_0 = Instance.new("Part");
        l_Part_0.Parent = nil;
        l_Part_0.Size = Vector3.new(4, 4, 4, 0);
        l_Part_0.CFrame = CFrame.new();
        l_Part_0.Archivable = false;
        local l_SelectionBox_1 = Instance.new("SelectionBox");
        l_SelectionBox_1.Color = BrickColor.new("Toothpaste");
        l_SelectionBox_1.Adornee = l_Part_0;
        l_SelectionBox_1.Visible = true;
        l_SelectionBox_1.Transparency = 0;
        l_SelectionBox_1.Name = "HighScalabilityStamperLine";
        l_SelectionBox_1.Archivable = false;
        local v231 = {
            Start = nil, 
            End = nil, 
            Adorn = l_SelectionBox_1, 
            AdornPart = l_Part_0, 
            InternalLine = nil, 
            NewHint = true, 
            MorePoints = {
                nil, 
                nil
            }, 
            MoreLines = {
                nil, 
                nil
            }, 
            Dimensions = 1
        };
        local v232 = {};
        local v233 = false;
        local v234 = false;
        local v235 = false;
        local v236 = {};
        local v237 = nil;
        local l_BoolValue_1 = Instance.new("BoolValue");
        l_BoolValue_1.Archivable = false;
        l_BoolValue_1.Value = false;
        local v239 = {
            TerrainOrientation = 0, 
            CFrame = 0
        };
        local v240 = {
            Material = 1, 
            clusterType = 0, 
            clusterOrientation = 0
        };
        local function _() --[[ Line: 871 ]] --[[ Name: isMegaClusterPart ]]
            -- upvalues: v226 (ref)
            if not v226 then
                return false;
            elseif not v226.CurrentParts then
                return false;
            else
                return v226.CurrentParts:FindFirstChild("ClusterMaterial", true) or v226.CurrentParts.Name == "MegaClusterCube";
            end;
        end;
        local function v318() --[[ Line: 878 ]] --[[ Name: DoHighScalabilityRegionSelect ]]
            -- upvalues: v226 (ref), v231 (copy)
            local l_MegaClusterCube_0 = v226.CurrentParts:FindFirstChild("MegaClusterCube");
            if not l_MegaClusterCube_0 then
                if not v226.CurrentParts.Name == "MegaClusterCube" then
                    return;
                else
                    l_MegaClusterCube_0 = v226.CurrentParts;
                end;
            end;
            v231.End = l_MegaClusterCube_0.CFrame.p;
            local v243 = nil;
            local v244 = Vector3.new(0, 0, 0, 0);
            local v245 = Vector3.new(0, 0, 0, 0);
            if v231.Dimensions == 1 then
                v243 = v231.End - v231.Start;
                if math.abs(v243.X) < math.abs(v243.Y) then
                    if math.abs(v243.X) < math.abs(v243.Z) then
                        local v246 = nil;
                        local v247 = nil;
                        if math.abs(v243.Y) > math.abs(v243.Z) then
                            local l_Y_2 = v243.Y;
                            local l_Z_2 = v243.Z;
                            local v250 = math.abs(l_Y_2);
                            local v251 = math.abs(l_Z_2);
                            local v252 = math.sqrt(v250 * v250 + v251 * v251);
                            local v253 = v251 / v252;
                            local v254 = 1;
                            local v255 = 1;
                            if l_Y_2 < 0 then
                                v254 = -1;
                            end;
                            if l_Z_2 < 0 then
                                v255 = -1;
                            end;
                            local v256, v257;
                            if v253 > 0.382683432 then
                                v256 = v252 * 0.707106781 * v254;
                                v257 = v252 * 0.707106781 * v255;
                            else
                                v256 = v252 * v254;
                                v257 = 0;
                            end;
                            v246 = v256;
                            v247 = v257;
                        else
                            local l_Z_3 = v243.Z;
                            local l_Y_3 = v243.Y;
                            local v260 = math.abs(l_Z_3);
                            local v261 = math.abs(l_Y_3);
                            local v262 = math.sqrt(v260 * v260 + v261 * v261);
                            local v263 = v261 / v262;
                            local v264 = 1;
                            local v265 = 1;
                            if l_Z_3 < 0 then
                                v264 = -1;
                            end;
                            if l_Y_3 < 0 then
                                v265 = -1;
                            end;
                            local v266, v267;
                            if v263 > 0.382683432 then
                                v266 = v262 * 0.707106781 * v264;
                                v267 = v262 * 0.707106781 * v265;
                            else
                                v266 = v262 * v264;
                                v267 = 0;
                            end;
                            v247 = v266;
                            v246 = v267;
                        end;
                        v243 = Vector3.new(0, v246, v247);
                    else
                        local l_Y_4 = v243.Y;
                        local l_X_4 = v243.X;
                        local v270 = math.abs(l_Y_4);
                        local v271 = math.abs(l_X_4);
                        local v272 = math.sqrt(v270 * v270 + v271 * v271);
                        local v273 = v271 / v272;
                        local v274 = 1;
                        local v275 = 1;
                        if l_Y_4 < 0 then
                            v274 = -1;
                        end;
                        if l_X_4 < 0 then
                            v275 = -1;
                        end;
                        local v276, v277;
                        if v273 > 0.382683432 then
                            v277 = v272 * 0.707106781 * v274;
                            v276 = v272 * 0.707106781 * v275;
                        else
                            v277 = v272 * v274;
                            v276 = 0;
                        end;
                        v243 = Vector3.new(v276, v277, 0);
                    end;
                elseif math.abs(v243.Y) < math.abs(v243.Z) then
                    local v278 = nil;
                    local v279 = nil;
                    if math.abs(v243.X) > math.abs(v243.Z) then
                        local l_X_5 = v243.X;
                        local l_Z_4 = v243.Z;
                        local v282 = math.abs(l_X_5);
                        local v283 = math.abs(l_Z_4);
                        local v284 = math.sqrt(v282 * v282 + v283 * v283);
                        local v285 = v283 / v284;
                        local v286 = 1;
                        local v287 = 1;
                        if l_X_5 < 0 then
                            v286 = -1;
                        end;
                        if l_Z_4 < 0 then
                            v287 = -1;
                        end;
                        local v288, v289;
                        if v285 > 0.382683432 then
                            v288 = v284 * 0.707106781 * v286;
                            v289 = v284 * 0.707106781 * v287;
                        else
                            v288 = v284 * v286;
                            v289 = 0;
                        end;
                        v278 = v288;
                        v279 = v289;
                    else
                        local l_Z_5 = v243.Z;
                        local l_X_6 = v243.X;
                        local v292 = math.abs(l_Z_5);
                        local v293 = math.abs(l_X_6);
                        local v294 = math.sqrt(v292 * v292 + v293 * v293);
                        local v295 = v293 / v294;
                        local v296 = 1;
                        local v297 = 1;
                        if l_Z_5 < 0 then
                            v296 = -1;
                        end;
                        if l_X_6 < 0 then
                            v297 = -1;
                        end;
                        local v298, v299;
                        if v295 > 0.382683432 then
                            v298 = v294 * 0.707106781 * v296;
                            v299 = v294 * 0.707106781 * v297;
                        else
                            v298 = v294 * v296;
                            v299 = 0;
                        end;
                        v279 = v298;
                        v278 = v299;
                    end;
                    v243 = Vector3.new(v278, 0, v279);
                else
                    local l_X_7 = v243.X;
                    local l_Y_5 = v243.Y;
                    local v302 = math.abs(l_X_7);
                    local v303 = math.abs(l_Y_5);
                    local v304 = math.sqrt(v302 * v302 + v303 * v303);
                    local v305 = v303 / v304;
                    local v306 = 1;
                    local v307 = 1;
                    if l_X_7 < 0 then
                        v306 = -1;
                    end;
                    if l_Y_5 < 0 then
                        v307 = -1;
                    end;
                    local v308, v309;
                    if v305 > 0.382683432 then
                        v308 = v304 * 0.707106781 * v306;
                        v309 = v304 * 0.707106781 * v307;
                    else
                        v308 = v304 * v306;
                        v309 = 0;
                    end;
                    v243 = Vector3.new(v308, v309, 0);
                end;
                v231.InternalLine = v243;
            elseif v231.Dimensions == 2 then
                v243 = v231.MoreLines[1];
                v244 = v231.End - v231.MorePoints[1];
                v244 = v244 - v243.unit * v243.unit:Dot(v244);
                local v310 = CFrame.new(v231.Start, v231.Start + v243);
                local v311 = v310:vectorToWorldSpace((Vector3.new(0, 1, 0, 0)));
                local v312 = v310:vectorToWorldSpace((Vector3.new(1, 0, 0, 0)));
                local v313 = v312:Dot(v244);
                local v314 = v311:Dot(v244);
                v244 = if math.abs(v314) > math.abs(v313) then v244 - v312 * v313 else v244 - v311 * v314;
                v231.InternalLine = v244;
            elseif v231.Dimensions == 3 then
                v243 = v231.MoreLines[1];
                v244 = v231.MoreLines[2];
                v245 = v231.End - v231.MorePoints[2];
                v245 = v245 - v243.unit * v243.unit:Dot(v245);
                v245 = v245 - v244.unit * v244.unit:Dot(v245);
                v231.InternalLine = v245;
            end;
            local v315 = CFrame.new(v231.Start, v231.Start + v243);
            if v231.Dimensions == 1 then
                v231.AdornPart.Size = Vector3.new(4, 4, v243.magnitude + 4);
                v231.AdornPart.CFrame = v315 + v315:vectorToWorldSpace(Vector3.new(2, 2, 2, 0) - v231.AdornPart.Size / 2);
            else
                local v316 = v315:vectorToObjectSpace(v243 + v244 + v245);
                v231.AdornPart.Size = Vector3.new(4, 4, 4, 0) + Vector3.new(math.abs(v316.X), math.abs(v316.Y), (math.abs(v316.Z)));
                v231.AdornPart.CFrame = v315 + v315:vectorToWorldSpace(v316 / 2);
            end;
            local v317 = nil;
            if game:GetService("Players").LocalPlayer then
                v317 = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui");
                if v317 and v317:IsA("PlayerGui") then
                    if v231.Dimensions == 1 and v243.magnitude > 3 then
                        v231.Adorn.Parent = v317;
                    elseif v231.Dimensions > 1 then
                        v231.Adorn.Parent = v317;
                    end;
                end;
            end;
            if v317 == nil then
                v317 = game:GetService("CoreGui");
                if v231.Dimensions == 1 and v243.magnitude > 3 then
                    v231.Adorn.Parent = v317;
                    return;
                elseif v231.Dimensions > 1 then
                    v231.Adorn.Parent = v317;
                end;
            end;
        end;
        local function v362(v319) --[[ Line: 1005 ]] --[[ Name: DoStamperMouseMove ]]
            -- upvalues: v226 (ref), v163 (ref), v225 (ref), v16 (ref), v110 (ref), v48 (ref), v239 (copy), v73 (ref), v94 (ref), v235 (ref), v231 (copy), v318 (copy)
            if not v319 then
                error("Error: RbxStamper.DoStamperMouseMove: Mouse is nil");
                return;
            elseif not v319:IsA("Mouse") then
                error("Error: RbxStamper.DoStamperMouseMove: Mouse is of type", v319.className, "should be of type Mouse");
                return;
            elseif not v319.Target and GetTerrainForMouse(v319) == nil then
                return;
            elseif not v226 then
                return;
            else
                local v320, v321, v322 = v163(v319, v226);
                if not v320 then
                    error("RbxStamper.DoStamperMouseMove No configFound, returning");
                    return;
                else
                    local v323 = 0;
                    local l_AutoAlignToFace_1 = v226.CurrentParts:FindFirstChild("AutoAlignToFace");
                    if (if l_AutoAlignToFace_1 then l_AutoAlignToFace_1.Value else false) and v322 ~= 1 and v322 ~= 4 then
                        if v322 == 3 then
                            local v325 = 0 - v225;
                            local l_AutoAlignToFace_2 = v226.CurrentParts:FindFirstChild("AutoAlignToFace");
                            v323 = v325 + if l_AutoAlignToFace_2 then l_AutoAlignToFace_2.Value else false;
                        elseif v322 == 0 then
                            local v327 = 2 - v225;
                            local l_AutoAlignToFace_3 = v226.CurrentParts:FindFirstChild("AutoAlignToFace");
                            v323 = v327 + if l_AutoAlignToFace_3 then l_AutoAlignToFace_3.Value else false;
                        elseif v322 == 5 then
                            local v329 = 3 - v225;
                            local l_AutoAlignToFace_4 = v226.CurrentParts:FindFirstChild("AutoAlignToFace");
                            v323 = v329 + if l_AutoAlignToFace_4 then l_AutoAlignToFace_4.Value else false;
                        elseif v322 == 2 then
                            local v331 = 1 - v225;
                            local l_AutoAlignToFace_5 = v226.CurrentParts:FindFirstChild("AutoAlignToFace");
                            v323 = v331 + if l_AutoAlignToFace_5 then l_AutoAlignToFace_5.Value else false;
                        end;
                    end;
                    v225 = v225 + v323;
                    if v226.CurrentParts:IsA("Model") or v226.CurrentParts:IsA("Tool") then
                        local l_CurrentParts_0 = v226.CurrentParts;
                        local v334 = 1.5707963267948966 * v323;
                        l_AutoAlignToFace_1 = CFrame.Angles(0, v334, 0);
                        local l_p_1 = l_CurrentParts_0:GetModelCFrame().p;
                        v16(l_CurrentParts_0, l_AutoAlignToFace_1, l_p_1);
                    else
                        v226.CurrentParts.CFrame = CFrame.fromEulerAnglesXYZ(0, 1.5707963267948966 * v323, 0) * v226.CurrentParts.CFrame;
                    end;
                    local v336, v337 = v110(v226.CurrentParts);
                    l_AutoAlignToFace_1 = nil;
                    l_AutoAlignToFace_1 = if v226.CurrentParts:IsA("Model") then v226.CurrentParts:GetModelCFrame() else v226.CurrentParts.CFrame;
                    v336 = v336 + v321.p - l_AutoAlignToFace_1.p;
                    v337 = v337 + v321.p - l_AutoAlignToFace_1.p;
                    if v48(v336 + Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0), v337 - Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0)) then
                        if v239.CFrame and v226.CurrentParts:FindFirstChild("ClusterMaterial", true) then
                            local l_FirstChild_0 = v226.CurrentParts:FindFirstChild("ClusterMaterial", true);
                            if l_FirstChild_0:IsA("Vector3Value") and v226.CurrentParts:FindFirstChild("ClusterMaterial", true) then
                                local _ = l_FirstChild_0;
                            end;
                        end;
                        return;
                    else
                        if not not v226 and if v226.CurrentParts then v226.CurrentParts:FindFirstChild("ClusterMaterial", true) or v226.CurrentParts.Name == "MegaClusterCube" else false then
                            local v340 = game:GetService("Workspace").Terrain:WorldToCell(v321.p);
                            local v341 = game:GetService("Workspace").Terrain:CellCenterToWorld(v340.X, v340.Y, v340.Z);
                            local _, _, _, v345, v346, v347, v348, v349, v350, v351, v352, v353 = v321:components();
                            v321 = CFrame.new(v341.X, v341.Y, v341.Z, v345, v346, v347, v348, v349, v350, v351, v352, v353);
                        end;
                        v73(v321, v226.CurrentParts);
                        v239.CFrame = v321;
                        if v226.CurrentParts:FindFirstChild("ClusterMaterial", true) then
                            local l_FirstChild_1 = v226.CurrentParts:FindFirstChild("ClusterMaterial", true);
                            if l_FirstChild_1:IsA("Vector3Value") then
                                v239.TerrainOrientation = l_FirstChild_1.Value.Z;
                            end;
                        end;
                        if v319 and v319.Target and v319.Target.Parent then
                            local v355 = v319.Target:FindFirstChild("RobloxModel") or v319.Target.Parent:FindFirstChild("RobloxModel");
                            local l_UnstampableFaces_0 = v226.CurrentParts:FindFirstChild("UnstampableFaces");
                            local v357 = "";
                            local v358 = "";
                            if v355 and v355.Parent:FindFirstChild("UnstampableFaces") then
                                v357 = v355.Parent.UnstampableFaces.Value;
                            end;
                            if l_UnstampableFaces_0 then
                                v358 = l_UnstampableFaces_0.Value;
                            end;
                            local v359 = 0;
                            if v355 then
                                v359 = v94(v355.Parent, game:GetService("Workspace").CurrentCamera.CoordinateFrame.p, v319.Hit.p);
                            end;
                            for v360 in string.gmatch(v357, "[^,]+") do
                                if v359 == tonumber(v360) then
                                    v235 = true;
                                    game:GetService("JointsService"):ClearJoinAfterMoveJoints();
                                    return;
                                end;
                            end;
                            v359 = v94(v226.CurrentParts, v319.Hit.p, game:GetService("Workspace").CurrentCamera.CoordinateFrame.p);
                            for v361 in string.gmatch(v358, "[^,]+") do
                                if v359 == tonumber(v361) then
                                    v235 = true;
                                    game:GetService("JointsService"):ClearJoinAfterMoveJoints();
                                    return;
                                end;
                            end;
                        end;
                        v235 = false;
                        game:GetService("JointsService"):SetJoinAfterMoveInstance(v226.CurrentParts);
                        if not pcall(function() --[[ Line: 1150 ]]
                            -- upvalues: v319 (ref)
                            if v319 and v319.Target and v319.Target.Parent:FindFirstChild("RobloxModel") == nil then
                                return;
                            else
                                return;
                            end;
                        end) then
                            error("Error: RbxStamper.DoStamperMouseMove Mouse is nil on second check");
                            game:GetService("JointsService"):ClearJoinAfterMoveJoints();
                            v319 = nil;
                            return;
                        else
                            if v319 and v319.Target and v319.Target.Parent:FindFirstChild("RobloxModel") == nil then
                                game:GetService("JointsService"):SetJoinAfterMoveTarget(v319.Target);
                            else
                                game:GetService("JointsService"):SetJoinAfterMoveTarget(nil);
                            end;
                            game:GetService("JointsService"):ShowPermissibleJoints();
                            if not not v226 and (if v226.CurrentParts then v226.CurrentParts:FindFirstChild("ClusterMaterial", true) or v226.CurrentParts.Name == "MegaClusterCube" else false) and v231 and v231.Start then
                                v318();
                            end;
                            return;
                        end;
                    end;
                end;
            end;
        end;
        local function v371(v363, v364) --[[ Line: 1177 ]] --[[ Name: setupKeyListener ]]
            -- upvalues: v232 (ref), v226 (ref), v225 (ref), v16 (ref), v163 (ref), v73 (ref), v362 (copy), v231 (copy)
            local v365 = false;
            if v232 and v232.Paused then
                return;
            else
                v363 = string.lower(v363);
                if v363 == "r" then
                    local l_AutoAlignToFace_6 = v226.CurrentParts:FindFirstChild("AutoAlignToFace");
                    if not if l_AutoAlignToFace_6 then l_AutoAlignToFace_6.Value else false then
                        v225 = v225 + 1;
                        local l_FirstChild_2 = v226.CurrentParts:FindFirstChild("ClusterMaterial", true);
                        if l_FirstChild_2 and l_FirstChild_2:IsA("Vector3Value") then
                            l_FirstChild_2.Value = Vector3.new(l_FirstChild_2.Value.X, l_FirstChild_2.Value.Y, (l_FirstChild_2.Value.Z + 1) % 4);
                        end;
                        if v226.CurrentParts:IsA("Model") or v226.CurrentParts:IsA("Tool") then
                            local l_CurrentParts_1 = v226.CurrentParts;
                            l_AutoAlignToFace_6 = CFrame.Angles(0, 1.5707963267948966, 0);
                            local l_p_2 = l_CurrentParts_1:GetModelCFrame().p;
                            v16(l_CurrentParts_1, l_AutoAlignToFace_6, l_p_2);
                        else
                            v226.CurrentParts.CFrame = CFrame.fromEulerAnglesXYZ(0, 1.5707963267948966, 0) * v226.CurrentParts.CFrame;
                        end;
                        local v370;
                        v370, l_AutoAlignToFace_6 = v163(v364, v226);
                        configFound = v370;
                        targetCFrame = l_AutoAlignToFace_6;
                        if configFound then
                            v73(targetCFrame, v226.CurrentParts);
                            v362(v364);
                            return;
                        else
                            v365 = true;
                        end;
                    end;
                end;
                if not v365 then
                    if v363 == "c" and v231.InternalLine and v231.InternalLine.magnitude > 0 and v231.Dimensions < 3 then
                        v231.MorePoints[v231.Dimensions] = v231.End;
                        v231.MoreLines[v231.Dimensions] = v231.InternalLine;
                        v231.Dimensions = v231.Dimensions + 1;
                        v231.NewHint = true;
                    end;
                end;
                v365 = false;
                return;
            end;
        end;
        v237 = v218.KeyDown:connect(function(v372) --[[ Line: 1217 ]]
            -- upvalues: v371 (copy), v218 (copy)
            v371(v372, v218);
        end);
        local function _() --[[ Line: 1221 ]] --[[ Name: resetHighScalabilityLine ]]
            -- upvalues: v231 (copy)
            if v231 then
                v231.Start = nil;
                v231.End = nil;
                v231.InternalLine = nil;
                v231.NewHint = true;
            end;
        end;
        local function v376() --[[ Line: 1230 ]] --[[ Name: flashRedBox ]]
            -- upvalues: v226 (ref)
            local l_CoreGui_0 = game:GetService("CoreGui");
            if game:GetService("Players") and game:GetService("Players").LocalPlayer and game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui") then
                l_CoreGui_0 = game:GetService("Players").LocalPlayer.PlayerGui;
            end;
            if not v226.ErrorBox then
                return;
            else
                v226.ErrorBox.Parent = l_CoreGui_0;
                if v226.CurrentParts:IsA("Tool") then
                    v226.ErrorBox.Adornee = v226.CurrentParts.Handle;
                else
                    v226.ErrorBox.Adornee = v226.CurrentParts;
                end;
                delay(0, function() --[[ Line: 1248 ]]
                    -- upvalues: v226 (ref)
                    for _ = 1, 3 do
                        if v226.ErrorBox then
                            v226.ErrorBox.Visible = true;
                        end;
                        wait(0.13);
                        if v226.ErrorBox then
                            v226.ErrorBox.Visible = false;
                        end;
                        wait(0.13);
                    end;
                    if v226.ErrorBox then
                        v226.ErrorBox.Adornee = nil;
                        v226.ErrorBox.Parent = nil;
                    end;
                end);
                return;
            end;
        end;
        local function v382(v377) --[[ Line: 1262 ]] --[[ Name: DoStamperMouseDown ]]
            -- upvalues: v226 (ref), v231 (copy)
            if not v377 then
                error("Error: RbxStamper.DoStamperMouseDown: Mouse is nil");
                return;
            elseif not v377:IsA("Mouse") then
                error("Error: RbxStamper.DoStamperMouseDown: Mouse is of type", v377.className, "should be of type Mouse");
                return;
            elseif not v226 then
                return;
            elseif not not v226 and (if v226.CurrentParts then v226.CurrentParts:FindFirstChild("ClusterMaterial", true) or v226.CurrentParts.Name == "MegaClusterCube" else false) and v377 and v231 then
                local l_FirstChild_3 = v226.CurrentParts:FindFirstChild("MegaClusterCube", true);
                local l_Terrain_1 = game:GetService("Workspace").Terrain;
                if l_FirstChild_3 then
                    v231.Dimensions = 1;
                    local v380 = l_Terrain_1:WorldToCell(l_FirstChild_3.CFrame.p);
                    v231.Start = l_Terrain_1:CellCenterToWorld(v380.X, v380.Y, v380.Z);
                    return;
                else
                    v231.Dimensions = 1;
                    local v381 = l_Terrain_1:WorldToCell(v226.CurrentParts.CFrame.p);
                    v231.Start = l_Terrain_1:CellCenterToWorld(v381.X, v381.Y, v381.Z);
                    return;
                end;
            else
                return;
            end;
        end;
        local function _(v383, v384) --[[ Line: 1294 ]] --[[ Name: loadSurfaceTypes ]]
            v383.TopSurface = v384[1];
            v383.BottomSurface = v384[2];
            v383.LeftSurface = v384[3];
            v383.RightSurface = v384[4];
            v383.FrontSurface = v384[5];
            v383.BackSurface = v384[6];
        end;
        local function _(v386, v387) --[[ Line: 1303 ]] --[[ Name: saveSurfaceTypes ]]
            v387[v386] = {
                [1] = v386.TopSurface, 
                [2] = v386.BottomSurface, 
                [3] = v386.LeftSurface, 
                [4] = v386.RightSurface, 
                [5] = v386.FrontSurface, 
                [6] = v386.BackSurface
            };
        end;
        local _ = function(_, _) --[[ Line: 1315 ]] --[[ Name: makeSurfaceUnjoinable ]]

        end;
        local function v412(v392) --[[ Line: 1319 ]] --[[ Name: prepareModel ]]
            -- upvalues: v226 (ref), v27 (ref), v61 (ref), v225 (ref), v16 (ref), v163 (ref), v218 (copy), v73 (ref)
            if not v392 then
                return nil;
            else
                local v393 = v392:Clone();
                local v394 = {};
                local v395 = {};
                local v396 = {};
                v226 = {};
                v226.DisabledScripts = {};
                v226.TransparencyTable = {};
                v226.MaterialTable = {};
                v226.CanCollideTable = {};
                v226.AnchoredTable = {};
                v226.ArchivableTable = {};
                v226.DecalTransparencyTable = {};
                v226.SurfaceTypeTable = {};
                v27(v393, v395, v394, v396);
                if #v395 <= 0 then
                    return nil, "no parts found in modelToStamp";
                else
                    for _, v398 in pairs(v394) do
                        if not v398.Disabled then
                            v398.Disabled = true;
                            v226.DisabledScripts[#v226.DisabledScripts + 1] = v398;
                        end;
                    end;
                    for _, v400 in pairs(v395) do
                        v226.TransparencyTable[v400] = v400.Transparency;
                        v400.Transparency = 1 + 0 * v400.Transparency;
                        v226.MaterialTable[v400] = v400.Material;
                        v400.Material = Enum.Material.Plastic;
                        v226.CanCollideTable[v400] = v400.CanCollide;
                        v400.CanCollide = false;
                        v226.AnchoredTable[v400] = v400.Anchored;
                        v400.Anchored = true;
                        v226.ArchivableTable[v400] = v400.Archivable;
                        v400.Archivable = false;
                        v226.SurfaceTypeTable[v400] = {
                            [1] = v400.TopSurface, 
                            [2] = v400.BottomSurface, 
                            [3] = v400.LeftSurface, 
                            [4] = v400.RightSurface, 
                            [5] = v400.FrontSurface, 
                            [6] = v400.BackSurface
                        };
                        delay(0, function() --[[ Line: 1366 ]]
                            -- upvalues: v400 (copy), v226 (ref)
                            wait(0.5);
                            local v401 = tick();
                            local l_v401_0 = v401;
                            while l_v401_0 - v401 < 0.5 and v400 and v400:IsA("BasePart") and v400.Transparency > 0.7 do
                                local v403 = 1 - (l_v401_0 - v401) / 0.5 * 0.30000000000000004;
                                if v226.TransparencyTable and v226.TransparencyTable[v400] then
                                    v400.Transparency = v403 + (1 - v403) * v226.TransparencyTable[v400];
                                end;
                                wait(0.03);
                                l_v401_0 = tick();
                            end;
                            if v400 and v400:IsA("BasePart") and v226.TransparencyTable and v226.TransparencyTable[v400] then
                                v400.Transparency = 0.7 + 0.30000000000000004 * v226.TransparencyTable[v400];
                            end;
                        end);
                    end;
                    for _, v405 in pairs(v396) do
                        v226.DecalTransparencyTable[v405] = v405.Transparency;
                        v405.Transparency = 0.7 + 0.30000000000000004 * v405.Transparency;
                    end;
                    v61(v393, true);
                    v61(v393, false);
                    v226.CurrentParts = v393;
                    local l_AutoAlignToFace_7 = v393:FindFirstChild("AutoAlignToFace");
                    if if l_AutoAlignToFace_7 then l_AutoAlignToFace_7.Value else false then
                        v226.CurrentParts:ResetOrientationToIdentity();
                        v225 = 0;
                    else
                        local v407 = v225 * 3.141592653589793 / 2;
                        if v226.CurrentParts:IsA("Model") or v226.CurrentParts:IsA("Tool") then
                            l_AutoAlignToFace_7 = v226.CurrentParts;
                            local v408 = CFrame.Angles(0, v407, 0);
                            local l_p_3 = l_AutoAlignToFace_7:GetModelCFrame().p;
                            v16(l_AutoAlignToFace_7, v408, l_p_3);
                        else
                            v226.CurrentParts.CFrame = CFrame.fromEulerAnglesXYZ(0, v407, 0) * v226.CurrentParts.CFrame;
                        end;
                    end;
                    local l_FirstChild_4 = v226.CurrentParts:FindFirstChild("ClusterMaterial", true);
                    if l_FirstChild_4 and l_FirstChild_4:IsA("Vector3Value") then
                        l_FirstChild_4.Value = Vector3.new(l_FirstChild_4.Value.X, l_FirstChild_4.Value.Y, (l_FirstChild_4.Value.Z + v225) % 4);
                    end;
                    local v411;
                    l_AutoAlignToFace_7, v411 = v163(v218, v226);
                    if l_AutoAlignToFace_7 then
                        v226.CurrentParts = v73(v411, v226.CurrentParts);
                    end;
                    game:GetService("JointsService"):SetJoinAfterMoveInstance(v226.CurrentParts);
                    return v393, v395;
                end;
            end;
        end;
        local function v426(v413, v414) --[[ Line: 1433 ]] --[[ Name: checkTerrainBlockCollisions ]]
            -- upvalues: v226 (ref), v115 (ref), v122 (ref), v223 (ref)
            local l_CellCenterToWorld_0 = game:GetService("Workspace").Terrain.CellCenterToWorld;
            local v416 = l_CellCenterToWorld_0(game:GetService("Workspace").Terrain, v413.X, v413.Y, v413.Z);
            local l_PartsInRegion3_1 = game:GetService("Workspace"):FindPartsInRegion3(Region3.new(v416 - Vector3.new(2, 2, 2, 0) + Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0), v416 + Vector3.new(2, 2, 2, 0) - Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0)), v226.CurrentParts, 100);
            local v418 = false;
            for v419 = 1, #l_PartsInRegion3_1 do
                if v115(l_PartsInRegion3_1[v419]) then
                    v418 = true;
                    break;
                end;
            end;
            if not v418 then
                local v420 = {};
                for v421 = 1, #l_PartsInRegion3_1 do
                    if l_PartsInRegion3_1[v421].Parent and not v420[l_PartsInRegion3_1[v421].Parent] and l_PartsInRegion3_1[v421].Parent:FindFirstChild("Humanoid") and l_PartsInRegion3_1[v421].Parent:FindFirstChild("Humanoid"):IsA("Humanoid") then
                        local l_Torso_0 = l_PartsInRegion3_1[v421].Parent:FindFirstChild("Torso");
                        v420[l_PartsInRegion3_1[v421].Parent] = true;
                        if l_Torso_0 then
                            local v423 = v416.Y + 5;
                            if v122(l_Torso_0, v423, v226) then
                                l_Torso_0.CFrame = l_Torso_0.CFrame + Vector3.new(0, v423 - l_Torso_0.CFrame.p.Y, 0);
                            else
                                v418 = true;
                                break;
                            end;
                        end;
                    end;
                end;
            end;
            if not v418 then
                local v424 = true;
                if v414 and v223 then
                    local v425 = l_CellCenterToWorld_0(game:GetService("Workspace").Terrain, v413.X, v413.Y, v413.Z);
                    if v425.X + 2 > v223.CFrame.p.X + v223.Size.X / 2 then
                        return false;
                    elseif v425.X - 2 < v223.CFrame.p.X - v223.Size.X / 2 then
                        return false;
                    elseif v425.Y + 2 > v223.CFrame.p.Y + v223.Size.Y / 2 then
                        return false;
                    elseif v425.Y - 2 < v223.CFrame.p.Y - v223.Size.Y / 2 then
                        return false;
                    elseif v425.Z + 2 > v223.CFrame.p.Z + v223.Size.Z / 2 then
                        return false;
                    elseif v425.Z - 2 < v223.CFrame.p.Z - v223.Size.Z / 2 then
                        v424 = false;
                    end;
                end;
                return v424;
            else
                return false;
            end;
        end;
        local function v453(v427) --[[ Line: 1501 ]] --[[ Name: ResolveMegaClusterStamp ]]
            -- upvalues: v231 (copy), v226 (ref), v426 (copy)
            local v428 = false;
            local _ = game:GetService("Workspace").Terrain;
            local l_InternalLine_0 = v231.InternalLine;
            local l_Max_0 = game:GetService("Workspace").Terrain.MaxExtents.Max;
            local l_Min_0 = game:GetService("Workspace").Terrain.MaxExtents.Min;
            local v433 = 1;
            local v434 = 0;
            local v435 = 0;
            local v436 = false;
            if v226.CurrentParts:FindFirstChild("AutoWedge") then
                v436 = true;
            end;
            if v226.CurrentParts:FindFirstChild("ClusterMaterial", true) then
                v433 = v226.CurrentParts:FindFirstChild("ClusterMaterial", true);
                if v433:IsA("Vector3Value") then
                    v434 = v433.Value.Y;
                    v435 = v433.Value.Z;
                    v433 = v433.Value.X;
                elseif v433:IsA("IntValue") then
                    v433 = v433.Value;
                end;
            end;
            if v231.Adorn.Parent and v231.Start and (v231.Dimensions > 1 or l_InternalLine_0 and l_InternalLine_0.magnitude > 0) then
                local v437 = game:GetService("Workspace").Terrain:WorldToCell(v231.Start);
                local v438 = {
                    0, 
                    0, 
                    0
                };
                local v439 = {
                    0, 
                    0, 
                    0
                };
                local v440 = {
                    0, 
                    0, 
                    0
                };
                local l_Terrain_3 = game:GetService("Workspace").Terrain;
                local v442 = {
                    nil, 
                    nil, 
                    nil
                };
                local v443 = {
                    Vector3.new(0, 0, 0, 0), 
                    Vector3.new(0, 0, 0, 0), 
                    (Vector3.new(0, 0, 0, 0))
                };
                local v444 = {
                    Vector3.new(1, 0, 0, 0), 
                    Vector3.new(0, 1, 0, 0), 
                    (Vector3.new(0, 0, 1, 0))
                };
                local v445 = {};
                if v231.Dimensions > 1 then
                    table.insert(v445, v231.MoreLines[1]);
                end;
                if l_InternalLine_0 and l_InternalLine_0.magnitude > 0 then
                    table.insert(v445, l_InternalLine_0);
                end;
                if v231.Dimensions > 2 then
                    table.insert(v445, v231.MoreLines[2]);
                end;
                for v446 = 1, #v445 do
                    v445[v446] = Vector3.new(math.floor(v445[v446].X + 0.5), math.floor(v445[v446].Y + 0.5), (math.floor(v445[v446].Z + 0.5)));
                    if v445[v446].X > 0 then
                        v438[v446] = 1;
                    elseif v445[v446].X < 0 then
                        v438[v446] = -1;
                    end;
                    if v445[v446].Y > 0 then
                        v439[v446] = 1;
                    elseif v445[v446].Y < 0 then
                        v439[v446] = -1;
                    end;
                    if v445[v446].Z > 0 then
                        v440[v446] = 1;
                    elseif v445[v446].Z < 0 then
                        v440[v446] = -1;
                    end;
                    v442[v446] = Vector3.new(v438[v446], v439[v446], v440[v446]);
                    if v442[v446].magnitude < 0.9 then
                        v442[v446] = nil;
                    end;
                end;
                if not v445[2] then
                    v445[2] = Vector3.new(0, 0, 0, 0);
                end;
                if not v445[3] then
                    v445[3] = Vector3.new(0, 0, 0, 0);
                end;
                local l_FirstChild_5 = v226.CurrentParts:FindFirstChild("WaterForceTag", true);
                local l_FirstChild_6 = v226.CurrentParts:FindFirstChild("WaterForceDirectionTag", true);
                while v443[3].magnitude * 4 <= v445[3].magnitude do
                    local v449 = 1;
                    while v449 < 4 do
                        v443[2] = Vector3.new(0, 0, 0, 0);
                        while v443[2].magnitude * 4 <= v445[2].magnitude do
                            local v450 = 1;
                            while v450 < 4 do
                                v443[1] = Vector3.new(0, 0, 0, 0);
                                while v443[1].magnitude * 4 <= v445[1].magnitude do
                                    local v451 = v443[1] + v443[2] + v443[3];
                                    local v452 = Vector3int16.new(v437.X + v451.X, v437.Y + v451.Y, v437.Z + v451.Z);
                                    if v452.X >= l_Min_0.X and v452.Y >= l_Min_0.Y and v452.Z >= l_Min_0.Z and v452.X < l_Max_0.X and v452.Y < l_Max_0.Y and v452.Z < l_Max_0.Z and v426(v452, v427) then
                                        if l_FirstChild_5 then
                                            l_Terrain_3:SetWaterCell(v452.X, v452.Y, v452.Z, Enum.WaterForce[l_FirstChild_5.Value], Enum.WaterDirection[l_FirstChild_6.Value]);
                                        else
                                            l_Terrain_3:SetCell(v452.X, v452.Y, v452.Z, v433, v434, v435);
                                        end;
                                        v428 = true;
                                        if v436 then
                                            game:GetService("Workspace").Terrain:AutowedgeCells(Region3int16.new(Vector3int16.new(v452.x - 1, v452.y - 1, v452.z - 1), Vector3int16.new(v452.x + 1, v452.y + 1, v452.z + 1)));
                                        end;
                                    end;
                                    v443[1] = v443[1] + v442[1];
                                end;
                                if v442[2] then
                                    while v450 < 4 and v444[v450]:Dot(v442[2]) == 0 do
                                        v450 = v450 + 1;
                                    end;
                                    if v450 < 4 then
                                        v443[2] = v443[2] + v444[v450] * v444[v450]:Dot(v442[2]);
                                    end;
                                    v450 = v450 + 1;
                                else
                                    v443[2] = Vector3.new(1, 0, 0, 0);
                                    v450 = 4;
                                end;
                                if v443[2].magnitude * 4 > v445[2].magnitude then
                                    v450 = 4;
                                end;
                            end;
                        end;
                        if v442[3] then
                            while v449 < 4 and v444[v449]:Dot(v442[3]) == 0 do
                                v449 = v449 + 1;
                            end;
                            if v449 < 4 then
                                v443[3] = v443[3] + v444[v449] * v444[v449]:Dot(v442[3]);
                            end;
                            v449 = v449 + 1;
                        else
                            v443[3] = Vector3.new(1, 0, 0, 0);
                            v449 = 4;
                        end;
                        if v443[3].magnitude * 4 > v445[3].magnitude then
                            v449 = 4;
                        end;
                    end;
                end;
            end;
            v231.Start = nil;
            v231.Adorn.Parent = nil;
            if v428 then
                v226.CurrentParts.Parent = nil;
                pcall(function() --[[ Line: 1634 ]]
                    game:GetService("ChangeHistoryService"):SetWaypoint("StamperMulti");
                end);
            end;
            return v428;
        end;
        local function v501(v454) --[[ Line: 1640 ]] --[[ Name: DoStamperMouseUp ]]
            -- upvalues: v226 (ref), v231 (copy), v222 (ref), v0 (ref), v223 (ref), v224 (ref), v235 (ref), v376 (copy), v110 (ref), v163 (ref), v48 (ref), v115 (ref), v122 (ref), v453 (copy), v426 (copy), v240 (copy), v225 (ref), v173 (ref), v61 (ref)
            if not v454 then
                error("Error: RbxStamper.DoStamperMouseUp: Mouse is nil");
                return false;
            elseif not v454:IsA("Mouse") then
                error("Error: RbxStamper.DoStamperMouseUp: Mouse is of type", v454.className, "should be of type Mouse");
                return false;
            elseif not v226.Dragger then
                error("Error: RbxStamper.DoStamperMouseUp: stampData.Dragger is nil");
                return false;
            elseif not v231 then
                return false;
            else
                local v455 = nil;
                if v222 then
                    local v456 = nil;
                    if not not v226 and (if v226.CurrentParts then v226.CurrentParts:FindFirstChild("ClusterMaterial", true) or v226.CurrentParts.Name == "MegaClusterCube" else false) and v231 and v231.Start and v231.InternalLine and v231.InternalLine.magnitude > 0 then
                        v456 = true;
                        v455 = true;
                    else
                        local v457, v458 = v0.CanEditRegion(v226.CurrentParts, v223);
                        v456 = v457;
                        v455 = v458;
                    end;
                    if not v456 then
                        if v224 then
                            v224();
                        end;
                        return false;
                    end;
                end;
                if v235 then
                    v376();
                    return false;
                else
                    local v459, v460 = v0.CanEditRegion(v226.CurrentParts, v223);
                    if not v459 then
                        if v224 then
                            v224();
                        end;
                        return false;
                    else
                        local v461, v462 = v110(v226.CurrentParts);
                        local v463, v464 = v163(v454, v226);
                        configFound = v463;
                        targetCFrame = v464;
                        if configFound and not v231.Adorn.Parent then
                            if v48(v461 + Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0), v462 - Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0)) then
                                v376();
                                return false;
                            else
                                v463 = game:GetService("Workspace"):FindPartsInRegion3(Region3.new(v461 + Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0), v462 - Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896, 0)), v226.CurrentParts, 100);
                                for v465 = 1, #v463 do
                                    if v115(v463[v465]) then
                                        v376();
                                        return false;
                                    end;
                                end;
                                v464 = {};
                                for v466 = 1, #v463 do
                                    if v463[v466].Parent and not v464[v463[v466].Parent] and v463[v466].Parent:FindFirstChild("Humanoid") and v463[v466].Parent:FindFirstChild("Humanoid"):IsA("Humanoid") then
                                        local l_Torso_1 = v463[v466].Parent:FindFirstChild("Torso");
                                        v464[v463[v466].Parent] = true;
                                        if l_Torso_1 then
                                            local v468 = v462.Y + 3;
                                            if v122(l_Torso_1, v468, v226) then
                                                l_Torso_1.CFrame = l_Torso_1.CFrame + Vector3.new(0, v468 - l_Torso_1.CFrame.p.Y, 0);
                                            else
                                                v376();
                                                return false;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        elseif not configFound and (not v231.Start or not v231.Adorn.Parent) then
                            if v231 then
                                v231.Start = nil;
                                v231.End = nil;
                                v231.InternalLine = nil;
                                v231.NewHint = true;
                            end;
                            return false;
                        end;
                        if game:GetService("Players").LocalPlayer and game:GetService("Players").LocalPlayer.Character then
                            v464 = game:GetService("Players").LocalPlayer.Character:FindFirstChild("StampTracker");
                            if v464 and not v464.Value then
                                v464.Value = true;
                            end;
                        end;
                        if v231.Start and v231.Adorn.Parent and not not v226 and (if v226.CurrentParts then v226.CurrentParts:FindFirstChild("ClusterMaterial", true) or v226.CurrentParts.Name == "MegaClusterCube" else false) and (v453(v460) or v460) then
                            v226.CurrentParts.Parent = nil;
                            return true;
                        else
                            v231.Start = nil;
                            v231.Adorn.Parent = nil;
                            v463 = game:GetService("Workspace").Terrain;
                            if not not v226 and if v226.CurrentParts then v226.CurrentParts:FindFirstChild("ClusterMaterial", true) or v226.CurrentParts.Name == "MegaClusterCube" else false then
                                v464 = nil;
                                v464 = if v226.CurrentParts:IsA("Model") then v463:WorldToCell(v226.CurrentParts:GetModelCFrame().p) else v463:WorldToCell(v226.CurrentParts.CFrame.p);
                                local l_Max_1 = game:GetService("Workspace").Terrain.MaxExtents.Max;
                                local l_Min_1 = game:GetService("Workspace").Terrain.MaxExtents.Min;
                                if v426(v464, false) then
                                    local l_FirstChild_7 = v226.CurrentParts:FindFirstChild("ClusterMaterial", true);
                                    local l_FirstChild_8 = v226.CurrentParts:FindFirstChild("WaterForceTag", true);
                                    local l_FirstChild_9 = v226.CurrentParts:FindFirstChild("WaterForceDirectionTag", true);
                                    if v464.X >= l_Min_1.X and v464.Y >= l_Min_1.Y and v464.Z >= l_Min_1.Z and v464.X < l_Max_1.X and v464.Y < l_Max_1.Y and v464.Z < l_Max_1.Z then
                                        if l_FirstChild_8 then
                                            v463:SetWaterCell(v464.X, v464.Y, v464.Z, Enum.WaterForce[l_FirstChild_8.Value], Enum.WaterDirection[l_FirstChild_9.Value]);
                                        elseif not l_FirstChild_7 then
                                            v463:SetCell(v464.X, v464.Y, v464.Z, v240.Material, v240.clusterType, v225 % 4);
                                        elseif l_FirstChild_7:IsA("Vector3Value") then
                                            v463:SetCell(v464.X, v464.Y, v464.Z, l_FirstChild_7.Value.X, l_FirstChild_7.Value.Y, l_FirstChild_7.Value.Z);
                                        else
                                            v463:SetCell(v464.X, v464.Y, v464.Z, l_FirstChild_7.Value, 0, 0);
                                        end;
                                        local v474 = false;
                                        if v226.CurrentParts:FindFirstChild("AutoWedge") then
                                            v474 = true;
                                        end;
                                        if v474 then
                                            game:GetService("Workspace").Terrain:AutowedgeCells(Region3int16.new(Vector3int16.new(v464.x - 1, v464.y - 1, v464.z - 1), Vector3int16.new(v464.x + 1, v464.y + 1, v464.z + 1)));
                                        end;
                                        v226.CurrentParts.Parent = nil;
                                        pcall(function() --[[ Line: 1830 ]]
                                            game:GetService("ChangeHistoryService"):SetWaypoint("StamperSingle");
                                        end);
                                        return true;
                                    end;
                                else
                                    v376();
                                    return false;
                                end;
                            end;
                            v464 = function() --[[ Line: 1840 ]] --[[ Name: getPlayer ]]
                                if game:GetService("Players").LocalPlayer then
                                    return game:GetService("Players").LocalPlayer;
                                else
                                    return nil;
                                end;
                            end;
                            if v226.CurrentParts:IsA("Model") or v226.CurrentParts:IsA("Tool") then
                                if v226.CurrentParts:IsA("Model") then
                                    local v475 = {};
                                    local v476 = {};
                                    v173(v226.CurrentParts, v475, v476);
                                    v226.CurrentParts:BreakJoints();
                                    v226.CurrentParts:MakeJoints();
                                    for v477 = 1, #v475 do
                                        v475[v477].Parent = v476[v477];
                                    end;
                                end;
                                local l_PlayerIdTag_0 = v226.CurrentParts:FindFirstChild("PlayerIdTag");
                                local l_PlayerNameTag_0 = v226.CurrentParts:FindFirstChild("PlayerNameTag");
                                if l_PlayerIdTag_0 ~= nil then
                                    local v480 = if game:GetService("Players").LocalPlayer then game:GetService("Players").LocalPlayer else nil;
                                    if v480 ~= nil then
                                        l_PlayerIdTag_0.Value = v480.UserId;
                                    end;
                                end;
                                if l_PlayerNameTag_0 ~= nil and game:GetService("Players").LocalPlayer then
                                    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
                                    if l_LocalPlayer_0 ~= nil then
                                        l_PlayerNameTag_0.Value = l_LocalPlayer_0.Name;
                                    end;
                                end;
                                if v226.CurrentParts:FindFirstChild("RobloxModel") == nil then
                                    Instance.new("BoolValue", v226.CurrentParts).Name = "RobloxModel";
                                    if v226.CurrentParts:FindFirstChild("RobloxStamper") == nil then
                                        Instance.new("BoolValue", v226.CurrentParts).Name = "RobloxStamper";
                                    end;
                                end;
                            else
                                v226.CurrentParts:BreakJoints();
                                if v226.CurrentParts:FindFirstChild("RobloxStamper") == nil then
                                    Instance.new("BoolValue", v226.CurrentParts).Name = "RobloxStamper";
                                end;
                            end;
                            game:GetService("JointsService"):CreateJoinAfterMoveJoints();
                            for v482, v483 in pairs(v226.TransparencyTable) do
                                v482.Transparency = v483;
                            end;
                            for v484, v485 in pairs(v226.ArchivableTable) do
                                v484.Archivable = v485;
                            end;
                            for v486, v487 in pairs(v226.MaterialTable) do
                                v486.Material = v487;
                            end;
                            for v488, v489 in pairs(v226.CanCollideTable) do
                                v488.CanCollide = v489;
                            end;
                            for v490, v491 in pairs(v226.AnchoredTable) do
                                v490.Anchored = v491;
                            end;
                            for v492, v493 in pairs(v226.DecalTransparencyTable) do
                                v492.Transparency = v493;
                            end;
                            for v494, v495 in pairs(v226.SurfaceTypeTable) do
                                v494.TopSurface = v495[1];
                                v494.BottomSurface = v495[2];
                                v494.LeftSurface = v495[3];
                                v494.RightSurface = v495[4];
                                v494.FrontSurface = v495[5];
                                v494.BackSurface = v495[6];
                            end;
                            if not not v226 and if v226.CurrentParts then v226.CurrentParts:FindFirstChild("ClusterMaterial", true) or v226.CurrentParts.Name == "MegaClusterCube" else false then
                                v226.CurrentParts.Transparency = 0;
                            end;
                            v61(v226.CurrentParts, true);
                            v226.TransparencyTable = nil;
                            v226.ArchivableTable = nil;
                            v226.MaterialTable = nil;
                            v226.CanCollideTable = nil;
                            v226.AnchoredTable = nil;
                            v226.SurfaceTypeTable = nil;
                            if v226.CurrentParts:FindFirstChild("RobloxModel") == nil then
                                Instance.new("BoolValue", v226.CurrentParts).Name = "RobloxModel";
                            end;
                            for _, v497 in pairs(v226.DisabledScripts) do
                                v497.Disabled = false;
                            end;
                            for _, v499 in pairs(v226.DisabledScripts) do
                                local l_Parent_0 = v499.Parent;
                                v499.Parent = nil;
                                v499:Clone().Parent = l_Parent_0;
                            end;
                            v226.DisabledScripts = nil;
                            v226.Dragger = nil;
                            v226.CurrentParts = nil;
                            pcall(function() --[[ Line: 1958 ]]
                                game:GetService("ChangeHistoryService"):SetWaypoint("StampedObject");
                            end);
                            return true;
                        end;
                    end;
                end;
            end;
        end;
        local function v503() --[[ Line: 1962 ]] --[[ Name: pauseStamper ]]
            -- upvalues: v236 (ref), v226 (ref), v231 (copy)
            for v502 = 1, #v236 do
                v236[v502]:disconnect();
                v236[v502] = nil;
            end;
            v236 = {};
            if v226 and v226.CurrentParts then
                v226.CurrentParts.Parent = nil;
                v226.CurrentParts:Remove();
            end;
            if v231 then
                v231.Start = nil;
                v231.End = nil;
                v231.InternalLine = nil;
                v231.NewHint = true;
            end;
            game:GetService("JointsService"):ClearJoinAfterMoveJoints();
        end;
        local function v513(v504, v505, v506) --[[ Line: 1980 ]] --[[ Name: prepareUnjoinableSurfaces ]]
            local v507 = {
                Vector3.new(1, 0, 0, 0), 
                Vector3.new(0, 1, 0, 0), 
                (Vector3.new(0, 0, 1, 0))
            };
            local v508 = 1;
            if v506 < 0 then
                v508 = v508 * -1;
                v506 = v506 * -1;
            end;
            local v509 = v508 * v504:vectorToWorldSpace(v507[v506]);
            for v510 = 1, #v505 do
                local v511 = v505[v510];
                local v512 = v511.CFrame:vectorToObjectSpace(v509);
                if math.abs(v512.X) > math.abs(v512.Y) then
                    if math.abs(v512.X) > math.abs(v512.Z) then
                        if v512.X > 0 then
                            v511.RightSurface = "Unjoinable";
                        else
                            v511.LeftSurface = "Unjoinable";
                        end;
                    elseif v512.Z > 0 then
                        v511.BackSurface = "Unjoinable";
                    else
                        v511.FrontSurface = "Unjoinable";
                    end;
                elseif math.abs(v512.Y) > math.abs(v512.Z) then
                    if v512.Y > 0 then
                        v511.TopSurface = "Unjoinable";
                    else
                        v511.BottomSurface = "Unjoinable";
                    end;
                elseif v512.Z > 0 then
                    v511.BackSurface = "Unjoinable";
                else
                    v511.FrontSurface = "Unjoinable";
                end;
            end;
        end;
        local function v521() --[[ Line: 2007 ]] --[[ Name: resumeStamper ]]
            -- upvalues: v412 (copy), v217 (ref), v513 (copy), v226 (ref), l_SelectionBox_0 (copy), v222 (ref), v240 (copy), v227 (ref), v218 (copy), v362 (copy), v236 (ref), v233 (ref), v234 (ref), v382 (copy), l_BoolValue_1 (copy), v501 (copy), v231 (copy)
            local v514, v515 = v412(v217);
            if not v514 or not v515 then
                return;
            else
                local l_v514_FirstChild_0 = v514:FindFirstChild("UnjoinableFaces", true);
                if l_v514_FirstChild_0 then
                    for v517 in string.gmatch(l_v514_FirstChild_0.Value, "[^,]*") do
                        if tonumber(v517) then
                            if v514:IsA("Model") then
                                v513(v514:GetModelCFrame(), v515, (tonumber(v517)));
                            else
                                v513(v514.CFrame, v515, (tonumber(v517)));
                            end;
                        end;
                    end;
                end;
                v226.ErrorBox = l_SelectionBox_0;
                if v222 then
                    v514.Parent = v222;
                else
                    v514.Parent = workspace:WaitForChild("Stuff");
                end;
                if v514:FindFirstChild("ClusterMaterial", true) then
                    local l_v514_FirstChild_1 = v514:FindFirstChild("ClusterMaterial", true);
                    if l_v514_FirstChild_1:IsA("Vector3Value") then
                        v240.Material = l_v514_FirstChild_1.Value.X;
                        v240.clusterType = l_v514_FirstChild_1.Value.Y;
                        v240.clusterOrientation = l_v514_FirstChild_1.Value.Z;
                    elseif l_v514_FirstChild_1:IsA("IntValue") then
                        v240.Material = l_v514_FirstChild_1.Value;
                    end;
                end;
                pcall(function() --[[ Line: 2046 ]]
                    -- upvalues: v227 (ref), v218 (ref)
                    v227 = v218.Target;
                end);
                if v227 and v227.Parent:FindFirstChild("RobloxModel") == nil then
                    game:GetService("JointsService"):SetJoinAfterMoveTarget(v227);
                else
                    game:GetService("JointsService"):SetJoinAfterMoveTarget(nil);
                end;
                game:GetService("JointsService"):ShowPermissibleJoints();
                for _, v520 in pairs(v226.DisabledScripts) do
                    if v520.Name == "GhostRemovalScript" then
                        v520.Parent = v226.CurrentParts;
                    end;
                end;
                v226.Dragger = Instance.new("Dragger");
                v226.Dragger:MouseDown(v515[1], Vector3.new(0, 0, 0, 0), v515);
                v226.Dragger:MouseUp();
                v362(v218);
                table.insert(v236, v218.Move:connect(function() --[[ Line: 2069 ]]
                    -- upvalues: v233 (ref), v234 (ref), v362 (ref), v218 (ref)
                    if v233 or v234 then
                        return;
                    else
                        v233 = true;
                        v362(v218);
                        v233 = false;
                        return;
                    end;
                end));
                table.insert(v236, v218.Button1Down:connect(function() --[[ Line: 2076 ]]
                    -- upvalues: v382 (ref), v218 (ref)
                    v382(v218);
                end));
                table.insert(v236, v218.Button1Up:connect(function() --[[ Line: 2080 ]]
                    -- upvalues: v234 (ref), v233 (ref), l_BoolValue_1 (ref), v501 (ref), v218 (ref), v231 (ref)
                    v234 = true;
                    while v233 do
                        wait();
                    end;
                    l_BoolValue_1.Value = v501(v218);
                    if v231 then
                        v231.Start = nil;
                        v231.End = nil;
                        v231.InternalLine = nil;
                        v231.NewHint = true;
                    end;
                    v234 = false;
                end));
                l_BoolValue_1.Value = false;
                return;
            end;
        end;
        local function _(v522) --[[ Line: 2091 ]] --[[ Name: resetStamperState ]]
            -- upvalues: v217 (ref), v503 (copy), v521 (copy)
            if v522 then
                if not v522:IsA("Model") and not v522:IsA("BasePart") then
                    error("resetStamperState: newModelToStamp (first arg) is not nil, but not a model or part!");
                end;
                v217 = v522;
            end;
            v503();
            v521();
        end;
        v503();
        v521();
        v232.Stamped = l_BoolValue_1;
        v232.Paused = false;
        v232.LoadNewModel = function(v524) --[[ Line: 2116 ]]
            -- upvalues: v217 (ref), v503 (copy), v521 (copy)
            if v524 and not v524:IsA("Model") and not v524:IsA("BasePart") then
                error("Control.LoadNewModel: newStampModel (first arg) is not a Model or Part!");
                return nil;
            else
                if v524 then
                    if not v524:IsA("Model") and not v524:IsA("BasePart") then
                        error("resetStamperState: newModelToStamp (first arg) is not nil, but not a model or part!");
                    end;
                    v217 = v524;
                end;
                v503();
                v521();
                return;
            end;
        end;
        v232.ReloadModel = function() --[[ Line: 2124 ]]
            -- upvalues: v503 (copy), v521 (copy)
            v503();
            v521();
        end;
        v232.Pause = function() --[[ Line: 2128 ]]
            -- upvalues: v232 (ref), v503 (copy)
            if not v232.Paused then
                v503();
                v232.Paused = true;
                return;
            else
                print("RbxStamper Warning: Tried to call Control.Pause() when already paused");
                return;
            end;
        end;
        v232.Resume = function() --[[ Line: 2137 ]]
            -- upvalues: v232 (ref), v521 (copy)
            if v232.Paused then
                v521();
                v232.Paused = false;
                return;
            else
                print("RbxStamper Warning: Tried to call Control.Resume() without Pausing First");
                return;
            end;
        end;
        v232.ResetRotation = function() --[[ Line: 2146 ]]

        end;
        v232.Destroy = function() --[[ Line: 2152 ]]
            -- upvalues: v236 (ref), v237 (ref), l_SelectionBox_1 (copy), l_Part_0 (copy), l_SelectionBox_0 (copy), v226 (ref), v232 (ref)
            for v525 = 1, #v236 do
                v236[v525]:disconnect();
                v236[v525] = nil;
            end;
            if v237 then
                v237:disconnect();
            end;
            game:GetService("JointsService"):ClearJoinAfterMoveJoints();
            if l_SelectionBox_1 then
                l_SelectionBox_1:Destroy();
            end;
            if l_Part_0 then
                l_Part_0:Destroy();
            end;
            if l_SelectionBox_0 then
                l_SelectionBox_0:Destroy();
            end;
            if v226 then
                if v226.Dragger then
                    v226.Dragger:Destroy();
                end;
                if v226.CurrentParts then
                    v226.CurrentParts:Destroy();
                end;
            end;
            if v232 and v232.Stamped then
                v232.Stamped:Destroy();
            end;
            v232 = nil;
        end;
        return v232;
    end;
end;
v0.Help = function(v526) --[[ Line: 2185 ]]
    -- upvalues: v0 (copy)
    if v526 == "GetStampModel" or v526 == v0.GetStampModel then
        return "Function GetStampModel.  Arguments: assetId, useAssetVersionId.  assetId is the asset to load in, define useAssetVersionId as true if assetId is a version id instead of a relative assetId.  Side effect: returns a model of the assetId, or a string with error message if something fails";
    elseif v526 == "SetupStamperDragger" or v526 == v0.SetupStamperDragger then
        return "Function SetupStamperDragger. Side Effect: Creates 4x4 stamping mechanism for building out parts quickly. Arguments: ModelToStamp, Mouse, LegalStampCheckFunction. ModelToStamp should be a Model or Part, preferrably loaded from RbxStamper.GetStampModel and should have extents that are multiples of 4.  Mouse should be a mouse object (obtained from things such as Tool.OnEquipped), used to drag parts around 'stamp' them out. LegalStampCheckFunction is optional, used as a callback with a table argument (table is full of instances about to be stamped). Function should return either true or false, false stopping the stamp action.";
    else
        return;
    end;
end;
return v0;