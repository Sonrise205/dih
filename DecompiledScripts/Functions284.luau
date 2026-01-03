Debris = game:GetService("Debris");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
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
    CastRay = function(v8, v9, v10, v11, v12) --[[ Line: 35 ]]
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
    TagHumanoid = function(v19, v20) --[[ Line: 46 ]]
        local v21 = Create("ObjectValue")({
            Name = "creator", 
            Value = v20
        });
        local _ = Create("BoolValue")({
            Name = "NoTransform", 
            Value = true, 
            Parent = v21
        });
        Debris:AddItem(v21, 2);
        v21.Parent = v19;
    end, 
    UntagHumanoid = function(v23) --[[ Line: 60 ]]
        for _, v25 in pairs(v23:GetChildren()) do
            if v25:IsA("ObjectValue") and v25.Name == "creator" then
                v25:Destroy();
            end;
        end;
    end, 
    IsTeamMate = function(v26, v27) --[[ Line: 68 ]]
        return v26 and v27 and not v26.Neutral and not v27.Neutral and v26.TeamColor == v27.TeamColor;
    end, 
    Clamp = function(v28, v29, v30) --[[ Line: 72 ]]
        return (math.max(math.min(v30, v28), v29));
    end, 
    GetPercentage = function(v31, v32, v33) --[[ Line: 76 ]]
        return (v33 - v31) / (v32 - v31) * 100;
    end, 
    Round = function(v34, v35) --[[ Line: 80 ]]
        local _, v37 = math.modf(v34);
        return v35 <= v37 and math.ceil(v34) or v37 < v35 and math.floor(v34);
    end, 
    CheckTableForInstance = function(v38, v39) --[[ Line: 85 ]]
        for _, v41 in pairs(v38) do
            if v41 == v39 then
                return true;
            end;
        end;
        return false;
    end, 
    GetAllConnectedParts = function(v42) --[[ Line: 94 ]]
        local v43 = {};
        local function v44(v45) --[[ Line: 96 ]] --[[ Name: GetConnectedParts ]]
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
    end, 
    GetTotalParts = function(v51, v52, v53) --[[ Line: 114 ]]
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
    end, 
    GetParts = function(v55, v56, v57) --[[ Line: 136 ]]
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
    end
};
return Functions;