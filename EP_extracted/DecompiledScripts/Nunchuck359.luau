local l_Debris_0 = game:GetService("Debris");
local l_Players_0 = game:GetService("Players");
local v2 = {};
local v3 = {};
v3.__index = v3;
v3.SetPose = function(v4, v5) --[[ Line: 10 ]] --[[ Name: SetPose ]]
    local v6 = type(v5);
    for v7, v8 in next, v4.NunchuckParts do
        if v6 == "nil" then
            v8.Motor.DesiredAngle = v8.DefaultPose;
            v8.Motor.MaxVelocity = v8.DefaultSpeed;
        elseif v6 == "number" then
            v8.Motor.DesiredAngle = v5;
            v8.Motor.MaxVelocity = v8.DefaultSpeed;
        elseif v6 == "table" then
            for v9, v10 in next, v5 do
                if type(v10) == "number" then
                    if v7 == v9 then
                        v8.Motor.DesiredAngle = v10;
                    end;
                elseif type(v10) == "table" and v8.Part == v10.Part then
                    if v10.DesiredAngle then
                        v8.Motor.DesiredAngle = v10.DesiredAngle;
                    end;
                    if v10.DesiredSpeed then
                        v8.Motor.MaxVelocity = v10.DesiredSpeed;
                    end;
                end;
            end;
        end;
    end;
