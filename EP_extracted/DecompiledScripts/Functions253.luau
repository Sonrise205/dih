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
    local l_PartOnRayWithIgnoreList_0, v35, v36 = game:GetService("Workspace"):FindPartOnRayWithIgnoreList(Ray.new(v28, v29 * v30), v33);
    if l_PartOnRayWithIgnoreList_0 and Functions.CheckIntangible(l_PartOnRayWithIgnoreList_0) then
        if v32 then
            wait();
        end;
        local v37, v38, v39 = Functions.CastRay(v35 + v29 * 0.01, v29, v30 - (v28 - v35).magnitude, v33, v32);
        l_PartOnRayWithIgnoreList_0 = v37;
        v35 = v38;
        v36 = v39;
    end;
    return l_PartOnRayWithIgnoreList_0, v35, v36;
end;
return Functions;