Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
BaseUrl = "http://www.roblox.com/asset/?id=";
Contents = script:WaitForChild("Contents");
Rate = 0.016666666666666666;
BasePart = Create("Part")({
    Shape = Enum.PartType.Block, 
    Material = Enum.Material.Plastic, 
    TopSurface = Enum.SurfaceType.Smooth, 
    BottomSurface = Enum.SurfaceType.Smooth, 
    FormFactor = Enum.FormFactor.Custom, 
    Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0), 
    CanCollide = true, 
    Locked = true, 
    Anchored = false
});
return {
    GetData = function(v0) --[[ Line: 30 ]]
        local _ = v0.Tool;
        local l_Player_0 = v0.Player;
        return {
            DrawBeam = function(v3, v4, _) --[[ Line: 71 ]] --[[ Name: DrawBeam ]]
                -- upvalues: l_Player_0 (copy)
                local l_Magnitude_0 = (v3 - v4).Magnitude;
                if l_Magnitude_0 > 20 then
                    l_Magnitude_0 = 20;
                end;
                local v7 = BasePart:Clone();
                v7.Name = "Effect";
                v7.Material = Enum.Material.Ice;
                for _, v9 in pairs({
                    "Top", 
                    "Bottom", 
                    "Front", 
                    "Back", 
                    "Left", 
                    "Right"
                }) do
                    v7[v9 .. "Surface"] = Enum.SurfaceType.SmoothNoOutlines;
                end;
                v7.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0);
                v7.Transparency = 5;
                v7.Reflectance = 0.25;
                v7.BrickColor = BrickColor.new("Deep blue");
                v7.Anchored = true;
                v7.CanCollide = false;
                local _ = Create("BlockMesh")({
                    Name = "Mesh", 
                    Scale = Vector3.new(2, 1, 2, 0), 
                    Offset = Vector3.new(0, 0, 0, 0), 
                    VertexColor = Vector3.new(1, 1, 1, 0), 
                    Parent = v7
                });
                v7.Size = Vector3.new(0.2, l_Magnitude_0, 0);
                v7.CFrame = CFrame.new(v3, v4) * CFrame.new(0, 0, -l_Magnitude_0 / 2) * CFrame.Angles(1.5707963267948966, 0, 0);
                Debris:AddItem(v7, 5);
                local v11 = v7:Clone();
                local v12 = Contents.HitScript:Clone();
                local _ = Create("ObjectValue")({
                    Name = "Creator", 
                    Value = l_Player_0, 
                    Parent = v12
                });
                v12.Disabled = false;
                v12.Parent = v11;
                for _, v15 in pairs(v11:GetChildren()) do
                    if v15:IsA("BasePart") then
                        v15:Destroy();
                    end;
                end;
                v11.Transparency = 0;
                local v16 = {};
                local v17 = math.random(10, 15);
                local l_l_Magnitude_0_0 = l_Magnitude_0;
                local v19 = 0;
                local v20 = l_l_Magnitude_0_0 / v17;
                for v21 = 1, v17 do
                    local l_v20_0 = v20;
                    if v21 == v17 then
                        l_v20_0 = l_l_Magnitude_0_0 - v19;
                    end;
                    local v23 = v11:Clone();
                    v23.Mesh.Scale = Vector3.new(4, v23.Mesh.Scale.Y, 4);
                    v23.Size = Vector3.new(v23.Size.X, l_v20_0 + math.random(100, 300) * 0.01, v23.Size.Z);
                    v23.CFrame = v7.CFrame * CFrame.new(0, l_Magnitude_0 / 2 - (v19 + v23.Size.Y / 2), 0) * CFrame.new(math.random(-10, 10) * 0.01, 0, math.random(-10, 10) * 0.01) * CFrame.Angles(math.rad((math.random(-5, 5))), math.rad((math.random(-10, 10))), 0);
                    v19 = v19 + l_v20_0 + 0;
                    v20 = (l_l_Magnitude_0_0 - v19) / (v17 - (v21 - 1));
                    table.insert(v16, v23);
                    v23.Parent = v7;
                end;
                for _ = 1, math.random(8, 15) do
                    local v25 = v11:Clone();
                    v25.Mesh.Scale = Vector3.new(math.random(300, 500) * 0.01, v25.Mesh.Scale.Y, math.random(300, 500) * 0.01);
                    v25.Size = Vector3.new(v25.Size.X, math.random(200, 600) * 0.01, v25.Size.Z);
                    v25.CFrame = v7.CFrame * CFrame.new(0, l_Magnitude_0 / 2 - math.random(0, l_Magnitude_0 * 100) * 0.01, 0) * CFrame.new(math.random(-30, 30) * 0.01, 0, math.random(-30, 30) * 0.01) * CFrame.Angles(math.rad((math.random(-30, 30))), math.rad((math.random(-30, 30))), (math.rad((math.random(-30, 30)))));
                    v25.CFrame = v25.CFrame + (v25.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0)).lookVector * (v25.Size.Y / 2);
                    table.insert(v16, v25);
                    for _ = 1, math.random(1, 5) do
                        local v27 = v11:Clone();
                        v27.Mesh.Scale = Vector3.new(1, 1, 1, 0);
                        v27.Size = Vector3.new(math.random(20, 85) * 0.01, math.random(20, 300) * 0.01, math.random(20, 85) * 0.01);
                        v27.CFrame = v25.CFrame * CFrame.new(0, v25.Size.Y / 2 - math.random(0, v25.Size.Y * 100) * 0.01, 0) * CFrame.new(math.random(-30, 30) * 0.01, 0, math.random(-30, 30) * 0.01) * CFrame.Angles(math.rad((math.random(-90, 90))), math.rad((math.random(-90, 90))), (math.rad((math.random(-90, 90)))));
                        v27.CFrame = v27.CFrame + (v27.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0)).lookVector * (v27.Size.Y / 2);
                        table.insert(v16, v27);
                        v27.Parent = v25;
                    end;
                    v25.Parent = v7;
                end;
                local v28 = v7:Clone();
                for _, v30 in pairs(v28:GetChildren()) do
                    if v30:IsA("BasePart") then
                        v30:Destroy();
                    end;
                end;
                v28.Material = Enum.Material.Neon;
                v28.Transparency = 0.5;
                v28.Parent = v7;
                v7.Parent = workspace["Gear Battle"].map.ignore;
                v28.CFrame = v7.CFrame;
                if math.random(1, 10) == 1 then
                    delay(3, function() --[[ Line: 164 ]]
                        -- upvalues: v28 (copy), v16 (copy)
                        if v28 and v28.Parent then
                            v28:Destroy();
                        end;
                        for _, v32 in pairs(v16) do
                            v32.Anchored = false;
                            v32.Velocity = (v32.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0)).lookVector * 75 + Vector3.new(0, math.random(-50, 50), 0);
                        end;
                    end);
                end;
            end, 
            FreezePlayer = function(v33) --[[ Line: 33 ]] --[[ Name: FreezePlayer ]]
                if math.random(1, 10) > 1 then
                    return;
                else
                    local l_Humanoid_0 = v33:FindFirstChild("Humanoid");
                    local v35 = v33:FindFirstChild("Torso") or v33:FindFirstChild("UpperTorso");
                    if not l_Humanoid_0 or l_Humanoid_0.Health == 0 or not v35 then
                        return;
                    elseif v33:FindFirstChild("IceCube") then
                        return;
                    else
                        local v36 = BasePart:Clone();
                        v36.Name = "IceCube";
                        v36.BrickColor = BrickColor.new("Deep blue");
                        v36.Transparency = 0.35;
                        v36.Material = Enum.Material.Ice;
                        v36.Size = v33:GetModelSize() + Vector3.new(2, 2, 2, 0);
                        v36.Anchored = true;
                        v36.CanCollide = true;
                        v36.CFrame = v33:GetModelCFrame();
                        local _ = Create("Weld")({
                            Part0 = v36, 
                            Part1 = v35, 
                            C0 = v36.CFrame:inverse(), 
                            C1 = v35.CFrame:inverse(), 
                            Parent = v36
                        });
                        local v38 = Contents.Solidify:Clone();
                        v38.Parent = v36;
                        v38:Play();
                        Debris:AddItem(v36, 5);
                        v36.Parent = v33;
                        return;
                    end;
                end;
            end, 
            KeyPressed = function(_, _) --[[ Line: 176 ]] --[[ Name: KeyPressed ]]

            end
        };
    end
};