end;
v3.PlaySound = function(v11, v12) --[[ Line: 40 ]] --[[ Name: PlaySound ]]
    if type(v12) == "table" then
        v12 = if v12.Sound then v12.Sound else v12[math.random(1, #v12)].Sound;
    end;
    for _, v14 in pairs(v11.Sounds) do
        if v14.Sound == v12 then
            if v14.Pitch then
                v14.Sound.Pitch = math.random(v14.Pitch.Min * 1000, v14.Pitch.Max * 1000) * 0.001;
            end;
            v14.Sound:Play();
        end;
    end;
end;
v3.ConstructWeapon = function(v15) --[[ Line: 59 ]] --[[ Name: ConstructWeapon ]]
    if not v15.ModelRef then
        return;
    else
        if v15.Model then
            v15.Model:Destroy();
        end;
        v15.Model = v15.ModelRef:Clone();
        v15.Model.Name = "Nunchuck_Weapon";
        local l_FakeHandle1_0 = v15.Model:FindFirstChild("FakeHandle1");
        if l_FakeHandle1_0 then
            local l_Motor6D_0 = Instance.new("Motor6D");
            l_Motor6D_0.Part0 = l_FakeHandle1_0;
            l_Motor6D_0.Part1 = v15.Handle;
            l_Motor6D_0.Parent = l_FakeHandle1_0;
        end;
        v15.NunchuckParts = {};
        for _, v19 in next, v15.Model:GetChildren() do
            local l_Motor6D_1 = v19:FindFirstChildOfClass("Motor6D");
            if l_Motor6D_1 then
                table.insert(v15.NunchuckParts, {
                    Part = v19, 
                    Motor = l_Motor6D_1, 
                    DefaultPose = l_Motor6D_1.DesiredAngle, 
                    DefaultSpeed = 0.1
                });
            end;
        end;
        v15.Model:MakeJoints();
        v15.Model.Parent = v15.Tool;
        return;
    end;
end;
v3.OnEquipped = function(v21) --[[ Line: 87 ]] --[[ Name: OnEquipped ]]
    v21:ConstructWeapon();
end;
v3.OnUnequipped = function(v22) --[[ Line: 91 ]] --[[ Name: OnUnequipped ]]
    if v22.Model then
        v22.Model:Destroy();
    end;
    if v22.Gear:IsPlayerAlive() then
        v22.Gear.Humanoid.AutoRotate = true;
    end;
end;
v3.OnActivated = function(v23) --[[ Line: 101 ]] --[[ Name: OnActivated ]]
    -- upvalues: l_Debris_0 (copy)
    local v24 = nil;
    pcall(function() --[[ Line: 103 ]]
        -- upvalues: v24 (ref), v23 (copy)
        v24 = v23.Remotes.ClientControl:InvokeClient(v23.Gear.Player, "MouseData");
    end);
    if not v24 then
        return;
    else
        local l_Position_0 = v24.Position;
        local l_X_0 = CFrame.new(v23.Gear.Character.Head.Position, (Vector3.new(l_Position_0.X, v23.Gear.Character.Head.Position.Y, l_Position_0.Z))):toObjectSpace(v23.Gear.Character.Head.CFrame).lookVector.X;
        local v27 = math.abs(l_X_0) <= 0.45 and Enum.NormalId.Front or l_X_0 > 0 and Enum.NormalId.Left or l_X_0 < 0 and Enum.NormalId.Right;
        local v28 = v27 == Enum.NormalId.Left and v23.Animations.CenterSwing or v27 == Enum.NormalId.Right and v23.Animations.CenterSwing or v23.Animations.CenterSwing;
        local v29 = CFrame.new(v23.Gear.RootPart.Position, (Vector3.new(l_Position_0.X, v23.Gear.RootPart.Position.Y, l_Position_0.Z)));
        local l_BodyGyro_0 = Instance.new("BodyGyro");
        l_BodyGyro_0.Name = "TurnForce";
        l_BodyGyro_0.MaxTorque = Vector3.new(0, 1e999, 0, 0);
        l_BodyGyro_0.CFrame = v29;
        l_Debris_0:AddItem(l_BodyGyro_0, 0.5);
        l_BodyGyro_0.Parent = v23.Gear.RootPart;
        v23.Gear.Humanoid.AutoRotate = false;
        v23.CurrentAnimation = v28;
        v23:SetPose({
            1, 
            1, 
            -1.5, 
            -0.5, 
            0
        });
        delay(0.25, function() --[[ Line: 121 ]]
            -- upvalues: v23 (copy)
            v23:PlaySound({
                v23.Sounds.Swing, 
                v23.Sounds.Woosh
            });
            v23:SetPose(0);
            wait(0.25);
            v23:SetPose();
        end);
        spawn(function() --[[ Line: 127 ]]
            -- upvalues: v23 (copy), v28 (copy)
            pcall(function() --[[ Line: 128 ]]
                -- upvalues: v23 (ref), v28 (ref)
                v23.Remotes.ClientControl:InvokeClient(v23.Gear.Player, "PlayAnimation", v28);
            end);
        end);
        delay(v28.Duration, function() --[[ Line: 130 ]]
            -- upvalues: v23 (copy), l_BodyGyro_0 (copy)
            v23.Gear.Humanoid.AutoRotate = true;
            v23.CurrentAnimation = nil;
            wait(0.6);
            v23:SetPose();
            if l_BodyGyro_0 and l_BodyGyro_0.Parent then
                l_BodyGyro_0:Destroy();
            end;
        end);
        wait(1.5);
        return;
    end;
end;
v2.new = function(v31, v32) --[[ Line: 145 ]] --[[ Name: new ]]
    -- upvalues: v3 (copy), l_Players_0 (copy)
    local v33 = setmetatable({}, v3);
    v33.Gear = v32;
    v33.Tool = v31;
    v33.Remotes = v33.Tool:FindFirstChild("Remotes");
    v33.ModelRef = v33.Tool:FindFirstChild("DisplayModel") and v33.Tool.DisplayModel:Clone();
    if v33.Tool:FindFirstChild("DisplayModel") then
        v33.Tool.DisplayModel:Destroy();
    end;
    v33.Handle = v33.Tool.Handle;
    v33.Animations = {
        CenterSwing = {
            Animation = v33.Tool.Animations.R6:WaitForChild("CenterSwing"), 
            FadeTime = nil, 
            Weight = nil, 
            Speed = 1, 
            Duration = 1
        }, 
        LeftSwing = {
            Animation = v33.Tool.Animations.R6:WaitForChild("LeftSwing"), 
            FadeTime = nil, 
            Weight = nil, 
            Speed = 1, 
            Duration = 1
        }, 
        RightSwing = {
            Animation = v33.Tool.Animations.R6:WaitForChild("RightSwing"), 
            FadeTime = nil, 
            Weight = nil, 
            Speed = 1, 
            Duration = 1
        }
    };
    if v33.Gear.Humanoid and v33.Gear.Humanoid.RigType == Enum.HumanoidRigType.R15 then
        v33.Animations = {
            CenterSwing = {
                Animation = v33.Tool.Animations.R15:WaitForChild("CenterSwing"), 
                FadeTime = nil, 
                Weight = nil, 
                Speed = 1, 
                Duration = 1
            }, 
            LeftSwing = {
                Animation = v33.Tool.Animations.R15:WaitForChild("LeftSwing"), 
                FadeTime = nil, 
                Weight = nil, 
                Speed = 1, 
                Duration = 1
            }, 
            RightSwing = {
                Animation = v33.Tool.Animations.R15:WaitForChild("RightSwing"), 
                FadeTime = nil, 
                Weight = nil, 
                Speed = 1, 
                Duration = 1
            }
        };
    end;
    v33.Sounds = {
        Swing = {
            Sound = v33.Handle:WaitForChild("Swing"), 
            Pitch = {
                Min = 1, 
                Max = 5
            }
        }, 
        Hit = {
            Sound = v33.Handle:WaitForChild("Hit"), 
            Pitch = {
                Min = 2, 
                Max = 7
            }
        }, 
        Woosh = {
            Sound = v33.Handle:WaitForChild("Woosh"), 
            Pitch = {
                Min = 0.75, 
                Max = 1
            }
        }, 
        Smack = {
            Sound = v33.Handle:WaitForChild("Smack")
        }, 
        Spin = {
            Sound = v33.Handle:WaitForChild("Spin")
        }
    };
    v33.Damage = {
        Touch = {
            Min = 0, 
            Max = 0
        }, 
        Hit = {
            Min = 18, 
            Max = 26
        }
    };
    local v34 = false;
    v33.Tool.Handle.Touched:Connect(function(v35) --[[ Line: 182 ]]
        -- upvalues: v34 (ref), l_Players_0 (ref), v33 (copy)
        if not v35 or not v35.Parent or v34 then
            return;
        else
            local l_Parent_0 = v35.Parent;
            local l_l_Players_0_PlayerFromCharacter_0 = l_Players_0:GetPlayerFromCharacter(l_Parent_0);
            if l_l_Players_0_PlayerFromCharacter_0 and (v33.Gear.Service:IsTeamMate(v33.Gear.Player, l_l_Players_0_PlayerFromCharacter_0) or l_l_Players_0_PlayerFromCharacter_0 == v33.Gear.Player) then
                return;
            else
                local v38 = v33.Gear.Character:FindFirstChild("Right Arm") or v33.Gear.Character:FindFirstChild("RightHand");
                if not v38 then
                    return;
                else
                    local l_RightGrip_0 = v38:FindFirstChild("RightGrip");
                    if not l_RightGrip_0 or l_RightGrip_0.Part0 ~= v38 and l_RightGrip_0.Part1 ~= v38 then
                        return;
                    else
                        local l_Humanoid_0 = l_Parent_0:FindFirstChildOfClass("Humanoid");
                        if l_Parent_0 == v33.Gear.Character or not l_Humanoid_0 or l_Humanoid_0.Health <= 0 then
                            return;
                        else
                            local l_Touch_0 = v33.Damage.Touch;
                            if v33.CurrentAnimation then
                                l_Touch_0 = v33.Damage.Hit;
                            end;
                            if not l_Touch_0 then
                                return;
                            else
                                v34 = true;
                                delay(0.05, function() --[[ Line: 204 ]]
                                    -- upvalues: v34 (ref)
                                    v34 = false;
                                end);
                                v33.Gear.Service:UntagHumanoid(l_Humanoid_0);
                                v33.Gear.Service:TagHumanoid(l_Humanoid_0, v33.Gear.Player);
                                local v42 = math.random(l_Touch_0.Min, l_Touch_0.Max);
                                if v42 <= 0 then
                                    return;
                                else
                                    l_Humanoid_0:TakeDamage(v42);
                                    v33:PlaySound({
                                        v33.Sounds.Hit, 
                                        v33.Sounds.Smack
                                    });
                                    return;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end);
    return v33;
end;
return v2;