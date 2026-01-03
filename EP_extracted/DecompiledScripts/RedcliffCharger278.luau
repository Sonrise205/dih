Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = LoadLibrary("RbxUtility");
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
    GetData = function(v0) --[[ Line: 29 ]]
        local _ = v0.Tool;
        local _ = v0.Player;
        return {
            CraftHorse = function() --[[ Line: 32 ]] --[[ Name: CraftHorse ]]
                local v3 = Create("Model")({
                    Name = "RedcliffCharger"
                });
                local _ = Create("Humanoid")({
                    Name = "Humanoid", 
                    MaxHealth = 300, 
                    Health = 300, 
                    WalkSpeed = 65, 
                    JumpPower = 65, 
                    DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None, 
                    Parent = v3
                });
                local _ = Create("Hat")({
                    Name = "NoHat", 
                    Parent = v3
                });
                local v6 = {
                    {
                        Class = "Part", 
                        Name = "Head", 
                        Size = Vector3.new(1, 0.20000000298023224, 1, 0), 
                        Properties = {
                            Transparency = 1
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "Torso", 
                        Size = Vector3.new(1, 2, 5, 0), 
                        Mesh = {
                            MeshId = 359176080, 
                            TextureId = 359176665, 
                            Scale = Vector3.new(1, 1, 1, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "HumanoidRootPart", 
                        Size = Vector3.new(1, 1, 1, 0), 
                        Properties = {
                            Transparency = 1
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "Left Arm", 
                        Size = Vector3.new(0.5, 3.125, 1, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 359182338, 
                            TextureId = 359176665, 
                            Scale = Vector3.new(1, 1, 1, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "Right Arm", 
                        Size = Vector3.new(0.5, 3.125, 1, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 359176437, 
                            TextureId = 359176665, 
                            Scale = Vector3.new(1, 1, 1, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "Left Leg", 
                        Size = Vector3.new(0.5, 3.125, 1, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 359176153, 
                            TextureId = 359176665, 
                            Scale = Vector3.new(1, 1, 1, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "Right Leg", 
                        Size = Vector3.new(0.5, 3.125, 1, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 359176364, 
                            TextureId = 359176665, 
                            Scale = Vector3.new(1, 1, 1, 0)
                        }
                    }, 
                    {
                        Class = "VehicleSeat", 
                        Name = "Seat", 
                        Size = Vector3.new(1, 1, 1, 0), 
                        Properties = {
                            Transparency = 1, 
                            HeadsUpDisplay = false, 
                            MaxSpeed = 45, 
                            TurnSpeed = 1.5, 
                            Torque = 10
                        }
                    }
                };
                local v7 = {
                    {
                        Class = "Motor6D", 
                        Name = "Root Hip", 
                        Part0 = "HumanoidRootPart", 
                        Part1 = "Torso", 
                        C0 = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        C1 = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "Left Hip", 
                        Part0 = "Torso", 
                        Part1 = "Left Leg", 
                        C0 = CFrame.new(-0.609115839, -0.477253437, 1.46100616, 0, -2.73576006E-8, -1.00000417, -1.58324838E-8, 0.999999702, 3.3294782E-8, 1.00000358, -1.49011612E-8, -1.04308128E-7), 
                        C1 = CFrame.new(0.125005037, 1.24999285, -0.25001213, 2.23517418E-7, -1.7916318E-7, -1.00001204, -9.12696123E-8, 0.999999225, -5.23868948E-9, 1.00001037, 6.51925802E-9, -7.4505806E-8), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "Left Shoulder", 
                        Part0 = "Torso", 
                        Part1 = "Left Arm", 
                        C0 = CFrame.new(-0.497728825, -0.782239914, -1.31993103, -1.49011612E-8, -2.20024958E-8, -1.00000334, -1.3038516E-8, 0.999999762, 2.68919393E-8, 1.00000286, -1.21071935E-8, -1.04308128E-7), 
                        C1 = CFrame.new(0.125005588, 1.12499976, 3.71363313E-8, 1.1920929E-7, -1.19092874E-7, -1.00000381, -6.33299351E-8, 0.999999821, -6.46105036E-8, 1.00000322, 3.63215804E-8, 2.98023224E-8), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "Right Hip", 
                        Part0 = "Torso", 
                        Part1 = "Right Leg", 
                        C0 = CFrame.new(0.862709761, -0.477253437, 1.52199745, -4.37113883E-8, 0, 1, 1.67638117E-8, 1, 7.32769473E-16, -1, 1.67638117E-8, -4.37113883E-8), 
                        C1 = CFrame.new(0.125011206, 1.24999285, -0.250016034, -4.37113883E-8, 0, 1, 9.49949737E-8, 1, 4.15236218E-15, -1, 9.49949737E-8, -4.37113883E-8), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "Right Shoulder", 
                        Part0 = "Torso", 
                        Part1 = "Right Arm", 
                        C0 = CFrame.new(0.747730494, -0.787759781, -1.26007462, -5.96046448E-8, -1.65309757E-8, 1.0000025, 1.02445483E-8, 0.999999821, -1.87428668E-8, -1.00000215, -9.31322575E-9, 1.49011612E-8), 
                        C1 = CFrame.new(0.125005946, 1.12499547, -2.43299461E-8, -1.63912773E-7, -6.75208867E-8, 1.00001001, 3.91155481E-8, 0.999999344, -7.34580681E-8, -1.00000882, -3.81842256E-8, 1.49011612E-7), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Weld", 
                        Name = "SeatWeld", 
                        Part0 = "Torso", 
                        Part1 = "Seat", 
                        C0 = CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        C1 = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
                    }, 
                    {
                        Class = "Weld", 
                        Name = "Weld", 
                        Part0 = "Torso", 
                        Part1 = "Head", 
                        C0 = CFrame.new(-57.9477119, -3.39940929, 3.73037291, 0.199451506, 1.10645693E-7, -0.979907811, 6.19149176E-9, 1, 1.14174625E-7, 0.979907811, -2.88394055E-8, 0.199451506), 
                        C1 = CFrame.new(-57.9477119, -4.4994092, 5.73037243, 0.199451506, 1.10645693E-7, -0.979907811, 6.19149176E-9, 1, 1.14174625E-7, 0.979907811, -2.88394055E-8, 0.199451506)
                    }
                };
                for _, v9 in pairs(v6) do
                    local v10 = Create(v9.Class)({
                        Name = v9.Name, 
                        TopSurface = Enum.SurfaceType.Smooth, 
                        BottomSurface = Enum.SurfaceType.Smooth, 
                        Locked = true, 
                        CanCollide = true, 
                        Anchored = false
                    });
                    pcall(function() --[[ Line: 92 ]]
                        -- upvalues: v9 (copy)
                        v9.FormFactor = Enum.FormFactor.Custom;
                    end);
                    v10.Size = v9.Size or Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0);
                    if v9.Mesh then
                        local _ = Create("SpecialMesh")({
                            Name = "Mesh", 
                            MeshType = Enum.MeshType.FileMesh, 
                            MeshId = BaseUrl .. v9.Mesh.MeshId, 
                            TextureId = BaseUrl .. v9.Mesh.TextureId, 
                            Scale = v9.Mesh.Scale, 
                            Parent = v10
                        });
                    end;
                    if v9.Properties then
                        for v12, v13 in pairs(v9.Properties) do
                            v10[v12] = v13;
                        end;
                    end;
                    v10.Parent = v3;
                end;
                for _, v15 in pairs(v7) do
                    local l_v3_FirstChild_0 = v3:FindFirstChild(v15.Part0);
                    local l_v3_FirstChild_1 = v3:FindFirstChild(v15.Part1);
                    if l_v3_FirstChild_0 and l_v3_FirstChild_1 then
                        local v18 = Create(v15.Class)({
                            Name = v15.Name, 
                            Part0 = l_v3_FirstChild_0, 
                            Part1 = l_v3_FirstChild_1, 
                            C0 = v15.C0, 
                            C1 = v15.C1
                        });
                        if v15.Properties then
                            for v19, v20 in pairs(v15.Properties) do
                                v18[v19] = v20;
                            end;
                        end;
                        v18.Parent = l_v3_FirstChild_0;
                    end;
                end;
                for _, v22 in pairs(Contents:GetChildren()) do
                    local v23 = v22:Clone();
                    if v23:IsA("BaseScript") then
                        v23.Disabled = false;
                    end;
                    v23.Parent = v3;
                end;
                return v3;
            end
        };
    end
};