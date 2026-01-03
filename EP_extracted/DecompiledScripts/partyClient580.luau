if game.PlaceId == workspace:WaitForChild("WorkspaceVals"):WaitForChild("placeparty").Value or workspace.WorkspaceVals.isparty.Value then
    uis = game:GetService("UserInputService");
    contentProvider = game:GetService("ContentProvider");
    ts = game:GetService("TweenService");
    debris = game:GetService("Debris");
    players = game:GetService("Players");
    rs = game:GetService("RunService");
    PhysService = game:GetService("PhysicsService");
    replicatedFirst = game:GetService("ReplicatedFirst");
    storage = game:GetService("ReplicatedStorage");
    PhysService = game:GetService("PhysicsService");
    startergui = game:GetService("StarterGui");
    guiService = game:GetService("GuiService");
    teles = game:GetService("TeleportService");
    tcs = game:GetService("TextChatService");
    gamepadService = game:GetService("GamepadService");
    rStep = rs.RenderStepped;
    step = rs.Heartbeat;
    startLighting = game:GetService("ReplicatedFirst"):WaitForChild("partyLighting");
    player = players.LocalPlayer;
    mouse = player:GetMouse();
    camera = workspace.CurrentCamera;
    easing = require(storage.Easing);
    InputImageLibrary = require(storage.ControllerImages);
    util = require(storage.partystuff.Util);
    categories = require(storage:WaitForChild("MinigameCategories"));
    formations = require(script:WaitForChild("formations"));
    ismobile = uis.GyroscopeEnabled or uis.AccelerometerEnabled or uis.TouchEnabled and not uis.KeyboardEnabled;
    isXboxPlayer = guiService:IsTenFootInterface();
    raycastParams = RaycastParams.new();
    raycastParams.FilterType = Enum.RaycastFilterType.Whitelist;
    raycastParams.IgnoreWater = true;
    v2n = Vector2.new;
    v3n = Vector3.new;
    cfn = CFrame.new;
    cfa = CFrame.Angles;
    min = math.min;
    max = math.max;
    rad = math.rad;
    random = math.random;
    ceil = math.ceil;
    floor = math.floor;
    clamp = math.clamp;
    deg = math.deg;
    atan2 = math.atan2;
    acos = math.acos;
    if not workspace.WorkspaceVals.isparty.Value then
        workspace.WorkspaceVals.isparty:GetPropertyChangedSignal("Value"):Wait();
    end;
    if isXboxPlayer then
        uis.MouseIconEnabled = false;
    end;
    partystuff = storage:WaitForChild("partystuff");
    assets = partystuff:WaitForChild("assets");
    numbers = assets:WaitForChild("numbers");
    uGui = partystuff:WaitForChild("Fader");
    task.spawn(function() --[[ Line: 66 ]]
        numIds = {
            numbers:WaitForChild("Images/one").Texture, 
            numbers:WaitForChild("Images/two").Texture, 
            numbers:WaitForChild("Images/three").Texture, 
            numbers:WaitForChild("Images/four").Texture, 
            numbers:WaitForChild("Images/five").Texture, 
            numbers:WaitForChild("Images/six").Texture, 
            numbers:WaitForChild("Images/seven").Texture, 
            numbers:WaitForChild("Images/eight").Texture, 
            numbers:WaitForChild("Images/nine").Texture, 
            numbers:WaitForChild("Images/ten").Texture, 
            numbers:WaitForChild("Images/eleven").Texture, 
            numbers:WaitForChild("Images/twelve").Texture, 
            numbers:WaitForChild("Images/thirteen").Texture, 
            numbers:WaitForChild("Images/fourteen").Texture, 
            numbers:WaitForChild("Images/fifteen").Texture, 
            numbers:WaitForChild("Images/sixteen").Texture, 
            numbers:WaitForChild("Images/seventeen").Texture, 
            numbers:WaitForChild("Images/eighteen").Texture, 
            numbers:WaitForChild("Images/nineteen").Texture, 
            numbers:WaitForChild("Images/twenty").Texture, 
            numbers:WaitForChild("Images/twentyone").Texture, 
            numbers:WaitForChild("Images/twentytwo").Texture, 
            numbers:WaitForChild("Images/twentythree").Texture, 
            numbers:WaitForChild("Images/twentyfour").Texture, 
            numbers:WaitForChild("Images/twentyfive").Texture, 
            numbers:WaitForChild("Images/twentysix").Texture, 
            numbers:WaitForChild("Images/twentyseven").Texture, 
            numbers:WaitForChild("Images/twentyeight").Texture, 
            numbers:WaitForChild("Images/twentynine").Texture, 
            numbers:WaitForChild("Images/thirty").Texture, 
            numbers:WaitForChild("Images/thirtyone").Texture, 
            numbers:WaitForChild("Images/thirtytwo").Texture, 
            numbers:WaitForChild("Images/thirtythree").Texture, 
            numbers:WaitForChild("Images/thirtyfour").Texture, 
            numbers:WaitForChild("Images/thirtyfive").Texture, 
            numbers:WaitForChild("Images/thirtysix").Texture, 
            numbers:WaitForChild("Images/thirtyseven").Texture, 
            numbers:WaitForChild("Images/thirtyeight").Texture, 
            numbers:WaitForChild("Images/thirtynine").Texture, 
            numbers:WaitForChild("Images/forty").Texture
        };
    end);
    itemCardPositions = {
        {
            0.5
        }, 
        {
            0.385, 
            0.615
        }, 
        {
            0.27, 
            0.5, 
            0.73
        }, 
        {
            0.155, 
            0.385, 
            0.615, 
            0.845
        }, 
        {
            0.03999999999999998, 
            0.27, 
            0.5, 
            0.73, 
            0.96
        }, 
        {
            -0.07500000000000001, 
            0.155, 
            0.385, 
            0.615, 
            0.845, 
            1.075
        }, 
        {
            -0.19000000000000006, 
            0.03999999999999998, 
            0.27, 
            0.5, 
            0.73, 
            0.96, 
            1.19
        }
    };
    inround = player:WaitForChild("inround");
    roundon = workspace.WorkspaceVals.roundon;
    someoneout = workspace:WaitForChild("WorkspaceVals"):WaitForChild("someoneout");
    config = workspace:WaitForChild("PartyConfig");
    focused = config:WaitForChild("focused");
    camerascriptable = config:WaitForChild("camerascriptable");
    turn = config:WaitForChild("turn");
    activatedtile = config:WaitForChild("activatedtile");
    coms = config:WaitForChild("Communicator");
    partymap = nil;
    oShop = nil;
    cau = nil;
    starting = nil;
    startingRoom = nil;
    startPlatform = nil;
    gameSign = nil;
    cau_cf = nil;
    cAYO = 0;
    cAO = 0;
    cDO = 0;
    cDOTarget = 0;
    inrounds = {};
    lastSelectedGui = nil;
    pcGuides = {};
    gpGuides = {};
    coroutine.wrap(function() --[[ Line: 184 ]]
        local v0 = nil;
        local v1 = nil;
        while not v0 do
            local l_status_0, l_result_0 = pcall(function() --[[ Line: 187 ]]
                game.StarterGui:SetCore("ResetButtonCallback", false);
            end);
            v0 = l_status_0;
            v1 = l_result_0;
            if not v0 then
                task.wait(0.016666666666666666);
            else
                break;
            end;
        end;
    end)();
    outSine = easing.outSine;
    tweenAnim = function(v4, v5, v6) --[[ Line: 198 ]] --[[ Name: tweenAnim ]]
        v6 = max(0.001, v6);
        local l_WeightCurrent_0 = v4.WeightCurrent;
        local v8 = v6 - l_WeightCurrent_0;
        local v9 = 0;
        local v10 = 0;
        while v10 < 1 do
            v10 = min(1, v10 + v9 / v5);
            v4:AdjustWeight(l_WeightCurrent_0 + v8 * outSine(v10, 0, 1, 1));
            v9 = rStep:Wait();
        end;
    end;
    findWeldInHead = function(v11, v12) --[[ Line: 211 ]] --[[ Name: findWeldInHead ]]
        local v13 = nil;
        for _, v15 in next, v11:GetChildren() do
            if v15:IsA("Weld") and (v15.Part0 == v12 or v15.Part1 == v12) then
                return v15;
            end;
        end;
        return v13;
    end;
    r15sCache = {};
    scaleR15 = function(v16, v17) --[[ Line: 223 ]] --[[ Name: scaleR15 ]]
        if not r15sCache[v16] then
            r15sCache[v16] = {};
            v16.Humanoid.AutomaticScalingEnabled = false;
            local v18 = {
                v16.LowerTorso.Root, 
                v16.UpperTorso.Waist, 
                v16.Head.Neck, 
                v16.LeftFoot.LeftAnkle, 
                v16.LeftLowerLeg.LeftKnee, 
                v16.LeftUpperLeg.LeftHip, 
                v16.RightFoot.RightAnkle, 
                v16.RightLowerLeg.RightKnee, 
                v16.RightUpperLeg.RightHip, 
                v16.LeftHand.LeftWrist, 
                v16.LeftLowerArm.LeftElbow, 
                v16.LeftUpperArm.LeftShoulder, 
                v16.RightHand.RightWrist, 
                v16.RightLowerArm.RightElbow, 
                v16.RightUpperArm.RightShoulder
            };
            for _, v20 in next, v18 do
                local v21 = {};
                local l_Part1_0 = v20.Part1;
                local l_OriginalSize2_0 = l_Part1_0:FindFirstChild("OriginalSize2");
                if not l_OriginalSize2_0 then
                    l_OriginalSize2_0 = Instance.new("Vector3Value");
                    l_OriginalSize2_0.Name = "OriginalSize2";
                    l_OriginalSize2_0.Value = l_Part1_0.Size;
                    l_OriginalSize2_0.Parent = l_Part1_0;
                end;
                v21[1] = {
                    l_Part1_0, 
                    l_OriginalSize2_0
                };
                v21[2] = {
                    v20, 
                    v20.C0, 
                    v20.C1
                };
                r15sCache[v16][#r15sCache[v16] + 1] = v21;
            end;
            for _, v25 in next, v16:GetChildren() do
                if (v25:IsA("Accessory") or v25:IsA("Hat")) and v25:FindFirstChild("Handle") then
                    local v26 = {};
                    local l_OriginalSize2_1 = v25.Handle:FindFirstChild("OriginalSize2");
                    if not l_OriginalSize2_1 then
                        l_OriginalSize2_1 = Instance.new("Vector3Value");
                        l_OriginalSize2_1.Name = "OriginalSize2";
                        l_OriginalSize2_1.Value = v25.Handle.Size;
                        l_OriginalSize2_1.Parent = v25.Handle;
                    end;
                    v26[1] = {
                        v25.Handle, 
                        l_OriginalSize2_1
                    };
                    local v28 = v25.Handle:FindFirstChildOfClass("Weld") or findWeldInHead(v16.Head, v25.Handle);
                    if v28 then
                        v26[2] = {
                            v28, 
                            v28.C0, 
                            v28.C1
                        };
                    end;
                    local l_SpecialMesh_0 = v25.Handle:FindFirstChildOfClass("SpecialMesh");
                    if l_SpecialMesh_0 then
                        local l_OriginalSize2_2 = l_SpecialMesh_0:FindFirstChild("OriginalSize2");
                        if not l_OriginalSize2_2 then
                            l_OriginalSize2_2 = Instance.new("Vector3Value");
                            l_OriginalSize2_2.Name = "OriginalSize2";
                            l_OriginalSize2_2.Value = l_SpecialMesh_0.Scale;
                            l_OriginalSize2_2.Parent = l_SpecialMesh_0;
                        end;
                        v26[3] = {
                            l_SpecialMesh_0, 
                            l_OriginalSize2_2
                        };
                    end;
                    r15sCache[v16][#r15sCache[v16] + 1] = v26;
                end;
            end;
        end;
        for _, v32 in next, r15sCache[v16] do
            if v32[3] then
                v32[1][1].Size = v32[1][2].Value * v17;
                local v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44 = v32[2][2]:components();
                v33 = v33 * v17.X;
                v34 = v34 * v17.Y;
                v35 = v35 * v17.Z;
                v32[2][1].C0 = cfn(v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44);
                local v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56 = v32[2][3]:components();
                v45 = v45 * v17.X;
                v46 = v46 * v17.Y;
                v47 = v47 * v17.Z;
                v32[2][1].C1 = cfn(v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56);
                v32[3][1].Scale = v32[3][2].Value * v17;
            else
                v32[1][1].Size = v32[1][2].Value * v17;
                local v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68 = v32[2][2]:components();
                v57 = v57 * v17.X;
                v58 = v58 * v17.Y;
                v59 = v59 * v17.Z;
                v32[2][1].C0 = cfn(v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68);
                local v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80 = v32[2][3]:components();
                v69 = v69 * v17.X;
                v70 = v70 * v17.Y;
                v71 = v71 * v17.Z;
                v32[2][1].C1 = cfn(v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80);
            end;
        end;
    end;
    r6sCache = {};
    scaleR6 = function(v81, v82) --[[ Line: 322 ]] --[[ Name: scaleR6 ]]
        if not r6sCache[v81] then
            r6sCache[v81] = {};
            local v83 = {
                v81.HumanoidRootPart.RootJoint, 
                v81.Torso.Neck, 
                v81.Torso["Left Shoulder"], 
                v81.Torso["Right Shoulder"], 
                v81.Torso["Left Hip"], 
                v81.Torso["Right Hip"]
            };
            for _, v85 in next, v83 do
                local v86 = {};
                local l_Part1_1 = v85.Part1;
                local l_OriginalSize_0 = l_Part1_1:FindFirstChild("OriginalSize");
                if not l_OriginalSize_0 then
                    l_OriginalSize_0 = Instance.new("Vector3Value");
                    l_OriginalSize_0.Name = "OriginalSize";
                    l_OriginalSize_0.Value = l_Part1_1.Size;
                    l_OriginalSize_0.Parent = l_Part1_1;
                end;
                v86[1] = {
                    l_Part1_1, 
                    l_OriginalSize_0
                };
                v86[2] = {
                    v85, 
                    v85.C0, 
                    v85.C1
                };
                r6sCache[v81][#r6sCache[v81] + 1] = v86;
            end;
            for _, v90 in next, v81:GetChildren() do
                if (v90:IsA("Accessory") or v90:IsA("Hat")) and v90:FindFirstChild("Handle") then
                    local v91 = {};
                    local l_OriginalSize_1 = v90.Handle:FindFirstChild("OriginalSize");
                    if not l_OriginalSize_1 then
                        l_OriginalSize_1 = Instance.new("Vector3Value");
                        l_OriginalSize_1.Name = "OriginalSize";
                        l_OriginalSize_1.Value = v90.Handle.Size;
                        l_OriginalSize_1.Parent = v90.Handle;
                    end;
                    v91[1] = {
                        v90.Handle, 
                        l_OriginalSize_1
                    };
                    local v93 = v90.Handle:FindFirstChildOfClass("Weld") or findWeldInHead(v81.Head, v90.Handle);
                    if v93 then
                        v91[2] = {
                            v93, 
                            v93.C0, 
                            v93.C1
                        };
                    end;
                    local l_SpecialMesh_1 = v90.Handle:FindFirstChildOfClass("SpecialMesh");
                    if l_SpecialMesh_1 then
                        local l_OriginalSize_2 = l_SpecialMesh_1:FindFirstChild("OriginalSize");
                        if not l_OriginalSize_2 then
                            l_OriginalSize_2 = Instance.new("Vector3Value");
                            l_OriginalSize_2.Name = "OriginalSize";
                            l_OriginalSize_2.Value = l_SpecialMesh_1.Scale;
                            l_OriginalSize_2.Parent = l_SpecialMesh_1;
                        end;
                        v91[3] = {
                            l_SpecialMesh_1, 
                            l_OriginalSize_2
                        };
                    end;
                    r6sCache[v81][#r6sCache[v81] + 1] = v91;
                end;
            end;
        end;
        for _, v97 in next, r6sCache[v81] do
            if v97[3] then
                v97[1][1].Size = v97[1][2].Value * v82;
                local v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109 = v97[2][2]:components();
                v98 = v98 * v82.X;
                v99 = v99 * v82.Y;
                v100 = v100 * v82.Z;
                v97[2][1].C0 = cfn(v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109);
                local v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121 = v97[2][3]:components();
                v110 = v110 * v82.X;
                v111 = v111 * v82.Y;
                v112 = v112 * v82.Z;
                v97[2][1].C1 = cfn(v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121);
                v97[3][1].Scale = v97[3][2].Value * v82;
            else
                v97[1][1].Size = v97[1][2].Value * v82;
                local v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133 = v97[2][2]:components();
                v122 = v122 * v82.X;
                v123 = v123 * v82.Y;
                v124 = v124 * v82.Z;
                v97[2][1].C0 = cfn(v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133);
                local v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145 = v97[2][3]:components();
                v134 = v134 * v82.X;
                v135 = v135 * v82.Y;
                v136 = v136 * v82.Z;
                v97[2][1].C1 = cfn(v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145);
            end;
        end;
    end;
    HighlightToggleButton = function(v146, v147) --[[ Line: 409 ]] --[[ Name: HighlightToggleButton ]]
        ts:Create(v146, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v147
        }):Play();
    end;
    SetupFrameHover = function(v148, v149, v150, v151) --[[ Line: 412 ]] --[[ Name: SetupFrameHover ]]
        v151 = v151 or v148.button;
        local v152 = Color3.new(v149.r * 0.75, v149.g * 0.75, v149.b * 0.75);
        local v153 = v150 and Color3.new(v150.r * 0.75, v150.g * 0.75, v150.b * 0.75) or nil;
        v151.MouseEnter:Connect(function() --[[ Line: 416 ]]
            -- upvalues: v153 (copy), v151 (ref), v148 (copy), v152 (copy)
            if v153 then
                HighlightToggleButton(v151, v153);
            end;
            HighlightToggleButton(v148, v152);
        end);
        v151.InputBegan:connect(function(v154) --[[ Line: 420 ]]
            -- upvalues: v153 (copy), v151 (ref), v148 (copy), v152 (copy)
            if v154.UserInputType == Enum.UserInputType.Touch and v154.UserInputState == Enum.UserInputState.Begin then
                if v153 then
                    HighlightToggleButton(v151, v153);
                end;
                HighlightToggleButton(v148, v152);
            end;
        end);
        v151.MouseLeave:Connect(function() --[[ Line: 426 ]]
            -- upvalues: v150 (copy), v151 (ref), v148 (copy), v149 (copy)
            if v150 then
                HighlightToggleButton(v151, v150);
            end;
            HighlightToggleButton(v148, v149);
        end);
        v151.InputEnded:connect(function(v155) --[[ Line: 430 ]]
            -- upvalues: v150 (copy), v151 (ref), v148 (copy), v149 (copy)
            if v155.UserInputType == Enum.UserInputType.MouseButton1 or v155.UserInputType == Enum.UserInputType.Touch then
                if v150 then
                    HighlightToggleButton(v151, v150);
                end;
                HighlightToggleButton(v148, v149);
            end;
        end);
    end;
    cameraTween = nil;
    lastTarget = nil;
    cOffset = Vector3.new(0, 32, 28, 0);
    camOffset = Vector3.new(0, 3, 0, 0);
    lOffset = cfn(0, -2, 0);
    afs = {};
    yOffsetTarget = cfn();
    RunCam = function(v156) --[[ Line: 445 ]] --[[ Name: RunCam ]]
        if not partymap then
            partymap = workspace:FindFirstChild("PartyMap");
            if not partymap then
                print("DEBUG: PartyMap not yet in workspace");
                return;
            else
                oShop = partymap:WaitForChild("Shop"):WaitForChild("shopSpace").Value;
                startSpace = partymap:WaitForChild("Spaces"):WaitForChild("startSect"):WaitForChild("1");
                cau = partymap:WaitForChild("campart");
                cau_cf = cau.CFrame;
            end;
        end;
        if cameraTween then
            cameraTween:Cancel();
            cameraTween = nil;
        end;
        if v156 and v156 == workspace.campart then
            if inround.Value or config.turnstate.Value == "ceremony" then
                rs:UnbindFromRenderStep("GameCam");
                print("DEBUG: Game sign is target while inround or ceremony, disconnected camC");
                return;
            else
                if config.running.Value then
                    game.Lighting.Ambient = Color3.fromRGB(153, 153, 153);
                    game.Lighting.Brightness = 1.981;
                    game.Lighting.ColorShift_Bottom = Color3.new(0, 0, 0);
                    game.Lighting.ColorShift_Top = Color3.new(0, 0, 0);
                    game.Lighting.GlobalShadows = true;
                    game.Lighting.OutdoorAmbient = Color3.fromRGB(153, 153, 153);
                    game.Lighting.GeographicLatitude = 0;
                    game.Lighting.TimeOfDay = "14:00:00";
                    game.Lighting.FogColor = Color3.fromRGB(191, 191, 191);
                    game.lighting.FogEnd = 100000;
                    game.Lighting.FogStart = 0;
                    game.Lighting.EnvironmentDiffuseScale = 0;
                    game.Lighting.EnvironmentSpecularScale = 0;
                    for _, v158 in pairs(game.Lighting:GetChildren()) do
                        if string.sub(v158.Name, 1, 3) ~= "reg" then
                            v158:Destroy();
                        end;
                    end;
                    workspace.Terrain.WaterTransparency = 0.3;
                end;
                if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then
                    uis.MouseIconEnabled = false;
                end;
                lastTarget = v156;
                rs:UnbindFromRenderStep("GameCam");
                local l_Fader_0 = player.PlayerGui:FindFirstChild("Fader");
                if l_Fader_0 then
                    ts:Create(l_Fader_0.Frame, TweenInfo.new(0.3), {
                        BackgroundTransparency = 1
                    }):Play();
                    task.wait(0.3);
                    l_Fader_0:Destroy();
                end;
                camera.CameraType = Enum.CameraType.Scriptable;
                camera.FieldOfView = 40;
                camera.CFrame = v156.CFrame;
                camera.Focus = v156.CFrame * cfn(0, 0, -1);
                rs:BindToRenderStep("GameCam", Enum.RenderPriority.Camera.Value, function() --[[ Line: 507 ]]
                    -- upvalues: v156 (copy)
                    if config.focused.Value or not oneInround() then
                        camera.CameraType = Enum.CameraType.Scriptable;
                        camera.FieldOfView = 40;
                        camera.CFrame = v156.CFrame;
                        camera.Focus = v156.CFrame * cfn(0, 0, -1);
                    end;
                end);
                return;
            end;
        elseif v156 and v156 == oShop then
            if inround.Value or config.turnstate.Value == "ceremony" then
                rs:UnbindFromRenderStep("GameCam");
                print("DEBUG: Shop space is target while inround or ceremony, disconnected camC");
                return;
            else
                if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then
                    uis.MouseIconEnabled = false;
                end;
                lastTarget = v156;
                rs:UnbindFromRenderStep("GameCam");
                local l_Fader_1 = player.PlayerGui:FindFirstChild("Fader");
                if l_Fader_1 then
                    ts:Create(l_Fader_1.Frame, TweenInfo.new(0.45), {
                        BackgroundTransparency = 1
                    }):Play();
                    task.wait(0.45);
                    l_Fader_1:Destroy();
                end;
                player.partystuff.spacelookingat.Value = oShop;
                config.camerascriptable.Value = true;
                cau.CFrame = cfa(0, rad(cAYO), 0) * cau_cf * cfa(rad(cAO), 0, 0);
                camera.CameraType = Enum.CameraType.Scriptable;
                camera.FieldOfView = 70;
                camera.CFrame = partymap.Shop.campart.CFrame;
                cameraTween = ts:Create(camera, TweenInfo.new(10, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = camera.CFrame * cfn(0, 0, 5)
                });
                cameraTween:Play();
                return;
            end;
        elseif v156 and v156.Name == "Collectable" and v156 ~= lastTarget then
            if inround.Value or config.turnstate.Value == "ceremony" then
                rs:UnbindFromRenderStep("GameCam");
                print("DEBUG:", v156, " is target while inround or ceremony, disconnected camC");
                return;
            else
                if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then
                    uis.MouseIconEnabled = false;
                end;
                lastTarget = v156;
                afs[v156.ref.Value] = 0;
                if not tweeningObject then
                    tweeningObject = true;
                    coroutine.wrap(function(v161) --[[ Line: 559 ]]
                        local v162 = v161.PrimaryPart.CFrame:ToObjectSpace(v161.Object.PrimaryPart.CFrame);
                        local v163 = v161.Object.PrimaryPart:FindFirstChild("TrueCentre") and v161.Object.PrimaryPart.TrueCentre.CFrame:Inverse() or cfn();
                        local v164 = cfa(0, 0, 0);
                        local v165 = 0;
                        local v166 = cfn();
                        local _ = 0.025;
                        local v168 = 1;
                        while tweeningObject do
                            v166 = v166:lerp(yOffsetTarget, 0.025);
                            v165 = v165 + v168 * 0.01;
                            local v169 = clamp(v165 % 2, 0, 2);
                            local v170 = v169 > 1 and 1 - (v169 - 1) or v169;
                            v169 = inOutSine(v170, 0, 1, 1);
                            v164 = v164 * cfa(0, v168 * 0.015, 0);
                            v170 = (v161.PrimaryPart.CFrame * lOffset * v164):Lerp(v161.PrimaryPart.CFrame * v166 * v162 * cfn(0, v169 * 1.5, 0) * v164 * v163, af);
                            v161.Object:SetPrimaryPartCFrame(v170);
                            v168 = step:Wait() / 0.025;
                        end;
                    end);
                end;
                rs:UnbindFromRenderStep("GameCam");
                local l_Fader_2 = player.PlayerGui:FindFirstChild("Fader");
                if l_Fader_2 then
                    ts:Create(l_Fader_2.Frame, TweenInfo.new(0.9), {
                        BackgroundTransparency = 1
                    }):Play();
                    task.delay(0.9, function() --[[ Line: 584 ]]
                        -- upvalues: l_Fader_2 (copy)
                        l_Fader_2:Destroy();
                    end);
                end;
                player.partystuff.spacelookingat.Value = v156.ref.Value;
                cau.CFrame = cfa(0, rad(cAYO), 0) * cau_cf * cfa(rad(cAO), 0, 0);
                camera.CameraType = Enum.CameraType.Scriptable;
                camera.FieldOfView = 70;
                camera.CFrame = cfn(v156.PrimaryPart.Position + camOffset + cau.CFrame.lookVector * 32.5, v156.PrimaryPart.Position + camOffset);
                cameraTween = ts:Create(camera, TweenInfo.new(10, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = cfn(v156.PrimaryPart.Position + camOffset + cau.CFrame.lookVector * 62.5, v156.PrimaryPart.Position + camOffset)
                });
                cameraTween:Play();
                v156.Overlay.Transparency = 1;
                v156.Overlay.Beam.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1, 0), 
                    NumberSequenceKeypoint.new(1, 1, 0)
                });
                v156.Part.ParticleEmitter.Rate = 0;
                local l_Children_0 = v156.Object:GetChildren();
                for _, v174 in next, l_Children_0 do
                    v174.Transparency = 1;
                end;
                local v175 = 0;
                local _ = 0.025;
                local v177 = 1;
                while v175 < 2 and lastTarget == v156 do
                    v175 = min(2, v175 + v177 * 0.00625);
                    local v178 = min(1, v175);
                    v156.Overlay.Transparency = 1 - v178;
                    v156.Overlay.Beam2A.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.333 + (1 - v178) * 0.667, 0), 
                        NumberSequenceKeypoint.new(1, 0.333 + (1 - v178) * 0.667, 0)
                    });
                    v156.Overlay.Beam2B.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.333 + (1 - v178) * 0.667, 0), 
                        NumberSequenceKeypoint.new(1, 0.333 + (1 - v178) * 0.667, 0)
                    });
                    v156.Overlay.Beam2C.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.333 + (1 - v178) * 0.667, 0), 
                        NumberSequenceKeypoint.new(1, 0.333 + (1 - v178) * 0.667, 0)
                    });
                    v156.Overlay.Beam2D.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.333 + (1 - v178) * 0.667, 0), 
                        NumberSequenceKeypoint.new(1, 0.333 + (1 - v178) * 0.667, 0)
                    });
                    local v179 = clamp(v175 * 1.75 - 0.6, 0, 1);
                    v156.Part.ParticleEmitter.Rate = 20 * v179;
                    for _, v181 in next, l_Children_0 do
                        v181.Transparency = v181.originalTransparency.Value;
                    end;
                    afs[v156.ref.Value] = inOutSine(v179, 0, 1, 1);
                    v177 = step:Wait() / 0.025;
                end;
                v156.Overlay.Transparency = 0;
                v156.Overlay.Beam2A.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.333, 0), 
                    NumberSequenceKeypoint.new(1, 0.333, 0)
                });
                v156.Overlay.Beam2B.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.333, 0), 
                    NumberSequenceKeypoint.new(1, 0.333, 0)
                });
                v156.Overlay.Beam2C.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.333, 0), 
                    NumberSequenceKeypoint.new(1, 0.333, 0)
                });
                v156.Overlay.Beam2D.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.333, 0), 
                    NumberSequenceKeypoint.new(1, 0.333, 0)
                });
                v156.Part.ParticleEmitter.Rate = 20;
                afs[v156.ref.Value] = 1;
                v156.Object.PrimaryPart.Attachment.Aura.Enabled = true;
                return;
            end;
        elseif v156 and v156 ~= lastTarget then
            if not v156 or inround.Value or config.turnstate.Value == "ceremony" then
                rs:UnbindFromRenderStep("GameCam");
                print("DEBUG:", v156, "turn is nil, disconnected camC");
                return;
            else
                local v182 = dolls[v156];
                if not v182 or not v182.Parent then
                    print("DEBUG:", v156, "Character or Character parent is nil, RunCam return");
                    return;
                else
                    if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then
                        uis.MouseIconEnabled = false;
                    end;
                    lastTarget = v156;
                    rs:UnbindFromRenderStep("GameCam");
                    local l_Humanoid_0 = v182:WaitForChild("Humanoid");
                    cau.CFrame = cfa(0, rad(cAYO), 0) * cau_cf * cfa(rad(cAO), 0, 0);
                    camera.CameraType = Enum.CameraType.Scriptable;
                    camera.FieldOfView = 70;
                    camera.CFrame = cfn(l_Humanoid_0.Torso.Position + l_Humanoid_0.CameraOffset + cau.CFrame.lookVector * (37.5 + cDO), l_Humanoid_0.Torso.Position + l_Humanoid_0.CameraOffset);
                    local v184 = tick();
                    local v185 = 1;
                    local _ = 0.025;
                    rs:BindToRenderStep("GameCam", Enum.RenderPriority.Camera.Value, function() --[[ Line: 660 ]]
                        -- upvalues: v185 (ref), l_Humanoid_0 (copy), v184 (ref)
                        cau.CFrame = cau.CFrame:lerp(cfa(0, rad(cAYO), 0) * cau_cf * cfa(rad(cAO), 0, 0), v185 * 0.05);
                        cDO = cDO + (cDOTarget - cDO) * (v185 * 0.05);
                        if not camerascriptable.Value and l_Humanoid_0.Torso then
                            camera.CFrame = cfn(l_Humanoid_0.Torso.Position + l_Humanoid_0.CameraOffset + cau.CFrame.lookVector * (37.5 + cDO), l_Humanoid_0.Torso.Position + l_Humanoid_0.CameraOffset);
                        end;
                        local v187 = tick();
                        v185 = (v187 - v184) / 0.025;
                        v184 = v187;
                    end);
                    return;
                end;
            end;
        elseif not v156 and (inround.Value or config.turnstate.Value == "ceremony") then
            rs:UnbindFromRenderStep("GameCam");
            print("DEBUG:", v156, "turn is nil, disconnected camC");
            return;
        else
            return;
        end;
    end;
    toks = {};
    tokenBase = partystuff.TokenBase;
    tokenFX = partystuff.TokenFX;
    tokOffset = v3n(0, 6, 0);
    tokAngleOffset = cfa(rad(180), 0, 0);
    CreateTokenCluster = function(v188, v189) --[[ Line: 685 ]] --[[ Name: CreateTokenCluster ]]
        local v190 = tokenFX:Clone();
        v190.CFrame = v188.CFrame + tokOffset;
        toks[v190] = {};
        if v189 == 1 then
            local v191 = tokenBase:Clone();
            v191.CFrame = v190.CFrame;
            v191.Parent = v190;
            toks[v190][#toks[v190] + 1] = {
                v191, 
                1, 
                cfn()
            };
        elseif v189 == 3 then
            for v192 = 1, 3 do
                local v193 = tokenBase:Clone();
                v193.CFrame = v190.CFrame;
                v193.Parent = v190;
                toks[v190][#toks[v190] + 1] = {
                    v193, 
                    1, 
                    cfa(0, 0, rad(v192 / 3 * 360)) * cfn(1.5, 0, 0)
                };
            end;
        elseif v189 == 5 then
            for v194 = 1, 5 do
                local v195 = tokenBase:Clone();
                v195.CFrame = v190.CFrame;
                v195.Parent = v190;
                toks[v190][#toks[v190] + 1] = {
                    v195, 
                    -1, 
                    cfa(0, 0, rad(v194 / 5 * 360)) * cfn(2, 0, 0)
                };
            end;
        elseif v189 == 10 then
            for v196 = 1, 4 do
                local v197 = tokenBase:Clone();
                v197.CFrame = v190.CFrame;
                v197.Parent = v190;
                toks[v190][#toks[v190] + 1] = {
                    v197, 
                    1, 
                    cfa(0, 0, rad(v196 / 4 * 360)) * cfn(1.5, 0, 0)
                };
            end;
            for v198 = 1, 6 do
                local v199 = tokenBase:Clone();
                v199.CFrame = v190.CFrame;
                v199.Parent = v190;
                toks[v190][#toks[v190] + 1] = {
                    v199, 
                    -1, 
                    cfa(0, 0, rad(v198 / 6 * 360)) * cfn(3.5, 0, 0)
                };
            end;
        end;
        v190.Parent = partymap.TokenSpawns;
        local l_ObjectValue_0 = Instance.new("ObjectValue");
        l_ObjectValue_0.Name = "ref";
        l_ObjectValue_0.Value = v190;
        l_ObjectValue_0.Parent = v188;
    end;
    NoCollisions = function(v201) --[[ Line: 729 ]] --[[ Name: NoCollisions ]]
        for _, v203 in pairs(v201:GetChildren()) do
            if v203:IsA("BasePart") then
                v203.CollisionGroup = "p1";
            elseif v203:IsA("Accoutrement") then
                for _, v205 in pairs(v203:GetChildren()) do
                    if v205:IsA("BasePart") then
                        v205.CollisionGroup = "p1";
                    end;
                end;
                v203.ChildAdded:connect(function(v206) --[[ Line: 739 ]]
                    if v206:IsA("BasePart") then
                        v206.CollisionGroup = "p1";
                    end;
                end);
            end;
        end;
        v201.ChildAdded:connect(function(v207) --[[ Line: 746 ]]
            if v207:IsA("BasePart") then
                v207.CollisionGroup = "p1";
                return;
            else
                if v207:IsA("Accoutrement") then
                    for _, v209 in pairs(v207:GetChildren()) do
                        if v209:IsA("BasePart") then
                            v209.CollisionGroup = "p1";
                        end;
                    end;
                    v207.ChildAdded:connect(function(v210) --[[ Line: 755 ]]
                        -- upvalues: v207 (copy)
                        if v210:IsA("BasePart") then
                            v207.CollisionGroup = "p1";
                        end;
                    end);
                end;
                return;
            end;
        end);
    end;
    tr = TweenInfo.new(0.25);
    makevisi = function(v211) --[[ Line: 764 ]] --[[ Name: makevisi ]]
        for _, v213 in pairs(v211:GetChildren()) do
            if v213:IsA("BasePart") and v213.Name ~= "HumanoidRootPart" then
                ts:Create(v213, tr, {
                    Transparency = 0
                }):Play();
                if v213.Name == "Head" then
                    if v213:FindFirstChild("Title") then
                        v213.Title.Enabled = true;
                    end;
                    if v213:FindFirstChild("face") then
                        ts:Create(v213.face, tr, {
                            Transparency = 0
                        }):Play();
                    end;
                elseif v213.Name == "Torso" or v213.Name == "UpperTorso" then
                    if v213:FindFirstChild("roblox") then
                        ts:Create(v213.roblox, tr, {
                            Transparency = 0
                        }):Play();
                    end;
                    local l_effect_0 = v213:FindFirstChild("effect");
                    if l_effect_0 then
                        for _, v216 in next, l_effect_0:GetChildren() do
                            if v216:IsA("ParticleEmitter") then
                                v216.Enabled = true;
                            elseif v216:IsA("Attachment") then
                                for _, v218 in next, v216:GetChildren() do
                                    if v218:IsA("ParticleEmitter") then
                                        v218.Enabled = true;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    local l_effect2_0 = v213:FindFirstChild("effect2");
                    if l_effect2_0 then
                        for _, v221 in next, l_effect2_0:GetChildren() do
                            if v221:IsA("ParticleEmitter") then
                                v221.Enabled = true;
                            elseif v221:IsA("Attachment") then
                                for _, v223 in next, v221:GetChildren() do
                                    if v223:IsA("ParticleEmitter") then
                                        v223.Enabled = true;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
            makevisi(v213);
        end;
    end;
    makeinvisi = function(v224, v225) --[[ Line: 815 ]] --[[ Name: makeinvisi ]]
        v225 = v225 or 0.9;
        for _, v227 in pairs(v224:GetChildren()) do
            if v227:IsA("BasePart") and v227.Name ~= "HumanoidRootPart" then
                ts:Create(v227, tr, {
                    Transparency = v225
                }):Play();
                if v227.Name == "Head" then
                    if v227:FindFirstChild("Title") then
                        v227.Title.Enabled = false;
                    end;
                    if v227:FindFirstChild("face") then
                        ts:Create(v227.face, tr, {
                            Transparency = v225
                        }):Play();
                    end;
                elseif v227.Name == "Torso" or v227.Name == "UpperTorso" then
                    if v227:FindFirstChild("roblox") then
                        ts:Create(v227.roblox, tr, {
                            Transparency = v225
                        }):Play();
                    end;
                    local l_effect_1 = v227:FindFirstChild("effect");
                    if l_effect_1 then
                        for _, v230 in next, l_effect_1:GetChildren() do
                            if v230:IsA("ParticleEmitter") then
                                v230.Enabled = false;
                            elseif v230:IsA("Attachment") then
                                for _, v232 in next, v230:GetChildren() do
                                    if v232:IsA("ParticleEmitter") then
                                        v232.Enabled = false;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    local l_effect2_1 = v227:FindFirstChild("effect2");
                    if l_effect2_1 then
                        for _, v235 in next, l_effect2_1:GetChildren() do
                            if v235:IsA("ParticleEmitter") then
                                v235.Enabled = false;
                            elseif v235:IsA("Attachment") then
                                for _, v237 in next, v235:GetChildren() do
                                    if v237:IsA("ParticleEmitter") then
                                        v237.Enabled = false;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
            makeinvisi(v227);
        end;
    end;
    offset1 = cfn(0, 0, 3);
    offset2 = cfn(0, 0, 7.5);
    UpdateFormation = function(v238, v239, v240, v241, v242) --[[ Line: 869 ]] --[[ Name: UpdateFormation ]]
        local v243 = {};
        local v244 = 0;
        for _, v246 in next, playing do
            if v246 and v246.Parent and v246.partystuff.currentspace.Value == v238 and v246 ~= v239 and v246 ~= v241 and v246.partystuff.currentspace.Value.ID.Value ~= "" then
                v244 = v244 + 1;
                v243[#v243 + 1] = v246;
            end;
        end;
        if v242 then
            task.wait(v242);
        end;
        if not v239 and v244 == 1 then
            local v247 = v243[v244];
            if v247 and v247.Parent then
                coroutine.wrap(function() --[[ Line: 885 ]]
                    -- upvalues: v247 (copy), v238 (copy)
                    local v248 = dolls[v247];
                    local l_Humanoid_1 = v248.Humanoid;
                    l_Humanoid_1:MoveTo(v238.Position);
                    l_Humanoid_1.MoveToFinished:Wait();
                    TweenPlayer(cfn(v238.Position, v238.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) * cfn(0, v248.yOffset.Value + v238.Size.Y / 2, 0), l_Humanoid_1.Torso, v248);
                    coroutine.wrap(makevisi)(v248);
                end)();
            end;
        else
            for v250, v251 in next, v243 do
                if v251 and v251.Parent then
                    coroutine.wrap(function() --[[ Line: 898 ]]
                        -- upvalues: v251 (copy), v238 (copy), v244 (ref), v250 (copy), v239 (copy), v240 (copy)
                        local v252 = dolls[v251];
                        if v252 then
                            local l_Humanoid_2 = v252.Humanoid;
                            local v254 = v238.CFrame * cfa(0, rad(v238.moveAngle.Orientation.Y), 0) * cfa(0, formations.Space[math.min(v244, 4)][(v250 - 1) % 4 + 1], 0) * (not (not v239 or v240 or v238.moveAngle:GetAttribute("cantMoveAway")) and offset2 or offset1);
                            l_Humanoid_2:MoveTo(v254.p);
                            if (not v239 or v240 or v238.moveAngle:GetAttribute("cantMoveAway")) and (config.turnstate.Value == "begin" or config.turnstate.Value == "moving") then
                                if v239 then
                                    coroutine.wrap(makeinvisi)(v252);
                                else
                                    coroutine.wrap(makevisi)(v252);
                                end;
                            else
                                coroutine.wrap(makevisi)(v252);
                            end;
                            l_Humanoid_2.MoveToFinished:Wait();
                            TweenPlayer(cfn(v254.p, v254.p + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) * cfn(0, v252.yOffset.Value + v238.Size.Y / 2, 0), l_Humanoid_2.Torso, v252);
                        end;
                    end)();
                end;
            end;
        end;
        if v239 and v239.partystuff.currentspace.Value.ID.Value ~= "" and config.turnstate.Value ~= "moving" and config.turnstate.Value ~= "action" then
            coroutine.wrap(function() --[[ Line: 929 ]]
                -- upvalues: v239 (copy), v238 (copy)
                local v255 = dolls[v239];
                local l_Humanoid_3 = v255.Humanoid;
                local l_CFrame_0 = v238.CFrame;
                l_Humanoid_3:MoveTo(l_CFrame_0.p);
                l_Humanoid_3.MoveToFinished:Wait();
                TweenPlayer(cfn(l_CFrame_0.p, l_CFrame_0.p + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) * cfn(0, v255.yOffset.Value + v238.Size.Y / 2, 0), l_Humanoid_3.Torso, v255);
                coroutine.wrap(makevisi)(v255);
            end)();
        end;
    end;
    cTurn = nil;
    tGui = nil;
    UpdateLeaderboard = function() --[[ Line: 944 ]] --[[ Name: UpdateLeaderboard ]]
        if not tGui then
            return;
        else
            local l_Frame_0 = tGui.Leaderboard.Frame;
            local v259 = l_Frame_0.F1.PlayerData:Clone();
            for v260 = 1, 12 do
                local v261 = l_Frame_0["F" .. v260];
                local l_v261_FirstChild_0 = v261:FindFirstChild(v259.Name);
                if l_v261_FirstChild_0 then
                    l_v261_FirstChild_0:Destroy();
                end;
                v261.BackgroundColor3 = Color3.new(0, 0.867, 0.3468);
                v261.Visible = false;
            end;
            local v263 = 0;
            for _, v265 in next, playing do
                if v265 and v265.Parent then
                    v263 = v263 + 1;
                    local v266 = l_Frame_0["F" .. v263];
                    v266.Visible = true;
                    local l_Value_0 = v265.partystuff.colour.Value;
                    local v268 = v259:Clone();
                    v266.BackgroundColor3 = Color3.new(l_Value_0.r * 0.867, l_Value_0.g * 0.867, l_Value_0.b * 0.867);
                    v268.BackgroundColor3 = l_Value_0;
                    v268.Portrait.blCorner.ImageLabel.ImageColor3 = l_Value_0;
                    v268.Portrait.brCorner.ImageLabel.ImageColor3 = l_Value_0;
                    v268.Portrait.tlCorner.ImageLabel.ImageColor3 = l_Value_0;
                    v268.Portrait.trCorner.ImageLabel.ImageColor3 = l_Value_0;
                    v268.Portrait.BackgroundColor3 = Color3.new(l_Value_0.r * 0.687, l_Value_0.g * 0.687, l_Value_0.b * 0.687);
                    v268.Portrait.Thumb.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v265.UserId > 0 and v265.UserId or 2996287) .. "&w=150&h=150";
                    v268.label.Text = v265.DisplayName;
                    v268.start.coins.ImageLabel.amount.Text = turn.Value == v265 and tGui.Miniboard.M.Frame.start.coins.ImageLabel.amount.Text or v265.partystuff.tokens.Value;
                    v268.start.collectables.ImageLabel.amount.Text = v265.partystuff.collectables.Value;
                    v268.Parent = v266;
                end;
            end;
            l_Frame_0.background.Size = UDim2.new(1, 0, (math.min(1, v263 / 12 + 0.003)));
            return;
        end;
    end;
    isDeadPlr = function(v269) --[[ Line: 983 ]] --[[ Name: isDeadPlr ]]
        local l_Value_1 = v269.partystuff.currentspace.Value;
        if string.find(l_Value_1.Parent.Name, "died") then
            return true;
        else
            return;
        end;
    end;
    getNextPlr = function(v271) --[[ Line: 989 ]] --[[ Name: getNextPlr ]]
        if #playing == 1 then
            return v271;
        else
            local v272 = table.find(playing, v271) or 1;
            local v273 = nil;
            while true do
                if not v273 then
                    local v274 = playing[v272 % #playing + 1];
                    if v274 and v274.Parent then
                        return v274;
                    else
                        v272 = v272 + 1;
                    end;
                else
                    return v273;
                end;
            end;
        end;
    end;
    UpdateTurn = function(v275) --[[ Line: 1005 ]] --[[ Name: UpdateTurn ]]
        if not tGui then
            return;
        else
            UpdateMinimap(true, v275);
            tGui.Miniboard.Visible = true;
            tGui.Leaderboard.Visible = true;
            ts:Create(tGui.Miniboard.M, TweenInfo.new(0.3), {
                AnchorPoint = Vector2.new(1, 0)
            }):Play();
            ts:Create(tGui.Miniboard.N, TweenInfo.new(0.3), {
                AnchorPoint = Vector2.new(1, 0)
            }):Play();
            local l_M_0 = tGui.Miniboard.M;
            local l_Value_2 = v275.partystuff.colour.Value;
            l_M_0.Frame.label.Text = v275.DisplayName;
            l_M_0.Frame.BackgroundColor3 = l_Value_2;
            l_M_0.Frame.background.BackgroundColor3 = Color3.new(l_Value_2.r * 0.867, l_Value_2.g * 0.867, l_Value_2.b * 0.867);
            l_M_0.Frame.background.Portrait.blCorner.ImageLabel.ImageColor3 = l_M_0.Frame.background.BackgroundColor3;
            l_M_0.Frame.background.Portrait.brCorner.ImageLabel.ImageColor3 = l_M_0.Frame.background.BackgroundColor3;
            l_M_0.Frame.background.Portrait.tlCorner.ImageLabel.ImageColor3 = l_M_0.Frame.background.BackgroundColor3;
            l_M_0.Frame.background.Portrait.trCorner.ImageLabel.ImageColor3 = l_M_0.Frame.background.BackgroundColor3;
            l_M_0.Frame.background.Portrait.BackgroundColor3 = Color3.new(l_Value_2.r * 0.687, l_Value_2.g * 0.687, l_Value_2.b * 0.687);
            l_M_0.Frame.background.Portrait.Thumb.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v275.UserId > 0 and v275.UserId or 2996287) .. "&w=150&h=150";
            if isDeadPlr(v275) then
                l_M_0.Frame.background.Portrait.Thumb.ImageColor3 = Color3.new(0.5, 0.5, 0.5);
                l_M_0.Frame.background.Portrait.strike.Visible = true;
            else
                l_M_0.Frame.background.Portrait.Thumb.ImageColor3 = Color3.new(1, 1, 1);
                l_M_0.Frame.background.Portrait.strike.Visible = false;
            end;
            l_M_0.Frame.start.coins.ImageLabel.amount.Text = v275.partystuff.tokens.Value;
            l_M_0.Frame.start.collectables.ImageLabel.amount.Text = v275.partystuff.collectables.Value;
            local l_N_0 = tGui.Miniboard.N;
            local v279 = getNextPlr(v275);
            local l_Value_3 = v279.partystuff.colour.Value;
            l_N_0.label.Text = v279 == player and "You are next" or v279.DisplayName .. " is next";
            l_N_0.Frame.BackgroundColor3 = l_Value_3;
            l_N_0.Frame.Portrait.blCorner.ImageLabel.ImageColor3 = l_N_0.Frame.BackgroundColor3;
            l_N_0.Frame.Portrait.brCorner.ImageLabel.ImageColor3 = l_N_0.Frame.BackgroundColor3;
            l_N_0.Frame.Portrait.tlCorner.ImageLabel.ImageColor3 = l_N_0.Frame.BackgroundColor3;
            l_N_0.Frame.Portrait.trCorner.ImageLabel.ImageColor3 = l_N_0.Frame.BackgroundColor3;
            l_N_0.Frame.Portrait.BackgroundColor3 = Color3.new(l_Value_3.r * 0.687, l_Value_3.g * 0.687, l_Value_3.b * 0.687);
            l_N_0.Frame.Portrait.Thumb.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v279.UserId > 0 and v279.UserId or 2996287) .. "&w=150&h=150";
            return;
        end;
    end;
    NextTurnSoftUpdate = function() --[[ Line: 1046 ]] --[[ Name: NextTurnSoftUpdate ]]
        local l_N_1 = tGui.Miniboard.N;
        local v282 = getNextPlr(dicer);
        local l_Value_4 = v282.partystuff.colour.Value;
        l_N_1.label.Text = v282 == player and "You are next" or v282.DisplayName .. " is next";
        l_N_1.Frame.BackgroundColor3 = l_Value_4;
        l_N_1.Frame.Portrait.blCorner.ImageLabel.ImageColor3 = l_N_1.Frame.BackgroundColor3;
        l_N_1.Frame.Portrait.brCorner.ImageLabel.ImageColor3 = l_N_1.Frame.BackgroundColor3;
        l_N_1.Frame.Portrait.tlCorner.ImageLabel.ImageColor3 = l_N_1.Frame.BackgroundColor3;
        l_N_1.Frame.Portrait.trCorner.ImageLabel.ImageColor3 = l_N_1.Frame.BackgroundColor3;
        l_N_1.Frame.Portrait.BackgroundColor3 = Color3.new(l_Value_4.r * 0.687, l_Value_4.g * 0.687, l_Value_4.b * 0.687);
        l_N_1.Frame.Portrait.Thumb.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v282.UserId > 0 and v282.UserId or 2996287) .. "&w=150&h=150";
    end;
    lOpen = false;
    CreateTGUI = function(v284) --[[ Line: 1060 ]] --[[ Name: CreateTGUI ]]
        lOpen = false;
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
        tGui = storage.partystuff.PlayerDisplayGui:Clone();
        local l_Miniboard_0 = tGui.Miniboard;
        l_Miniboard_0.N.MouseEnter:Connect(function() --[[ Line: 1065 ]]
            -- upvalues: l_Miniboard_0 (copy)
            ts:Create(l_Miniboard_0.N.label, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                TextTransparency = 0, 
                TextStrokeTransparency = 0.5
            }):Play();
        end);
        l_Miniboard_0.N.MouseLeave:Connect(function() --[[ Line: 1068 ]]
            -- upvalues: l_Miniboard_0 (copy)
            ts:Create(l_Miniboard_0.N.label, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                TextTransparency = 1, 
                TextStrokeTransparency = 1
            }):Play();
        end);
        local l_Leaderboard_0 = tGui.Leaderboard;
        local l_Frame_1 = l_Leaderboard_0.Frame;
        l_Miniboard_0.Visible = false;
        l_Leaderboard_0.Visible = v284;
        if ismobile then
            l_Miniboard_0.Size = UDim2.new(1, 0, 1.333, 0);
            l_Leaderboard_0.Size = UDim2.new(1.333, 0, 1.333, 0);
        end;
        UpdateLeaderboard();
        for _, v289 in next, playing do
            task.spawn(function() --[[ Line: 1081 ]]
                -- upvalues: v289 (copy)
                if not v289 or not v289.Parent then
                    return;
                else
                    local l_partystuff_0 = v289.partystuff;
                    l_partystuff_0.tokens:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1084 ]]
                        UpdateLeaderboard();
                    end);
                    l_partystuff_0.collectables:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1087 ]]
                        UpdateLeaderboard();
                    end);
                    return;
                end;
            end);
        end;
        l_Frame_1.TextButton.MouseButton1Click:Connect(function() --[[ Line: 1092 ]]
            -- upvalues: l_Frame_1 (copy)
            if lOpen then
                lOpen = false;
                ts:Create(l_Frame_1, TweenInfo.new(0.333), {
                    AnchorPoint = Vector2.new(0, 0.5)
                }):Play();
                return;
            else
                lOpen = true;
                ts:Create(l_Frame_1, TweenInfo.new(0.333), {
                    AnchorPoint = Vector2.new(1, 0.5)
                }):Play();
                return;
            end;
        end);
        local l_background_0 = l_Frame_1.background;
        local l_UICorner_0 = l_background_0.UICorner;
        tGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 1103 ]]
            -- upvalues: l_UICorner_0 (copy), l_background_0 (copy)
            l_UICorner_0.CornerRadius = UDim.new(0, 0.06 * l_background_0.AbsoluteSize.X);
        end);
        tGui.Miniboard.M.Frame.start.coins.ImageLabel.amount:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 1106 ]]
            UpdateLeaderboard();
        end);
        l_UICorner_0.CornerRadius = UDim.new(0, 0.06 * l_background_0.AbsoluteSize.X);
        tGui.Parent = player.PlayerGui;
    end;
    UpdateMinimap = function(v293, v294) --[[ Line: 1112 ]] --[[ Name: UpdateMinimap ]]
        if not v294 or v294 == player then
            if v293 then
                mGui.Minimap.Visible = true;
                mapButton.Visible = true;
            else
                mGui.Minimap.Visible = false;
                mapButton.Visible = false;
            end;
            mGui.MaxMapFrame.Visible = false;
            mapButton.button.img.Image = "rbxassetid://12406548260";
            mapButton.Size = ismobile and UDim2.fromScale(0.09, 0.09) or UDim2.new(0.045, 0, 0.045, 0);
            return;
        else
            if v293 then
                mGui.Minimap.Visible = true;
                mapButton.Visible = true;
            end;
            return;
        end;
    end;
    CreateMGUI = function(v295) --[[ Line: 1129 ]] --[[ Name: CreateMGUI ]]
        mGui = storage.partystuff.MinimapGui:Clone();
        mg_tracker = nil;
        local l_mapviewpart_0 = partymap.mapviewpart;
        local l_Locater_0 = partymap.Shop.Locater;
        local l_MinimapCorrection_0 = l_mapviewpart_0.MinimapCorrection;
        local l_Minimap_0 = mGui.Minimap;
        local l_ImageLabel_0 = l_Minimap_0.Frame.ImageLabel;
        l_ImageLabel_0.Image = partymap.minimap.Texture;
        local l_meIcon_0 = l_Minimap_0.Frame.meIcon;
        local l_shopIcon_0 = l_ImageLabel_0.shopIcon;
        local l_crystalIcon_0 = l_ImageLabel_0.crystalIcon;
        local l_trapIcon_0 = l_ImageLabel_0.trapIcon;
        local l_playerIcon_0 = l_ImageLabel_0.playerIcon;
        local l_MaxMapFrame_0 = mGui.MaxMapFrame;
        local l_Frame_2 = l_MaxMapFrame_0.Frame;
        if ismobile then
            l_Frame_2.Size = UDim2.fromScale(1.429, 1.429);
        end;
        local l_ImageLabel_1 = l_Frame_2.ImageLabel;
        l_ImageLabel_1.Image = partymap.map.Texture;
        local l_shopIcon_1 = l_ImageLabel_1.shopIcon;
        local l_crystalIcon_1 = l_ImageLabel_1.crystalIcon;
        local l_trapIcon_1 = l_ImageLabel_1.trapIcon;
        local l_playerIcon_1 = l_ImageLabel_1.playerIcon;
        local v313 = {};
        local function v366() --[[ Line: 1160 ]] --[[ Name: updateTracking ]]
            -- upvalues: l_ImageLabel_0 (copy), l_trapIcon_0 (copy), l_ImageLabel_1 (copy), l_trapIcon_1 (copy), l_crystalIcon_0 (copy), l_crystalIcon_1 (copy), v313 (ref), l_playerIcon_0 (copy), l_playerIcon_1 (copy)
            local v314 = {};
            for _, v316 in next, partymap.ActiveTraps:GetChildren() do
                local l_Name_0 = v316.Name;
                local v318 = string.sub(l_Name_0, 1, 8);
                local l_l_ImageLabel_0_FirstChild_0 = l_ImageLabel_0:FindFirstChild("a" .. l_Name_0);
                if not l_l_ImageLabel_0_FirstChild_0 then
                    l_l_ImageLabel_0_FirstChild_0 = l_trapIcon_0:Clone();
                    l_l_ImageLabel_0_FirstChild_0.marker.image.Image = "rbxassetid://" .. util.Items[v318].Thumbnail;
                    l_l_ImageLabel_0_FirstChild_0.Visible = true;
                    l_l_ImageLabel_0_FirstChild_0.Name = "a" .. l_Name_0;
                    l_l_ImageLabel_0_FirstChild_0.ref.Value = v316;
                    l_l_ImageLabel_0_FirstChild_0.Parent = l_ImageLabel_0;
                end;
                v314[#v314 + 1] = l_l_ImageLabel_0_FirstChild_0;
            end;
            for _, v321 in next, l_ImageLabel_0:GetChildren() do
                if string.sub(v321.Name, 1, 1) == "a" and not table.find(v314, v321) then
                    v321:Destroy();
                end;
            end;
            local v322 = {};
            for _, v324 in next, partymap.ActiveTraps:GetChildren() do
                local l_Name_1 = v324.Name;
                local v326 = string.sub(l_Name_1, 1, 8);
                local l_l_ImageLabel_1_FirstChild_0 = l_ImageLabel_1:FindFirstChild("a" .. l_Name_1);
                if not l_l_ImageLabel_1_FirstChild_0 then
                    l_l_ImageLabel_1_FirstChild_0 = l_trapIcon_1:Clone();
                    l_l_ImageLabel_1_FirstChild_0.marker.image.Image = "rbxassetid://" .. util.Items[v326].Thumbnail;
                    l_l_ImageLabel_1_FirstChild_0.Visible = true;
                    l_l_ImageLabel_1_FirstChild_0.Name = "a" .. l_Name_1;
                    l_l_ImageLabel_1_FirstChild_0.ref.Value = v324;
                    l_l_ImageLabel_1_FirstChild_0.Parent = l_ImageLabel_1;
                end;
                v322[#v322 + 1] = l_l_ImageLabel_1_FirstChild_0;
            end;
            for _, v329 in next, l_ImageLabel_1:GetChildren() do
                if string.sub(v329.Name, 1, 1) == "a" and not table.find(v322, v329) then
                    v329:Destroy();
                end;
            end;
            local v330 = {};
            for _, v332 in next, partymap.Crystals:GetChildren() do
                v332:WaitForChild("ref");
                local v333 = v332.ref.Value.Name .. v332.ref.Value.Parent.Name;
                local l_l_ImageLabel_0_FirstChild_1 = l_ImageLabel_0:FindFirstChild("o" .. v333);
                if not l_l_ImageLabel_0_FirstChild_1 then
                    l_l_ImageLabel_0_FirstChild_1 = l_crystalIcon_0:Clone();
                    l_l_ImageLabel_0_FirstChild_1.Visible = true;
                    l_l_ImageLabel_0_FirstChild_1.Name = "o" .. v333;
                    l_l_ImageLabel_0_FirstChild_1.ref.Value = v332.ref.Value;
                    l_l_ImageLabel_0_FirstChild_1.Parent = l_ImageLabel_0;
                end;
                v330[#v330 + 1] = l_l_ImageLabel_0_FirstChild_1;
            end;
            for _, v336 in next, l_ImageLabel_0:GetChildren() do
                if string.sub(v336.Name, 1, 1) == "o" and not table.find(v330, v336) then
                    v336:Destroy();
                end;
            end;
            local v337 = {};
            for _, v339 in next, partymap.Crystals:GetChildren() do
                local v340 = v339.ref.Value.Name .. v339.ref.Value.Parent.Name;
                local l_l_ImageLabel_1_FirstChild_1 = l_ImageLabel_1:FindFirstChild("o" .. v340);
                if not l_l_ImageLabel_1_FirstChild_1 then
                    l_l_ImageLabel_1_FirstChild_1 = l_crystalIcon_1:Clone();
                    l_l_ImageLabel_1_FirstChild_1.Visible = true;
                    l_l_ImageLabel_1_FirstChild_1.Name = "o" .. v340;
                    l_l_ImageLabel_1_FirstChild_1.ref.Value = v339.ref.Value;
                    l_l_ImageLabel_1_FirstChild_1.Parent = l_ImageLabel_1;
                end;
                v337[#v337 + 1] = l_l_ImageLabel_1_FirstChild_1;
            end;
            for _, v343 in next, l_ImageLabel_1:GetChildren() do
                if string.sub(v343.Name, 1, 1) == "o" and not table.find(v337, v343) then
                    v343:Destroy();
                end;
            end;
            local v344 = {};
            local v345 = {};
            v313 = {};
            for _, v347 in next, playing do
                if v347 and v347.Parent then
                    local l_Value_5 = v347.partystuff.currentspace.Value;
                    local l_l_ImageLabel_0_FirstChild_2 = l_ImageLabel_0:FindFirstChild("i" .. v347.Name);
                    if not l_l_ImageLabel_0_FirstChild_2 then
                        l_l_ImageLabel_0_FirstChild_2 = l_playerIcon_0:Clone();
                        l_l_ImageLabel_0_FirstChild_2.Visible = true;
                        l_l_ImageLabel_0_FirstChild_2.Name = "i" .. v347.Name;
                        l_l_ImageLabel_0_FirstChild_2.ref.Value = dolls[v347].HumanoidRootPart;
                        l_l_ImageLabel_0_FirstChild_2.marker.ImageColor3 = v347.partystuff.colour.Value;
                        l_l_ImageLabel_0_FirstChild_2.Parent = l_ImageLabel_0;
                    end;
                    v344[#v344 + 1] = l_l_ImageLabel_0_FirstChild_2;
                    if v347 ~= dicer then
                        v345[l_Value_5] = v345[l_Value_5] and v345[l_Value_5] + 1 or 1;
                        v313[v347] = {
                            l_Value_5, 
                            v345[l_Value_5]
                        };
                    end;
                end;
            end;
            for v350, v351 in next, v313 do
                v313[v350][3] = v345[v351[1]];
            end;
            for _, v353 in next, l_ImageLabel_0:GetChildren() do
                if string.sub(v353.Name, 1, 1) == "i" and not table.find(v344, v353) then
                    v353:Destroy();
                end;
            end;
            local v354 = {};
            for _, v356 in next, playing do
                if v356 and v356.Parent then
                    local _ = v356.partystuff.currentspace.Value;
                    local l_Value_7 = v356.partystuff.colour.Value;
                    local l_l_ImageLabel_1_FirstChild_2 = l_ImageLabel_1:FindFirstChild("i" .. v356.Name);
                    if not l_l_ImageLabel_1_FirstChild_2 then
                        l_l_ImageLabel_1_FirstChild_2 = l_playerIcon_1:Clone();
                        l_l_ImageLabel_1_FirstChild_2.Visible = true;
                        l_l_ImageLabel_1_FirstChild_2.Name = "i" .. v356.Name;
                        l_l_ImageLabel_1_FirstChild_2.ref.Value = dolls[v356].HumanoidRootPart;
                        l_l_ImageLabel_1_FirstChild_2.marker.BackgroundColor3 = l_Value_7;
                        l_l_ImageLabel_1_FirstChild_2.marker.p1.BackgroundColor3 = Color3.new(l_Value_7.r * 0.687, l_Value_7.g * 0.687, l_Value_7.b * 0.687);
                        l_l_ImageLabel_1_FirstChild_2.marker.p1.blCorner.ImageLabel.ImageColor3 = l_Value_7;
                        l_l_ImageLabel_1_FirstChild_2.marker.p1.brCorner.ImageLabel.ImageColor3 = l_Value_7;
                        l_l_ImageLabel_1_FirstChild_2.marker.p1.tlCorner.ImageLabel.ImageColor3 = l_Value_7;
                        l_l_ImageLabel_1_FirstChild_2.marker.p1.trCorner.ImageLabel.ImageColor3 = l_Value_7;
                        l_l_ImageLabel_1_FirstChild_2.marker.p1.portrait.Thumb.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v356.UserId > 0 and v356.UserId or 2996287) .. "&w=150&h=150";
                        l_l_ImageLabel_1_FirstChild_2.Parent = l_ImageLabel_1;
                    end;
                    l_l_ImageLabel_1_FirstChild_2.marker.UIStroke.Enabled = v356 == dicer;
                    if v356 == dicer then
                        for _, v361 in next, l_l_ImageLabel_1_FirstChild_2:GetDescendants() do
                            if v361.Name == "ImageLabel" then
                                v361.ZIndex = 8;
                            elseif v361.Name == "marker" then
                                v361.ZIndex = 6;
                            elseif v361:IsA("Frame") or v361:IsA("ImageLabel") then
                                v361.ZIndex = 7;
                            end;
                        end;
                    else
                        for _, v363 in next, l_l_ImageLabel_1_FirstChild_2:GetDescendants() do
                            if v363.Name == "ImageLabel" then
                                v363.ZIndex = 5;
                            elseif v363.Name == "marker" then
                                v363.ZIndex = 1;
                            elseif v363:IsA("Frame") or v363:IsA("ImageLabel") then
                                v363.ZIndex = 4;
                            end;
                        end;
                    end;
                    v354[#v354 + 1] = l_l_ImageLabel_1_FirstChild_2;
                end;
            end;
            for _, v365 in next, l_ImageLabel_1:GetChildren() do
                if string.sub(v365.Name, 1, 1) == "i" and not table.find(v354, v365) then
                    v365:Destroy();
                end;
            end;
        end;
        partymap.ActiveTraps.ChildAdded:Connect(v366);
        partymap.ActiveTraps.ChildRemoved:Connect(v366);
        partymap.Crystals.ChildAdded:Connect(v366);
        partymap.Crystals.ChildRemoved:Connect(v366);
        players.ChildRemoved:Connect(v366);
        player.partystuff.spacelookingat:GetPropertyChangedSignal("Value"):Connect(v366);
        v366();
        coroutine.wrap(function() --[[ Line: 1330 ]]
            -- upvalues: l_MinimapCorrection_0 (copy), l_mapviewpart_0 (copy), l_ImageLabel_0 (copy), l_meIcon_0 (copy), v313 (ref), l_ImageLabel_1 (copy), l_Locater_0 (copy), l_shopIcon_0 (copy), l_shopIcon_1 (copy)
            while step:Wait() do
                if dicer and dolls[dicer] and dolls[dicer].Parent then
                    local l_HumanoidRootPart_0 = dolls[dicer].HumanoidRootPart;
                    local v368 = l_MinimapCorrection_0.WorldCFrame:ToObjectSpace(l_HumanoidRootPart_0.CFrame);
                    v368 = v3n(v368.Position.X / l_mapviewpart_0.XRange.Value, 0, v368.Position.Z / l_mapviewpart_0.ZRange.Value);
                    l_ImageLabel_0.Position = UDim2.new(0.5 - v368.X, 0, 0.5 - v368.Z, 0);
                    local l_Value_8 = dicer.partystuff.colour.Value;
                    l_meIcon_0.marker.ImageColor3 = Color3.new(l_Value_8.R * 0.867, l_Value_8.G * 0.867, l_Value_8.B * 0.867);
                    l_meIcon_0.marker.circ.ImageColor3 = l_Value_8;
                    for _, v371 in next, playing do
                        if v371 and v371.Parent then
                            if v371 ~= dicer then
                                local v372 = l_ImageLabel_0["i" .. v371.Name];
                                local v373 = v313[v371];
                                local v374 = v373 and offsetNP(v373[2], v373[3], v372.AbsoluteSize.Y + 0) or v2n();
                                local v375 = v373 and l_MinimapCorrection_0.WorldCFrame:ToObjectSpace(v373[1]:IsA("BasePart") and v373[1].CFrame or v373[1].PrimaryPart.CFrame) or l_MinimapCorrection_0.WorldCFrame:ToObjectSpace(v372.ref.Value.CFrame);
                                v375 = v3n(v375.Position.X / l_mapviewpart_0.XRange.Value / 2, 0, v375.Position.Z / l_mapviewpart_0.ZRange.Value / 2);
                                v372.Position = UDim2.new(0.5 + v375.X, v374.X, 0.5 + v375.Z, v374.Y);
                                v372.Visible = true;
                            else
                                l_ImageLabel_0["i" .. v371.Name].Visible = false;
                            end;
                        end;
                    end;
                    for _, v377 in next, partymap.ActiveTraps:GetChildren() do
                        local l_Name_2 = v377.Name;
                        local v379 = l_MinimapCorrection_0.WorldCFrame:ToObjectSpace(v377.PrimaryPart.CFrame);
                        v379 = v3n(v379.Position.X / l_mapviewpart_0.XRange.Value / 2, 0, v379.Position.Z / l_mapviewpart_0.ZRange.Value / 2);
                        l_ImageLabel_0["a" .. l_Name_2].Position = UDim2.new(0.5 + v379.X, 0, 0.5 + v379.Z, 0);
                        l_ImageLabel_1["a" .. l_Name_2].Position = UDim2.new(0.5 + v379.X, 0, 0.5 + v379.Z, 0);
                    end;
                    for _, v381 in next, partymap.Crystals:GetChildren() do
                        local l_Value_9 = v381:WaitForChild("ref").Value;
                        local v383 = l_Value_9.Name .. l_Value_9.Parent.Name;
                        local v384 = l_MinimapCorrection_0.WorldCFrame:ToObjectSpace(v381.PrimaryPart.CFrame);
                        v384 = v3n(v384.Position.X / l_mapviewpart_0.XRange.Value / 2, 0, v384.Position.Z / l_mapviewpart_0.ZRange.Value / 2);
                        l_ImageLabel_0["o" .. v383].Position = UDim2.new(0.5 + v384.X, 0, 0.5 + v384.Z, 0);
                        l_ImageLabel_1["o" .. v383].Position = UDim2.new(0.5 + v384.X, 0, 0.5 + v384.Z, 0);
                    end;
                    local v385 = l_MinimapCorrection_0.WorldCFrame:ToObjectSpace(l_Locater_0.CFrame);
                    v385 = v3n(v385.Position.X / l_mapviewpart_0.XRange.Value / 2, 0, v385.Position.Z / l_mapviewpart_0.ZRange.Value / 2);
                    l_shopIcon_0.Position = UDim2.new(0.5 + v385.X, 0, 0.5 + v385.Z, 0);
                    l_shopIcon_1.Position = UDim2.new(0.5 + v385.X, 0, 0.5 + v385.Z, 0);
                    for _, v387 in next, playing do
                        if v387 and v387.Parent then
                            local v388 = l_ImageLabel_1["i" .. v387.Name];
                            local v389 = v313[v387];
                            local v390 = v389 and offsetNP(v389[2], v389[3], v388.AbsoluteSize.Y + 0) or v2n();
                            local v391 = v389 and l_MinimapCorrection_0.WorldCFrame:ToObjectSpace(v389[1]:IsA("BasePart") and v389[1].CFrame or v389[1].PrimaryPart.CFrame) or l_MinimapCorrection_0.WorldCFrame:ToObjectSpace(v388.ref.Value.CFrame);
                            v391 = v3n(v391.Position.X / l_mapviewpart_0.XRange.Value / 2, 0, v391.Position.Z / l_mapviewpart_0.ZRange.Value / 2);
                            v388.Position = UDim2.new(0.5 + v391.X, v390.X, 0.5 + v391.Z, v390.Y);
                        end;
                    end;
                end;
            end;
        end)();
        mapButton = mGui.mapbutton;
        local l_BackgroundColor3_0 = mapButton.BackgroundColor3;
        local v393 = Color3.new(l_BackgroundColor3_0.R * 0.75, l_BackgroundColor3_0.G * 0.75, l_BackgroundColor3_0.B * 0.75);
        local l_BackgroundColor3_1 = mapButton.button.BackgroundColor3;
        local v395 = Color3.new(l_BackgroundColor3_1.R * 0.75, l_BackgroundColor3_1.G * 0.75, l_BackgroundColor3_1.B * 0.75);
        mapButton.button.MouseEnter:Connect(function() --[[ Line: 1396 ]]
            -- upvalues: v393 (copy), v395 (copy)
            HighlightToggleButton(mapButton, v393);
            HighlightToggleButton(mapButton.button, v395);
        end);
        mapButton.button.InputBegan:connect(function(v396) --[[ Line: 1400 ]]
            -- upvalues: v393 (copy), v395 (copy)
            if v396.UserInputType == Enum.UserInputType.Touch and v396.UserInputState == Enum.UserInputState.Begin then
                HighlightToggleButton(mapButton, v393);
                HighlightToggleButton(mapButton.button, v395);
            end;
        end);
        mapButton.button.MouseLeave:Connect(function() --[[ Line: 1406 ]]
            -- upvalues: l_BackgroundColor3_0 (copy), l_BackgroundColor3_1 (copy)
            HighlightToggleButton(mapButton, l_BackgroundColor3_0);
            HighlightToggleButton(mapButton.button, l_BackgroundColor3_1);
        end);
        mapButton.button.InputEnded:connect(function(v397) --[[ Line: 1410 ]]
            -- upvalues: l_BackgroundColor3_0 (copy), l_BackgroundColor3_1 (copy)
            if v397.UserInputType == Enum.UserInputType.MouseButton1 or v397.UserInputType == Enum.UserInputType.Touch then
                HighlightToggleButton(mapButton, l_BackgroundColor3_0);
                HighlightToggleButton(mapButton.button, l_BackgroundColor3_1);
            end;
        end);
        mapButton.button.MouseButton1Down:connect(function() --[[ Line: 1416 ]]
            -- upvalues: l_Minimap_0 (copy), l_MaxMapFrame_0 (copy)
            if l_Minimap_0.Visible then
                l_Minimap_0.Visible = false;
                l_MaxMapFrame_0.Visible = true;
                mapButton.button.img.Image = "rbxassetid://12406548091";
                ts:Create(mapButton, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
                    Size = ismobile and UDim2.new(0.15, 0, 0.15, 0) or UDim2.new(0.075, 0, 0.075, 0)
                }):Play();
                return;
            else
                l_Minimap_0.Visible = true;
                l_MaxMapFrame_0.Visible = false;
                mapButton.button.img.Image = "rbxassetid://12406548260";
                ts:Create(mapButton, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
                    Size = ismobile and UDim2.new(0.09, 0, 0.09, 0) or UDim2.new(0.045, 0, 0.045, 0)
                }):Play();
                return;
            end;
        end);
        if ismobile then
            mapButton.Size = UDim2.fromScale(0.09, 0.09);
            mapButton.Position = UDim2.fromScale(0.945, 0.935);
        end;
        l_Minimap_0.Visible = v295;
        l_MaxMapFrame_0.Visible = false;
        mGui.Parent = player.PlayerGui;
    end;
    ShowTurn = function(v398) --[[ Line: 1439 ]] --[[ Name: ShowTurn ]]
        UpdateTurn(v398);
        tGui.label.Text = "Round " .. config.currentround.Value .. " of " .. config.settings.gameturns.Value;
        tGui.label.Visible = true;
        coroutine.wrap(UpdateFormation)(v398.partystuff.currentspace.Value, v398, true);
        cTurn = v398;
    end;
    EndTurn = function() --[[ Line: 1470 ]] --[[ Name: EndTurn ]]
        ts:Create(tGui.Miniboard.M, TweenInfo.new(0.3), {
            AnchorPoint = Vector2.new(0, 0)
        }):Play();
        ts:Create(tGui.Miniboard.N, TweenInfo.new(0.3), {
            AnchorPoint = Vector2.new(0, 0)
        }):Play();
        if cTurn and cTurn.Parent then
            coroutine.wrap(UpdateFormation)(cTurn.partystuff.currentspace.Value);
        end;
    end;
    local l_fxFrame_0 = storage.partystuff.fxFrame;
    FX = function(v400, v401, v402, v403, v404, v405) --[[ Line: 1486 ]] --[[ Name: FX ]]
        -- upvalues: l_fxFrame_0 (copy)
        v401 = v401 or 1;
        v402 = v402 or 1;
        v404 = v404 or 1;
        local v406 = l_fxFrame_0:Clone();
        v406.Size = UDim2.new(v401, 0, v401, 0);
        local l_Ring_0 = v406.Ring;
        local l_starFrame_0 = v406.starFrame;
        l_Ring_0.Size = UDim2.new(0.333, 0, 0.333, 0);
        l_Ring_0.Visible = not v403;
        v406.Parent = v400;
        ts:Create(l_Ring_0, TweenInfo.new(0.2 * v402, Enum.EasingStyle.Linear), {
            Size = UDim2.new(1.2, 0, 1.2, 0)
        }):Play();
        task.delay(0.2 * v402, function() --[[ Line: 1498 ]]
            -- upvalues: l_Ring_0 (copy)
            l_Ring_0.Visible = false;
        end);
        local v409 = math.random(4 * v404, 5 * v404);
        local v410 = math.random(0, 359);
        for _ = 1, v409 do
            v410 = v410 + math.random(52, 72);
            local v412 = math.random(5, 10) / 10 * v401;
            local v413 = l_starFrame_0:Clone();
            v413.Visible = true;
            v413.Name = "s";
            v413.Rotation = v410;
            local l_Star_0 = v413.Star;
            l_Star_0.Size = UDim2.new(0.6 * v412, 0, 0.6 * v412, 0);
            l_Star_0.Rotation = math.random(0, 359);
            v413.Parent = v400;
            local v415 = math.random(18, 24) / 100 * v402;
            ts:Create(l_Star_0, TweenInfo.new(v415, Enum.EasingStyle.Linear), {
                Position = UDim2.new(0.5, 0, math.random(-8, -6) / 20 * v401 * v401 * v401, 0), 
                Rotation = l_Star_0.Rotation + 180
            }):Play();
            ts:Create(v413, TweenInfo.new(0.3 * v402, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                Position = UDim2.new(0, 0, 0, math.random(40, 75) * v401)
            }):Play();
            debris:AddItem(v413, v415);
            if v405 then
                task.wait(v405);
            end;
        end;
    end;
    local v416 = {
        ["rbxassetid://12181180245"] = {
            Color3.fromRGB(217, 43, 0)
        }, 
        ["rbxassetid://12331946164"] = {
            Color3.fromRGB(0, 170, 255)
        }, 
        ["rbxassetid://12255389875"] = {
            Color3.fromRGB(217, 43, 0)
        }, 
        ["rbxassetid://12180771617"] = {
            Color3.fromRGB(248, 248, 248)
        }, 
        ["rbxassetid://12331855409"] = {
            Color3.fromRGB(67, 222, 40)
        }, 
        ["rbxassetid://12331724060"] = {
            Color3.fromRGB(75, 75, 75)
        }, 
        ["rbxassetid://12331865883"] = {
            Color3.fromRGB(212, 0, 255)
        }, 
        ["rbxassetid://12181345237"] = {
            Color3.fromRGB(173, 145, 114), 
            0.25
        }, 
        ["rbxassetid://12181443645"] = {
            Color3.fromRGB(184, 184, 184), 
            0.25
        }, 
        ["rbxassetid://12181448431"] = {
            Color3.fromRGB(198, 166, 91), 
            0.25
        }
    };
    local l_debris_0 = partystuff.dice.debris;
    local _ = TweenInfo.new(0.25);
    diceFX = function(v419) --[[ Line: 1537 ]] --[[ Name: diceFX ]]
        -- upvalues: l_debris_0 (copy), v416 (copy)
        for _ = 1, random(12, 15) do
            local l_Unit_0 = (v419.Position + v3n(random(-10, 10), 6, random(-10, 10)) - v419.Position).Unit;
            local v422 = l_debris_0:Clone();
            v422.Color = v416[v419.MeshId][1];
            v422.Reflectance = v416[v419.MeshId][2] or 0;
            local l_Size_0 = v422.Size;
            v422.Name = "frag";
            v422.CFrame = v419.CFrame * cfa(random() * pi * 4, random() * pi * 4, random() * pi * 4);
            local l_CFrame_1 = v422.CFrame;
            local v425 = v422.CFrame + l_Unit_0 * (0.25 + random() * 0.15);
            v422.Anchored = true;
            v422.Parent = workspace;
            do
                local l_v425_0 = v425;
                coroutine.wrap(function() --[[ Line: 1550 ]]
                    -- upvalues: v422 (copy), l_Size_0 (copy), l_CFrame_1 (copy), l_v425_0 (ref)
                    local v427 = 0;
                    local v428 = 0.2 + random() * 0.2;
                    local v429 = 0;
                    while v427 < 1 do
                        v427 = min(1, v427 + v429 / v428);
                        if v427 > 0.5 then
                            local v430 = (v427 - 0.5) * 2;
                            v422.Size = l_Size_0 * (1 - v430);
                        end;
                        v422.CFrame = l_CFrame_1:Lerp(l_v425_0, v427);
                        l_v425_0 = l_v425_0 * cfa(0.1, 0.1, 0.1) - v3n(0, 0.0075, 0);
                        v429 = step:Wait();
                    end;
                    v422:Destroy();
                end)();
            end;
        end;
    end;
    fireworkBase = partystuff:WaitForChild("firework");
    fColors = {
        Color3.new(1, 0, 0), 
        Color3.new(0, 1, 0), 
        Color3.new(0, 0.3, 1), 
        Color3.new(1, 0, 1), 
        Color3.new(1, 1, 0), 
        Color3.new(0, 1, 1), 
        Color3.new(1, 1, 1)
    };
    Firework = function(v431, v432) --[[ Line: 1571 ]] --[[ Name: Firework ]]
        v432 = v432 or 10;
        local v433 = fireworkBase:Clone();
        v433.CFrame = v431;
        local v434 = fColors[random(1, #fColors)];
        local v435 = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v434), 
            ColorSequenceKeypoint.new(1, v434)
        });
        v433.AFX.Water.Color = v435;
        v433.AFX.P1.Color = v435;
        v433.AFX.Rayssmall.Color = v435;
        v433.Name = "f";
        v433.fireworkWhistle.Volume = random(5, 75) / 100;
        v433.fireworkWhistle.Pitch = 0.97 + random() * 0.12;
        v433.fireworkWhistle:Play();
        v433.Parent = workspace;
        local v436 = CFrame.Angles(0, 0, (math.rad((math.random(0, 359))))) * CFrame.Angles(math.rad((math.random(0, 15))), 0, 0);
        local v437 = v436 * CFrame.new(0, 0, -v432);
        local v438 = 0;
        local v439 = 0;
        local v440 = random(5, 7) / 12;
        while v439 < 1 do
            v439 = min(1, v439 + v438 / v440);
            v433.CFrame = (v431 * v436):Lerp(v431 * v436 * v437, v439);
            v438 = step:Wait();
        end;
        local v441 = v433["firework" .. random(1, 3)];
        v441.Pitch = 0.96 + random() * 0.08;
        v441:Play();
        v433.fireworkCrackle.Volume = random(1, 3) == 1 and 0.8 or 0;
        v433.fireworkCrackle:Play();
        v433.AFX.Water.Enabled = false;
        v433.AFX.P1:Emit(25);
        v433.AFX.Rayssmall:Emit(1);
        task.wait(2);
        v433:Destroy();
    end;
    mapOpen = false;
    mapEnabled = false;
    currentMap = nil;
    Map = function(v442, v443) --[[ Line: 1611 ]] --[[ Name: Map ]]
        local v444 = {};
        local l_HideInMap_0 = partymap:FindFirstChild("HideInMap");
        if l_HideInMap_0 then
            for _, v447 in next, l_HideInMap_0:GetChildren() do
                local l_Value_10 = v447.Value;
                v444[l_Value_10] = {};
                local l_l_Value_10_Descendants_0 = l_Value_10:GetDescendants();
                for _, v451 in next, l_l_Value_10_Descendants_0 do
                    if v451:IsA("BasePart") then
                        v444[l_Value_10][v451] = v451.Transparency;
                        v451.Transparency = 0.95 + v451.Transparency * 0.05;
                    end;
                end;
            end;
        end;
        if v442 and not mapOpen then
            mapOpen = true;
            camerascriptable.Value = true;
            local l_MapArrows_0 = dice.MapArrows;
            local l_markers_0 = l_MapArrows_0.markers;
            for _, v455 in next, l_markers_0:GetChildren() do
                if string.sub(v455.Name, 1, 5) == "cIcon" then
                    v455:Destroy();
                end;
            end;
            local v456 = {};
            local v457 = {};
            local l_crystalIcon_2 = l_markers_0.crystalIcon;
            l_crystalIcon_2.Visible = false;
            for _, v460 in next, partymap.Crystals:GetChildren() do
                local v461 = l_crystalIcon_2:Clone();
                v461.Visible = true;
                v461.Parent = l_markers_0;
                v456[#v456 + 1] = {
                    v460.ref.Value, 
                    v461, 
                    3
                };
            end;
            for _, v463 in next, playing do
                if v463 and v463.Parent then
                    local l_Value_11 = v463.partystuff.colour.Value;
                    local l_Value_12 = v463.partystuff.currentspace.Value;
                    local _ = dolls[v463];
                    local v467 = l_markers_0.pIcon:Clone();
                    v467.marker.BackgroundColor3 = l_Value_11;
                    v467.marker.p1.BackgroundColor3 = Color3.new(l_Value_11.r * 0.687, l_Value_11.g * 0.687, l_Value_11.b * 0.687);
                    v467.marker.p1.blCorner.ImageLabel.ImageColor3 = l_Value_11;
                    v467.marker.p1.brCorner.ImageLabel.ImageColor3 = l_Value_11;
                    v467.marker.p1.tlCorner.ImageLabel.ImageColor3 = l_Value_11;
                    v467.marker.p1.trCorner.ImageLabel.ImageColor3 = l_Value_11;
                    v467.marker.p1.portrait.Thumb.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v463.UserId > 0 and v463.UserId or 2996287) .. "&w=150&h=150";
                    v467.Name = "cIcon" .. v463.Name;
                    v467.Parent = l_markers_0;
                    v457[l_Value_12] = v457[l_Value_12] and v457[l_Value_12] + 1 or 1;
                    v456[#v456 + 1] = {
                        l_Value_12, 
                        v467, 
                        2, 
                        v457[l_Value_12]
                    };
                end;
            end;
            for v468, v469 in next, v456 do
                v456[v468][5] = v457[v469[1]];
            end;
            local v470 = nil;
            local v471 = nil;
            if ismobile then
                l_MapArrows_0.mobileHint.Visible = true;
                local v472 = v2n();
                local v473 = l_MapArrows_0.exit.bckButton.button.MouseButton1Click:Connect(function() --[[ Line: 1678 ]]
                    mapOpen = false;
                end);
                local v474 = nil;
                do
                    local l_v474_0 = v474;
                    if v443 then
                        l_MapArrows_0.mobileHint.Visible = false;
                        l_MapArrows_0.note.Text = "Tap any space to select it...";
                        l_MapArrows_0.note.Visible = true;
                        local v476 = nil;
                        local v477 = RaycastParams.new();
                        v477.FilterType = Enum.RaycastFilterType.Whitelist;
                        v477.FilterDescendantsInstances = {
                            partymap.Spaces
                        };
                        v471 = partystuff.SpaceHighlight:Clone();
                        local l_v477_0 = v477 --[[ copy: 15 -> 35 ]];
                        do
                            local l_v476_0 = v476;
                            l_v474_0 = function(v480) --[[ Line: 1691 ]]
                                -- upvalues: l_v477_0 (copy), l_v476_0 (ref), v471 (ref), l_MapArrows_0 (copy)
                                local v481 = workspace.CurrentCamera:ScreenPointToRay(v480.X, v480.Y);
                                local v482 = workspace:Raycast(v481.Origin, v481.Direction * 2000, l_v477_0);
                                if v482 and v482.Instance and v482.Instance:IsA("MeshPart") and v482.Instance.Parent:IsA("Folder") then
                                    if not IsGemSpace(v482.Instance) then
                                        return;
                                    else
                                        l_v476_0 = v482.Instance;
                                        v471:SetPrimaryPartCFrame(v482.Instance.CFrame);
                                        if l_MapArrows_0.note.Text == "Tap any space to select it..." then
                                            l_MapArrows_0.note.Text = "Tap again to teleport to that space...";
                                            return;
                                        end;
                                    end;
                                else
                                    if l_MapArrows_0.note.Text == "Tap again to teleport to that space..." then
                                        l_MapArrows_0.note.Text = "Tap any space to select it...";
                                    end;
                                    l_v476_0 = nil;
                                    v471:SetPrimaryPartCFrame(cfn());
                                end;
                            end;
                            v471.PrimaryPart.CD.MouseClick:Connect(function() --[[ Line: 1715 ]]
                                -- upvalues: l_v476_0 (ref), l_MapArrows_0 (copy), v470 (ref), l_v474_0 (ref), v471 (ref)
                                if l_v476_0 then
                                    l_MapArrows_0.note.Visible = false;
                                    v470 = l_v476_0;
                                    l_v474_0 = nil;
                                    l_v476_0 = nil;
                                    v471:Destroy();
                                    mapOpen = false;
                                end;
                            end);
                            v471.Parent = partymap;
                        end;
                    end;
                    l_MapArrows_0.left.Visible = false;
                    l_MapArrows_0.right.Visible = false;
                    l_MapArrows_0.up.Visible = false;
                    l_MapArrows_0.down.Visible = false;
                    l_MapArrows_0.Visible = true;
                    local l_mapviewpart_1 = partymap.mapviewpart;
                    local l_Value_13 = l_mapviewpart_1.XRange.Value;
                    local l_Value_14 = l_mapviewpart_1.ZRange.Value;
                    local l_Y_0 = l_mapviewpart_1.Position.Y;
                    local l_Humanoid_4 = dolls[player].Humanoid;
                    local _ = cfn(v3n(camera.CFrame.p.X, l_Y_0, camera.CFrame.p.Z), v3n(camera.CFrame.p.X, l_Y_0, camera.CFrame.p.Z) - cau.CFrame.lookVector);
                    local _ = mouse.ViewSizeY * 0.2;
                    local _ = mouse.ViewSizeY * 0.2;
                    local v491 = v2n();
                    local v492 = l_mapviewpart_1.CFrame:ToObjectSpace(cfn(l_Humanoid_4.Torso.Position.X, l_Y_0, l_Humanoid_4.Torso.Position.Z));
                    v492 = cfn(v492.X, 0, v492.Z);
                    local v493 = true;
                    local l_v472_0 = v472;
                    local l_v472_1 = v472;
                    local v498 = uis.InputBegan:Connect(function(v496, _) --[[ Line: 1747 ]]
                        -- upvalues: v493 (ref), l_v472_0 (ref), l_v472_1 (ref), l_v474_0 (ref)
                        if not false and v496.UserInputType == Enum.UserInputType.Touch then
                            v493 = true;
                            l_v472_0 = v2n(v496.Position.X, v496.Position.Y);
                            l_v472_1 = l_v472_0;
                            if l_v474_0 then
                                l_v474_0(l_v472_1);
                            end;
                        end;
                    end);
                    local v501 = uis.InputEnded:Connect(function(v499, _) --[[ Line: 1759 ]]
                        -- upvalues: v493 (ref)
                        if not false and v499.UserInputType == Enum.UserInputType.Touch then
                            v493 = false;
                        end;
                    end);
                    local v506 = uis.TouchMoved:Connect(function(v502, _) --[[ Line: 1766 ]]
                        -- upvalues: l_v472_1 (ref), l_v474_0 (ref)
                        if not false then
                            local _ = v502.Position - v502.Delta;
                            local _ = v502.Delta;
                            l_v472_1 = v2n(v502.Position.X, v502.Position.Y);
                            if l_v474_0 then
                                l_v474_0(l_v472_1);
                            end;
                        end;
                    end);
                    ts:Create(camera, TweenInfo.new(0.5), {
                        FieldOfView = 50
                    }):Play();
                    local v507 = 1;
                    local _ = 0.025;
                    while mapOpen do
                        config.mapopen.Value = true;
                        v492 = cfn(clamp(v492.X + v491.X * v507, -l_Value_13, l_Value_13), 0, clamp(v492.Z + v491.Y * v507, -l_Value_14, l_Value_14));
                        local v509 = l_mapviewpart_1.CFrame * v492;
                        camera.CFrame = camera.CFrame:Lerp(cfn(v509.p, v509.p - cau.OriginalCFrame.Value.lookVector) * cfa(rad(-33.5), 0, 0), 0.15);
                        updateMapIcons(v456);
                        if v493 then
                            v491 = -(l_v472_1 - l_v472_0) * 0.05;
                        else
                            v491 = v491:Lerp(v472, 0.1);
                        end;
                        v507 = step:Wait() / 0.025;
                    end;
                    v498:Disconnect();
                    v501:Disconnect();
                    v506:Disconnect();
                    v473:Disconnect();
                    if v471 and v471.Parent then
                        v471:Destroy();
                    end;
                end;
            else
                local v510 = l_MapArrows_0.exit.bckButton.button.MouseButton1Down:Connect(function() --[[ Line: 1803 ]]
                    mapOpen = false;
                end);
                local v511 = nil;
                local v512 = nil;
                local v513 = nil;
                local v514 = nil;
                do
                    local l_v511_0, l_v512_0, l_v513_0 = v511, v512, v513;
                    if uis.GamepadEnabled then
                        v514 = uis.InputEnded:Connect(function(v518) --[[ Line: 1811 ]]
                            -- upvalues: l_v511_0 (ref), v470 (ref), l_v512_0 (ref), l_v513_0 (ref)
                            if v518.KeyCode == Enum.KeyCode.ButtonA and l_v511_0 then
                                v470 = l_v511_0;
                                l_v512_0 = nil;
                                l_v511_0 = nil;
                                l_v513_0:Destroy();
                                mapOpen = false;
                            end;
                        end);
                    end;
                    if v443 then
                        l_MapArrows_0.note.Text = if not uis.GamepadEnabled or isXboxPlayer then uis.GamepadEnabled and "Press 'A' to teleport to the selected space..." or "Click any space to teleport to it..." else "Click or press 'A' on a space to teleport to it...";
                        l_MapArrows_0.note.Visible = true;
                        local v519 = nil;
                        local v520 = RaycastParams.new();
                        v520.FilterType = Enum.RaycastFilterType.Whitelist;
                        v520.FilterDescendantsInstances = {
                            partymap.Spaces
                        };
                        l_v513_0 = partystuff.SpaceHighlight:Clone();
                        local l_v520_0 = v520 --[[ copy: 17 -> 34 ]];
                        do
                            local l_v519_0 = v519;
                            l_v512_0 = function(v523) --[[ Line: 1831 ]]
                                -- upvalues: l_MapArrows_0 (copy), l_v520_0 (copy), l_v519_0 (ref), l_v513_0 (ref)
                                if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then
                                    local v524 = workspace.CurrentCamera:ScreenPointToRay(l_MapArrows_0.Cursor.AbsolutePosition.X + 32, l_MapArrows_0.Cursor.AbsolutePosition.Y + 32);
                                    local v525 = workspace:Raycast(v524.Origin, v524.Direction * 2000, l_v520_0);
                                    if v525 and v525.Instance and v525.Instance:IsA("MeshPart") and v525.Instance.Parent:IsA("Folder") then
                                        if IsGemSpace(v525.Instance) then
                                            return;
                                        else
                                            l_v519_0 = v525.Instance;
                                            l_v513_0:SetPrimaryPartCFrame(v525.Instance.CFrame);
                                            return;
                                        end;
                                    else
                                        l_v519_0 = nil;
                                        l_v513_0:SetPrimaryPartCFrame(cfn());
                                        return;
                                    end;
                                else
                                    local v526 = workspace.CurrentCamera:ScreenPointToRay(v523.X, v523.Y);
                                    local v527 = workspace:Raycast(v526.Origin, v526.Direction * 2000, l_v520_0);
                                    if v527 and v527.Instance and v527.Instance:IsA("MeshPart") and v527.Instance.Parent:IsA("Folder") then
                                        if IsGemSpace(v527.Instance) then
                                            return;
                                        else
                                            l_v519_0 = v527.Instance;
                                            l_v513_0:SetPrimaryPartCFrame(v527.Instance.CFrame);
                                            return;
                                        end;
                                    else
                                        l_v519_0 = nil;
                                        l_v513_0:SetPrimaryPartCFrame(cfn());
                                        return;
                                    end;
                                end;
                            end;
                            l_v513_0.PrimaryPart.CD.MouseClick:Connect(function() --[[ Line: 1867 ]]
                                -- upvalues: l_v519_0 (ref), v470 (ref), l_v512_0 (ref), l_v513_0 (ref)
                                if l_v519_0 then
                                    v470 = l_v519_0;
                                    l_v512_0 = nil;
                                    l_v519_0 = nil;
                                    l_v513_0:Destroy();
                                    mapOpen = false;
                                end;
                            end);
                            l_v513_0.Parent = partymap;
                        end;
                    end;
                    gpGuides = {
                        l_MapArrows_0.Cursor
                    };
                    pcGuides = {};
                    if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then
                        l_MapArrows_0.Cursor.Visible = true;
                    else
                        l_MapArrows_0.Cursor.Visible = false;
                    end;
                    l_MapArrows_0.left.Visible = true;
                    l_MapArrows_0.right.Visible = true;
                    l_MapArrows_0.up.Visible = true;
                    l_MapArrows_0.down.Visible = true;
                    l_MapArrows_0.mobileHint.Visible = false;
                    l_MapArrows_0.left.Size = UDim2.new(0, 0, 0, 0);
                    l_MapArrows_0.right.Size = UDim2.new(0, 0, 0, 0);
                    l_MapArrows_0.up.Size = UDim2.new(0, 0, 0, 0);
                    l_MapArrows_0.down.Size = UDim2.new(0, 0, 0, 0);
                    l_MapArrows_0.Visible = true;
                    task.delay(0.2, function() --[[ Line: 1895 ]]
                        -- upvalues: l_MapArrows_0 (copy)
                        ts:Create(l_MapArrows_0.left, TweenInfo.new(0.2), {
                            Size = UDim2.new(0.1, 0, 0.1, 0)
                        }):Play();
                        ts:Create(l_MapArrows_0.right, TweenInfo.new(0.2), {
                            Size = UDim2.new(0.1, 0, 0.1, 0)
                        }):Play();
                        ts:Create(l_MapArrows_0.up, TweenInfo.new(0.2), {
                            Size = UDim2.new(0.1, 0, 0.1, 0)
                        }):Play();
                        ts:Create(l_MapArrows_0.down, TweenInfo.new(0.2), {
                            Size = UDim2.new(0.1, 0, 0.1, 0)
                        }):Play();
                    end);
                    local l_mapviewpart_2 = partymap.mapviewpart;
                    local l_Value_15 = l_mapviewpart_2.XRange.Value;
                    local l_Value_16 = l_mapviewpart_2.ZRange.Value;
                    local l_Y_1 = l_mapviewpart_2.Position.Y;
                    local l_Humanoid_5 = dolls[player].Humanoid;
                    local _ = cfn(v3n(camera.CFrame.p.X, l_Y_1, camera.CFrame.p.Z), v3n(camera.CFrame.p.X, l_Y_1, camera.CFrame.p.Z) - cau.CFrame.lookVector);
                    local l_player_Mouse_0 = player:GetMouse();
                    local v535 = l_player_Mouse_0.ViewSizeY * 0.2;
                    local v536 = l_player_Mouse_0.ViewSizeY * 0.2;
                    local v537 = v2n();
                    local v538 = l_mapviewpart_2.CFrame:ToObjectSpace(cfn(l_Humanoid_5.Torso.Position.X, l_Y_1, l_Humanoid_5.Torso.Position.Z));
                    v538 = cfn(v538.X, 0, v538.Z);
                    local v539 = v2n(l_player_Mouse_0.X, l_player_Mouse_0.Y);
                    local v545 = l_player_Mouse_0.Move:Connect(function() --[[ Line: 1915 ]]
                        -- upvalues: v539 (ref), l_player_Mouse_0 (copy), v537 (ref), v535 (copy), v536 (copy), l_MapArrows_0 (copy)
                        if not uis.GamepadEnabled or player.lastinputtype.Value == "pc" then
                            v539 = v2n(l_player_Mouse_0.X, l_player_Mouse_0.Y);
                            local v540 = v2n(l_player_Mouse_0.ViewSizeX / 2, l_player_Mouse_0.ViewSizeY / 2) - v539;
                            v537 = v2n(-(v540.X < 0 and clamp(v540.X + v535, -v536, 0) or clamp(v540.X - v535, 0, v536)) / 100, -(v540.Y < 0 and clamp(v540.Y + v535, -v536, 0) or clamp(v540.Y - v535, 0, v536)) / 100);
                            local v541 = 0.1 + 0.05 * -clamp(v537.X / 1.6, -1, 0);
                            l_MapArrows_0.left.Size = UDim2.new(v541, 0, v541, 0);
                            local v542 = 0.1 + 0.05 * clamp(v537.X / 1.6, 0, 1);
                            l_MapArrows_0.right.Size = UDim2.new(v542, 0, v542, 0);
                            local v543 = 0.1 + 0.05 * -clamp(v537.Y / 1.6, -1, 0);
                            l_MapArrows_0.up.Size = UDim2.new(v543, 0, v543, 0);
                            local v544 = 0.1 + 0.05 * clamp(v537.Y / 1.6, 0, 1);
                            l_MapArrows_0.down.Size = UDim2.new(v544, 0, v544, 0);
                        end;
                    end);
                    local v551 = uis.InputChanged:Connect(function(v546) --[[ Line: 1930 ]]
                        -- upvalues: v537 (ref), l_MapArrows_0 (copy)
                        if v546.KeyCode == Enum.KeyCode.Thumbstick1 and player.lastinputtype.Value ~= "pc" then
                            v537 = v2n(abs(v546.Position.X) < 0.1 and 0 or v546.Position.X, abs(v546.Position.Y) < 0.1 and 0 or -v546.Position.Y) * 2.5;
                            local v547 = 0.1 + 0.05 * -clamp(v537.X / 1.6, -1, 0);
                            l_MapArrows_0.left.Size = UDim2.new(v547, 0, v547, 0);
                            local v548 = 0.1 + 0.05 * clamp(v537.X / 1.6, 0, 1);
                            l_MapArrows_0.right.Size = UDim2.new(v548, 0, v548, 0);
                            local v549 = 0.1 + 0.05 * -clamp(v537.Y / 1.6, -1, 0);
                            l_MapArrows_0.up.Size = UDim2.new(v549, 0, v549, 0);
                            local v550 = 0.1 + 0.05 * clamp(v537.Y / 1.6, 0, 1);
                            l_MapArrows_0.down.Size = UDim2.new(v550, 0, v550, 0);
                        end;
                    end);
                    ts:Create(camera, TweenInfo.new(0.5), {
                        FieldOfView = 50
                    }):Play();
                    local v552 = 1;
                    local _ = 0.025;
                    while mapOpen do
                        config.mapopen.Value = true;
                        v538 = cfn(clamp(v538.X + v537.X * v552, -l_Value_15, l_Value_15), 0, clamp(v538.Z + v537.Y * v552, -l_Value_16, l_Value_16));
                        local v554 = l_mapviewpart_2.CFrame * v538;
                        camera.CFrame = camera.CFrame:Lerp(cfn(v554.p, v554.p - cau.OriginalCFrame.Value.lookVector) * cfa(rad(-33.5), 0, 0), 0.15);
                        updateMapIcons(v456);
                        if l_v512_0 then
                            l_v512_0(v539);
                        end;
                        v552 = step:Wait() / 0.025;
                    end;
                    v545:Disconnect();
                    v510:Disconnect();
                    v551:Disconnect();
                    if v514 then
                        v514:Disconnect();
                    end;
                    if l_v513_0 and l_v513_0.Parent then
                        l_v513_0:Destroy();
                    end;
                end;
            end;
            coroutine.wrap(function() --[[ Line: 1969 ]]
                -- upvalues: v444 (copy)
                for _, v556 in next, v444 do
                    for v557, v558 in next, v556 do
                        v557.Transparency = v558;
                    end;
                end;
            end)();
            gpGuides = {};
            l_MapArrows_0.Cursor.Visible = false;
            l_MapArrows_0.note.Visible = false;
            l_MapArrows_0.Visible = false;
            camerascriptable.Value = false;
            camera.FieldOfView = 70;
            config.mapopen.Value = false;
            return v470;
        else
            if mapOpen then
                mapOpen = false;
            end;
            return;
        end;
    end;
    config.mapopen:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1988 ]]
        if not config.mapopen.Value then
            mapOpen = false;
        end;
    end);
    if ismobile then
        uis:GetPropertyChangedSignal("ModalEnabled"):Connect(function() --[[ Line: 1995 ]]
            print(uis.ModalEnabled);
        end);
    end;
    coroutine.wrap(function() --[[ Line: 2000 ]]
        uis.ModalEnabled = true;
        if turn.Value then
            RunCam(turn.Value);
        end;
        focused:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 2005 ]]
            print("DEBUG: focused updated to", focused.Value, ", firing RunCam");
            RunCam(turn.Value);
            if not focused.Value then
                UpdateMinimap(focused.Value);
            end;
        end);
        turn:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 2012 ]]
            print("DEBUG: turn updated to", turn.Value, ", firing RunCam");
            RunCam(turn.Value);
        end);
        someoneout:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 2021 ]]
            if focused.Value then
                return;
            elseif not config.running.Value then
                return;
            elseif inround.Value then
                print("DEBUG: someoneout triggered, inround is true, firing RunCam");
                RunCam(turn.Value);
                uis.ModalEnabled = false;
                lOpen = false;
                tGui.Leaderboard.Visible = false;
                tGui.label.Visible = false;
                return;
            else
                uis.ModalEnabled = true;
                if tGui and tGui.Parent then
                    tGui.Leaderboard.Visible = true;
                end;
                if not config.focused.Value and roundon.Value then
                    if oneInround() then
                        print("DEBUG: someoneout triggered, inround is false, oneInround returned true");
                        player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = true;
                        config.focused:GetPropertyChangedSignal("Value"):Wait();
                        player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = false;
                        return;
                    else
                        print("DEBUG: someoneout triggered, inround is false, firing RunCam, no inrounds");
                        RunCam(turn.Value);
                        return;
                    end;
                else
                    print("DEBUG: someoneout triggered, inround is false, firing RunCam, focused or not roundon");
                    RunCam(turn.Value);
                    return;
                end;
            end;
        end);
        inround:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 2059 ]]
            if inround.Value then
                print("DEBUG: inround updated to true, firing RunCam");
                RunCam(turn.Value);
                uis.ModalEnabled = false;
                uis.MouseIconEnabled = true;
                lOpen = false;
                tGui.Leaderboard.Visible = false;
                tGui.label.Visible = false;
                return;
            else
                uis.ModalEnabled = true;
                tGui.Leaderboard.Visible = true;
                tGui.label.Visible = true;
                if not config.focused.Value and roundon.Value then
                    if oneInround() then
                        player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = true;
                        config.focused:GetPropertyChangedSignal("Value"):Wait();
                        player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = false;
                        return;
                    else
                        print("DEBUG: inround changed to false, firing RunCam, no inrounds");
                        RunCam(turn.Value);
                        return;
                    end;
                else
                    print("DEBUG: inround changed to false, firing RunCam, focused or not roundon");
                    RunCam(turn.Value);
                    return;
                end;
            end;
        end);
        player.CharacterAdded:Connect(function(_) --[[ Line: 2096 ]]
            if not config.focused.Value and not inround.Value and roundon.Value then
                if oneInround() then
                    print("DEBUG: Respawned to spectate mode");
                    player:WaitForChild("PlayerGui"):WaitForChild("SpectateGui"):WaitForChild("hideables"):WaitForChild("spectateframe");
                    if oneInround() then
                        player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = true;
                        config.focused:GetPropertyChangedSignal("Value"):Wait();
                        player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = false;
                        return;
                    end;
                else
                    print("DEBUG: character added, firing RunCam, no inrounds");
                    RunCam(turn.Value);
                    return;
                end;
            else
                print("DEBUG: character added, firing RunCam, focused or inround or not roundon");
                RunCam(turn.Value);
            end;
        end);
    end)();
    ccs = {};
    TweenPlayer = function(v560, v561, v562) --[[ Line: 2126 ]] --[[ Name: TweenPlayer ]]
        ccs[v562] = ccs[v562] and ccs[v562] + 1 or 0;
        local v563 = ccs[v562];
        for _ = 1, 30 do
            local v565 = v3n(0, v561.Position.Y - v560.Position.Y, 0);
            v561.CFrame = v561.CFrame:lerp(v560 + v565, 0.2);
            step:Wait();
            if ccs[v562] ~= v563 then
                break;
            end;
        end;
    end;
    delayColor = BrickColor.new("Deep orange");
    ladderColor = BrickColor.new("Really red");
    jumpColor = BrickColor.new("New Yeller");
    pfi = 0;
    Pathfind = function(v566, v567) --[[ Line: 2143 ]] --[[ Name: Pathfind ]]
        local l_Parent_0 = v566.Parent;
        local l_Trusses_0 = v567:FindFirstChild("Trusses");
        if l_Trusses_0 then
            for _, v571 in next, l_Trusses_0:GetChildren() do
                v571.CanCollide = true;
            end;
        end;
        local v572 = 1;
        local l_v567_FirstChild_0 = v567:FindFirstChild((tostring(v572)));
        local v574 = tick();
        local v575 = false;
        local v576 = false;
        pfi = pfi + 1;
        local l_pfi_0 = pfi;
        while not v576 and pfi == l_pfi_0 do
            v566:MoveTo(l_v567_FirstChild_0.Position);
            if l_v567_FirstChild_0:FindFirstChild("wso") then
                ts:Create(v566, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    WalkSpeed = l_v567_FirstChild_0.wso.Value
                }):Play();
            elseif v566.WalkSpeed ~= partymap.WalkingSpeed.Value then
                ts:Create(v566, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    WalkSpeed = partymap.WalkingSpeed.Value
                }):Play();
            end;
            if l_v567_FirstChild_0.BrickColor == ladderColor or l_v567_FirstChild_0.BrickColor == delayColor then
                repeat
                    task.wait(0.05);
                until (v566.Torso.Position - l_v567_FirstChild_0.Position).Magnitude < 5;
                if tick() - v574 >= 30 then
                    print("DEBUG: Time over tolerance in Pathfind func");
                    v575 = true;
                    break;
                elseif pfi ~= l_pfi_0 then
                    warn("PFI LADDER OR DELAY");
                    break;
                end;
            elseif not v566.MoveToFinished:Wait() or tick() - v574 >= 30 then
                print("DEBUG: Not reached or time over tolerance in Pathfind func");
                v575 = true;
                break;
            elseif pfi ~= l_pfi_0 then
                warn("PFI");
                break;
            end;
            local l_tokenSpawn_0 = l_v567_FirstChild_0:FindFirstChild("tokenSpawn");
            local l_ref_0 = l_v567_FirstChild_0:FindFirstChild("ref");
            if l_tokenSpawn_0 and l_ref_0 then
                local l_grabbed_0 = l_tokenSpawn_0:FindFirstChild("grabbed");
                if l_grabbed_0 and not l_grabbed_0.Value then
                    l_grabbed_0.Value = true;
                    coroutine.wrap(DropCluster)(l_ref_0.Value, v566);
                    coroutine.wrap(DisplayCoinAdd)(l_tokenSpawn_0.Value, nil, nil, true);
                    coroutine.wrap(function() --[[ Line: 2203 ]]
                        -- upvalues: l_Parent_0 (copy), l_tokenSpawn_0 (copy)
                        local v581 = camera:WorldToScreenPoint(l_Parent_0.PrimaryPart.Position);
                        local l_AbsoluteSize_0 = player.PlayerGui.GameGui.AbsoluteSize;
                        local l_M_1 = tGui.Miniboard.M;
                        for _ = 1, l_tokenSpawn_0.Value do
                            coroutine.wrap(function() --[[ Line: 2208 ]]
                                -- upvalues: v581 (copy), l_AbsoluteSize_0 (copy), l_M_1 (copy), l_Parent_0 (ref)
                                local v585 = coinImage:Clone();
                                v585.Position = UDim2.new(0, v581.X + (-l_AbsoluteSize_0.X * 0.03 + random() * (l_AbsoluteSize_0.X * 0.06)), 0, v581.Y + (-l_AbsoluteSize_0.X * 0.03 + random() * (l_AbsoluteSize_0.X * 0.06)));
                                v585.Parent = tGui;
                                ts:Create(v585, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                    Size = UDim2.new(0, l_AbsoluteSize_0.X / 40, 0, l_AbsoluteSize_0.X / 40)
                                }):Play();
                                ts:Create(v585, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                    Position = UDim2.new(0, l_M_1.AbsolutePosition.X + l_M_1.AbsoluteSize.X / 2, 0, l_M_1.AbsolutePosition.Y + l_M_1.AbsoluteSize.Y / 2)
                                }):Play();
                                task.wait(0.5);
                                v585:Destroy();
                                local l_amount_0 = tGui.Miniboard.M.Frame.start.coins.ImageLabel.amount;
                                l_amount_0.Text = tonumber(l_amount_0.Text) + 1;
                                local v587 = tGui.coin:Clone();
                                v587.Name = "cc";
                                v587.Pitch = 0.95 + math.random() * 0.1;
                                v587.Parent = l_Parent_0.HumanoidRootPart;
                                v587:Play();
                            end)();
                            task.wait(0.05);
                        end;
                    end)();
                end;
            end;
            if l_v567_FirstChild_0.BrickColor == jumpColor then
                v566.Jump = true;
            elseif l_v567_FirstChild_0.BrickColor == delayColor then
                task.wait(random(33, 44) / 100);
            end;
            v572 = v572 + 1;
            l_v567_FirstChild_0 = v567:FindFirstChild((tostring(v572)));
            if not l_v567_FirstChild_0 then
                v576 = true;
            end;
        end;
        if l_Trusses_0 then
            for _, v589 in next, l_Trusses_0:GetChildren() do
                v589.CanCollide = false;
            end;
        end;
        return v575;
    end;
    cos = math.cos;
    inOutSine = function(v590, v591, v592, v593) --[[ Line: 2254 ]] --[[ Name: inOutSine ]]
        return -v592 / 2 * (cos(pi * v590 / v593) - 1) + v591;
    end;
    min = math.min;
    step = rs.Heartbeat;
    TweenCannon = function(v594, v595, v596) --[[ Line: 2259 ]] --[[ Name: TweenCannon ]]
        local l_CFrame_2 = v594[1].PrimaryPart.CFrame;
        local l_Value_17 = v595[1].Aim.Value;
        local v599 = 0;
        local _ = 0.016666666666666666;
        local v601 = 1;
        local v602 = 0.016666666666666666 / v596;
        while v599 < 1 do
            v599 = min(1, v599 + v602 * v601);
            local v603 = inOutSine(v599, 0, 1, 1);
            v594[1]:SetPrimaryPartCFrame(l_CFrame_2:lerp(v594[2], v603));
            v595[1].Aim.Value = l_Value_17:lerp(v595[2], v603);
            v595[1]:SetPrimaryPartCFrame(cfn(v595[1].PrimaryPart.Position, v595[1].PrimaryPart.Position + v594[1].PrimaryPart.CFrame.lookVector + v3n(0, v595[1].Aim.Value.Y, 0)));
            v601 = step:Wait() / 0.016666666666666666;
        end;
    end;
    lerp = function(v604, v605, v606) --[[ Line: 2273 ]] --[[ Name: lerp ]]
        return v604 + (v605 - v604) * v606;
    end;
    quadBezier = function(v607, v608, v609, v610) --[[ Line: 2276 ]] --[[ Name: quadBezier ]]
        return (1 - v607) ^ 2 * v608 + 2 * (1 - v607) * v607 * v609 + v607 ^ 2 * v610;
    end;
    abs = math.abs;
    sqrt = math.sqrt;
    atan = math.atan;
    sin = math.sin;
    pi = 3.141592653589793;
    GRAVITY = 60;
    grav = v3n(0, GRAVITY, 0);
    pathNum = 0;
    arc = function(v611, v612, v613, v614, v615, v616, v617) --[[ Line: 2287 ]] --[[ Name: arc ]]
        local v618 = RaycastParams.new();
        v618.FilterType = Enum.RaycastFilterType.Whitelist;
        v618.FilterDescendantsInstances = {
            partymap.Obstructions
        };
        local v619 = false;
        raycastParams.FilterDescendantsInstances = {
            partymap.Parts, 
            partymap.Spaces
        };
        v614 = v614 or cfa(0, 0, 0);
        local l_v612_0 = v612;
        local l_v613_0 = v613;
        local v622 = tick();
        local _ = 0.016666666666666666;
        local v624 = 0.016666666666666666;
        while tick() - v622 < 30 do
            v624 = step:Wait();
            if v617 == pathNum then
                local v625 = workspace:Raycast(l_v612_0, l_v613_0 * v624, raycastParams);
                if not v619 then
                    local v626 = workspace:Raycast(l_v612_0, l_v613_0 * v624, v618);
                    if v626 and v626.Instance then
                        v619 = true;
                        local l_TreeFX_0 = partystuff.TreeFX;
                        local v628 = l_TreeFX_0.PE1:Clone();
                        local v629 = l_TreeFX_0.PE2:Clone();
                        local v630 = l_TreeFX_0.PE3:Clone();
                        v630.Enabled = true;
                        v628.Parent = v616;
                        v629.Parent = v616;
                        v628:Emit(random(27, 36));
                        v629:Emit(random(27, 36));
                        task.delay(1, function() --[[ Line: 2316 ]]
                            -- upvalues: v630 (copy), v628 (copy), v629 (copy)
                            v630.Enabled = false;
                            debris:AddItem(v628, 1);
                            debris:AddItem(v629, 1);
                            debris:AddItem(v630, 1);
                        end);
                        local l_Sound_0 = Instance.new("Sound");
                        l_Sound_0.RollOffMinDistance = 30;
                        l_Sound_0.Volume = 1;
                        l_Sound_0.Pitch = 1.25;
                        l_Sound_0.TimePosition = 0.5;
                        l_Sound_0.SoundId = "rbxassetid://1070046405";
                        l_Sound_0.Parent = v616;
                        l_Sound_0:Play();
                        debris:AddItem(l_Sound_0, 3);
                    end;
                end;
                if v625 and v625.Instance then
                    v611.CFrame = cfn(v625.Position, v625.Position + (v615 or l_v613_0)) * v614;
                    return v625.Instance, v625.Position, v625.Normal;
                else
                    l_v613_0 = l_v613_0 - grav * v624;
                    l_v612_0 = l_v612_0 + l_v613_0 * v624;
                    v611.CFrame = cfn(l_v612_0, l_v612_0 + (v615 or l_v613_0)) * v614;
                end;
            else
                break;
            end;
        end;
    end;
    computeLaunchAngle = function(v632, v633, v634) --[[ Line: 2343 ]] --[[ Name: computeLaunchAngle ]]
        local v635 = abs(GRAVITY);
        local v636 = v634 * v634 * v634 * v634 - v635 * (v635 * v632 * v632 + 2 * v633 * v634 * v634);
        if v636 <= 0 then
            return 0.25 * pi;
        else
            local v637 = sqrt(v636);
            local v638 = (v634 * v634 + v637) / (v635 * v632);
            local v639 = (v634 * v634 - v637) / (v635 * v632);
            local v640 = atan(v638);
            local v641 = atan(v639);
            if v640 < v641 then
                return v640;
            else
                return v641;
            end;
        end;
    end;
    flail = nil;
    HandleCannon = function(v642) --[[ Line: 2358 ]] --[[ Name: HandleCannon ]]
        if dice then
            dice.Enabled = false;
        end;
        pathNum = pathNum + 1;
        local l_pathNum_0 = pathNum;
        local l_Tile_0 = v642.Tile;
        local l_Cannon_0 = v642.Cannon;
        local v646 = dolls[v642.plr];
        local l_ccs_0 = ccs;
        l_ccs_0[v646] = l_ccs_0[v646] + 1;
        l_ccs_0 = v646.Humanoid;
        if not l_ccs_0 then
            return;
        else
            local l_HumanoidRootPart_1 = v646:FindFirstChild("HumanoidRootPart");
            if l_ccs_0 and l_HumanoidRootPart_1 and l_ccs_0.Health > 0 then
                local l_Animation_0 = Instance.new("Animation");
                if l_ccs_0.RigType == Enum.HumanoidRigType.R15 then
                    l_Animation_0.AnimationId = "rbxassetid://3622856613";
                else
                    l_Animation_0.AnimationId = "rbxassetid://3622851661";
                end;
                flail = l_ccs_0:LoadAnimation(l_Animation_0);
                ccs[v646] = ccs[v646] and ccs[v646] + 1 or 0;
                l_ccs_0:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
                l_ccs_0.PlatformStand = true;
                local l_MeshPart_0 = l_Cannon_0.Stand.Barrel.MeshPart;
                l_HumanoidRootPart_1.CFrame = l_MeshPart_0.CFrame;
                l_HumanoidRootPart_1.Anchored = true;
                local v651 = {
                    {
                        nil, 
                        camera.CFrame
                    }, 
                    {
                        nil, 
                        l_MeshPart_0.CFrame * CFrame.Angles(0, 3.141592653589793, 0) * cfn(0, 0, 8)
                    }, 
                    {
                        nil, 
                        l_MeshPart_0.CFrame * CFrame.Angles(0, 4.014257279586958, 0.08726646259971647) * cfn(0, 0, 12)
                    }, 
                    {
                        l_HumanoidRootPart_1, 
                        CFrame.Angles(1.7453292519943295, 0.17453292519943295, 0.17453292519943295) * cfn(0, 0, 15)
                    }, 
                    {
                        l_HumanoidRootPart_1, 
                        CFrame.Angles(1.5707963267948966, 0, 0) * cfn(0, 1, 10)
                    }
                };
                local v652 = {
                    Instance.new("NumberValue"), 
                    Instance.new("NumberValue"), 
                    Instance.new("NumberValue"), 
                    Instance.new("NumberValue"), 
                    Instance.new("NumberValue")
                };
                l_Cannon_0.target.CFrame = l_Tile_0.CFrame * cfn(0, 5, 0);
                l_Cannon_0.mid.CFrame = cfn((l_Cannon_0.target.Position + l_HumanoidRootPart_1.Position) / 2, l_Cannon_0.target.Position) * cfn(0, (l_Cannon_0.target.Position - l_HumanoidRootPart_1.Position).Magnitude / 4, 0);
                local v653 = l_Cannon_0:FindFirstChild("power") and l_Cannon_0.power.Value or clamp((l_Cannon_0.target.Position - l_HumanoidRootPart_1.Position).Magnitude / 1.25, 90, 150);
                local function v654() --[[ Line: 2404 ]] --[[ Name: UpdateCharacterCF ]]
                    -- upvalues: l_pathNum_0 (copy), l_HumanoidRootPart_1 (copy), l_MeshPart_0 (copy)
                    if l_pathNum_0 == pathNum then
                        l_HumanoidRootPart_1.CFrame = l_MeshPart_0.CFrame * cfa(-1.5707963267948966, 0, 0);
                        l_HumanoidRootPart_1.Velocity = Vector3.new(0, 0, 0, 0);
                        l_HumanoidRootPart_1.RotVelocity = Vector3.new(0, 0, 0, 0);
                    end;
                end;
                local function _() --[[ Line: 2413 ]] --[[ Name: UpdateCameraCF ]]
                    -- upvalues: v651 (copy), v652 (copy)
                    local v655 = cfn();
                    for v656, v657 in pairs(v651) do
                        if v657[1] then
                            v655 = v655:lerp(v657[1].CFrame * v657[2], v652[v656].Value);
                        else
                            v655 = v655:lerp(v657[2], v652[v656].Value);
                        end;
                    end;
                    camera.CFrame = v655;
                end;
                v652[1].Value = 1;
                rs:BindToRenderStep("CannonArc", Enum.RenderPriority.Camera.Value, v654);
                local v659 = l_MeshPart_0.fuse:clone();
                v659.Name = "nsound";
                v659.Parent = l_MeshPart_0;
                v659:Play();
                local l_Stand_0 = l_Cannon_0.Stand;
                local l_Position_0 = l_Stand_0.Barrel.PrimaryPart.Position;
                local l_CFrame_3 = l_Stand_0.PrimaryPart.CFrame;
                local l_LookVector_0 = l_Stand_0.PrimaryPart.CFrame.LookVector;
                local l_Unit_1 = (Vector3.new(l_Tile_0.Position.X, l_Stand_0.PrimaryPart.Position.Y, l_Tile_0.Position.Z) - l_Stand_0.PrimaryPart.Position).Unit;
                local v665 = l_Tile_0.Position + Vector3.new(0, 2, 0, 0) - l_Position_0;
                local l_y_0 = v665.y;
                v665 = v3n(v665.x, 0, v665.z);
                local l_magnitude_0 = v665.magnitude;
                local l_unit_0 = v665.unit;
                local v669 = computeLaunchAngle(l_magnitude_0, l_y_0, v653);
                local v670 = sin(v669);
                local v671 = cos(v669);
                local v672 = Vector3.new(l_unit_0.x * v671, v670, l_unit_0.z * v671);
                config.camerascriptable.Value = false;
                coroutine.wrap(TweenCannon)({
                    l_Stand_0, 
                    cfn(l_Stand_0.PrimaryPart.Position, l_Stand_0.PrimaryPart.Position + l_Unit_1)
                }, {
                    l_Stand_0.Barrel, 
                    v672
                }, 1.5);
                task.wait(1.8);
                rs:UnbindFromRenderStep("CannonArc");
                spacelookingat.Value = l_Tile_0;
                coroutine.wrap(UpdateFormation)(l_Tile_0, v642.plr, l_Tile_0 == v642.endTile);
                v659:Stop();
                if l_HumanoidRootPart_1.Parent then
                    local v673 = l_MeshPart_0.fire:clone();
                    v673.Name = "nsound";
                    v673.Parent = l_MeshPart_0;
                    v673:Play();
                    local l_Explosion_0 = Instance.new("Explosion");
                    l_Explosion_0.BlastPressure = 0;
                    l_Explosion_0.BlastRadius = 0;
                    l_Explosion_0.Position = l_MeshPart_0.Position;
                    l_Explosion_0.Parent = workspace;
                    local l_PointLight_0 = Instance.new("PointLight");
                    l_PointLight_0.Color = Color3.fromRGB(255, 216, 115);
                    l_PointLight_0.Brightness = 2;
                    l_PointLight_0.Range = 20;
                    l_PointLight_0.Parent = l_MeshPart_0;
                    ts:Create(l_PointLight_0, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();
                    flail:Play();
                    arc(l_HumanoidRootPart_1, l_Position_0, v672 * v653, cfa(-1.5707963267948966, 0, 0), v672, v646.HumanoidRootPart, l_pathNum_0);
                    l_PointLight_0:Destroy();
                    v673:Destroy();
                end;
                v659:Destroy();
                flail:Stop();
                flail = nil;
                if l_HumanoidRootPart_1.Parent then
                    if l_pathNum_0 == pathNum then
                        l_HumanoidRootPart_1.CFrame = cfn(l_HumanoidRootPart_1.Position) * CFrame.Angles(0, math.rad(l_MeshPart_0.Orientation.Y), 0);
                    end;
                    l_HumanoidRootPart_1.Velocity = Vector3.new(0, 0, 0, 0);
                    l_HumanoidRootPart_1.RotVelocity = Vector3.new(0, 0, 0, 0);
                    l_ccs_0.PlatformStand = false;
                    l_HumanoidRootPart_1.Anchored = false;
                    coroutine.wrap(TweenCannon)({
                        l_Stand_0, 
                        l_CFrame_3
                    }, {
                        l_Stand_0.Barrel, 
                        l_LookVector_0
                    }, 0.2);
                else
                    coroutine.wrap(TweenCannon)({
                        l_Stand_0, 
                        l_CFrame_3
                    }, {
                        l_Stand_0.Barrel, 
                        l_LookVector_0
                    }, 3.2);
                end;
            end;
            if dice then
                dice.Enabled = true;
            end;
            return;
        end;
    end;
    holdingLine = nil;
    HandleZipline = function(v676) --[[ Line: 2519 ]] --[[ Name: HandleZipline ]]
        if dice then
            dice.Enabled = false;
        end;
        pathNum = pathNum + 1;
        local l_pathNum_1 = pathNum;
        local l_Tile_1 = v676.Tile;
        local l_Zipline_0 = v676.Zipline;
        local v680 = dolls[v676.plr];
        local l_ccs_1 = ccs;
        l_ccs_1[v680] = l_ccs_1[v680] + 1;
        l_ccs_1 = v680.Humanoid;
        if not l_ccs_1 then
            return;
        else
            local l_HumanoidRootPart_2 = v680:FindFirstChild("HumanoidRootPart");
            if l_ccs_1 and l_HumanoidRootPart_2 and l_ccs_1.Health > 0 then
                local l_Animation_1 = Instance.new("Animation");
                if l_ccs_1.RigType == Enum.HumanoidRigType.R15 then
                    l_Animation_1.AnimationId = "rbxassetid://3622856613";
                else
                    l_Animation_1.AnimationId = "rbxassetid://3622851661";
                end;
                holdingLine = l_ccs_1:LoadAnimation(l_Animation_1);
                ccs[v680] = ccs[v680] and ccs[v680] + 1 or 0;
                l_ccs_1:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
                l_ccs_1.PlatformStand = true;
                spacelookingat.Value = l_Tile_1;
                local l_Angle_0 = l_Zipline_0.Angle;
                local l_Mover_0 = l_Zipline_0.Mover;
                l_Mover_0.PrimaryPart.zipline:Play();
                local l_Dangler_0 = l_Mover_0.Dangler;
                l_Dangler_0:SetPrimaryPartCFrame(l_Mover_0.PrimaryPart.CFrame * cfa(rad(l_Angle_0.Value), 0, 0));
                local l_Line_0 = l_Zipline_0.Line;
                local v688 = l_Line_0.CFrame * CFrame.new(0, 0, l_Line_0.Size.Z / 2);
                local v689 = l_Line_0.CFrame * CFrame.new(0, 0, -l_Line_0.Size.Z / 2);
                local v690 = CFrame.new(0, -l_Dangler_0.Line.Size.Y - v680.yOffset.Value, 0);
                local v691 = 0;
                local _ = 0.016666666666666666;
                local v693 = 1;
                local v694 = 0.016666666666666666 / (l_Line_0.Size.Z / 60);
                while v691 < 1 and l_pathNum_1 == pathNum do
                    v691 = min(1, v691 + v694 * v693);
                    l_Mover_0:SetPrimaryPartCFrame(v688:Lerp(v689, v691));
                    l_ccs_1.RootPart.CFrame = l_Dangler_0.PrimaryPart.CFrame * v690;
                    v693 = step:Wait() / 0.016666666666666666;
                end;
                l_Mover_0.PrimaryPart.zipline:Stop();
                holdingLine:Stop();
                holdingLine = nil;
                if l_HumanoidRootPart_2.Parent then
                    l_HumanoidRootPart_2.Velocity = Vector3.new(0, 0, 0, 0);
                    l_HumanoidRootPart_2.RotVelocity = Vector3.new(0, 0, 0, 0);
                    l_ccs_1.PlatformStand = false;
                    l_HumanoidRootPart_2.Anchored = false;
                end;
                if l_pathNum_1 == pathNum then
                    l_HumanoidRootPart_2.CFrame = cfn(l_Tile_1.Position, l_Tile_1.Position + v3n(l_Tile_1.CFrame.lookVector.X, 0, l_Tile_1.CFrame.lookVector.Z)) * cfn(0, v680.yOffset.Value + l_Tile_1.Size.Y / 2, 0);
                end;
                task.wait(0.4);
                l_Mover_0:SetPrimaryPartCFrame(v688);
            end;
            if dice then
                dice.Enabled = true;
            end;
            return;
        end;
    end;
    ati = 0;
    AnimateTokens = function(v695) --[[ Line: 2590 ]] --[[ Name: AnimateTokens ]]
        local l_PlayerDisplayGui_0 = player.PlayerGui.PlayerDisplayGui;
        if l_PlayerDisplayGui_0 then
            local l_amount_1 = l_PlayerDisplayGui_0.Miniboard.M.Frame.start.coins.ImageLabel.amount;
            local v698 = v695 < 0 and -1 or 1;
            local v699 = abs(v695);
            coroutine.wrap(function() --[[ Line: 2596 ]]
                -- upvalues: v699 (copy), l_amount_1 (copy), v698 (copy)
                for _ = 1, v699 do
                    l_amount_1.Text = tonumber(l_amount_1.Text) + v698;
                    task.wait(0.025);
                end;
            end)();
        end;
    end;
    die = {};
    local v701 = nil;
    do
        local l_v701_0 = v701;
        DisplayCoinAdd = function(v703, v704, v705, v706) --[[ Line: 2633 ]] --[[ Name: DisplayCoinAdd ]]
            -- upvalues: l_v701_0 (ref)
            local v707 = nil;
            if v706 then
                v707 = tGui["coin" .. v703]:Clone();
            elseif v703 > 0 then
                v707 = tGui.goneup:Clone();
                if v704 then
                    local v708 = tGui.riser:Clone();
                    v708.Name = "cc";
                    v708.Pitch = 0.95 + math.random() * 0.1;
                    v708.Parent = tGui;
                    v708:Play();
                    debris:AddItem(v708, 1);
                end;
            else
                v707 = tGui.gonedown:Clone();
                if v704 then
                    local v709 = tGui.downer:Clone();
                    v709.Name = "cc";
                    v709.Pitch = 0.95 + math.random() * 0.1;
                    v709.Parent = tGui;
                    v709:Play();
                    debris:AddItem(v709, 1);
                end;
            end;
            v707.Name = "cc";
            v707.Pitch = 0.95 + math.random() * 0.1;
            v707.Parent = tGui;
            v707:Play();
            debris:AddItem(v707, 1);
            if l_v701_0 and l_v701_0.Parent then
                l_v701_0:Destroy();
            end;
            if v706 then
                return;
            elseif config.camerascriptable.Value or v705 then
                l_v701_0 = tGui.Miniboard.M.Roll:Clone();
                l_v701_0.Name = "t";
                local l_Frame_3 = l_v701_0.Frame;
                local l_Label_0 = l_Frame_3.Label;
                l_Label_0.Text = v703 >= 0 and "+" .. v703 or v703;
                AnimateTokens(v703);
                l_Label_0.Size = UDim2.new(0, 0, 0, 0);
                l_Frame_3.Size = UDim2.new(0, 0, 0, 0);
                l_v701_0.Parent = tGui.Miniboard.M;
                l_v701_0.Visible = true;
                ts:Create(l_Frame_3, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                    Size = UDim2.new(0.75, 0, 0.75, 0)
                }):Play();
                task.wait(0.067);
                ts:Create(l_Label_0, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                    Size = UDim2.new(0.95, 0, 0.95, 0)
                }):Play();
                debris:AddItem(l_v701_0, 2);
                return;
            else
                l_v701_0 = storage.partystuff.TokenBGui:Clone();
                l_v701_0.Adornee = dolls[dicer].PrimaryPart;
                local l_Roll_0 = l_v701_0.Roll;
                local l_Frame_4 = l_Roll_0.Frame;
                local l_Label_1 = l_Frame_4.Label;
                l_Label_1.Text = v703 >= 0 and "+" .. v703 or v703;
                if v703 < 0 then
                    AnimateTokens(v703);
                end;
                l_v701_0.Parent = player.PlayerGui;
                l_Label_1.Size = UDim2.new(0, 0, 0, 0);
                l_Frame_4.Size = UDim2.new(0, 0, 0, 0);
                if not dice or dice.Parent then

                end;
                l_Roll_0.Visible = true;
                ts:Create(l_Roll_0, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Position = UDim2.new(l_Roll_0.Position.X.Scale, 0, l_Roll_0.Position.Y.Scale - 0.025, 0)
                }):Play();
                ts:Create(l_Frame_4, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                    Size = UDim2.new(0.75, 0, 0.75, 0)
                }):Play();
                task.wait(0.067);
                ts:Create(l_Label_1, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                    Size = UDim2.new(0.95, 0, 0.95, 0)
                }):Play();
                debris:AddItem(l_v701_0, 2);
                return;
            end;
        end;
        GetToken = function(_, _) --[[ Line: 2741 ]] --[[ Name: GetToken ]]

        end;
        DropCluster = function(v717, v718) --[[ Line: 2744 ]] --[[ Name: DropCluster ]]
            local _ = v718.Parent;
            local l_TFX_0 = v717.TFX;
            l_TFX_0.Boom:Emit(1);
            l_TFX_0.Flare.Enabled = false;
            local _ = v718.RootPart;
            for _, v723 in next, v717:GetChildren() do
                if v723:IsA("BasePart") then
                    v723.AFX.tbd.Enabled = false;
                    v723.Transparency = 1;
                end;
            end;
        end;
        AddTokens = function(v724, v725) --[[ Line: 2764 ]] --[[ Name: AddTokens ]]
            local v726 = camera:WorldToScreenPoint(v725);
            local l_AbsoluteSize_1 = player.PlayerGui.GameGui.AbsoluteSize;
            local l_M_2 = tGui.Miniboard.M;
            for _ = 1, v724 do
                coroutine.wrap(function() --[[ Line: 2769 ]]
                    -- upvalues: v726 (copy), l_AbsoluteSize_1 (copy), l_M_2 (copy)
                    local v730 = coinImage:Clone();
                    v730.Position = UDim2.new(0, v726.X + (-l_AbsoluteSize_1.X * 0.03 + random() * (l_AbsoluteSize_1.X * 0.06)), 0, v726.Y + (-l_AbsoluteSize_1.X * 0.03 + random() * (l_AbsoluteSize_1.X * 0.06)));
                    v730.Parent = tGui;
                    ts:Create(v730, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Size = UDim2.new(0, l_AbsoluteSize_1.X / 40, 0, l_AbsoluteSize_1.X / 40)
                    }):Play();
                    ts:Create(v730, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Position = UDim2.new(0, l_M_2.AbsolutePosition.X + l_M_2.AbsoluteSize.X / 2, 0, l_M_2.AbsolutePosition.Y + l_M_2.AbsoluteSize.Y / 2)
                    }):Play();
                    task.wait(0.5);
                    v730:Destroy();
                    local l_amount_2 = tGui.Miniboard.M.Frame.start.coins.ImageLabel.amount;
                    l_amount_2.Text = tonumber(l_amount_2.Text) + 1;
                    local v732 = tGui.coin:Clone();
                    v732.Name = "cc";
                    v732.Pitch = 0.95 + math.random() * 0.1;
                    v732.Parent = dolls[dicer].HumanoidRootPart;
                    v732:Play();
                end)();
                task.wait(0.05);
            end;
        end;
        token = partystuff.tok;
        coinImage = partystuff.CoinImage;
        DropTokens = function(v733, v734, v735, v736, v737) --[[ Line: 2791 ]] --[[ Name: DropTokens ]]
            print("physical", v736);
            local v738 = dolls[v734];
            local v739 = v733 < 0;
            if v736 then
                coroutine.wrap(function() --[[ Line: 2795 ]]
                    -- upvalues: v738 (copy), v733 (copy)
                    local v740 = camera:WorldToScreenPoint(v738.PrimaryPart.Position);
                    local l_AbsoluteSize_2 = player.PlayerGui.GameGui.AbsoluteSize;
                    local l_M_3 = tGui.Miniboard.M;
                    for _ = 1, v733 do
                        coroutine.wrap(function() --[[ Line: 2800 ]]
                            -- upvalues: v740 (copy), l_AbsoluteSize_2 (copy), l_M_3 (copy)
                            local v744 = coinImage:Clone();
                            v744.Position = UDim2.new(0, v740.X + (-l_AbsoluteSize_2.X * 0.03 + random() * (l_AbsoluteSize_2.X * 0.06)), 0, v740.Y + (-l_AbsoluteSize_2.X * 0.03 + random() * (l_AbsoluteSize_2.X * 0.06)));
                            v744.Parent = player.PlayerGui.GameGui;
                            ts:Create(v744, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                Size = UDim2.new(0, l_AbsoluteSize_2.X / 40, 0, l_AbsoluteSize_2.X / 40)
                            }):Play();
                            ts:Create(v744, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                Position = UDim2.new(0, l_M_3.AbsolutePosition.X + l_M_3.AbsoluteSize.X / 2, 0, l_M_3.AbsolutePosition.Y + l_M_3.AbsoluteSize.Y / 2)
                            }):Play();
                            task.wait(0.2);
                            ts:Create(v744, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                                ImageTransparency = 1
                            }):Play();
                            task.wait(0.3);
                            v744:Destroy();
                        end)();
                        task.wait(0.05);
                    end;
                end)();
                return;
            else
                for v745 = 1, abs(v733) do
                    local v746 = token:Clone();
                    local l_PrimaryPart_0 = v746.PrimaryPart;
                    local l_BodyVelocity_0 = l_PrimaryPart_0.BodyVelocity;
                    local _ = l_PrimaryPart_0.BodyAngularVelocity;
                    if v739 then
                        l_PrimaryPart_0.AFX.neg.Enabled = true;
                    else
                        l_PrimaryPart_0.AFX.pos.Enabled = true;
                    end;
                    l_PrimaryPart_0.CFrame = v735 and cfn(v735) or v738.PrimaryPart.CFrame;
                    v746.Parent = partymap;
                    l_PrimaryPart_0.Anchored = false;
                    l_PrimaryPart_0.Velocity = v739 and cfa(0, rad(v745 / v733 * 360 + random(-15, 15)), 0).lookVector * random(9, 12) + v3n(0, random(12, 18), 0) or cfa(0, rad(v745 / v733 * 360 + random(-15, 15)), 0).lookVector * random(12, 16) + v3n(0, random(9, 12), 0);
                    l_PrimaryPart_0.RotVelocity = v3n(random(-35, 35), random(-35, 35), random(-35, 35));
                    if v739 then
                        task.delay(random(15, 21) / 10, function() --[[ Line: 2833 ]]
                            -- upvalues: l_PrimaryPart_0 (copy), v746 (copy)
                            l_PrimaryPart_0.Anchored = true;
                            l_PrimaryPart_0.AFX.neg.Enabled = false;
                            ts:Create(l_PrimaryPart_0, TweenInfo.new(0.2), {
                                Size = l_PrimaryPart_0.Size / 20
                            }):Play();
                            debris:AddItem(v746, 1.2);
                        end);
                    else
                        if v737 then
                            local v750 = tGui.magnet:Clone();
                            v750.Name = "cc";
                            v750.Pitch = 0.95 + math.random() * 0.1;
                            v750.Parent = v738;
                            v750:Play();
                            debris:AddItem(v750, 1);
                        end;
                        task.delay(random(7, 14) / 32, function() --[[ Line: 2850 ]]
                            -- upvalues: l_PrimaryPart_0 (copy), v738 (copy), v746 (copy), l_BodyVelocity_0 (copy)
                            l_PrimaryPart_0.CanCollide = false;
                            local v751 = nil;
                            l_PrimaryPart_0.Touched:Connect(function(v752) --[[ Line: 2853 ]]
                                -- upvalues: v751 (ref), v738 (ref), l_PrimaryPart_0 (ref), v746 (ref)
                                if v751 then
                                    return;
                                else
                                    if v752:IsDescendantOf(v738) and v752.Name == "HumanoidRootPart" then
                                        v751 = true;
                                        coroutine.wrap(function() --[[ Line: 2857 ]]
                                            -- upvalues: v738 (ref)
                                            local v753 = camera:WorldToScreenPoint(v738.PrimaryPart.Position);
                                            local l_AbsoluteSize_3 = player.PlayerGui.GameGui.AbsoluteSize;
                                            local l_M_4 = tGui.Miniboard.M;
                                            local v756 = coinImage:Clone();
                                            v756.Position = UDim2.new(0, v753.X + (-l_AbsoluteSize_3.X * 0.03 + random() * (l_AbsoluteSize_3.X * 0.06)), 0, v753.Y + (-l_AbsoluteSize_3.X * 0.03 + random() * (l_AbsoluteSize_3.X * 0.06)));
                                            v756.Parent = tGui;
                                            ts:Create(v756, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                                Size = UDim2.new(0, l_AbsoluteSize_3.X / 40, 0, l_AbsoluteSize_3.X / 40)
                                            }):Play();
                                            ts:Create(v756, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                                Position = UDim2.new(0, l_M_4.AbsolutePosition.X + l_M_4.AbsoluteSize.X / 2, 0, l_M_4.AbsolutePosition.Y + l_M_4.AbsoluteSize.Y / 2)
                                            }):Play();
                                            task.wait(0.2);
                                            task.wait(0.3);
                                            v756:Destroy();
                                            local l_amount_3 = tGui.Miniboard.M.Frame.start.coins.ImageLabel.amount;
                                            l_amount_3.Text = tonumber(l_amount_3.Text) + 1;
                                            local v758 = tGui.coin:Clone();
                                            v758.Name = "cc";
                                            v758.Pitch = 0.95 + math.random() * 0.1;
                                            v758.Parent = v738;
                                            v758:Play();
                                            debris:AddItem(v758, 1);
                                        end)();
                                        l_PrimaryPart_0.AFX.Aura:Emit(1);
                                        local v759 = tGui.coin1:Clone();
                                        v759.Name = "cc";
                                        v759.Pitch = 0.95 + math.random() * 0.1;
                                        v759.Parent = v738;
                                        v759:Play();
                                        debris:AddItem(v759, 1);
                                        l_PrimaryPart_0.AFX.pos.Enabled = false;
                                        ts:Create(l_PrimaryPart_0, TweenInfo.new(0.2), {
                                            Size = l_PrimaryPart_0.Size / 20
                                        }):Play();
                                        debris:AddItem(v746, 1.2);
                                        task.wait(0.2);
                                        l_PrimaryPart_0.Anchored = true;
                                    end;
                                    return;
                                end;
                            end);
                            l_BodyVelocity_0.Velocity = l_PrimaryPart_0.Velocity + v3n(0, random(9, 27), 0);
                            l_BodyVelocity_0.MaxForce = v3n(100000, 100000, 100000);
                            local v760 = v3n(random(-100, 100), random(-100, 100), random(-100, 100));
                            for v761 = 1, 60 do
                                if not l_PrimaryPart_0.Anchored and v746.Parent and v738 and v738.PrimaryPart then
                                    local l_Unit_2 = (v738.PrimaryPart.Position - l_PrimaryPart_0.Position).Unit;
                                    l_BodyVelocity_0.Velocity = l_BodyVelocity_0.Velocity:Lerp(l_Unit_2 * (32 + v761 ^ 1.5), v761 / 30);
                                    l_PrimaryPart_0.RotVelocity = l_PrimaryPart_0.RotVelocity:Lerp(v760, min(1, v761 / 30));
                                    task.wait(0.03333333333333333);
                                else
                                    break;
                                end;
                            end;
                            if not l_PrimaryPart_0.Anchored then
                                v746:Destroy();
                            end;
                        end);
                    end;
                end;
                return;
            end;
        end;
        getPlayerPots = function(v763) --[[ Line: 2918 ]] --[[ Name: getPlayerPots ]]
            local v764 = {};
            for _, v766 in next, v763.partystuff.pots:GetChildren() do
                if v766.Value > 0 then
                    v764[#v764 + 1] = v766.Name;
                end;
            end;
            return v764;
        end;
        checkOnCrystal = function() --[[ Line: 2928 ]] --[[ Name: checkOnCrystal ]]
            for _, v768 in next, partymap.Crystals:GetChildren() do
                local v769 = false;
                for _, v771 in next, playing do
                    if v771 and v771.Parent and IsGemSpace(v771.partystuff.currentspace.Value) and (turn.Value ~= v771 or config.turnstate.Value == "") then
                        v769 = true;
                        break;
                    end;
                end;
                local l_Value_18 = v768.ref.Value;
                if l_Value_18 == player.partystuff.spacelookingat.Value and config.turnstate.Value ~= "" or v769 then
                    yOffsets[l_Value_18] = cfn(0, 5, 0);
                else
                    yOffsets[l_Value_18] = cfn(0, 0, 0);
                end;
            end;
        end;
        playerOnCrystalSpace = function() --[[ Line: 2946 ]] --[[ Name: playerOnCrystalSpace ]]
            local v773 = false;
            for _, v775 in next, playing do
                if v775 and v775.Parent and IsGemSpace(v775.partystuff.currentspace.Value) and (turn.Value ~= v775 or config.turnstate.Value == "") then
                    v773 = true;
                    break;
                end;
            end;
            if IsGemSpace(player.partystuff.spacelookingat.Value) and config.turnstate.Value ~= "" then
                return true;
            else
                return v773;
            end;
        end;
        updateFramePosition = function(v776, v777) --[[ Line: 2962 ]] --[[ Name: updateFramePosition ]]
            task.wait();
            local v778 = nil;
            local v779 = nil;
            v779 = player.PlayerGui.FrontGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 2965 ]]
                -- upvalues: v776 (copy), v778 (ref), v779 (ref), v777 (copy)
                if not v776.Parent then
                    v778:Disconnect();
                    v779:Disconnect();
                    return;
                else
                    local v780, _ = camera:WorldToScreenPoint(v777);
                    v776.Position = UDim2.new(0, v780.X, 0, v780.Y);
                    return;
                end;
            end);
            v778 = camera.Changed:Connect(function() --[[ Line: 2974 ]]
                -- upvalues: v776 (copy), v778 (ref), v779 (ref), v777 (copy)
                if not v776.Parent then
                    v778:Disconnect();
                    v779:Disconnect();
                    return;
                else
                    local v782, _ = camera:WorldToScreenPoint(v777);
                    v776.Position = UDim2.new(0, v782.X, 0, v782.Y);
                    return;
                end;
            end);
        end;
        offsetNP = function(v784, v785, v786) --[[ Line: 2985 ]] --[[ Name: offsetNP ]]
            v784 = (v784 - 1) % 6 + 1;
            if v785 == 1 then
                return v2n();
            else
                if v785 == 2 then
                    if v784 == 1 then
                        return v2n(-v786 / 2, 0);
                    elseif v784 == 2 then
                        return v2n(v786 / 2, 0);
                    end;
                elseif v785 == 3 then
                    if v784 == 1 then
                        return v2n(-v786 / 2, v786 / 2);
                    elseif v784 == 2 then
                        return v2n(v786 / 2, v786 / 2);
                    elseif v784 == 3 then
                        return v2n(0, -v786 / 2);
                    end;
                elseif v785 == 4 then
                    if v784 == 1 then
                        return v2n(-v786 / 2, v786 / 2);
                    elseif v784 == 2 then
                        return v2n(v786 / 2, v786 / 2);
                    elseif v784 == 3 then
                        return v2n(-v786 / 2, -v786 / 2);
                    elseif v784 == 4 then
                        return v2n(v786 / 2, -v786 / 2);
                    end;
                elseif v785 == 5 then
                    if v784 == 1 then
                        return v2n(-v786, v786 / 2);
                    elseif v784 == 2 then
                        return v2n(0, v786 / 2);
                    elseif v784 == 3 then
                        return v2n(v786, v786 / 2);
                    elseif v784 == 4 then
                        return v2n(-v786 / 2, -v786 / 2);
                    elseif v784 == 5 then
                        return v2n(v786 / 2, -v786 / 2);
                    end;
                elseif v785 == 6 then
                    if v784 == 1 then
                        return v2n(-v786, v786 / 2);
                    elseif v784 == 2 then
                        return v2n(0, v786 / 2);
                    elseif v784 == 3 then
                        return v2n(v786, v786 / 2);
                    elseif v784 == 4 then
                        return v2n(-v786, -v786 / 2);
                    elseif v784 == 5 then
                        return v2n(0, -v786 / 2);
                    elseif v784 == 6 then
                        return v2n(v786, -v786 / 2);
                    end;
                elseif v785 == 7 then
                    if v784 == 1 then
                        return v2n(-v786, 0);
                    elseif v784 == 2 then
                        return v2n(0, 0);
                    elseif v784 == 3 then
                        return v2n(v786, 0);
                    elseif v784 == 4 then
                        return v2n(-v786 / 2, -v786);
                    elseif v784 == 5 then
                        return v2n(v786 / 2, -v786);
                    elseif v784 == 6 then
                        return v2n(-v786 / 2, v786);
                    elseif v784 == 7 then
                        return v2n(v786 / 2, v786);
                    end;
                elseif v785 == 8 then
                    if v784 == 1 then
                        return v2n(-v786 - v786 / 2, 0);
                    elseif v784 == 2 then
                        return v2n(-v786 / 2, 0);
                    elseif v784 == 3 then
                        return v2n(v786 / 2, 0);
                    elseif v784 == 4 then
                        return v2n(v786 + v786 / 2, 0);
                    elseif v784 == 5 then
                        return v2n(-v786 / 2, -v786);
                    elseif v784 == 6 then
                        return v2n(v786 / 2, -v786);
                    elseif v784 == 7 then
                        return v2n(-v786 / 2, v786);
                    elseif v784 == 8 then
                        return v2n(v786 / 2, v786);
                    end;
                elseif v785 == 9 then
                    if v784 == 1 then
                        return v2n(-v786, 0);
                    elseif v784 == 2 then
                        return v2n(0, 0);
                    elseif v784 == 3 then
                        return v2n(v786, 0);
                    elseif v784 == 4 then
                        return v2n(-v786, -v786);
                    elseif v784 == 5 then
                        return v2n(0, -v786);
                    elseif v784 == 6 then
                        return v2n(v786, -v786);
                    elseif v784 == 7 then
                        return v2n(-v786, v786);
                    elseif v784 == 8 then
                        return v2n(0, v786);
                    elseif v784 == 9 then
                        return v2n(v786, v786);
                    end;
                elseif v785 == 10 then
                    if v784 == 1 then
                        return v2n(-v786 - v786 / 2, 0);
                    elseif v784 == 2 then
                        return v2n(-v786 / 2, 0);
                    elseif v784 == 3 then
                        return v2n(v786 / 2, 0);
                    elseif v784 == 4 then
                        return v2n(v786 + v786 / 2, 0);
                    elseif v784 == 5 then
                        return v2n(-v786, -v786);
                    elseif v784 == 6 then
                        return v2n(0, -v786);
                    elseif v784 == 7 then
                        return v2n(v786, -v786);
                    elseif v784 == 8 then
                        return v2n(-v786, v786);
                    elseif v784 == 9 then
                        return v2n(0, v786);
                    elseif v784 == 10 then
                        return v2n(v786, v786);
                    end;
                elseif v785 == 11 then
                    if v784 == 1 then
                        return v2n(-v786 - v786 / 2, -v786);
                    elseif v784 == 2 then
                        return v2n(-v786 / 2, -v786);
                    elseif v784 == 3 then
                        return v2n(v786 / 2, -v786);
                    elseif v784 == 4 then
                        return v2n(v786 + v786 / 2, -v786);
                    elseif v784 == 5 then
                        return v2n(-v786, 0);
                    elseif v784 == 6 then
                        return v2n(0, 0);
                    elseif v784 == 7 then
                        return v2n(v786, 0);
                    elseif v784 == 8 then
                        return v2n(-v786 - v786 / 2, v786);
                    elseif v784 == 9 then
                        return v2n(-v786 / 2, v786);
                    elseif v784 == 10 then
                        return v2n(v786 / 2, v786);
                    elseif v784 == 11 then
                        return v2n(v786 + v786 / 2, v786);
                    end;
                elseif v785 == 12 then
                    if v784 == 1 then
                        return v2n(-v786 - v786 / 2, 0);
                    elseif v784 == 2 then
                        return v2n(-v786 / 2, 0);
                    elseif v784 == 3 then
                        return v2n(v786 / 2, 0);
                    elseif v784 == 4 then
                        return v2n(v786 + v786 / 2, 0);
                    elseif v784 == 5 then
                        return v2n(-v786 - v786 / 2, -v786);
                    elseif v784 == 6 then
                        return v2n(-v786 / 2, -v786);
                    elseif v784 == 7 then
                        return v2n(v786 / 2, -v786);
                    elseif v784 == 8 then
                        return v2n(v786 + v786 / 2, -v786);
                    elseif v784 == 9 then
                        return v2n(-v786 - v786 / 2, v786);
                    elseif v784 == 10 then
                        return v2n(-v786 / 2, v786);
                    elseif v784 == 11 then
                        return v2n(v786 / 2, v786);
                    elseif v784 == 12 then
                        return v2n(v786 + v786 / 2, v786);
                    end;
                end;
                return;
            end;
        end;
        nodes = {};
        updateMapIcons = function(v787) --[[ Line: 3169 ]] --[[ Name: updateMapIcons ]]
            local v788 = tGui.AbsoluteSize / 2;
            for _, v790 in next, v787 do
                local v791 = v790[1]:IsA("Model") and v790[1].PrimaryPart or v790[1];
                local v792 = v790[2];
                local v793 = v790[3];
                local v794 = v790[4];
                local v795 = v790[5];
                local v796, _ = camera:WorldToScreenPoint(v791.Position);
                local v798 = v788 - v2n(v796.X, v796.Y);
                if v793 == 1 then
                    local v799 = min(v792.Parent.AbsoluteSize.Y * 0.35, v798.Magnitude);
                    v792.Rotation = deg(atan2(v798.Unit.Y, v798.Unit.X)) + 90;
                    v792.marker.Rotation = -v792.Rotation;
                    v792.arrow.circ.Rotation = -v792.Rotation;
                    local v800 = v788 - v798.Unit * v799;
                    v792.Position = UDim2.new(0, v800.X, 0, v800.Y);
                    if v799 == v792.Parent.AbsoluteSize.Y * 0.35 then
                        v792.arrow.Visible = true;
                        v792.marker.Visible = false;
                    else
                        v792.arrow.Visible = false;
                        v792.marker.Visible = true;
                    end;
                    v792.Visible = true;
                elseif v793 == 2 then
                    local l_Magnitude_0 = v798.Magnitude;
                    v792.Rotation = deg(atan2(v798.Unit.Y, v798.Unit.X)) + 90;
                    v792.marker.Rotation = -v792.Rotation;
                    v792.arrow.circ.Rotation = -v792.Rotation;
                    local v802 = v788 - v798.Unit * l_Magnitude_0;
                    if v794 then
                        v802 = v802 + offsetNP(v794, v795, v792.AbsoluteSize.Y + 0);
                    end;
                    v792.Position = UDim2.new(0, v802.X, 0, v802.Y);
                    v792.arrow.Visible = false;
                    v792.marker.Visible = true;
                    v792.Visible = true;
                elseif v793 == 3 then
                    local v803 = min(v792.Parent.AbsoluteSize.Y * 0.35, v798.Magnitude);
                    v792.Rotation = deg(atan2(v798.Unit.Y, v798.Unit.X)) + 90;
                    v792.marker.Rotation = -v792.Rotation;
                    v792.arrow.circ.Rotation = -v792.Rotation;
                    local v804 = v788 - v798.Unit * v803;
                    v792.Position = UDim2.new(0, v804.X, 0, v804.Y);
                    if v803 == v792.Parent.AbsoluteSize.Y * 0.35 then
                        v792.arrow.Visible = true;
                        v792.marker.Visible = false;
                    else
                        v792.arrow.Visible = false;
                        v792.marker.Visible = false;
                    end;
                    v792.Visible = true;
                end;
            end;
        end;
        talkerGui = partystuff:WaitForChild("TalkerGui");
        currentTalker = nil;
        Talker = function(v805, v806) --[[ Line: 3229 ]] --[[ Name: Talker ]]
            if v805 == "create" then
                local v807 = talkerGui:Clone();
                local l_3D_0 = v807.Frame["3D"];
                v807.Parent = player.PlayerGui;
                currentTalker = require(v807.Frame.Module3D):Attach3D(l_3D_0, v806.talker);
                currentTalker:SetCFrame(cfa(0, rad(-145), 0), cfn());
                currentTalker:SetActive(true);
                local l_Rig_0 = currentTalker.Object3D.Rig;
                local l_animations_0 = l_Rig_0.animations;
                local l_Humanoid_6 = l_Rig_0.Humanoid;
                local v812 = Instance.new("Animator", l_Humanoid_6);
                v812:LoadAnimation(l_animations_0.idle):Play();
                if l_animations_0:FindFirstChild("hold") then
                    v812:LoadAnimation(l_animations_0.hold):Play();
                end;
                if v806.anim then
                    v812:LoadAnimation(l_animations_0[v806.anim]):Play();
                end;
                v807.Frame.Position = UDim2.new(0.5, 0, 1.95, 0);
                l_3D_0.Position = UDim2.new(-0.9, 0, -0.3, 0);
                ts:Create(v807.Frame, TweenInfo.new(0.25), {
                    Position = UDim2.new(0.5, 0, 0.95, 0)
                }):Play();
                ts:Create(l_3D_0, TweenInfo.new(0.25), {
                    Position = UDim2.new(0.1, 0, -0.3, 0)
                }):Play();
                v807.sound:Play();
                return;
            elseif v805 == "anim" and currentTalker then
                local l_3D_1 = player.PlayerGui:WaitForChild("TalkerGui").Frame["3D"];
                local l_Rig_1 = currentTalker.Object3D.Rig;
                local v815 = l_Rig_1.animations[v806.anim];
                l_Rig_1.Humanoid.Animator:LoadAnimation(v815):Play();
                if v806.sound then
                    v806.sound:Play();
                end;
                ts:Create(l_3D_1, TweenInfo.new(0.25), {
                    Size = UDim2.fromScale(1.5, 1.5)
                }):Play();
                local l_Root_0 = currentTalker.Object3D.Rig.LowerTorso.Root;
                ts:Create(l_Root_0, TweenInfo.new(0.25), {
                    C0 = CFrame.new(0, -0.65, 0)
                }):play();
                return;
            elseif v805 == "mini" and currentTalker then
                local l_3D_2 = player.PlayerGui.TalkerGui.Frame["3D"];
                ts:Create(l_3D_2, TweenInfo.new(0.25), {
                    Size = UDim2.fromScale(0.75, 0.75)
                }):Play();
                local l_Root_1 = currentTalker.Object3D.Rig.LowerTorso.Root;
                ts:Create(l_Root_1, TweenInfo.new(0.25), {
                    C0 = l_Root_1 * CFrame.Angles(0, 1, 0)
                }):play();
                return;
            else
                if v805 == "delete" and currentTalker then
                    local l_TalkerGui_0 = player.PlayerGui.TalkerGui;
                    local l_3D_3 = l_TalkerGui_0.Frame["3D"];
                    ts:Create(l_TalkerGui_0.Frame, TweenInfo.new(0.2), {
                        Position = UDim2.new(0.5, 0, 1.95, 0)
                    }):Play();
                    ts:Create(l_3D_3, TweenInfo.new(0.2), {
                        Position = UDim2.new(-0.9, 0, -0.3, 0)
                    }):Play();
                    task.wait(0.2);
                    currentTalker:End();
                    currentTalker = nil;
                    l_TalkerGui_0:Destroy();
                end;
                return;
            end;
        end;
        scrollSpeed = 0.025;
        textGui = partystuff.TextGui;
        newText = nil;
        TalkingDialogue = function(v821, v822, v823, v824) --[[ Line: 3295 ]] --[[ Name: TalkingDialogue ]]
            local v825 = true;
            if newText then
                if not v821 then
                    newText:Destroy();
                    return;
                else
                    v825 = false;
                end;
            elseif not v821 then
                return;
            end;
            if mGui then
                if dicer == player then
                    UpdateMinimap(false);
                else
                    mGui.Minimap.Frame.Visible = false;
                end;
            end;
            newText = textGui:Clone();
            local l_newText_0 = newText;
            newText.Frame.background.BackgroundColor3 = v822 and v822:FindFirstChild("BorderColor") and v822.BorderColor.Value or Color3.fromRGB(127, 127, 127);
            local l_label_0 = newText.Frame.Body.label;
            l_label_0.TextXAlignment = Enum.TextXAlignment.Left;
            l_label_0.Text = v821;
            newText.Frame.Body.Guide.Frame.Label.Text = uis:GetStringForKeyCode(Enum.KeyCode.E);
            newText.Frame.Body.Guide.Visible = false;
            newText.Frame.Body.GuideGamepad.Visible = false;
            if ismobile then
                newText.Frame.Size = UDim2.new(newText.Frame.Size.X.Scale * 1.4, 0, newText.Frame.Size.Y.Scale * 1.4, 0);
            end;
            local v828 = nil;
            v828 = if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then newText.Frame.Body.GuideGamepad else newText.Frame.Body.Guide;
            local v829 = nil;
            local l_3D_4 = newText.Frame["3D"];
            local v831 = nil;
            local v832 = nil;
            local v833 = nil;
            v831 = require(newText.Frame.Module3D):Attach3D(l_3D_4, v822);
            v831:SetCFrame(cfa(0, rad(-145), 0), cfn());
            v831:SetActive(true);
            local l_Rig_2 = v831.Object3D.Rig;
            v832 = l_Rig_2.animations;
            local l_Humanoid_7 = l_Rig_2.Humanoid;
            v833 = Instance.new("Animator", l_Humanoid_7);
            v833:LoadAnimation(v832.idle):Play();
            if v823 then
                l_Rig_2 = v833:LoadAnimation(v832[v823]);
                l_Rig_2:Play();
                l_Humanoid_7 = v832:FindFirstChild("hold");
                if l_Humanoid_7 then
                    local v836 = v833:LoadAnimation(l_Humanoid_7);
                    v836:Play();
                    local l_v836_0 = v836 --[[ copy: 16 -> 25 ]];
                    v829 = l_Rig_2.Ended:Connect(function() --[[ Line: 3364 ]]
                        -- upvalues: v829 (ref), l_v836_0 (copy)
                        v829:Disconnect();
                        l_v836_0:Stop();
                    end);
                end;
            end;
            if v825 then
                newText.Frame.Position = UDim2.new(0.5, 0, 1.95, 0);
                l_3D_4.Position = UDim2.new(-0.9, 0, -0.3, 0);
                ts:Create(newText.Frame, TweenInfo.new(0.25), {
                    Position = UDim2.new(0.5, 0, 0.95, 0)
                }):Play();
                ts:Create(l_3D_4, TweenInfo.new(0.25), {
                    Position = UDim2.new(0.1, 0, -0.3, 0)
                }):Play();
            end;
            newText.Parent = player.PlayerGui;
            newText.sound:Play();
            l_Rig_2 = {
                l_label_0.f1, 
                l_label_0.f2, 
                l_label_0.f3
            };
            if tsc then
                tsc:Disconnect();
            end;
            l_label_0.TextSize = l_Rig_2[1].AbsoluteSize.Y;
            tsc = newText:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 3388 ]]
                -- upvalues: l_label_0 (copy), l_Rig_2 (copy)
                l_label_0.TextSize = l_Rig_2[1].AbsoluteSize.Y;
            end);
            l_Humanoid_7 = #l_Rig_2;
            newText.Parent = player.PlayerGui;
            newText.sound:Play();
            if v822 then

            end;
            for v838 = 1, l_Humanoid_7 do
                l_label_0["f" .. v838].Size = UDim2.new(1, 0, 1 / l_Humanoid_7, 0);
                l_label_0["f" .. v838].Position = UDim2.new(1, 0, v838 / l_Humanoid_7 - 1 / l_Humanoid_7, 0);
            end;
            local v839 = tick() + v824;
            local v840 = nil;
            local v841 = nil;
            local v842 = 0;
            v841 = uis.InputBegan:Connect(function(v843, _) --[[ Line: 3405 ]]
                -- upvalues: v840 (ref), v842 (ref), v841 (ref), l_3D_4 (copy), l_newText_0 (copy), v831 (ref), v829 (ref)
                if v843.KeyCode == Enum.KeyCode.E or v843.KeyCode == Enum.KeyCode.ButtonA or v843.UserInputType == Enum.UserInputType.Touch then
                    if not v840 then
                        v842 = 1;
                        return;
                    elseif v840 then
                        if v841 then
                            v841:Disconnect();
                        end;
                        coms:FireServer("SkippedDialogue");
                        ts:Create(newText.Frame, TweenInfo.new(0.2), {
                            Position = UDim2.new(0.5, 0, 1.95, 0)
                        }):Play();
                        ts:Create(l_3D_4, TweenInfo.new(0.2), {
                            Position = UDim2.new(-0.9, 0, -0.3, 0)
                        }):Play();
                        task.wait(0.2);
                        if l_newText_0 == newText then
                            if v831 then
                                v831:End();
                            end;
                            newText:Destroy();
                            newText = nil;
                            if v829 then
                                v829:Disconnect();
                            end;
                        end;
                    end;
                end;
            end);
            local v845 = 1;
            while v842 < 1 and newText.Parent and not v840 do
                local l_min_0 = min;
                local v847 = 1;
                local v848 = scrollSpeed * v845;
                v842 = l_min_0(v847, v842 + v848);
                for v849 = 1, l_Humanoid_7 do
                    l_label_0["f" .. v849].Size = UDim2.new(1 - clamp(v842 * l_Humanoid_7 - v849 + 1, 0, 1), 0, 1 / l_Humanoid_7, 0);
                end;
                v845 = step:Wait() / 0.025;
            end;
            for v850 = 1, l_Humanoid_7 do
                l_label_0["f" .. v850].Size = UDim2.new(0, 0, 1 / l_Humanoid_7, 0);
            end;
            v840 = true;
            if not ismobile then
                if uis.GamepadEnabled then
                    gpGuides = {
                        newText.Frame.Body.GuideGamepad
                    };
                    pcGuides = {
                        newText.Frame.Body.Guide
                    };
                    v828 = if player.lastinputtype.Value ~= "pc" then newText.Frame.Body.GuideGamepad else newText.Frame.Body.Guide;
                end;
                v828.Visible = true;
            end;
            local v851 = tick();
            task.delay(v839 - v851, function() --[[ Line: 3477 ]]
                -- upvalues: l_newText_0 (copy), v841 (ref), l_3D_4 (copy), v831 (ref), v829 (ref)
                if l_newText_0 == newText and newText.Parent then
                    if v841 then
                        v841:Disconnect();
                    end;
                    if tsc then
                        tsc:Disconnect();
                    end;
                    if mGui then
                        if dicer == player then
                            UpdateMinimap(false);
                        else
                            mGui.Minimap.Frame.Visible = true;
                        end;
                    end;
                    ts:Create(newText.Frame, TweenInfo.new(0.2), {
                        Position = UDim2.new(0.5, 0, 1.95, 0)
                    }):Play();
                    ts:Create(l_3D_4, TweenInfo.new(0.2), {
                        Position = UDim2.new(-0.9, 0, -0.3, 0)
                    }):Play();
                    task.wait(0.2);
                    if l_newText_0 == newText then
                        if v831 then
                            v831:End();
                        end;
                        newText:Destroy();
                        newText = nil;
                        if v829 then
                            v829:Disconnect();
                        end;
                    end;
                end;
            end);
        end;
        Dialogue = function(v852, v853, v854, v855, v856) --[[ Line: 3509 ]] --[[ Name: Dialogue ]]
            local v857 = true;
            if newText then
                newText:Destroy();
                if not v852 then
                    return;
                else
                    v857 = false;
                end;
            elseif not v852 then
                return;
            end;
            if mGui then
                mGui.Minimap.Frame.Visible = false;
            end;
            newText = textGui:Clone();
            local l_newText_1 = newText;
            newText.Frame.background.BackgroundColor3 = v854 and v854:FindFirstChild("BorderColor") and v854.BorderColor.Value or Color3.fromRGB(127, 127, 127);
            local l_label_1 = newText.Frame.Body.label;
            l_label_1.TextXAlignment = Enum.TextXAlignment.Left;
            l_label_1.Text = v852;
            newText.Frame.Body.Guide.Frame.Label.Text = uis:GetStringForKeyCode(Enum.KeyCode.E);
            newText.Frame.Body.Guide.Visible = false;
            newText.Frame.Body.GuideGamepad.Visible = false;
            if ismobile then
                newText.Frame.Size = UDim2.new(newText.Frame.Size.X.Scale * 1.4, 0, newText.Frame.Size.Y.Scale * 1.4, 0);
            end;
            local v860 = nil;
            v860 = if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then newText.Frame.Body.GuideGamepad else newText.Frame.Body.Guide;
            local v861 = {
                l_label_1.f1, 
                l_label_1.f2, 
                l_label_1.f3
            };
            if tsc then
                tsc:Disconnect();
            end;
            l_label_1.TextSize = v861[1].AbsoluteSize.Y;
            tsc = newText:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 3557 ]]
                -- upvalues: l_label_1 (copy), v861 (copy)
                l_label_1.TextSize = v861[1].AbsoluteSize.Y;
            end);
            local v862 = #v861;
            newText.Parent = player.PlayerGui;
            if not v857 or not v855 then

            end;
            if v854 then

            end;
            for v863 = 1, v862 do
                l_label_1["f" .. v863].Size = UDim2.new(1, 0, 1 / v862, 0);
                l_label_1["f" .. v863].Position = UDim2.new(1, 0, v863 / v862 - 1 / v862, 0);
            end;
            local v864 = tick() + v853;
            local v865 = nil;
            local v866 = nil;
            local v867 = 0;
            v866 = uis.InputBegan:Connect(function(v868, _) --[[ Line: 3580 ]]
                -- upvalues: v865 (ref), v867 (ref), v866 (ref), v856 (copy)
                if v868.KeyCode == Enum.KeyCode.E or v868.KeyCode == Enum.KeyCode.ButtonA or v868.UserInputType == Enum.UserInputType.Touch then
                    if not v865 then
                        v867 = 1;
                        return;
                    elseif v865 then
                        if newText then
                            newText:Destroy();
                        end;
                        if v866 then
                            v866:Disconnect();
                        end;
                        coms:FireServer("SkippedDialogue");
                        if v856 and table.find(v856, "end") then
                            Talker("delete");
                        end;
                    end;
                end;
            end);
            local v870 = 1;
            task.spawn(function() --[[ Line: 3607 ]]
                -- upvalues: v854 (copy), v852 (copy), v865 (ref)
                if v854 then
                    local l_foo_0 = partystuff.assets.foo;
                    local l_PlaybackSpeed_0 = l_foo_0.PlaybackSpeed;
                    local v873 = 1;
                    local v874 = {};
                    local l_sounds_0 = v854:FindFirstChild("sounds");
                    if l_sounds_0 then
                        l_sounds_0 = l_sounds_0:GetChildren();
                        for v876, v877 in next, l_sounds_0 do
                            v874[v876] = v877.PlaybackSpeed;
                        end;
                    end;
                    local v878 = nil;
                    for v879 = 1, #v852 / 2 do
                        if not v865 then
                            local v880 = nil;
                            if l_sounds_0 then
                                v873 = (v873 + random(1, #l_sounds_0 - 1) - 1) % #l_sounds_0 + 1;
                                v880 = l_sounds_0[v873];
                            else
                                v880 = l_foo_0;
                            end;
                            local v881 = v880:Clone();
                            v881.Name = "snd";
                            v881.Parent = workspace;
                            debris:AddItem(v881, 0.3333333333333333);
                            if string.sub(v852, v879, v879) == " " then
                                task.wait(random() * 0.07);
                            else
                                if v878 then
                                    v878.Volume = 0;
                                    debris:AddItem(v878, v878.TimeLength / (l_sounds_0 and v874[v873] or l_PlaybackSpeed_0));
                                end;
                                v881.PlaybackSpeed = (l_sounds_0 and v874[v873] or l_PlaybackSpeed_0) + (random() - 0.5) * 0.25;
                                v881:Play();
                            end;
                            task.wait(0.07 + random() * 0.07);
                            v878 = v881;
                        else
                            break;
                        end;
                    end;
                    if v878 then
                        v878.Volume = 0;
                        debris:AddItem(v878, v878.TimeLength / (l_sounds_0 and v874[v873] or l_PlaybackSpeed_0));
                    end;
                end;
            end);
            while v867 < 1 and newText.Parent and not v865 do
                local l_min_1 = min;
                local v883 = 1;
                local v884 = scrollSpeed * v870;
                v867 = l_min_1(v883, v867 + v884);
                for v885 = 1, v862 do
                    l_label_1["f" .. v885].Size = UDim2.new(1 - clamp(v867 * v862 - v885 + 1, 0, 1), 0, 1 / v862, 0);
                end;
                v870 = step:Wait() / 0.025;
            end;
            for v886 = 1, v862 do
                l_label_1["f" .. v886].Size = UDim2.new(0, 0, 1 / v862, 0);
            end;
            v865 = true;
            if ismobile then
                newText.Frame.Body.note.Visible = true;
            else
                if uis.GamepadEnabled then
                    gpGuides = {
                        newText.Frame.Body.GuideGamepad
                    };
                    pcGuides = {
                        newText.Frame.Body.Guide
                    };
                    v860 = if player.lastinputtype.Value ~= "pc" then newText.Frame.Body.GuideGamepad else newText.Frame.Body.Guide;
                end;
                v860.Visible = true;
            end;
            local v887 = tick();
            task.delay(v864 - v887, function() --[[ Line: 3697 ]]
                -- upvalues: l_newText_1 (copy), v866 (ref), v856 (copy)
                if l_newText_1 and l_newText_1.Parent then
                    if newText == l_newText_1 then
                        newText = nil;
                    end;
                    l_newText_1:Destroy();
                    if v866 then
                        v866:Disconnect();
                    end;
                    if tsc then
                        tsc:Disconnect();
                    end;
                    if mGui then
                        mGui.Minimap.Frame.Visible = true;
                    end;
                    if v856 and table.find(v856, "end") then
                        Talker("delete");
                    end;
                end;
            end);
        end;
        dialogueChoiceEnded = false;
        DialogueChoice = function(v888, v889, v890, v891) --[[ Line: 3724 ]] --[[ Name: DialogueChoice ]]
            if newText then
                newText:Destroy();
                if not v888 then
                    dialogueChoiceEnded = true;
                    return;
                end;
            end;
            if mGui then
                if dicer == player then
                    UpdateMinimap(false);
                else
                    mGui.Minimap.Frame.Visible = false;
                end;
            end;
            local v892 = partystuff.barTimer:Clone();
            v892.Parent = player.PlayerGui.GameGui.NotificationBar;
            newText = textGui:Clone();
            local _ = newText;
            local l_label_2 = newText.Frame.Body.label;
            newText.Frame.background.BackgroundColor3 = v890 and v890:FindFirstChild("BorderColor") and v890.BorderColor.Value or Color3.fromRGB(127, 127, 127);
            local l_yes_0 = l_label_2.yes;
            local l_no_0 = l_label_2.no;
            if v891 then
                local v897, v898 = getShortestPathToCrystal_choice(v891);
                if v897 ~= 999 then
                    l_yes_0.crystalIcon.marker.image.num.Text = v897;
                    if v897 <= v898 then
                        l_yes_0.crystalIcon.flare.Visible = true;
                        l_yes_0.crystalIcon.marker.ImageTransparency = 0;
                        task.spawn(function() --[[ Line: 3756 ]]
                            -- upvalues: l_yes_0 (copy)
                            while task.wait(0.5) and l_yes_0 and l_yes_0.Parent do
                                ts:Create(l_yes_0.crystalIcon.flare, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                                    Rotation = l_yes_0.crystalIcon.flare.Rotation + 179
                                }):Play();
                            end;
                        end);
                    end;
                    l_yes_0.crystalIcon.Visible = true;
                end;
                if v898 ~= 999 then
                    l_no_0.crystalIcon.marker.image.num.Text = v898;
                    if v898 <= v897 then
                        l_no_0.crystalIcon.flare.Visible = true;
                        l_no_0.crystalIcon.marker.ImageTransparency = 0;
                        task.spawn(function() --[[ Line: 3769 ]]
                            -- upvalues: l_no_0 (copy)
                            while task.wait(0.5) and l_no_0 and l_no_0.Parent do
                                ts:Create(l_no_0.crystalIcon.flare, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                                    Rotation = l_no_0.crystalIcon.flare.Rotation + 179
                                }):Play();
                            end;
                        end);
                    end;
                    l_no_0.crystalIcon.Visible = true;
                end;
            end;
            l_label_2.TextXAlignment = Enum.TextXAlignment.Center;
            l_label_2.Text = v888;
            newText.Frame.Body.Guide.Frame.Label.Text = uis:GetStringForKeyCode(Enum.KeyCode.E);
            newText.Frame.Body.Guide.Visible = false;
            newText.Frame.Body.GuideGamepad.Visible = false;
            local v899 = {};
            if ismobile then
                newText.Frame.Size = UDim2.new(newText.Frame.Size.X.Scale * 1.4, 0, newText.Frame.Size.Y.Scale * 1.4, 0);
            end;
            local l_GuideGamepad_0 = l_yes_0.GuideGamepad;
            local l_GuideGamepad_1 = l_no_0.GuideGamepad;
            if uis.GamepadEnabled then
                if not l_GuideGamepad_0 then
                    l_GuideGamepad_0 = InputImageLibrary:GetImageLabel(Enum.KeyCode.ButtonA, "Dark");
                    l_GuideGamepad_0.Visible = false;
                    l_GuideGamepad_0.Name = "Frame";
                    l_GuideGamepad_0.AnchorPoint = Vector2.new(0.5, 0.5);
                    l_GuideGamepad_0.SizeConstraint = Enum.SizeConstraint.RelativeYY;
                    l_GuideGamepad_0.Size = UDim2.new(0.5, 0, 0.5, 0);
                    l_GuideGamepad_0.Position = UDim2.new(0.5, 0, 1.3333333333333333, 0);
                    l_GuideGamepad_0.ZIndex = 2;
                    l_GuideGamepad_0.Parent = l_yes_0;
                end;
                if not l_GuideGamepad_1 then
                    l_GuideGamepad_1 = InputImageLibrary:GetImageLabel(Enum.KeyCode.ButtonB, "Dark");
                    l_GuideGamepad_1.Visible = false;
                    l_GuideGamepad_1.Name = "Frame";
                    l_GuideGamepad_1.AnchorPoint = Vector2.new(0.5, 0.5);
                    l_GuideGamepad_1.SizeConstraint = Enum.SizeConstraint.RelativeYY;
                    l_GuideGamepad_1.Size = UDim2.new(0.5, 0, 0.5, 0);
                    l_GuideGamepad_1.Position = UDim2.new(0.5, 0, 1.3333333333333333, 0);
                    l_GuideGamepad_1.ZIndex = 2;
                    l_GuideGamepad_1.Parent = l_no_0;
                end;
                if player.lastinputtype.Value ~= "pc" then
                    v899[1] = l_GuideGamepad_0;
                    v899[2] = l_GuideGamepad_1;
                    l_GuideGamepad_0.Visible = true;
                    l_GuideGamepad_1.Visible = true;
                    l_yes_0.Guide.Visible = false;
                    l_no_0.Guide.Visible = false;
                else
                    v899[1] = l_yes_0.Guide;
                    v899[2] = l_no_0.Guide;
                    l_GuideGamepad_0.Visible = false;
                    l_GuideGamepad_1.Visible = false;
                    l_yes_0.Guide.Visible = true;
                    l_no_0.Guide.Visible = true;
                end;
                pcGuides = {
                    l_yes_0.Guide, 
                    l_no_0.Guide
                };
                gpGuides = {
                    l_GuideGamepad_0, 
                    l_GuideGamepad_1
                };
            elseif ismobile then
                l_yes_0.Guide.Visible = false;
                l_no_0.Guide.Visible = false;
            else
                l_yes_0.Guide.Visible = true;
                l_no_0.Guide.Visible = true;
            end;
            local v902 = {
                l_label_2.f1, 
                l_label_2.f2, 
                l_label_2.f3
            };
            l_label_2.TextSize = v902[1].AbsoluteSize.Y;
            if tsc then
                tsc:Disconnect();
            end;
            tsc = newText:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 3845 ]]
                -- upvalues: l_label_2 (copy), v902 (copy)
                l_label_2.TextSize = v902[1].AbsoluteSize.Y;
            end);
            dialogueChoiceEnded = false;
            local v903 = nil;
            local v904 = nil;
            v903 = l_yes_0.button.MouseButton1Click:Connect(function() --[[ Line: 3850 ]]
                if dialogueChoiceEnded then
                    return;
                else
                    coms:FireServer("Yes");
                    return;
                end;
            end);
            SetupFrameHover(l_yes_0.button, l_yes_0.button.BackgroundColor3, nil, l_yes_0.button);
            l_yes_0.Visible = true;
            v904 = l_no_0.button.MouseButton1Click:Connect(function() --[[ Line: 3856 ]]
                if dialogueChoiceEnded then
                    return;
                else
                    coms:FireServer("No");
                    return;
                end;
            end);
            SetupFrameHover(l_no_0.button, l_no_0.button.BackgroundColor3, nil, l_no_0.button);
            l_no_0.Visible = true;
            local v905 = nil;
            local v906 = nil;
            v905 = uis.InputBegan:Connect(function(v907) --[[ Line: 3863 ]]
                if v907.KeyCode == Enum.KeyCode.ButtonA then
                    if dialogueChoiceEnded then
                        return;
                    else
                        coms:FireServer("Yes");
                        return;
                    end;
                else
                    if v907.KeyCode == Enum.KeyCode.ButtonB then
                        if dialogueChoiceEnded then
                            return;
                        else
                            coms:FireServer("No");
                        end;
                    end;
                    return;
                end;
            end);
            v906 = uis.InputBegan:Connect(function(v908) --[[ Line: 3872 ]]
                if v908.KeyCode == Enum.KeyCode.One then
                    if dialogueChoiceEnded then
                        return;
                    else
                        coms:FireServer("Yes");
                        return;
                    end;
                else
                    if v908.KeyCode == Enum.KeyCode.Two then
                        if dialogueChoiceEnded then
                            return;
                        else
                            coms:FireServer("No");
                        end;
                    end;
                    return;
                end;
            end);
            local v909 = #v902;
            newText.Parent = player.PlayerGui;
            newText.sound:Play();
            for v910 = 1, v909 do
                l_label_2["f" .. v910].Size = UDim2.new(0, 0, 1 / v909, 0);
                l_label_2["f" .. v910].Position = UDim2.new(1, 0, v910 / v909 - 1 / v909, 0);
            end;
            local _ = tick() + v889;
            if not ismobile then
                for _, v913 in next, v899 do
                    v913.Visible = true;
                end;
            end;
            local v914 = tick();
            local v915 = 0;
            repeat
                if v892 then
                    local v916 = min(1, (tick() - v914) / 5);
                    local v917 = 1 - clamp((v916 - 0.5) / 0.5, 0, 1);
                    v892.BackgroundColor3 = Color3.new(1, v917, v917);
                    v892.Size = UDim2.new((1 - v916) * 0.5, 0, 0, ismobile and 4 or 8);
                    local v918 = floor(v916 * 5);
                    if v915 ~= v918 and 5 - v918 <= 5 then
                        v915 = v918;
                        v892.tick:Play();
                    end;
                    step:Wait();
                else
                    task.wait();
                end;
            until dialogueChoiceEnded;
            if v892 then
                v892:Destroy();
            end;
            v903:Disconnect();
            v904:Disconnect();
            tsc:Disconnect();
            if v905 then
                v905:Disconnect();
            end;
            if v906 then
                v906:Disconnect();
            end;
            if mGui then
                if dicer == player then
                    UpdateMinimap(true);
                else
                    mGui.Minimap.Frame.Visible = true;
                end;
            end;
            newText:Destroy();
            l_yes_0.Visible = false;
            l_no_0.Visible = false;
            if l_GuideGamepad_0 then
                l_GuideGamepad_0:Destroy();
            end;
            if l_GuideGamepad_1 then
                l_GuideGamepad_1:Destroy();
            end;
        end;
        Emerge = function(v919, v920) --[[ Line: 3946 ]] --[[ Name: Emerge ]]
            local l_M_5 = tGui.Miniboard.M;
            v919.frozen.Value = false;
            local l_CFrame_4 = v920.Lid.PrimaryPart.CFrame;
            coroutine.wrap(function() --[[ Line: 3954 ]]
                -- upvalues: v920 (copy), l_CFrame_4 (copy)
                local l_Sound_1 = Instance.new("Sound");
                l_Sound_1.Volume = 1;
                l_Sound_1.Name = "open";
                l_Sound_1.SoundId = "rbxassetid://7235771524";
                l_Sound_1.Parent = v920.PrimaryPart;
                l_Sound_1.Pitch = 1 + (random() - 0.5) * 0.05;
                l_Sound_1:Play();
                debris:AddItem(l_Sound_1, 2);
                v920.Lid.MeshPart.CanCollide = false;
                local v924 = 0;
                local _ = 0.016666666666666666;
                local v926 = 1;
                while v924 < 1 do
                    v924 = min(1, v924 + v926 * 0.04761904761904762);
                    v920.Lid:SetPrimaryPartCFrame(l_CFrame_4 * cfa(rad(-155 * easing.outSine(v924, 0, 1, 1)), 0, 0));
                    v926 = step:Wait() / 0.016666666666666666;
                end;
            end)();
            task.wait(0.25);
            pcall(function() --[[ Line: 3973 ]]
                -- upvalues: l_M_5 (copy)
                l_M_5.Frame.background.Portrait.Thumb.ImageColor3 = Color3.new(1, 1, 1);
                l_M_5.Frame.background.Portrait.strike.Visible = false;
            end);
            local l_Sound_2 = Instance.new("Sound");
            l_Sound_2.Volume = 1;
            l_Sound_2.Name = "woosh";
            l_Sound_2.SoundId = "rbxassetid://7235771870";
            l_Sound_2.Parent = partymap;
            l_Sound_2.Pitch = 1 + (random() - 0.5) * 0.05;
            l_Sound_2:Play();
            debris:AddItem(l_Sound_2, 2);
            ts:Create(v919.HumanoidRootPart, TweenInfo.new(0.5), {
                CFrame = cfn(v920.PrimaryPart.Position + Vector3.new(0, 12, 0, 0), v920.PrimaryPart.Position + Vector3.new(0, 12, 0, 0) + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z))
            }):Play();
            task.delay(0.3, function() --[[ Line: 3987 ]]
                -- upvalues: v920 (copy), l_CFrame_4 (copy)
                local l_Sound_3 = Instance.new("Sound");
                l_Sound_3.Volume = 1;
                l_Sound_3.Name = "close";
                l_Sound_3.SoundId = "rbxassetid://7235771367";
                l_Sound_3.Parent = v920.PrimaryPart;
                l_Sound_3.Pitch = 1 + (random() - 0.5) * 0.05;
                l_Sound_3:Play();
                debris:AddItem(l_Sound_3, 2);
                local l_CFrame_5 = v920.Lid.PrimaryPart.CFrame;
                local v930 = 0;
                local _ = 0.016666666666666666;
                local v932 = 1;
                while v930 < 1 do
                    v930 = min(1, v930 + v932 * 0.04761904761904762);
                    local v933 = l_CFrame_5:Lerp(l_CFrame_4, easing.outSine(v930, 0, 1, 1));
                    v920.Lid:SetPrimaryPartCFrame(v933);
                    v932 = step:Wait() / 0.016666666666666666;
                end;
                v920.Lid.MeshPart.CanCollide = true;
            end);
            task.wait(0.5);
            v919.Humanoid:ChangeState(Enum.HumanoidStateType.Freefall);
            v919.HumanoidRootPart.Anchored = false;
            task.wait(0.2);
            coroutine.wrap(TweenPlayer)(cfn(v920.PrimaryPart.Position, v920.PrimaryPart.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) * cfn(0, v919.yOffset.Value + v920.Lid.MeshPart.Size.Y / 2, 0), v919.HumanoidRootPart, v919);
            task.wait(0.5);
        end;
        FreezeDoll = function(v934, v935, v936) --[[ Line: 4015 ]] --[[ Name: FreezeDoll ]]
            if not v934 or not v934.Parent then
                return;
            else
                v934.HumanoidRootPart.Anchored = true;
                v934.HumanoidRootPart.CFrame = v935.PrimaryPart.CFrame * CFrame.new(0, -5, 0);
                v934.frozen.Value = true;
                if v936 and config.camerascriptable.Value then
                    local l_M_6 = tGui.Miniboard.M;
                    l_M_6.Frame.background.Portrait.Thumb.ImageColor3 = Color3.new(0.5, 0.5, 0.5);
                    l_M_6.Frame.background.Portrait.strike.Visible = true;
                    tGui.Died:Play();
                    tGui.death:Play();
                    coroutine.wrap(function() --[[ Line: 4026 ]]
                        local l_CFrame_6 = camera.CFrame;
                        local v939 = 1.0E-11;
                        local v940 = 0.0125;
                        while v940 < 1.0125 do
                            v940 = min(1.0125, v940 + v939 * 0.5998800239952009);
                            local v941 = v940 * 40;
                            local v942 = clamp(v941 % 2, 0, 2);
                            v942 = ((v942 > 1 and 1 - (v942 - 1) or v942) - 0.5) * max(0, 1 - v940) * 4;
                            camera.CFrame = l_CFrame_6 * cfn(v942, 0, 0);
                            v939 = step:Wait();
                        end;
                    end)();
                end;
                return;
            end;
        end;
        getCountToCrystal = function(v943, v944, v945) --[[ Line: 4048 ]] --[[ Name: getCountToCrystal ]]
            v945 = v945 or 1;
            local l_Parent_2 = v943.Parent;
            local v947 = tonumber(v943.Name);
            local v948 = #l_Parent_2:GetChildren();
            for v949 = v947, v948 do
                local v950 = l_Parent_2[tostring(v949)];
                if IsGemSpace(v950) then
                    return v945;
                elseif table.find(v944, v950) then
                    return 999;
                elseif v950.ID.Value == "interaction" and v950.action:FindFirstChild("destination") then
                    v944[#v944 + 1] = l_Parent_2[tostring(v949 - 1)];
                    local v951 = getCountToCrystal(v950.action.destination.Value, v944, v945);
                    local v952 = getCountToCrystal(l_Parent_2[tostring(v949 + 1)], v944, v945);
                    return (min(v951, v952));
                elseif v949 == v948 then
                    if v950.ID.Value == "choice" then
                        v944[#v944 + 1] = l_Parent_2[tostring(v948 - 1)];
                        local v953 = getCountToCrystal(v950.choice1.Value, v944, v945);
                        local v954 = getCountToCrystal(v950.choice2.Value, v944, v945);
                        return (min(v953, v954));
                    elseif v950.ID.Value == "zipline" then
                        return (getCountToCrystal(v950.zipline.Value.LeadsTo.Value, v944, v945));
                    elseif v950.ID.Value == "custom" then
                        return (getCountToCrystal(v950.action.destination.Value, v944, v945));
                    elseif v950:FindFirstChild("LeadsTo") then
                        v945 = v945 + 1;
                        return (getCountToCrystal(v950.LeadsTo.Value, v944, v945));
                    elseif v950.ID.Value == "cannon" then
                        local l_Targets_0 = v950.cannon.Value.Targets;
                        if #l_Targets_0:GetChildren() > 1 then
                            return 999;
                        else
                            local v956 = l_Targets_0:GetChildren()[1];
                            v945 = v945 + 1;
                            return (getCountToCrystal(v956.Value[tostring(v956:GetAttribute("Range").Max)], v944, v945));
                        end;
                    end;
                elseif v950.ID.Value ~= "shop" and v950.ID.Value ~= "interaction" and v950.ID.Value ~= "interactionAdvanced" and v950.ID.Value ~= "zipline" then
                    v945 = v945 + 1;
                end;
            end;
        end;
        getShortestPathToCrystal = function(v957) --[[ Line: 4103 ]] --[[ Name: getShortestPathToCrystal ]]
            local l_Value_19 = v957.choice1.Value;
            local l_Parent_3 = l_Value_19.Parent;
            local l_Value_20 = v957.choice2.Value;
            local l_Parent_4 = l_Value_20.Parent;
            local _ = #l_Parent_3:GetChildren();
            local _ = #l_Parent_4:GetChildren();
            local v964 = {
                999, 
                999
            };
            local v965 = v957.Parent[tostring(tonumber(v957.Name) - 1)];
            local _ = nil;
            for v967, v968 in next, {
                l_Value_19, 
                l_Value_20
            } do
                v964[v967] = getCountToCrystal(v968, {
                    v965
                });
            end;
            return v964[1], v964[2];
        end;
        getShortestPathToCrystal_choice = function(v969) --[[ Line: 4121 ]] --[[ Name: getShortestPathToCrystal_choice ]]
            local l_Parent_5 = v969.Parent;
            local l_Value_21 = v969.action.destination.Value;
            local v972 = l_Parent_5[tostring(tonumber(v969.Name) + 1)];
            local v973 = {
                999, 
                999
            };
            local v974 = l_Parent_5[tostring(tonumber(v969.Name) - 1)];
            for v975, v976 in next, {
                l_Value_21, 
                v972
            } do
                v973[v975] = getCountToCrystal(v976, {
                    v974
                });
            end;
            return v973[1], v973[2];
        end;
        keyCodeLegend = {
            [Enum.KeyCode.One] = 1, 
            [Enum.KeyCode.Two] = 2, 
            [Enum.KeyCode.Three] = 3, 
            [Enum.KeyCode.Four] = 4, 
            [Enum.KeyCode.Five] = 5, 
            [Enum.KeyCode.Six] = 6, 
            [Enum.KeyCode.Seven] = 7, 
            [Enum.KeyCode.Eight] = 8, 
            [Enum.KeyCode.Nine] = 9
        };
        numberLegend = {
            Enum.KeyCode.One, 
            Enum.KeyCode.Two, 
            Enum.KeyCode.Three, 
            Enum.KeyCode.Four, 
            Enum.KeyCode.Five, 
            Enum.KeyCode.Six, 
            Enum.KeyCode.Seven, 
            Enum.KeyCode.Eight, 
            Enum.KeyCode.Nine
        };
        positions = {
            "st", 
            "nd", 
            "rd", 
            "th", 
            "th", 
            "th", 
            "th", 
            "th", 
            "th", 
            "th", 
            "th", 
            "th"
        };
        startingRollers = {};
        dice = nil;
        dicer = nil;
        rolled = nil;
        rollingStopped = nil;
        rollstate = "";
        local v977 = nil;
        local v978 = nil;
        coms.OnClientEvent:Connect(function(v979, v980, v981) --[[ Line: 4180 ]]
            -- upvalues: v977 (ref), v978 (ref)
            print(v979, v980, v981);
            if v979 == "PlayerLeft" then
                if not config.running.Value then
                    return;
                elseif not v980 then
                    warn("DEBUG: PlayerLeft, data is nil");
                    return;
                else
                    local v982 = v980[1];
                    local v983 = v980[2];
                    if config.turnstate.Value ~= "ceremony" then
                        if config.running.Value then
                            if turn.Value == v982 and dice then
                                dice:Destroy();
                                print("Destroyed 2627");
                            end;
                            RunCam();
                            local v984 = nil;
                            if dolls and v982 and dolls[v982] then
                                v984 = dolls[v982];
                            end;
                            if not v984 then
                                warn("DEBUG: PlayerLeft, doll of", v982, "not found");
                            else
                                v984:Destroy();
                            end;
                            local v985 = nil;
                            if hubDolls and v982 and hubDolls[v982] then
                                v985 = hubDolls[v982];
                            end;
                            if not v985 then
                                warn("DEBUG: PlayerLeft, doll of", v982, "not found");
                            else
                                v985:Destroy();
                            end;
                        end;
                        UpdateLeaderboard();
                        if not v983 then
                            NextTurnSoftUpdate();
                            return;
                        end;
                    end;
                end;
            elseif v979 == "FinalGameBoard" then
                spinBoard(workspace.HubMap.billboardRwd, "7279929271");
                return;
            elseif v979 == "UpdateRewardBoard" then
                spinBoard(workspace.HubMap.billboardRwd, util.DieImages[partymap.DieRewardID.Value]);
                return;
            elseif v979 == "DescendBoards" then
                task.spawn(function() --[[ Line: 4233 ]]
                    local l_HubMap_0 = workspace:WaitForChild("HubMap");
                    local l_billboardRwd_0 = l_HubMap_0:WaitForChild("billboardRwd");
                    local v988 = {};
                    for _, v990 in next, l_billboardRwd_0:GetDescendants() do
                        if v990:IsA("BasePart") and v990 ~= l_billboardRwd_0.PrimaryPart then
                            v988[v990] = l_billboardRwd_0.PrimaryPart.CFrame:ToObjectSpace(v990.CFrame);
                        end;
                    end;
                    local l_billboardRnd_0 = l_HubMap_0:WaitForChild("billboardRnd");
                    local v992 = {};
                    for _, v994 in next, l_billboardRnd_0:GetDescendants() do
                        if v994:IsA("BasePart") and v994 ~= l_billboardRnd_0.PrimaryPart then
                            v992[v994] = l_billboardRnd_0.PrimaryPart.CFrame:ToObjectSpace(v994.CFrame);
                        end;
                    end;
                    local l_outBack_0 = easing.outBack;
                    task.delay(0.2, function() --[[ Line: 4250 ]]
                        -- upvalues: l_billboardRnd_0 (copy), l_outBack_0 (copy), v992 (copy)
                        local l_CFrame_7 = l_billboardRnd_0.PrimaryPart.CFrame;
                        local v997 = l_billboardRnd_0.PrimaryPart.CFrame - v3n(0, 20, 0);
                        local v998 = 0;
                        local v999 = 0;
                        while v998 < 1 do
                            v998 = min(1, v998 + v999 / 0.6);
                            local v1000 = l_outBack_0(v998, 0, 1, 1, 2);
                            l_billboardRnd_0.PrimaryPart.CFrame = l_CFrame_7:Lerp(v997, v1000);
                            for v1001, v1002 in next, v992 do
                                v1001.CFrame = l_billboardRnd_0.PrimaryPart.CFrame * v1002;
                            end;
                            v999 = step:Wait();
                        end;
                    end);
                    local l_CFrame_8 = l_billboardRwd_0.PrimaryPart.CFrame;
                    local v1004 = l_billboardRwd_0.PrimaryPart.CFrame - v3n(0, 20, 0);
                    local v1005 = 0;
                    local v1006 = 0;
                    while v1005 < 1 do
                        v1005 = min(1, v1005 + v1006 / 0.6);
                        local v1007 = l_outBack_0(v1005, 0, 1, 1, 2);
                        l_billboardRwd_0.PrimaryPart.CFrame = l_CFrame_8:Lerp(v1004, v1007);
                        for v1008, v1009 in next, v988 do
                            v1008.CFrame = l_billboardRwd_0.PrimaryPart.CFrame * v1009;
                        end;
                        v1006 = step:Wait();
                    end;
                end);
                return;
            elseif v979 == "SpawnTokens" then
                for _, v1011 in next, partymap.Spaces:GetChildren() do
                    for _, v1013 in next, v1011:GetChildren() do
                        local l_pathfind_0 = v1013:FindFirstChild("pathfind");
                        if l_pathfind_0 then
                            local v1015 = nil;
                            local v1016 = nil;
                            for _, v1018 in next, l_pathfind_0.Value:GetChildren() do
                                local l_tokenSpawn_1 = v1018:FindFirstChild("tokenSpawn");
                                if l_tokenSpawn_1 then
                                    v1015 = v1018;
                                    v1016 = l_tokenSpawn_1.Value;
                                    break;
                                end;
                            end;
                            if v1015 then
                                CreateTokenCluster(v1015, v1016);
                            end;
                        end;
                    end;
                end;
                local v1020 = 0;
                local v1021 = cfa(0, 0, rad(-90));
                rs:BindToRenderStep("AnimateTokens", Enum.RenderPriority.Character.Value, function(v1022) --[[ Line: 4303 ]]
                    -- upvalues: v1020 (ref), v1021 (copy)
                    v1020 = v1020 + v1022 * 1.5;
                    for v1023, v1024 in next, toks do
                        local l_Position_1 = v1023.Position;
                        local l_Position_2 = camera.CFrame.Position;
                        l_Position_2 = v3n(l_Position_2.X, l_Position_1.Y, l_Position_2.Z);
                        v1023.CFrame = cfn(l_Position_1, l_Position_1 + (l_Position_2 - l_Position_1).Unit);
                        for _, v1028 in next, v1024 do
                            v1028[1].CFrame = cfn((v1023.CFrame * cfa(0, 0, v1020 * v1028[2]) * v1028[3]).Position) * cfa(0, v1020 * v1028[2] * 4, 0) * v1021;
                        end;
                    end;
                end);
                return;
            elseif v979 == "DialogueMessage" then
                if dice and dice:FindFirstChild("GameFrame") then
                    dice.GameFrame.Visible = false;
                end;
                if v980.talker then
                    if v980.talker.Name == "Eagle" then
                        Dialogue(v980.text, v980.maxTime, v980.talker, true);
                        return;
                    else
                        local v1029 = {};
                        if v980.extra then
                            v1029 = string.split(v980.extra, ",");
                        end;
                        print("currentTalker", currentTalker);
                        if not currentTalker then
                            Talker("create", {
                                talker = v980.talker, 
                                anim = v980.animation
                            });
                        elseif table.find(v1029, "anim") then
                            Talker("anim", {
                                anim = v980.animation
                            });
                        end;
                        Dialogue(v980.text, v980.maxTime, v980.talker, nil, v1029);
                        return;
                    end;
                else
                    Dialogue(v980.text, v980.maxTime);
                    return;
                end;
            elseif v979 == "AddTalker" then
                Talker("create", {
                    talker = v980.talker, 
                    anim = v980.anim
                });
                return;
            elseif v979 == "CloseShop" then
                local _ = easing.outBack;
                local l_inBack_0 = easing.inBack;
                local l_Shop_0 = partymap.Shop;
                local l_Screen_0 = l_Shop_0.Screen;
                local l_ShopModules_0 = l_Shop_0.ShopModules;
                local v1035 = {
                    l_ShopModules_0.ItemA, 
                    l_ShopModules_0.ItemB, 
                    l_ShopModules_0.ItemC, 
                    l_ShopModules_0.ItemD
                };
                for v1036, v1037 in next, v1035 do
                    local l_PrimaryPart_1 = v1037.PrimaryPart;
                    local l_CFrame_9 = l_PrimaryPart_1.CFrame;
                    local v1040 = {};
                    for _, v1042 in next, v1037:GetChildren() do
                        if v1042 ~= l_PrimaryPart_1 then
                            v1040[v1042] = l_PrimaryPart_1.CFrame:ToObjectSpace(v1042.CFrame);
                        end;
                    end;
                    task.delay(0.3 + 0.075 * v1036, function() --[[ Line: 4362 ]]
                        -- upvalues: l_inBack_0 (copy), l_PrimaryPart_1 (copy), l_CFrame_9 (copy), v1040 (copy)
                        local v1043 = 0;
                        local v1044 = 0;
                        while v1043 < 1 do
                            v1043 = min(1, v1043 + v1044 / 0.5);
                            local v1045 = l_inBack_0(v1043, 0, 1, 1, 1.5);
                            l_PrimaryPart_1.CFrame = l_CFrame_9 - v3n(0, 2 * v1045, 0);
                            for v1046, v1047 in next, v1040 do
                                v1046.CFrame = l_PrimaryPart_1.CFrame * v1047;
                            end;
                            v1044 = rStep:Wait();
                        end;
                    end);
                end;
                local l_Value_22 = l_Screen_0.OriginalSize.Value;
                local l_Value_23 = l_Screen_0.OriginalCFrame.Value;
                task.wait(1.2);
                l_Screen_0.sound:Play();
                ts:Create(l_Screen_0, TweenInfo.new(0.9, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = l_Value_22 + v3n(0, 7.8, 0), 
                    CFrame = l_Value_23 - v3n(0, 3.9, 0)
                }):Play();
                task.delay(5, function() --[[ Line: 4382 ]]
                    -- upvalues: l_Shop_0 (copy)
                    local l_ClosedSign_0 = l_Shop_0.ClosedSign;
                    l_ClosedSign_0.CFrame = l_ClosedSign_0.CFrame * cfn(0, -12, 0);
                end);
                l_Shop_0.Open.Value = false;
                if player == dicer then
                    mGui.Minimap.Frame.Visible = true;
                    return;
                end;
            elseif v979 == "NewStock" then
                local l_outBack_2 = easing.outBack;
                local l_inBack_1 = easing.inBack;
                local l_Shop_1 = partymap.Shop;
                local l_Screen_1 = l_Shop_1.Screen;
                local l_ShopModules_1 = l_Shop_1.ShopModules;
                local v1056 = {
                    l_ShopModules_1.ItemA, 
                    l_ShopModules_1.ItemB, 
                    l_ShopModules_1.ItemC, 
                    l_ShopModules_1.ItemD
                };
                local l_Value_24 = l_Screen_1.OriginalSize.Value;
                local l_Value_25 = l_Screen_1.OriginalCFrame.Value;
                task.wait(0.1);
                local _ = {
                    v1056[1].PrimaryPart.ShopUI.Frame, 
                    v1056[2].PrimaryPart.ShopUI.Frame, 
                    v1056[3].PrimaryPart.ShopUI.Frame, 
                    v1056[4].PrimaryPart.ShopUI.Frame
                };
                if not v980.isOpen then
                    for v1060, v1061 in next, v980.stock:GetChildren() do
                        local v1062 = util.Items[v1061.Name];
                        local v1063 = v1056[v1060];
                        local l_PrimaryPart_2 = v1063.PrimaryPart;
                        local l_CFrame_10 = l_PrimaryPart_2.CFrame;
                        local v1066 = {};
                        for _, v1068 in next, v1063:GetChildren() do
                            if v1068 ~= l_PrimaryPart_2 then
                                v1066[v1068] = l_PrimaryPart_2.CFrame:ToObjectSpace(v1068.CFrame);
                            end;
                        end;
                        task.delay(0.05 + 0.075 * v1060, function() --[[ Line: 4424 ]]
                            -- upvalues: l_outBack_2 (copy), l_PrimaryPart_2 (copy), l_CFrame_10 (copy), v1066 (copy)
                            local v1069 = 0;
                            local v1070 = 0;
                            while v1069 < 1 do
                                v1069 = min(1, v1069 + v1070 / 0.6);
                                local v1071 = l_outBack_2(v1069, 0, 1, 1, 5);
                                l_PrimaryPart_2.CFrame = l_CFrame_10 + v3n(0, 2 * v1071, 0);
                                for v1072, v1073 in next, v1066 do
                                    v1072.CFrame = l_PrimaryPart_2.CFrame * v1073;
                                end;
                                v1070 = rStep:Wait();
                            end;
                        end);
                        local l_ShopUI_0 = l_PrimaryPart_2.ShopUI;
                        l_ShopUI_0.Frame.Frame.BackgroundColor3 = v1062.Colour;
                        l_ShopUI_0.Frame.Frame.ImageLabel.amount.Text = v1062.Cost;
                        l_ShopUI_0.Frame.Frame.Frame.stock.Text = v1061.Value;
                        l_ShopUI_0.Frame.Frame.Frame.img.Image = "rbxassetid://" .. v1062.Thumbnail;
                        l_ShopUI_0.Frame.Frame.Frame.Check.Visible = false;
                        l_ShopUI_0.Frame.Frame.overlay.Active = false;
                        l_ShopUI_0.Frame.Frame.overlay.BackgroundTransparency = 1;
                    end;
                    task.wait(0.1);
                    l_Screen_1.sound:Play();
                    ts:Create(l_Screen_1, TweenInfo.new(0.9, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                        Size = l_Value_24, 
                        CFrame = l_Value_25
                    }):Play();
                    return;
                else
                    task.wait(0.3);
                    for v1075, v1076 in next, v980.stock:GetChildren() do
                        local v1077 = util.Items[v1076.Name];
                        local v1078 = v1056[v1075];
                        local l_PrimaryPart_3 = v1078.PrimaryPart;
                        local l_CFrame_11 = l_PrimaryPart_3.CFrame;
                        local v1081 = {};
                        for _, v1083 in next, v1078:GetChildren() do
                            if v1083 ~= l_PrimaryPart_3 then
                                v1081[v1083] = l_PrimaryPart_3.CFrame:ToObjectSpace(v1083.CFrame);
                            end;
                        end;
                        do
                            local l_l_CFrame_11_0 = l_CFrame_11;
                            task.delay(0.075 * v1075, function() --[[ Line: 4464 ]]
                                -- upvalues: l_PrimaryPart_3 (copy), l_inBack_1 (copy), l_l_CFrame_11_0 (ref), v1081 (copy), v1077 (copy), v1076 (copy), l_outBack_2 (copy)
                                local l_ShopUI_1 = l_PrimaryPart_3.ShopUI;
                                local v1086 = l_ShopUI_1.Frame.Frame.Frame.stock.Text ~= "0" and 2 or 0;
                                local v1087 = 0;
                                local v1088 = 0;
                                while v1087 < 1 do
                                    v1087 = min(1, v1087 + v1088 / 0.4);
                                    local v1089 = l_inBack_1(v1087, 0, 1, 1, 1.5);
                                    l_PrimaryPart_3.CFrame = l_l_CFrame_11_0 - v3n(0, v1086 * v1089, 0);
                                    for v1090, v1091 in next, v1081 do
                                        v1090.CFrame = l_PrimaryPart_3.CFrame * v1091;
                                    end;
                                    v1088 = rStep:Wait();
                                end;
                                l_l_CFrame_11_0 = l_PrimaryPart_3.CFrame;
                                l_ShopUI_1.Frame.Frame.BackgroundColor3 = v1077.Colour;
                                l_ShopUI_1.Frame.Frame.ImageLabel.amount.Text = v1077.Cost;
                                l_ShopUI_1.Frame.Frame.Frame.stock.Text = v1076.Value;
                                l_ShopUI_1.Frame.Frame.Frame.img.Image = "rbxassetid://" .. v1077.Thumbnail;
                                l_ShopUI_1.Frame.Frame.Frame.Check.Visible = false;
                                l_ShopUI_1.Frame.Frame.overlay.Active = false;
                                l_ShopUI_1.Frame.Frame.overlay.BackgroundTransparency = 1;
                                local v1092 = 0;
                                local v1093 = 0;
                                while v1092 < 1 do
                                    v1092 = min(1, v1092 + v1093 / 0.6);
                                    local v1094 = l_outBack_2(v1092, 0, 1, 1, 5);
                                    l_PrimaryPart_3.CFrame = l_l_CFrame_11_0 + v3n(0, 2 * v1094, 0);
                                    for v1095, v1096 in next, v1081 do
                                        v1095.CFrame = l_PrimaryPart_3.CFrame * v1096;
                                    end;
                                    v1093 = rStep:Wait();
                                end;
                            end);
                        end;
                    end;
                    return;
                end;
            elseif v979 == "InteractionAdvanced" then
                if v980.act == "cam" then
                    local v1097 = require(v980.space.action);
                    local l_Value_26 = v980.space.action.stuff.Value;
                    local v1099 = l_Value_26:FindFirstChild("campart1") or l_Value_26:FindFirstChild("campart");
                    if v1099 then
                        config.camerascriptable.Value = true;
                        interactioncam_ocamcf = camera.CFrame;
                        if not config.mapopen.Value then
                            ts:Create(camera, TweenInfo.new(0.333), {
                                CFrame = v1099.CFrame
                            }):Play();
                        end;
                    end;
                    if v1097.NPC then
                        local v1100 = v1097.NPC.NPC.NPC.Animator:LoadAnimation(partystuff.animations[v1097.NPC.NPC.NPC.RigType == Enum.HumanoidRigType.R15 and "R15" or "R6"].Wave);
                        local l_v1100_0 = v1100 --[[ copy: 7 -> 57 ]];
                        task.delay(0.3, function() --[[ Line: 4521 ]]
                            -- upvalues: l_v1100_0 (copy)
                            l_v1100_0:Play();
                        end);
                    end;
                    dice.Count.Visible = false;
                    dice.GameFrame.Visible = false;
                    if mGui and dicer == player then
                        UpdateMinimap(false);
                    end;
                    if v980.space.action:FindFirstChild("pointTo") then
                        local v1102 = dolls[v980.plr];
                        local l_Humanoid_8 = v1102.Humanoid;
                        local l_Unit_3 = (v980.space.action.pointTo.Value.Position - l_Humanoid_8.Torso.Position).Unit;
                        TweenPlayer(cfn(v980.space.PrimaryPart.Position, v980.space.PrimaryPart.Position + v3n(l_Unit_3.X, 0, l_Unit_3.Z)) * cfn(0, v1102.yOffset.Value + v980.space.PrimaryPart.Size.Y / 2, 0), l_Humanoid_8.Torso, v1102);
                        return;
                    end;
                elseif v980.act == "end" then
                    if v980.plr == player then
                        dialogueChoiceEnded = true;
                    end;
                    dice.Frame.Visible = false;
                    tGui.Miniboard.M.Ellipses.Visible = false;
                    dollAnims[v980.plr].Thinking:Stop();
                    if not config:FindFirstChild("CAT") then
                        local l_Value_27 = v980.space.action.stuff.Value;
                        if l_Value_27:FindFirstChild("campart1") or l_Value_27:FindFirstChild("campart") then
                            if not config.mapopen.Value then
                                ts:Create(camera, TweenInfo.new(0.333), {
                                    CFrame = interactioncam_ocamcf
                                }):Play();
                                task.wait(0.333);
                            end;
                            config.camerascriptable.Value = config.mapopen.Value;
                        end;
                    else
                        config.camerascriptable.Value = config.mapopen.Value;
                    end;
                    dice.Count.Visible = true;
                    dice.GameFrame.Visible = true;
                    if mGui and dicer == player then
                        UpdateMinimap(true);
                        return;
                    end;
                elseif v980.act == "question" then
                    dollAnims[v980.plr].Thinking:Play();
                    if v980.plr == player then
                        local v1106 = require(v980.space.action);
                        local v1107 = DialogueChoice(v1106["Choice" .. v980.path].Text, v980.timelimit, nil, v980.choiceSpace);
                        if v1107 == true then
                            return;
                        elseif v1107 == false then
                            return;
                        end;
                    elseif config.camerascriptable.Value then
                        tGui.Miniboard.M.Ellipses.Visible = true;
                        return;
                    else
                        dice.Frame.Visible = true;
                        return;
                    end;
                elseif v980.act == "action" then
                    local v1108 = require(v980.space.action);
                    if v980.plr == player then
                        dialogueChoiceEnded = true;
                    else
                        if dice and dice.Parent then
                            dice.Frame.Visible = false;
                        end;
                        tGui.Miniboard.M.Ellipses.Visible = false;
                    end;
                    if v1108["Choice" .. v980.path].Cost then
                        tGui.bought:Play();
                        coroutine.wrap(DisplayCoinAdd)(-v1108["Choice" .. v980.path].Cost);
                    end;
                    dollAnims[v980.plr].Thinking:Stop();
                    local v1109 = dolls[v980.plr];
                    local _ = v1108["Action" .. v980.path](v980.plr, v980.roll, v1109, v980.currentTokens, UpdateFormation, dollAnims, FreezeDoll, TweenPlayer);
                    if mGui and dicer == player then
                        UpdateMinimap(true);
                        return;
                    end;
                end;
            elseif v979 == "Interaction" then
                if v980.act == "cam" then
                    local v1111 = require(v980.space.action);
                    local l_Value_28 = v980.space.action.stuff.Value;
                    local v1113 = l_Value_28:FindFirstChild("campart1") or l_Value_28:FindFirstChild("campart");
                    if v1113 then
                        config.camerascriptable.Value = true;
                        interactioncam_ocamcf = camera.CFrame;
                        if not config.mapopen.Value then
                            ts:Create(camera, TweenInfo.new(0.333), {
                                CFrame = v1113.CFrame
                            }):Play();
                        end;
                    end;
                    if v1111.NPC then
                        local v1114 = v1111.NPC.NPC.NPC.Animator:LoadAnimation(partystuff.animations[v1111.NPC.NPC.NPC.RigType == Enum.HumanoidRigType.R15 and "R15" or "R6"].Wave);
                        local l_v1114_0 = v1114 --[[ copy: 7 -> 56 ]];
                        task.delay(0.3, function() --[[ Line: 4629 ]]
                            -- upvalues: l_v1114_0 (copy)
                            l_v1114_0:Play();
                        end);
                    end;
                    dice.Count.Visible = false;
                    dice.GameFrame.Visible = false;
                    if mGui then
                        if dicer == player then
                            UpdateMinimap(false);
                        else
                            mGui.Minimap.Frame.Visible = false;
                        end;
                    end;
                    if v980.space.action:FindFirstChild("pointTo") and v980.space.action.pointTo.Value then
                        local v1116 = dolls[v980.plr];
                        local l_Humanoid_9 = v1116.Humanoid;
                        local l_Unit_4 = (v980.space.action.pointTo.Value.Position - l_Humanoid_9.Torso.Position).Unit;
                        TweenPlayer(cfn(v980.space.PrimaryPart.Position, v980.space.PrimaryPart.Position + v3n(l_Unit_4.X, 0, l_Unit_4.Z)) * cfn(0, v1116.yOffset.Value + v980.space.PrimaryPart.Size.Y / 2, 0), l_Humanoid_9.Torso, v1116);
                        return;
                    end;
                elseif v980.act == "end" then
                    if v980.plr == player then
                        dialogueChoiceEnded = true;
                    end;
                    dice.Frame.Visible = false;
                    tGui.Miniboard.M.Ellipses.Visible = false;
                    dollAnims[v980.plr].Thinking:Stop();
                    if not config:FindFirstChild("CAT") then
                        local l_Value_29 = v980.space.action.stuff.Value;
                        if l_Value_29:FindFirstChild("campart1") or l_Value_29:FindFirstChild("campart") then
                            if not config.mapopen.Value then
                                ts:Create(camera, TweenInfo.new(0.333), {
                                    CFrame = interactioncam_ocamcf
                                }):Play();
                                task.wait(0.333);
                            end;
                            config.camerascriptable.Value = config.mapopen.Value;
                        end;
                    else
                        config.camerascriptable.Value = config.mapopen.Value;
                    end;
                    dice.Count.Visible = true;
                    dice.GameFrame.Visible = true;
                    if mGui then
                        if dicer == player then
                            UpdateMinimap(true);
                            return;
                        else
                            mGui.Minimap.Frame.Visible = true;
                            return;
                        end;
                    end;
                elseif v980.act == "question" then
                    dollAnims[v980.plr].Thinking:Play();
                    if v980.plr == player then
                        local v1120 = require(v980.space.action);
                        local v1121 = DialogueChoice(v1120.Choice.Text, v980.timelimit, nil, v980.choiceSpace);
                        if v1121 == true then
                            return;
                        elseif v1121 == false then
                            return;
                        end;
                    elseif config.camerascriptable.Value then
                        tGui.Miniboard.M.Ellipses.Visible = true;
                        return;
                    else
                        dice.Frame.Visible = true;
                        return;
                    end;
                elseif v980.act == "action" then
                    local v1122 = require(v980.space.action);
                    if v980.plr == player then
                        dialogueChoiceEnded = true;
                    else
                        if dice and dice.Parent then
                            dice.Frame.Visible = false;
                        end;
                        tGui.Miniboard.M.Ellipses.Visible = false;
                    end;
                    if v1122.Choice.Cost then
                        tGui.bought:Play();
                        coroutine.wrap(DisplayCoinAdd)(-v1122.Choice.Cost);
                    end;
                    dollAnims[v980.plr].Thinking:Stop();
                    local v1123 = dolls[v980.plr];
                    local _ = v1122.Action(v980.plr, v980.roll, v1123, v980.currentTokens, UpdateFormation, dollAnims, FreezeDoll, TweenPlayer);
                    if mGui and dicer == player then
                        UpdateMinimap(true);
                        return;
                    end;
                elseif v980.act == "consequence" then
                    local v1125 = require(v980.space.action);
                    if v980.plr == player then
                        dialogueChoiceEnded = true;
                    else
                        if dice and dice.Parent then
                            dice.Frame.Visible = false;
                        end;
                        tGui.Miniboard.M.Ellipses.Visible = false;
                    end;
                    dollAnims[v980.plr].Thinking:Stop();
                    local v1126 = dolls[v980.plr];
                    local _ = v1125.Consequence.Action(v980.plr, v980.roll, v1126, v980.currentTokens, UpdateFormation, dollAnims, FreezeDoll, TweenPlayer, nil, nil, DisplayCoinAdd, tGui);
                    if mGui and dicer == player then
                        UpdateMinimap(true);
                        return;
                    end;
                end;
            elseif v979 == "Pathfind" then
                if not v980.plr then
                    warn("DEBUG: Pathfind, data.plr is nil");
                    return;
                else
                    local v1128 = dolls[v980.plr];
                    local l_Humanoid_10 = v1128.Humanoid;
                    if not v980.spacesMoved then
                        print("DEBUG: Pathfind, data.spacesMoved is nil");
                        return;
                    else
                        pcall(function() --[[ Line: 4752 ]]
                            dice.Count.Visible = true;
                            dice.GameFrame.Visible = true;
                        end);
                        config.camerascriptable.Value = false;
                        local l_BoolValue_0 = Instance.new("BoolValue");
                        l_BoolValue_0.Name = "CAT";
                        l_BoolValue_0.Parent = config;
                        pathNum = pathNum + 1;
                        ccs[v1128] = ccs[v1128] + 1;
                        local l_pathNum_2 = pathNum;
                        local v1132 = v980.tCS or v980.plr.partystuff.currentspace.Value;
                        v1132 = v1132:IsA("Model") and v1132.PrimaryPart or v1132;
                        local v1133 = v980.spacesMoved[#v980.spacesMoved];
                        v1133 = v1133:IsA("Model") and v1133.PrimaryPart or v1133;
                        l_Humanoid_10.Torso.CFrame = v1132.CFrame + v3n(0, v1128.yOffset.Value + v1132.Size.Y / 2, 0);
                        pcall(function() --[[ Line: 4768 ]]
                            -- upvalues: v980 (copy)
                            dice.Count.Frame.Core.Label.Text = v980.cRoll;
                            dice.Count.Frame.Core.Label.Visible = false;
                            dice.GameFrame["3D"].ImageLabel.Image = numIds[v980.cRoll];
                        end);
                        local l_v1132_0 = v1132;
                        local v1135 = tick();
                        local v1136 = 0;
                        for _, v1138 in next, v980.spacesMoved do
                            local v1139 = false;
                            if l_v1132_0:IsA("MeshPart") and l_v1132_0.ID.Value == "green" and table.find(v980.potsUsing, "Coins") then
                                DropTokens(3, v980.plr, nil, nil, true);
                            end;
                            local v1140 = false;
                            if v1138:IsA("BasePart") and v1138.ID.Value ~= "zipline" then
                                v1140 = true;
                                local v1141 = coroutine.wrap(UpdateFormation);
                                local l_v1138_0 = v1138;
                                local l_plr_0 = v980.plr;
                                local v1144 = false;
                                if v1138 == v1133 then
                                    v1144 = not table.find(v980.potsUsing, "Thief");
                                end;
                                v1141(l_v1138_0, l_plr_0, v1144);
                                v1136 = v1136 + 1;
                            end;
                            if l_v1132_0:IsA("BasePart") then
                                coroutine.wrap(UpdateFormation)(l_v1132_0, nil, nil, v980.plr, 0.6);
                            end;
                            player.partystuff.spacelookingat.Value = v1138;
                            if l_v1132_0.Parent:IsA("Folder") and l_v1132_0:FindFirstChild("LeadsTo") or l_v1132_0.Parent:FindFirstChild("LeadsTo") then
                                local l_v1138_FirstChild_0 = v1138:FindFirstChild("pathfind_" .. (l_v1132_0.Parent:IsA("Folder") and l_v1132_0.Parent.Name or l_v1132_0.Parent.Parent.Name));
                                if l_v1138_FirstChild_0 then
                                    v1139 = Pathfind(l_Humanoid_10, l_v1138_FirstChild_0.Value);
                                end;
                            elseif v1138:FindFirstChild("pathfind") then
                                v1139 = Pathfind(l_Humanoid_10, v1138.pathfind.Value);
                            elseif v1138:FindFirstChild("cannon") then

                            end;
                            if not dice or not dice.Parent then
                                l_Humanoid_10.Torso.CFrame = cfn(v1133.Position, v1133.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) + v3n(0, v1128.yOffset.Value + v1133.Size.Y / 2, 0);
                                return;
                            else
                                l_v1132_0 = v1138;
                                l_Humanoid_10:MoveTo((v1138:IsA("Model") and v1138.PrimaryPart or v1138).Position);
                                if l_Humanoid_10.WalkSpeed ~= partymap.WalkingSpeed.Value then
                                    ts:Create(l_Humanoid_10, TweenInfo.new(0.4), {
                                        WalkSpeed = partymap.WalkingSpeed.Value
                                    }):Play();
                                end;
                                local v1146 = l_Humanoid_10.MoveToFinished:Wait();
                                if not dice or not dice.Parent then
                                    l_Humanoid_10.Torso.CFrame = cfn(v1133.Position, v1133.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) + v3n(0, v1128.yOffset.Value + v1133.Size.Y / 2, 0);
                                    return;
                                else
                                    local v1147 = tonumber(dice.Count.Frame.Core.Label.Text);
                                    if v1140 and v1147 then
                                        local v1148 = v1147 - 1;
                                        dice.Count.Frame.Core.Label.Text = v1148;
                                        dice.GameFrame["3D"].ImageLabel.Image = numIds[v1148] or "";
                                        local l_Sound_4 = Instance.new("Sound");
                                        l_Sound_4.Volume = 0.2;
                                        l_Sound_4.Name = "tick";
                                        l_Sound_4.SoundId = "rbxassetid://7235771795";
                                        l_Sound_4.Parent = partymap;
                                        l_Sound_4.Pitch = 1 + (random() - 0.5) * 0.05;
                                        l_Sound_4:Play();
                                        debris:AddItem(l_Sound_4, 2);
                                        if dice.Count.Frame.Core.Label.Text == "0" then
                                            dice.Count.Frame.Core.Label.Text = "";
                                            print("Destroyed 2775");
                                        end;
                                    end;
                                    if not v1146 or tick() - v1135 >= 60 then
                                        if dice and dice.Parent then
                                            break;
                                        else
                                            break;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        if tick() - v1135 < 60 then
                            coroutine.wrap(TweenPlayer)(cfn(v1133.Position, v1133.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) * cfn(0, v1128.yOffset.Value + v1133.Size.Y / 2, 0), l_Humanoid_10.Torso, v1128);
                            coms:FireServer(v979);
                        elseif l_pathNum_2 == pathNum then
                            l_Humanoid_10.Torso.CFrame = cfn(v1133.Position, v1133.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) + v3n(0, v1128.yOffset.Value + v1133.Size.Y / 2, 0);
                            dice.Count.Frame.Core.Label.Text = "";
                            print("Destroyed 2798");
                            dice.GameFrame["3D"].ImageLabel.Image = "";
                        end;
                        l_BoolValue_0:Destroy();
                        return;
                    end;
                end;
            elseif v979 == "SnapToTile" then
                if not v980.plr then
                    warn("DEBUG: SnapToTile, data.plr is nil");
                    return;
                else
                    local v1150 = dolls[v980.plr];
                    local l_Humanoid_11 = v1150.Humanoid;
                    if not v980.tile then
                        print("DEBUG: SnapToTile, data.tile is nil");
                        return;
                    else
                        l_Humanoid_11.Torso.CFrame = cfn(v980.tile.Position, v980.tile.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) + v3n(0, v1150.yOffset.Value + v980.tile.Size.Y / 2, 0);
                        print("Snapped to tile");
                        return;
                    end;
                end;
            elseif v979 == "ShowRound" then
                Dialogue();
                if v980 == config.settings.gameturns.Value then
                    coroutine.wrap(spinBoard)(workspace.HubMap.billboardRnd, "Final Round!");
                else
                    coroutine.wrap(spinBoard)(workspace.HubMap.billboardRnd, "Round " .. v980 .. " of " .. config.settings.gameturns.Value);
                end;
                local v1152 = false;
                if v980 ~= config.settings.gameturns.Value then

                end;
                task.wait(3);
                task.wait(3);
                v1152 = true;
                return;
            elseif v979 == "SetLookingAt" then
                spacelookingat.Value = v980;
                return;
            elseif v979 == "Choice" then
                dice.Enabled = false;
                local l_Arrow_0 = v980.Tile.choice1.Arrow;
                local l_Arrow_1 = v980.Tile.choice2.Arrow;
                cg1 = partystuff.ArrowGui:Clone();
                if l_Arrow_0.MeshId == "rbxassetid://10843563905" then
                    cg1.CFrame = l_Arrow_0.CFrame * cfa(rad(90), 0, rad(-90)) * cfn(0.9, 0, 1);
                else
                    cg1.CFrame = l_Arrow_0.CFrame * cfn(1.8, 0, 1);
                end;
                cg1.Size = Vector3.new();
                cg1.key.Frame.Size = UDim2.new(0, 0, 0, 0);
                cg1.Parent = partymap;
                cg2 = partystuff.ArrowGui:Clone();
                if l_Arrow_1.MeshId == "rbxassetid://10843563905" then
                    cg2.CFrame = l_Arrow_1.CFrame * cfa(rad(90), 0, rad(-90)) * cfn(0.9, 0, 1);
                else
                    cg2.CFrame = l_Arrow_1.CFrame * cfn(1.8, 0, 1);
                end;
                cg2.Size = Vector3.new();
                cg2.key.Frame.Size = UDim2.new(0, 0, 0, 0);
                cg2.key.Frame.Frame.Label.Text = "2";
                cg2.Parent = partymap;
                choiceDone = nil;
                pcGuides = {};
                gpGuides = {};
                local v1155 = nil;
                if v980.plr == player then
                    v1155 = partystuff.barTimer:Clone();
                    v1155.Parent = player.PlayerGui.GameGui.NotificationBar;
                    local v1156, v1157 = getShortestPathToCrystal(v980.Tile);
                    if v1156 ~= 999 then
                        cg1.crystal.crystalIcon.marker.image.num.Text = v1156;
                        if v1156 <= v1157 then
                            cg1.crystal.crystalIcon.flare.Visible = true;
                            cg1.crystal.crystalIcon.marker.ImageTransparency = 0;
                            task.spawn(function() --[[ Line: 5010 ]]
                                while task.wait(0.5) and cg1 and cg1.Parent do
                                    ts:Create(cg1.crystal.crystalIcon.flare, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                                        Rotation = cg1.crystal.crystalIcon.flare.Rotation + 179
                                    }):Play();
                                end;
                            end);
                        end;
                        cg1.crystal.Enabled = true;
                    else
                        cg1.crystal.Enabled = false;
                    end;
                    if v1157 ~= 999 then
                        cg2.crystal.crystalIcon.marker.image.num.Text = v1157;
                        if v1157 <= v1156 then
                            cg2.crystal.crystalIcon.flare.Visible = true;
                            cg2.crystal.crystalIcon.marker.ImageTransparency = 0;
                            task.spawn(function() --[[ Line: 5025 ]]
                                while task.wait(0.5) and cg2 and cg2.Parent do
                                    ts:Create(cg2.crystal.crystalIcon.flare, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                                        Rotation = cg2.crystal.crystalIcon.flare.Rotation + 179
                                    }):Play();
                                end;
                            end);
                        end;
                        cg2.crystal.Enabled = true;
                    else
                        cg2.crystal.Enabled = false;
                    end;
                    cg1MD = Instance.new("ClickDetector");
                    cg1MD.MaxActivationDistance = 100000;
                    cg1MD.Parent = cg1;
                    cg2MD = Instance.new("ClickDetector");
                    cg2MD.MaxActivationDistance = 100000;
                    cg2MD.Parent = cg2;
                    if uis.GamepadEnabled then
                        if player.lastinputtype.Value ~= "pc" then
                            cg2.key.Frame.Visible = false;
                            cg1.key.Frame.Visible = false;
                            cg1.key.GuideGamepadLeft.Visible = true;
                            cg2.key.GuideGamepadRight.Visible = true;
                        else
                            cg2.key.Frame.Visible = true;
                            cg1.key.Frame.Visible = true;
                            cg1.key.GuideGamepadLeft.Visible = false;
                            cg2.key.GuideGamepadRight.Visible = false;
                        end;
                        pcGuides = {
                            cg2.key.Frame, 
                            cg1.key.Frame
                        };
                        gpGuides = {
                            cg1.key.GuideGamepadLeft, 
                            cg2.key.GuideGamepadRight
                        };
                    elseif ismobile then
                        cg2.key.Frame.Visible = false;
                        cg1.key.Frame.Visible = false;
                    end;
                    ts:Create(cg1, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                        CFrame = cg1.CFrame * cfn(3.3, 0, 0), 
                        Size = Vector3.new(6.300000190734863, 6.300000190734863, 0.3499999940395355, 0)
                    }):Play();
                    ts:Create(cg1.key.Frame, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                        Size = UDim2.new(0.25, 0, 0.25, 0)
                    }):Play();
                    task.wait(0.05);
                    ts:Create(cg2, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                        CFrame = cg2.CFrame * cfn(3.3, 0, 0), 
                        Size = Vector3.new(6.300000190734863, 6.300000190734863, 0.3499999940395355, 0)
                    }):Play();
                    ts:Create(cg2.key.Frame, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                        Size = UDim2.new(0.25, 0, 0.25, 0)
                    }):Play();
                    local v1158 = nil;
                    local v1159 = nil;
                    local v1160 = nil;
                    local v1161 = nil;
                    local v1162 = nil;
                    local v1163 = nil;
                    local v1164 = nil;
                    local function v1166(v1165) --[[ Line: 5065 ]] --[[ Name: Trigger ]]
                        -- upvalues: v1158 (ref), v1159 (ref), v1160 (ref), v1161 (ref), v1162 (ref), v1163 (ref), v1164 (ref), v979 (copy)
                        if v1165 == Enum.KeyCode.One or v1165 == Enum.KeyCode.ButtonL1 then
                            cg1MD.MaxActivationDistance = 0;
                            cg2MD.MaxActivationDistance = 0;
                            v1158:Disconnect();
                            v1159:Disconnect();
                            v1160:Disconnect();
                            v1161:Disconnect();
                            v1162:Disconnect();
                            v1163:Disconnect();
                            v1164:Disconnect();
                            coms:FireServer(v979, 1);
                            return;
                        else
                            if v1165 == Enum.KeyCode.Two or v1165 == Enum.KeyCode.ButtonR1 then
                                cg1MD.MaxActivationDistance = 0;
                                cg2MD.MaxActivationDistance = 0;
                                v1158:Disconnect();
                                v1159:Disconnect();
                                v1160:Disconnect();
                                v1161:Disconnect();
                                v1162:Disconnect();
                                v1163:Disconnect();
                                v1164:Disconnect();
                                coms:FireServer(v979, 2);
                            end;
                            return;
                        end;
                    end;
                    v1158 = uis.InputBegan:Connect(function(v1167) --[[ Line: 5090 ]]
                        -- upvalues: v1166 (copy)
                        v1166(v1167.KeyCode);
                    end);
                    v1159 = cg1MD.MouseHoverEnter:Connect(function() --[[ Line: 5093 ]]
                        ts:Create(cg1, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Size = Vector3.new(8, 8, 0.3499999940395355, 0)
                        }):Play();
                    end);
                    v1160 = cg1MD.MouseHoverLeave:Connect(function() --[[ Line: 5096 ]]
                        ts:Create(cg1, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Size = Vector3.new(6.300000190734863, 6.300000190734863, 0.3499999940395355, 0)
                        }):Play();
                    end);
                    v1161 = cg1MD.MouseClick:Connect(function() --[[ Line: 5099 ]]
                        -- upvalues: v1166 (copy)
                        v1166(Enum.KeyCode.One);
                    end);
                    v1162 = cg2MD.MouseHoverEnter:Connect(function() --[[ Line: 5102 ]]
                        ts:Create(cg2, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Size = Vector3.new(8, 8, 0.3499999940395355, 0)
                        }):Play();
                    end);
                    v1163 = cg2MD.MouseHoverLeave:Connect(function() --[[ Line: 5105 ]]
                        ts:Create(cg2, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Size = Vector3.new(6.300000190734863, 6.300000190734863, 0.3499999940395355, 0)
                        }):Play();
                    end);
                    v1164 = cg2MD.MouseClick:Connect(function() --[[ Line: 5108 ]]
                        -- upvalues: v1166 (copy)
                        v1166(Enum.KeyCode.Two);
                    end);
                    local v1168 = tick();
                    local v1169 = 0;
                    local l_countdown_0 = v980.countdown;
                    repeat
                        if v1155 then
                            local v1171 = min(1, (tick() - v1168) / l_countdown_0);
                            local v1172 = 1 - clamp((v1171 - 0.5) / 0.5, 0, 1);
                            v1155.BackgroundColor3 = Color3.new(1, v1172, v1172);
                            v1155.Size = UDim2.new((1 - v1171) * 0.5, 0, 0, ismobile and 4 or 8);
                            local v1173 = floor(v1171 * l_countdown_0);
                            if v1169 ~= v1173 and l_countdown_0 - v1173 <= 5 then
                                v1169 = v1173;
                                v1155.tick:Play();
                            end;
                            step:Wait();
                        else
                            task.wait(0.06666666666666667);
                        end;
                    until choiceDone or tick() - v1168 > v980.countdown;
                    if v1155 then
                        v1155:Destroy();
                    end;
                    return;
                else
                    local l_cg1_0 = cg1;
                    l_cg1_0.CFrame = l_cg1_0.CFrame * cfn(3.3, 0, 0);
                    l_cg1_0 = cg2;
                    l_cg1_0.CFrame = l_cg1_0.CFrame * cfn(3.3, 0, 0);
                    return;
                end;
            elseif v979 == "ChoiceChosen" then
                choiceDone = true;
                if cg1MD then
                    cg1MD.MaxActivationDistance = 0;
                end;
                if cg2MD then
                    cg2MD.MaxActivationDistance = 0;
                end;
                cg1.crystal.Enabled = false;
                cg2.crystal.Enabled = false;
                tGui.Alert2:Play();
                if v980.choice == 1 then
                    FX(cg1);
                    cg1.Size = Vector3.new(6.300000190734863, 6.300000190734863, 0.3499999940395355, 0);
                    ts:Create(cg1, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        Size = Vector3.new(8, 8, 0.3499999940395355, 0)
                    }):Play();
                    ts:Create(cg1.key.Frame, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        Size = UDim2.new(0, 0, 0, 0)
                    }):Play();
                    ts:Create(cg1.key.GuideGamepadLeft, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        Size = UDim2.new(0, 0, 0, 0)
                    }):Play();
                    task.delay(0.067, function() --[[ Line: 5157 ]]
                        ts:Create(cg1, TweenInfo.new(0.15, Enum.EasingStyle.Back), {
                            Size = Vector3.new(6.300000190734863, 6.300000190734863, 0.3499999940395355, 0)
                        }):Play();
                    end);
                    ts:Create(cg2, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        CFrame = cg2.CFrame * cfn(3.3, 0, 0), 
                        Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806, 0)
                    }):Play();
                    ts:Create(cg2.key.Frame, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        Size = UDim2.new(0, 0, 0, 0)
                    }):Play();
                    ts:Create(cg2.key.GuideGamepadRight, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        Size = UDim2.new(0, 0, 0, 0)
                    }):Play();
                    task.wait(0.15);
                    cg2:Destroy();
                    task.wait(0.6);
                    ts:Create(cg1, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        CFrame = cg1.CFrame * cfn(3.3, 0, 0), 
                        Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806, 0)
                    }):Play();
                    task.wait(0.15);
                    cg1:Destroy();
                elseif v980.choice == 2 then
                    FX(cg2);
                    cg2.Size = Vector3.new(6.300000190734863, 6.300000190734863, 0.3499999940395355, 0);
                    ts:Create(cg2, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        Size = Vector3.new(8, 8, 0.3499999940395355, 0)
                    }):Play();
                    ts:Create(cg2.key.Frame, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        Size = UDim2.new(0, 0, 0, 0)
                    }):Play();
                    ts:Create(cg2.key.GuideGamepadRight, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        Size = UDim2.new(0, 0, 0, 0)
                    }):Play();
                    task.delay(0.067, function() --[[ Line: 5175 ]]
                        ts:Create(cg2, TweenInfo.new(0.15, Enum.EasingStyle.Back), {
                            Size = Vector3.new(6.300000190734863, 6.300000190734863, 0.3499999940395355, 0)
                        }):Play();
                    end);
                    ts:Create(cg1, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        CFrame = cg1.CFrame * cfn(3.3, 0, 0), 
                        Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806, 0)
                    }):Play();
                    ts:Create(cg1.key.Frame, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        Size = UDim2.new(0, 0, 0, 0)
                    }):Play();
                    ts:Create(cg1.key.GuideGamepadLeft, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        Size = UDim2.new(0, 0, 0, 0)
                    }):Play();
                    task.wait(0.15);
                    cg1:Destroy();
                    task.wait(0.6);
                    ts:Create(cg2, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                        CFrame = cg2.CFrame * cfn(3.3, 0, 0), 
                        Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806, 0)
                    }):Play();
                    task.wait(0.15);
                    cg2:Destroy();
                end;
                dice.Enabled = true;
                return;
            elseif v979 == "Roll" then
                rollstate = "preroll";
                task.spawn(function() --[[ Line: 5191 ]]
                    for v1175, _ in next, toks do
                        v1175.TFX.Flare.Enabled = true;
                        for _, v1178 in next, v1175:GetChildren() do
                            if v1178:IsA("BasePart") then
                                v1178.AFX.tbd.Enabled = true;
                                v1178.Transparency = 0;
                            end;
                        end;
                    end;
                end);
                if focusingOnHub then
                    hubDetails.Shade.Transparency = 1;
                    coroutine.wrap(function() --[[ Line: 5206 ]]
                        for _, v1180 in next, replicatedFirst.originalLighting:GetChildren() do
                            game.Lighting[v1180.Name] = v1180.Value;
                        end;
                        for _, v1182 in pairs(partymap.maplighting:GetChildren()) do
                            if v1182.Name == "ambient" then
                                game.Lighting.Ambient = v1182.Value;
                            elseif v1182.Name == "brightness" then
                                game.Lighting.Brightness = math.clamp(v1182.Value, 0, 1) * 1.981;
                            elseif v1182.Name == "colorshift_bottom" then
                                game.Lighting.ColorShift_Bottom = v1182.Value;
                            elseif v1182.Name == "colorshift_top" then
                                game.Lighting.ColorShift_Top = v1182.Value;
                            elseif v1182.Name == "globalshadows" then
                                game.Lighting.GlobalShadows = v1182.Value;
                            elseif v1182.Name == "outdoorambient" then
                                game.Lighting.OutdoorAmbient = v1182.Value;
                            elseif v1182.Name == "geographiclatitude" then
                                game.Lighting.GeographicLatitude = v1182.Value;
                            elseif v1182.Name == "timeofday" then
                                game.Lighting.TimeOfDay = v1182.Value;
                            elseif v1182.Name == "clocktime" then
                                game.Lighting.ClockTime = v1182.Value;
                            elseif v1182.Name == "fogcolor" then
                                game.Lighting.FogColor = v1182.Value;
                            elseif v1182.Name == "fogend" then
                                game.Lighting.FogEnd = v1182.Value;
                            elseif v1182.Name == "fogstart" then
                                game.Lighting.FogStart = v1182.Value;
                            elseif v1182.Name == "environmentdiffusescale" then
                                game.Lighting.EnvironmentDiffuseScale = v1182.Value;
                            elseif v1182.Name == "environmentspecularscale" then
                                game.Lighting.EnvironmentSpecularScale = v1182.Value;
                            elseif v1182.Name == "watertransparency" then
                                workspace.Terrain.WaterTransparency = v1182.Value;
                            elseif v1182.Name ~= "regColorCorrection" and v1182.Name ~= "regColorGrading" then
                                local v1183 = v1182:clone();
                                if v1183:IsA("BlurEffect") then
                                    v1183.Enabled = false;
                                end;
                                v1183.Parent = game.Lighting;
                            end;
                        end;
                    end)();
                    focusingOnHub = false;
                end;
                config.camerascriptable.Value = config.mapopen.Value;
                pcall(function() --[[ Line: 5253 ]]
                    mGui.Minimap.Frame.Visible = true;
                end);
                Dialogue();
                ShowTurn(v980.plr);
                local v1184 = dolls[v980.plr];
                if not v1184 then
                    warn("DEBUG: Doll not found!");
                    return;
                else
                    dicer = v980.plr;
                    local l_frozen_0 = v1184:FindFirstChild("frozen");
                    if l_frozen_0 and l_frozen_0.Value and dicer.partystuff.currentspace.Value.ID.Value == "" then
                        player.partystuff.spacelookingat.Value = dicer.partystuff.currentspace.Value;
                        Emerge(v1184, dicer.partystuff.currentspace.Value);
                    end;
                    local v1186 = not v980.hasItem or v980.died or v980.atStart;
                    if not v1186 then
                        dollAnims[v980.plr].Thinking:Play(0.3);
                    end;
                    dice = partystuff.RollGui:Clone();
                    if ismobile then
                        dice.Roll.Position = UDim2.new(dice.Roll.Position.X.Scale, 0, dice.Roll.Position.Y.Scale, -30);
                        dice.Count.Position = UDim2.new(dice.Count.Position.X.Scale, 0, dice.Count.Position.Y.Scale, -30);
                        dice.Frame.Position = UDim2.new(dice.Frame.Position.X.Scale, 0, dice.Frame.Position.Y.Scale, -30);
                    end;
                    dice.Parent = player.PlayerGui;
                    player.partystuff.spacelookingat.Value = dicer.partystuff.currentspace.Value;
                    if v1186 then
                        if dicer == player then
                            tGui.Alert1:Play();
                        end;
                    else
                        local l_Tooltip_0 = dice:WaitForChild("Tooltip");
                        local v1188 = nil;
                        local v1189 = {};
                        do
                            local l_v1188_0 = v1188;
                            RollTooltip = function(v1191, v1192, v1193) --[[ Line: 5295 ]] --[[ Name: RollTooltip ]]
                                -- upvalues: l_v1188_0 (ref), l_Tooltip_0 (copy), v1189 (copy)
                                if not v1192 then
                                    if not v1193 or v1193 == l_v1188_0 then
                                        l_Tooltip_0.Visible = false;
                                        return;
                                    end;
                                elseif v1192.Description then
                                    l_v1188_0 = v1193;
                                    local v1194 = Color3.new(v1192.Colour.r * 0.75, v1192.Colour.g * 0.75, v1192.Colour.b * 0.75);
                                    l_Tooltip_0.frame.BackgroundColor3 = v1192.Colour;
                                    l_Tooltip_0.frame.desc.BackgroundColor3 = v1194;
                                    l_Tooltip_0.frame.setting.BackgroundColor3 = v1194;
                                    l_Tooltip_0.frame.start.BackgroundColor3 = v1194;
                                    l_Tooltip_0.frame.title.label.Text = v1192.Title;
                                    l_Tooltip_0.frame.setting.collectable.label.Text = v1192.Description;
                                    l_Tooltip_0.frame.desc.thumb.Image = "rbxassetid://" .. v1192.Thumbnail;
                                    l_Tooltip_0.frame.desc.title.Text = v1192.Statistics or "";
                                    l_Tooltip_0.frame.start.coins.nostock.Visible = false;
                                    l_Tooltip_0.frame.start.coins.note.Visible = false;
                                    l_Tooltip_0.frame.start.coins.notebuy.Visible = true;
                                    if ismobile then
                                        if table.find(v1189, v1191) then
                                            l_Tooltip_0.frame.start.coins.notebuy.Text = "Tap again deselect";
                                        else
                                            l_Tooltip_0.frame.start.coins.notebuy.Text = "Tap to select";
                                        end;
                                    elseif uis.GamepadEnabled then
                                        if table.find(v1189, v1191) then
                                            l_Tooltip_0.frame.start.coins.notebuy.Text = "'A' to deselect";
                                        else
                                            l_Tooltip_0.frame.start.coins.notebuy.Text = "'A' to select";
                                        end;
                                    elseif table.find(v1189, v1191) then
                                        l_Tooltip_0.frame.start.coins.notebuy.Text = "Click to deselect";
                                    else
                                        l_Tooltip_0.frame.start.coins.notebuy.Text = "Click to select";
                                    end;
                                    l_Tooltip_0.Visible = true;
                                    return;
                                end;
                            end;
                            if dicer == player then
                                pcGuides = {};
                                gpGuides = {};
                                tGui.Alert1:Play();
                                local v1195 = false;
                                mapOpen = false;
                                local l_Buttons_0 = dice:WaitForChild("Buttons");
                                if ismobile then
                                    l_Buttons_0.Size = UDim2.new(0.6649999999999999, 0, 0.2375, 0);
                                end;
                                local l_item_0 = l_Buttons_0:WaitForChild("item");
                                local l_Items_0 = l_item_0:WaitForChild("Items");
                                local l_note_0 = l_Items_0:WaitForChild("note");
                                local l_Text_0 = l_note_0.Text;
                                local l_rollButton_0 = l_Items_0:WaitForChild("rollButton");
                                local v1202 = getPlayerPots(player);
                                local v1203 = {};
                                local v1204 = l_Items_0:WaitForChild("if");
                                v1204.Parent = nil;
                                local v1205 = UDim2.new(1, 0, 1, 0);
                                local function v1206(v1207) --[[ Line: 5372 ]] --[[ Name: inputEnded ]]
                                    -- upvalues: v1206 (copy), l_rollButton_0 (copy), v977 (ref), v978 (ref), l_Buttons_0 (copy), v1203 (copy), v1189 (copy), l_note_0 (copy), l_Text_0 (copy)
                                    if v1207 == Enum.KeyCode.Space or v1207 == Enum.KeyCode.ButtonA then
                                        if mapOpen then
                                            return;
                                        else
                                            v1206(Enum.KeyCode.Q);
                                            ts:Create(l_rollButton_0, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
                                                Size = UDim2.new(0.5, 0, 0.15, 0)
                                            }):Play();
                                            coms:FireServer("TurnAction_Rolling");
                                            v977:Disconnect();
                                            v978:Disconnect();
                                            RollTooltip();
                                            task.delay(0.1, function() --[[ Line: 5384 ]]
                                                -- upvalues: l_Buttons_0 (ref)
                                                ts:Create(l_Buttons_0, TweenInfo.new(0.2), {
                                                    Size = UDim2.new(0, 0, 0, 0)
                                                }):Play();
                                            end);
                                            l_rollButton_0.Guide.Visible = false;
                                            pcGuides = {};
                                            gpGuides = {};
                                            return;
                                        end;
                                    else
                                        if keyCodeLegend[v1207] then
                                            local v1208 = v1203[keyCodeLegend[v1207]];
                                            if v1208 then
                                                if not table.find(v1189, v1208.frame) then
                                                    if #v1189 > 0 then
                                                        for _ = 1, #v1189 do
                                                            v1189[1].background.BackgroundTransparency = 1;
                                                            ts:Create(v1189[1], TweenInfo.new(0.25), {
                                                                Position = UDim2.new(v1189[1].Position.X.Scale, 0, 0.175, 0)
                                                            }):Play();
                                                            table.remove(v1189, 1);
                                                        end;
                                                    end;
                                                    v1189[#v1189 + 1] = v1208.frame;
                                                    coms:FireServer("TurnAction_EquipPotion", v1208.id);
                                                    v1208.frame.background.BackgroundTransparency = 0;
                                                    ts:Create(v1208.frame, TweenInfo.new(0.25), {
                                                        Position = UDim2.new(v1208.frame.Position.X.Scale, 0, 0.1, 0)
                                                    }):Play();
                                                    l_note_0.Text = v1208.frame.Frame.players.coins.label.Text .. " is selected";
                                                    return;
                                                else
                                                    table.remove(v1189, table.find(v1189, v1208.frame));
                                                    coms:FireServer("TurnAction_UnequipPotion", v1208.id);
                                                    v1208.frame.background.BackgroundTransparency = 1;
                                                    ts:Create(v1208.frame, TweenInfo.new(0.25), {
                                                        Position = UDim2.new(v1208.frame.Position.X.Scale, 0, 0.175, 0)
                                                    }):Play();
                                                    l_note_0.Text = l_Text_0;
                                                end;
                                            end;
                                        end;
                                        return;
                                    end;
                                end;
                                local function v1211(v1210) --[[ Line: 5467 ]] --[[ Name: inputBegan ]]
                                    -- upvalues: l_rollButton_0 (copy), v1203 (copy)
                                    if v1210 == Enum.KeyCode.Space or v1210 == Enum.KeyCode.ButtonA then
                                        return;
                                    else
                                        if not keyCodeLegend[v1210] or v1203[keyCodeLegend[v1210]] then

                                        end;
                                        return;
                                    end;
                                end;
                                if uis.GamepadEnabled then

                                end;
                                pcGuides = {
                                    l_rollButton_0.Guide
                                };
                                gpGuides = {};
                                lastSelectedGui = l_rollButton_0;
                                if player.lastinputtype.Value ~= "pc" then
                                    gamepadService:EnableGamepadCursor(l_rollButton_0);
                                    gamepadCursorEnabled = true;
                                else
                                    l_rollButton_0.Guide.Visible = true;
                                    if #v1202 > 0 then
                                        l_rollButton_0.Guide.Visible = true;
                                    end;
                                end;
                                if ismobile then
                                    l_rollButton_0.Guide.Visible = false;
                                end;
                                if #v1202 > 0 and not v980.died then
                                    v1195 = true;
                                    local v1212 = 0;
                                    for v1213, v1214 in next, v1202 do
                                        v1212 = v1212 + player.partystuff.pots[v1214].Value;
                                        local v1215 = util.Items[v1214];
                                        local v1216 = v1204:Clone();
                                        v1216.Name = "arm" .. v1213;
                                        v1216.Frame.BackgroundColor3 = v1215.Colour;
                                        v1216.Frame.map.BackgroundColor3 = Color3.new(v1215.Colour.R * 0.86666666666667, v1215.Colour.G * 0.86666666666667, v1215.Colour.B * 0.86666666666667);
                                        v1216.Frame.players.BackgroundColor3 = Color3.new(v1215.Colour.R * 0.86666666666667, v1215.Colour.G * 0.86666666666667, v1215.Colour.B * 0.86666666666667);
                                        v1216.Frame.setting.BackgroundColor3 = Color3.new(v1215.Colour.R * 0.86666666666667, v1215.Colour.G * 0.86666666666667, v1215.Colour.B * 0.86666666666667);
                                        v1216.Frame.players.coins.label.Text = v1215.Title;
                                        v1216.Frame.setting.collectable.label.Text = v1215.Description;
                                        v1216.Frame.map.coins.Portrait.BackgroundColor3 = Color3.new(v1215.Colour.R * 0.687, v1215.Colour.G * 0.687, v1215.Colour.B * 0.687);
                                        v1216.Frame.map.coins.Portrait.Thumb.Image = "rbxassetid://" .. v1215.Thumbnail;
                                        v1216.Frame.map.Label.Text = player.partystuff.pots[v1214].Value;
                                        v1216.Guide.Frame.Label.Text = v1213;
                                        if ismobile then
                                            v1216.Guide.Visible = false;
                                        elseif uis.GamepadEnabled then
                                            pcGuides[#pcGuides + 1] = v1216.Guide;
                                        end;
                                        if player.lastinputtype.Value ~= "pc" then
                                            v1216.Guide.Visible = false;
                                        else
                                            v1216.Guide.Visible = true;
                                        end;
                                        v1216.Position = UDim2.new(itemCardPositions[#v1202][v1213], 0, 0.175, 0);
                                        print("i", #v1202, v1213);
                                        v1216.ib.MouseEnter:connect(function() --[[ Line: 5599 ]]
                                            -- upvalues: v1216 (copy)
                                            ts:Create(v1216.Frame.shade, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                                BackgroundTransparency = 0.867
                                            }):Play();
                                        end);
                                        v1216.ib.InputBegan:connect(function(v1217) --[[ Line: 5605 ]]
                                            -- upvalues: v1216 (copy)
                                            if v1217.UserInputType == Enum.UserInputType.Touch and v1217.UserInputState == Enum.UserInputState.Begin then
                                                ts:Create(v1216.Frame.shade, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                                    BackgroundTransparency = 0.867
                                                }):Play();
                                            end;
                                        end);
                                        v1216.ib.MouseLeave:connect(function() --[[ Line: 5613 ]]
                                            -- upvalues: v1216 (copy)
                                            ts:Create(v1216.Frame.shade, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                                BackgroundTransparency = 1
                                            }):Play();
                                        end);
                                        v1216.ib.InputEnded:connect(function(v1218) --[[ Line: 5619 ]]
                                            -- upvalues: v1216 (copy)
                                            if v1218.UserInputType == Enum.UserInputType.MouseButton1 or v1218.UserInputType == Enum.UserInputType.Touch then
                                                ts:Create(v1216.Frame.shade, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                                    BackgroundTransparency = 1
                                                }):Play();
                                            end;
                                        end);
                                        v1216.ib.MouseButton1Click:Connect(function() --[[ Line: 5627 ]]
                                            -- upvalues: v1206 (copy), v1213 (copy)
                                            v1206(numberLegend[v1213]);
                                        end);
                                        v1216.Parent = l_Items_0;
                                        v1203[#v1203 + 1] = {
                                            frame = v1216, 
                                            button = v1216.ib, 
                                            id = v1214
                                        };
                                    end;
                                end;
                                l_item_0.Size = UDim2.new(0, 0, 0, 0);
                                l_Buttons_0.Visible = true;
                                ts:Create(l_item_0, TweenInfo.new(0.2), {
                                    Size = v1205
                                }):Play();
                                v977 = uis.InputBegan:Connect(function(v1219) --[[ Line: 5650 ]]
                                    -- upvalues: v1211 (copy)
                                    v1211(v1219.KeyCode);
                                end);
                                local v1220 = false;
                                do
                                    local l_v1220_0 = v1220;
                                    l_rollButton_0.button.MouseButton1Click:Connect(function() --[[ Line: 5674 ]]
                                        -- upvalues: l_v1220_0 (ref), v1211 (copy)
                                        l_v1220_0 = true;
                                        v1211(Enum.KeyCode.Space);
                                    end);
                                    SetupFrameHover(l_rollButton_0, l_rollButton_0.BackgroundColor3, l_rollButton_0.button.BackgroundColor3);
                                    local v1222 = false;
                                    local v1223 = false;
                                    v978 = uis.InputEnded:Connect(function(v1224) --[[ Line: 5693 ]]
                                        -- upvalues: l_v1220_0 (ref), v1206 (copy), v1222 (ref), v1223 (ref)
                                        if v1224.UserInputType == Enum.UserInputType.MouseButton1 or v1224.UserInputType == Enum.UserInputType.Touch then
                                            if l_v1220_0 then
                                                l_v1220_0 = false;
                                                v1206(Enum.KeyCode.Space);
                                                return;
                                            elseif v1222 then
                                                v1222 = false;
                                                v1206(Enum.KeyCode.X);
                                                return;
                                            elseif v1223 then
                                                v1223 = false;
                                                v1206(Enum.KeyCode.Q);
                                                return;
                                            end;
                                        else
                                            v1206(v1224.KeyCode);
                                        end;
                                    end);
                                    local _ = v3n(-1, 0, 0);
                                end;
                            else
                                local l_Frame_5 = dice:WaitForChild("Frame");
                                local l_Size_1 = l_Frame_5.Size;
                                l_Frame_5.Size = UDim2.new(0.2, 0, 0.2, 0);
                                ts:Create(l_Frame_5, TweenInfo.new(0.2), {
                                    Size = l_Size_1
                                }):Play();
                                l_Frame_5.Visible = true;
                            end;
                        end;
                    end;
                    rollstate = "roll";
                    return;
                end;
            elseif v979 == "Rolling" then
                print("rollstate", rollstate);
                if dice and dice:FindFirstChild("Buttons") then
                    dice.Buttons.item.itemButton.Guide.Visible = false;
                else
                    repeat
                        task.wait(0);
                    until dice;
                end;
                pcGuides = {};
                gpGuides = {};
                gamepadService:DisableGamepadCursor();
                gamepadCursorEnabled = false;
                lastSelectedGui = nil;
                if rollstate ~= "roll" then
                    repeat
                        task.wait(0.016666666666666666);
                    until rollstate == "roll";
                end;
                rollstate = "prerolling";
                if ttcc then
                    ttcc:Disconnect();
                end;
                if RollTooltip then
                    RollTooltip();
                    RollTooltip = nil;
                    print("Past roll tooltip");
                end;
                local l_GameFrame_0 = dice.GameFrame;
                local l_Module3D_0 = l_GameFrame_0.Module3D;
                local l_3D_5 = l_GameFrame_0["3D"];
                local l_3D2_0 = l_GameFrame_0["3D2"];
                pcGuides = {};
                gpGuides = {};
                mapOpen = false;
                if icC then
                    icC:Disconnect();
                end;
                if v978 then
                    v978:Disconnect();
                end;
                if v977 then
                    v977:Disconnect();
                end;
                local v1232 = dolls[dicer];
                coroutine.wrap(function() --[[ Line: 5803 ]]
                    dollAnims[dicer].Thinking:Stop();
                end)();
                print("Past stop thinking");
                local l_Value_30 = dicer.partystuff.extradie.Value;
                local v1234 = v980.died and l_Value_30 > 0;
                local v1235 = false;
                if l_Value_30 > 0 then
                    v1235 = partystuff.dice[util.ExtraDice[l_Value_30]];
                end;
                local v1236 = table.find(v980.potsUsing, "DoubleRoll");
                local v1237 = table.find(v980.potsUsing, "SilverDie");
                local v1238 = table.find(v980.potsUsing, "BronzeDie");
                local v1239 = table.find(v980.potsUsing, "SlowRoll");
                local v1240 = table.find(v980.potsUsing, "Teleporter");
                local v1241 = table.find(v980.potsUsing, "ShopTicket");
                local v1242 = table.find(v980.potsUsing, "TrapShield");
                local v1243 = v1234 and partystuff.dice.DieSlow or v980.died and partystuff.dice.Die3 or v1238 and partystuff.dice.Die12 or v1237 and partystuff.dice.Die15 or v1236 and partystuff.dice.Die20 or partystuff.dice.Die10;
                local v1244 = 0;
                local v1245 = nil;
                if dicer == player then
                    print("running dicer code");
                    dice.Buttons.Visible = false;
                    dice.Roll.Visible = true;
                    local _ = dice.Roll.Frame;
                    v1245 = uis.InputBegan:Connect(function(v1247, v1248) --[[ Line: 5841 ]]
                        -- upvalues: v980 (copy), v1244 (ref), v1245 (ref)
                        if rollstate ~= "rolling" then
                            return;
                        elseif (v1247.UserInputType == Enum.UserInputType.MouseButton1 or v1247.UserInputType == Enum.UserInputType.Touch) and not v1248 then
                            dice.note.Visible = false;
                            coms:FireServer("TurnAction_Rolled", v980.died and v1244 or nil);
                            v1245:Disconnect();
                            rolled = true;
                            return;
                        else
                            if v1247.KeyCode == Enum.KeyCode.Space or v1247.KeyCode == Enum.KeyCode.ButtonA then
                                coms:FireServer("TurnAction_Rolled", v980.died and v1244 or nil);
                                v1245:Disconnect();
                                rolled = true;
                            end;
                            return;
                        end;
                    end);
                    print("dicer established");
                else
                    dice.Frame.Visible = false;
                end;
                if v980.died then
                    local v1249 = Color3.fromRGB(102, 102, 102);
                    dice.Roll.Frame.Core.BackgroundColor3 = v1249;
                    dice.Roll.Frame.BackgroundColor3 = Color3.new(v1249.R * 0.867, v1249.G * 0.867, v1249.B * 0.867);
                    dice.Roll.Frame.dec.ImageColor3 = Color3.new(v1249.R * 0.867, v1249.G * 0.867, v1249.B * 0.867);
                elseif v1236 then
                    local v1250 = Color3.fromRGB(255, 175, 31);
                    dice.Roll.Frame.Core.BackgroundColor3 = v1250;
                    dice.Roll.Frame.BackgroundColor3 = Color3.new(v1250.R * 0.867, v1250.G * 0.867, v1250.B * 0.867);
                    dice.Roll.Frame.dec.ImageColor3 = Color3.new(v1250.R * 0.867, v1250.G * 0.867, v1250.B * 0.867);
                elseif v1239 then
                    local v1251 = Color3.fromRGB(204, 51, 255);
                    dice.Roll.Frame.Core.BackgroundColor3 = v1251;
                    dice.Roll.Frame.BackgroundColor3 = Color3.new(v1251.R * 0.867, v1251.G * 0.867, v1251.B * 0.867);
                    dice.Roll.Frame.dec.ImageColor3 = Color3.new(v1251.R * 0.867, v1251.G * 0.867, v1251.B * 0.867);
                end;
                if #v980.potsUsing > 0 then
                    local l_CFrame_12 = dolls[dicer].Head.CFrame;
                    task.wait(0.667);
                    for _, v1254 in next, v980.potsUsing do
                        local v1255 = util.Items[v1254];
                        coroutine.wrap(function() --[[ Line: 5901 ]]
                            -- upvalues: v1255 (copy), l_CFrame_12 (copy)
                            local l_Sound_5 = Instance.new("Sound");
                            l_Sound_5.RollOffMinDistance = 75;
                            l_Sound_5.Volume = 1;
                            l_Sound_5.Name = "sw";
                            l_Sound_5.SoundId = "rbxassetid://7240473178";
                            l_Sound_5.Parent = partymap;
                            l_Sound_5.Pitch = 1 + (random() - 0.5) * 0.05;
                            l_Sound_5:Play();
                            debris:AddItem(l_Sound_5, 2);
                            local v1257 = storage.partystuff.PotFX:Clone();
                            local l_label_3 = v1257.bGui.label;
                            local l_Locked_0 = v1257.Attachment.Locked;
                            local l_Trail_0 = v1257.Attachment.Trail;
                            local l_VFX_0 = v1257.Attachment.VFX;
                            l_label_3.Image = "rbxassetid://" .. v1255.Thumbnail;
                            ts:Create(l_label_3, TweenInfo.new(0.2), {
                                Size = UDim2.new(1, 0, 1, 0)
                            }):Play();
                            l_Locked_0.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, v1255.Colour), 
                                ColorSequenceKeypoint.new(1, v1255.Colour)
                            });
                            l_Trail_0.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, v1255.Colour), 
                                ColorSequenceKeypoint.new(1, v1255.Colour)
                            });
                            l_VFX_0.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, v1255.Colour), 
                                ColorSequenceKeypoint.new(1, v1255.Colour)
                            });
                            v1257.CFrame = l_CFrame_12;
                            v1257.Parent = workspace;
                            local v1262 = cfa(-0.7853981633974483, 0, 0);
                            local l_l_CFrame_12_0 = l_CFrame_12;
                            local v1264 = l_CFrame_12 * v1262 * v1257.CF1.Value;
                            local v1265 = l_CFrame_12 * v1262 * v1257.CF2.Value;
                            local l_l_CFrame_12_1 = l_CFrame_12;
                            local v1267 = true;
                            local v1268 = 0;
                            local _ = 0.025;
                            local v1270 = 1;
                            while v1268 < 1 do
                                v1268 = min(1, v1268 + v1270 * 0.016666666666666666);
                                local v1271 = l_l_CFrame_12_0:lerp(v1264, v1268);
                                local v1272 = v1264:lerp(v1265, v1268);
                                local v1273 = v1265:lerp(l_l_CFrame_12_1, v1268);
                                v1257.CFrame = v1271:lerp(v1272, v1268):lerp(v1272:lerp(v1273, v1268), v1268);
                                if v1267 and v1268 > 0.9 then
                                    v1267 = false;
                                    ts:Create(l_label_3, TweenInfo.new(0.2), {
                                        Size = UDim2.new(0, 0, 0, 0)
                                    }):Play();
                                end;
                                v1270 = step:Wait() / 0.025;
                            end;
                            local l_Sound_6 = Instance.new("Sound");
                            l_Sound_6.RollOffMinDistance = 75;
                            l_Sound_6.Volume = 1;
                            l_Sound_6.Name = "pt";
                            l_Sound_6.SoundId = random() < 0.5 and "rbxassetid://7240473313" or "rbxassetid://7240473379";
                            l_Sound_6.Parent = partymap;
                            l_Sound_6.Pitch = 1 + (random() - 0.5) * 0.1;
                            l_Sound_6:Play();
                            debris:AddItem(l_Sound_6, 2);
                            l_VFX_0:Emit(1);
                            l_Locked_0.Enabled = false;
                            l_Trail_0.Enabled = false;
                            debris:AddItem(v1257, 1);
                            local v1275 = tGui.ItemFrame:Clone();
                            local l_label_4 = v1275.label;
                            v1275.Name = "iF" .. v1268;
                            l_label_4.Text = v1255.Title .. "!";
                            v1275.Parent = tGui;
                            ts:Create(l_label_4, TweenInfo.new(0.2), {
                                Size = UDim2.new(1, 0, 0.025, 0)
                            }):Play();
                            ts:Create(v1275, TweenInfo.new(1.5, Enum.EasingStyle.Quart), {
                                Position = UDim2.new(0, 0, -0.25, 0)
                            }):Play();
                            task.wait(0.9);
                            ts:Create(l_label_4, TweenInfo.new(0.2), {
                                Size = UDim2.new(1, 0, 0, 0)
                            }):Play();
                            task.wait(0.2);
                            v1275:Destroy();
                        end)();
                        task.wait(0.45);
                    end;
                    task.wait(3.4);
                end;
                if v1241 then
                    trueDestination = partymap.PreShopSpace.Value;
                    local l_Value_31 = dicer.partystuff.currentspace.Value;
                    local v1278 = partystuff.TeleFX:Clone();
                    v1278.CFrame = l_Value_31:IsA("Model") and l_Value_31.PrimaryPart.CFrame or l_Value_31.CFrame;
                    v1278.Parent = partymap;
                    v1278.TFX.RunActive3.Enabled = true;
                    v1278.TFX.RunActive1.Enabled = true;
                    local l_v1278_0 = v1278 --[[ copy: 22 -> 55 ]];
                    task.delay(0, function() --[[ Line: 5983 ]]
                        -- upvalues: l_v1278_0 (copy)
                        l_v1278_0.teleportSound:Play();
                    end);
                    local v1280 = 0;
                    local v1281 = 0.016666666666666666;
                    local v1282 = 1;
                    while v1280 < 1 do
                        v1280 = min(1, v1280 + 0.008333333333333333 * v1282);
                        v1278.TFX.RunActive3.Rate = v1280 * 50;
                        v1278.TFX.RunActive1.Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1, 0), 
                            NumberSequenceKeypoint.new(0.1, 1 - v1280, 0), 
                            NumberSequenceKeypoint.new(1, 1, 0)
                        });
                        if v1280 >= 0.333 then
                            v1278.RingFX.RunActive2.Enabled = true;
                        end;
                        v1282 = step:Wait() / v1281;
                    end;
                    v1278.CFrame = trueDestination.CFrame;
                    v1278.RingFX.RunActive2.Enabled = false;
                    v1278.TFX.RunActive3.Enabled = false;
                    v1278.TFX.RunActive1.Enabled = false;
                    v1278.TFX.RunActive2:Emit(1);
                    v1278.TFX.Flare:Emit(1);
                    v1278.TFX.Boom:Emit(random(24, 36));
                    v1232.HumanoidRootPart.CFrame = cfn(trueDestination.Position, trueDestination.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) * cfn(0, v1232.yOffset.Value + trueDestination.Size.Y / 2, 0);
                    player.partystuff.spacelookingat.Value = trueDestination;
                    task.wait(2);
                    v1278:Destroy();
                end;
                if v1240 then
                    dollAnims[dicer].Thinking:Play(0.3);
                    trueDestination = nil;
                    local l_Value_32 = dicer.partystuff.currentspace.Value;
                    if dicer == player then
                        local v1284 = Map(true, true);
                        if not v1284 and not trueDestination then
                            local v1285 = {};
                            for _, v1287 in next, partymap.Spaces:GetChildren() do
                                for _, v1289 in next, v1287:GetChildren() do
                                    if v1289.ID.Value == "red" or v1289.ID.Value == "green" or v1289.ID.Value == "special" then
                                        v1285[#v1285 + 1] = v1289;
                                    end;
                                end;
                            end;
                            v1284 = v1285[random(1, #v1285)];
                        end;
                        if not trueDestination then
                            coms:FireServer("Teleporter", v1284);
                            repeat
                                task.wait();
                            until trueDestination;
                        end;
                    else
                        dice.Frame.Visible = true;
                        repeat
                            task.wait();
                        until trueDestination;
                        dice.Frame.Visible = false;
                    end;
                    dollAnims[dicer].Thinking:Stop(0.3);
                    local v1290 = partystuff.TeleFX:Clone();
                    v1290.CFrame = l_Value_32:IsA("Model") and l_Value_32.PrimaryPart.CFrame or l_Value_32.CFrame;
                    v1290.Parent = partymap;
                    v1290.TFX.RunActive3.Enabled = true;
                    v1290.TFX.RunActive1.Enabled = true;
                    local l_v1290_0 = v1290 --[[ copy: 22 -> 54 ]];
                    task.delay(0, function() --[[ Line: 6046 ]]
                        -- upvalues: l_v1290_0 (copy)
                        l_v1290_0.teleportSound:Play();
                    end);
                    local v1292 = 0;
                    local v1293 = 0.016666666666666666;
                    local v1294 = 1;
                    while v1292 < 1 do
                        v1292 = min(1, v1292 + 0.008333333333333333 * v1294);
                        v1290.TFX.RunActive3.Rate = v1292 * 50;
                        v1290.TFX.RunActive1.Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1, 0), 
                            NumberSequenceKeypoint.new(0.1, 1 - v1292, 0), 
                            NumberSequenceKeypoint.new(1, 1, 0)
                        });
                        if v1292 >= 0.333 then
                            v1290.RingFX.RunActive2.Enabled = true;
                        end;
                        v1294 = step:Wait() / v1293;
                    end;
                    v1290.CFrame = trueDestination.CFrame;
                    v1290.RingFX.RunActive2.Enabled = false;
                    v1290.TFX.RunActive3.Enabled = false;
                    v1290.TFX.RunActive1.Enabled = false;
                    v1290.TFX.RunActive2:Emit(1);
                    v1290.TFX.Flare:Emit(1);
                    v1290.TFX.Boom:Emit(random(24, 36));
                    v1232.HumanoidRootPart.CFrame = cfn(trueDestination.Position, trueDestination.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) * cfn(0, v1232.yOffset.Value + trueDestination.Size.Y / 2, 0);
                    player.partystuff.spacelookingat.Value = trueDestination;
                    task.wait(2);
                    v1290:Destroy();
                end;
                if v1242 then
                    local v1295 = partystuff.ShieldFX:Clone();
                    local l_aura_0 = v1295.aura;
                    l_aura_0.Parent = v1232.HumanoidRootPart;
                    l_aura_0.Position = v1232.Humanoid.RigType == Enum.HumanoidRigType.R15 and v3n(0, -(v1232.Humanoid.HipHeight + v1232.Humanoid.BodyHeightScale.Value) / 2, 0) or v3n(0, -1.5, 0);
                    local l_floor_0 = v1295.floor;
                    l_floor_0.Parent = v1232.HumanoidRootPart;
                    l_floor_0.Position = v1232.Humanoid.RigType == Enum.HumanoidRigType.R15 and v3n(0, -(v1232.Humanoid.HipHeight + v1232.Humanoid.BodyHeightScale.Value), 0) or v3n(0, -3, 0);
                    local v1298 = partystuff.assets.shieldCast:Clone();
                    v1298.Pitch = 1 + (random() - 0.5) * 0.2;
                    v1298.Parent = v1232.HumanoidRootPart;
                    v1298:Play();
                    debris:AddItem(v1298, 5);
                    l_floor_0.Shine:Emit(90);
                    l_aura_0.ParticleEmitter:Emit(1);
                    l_floor_0.ParticleEmitter:Emit(1);
                    wait(0.5);
                end;
                die1 = nil;
                die2 = nil;
                atch1 = nil;
                atch2 = nil;
                cfv1 = nil;
                cfv2 = nil;
                cfv12 = nil;
                cfv22 = nil;
                cfv1l = nil;
                cfv2l = nil;
                local v1299 = ismobile and UDim2.new(l_3D_5.Size.X.Scale * 1.5, 0, l_3D_5.Size.Y.Scale * 1.5, 0) or l_3D_5.Size;
                local v1300 = ismobile and UDim2.new(l_3D2_0.Size.X.Scale * 1.5, 0, l_3D2_0.Size.Y.Scale * 1.5, 0) or l_3D2_0.Size;
                local v1301 = TweenInfo.new(0.1, Enum.EasingStyle.Linear);
                l_3D_5.Size = UDim2.new(0.025, 0, 0.025, 0);
                l_3D2_0.Size = UDim2.new(0.025, 0, 0.025, 0);
                cfv1 = Instance.new("CFrameValue");
                cfv1.Value = cfa(random() * 4 * pi, random() * 4 * pi, random() * 4 * pi);
                cfv12 = Instance.new("CFrameValue");
                cfv1l = Instance.new("NumberValue");
                local v1302, _ = require(l_Module3D_0:Clone());
                die1 = v1302:Attach3D(l_3D_5, v1243);
                atch1 = partystuff.dice.FX.Attachment:Clone();
                atch1.Parent = die1.Object3D.MODEL_CENTER;
                die1:SetActive(true);
                die1:SetCFrame(cfn());
                local v1304 = nil;
                if dicer == player then
                    v1304 = partystuff.barTimer:Clone();
                    v1304.Parent = player.PlayerGui.GameGui.NotificationBar;
                end;
                diceRollingStage = 1;
                if l_Value_30 > 0 and not v980.died then
                    cfv2 = Instance.new("CFrameValue");
                    cfv2.Value = cfa(random() * 4 * pi, random() * 4 * pi, random() * 4 * pi);
                    cfv22 = Instance.new("CFrameValue");
                    cfv2l = Instance.new("NumberValue");
                    die2 = require(l_Module3D_0:Clone()):Attach3D(l_3D2_0, v1235);
                    atch2 = partystuff.dice.FX.Attachment:Clone();
                    atch2.Parent = die2.Object3D.MODEL_CENTER;
                    die2:SetActive(true);
                    die2:SetCFrame(cfn());
                    l_3D_5.Position = ismobile and UDim2.new(0.44, 0, 0.355, -30) or UDim2.new(0.45, 0, 0.355, 0);
                    l_3D2_0.Position = ismobile and UDim2.new(0.56, 0, 0.355, -30) or UDim2.new(0.55, 0, 0.355, 0);
                    ts:Create(l_3D_5, TweenInfo.new(0.25), {
                        Size = v1299
                    }):Play();
                    ts:Create(l_3D2_0, TweenInfo.new(0.25), {
                        Size = v1300
                    }):Play();
                    coroutine.wrap(function() --[[ Line: 6146 ]]
                        -- upvalues: v1301 (copy)
                        rs:BindToRenderStep("DiceRolling", Enum.RenderPriority.Camera.Value, function() --[[ Line: 6147 ]]
                            if not cfv1 or not cfv2 or not cfv12 or not cfv22 or not cfv1l or not cfv2l then
                                rs:UnbindFromRenderStep("DiceRolling");
                                return;
                            else
                                die1:SetCFrame(cfv1.Value:Lerp(cfv12.Value, cfv1l.Value));
                                die2:SetCFrame(cfv2.Value:Lerp(cfv22.Value, cfv2l.Value));
                                return;
                            end;
                        end);
                        while diceRollingStage < 3 do
                            if diceRollingStage < 2 then
                                ts:Create(cfv1, v1301, {
                                    Value = cfv1.Value * cfa(1 * pi, 2.5 * pi, -0.1 * pi)
                                }):Play();
                            end;
                            ts:Create(cfv2, v1301, {
                                Value = cfv2.Value * cfa(1 * pi, 2.5 * pi, -0.1 * pi)
                            }):Play();
                            task.wait(0.05);
                        end;
                    end)();
                else
                    l_3D_5.Position = ismobile and UDim2.new(0.5, 0, 0.355, -30) or UDim2.new(0.5, 0, 0.355, 0);
                    ts:Create(l_3D_5, TweenInfo.new(0.25), {
                        Size = v1299
                    }):Play();
                    coroutine.wrap(function() --[[ Line: 6175 ]]
                        -- upvalues: v1239 (copy), v980 (copy), v1301 (copy)
                        if not v1239 and not v980.died then
                            rs:BindToRenderStep("DiceRolling", Enum.RenderPriority.Camera.Value, function() --[[ Line: 6177 ]]
                                if not cfv1 or not cfv12 or not cfv1l then
                                    rs:UnbindFromRenderStep("DiceRolling");
                                    return;
                                else
                                    die1:SetCFrame(cfv1.Value:Lerp(cfv12.Value, cfv1l.Value));
                                    return;
                                end;
                            end);
                        end;
                        while diceRollingStage < 3 do
                            local v1305 = cfv1.Value * cfa(1 * pi, 2.5 * pi, -0.1 * pi);
                            ts:Create(cfv1, v1301, {
                                Value = v1305
                            }):Play();
                            task.wait(0.05);
                        end;
                    end)();
                end;
                rollstate = "rolling";
                if dicer == player then
                    if uis.GamepadEnabled then
                        gpGuides = {
                            dice.Roll.GuideGamepad
                        };
                        pcGuides = {
                            dice.Roll.Guide
                        };
                    elseif ismobile then
                        dice.Roll.Guide.Visible = false;
                    else
                        dice.Roll.Guide.Visible = true;
                    end;
                    if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then
                        dice.Roll.GuideGamepad.Visible = true;
                    elseif not ismobile then
                        dice.Roll.Guide.Visible = true;
                    end;
                end;
                local l_Roll_1 = dice.Roll;
                local v1307 = ismobile and UDim2.new(l_Roll_1.Size.X.Scale * 1.5, 0, l_Roll_1.Size.Y.Scale * 1.5, 0) or l_Roll_1.Size;
                l_Roll_1.Size = UDim2.new(0.2, 0, 0.2, 0);
                ts:Create(l_Roll_1, TweenInfo.new(0.2), {
                    Size = v1307
                }):Play();
                if ismobile and dicer == player then
                    dice.note.Visible = true;
                end;
                local l_Label_2 = l_Roll_1.Frame.Core.Label;
                rolled = false;
                local _ = v1236 and 2 or 1;
                local v1310 = v1234 and 6 or v980.died and 3 or 10;
                local v1311 = v980.died and 0.25 or v1239 and 0.25 or 0.03333333333333333;
                local v1312 = tick();
                local v1313 = 0;
                if v1234 then
                    local l_countdown_1 = v980.countdown;
                    local v1315 = 0;
                    local v1316 = TweenInfo.new(0.1);
                    local l_v1244_0 = v1244;
                    while not rolled and dice.Parent do
                        local v1318 = min(1, (tick() - v1312) / l_countdown_1);
                        v1244 = (v1313 - 1) % v1310 + 1;
                        l_Label_2.Text = v1244;
                        die1:SetCFrame(util.Die6SidedAngles[v1244]);
                        if v1244 ~= l_v1244_0 then
                            l_v1244_0 = v1244;
                            l_3D_5.Size = UDim2.new(v1299.X.Scale * 1.05, 0, v1299.Y.Scale * 1.05, 0);
                            ts:Create(l_3D_5, v1316, {
                                Size = v1299
                            }):Play();
                            local v1319 = dice.tick:Clone();
                            v1319.Name = "snd";
                            v1319.Pitch = 1 + random() * 0.25;
                            v1319.Parent = dice;
                            v1319:Play();
                            local l_v1319_0 = v1319 --[[ copy: 40 -> 53 ]];
                            task.delay(0.5, function() --[[ Line: 6255 ]]
                                -- upvalues: l_v1319_0 (copy)
                                l_v1319_0:Destroy();
                            end);
                        end;
                        if v1304 then
                            local v1321 = 1 - clamp((v1318 - 0.5) / 0.5, 0, 1);
                            v1304.BackgroundColor3 = Color3.new(1, v1321, v1321);
                            v1304.Size = UDim2.new((1 - v1318) * 0.5, 0, 0, ismobile and 4 or 8);
                            local v1322 = floor(v1318 * l_countdown_1);
                            if v1315 ~= v1322 and l_countdown_1 - v1322 <= 5 then
                                v1315 = v1322;
                                v1304.tick:Play();
                            end;
                        end;
                        step:Wait();
                        v1313 = ceil((tick() - v1312) / v1311);
                    end;
                    if v1304 then
                        v1304:Destroy();
                    end;
                elseif v980.died then
                    local l_countdown_2 = v980.countdown;
                    local v1324 = 0;
                    local v1325 = TweenInfo.new(0.1);
                    local l_v1244_1 = v1244;
                    while not rolled and dice.Parent do
                        local v1327 = min(1, (tick() - v1312) / l_countdown_2);
                        v1244 = (v1313 - 1) % v1310 + 1;
                        l_Label_2.Text = v1244;
                        die1:SetCFrame(util.Die3SidedAngles[v1244]);
                        if v1244 ~= l_v1244_1 then
                            l_v1244_1 = v1244;
                            l_3D_5.Size = UDim2.new(v1299.X.Scale * 1.05, 0, v1299.Y.Scale * 1.05, 0);
                            ts:Create(l_3D_5, v1325, {
                                Size = v1299
                            }):Play();
                            local v1328 = dice.tick:Clone();
                            v1328.Name = "snd";
                            v1328.Pitch = 1 + random() * 0.25;
                            v1328.Parent = dice;
                            v1328:Play();
                            local l_v1328_0 = v1328 --[[ copy: 40 -> 52 ]];
                            task.delay(0.5, function() --[[ Line: 6298 ]]
                                -- upvalues: l_v1328_0 (copy)
                                l_v1328_0:Destroy();
                            end);
                        end;
                        if v1304 then
                            local v1330 = 1 - clamp((v1327 - 0.5) / 0.5, 0, 1);
                            v1304.BackgroundColor3 = Color3.new(1, v1330, v1330);
                            v1304.Size = UDim2.new((1 - v1327) * 0.5, 0, 0, ismobile and 4 or 8);
                            local v1331 = floor(v1327 * l_countdown_2);
                            if v1324 ~= v1331 and l_countdown_2 - v1331 <= 5 then
                                v1324 = v1331;
                                v1304.tick:Play();
                            end;
                        end;
                        step:Wait();
                        v1313 = ceil((tick() - v1312) / v1311);
                    end;
                    if v1304 then
                        v1304:Destroy();
                    end;
                else
                    local l_countdown_3 = v980.countdown;
                    local v1333 = 0;
                    local l_v1244_2 = v1244;
                    while not rolled and dice.Parent do
                        local v1335 = min(1, (tick() - v1312) / l_countdown_3);
                        v1244 = ((v1313 - 1) % v1310 + 1) * v1335;
                        l_Label_2.Text = v1244;
                        if v1244 ~= l_v1244_2 then
                            l_v1244_2 = v1244;
                        end;
                        if v1304 then
                            local v1336 = 1 - clamp((v1335 - 0.5) / 0.5, 0, 1);
                            v1304.BackgroundColor3 = Color3.new(1, v1336, v1336);
                            v1304.Size = UDim2.new((1 - v1335) * 0.5, 0, 0, ismobile and 4 or 8);
                            local v1337 = floor(v1335 * l_countdown_3);
                            if v1333 ~= v1337 and l_countdown_3 - v1337 <= 5 then
                                v1333 = v1337;
                                v1304.tick:Play();
                            end;
                        end;
                        step:Wait();
                        v1313 = ceil((tick() - v1312) / v1311);
                    end;
                    if v1304 then
                        v1304:Destroy();
                    end;
                end;
                if v1245 then
                    v1245:Disconnect();
                end;
                dice.Roll.GuideGamepad.Visible = false;
                dice.Roll.Guide.Visible = false;
                pcGuides = {};
                gpGuides = {};
                rollstate = "postrolling";
                return;
            elseif v979 == "DissipateShield" then
                local v1338 = dolls[v980.plr];
                local v1339 = partystuff.assets.shieldDispel:Clone();
                v1339.Pitch = 1 + (random() - 0.5) * 0.2;
                v1339.Parent = v1338.HumanoidRootPart;
                v1339:Play();
                debris:AddItem(v1339, 5);
                local l_aura_1 = v1338.HumanoidRootPart.aura;
                local l_floor_1 = v1338.HumanoidRootPart.floor;
                l_aura_1.Take:Emit(20);
                l_aura_1.Appear:Emit(5);
                l_floor_1.ParticleEmitter:Destroy();
                l_aura_1.ParticleEmitter:Destroy();
                wait(2);
                l_aura_1:Destroy();
                l_floor_1:Destroy();
                return;
            elseif v979 == "Teleporter_Use" then
                mapOpen = false;
                trueDestination = v980.destination;
                return;
            elseif v979 == "Rolled" and dice then
                rolled = true;
                local l_GameFrame_1 = dice.GameFrame;
                local l_3D_6 = l_GameFrame_1["3D"];
                local l_3D2_1 = l_GameFrame_1["3D2"];
                local _ = l_3D_6.Size;
                local _ = l_3D2_1.Size;
                diceRollingStage = 2;
                mapOpen = false;
                if dicer == player then
                    dice.Roll.Guide.Visible = false;
                    dice.Roll.GuideGamepad.Visible = false;
                end;
                dice.note.Visible = false;
                dice["break"].Pitch = 0.95 + random() * 0.1;
                dice["break"]:Play();
                pcall(function() --[[ Line: 6409 ]]
                    dolls[dicer].Humanoid.Jump = true;
                    config.camerascriptable.Value = true;
                end);
                die1.Object3D:WaitForChild("MODEL_CENTER"):WaitForChild("Attachment"):WaitForChild("Aura");
                die1.Object3D.MODEL_CENTER.Attachment:WaitForChild("Shine");
                die1.Object3D.MODEL_CENTER.Attachment.Aura.Enabled = false;
                die1.Object3D.MODEL_CENTER.Attachment.Shine.Enabled = false;
                die1.Object3D.Die.Transparency = 1;
                l_3D_6.ImageLabel.Image = numIds[v980[1]];
                l_3D_6.ImageLabel.Size = UDim2.new(0, 0, 0, 0);
                coroutine.wrap(diceFX)(die1.Object3D.Die);
                if die2 then
                    task.delay(0.1, function() --[[ Line: 6458 ]]
                        -- upvalues: l_3D2_1 (copy), v980 (copy)
                        dice["break"].Pitch = 0.95 + random() * 0.1;
                        dice["break"]:Play();
                        diceRollingStage = 3;
                        die2.Object3D:WaitForChild("MODEL_CENTER"):WaitForChild("Attachment"):WaitForChild("Aura");
                        die2.Object3D.MODEL_CENTER.Attachment:WaitForChild("Shine");
                        die2.Object3D.MODEL_CENTER.Attachment.Aura.Enabled = false;
                        die2.Object3D.MODEL_CENTER.Attachment.Shine.Enabled = false;
                        die2.Object3D.Die.Transparency = 1;
                        l_3D2_1.ImageLabel.Image = numIds[v980[2]];
                        l_3D2_1.ImageLabel.Size = UDim2.new(0, 0, 0, 0);
                        coroutine.wrap(diceFX)(die2.Object3D.Die);
                        local v1347 = 0;
                        local v1348 = 0;
                        local v1349 = 0;
                        while v1348 < 1 do
                            v1348 = min(1, v1348 + v1349 / 0.3333333333333333);
                            v1347 = v1348 * 2;
                            local v1350 = clamp(v1347 % 2, 0, 2);
                            local v1351 = v1350 > 1 and 1 - (v1350 - 1) or v1350;
                            v1350 = easing.outSine(v1351, 0, 1, 1);
                            l_3D2_1.ImageLabel.Position = UDim2.new(0.5, 0, 0.5 - 1 * v1350, 0);
                            v1351 = min(1, v1348 * 2);
                            l_3D2_1.ImageLabel.Size = UDim2.new(0.5 * v1351, 0, 0.5 * v1351, 0);
                            v1349 = step:Wait();
                        end;
                        die2.Object3D.MODEL_CENTER.Attachment.Roll:Emit(25);
                        dice.roll.Pitch = 0.95 + random() * 0.1;
                        dice.roll:Play();
                    end);
                end;
                local v1352 = 0;
                local v1353 = 0;
                local v1354 = 0;
                while v1353 < 1 do
                    v1353 = min(1, v1353 + v1354 / 0.3333333333333333);
                    v1352 = v1353 * 2;
                    local v1355 = clamp(v1352 % 2, 0, 2);
                    local v1356 = v1355 > 1 and 1 - (v1355 - 1) or v1355;
                    v1355 = easing.outSine(v1356, 0, 1, 1);
                    l_3D_6.ImageLabel.Position = UDim2.new(0.5, 0, 0.5 - 1 * v1355, 0);
                    v1356 = min(1, v1353 * 2);
                    l_3D_6.ImageLabel.Size = UDim2.new(0.5 * v1356, 0, 0.5 * v1356, 0);
                    v1354 = step:Wait();
                end;
                die1.Object3D.MODEL_CENTER.Attachment.Roll:Emit(25);
                if v980[1] == 1 and not die2 then
                    dice.unlucky.Pitch = 0.95 + random() * 0.1;
                    dice.unlucky:Play();
                else
                    dice.roll.Pitch = 0.95 + random() * 0.1;
                    dice.roll:Play();
                end;
                task.wait(0.5);
                v980[2] = v980[2] or 0;
                local l_Scale_0 = l_3D_6.Size.X.Scale;
                local v1358 = l_Scale_0 - 0.1;
                local l_Scale_1 = l_3D2_1.Size.X.Scale;
                local v1360 = l_Scale_1 - 0.1;
                local l_Scale_2 = l_3D_6.Position.X.Scale;
                local v1362 = 0.5 - l_Scale_2;
                local l_Scale_3 = l_3D2_1.Position.X.Scale;
                local v1364 = 0.5 - l_Scale_3;
                local v1365 = 0;
                local v1366 = 0;
                while v1365 < 1 do
                    v1365 = min(1, v1365 + v1366 / 0.16666666666666666);
                    l_3D_6.Position = UDim2.new(l_Scale_2 + v1362 * v1365, 0, 0.355, l_3D_6.Position.Y.Offset);
                    l_3D2_1.Position = UDim2.new(l_Scale_3 + v1364 * v1365, 0, 0.355, l_3D2_1.Position.Y.Offset);
                    if die2 then
                        l_3D_6.Size = UDim2.new(l_Scale_0 - v1365 * v1358, 0, l_Scale_0 - v1365 * v1358, 0);
                        l_3D2_1.Size = UDim2.new(l_Scale_1 - v1365 * v1360, 0, l_Scale_1 - v1365 * v1360, 0);
                    end;
                    v1366 = step:Wait();
                end;
                l_3D_6.ImageLabel.Image = numIds[v980[1] + v980[2]];
                l_3D2_1.ImageLabel.Image = "";
                if die2 then
                    dice.notif:Play();
                    die1.Object3D.MODEL_CENTER.Attachment.Appear:Emit(1);
                    local v1367 = 0;
                    local v1368 = 0;
                    while v1367 < 1 do
                        v1367 = min(1, v1367 + v1368 / 0.125);
                        local v1369 = easing.outBack(v1367, 0, 1, 1, 9);
                        l_3D_6.Size = UDim2.new(l_Scale_0 - (1 - v1369) * v1358, 0, l_Scale_0 - (1 - v1369) * v1358, 0);
                        v1368 = step:Wait();
                    end;
                end;
                rs:UnbindFromRenderStep("DiceRolling");
                task.wait(0.5);
                die1:End();
                if die2 then
                    die2:End();
                end;
                if table.find(v980[3], "TrapBomb") then
                    local v1370 = partystuff.traps.TrapBomb.Model:Clone();
                    v1370.Name = "TrapBomb" .. dicer.partystuff.currentspace.Value.Name .. dicer.partystuff.currentspace.Value.Parent.Name;
                    local l_ObjectValue_1 = Instance.new("ObjectValue");
                    l_ObjectValue_1.Name = "TrapRef";
                    l_ObjectValue_1.Value = v1370;
                    l_ObjectValue_1.Parent = dicer.partystuff.currentspace.Value;
                    local l_PrimaryPart_4 = v1370.PrimaryPart;
                    local l_place_0 = l_PrimaryPart_4.place;
                    l_place_0.PlaybackSpeed = l_place_0.PlaybackSpeed + (random() - 0.5) * 0.1;
                    l_PrimaryPart_4.place.Playing = true;
                    l_place_0 = v1370:FindFirstChild("Dynamite");
                    local l_Size_4 = l_place_0.Size;
                    l_place_0.Size = l_place_0.Size / 20;
                    local v1375 = l_PrimaryPart_4.CFrame:ToObjectSpace(l_place_0.CFrame);
                    l_PrimaryPart_4.CFrame = dicer.partystuff.currentspace.Value.CFrame;
                    l_place_0.CFrame = l_PrimaryPart_4.CFrame * v1375;
                    v1370.Parent = partymap.ActiveTraps;
                    l_PrimaryPart_4.Attachment.Position = Vector3.new(0, 0.01 - dicer.partystuff.currentspace.Value.Size.Y / 2, 0);
                    l_PrimaryPart_4.Attachment.Boom:Emit(1);
                    l_PrimaryPart_4.Attachment.Flare:Emit(20);
                    ts:Create(l_place_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                        Size = l_Size_4
                    }):Play();
                end;
                if table.find(v980[3], "TrapBear") then
                    local v1376 = partystuff.traps.TrapBear.Model:Clone();
                    v1376.Name = "TrapBear" .. dicer.partystuff.currentspace.Value.Name .. dicer.partystuff.currentspace.Value.Parent.Name;
                    local l_ObjectValue_2 = Instance.new("ObjectValue");
                    l_ObjectValue_2.Name = "TrapRef";
                    l_ObjectValue_2.Value = v1376;
                    l_ObjectValue_2.Parent = dicer.partystuff.currentspace.Value;
                    local l_PrimaryPart_5 = v1376.PrimaryPart;
                    local l_place_1 = l_PrimaryPart_5.place;
                    l_place_1.PlaybackSpeed = l_place_1.PlaybackSpeed + (random() - 0.5) * 0.1;
                    l_PrimaryPart_5.place.Playing = true;
                    l_place_1 = v1376:FindFirstChild("Beartrap");
                    local v1380 = {};
                    local v1381 = {};
                    for _, v1383 in next, l_place_1:GetChildren() do
                        if v1383:IsA("BasePart") then
                            v1380[v1383] = v1383.Size;
                            v1383.Size = v1383.Size / 20;
                            local l_Motor6D_0 = v1383:FindFirstChildOfClass("Motor6D");
                            if l_Motor6D_0 then
                                v1381[v1383] = {
                                    l_Motor6D_0, 
                                    l_Motor6D_0.C0, 
                                    l_Motor6D_0.C1
                                };
                                l_Motor6D_0.C0 = l_Motor6D_0.C0 - l_Motor6D_0.C0.Position;
                                l_Motor6D_0.C1 = l_Motor6D_0.C1 - l_Motor6D_0.C1.Position;
                            end;
                        end;
                    end;
                    local v1385 = l_PrimaryPart_5.CFrame:ToObjectSpace(l_place_1.PrimaryPart.CFrame);
                    local l_Animator_0 = l_place_1.AnimationController.Animator;
                    local l_set_0 = l_Animator_0.set;
                    l_PrimaryPart_5.CFrame = dicer.partystuff.currentspace.Value.CFrame;
                    l_place_1.PrimaryPart.CFrame = l_PrimaryPart_5.CFrame * v1385;
                    v1376.Parent = partymap.ActiveTraps;
                    l_PrimaryPart_5.Attachment.Position = Vector3.new(0, 0.01 - dicer.partystuff.currentspace.Value.Size.Y / 2, 0);
                    l_PrimaryPart_5.Attachment.Boom:Emit(1);
                    l_PrimaryPart_5.Attachment.Flare:Emit(20);
                    local v1388 = l_Animator_0:LoadAnimation(l_set_0);
                    v1388:Play(0);
                    v1388:AdjustSpeed(0.001);
                    for v1389, v1390 in next, v1380 do
                        ts:Create(v1389, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                            Size = v1390
                        }):Play();
                        if v1381[v1389] then
                            ts:Create(v1381[v1389][1], TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                C0 = v1381[v1389][2], 
                                C1 = v1381[v1389][3]
                            }):Play();
                        end;
                    end;
                    wait(0.15);
                    v1388:AdjustSpeed(1);
                    return;
                end;
            elseif v979 == "Trap" then
                require(v980.module)(v980.space.TrapRef.Value, v980.plr, v980.shield, dolls[v980.plr], dollAnims, v980.currenttokens, {
                    dice = dice, 
                    numIds = numIds
                });
                v980.space.TrapRef:Destroy();
                return;
            elseif v979 == "Start_Waiting" then
                startingGui.note.Text = ismobile and "Some players are taking a while to join, tap and hold the screen to vote to start the game." or player.lastinputtype.Value == "gamepad" and "Some players are taking a while to join, press 'A' to vote to start the game." or "Some players are taking a while to join, press 'Spacebar' to vote to start the game.";
                local v1391 = 0;
                wsc_ib = uis.InputBegan:Connect(function(v1392, _) --[[ Line: 6705 ]]
                    -- upvalues: v1391 (ref)
                    if v1392.KeyCode == Enum.KeyCode.Space or v1392.KeyCode == Enum.KeyCode.ButtonA then
                        local l_Voted_0 = startingGui:FindFirstChild("Voted");
                        if not l_Voted_0 or l_Voted_0.Voted.Visible then
                            return;
                        else
                            coms:FireServer("VoteStart");
                            startingGui.note.Visible = false;
                            return;
                        end;
                    else
                        if v1392.UserInputType == Enum.UserInputType.Touch then
                            v1391 = v1391 + 1;
                            local l_Voted_1 = startingGui:FindFirstChild("Voted");
                            if not l_Voted_1 or l_Voted_1.Voted.Visible then
                                return;
                            else
                                local l_v1391_0 = v1391;
                                task.wait(2);
                                if l_v1391_0 == v1391 then
                                    coms:FireServer("VoteStart");
                                    startingGui.note.Visible = false;
                                end;
                            end;
                        end;
                        return;
                    end;
                end);
                wsc_ie = uis.InputEnded:Connect(function(v1397, _) --[[ Line: 6731 ]]
                    -- upvalues: v1391 (ref)
                    if v1397.UserInputType == Enum.UserInputType.Touch then
                        v1391 = v1391 + 1;
                    end;
                end);
                return;
            elseif v979 == "Start_WaitingNew" then
                local v1399 = startingGui.Voted:Clone();
                v1399.Name = "VClone";
                v1399.Visible = true;
                local v1400 = workspace.Spots["p" .. v980.Name];
                local v1401 = v1400.Position + v3n(0, v1400.Size.Y / 2 + 6.5, 0);
                local v1402, _ = camera:WorldToScreenPoint(v1401);
                v1399.Position = UDim2.new(0, v1402.X, 0, v1402.Y);
                coroutine.wrap(updateFramePosition)(v1399, v1401);
                ts:Create(v1399, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = UDim2.new(0.125, 0, 0.125, 0)
                }):Play();
                v1399.Parent = startingGui;
                v980.AncestryChanged:Connect(function(_, _) --[[ Line: 6747 ]]
                    -- upvalues: v980 (copy), v1399 (copy)
                    if not v980.Parent and v1399.Parent then
                        v1399:Destroy();
                    end;
                end);
                return;
            elseif v979 == "Start_Clean" then
                player.introvol.Value = 1;
                if wsc_ib then
                    wsc_ib:Disconnect();
                end;
                if wsc_ie then
                    wsc_ie:Disconnect();
                end;
                startingGui:Destroy();
                ts:Create(game.Lighting, TweenInfo.new(2), {
                    Brightness = 1.981, 
                    Ambient = Color3.new(0.6, 0.6, 0.6), 
                    OutdoorAmbient = Color3.new(0.6, 0.6, 0.6)
                }):Play();
                ts:Create(workspace.LightingPart.Far, TweenInfo.new(2), {
                    Brightness = 0
                }):Play();
                ts:Create(workspace.LightingPart.Close, TweenInfo.new(2), {
                    Brightness = 0
                }):Play();
                ts:Create(workspace.HubMap.HubDetails.Shade, TweenInfo.new(2), {
                    Transparency = 1
                }):Play();
                local v1406 = {};
                for _, v1408 in next, workspace.Spots:GetChildren() do
                    local l_SpotFX_0 = v1408:FindFirstChild("SpotFX");
                    if l_SpotFX_0 then
                        ts:Create(l_SpotFX_0.Spotlight.SpotLight, TweenInfo.new(2), {
                            Brightness = 0
                        }):Play();
                        v1406[#v1406 + 1] = l_SpotFX_0.Beam;
                    end;
                end;
                local v1410 = 0;
                local v1411 = 0;
                while v1410 < 1 do
                    v1410 = min(1, v1410 + v1411 / 2);
                    local v1412 = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.85 + 0.15 * v1410), 
                        NumberSequenceKeypoint.new(1, 0.85 + 0.15 * v1410)
                    });
                    for _, v1414 in next, v1406 do
                        v1414.Transparency = v1412;
                    end;
                    v1411 = step:Wait();
                end;
            elseif v979 == "Start_Rolling" then
                if wsc_ib then
                    wsc_ib:Disconnect();
                end;
                if wsc_ie then
                    wsc_ie:Disconnect();
                end;
                if startingGui then
                    startingGui:Destroy();
                end;
                local v1415 = workspace.Spots["p" .. v980.plr.Name];
                local v1416 = v1415.Position + v3n(0, v1415.Size.Y / 2 + 7.5, 0);
                local v1417, _ = camera:WorldToScreenPoint(v1416);
                local v1419 = partystuff.StartDiceGui:Clone();
                v1419.Rolled.Position = UDim2.new(0, v1417.X, 0, v1417.Y);
                coroutine.wrap(updateFramePosition)(v1419.Rolled, v1416);
                local l_Die12Sided_0 = partystuff.dice.Die12Sided;
                local l_3D_7 = v1419.GameFrame["3D"];
                local l_Module3D_1 = v1419.GameFrame.Module3D;
                local v1423 = TweenInfo.new(0.1, Enum.EasingStyle.Linear);
                local l_CFrameValue_0 = Instance.new("CFrameValue");
                local v1425 = require(l_Module3D_1:Clone()):Attach3D(l_3D_7, l_Die12Sided_0);
                local v1426 = partystuff.dice.FX.Attachment:Clone();
                v1426.Parent = v1425.Object3D.MODEL_CENTER;
                v1425:SetActive(true);
                v1425:SetCFrame(cfn());
                local v1427 = nil;
                if v980.plr == player then
                    v1427 = partystuff.barTimer:Clone();
                    v1427.Parent = player.PlayerGui.GameGui.NotificationBar;
                end;
                startingRollers[v980.plr] = {
                    true, 
                    v1419, 
                    v1425, 
                    v1426, 
                    l_CFrameValue_0
                };
                v1419.Roll.Frame.Visible = false;
                local v1428 = nil;
                if v980.plr == player then
                    local v1429 = ismobile and UDim2.new(l_3D_7.Size.X.Scale * 1.5, 0, l_3D_7.Size.Y.Scale * 1.5, 0) or l_3D_7.Size;
                    l_3D_7.Size = UDim2.new(0.015, 0, 0.015, 0);
                    RunCam();
                    if uis.GamepadEnabled then
                        gpGuides[#gpGuides + 1] = v1419.Roll.GuideGamepad;
                        pcGuides[#pcGuides + 1] = v1419.Roll.Guide;
                    elseif ismobile then
                        v1419.note.Visible = true;
                        v1419.Roll.Guide.Visible = false;
                    end;
                    if uis.GamepadEnabled and player.lastinputtype.Value ~= "pc" then
                        v1419.Roll.GuideGamepad.Visible = true;
                    elseif not ismobile then
                        v1419.Roll.Guide.Visible = true;
                    end;
                    v1428 = v1419.Roll.Frame.Core.Label;
                    v1419.Roll.Position = UDim2.new(0, v1417.X, 0, v1417.Y);
                    coroutine.wrap(updateFramePosition)(v1419.Roll, v1416);
                    v1419.Roll.Size = UDim2.new(0, 0, 0, 0);
                    v1419.Roll.Visible = true;
                    ts:Create(v1419.Roll, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = UDim2.new(ismobile and 0.2 or 0.15, 0, ismobile and 0.2 or 0.15, 0)
                    }):Play();
                    l_3D_7.Position = UDim2.new(0, v1417.X, 0, v1417.Y - 76 + (ismobile and 30 or 0));
                    ts:Create(l_3D_7, TweenInfo.new(0.2), {
                        Size = v1429
                    }):Play();
                    coroutine.wrap(function() --[[ Line: 6862 ]]
                        -- upvalues: l_Die12Sided_0 (copy), v980 (copy), v1425 (copy), l_CFrameValue_0 (copy), v1423 (copy)
                        local v1430 = cfn(0, 0, -l_Die12Sided_0.Size.Z);
                        rs:BindToRenderStep("StartDiceRolling_" .. v980.plr.Name, Enum.RenderPriority.Camera.Value, function() --[[ Line: 6864 ]]
                            -- upvalues: v1425 (ref), l_CFrameValue_0 (ref), v1430 (copy)
                            v1425:SetCFrame(l_CFrameValue_0.Value, v1430);
                        end);
                        local v1431 = 0;
                        local v1432 = 0;
                        while startingRollers[v980.plr][1] do
                            v1431 = v1431 + v1432 * 1 / 1;
                            local v1433 = clamp(v1431 % 2, 0, 2);
                            local v1434 = v1433 > 1 and 1 - (v1433 - 1) or v1433;
                            v1433 = inOutSine(v1434, 0, 1, 1);
                            v1434 = l_CFrameValue_0.Value * cfa(-v1432 * 20 * v1433, v1432 * 20, v1432 * 20 * (1 - v1433));
                            ts:Create(l_CFrameValue_0, v1423, {
                                Value = v1434
                            }):Play();
                            v1432 = task.wait(0.05);
                        end;
                    end)();
                    local _ = v1419.Roll.Frame;
                    startingRollers[v980.plr][6] = uis.InputBegan:Connect(function(v1436) --[[ Line: 6890 ]]
                        -- upvalues: v980 (copy), v1419 (copy)
                        if v1436.UserInputType == Enum.UserInputType.MouseButton1 or v1436.UserInputType == Enum.UserInputType.Touch then
                            startingRollers[v980.plr][6]:Disconnect();
                            v1419:WaitForChild("note", 10).Visible = false;
                            coms:FireServer("Start_Rolled");
                            return;
                        else
                            if v1436.KeyCode == Enum.KeyCode.Space or v1436.KeyCode == Enum.KeyCode.ButtonA then
                                startingRollers[v980.plr][6]:Disconnect();
                                coms:FireServer("Start_Rolled");
                            end;
                            return;
                        end;
                    end);
                else
                    v1426.Aura.Enabled = false;
                    v1426.Shine.Enabled = false;
                    v1425.Object3D.Die.Color = Color3.new(0.8, 0.8, 0.8);
                    local v1437 = ismobile and l_3D_7.Size or UDim2.new(l_3D_7.Size.X.Scale / 1.5, 0, l_3D_7.Size.Y.Scale / 1.5, 0);
                    l_3D_7.Size = UDim2.new(0.015, 0, 0.015, 0);
                    v1428 = v1419.RollNotme.Frame.Core.Label;
                    v1419.RollNotme.Position = UDim2.new(0, v1417.X, 0, v1417.Y);
                    coroutine.wrap(updateFramePosition)(v1419.RollNotme, v1416);
                    v1419.RollNotme.Size = UDim2.new(0, 0, 0, 0);
                    ts:Create(v1419.RollNotme, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = UDim2.new(ismobile and 0.1 or 0.075, 0, ismobile and 0.1 or 0.075, 0)
                    }):Play();
                    l_3D_7.Position = UDim2.new(0, v1417.X, 0, v1417.Y - 30);
                    ts:Create(l_3D_7, TweenInfo.new(0.2), {
                        Size = v1437
                    }):Play();
                    coroutine.wrap(function() --[[ Line: 6918 ]]
                        -- upvalues: l_Die12Sided_0 (copy), v980 (copy), v1425 (copy), l_CFrameValue_0 (copy), v1423 (copy)
                        local v1438 = cfn(0, 0, -l_Die12Sided_0.Size.Z * 2);
                        rs:BindToRenderStep("StartDiceRolling_" .. v980.plr.Name, Enum.RenderPriority.Camera.Value, function() --[[ Line: 6920 ]]
                            -- upvalues: v1425 (ref), l_CFrameValue_0 (ref), v1438 (copy)
                            v1425:SetCFrame(l_CFrameValue_0.Value, v1438);
                        end);
                        local v1439 = 0;
                        local v1440 = 0;
                        while startingRollers[v980.plr][1] do
                            v1439 = v1439 + v1440 * 1 / 1;
                            local v1441 = clamp(v1439 % 2, 0, 2);
                            local v1442 = v1441 > 1 and 1 - (v1441 - 1) or v1441;
                            v1441 = inOutSine(v1442, 0, 1, 1);
                            v1442 = l_CFrameValue_0.Value * cfa(-v1440 * 20 * v1441, v1440 * 20, v1440 * 20 * (1 - v1441));
                            ts:Create(l_CFrameValue_0, v1423, {
                                Value = v1442
                            }):Play();
                            v1440 = task.wait(0.05);
                        end;
                    end)();
                end;
                v1419.Parent = player.PlayerGui;
                local l_countdown_4 = v980.countdown;
                local v1444 = tick();
                local v1445 = 0;
                local v1446 = 0;
                local _ = 0;
                while startingRollers[v980.plr][1] and v980.plr.Parent do
                    local v1448 = min(1, (tick() - v1444) / l_countdown_4);
                    v1428.Text = (v1446 - 1) % 12 + 1;
                    if v1427 then
                        local v1449 = 1 - clamp((v1448 - 0.5) / 0.5, 0, 1);
                        v1427.BackgroundColor3 = Color3.new(1, v1449, v1449);
                        v1427.Size = UDim2.new((1 - v1448) * 0.5, 0, 0, ismobile and 4 or 8);
                        local v1450 = floor(v1448 * l_countdown_4);
                        if v1445 ~= v1450 and l_countdown_4 - v1450 <= 5 then
                            v1445 = v1450;
                            v1427.tick:Play();
                        end;
                    end;
                    step:Wait();
                    v1446 = ceil((tick() - v1444) / 0.03333333333333333);
                end;
                if v1427 then
                    v1427:Destroy();
                end;
                if not v980.plr.Parent then
                    v1419:Destroy();
                end;
                pcGuides = {};
                gpGuides = {};
                return;
            elseif v979 == "Start_Rolled" then
                local v1451 = startingRollers[v980[1]][2];
                local v1452 = v1451:WaitForChild("GameFrame", 10):WaitForChild("3D", 10);
                local v1453 = nil;
                local v1454 = nil;
                if player == v980[1] then
                    v1453 = v1451.Roll;
                    v1451.note.Visible = false;
                    v1453.Guide.Visible = false;
                    v1453.GuideGamepad.Visible = false;
                    v1453.Frame.background.grad:Destroy();
                    ts:Create(v1453, TweenInfo.new(0.067, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = UDim2.new(ismobile and 0.125 or 0.1, 0, ismobile and 0.125 or 0.1, 0)
                    }):Play();
                else
                    v1453 = v1451.RollNotme;
                    ts:Create(v1453, TweenInfo.new(0.067, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = UDim2.new(ismobile and 0.1 or 0.075, 0, ismobile and 0.1 or 0.075, 0)
                    }):Play();
                    v1454 = v980[1].AncestryChanged:Connect(function(_, _) --[[ Line: 6999 ]]
                        -- upvalues: v1451 (copy)
                        v1451:Destroy();
                    end);
                end;
                pcall(function() --[[ Line: 7003 ]]
                    hubDolls[player].Humanoid.Jump = true;
                end);
                if startingRollers[v980[1]][6] then
                    startingRollers[v980[1]][6]:Disconnect();
                end;
                startingRollers[v980[1]][1] = nil;
                local v1457 = cfa(0, rad(0), 0);
                local v1458 = v980[2];
                local v1459 = util.Dice12SidedAngles[v1458];
                ts:Create(startingRollers[v980[1]][5], TweenInfo.new(0.05), {
                    Value = v1457 * v1459
                }):Play();
                startingRollers[v980[1]][3].Object3D.MODEL_CENTER.Attachment.Aura.Enabled = false;
                startingRollers[v980[1]][3].Object3D.MODEL_CENTER.Attachment.Shine.Enabled = false;
                startingRollers[v980[1]][3].Object3D.Die.Transparency = 1;
                v1452.ImageLabel.Image = numIds[v1458];
                v1452.ImageLabel.Size = UDim2.new(0, 0, 0, 0);
                coroutine.wrap(diceFX)(startingRollers[v980[1]][3].Object3D.Die);
                if player == v980[1] then
                    v1451["break"].Pitch = 0.95 + random() * 0.1;
                    v1451["break"]:Play();
                else
                    local v1460 = v1451["break"];
                    v1460.Volume = v1460.Volume / 2.2;
                    v1451["break"].Pitch = 0.95 + random() * 0.1;
                    v1451["break"]:Play();
                end;
                local _ = v1452.Size;
                local v1462 = 0;
                local v1463 = 0;
                local v1464 = 0;
                while v1463 < 1 do
                    v1463 = min(1, v1463 + v1464 / 0.3333333333333333);
                    v1462 = v1463 * 2;
                    local v1465 = clamp(v1462 % 2, 0, 2);
                    local v1466 = v1465 > 1 and 1 - (v1465 - 1) or v1465;
                    v1465 = easing.outSine(v1466, 0, 1, 1);
                    v1452.ImageLabel.Position = UDim2.new(0.5, 0, 0.5 - 1 * v1465, 0);
                    v1466 = min(1, v1463 * 2);
                    v1452.ImageLabel.Size = UDim2.new(0.5 * v1466, 0, 0.5 * v1466, 0);
                    v1464 = step:Wait();
                end;
                if player == v980[1] then
                    startingRollers[v980[1]][3].Object3D.MODEL_CENTER.Attachment.Roll:Emit(25);
                end;
                rs:UnbindFromRenderStep("StartDiceRolling_" .. v980[1].Name);
                if player == v980[1] then
                    v1451.roll.Pitch = 0.95 + math.random() * 0.1;
                    v1451.roll:Play();
                end;
                if v1454 then
                    v1454:Disconnect();
                    return;
                end;
            elseif v979 == "Start_Results" then
                local v1467 = {
                    "st", 
                    "nd", 
                    "rd", 
                    "th"
                };
                local v1468 = nil;
                for v1469, v1470 in next, startingRollers do
                    if v1469 and v1469.Parent then
                        coroutine.wrap(function() --[[ Line: 7079 ]]
                            -- upvalues: v1470 (copy)
                            local v1471 = v1470[2]:WaitForChild("GameFrame", 10):WaitForChild("3D", 10);
                            local l_Size_6 = v1471.Size;
                            local v1473 = l_Size_6.X.Scale - 0.05;
                            local v1474 = 0;
                            local v1475 = 0;
                            while v1474 < 1 do
                                v1474 = min(1, v1474 + v1475 / 0.16666666666666666);
                                v1471.Size = UDim2.new(l_Size_6.X.Scale - v1474 * v1473, 0, l_Size_6.X.Scale - v1474 * v1473, 0);
                                v1475 = step:Wait();
                            end;
                            v1470[3]:End();
                            v1471.ImageLabel.Image = "";
                        end)();
                        ts:Create(v1470[2].Roll, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = UDim2.new(0, 0, 0, 0)
                        }):Play();
                        ts:Create(v1470[2].RollNotme, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = UDim2.new(0, 0, 0, 0)
                        }):Play();
                        v1468 = v1469.AncestryChanged:Connect(function(_, _) --[[ Line: 7097 ]]
                            -- upvalues: v1470 (copy)
                            if v1470[2] and v1470[2].Parent then
                                v1470[2]:Destroy();
                            end;
                        end);
                        task.wait(0.025);
                    end;
                end;
                task.wait(1);
                local _ = #v980;
                for v1479, v1480 in next, v980 do
                    if v1480 and v1480.Parent then
                        local v1481 = startingRollers[v1480][2];
                        v1481.Rolled.Visible = true;
                        v1481.Rolled.Label.Text = tostring(v1479) .. v1467[min(#v1467, v1479)];
                        local v1482 = easing.inQuart(1 - v1479 / #v980, 0, 1, 1);
                        ts:Create(v1481.Rolled, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = UDim2.new(0.075 + 0.125 * v1482, 0, 0.075 + 0.125 * v1482, 0)
                        }):Play();
                        task.wait(0.1);
                    end;
                end;
                task.wait(1);
                return;
            elseif v979 == "Start_Beginning" then
                task.spawn(function() --[[ Line: 7119 ]]
                    contentProvider:PreloadAsync({
                        partymap
                    });
                end);
                local v1483 = require(partymap.BeginningCinematic);
                playing = v980.sort;
                CreateTGUI();
                player.CharacterAdded:Connect(function(_) --[[ Line: 7125 ]]
                    CreateTGUI(config.focused.Value);
                end);
                coroutine.wrap(function() --[[ Line: 7128 ]]
                    playerWinsNodes = {};
                    local v1485 = {};
                    for _, v1487 in next, playing do
                        if v1487 and v1487.Parent then
                            v1485[#v1485 + 1] = v1487;
                        end;
                    end;
                    for _, v1489 in next, v1485 do
                        if not v1489 or v1489.Parent then

                        end;
                    end;
                end)();
                dollFolder = Instance.new("Folder");
                dollFolder.Name = "Players";
                dollFolder.Parent = partymap;
                dolls = {};
                dollAnims = {};
                for _, v1491 in next, playing do
                    if not v1491.Parent then
                        warn(v1491, "left or something, Start_Beginning");
                    else
                        if not v1491.Character or not v1491.Character.Parent then
                            warn(v1491, "character not in workspace, Start_Beginning");
                        end;
                        local l_FirstChild_0 = partystuff.CharacterModels:FindFirstChild(v1491.Name);
                        if not l_FirstChild_0 then
                            warn("Character not found to clone, Start_Beginning");
                            l_FirstChild_0 = partystuff.CharacterModels:WaitForChild(v1491.Name);
                        end;
                        local v1493 = l_FirstChild_0:Clone();
                        local l_ObjectValue_3 = Instance.new("ObjectValue");
                        l_ObjectValue_3.Name = "doll";
                        l_ObjectValue_3.Value = v1493;
                        l_ObjectValue_3.Parent = v1491.partystuff;
                        v1493.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
                        v1493.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false);
                        v1493.Humanoid.WalkSpeed = partymap:FindFirstChild("WalkingSpeed") and partymap.WalkingSpeed.Value or 24;
                        local l_NumberValue_0 = Instance.new("NumberValue");
                        l_NumberValue_0.Name = "yOffset";
                        l_NumberValue_0.Parent = v1493;
                        local l_BoolValue_1 = Instance.new("BoolValue");
                        l_BoolValue_1.Name = "frozen";
                        l_BoolValue_1.Parent = v1493;
                        v1493.Parent = dollFolder;
                        task.delay(0, function() --[[ Line: 7209 ]]
                            -- upvalues: l_NumberValue_0 (copy), v1493 (copy), v1491 (copy)
                            l_NumberValue_0.Value = v1493.Humanoid.RigType == Enum.HumanoidRigType.R15 and v1493.Humanoid.HipHeight + v1493.Humanoid.BodyHeightScale.Value or 3;
                            FreezeDoll(v1493, startSpace);
                            dollAnims[v1491] = {};
                            local l_Animator_1 = v1493.Humanoid:FindFirstChild("Animator");
                            if not l_Animator_1 then
                                l_Animator_1 = Instance.new("Animator");
                                l_Animator_1.Parent = v1493.Humanoid;
                            end;
                            local l_next_0 = next;
                            local l_animations_1 = partystuff.animations;
                            local v1500 = v1493.Humanoid.RigType == Enum.HumanoidRigType.R15 and "R15" or "R6";
                            for _, v1502 in l_next_0, l_animations_1[v1500]:GetChildren() do
                                dollAnims[v1491][v1502.Name] = l_Animator_1:LoadAnimation(v1502);
                            end;
                        end);
                        task.spawn(function() --[[ Line: 7226 ]]
                            -- upvalues: v1493 (copy), v1491 (copy)
                            while task.wait(0.1) and v1493.PrimaryPart and v1493.Parent do
                                if v1493.PrimaryPart.Position.Y < 500 then
                                    local l_Value_33 = v1491.partystuff.currentspace.Value;
                                    if l_Value_33:IsA("Model") then
                                        l_Value_33 = l_Value_33.PrimaryPart;
                                    end;
                                    v1493.PrimaryPart.CFrame = cfn(l_Value_33.Position, l_Value_33.Position + v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z)) * cfn(0, v1493.yOffset.Value + l_Value_33.Size.Y / 2, 0);
                                    v1493.PrimaryPart.Velocity = v3n();
                                    warn("Player doll", v1491, "fell into void and was recovered.");
                                end;
                            end;
                        end);
                        NoCollisions(v1493);
                        coroutine.wrap(require(script["Animation" .. (v1493.Humanoid.RigType == Enum.HumanoidRigType.R6 and "R6" or "")]))(v1493, v1491.Character.Animate);
                        dolls[v1491] = v1493;
                    end;
                end;
                for v1504, _ in next, startingRollers do
                    startingRollers[v1504][2]:Destroy();
                end;
                local _ = TweenInfo.new(4, Enum.EasingStyle.Linear);
                local v1507 = uGui:Clone();
                v1507.title.Text = config.settings.chosenmap.Value;
                v1507.Parent = player.PlayerGui;
                task.delay(3, function() --[[ Line: 7254 ]]
                    -- upvalues: v1507 (copy)
                    ts:Create(v1507.title, TweenInfo.new(0.9), {
                        TextTransparency = 0, 
                        TextStrokeTransparency = 0
                    }):Play();
                    task.delay(3.5, function() --[[ Line: 7256 ]]
                        -- upvalues: v1507 (ref)
                        ts:Create(v1507.title, TweenInfo.new(0.9), {
                            TextTransparency = 1, 
                            TextStrokeTransparency = 1
                        }):Play();
                    end);
                end);
                local v1508 = partystuff.TransitionScreen:Clone();
                local l_cutter_0 = v1508.cutter;
                local l_frame_0 = l_cutter_0.subframe.frame;
                local _ = l_frame_0.logo;
                local l_image_0 = l_frame_0.loading.image;
                l_cutter_0.Position = UDim2.new(-1.5, 0, 0.5, 0);
                l_frame_0.Position = UDim2.new(1.5, 0, 0.5, 0);
                v1508.Parent = player.PlayerGui;
                task.spawn(function() --[[ Line: 7298 ]]
                    -- upvalues: l_image_0 (copy)
                    local v1513 = TweenInfo.new(0.3, Enum.EasingStyle.Linear);
                    for _ = 1, 50 do
                        ts:Create(l_image_0, v1513, {
                            Rotation = l_image_0.Rotation + 90
                        }):Play();
                        task.wait(0.2);
                    end;
                end);
                local v1515 = 0;
                local v1516 = 0;
                while v1515 < 1 do
                    v1515 = min(1, v1515 + v1516 / 0.75);
                    l_cutter_0.Position = UDim2.new(-1.5 + v1515 * 2, 0, 0.5, 0);
                    l_frame_0.Position = UDim2.new(1.5 - v1515, 0, 0.5, 0);
                    v1516 = step:Wait();
                end;
                l_cutter_0.Position = UDim2.new(0.5, 0, 0.5, 0);
                l_frame_0.Position = UDim2.new(0.5, 0, 0.5, 0);
                coroutine.wrap(function() --[[ Line: 7316 ]]
                    for _, v1518 in next, replicatedFirst.originalLighting:GetChildren() do
                        game.Lighting[v1518.Name] = v1518.Value;
                    end;
                    for _, v1520 in pairs(partymap.maplighting:GetChildren()) do
                        if v1520.Name == "ambient" then
                            game.Lighting.Ambient = v1520.Value;
                        elseif v1520.Name == "brightness" then
                            game.Lighting.Brightness = math.clamp(v1520.Value, 0, 1) * 1.981;
                        elseif v1520.Name == "colorshift_bottom" then
                            game.Lighting.ColorShift_Bottom = v1520.Value;
                        elseif v1520.Name == "colorshift_top" then
                            game.Lighting.ColorShift_Top = v1520.Value;
                        elseif v1520.Name == "globalshadows" then
                            game.Lighting.GlobalShadows = v1520.Value;
                        elseif v1520.Name == "outdoorambient" then
                            game.Lighting.OutdoorAmbient = v1520.Value;
                        elseif v1520.Name == "geographiclatitude" then
                            game.Lighting.GeographicLatitude = v1520.Value;
                        elseif v1520.Name == "timeofday" then
                            game.Lighting.TimeOfDay = v1520.Value;
                        elseif v1520.Name == "clocktime" then
                            game.Lighting.ClockTime = v1520.Value;
                        elseif v1520.Name == "fogcolor" then
                            game.Lighting.FogColor = v1520.Value;
                        elseif v1520.Name == "fogend" then
                            game.Lighting.FogEnd = v1520.Value;
                        elseif v1520.Name == "fogstart" then
                            game.Lighting.FogStart = v1520.Value;
                        elseif v1520.Name == "environmentdiffusescale" then
                            game.Lighting.EnvironmentDiffuseScale = v1520.Value;
                        elseif v1520.Name == "environmentspecularscale" then
                            game.Lighting.EnvironmentSpecularScale = v1520.Value;
                        elseif v1520.Name == "watertransparency" then
                            workspace.Terrain.WaterTransparency = v1520.Value;
                        elseif v1520.Name ~= "regColorCorrection" and v1520.Name ~= "regColorGrading" then
                            local v1521 = v1520:clone();
                            if v1521:IsA("BlurEffect") then
                                v1521.Enabled = false;
                            end;
                            v1521.Parent = game.Lighting;
                        end;
                    end;
                    for _, v1523 in next, workspace.Spots:GetChildren() do
                        local l_SpotFX_1 = v1523:FindFirstChild("SpotFX");
                        if l_SpotFX_1 then
                            l_SpotFX_1:Destroy();
                        end;
                    end;
                end)();
                task.delay(1, function() --[[ Line: 7367 ]]
                    -- upvalues: v1515 (ref), v1516 (ref), l_cutter_0 (copy), l_frame_0 (copy), v1508 (copy)
                    v1515 = 0;
                    v1516 = 0;
                    while v1515 < 1 do
                        v1515 = min(1, v1515 + v1516 / 0.75);
                        l_cutter_0.Position = UDim2.new(v1515 * 2 + 0.5, 0, 0.5, 0);
                        l_frame_0.Position = UDim2.new(0.5 - v1515, 0, 0.5, 0);
                        v1516 = step:Wait();
                    end;
                    v1508:Destroy();
                end);
                camera.FieldOfView = 70;
                coroutine.wrap(function() --[[ Line: 7379 ]]
                    hubDetails = workspace.HubMap:FindFirstChild("HubDetails");
                    if not hubDetails then
                        warn("WHERE THE HECKIN IS THE MAP DETAILS?!");
                        return;
                    else
                        hubDetails.Shade.Transparency = 1;
                        return;
                    end;
                end)();
                v1483();
                task.spawn(function() --[[ Line: 7389 ]]
                    -- upvalues: v1507 (copy)
                    ts:Create(v1507:WaitForChild("Frame"), TweenInfo.new(0.9), {
                        BackgroundTransparency = 0
                    }):Play();
                end);
                CreateMGUI(config.focused.Value);
                return;
            elseif v979 == "Setup" then
                return;
            elseif v979 == "Tokens" then
                if v981 and dice and dice.Parent then
                    dice:Destroy();
                    print("Destroyed 4228");
                end;
                coroutine.wrap(DisplayCoinAdd)(v980.amount, v981);
                if v980.amount < 0 then
                    DropTokens(v980.amount, v980.plr);
                else
                    coroutine.wrap(AddTokens)(v980.amount, dolls[dicer].PrimaryPart.Position);
                end;
                if v981 then
                    if v980.amount > 0 then
                        local l_Celebrate_0 = dollAnims[v980.plr].Celebrate;
                        l_Celebrate_0:Play(0.3, nil, 1);
                        l_Celebrate_0.TimePosition = 0.3;
                        task.wait(0.7);
                        l_Celebrate_0:Stop(0.3);
                        return;
                    else
                        local l_Sad_0 = dollAnims[v980.plr].Sad;
                        l_Sad_0:Play(nil, nil, 1.5);
                        l_Sad_0.TimePosition = 3.5;
                        task.wait(1.3);
                        l_Sad_0:Stop(0.5);
                        return;
                    end;
                end;
            elseif v979 == "StealTokens" then
                tGui.thief:Play();
                local l_Confused_0 = dollAnims[v980.plr].Confused;
                l_Confused_0:Play(0.3, nil, 0.667);
                l_Confused_0.TimePosition = 0.6;
                task.wait(1.5);
                l_Confused_0:Stop(0.3);
                coroutine.wrap(function() --[[ Line: 7431 ]]
                    -- upvalues: v980 (copy)
                    local l_Celebrate_1 = dollAnims[v980.plr].Celebrate;
                    l_Celebrate_1:Play(0.3, nil, 1);
                    l_Celebrate_1.TimePosition = 0.3;
                    task.wait(0.7);
                    l_Celebrate_1:Stop(0.3);
                end)();
                for _, v1530 in next, v980.tokenData do
                    coroutine.wrap(function() --[[ Line: 7439 ]]
                        -- upvalues: v1530 (copy)
                        local l_Tantrum_0 = dollAnims[v1530[1]].Tantrum;
                        l_Tantrum_0:Play(0.3, nil, 1.25);
                        l_Tantrum_0.TimePosition = 0.3;
                        task.wait(1.8);
                        l_Tantrum_0:Stop(0.3);
                    end)();
                    coroutine.wrap(DisplayCoinAdd)(v1530[2]);
                    DropTokens(v1530[2], v980.plr, dolls[v1530[1]].HumanoidRootPart.Position);
                    task.wait(0.5);
                end;
                return;
            elseif v979 == "Action" then
                if dice and dice.Parent then
                    dice:Destroy();
                    print("Destroyed 4228");
                end;
                local v1532 = dolls[v980.plr];
                local l_Humanoid_12 = v1532.Humanoid;
                if v980.space.action:FindFirstChild("pointTo") then
                    local l_Unit_5 = (v980.space.action.pointTo.Value.Position - l_Humanoid_12.Torso.Position).Unit;
                    TweenPlayer(cfn(v980.space.Position, v980.space.Position + v3n(l_Unit_5.X, 0, l_Unit_5.Z)) * cfn(0, v1532.yOffset.Value + v980.space.Size.Y / 2, 0), l_Humanoid_12.Torso, v1532);
                end;
                require(v980.space.action)(v980.plr, v980.roll, v1532, v980.currentTokens, UpdateFormation, dollAnims, FreezeDoll);
                return;
            elseif v979 == "CustomMovementEvent" then
                local v1535 = dolls[v980.plr];
                local _ = v1535.Humanoid;
                local l_ccs_2 = ccs;
                l_ccs_2[v1535] = l_ccs_2[v1535] + 1;
                dice.Enabled = false;
                require(v980.module)(v980.plr, v1535, v980.currentTokens, UpdateFormation, dollAnims, TweenPlayer);
                dice.Enabled = true;
                return;
            elseif v979 == "UpdateWins" then
                for _, v1539 in next, playerWinsNodes do
                    local v1540 = v1539[1];
                    local v1541 = v1539[2];
                    local l_amount_4 = v1540.Frame.start.coins.ImageLabel.amount;
                    if not v1541 or not v1541.Parent then
                        v1540.Frame.Portrait.Thumb.ImageColor3 = Color3.new(0.5, 0.5, 0.5);
                        v1540.Frame.Portrait.strike.Visible = true;
                    else
                        l_amount_4.Text = v1541.partystuff.tokens.Value;
                    end;
                end;
                return;
            elseif v979 == "AwardWins" then
                player.lvlbarup.Value = true;
                player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = false;
                focusingOnHub = true;
                hubDetails.Parent = workspace.HubMap;
                for _, v1544 in next, replicatedFirst.originalLighting:GetChildren() do
                    game.Lighting[v1544.Name] = v1544.Value;
                end;
                for _, v1546 in next, hubDolls do
                    local l_players_FirstChild_0 = players:FindFirstChild(v1546.Name);
                    if l_players_FirstChild_0 and isDeadPlr(l_players_FirstChild_0) and config.currentround.Value < config.settings.gameturns.Value then
                        local l_Animator_2 = v1546.Humanoid.Animator;
                        local v1549 = v1546.Humanoid.RigType == Enum.HumanoidRigType.R15;
                        local l_Highlight_0 = Instance.new("Highlight");
                        l_Highlight_0.DepthMode = Enum.HighlightDepthMode.Occluded;
                        l_Highlight_0.FillColor = Color3.new(0, 0, 0);
                        l_Highlight_0.OutlineTransparency = 1;
                        l_Highlight_0.Parent = v1546;
                        debris:AddItem(l_Highlight_0, 20);
                        local v1551 = l_Animator_2:LoadAnimation(partystuff.animations[v1549 and "R15" or "R6"].Sleep);
                        v1551:Play(0);
                        task.delay(20, function() --[[ Line: 7510 ]]
                            -- upvalues: v1551 (copy)
                            v1551:Stop();
                        end);
                    end;
                end;
                RunCam(workspace.campart);
                task.wait(1);
                for _, v1553 in next, hubDolls do
                    local l_players_FirstChild_1 = players:FindFirstChild(v1553.Name);
                    local v1555 = v980[v1553.Name];
                    if l_players_FirstChild_1 and isDeadPlr(l_players_FirstChild_1) and config.currentround.Value < config.settings.gameturns.Value then
                        local v1556 = partystuff.deadGui:Clone();
                        v1556.Size = UDim2.new();
                        v1556.StudsOffsetWorldSpace = Vector3.new(0, 3, 0, 0);
                        v1556.Parent = v1553;
                        ts:Create(v1556, TweenInfo.new(0.3333333333333333), {
                            Size = UDim2.fromScale(4, 4), 
                            StudsOffsetWorldSpace = Vector3.new(0, 5, 0, 0)
                        }):Play();
                        local v1557 = tGui.deaded:Clone();
                        v1557.Parent = v1553.PrimaryPart;
                        v1557.PlaybackSpeed = 5 + (random() - 0.5) * 0.5;
                        v1557:Play();
                        debris:AddItem(v1557, 2);
                        if v1555 and v1555 > 0 then
                            local v1558 = workspace.Spots["p" .. v1553.Name];
                            local v1559 = v1558.Position + v3n(0, v1558.Size.Y / 2 + 8, 0);
                            local _, _ = camera:WorldToScreenPoint(v1559);
                            task.delay(0.6, function() --[[ Line: 7537 ]]
                                -- upvalues: v1556 (copy), v1559 (copy), v1558 (copy)
                                ts:Create(v1556, TweenInfo.new(0.3333333333333333), {
                                    Size = UDim2.fromScale(0, 0)
                                }):Play();
                                local v1562 = partystuff.dice.DieSlow:Clone();
                                v1562.Size = v1562.Size * 35;
                                v1562.Anchored = false;
                                local v1563 = Instance.new("Attachment", v1562);
                                local v1564 = {};
                                for _, v1566 in next, partystuff.AwardFX:GetChildren() do
                                    local v1567 = v1566:Clone();
                                    v1564[v1567.Name] = v1567;
                                    v1567.Parent = v1563;
                                end;
                                local l_Part_0 = Instance.new("Part");
                                l_Part_0.Size = v3n(1, 1, 1);
                                l_Part_0.Transparency = 1;
                                l_Part_0.Anchored = true;
                                l_Part_0.CanCollide = false;
                                l_Part_0.CFrame = cfn(v1559);
                                local v1569 = Instance.new("Weld", l_Part_0);
                                v1569.Part0 = l_Part_0;
                                v1569.Part1 = v1562;
                                local l_collect_0 = v1562.collect;
                                l_collect_0.PlaybackSpeed = 1.8 + (random() - 0.5) * 0.1;
                                l_collect_0.Playing = true;
                                local l_Size_7 = v1562.Size;
                                v1562.Size = v1562.Size / 10;
                                v1562.CFrame = cfn(v1559);
                                v1562.Parent = l_Part_0;
                                l_Part_0.Parent = v1558;
                                task.spawn(function() --[[ Line: 7567 ]]
                                    -- upvalues: v1569 (copy)
                                    for _ = 1, 4 do
                                        ts:Create(v1569, TweenInfo.new(0.75, Enum.EasingStyle.Linear), {
                                            C0 = v1569.C0 * cfa(0, 3, 0)
                                        }):Play();
                                        task.wait(0.5);
                                    end;
                                end);
                                ts:Create(l_Part_0, TweenInfo.new(0.25), {
                                    CFrame = l_Part_0.CFrame + v3n(0, l_Size_7.Y / 2, 0)
                                }):Play();
                                ts:Create(v1562, TweenInfo.new(0.25), {
                                    Size = l_Size_7
                                }):Play();
                                task.delay(1.5, function() --[[ Line: 7575 ]]
                                    -- upvalues: l_Part_0 (copy), l_Size_7 (copy), v1562 (copy), v1564 (copy)
                                    ts:Create(l_Part_0, TweenInfo.new(0.25), {
                                        CFrame = l_Part_0.CFrame - v3n(0, l_Size_7.Y * 2, 0)
                                    }):Play();
                                    ts:Create(v1562, TweenInfo.new(0.25), {
                                        Size = l_Size_7 / 10
                                    }):Play();
                                    debris:AddItem(l_Part_0, 1.15);
                                    task.wait(0.2);
                                    v1562.Transparency = 1;
                                    v1564.Take:Emit(1);
                                    v1564.StarTake:Emit(12);
                                    local l_Sound_7 = Instance.new("Sound");
                                    l_Sound_7.RollOffMinDistance = 75;
                                    l_Sound_7.Volume = 1;
                                    l_Sound_7.Name = "pt";
                                    l_Sound_7.SoundId = math.random() < 0.5 and "rbxassetid://7240473313" or "rbxassetid://7240473379";
                                    l_Sound_7.Parent = l_Part_0;
                                    l_Sound_7.Pitch = 1 + (math.random() - 0.5) * 0.1;
                                    l_Sound_7:Play();
                                end);
                                task.delay(0.25, function() --[[ Line: 7592 ]]
                                    -- upvalues: v1564 (copy)
                                    v1564.Appear:Emit(1);
                                    v1564.StarAppear:Emit(12);
                                    v1564.fxAppear:Emit(48);
                                end);
                            end);
                        else
                            task.delay(1.8, function() --[[ Line: 7599 ]]
                                -- upvalues: v1556 (copy)
                                ts:Create(v1556, TweenInfo.new(0.3333333333333333), {
                                    Size = UDim2.fromScale(0, 0), 
                                    StudsOffsetWorldSpace = Vector3.new(0, 3, 0, 0)
                                }):Play();
                            end);
                        end;
                    elseif v1555 and v1555 > 0 then
                        local v1574 = workspace.Spots["p" .. v1553.Name];
                        local v1575 = v1574.Position + v3n(0, v1574.Size.Y / 2 + 8, 0);
                        local _, _ = camera:WorldToScreenPoint(v1575);
                        if config.currentround.Value == config.settings.gameturns.Value then
                            task.spawn(function() --[[ Line: 7611 ]]
                                -- upvalues: l_players_FirstChild_1 (copy)
                                local l_Celebrate_2 = hubDollAnims[l_players_FirstChild_1].Celebrate;
                                l_Celebrate_2:Play(0.3, nil, 1);
                                l_Celebrate_2.TimePosition = 0.3;
                                task.wait(0.7);
                                l_Celebrate_2:Stop(0.3);
                            end);
                            local v1579 = partystuff.crystals.Main:Clone();
                            v1579.Anchored = false;
                            local v1580 = Instance.new("Attachment", v1579);
                            local v1581 = {};
                            for _, v1583 in next, partystuff.AwardFX:GetChildren() do
                                local v1584 = v1583:Clone();
                                v1581[v1584.Name] = v1584;
                                v1584.Parent = v1580;
                            end;
                            local l_Part_1 = Instance.new("Part");
                            l_Part_1.Size = v3n(1, 1, 1);
                            l_Part_1.Transparency = 1;
                            l_Part_1.Anchored = true;
                            l_Part_1.CanCollide = false;
                            l_Part_1.CFrame = cfn(v1575);
                            local v1586 = Instance.new("Weld", l_Part_1);
                            v1586.Part0 = l_Part_1;
                            v1586.Part1 = v1579;
                            local l_collect_1 = v1579.collect;
                            l_collect_1.PlaybackSpeed = 1 + (random() - 0.5) * 0.1;
                            l_collect_1.Playing = true;
                            local l_Size_8 = v1579.Size;
                            v1579.Size = v1579.Size / 10;
                            v1579.CFrame = cfn(v1575);
                            v1579.Parent = l_Part_1;
                            l_Part_1.Parent = v1574;
                            task.spawn(function() --[[ Line: 7644 ]]
                                -- upvalues: v1586 (copy)
                                for _ = 1, 4 do
                                    ts:Create(v1586, TweenInfo.new(0.75, Enum.EasingStyle.Linear), {
                                        C0 = v1586.C0 * cfa(0, 3, 0)
                                    }):Play();
                                    task.wait(0.5);
                                end;
                            end);
                            ts:Create(l_Part_1, TweenInfo.new(0.25), {
                                CFrame = l_Part_1.CFrame + v3n(0, l_Size_8.Y / 2, 0)
                            }):Play();
                            ts:Create(v1579, TweenInfo.new(0.25), {
                                Size = l_Size_8
                            }):Play();
                            task.delay(1.5, function() --[[ Line: 7652 ]]
                                -- upvalues: l_Part_1 (copy), l_Size_8 (copy), v1579 (copy), v1581 (copy)
                                ts:Create(l_Part_1, TweenInfo.new(0.25), {
                                    CFrame = l_Part_1.CFrame - v3n(0, l_Size_8.Y * 2, 0)
                                }):Play();
                                ts:Create(v1579, TweenInfo.new(0.25), {
                                    Size = l_Size_8 / 10
                                }):Play();
                                debris:AddItem(l_Part_1, 5);
                                task.wait(0.2);
                                v1579.Transparency = 1;
                                v1581.Take:Emit(1);
                                v1581.StarTake:Emit(12);
                                local l_Sound_8 = Instance.new("Sound");
                                l_Sound_8.RollOffMinDistance = 75;
                                l_Sound_8.Volume = 1;
                                l_Sound_8.Name = "pt";
                                l_Sound_8.SoundId = math.random() < 0.5 and "rbxassetid://7240473313" or "rbxassetid://7240473379";
                                l_Sound_8.Parent = l_Part_1;
                                l_Sound_8.Pitch = 1 + (math.random() - 0.5) * 0.1;
                                l_Sound_8:Play();
                            end);
                            task.delay(0.25, function() --[[ Line: 7669 ]]
                                -- upvalues: v1581 (copy)
                                v1581.Appear:Emit(1);
                                v1581.StarAppear:Emit(12);
                                v1581.fxAppear:Emit(48);
                            end);
                        else
                            local v1591 = partymap:FindFirstChild("DieRewardID") and partymap.DieRewardID.Value or 1;
                            local v1592 = partystuff.dice[v1591 == 1 and "Die10" or v1591 == 2 and "Die12" or v1591 == 3 and "Die15" or v1591 == 4 and "Die20"]:Clone();
                            v1592.Size = v1592.Size * 35;
                            v1592.Anchored = false;
                            local v1593 = Instance.new("Attachment", v1592);
                            local v1594 = {};
                            for _, v1596 in next, partystuff.AwardFX:GetChildren() do
                                local v1597 = v1596:Clone();
                                v1594[v1597.Name] = v1597;
                                v1597.Parent = v1593;
                            end;
                            local l_Part_2 = Instance.new("Part");
                            l_Part_2.Size = v3n(1, 1, 1);
                            l_Part_2.Transparency = 1;
                            l_Part_2.Anchored = true;
                            l_Part_2.CanCollide = false;
                            l_Part_2.CFrame = cfn(v1575);
                            local v1599 = Instance.new("Weld", l_Part_2);
                            v1599.Part0 = l_Part_2;
                            v1599.Part1 = v1592;
                            local l_collect_2 = v1592.collect;
                            l_collect_2.PlaybackSpeed = 1.8 + (random() - 0.5) * 0.1;
                            l_collect_2.Playing = true;
                            local l_Size_9 = v1592.Size;
                            v1592.Size = v1592.Size / 10;
                            v1592.CFrame = cfn(v1575);
                            v1592.Parent = l_Part_2;
                            l_Part_2.Parent = v1574;
                            task.spawn(function() --[[ Line: 7704 ]]
                                -- upvalues: v1599 (copy)
                                for _ = 1, 4 do
                                    ts:Create(v1599, TweenInfo.new(0.75, Enum.EasingStyle.Linear), {
                                        C0 = v1599.C0 * cfa(0, 3, 0)
                                    }):Play();
                                    task.wait(0.5);
                                end;
                            end);
                            ts:Create(l_Part_2, TweenInfo.new(0.25), {
                                CFrame = l_Part_2.CFrame + v3n(0, l_Size_9.Y / 2, 0)
                            }):Play();
                            ts:Create(v1592, TweenInfo.new(0.25), {
                                Size = l_Size_9
                            }):Play();
                            task.delay(1.5, function() --[[ Line: 7712 ]]
                                -- upvalues: l_Part_2 (copy), l_Size_9 (copy), v1592 (copy), v1594 (copy)
                                ts:Create(l_Part_2, TweenInfo.new(0.25), {
                                    CFrame = l_Part_2.CFrame - v3n(0, l_Size_9.Y * 2, 0)
                                }):Play();
                                ts:Create(v1592, TweenInfo.new(0.25), {
                                    Size = l_Size_9 / 10
                                }):Play();
                                debris:AddItem(l_Part_2, 1.15);
                                task.wait(0.2);
                                v1592.Transparency = 1;
                                v1594.Take:Emit(1);
                                v1594.StarTake:Emit(12);
                                local l_Sound_9 = Instance.new("Sound");
                                l_Sound_9.RollOffMinDistance = 75;
                                l_Sound_9.Volume = 1;
                                l_Sound_9.Name = "pt";
                                l_Sound_9.SoundId = math.random() < 0.5 and "rbxassetid://7240473313" or "rbxassetid://7240473379";
                                l_Sound_9.Parent = l_Part_2;
                                l_Sound_9.Pitch = 1 + (math.random() - 0.5) * 0.1;
                                l_Sound_9:Play();
                            end);
                            task.delay(0.25, function() --[[ Line: 7729 ]]
                                -- upvalues: v1594 (copy)
                                v1594.Appear:Emit(1);
                                v1594.StarAppear:Emit(12);
                                v1594.fxAppear:Emit(48);
                            end);
                            task.spawn(function() --[[ Line: 7777 ]]
                                -- upvalues: l_players_FirstChild_1 (copy)
                                local l_Celebrate_3 = hubDollAnims[l_players_FirstChild_1].Celebrate;
                                l_Celebrate_3:Play(0.3, nil, 1);
                                l_Celebrate_3.TimePosition = 0.3;
                                task.wait(0.7);
                                l_Celebrate_3:Stop(0.3);
                            end);
                        end;
                    else
                        local v1605 = tGui.downer:Clone();
                        v1605.Name = "cc";
                        v1605.Pitch = 0.95 + math.random() * 0.1;
                        v1605.Parent = v1553.PrimaryPart;
                        v1605:Play();
                        debris:AddItem(v1605, 1);
                        task.spawn(function() --[[ Line: 7792 ]]
                            -- upvalues: l_players_FirstChild_1 (copy)
                            if hubDollAnims[l_players_FirstChild_1] then
                                local l_Sad_1 = hubDollAnims[l_players_FirstChild_1].Sad;
                                l_Sad_1:Play(nil, nil, 1.5);
                                l_Sad_1.TimePosition = 3.5;
                                task.wait(1.3);
                                l_Sad_1:Stop(0.5);
                            end;
                        end);
                    end;
                    task.wait(1 / #players:GetChildren());
                end;
                task.delay(3, function() --[[ Line: 7954 ]]
                    if (config.currentround.Value == math.floor(config.settings.gameturns.Value / 2) + 1 or config.currentround.Value == config.settings.gameturns.Value) and not workspace.HubMap:FindFirstChild("trig") then
                        workspace.HubMap:WaitForChild("trig");
                    end;
                    player.lvlbarup.Value = false;
                    local v1607 = partystuff.TransitionScreen:Clone();
                    local l_cutter_1 = v1607.cutter;
                    local l_frame_1 = l_cutter_1.subframe.frame;
                    local _ = l_frame_1.logo;
                    local l_image_1 = l_frame_1.loading.image;
                    l_cutter_1.Position = UDim2.new(-1.5, 0, 0.5, 0);
                    l_frame_1.Position = UDim2.new(1.5, 0, 0.5, 0);
                    v1607.Parent = player.PlayerGui;
                    task.spawn(function() --[[ Line: 7967 ]]
                        -- upvalues: l_image_1 (copy)
                        local v1612 = TweenInfo.new(0.3, Enum.EasingStyle.Linear);
                        for _ = 1, 50 do
                            ts:Create(l_image_1, v1612, {
                                Rotation = l_image_1.Rotation + 90
                            }):Play();
                            task.wait(0.2);
                        end;
                    end);
                    local v1614 = 0;
                    local v1615 = 0;
                    while v1614 < 1 do
                        v1614 = min(1, v1614 + v1615 / 0.75);
                        l_cutter_1.Position = UDim2.new(v1614 * 2 + -1.5, 0, 0.5, 0);
                        l_frame_1.Position = UDim2.new(1.5 - v1614, 0, 0.5, 0);
                        v1615 = step:Wait();
                    end;
                    l_cutter_1.Position = UDim2.new(0.5, 0, 0.5, 0);
                    l_frame_1.Position = UDim2.new(0.5, 0, 0.5, 0);
                    if config.turnstate.Value == "" then
                        config.turn:GetPropertyChangedSignal("Value"):Wait();
                    end;
                    v1614 = 0;
                    v1615 = 0;
                    while v1614 < 1 do
                        v1614 = min(1, v1614 + v1615 / 0.75);
                        l_cutter_1.Position = UDim2.new(v1614 * 2 + 0.5, 0, 0.5, 0);
                        l_frame_1.Position = UDim2.new(0.5 - v1614, 0, 0.5, 0);
                        v1615 = step:Wait();
                    end;
                    v1607:Destroy();
                end);
                task.wait(5);
                return;
            elseif v979 == "Shop" then
                local l_outBack_3 = easing.outBack;
                local l_inBack_2 = easing.inBack;
                local l_Shop_2 = partymap.Shop;
                local l_Stock_0 = l_Shop_2.Stock;
                local l_ShopModules_2 = l_Shop_2.ShopModules;
                local v1621 = {
                    l_ShopModules_2.ItemA.Canvas.ShopUI.Frame, 
                    l_ShopModules_2.ItemB.Canvas.ShopUI.Frame, 
                    l_ShopModules_2.ItemC.Canvas.ShopUI.Frame, 
                    l_ShopModules_2.ItemD.Canvas.ShopUI.Frame
                };
                local l_CloseBoard_0 = l_Shop_2.CloseBoard;
                local l_PrimaryPart_6 = l_CloseBoard_0.PrimaryPart;
                local l_CFrame_13 = l_PrimaryPart_6.CFrame;
                local v1625 = {};
                for _, v1627 in next, l_CloseBoard_0:GetChildren() do
                    if v1627 ~= l_PrimaryPart_6 then
                        v1625[v1627] = l_PrimaryPart_6.CFrame:ToObjectSpace(v1627.CFrame);
                    end;
                end;
                local l_Frame_8 = l_CloseBoard_0.Canvas.CloseUI.Frame;
                local l_bvuton_0 = l_Frame_8.bvuton;
                local l_butonframe_0 = l_Frame_8.butonframe;
                local v1631 = nil;
                if v980.plr == player then
                    v1631 = partystuff.barTimer:Clone();
                    v1631.Parent = player.PlayerGui.GameGui.NotificationBar;
                    local v1632 = {};
                    sCcs = {};
                    if dice then
                        dice.Enabled = false;
                    end;
                    config.camerascriptable.Value = true;
                    local l_CFrame_14 = workspace.CurrentCamera.CFrame;
                    local l_CFrame_15 = l_Shop_2.campart.CFrame;
                    l_Shop_2.campart.CFrame = cfn();
                    l_Frame_8.Parent.Enabled = true;
                    mGui.Minimap.Frame.Visible = false;
                    task.spawn(function() --[[ Line: 8042 ]]
                        -- upvalues: l_outBack_3 (copy), l_PrimaryPart_6 (copy), l_CFrame_13 (copy), v1625 (copy)
                        local v1635 = 0;
                        local v1636 = 0;
                        while v1635 < 1 do
                            v1635 = min(1, v1635 + v1636 / 0.6);
                            local v1637 = l_outBack_3(v1635, 0, 1, 1, 5);
                            l_PrimaryPart_6.CFrame = l_CFrame_13 + v3n(0, 3 * v1637, 0);
                            for v1638, v1639 in next, v1625 do
                                v1638.CFrame = l_PrimaryPart_6.CFrame * v1639;
                            end;
                            v1636 = rStep:Wait();
                        end;
                    end);
                    coroutine.wrap(makeinvisi)(dolls[dicer], 1);
                    ts:Create(workspace.CurrentCamera, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        CFrame = l_CFrame_15
                    }):Play();
                    task.wait(0.5);
                    l_Frame_8.Parent.AlwaysOnTop = true;
                    local v1640 = false;
                    sCcs[#sCcs + 1] = l_bvuton_0.MouseButton1Click:Connect(function() --[[ Line: 8062 ]]

                    end);
                    local l_BackgroundColor3_2 = l_butonframe_0.BackgroundColor3;
                    local v1642 = Color3.new(l_BackgroundColor3_2.r * 0.75, l_BackgroundColor3_2.g * 0.75, l_BackgroundColor3_2.b * 0.75);
                    sCcs[#sCcs + 1] = l_bvuton_0.MouseEnter:connect(function() --[[ Line: 8074 ]]
                        -- upvalues: l_butonframe_0 (copy), v1642 (copy)
                        ts:Create(l_butonframe_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            BackgroundColor3 = v1642
                        }):Play();
                    end);
                    sCcs[#sCcs + 1] = l_bvuton_0.InputBegan:connect(function(v1643) --[[ Line: 8077 ]]
                        -- upvalues: l_butonframe_0 (copy), v1642 (copy), v1640 (ref)
                        if v1643.UserInputType == Enum.UserInputType.Touch and v1643.UserInputState == Enum.UserInputState.Begin or v1643.UserInputType == Enum.UserInputType.MouseButton1 then
                            ts:Create(l_butonframe_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                BackgroundColor3 = v1642
                            }):Play();
                            v1640 = true;
                            for _, v1645 in next, sCcs do
                                v1645:Disconnect();
                            end;
                            coms:FireServer("DoneShopping");
                        end;
                    end);
                    sCcs[#sCcs + 1] = l_bvuton_0.MouseLeave:connect(function() --[[ Line: 8087 ]]
                        -- upvalues: l_butonframe_0 (copy), l_BackgroundColor3_2 (copy)
                        ts:Create(l_butonframe_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            BackgroundColor3 = l_BackgroundColor3_2
                        }):Play();
                    end);
                    sCcs[#sCcs + 1] = l_bvuton_0.InputEnded:connect(function(v1646) --[[ Line: 8090 ]]
                        -- upvalues: l_butonframe_0 (copy), l_BackgroundColor3_2 (copy)
                        if v1646.UserInputType == Enum.UserInputType.MouseButton1 or v1646.UserInputType == Enum.UserInputType.Touch then
                            ts:Create(l_butonframe_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                BackgroundColor3 = l_BackgroundColor3_2
                            }):Play();
                        end;
                    end);
                    local v1647 = partystuff.ShopGuiToolTip:Clone();
                    local l_Tooltip_1 = v1647.Tooltip;
                    local l_TooltipBasic_0 = v1647.TooltipBasic;
                    sCcs[#sCcs + 1] = uis.InputChanged:Connect(function(v1650) --[[ Line: 8099 ]]
                        -- upvalues: l_Tooltip_1 (copy), l_TooltipBasic_0 (copy)
                        if v1650.UserInputType == Enum.UserInputType.MouseMovement then
                            l_Tooltip_1.Position = UDim2.new(0, v1650.Position.X, 0, v1650.Position.Y);
                            l_TooltipBasic_0.Position = UDim2.new(0, v1650.Position.X, 0, v1650.Position.Y);
                        end;
                    end);
                    local v1651 = nil;
                    local function v1656(v1652, v1653, v1654) --[[ Line: 8107 ]] --[[ Name: Tooltip ]]
                        -- upvalues: v1651 (ref), l_Tooltip_1 (copy), l_TooltipBasic_0 (copy), v1632 (copy)
                        if not v1652 then
                            if not v1654 or v1654 == v1651 then
                                l_Tooltip_1.Visible = false;
                                l_TooltipBasic_0.Visible = false;
                                return;
                            end;
                        elseif v1652.Description then
                            v1651 = v1654;
                            local v1655 = Color3.new(v1652.Colour.r * 0.75, v1652.Colour.g * 0.75, v1652.Colour.b * 0.75);
                            l_Tooltip_1.frame.BackgroundColor3 = v1652.Colour;
                            l_Tooltip_1.frame.desc.BackgroundColor3 = v1655;
                            l_Tooltip_1.frame.setting.BackgroundColor3 = v1655;
                            l_Tooltip_1.frame.start.BackgroundColor3 = v1655;
                            l_Tooltip_1.frame.title.label.Text = v1652.Title;
                            l_Tooltip_1.frame.setting.collectable.label.Text = v1652.Description;
                            l_Tooltip_1.frame.desc.thumb.Image = "rbxassetid://" .. v1652.Thumbnail;
                            l_Tooltip_1.frame.desc.title.Text = v1652.Statistics or "";
                            l_Tooltip_1.frame.desc.tag.price.Text = v1652.Cost;
                            if v1653.Value == 0 then
                                l_Tooltip_1.frame.start.coins.nostock.Visible = true;
                                l_Tooltip_1.frame.start.coins.note.Visible = false;
                                l_Tooltip_1.frame.start.coins.notebuy.Visible = false;
                                l_Tooltip_1.frame.start.coins.nobuy.Visible = false;
                            elseif v1632[v1653] then
                                l_Tooltip_1.frame.start.coins.nostock.Visible = false;
                                l_Tooltip_1.frame.start.coins.note.Visible = false;
                                l_Tooltip_1.frame.start.coins.notebuy.Visible = false;
                                l_Tooltip_1.frame.start.coins.nobuy.Visible = true;
                            elseif player.partystuff.tokens.Value < v1652.Cost then
                                l_Tooltip_1.frame.start.coins.nostock.Visible = false;
                                l_Tooltip_1.frame.start.coins.note.Visible = true;
                                l_Tooltip_1.frame.start.coins.notebuy.Visible = false;
                                l_Tooltip_1.frame.start.coins.nobuy.Visible = false;
                            else
                                l_Tooltip_1.frame.start.coins.nostock.Visible = false;
                                l_Tooltip_1.frame.start.coins.note.Visible = false;
                                l_Tooltip_1.frame.start.coins.notebuy.Visible = true;
                                l_Tooltip_1.frame.start.coins.nobuy.Visible = false;
                                if ismobile then
                                    l_Tooltip_1.frame.start.coins.notebuy.Text = "Tap again to buy!";
                                elseif uis.GamepadEnabled then
                                    l_Tooltip_1.frame.start.coins.notebuy.Text = "'A' to buy!";
                                else
                                    l_Tooltip_1.frame.start.coins.notebuy.Text = "Click to buy!";
                                end;
                            end;
                            if ismobile then
                                l_Tooltip_1.Size = UDim2.fromScale(0.4, 0.65);
                            end;
                            l_Tooltip_1.Visible = true;
                            return;
                        end;
                    end;
                    local v1657 = RaycastParams.new();
                    v1657.FilterType = Enum.RaycastFilterType.Include;
                    v1657.FilterDescendantsInstances = {
                        l_ShopModules_2, 
                        l_CloseBoard_0
                    };
                    local v1658 = nil;
                    sCcs[#sCcs + 1] = uis.InputBegan:Connect(function(v1659, _) --[[ Line: 8165 ]]
                        -- upvalues: l_Tooltip_1 (copy), l_TooltipBasic_0 (copy), v1657 (copy), v1658 (ref), v1656 (copy)
                        if v1659.UserInputType == Enum.UserInputType.Touch then
                            l_Tooltip_1.Position = UDim2.new(0, v1659.Position.X - l_Tooltip_1.AbsoluteSize.X / 2, 0, v1659.Position.Y - l_Tooltip_1.AbsoluteSize.Y);
                            l_TooltipBasic_0.Position = UDim2.new(0, v1659.Position.X, 0, v1659.Position.Y);
                            local v1661 = camera:ScreenPointToRay(v1659.Position.X, v1659.Position.Y, 0);
                            local v1662 = workspace:Raycast(v1661.Origin, v1661.Direction * 256, v1657);
                            if v1662 then
                                print(v1662, v1662.Instance);
                                return;
                            else
                                print("no result");
                                if v1658 and not v1658.Parent.Frame.Frame.Check.Visible then
                                    ts:Create(v1658.Parent.Frame.overlay, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        BackgroundTransparency = 1
                                    }):Play();
                                end;
                                v1658 = nil;
                                v1656();
                            end;
                        end;
                    end);
                    local l_outSine_0 = easing.outSine;
                    local _ = {};
                    local v1665 = 0;
                    for _, v1667 in next, l_Stock_0:GetChildren() do
                        v1665 = v1665 + 1;
                        local l_Name_3 = v1667.Name;
                        local v1669 = util.Items[l_Name_3];
                        local v1670 = v1621[v1665];
                        if v1667.Value > 0 then
                            v1670.Parent.AlwaysOnTop = true;
                            task.delay(v1665 * 0.075, function() --[[ Line: 8194 ]]
                                -- upvalues: v1670 (copy), l_outSine_0 (copy)
                                local l_Parent_6 = v1670.Parent.Parent.Parent;
                                local l_PrimaryPart_7 = l_Parent_6.PrimaryPart;
                                local l_CFrame_16 = l_PrimaryPart_7.CFrame;
                                local v1674 = {};
                                for _, v1676 in next, l_Parent_6:GetChildren() do
                                    if v1676 ~= l_PrimaryPart_7 then
                                        v1674[v1676] = l_PrimaryPart_7.CFrame:ToObjectSpace(v1676.CFrame);
                                    end;
                                end;
                                local v1677 = 0;
                                local v1678 = 0;
                                while v1677 < 1 do
                                    v1677 = min(1, v1677 + v1678 / 0.9);
                                    local v1679 = l_outSine_0(v1677, 0, 1, 1, 1.5);
                                    l_PrimaryPart_7.CFrame = l_CFrame_16 + v3n(0, 0.5 * v1679, 0);
                                    for v1680, v1681 in next, v1674 do
                                        v1680.CFrame = l_PrimaryPart_7.CFrame * v1681;
                                    end;
                                    v1678 = rStep:Wait();
                                end;
                            end);
                        end;
                        local l_bvuton_1 = v1670.bvuton;
                        local l_Frame_9 = v1670.Frame;
                        local l_overlay_0 = l_Frame_9.overlay;
                        l_overlay_0.Active = false;
                        l_overlay_0.BackgroundTransparency = 1;
                        local v1685 = nil;
                        if v1667.Value == 0 then
                            l_overlay_0.Active = true;
                            l_overlay_0.BackgroundTransparency = 0.5;
                        end;
                        sCcs[#sCcs + 1] = l_bvuton_1.MouseButton1Down:Connect(function() --[[ Line: 8228 ]]

                        end);
                        sCcs[#sCcs + 1] = l_bvuton_1.MouseEnter:connect(function() --[[ Line: 8243 ]]
                            -- upvalues: v1667 (copy), v1632 (copy), l_overlay_0 (copy), v1670 (copy), l_Tooltip_1 (copy), l_TooltipBasic_0 (copy), v1656 (copy), v1669 (copy), l_bvuton_1 (copy)
                            if not ismobile then
                                if v1667.Value >= 0 and not v1632[v1667] then
                                    ts:Create(l_overlay_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        BackgroundTransparency = 0.5
                                    }):Play();
                                end;
                                if player.lastinputtype.Value ~= "pc" then
                                    local v1686 = camera:WorldToScreenPoint(v1670.Parent.Parent.Position);
                                    l_Tooltip_1.Position = UDim2.new(0, v1686.X - l_Tooltip_1.AbsoluteSize.X / 2, 0, v1686.Y - l_Tooltip_1.AbsoluteSize.Y - 50);
                                    l_TooltipBasic_0.Position = UDim2.new(0, v1686.X, 0, v1686.Y);
                                end;
                                v1656(v1669, v1667, l_bvuton_1);
                            end;
                        end);
                        sCcs[#sCcs + 1] = l_bvuton_1.InputBegan:connect(function(v1687) --[[ Line: 8256 ]]
                            -- upvalues: v1658 (ref), l_bvuton_1 (copy), v1667 (copy), v1632 (copy), l_overlay_0 (copy), v1656 (copy), v1640 (ref), l_Name_3 (copy), v1669 (copy)
                            if v1687.UserInputType == Enum.UserInputType.Touch and v1687.UserInputState == Enum.UserInputState.Begin then
                                if v1658 == l_bvuton_1 then
                                    if v1667.Value ~= 0 and not v1632[v1667] then
                                        ts:Create(l_overlay_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            BackgroundTransparency = 1
                                        }):Play();
                                    end;
                                    v1656(nil, nil, l_bvuton_1);
                                    v1658 = nil;
                                    if v1667.Value == 0 or v1632[v1667] then
                                        return;
                                    elseif v1640 then
                                        return;
                                    else
                                        coms:FireServer("Pot", l_Name_3);
                                        return;
                                    end;
                                else
                                    if v1667.Value >= 0 and not v1632[v1667] then
                                        ts:Create(l_overlay_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            BackgroundTransparency = 0.5
                                        }):Play();
                                    end;
                                    if v1658 and not v1658.Parent.Frame.Frame.Check.Visible then
                                        ts:Create(v1658.Parent.Frame.overlay, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            BackgroundTransparency = 1
                                        }):Play();
                                    end;
                                    v1656(v1669, v1667, l_bvuton_1);
                                    v1658 = l_bvuton_1;
                                    return;
                                end;
                            else
                                if v1687.UserInputType == Enum.UserInputType.MouseButton1 then
                                    if v1667.Value == 0 or v1632[v1667] then
                                        return;
                                    elseif v1640 then
                                        return;
                                    else
                                        coms:FireServer("Pot", l_Name_3);
                                    end;
                                end;
                                return;
                            end;
                        end);
                        sCcs[#sCcs + 1] = l_bvuton_1.MouseLeave:connect(function() --[[ Line: 8292 ]]
                            -- upvalues: v1667 (copy), v1632 (copy), l_overlay_0 (copy), v1656 (copy), l_bvuton_1 (copy)
                            if not ismobile then
                                if v1667.Value >= 0 and not v1632[v1667] then
                                    ts:Create(l_overlay_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        BackgroundTransparency = 1
                                    }):Play();
                                end;
                                v1656(nil, nil, l_bvuton_1);
                            end;
                        end);
                        sCcs[#sCcs + 1] = l_bvuton_1.InputEnded:connect(function(v1688) --[[ Line: 8300 ]]
                            if v1688.UserInputType == Enum.UserInputType.MouseButton1 or v1688.UserInputType == Enum.UserInputType.Touch then

                            end;
                        end);
                        do
                            local l_v1685_0 = v1685;
                            l_v1685_0 = player.partystuff.pots[l_Name_3]:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 8309 ]]
                                -- upvalues: v1640 (ref), l_v1685_0 (ref), v1632 (copy), v1667 (copy), l_overlay_0 (copy), l_Frame_9 (copy), v1669 (copy), v1647 (copy), v1670 (copy)
                                if v1640 then
                                    l_v1685_0:Disconnect();
                                    return;
                                else
                                    v1632[v1667] = true;
                                    l_overlay_0.Active = true;
                                    ts:Create(l_overlay_0, TweenInfo.new(0.2), {
                                        BackgroundTransparency = 0.5
                                    }):Play();
                                    l_Frame_9.Frame.Check.Size = UDim2.new(0, 0, 0, 0);
                                    l_Frame_9.Frame.Check.Visible = true;
                                    ts:Create(l_Frame_9.Frame.Check, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
                                        Size = UDim2.new(0.6666666666666666, 0, 0.6666666666666666, 0)
                                    }):Play();
                                    l_Frame_9.Frame.stock.Text = v1667.Value;
                                    AnimateTokens(-v1669.Cost);
                                    v1647.bought:Play();
                                    FX(v1670, 3);
                                    return;
                                end;
                            end);
                        end;
                    end;
                    v1647.Parent = player.PlayerGui;
                    lastSelectedGui = v1647.Parent.FrontGui.announcement;
                    if player.lastinputtype.Value ~= "pc" then
                        gamepadService:EnableGamepadCursor(lastSelectedGui);
                        gamepadCursorEnabled = true;
                    end;
                    local l_DepthOfFieldEffect_0 = Instance.new("DepthOfFieldEffect");
                    l_DepthOfFieldEffect_0.FarIntensity = 0;
                    l_DepthOfFieldEffect_0.NearIntensity = 0;
                    l_DepthOfFieldEffect_0.Parent = game.Lighting;
                    ts:Create(l_DepthOfFieldEffect_0, TweenInfo.new(0.5), {
                        FarIntensity = 0.75
                    }):Play();
                    local v1691 = tick();
                    local v1692 = 0;
                    local l_time_0 = v980.time;
                    repeat
                        if v1631 then
                            local v1694 = min(1, (tick() - v1691) / l_time_0);
                            local v1695 = 1 - clamp((v1694 - 0.5) / 0.5, 0, 1);
                            v1631.BackgroundColor3 = Color3.new(1, v1695, v1695);
                            v1631.Size = UDim2.new((1 - v1694) * 0.5, 0, 0, ismobile and 4 or 8);
                            local v1696 = floor(v1694 * l_time_0);
                            if v1692 ~= v1696 and l_time_0 - v1696 <= 5 then
                                v1692 = v1696;
                                v1631.tick:Play();
                            end;
                            step:Wait();
                        else
                            task.wait(0.03333333333333333);
                        end;
                    until v1640 or tick() - v1691 > v980.time;
                    if v1631 then
                        v1631:Destroy();
                    end;
                    v1640 = true;
                    gamepadService:DisableGamepadCursor();
                    gamepadCursorEnabled = false;
                    lastSelectedGui = nil;
                    if gpC then
                        gpC:Disconnect();
                    end;
                    for _, v1698 in next, sCcs do
                        v1698:Disconnect();
                    end;
                    local v1699 = 0;
                    for _, v1701 in next, l_Stock_0:GetChildren() do
                        v1699 = v1699 + 1;
                        local v1702 = v1621[v1699];
                        v1702.Parent.AlwaysOnTop = false;
                        v1702.Frame.Frame.Check.Visible = false;
                        ts:Create(v1702.Frame.overlay, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            BackgroundTransparency = 1
                        }):Play();
                        if v1701.Value == 0 and v1632[v1701] then
                            task.delay(v1699 * 0.075, function() --[[ Line: 8424 ]]
                                -- upvalues: v1702 (copy), l_outSine_0 (copy)
                                local l_Parent_7 = v1702.Parent.Parent.Parent;
                                local l_PrimaryPart_8 = l_Parent_7.PrimaryPart;
                                local l_CFrame_17 = l_PrimaryPart_8.CFrame;
                                local v1706 = {};
                                for _, v1708 in next, l_Parent_7:GetChildren() do
                                    if v1708 ~= l_PrimaryPart_8 then
                                        v1706[v1708] = l_PrimaryPart_8.CFrame:ToObjectSpace(v1708.CFrame);
                                    end;
                                end;
                                local v1709 = 0;
                                local v1710 = 0;
                                while v1709 < 1 do
                                    v1709 = min(1, v1709 + v1710 / 0.9);
                                    local v1711 = l_outSine_0(v1709, 0, 1, 1, 1.5);
                                    l_PrimaryPart_8.CFrame = l_CFrame_17 - v3n(0, 2.5 * v1711, 0);
                                    for v1712, v1713 in next, v1706 do
                                        v1712.CFrame = l_PrimaryPart_8.CFrame * v1713;
                                    end;
                                    v1710 = rStep:Wait();
                                end;
                            end);
                        elseif v1701.Value > 0 then
                            task.delay(v1699 * 0.075, function() --[[ Line: 8448 ]]
                                -- upvalues: v1702 (copy), l_outSine_0 (copy)
                                local l_Parent_8 = v1702.Parent.Parent.Parent;
                                local l_PrimaryPart_9 = l_Parent_8.PrimaryPart;
                                local l_CFrame_18 = l_PrimaryPart_9.CFrame;
                                local v1717 = {};
                                for _, v1719 in next, l_Parent_8:GetChildren() do
                                    if v1719 ~= l_PrimaryPart_9 then
                                        v1717[v1719] = l_PrimaryPart_9.CFrame:ToObjectSpace(v1719.CFrame);
                                    end;
                                end;
                                local v1720 = 0;
                                local v1721 = 0;
                                while v1720 < 1 do
                                    v1720 = min(1, v1720 + v1721 / 0.9);
                                    local v1722 = l_outSine_0(v1720, 0, 1, 1, 1.5);
                                    l_PrimaryPart_9.CFrame = l_CFrame_18 - v3n(0, 0.5 * v1722, 0);
                                    for v1723, v1724 in next, v1717 do
                                        v1723.CFrame = l_PrimaryPart_9.CFrame * v1724;
                                    end;
                                    v1721 = rStep:Wait();
                                end;
                            end);
                        end;
                    end;
                    l_Frame_8.Parent.AlwaysOnTop = false;
                    l_Shop_2.campart.CFrame = l_CFrame_15;
                    task.spawn(function() --[[ Line: 8475 ]]
                        -- upvalues: l_PrimaryPart_6 (copy), l_inBack_2 (copy), v1625 (copy), l_Frame_8 (copy)
                        local l_CFrame_19 = l_PrimaryPart_6.CFrame;
                        local v1726 = 0;
                        local v1727 = 0;
                        while v1726 < 1 do
                            v1726 = min(1, v1726 + v1727 / 0.4);
                            local v1728 = l_inBack_2(v1726, 0, 1, 1, 1.5);
                            l_PrimaryPart_6.CFrame = l_CFrame_19 - v3n(0, 3 * v1728, 0);
                            for v1729, v1730 in next, v1625 do
                                v1729.CFrame = l_PrimaryPart_6.CFrame * v1730;
                            end;
                            v1727 = rStep:Wait();
                        end;
                        l_Frame_8.Parent.Enabled = false;
                    end);
                    ts:Create(l_DepthOfFieldEffect_0, TweenInfo.new(0.25), {
                        FarIntensity = 0
                    }):Play();
                    coroutine.wrap(makevisi)(dolls[dicer]);
                    ts:Create(workspace.CurrentCamera, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        CFrame = l_CFrame_14
                    }):Play();
                    task.wait(0.4);
                    config.camerascriptable.Value = false;
                    task.wait(0.25);
                    l_DepthOfFieldEffect_0:Destroy();
                    v1647:Destroy();
                    if dice then
                        dice.Enabled = true;
                    end;
                    return;
                else
                    local l_outSine_1 = easing.outSine;
                    pcall(function() --[[ Line: 8504 ]]
                        dice.GameFrame.Visible = false;
                        dice.Count.Visible = false;
                        dice.Frame.Visible = true;
                    end);
                    cnssss = {};
                    local v1732 = 0;
                    for _, v1734 in next, l_Stock_0:GetChildren() do
                        v1732 = v1732 + 1;
                        local v1735 = v1621[v1732];
                        local l_Frame_10 = v1735.Frame;
                        local l_overlay_1 = l_Frame_10.overlay;
                        local v1738 = util.Items[v1734.Name];
                        cnssss[#cnssss + 1] = v980.plr.partystuff.pots[v1734.Name]:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 8517 ]]
                            -- upvalues: l_Frame_10 (copy), v1734 (copy), v1738 (copy), l_overlay_1 (copy), v1735 (copy), l_outSine_1 (copy)
                            l_Frame_10.Frame.stock.Text = v1734.Value;
                            AnimateTokens(-v1738.Cost);
                            tGui.bought:Play();
                            if v1734.Value == 0 then
                                l_overlay_1.Active = true;
                                l_overlay_1.BackgroundTransparency = 0.5;
                                local l_Parent_9 = v1735.Parent.Parent.Parent;
                                local l_PrimaryPart_10 = l_Parent_9.PrimaryPart;
                                local l_CFrame_20 = l_PrimaryPart_10.CFrame;
                                local v1742 = {};
                                for _, v1744 in next, l_Parent_9:GetChildren() do
                                    if v1744 ~= l_PrimaryPart_10 then
                                        v1742[v1744] = l_PrimaryPart_10.CFrame:ToObjectSpace(v1744.CFrame);
                                    end;
                                end;
                                local v1745 = 0;
                                local v1746 = 0;
                                while v1745 < 1 do
                                    v1745 = min(1, v1745 + v1746 / 0.9);
                                    local v1747 = l_outSine_1(v1745, 0, 1, 1, 1.5);
                                    l_PrimaryPart_10.CFrame = l_CFrame_20 - v3n(0, 2 * v1747, 0);
                                    for v1748, v1749 in next, v1742 do
                                        v1748.CFrame = l_PrimaryPart_10.CFrame * v1749;
                                    end;
                                    v1746 = rStep:Wait();
                                end;
                            end;
                        end);
                    end;
                    return;
                end;
            elseif v979 == "ShopOLD" then
                local l_items_0 = v980.shop:FindFirstChild("items");
                local v1751 = 0;
                local v1752 = {};
                for v1753, v1754 in next, util.Items do
                    if v1754.Cost and (not l_items_0 or l_items_0:FindFirstChild(v1753)) then
                        v1751 = v1751 + 1;
                        v1752[v1753] = v1754;
                    end;
                end;
                if v980.plr == player then
                    if dice then
                        dice.Enabled = false;
                    end;
                    config.camerascriptable.Value = true;
                    local l_CFrame_21 = workspace.CurrentCamera.CFrame;
                    ts:Create(workspace.CurrentCamera, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        CFrame = v980.shop.campart.CFrame
                    }):Play();
                    task.wait(1);
                    local v1756 = false;
                    local v1757 = partystuff.ShopGui:Clone();
                    local l_Frame_11 = v1757.Frame;
                    local v1759 = l_Frame_11["if"];
                    local l_leave_0 = v1759.leave;
                    local l_Buy_0 = l_leave_0.Buy;
                    l_leave_0.Parent = nil;
                    v1759.Parent = nil;
                    local v1762 = {};
                    local v1763 = 0;
                    for v1764, v1765 in next, v1752 do
                        v1763 = v1763 + 1;
                        local v1766 = v1759:Clone();
                        v1766.Name = "if" .. v1763;
                        v1766.Size = ismobile and UDim2.new(v1766.Size.X.Scale * 1.5, 0, v1766.Size.Y.Scale * 1.5, 0) or v1766.Size;
                        v1766.Position = ismobile and UDim2.new(0.5 - 0.11 * (v1751 - 1) + 0.22 * (v1763 - 1), 0, 1.5, 0) or UDim2.new(0.5 - 0.09 * (v1751 - 1) + 0.18 * (v1763 - 1), 0, 1.5, 0);
                        v1766.Frame.BackgroundColor3 = v1765.Colour;
                        for _, v1768 in next, {
                            v1766.Frame.map, 
                            v1766.Frame.players, 
                            v1766.Frame.setting, 
                            v1766.Frame.start
                        } do
                            v1768.BackgroundColor3 = Color3.new(v1765.Colour.R * 0.83, v1765.Colour.G * 0.83, v1765.Colour.B * 0.83);
                        end;
                        v1766.Frame.map.coins.Portrait.BackgroundColor3 = Color3.new(v1765.Colour.R * 0.68, v1765.Colour.G * 0.68, v1765.Colour.B * 0.68);
                        v1766.Frame.map.coins.Portrait.Thumb.Image = "rbxassetid://" .. v1765.Thumbnail;
                        v1766.Frame.players.coins.label.Text = v1765.Title;
                        v1766.Frame.setting.collectable.label.Text = v1765.Description;
                        v1766.Frame.start.coins.ImageLabel.amount.Text = v1765.Cost;
                        if v1763 == v1751 and not ismobile then
                            l_leave_0.Parent = v1766;
                            l_Buy_0.MouseButton1Click:Connect(function() --[[ Line: 8594 ]]
                                -- upvalues: v1756 (ref)
                                v1756 = true;
                                coms:FireServer("DoneShopping");
                            end);
                            local l_BackgroundColor3_3 = l_Buy_0.BackgroundColor3;
                            local v1770 = Color3.new(l_BackgroundColor3_3.r * 0.75, l_BackgroundColor3_3.g * 0.75, l_BackgroundColor3_3.b * 0.75);
                            local l_v1770_0 = v1770 --[[ copy: 22 -> 48 ]];
                            l_Buy_0.MouseEnter:connect(function() --[[ Line: 8603 ]]
                                -- upvalues: l_Buy_0 (ref), l_v1770_0 (copy)
                                ts:Create(l_Buy_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = l_v1770_0
                                }):Play();
                            end);
                            l_Buy_0.InputBegan:connect(function(v1772) --[[ Line: 8606 ]]
                                -- upvalues: l_Buy_0 (ref), l_v1770_0 (copy)
                                if v1772.UserInputType == Enum.UserInputType.Touch and v1772.UserInputState == Enum.UserInputState.Begin then
                                    ts:Create(l_Buy_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        BackgroundColor3 = l_v1770_0
                                    }):Play();
                                end;
                            end);
                            local l_l_BackgroundColor3_3_0 = l_BackgroundColor3_3 --[[ copy: 21 -> 49 ]];
                            l_Buy_0.MouseLeave:connect(function() --[[ Line: 8611 ]]
                                -- upvalues: l_Buy_0 (ref), l_l_BackgroundColor3_3_0 (copy)
                                ts:Create(l_Buy_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = l_l_BackgroundColor3_3_0
                                }):Play();
                            end);
                            l_Buy_0.InputEnded:connect(function(v1774) --[[ Line: 8614 ]]
                                -- upvalues: l_Buy_0 (ref), l_l_BackgroundColor3_3_0 (copy)
                                if v1774.UserInputType == Enum.UserInputType.MouseButton1 or v1774.UserInputType == Enum.UserInputType.Touch then
                                    ts:Create(l_Buy_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        BackgroundColor3 = l_l_BackgroundColor3_3_0
                                    }):Play();
                                end;
                            end);
                        end;
                        v1766.Frame.map.coins.Portrait.note.Text = player.partystuff.pots[v1764].Value > 0 and player.partystuff.pots[v1764].Value or "";
                        local _ = v1766.Frame.map.coins.Portrait.Thumb;
                        local l_note_1 = v1766.Frame.start.coins.note;
                        local l_Buy_1 = v1766.Frame.start.coins.Buy;
                        local v1778 = nil;
                        local v1779 = nil;
                        do
                            local l_v1778_0, l_v1779_0 = v1778, v1779;
                            if player.partystuff.tokens.Value < v1765.Cost then
                                l_Buy_1.Visible = false;
                                l_note_1.Visible = true;
                            else
                                l_v1778_0 = l_Buy_1.MouseButton1Click:Connect(function() --[[ Line: 8630 ]]
                                    -- upvalues: v1756 (ref), l_v1778_0 (ref), v1764 (copy)
                                    if v1756 then
                                        l_v1778_0:Disconnect();
                                        return;
                                    else
                                        coms:FireServer("Pot", v1764);
                                        return;
                                    end;
                                end);
                                local l_BackgroundColor3_4 = l_Buy_1.BackgroundColor3;
                                local v1783 = Color3.new(l_BackgroundColor3_4.r * 0.75, l_BackgroundColor3_4.g * 0.75, l_BackgroundColor3_4.b * 0.75);
                                l_Buy_1.MouseEnter:connect(function() --[[ Line: 8639 ]]
                                    -- upvalues: l_Buy_1 (copy), v1783 (copy)
                                    ts:Create(l_Buy_1, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        BackgroundColor3 = v1783
                                    }):Play();
                                end);
                                l_Buy_1.InputBegan:connect(function(v1784) --[[ Line: 8642 ]]
                                    -- upvalues: l_Buy_1 (copy), v1783 (copy)
                                    if v1784.UserInputType == Enum.UserInputType.Touch and v1784.UserInputState == Enum.UserInputState.Begin then
                                        ts:Create(l_Buy_1, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            BackgroundColor3 = v1783
                                        }):Play();
                                    end;
                                end);
                                l_Buy_1.MouseLeave:connect(function() --[[ Line: 8647 ]]
                                    -- upvalues: l_Buy_1 (copy), l_BackgroundColor3_4 (copy)
                                    ts:Create(l_Buy_1, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        BackgroundColor3 = l_BackgroundColor3_4
                                    }):Play();
                                end);
                                l_Buy_1.InputEnded:connect(function(v1785) --[[ Line: 8650 ]]
                                    -- upvalues: l_Buy_1 (copy), l_BackgroundColor3_4 (copy)
                                    if v1785.UserInputType == Enum.UserInputType.MouseButton1 or v1785.UserInputType == Enum.UserInputType.Touch then
                                        ts:Create(l_Buy_1, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            BackgroundColor3 = l_BackgroundColor3_4
                                        }):Play();
                                    end;
                                end);
                                l_v1779_0 = player.partystuff.pots[v1764]:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 8655 ]]
                                    -- upvalues: v1756 (ref), l_v1779_0 (ref), v1766 (copy), v1764 (copy), v1765 (copy), v1757 (copy), v1762 (copy), v980 (copy)
                                    if v1756 then
                                        l_v1779_0:Disconnect();
                                        return;
                                    else
                                        v1766.Frame.map.coins.Portrait.note.Text = player.partystuff.pots[v1764].Value > 0 and player.partystuff.pots[v1764].Value or "";
                                        AnimateTokens(-v1765.Cost);
                                        local l_Scale_4 = v1766.Position.Y.Scale;
                                        ts:Create(v1766, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            Position = UDim2.new(v1766.Position.X.Scale, 0, l_Scale_4 + 0.025, 0)
                                        }):Play();
                                        task.delay(0.15, function() --[[ Line: 8664 ]]
                                            -- upvalues: v1766 (ref), l_Scale_4 (copy)
                                            ts:Create(v1766, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                                Position = UDim2.new(v1766.Position.X.Scale, 0, l_Scale_4, 0)
                                            }):Play();
                                        end);
                                        v1757.bought:Play();
                                        FX(v1766.Frame.map.coins.Portrait, 3);
                                        for _, v1788 in next, v1762 do
                                            local v1789 = v1788[1];
                                            if v980.stock:FindFirstChild(v1788[2]) and v980.stock[v1788[2]].Value <= 0 then
                                                local l_note_2 = v1789.Frame.start.coins.note;
                                                local l_Buy_2 = v1789.Frame.start.coins.Buy;
                                                local l_nostock_0 = v1789.Frame.start.coins.nostock;
                                                local l_ImageLabel_2 = v1789.Frame.start.coins.ImageLabel;
                                                l_Buy_2.Visible = false;
                                                l_note_2.Visible = false;
                                                l_nostock_0.Visible = true;
                                                l_ImageLabel_2.Visible = false;
                                            elseif player.partystuff.tokens.Value < tonumber(v1789.Frame.start.coins.ImageLabel.amount.Text) then
                                                local l_note_3 = v1789.Frame.start.coins.note;
                                                local l_Buy_3 = v1789.Frame.start.coins.Buy;
                                                local l_nostock_1 = v1789.Frame.start.coins.nostock;
                                                local l_ImageLabel_3 = v1789.Frame.start.coins.ImageLabel;
                                                l_Buy_3.Visible = false;
                                                l_note_3.Visible = true;
                                                l_nostock_1.Visible = false;
                                                l_ImageLabel_3.Visible = true;
                                            end;
                                        end;
                                        return;
                                    end;
                                end);
                            end;
                            task.delay((v1763 - 1) / 30, function() --[[ Line: 8693 ]]
                                -- upvalues: v1766 (copy)
                                ts:Create(v1766, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
                                    Position = UDim2.new(v1766.Position.X.Scale, 0, ismobile and 0.6 or 0.5, 0)
                                }):Play();
                            end);
                            v1766.Parent = l_Frame_11;
                            v1762[#v1762 + 1] = {
                                v1766, 
                                v1764
                            };
                        end;
                    end;
                    v1757.Parent = player.PlayerGui;
                    if ismobile then
                        l_leave_0 = l_Frame_11.leave;
                        l_leave_0.Visible = true;
                        l_Buy_0 = l_leave_0.Buy;
                        l_Buy_0.MouseButton1Click:Connect(function() --[[ Line: 8705 ]]
                            -- upvalues: v1756 (ref)
                            v1756 = true;
                            coms:FireServer("DoneShopping");
                        end);
                        local l_BackgroundColor3_5 = l_Buy_0.BackgroundColor3;
                        local v1799 = Color3.new(l_BackgroundColor3_5.r * 0.75, l_BackgroundColor3_5.g * 0.75, l_BackgroundColor3_5.b * 0.75);
                        local l_v1799_0 = v1799 --[[ copy: 16 -> 50 ]];
                        l_Buy_0.MouseEnter:connect(function() --[[ Line: 8714 ]]
                            -- upvalues: l_Buy_0 (ref), l_v1799_0 (copy)
                            ts:Create(l_Buy_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                BackgroundColor3 = l_v1799_0
                            }):Play();
                        end);
                        l_Buy_0.InputBegan:connect(function(v1801) --[[ Line: 8717 ]]
                            -- upvalues: l_Buy_0 (ref), l_v1799_0 (copy)
                            if v1801.UserInputType == Enum.UserInputType.Touch and v1801.UserInputState == Enum.UserInputState.Begin then
                                ts:Create(l_Buy_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = l_v1799_0
                                }):Play();
                            end;
                        end);
                        local l_l_BackgroundColor3_5_0 = l_BackgroundColor3_5 --[[ copy: 15 -> 51 ]];
                        l_Buy_0.MouseLeave:connect(function() --[[ Line: 8722 ]]
                            -- upvalues: l_Buy_0 (ref), l_l_BackgroundColor3_5_0 (copy)
                            ts:Create(l_Buy_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                BackgroundColor3 = l_l_BackgroundColor3_5_0
                            }):Play();
                        end);
                        l_Buy_0.InputEnded:connect(function(v1803) --[[ Line: 8725 ]]
                            -- upvalues: l_Buy_0 (ref), l_l_BackgroundColor3_5_0 (copy)
                            if v1803.UserInputType == Enum.UserInputType.MouseButton1 or v1803.UserInputType == Enum.UserInputType.Touch then
                                ts:Create(l_Buy_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = l_l_BackgroundColor3_5_0
                                }):Play();
                            end;
                        end);
                    elseif uis.GamepadEnabled then

                    end;
                    local l_DepthOfFieldEffect_1 = Instance.new("DepthOfFieldEffect");
                    l_DepthOfFieldEffect_1.FarIntensity = 0;
                    l_DepthOfFieldEffect_1.NearIntensity = 0;
                    l_DepthOfFieldEffect_1.Parent = game.Lighting;
                    ts:Create(l_DepthOfFieldEffect_1, TweenInfo.new(0.5), {
                        FarIntensity = 0.75
                    }):Play();
                    local v1805 = tick();
                    repeat
                        task.wait(0.06666666666666667);
                    until v1756 or tick() - v1805 > v980.time;
                    v1756 = true;
                    if gpC then
                        gpC:Disconnect();
                    end;
                    l_leave_0.Visible = false;
                    for v1806, v1807 in next, v1762 do
                        local v1808 = v1807[1];
                        task.delay((v1806 - 1) / 30, function() --[[ Line: 8789 ]]
                            -- upvalues: v1808 (copy)
                            ts:Create(v1808, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                                Position = UDim2.new(v1808.Position.X.Scale, 0, 1.5, 0)
                            }):Play();
                        end);
                    end;
                    ts:Create(l_DepthOfFieldEffect_1, TweenInfo.new(0.25), {
                        FarIntensity = 0
                    }):Play();
                    ts:Create(workspace.CurrentCamera, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        CFrame = l_CFrame_21
                    }):Play();
                    task.wait(0.5);
                    config.camerascriptable.Value = false;
                    task.wait(0.75);
                    l_DepthOfFieldEffect_1:Destroy();
                    v1757:Destroy();
                    if dice then
                        dice.Enabled = true;
                    end;
                    return;
                else
                    pcall(function() --[[ Line: 8804 ]]
                        dice.GameFrame.Visible = false;
                        dice.Count.Visible = false;
                        dice.Frame.Visible = true;
                    end);
                    cnssss = {};
                    for v1809, v1810 in next, v1752 do
                        cnssss[#cnssss + 1] = v980.plr.partystuff.pots[v1809]:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 8811 ]]
                            -- upvalues: v1810 (copy)
                            AnimateTokens(-v1810.Cost);
                            tGui.bought:Play();
                        end);
                    end;
                    return;
                end;
            elseif v979 == "ShopEnd" then
                if v980.plr == player then
                    lastSelectedGui = nil;
                    guiService.SelectedObject = nil;
                    gamepadService:DisableGamepadCursor();
                    return;
                else
                    pcall(function() --[[ Line: 8823 ]]
                        dice.Frame.Visible = false;
                        dice.Count.Visible = true;
                    end);
                    for _, v1812 in next, cnssss do
                        v1812:Disconnect();
                    end;
                    return;
                end;
            elseif v979 == "Cannon" then
                HandleCannon(v980);
                coms:FireServer(v979);
                return;
            elseif v979 == "Zipline" then
                HandleZipline(v980);
                coms:FireServer(v979);
                return;
            elseif v979 == "EndCollectable" then
                dollAnims[v980.plr].Thinking:Stop();
                if v980.plr == player then
                    dialogueChoiceEnded = true;
                    return;
                elseif config.camerascriptable.Value then
                    tGui.Miniboard.M.Ellipses.Visible = false;
                    return;
                else
                    dice.Frame.Visible = false;
                    return;
                end;
            elseif v979 == "AtCollectable" then
                dollAnims[v980.plr].Thinking:Play();
                if v980.plr == player then
                    dice.GameFrame.Visible = false;
                    DialogueChoice("Purchase the crystal for 20 Tokens?", 5);
                    return;
                else
                    dice.GameFrame.Visible = false;
                    if config.camerascriptable.Value then
                        tGui.Miniboard.M.Ellipses.Visible = true;
                        return;
                    else
                        dice.Frame.Visible = true;
                        return;
                    end;
                end;
            elseif v979 == "CollectCollectable" then
                dice.Enabled = false;
                tGui.bought:Play();
                local l_Object_0 = v980.Collectable.Object;
                local l_PrimaryPart_11 = l_Object_0.PrimaryPart;
                l_PrimaryPart_11.shimmer:Play();
                local l_Attachment_0 = l_Object_0.PrimaryPart.Attachment;
                local v1816 = partystuff.TokenGui:Clone();
                local l_Roll_2 = v1816.Roll;
                local l_Frame_12 = l_Roll_2.Frame;
                local l_Label_3 = l_Frame_12.Label;
                l_Label_3.Text = "-" .. util.CrystalCost;
                if tGui then
                    local l_amount_5 = tGui.Miniboard.M.Frame.start.coins.ImageLabel.amount;
                    local v1821 = tonumber(l_amount_5.Text);
                    local v1822 = v1821 - util.CrystalCost;
                    local l_v1821_0 = v1821 --[[ copy: 11 -> 45 ]];
                    local l_l_amount_5_0 = l_amount_5 --[[ copy: 10 -> 46 ]];
                    local l_v1822_0 = v1822 --[[ copy: 12 -> 47 ]];
                    coroutine.wrap(function(v1826) --[[ Line: 9018 ]]
                        -- upvalues: l_v1821_0 (copy), l_l_amount_5_0 (copy), l_v1822_0 (copy)
                        local v1827 = 0;
                        local _ = 0.025;
                        local v1829 = 1;
                        local v1830 = 0.025 / v1826;
                        while v1827 < 1 do
                            v1827 = min(1, v1827 + v1830 * v1829);
                            l_l_amount_5_0.Text = floor(l_v1821_0 - util.CrystalCost * v1827);
                            v1829 = step:Wait() / 0.025;
                        end;
                        l_l_amount_5_0.Text = l_v1822_0;
                    end)(0.5);
                end;
                v1816.Parent = player.PlayerGui;
                l_Label_3.Size = UDim2.new(0, 0, 0, 0);
                l_Frame_12.Size = UDim2.new(0, 0, 0, 0);
                l_Roll_2.Visible = true;
                ts:Create(l_Roll_2, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Position = UDim2.new(0.5, 0, 0.4, 0)
                }):Play();
                ts:Create(l_Frame_12, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                    Size = UDim2.new(0.75, 0, 0.75, 0)
                }):Play();
                task.delay(0.067, function() --[[ Line: 9036 ]]
                    -- upvalues: l_Label_3 (copy), v1816 (copy)
                    ts:Create(l_Label_3, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                        Size = UDim2.new(0.95, 0, 0.95, 0)
                    }):Play();
                    debris:AddItem(v1816, 1.333);
                end);
                l_Attachment_0.Aura.Enabled = false;
                l_Attachment_0.Shine.Enabled = true;
                tweeningObject = false;
                yOffsets[v980.Collectable.ref.Value] = nil;
                local l_CFrame_22 = l_Object_0.PrimaryPart.CFrame;
                local v1832 = dolls[v980.cwf].HumanoidRootPart.Position.Y - l_CFrame_22.p.Y;
                local v1833 = 0;
                local v1834 = 0.025;
                local v1835 = 1;
                while v1833 < 0.85 do
                    v1833 = min(1, v1833 + 0.005952380952380952 * v1835);
                    local v1836 = v3n(0, v1832 * easing.outSine(v1833, 0, 1, 1), 0);
                    local v1837 = cfn(7.5 * easing.outSine(1 - v1833, 0, 1, 1), 0, 0);
                    local v1838 = min(1, 25 * v1833 * 5);
                    local v1839 = cfa(-8 * v1833 * v1838, v1833 * 2 * v1838, -4 * v1833 * v1838);
                    local v1840 = cfa(0, v1833 * (15 * (1.8 * v1833 * v1833 + 1)), 0);
                    l_Object_0:SetPrimaryPartCFrame(l_Object_0.PrimaryPart.CFrame:lerp((l_CFrame_22 + v1836) * v1840 * v1837 * v1839, min(1, v1833 * 2.5)));
                    v1835 = step:Wait() / v1834;
                end;
                l_PrimaryPart_11.collect:Play();
                local l_amount_6 = tGui.Miniboard.M.Frame.start.collectables.ImageLabel.amount;
                l_amount_6.Text = tonumber(l_amount_6.Text) + 1;
                v980.Collectable.Overlay.Transparency = 1;
                v980.Collectable.Overlay.Beam2A.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1, 0), 
                    NumberSequenceKeypoint.new(1, 1, 0)
                });
                v980.Collectable.Overlay.Beam2B.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1, 0), 
                    NumberSequenceKeypoint.new(1, 1, 0)
                });
                v980.Collectable.Overlay.Beam2C.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1, 0), 
                    NumberSequenceKeypoint.new(1, 1, 0)
                });
                v980.Collectable.Overlay.Beam2D.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1, 0), 
                    NumberSequenceKeypoint.new(1, 1, 0)
                });
                v980.Collectable.Part.ParticleEmitter.Rate = 0;
                l_Attachment_0.Take:Emit(5);
                l_Attachment_0.Appear:Emit(1);
                l_Attachment_0.Shine.Enabled = false;
                for _, v1843 in next, l_Object_0:GetChildren() do
                    v1843.Transparency = 1;
                end;
                task.wait(2);
                dice.Enabled = true;
                return;
            elseif v979 == "Ceremony" then
                player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = false;
                tGui.Leaderboard.Visible = false;
                tGui.label.Visible = false;
                Dialogue();
                task.wait(0.4);
                local v1844 = false;
                local v1845 = partystuff.TransitionScreen:Clone();
                local l_cutter_2 = v1845.cutter;
                local l_frame_2 = l_cutter_2.subframe.frame;
                local _ = l_frame_2.logo;
                local l_image_2 = l_frame_2.loading.image;
                l_cutter_2.Position = UDim2.new(-1.5, 0, 0.5, 0);
                l_frame_2.Position = UDim2.new(1.5, 0, 0.5, 0);
                v1845.Parent = player.PlayerGui;
                task.spawn(function() --[[ Line: 9155 ]]
                    -- upvalues: l_image_2 (copy)
                    local v1850 = TweenInfo.new(0.3, Enum.EasingStyle.Linear);
                    for _ = 1, 50 do
                        ts:Create(l_image_2, v1850, {
                            Rotation = l_image_2.Rotation + 90
                        }):Play();
                        task.wait(0.2);
                    end;
                end);
                local v1852 = 0;
                local v1853 = 0;
                while v1852 < 1 do
                    v1852 = min(1, v1852 + v1853 / 0.75);
                    l_cutter_2.Position = UDim2.new(-1.5 + v1852 * 2, 0, 0.5, 0);
                    l_frame_2.Position = UDim2.new(1.5 - v1852, 0, 0.5, 0);
                    v1853 = step:Wait();
                end;
                l_cutter_2.Position = UDim2.new(0.5, 0, 0.5, 0);
                l_frame_2.Position = UDim2.new(0.5, 0, 0.5, 0);
                workspace.HubMap.billboardRwd:Destroy();
                workspace.HubMap.billboardRnd:Destroy();
                v1844 = true;
                RunCam();
                for _, v1855 in next, v980 do
                    local v1856 = dolls[v1855];
                    local v1857 = partymap["platform" .. v1855.Name];
                    v1856.HumanoidRootPart.CFrame = v1857.PrimaryPart.CFrame * CFrame.new(0, v1857.PrimaryPart.Size.Y / 2 + 0.8 + v1856.yOffset.Value, 0);
                    v1856.HumanoidRootPart.Anchored = false;
                end;
                camera.CFrame = partymap.Ceremony.campart.CFrame;
                camera.FieldOfView = 45;
                task.wait(1);
                v1852 = 0;
                v1853 = 0;
                while v1852 < 1 do
                    v1852 = min(1, v1852 + v1853 / 0.75);
                    l_cutter_2.Position = UDim2.new(0.5 + v1852 * 2, 0, 0.5, 0);
                    l_frame_2.Position = UDim2.new(0.5 - v1852, 0, 0.5, 0);
                    v1853 = step:Wait();
                end;
                v1845:Destroy();
                return;
            elseif v979 == "Ceremony_BonusArtefact_Create" then
                currentCrystal = Instance.new("Part");
                currentCrystal.Name = v980;
                currentCrystal.Anchored = true;
                currentCrystal.Transparency = 1;
                currentCrystal.Size = v3n();
                currentCrystal.CFrame = partymap.Ceremony.CrystalPoint.CFrame;
                local v1858 = Instance.new("Weld", currentCrystal);
                local v1859 = storage.partystuff.crystals[v980]:Clone();
                v1859.Name = "crystal";
                local l_Size_10 = v1859.Size;
                v1859.Size = v3n();
                v1859.CFrame = currentCrystal.CFrame;
                v1859.Anchored = false;
                v1859.Parent = currentCrystal;
                if v1859:FindFirstChild("TrueCentre") then
                    v1858.C1 = v1859.TrueCentre.CFrame;
                end;
                v1858.Part0 = currentCrystal;
                v1858.Part1 = v1859;
                local v1861 = storage.partystuff.crystals.Main.Attachment:Clone();
                v1861.Aura.Enabled = true;
                v1861.Parent = v1859;
                currentCrystal.Parent = partymap.Ceremony;
                ts:Create(v1859, TweenInfo.new(0.333, Enum.EasingStyle.Back), {
                    Size = l_Size_10
                }):Play();
                coroutine.wrap(function() --[[ Line: 9230 ]]
                    -- upvalues: v1858 (copy)
                    while task.wait(0.3) and v1858.Parent do
                        ts:Create(v1858, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                            C0 = v1858.C0 * cfa(0, 100, 0)
                        }):Play();
                    end;
                end)();
                return;
            elseif v979 == "Ceremony_BonusArtefact_Move" then
                if not currentCrystal then
                    return;
                else
                    currentCrystalMoving = true;
                    local v1862 = {};
                    for _, v1864 in next, playing do
                        if v1864 and v1864.Parent then
                            v1862[#v1862 + 1] = v1864;
                        end;
                    end;
                    local v1865 = tick();
                    local v1866 = math.random(70, 100) / 100;
                    local v1867 = v1862[math.random(1, #v1862)];
                    while currentCrystalMoving do
                        local v1868 = dolls[v1867];
                        currentCrystal.CFrame = currentCrystal.CFrame:Lerp(v1868.HumanoidRootPart.CFrame + v3n(0, 9, 0), 0.025);
                        local v1869 = tick();
                        if v1866 <= v1869 - v1865 then
                            v1865 = v1869;
                            v1866 = math.random(70, 100) / 100;
                            local v1870 = {};
                            for _, v1872 in next, v1862 do
                                if v1872 ~= v1867 then
                                    v1870[#v1870 + 1] = v1872;
                                end;
                            end;
                            v1867 = v1870[math.random(1, #v1870)];
                        end;
                        step:Wait();
                    end;
                end;
            elseif v979 == "Ceremony_BonusArtefact_Give" then
                currentCrystalMoving = false;
                if not currentCrystal then
                    return;
                else
                    local l_Name_4 = currentCrystal.Name;
                    currentCrystal.crystal.Attachment.Aura.Enabled = false;
                    ts:Create(currentCrystal.crystal, TweenInfo.new(0.25), {
                        Size = v3n()
                    }):Play();
                    debris:AddItem(currentCrystal, 1);
                    currentCrystal = nil;
                    task.wait(0.75);
                    for _, v1875 in next, v980 do
                        local v1876 = dolls[v1875];
                        local v1877 = storage.partystuff.crystals[l_Name_4]:Clone();
                        local v1878 = storage.partystuff.crystals.Main.Attachment:Clone();
                        v1878.Aura.Enabled = true;
                        v1878.Shine.Enabled = true;
                        v1878.Parent = v1877;
                        v1877.CFrame = v1876.HumanoidRootPart.CFrame + v3n(0, 21, 0);
                        v1877.Parent = partymap.Ceremony;
                        ts:Create(v1877, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = v1876.HumanoidRootPart.CFrame
                        }):Play();
                        task.delay(0.5, function() --[[ Line: 9289 ]]
                            -- upvalues: v1876 (copy), v1877 (copy), v1878 (copy)
                            local l_Sound_10 = Instance.new("Sound");
                            l_Sound_10.RollOffMinDistance = 50;
                            l_Sound_10.Volume = 1;
                            l_Sound_10.Pitch = 0.9 + math.random() * 0.2;
                            l_Sound_10.SoundId = "rbxassetid://7943909512";
                            l_Sound_10.Parent = v1876.HumanoidRootPart;
                            l_Sound_10:Play();
                            v1877.Transparency = 1;
                            v1878.Aura.Enabled = false;
                            v1878.Shine.Enabled = false;
                            v1878.Take:Emit(5);
                            v1878.Appear:Emit(1);
                        end);
                        debris:AddItem(v1877, 2);
                    end;
                    return;
                end;
            elseif v979 == "Ceremony_Pan" then
                local l_HumanoidRootPart_3 = dolls[v980.winner].HumanoidRootPart;
                panning = true;
                coroutine.wrap(function() --[[ Line: 9309 ]]
                    -- upvalues: l_HumanoidRootPart_3 (copy)
                    coroutine.wrap(Firework)(l_HumanoidRootPart_3.CFrame * CFrame.new(10, -10, 10) * CFrame.Angles(1.5707963267948966, 0, 0), 15);
                    task.wait(random(3, 6) / 10);
                    coroutine.wrap(Firework)(l_HumanoidRootPart_3.CFrame * CFrame.new(-10, -10, 10) * CFrame.Angles(1.5707963267948966, 0, 0), 15);
                    task.wait(random(6, 10) / 10);
                    coroutine.wrap(Firework)(l_HumanoidRootPart_3.CFrame * CFrame.new(10, -10, 10) * CFrame.Angles(1.5707963267948966, 0, 0), 15);
                end)();
                dollAnims[v980.winner].Celebrate:Play();
                while step:Wait() and panning do
                    camera.CFrame = camera.CFrame:Lerp(cfn(l_HumanoidRootPart_3.Position - partymap.Ceremony.campart.CFrame.lookVector * 30, l_HumanoidRootPart_3.Position), 0.1);
                end;
            elseif v979 == "Ceremony_BeginEnd" then
                panning = false;
                pedestals = {};
                for v1881, _ in next, hubDolls do
                    local v1883 = table.find(v980, v1881);
                    if v1883 and v1883 <= 3 then
                        local v1884 = partystuff.ceremony.Pillars["Pillar" .. v1883]:Clone();
                        v1884.Parent = workspace;
                        pedestals[v1881] = v1884;
                    end;
                end;
                hubDetails = partystuff:FindFirstChild("HubDetails");
                if not hubDetails then
                    warn("WHERE THE HECKIN IS THE MAP DETAILS?!");
                    return;
                else
                    hubDetails.Parent = workspace.HubMap;
                    return;
                end;
            elseif v979 == "Ceremony_Return" then
                local v1885 = {};
                for _, v1887 in next, playing do
                    if v1887 and v1887.Parent then
                        v1885[#v1885 + 1] = v1887;
                    end;
                end;
                if not pedestals then
                    local v1888 = partystuff.ceremony.Pillars.Pillar1:Clone();
                    v1888.Parent = workspace;
                    pedestals = {
                        [v1885[1]] = v1888
                    };
                    hubDetails = partystuff:FindFirstChild("HubDetails");
                    if not hubDetails then
                        warn("WHERE THE HECKIN IS THE MAP DETAILS?!");
                    else
                        hubDetails.Parent = workspace.HubMap;
                    end;
                    player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = false;
                    tGui.Leaderboard.Visible = false;
                    tGui.label.Visible = false;
                    Dialogue();
                    local v1889 = uGui:Clone();
                    v1889.Parent = player.PlayerGui;
                    v1889.label.Size = UDim2.new(0, 0, 0, 0);
                    v1889.label.Text = "Game over!";
                    task.wait(0.4);
                    task.wait(1.5);
                end;
                pcall(function() --[[ Line: 9431 ]]
                    for _, v1891 in next, workspace:WaitForChild("party"):WaitForChild("works"):GetChildren() do
                        task.delay(random(0, 20) / 10, function() --[[ Line: 9433 ]]
                            -- upvalues: v1891 (copy)
                            while true do
                                coroutine.wrap(Firework)(v1891.CFrame, random(24, 32));
                                task.wait(random(10, 26) / 10);
                            end;
                        end);
                    end;
                end);
                panning = false;
                local v1892 = uGui:Clone();
                v1892.Parent = player.PlayerGui;
                ts:Create(v1892.Frame, TweenInfo.new(0.9), {
                    BackgroundTransparency = 0
                }):Play();
                task.wait(0.9);
                coroutine.wrap(function() --[[ Line: 9446 ]]
                    game.Lighting.Ambient = Color3.fromRGB(153, 153, 153);
                    game.Lighting.Brightness = 1.981;
                    game.Lighting.ColorShift_Bottom = Color3.new(0, 0, 0);
                    game.Lighting.ColorShift_Top = Color3.new(0, 0, 0);
                    game.Lighting.GlobalShadows = true;
                    game.Lighting.OutdoorAmbient = Color3.fromRGB(153, 153, 153);
                    game.Lighting.GeographicLatitude = 0;
                    game.Lighting.TimeOfDay = "14:00:00";
                    game.Lighting.FogColor = Color3.fromRGB(191, 191, 191);
                    game.lighting.FogEnd = 100000;
                    game.Lighting.FogStart = 0;
                    game.Lighting.EnvironmentDiffuseScale = 0;
                    game.Lighting.EnvironmentSpecularScale = 0;
                    for _, v1894 in pairs(game.Lighting:GetChildren()) do
                        if string.sub(v1894.Name, 1, 3) ~= "reg" then
                            v1894:Destroy();
                        end;
                    end;
                    workspace.Terrain.WaterTransparency = 0.3;
                end)();
                RunCam();
                ts:Create(v1892.Frame, TweenInfo.new(0.9), {
                    BackgroundTransparency = 1
                }):Play();
                local v1895 = {
                    11, 
                    10, 
                    12, 
                    9, 
                    8, 
                    7, 
                    6, 
                    5, 
                    4
                };
                local v1896 = 0;
                for v1897, v1898 in next, hubDolls do
                    v1896 = v1896 + 1;
                    local l_status_1, l_result_1 = pcall(function() --[[ Line: 9499 ]]
                        -- upvalues: v1897 (copy), v1895 (copy), v1896 (ref), v1898 (copy)
                        local v1899 = pedestals[v1897];
                        if not v1899 then
                            local v1900 = workspace.Spots["S" .. v1895[v1896]];
                            v1898.PrimaryPart.CFrame = v1900.CFrame + Vector3.new(0, v1900.Size.Y / 2 + v1898.yOffset.Value, 0);
                            v1898.HumanoidRootPart.Anchored = false;
                            local v1901 = {
                                "Applaud", 
                                "Applaud", 
                                "Applaud", 
                                "Tantrum"
                            };
                            hubDollAnims[v1897][v1901[random(1, #v1901)]]:Play();
                            task.spawn(function() --[[ Line: 9512 ]]
                                -- upvalues: v1898 (ref), v1900 (copy), v1897 (ref), v1901 (copy)
                                for _ = 1, 10 do
                                    task.wait();
                                    v1898.PrimaryPart.CFrame = v1900.CFrame + Vector3.new(0, v1900.Size.Y / 2 + v1898.yOffset.Value, 0);
                                    v1898.PrimaryPart.Velocity = v3n();
                                    v1898.PrimaryPart.RotVelocity = v3n();
                                end;
                                hubDollAnims[v1897][v1901[random(1, #v1901)]]:Play();
                            end);
                            return;
                        else
                            v1898.PrimaryPart.CFrame = v1899.PrimaryPart.CFrame * CFrame.Angles(0, -1.5707963267948966, 0) + Vector3.new(0, v1899.PrimaryPart.Size.Y / 2 + v1898.yOffset.Value, 0);
                            v1898.HumanoidRootPart.Anchored = false;
                            hubDollAnims[v1897].Celebrate:Play();
                            task.spawn(function() --[[ Line: 9525 ]]
                                -- upvalues: v1898 (ref), v1899 (copy), v1897 (ref)
                                for _ = 1, 10 do
                                    task.wait();
                                    v1898.PrimaryPart.CFrame = v1899.PrimaryPart.CFrame * CFrame.Angles(0, -1.5707963267948966, 0) + Vector3.new(0, v1899.PrimaryPart.Size.Y / 2 + v1898.yOffset.Value, 0);
                                    v1898.PrimaryPart.Velocity = v3n();
                                    v1898.PrimaryPart.RotVelocity = v3n();
                                end;
                                hubDollAnims[v1897].Celebrate:Play();
                            end);
                            return;
                        end;
                    end);
                    if not l_status_1 then
                        warn(l_result_1);
                    end;
                end;
                camera.CFrame = partystuff.ceremony.campart1.CFrame;
                camera.FieldOfView = 70;
                local _ = hubDolls[player];
                ts:Create(camera, TweenInfo.new(8, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut), {
                    CFrame = partystuff.ceremony.campart2.CFrame
                }):Play();
                task.wait(6);
                local v1907 = {
                    tokens = "Tokens acquired", 
                    crystals = "Crystals acquired", 
                    items = "Items used"
                };
                local v1908 = {
                    first = "1st place", 
                    second = "2nd place", 
                    third = "3rd place"
                };
                local v1909 = 0;
                for _, v1911 in next, v980.points[player.Name] do
                    v1909 = v1909 + v1911;
                end;
                local v1912 = math.ceil(v1909 * v980.roundBasedModifier * v980.playerBasedModifier);
                local v1913 = v980.pointsBefore[player.Name];
                local _ = math.min(util.leveltoxp(util.MaxRank) - v1913, v1912);
                endGui = partystuff.ResultsGui:Clone();
                local l_Frame_13 = endGui.Frame;
                local l_Points_0 = l_Frame_13.Points;
                local _ = l_Points_0.background;
                local l_Frame_14 = l_Points_0.Frame;
                local l_FT_0 = l_Frame_14.FT;
                local l_FB_0 = l_Frame_14.FB;
                local l_FC_0 = l_Frame_14.FC;
                local l_F1_0 = l_Frame_14.F1;
                l_F1_0.Parent = nil;
                local l_Results_0 = l_Frame_13.Results;
                local _ = l_Results_0.background;
                local l_Frame_15 = l_Results_0.Frame;
                local l_PlayerData_0 = l_Frame_15.F1.frame.PlayerData;
                l_PlayerData_0.Parent = nil;
                l_FB_0.cPoints.Text = v1913;
                local v1927 = 0;
                while util.leveltoxp(v1927 + 1) <= v1913 do
                    v1927 = v1927 + 1;
                end;
                l_FT_0.frame.amount.Text = "-";
                l_FB_0.frame.cLvl.Text = v1927;
                l_FB_0.frame.nLvl.Text = v1927 == util.MaxRank and "-" or v1927 + 1;
                l_FB_0.frame.rankBarCompleted.Size = v1927 == util.MaxRank and UDim2.new(0.7, 0, 0.3, 0) or UDim2.new((v1913 - util.leveltoxp(v1927)) / (util.leveltoxp(v1927 + 1) - util.leveltoxp(v1927)) * 0.7, 0, 0.3, 0);
                local v1928 = 0;
                local v1929 = {};
                for v1930, v1931 in next, v980.points[player.Name] do
                    if v1931 > 0 then
                        local v1932 = l_F1_0:Clone();
                        v1932.Position = UDim2.new(0.5, 0, 0.025 + v1928 * 0.05, 0);
                        v1932.frame.label.Text = v1907[v1930] or v1908[v1930];
                        v1932.frame.amount.Text = v1931;
                        v1932.Parent = l_Frame_14;
                        v1929[#v1929 + 1] = v1932;
                        v1928 = v1928 + 1;
                    end;
                end;
                for v1933 = 2, 2 do
                    local v1934 = l_F1_0:Clone();
                    v1934.Position = UDim2.new(0.5, 0, 0.025 + v1928 * 0.05, 0);
                    v1934.frame.label.Text = v1933 == 1 and "Round modifier" or "Players modifier";
                    v1934.frame.amount.Text = "x" .. math.floor((v1933 == 1 and v980.roundBasedModifier or v980.playerBasedModifier) * 100 + 0.5) / 100;
                    v1934.Parent = l_Frame_14;
                    v1929[#v1929 + 1] = v1934;
                    v1928 = v1928 + 1;
                end;
                l_FT_0.Position = UDim2.new(0.5, 0, v1928 * 0.05 + 0.05, 0);
                v1928 = v1928 + 2;
                l_FB_0.Position = UDim2.new(0.5, 0, v1928 * 0.05 + 0.1, 0);
                v1928 = v1928 + 4;
                l_Points_0.background.Size = UDim2.new(1, 0, 0.085 + v1928 * 0.05 * 0.915 + 0.01, 0);
                l_FC_0.Position = UDim2.new(0.5, 0, v1928 * 0.05 + 0.05, 0);
                local v1935 = 0;
                local l_UICorner_1 = l_Points_0.background.UICorner;
                for v1937, v1938 in next, v980.results do
                    local v1939 = l_Frame_15["F" .. v1937];
                    v1939.pos.label.ZIndex = 3;
                    v1939.pos.label.Text = "<font size=\"100\">" .. v1937 .. "</font>" .. positions[v1937];
                    local v1940 = l_PlayerData_0:Clone();
                    local l_Value_34 = v1938.partystuff.colour.Value;
                    v1939.frame.BackgroundColor3 = Color3.new(l_Value_34.R * 0.86, l_Value_34.G * 0.86, l_Value_34.B * 0.86);
                    v1940.BackgroundColor3 = l_Value_34;
                    v1940.Portrait.blCorner.ImageLabel.ImageColor3 = l_Value_34;
                    v1940.Portrait.brCorner.ImageLabel.ImageColor3 = l_Value_34;
                    v1940.Portrait.tlCorner.ImageLabel.ImageColor3 = l_Value_34;
                    v1940.Portrait.trCorner.ImageLabel.ImageColor3 = l_Value_34;
                    v1940.Portrait.BackgroundColor3 = Color3.new(l_Value_34.R * 0.68, l_Value_34.G * 0.68, l_Value_34.B * 0.68);
                    v1940.Portrait.Thumb.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v1938.UserId > 0 and v1938.UserId or 2996287) .. "&w=150&h=150";
                    v1940.label.Text = v1938.cps.Value and v1938.DisplayName or v1938.Name;
                    v1940.start.coins.ImageLabel.amount.Text = v1938.partystuff.tokens.Value;
                    v1940.start.collectables.ImageLabel.amount.Text = v1938.partystuff.collectables.Value;
                    if v980.extra.crystals then
                        for v1942, v1943 in next, v980.extra.crystals do
                            if table.find(v980.extra["crystal" .. v1942 .. "winners"], v1938) then
                                v1940.start.collectables["extraCrystal" .. v1942].Image = v1943.Thumbnail;
                            end;
                        end;
                    end;
                    v1940.Parent = v1939.frame;
                    v1939.Visible = true;
                    v1935 = v1935 + 1;
                end;
                l_Results_0.background.Size = UDim2.new(1, 0, 0.085 + 0.07625 * v1935, 0);
                local l_UICorner_2 = l_Results_0.background.UICorner;
                tGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 9649 ]]
                    -- upvalues: l_UICorner_2 (copy), l_Results_0 (copy), l_UICorner_1 (copy), l_Points_0 (copy)
                    l_UICorner_2.CornerRadius = UDim.new(0, 0.048 * l_Results_0.background.AbsoluteSize.X);
                    l_UICorner_1.CornerRadius = UDim.new(0, 0.08 * l_Points_0.background.AbsoluteSize.X);
                end);
                task.spawn(function() --[[ Line: 9653 ]]
                    -- upvalues: l_UICorner_2 (copy), l_Results_0 (copy), l_UICorner_1 (copy), l_Points_0 (copy)
                    l_UICorner_2.CornerRadius = UDim.new(0, 0.048 * l_Results_0.background.AbsoluteSize.X);
                    l_UICorner_1.CornerRadius = UDim.new(0, 0.08 * l_Points_0.background.AbsoluteSize.X);
                end);
                do
                    local l_v1927_0 = v1927;
                    task.delay(1.6, function() --[[ Line: 9657 ]]
                        -- upvalues: v1929 (copy), l_FT_0 (copy), v1912 (copy), v1913 (copy), l_FB_0 (copy), l_v1927_0 (ref)
                        for v1946, v1947 in next, v1929 do
                            if v1946 == #v1929 then
                                local v1948 = tGui.riser:Clone();
                                v1948.Name = "cc";
                                v1948.Pitch = 0.95 + math.random() * 0.1;
                                v1948.Parent = tGui;
                                v1948:Play();
                                debris:AddItem(v1948, 1);
                                l_FT_0.frame.amount.Text = v1912;
                            else
                                local v1949 = tGui.riser:Clone();
                                v1949.Name = "cc";
                                v1949.Pitch = 0.95 + math.random() * 0.1;
                                v1949.Parent = tGui;
                                v1949:Play();
                                debris:AddItem(v1949, 1);
                                l_FT_0.frame.amount.Text = l_FT_0.frame.amount.Text == "-" and v1947.frame.amount.Text or tonumber(l_FT_0.frame.amount.Text) + tonumber(v1947.frame.amount.Text);
                            end;
                            ts:Create(v1947.background, TweenInfo.new(0.12), {
                                BackgroundTransparency = 0
                            }):Play();
                            task.wait(0.12);
                            ts:Create(v1947.background, TweenInfo.new(0.4), {
                                BackgroundTransparency = 1
                            }):Play();
                            task.wait(0.35);
                        end;
                        local v1950 = v1912 / 120;
                        coroutine.wrap(function(v1951) --[[ Line: 9682 ]]
                            -- upvalues: v1913 (ref), v1912 (ref), l_FB_0 (ref)
                            local v1952 = 0;
                            local v1953 = 0;
                            local _ = 0.025;
                            local v1955 = 1;
                            local v1956 = 0.025 / v1951;
                            local l_v1913_0 = v1913;
                            while v1953 < 1 and ceil(v1913 + v1912 * v1953) < util.leveltoxp(util.MaxRank) do
                                v1953 = min(1, v1953 + v1956 * v1955);
                                local v1958 = ceil(v1913 + v1912 * v1953);
                                if v1958 ~= l_v1913_0 then
                                    local v1959 = tGui.coin:Clone();
                                    v1959.Name = "cc";
                                    v1959.Volume = 0.1;
                                    v1959.Pitch = 1.25 + math.random() * 0.25;
                                    v1959.Parent = tGui;
                                    v1959:Play();
                                    debris:AddItem(v1959, 1);
                                    l_v1913_0 = v1958;
                                end;
                                local v1960 = tick();
                                if v1960 - v1952 >= 0.05 then
                                    v1952 = v1960;
                                    l_FB_0.cPoints.Size = UDim2.new(0.6, 0, 0.35, 0);
                                    ts:Create(l_FB_0.cPoints, TweenInfo.new(0.05), {
                                        Size = UDim2.new(0.6, 0, 0.25, 0)
                                    }):Play();
                                end;
                                l_FB_0.cPoints.Text = v1958;
                                v1955 = step:Wait() / 0.025;
                            end;
                            l_FB_0.cPoints.Text = player.Misc.partyPoints.Value;
                        end)(v1950);
                        local v1961 = 0;
                        local _ = 0.025;
                        local v1963 = 1;
                        local v1964 = 0.025 / v1950;
                        local l_l_v1927_0_0 = l_v1927_0;
                        local v1966 = false;
                        while v1961 < 1 and v1913 + v1912 * v1961 < util.leveltoxp(util.MaxRank) do
                            v1961 = min(1, v1961 + v1964 * v1963);
                            local v1967 = v1913 + v1912 * v1961;
                            l_FB_0.frame.rankBarCompleted.Size = l_l_v1927_0_0 == util.MaxRank and UDim2.new(0.7, 0, 0.3, 0) or UDim2.new(math.min(1, (v1967 - util.leveltoxp(l_l_v1927_0_0)) / (util.leveltoxp(l_l_v1927_0_0 + 1) - util.leveltoxp(l_l_v1927_0_0)) % 1) * 0.7, 0, 0.3, 0);
                            local v1968 = 0;
                            while util.leveltoxp(v1968 + 1) <= v1967 do
                                v1968 = v1968 + 1;
                            end;
                            if l_l_v1927_0_0 < v1968 then
                                l_l_v1927_0_0 = v1968;
                                if not v1966 then
                                    v1966 = true;
                                    coroutine.wrap(function(v1969) --[[ Line: 9727 ]]
                                        v1969.button.grad.Visible = true;
                                        v1969.grad.Visible = true;
                                        ts:Create(v1969.button.grad.UIGradient, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, false, 0.9), {
                                            Offset = Vector2.new(1, 0)
                                        }):Play();
                                        while task.wait(0.3) do
                                            ts:Create(v1969.grad.UIGradient, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                                Rotation = v1969.grad.UIGradient.Rotation + 90
                                            }):Play();
                                        end;
                                    end)(l_FB_0.pass);
                                end;
                                l_FB_0.frame.cLvl.Text = l_l_v1927_0_0;
                                l_FB_0.frame.nLvl.Text = l_l_v1927_0_0 == util.MaxRank and "-" or l_l_v1927_0_0 + 1;
                                l_FB_0.frame.rankBarCompleted.Size = l_l_v1927_0_0 == util.MaxRank and UDim2.new(0.7, 0, 0.3, 0) or UDim2.new(math.min(1, (v1967 - util.leveltoxp(l_l_v1927_0_0)) / (util.leveltoxp(l_l_v1927_0_0 + 1) - util.leveltoxp(l_l_v1927_0_0)) % 1) * 0.7, 0, 0.3, 0);
                                coroutine.wrap(function(v1970) --[[ Line: 9740 ]]
                                    endGui.RankUp.Pitch = 1 + (math.random() - 0.5) * 0.1;
                                    endGui.RankUp:Play();
                                    v1970.lvl.Position = UDim2.new(0.5, 0, 0.025, 0);
                                    v1970.lvl.Size = UDim2.new(1, 0, 0.7, 0);
                                    v1970.lvl.BackgroundTransparency = 0;
                                    ts:Create(v1970.lvl, TweenInfo.new(0.667), {
                                        Size = UDim2.new(1, 30, 0.7, 30), 
                                        Position = UDim2.new(0.5, 0, 0.025, -15), 
                                        Transparency = 1
                                    }):Play();
                                end)(l_FB_0);
                            end;
                            v1963 = step:Wait() / 0.025;
                        end;
                        if player.Misc.partyRank.Value == util.AbsoluteMaxRank then
                            tcs.TextChannels.RBXSystem:DisplaySystemMessage("<font color='#" .. Color3.new(1, 0.5, 0.5):ToHex() .. "'><i>You've reached the maximum rank possible, no further points will be granted.</i></font>", "SystemMessage");
                            startergui:SetCore("ChatMakeSystemMessage", {
                                Text = "You've reached the maximum rank possible, no further points will be granted.", 
                                TextColor3 = Color3.new(1, 0.5, 0.5)
                            });
                            return;
                        else
                            if player.Misc.partyRank.Value == util.MaxRank then
                                tcs.TextChannels.RBXSystem:DisplaySystemMessage("<font color='#" .. Color3.new(1, 0.5, 0.5):ToHex() .. "'><i>You've reached the maximum current rank, no further points will be granted. Stay tuned for new rewards to be released to continue earning points!</i></font>", "SystemMessage");
                                startergui:SetCore("ChatMakeSystemMessage", {
                                    Text = "You've reached the maximum current rank, no further points will be granted. Stay tuned for new rewards to be released to continue earning points!", 
                                    TextColor3 = Color3.new(1, 0.5, 0.5)
                                });
                            end;
                            return;
                        end;
                    end);
                    if config.isQuickPlay.Value then
                        l_FC_0.pass.button.Label.Text = "Return to Lobby";
                    elseif config.owner.Value == player then
                        l_FC_0.pass.button.Label.Text = "Return to Setup";
                    else
                        l_FC_0.pass.button.Label.Text = "Ready to return to Setup";
                    end;
                    returnButton = l_FC_0.pass;
                    config.owner:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 9773 ]]
                        -- upvalues: l_FC_0 (copy)
                        if config.owner.Value == player then
                            l_FC_0.pass.button.Label.Text = "Return to Setup";
                            returnButton.Number.Visible = true;
                            returnButton.Number.Label.Text = votes;
                        end;
                    end);
                    SetupFrameHover(l_FC_0.pass, l_FC_0.pass.BackgroundColor3, l_FC_0.pass.button.BackgroundColor3);
                    local v1971 = nil;
                    v1971 = l_FC_0.pass.button.MouseButton1Click:Connect(function() --[[ Line: 9782 ]]
                        -- upvalues: l_FC_0 (copy), v1971 (ref)
                        if config.isQuickPlay.Value then
                            l_FC_0.pass.BackgroundTransparency = 1;
                            l_FC_0.pass.button.BackgroundTransparency = 1;
                            l_FC_0.pass.button.Label.Text = "Returning...";
                            coms:FireServer("ReturnReady");
                        elseif config.owner.Value == player then
                            l_FC_0.pass.BackgroundTransparency = 1;
                            l_FC_0.pass.button.BackgroundTransparency = 1;
                            l_FC_0.pass.button.Label.Text = "Returning...";
                            coms:FireServer("ReturnPartyReady");
                        else
                            l_FC_0.pass.BackgroundTransparency = 1;
                            l_FC_0.pass.button.BackgroundTransparency = 1;
                            l_FC_0.pass.button.Label.Text = "Waiting for match owner...";
                            coms:FireServer("ReturnPartyVote");
                        end;
                        v1971:Disconnect();
                    end);
                    local l_exit_0 = l_Frame_13.exit;
                    SetupFrameHover(l_exit_0, l_exit_0.BackgroundColor3, l_exit_0.button.BackgroundColor3);
                    l_exit_0.button.MouseButton1Click:Connect(function() --[[ Line: 9803 ]]
                        coms:FireServer("Quit");
                    end);
                    endGui.Parent = player.PlayerGui;
                    ts:Create(l_Frame_13, TweenInfo.new(0.5), {
                        Position = UDim2.new(0, 0, 0, 0)
                    }):Play();
                    ts:Create(l_Results_0, TweenInfo.new(0.45, Enum.EasingStyle.Linear), {
                        Position = UDim2.new(0.548, 0, 0.5, 0)
                    }):Play();
                    ts:Create(l_Points_0, TweenInfo.new(0.45, Enum.EasingStyle.Linear), {
                        Position = UDim2.new(0.552, 0, 0.5, 0)
                    }):Play();
                end;
                return;
            elseif v979 == "UpdateReturnButtonCount" then
                if returnButton then
                    votes = votes and votes + 1 or 1;
                    if config.owner.Value == player then
                        returnButton.Number.Visible = true;
                        returnButton.Number.Label.Text = votes;
                        return;
                    end;
                end;
            elseif v979 == "ReturningParty" then
                stopMessages = true;
                ts:Create(endGui.Frame.Results, TweenInfo.new(0.333, Enum.EasingStyle.Linear), {
                    Position = UDim2.new(-0.548, 0, 0.5, 0)
                }):Play();
                ts:Create(endGui.Frame.Points, TweenInfo.new(0.333, Enum.EasingStyle.Linear), {
                    Position = UDim2.new(1.552, 0, 0.5, 0)
                }):Play();
                task.wait(0.3);
                task.delay(0.1, function() --[[ Line: 9836 ]]
                    endGui:Destroy();
                end);
                lGui = partystuff.LoadingScreen:Clone();
                lFrame = lGui.frame;
                lFrameFrame = lFrame.frame;
                lLogo = lFrameFrame.logo;
                lLoading = lFrameFrame.loading;
                lShade = lLoading.logo;
                lNotif = lLoading.Notif;
                lImageFrame = lLoading.image;
                lImage = lImageFrame.logo;
                lLogo.ImageTransparency = 1;
                lShade.ImageTransparency = 1;
                lFrameFrame.BackgroundTransparency = 1;
                lNotif.Text = "Teleporting...";
                lGui.Parent = player.PlayerGui;
                print(lGui:GetFullName());
                teles:SetTeleportGui(lGui);
                local v1973 = 0;
                coroutine.wrap(function() --[[ Line: 9858 ]]
                    -- upvalues: v1973 (ref)
                    v1973 = v1973 + 1;
                    local l_v1973_0 = v1973;
                    local v1975 = 0;
                    local _ = 0.025;
                    local v1977 = 1;
                    while l_v1973_0 == v1973 do
                        v1975 = v1975 + v1977 * 0.1;
                        lImage.Rotation = v1975 * 60;
                        v1977 = step:Wait() / 0.025;
                    end;
                end)();
                ts:Create(lFrameFrame, TweenInfo.new(0.667), {
                    BackgroundTransparency = 0
                }):Play();
                ts:Create(lShade, TweenInfo.new(0.667), {
                    ImageTransparency = 0.5
                }):Play();
                ts:Create(lLogo, TweenInfo.new(0.667), {
                    ImageTransparency = 0
                }):Play();
                repeat
                    task.wait(0.1);
                    teles:SetTeleportGui(lGui);
                until not lGui.Parent;
                return;
            elseif v979 == "MinigameVote_Start" then
                readyToVote = false;
                mapOpen = false;
                UpdateMinimap(false);
                local v1978 = Color3.new(0.5, 0.5, 0.5);
                local v1979 = Color3.new(1, 1, 1);
                mvCategory = v980.category;
                mvChosen = v980.chosen;
                mvGui = partystuff.MinigameVote:Clone();
                local l_Frame_16 = mvGui.Frame;
                if ismobile then
                    l_Frame_16.Size = UDim2.fromScale(1.25, 1.25);
                end;
                local l_radialFrame_0 = l_Frame_16.radialFrame;
                local l_label2_0 = l_radialFrame_0.label2;
                local l_UIGradient_0 = l_radialFrame_0.leftSide.radial.UIGradient;
                local l_UIGradient_1 = l_radialFrame_0.rightSide.radial.UIGradient;
                mvPI = l_Frame_16.playerIcon;
                mvIcon = l_Frame_16.icon;
                local l_f_0 = mvIcon.f;
                local l_f1_0 = mvIcon.f1;
                local l_f2_0 = mvIcon.f2;
                mvGames = l_Frame_16.games;
                local l_m1_0 = mvGames.m1;
                local _ = l_m1_0.voters;
                local _ = l_m1_0.note;
                local l_m2_0 = mvGames.m2;
                local _ = l_m2_0.voters;
                local _ = l_m2_0.note;
                local l_m3_0 = mvGames.m3;
                local _ = l_m3_0.voters;
                local _ = l_m3_0.note;
                mvItems = l_Frame_16.Items;
                local _ = mvItems.note;
                mvIcon.Image = categories.Images[mvCategory];
                local l_Position_3 = mvIcon.Position;
                local l_Size_11 = mvIcon.Size;
                mvIcon.Size = UDim2.new(0, 0, 0, 0);
                mvIcon.Position = UDim2.new(0.5, 0, 0.5, 0);
                local l_Size_12 = mvItems.Size;
                mvItems.Size = UDim2.new(0, 0, 0, 0);
                task.spawn(function() --[[ Line: 9917 ]]
                    -- upvalues: l_f1_0 (copy), l_f2_0 (copy)
                    local v2001 = TweenInfo.new(1, Enum.EasingStyle.Linear);
                    while mvIcon.Parent do
                        ts:Create(l_f1_0, v2001, {
                            Rotation = l_f1_0.Rotation + 90
                        }):Play();
                        ts:Create(l_f2_0, v2001, {
                            Rotation = l_f2_0.Rotation - 90
                        }):Play();
                        task.wait(0.5);
                    end;
                end);
                mvMS = {
                    l_m1_0, 
                    l_m2_0, 
                    l_m3_0
                };
                local function v2005(v2002) --[[ Line: 9926 ]] --[[ Name: DisableStroke ]]
                    for _, v2004 in next, mvMS do
                        if v2002 then
                            v2004.UIStroke.Enabled = true;
                            v2004.UIStroke.Thickness = 3;
                            v2004.UIStroke.Color = Color3.new(1, 1, 1);
                        else
                            v2004.UIStroke.Enabled = false;
                        end;
                    end;
                end;
                local v2006 = nil;
                mvCC = {};
                mvCC[#mvCC + 1] = uis.InputBegan:Connect(function(_) --[[ Line: 9939 ]]

                end);
                for v2008, v2009 in next, mvMS do
                    v2009.UIStroke.Enabled = true;
                    local l_Size_13 = v2009.Size;
                    v2009.Size = UDim2.new(0, 0, 0, 0);
                    local v2011 = mvChosen[v2008];
                    local l_ImageButton_0 = v2009.ImageButton;
                    l_ImageButton_0.Image = "rbxassetid://" .. v2011[3];
                    l_ImageButton_0.credits.Text = v2011[2];
                    l_ImageButton_0.TextLabel.Text = v2011[1];
                    task.delay(1.5 + (v2008 == 2 and 0 or v2008 == 1 and 0.06666666666666667 or v2008 == 3 and 0.13333333333333333), function() --[[ Line: 9969 ]]
                        -- upvalues: v2009 (copy), l_Size_13 (copy), l_ImageButton_0 (copy), v1978 (copy), v2006 (ref), v2005 (copy), v2011 (copy), v1979 (copy)
                        ts:Create(v2009, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
                            Size = l_Size_13
                        }):Play();
                        mvCC[#mvCC + 1] = l_ImageButton_0.MouseButton1Down:Connect(function() --[[ Line: 9971 ]]

                        end);
                        mvCC[#mvCC + 1] = l_ImageButton_0.MouseEnter:Connect(function() --[[ Line: 9997 ]]
                            -- upvalues: l_ImageButton_0 (ref), v1978 (ref), v2009 (ref)
                            ts:Create(l_ImageButton_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                ImageColor3 = v1978
                            }):Play();
                            ts:Create(v2009, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Size = UDim2.new(0.4, 0, 0.2, 0)
                            }):Play();
                        end);
                        mvCC[#mvCC + 1] = l_ImageButton_0.InputBegan:connect(function(v2013) --[[ Line: 10001 ]]
                            -- upvalues: v2006 (ref), v2009 (ref), v2005 (ref), v2011 (ref), l_ImageButton_0 (ref), v1979 (ref)
                            print(v2013.UserInputType);
                            if v2013.UserInputType == Enum.UserInputType.MouseButton1 or v2013.UserInputType == Enum.UserInputType.Touch then
                                if v2006 == v2009 then
                                    mvGui.can:Play();
                                    v2005();
                                    coms:FireServer("Voted");
                                    v2006 = nil;
                                else
                                    mvGui.back:Play();
                                    v2005();
                                    v2009.UIStroke.Enabled = true;
                                    v2009.UIStroke.Thickness = 5;
                                    v2009.UIStroke.Color = Color3.new(0, 0.6, 1);
                                    coms:FireServer("Voted", v2011[1]);
                                    v2006 = v2009;
                                end;
                                task.wait(0);
                                ts:Create(l_ImageButton_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = v1979
                                }):Play();
                            end;
                        end);
                        mvCC[#mvCC + 1] = l_ImageButton_0.MouseLeave:Connect(function() --[[ Line: 10030 ]]
                            -- upvalues: l_ImageButton_0 (ref), v1979 (ref), v2009 (ref)
                            ts:Create(l_ImageButton_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                ImageColor3 = v1979
                            }):Play();
                            ts:Create(v2009, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Size = UDim2.new(0.38, 0, 0.19, 0)
                            }):Play();
                        end);
                        mvCC[#mvCC + 1] = l_ImageButton_0.InputEnded:connect(function(v2014) --[[ Line: 10034 ]]
                            -- upvalues: l_ImageButton_0 (ref), v1979 (ref), v2009 (ref)
                            if v2014.UserInputType == Enum.UserInputType.MouseButton1 or v2014.UserInputType == Enum.UserInputType.Touch then
                                ts:Create(l_ImageButton_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = v1979
                                }):Play();
                                ts:Create(v2009, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Size = UDim2.new(0.38, 0, 0.19, 0)
                                }):Play();
                            end;
                        end);
                    end);
                end;
                task.delay(0.25, function() --[[ Line: 10042 ]]
                    local l_Sound_11 = Instance.new("Sound");
                    l_Sound_11.SoundId = categories.Sounds[mvCategory];
                    l_Sound_11.Playing = true;
                    l_Sound_11.Parent = mvGui;
                end);
                mvGui.init.Playing = true;
                mvGui.Parent = player.PlayerGui;
                ts:Create(mvIcon, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
                    Size = UDim2.new(l_Size_11.X.Scale * 1.5, 0, l_Size_11.Y.Scale * 1.5, 0)
                }):Play();
                ts:Create(l_f_0, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                    Size = UDim2.new(60, 0, 60, 0), 
                    ImageTransparency = 1
                }):Play();
                task.wait(1.2);
                ts:Create(mvItems, TweenInfo.new(0.3), {
                    Size = l_Size_12
                }):Play();
                ts:Create(mvIcon, TweenInfo.new(0.3), {
                    Position = l_Position_3, 
                    Size = l_Size_11
                }):Play();
                repeat
                    task.wait(0);
                until readyToVote;
                mvGui.notif.Playing = true;
                lastSelectedGui = mvMS[1];
                if player.lastinputtype.Value ~= "pc" then
                    gamepadService:EnableGamepadCursor(mvMS[1]);
                    gamepadCursorEnabled = true;
                end;
                radialCountdownRunning = true;
                local v2016 = 0;
                local l_countdownTime_0 = v980.countdownTime;
                local v2018 = 0;
                local v2019 = 0;
                while v2016 < 1 and radialCountdownRunning do
                    v2016 = min(1, v2016 + v2018 / l_countdownTime_0);
                    local v2020 = clamp(v2016 * 360, 0, 360) + 180;
                    l_UIGradient_0.Rotation = clamp(v2020, 360, 540);
                    l_UIGradient_1.Rotation = clamp(v2020, 180, 360);
                    local v2021 = 1 - clamp((v2016 - 0.5) / 0.5, 0, 1);
                    local v2022 = Color3.new(1, v2021, v2021);
                    local v2023 = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, v2022), 
                        ColorSequenceKeypoint.new(1, v2022)
                    });
                    l_UIGradient_0.Color = v2023;
                    l_UIGradient_1.Color = v2023;
                    local v2024 = floor(v2016 * l_countdownTime_0);
                    if v2019 ~= v2024 and l_countdownTime_0 - v2024 <= 5 then
                        v2019 = v2024;
                        mvGui.tick:Play();
                        if v2024 == l_countdownTime_0 then
                            l_label2_0.Text = "";
                        end;
                    end;
                    v2018 = rStep:Wait();
                end;
                l_radialFrame_0.Visible = false;
                gamepadService:DisableGamepadCursor();
                gamepadCursorEnabled = false;
                lastSelectedGui = nil;
                return;
            elseif v979 == "MinigameVote_StartStart" then
                readyToVote = true;
                return;
            elseif v979 == "MinigameVote_Update" then
                for _, v2026 in next, mvMS do
                    local l_note_8 = v2026.note;
                    local l_voters_3 = v2026.voters;
                    for _, v2030 in next, l_voters_3:GetChildren() do
                        if not v2030:IsA("UIGridLayout") then
                            v2030:Destroy();
                        end;
                    end;
                    local l_ImageButton_1 = v2026.ImageButton;
                    local v2032 = 0;
                    for v2033, v2034 in next, v980.voted do
                        local v2035 = players[v2033];
                        local l_Value_35 = v2035.partystuff.colour.Value;
                        if v2034 == l_ImageButton_1.TextLabel.Text then
                            v2032 = v2032 + 1;
                            local v2037 = mvPI:Clone();
                            v2037.Visible = true;
                            v2037.Name = "p" .. table.find(playing, v2035);
                            v2037.marker.BackgroundColor3 = l_Value_35;
                            v2037.marker.p1.BackgroundColor3 = Color3.new(l_Value_35.r * 0.687, l_Value_35.g * 0.687, l_Value_35.b * 0.687);
                            v2037.marker.p1.blCorner.ImageLabel.ImageColor3 = l_Value_35;
                            v2037.marker.p1.brCorner.ImageLabel.ImageColor3 = l_Value_35;
                            v2037.marker.p1.tlCorner.ImageLabel.ImageColor3 = l_Value_35;
                            v2037.marker.p1.trCorner.ImageLabel.ImageColor3 = l_Value_35;
                            v2037.marker.p1.portrait.Thumb.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v2035.UserId > 0 and v2035.UserId or 2996287) .. "&w=150&h=150";
                            v2037.Parent = l_voters_3;
                        end;
                    end;
                    l_note_8.Text = v2032 == 0 and "" or v2032;
                end;
                return;
            elseif v979 == "MinigameVote_Chosen" then
                radialCountdownRunning = false;
                for _, v2039 in next, mvCC do
                    v2039:Disconnect();
                end;
                mvGui.chosen:Play();
                mvItems.note.Text = "";
                ts:Create(mvItems, TweenInfo.new(0.3), {
                    Size = UDim2.new(0, 0, 0, 0)
                }):Play();
                ts:Create(mvIcon, TweenInfo.new(0.3), {
                    Size = UDim2.new(0, 0, 0, 0)
                }):Play();
                local v2040 = TweenInfo.new(0.25, Enum.EasingStyle.Linear);
                local v2041 = nil;
                local v2042 = Color3.new(1, 1, 1);
                for _, v2044 in next, mvMS do
                    v2044.UIStroke.Enabled = false;
                    v2044.ImageButton.ImageColor3 = v2042;
                    v2044.note.Text = "";
                    local l_voters_4 = v2044.voters;
                    for _, v2047 in next, l_voters_4:GetChildren() do
                        if not v2047:IsA("UIGridLayout") then
                            v2047:Destroy();
                        end;
                    end;
                    if v2044.ImageButton.TextLabel.Text ~= v980.picked then
                        ts:Create(v2044, v2040, {
                            Size = UDim2.new(0, 0, 0, 0)
                        }):Play();
                    else
                        v2041 = v2044;
                    end;
                end;
                task.wait(0);
                coroutine.wrap(FX)(v2041, 1.5, 0.9, false, 12);
                v2041.grad.UIGradient.Offset = Vector2.new(-2, 0);
                ts:Create(v2041.grad.UIGradient, TweenInfo.new(0.9, Enum.EasingStyle.Linear), {
                    Offset = Vector2.new(2, 0)
                }):Play();
                ts:Create(v2041, TweenInfo.new(0.9, Enum.EasingStyle.Back), {
                    Size = UDim2.new(0.45, 0, 0.225, 0)
                }):Play();
                task.wait(2.5);
                ts:Create(v2041, v2040, {
                    Size = UDim2.new(0, 0, 0, 0)
                }):Play();
                debris:AddItem(mvGui, 5);
                task.wait(0.5);
                local v2048 = partystuff.TransitionScreen:Clone();
                local l_cutter_3 = v2048.cutter;
                local l_frame_3 = l_cutter_3.subframe.frame;
                local _ = l_frame_3.logo;
                local l_image_3 = l_frame_3.loading.image;
                l_cutter_3.Position = UDim2.new(-1.5, 0, 0.5, 0);
                l_frame_3.Position = UDim2.new(1.5, 0, 0.5, 0);
                v2048.Parent = player.PlayerGui;
                task.spawn(function() --[[ Line: 10178 ]]
                    -- upvalues: l_image_3 (copy)
                    local v2053 = TweenInfo.new(0.3, Enum.EasingStyle.Linear);
                    for _ = 1, 50 do
                        ts:Create(l_image_3, v2053, {
                            Rotation = l_image_3.Rotation + 90
                        }):Play();
                        task.wait(0.2);
                    end;
                end);
                local v2055 = 0;
                local v2056 = 0;
                while v2055 < 1 do
                    v2055 = min(1, v2055 + v2056 / 0.75);
                    l_cutter_3.Position = UDim2.new(-1.5 + v2055 * 2, 0, 0.5, 0);
                    l_frame_3.Position = UDim2.new(1.5 - v2055, 0, 0.5, 0);
                    v2056 = step:Wait();
                end;
                l_cutter_3.Position = UDim2.new(0.5, 0, 0.5, 0);
                l_frame_3.Position = UDim2.new(0.5, 0, 0.5, 0);
                if not inround.Value then
                    inround:GetPropertyChangedSignal("Value"):Wait();
                end;
                v2055 = 0;
                v2056 = 0;
                while v2055 < 1 do
                    v2055 = min(1, v2055 + v2056 / 0.75);
                    l_cutter_3.Position = UDim2.new(0.5 + v2055 * 2, 0, 0.5, 0);
                    l_frame_3.Position = UDim2.new(0.5 - v2055, 0, 0.5, 0);
                    v2056 = step:Wait();
                end;
                v2048:Destroy();
                return;
            elseif v979 == "MinigameVote_PreTie" then
                mvGui.tie:Play();
                radialCountdownRunning = false;
                local _ = Color3.new(0.5, 0.5, 0.5);
                local v2058 = Color3.new(1, 1, 1);
                for _, v2060 in next, mvCC do
                    v2060:Disconnect();
                end;
                mvItems.note.Text = "It's a tie!";
                local v2061 = {};
                local v2062 = TweenInfo.new(0.25, Enum.EasingStyle.Linear);
                for _, v2064 in next, mvMS do
                    v2064.UIStroke.Enabled = false;
                    ts:Create(v2064.ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        ImageColor3 = v2058
                    }):Play();
                    ts:Create(v2064, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Size = UDim2.new(0.38, 0, 0.19, 0)
                    }):Play();
                    v2064.note.Text = "";
                    local l_voters_5 = v2064.voters;
                    for _, v2067 in next, l_voters_5:GetChildren() do
                        if not v2067:IsA("UIGridLayout") then
                            v2067:Destroy();
                        end;
                    end;
                    if not table.find(v980.highest, v2064.ImageButton.TextLabel.Text) then
                        ts:Create(v2064, v2062, {
                            Size = UDim2.new(0, 0, 0, 0)
                        }):Play();
                    else
                        ts:Create(v2064.grad.UIGradient, TweenInfo.new(0.9, Enum.EasingStyle.Linear), {
                            Offset = Vector2.new(2, 0)
                        }):Play();
                        v2061[#v2061 + 1] = v2064;
                    end;
                end;
                for _, _ in next, v2061 do

                end;
                return;
            elseif v979 == "MinigameVote_Tie" then
                radialCountdownRunning = false;
                local v2070 = Color3.new(0.5, 0.5, 0.5);
                local v2071 = Color3.new(1, 1, 1);
                for _, v2073 in next, mvCC do
                    v2073:Disconnect();
                end;
                mvItems.note.Text = "";
                local v2074 = {};
                local v2075 = TweenInfo.new(0.25, Enum.EasingStyle.Linear);
                for _, v2077 in next, mvMS do
                    v2077.UIStroke.Enabled = false;
                    v2077.note.Text = "";
                    local l_voters_6 = v2077.voters;
                    for _, v2080 in next, l_voters_6:GetChildren() do
                        if not v2080:IsA("UIGridLayout") then
                            v2080:Destroy();
                        end;
                    end;
                    if not table.find(v980.highest, v2077.ImageButton.TextLabel.Text) then
                        ts:Create(v2077, v2075, {
                            Size = UDim2.new(0, 0, 0, 0)
                        }):Play();
                    else
                        v2074[#v2074 + 1] = v2077;
                    end;
                end;
                if player == config.owner.Value then
                    mvGui.notif:Play();
                    mvItems.note.Text = "Choose the minigame to play!";
                    for _, v2082 in next, v2074 do
                        v2082.UIStroke.Enabled = true;
                        v2082.UIStroke.Thickness = 3;
                        v2082.UIStroke.Color = Color3.new(1, 1, 1);
                        local l_ImageButton_2 = v2082.ImageButton;
                        local l_Text_1 = l_ImageButton_2.TextLabel.Text;
                        mvCC[#mvCC + 1] = l_ImageButton_2.MouseButton1Down:Connect(function() --[[ Line: 10276 ]]
                            -- upvalues: v2074 (copy), v2082 (copy), l_Text_1 (copy), l_ImageButton_2 (copy), v2071 (copy)
                            mvGui.back:Play();
                            for _, v2086 in next, mvCC do
                                v2086:Disconnect();
                            end;
                            for _, v2088 in next, v2074 do
                                v2088.UIStroke.Enabled = false;
                            end;
                            v2082.UIStroke.Enabled = true;
                            v2082.UIStroke.Thickness = 5;
                            v2082.UIStroke.Color = Color3.new(0, 0.6, 1);
                            coms:FireServer("Choose", l_Text_1);
                            task.wait(0);
                            ts:Create(l_ImageButton_2, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                ImageColor3 = v2071
                            }):Play();
                        end);
                        mvCC[#mvCC + 1] = l_ImageButton_2.MouseEnter:Connect(function() --[[ Line: 10293 ]]
                            -- upvalues: l_ImageButton_2 (copy), v2070 (copy), v2082 (copy)
                            ts:Create(l_ImageButton_2, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                ImageColor3 = v2070
                            }):Play();
                            ts:Create(v2082, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Size = UDim2.new(0.4, 0, 0.2, 0)
                            }):Play();
                        end);
                        mvCC[#mvCC + 1] = l_ImageButton_2.InputBegan:connect(function(v2089) --[[ Line: 10297 ]]
                            -- upvalues: l_ImageButton_2 (copy), v2070 (copy), v2082 (copy)
                            if v2089.UserInputType == Enum.UserInputType.Touch and v2089.UserInputState == Enum.UserInputState.Begin then
                                ts:Create(l_ImageButton_2, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = v2070
                                }):Play();
                                ts:Create(v2082, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Size = UDim2.new(0.4, 0, 0.2, 0)
                                }):Play();
                            end;
                        end);
                        mvCC[#mvCC + 1] = l_ImageButton_2.MouseLeave:Connect(function() --[[ Line: 10303 ]]
                            -- upvalues: l_ImageButton_2 (copy), v2071 (copy), v2082 (copy)
                            ts:Create(l_ImageButton_2, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                ImageColor3 = v2071
                            }):Play();
                            ts:Create(v2082, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Size = UDim2.new(0.38, 0, 0.19, 0)
                            }):Play();
                        end);
                        mvCC[#mvCC + 1] = l_ImageButton_2.InputEnded:connect(function(v2090) --[[ Line: 10307 ]]
                            -- upvalues: l_ImageButton_2 (copy), v2071 (copy), v2082 (copy)
                            if v2090.UserInputType == Enum.UserInputType.MouseButton1 or v2090.UserInputType == Enum.UserInputType.Touch then
                                ts:Create(l_ImageButton_2, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = v2071
                                }):Play();
                                ts:Create(v2082, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Size = UDim2.new(0.38, 0, 0.19, 0)
                                }):Play();
                            end;
                        end);
                    end;
                    radialCountdownRunning = true;
                    local v2091 = 0;
                    local l_countdownTime_1 = v980.countdownTime;
                    local v2093 = 0;
                    local l_radialFrame_1 = mvGui.Frame.radialFrame;
                    l_radialFrame_1.Visible = true;
                    local l_label2_1 = l_radialFrame_1.label2;
                    local l_UIGradient_2 = l_radialFrame_1.leftSide.radial.UIGradient;
                    local l_UIGradient_3 = l_radialFrame_1.rightSide.radial.UIGradient;
                    local v2098 = 0;
                    while v2091 < 1 and radialCountdownRunning do
                        v2091 = min(1, v2091 + v2093 / l_countdownTime_1);
                        local v2099 = clamp(v2091 * 360, 0, 360) + 180;
                        l_UIGradient_2.Rotation = clamp(v2099, 360, 540);
                        l_UIGradient_3.Rotation = clamp(v2099, 180, 360);
                        local v2100 = 1 - clamp((v2091 - 0.5) / 0.5, 0, 1);
                        local v2101 = Color3.new(1, v2100, v2100);
                        local v2102 = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, v2101), 
                            ColorSequenceKeypoint.new(1, v2101)
                        });
                        l_UIGradient_2.Color = v2102;
                        l_UIGradient_3.Color = v2102;
                        local v2103 = floor(v2091 * l_countdownTime_1);
                        if v2098 ~= v2103 and l_countdownTime_1 - v2103 <= 5 then
                            v2098 = v2103;
                            mvGui.tick:Play();
                            if v2103 == l_countdownTime_1 then
                                l_label2_1.Text = "";
                            end;
                        end;
                        v2093 = rStep:Wait();
                    end;
                    l_radialFrame_1.Visible = false;
                    return;
                end;
            elseif v979 == "Roulette" then
                mapOpen = false;
                UpdateMinimap(false);
                local v2104 = math.random(1, 3);
                local v2105 = v980.category == "Steel" and categories.SteelGames or categories.MinigamesList[v980.category];
                local v2106 = {};
                for _, v2108 in next, v2105 do
                    if v2108 ~= v980.map then
                        v2106[#v2106 + 1] = v2108;
                    end;
                end;
                local v2109 = Color3.fromRGB(75, 75, 75);
                local v2110 = Color3.fromRGB(255, 225, 0);
                local v2111 = partystuff.MinigameRoulette:Clone();
                local l_click_0 = v2111.click;
                local l_M_7 = v2111.PlayerTurn.M;
                local l_Frame_17 = l_M_7.Frame;
                local l_Title_0 = l_Frame_17.Title;
                local l_left_0 = l_Frame_17.left;
                local l_right_0 = l_Frame_17.right;
                local l_One_0 = l_Frame_17.One;
                local l_Two_0 = l_Frame_17.Two;
                local l_Three_0 = l_Frame_17.Three;
                l_Title_0.label.Text = (v980.category == "Other" and "Survival" or v980.category) .. " minigame";
                v2111.Parent = player.PlayerGui;
                local v2121 = {
                    l_Three_0, 
                    l_Two_0, 
                    l_One_0
                };
                for v2122, v2123 in next, v2121 do
                    if v2122 == v2104 then
                        v2123.label.Text = v980.map;
                    else
                        local v2124 = math.random(1, #v2106);
                        v2123.label.Text = v2106[v2124];
                        table.remove(v2106, v2124);
                    end;
                end;
                local v2125 = 12 + math.random(1, 3);
                ts:Create(l_M_7, TweenInfo.new(0.667), {
                    Position = UDim2.new(0.5, 0, 0.4, 0)
                }):Play();
                task.wait(1);
                l_left_0.Visible = false;
                l_right_0.Visible = false;
                local v2126 = nil;
                local v2127 = v2104 + v2125;
                for v2128 = v2127, v2104, -1 do
                    local v2129 = (v2128 - 1) % 3 + 1;
                    local v2130 = v2121[v2129];
                    if v2126 then
                        v2126.BackgroundColor3 = v2109;
                        v2126.label.TextStrokeTransparency = 1;
                    end;
                    l_left_0.Position = UDim2.new(0.025, 0, 0.8 - (v2129 - 1) * 0.3, 0);
                    l_right_0.Position = UDim2.new(0.975, 0, 0.8 - (v2129 - 1) * 0.3, 0);
                    v2130.BackgroundColor3 = v2110;
                    v2130.label.TextStrokeTransparency = 0.5;
                    v2126 = v2130;
                    local v2131 = l_click_0:Clone();
                    v2131.Pitch = 0.95 + math.random() * 0.1;
                    v2131.Parent = v2111;
                    v2131:Play();
                    task.wait((v2127 - v2128 + 1) / 40);
                end;
                l_left_0.Visible = true;
                l_right_0.Visible = true;
                v2111.select:Play();
                ts:Create(v2121[v2104].label, TweenInfo.new(0.333, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 2, true), {
                    Size = UDim2.new(1, 0, 1, 0)
                }):Play();
                task.wait(2.5);
                ts:Create(l_M_7, TweenInfo.new(0.333), {
                    Position = UDim2.new(0.5, 0, -0.4, 0)
                }):Play();
                task.wait(0.5);
                v2111:Destroy();
                return;
            elseif v979 == "Solo" then
                tcs.TextChannels.RBXSystem:DisplaySystemMessage("<font color='#" .. Color3.new(1, 0.5, 0.5):ToHex() .. "'><i>Minigames have been re-sorted for solo play.</i></font>", "SystemMessage");
                startergui:SetCore("ChatMakeSystemMessage", {
                    Text = "Minigames have been re-sorted for solo play.", 
                    TextColor3 = Color3.new(1, 0.5, 0.5)
                });
                return;
            elseif v979 == "SteelEvent_Summon" then
                config.camerascriptable.Value = true;
                UpdateMinimap(false);
                tGui.eagle.PlaybackSpeed = 1 + (random() - 0.5) * 0.1;
                tGui.eagle:Play();
                local v2132 = dolls[dicer];
                local v2133 = v2132 and v2132.Humanoid;
                local v2134 = v2133 and v2133.RigType == Enum.HumanoidRigType.R15;
                local v2135 = v2133 and v2133.Animator;
                if v2132 then
                    v2132.HumanoidRootPart.Anchored = true;
                    ss_blank = v2135:LoadAnimation(partystuff.animations[v2134 and "R15" or "R6"].Blank);
                end;
                local l_Superhero_0 = partystuff.animations.R15.Superhero;
                gigaSteel = partystuff.talkers.Eagle:Clone();
                local l_Children_1 = gigaSteel.animations:GetChildren();
                local l_Humanoid_14 = gigaSteel.Humanoid;
                local l_Animator_3 = l_Humanoid_14.Animator;
                local l_HumanoidRootPart_4 = gigaSteel.HumanoidRootPart;
                local l_AFX_0 = l_HumanoidRootPart_4.AFX;
                local v2142 = l_Humanoid_14.HipHeight + l_Humanoid_14.BodyHeightScale.Value;
                ss_lookAt = v3n(cau.CFrame.lookVector.X, 0, cau.CFrame.lookVector.Z);
                ss_pos = v980.space.CFrame.Position + v3n(0, v980.space.Size.Y / 2, 0);
                local v2143 = cfn(ss_pos, ss_pos + ss_lookAt) + v3n(0, v980.space.Size.Y / 2 + v2142, 0);
                l_HumanoidRootPart_4.CFrame = v2143 + v3n(0, 40, 0);
                gigaSteel.Parent = partymap.Misc;
                task.wait(1.5);
                gigaAnims = {};
                for _, v2145 in next, l_Children_1 do
                    gigaAnims[v2145.Name] = l_Animator_3:LoadAnimation(v2145);
                end;
                local v2146 = l_Animator_3:LoadAnimation(l_Superhero_0);
                local v2154 = v2146.KeyframeReached:Connect(function(v2147) --[[ Line: 10466 ]]
                    -- upvalues: l_AFX_0 (copy), v2146 (copy), l_HumanoidRootPart_4 (copy), v2143 (copy)
                    if v2147 == "trigger" then
                        l_AFX_0.PE:Emit(2);
                        l_AFX_0.ParticleEmitter:Emit(50);
                        gigaSteel.Head.Down:Stop();
                        gigaSteel.Head.Stomp:Play();
                        gigaSteel.Head.FX:Play();
                        return;
                    elseif v2147 == "end" then
                        tweenAnim(v2146, 0.6, 0.001);
                        local l_UpperTorso_0 = gigaSteel:WaitForChild("UpperTorso");
                        local l_Neck_0 = gigaSteel:WaitForChild("Head"):WaitForChild("Neck");
                        local l_Waist_0 = l_UpperTorso_0:WaitForChild("Waist");
                        local l_C0_0 = l_Neck_0.C0;
                        local l_C0_1 = l_Waist_0.C0;
                        for _ = 1, 60 do
                            l_Neck_0.C0 = l_Neck_0.C0:lerp(l_C0_0 * cfa(0.22233333333333333, 0, 0), 0.05);
                            l_Waist_0.C0 = l_Waist_0.C0:lerp(l_C0_1 * cfa(0.44466666666666665, 0, 0), 0.05);
                            rStep:Wait();
                        end;
                        return;
                    else
                        if v2147 == "start" then
                            l_HumanoidRootPart_4.CFrame = v2143;
                            gigaSteel.Head.Down.TimePosition = 0.1;
                            gigaSteel.Head.Down:Play();
                        end;
                        return;
                    end;
                end);
                gigaAnims.idle:Play(nil, 0.8);
                v2146:Play(0, nil, 1.5);
                task.wait(0.6);
                ss_blank:Play(0.2);
                if v2132 then
                    local l_status_2, l_result_2 = pcall(function() --[[ Line: 10500 ]]
                        -- upvalues: v2134 (copy), v2132 (copy)
                        if v2134 then
                            local v2155 = v3n(1, 1, 1);
                            local v2156 = v3n(1.5, 0.05, 1.5);
                            local v2157 = 0;
                            local v2158 = 0;
                            while v2157 < 1 do
                                v2157 = min(1, v2157 + v2158 / 0.2);
                                local v2159 = v2155:Lerp(v2156, v2157);
                                scaleR15(v2132, v2159);
                                v2132.HumanoidRootPart.CFrame = cfn(ss_pos, ss_pos + ss_lookAt) + v3n(0, v2132.yOffset.Value * v2159.Y, 0);
                                v2158 = rStep:Wait();
                            end;
                        else
                            local v2160 = v3n(1, 1, 1);
                            local v2161 = v3n(1.5, 0.05, 1.5);
                            local v2162 = 0;
                            local v2163 = 0;
                            while v2162 < 1 do
                                v2162 = min(1, v2162 + v2163 / 0.2);
                                local v2164 = v2160:Lerp(v2161, v2162);
                                scaleR6(v2132, v2164);
                                v2132.HumanoidRootPart.CFrame = cfn(ss_pos, ss_pos + ss_lookAt) + v3n(0, 3 * v2164.Y, 0);
                                v2163 = rStep:Wait();
                            end;
                        end;
                    end);
                    print(l_status_2, l_result_2);
                end;
                task.wait(0.5);
                gigaAnims.laugh:Play(0, nil, 0.6);
                task.delay(0.5, function() --[[ Line: 10533 ]]
                    gigaSteel.Head.laugh.PlaybackSpeed = 1 + (random() - 0.5) * 0.1;
                    gigaSteel.Head.laugh:Play();
                end);
                task.wait(2);
                tweenAnim(gigaAnims.laugh, 0.9, 0.001);
                task.wait(2);
                v2154:Disconnect();
                return;
            elseif v979 == "SteelEvent_Anim" then
                if v980.animation == "Thinking" then
                    gigaAnims.Thinking:Play(0, 0.001);
                    coroutine.wrap(tweenAnim)(gigaAnims.Thinking, 0.6, 1);
                    task.wait(2);
                    coroutine.wrap(tweenAnim)(gigaAnims.Thinking, 1.2, 0.001);
                    task.wait(1.2);
                    gigaAnims.Thinking:Stop();
                    return;
                elseif v980.animation == "laugh" then
                    gigaAnims.laugh:Play(0, nil, 0.75);
                    task.wait(1.5);
                    tweenAnim(gigaAnims.laugh, 0.6, 0.001);
                    return;
                elseif v980.animation == "Tantrum" then
                    gigaAnims.Tantrum:Play(0.2);
                    task.wait(2);
                    tweenAnim(gigaAnims.Tantrum, 0.75, 0.001);
                    return;
                end;
            elseif v979 == "SteelEvent_Roulette" then
                if not gigaSteel then

                end;
                task.spawn(function() --[[ Line: 10563 ]]
                    gigaAnims.Thinking:Play(0, 0.001);
                    coroutine.wrap(tweenAnim)(gigaAnims.Thinking, 0.4, 1);
                end);
                local v2167 = util.getEvent(v980.roll);
                local v2168 = Color3.fromRGB(75, 75, 75);
                local v2169 = Color3.fromRGB(255, 225, 0);
                srGui = partystuff.SteelRoulette:Clone();
                local l_click_1 = srGui.click;
                local l_M_8 = srGui.PlayerTurn.M;
                local l_Frame_18 = l_M_8.Frame;
                local v2173 = {
                    l_Frame_18.A, 
                    l_Frame_18.B, 
                    l_Frame_18.C, 
                    l_Frame_18.D, 
                    l_Frame_18.E, 
                    l_Frame_18.F
                };
                local v2174 = ceil(v980.roll2 * #v2173);
                realModule = v2173[v2174];
                local l_Size_14 = realModule.Size;
                for _, v2177 in next, v2173 do
                    v2177.Size = UDim2.fromScale(0.9, 0);
                end;
                realModule.label.Text = v2167.Description;
                local v2178 = util.getSort(v2167);
                local v2179 = table.clone(v2173);
                table.remove(v2179, v2174);
                for v2180 = 1, #v2179 - 1 do
                    local v2181 = random(1, #v2179);
                    local v2182 = v2179[v2181];
                    local v2183 = v2179[v2180];
                    v2179[v2180] = v2182;
                    v2179[v2181] = v2183;
                end;
                for v2184, v2185 in next, v2179 do
                    v2185.label.Text = v2178[v2184].Description;
                end;
                srGui.Parent = player.PlayerGui;
                for _, v2187 in next, v2173 do
                    ts:Create(v2187, TweenInfo.new(0.25), {
                        Size = l_Size_14
                    }):Play();
                    rStep:Wait();
                end;
                task.wait(0.3);
                local v2188 = tick();
                local v2189 = nil;
                local v2190 = v2174 - (18 + v980.roll3);
                local v2191 = 1;
                for v2192 = v2190, v2174 do
                    v2191 = v2191 * 1.2;
                    local v2193 = v2173[(v2192 - 1) % 6 + 1];
                    if v2193 and v2193.Parent then
                        if v2189 then
                            v2189.BackgroundColor3 = v2168;
                            v2189.label.UIStroke.Enabled = false;
                        end;
                        v2193.BackgroundColor3 = v2169;
                        v2193.label.UIStroke.Enabled = true;
                        v2189 = v2193;
                        local v2194 = l_click_1:Clone();
                        v2194.Pitch = 0.95 + random() * 0.1;
                        v2194.Parent = srGui;
                        v2194:Play();
                        task.wait(v2191 / 120);
                    end;
                end;
                print(tick() - v2188);
                task.wait(0.4);
                task.spawn(function() --[[ Line: 10633 ]]
                    coroutine.wrap(tweenAnim)(gigaAnims.Thinking, 0.4, 0.001);
                    task.wait(0.5);
                    gigaAnims.Thinking:Stop();
                end);
                srGui.select:Play();
                ts:Create(l_M_8, TweenInfo.new(0.333), {
                    Position = UDim2.fromScale(0.5, 0.667)
                }):Play();
                for _, v2196 in next, v2173 do
                    if v2196 ~= realModule then
                        ts:Create(v2196, TweenInfo.new(0.25), {
                            Size = UDim2.fromScale(0, 0)
                        }):Play();
                    end;
                end;
                return;
            elseif v979 == "SteelEvent_Function" then
                if srGui and realModule then
                    ts:Create(realModule, TweenInfo.new(0.25), {
                        Size = UDim2.fromScale(0, 0)
                    }):Play();
                    debris:AddItem(srGui, 0.25);
                    srGui = nil;
                    realModule = nil;
                end;
                local l_Superhero_1 = partystuff.animations.R15.Superhero;
                local _ = gigaSteel.animations:GetChildren();
                local l_Animator_4 = gigaSteel.Humanoid.Animator;
                local v2200 = l_Animator_4:LoadAnimation(l_Superhero_1);
                local v2201, _ = util.getEvent(v980.roll);
                if v2201.Singular then
                    l_Animator_4:LoadAnimation(partystuff.animations.R15.Point):Play(0.25, 0.3333333333333333, 1.2);
                    task.wait(0.6);
                    pcall(function() --[[ Line: 10666 ]]
                        -- upvalues: v2201 (copy), v980 (copy)
                        v2201.ClientFunction({
                            plr = v980.plr, 
                            cSpace = v980.space, 
                            result = v980.result, 
                            playing = playing, 
                            dolls = dolls, 
                            dollAnims = dollAnims, 
                            gigaSteel = gigaSteel, 
                            tGui = tGui, 
                            currentTokens = v980.currentTokens, 
                            UpdateFormation = UpdateFormation, 
                            DisplayCoinAdd = DisplayCoinAdd, 
                            DropTokens = DropTokens, 
                            AddTokens = AddTokens, 
                            UpdateLeaderboard = UpdateLeaderboard
                        });
                    end);
                end;
                local _ = v2200.KeyframeReached:Connect(function(v2203) --[[ Line: 10686 ]]
                    if v2203 == "trigger" then
                        return;
                    elseif v2203 == "end" then
                        return;
                    else
                        if v2203 == "start" then
                            gigaSteel:Destroy();
                        end;
                        return;
                    end;
                end);
                v2200.TimePosition = v2200.Length - 0.001;
                v2200:Play(0.3, nil, -3.6);
                task.wait(0.75);
                local v2205 = dolls[dicer];
                local v2206 = v2205 and v2205.Humanoid;
                local v2207 = v2206 and v2206.RigType == Enum.HumanoidRigType.R15;
                if v2205 then
                    local l_status_3, l_result_3 = pcall(function() --[[ Line: 10740 ]]
                        -- upvalues: v2207 (copy), v2205 (copy)
                        if v2207 then
                            ss_blank:Stop(0.2);
                            local v2208 = v3n(1, 1, 1);
                            local v2209 = v3n(1.5, 0.05, 1.5);
                            local v2210 = 0;
                            local v2211 = 0;
                            while v2210 < 1 do
                                v2210 = min(1, v2210 + v2211 / 0.2);
                                local v2212 = v2209:Lerp(v2208, v2210);
                                scaleR15(v2205, v2212);
                                v2205.HumanoidRootPart.CFrame = cfn(ss_pos, ss_pos + ss_lookAt) + v3n(0, v2205.yOffset.Value * v2212.Y, 0);
                                v2211 = rStep:Wait();
                            end;
                        else
                            ss_blank:Stop(0.2);
                            local v2213 = v3n(1, 1, 1);
                            local v2214 = v3n(1.5, 0.05, 1.5);
                            local v2215 = 0;
                            local v2216 = 0;
                            while v2215 < 1 do
                                v2215 = min(1, v2215 + v2216 / 0.2);
                                local v2217 = v2214:Lerp(v2213, v2215);
                                scaleR6(v2205, v2217);
                                v2205.HumanoidRootPart.CFrame = cfn(ss_pos, ss_pos + ss_lookAt) + v3n(0, 3 * v2217.Y, 0);
                                v2216 = rStep:Wait();
                            end;
                        end;
                        v2205.HumanoidRootPart.Anchored = false;
                    end);
                    print(l_status_3, l_result_3);
                end;
                task.wait(0.5);
                gigaSteel:Destroy();
                gigaAnims = nil;
                if not v2201.Singular then
                    pcall(function() --[[ Line: 10780 ]]
                        -- upvalues: v2201 (copy), v980 (copy)
                        v2201.ClientFunction({
                            plr = v980.plr, 
                            cSpace = v980.cSpace, 
                            result = v980.result, 
                            playing = playing, 
                            dolls = dolls, 
                            currentTokens = v980.currentTokens, 
                            UpdateFormation = UpdateFormation, 
                            DisplayCoinAdd = DisplayCoinAdd, 
                            DropTokens = DropTokens, 
                            AddTokens = AddTokens, 
                            UpdateLeaderboard = UpdateLeaderboard
                        });
                    end);
                end;
                config.camerascriptable.Value = false;
                return;
            elseif v979 == "HideClusters" then
                for v2220, _ in next, toks do
                    v2220.TFX.Flare.Enabled = false;
                    for _, v2223 in next, v2220:GetChildren() do
                        if v2223:IsA("BasePart") then
                            v2223.AFX.tbd.Enabled = false;
                            v2223.Transparency = 1;
                        end;
                    end;
                end;
            end;
        end);
        partystuff.Bridge.Event:Connect(function(v2224, v2225) --[[ Line: 10812 ]]
            if v2224 == "Tokens" then
                local v2226 = math.max(v2225.amount, -v2225.plrAmount);
                coroutine.wrap(DisplayCoinAdd)(v2226);
                DropTokens(v2226, v2225.plr, v2225.position);
            end;
        end);
        thingAdded = function(v2227, v2228) --[[ Line: 10820 ]] --[[ Name: thingAdded ]]
            if v2227.Name == "Dice" then
                dice = v2227;
                dicer = v2228;
                if v2228 == player then
                    local l_Buttons_1 = v2227:WaitForChild("Buttons");
                    local _ = l_Buttons_1:WaitForChild("rollButton");
                    local l_itemButton_0 = l_Buttons_1:WaitForChild("itemButton");
                    if player.partystuff.pots.Coins.Value or player.partystuff.pots.DoubleRoll.Value or player.partystuff.pots.Thief.Value then
                        l_itemButton_0.ImageColor3 = Color3.new(0.4, 1, 0.4);
                        l_itemButton_0:WaitForChild("button").ImageColor3 = Color3.new(0, 0.9, 0);
                        l_itemButton_0.button:WaitForChild("Label").TextColor3 = Color3.new(1, 1, 1);
                        l_itemButton_0:WaitForChild("Frame").Visible = true;
                        local l_Number_0 = l_itemButton_0:WaitForChild("Number");
                        local v2233 = 0;
                        v2233 = player.partystuff.pots.Coins.Value and v2233 + 1 or v2233;
                        v2233 = player.partystuff.pots.DoubleRoll.Value and v2233 + 1 or v2233;
                        local v2234 = player.partystuff.pots.Thief.Value and v2233 + 1 or v2233;
                        l_Number_0:WaitForChild("Label").Text = v2234;
                        l_Number_0.Visible = true;
                    end;
                    local _ = l_Buttons_1:WaitForChild("mapButton");
                    local l_Size_15 = l_Buttons_1.Size;
                    l_Buttons_1.Size = UDim2.new(0.2, 0, 0.2, 0);
                    ts:Create(l_Buttons_1, TweenInfo.new(0.2), {
                        Size = l_Size_15
                    }):Play();
                    l_Buttons_1.Visible = true;
                    local v2237 = nil;
                    v2237 = uis.InputBegan:Connect(function(v2238) --[[ Line: 10847 ]]
                        -- upvalues: v2237 (ref)
                        if v2238.KeyCode == Enum.KeyCode.W then
                            coms:FireServer("TurnAction_Rolling");
                            v2237:Disconnect();
                        end;
                    end);
                    return;
                else
                    local l_Frame_19 = v2227:WaitForChild("Frame");
                    local _ = l_Frame_19:WaitForChild("itemButton"):WaitForChild("button"):WaitForChild("Label");
                    local l_Size_16 = l_Frame_19.Size;
                    l_Frame_19.Size = UDim2.new(0.2, 0, 0.2, 0);
                    ts:Create(l_Frame_19, TweenInfo.new(0.2), {
                        Size = l_Size_16
                    }):Play();
                    l_Frame_19.Visible = true;
                    return;
                end;
            else
                if v2227.Name == "StartDice" then
                    die[v2228] = v2227;
                    local l_Roll_3 = v2227:WaitForChild("Roll");
                    local l_Size_17 = l_Roll_3.Size;
                    l_Roll_3.Size = UDim2.new(0.2, 0, 0.2, 0);
                    ts:Create(l_Roll_3, TweenInfo.new(0.2), {
                        Size = l_Size_17
                    }):Play();
                    l_Roll_3.Visible = true;
                    if v2228 == player then
                        l_Roll_3.Guide.Visible = true;
                        local v2244 = nil;
                        do
                            local l_v2244_0 = v2244;
                            l_v2244_0 = uis.InputBegan:Connect(function(v2246) --[[ Line: 10874 ]]
                                -- upvalues: l_v2244_0 (ref)
                                if v2246.KeyCode == Enum.KeyCode.W then
                                    coms:FireServer("Start_Rolled");
                                    l_v2244_0:Disconnect();
                                end;
                            end);
                        end;
                    end;
                    local l_Label_5 = l_Roll_3.Frame.Core.Label;
                    rolled = false;
                    local v2248 = 0;
                    while die[v2228] do
                        l_Label_5.Text = (v2248 - 1) % 10 + 1;
                        task.wait(0.05);
                        v2248 = v2248 + 1;
                    end;
                end;
                return;
            end;
        end;
        oneInround = function() --[[ Line: 10893 ]] --[[ Name: oneInround ]]
            for _, v2250 in next, inrounds do
                if v2250 then
                    return true;
                end;
            end;
        end;
        for _, v2252 in next, players:GetChildren() do
            local l_inround_0 = v2252:WaitForChild("inround");
            l_inround_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 10903 ]]
                -- upvalues: v2252 (copy), l_inround_0 (copy)
                inrounds[v2252.Name] = l_inround_0.Value or nil;
                if not l_inround_0.Value then

                end;
                if not oneInround() then
                    player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = false;
                end;
            end);
            inrounds[v2252.Name] = l_inround_0.Value or nil;
            v2252.AncestryChanged:Connect(function(_, _) --[[ Line: 10915 ]]
                -- upvalues: v2252 (copy)
                if not v2252.Parent then
                    inrounds[v2252.Name] = nil;
                end;
            end);
        end;
        for _, v2257 in next, workspace:GetChildren() do
            if game.Players:FindFirstChild(v2257.Name) then
                v2257.ChildAdded:Connect(function(_) --[[ Line: 10939 ]]

                end);
            end;
        end;
        workspace.ChildAdded:Connect(function(v2259) --[[ Line: 10944 ]]
            if game.Players:FindFirstChild(v2259.Name) then
                v2259.ChildAdded:Connect(function(_) --[[ Line: 10947 ]]

                end);
            end;
        end);
        players.PlayerAdded:Connect(function(v2261) --[[ Line: 10952 ]]
            local l_inround_1 = v2261:WaitForChild("inround");
            l_inround_1:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 10954 ]]
                -- upvalues: v2261 (copy), l_inround_1 (copy)
                inrounds[v2261.Name] = l_inround_1.Value or nil;
                if not l_inround_1.Value then

                end;
                if not oneInround() then
                    player.PlayerGui.SpectateGui.hideables.spectateframe.Visible = false;
                end;
            end);
            inrounds[v2261.Name] = l_inround_1.Value or nil;
            v2261.AncestryChanged:Connect(function(_, _) --[[ Line: 10966 ]]
                -- upvalues: v2261 (copy)
                if not v2261.Parent then
                    inrounds[v2261.Name] = nil;
                end;
            end);
        end);
        lObj = nil;
        cObj = {};
        oTi = TweenInfo.new(0.5);
        obstruction = function(v2265) --[[ Line: 10976 ]] --[[ Name: obstruction ]]
            if v2265 == lObj then
                return;
            else
                for v2266, v2267 in next, cObj do
                    ts:Create(v2266, oTi, {
                        Transparency = v2267
                    }):Play();
                end;
                if v2265 then
                    local l_v2265_Children_0 = v2265:GetChildren();
                    for _, v2270 in next, l_v2265_Children_0 do
                        cObj[v2270] = v2270.Transparency;
                        ts:Create(v2270, oTi, {
                            Transparency = 0.95 + 0.05 * v2270.Transparency
                        }):Play();
                    end;
                end;
                lObj = v2265;
                return;
            end;
        end;
        players.PlayerRemoving:Connect(function(_) --[[ Line: 10993 ]]
            if stopMessages then
                return;
            else
                return;
            end;
        end);
        coroutine.wrap(function() --[[ Line: 11007 ]]
            local l_Value_36 = config:WaitForChild("owner").Value;
            config.owner:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 11009 ]]
                -- upvalues: l_Value_36 (ref)
                if not config:FindFirstChild("isQuickPlay") or config.isQuickPlay.Value then
                    return;
                elseif stopMessages then
                    return;
                elseif not l_Value_36 then
                    l_Value_36 = config.owner.Value;
                    return;
                else
                    tcs.TextChannels.RBXSystem:DisplaySystemMessage("<font color='#" .. Color3.new(1, 0.5, 0.5):ToHex() .. "'><i>The host (" .. l_Value_36.Name .. ") left! " .. config.owner.Value.Name .. " is the new host.</i></font>", "SystemMessage");
                    startergui:SetCore("ChatMakeSystemMessage", {
                        Text = "The host (" .. l_Value_36.Name .. ") left! " .. config.owner.Value.Name .. " is the new host.", 
                        TextColor3 = Color3.new(1, 0.5, 0.5)
                    });
                    return;
                end;
            end);
        end)();
        IsGemSpace = function(v2273) --[[ Line: 11024 ]] --[[ Name: IsGemSpace ]]
            for _, v2275 in next, partymap.Crystals:GetChildren() do
                if v2275.ref.Value == v2273 then
                    return true;
                end;
            end;
        end;
        spacelookingat = player:WaitForChild("partystuff"):WaitForChild("spacelookingat");
        lSLA = spacelookingat.Value;
        updateCamProperties = function() --[[ Line: 11034 ]] --[[ Name: updateCamProperties ]]
            checkOnCrystal();
            if IsGemSpace(spacelookingat.Value) and config.turnstate.Value ~= "" then
                if config.turnstate.Value == "moving" then
                    cAO = spacelookingat.Value and spacelookingat.Value:FindFirstChild("AngleOffset") and spacelookingat.Value.AngleOffset.Value or 0;
                    cAYO = spacelookingat.Value and spacelookingat.Value:FindFirstChild("AngleYOffset") and spacelookingat.Value.AngleYOffset.Value or 0;
                    cDOTarget = -7.5;
                    return;
                end;
            else
                cAO = spacelookingat.Value and spacelookingat.Value:FindFirstChild("AngleOffset") and spacelookingat.Value.AngleOffset.Value or 0;
                cAYO = spacelookingat.Value and spacelookingat.Value:FindFirstChild("AngleYOffset") and spacelookingat.Value.AngleYOffset.Value or 0;
                print("spacelookingat update, turnstate:", config.turnstate.Value);
                if config.turnstate.Value == "begin" or config.turnstate.Value == "rolling" then
                    cau.CFrame = cfa(0, rad(cAYO), 0) * cau_cf * cfa(rad(cAO), 0, 0);
                end;
                cDOTarget = 0;
            end;
        end;
        spacelookingat:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 11058 ]]
            local l_obstruction_0 = spacelookingat.Value:FindFirstChild("obstruction");
            if l_obstruction_0 then
                coroutine.wrap(obstruction)(l_obstruction_0.Value);
            else
                coroutine.wrap(obstruction)();
            end;
            updateCamProperties();
        end);
        config.turnstate:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 11067 ]]
            updateCamProperties();
            if config.turnstate.Value == "" then
                EndTurn();
                return;
            else
                if config.turnstate.Value == "action" and dice and dice.Parent then
                    dice:Destroy();
                end;
                return;
            end;
        end);
        player:WaitForChild("lastinputtype"):GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 11076 ]]
            if not uis.GamepadEnabled then
                return;
            elseif player.lastinputtype.Value == "pc" then
                for _, v2278 in next, pcGuides do
                    v2278.Visible = true;
                end;
                for _, v2280 in next, gpGuides do
                    v2280.Visible = false;
                end;
                uis.MouseIconEnabled = true;
                guiService.SelectedObject = nil;
                gamepadService:DisableGamepadCursor();
                return;
            else
                for _, v2282 in next, pcGuides do
                    v2282.Visible = false;
                end;
                for _, v2284 in next, gpGuides do
                    v2284.Visible = true;
                end;
                if not inround.Value and config.turnstate.Value ~= "ceremony" then
                    uis.MouseIconEnabled = false;
                    if gamepadCursorEnabled then
                        gamepadService:EnableGamepadCursor(lastSelectedGui);
                        return;
                    elseif lastSelectedGui then
                        guiService.SelectedObject = lastSelectedGui;
                    end;
                end;
                return;
            end;
        end);
        task.spawn(function() --[[ Line: 11106 ]]
            contentProvider:PreloadAsync({
                partystuff.assets, 
                partystuff.crystals, 
                partystuff.dice
            });
        end);
        coroutine.wrap(function() --[[ Line: 11111 ]]
            local l_HubMap_1 = workspace:WaitForChild("HubMap");
            local l_billboardRwd_1 = l_HubMap_1:WaitForChild("billboardRwd");
            local l_body_0 = l_billboardRwd_1:WaitForChild("body");
            local v2288 = {};
            for _, v2290 in next, l_body_0:GetChildren() do
                if v2290:IsA("BasePart") and v2290 ~= l_body_0.PrimaryPart then
                    v2288[v2290] = l_body_0.PrimaryPart.CFrame:ToObjectSpace(v2290.CFrame);
                end;
            end;
            local l_body_1 = l_HubMap_1:WaitForChild("billboardRnd"):WaitForChild("body");
            local v2292 = {};
            for _, v2294 in next, l_body_1:GetChildren() do
                if v2294:IsA("BasePart") and v2294 ~= l_body_1.PrimaryPart then
                    v2292[v2294] = l_body_1.PrimaryPart.CFrame:ToObjectSpace(v2294.CFrame);
                end;
            end;
            local l_outSine_2 = easing.outSine;
            spinBoard = function(v2296, v2297) --[[ Line: 11131 ]] --[[ Name: spinBoard ]]
                -- upvalues: l_billboardRwd_1 (copy), v2288 (copy), v2292 (copy), l_outSine_2 (copy)
                local v2298 = nil;
                local v2299 = v2296 == l_billboardRwd_1 and v2288 or v2292;
                local l_CFrame_23 = v2296.PrimaryPart.CFrame;
                v2296.PrimaryPart.spin:Play();
                local v2301 = 0;
                local v2302 = 0;
                while v2301 < 1 do
                    v2301 = min(1, v2301 + v2302 / 0.9);
                    local v2303 = l_outSine_2(v2301, 0, 1, 1);
                    v2296.PrimaryPart.CFrame = l_CFrame_23 * cfa(rad(360 * v2303 * 2), 0, 0);
                    for v2304, v2305 in next, v2299 do
                        v2304.CFrame = v2296.PrimaryPart.CFrame * v2305;
                    end;
                    if v2301 > 0.667 and not v2298 then
                        if v2296 == l_billboardRwd_1 then
                            v2296.PrimaryPart.sgui.flare.img.Image = "rbxassetid://" .. v2297;
                        else
                            v2296.PrimaryPart.sgui.label.Text = v2297;
                        end;
                        v2298 = true;
                    end;
                    v2302 = step:Wait();
                end;
            end;
            hubDollFolder = Instance.new("Folder");
            hubDollFolder.Name = "Players";
            hubDollFolder.Parent = l_HubMap_1;
            hubDollAnims = {};
            hubDolls = {};
            local l_HubDetails_0 = partystuff:FindFirstChild("HubDetails");
            if l_HubDetails_0 then
                l_HubDetails_0.Parent = l_HubMap_1;
            end;
            characterModels = partystuff:WaitForChild("CharacterModels");
            local function v2322(v2307) --[[ Line: 11167 ]] --[[ Name: newCharacter ]]
                v2307:WaitForChild("Humanoid");
                v2307:WaitForChild("HumanoidRootPart");
                local l_players_FirstChild_2 = players:FindFirstChild(v2307.Name);
                if not l_players_FirstChild_2 then
                    warn("Could not create hub doll for", v2307 .. ".", "Player not found");
                end;
                local v2309 = workspace.Spots:WaitForChild("p" .. l_players_FirstChild_2.Name);
                local l_SpotFX_2 = v2309:WaitForChild("SpotFX");
                local v2311 = v2307:Clone();
                local l_ObjectValue_4 = Instance.new("ObjectValue");
                l_ObjectValue_4.Name = "hubDoll";
                l_ObjectValue_4.Value = v2311;
                l_ObjectValue_4.Parent = l_players_FirstChild_2.partystuff;
                v2311.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
                v2311.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false);
                local l_NumberValue_1 = Instance.new("NumberValue");
                l_NumberValue_1.Name = "yOffset";
                l_NumberValue_1.Parent = v2311;
                l_NumberValue_1.Value = v2311.Humanoid.RigType == Enum.HumanoidRigType.R15 and v2311.Humanoid.HipHeight + v2311.Humanoid.BodyHeightScale.Value or 3;
                v2311.PrimaryPart.CFrame = v2309.CFrame + v3n(0, v2309.Size.Y / 2 + l_NumberValue_1.Value + 7, 0);
                v2311.Parent = hubDollFolder;
                l_SpotFX_2:WaitForChild("Beam").Enabled = true;
                l_SpotFX_2:WaitForChild("Spotlight"):WaitForChild("SpotLight").Brightness = 1;
                l_SpotFX_2:WaitForChild("lightSwitch").PlaybackSpeed = 1 + (random() - 0.5) * 0.1;
                l_SpotFX_2.lightSwitch:Play();
                hubDollAnims[l_players_FirstChild_2] = {};
                local l_Animator_5 = v2311.Humanoid:FindFirstChild("Animator");
                if not l_Animator_5 then
                    l_Animator_5 = Instance.new("Animator");
                    l_Animator_5.Parent = v2311.Humanoid;
                end;
                local l_next_1 = next;
                local l_animations_2 = partystuff.animations;
                local v2317 = v2311.Humanoid.RigType == Enum.HumanoidRigType.R15 and "R15" or "R6";
                for _, v2319 in l_next_1, l_animations_2[v2317]:GetChildren() do
                    hubDollAnims[l_players_FirstChild_2][v2319.Name] = l_Animator_5:LoadAnimation(v2319);
                end;
                NoCollisions(v2311);
                v2311.PrimaryPart.Anchored = false;
                task.delay(1, function() --[[ Line: 11204 ]]
                    -- upvalues: v2311 (copy), v2309 (copy), l_NumberValue_1 (copy)
                    v2311.PrimaryPart.Anchored = true;
                    v2311.PrimaryPart.CFrame = v2309.CFrame + v3n(0, v2309.Size.Y / 2 + l_NumberValue_1.Value, 0);
                end);
                coroutine.wrap(function() --[[ Line: 11208 ]]
                    -- upvalues: l_players_FirstChild_2 (copy), v2311 (copy)
                    local l_Character_0 = l_players_FirstChild_2.Character;
                    if not l_Character_0 then
                        repeat
                            task.wait(0.016666666666666666);
                            l_Character_0 = l_players_FirstChild_2.Character;
                        until l_Character_0;
                    end;
                    local _ = l_Character_0:WaitForChild("Animate");
                    require(script["Animation" .. (v2311.Humanoid.RigType == Enum.HumanoidRigType.R6 and "R6" or "")])(v2311, l_players_FirstChild_2.Character.Animate);
                end)();
                hubDolls[l_players_FirstChild_2] = v2311;
            end;
            characterModels.ChildAdded:Connect(function(v2323) --[[ Line: 11221 ]]
                -- upvalues: v2322 (copy)
                print("added", v2323);
                v2322(v2323);
            end);
            for _, v2325 in next, characterModels:GetChildren() do
                print("check", v2325);
                coroutine.wrap(v2322)(v2325);
            end;
        end)();
        partymap = workspace:FindFirstChild("PartyMap");
        if not partymap then
            warn("DEBUG: PartyMap not yet in workspace");
            partymap = workspace:WaitForChild("PartyMap", 300);
            if not partymap then
                warn("DEBUG: PartyMap still not in workspace");
                return;
            end;
        end;
        startSpace = partymap:WaitForChild("Spaces"):WaitForChild("startSect"):WaitForChild("1");
        oShop = partymap:WaitForChild("ShowShopSpace").Value;
        cau = partymap:WaitForChild("campart");
        yOffsets = {};
        partymap:WaitForChild("Crystals").ChildAdded:Connect(function(v2326) --[[ Line: 11246 ]]
            v2326:WaitForChild("ref");
            v2326:WaitForChild("Object");
            v2326.Object:WaitForChild("Crystal");
            v2326.Object:WaitForChild("CrystalNeon");
            v2326:WaitForChild("Overlay");
            v2326:WaitForChild("Part");
            local l_Value_37 = v2326.ref.Value;
            yOffsets[l_Value_37] = cfn();
            afs[l_Value_37] = afs[l_Value_37] or 0;
            local v2328 = v2326.PrimaryPart.CFrame:ToObjectSpace(v2326.Object.PrimaryPart.CFrame);
            local v2329 = v2326.Object.PrimaryPart:FindFirstChild("TrueCentre") and v2326.Object.PrimaryPart.TrueCentre.CFrame:Inverse() or cfn();
            local v2330 = cfa(0, 0, 0);
            local v2331 = 0;
            local v2332 = cfn();
            local _ = 0.025;
            local v2334 = 1;
            while v2326.Parent and yOffsets[l_Value_37] do
                v2332 = v2332:lerp(yOffsets[l_Value_37], 0.025);
                v2331 = v2331 + v2334 * 0.01;
                local v2335 = clamp(v2331 % 2, 0, 2);
                local v2336 = v2335 > 1 and 1 - (v2335 - 1) or v2335;
                v2335 = inOutSine(v2336, 0, 1, 1);
                v2330 = v2330 * cfa(0, v2334 * 0.015, 0);
                v2336 = (v2326.PrimaryPart.CFrame * lOffset * v2330):Lerp(v2326.PrimaryPart.CFrame * v2332 * v2328 * cfn(0, v2335 * 1.5, 0) * v2330 * v2329, afs[l_Value_37]);
                v2326.Object:SetPrimaryPartCFrame(v2336);
                v2334 = step:Wait() / 0.025;
            end;
        end);
        cau_cf = cau.CFrame;
        task.delay(10, function() --[[ Line: 11281 ]]
            for _, v2338 in next, partystuff:WaitForChild("EventLocal"):GetChildren() do
                for _, v2340 in next, v2338:GetChildren() do
                    local v2341 = v2340:Clone();
                    local l_Load_0 = v2341:FindFirstChild("Load");
                    v2341.Parent = partymap.Events[v2338.Name];
                    if l_Load_0 then
                        require(l_Load_0)();
                    end;
                end;
            end;
        end);
        startingGui = partystuff.startGui:Clone();
        startingGui.Parent = player:WaitForChild("PlayerGui");
        if not player.Character or not player.Character.Parent then
            repeat
                task.wait(0.1);
            until player.Character and player.Character.Parent;
        end;
        coms:FireServer("ready");
        loadingScreen = game:GetService("TeleportService"):GetArrivingTeleportGui();
        if loadingScreen then
            loadingScreen:Destroy();
        end;
    end;
end;