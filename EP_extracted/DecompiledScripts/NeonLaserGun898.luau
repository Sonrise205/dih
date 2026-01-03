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
v6.ShootLaser = function(v7, v8, v9) --[[ Line: 20 ]] --[[ Name: ShootLaser ]]
    -- upvalues: l_Debris_0 (copy), l_TweenService_0 (copy), v3 (copy)
    local l_Magnitude_0 = (v7.Barrel.WorldPosition - v8).Magnitude;
    local l_Part_0 = Instance.new("Part");
    l_Part_0.Name = "Laser";
    l_Part_0.Material = Enum.Material.Neon;
    l_Part_0.Color = v9;
    l_Part_0.TopSurface = Enum.SurfaceType.Smooth;
    l_Part_0.BottomSurface = Enum.SurfaceType.Smooth;
    l_Part_0.Size = Vector3.new(0.2, 0.2, l_Magnitude_0);
    l_Part_0.CFrame = CFrame.new(v7.Barrel.WorldPosition, v8) * CFrame.new(0, 0, -l_Magnitude_0 * 0.5);
    l_Part_0.Anchored = true;
    l_Part_0.CanCollide = false;
    l_Debris_0:AddItem(l_Part_0, 30);
    l_Part_0.Parent = workspace;
    local v12 = {
        Size = Vector3.new(0, 0, l_Magnitude_0), 
        Transparency = 1
    };
    local v13 = l_TweenService_0:Create(l_Part_0, v3, v12);
    v7.Sounds.Fire:Play();
    v13:Play();
    v7.eLaserFired:Fire(l_Part_0);
    l_Debris_0:AddItem(l_Part_0, 1);
