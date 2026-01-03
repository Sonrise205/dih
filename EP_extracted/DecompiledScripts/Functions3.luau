Players = game:GetService("Players");
Debris = game:GetService("Debris");
Functions = {
    CheckTableForString = function(v0, v1) --[[ Line: 8 ]]
        for _, v3 in pairs(v0) do
            if string.lower(v3) == string.lower(v1) then
                return true;
            end;
        end;
        return false;
    end, 
    CheckIntangible = function(v4) --[[ Line: 17 ]]
        local v5 = {
            "Water", 
            "Arrow", 
            "Projectile", 
            "Effect", 
            "Rail", 
            "Laser", 
            "Ray", 
            "Bullet", 
            "ParticlePart"
        };
        if v4 and v4.Parent then
            if v4.Transparency >= 1 and not v4.CanCollide or Functions.CheckTableForString(v5, v4.Name) then
                return true;
            else
                local l_Parent_0 = v4.Parent;
                local l_Humanoid_0 = l_Parent_0.Parent:FindFirstChild("Humanoid");
                if l_Humanoid_0 and l_Humanoid_0.Health > 0 and l_Parent_0:IsA("Accoutrement") then
                    return true;
                end;
            end;
        end;
        return false;
    end, 
    CastRay = function(v8, v9, v10, v11, v12) --[[ Line: 33 ]]
        local l_PartOnRayWithIgnoreList_0, v14, v15 = game:GetService("Workspace"):FindPartOnRayWithIgnoreList(Ray.new(v8, v9 * v10), v11);
        if l_PartOnRayWithIgnoreList_0 and Functions.CheckIntangible(l_PartOnRayWithIgnoreList_0) then
            if v12 then
                wait();
            end;
            local v16, v17, v18 = Functions.CastRay(v14 + v9 * 0.01, v9, v10 - (v8 - v14).magnitude, v11, v12);
            l_PartOnRayWithIgnoreList_0 = v16;
            v14 = v17;
            v15 = v18;
        end;
        return l_PartOnRayWithIgnoreList_0, v14, v15;
    end, 
    CheckTableForInstance = function(v19, v20) --[[ Line: 44 ]]
        for _, v22 in pairs(v19) do
            if v22 == v20 then
                return true;
            end;
        end;
        return false;
    end, 
    GetAllConnectedParts = function(v23) --[[ Line: 53 ]]
        local v24 = {};
        local function v25(v26) --[[ Line: 55 ]] --[[ Name: GetConnectedParts ]]
            -- upvalues: v24 (copy), v25 (copy)
            for _, v28 in pairs(v26:GetConnectedParts()) do
                local v29 = false;
                for _, v31 in pairs(v24) do
                    if v28 == v31 then
                        v29 = true;
                    end;
                end;
                if not v29 then
                    table.insert(v24, v28);
                    v25(v28);
                end;
            end;
        end;
        v25(v23);
        return v24;
    end, 
    GetTotalParts = function(v32, v33, v34) --[[ Line: 73 ]]
        if v32 < v33 then
            return v32;
        elseif v32 <= v34 then
            return 0;
        elseif v33 <= v32 then
            local v35 = v32 - v33;
            if v34 <= v32 then
                v35 = v32 - v34;
                if v33 < v35 then
                    return v33;
                else
                    return v35;
                end;
            elseif v33 <= v35 then
                return v33;
            else
                return v35;
            end;
        else
            return;
        end;
    end, 
    GetParts = function(v36, v37, v38) --[[ Line: 95 ]]
        local v39 = {};
        local v40 = false;
        while #v39 < v37 and not v40 do
            local v41 = Functions.GetTotalParts(v37, 100, #v39);
            local l_PartsInRegion3WithIgnoreList_0 = game:GetService("Workspace"):FindPartsInRegion3WithIgnoreList(v36, v38, v41);
            if #l_PartsInRegion3WithIgnoreList_0 == 0 then
                v40 = true;
            else
                for _, v44 in pairs(l_PartsInRegion3WithIgnoreList_0) do
                    table.insert(v39, v44);
                    table.insert(v38, v44);
                end;
            end;
        end;
        return v39;
    end, 
    IsTeamMate = function(v45, v46) --[[ Line: 114 ]]
        return v45 and v46 and not v45.Neutral and not v46.Neutral and v45.TeamColor == v46.TeamColor;
    end, 
    TagHumanoid = function(v47, v48) --[[ Line: 118 ]]
        local l_ObjectValue_0 = Instance.new("ObjectValue");
        l_ObjectValue_0.Name = "creator";
        l_ObjectValue_0.Value = v48;
        Debris:AddItem(l_ObjectValue_0, 2);
        l_ObjectValue_0.Parent = v47;
    end, 
    UntagHumanoid = function(v50) --[[ Line: 126 ]]
        for _, v52 in pairs(v50:GetChildren()) do
            if v52:IsA("ObjectValue") and v52.Name == "creator" then
                v52:Destroy();
            end;
        end;
    end
};
return Functions;