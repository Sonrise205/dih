debris = game:GetService("Debris");
me = game.Players.LocalPlayer;
remote = game.ReplicatedStorage:WaitForChild("GearReplication");
hitsounds = {
    "19326853", 
    "19326880", 
    "19326891"
};
library = {
    ["Snowball Cannon"] = function(_, v1, v2) --[[ Line: 10 ]]
        if v2.snowballHit and v2.VFX and v2.Fire and v2.origin and v2.aim then
            local l_Part_0 = Instance.new("Part");
            l_Part_0.CanCollide = false;
            l_Part_0.CollisionGroup = "p1";
            l_Part_0.Size = Vector3.new(1, 1, 1, 0);
            l_Part_0.Shape = 0;
            l_Part_0.BrickColor = BrickColor.new("Institutional white");
            l_Part_0.Material = Enum.Material.Concrete;
            l_Part_0.Locked = true;
            l_Part_0.TopSurface = 0;
            l_Part_0.BottomSurface = 0;
            local l_BodyForce_0 = Instance.new("BodyForce");
            l_BodyForce_0.Force = Vector3.new(0, workspace.Gravity, 0);
            l_BodyForce_0.Parent = l_Part_0;
            v2.snowballHit:Clone().Parent = l_Part_0;
            local v5 = Instance.new("Attachment", l_Part_0);
            v2.VFX:Clone().Parent = v5;
            local v6 = Instance.new("Attachment", l_Part_0);
            v6.Position = Vector3.new(0, 0.25, 0, 0);
            local v7 = Instance.new("Attachment", l_Part_0);
            v7.Position = Vector3.new(0, -0.25, 0, 0);
            local v8 = Instance.new("Trail", l_Part_0);
            v8.FaceCamera = true;
            v8.Lifetime = 0.15;
            v8.Attachment0 = v6;
            v8.Attachment1 = v7;
            v8.WidthScale = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1), 
                NumberSequenceKeypoint.new(1, 0)
            });
            v8.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.5), 
                NumberSequenceKeypoint.new(1, 1)
            });
            local v9 = v2.Fire:Clone();
            v9.Name = "a";
            v9.PlaybackSpeed = v9.PlaybackSpeed + (math.random() - 0.5) * 0.1;
            v9.Playing = true;
            v9.Parent = v2.Handle;
            debris:AddItem(v9, 2);
            local v10 = l_Part_0:clone();
            local l_Sound_0 = Instance.new("Sound");
            l_Sound_0.SoundId = "http://www.roblox.com/asset/?id=" .. hitsounds[math.random(1, #hitsounds)];
            l_Sound_0.Parent = l_Part_0;
            l_Sound_0.Volume = 1;
            v10.Attachment.VFX.Enabled = true;
            v10.Position = v2.origin;
            v10.Velocity = v2.aim * 350;
            v10.Touched:Connect(function(v12) --[[ Line: 58 ]]
                -- upvalues: v1 (copy), v10 (copy), l_Sound_0 (copy)
                if not v12.Parent then
                    return;
                elseif v12:IsDescendantOf(v1) or v12:IsDescendantOf(workspace.Stuff) or v12.Parent:IsA("Accessory") then
                    return;
                elseif v10.Name == "a" then
                    return;
                else
                    v10.Name = "a";
                    l_Sound_0:Play();
                    v10.Anchored = true;
                    v10.Transparency = 1;
                    v10.Attachment.VFX.Enabled = false;
                    return;
                end;
            end);
            v10.Parent = workspace.Stuff;
            debris:AddItem(v10);
        end;
    end, 
    Trafigurator = function(_, v14, v15) --[[ Line: 82 ]]
        if v15.snowballHit and v15.VFX and v15.Fire and v15.origin and v15.aim then
            local l_Part_1 = Instance.new("Part");
            l_Part_1.CanCollide = false;
            l_Part_1.CollisionGroup = "p1";
            l_Part_1.Size = Vector3.new(0.4000000059604645, 0.4000000059604645, 1, 0);
            l_Part_1.BrickColor = BrickColor.new("Neon orange");
            l_Part_1.Material = Enum.Material.Neon;
            l_Part_1.Locked = true;
            l_Part_1.TopSurface = 0;
            l_Part_1.BottomSurface = 0;
            v15.snowballHit:Clone().Parent = l_Part_1;
            local v17 = Instance.new("Attachment", l_Part_1);
            v15.VFX:Clone().Parent = v17;
            local l_LinearVelocity_0 = Instance.new("LinearVelocity");
            l_LinearVelocity_0.Attachment0 = v17;
            l_LinearVelocity_0.MaxForce = 1e999;
            l_LinearVelocity_0.VectorVelocity = v15.aim * 350;
            l_LinearVelocity_0.Parent = l_Part_1;
            local v19 = Instance.new("Attachment", l_Part_1);
            v19.Position = Vector3.new(0, 0.25, 0, 0);
            local v20 = Instance.new("Attachment", l_Part_1);
            v20.Position = Vector3.new(0, -0.25, 0, 0);
            local v21 = Instance.new("Trail", l_Part_1);
            v21.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 0.5, 0)), 
                ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0))
            });
            v21.FaceCamera = true;
            v21.Lifetime = 0.15;
            v21.Attachment0 = v19;
            v21.Attachment1 = v20;
            v21.WidthScale = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1), 
                NumberSequenceKeypoint.new(1, 0)
            });
            v21.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.5), 
                NumberSequenceKeypoint.new(1, 1)
            });
            local v22 = v15.Fire:Clone();
            v22.Name = "a";
            v22.PlaybackSpeed = v22.PlaybackSpeed + (math.random() - 0.5) * 0.1;
            v22.Playing = true;
            v22.Parent = v15.Handle;
            debris:AddItem(v22, 2);
            local l_Sound_1 = Instance.new("Sound");
            l_Sound_1.SoundId = "http://www.roblox.com/asset/?id=" .. hitsounds[math.random(1, #hitsounds)];
            l_Sound_1.Parent = l_Part_1;
            l_Sound_1.Volume = 1;
            v17.VFX.Enabled = true;
            l_Part_1.CFrame = CFrame.new(v15.origin, v15.origin + v15.aim);
            l_Part_1.Touched:Connect(function(v24) --[[ Line: 130 ]]
                -- upvalues: v14 (copy), l_Part_1 (copy), l_Sound_1 (copy)
                if not v24.Parent then
                    return;
                elseif v24:IsDescendantOf(v14) or v24:IsDescendantOf(workspace.Stuff) or v24.Parent:IsA("Accessory") then
                    return;
                elseif l_Part_1.Name == "a" then
                    return;
                else
                    l_Part_1.Name = "a";
                    l_Sound_1:Play();
                    l_Part_1.Anchored = true;
                    l_Part_1.Transparency = 1;
                    l_Part_1.Attachment.VFX.Enabled = false;
                    return;
                end;
            end);
            l_Part_1.Parent = workspace.Stuff;
            debris:AddItem(l_Part_1, 300);
        end;
    end
};
remote.OnClientEvent:Connect(function(v25, v26, v27) --[[ Line: 156 ]]
    if v25 == me then
        return;
    else
        local l_Character_0 = v25.Character;
        local l_Backpack_0 = l_Character_0:FindFirstChild("Backpack");
        if l_Character_0 and l_Character_0:FindFirstChild(v26) or l_Backpack_0 and l_Backpack_0:FindFirstChild(v26) then
            library[v26](v25, l_Character_0, v27);
        end;
        return;
    end;
end);