end;
local v14 = {
    "Head", 
    "Torso", 
    "Left Arm", 
    "Right Arm", 
    "Left Leg", 
    "Right Leg", 
    "UpperTorso", 
    "LowerTorso", 
    "RightUpperArm", 
    "RightLowerArm", 
    "RightHand", 
    "LeftUpperArm", 
    "LeftLowerArm", 
    "LeftHand", 
    "RightUpperLeg", 
    "RightLowerLeg", 
    "RightFoot", 
    "LeftUpperLeg", 
    "LeftLowerLeg", 
    "LeftFoot"
};
v6.OnActivated = function(v15) --[[ Line: 68 ]] --[[ Name: OnActivated ]]
    -- upvalues: l_Players_0 (copy), l_Debris_0 (copy), v14 (copy), l_TweenService_0 (copy)
    local v16 = nil;
    pcall(function() --[[ Line: 71 ]]
        -- upvalues: v16 (ref), v15 (copy)
        v16 = v15.ClientControls:InvokeClient(v15.Gear.Player, "GetMouseData");
    end);
    if v16 then
        local v17, v18 = v15.Gear.Service:CastRay(v15.Gear.RootPart.Position, (v16.Position - v15.Gear.RootPart.Position).Unit, 999, {
            v15.Gear.Character
        });
        local v19 = v15.Colors[math.random(1, #v15.Colors)];
        if v17 and v17.Parent and v17.Name ~= "sphere" and (not v17:IsA("Part") or v17.Shape ~= Enum.PartType.Ball) then
            local v20 = v17.Parent:FindFirstChildOfClass("Humanoid") or v17.Parent.Parent and v17.Parent.Parent:FindFirstChildOfClass("Humanoid");
            local v21 = l_Players_0:GetPlayerFromCharacter(v17.Parent) or l_Players_0:GetPlayerFromCharacter(v17.Parent.Parent);
            if v20 and not v15.Gear.Service:IsTeamMate(v15.Gear.Player, v21) and not v20.Parent:FindFirstChild("NeonHit") then
                coroutine.wrap(function() --[[ Line: 83 ]]
                    -- upvalues: l_Debris_0 (ref), v20 (copy), v14 (ref), v19 (copy), l_TweenService_0 (ref)
                    local l_BoolValue_0 = Instance.new("BoolValue");
                    l_BoolValue_0.Name = "NeonHit";
                    l_Debris_0:AddItem(l_BoolValue_0, 3);
                    l_BoolValue_0.Parent = v20.Parent;
                    local v23 = {};
                    for _, v25 in pairs(v20.Parent:GetChildren()) do
                        if v25:IsA("BasePart") and v25.Transparency < 1 and table.find(v14, v25.Name) then
                            local v26 = nil;
                            if v25.Name == "Head" then
                                v26 = game.ServerStorage.minigamestuff.FakeHead:Clone();
                                v26.CFrame = v25.CFrame;
                            else
                                v26 = v25:Clone();
                                v26:ClearAllChildren();
                            end;
                            v26.Name = "neonpart";
                            l_Debris_0:AddItem(v26, 3);
                            if v26:IsA("MeshPart") then
                                v26.TextureID = "";
                            end;
                            v26.Anchored = false;
                            v26.CanCollide = false;
                            v26.Massless = false;
                            v26.Color = v19;
                            v26.Material = Enum.Material.Neon;
                            v26.Transparency = 0.5;
                            v26.Size = v26.Size * 1.02;
                            v26.Parent = v25;
                            local l_Weld_0 = Instance.new("Weld");
                            l_Weld_0.Part0 = v25;
                            l_Weld_0.Part1 = v26;
                            l_Debris_0:AddItem(l_Weld_0, 3);
                            l_Weld_0.Parent = v25;
                            v23[#v23 + 1] = v26;
                        end;
                    end;
                    for _, v29 in pairs(v23) do
                        l_TweenService_0:Create(v29, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                    end;
                end)();
            end;
        end;
        v15:ShootLaser(v18, v19);
    end;
    wait(1);
end;
v6.OnEquipped = function(_) --[[ Line: 134 ]] --[[ Name: OnEquipped ]]

end;
v6.OnUnequipped = function(_) --[[ Line: 138 ]] --[[ Name: OnUnequipped ]]

end;
v6.SetDamage = function(v32, v33) --[[ Line: 143 ]] --[[ Name: SetDamage ]]
    v32.Damage = v33 or v32.Damage;
end;
v6.SetColors = function(v34, v35) --[[ Line: 147 ]] --[[ Name: SetColors ]]
    v34.Colors = v35 or v34.Colors;
end;
v6.SetFireSound = function(v36, v37) --[[ Line: 151 ]] --[[ Name: SetFireSound ]]
    if not v37 then
        return;
    elseif v37 and type(v37) ~= "string" and type(v37) ~= "number" then
        return;
    else
        v36.Sounds.Fire.SoundId = "rbxassetid://" .. v37;
        return;
    end;
end;
v5.new = function(v38, v39) --[[ Line: 159 ]] --[[ Name: new ]]
    -- upvalues: v6 (copy), l_Sound_0 (copy)
    local v40 = setmetatable({}, v6);
    local l_BindableEvent_0 = Instance.new("BindableEvent");
    v40.eLaserFired = l_BindableEvent_0;
    v40.OnLaserFired = l_BindableEvent_0.Event;
    v40.Gear = v39;
    v40.Tool = v38;
    v40.Handle = v40.Tool:FindFirstChild("Handle");
    v40.Barrel = v40.Handle:FindFirstChild("Barrel") or Instance.new("Attachment");
    v40.Barrel.Name = "Barrel";
    v40.Barrel.Parent = v40.Handle;
    v40.Damage = 5;
    v40.Colors = {
        Color3.fromRGB(255, 0, 0)
    };
    v40.Sounds = {
        Fire = l_Sound_0:Clone()
    };
    v40.Sounds.Fire.Parent = v40.Handle;
    v40.Gear:SetupRemoteFunctions();
    v40.Remotes = v40.Gear.Remotes;
    v40.ClientControls = v40.Gear.ClientControls;
    return v40;
end;
return v5;