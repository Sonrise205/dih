local l_InsertService_0 = game:GetService("InsertService");
local l_Players_0 = game:GetService("Players");
local l_CharacterUtilities_0 = require(script:WaitForChild("CharacterUtilities"));
local l_Enum_0 = require(script:WaitForChild("Enum"));
local _ = script:WaitForChild("R15");
local l_R6_0 = script:WaitForChild("R6");
local function v11(v6, _) --[[ Line: 27 ]] --[[ Name: setupHumanoid ]]
    -- upvalues: l_Enum_0 (copy)
    local l_Humanoid_0 = v6:FindFirstChild("Humanoid");
    if not l_Humanoid_0 then
        l_Humanoid_0 = Instance.new("Humanoid", v6);
        l_Humanoid_0.RigType = l_Enum_0.HumanoidRigType.R6;
    else
        l_Humanoid_0.Parent = nil;
        l_Humanoid_0.Parent = v6;
    end;
    l_Humanoid_0.DisplayDistanceType = l_Enum_0.HumanoidDisplayDistanceType.None;
    for _, v10 in pairs(l_Enum_0.HumanoidRigType:GetEnumItems()) do
        if v10 ~= l_Enum_0.HumanoidStateType.None and v10 ~= l_Enum_0.HumanoidStateType.RunningNoPhysics then
            pcall(function() --[[ Line: 43 ]]
                -- upvalues: l_Humanoid_0 (ref), v10 (copy)
                l_Humanoid_0:SetStateEnabled(v10, false);
            end);
        end;
    end;
end;
local function _(v12, v13) --[[ Line: 48 ]] --[[ Name: getInsertServiceDummy ]]
    -- upvalues: l_InsertService_0 (copy)
    local v14 = nil;
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 50 ]]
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
local _ = function(_) --[[ Line: 61 ]] --[[ Name: getDummy ]]
    -- upvalues: l_R6_0 (copy)
    return l_R6_0:Clone();
end;
local function _(v20) --[[ Line: 69 ]] --[[ Name: getResolvedAvatarType ]]
    -- upvalues: l_Enum_0 (copy)
    local l_R6_1 = l_Enum_0.AvatarTypes.R6;
    if v20:FindFirstChildOfClass("CharacterMesh") ~= nil then
        return l_Enum_0.AvatarTypes.R6;
    else
        return l_R6_1;
    end;
end;
createCharacter = function(v23) --[[ Line: 82 ]] --[[ Name: createCharacter ]]
    -- upvalues: l_Players_0 (copy), l_Enum_0 (copy), l_R6_0 (copy), l_CharacterUtilities_0 (copy), v11 (copy)
    if not v23 or not tonumber(v23) then
        warn("createCharacter failed: not a valid userId");
        return;
    else
        local l_status_1, l_result_1 = pcall(function() --[[ Line: 88 ]]
            -- upvalues: l_Players_0 (ref), v23 (copy)
            return l_Players_0:GetCharacterAppearanceAsync(v23);
        end);
        if not l_status_1 then
            warn("createCharacter: Failed to load characterAppearance for userId " .. tostring(v23));
            return;
        else
            local l_R6_2 = l_Enum_0.AvatarTypes.R6;
            local v27 = if l_result_1:FindFirstChildOfClass("CharacterMesh") ~= nil then l_Enum_0.AvatarTypes.R6 else l_R6_2;
            l_R6_2 = l_R6_0:Clone();
            l_R6_2.Name = tostring(v23);
            for _, v29 in pairs(l_result_1:GetChildren()) do
                if v29:IsA("Folder") then
                    l_CharacterUtilities_0.AddItemToCharacter(l_R6_2, v29, v27);
                end;
            end;
            v11(l_R6_2, v27);
            for _, v31 in pairs(l_result_1:GetChildren()) do
                if not v31:IsA("Folder") then
                    l_CharacterUtilities_0.AddItemToCharacter(l_R6_2, v31, v27);
                end;
            end;
            l_result_1:Destroy();
            return l_R6_2;
        end;
    end;
end;
return createCharacter;