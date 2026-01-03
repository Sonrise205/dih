Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
Functions = {};
Functions.GetAngle = function(v0) --[[ Line: 11 ]] --[[ Name: GetAngle ]]
    return math.acos((v0:Dot((Vector3.new(1, 0, 0, 0))))) * (math.acos((v0:Dot((Vector3.new(0, 0, -1, 0))))) > 1.5707963267948966 and -1 or 1);
end;
Functions.Clamp = function(v1, v2, v3) --[[ Line: 17 ]] --[[ Name: Clamp ]]
    return (math.max(math.min(v3, v1), v2));
end;
Functions.GetPercentage = function(v4, v5, v6) --[[ Line: 21 ]] --[[ Name: GetPercentage ]]
    return (v6 - v4) / (v5 - v4) * 100;
end;
Functions.Round = function(v7, v8) --[[ Line: 25 ]] --[[ Name: Round ]]
    local _, v10 = math.modf(v7);
    return v8 <= v10 and math.ceil(v7) or v10 < v8 and math.floor(v7);
end;
Functions.IsTeamMate = function(v11, v12) --[[ Line: 30 ]] --[[ Name: IsTeamMate ]]
    return v11 and v12 and not v11.Neutral and not v12.Neutral and v11.TeamColor == v12.TeamColor;
end;
Functions.TagHumanoid = function(v13, v14) --[[ Line: 34 ]] --[[ Name: TagHumanoid ]]
    local v15 = Create("ObjectValue")({
        Name = "creator", 
        Value = v14
    });
    Debris:AddItem(v15, 2);
    v15.Parent = v13;
end;
Functions.UntagHumanoid = function(v16) --[[ Line: 43 ]] --[[ Name: UntagHumanoid ]]
    for _, v18 in pairs(v16:GetChildren()) do
        if v18:IsA("ObjectValue") and v18.Name == "creator" then
            v18:Destroy();
        end;
    end;
end;
Functions.CheckTableForString = function(v19, v20) --[[ Line: 51 ]] --[[ Name: CheckTableForString ]]
    for _, v22 in pairs(v19) do
        if string.find(string.lower(v20), string.lower(v22)) then
            return true;
        end;
    end;
    return false;
end;
Functions.CheckIntangible = function(v23) --[[ Line: 60 ]] --[[ Name: CheckIntangible ]]
    local v24 = {
        "Water", 
        "Arrow", 
        "Projectile", 
        "Effect", 
        "Rail", 
        "Laser", 
        "Bullet"
    };
    if v23 and v23.Parent and (not v23.CanCollide or v23.Parent:IsA("Hat") or Functions.CheckTableForString(v24, v23.Name)) and not v23.Parent:FindFirstChild("Humanoid") then
        return true;
    else
        return false;
    end;
end;
Functions.CastRay = function(v25, v26, v27, v28, v29) --[[ Line: 70 ]] --[[ Name: CastRay ]]
    local v30 = type(v28) == "table" and v28 or {
        v28
    };
    local l_PartOnRayWithIgnoreList_0, v32, v33 = game:GetService("Workspace"):FindPartOnRayWithIgnoreList(Ray.new(v25, v26 * v27), v30);
    if l_PartOnRayWithIgnoreList_0 and Functions.CheckIntangible(l_PartOnRayWithIgnoreList_0) then
        if v29 then
            wait();
        end;
        local v34, v35, v36 = Functions.CastRay(v32 + v26 * 0.01, v26, v27 - (v25 - v32).magnitude, v30, v29);
        l_PartOnRayWithIgnoreList_0 = v34;
        v32 = v35;
        v33 = v36;
    end;
    return l_PartOnRayWithIgnoreList_0, v32, v33;
end;
Functions.CheckTableForInstance = function(v37, v38) --[[ Line: 82 ]] --[[ Name: CheckTableForInstance ]]
    for _, v40 in pairs(v37) do
        if v40 == v38 then
            return true;
        end;
    end;
    return false;
end;
Functions.GetAllConnectedParts = function(v41) --[[ Line: 91 ]] --[[ Name: GetAllConnectedParts ]]
    local v42 = {};
    local function v43(v44) --[[ Line: 93 ]] --[[ Name: GetConnectedParts ]]
        -- upvalues: v42 (copy), v43 (copy)
        for _, v46 in pairs(v44:GetConnectedParts()) do
            if not Functions.CheckTableForInstance(v42, v46) then
                table.insert(v42, v46);
                v43(v46);
            end;
        end;
    end;
    v43(v41);
    return v42;
end;
GetTotalParts = function(v47, v48, v49) --[[ Line: 106 ]] --[[ Name: GetTotalParts ]]
    if v47 < v48 then
        return v47;
    elseif v47 <= v49 then
        return 0;
    elseif v48 <= v47 then
        local v50 = v47 - v48;
        if v49 <= v47 then
            v50 = v47 - v49;
            if v48 < v50 then
                return v48;
            else
                return v50;
            end;
        elseif v48 <= v50 then
            return v48;
        else
            return v50;
        end;
    else
        return;
    end;
end;
Functions.GetParts = function(v51, v52, v53) --[[ Line: 128 ]] --[[ Name: GetParts ]]
    local v54 = {};
    local v55 = false;
    while #v54 < v52 and not v55 do
        local v56 = GetTotalParts(v52, 100, #v54);
        local l_PartsInRegion3WithIgnoreList_0 = game:GetService("Workspace"):FindPartsInRegion3WithIgnoreList(v51, v53, v56);
        if #l_PartsInRegion3WithIgnoreList_0 == 0 then
            v55 = true;
        else
            for _, v59 in pairs(l_PartsInRegion3WithIgnoreList_0) do
                table.insert(v54, v59);
                table.insert(v53, v59);
            end;
        end;
    end;
    return v54;
end;
return Functions;