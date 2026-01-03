local l_Debris_0 = game:GetService("Debris");
local v1 = {};
local v2 = {};
v2.__index = v2;
local _ = CFrame.new(0.1, 1.86, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1);
local _ = CFrame.new(-0.1, 1.86, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1);
v2.OnTouched = function(v5, v6, v7) --[[ Line: 13 ]] --[[ Name: OnTouched ]]
    -- upvalues: l_Debris_0 (copy)
    local l_Parent_0 = v6.Parent;
    if l_Parent_0 and l_Parent_0:IsA("Accessory") then
        l_Parent_0 = l_Parent_0.Parent;
    end;
    if l_Parent_0 and l_Parent_0:FindFirstChildOfClass("Humanoid") and l_Parent_0 ~= v5.Gear.Character then
        local l_Humanoid_0 = l_Parent_0.Humanoid;
        v5.Gear.Service:TagHumanoid(l_Humanoid_0, v5.Gear.Player);
        local l_BodyForce_0 = Instance.new("BodyForce");
        local v11 = v6.Position - v5.Gear.RootPart.Position;
        local l_Unit_0 = Vector3.new(v11.x, math.abs(v11.y), v11.z).Unit;
        if v7 then
            l_Humanoid_0:TakeDamage(v5.ExtraDamage);
            l_BodyForce_0.Force = l_Unit_0 * 30000;
        else
            l_Humanoid_0:TakeDamage(v5.Damage);
            l_BodyForce_0.Force = l_Unit_0 * 20000;
        end;
        l_BodyForce_0.Parent = v6;
        l_Debris_0:AddItem(l_BodyForce_0, 0.2);
    end;
end;
v2.GenerateR15Arms = function(v13) --[[ Line: 40 ]] --[[ Name: GenerateR15Arms ]]
    if v13.Gear.Character:FindFirstChild("RightUpperArm") then
        v13.Gear.Character.RightUpperArm.Transparency = 1;
    end;
    if v13.Gear.Character:FindFirstChild("RightLowerArm") then
        v13.Gear.Character.RightLowerArm.Transparency = 1;
    end;
    if v13.Gear.Character:FindFirstChild("RightHand") then
        v13.Gear.Character.RightHand.Transparency = 1;
    end;
    if v13.Gear.Character:FindFirstChild("LeftUpperArm") then
        v13.Gear.Character.LeftUpperArm.Transparency = 1;
    end;
    if v13.Gear.Character:FindFirstChild("LeftLowerArm") then
        v13.Gear.Character.LeftLowerArm.Transparency = 1;
    end;
    if v13.Gear.Character:FindFirstChild("LeftHand") then
        v13.Gear.Character.LeftHand.Transparency = 1;
    end;
    local l_RightUpperArm_0 = v13.Gear.Character:FindFirstChild("RightUpperArm");
    local l_LeftUpperArm_0 = v13.Gear.Character:FindFirstChild("LeftUpperArm");
    if l_LeftUpperArm_0 then
        local l_LeftArm_0 = v13.Package.R15.LeftArm;
        if l_LeftArm_0 then
            v13.LeftArm = l_LeftArm_0:Clone();
            v13.LeftArm.Name = "Left Arm";
            v13.LeftArm.Parent = v13.Gear.Character;
            v13.Gear.Service:WeldToAttachment(v13.LeftArm:FindFirstChild("Attachment"), l_LeftUpperArm_0:FindFirstChild("LeftShoulderRigAttachment")).Name = "Left Shoulder";
        else
            if v13.Gear.Character:FindFirstChild("LeftUpperArm") then
                v13.Gear.Character.LeftUpperArm.Transparency = 0;
            end;
            if v13.Gear.Character:FindFirstChild("LeftLowerArm") then
                v13.Gear.Character.LeftLowerArm.Transparency = 0;
            end;
            if v13.Gear.Character:FindFirstChild("LeftHand") then
                v13.Gear.Character.LeftHand.Transparency = 0;
            end;
        end;
    end;
    if l_RightUpperArm_0 then
        local l_RightArm_0 = v13.Package.R15.RightArm;
        if l_RightArm_0 then
            v13.RightArm = l_RightArm_0:Clone();
            v13.RightArm.Name = "Right Arm";
            v13.RightArm.Parent = v13.Gear.Character;
            v13.Gear.Service:WeldToAttachment(v13.RightArm:FindFirstChild("Attachment"), l_RightUpperArm_0:FindFirstChild("RightShoulderRigAttachment")).Name = "Right Shoulder";
            return;
        else
            if v13.Gear.Character:FindFirstChild("RightUpperArm") then
                v13.Gear.Character.RightUpperArm.Transparency = 0;
            end;
            if v13.Gear.Character:FindFirstChild("RightLowerArm") then
                v13.Gear.Character.RightLowerArm.Transparency = 0;
            end;
            if v13.Gear.Character:FindFirstChild("RightHand") then
                v13.Gear.Character.RightHand.Transparency = 0;
            end;
        end;
    end;
