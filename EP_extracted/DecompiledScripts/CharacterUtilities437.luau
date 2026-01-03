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
    if not v27:FindFirstChildOfClass("Humanoid") then
        return l_Enum_0.AvatarTypes.Unknown;
    else
        return l_Enum_0.AvatarTypes.R6;
    end;
end;
v8 = nil;
local function v32(v28, v29) --[[ Line: 86 ]] --[[ Name: getOldCharacterMesh ]]
    for _, v31 in pairs(v28:GetChildren()) do
        if v31:IsA("CharacterMesh") and v31.BodyPart == v29.BodyPart then
            return v31;
        end;
    end;
end;
local function _(v33, v34) --[[ Line: 94 ]] --[[ Name: weldAttachments ]]
    local l_Weld_0 = Instance.new("Weld");
    l_Weld_0.Part0 = v33.Parent;
    l_Weld_0.Part1 = v34.Parent;
    l_Weld_0.C0 = v33.CFrame;
    l_Weld_0.C1 = v34.CFrame;
    l_Weld_0.Parent = v33.Parent;
    return l_Weld_0;
end;
local function _(v37, v38, v39, v40, v41, v42) --[[ Line: 104 ]] --[[ Name: buildWeld ]]
    local l_Weld_1 = Instance.new("Weld");
    l_Weld_1.Name = v37;
    l_Weld_1.Part0 = v39;
    l_Weld_1.Part1 = v40;
    l_Weld_1.C0 = v41;
    l_Weld_1.C1 = v42;
    l_Weld_1.Parent = v38;
    return l_Weld_1;
end;
local v45 = nil;
do
    local l_v45_0 = v45;
    l_v45_0 = {
        CharacterMesh = function(v47, v48, _) --[[ Line: 121 ]]
            -- upvalues: v32 (copy)
            local v50 = v32(v47, v48);
            if v50 then
                v50:Destroy();
            end;
            for _, v52 in pairs(v47:GetChildren()) do
                if v48.BodyPart.Name == v52.Name:gsub("%s+", "") then
                    break;
                end;
            end;
            v48.Parent = v47;
        end, 
        Decal = function(v53, v54, _) --[[ Line: 137 ]]
            if v54.Name == "face" then
                local l_Head_0 = v53:FindFirstChild("Head");
                if l_Head_0 then
                    local v57 = l_Head_0:FindFirstChild("face") or v54;
                    v57.Name = "face";
                    v57.Texture = v54.Texture;
                    v57.Parent = l_Head_0;
                end;
            end;
        end, 
        SpecialMesh = function(v58, v59, _) --[[ Line: 149 ]]
            local l_Head_1 = v58:FindFirstChild("Head");
            if l_Head_1 then
                local l_SpecialMesh_0 = l_Head_1:FindFirstChildOfClass("SpecialMesh");
                if l_SpecialMesh_0 then
                    l_SpecialMesh_0:Destroy();
                end;
                v59.Parent = l_Head_1;
            end;
        end, 
        Folder = function(v63, v64, v65) --[[ Line: 160 ]]
            -- upvalues: l_Enum_0 (copy), l_v45_0 (ref)
            if v64.Name == "R6" and v65 == l_Enum_0.AvatarTypes.R6 then
                local l_CharacterMesh_0 = v64:FindFirstChildOfClass("CharacterMesh");
                if l_CharacterMesh_0 then
                    l_v45_0.CharacterMesh(v63, l_CharacterMesh_0);
                    return;
                end;
            elseif v64.Name == "R15ArtistIntent" and v65 == l_Enum_0.AvatarTypes.R15 then
                for _, v68 in pairs(v64:GetChildren()) do
                    if v68:IsA("BasePart") then
                        local l_v63_FirstChild_0 = v63:FindFirstChild(v68.Name);
                        l_v63_FirstChild_0.Name = "";
                        l_v63_FirstChild_0:Destroy();
                        v68.Parent = v63;
                    end;
                end;
                return;
            elseif v64.Name == "R15Anim" and v65 == l_Enum_0.AvatarTypes.R15 then
                local l_Animate_0 = v63:FindFirstChild("Animate");
                if l_Animate_0 then
                    for _, v72 in pairs(v64:GetChildren()) do
                        v72.Parent = l_Animate_0;
                    end;
                end;
            end;
        end, 
        NumberValue = function(v73, v74, _) --[[ Line: 185 ]]
            v74.Parent = v73:FindFirstChildOfClass("Humanoid");
        end
    };
    local function v87(v76, v77, _) --[[ Line: 191 ]] --[[ Name: addAccoutrement ]]
        v77.Parent = v76;
        local l_Handle_0 = v77:FindFirstChild("Handle");
        if not l_Handle_0 then
            return;
        else
            local l_Attachment_0 = l_Handle_0:FindFirstChildOfClass("Attachment");
            if l_Attachment_0 then
                local v81 = findFirstMatchingAttachment(v76, l_Attachment_0.Name);
                if v81 then
                    local l_Weld_2 = Instance.new("Weld");
                    l_Weld_2.Part0 = v81.Parent;
                    l_Weld_2.Part1 = l_Attachment_0.Parent;
                    l_Weld_2.C0 = v81.CFrame;
                    l_Weld_2.C1 = l_Attachment_0.CFrame;
                    l_Weld_2.Parent = v81.Parent;
                    return;
                end;
            else
                local l_Head_2 = v76:FindFirstChild("Head");
                if l_Head_2 then
                    local v84 = CFrame.new(0, 0.5, 0);
                    local l_AttachmentPoint_0 = v77.AttachmentPoint;
                    local l_Weld_3 = Instance.new("Weld");
                    l_Weld_3.Name = "HeadWeld";
                    l_Weld_3.Part0 = l_Head_2;
                    l_Weld_3.Part1 = l_Handle_0;
                    l_Weld_3.C0 = v84;
                    l_Weld_3.C1 = l_AttachmentPoint_0;
                    l_Weld_3.Parent = l_Head_2;
                end;
            end;
            return;
        end;
    end;
    v8 = function(v88, v89, v90) --[[ Line: 214 ]]
        -- upvalues: l_v45_0 (ref), v87 (copy)
        if not v88 then
            warn("AddItemToCharacter: Character is nil", "Stack Trace:" .. debug.traceback());
            return;
        elseif not v89 then
            warn("AddItemToCharacter: Item is nil", "Stack Trace:" .. debug.traceback());
            return;
        else
            if not v90 then
                v90 = getAvatarType(v88);
            end;
            if l_v45_0[v89.ClassName] then
                l_v45_0[v89.ClassName](v88, v89, v90);
                return;
            elseif v89:IsA("Accoutrement") then
                v87(v88, v89, v90);
                return;
            else
                v89.Parent = v88;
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