Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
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
Text = {
    Idle = {
        "wow", 
        "amaze", 
        "much wow", 
        "confuse", 
        "wat do", 
        "omg", 
        "omg squirl", 
        "more doge", 
        "very fame", 
        "hi", 
        "hello", 
        "very secure", 
        "security", 
        "so guard", 
        "how get robux?", 
        "such script", 
        "much play", 
        "such strut", 
        "very shiba", 
        "so tire"
    }, 
    Chasing = {
        "excite", 
        "gotta go fast", 
        "vroom", 
        "99 wows/ph", 
        "airodynamic", 
        "blur", 
        "2fast4u", 
        "almost crash server", 
        "overload", 
        "such speed", 
        "very fast", 
        "*bark*"
    }, 
    Attacking = {
        "dye", 
        "damage=999999", 
        "*bark*", 
        "very srs", 
        "much skill", 
        "no scope 365", 
        "danger", 
        "stranger danger", 
        "much scare", 
        "so pro", 
        "ko confirmed", 
        "bite", 
        "so tough", 
        "dogeified"
    }, 
    Hurt = {
        "pls no", 
        "sos send help", 
        "is kill", 
        "health=0", 
        "animal abuse", 
        "much concern", 
        "danger", 
        "calling police", 
        "not fun", 
        "pls no kill", 
        "very scare", 
        "such death", 
        "omg scary light", 
        "omg"
    }
};
return {
    GetData = function(v0) --[[ Line: 31 ]]
        local l_Character_0 = v0.Character;
        if not l_Character_0 then
            return;
        else
            local v2 = true;
            local function v15() --[[ Line: 37 ]]
                -- upvalues: l_Character_0 (copy)
                local l_Head_0 = l_Character_0:FindFirstChild("Head");
                local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
                if not l_Head_0 or not l_Humanoid_0 then
                    return;
                else
                    local l_Idle_0 = Text.Idle;
                    local l_l_Humanoid_0_State_0 = l_Humanoid_0:GetState();
                    local l_Target_0 = l_Character_0:FindFirstChild("Target");
                    if l_Target_0 and l_Target_0.Value and l_Target_0.Value.Parent then
                        if l_l_Humanoid_0_State_0 == Enum.HumanoidStateType.Running then
                            l_Idle_0 = Text.Chasing;
                        elseif l_l_Humanoid_0_State_0 == Enum.HumanoidStateType.RunningNoPhysics then
                            l_Idle_0 = Text.Attacking;
                        end;
                    end;
                    local v8 = Color3.new(math.random(), math.random(), math.random());
                    local v9 = math.random(20, 30);
                    l_Idle_0 = l_Idle_0[math.random(1, #l_Idle_0)];
                    local v10 = BasePart:Clone();
                    v10.Transparency = 1;
                    v10.CanCollide = false;
                    local v11 = Create("SurfaceGui")({
                        Name = "Text", 
                        Active = false, 
                        CanvasSize = Vector2.new(v9, v9), 
                        Face = Enum.NormalId.Front, 
                        ToolPunchThroughDistance = 0, 
                        Enabled = true, 
                        Parent = v10; 
                        Create("Frame")({
                            Name = "Frame", 
                            BackgroundTransparency = 1, 
                            BorderSizePixel = 0, 
                            Position = UDim2.new(0, 0, 0, 0), 
                            Size = UDim2.new(1, 0, 1, 0), 
                            ZIndex = 1, 
                            Active = false; 
                            Create("TextLabel")({
                                Name = "Label", 
                                BackgroundTransparency = 1, 
                                BorderSizePixel = 0, 
                                Position = UDim2.new(0, 0, 0, 0), 
                                Size = UDim2.new(1, 0, 1, 0), 
                                ZIndex = 2, 
                                Font = Enum.Font.Legacy, 
                                FontSize = Enum.FontSize.Size36, 
                                Text = l_Idle_0, 
                                TextColor3 = v8, 
                                TextStrokeColor3 = v8, 
                                TextStrokeTransparency = 0.75, 
                                TextScaled = false, 
                                TextWrapped = false, 
                                Active = false
                            })
                        })
                    }):Clone();
                    v11.Face = Enum.NormalId.Back;
                    v11.Parent = v10;
                    local v12 = math.random(1, 3);
                    local v13 = {
                        Side = {
                            X = math.random(-200, 300) * 0.001, 
                            Y = math.random(-500, 500) * 0.001
                        }, 
                        Top = {
                            X = math.random(-1000, 1000) * 0.001, 
                            Y = math.random(0, 500) * 0.001
                        }
                    };
                    local _ = Create("Weld")({
                        Part0 = l_Head_0, 
                        Part1 = v10, 
                        C0 = CFrame.new(v12 < 3 and (string.len(l_Idle_0) * 0.0075 + 1.25 + v13.Side.X) * (v12 == 1 and -1 or 1) or 0 + v13.Top.X, v12 < 3 and v13.Side.Y * (v12 == 1 and -1 or 1) or 0.25 + v13.Top.Y, 0.25), 
                        Parent = v10
                    });
                    Debris:AddItem(v10, 0.3);
                    v10.Parent = l_Head_0;
                    return;
                end;
            end;
            local function v16() --[[ Line: 121 ]]
                -- upvalues: v2 (ref), v15 (copy)
                v2 = true;
                while v2 do
                    v15();
                    wait(Rate * 9);
                end;
            end;
            local function v17() --[[ Line: 128 ]]
                -- upvalues: v2 (ref)
                v2 = false;
            end;
            return {
                StartText = v16, 
                EndText = v17, 
                CreateText = v15, 
                ObscureScreen = function(_) --[[ Line: 131 ]]

                end
            };
        end;
    end
};