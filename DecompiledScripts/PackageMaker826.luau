local v0 = {};
BuildJoint = function(v1, v2) --[[ Line: 3 ]] --[[ Name: BuildJoint ]]
    local v3 = v1.Name:gsub("RigAttachment", "");
    local v4 = v2.Parent:FindFirstChild(v3) or Instance.new("Motor6D");
    v4.Name = v3;
    v4.Part0 = v1.Parent;
    v4.Part1 = v2.Parent;
    v4.C0 = v1.CFrame;
    v4.C1 = v2.CFrame;
    v4.Parent = v2.Parent;
end;
BuildRigFromAttachments = function(v5, v6) --[[ Line: 22 ]] --[[ Name: BuildRigFromAttachments ]]
    for _, v8 in ipairs(v6:GetChildren()) do
        if v8:IsA("Attachment") and string.find(v8.Name, "RigAttachment") then
            for _, v10 in ipairs(v6.Parent:GetChildren()) do
                if v10 ~= v6 and v10 ~= v5 then
                    local l_v10_FirstChild_0 = v10:FindFirstChild(v8.Name);
                    if l_v10_FirstChild_0 then
                        BuildJoint(v8, l_v10_FirstChild_0);
                        BuildRigFromAttachments(v6, l_v10_FirstChild_0.Parent);
                    end;
                end;
            end;
        end;
    end;
end;
GetOldCharacterMesh = function(v12, v13) --[[ Line: 38 ]] --[[ Name: GetOldCharacterMesh ]]
    for _, v15 in ipairs(v12:GetChildren()) do
        if v15:IsA("CharacterMesh") and v15.BodyPart == v13.BodyPart then
            return v15;
        end;
    end;
    return nil;
end;
v0.ApplyBodyPart = function(v16, v17, v18) --[[ Line: 48 ]] --[[ Name: ApplyBodyPart ]]
    local l_Humanoid_0 = v16:FindFirstChildOfClass("Humanoid");
    if not l_Humanoid_0 then
        return;
    elseif l_Humanoid_0.RigType == Enum.HumanoidRigType.R15 then
        for _, v21 in ipairs(v17:GetChildren()) do
            local l_v16_FirstChild_0 = v16:FindFirstChild(v21.Name);
            v21:Clone().Parent = v16;
            l_v16_FirstChild_0.Name = "";
            l_v16_FirstChild_0:Destroy();
        end;
        BuildRigFromAttachments(nil, v16.HumanoidRootPart);
        return;
    else
        for _, v24 in ipairs(v18:GetChildren()) do
            local v25 = GetOldCharacterMesh(v16, v24);
            if v25 then
                v25:Destroy();
            end;
            v24.Parent = v16;
        end;
        return;
    end;
end;
return v0;