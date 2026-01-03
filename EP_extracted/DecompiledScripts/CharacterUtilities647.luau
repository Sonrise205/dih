local v0 = {};
local l_Parent_0 = script.Parent;
local l_Enum_0 = require(l_Parent_0:WaitForChild("Enum"));
local v3 = nil;
local function v8(v4, v5) --[[ Line: 13 ]] --[[ Name: buildJoint ]]
    local v6 = v4.Name:gsub("RigAttachment", "");
    local v7 = v5.Parent:FindFirstChild(v6) or Instance.new("Motor6D");
    v7.Name = v6;
    v7.Part0 = v4.Parent;
    v7.Part1 = v5.Parent;
    v7.C0 = v4.CFrame;
    v7.C1 = v5.CFrame;
    v7.Parent = v5.Parent;
end;
local l_v8_0 = v8 --[[ copy: 4 -> 10 ]];
v3 = function(v10, v11) --[[ Line: 30 ]]
    -- upvalues: l_v8_0 (copy), v3 (ref)
    local v12 = {};
    for _, v14 in pairs(v10.Parent:GetChildren()) do
        if v14:IsA("BasePart") and v14 ~= v10 and v14 ~= v11 then
            table.insert(v12, v14);
        end;
    end;
    local function v19(v15) --[[ Line: 40 ]] --[[ Name: processRigAttachment ]]
        -- upvalues: v12 (copy), l_v8_0 (ref), v3 (ref), v10 (copy)
        for _, v17 in pairs(v12) do
            local l_v17_FirstChild_0 = v17:FindFirstChild(v15.Name);
            if l_v17_FirstChild_0 then
                l_v8_0(v15, l_v17_FirstChild_0);
                v3(l_v17_FirstChild_0.Parent, v10);
            end;
        end;
    end;
    for _, v21 in pairs(v10:GetChildren()) do
        if v21:IsA("Attachment") and string.find(v21.Name, "RigAttachment") then
            v19(v21);
        end;
    end;
end;
findFirstMatchingAttachment = function(v22, v23) --[[ Line: 59 ]] --[[ Name: findFirstMatchingAttachment ]]
    for _, v25 in pairs(v22:GetChildren()) do
        if v25:IsA("Attachment") and v25.Name == v23 then
            return v25;
        elseif not v25:IsA("Accoutrement") and not v25:IsA("Tool") then
            local v26 = findFirstMatchingAttachment(v25, v23);
            if v26 then
                return v26;
            end;
        end;
    end;
end;
getAvatarType = function(v27) --[[ Line: 74 ]] --[[ Name: getAvatarType ]]
    -- upvalues: l_Enum_0 (copy)
    local l_Humanoid_0 = v27:FindFirstChildOfClass("Humanoid");
    if not l_Humanoid_0 then
        return l_Enum_0.AvatarTypes.Unknown;
    elseif l_Humanoid_0.RigType == l_Enum_0.HumanoidRigType.R15 then
        return l_Enum_0.AvatarTypes.R15;
    else
        return l_Enum_0.AvatarTypes.R6;
    end;
end;
v8 = nil;
local function v33(v29, v30) --[[ Line: 90 ]] --[[ Name: getOldCharacterMesh ]]
    for _, v32 in pairs(v29:GetChildren()) do
        if v32:IsA("CharacterMesh") and v32.BodyPart == v30.BodyPart then
            return v32;
        end;
    end;
end;
local function _(v34, v35) --[[ Line: 98 ]] --[[ Name: weldAttachments ]]
    local l_Weld_0 = Instance.new("Weld");
    l_Weld_0.Part0 = v34.Parent;
    l_Weld_0.Part1 = v35.Parent;
    l_Weld_0.C0 = v34.CFrame;
    l_Weld_0.C1 = v35.CFrame;
    l_Weld_0.Parent = v34.Parent;
    return l_Weld_0;
end;
local function _(v38, v39, v40, v41, v42, v43) --[[ Line: 108 ]] --[[ Name: buildWeld ]]
    local l_Weld_1 = Instance.new("Weld");
    l_Weld_1.Name = v38;
    l_Weld_1.Part0 = v40;
    l_Weld_1.Part1 = v41;
    l_Weld_1.C0 = v42;
    l_Weld_1.C1 = v43;
    l_Weld_1.Parent = v39;
    return l_Weld_1;
