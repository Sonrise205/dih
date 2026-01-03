Debris = game:GetService("Debris");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
Functions = {
    TagHumanoid = function(v0, v1) --[[ Line: 10 ]]
        local v2 = Create("ObjectValue")({
            Name = "creator", 
            Value = v1
        });
        local _ = Create("BoolValue")({
            Name = "NoTransform", 
            Value = true, 
            Parent = v2
        });
        Debris:AddItem(v2, 2);
        v2.Parent = v0;
    end, 
    UntagHumanoid = function(v4) --[[ Line: 24 ]]
        for _, v6 in pairs(v4:GetChildren()) do
            if v6:IsA("ObjectValue") and v6.Name == "creator" then
                v6:Destroy();
            end;
        end;
    end, 
    IsTeamMate = function(v7, v8) --[[ Line: 32 ]]
        return v7 and v8 and not v7.Neutral and not v8.Neutral and v7.TeamColor == v8.TeamColor;
    end, 
    Clamp = function(v9, v10, v11) --[[ Line: 36 ]]
        return (math.max(math.min(v11, v9), v10));
    end, 
    GetPercentage = function(v12, v13, v14) --[[ Line: 40 ]]
        return (v14 - v12) / (v13 - v12) * 100;
    end, 
    Round = function(v15, v16) --[[ Line: 44 ]]
        local _, v18 = math.modf(v15);
        return v16 <= v18 and math.ceil(v15) or v18 < v16 and math.floor(v15);
    end, 
    CheckTableForInstance = function(v19, v20) --[[ Line: 49 ]]
        for _, v22 in pairs(v19) do
            if v22 == v20 then
                return true;
            end;
        end;
        return false;
    end, 
    GetAllConnectedParts = function(v23) --[[ Line: 58 ]]
        local v24 = {};
        local function v25(v26) --[[ Line: 60 ]] --[[ Name: GetConnectedParts ]]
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
    GetTotalParts = function(v32, v33, v34) --[[ Line: 78 ]]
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
    GetParts = function(v36, v37, v38) --[[ Line: 100 ]]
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
    end
};
return Functions;