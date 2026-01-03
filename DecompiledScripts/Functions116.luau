Debris = game:GetService("Debris");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
Functions = {};
Functions.IsTeamMate = function(v0, v1) --[[ Line: 10 ]] --[[ Name: IsTeamMate ]]
    return v0 and v1 and not v0.Neutral and not v1.Neutral and v0.TeamColor == v1.TeamColor;
end;
Functions.TagHumanoid = function(v2, v3) --[[ Line: 14 ]] --[[ Name: TagHumanoid ]]
    local v4 = Create("ObjectValue")({
        Name = "creator", 
        Value = v3
    });
    Debris:AddItem(v4, 2);
    v4.Parent = v2;
end;
Functions.UntagHumanoid = function(v5) --[[ Line: 23 ]] --[[ Name: UntagHumanoid ]]
    for _, v7 in pairs(v5:GetChildren()) do
        if v7:IsA("ObjectValue") and v7.Name == "creator" then
            v7:Destroy();
        end;
    end;
end;
Functions.Clamp = function(v8, v9, v10) --[[ Line: 31 ]] --[[ Name: Clamp ]]
    return (math.max(math.min(v10, v8), v9));
end;
Functions.GetPercentage = function(v11, v12, v13) --[[ Line: 35 ]] --[[ Name: GetPercentage ]]
    return (v13 - v11) / (v12 - v11) * 100;
end;
Functions.Round = function(v14, v15) --[[ Line: 39 ]] --[[ Name: Round ]]
    local _, v17 = math.modf(v14);
    return v15 <= v17 and math.ceil(v14) or v17 < v15 and math.floor(v14);
end;
Functions.GetAllConnectedParts = function(v18) --[[ Line: 44 ]] --[[ Name: GetAllConnectedParts ]]
    local v19 = {};
    local function v20(v21) --[[ Line: 46 ]] --[[ Name: GetConnectedParts ]]
        -- upvalues: v19 (copy), v20 (copy)
        for _, v23 in pairs(v21:GetConnectedParts()) do
            local v24 = false;
            for _, v26 in pairs(v19) do
                if v23 == v26 then
                    v24 = true;
                end;
            end;
            if not v24 then
                table.insert(v19, v23);
                v20(v23);
            end;
        end;
    end;
    v20(v18);
    return v19;
end;
Functions.CheckTableForInstance = function(v27, v28) --[[ Line: 64 ]] --[[ Name: CheckTableForInstance ]]
    for _, v30 in pairs(v27) do
        if v30 == v28 then
            return true;
        end;
    end;
    return false;
end;
Functions.CheckTableForString = function(v31, v32) --[[ Line: 73 ]] --[[ Name: CheckTableForString ]]
    for _, v34 in pairs(v31) do
        if string.find(string.lower(v32), string.lower(v34)) then
            return true;
        end;
    end;
    return false;
end;
Functions.CheckTableForString = function(v35, v36) --[[ Line: 82 ]] --[[ Name: CheckTableForString ]]
    for _, v38 in pairs(v35) do
        if string.find(string.lower(v36), string.lower(v38)) then
            return true;
        end;
    end;
    return false;
end;
Functions.CheckIntangible = function(v39) --[[ Line: 91 ]] --[[ Name: CheckIntangible ]]
    local v40 = {
        "Lightning", 
        "Water", 
        "Arrow", 
        "Projectile", 
        "Effect", 
        "Rail", 
        "Laser", 
        "Bullet"
    };
    if v39 and v39.Parent then
        local v41 = nil;
        for _, v43 in pairs(v39.Parent:GetChildren()) do
            if v43:IsA("Humanoid") then
                v41 = v43;
                break;
            end;
        end;
        if not v41 and (not v39.CanCollide and v39.Transparency >= 1 or Functions.CheckTableForString(v40, v39.Name) or v39.Parent:IsA("Hat") or v39.Parent:IsA("Tool")) then
            return true;
        end;
    end;
    return false;
end;
Functions.CastRay = function(v44, v45, v46, v47, v48) --[[ Line: 108 ]] --[[ Name: CastRay ]]
    local v49 = type(v47) == "table" and v47 or {
        v47
    };
    local l_PartOnRayWithIgnoreList_0, v51, v52 = game:GetService("Workspace"):FindPartOnRayWithIgnoreList(Ray.new(v44, v45 * v46), v49);
    if l_PartOnRayWithIgnoreList_0 and Functions.CheckIntangible(l_PartOnRayWithIgnoreList_0) then
        if v48 then
            wait();
        end;
        local v53, v54, v55 = Functions.CastRay(v51 + v45 * 0.01, v45, v46 - (v44 - v51).magnitude, v49, v48);
        l_PartOnRayWithIgnoreList_0 = v53;
        v51 = v54;
        v52 = v55;
    end;
    return l_PartOnRayWithIgnoreList_0, v51, v52;
end;
return Functions;