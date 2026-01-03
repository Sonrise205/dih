Tool = script.Parent;
Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
Functions = require(script:WaitForChild("Functions"));
BasePart = Create("Part")({
    Material = Enum.Material.Plastic, 
    TopSurface = Enum.SurfaceType.Smooth, 
    BottomSurface = Enum.SurfaceType.Smooth, 
    FormFactor = Enum.FormFactor.Custom, 
    TopSurface = Enum.SurfaceType.SmoothNoOutlines, 
    BottomSurface = Enum.SurfaceType.SmoothNoOutlines, 
    FrontSurface = Enum.SurfaceType.SmoothNoOutlines, 
    BackSurface = Enum.SurfaceType.SmoothNoOutlines, 
    LeftSurface = Enum.SurfaceType.SmoothNoOutlines, 
    RightSurface = Enum.SurfaceType.SmoothNoOutlines, 
    Locked = true, 
    CanCollide = true, 
    Anchored = false
});
LightningPart = BasePart:Clone();
LightningPart.Material = Enum.Material.Neon;
LightningPart.BrickColor = BrickColor.new("New Yeller");
LightningPart.Transparency = 0.1;
LightningPart.Size = Vector3.new(1, 1, 1, 0);
LightningPart.Anchored = true;
LightningPart.CanCollide = false;
Create("CylinderMesh")({
    Scale = Vector3.new(0.5, 1, 0.5, 0), 
    Parent = LightningPart
});
for _, v1 in pairs({
    "Front", 
    "Back", 
    "Left", 
    "Right", 
    "Top", 
    "Bottom"
}) do
    local l_SurfaceLight_0 = Instance.new("SurfaceLight");
    l_SurfaceLight_0.Face = Enum.NormalId[v1];
    l_SurfaceLight_0.Range = 4;
    l_SurfaceLight_0.Brightness = 100;
    l_SurfaceLight_0.Color = LightningPart.BrickColor.Color;
    l_SurfaceLight_0.Enabled = true;
end;
GenerateLightning = function(v3) --[[ Line: 50 ]] --[[ Name: GenerateLightning ]]
    local l_random_0 = math.random;
    local _ = math.log;
    local _ = 6.283185307179586;
    LightningPart.Size = Vector3.new(v3.Thickness, v3.Thickness, v3.Thickness);
    local function v18(v7, v8, _, v10) --[[ Line: 54 ]] --[[ Name: RenderSegment ]]
        local l_Magnitude_0 = (v7 - v8).Magnitude;
        local v12 = LightningPart:Clone();
        v12.CFrame = CFrame.new((v7 + v8) / 2, v8) * CFrame.Angles(1.5707963267948966, 0, 0);
        v12.Size = Vector3.new(v12.Size.X, l_Magnitude_0, v12.Size.Z);
        v12.Mesh.Scale = Vector3.new(1, 1, 1, 0);
        local v13 = false;
        local v14, v15, _, _ = Functions.CastRay(v7, CFrame.new(v7, v8).lookVector, l_Magnitude_0, Ignore, false);
        if v14 and not v14.Parent:FindFirstChild("Humanoid") then
            l_Magnitude_0 = (v7 - v15).Magnitude;
            v12.CFrame = CFrame.new((v7 + v15) / 2, v15) * CFrame.Angles(1.5707963267948966, 0, 0);
            v12.Size = Vector3.new(v12.Size.X, l_Magnitude_0, v12.Size.Z);
            v12.Mesh.Scale = Vector3.new(1, 1, 1, 0);
            v13 = true;
        end;
        v12.Parent = v10;
        return {
            Part = v12, 
            Hit = v14, 
            Pos = v15, 
            Length = l_Magnitude_0, 
            Stopped = v13
        };
    end;
    local v19 = Create("Model")({
        Name = "LightningModel"
    });
    if v3.Duration then
        Debris:AddItem(v19, v3.Duration);
    end;
    v19.Parent = workspace["Gear Battle"].map.ignore;
    local v20 = math.atan(2 * v3.Jaggedness);
    local v21 = {
        {
            v3.Start, 
            v3.End
        }
    };
    local v22 = {};
    Ignore = v3.Ignore or {};
    table.insert(Ignore, v19);
    table.insert(Ignore, workspace["Gear Battle"].map.ignore);
    local v23 = {};
    local v24 = false;
    for v25 = 1, v3.Iterations do
        if not v24 then
            local l_v21_0 = v21;
            v21 = {};
            for _, v28 in ipairs(l_v21_0) do
                if not v24 then
                    local l_Magnitude_1 = (v28[1] - v28[2]).Magnitude;
                    local v30 = (v28[1] + v28[2]) / 2;
                    local v31 = CFrame.new(v30, v28[2]);
                    v30 = (v31 * CFrame.Angles(0, 0, l_random_0() * 6.283185307179586) * CFrame.new(0, l_random_0() * l_Magnitude_1 * v3.Jaggedness, 0)).p;
                    local v32 = v3.BFactor * l_Magnitude_1;
                    local v33 = (v31 * (CFrame.Angles(0, 0, l_random_0() * 6.283185307179586) * CFrame.Angles(0, l_random_0() * v20, 0))).lookVector * v32 + v30;
                    if v25 ~= v3.Iterations then
                        v21[#v21 + 1] = {
                            v28[1], 
                            v30
                        };
                        v21[#v21 + 1] = {
                            v30, 
                            v28[2]
                        };
                        v21[#v21 + 1] = {
                            v30, 
                            v33
                        };
                    else
                        local v34 = l_Magnitude_1 * v3.Thickness;
                        for v35 = 1, 3 do
                            local v36 = nil;
                            if v35 == 1 then
                                v36 = v18(v28[1], v30, v34, v19);
                                v30 = v36.Pos;
                                v34 = v36.Length * v3.Thickness;
                            elseif v35 == 2 then
                                v36 = v18(v30, v28[2], v34, v19);
                            elseif v35 == 3 then
                                v36 = v18(v30, v33, v32 * v3.Thickness, v19);
                            end;
                            table.insert(v23, v36.Part);
                            if v36.Hit then
                                table.insert(v22, {
                                    Object = v36.Hit, 
                                    Spot = v36.Pos
                                });
                            end;
                            if v35 == 1 and v36.Stopped then
                                v24 = true;
                                break;
                            end;
                        end;
                    end;
                else
                    break;
                end;
            end;
        else
            break;
        end;
    end;
    Spawn(function() --[[ Line: 150 ]]
        -- upvalues: v23 (copy)
        local l_Transparency_0 = LightningPart.Transparency;
        for v38 = 1, 15 do
            wait(0.05);
            for _, v40 in pairs(v23) do
                v40.Transparency = l_Transparency_0 + v38 / 15;
            end;
        end;
    end);
    return {
        Model = v19, 
        Hit = v22, 
        Parts = v23
    };
end;
return GenerateLightning;