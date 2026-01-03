local v0 = {};
local v1 = {};
v1.__index = v1;
v1.OnActivated = function(v2) --[[ Line: 7 ]] --[[ Name: OnActivated ]]
    if v2.Flying then
        return;
    else
        local v3 = v2.Gear.Character:FindFirstChild("Torso") or v2.Gear.Character:FindFirstChild("UpperTorso");
        if not v3 then
            return;
        else
            v2.Flying = true;
            v2.FlyingGyro = v2.BaseGyro:Clone();
            v2.FlyingForce = v2.BaseForce:Clone();
            v2.FlyingGyro.CFrame = v3.CFrame;
            v2.FlyingGyro.Parent = v3;
            v2.FlyingForce.Parent = v3;
            local v4 = v2.Gear.Character:FindFirstChild("Right Arm") or v2.Gear.Character:FindFirstChild("RightHand");
            if v4 then
                local l_RightGrip_0 = v4:FindFirstChild("RightGrip");
                if l_RightGrip_0 then
                    l_RightGrip_0.C1 = v2.Handle.RightGripAttachment.CFrame;
                end;
            end;
            return;
        end;
    end;
end;
v1.OnEquipped = function(_) --[[ Line: 29 ]] --[[ Name: OnEquipped ]]

end;
v1.OnUnequipped = function(v7) --[[ Line: 33 ]] --[[ Name: OnUnequipped ]]
    if v7.FlyingGyro then
        v7.FlyingGyro:Destroy();
    end;
    if v7.FlyingForce then
        v7.FlyingForce:Destroy();
    end;
    v7.FlyingGyro = nil;
    v7.FlyingForce = nil;
    v7.Flying = false;
end;
v0.new = function(v8, v9) --[[ Line: 50 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy)
    local v10 = setmetatable({}, v1);
    v10.Gear = v9;
    v10.BaseGyro = Instance.new("BodyGyro");
    v10.BaseGyro.MaxTorque = Vector3.new(0, 0, 0, 0);
    v10.BaseGyro.Name = "FlyingGyro";
    v10.BaseForce = Instance.new("BodyForce");
    v10.BaseForce.Force = Vector3.new(0, 0, 0, 0);
    v10.BaseForce.Name = "FlyingForce";
    v10.Tool = v8;
    v10.Handle = v10.Tool:FindFirstChild("Handle");
    v10.Handle.Touched:Connect(function(v11) --[[ Line: 64 ]]
        -- upvalues: v10 (copy)
        if not v11:IsDescendantOf(v10.Gear.Character) and v10.Flying then
            v10:OnUnequipped();
            v10.Gear.Humanoid.Sit = false;
        end;
    end);
    v10.Flying = false;
    v10.Gear:SetupRemoteFunctions();
    v10.Gear:SetupLocalScript("GliderControls");
    v10.ServerControls = v10.Gear.ServerControls;
    v10.ServerControls.OnServerInvoke = function(v12, v13, v14) --[[ Line: 77 ]] --[[ Name: OnServerInvoke ]]
        -- upvalues: v10 (copy)
        if v12 ~= v10.Gear.Player or not v13 then
            return;
        else
            if v13 == "KeyPressed" and v14 == Enum.KeyCode.Space then
                v10:OnUnequipped();
            end;
            return;
        end;
    end;
    return v10;
end;
return v0;