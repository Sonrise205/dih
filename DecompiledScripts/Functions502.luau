Players = game:GetService("Players");
Debris = game:GetService("Debris");
ProjectileNames = {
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
Functions = {
    CheckTableForString = function(v0, v1) --[[ Line: 10 ]]
        for _, v3 in pairs(v0) do
            if string.lower(v3) == string.lower(v1) then
                return true;
            end;
        end;
        return false;
    end, 
    CheckIntangible = function(v4) --[[ Line: 19 ]]
        if v4 and v4.Parent then
            if v4.Transparency >= 1 and not v4.CanCollide or Functions.CheckTableForString(ProjectileNames, v4.Name) then
                return true;
            else
                local l_Parent_0 = v4.Parent;
                local l_Humanoid_0 = l_Parent_0.Parent:FindFirstChild("Humanoid");
                if l_Humanoid_0 and l_Humanoid_0.Health > 0 and l_Parent_0:IsA("Hat") then
                    return true;
                end;
            end;
        end;
        return false;
    end, 
    CastRay = function(v7, v8, v9, v10, v11) --[[ Line: 34 ]]
        local l_PartOnRayWithIgnoreList_0, v13, v14 = game:GetService("Workspace"):FindPartOnRayWithIgnoreList(Ray.new(v7, v8 * v9), v10);
        if l_PartOnRayWithIgnoreList_0 and Functions.CheckIntangible(l_PartOnRayWithIgnoreList_0) then
            if v11 then
                wait();
            end;
            local v15, v16, v17 = Functions.CastRay(v13 + v8 * 0.01, v8, v9 - (v7 - v13).magnitude, v10, v11);
            l_PartOnRayWithIgnoreList_0 = v15;
            v13 = v16;
            v14 = v17;
        end;
        return l_PartOnRayWithIgnoreList_0, v13, v14;
    end, 
    IsTeamMate = function(v18, v19) --[[ Line: 45 ]]
        return v18 and v19 and not v18.Neutral and not v19.Neutral and v18.TeamColor == v19.TeamColor;
    end, 
    TagHumanoid = function(v20, v21) --[[ Line: 49 ]]
        local l_ObjectValue_0 = Instance.new("ObjectValue");
        l_ObjectValue_0.Name = "creator";
        l_ObjectValue_0.Value = v21;
        Debris:AddItem(l_ObjectValue_0, 2);
        l_ObjectValue_0.Parent = v20;
    end, 
    UntagHumanoid = function(v23) --[[ Line: 57 ]]
        for _, v25 in pairs(v23:GetChildren()) do
            if v25:IsA("ObjectValue") and v25.Name == "creator" then
                v25:Destroy();
            end;
        end;
    end
};
return Functions;