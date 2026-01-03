local l_getLastWordFromPascalCase_0 = require(script.Parent:WaitForChild("getLastWordFromPascalCase"));
local v1 = {};
for _, v3 in pairs(script.R15:GetChildren()) do
    v1[v3.Name] = v3;
end;
local v4 = {};
for _, v6 in pairs(script.R6:GetChildren()) do
    v4[v6.Name] = v6;
end;
getConstraintTemplate = function(v7, v8) --[[ Line: 48 ]] --[[ Name: getConstraintTemplate ]]
    -- upvalues: l_getLastWordFromPascalCase_0 (copy), v4 (copy), v1 (copy)
    if v8 then
        return v4[l_getLastWordFromPascalCase_0(v7)] or v4.Default;
    else
        return v1[l_getLastWordFromPascalCase_0(v7)] or v1.Default;
    end;
end;
createConstraint = function(v9, v10) --[[ Line: 58 ]] --[[ Name: createConstraint ]]
    local l_Name_0 = v9.Joint.Name;
    local v12 = getConstraintTemplate(l_Name_0, v10):Clone();
    v12.Attachment0 = v9.Attachment0;
    v12.Attachment1 = v9.Attachment1;
    v12.Name = l_Name_0 .. "RagdollConstraint";
    local v13 = Instance.new("ObjectValue", v12);
    v13.Name = "RigidJoint";
    v13.Value = v9.Joint;
    return v12;
end;
return function(v14, v15) --[[ Line: 77 ]]
    local l_Folder_0 = Instance.new("Folder");
    l_Folder_0.Name = "RagdollConstraints";
    for _, v18 in pairs(v14) do
        if v18.Joint.Name ~= "Root" then
            createConstraint(v18, v15).Parent = l_Folder_0;
        end;
    end;
    return l_Folder_0;
end;