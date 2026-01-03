Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
Functions = {
    GetOwnerPlayer = function(v0) --[[ Line: 11 ]]
        return v0.Value and v0.Value.Parent and Players:GetPlayerFromCharacter(v0.Value) or nil;
    end, 
    TagHumanoid = function(v1, v2) --[[ Line: 15 ]]
        local v3 = Create("ObjectValue")({
            Name = "creator", 
            Value = v2
        });
        Debris:AddItem(v3, 2);
        v3.Parent = v1;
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
    CheckTableForInstance = function(v9, v10) --[[ Line: 36 ]]
        for _, v12 in pairs(v9) do
            if v12 == v10 then
                return true;
            end;
        end;
        return false;
    end, 
    GetTotalParts = function(v13, v14, v15) --[[ Line: 45 ]]
        if v13 < v14 then
            return v13;
        elseif v13 <= v15 then
            return 0;
        elseif v14 <= v13 then
            local v16 = v13 - v14;
            if v15 <= v13 then
                v16 = v13 - v15;
                if v14 < v16 then
                    return v14;
                else
                    return v16;
                end;
            elseif v14 <= v16 then
                return v14;
            else
                return v16;
            end;
        else
            return;
        end;
    end, 
    GetParts = function(v17, v18, v19) --[[ Line: 67 ]]
        local v20 = {};
        local v21 = false;
        while #v20 < v18 and not v21 do
            local v22 = Functions.GetTotalParts(v18, 100, #v20);
            local l_PartsInRegion3WithIgnoreList_0 = game:GetService("Workspace"):FindPartsInRegion3WithIgnoreList(v17, v19, v22);
            if #l_PartsInRegion3WithIgnoreList_0 == 0 then
                v21 = true;
            else
                for _, v25 in pairs(l_PartsInRegion3WithIgnoreList_0) do
                    table.insert(v20, v25);
                    table.insert(v19, v25);
                end;
            end;
        end;
        return v20;
    end
};
return Functions;