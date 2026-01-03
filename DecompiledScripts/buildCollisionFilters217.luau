local l_getLastWordFromPascalCase_0 = require(script.Parent:WaitForChild("getLastWordFromPascalCase"));
local v1 = {
    Hand = "Arm", 
    Foot = "Leg"
};
getLimbType = function(v2) --[[ Line: 43 ]] --[[ Name: getLimbType ]]
    -- upvalues: l_getLastWordFromPascalCase_0 (copy), v1 (copy)
    local v3 = l_getLastWordFromPascalCase_0(v2);
    return v1[v3] or v3;
end;
getLimbs = function(v4, v5) --[[ Line: 72 ]] --[[ Name: getLimbs ]]
    local v6 = {};
    local v7 = {};
    local v8 = {};
    local function v9(v10, v11) --[[ Line: 77 ]] --[[ Name: parsePart ]]
        -- upvalues: v6 (copy), v8 (copy), v7 (copy), v5 (copy), v9 (copy)
        if v10.Name ~= "HumanoidRootPart" then
            local v12 = getLimbType(v10.Name);
            v6[v12] = v6[v12] or {};
            table.insert(v6[v12], v10);
            local _ = v6[v12];
            if v12 ~= v11 then
                v8[v12] = v8[v12] or {};
                if v11 then
                    v8[v12][v11] = true;
                end;
                table.insert(v7, {
                    Part = v10, 
                    Type = v12
                });
                v11 = v12;
            end;
        end;
        for _, v15 in pairs(v10:GetChildren()) do
            if v15:isA("Attachment") and v5[v15.Name] then
                local l_Parent_0 = v5[v15.Name].Attachment1.Parent;
                if l_Parent_0 and l_Parent_0 ~= v10 then
                    v9(l_Parent_0, v11);
                end;
            end;
        end;
    end;
    v9(v4);
    return v6, v7, v8;
end;
createNoCollision = function(v17, v18) --[[ Line: 110 ]] --[[ Name: createNoCollision ]]
    local l_NoCollisionConstraint_0 = Instance.new("NoCollisionConstraint");
    l_NoCollisionConstraint_0.Name = v17.Name .. "<->" .. v18.Name;
    l_NoCollisionConstraint_0.Part0 = v17;
    l_NoCollisionConstraint_0.Part1 = v18;
    return l_NoCollisionConstraint_0;
end;
return function(v20, v21, v22) --[[ Line: 119 ]]
    local l_Folder_0 = Instance.new("Folder");
    l_Folder_0.Name = "NoCollisionConstraints";
    if v22 then
        local l_Torso_0 = v21.Parent.Torso;
        local l_Head_0 = v21.Parent.Head;
        local v26 = {
            v21.Parent["Left Arm"], 
            v21.Parent["Right Arm"], 
            v21.Parent["Left Leg"], 
            v21.Parent["Right Leg"], 
            v21.Parent.Head
        };
        for _, v28 in next, v26 do
            createNoCollision(v28, v21).Parent = l_Folder_0;
            createNoCollision(v28, l_Torso_0).Parent = l_Folder_0;
            if v28 ~= l_Head_0 then
                createNoCollision(v28, l_Head_0).Parent = l_Folder_0;
            end;
        end;
        return l_Folder_0;
    else
        local v29, v30, v31 = getLimbs(v21, v20);
        for v32 = 1, #v30 do
            for v33 = v32 + 1, #v30 do
                local l_Type_0 = v30[v32].Type;
                local l_Type_1 = v30[v33].Type;
                if not v31[l_Type_0][l_Type_1] and not v31[l_Type_1][l_Type_0] then
                    createNoCollision(v30[v32].Part, v30[v33].Part).Parent = l_Folder_0;
                end;
            end;
        end;
        for v36, v37 in pairs(v29) do
            for v38, _ in pairs(v31[v36]) do
                for _, v41 in pairs(v29[v38]) do
                    for _, v43 in pairs(v37) do
                        createNoCollision(v43, v41).Parent = l_Folder_0;
                    end;
                end;
            end;
        end;
        return l_Folder_0;
    end;
end;