end;
local v46 = nil;
do
    local l_v46_0 = v46;
    l_v46_0 = {
        CharacterMesh = function(v48, v49, _) --[[ Line: 125 ]]
            -- upvalues: v33 (copy)
            local v51 = v33(v48, v49);
            if v51 then
                v51:Destroy();
            end;
            for _, v53 in pairs(v48:GetChildren()) do
                if v49.BodyPart.Name == v53.Name:gsub("%s+", "") then
                    break;
                end;
            end;
            v49.Parent = v48;
        end, 
        Decal = function(v54, v55, _) --[[ Line: 141 ]]
            if v55.Name == "face" then
                local l_Head_0 = v54:FindFirstChild("Head");
                if l_Head_0 then
                    local v58 = l_Head_0:FindFirstChild("face") or v55;
                    v58.Name = "face";
                    v58.Texture = v55.Texture;
                    v58.Parent = l_Head_0;
                end;
            end;
        end, 
        SpecialMesh = function(v59, v60, _) --[[ Line: 153 ]]
            local l_Head_1 = v59:FindFirstChild("Head");
            if l_Head_1 then
                local l_SpecialMesh_0 = l_Head_1:FindFirstChildOfClass("SpecialMesh");
                if l_SpecialMesh_0 then
                    l_SpecialMesh_0:Destroy();
                end;
                v60.Parent = l_Head_1;
            end;
        end, 
        Folder = function(v64, v65, v66) --[[ Line: 164 ]]
            -- upvalues: l_Enum_0 (copy), l_v46_0 (ref)
            if v65.Name == "R6" and v66 == l_Enum_0.AvatarTypes.R6 then
                local l_CharacterMesh_0 = v65:FindFirstChildOfClass("CharacterMesh");
                if l_CharacterMesh_0 then
                    l_v46_0.CharacterMesh(v64, l_CharacterMesh_0);
                    return;
                end;
            elseif v65.Name == "R15ArtistIntent" and v66 == l_Enum_0.AvatarTypes.R15 then
                for _, v69 in pairs(v65:GetChildren()) do
                    if v69:IsA("BasePart") then
                        local l_v64_FirstChild_0 = v64:FindFirstChild(v69.Name);
                        l_v64_FirstChild_0.Name = "";
                        l_v64_FirstChild_0:Destroy();
                        v69.Parent = v64;
                    end;
                end;
                return;
            elseif v65.Name == "R15Anim" and v66 == l_Enum_0.AvatarTypes.R15 then
                local l_Animate_0 = v64:FindFirstChild("Animate");
                if l_Animate_0 then
                    for _, v73 in pairs(v65:GetChildren()) do
                        v73.Parent = l_Animate_0;
                    end;
                end;
            end;
        end, 
        NumberValue = function(v74, v75, _) --[[ Line: 189 ]]
            v75.Parent = v74:FindFirstChildOfClass("Humanoid");
        end
    };
    local function v88(v77, v78, _) --[[ Line: 195 ]] --[[ Name: addAccoutrement ]]
        v78.Parent = v77;
        local l_Handle_0 = v78:FindFirstChild("Handle");
        if not l_Handle_0 then
            return;
        else
            local l_Attachment_0 = l_Handle_0:FindFirstChildOfClass("Attachment");
            if l_Attachment_0 then
                local v82 = findFirstMatchingAttachment(v77, l_Attachment_0.Name);
                if v82 then
                    local l_Weld_2 = Instance.new("Weld");
                    l_Weld_2.Part0 = v82.Parent;
                    l_Weld_2.Part1 = l_Attachment_0.Parent;
                    l_Weld_2.C0 = v82.CFrame;
                    l_Weld_2.C1 = l_Attachment_0.CFrame;
                    l_Weld_2.Parent = v82.Parent;
                    return;
                end;
            else
                local l_Head_2 = v77:FindFirstChild("Head");
                if l_Head_2 then
                    local v85 = CFrame.new(0, 0.5, 0);
                    local l_AttachmentPoint_0 = v78.AttachmentPoint;
                    local l_Weld_3 = Instance.new("Weld");
                    l_Weld_3.Name = "HeadWeld";
                    l_Weld_3.Part0 = l_Head_2;
                    l_Weld_3.Part1 = l_Handle_0;
                    l_Weld_3.C0 = v85;
                    l_Weld_3.C1 = l_AttachmentPoint_0;
                    l_Weld_3.Parent = l_Head_2;
                end;
            end;
            return;
        end;
    end;
    v8 = function(v89, v90, v91) --[[ Line: 218 ]]
        -- upvalues: l_v46_0 (ref), v88 (copy)
        if not v89 then
            warn("AddItemToCharacter: Character is nil", "Stack Trace:" .. debug.traceback());
            return;
        elseif not v90 then
            warn("AddItemToCharacter: Item is nil", "Stack Trace:" .. debug.traceback());
            return;
        else
            if not v91 then
                v91 = getAvatarType(v89);
            end;
            if l_v46_0[v90.ClassName] then
                l_v46_0[v90.ClassName](v89, v90, v91);
                return;
            elseif v90:IsA("Accoutrement") then
                v88(v89, v90, v91);
                return;
            else
                v90.Parent = v89;
                return;
            end;
        end;
    end;
end;
v0.BuildRigFromAttachments = v3;
v0.FindFirstMatchingAttachment = findFirstMatchingAttachment;
v0.AddItemToCharacter = v8;
v0.GetAvatarType = getAvatarType;
return v0;