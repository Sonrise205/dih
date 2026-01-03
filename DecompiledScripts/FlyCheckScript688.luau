PartNames = {
    "Wing", 
    "Carpet", 
    "Cloak", 
    "Cape", 
    "Glide"
};
ClassNames = {
    "BodyPosition", 
    "BodyVelocity", 
    "BodyThrust"
};
CheckTableForString = function(v0, v1) --[[ Line: 6 ]] --[[ Name: CheckTableForString ]]
    for _, v3 in pairs(v0) do
        if string.lower(v1) == string.lower(v3) then
            return true;
        end;
    end;
    return false;
end;
SearchTableForString = function(v4, v5) --[[ Line: 15 ]] --[[ Name: SearchTableForString ]]
    for _, v7 in pairs(v4) do
        if string.find(string.lower(v5), string.lower(v7)) then
            return true;
        end;
    end;
    return false;
end;
GetAllObjects = function(v8) --[[ Line: 24 ]] --[[ Name: GetAllObjects ]]
    local v9 = {};
    local function v10(v11) --[[ Line: 26 ]] --[[ Name: GetObjects ]]
        -- upvalues: v9 (copy), v10 (copy)
        for _, v13 in pairs(v11:GetChildren()) do
            table.insert(v9, v13);
            v10(v13);
        end;
    end;
    v10(v8);
    return v9;
end;
CheckIfFlying = function(v14) --[[ Line: 36 ]] --[[ Name: CheckIfFlying ]]
    local _ = GetAllObjects(v14);
    local v16 = {};
    local v17 = {
        v14:FindFirstChild("Torso") or v14:FindFirstChild("UpperTorso"), 
        v14:FindFirstChild("HumanoidRootPart")
    };
    local v18 = false;
    for _, v20 in pairs(v17) do
        if v20 then
            for _, v22 in pairs(v20:GetChildren()) do
                if CheckTableForString(ClassNames, v22.ClassName) then
                    v18 = true;
                    break;
                end;
            end;
        end;
        if v18 then
            break;
        end;
    end;
    for _, v24 in pairs(v14:GetChildren()) do
        if v24:IsA("Tool") then
            local v25 = GetAllObjects(v24);
            local v26 = false;
            for _, v28 in pairs(v25) do
                if v18 or v28:IsA("BasePart") and SearchTableForString(PartNames, v28.Name) or CheckTableForString(ClassNames, v28.ClassName) then
                    v26 = true;
                    break;
                end;
            end;
            if v26 then
                for _, v30 in pairs(v25) do
                    if v30:IsA("BasePart") then
                        table.insert(v16, v30);
                    end;
                end;
            end;
        end;
    end;
    return v16;
end;
return CheckIfFlying;