end;
v2.FixR15Arms = function(v18) --[[ Line: 105 ]] --[[ Name: FixR15Arms ]]
    if v18.Gear.Character:FindFirstChild("RightUpperArm") then
        v18.Gear.Character.RightUpperArm.Transparency = 0;
    end;
    if v18.Gear.Character:FindFirstChild("RightLowerArm") then
        v18.Gear.Character.RightLowerArm.Transparency = 0;
    end;
    if v18.Gear.Character:FindFirstChild("RightHand") then
        v18.Gear.Character.RightHand.Transparency = 0;
    end;
    if v18.Gear.Character:FindFirstChild("LeftUpperArm") then
        v18.Gear.Character.LeftUpperArm.Transparency = 0;
    end;
    if v18.Gear.Character:FindFirstChild("LeftLowerArm") then
        v18.Gear.Character.LeftLowerArm.Transparency = 0;
    end;
    if v18.Gear.Character:FindFirstChild("LeftHand") then
        v18.Gear.Character.LeftHand.Transparency = 0;
    end;
end;
v2.OnActivated = function(v19) --[[ Line: 126 ]] --[[ Name: OnActivated ]]
    local v20 = nil;
    v20 = if v19.Gear.Humanoid.RigType == Enum.HumanoidRigType.R15 then v19.Tool.Animations.R15:GetChildren()[math.random(1, #v19.Tool.Animations.R15:GetChildren())] else v19.Tool.Animations.R6:GetChildren()[math.random(1, #v19.Tool.Animations.R6:GetChildren())];
    local v21 = v19.Gear.Character:FindFirstChild("Left Arm") or v19.LeftArm;
    local v22 = v19.Gear.Character:FindFirstChild("Right Arm") or v19.RightArm;
    local v23 = false;
    local v24 = false;
    if v21 then
        local _ = v21.Touched:Connect(function(v25) --[[ Line: 141 ]]
            -- upvalues: v23 (ref), v19 (copy)
            if v23 then
                return;
            else
                v23 = true;
                v19:OnTouched(v25);
                wait(0.3);
                v23 = false;
                return;
            end;
        end);
    end;
    if v22 then
        local _ = v22.Touched:Connect(function(v27) --[[ Line: 150 ]]
            -- upvalues: v24 (ref), v19 (copy)
            if v24 then
                return;
            else
                v24 = true;
                v19:OnTouched(v27);
                wait(0.3);
                v24 = false;
                return;
            end;
        end);
    end;
    if v20 then
        v19.Gear.Humanoid:LoadAnimation(v20):Play();
        wait(2);
    end;
    if LeftConn then
        LeftConn:Disconnect();
    end;
    if RightConn then
        RightConn:Disconnect();
    end;
end;
v2.OnEquipped = function(v29) --[[ Line: 172 ]] --[[ Name: OnEquipped ]]
    if v29.Equipped then
        return;
    else
        v29.Equipped = true;
        if v29.RightArm and not v29.RightArm.Parent then
            v29.RightArm:Destroy();
        end;
        if v29.LeftArm and not v29.LeftArm.Parent then
            v29.LeftArm:Destroy();
        end;
        if v29.Gear.Humanoid.RigType == Enum.HumanoidRigType.R15 then
            v29:GenerateR15Arms();
            return;
        else
            if v29.Gear.Character:FindFirstChild("Right Arm") then
                v29.RightArm = v29.Package.R6.RightArm:Clone();
                v29.RightArm.Parent = v29.Gear.Character;
            end;
            if v29.Gear.Character:FindFirstChild("Left Arm") then
                v29.LeftArm = v29.Package.R6.LeftArm:Clone();
                v29.LeftArm.Parent = v29.Gear.Character;
            end;
            return;
        end;
    end;
end;
v2.OnUnequipped = function(v30) --[[ Line: 195 ]] --[[ Name: OnUnequipped ]]
    if not v30.Equipped then
        return;
    else
        v30.Equipped = false;
        if v30.RightArm and v30.RightArm.Parent then
            v30.RightArm:Destroy();
        end;
        if v30.LeftArm and v30.LeftArm.Parent then
            v30.LeftArm:Destroy();
        end;
        v30.RightArm = nil;
        v30.LeftArm = nil;
        if v30.Gear.Humanoid.RigType == Enum.HumanoidRigType.R15 then
            v30:FixR15Arms();
        end;
        return;
    end;
end;
v2.SetDamage = function(v31, v32) --[[ Line: 215 ]] --[[ Name: SetDamage ]]
    v31.Damage = v32;
end;
v2.SetExtraDamage = function(v33, v34) --[[ Line: 219 ]] --[[ Name: SetExtraDamage ]]
    v33.ExtraDamage = v34;
end;
v1.new = function(v35, v36) --[[ Line: 224 ]] --[[ Name: new ]]
    -- upvalues: v2 (copy)
    local v37 = setmetatable({}, v2);
    v37.Tool = v35;
    v37.Gear = v36;
    v37.Equipped = false;
    v37.Damage = 10;
    v37.ExtraDamage = 20;
    v37.Package = {};
    v37.Package.R15 = {};
    v37.Package.R6 = {};
    for _, v39 in next, v37.Tool.Package.R6:GetChildren() do
        v37.Package.R6[v39.Name] = v39:Clone();
    end;
    for _, v41 in next, v37.Tool.Package.R15:GetChildren() do
        v37.Package.R15[v41.Name] = v41:Clone();
    end;
    v37.Tool.Package:Destroy();
    return v37;
end;
return v1;