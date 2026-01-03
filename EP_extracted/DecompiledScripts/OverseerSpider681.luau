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
            CraftSpider = function() --[[ Line: 32 ]] --[[ Name: CraftSpider ]]
                local v3 = Create("Model")({
                    Name = "OverseerSpider"
                });
                local _ = Create("Humanoid")({
                    Name = "Humanoid", 
                    MaxHealth = 500, 
                    Health = 500, 
                    WalkSpeed = 32, 
                    AutoRotate = false, 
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
                        Size = Vector3.new(1.5, 0.44999998807907104, 1.5499999523162842, 0), 
                        Properties = {
                            Transparency = 1
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "Torso", 
                        Size = Vector3.new(3, 2.25, 5.25, 0), 
                        Mesh = {
                            MeshId = 358560760, 
                            TextureId = 358560845, 
                            Scale = Vector3.new(1.5, 1.5, 1.5, 0)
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
                        Name = "FrontLeftLeg", 
                        Size = Vector3.new(3, 3, 0.7549999952316284, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 358560792, 
                            TextureId = 358560845, 
                            Scale = Vector3.new(1.5, 1.5, 1.5, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "FrontRightLeg", 
                        Size = Vector3.new(3, 3, 0.7549999952316284, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 358560792, 
                            TextureId = 358560845, 
                            Scale = Vector3.new(1.5, 1.5, 1.5, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "FrontMiddleLeftLeg", 
                        Size = Vector3.new(3, 3, 0.7549999952316284, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 358560792, 
                            TextureId = 358560845, 
                            Scale = Vector3.new(1.5, 1.5, 1.5, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "FrontMiddleRightLeg", 
                        Size = Vector3.new(3, 3, 0.7549999952316284, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 358560792, 
                            TextureId = 358560845, 
                            Scale = Vector3.new(1.5, 1.5, 1.5, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "BackMiddleLeftLeg", 
                        Size = Vector3.new(3, 3, 0.7549999952316284, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 358560792, 
                            TextureId = 358560845, 
                            Scale = Vector3.new(1.5, 1.5, 1.5, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "BackMiddleRightLeg", 
                        Size = Vector3.new(3, 3, 0.7549999952316284, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 358560792, 
                            TextureId = 358560845, 
                            Scale = Vector3.new(1.5, 1.5, 1.5, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "BackLeftLeg", 
                        Size = Vector3.new(3, 3, 0.7549999952316284, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 358560792, 
                            TextureId = 358560845, 
                            Scale = Vector3.new(1.5, 1.5, 1.5, 0)
                        }
                    }, 
                    {
                        Class = "Part", 
                        Name = "BackRightLeg", 
                        Size = Vector3.new(3, 3, 0.7549999952316284, 0), 
                        Properties = {
                            Elasticity = 0, 
                            Friction = 2
                        }, 
                        Mesh = {
                            MeshId = 358560792, 
                            TextureId = 358560845, 
                            Scale = Vector3.new(1.5, 1.5, 1.5, 0)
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
                        Name = "FrontLeftHip", 
                        Part0 = "Torso", 
                        Part1 = "FrontLeftLeg", 
                        C0 = CFrame.new(-1.11366034, 0.269864023, -1.76789618, 0, 0, -1.00000012, 1.86264515E-9, 1.00000036, 0, 1.00000036, 0, -1.1920929E-7), 
                        C1 = CFrame.new(-1.44885516, 1.15293598, -0.350334525, -0.384019762, -0.283873916, 0.878605783, 0.134291276, 0.924278259, 0.357327938, -0.91350913, 0.255210489, -0.316818386), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "FrontRightHip", 
                        Part0 = "Torso", 
                        Part1 = "FrontRightLeg", 
                        C0 = CFrame.new(2.81643772, 0.120068729, -1.51680315, -1.1920929E-7, 0, 1, -1.86264515E-9, 1.00000024, 0, -1.00000024, 0, 2.98023224E-8), 
                        C1 = CFrame.new(-0.0782508552, 1.39261055, 0.891799629, 0.626530349, -0.171815917, 0.760223031, 0.0486401543, 0.982117593, 0.181879178, -0.777878642, -0.0769755691, 0.623682916), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "FrontMiddleLeftHip", 
                        Part0 = "Torso", 
                        Part1 = "FrontMiddleLeftLeg", 
                        C0 = CFrame.new(-1.70611095, -0.442887783, 0.350872993, 2.98023224E-8, 0, -1.00000012, 1.86264515E-9, 1.00000024, 0, 1.00000024, 0, -1.1920929E-7), 
                        C1 = CFrame.new(-0.864474177, 1.18441772, -0.508697152, -0.265367687, 0.0809198245, 0.960747719, 0.12385831, 0.991079569, -0.0492612422, -0.956159592, 0.105925083, -0.273022532), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "FrontMiddleRightHip", 
                        Part0 = "Torso", 
                        Part1 = "FrontMiddleRightLeg", 
                        C0 = CFrame.new(3.33749557, -0.254997075, 0.284998655, -1.1920929E-7, 0, 1, 0, 1.00000036, 0, -1.00000036, 0, 2.98023224E-8), 
                        C1 = CFrame.new(0.426065773, 1.08750582, 0.81031096, 0.458220184, -1.86264515E-9, 0.888839126, 1.86264515E-9, 1.00000143, 0, -0.888840437, 2.79396772E-9, 0.458220065), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "BackMiddleLeftHip", 
                        Part0 = "Torso", 
                        Part1 = "BackMiddleLeftLeg", 
                        C0 = CFrame.new(-2.08863544, -0.382940769, 1.70840299, 2.98023224E-8, -1.86264515E-9, -1.00000012, 1.86264515E-9, 1.00000083, 0, 1.00000083, 0, -1.1920929E-7), 
                        C1 = CFrame.new(-0.664512992, 1.11768663, -0.097695373, 0.23680377, 0.0187009461, 0.971381009, 0.22595489, 0.971348941, -0.0737817958, -0.944924951, 0.236961588, 0.225791752), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "BackMiddleRightHip", 
                        Part0 = "Torso", 
                        Part1 = "BackMiddleRightLeg", 
                        C0 = CFrame.new(3.59999514, -0.322487175, 1.49248743, -8.94069672E-8, 0, 1, -1.86264515E-9, 1.00000048, 0, -1.00000048, 0, 2.98023224E-8), 
                        C1 = CFrame.new(0.748984575, 1.01250935, -0.302535176, -0.00338214636, -1.01514161E-6, 0.999994636, -6.51925802E-8, 1.00000238, 1.00955367E-6, -0.999996841, -5.58793545E-8, -0.00338128209), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "BackLeftHip", 
                        Part0 = "Torso", 
                        Part1 = "BackLeftLeg", 
                        C0 = CFrame.new(-1.17761135, -0.547851741, 2.97772455, 2.98023224E-8, -1.86264515E-9, -1.00000012, 3.7252903E-9, 1.0000006, 0, 1.0000006, 1.86264515E-9, -1.1920929E-7), 
                        C1 = CFrame.new(-0.647963226, 0.967693269, -0.170173436, 0.671599865, -0.0187645666, 0.740680337, 0.208408639, 0.964106917, -0.164545491, -0.711004198, 0.264874876, 0.651401341), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Motor6D", 
                        Name = "BackRightHip", 
                        Part0 = "Torso", 
                        Part1 = "BackRightLeg", 
                        C0 = CFrame.new(2.58749557, -0.292651176, 2.72250056, -8.94069672E-8, 0, 1, -1.86264515E-9, 1.00000048, 0, -1.00000048, 0, 2.98023224E-8), 
                        C1 = CFrame.new(0.292468011, 1.1250118, -1.01954389, -0.484715611, -4.93600965E-7, 0.874673247, 2.57045031E-7, 1.00000238, 7.07805157E-7, -0.874674797, 5.69969416E-7, -0.484713852), 
                        Properties = {
                            MaxVelocity = 0.1
                        }
                    }, 
                    {
                        Class = "Weld", 
                        Name = "Neck", 
                        Part0 = "Torso", 
                        Part1 = "Head", 
                        C0 = CFrame.new(-2.64242625, -3.22089744, -2.61376023, -0.689934254, -0.0456124023, 0.722433627, -0.0344688445, 0.998950839, 0.0301526822, -0.723050952, -0.00409808243, -0.690782547), 
                        C1 = CFrame.new(-2.64242601, -4.5708971, -0.738760114, -0.689934254, -0.0456124023, 0.722433627, -0.0344688445, 0.998950839, 0.0301526822, -0.723050952, -0.00409808243, -0.690782547)
                    }, 
                    {
                        Class = "Weld", 
                        Name = "SeatWeld", 
                        Part0 = "Torso", 
                        Part1 = "Seat", 
                        C0 = CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        C1 = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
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
                    pcall(function() --[[ Line: 112 ]]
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