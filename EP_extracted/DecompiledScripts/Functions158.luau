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
Functions.CheckTableForInstance = function(v22, v23) --[[ Line: 54 ]] --[[ Name: CheckTableForInstance ]]
    for _, v25 in pairs(v22) do
        if v25 == v23 then
            return true;
        end;
    end;
    return false;
end;
Functions.CheckIntangible = function(v26) --[[ Line: 63 ]] --[[ Name: CheckIntangible ]]
    local v27 = {
        "Water", 
        "Arrow", 
        "Projectile", 
        "Effect", 
        "Rail", 
        "Laser", 
        "Bullet"
    };
    if v26 and v26.Parent and (not v26.CanCollide or Functions.CheckTableForString(v27, v26.Name)) and not v26.Parent:FindFirstChild("Humanoid") then
        return true;
    else
        return false;
    end;
end;
Functions.CastRay = function(v28, v29, v30, v31, v32) --[[ Line: 73 ]] --[[ Name: CastRay ]]
    local v33 = type(v31) == "table" and v31 or {
        v31
    };
    local l_PartOnRayWithIgnoreList_0, v35, v36, v37 = game:GetService("Workspace"):FindPartOnRayWithIgnoreList(Ray.new(v28, v29 * v30), v33);
    if l_PartOnRayWithIgnoreList_0 and Functions.CheckIntangible(l_PartOnRayWithIgnoreList_0) then
        if v32 then
            wait();
        end;
        local v38, v39, v40, v41 = Functions.CastRay(v35 + v29 * 0.01, v29, v30 - (v28 - v35).magnitude, v33, v32);
        l_PartOnRayWithIgnoreList_0 = v38;
        v35 = v39;
        v36 = v40;
        v37 = v41;
    end;
    return l_PartOnRayWithIgnoreList_0, v35, v36, v37;
end;
Functions.GetAllConnectedParts = function(v42) --[[ Line: 85 ]] --[[ Name: GetAllConnectedParts ]]
    local v43 = {};
    local function v44(v45) --[[ Line: 87 ]] --[[ Name: GetConnectedParts ]]
        -- upvalues: v43 (copy), v44 (copy)
        for _, v47 in pairs(v45:GetConnectedParts()) do
            local v48 = false;
            for _, v50 in pairs(v43) do
                if v47 == v50 then
                    v48 = true;
                end;
            end;
            if not v48 then
                table.insert(v43, v47);
                v44(v47);
            end;
        end;
    end;
    v44(v42);
    return v43;
end;
Functions.GetTotalParts = function(v51, v52, v53) --[[ Line: 105 ]] --[[ Name: GetTotalParts ]]
    if v51 < v52 then
        return v51;
    elseif v51 <= v53 then
        return 0;
    elseif v52 <= v51 then
        local v54 = v51 - v52;
        if v53 <= v51 then
            v54 = v51 - v53;
            if v52 < v54 then
                return v52;
            else
                return v54;
            end;
        elseif v52 <= v54 then
            return v52;
        else
            return v54;
        end;
    else
        return;
    end;
end;
Functions.GetParts = function(v55, v56, v57) --[[ Line: 127 ]] --[[ Name: GetParts ]]
    local v58 = {};
    local v59 = false;
    while #v58 < v56 and not v59 do
        local v60 = Functions.GetTotalParts(v56, 100, #v58);
        local l_PartsInRegion3WithIgnoreList_0 = game:GetService("Workspace"):FindPartsInRegion3WithIgnoreList(v55, v57, v60);
        if #l_PartsInRegion3WithIgnoreList_0 == 0 then
            v59 = true;
        else
            for _, v63 in pairs(l_PartsInRegion3WithIgnoreList_0) do
                table.insert(v58, v63);
                table.insert(v57, v63);
            end;
        end;
    end;
    return v58;
end;
return Functions;