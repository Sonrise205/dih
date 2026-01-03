Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
Functions = {};
Functions.Clamp = function(v0, v1, v2) --[[ Line: 11 ]] --[[ Name: Clamp ]]
    return (math.max(math.min(v2, v0), v1));
end;
Functions.GetPercentage = function(v3, v4, v5) --[[ Line: 15 ]] --[[ Name: GetPercentage ]]
    return (v5 - v3) / (v4 - v3) * 100;
end;
Functions.Round = function(v6, v7) --[[ Line: 19 ]] --[[ Name: Round ]]
    local _, v9 = math.modf(v6);
    return v7 <= v9 and math.ceil(v6) or v9 < v7 and math.floor(v6);
end;
Functions.IsTeamMate = function(v10, v11) --[[ Line: 24 ]] --[[ Name: IsTeamMate ]]
    return v10 and v11 and not v10.Neutral and not v11.Neutral and v10.TeamColor == v11.TeamColor;
end;
Functions.TagHumanoid = function(v12, v13) --[[ Line: 28 ]] --[[ Name: TagHumanoid ]]
    local v14 = Create("ObjectValue")({
        Name = "creator", 
        Value = v13
    });
    Debris:AddItem(v14, 2);
    v14.Parent = v12;
end;
Functions.UntagHumanoid = function(v15) --[[ Line: 37 ]] --[[ Name: UntagHumanoid ]]
    for _, v17 in pairs(v15:GetChildren()) do
        if v17:IsA("ObjectValue") and v17.Name == "creator" then
            v17:Destroy();
        end;
    end;
end;
Functions.CheckTableForString = function(v18, v19) --[[ Line: 45 ]] --[[ Name: CheckTableForString ]]
    for _, v21 in pairs(v18) do
        if string.find(string.lower(v19), string.lower(v21)) then
            return true;
        end;
    end;
    return false;
end;
Functions.CheckIntangible = function(v22) --[[ Line: 54 ]] --[[ Name: CheckIntangible ]]
    local v23 = {
        "Water", 
        "Arrow", 
        "Projectile", 
        "Effect", 
        "Rail", 
        "Laser", 
        "Bullet"
    };
    if v22 and v22.Parent and (not v22.CanCollide or Functions.CheckTableForString(v23, v22.Name)) and not v22.Parent:FindFirstChild("Humanoid") then
        return true;
    else
        return false;
    end;
end;
Functions.CastRay = function(v24, v25, v26, v27, v28) --[[ Line: 64 ]] --[[ Name: CastRay ]]
    local v29 = type(v27) == "table" and v27 or {
        v27
    };
    local l_PartOnRayWithIgnoreList_0, v31, v32, v33 = game:GetService("Workspace"):FindPartOnRayWithIgnoreList(Ray.new(v24, v25 * v26), v29);
    if l_PartOnRayWithIgnoreList_0 and Functions.CheckIntangible(l_PartOnRayWithIgnoreList_0) then
        if v28 then
            wait();
        end;
        local v34, v35, v36, v37 = Functions.CastRay(v31 + v25 * 0.01, v25, v26 - (v24 - v31).magnitude, v29, v28);
        l_PartOnRayWithIgnoreList_0 = v34;
        v31 = v35;
        v32 = v36;
        v33 = v37;
    end;
    return l_PartOnRayWithIgnoreList_0, v31, v32, v33;
end;
GetAllConnectedParts = function(v38) --[[ Line: 76 ]] --[[ Name: GetAllConnectedParts ]]
    local v39 = {};
    local function v40(v41) --[[ Line: 78 ]] --[[ Name: GetConnectedParts ]]
        -- upvalues: v39 (copy), v40 (copy)
        for _, v43 in pairs(v41:GetConnectedParts()) do
            local v44 = false;
            for _, v46 in pairs(v39) do
                if v43 == v46 then
                    v44 = true;
                end;
            end;
            if not v44 then
                table.insert(v39, v43);
                v40(v43);
            end;
        end;
    end;
    v40(v38);
    return v39;
end;
GetTotalParts = function(v47, v48, v49) --[[ Line: 96 ]] --[[ Name: GetTotalParts ]]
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
GetParts = function(v51, v52, v53) --[[ Line: 118 ]] --[[ Name: GetParts ]]
    local v54 = {};
    local v55 = false;
    while #v54 < v52 and not v55 do
        local v56 = Functions.GetTotalParts(v52, 100, #v54);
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