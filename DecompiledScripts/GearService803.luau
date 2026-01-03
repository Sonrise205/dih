local l_Debris_0 = game:GetService("Debris");
local v1 = require(script.Gear);
local v2 = {};
local v3 = {};
v3.__index = v3;
v3.BindGear = function(v4, v5, v6) --[[ Line: 14 ]] --[[ Name: BindGear ]]
    -- upvalues: v1 (copy)
    local v7 = v1.new(v4, v5, v6);
    v4.BindedGears[v5] = v7;
    return v7;
end;
v3.CastRay = function(_, v9, v10, v11, v12) --[[ Line: 21 ]] --[[ Name: CastRay ]]
    v12 = v12 or {};
    v11 = v11 or 999;
    local v13 = Ray.new(v9, v10 * v11);
    return workspace:FindPartOnRayWithIgnoreList(v13, v12);
end;
v3.IsTeamMate = function(_, v15, v16) --[[ Line: 29 ]] --[[ Name: IsTeamMate ]]
    if not v15 or not v16 then
        return false;
    elseif typeof(v15) == "Instance" and v15:IsA("Player") and typeof(v16) == "Instance" and v16:IsA("Player") and not v15.Neutral and not v16.Neutral then
        return v15.Team == v16.Team;
    else
        return false;
    end;
end;
v3.TagHumanoid = function(_, v18, v19) --[[ Line: 41 ]] --[[ Name: TagHumanoid ]]
    -- upvalues: l_Debris_0 (copy)
    local l_ObjectValue_0 = Instance.new("ObjectValue");
    l_ObjectValue_0.Name = "creator";
    l_ObjectValue_0.Value = v19;
    l_Debris_0:AddItem(l_ObjectValue_0, 2);
    l_ObjectValue_0.Parent = v18;
end;
v3.UntagHumanoid = function(_, v22) --[[ Line: 50 ]] --[[ Name: UntagHumanoid ]]
    if not v22 then
        return;
    else
        for _, v24 in next, v22:GetChildren() do
            if v24:IsA("ObjectValue") and v24.Name == "creator" then
                v24:Destroy();
            end;
        end;
        return;
    end;
end;
v3.WeldToAttachment = function(_, v26, v27) --[[ Line: 60 ]] --[[ Name: WeldToAttachment ]]
    if not v26 or not v27 then
        return;
    else
        local l_Motor6D_0 = Instance.new("Motor6D");
        l_Motor6D_0.Part0 = v26.Parent;
        l_Motor6D_0.Part1 = v27.Parent;
        l_Motor6D_0.C0 = v26.CFrame;
        l_Motor6D_0.C1 = v27.CFrame;
        l_Motor6D_0.Parent = v26.Parent;
        return l_Motor6D_0;
    end;
end;
v2.new = function() --[[ Line: 74 ]] --[[ Name: new ]]
    -- upvalues: v3 (copy)
    local v29 = setmetatable({}, v3);
    v29.ShieldTag = "Gear_Shield";
    v29.BindedGears = {};
    return v29;
end;
return v2.new();