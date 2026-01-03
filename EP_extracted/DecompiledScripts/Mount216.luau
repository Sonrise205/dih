local l_Debris_0 = game:GetService("Debris");
local l_Remover_0 = script.Remover;
local v2 = {};
local v3 = {};
v3.__index = v3;
v3.OnActivated = function(_) --[[ Line: 11 ]] --[[ Name: OnActivated ]]

end;
v3.OnEquipped = function(v5) --[[ Line: 15 ]] --[[ Name: OnEquipped ]]
    -- upvalues: l_Debris_0 (copy)
    if not v5.MountModel or not v5.Handle then
        return;
    else
        v5.Handle.Transparency = 1;
        v5:SpawnMount();
        l_Debris_0:AddItem(v5.Tool, 0);
        return;
    end;
end;
v3.OnUnequipped = function(v6) --[[ Line: 23 ]] --[[ Name: OnUnequipped ]]
    if not v6.Handle then
        return;
    else
        v6.Handle.Transparency = 0;
        return;
    end;
end;
v3.SpawnMount = function(v7) --[[ Line: 28 ]] --[[ Name: SpawnMount ]]
    -- upvalues: l_Remover_0 (copy)
    if not v7.MountModel then
        return;
    else
        v7.CurrentMount = v7.MountModel:Clone();
        local l_Torso_0 = v7.CurrentMount:FindFirstChild("Torso");
        if not l_Torso_0 then
            return;
        else
            local v9 = l_Remover_0:Clone();
            local v10 = {
                {
                    Name = "Creator", 
                    Class = "ObjectValue", 
                    Value = v7.Gear.Player
                }, 
                {
                    Name = "Model", 
                    Class = "ObjectValue", 
                    Value = v7.CurrentMount
                }
            };
            for _, v12 in pairs(v10) do
                local v13 = Instance.new(v12.Class);
                v13.Name = v12.Name;
                v13.Value = v12.Value;
                v13.Parent = v9;
            end;
            v9.Disabled = false;
            v9.Parent = v7.CurrentMount;
            v7.CurrentMount.Parent = workspace;
            l_Torso_0.CFrame = v7.Gear.RootPart.CFrame * CFrame.new(0, 0, -(v7.Gear.RootPart.Size.Z * 0.5 + v7.CurrentMount:GetModelSize().Z * 0.5 + 2)) + Vector3.new(0, 1.5, 0, 0);
            return;
        end;
    end;
end;
v3.SetMountModel = function(v14, v15) --[[ Line: 55 ]] --[[ Name: SetMountModel ]]
    if typeof(v15) ~= "Instance" or not v15:IsA("Model") then
        return;
    else
        v14.MountModel = v15:Clone();
        return;
    end;
end;
v2.new = function(v16, v17) --[[ Line: 61 ]] --[[ Name: new ]]
    -- upvalues: v3 (copy)
    local v18 = setmetatable({}, v3);
    v18.Tool = v16;
    v18.Handle = v18.Tool:FindFirstChild("Handle");
    v18.Gear = v17;
    v18.MountModel = nil;
    v18.CurrentMount = nil;
    return v18;
end;
return v2;