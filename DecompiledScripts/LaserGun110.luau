local l_TweenService_0 = game:GetService("TweenService");
local l_Debris_0 = game:GetService("Debris");
local l_Players_0 = game:GetService("Players");
local v3 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
local l_Sound_0 = Instance.new("Sound");
l_Sound_0.Name = "Fire";
l_Sound_0.SoundId = "rbxassetid://130113322";
l_Sound_0.SoundGroup = game.SoundService.Mute;
l_Sound_0.RollOffMaxDistance = 500;
l_Sound_0.Volume = 0.45;
local v5 = {};
local v6 = {};
v6.__index = v6;
v6.ShootLaser = function(v7, v8) --[[ Line: 20 ]] --[[ Name: ShootLaser ]]
    -- upvalues: l_Debris_0 (copy), l_TweenService_0 (copy), v3 (copy)
    local l_Magnitude_0 = (v7.Barrel.WorldPosition - v8).Magnitude;
    local l_Part_0 = Instance.new("Part");
    l_Part_0.Name = "Laser";
    l_Part_0.Material = Enum.Material.Neon;
    l_Part_0.Color = v7.Colors[math.random(1, #v7.Colors)];
    l_Part_0.TopSurface = Enum.SurfaceType.Smooth;
    l_Part_0.BottomSurface = Enum.SurfaceType.Smooth;
    l_Part_0.Size = Vector3.new(0.2, 0.2, l_Magnitude_0);
    l_Part_0.CFrame = CFrame.new(v7.Barrel.WorldPosition, v8) * CFrame.new(0, 0, -l_Magnitude_0 * 0.5);
    l_Part_0.Anchored = true;
    l_Part_0.CanCollide = false;
    l_Debris_0:AddItem(l_Part_0, 30);
    l_Part_0.Parent = workspace;
    local v11 = {
        Size = Vector3.new(0, 0, l_Magnitude_0), 
        Transparency = 1
    };
    local v12 = l_TweenService_0:Create(l_Part_0, v3, v11);
    v7.Sounds.Fire:Play();
    v12:Play();
    v7.eLaserFired:Fire(l_Part_0);
    l_Debris_0:AddItem(l_Part_0, 1);
end;
v6.OnActivated = function(v13) --[[ Line: 45 ]] --[[ Name: OnActivated ]]
    -- upvalues: l_Players_0 (copy)
    local v14 = nil;
    pcall(function() --[[ Line: 48 ]]
        -- upvalues: v14 (ref), v13 (copy)
        v14 = v13.ClientControls:InvokeClient(v13.Gear.Player, "GetMouseData");
    end);
    if v14 then
        local v15, v16 = v13.Gear.Service:CastRay(v13.Gear.RootPart.Position, (v14.Position - v13.Gear.RootPart.Position).Unit, 999, {
            v13.Gear.Character
        });
        if v15 and v15.Parent then
            local v17 = v15.Parent:FindFirstChildOfClass("Humanoid") or v15.Parent.Parent and v15.Parent.Parent:FindFirstChildOfClass("Humanoid");
            local v18 = l_Players_0:GetPlayerFromCharacter(v15.Parent) or l_Players_0:GetPlayerFromCharacter(v15.Parent.Parent);
            if not v17 or not v13.Gear.Service:IsTeamMate(v13.Gear.Player, v18) then

            end;
        end;
        v13:ShootLaser(v16);
    end;
    wait(1);
end;
v6.OnEquipped = function(_) --[[ Line: 68 ]] --[[ Name: OnEquipped ]]

end;
v6.OnUnequipped = function(_) --[[ Line: 72 ]] --[[ Name: OnUnequipped ]]

end;
v6.SetDamage = function(v21, v22) --[[ Line: 77 ]] --[[ Name: SetDamage ]]
    v21.Damage = v22 or v21.Damage;
end;
v6.SetColors = function(v23, v24) --[[ Line: 81 ]] --[[ Name: SetColors ]]
    v23.Colors = v24 or v23.Colors;
end;
v6.SetFireSound = function(v25, v26) --[[ Line: 85 ]] --[[ Name: SetFireSound ]]
    if not v26 then
        return;
    elseif v26 and type(v26) ~= "string" and type(v26) ~= "number" then
        return;
    else
        v25.Sounds.Fire.SoundId = "rbxassetid://" .. v26;
        return;
    end;
end;
v5.new = function(v27, v28) --[[ Line: 93 ]] --[[ Name: new ]]
    -- upvalues: v6 (copy), l_Sound_0 (copy)
    local v29 = setmetatable({}, v6);
    local l_BindableEvent_0 = Instance.new("BindableEvent");
    v29.eLaserFired = l_BindableEvent_0;
    v29.OnLaserFired = l_BindableEvent_0.Event;
    v29.Gear = v28;
    v29.Tool = v27;
    v29.Handle = v29.Tool:FindFirstChild("Handle");
    v29.Barrel = v29.Handle:FindFirstChild("Barrel") or Instance.new("Attachment");
    v29.Barrel.Name = "Barrel";
    v29.Barrel.Parent = v29.Handle;
    v29.Damage = 5;
    v29.Colors = {
        Color3.fromRGB(255, 0, 0)
    };
    v29.Sounds = {
        Fire = l_Sound_0:Clone()
    };
    v29.Sounds.Fire.Parent = v29.Handle;
    v29.Gear:SetupRemoteFunctions();
    v29.Remotes = v29.Gear.Remotes;
    v29.ClientControls = v29.Gear.ClientControls;
    return v29;
end;
return v5;