Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
Scripts = script:WaitForChild("Scripts");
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
        "i can haz cheezburger", 
        "i can haz ur soul", 
        "i can haz", 
        "letz adventures!!!!", 
        "can i haz cheez...", 
        "meowz", 
        "lolz", 
        "can i be ur friendz"
    }, 
    Chasing = {
        "i can sitz on you?", 
        "i can haz cheezburger", 
        "i can haz ur soul", 
        "i can haz", 
        "can i haz cheez...", 
        "lolz", 
        "can i be ur friendz"
    }, 
    Attacking = {
        "i can haz cheezburger", 
        "i can haz ur soul", 
        "i can haz", 
        "cheezburger!!", 
        "lolz"
    }, 
    Hurt = {
        "cheezburger!!", 
        "i cant haz??!", 
        "you eated cheezburger?", 
        "lolz"
    }
};
return {
    GetData = function(v0) --[[ Line: 34 ]]
        local l_Character_0 = v0.Character;
        if not l_Character_0 then
            return;
        else
            local function v7() --[[ Line: 39 ]] --[[ Name: CreateCat ]]
                local v2 = InsertService:LoadAsset(319498905);
                local v3 = v2:GetChildren()[1]:Clone();
                Debris:AddItem(v2, 1);
                for _, v5 in pairs(Scripts:GetChildren()) do
                    if v5:IsA("BaseScript") then
                        local v6 = v5:Clone();
                        v6.Disabled = false;
                        v6.Parent = v3;
                    end;
                end;
                return v3;
            end;
            local v8 = true;
            local function v21() --[[ Line: 53 ]]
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
                    local _ = Color3.new(math.random(), math.random(), math.random());
                    local v15 = math.random(20, 40);
                    l_Idle_0 = l_Idle_0[math.random(1, #l_Idle_0)];
                    local v16 = BasePart:Clone();
                    v16.Transparency = 1;
                    v16.CanCollide = false;
                    local v17 = Create("SurfaceGui")({
                        Name = "Text", 
                        Active = false, 
                        CanvasSize = Vector2.new(v15, v15), 
                        Face = Enum.NormalId.Front, 
                        ToolPunchThroughDistance = 0, 
                        Enabled = true, 
                        Parent = v16; 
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
                                Font = Enum.Font.ArialBold, 
                                FontSize = Enum.FontSize.Size36, 
                                Text = l_Idle_0, 
                                TextColor3 = Color3.new(1, 1, 1), 
                                TextStrokeColor3 = Color3.new(0, 0, 0), 
                                TextStrokeTransparency = 0, 
                                TextScaled = false, 
                                TextWrapped = false, 
                                Active = false
                            })
                        })
                    }):Clone();
                    v17.Face = Enum.NormalId.Back;
                    v17.Parent = v16;
                    local v18 = math.random(1, 3);
                    local v19 = {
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
                        Part1 = v16, 
                        C0 = CFrame.new(v18 < 3 and (string.len(l_Idle_0) * 0.0075 + 1.25 + v19.Side.X) * (v18 == 1 and -1 or 1) or 0 + v19.Top.X, v18 < 3 and v19.Side.Y * (v18 == 1 and -1 or 1) or 0.25 + v19.Top.Y, 0.25), 
                        Parent = v16
                    });
                    Debris:AddItem(v16, math.random(1200, 1700) * 0.001);
                    v16.Parent = l_Head_0;
                    return;
                end;
            end;
            local function v22() --[[ Line: 137 ]]
                -- upvalues: v8 (ref), v21 (copy)
                v8 = true;
                while v8 do
                    v21();
                    wait(math.random(700, 2500) * 0.001);
                end;
            end;
            local function v23() --[[ Line: 144 ]]
                -- upvalues: v8 (ref)
                v8 = false;
            end;
            return {
                CreateCat = v7, 
                StartText = v22, 
                EndText = v23, 
                CreateText = v21, 
                ObscureScreen = function(_) --[[ Line: 147 ]]

                end
            };
        end;
    end
};