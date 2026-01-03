local l_CollectionService_0 = game:GetService("CollectionService");
local l_Debris_0 = game:GetService("Debris");
local l_Sound_0 = Instance.new("Sound");
l_Sound_0.Name = "Lunge";
l_Sound_0.SoundId = "rbxassetid://12222208";
l_Sound_0.Volume = 0.6;
local l_Sound_1 = Instance.new("Sound");
l_Sound_1.Name = "Slash";
l_Sound_1.SoundId = "rbxassetid://12222216";
l_Sound_1.Volume = 0.7;
local l_Sound_2 = Instance.new("Sound");
l_Sound_2.Name = "Unsheath";
l_Sound_2.SoundId = "rbxassetid://12222225";
l_Sound_2.Volume = 1;
local v5 = {};
local v6 = {};
v6.__index = v6;
v6.OnActivated = function(v7) --[[ Line: 23 ]] --[[ Name: OnActivated ]]
    -- upvalues: l_Debris_0 (copy)
    local v8 = "Slash";
    v7.Damage = v7.SlashDamage;
    l_Debris_0:AddItem(nil, 2);
    if tick() - v7.LastClick < 0.2 and v7.HasLunge then
        if not v7.BindedLungeAnimation then
            local l_StringValue_0 = Instance.new("StringValue");
            l_StringValue_0.Name = "toolanim";
            l_StringValue_0.Value = "Lunge";
            l_StringValue_0.Parent = v7.Tool;
        else
            (v7.Gear.Humanoid and v7.Gear.Humanoid:LoadAnimation(v7.BindedLungeAnimation)):Play();
        end;
        wait(0.2);
        v7.Sounds.Lunge:Play();
        v7.Tool.Grip = v7.GripOut;
        v7.Damage = v7.LungeDamage;
        wait(0.75);
        v7.Damage = v7.BaseDamage;
        v7.Tool.Grip = v7.GripUp;
    elseif v7.HasSlash then
        if v7.BindedSlashAnimation then
            (v7.Gear.Humanoid and v7.Gear.Humanoid:LoadAnimation(v7.BindedSlashAnimation)):Play();
        else
            local l_StringValue_1 = Instance.new("StringValue");
            l_StringValue_1.Name = "toolanim";
            l_StringValue_1.Value = v8;
            l_StringValue_1.Parent = v7.Tool;
        end;
        v7.Sounds.Slash:Play();
    end;
    v7.LastClick = tick();
end;
v6.OnEquipped = function(v11) --[[ Line: 64 ]] --[[ Name: OnEquipped ]]
    v11.Sounds.Unshealth:Play();
end;
v6.OnUnequipped = function(_) --[[ Line: 68 ]] --[[ Name: OnUnequipped ]]

end;
v6.SetGripOut = function(v13, v14) --[[ Line: 73 ]] --[[ Name: SetGripOut ]]
    v13.GripOut = v14 or v13.GripOut;
end;
v6.SetGripUp = function(v15, v16) --[[ Line: 77 ]] --[[ Name: SetGripUp ]]
    v15.GripUp = v16 or v15.GripUp;
end;
v6.SetBaseDamage = function(v17, v18) --[[ Line: 81 ]] --[[ Name: SetBaseDamage ]]
    v17.BaseDamage = v18 or v17.BaseDamage;
end;
v6.SetSlashDamage = function(v19, v20) --[[ Line: 85 ]] --[[ Name: SetSlashDamage ]]
    v19.SlashDamage = v20 or v19.SlashDamage;
end;
v6.SetLungeDamage = function(v21, v22) --[[ Line: 89 ]] --[[ Name: SetLungeDamage ]]
    v21.LungeDamage = v22 or v21.LungeDamage;
end;
v6.DamageCharacter = function(v23, v24, v25) --[[ Line: 93 ]] --[[ Name: DamageCharacter ]]
    local l_Humanoid_0 = v24:FindFirstChildOfClass("Humanoid");
    local l_HumanoidRootPart_0 = v24:FindFirstChild("HumanoidRootPart");
    if not l_Humanoid_0 or l_Humanoid_0.Health == 0 or not l_HumanoidRootPart_0 then
        return;
    else
        local l_Damage_0 = v23.Damage;
        if v25 then
            l_Damage_0 = v23.Damage * 0.5;
        end;
        v23.eDamagedHumanoid:Fire(v24);
        l_Humanoid_0:TakeDamage(l_Damage_0);
        return;
    end;
end;
v6.BindLungeAnimation = function(v29, v30) --[[ Line: 107 ]] --[[ Name: BindLungeAnimation ]]
    v29.BindedLungeAnimation = v30;
end;
v6.BindSlashAnimation = function(v31, v32) --[[ Line: 111 ]] --[[ Name: BindSlashAnimation ]]
    v31.BindedSlashAnimation = v32;
end;
v6.EnableSlash = function(v33) --[[ Line: 115 ]] --[[ Name: EnableSlash ]]
    v33.HasSlash = true;
end;
v6.EnableLunge = function(v34) --[[ Line: 119 ]] --[[ Name: EnableLunge ]]
    v34.HasLunge = true;
end;
v6.DisableSlash = function(v35) --[[ Line: 123 ]] --[[ Name: DisableSlash ]]
    v35.HasSlash = false;
end;
v6.DisableLunge = function(v36) --[[ Line: 127 ]] --[[ Name: DisableLunge ]]
    v36.HasLunge = false;
end;
v5.new = function(v37, v38) --[[ Line: 132 ]] --[[ Name: new ]]
    -- upvalues: v6 (copy), l_Sound_0 (copy), l_Sound_1 (copy), l_Sound_2 (copy), l_CollectionService_0 (copy)
    local v39 = setmetatable({}, v6);
    local l_BindableEvent_0 = Instance.new("BindableEvent");
    v39.eDamagedHumanoid = l_BindableEvent_0;
    v39.OnDamagedHumanoid = l_BindableEvent_0.Event;
    v39.Gear = v38;
    v39.HasLunge = true;
    v39.HasSlash = true;
    v39.BaseDamage = 5;
    v39.SlashDamage = 8;
    v39.LungeDamage = 12;
    v39.Tool = v37;
    v39.Handle = v39.Tool:FindFirstChild("Handle");
    v39.GripUp = v39.Tool.Grip;
    v39.GripOut = v39.Tool.Grip * CFrame.Angles(1.5707963267948966, 0, 0);
    v39.LastClick = 0;
    v39.Damage = 0;
    v39.Sounds = {
        Lunge = l_Sound_0:Clone(), 
        Slash = l_Sound_1:Clone(), 
        Unshealth = l_Sound_2:Clone()
    };
    v39.Sounds.Lunge.Parent = v39.Handle;
    v39.Sounds.Slash.Parent = v39.Handle;
    v39.Sounds.Unshealth.Parent = v39.Handle;
    local v41 = false;
    v39.Tool.Handle.Touched:Connect(function(v42) --[[ Line: 163 ]]
        -- upvalues: v41 (ref), v39 (copy), l_CollectionService_0 (ref)
        if not v42 or not v42.Parent or v41 then
            return;
        else
            local l_Parent_0 = v42.Parent;
            if l_Parent_0 ~= v39.Character then
                v41 = true;
                v39:DamageCharacter(l_Parent_0, l_CollectionService_0:HasTag(v42, "Gear_Shield"));
                wait(0.05);
                v41 = false;
            end;
            return;
        end;
    end);
    return v39;
end;
return v5;