local l_InsertService_0 = game:GetService("InsertService");
local l_Players_0 = game:GetService("Players");
local l_CharacterUtilities_0 = require(script:WaitForChild("CharacterUtilities"));
local l_Enum_0 = require(script:WaitForChild("Enum"));
local l_R15_0 = script:WaitForChild("R15");
local l_R6_0 = script:WaitForChild("R6");
local function v11(v6, v7) --[[ Line: 27 ]] --[[ Name: setupHumanoid ]]
    -- upvalues: l_Enum_0 (copy)
    local l_Humanoid_0 = v6:FindFirstChild("Humanoid");
    if not l_Humanoid_0 then
        l_Humanoid_0 = Instance.new("Humanoid", v6);
        if v7 == l_Enum_0.AvatarTypes.R15 then
            l_Humanoid_0.RigType = l_Enum_0.HumanoidRigType.R15;
            l_Humanoid_0.HipHeight = 1.35;
        else
            l_Humanoid_0.RigType = l_Enum_0.HumanoidRigType.R6;
        end;
    else
        l_Humanoid_0.Parent = nil;
        l_Humanoid_0.Parent = v6;
    end;
    l_Humanoid_0.DisplayDistanceType = l_Enum_0.HumanoidDisplayDistanceType.None;
    for _, v10 in pairs(l_Enum_0.HumanoidRigType:GetEnumItems()) do
        if v10 ~= l_Enum_0.HumanoidStateType.None and v10 ~= l_Enum_0.HumanoidStateType.RunningNoPhysics then
            pcall(function() --[[ Line: 48 ]]
                -- upvalues: l_Humanoid_0 (ref), v10 (copy)
                l_Humanoid_0:SetStateEnabled(v10, false);
            end);
        end;
    end;
end;
local function _(v12, v13) --[[ Line: 53 ]] --[[ Name: getInsertServiceDummy ]]
    -- upvalues: l_InsertService_0 (copy)
    local v14 = nil;
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 55 ]]
        -- upvalues: v14 (ref), l_InsertService_0 (ref), v12 (copy)
        v14 = l_InsertService_0:LoadAsset(v12):GetChildren()[1];
    end);
    if l_status_0 then
        return v14;
    else
        warn("Error loading InsertService dummy: \n" .. l_result_0);
        return v13:Clone();
    end;
end;
local function _(v18) --[[ Line: 66 ]] --[[ Name: getDummy ]]
    -- upvalues: l_Enum_0 (copy), l_R15_0 (copy), l_R6_0 (copy)
    if v18 == l_Enum_0.AvatarTypes.R15 then
        return l_R15_0:Clone();
    else
        return l_R6_0:Clone();
    end;
end;
local function v23(v20) --[[ Line: 82 ]] --[[ Name: getResolvedAvatarType ]]
    -- upvalues: l_Enum_0 (copy)
    local l_R6_1 = l_Enum_0.AvatarTypes.R6;
    if v20:FindFirstChildOfClass("CharacterMesh") ~= nil then
        return l_Enum_0.AvatarTypes.R6;
    else
        local l_IsR15_0 = v20:FindFirstChild("IsR15");
        if l_IsR15_0 and l_IsR15_0:IsA("BoolValue") then
            l_R6_1 = l_IsR15_0.Value and l_Enum_0.AvatarTypes.R15 or l_Enum_0.AvatarTypes.R6;
        end;
        return l_R6_1;
    end;
end;
createCharacter = function(v24) --[[ Line: 104 ]] --[[ Name: createCharacter ]]
    -- upvalues: l_Players_0 (copy), v23 (copy), l_Enum_0 (copy), l_R15_0 (copy), l_R6_0 (copy), l_CharacterUtilities_0 (copy), v11 (copy)
    if not v24 or not tonumber(v24) then
        warn("createCharacter failed: not a valid userId");
        return;
    else
        local l_status_1, l_result_1 = pcall(function() --[[ Line: 110 ]]
            -- upvalues: l_Players_0 (ref), v24 (copy)
            return l_Players_0:GetCharacterAppearanceAsync(v24);
        end);
        if not l_status_1 then
            warn("createCharacter: Failed to load characterAppearance for userId " .. tostring(v24));
            return;
        else
            local v27 = v23(l_result_1);
            local v28 = if v27 == l_Enum_0.AvatarTypes.R15 then l_R15_0:Clone() else l_R6_0:Clone();
            v28.Name = tostring(v24);
            for _, v30 in pairs(l_result_1:GetChildren()) do
                if v30:IsA("Folder") then
                    l_CharacterUtilities_0.AddItemToCharacter(v28, v30, v27);
                end;
            end;
            if v27 == l_Enum_0.AvatarTypes.R15 then
                l_CharacterUtilities_0.BuildRigFromAttachments(v28.HumanoidRootPart);
            end;
            v11(v28, v27);
            for _, v32 in pairs(l_result_1:GetChildren()) do
                if not v32:IsA("Folder") then
                    l_CharacterUtilities_0.AddItemToCharacter(v28, v32, v27);
                end;
            end;
            l_result_1:Destroy();
            return v28;
        end;
    end;
end;
return createCharacter;