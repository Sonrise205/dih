Tool = script.Parent;
Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
Functions = require(script:WaitForChild("Functions"));
GenerateLightning = require(script:WaitForChild("Lightning"));
Sounds = script:WaitForChild("Sounds");
Ragdoll = require(script:WaitForChild("Ragdoll"));
Burn = script:WaitForChild("Burn");
CameraShake = script:WaitForChild("CameraShake");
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
GraspLightning = function(v0) --[[ Line: 37 ]] --[[ Name: GraspLightning ]]
    local l_Player_0 = v0.Player;
    local l_Character_0 = l_Player_0.Character;
    local _ = function(v3, v4) --[[ Line: 41 ]] --[[ Name: GetNearbyObjects ]]
        -- upvalues: l_Player_0 (copy)
        local v5 = v4 or {};
        table.insert(v5, l_Player_0 and l_Player_0.Character or nil);
        for _, v7 in pairs(Players:GetChildren()) do
            if v7:IsA("Player") and v7 ~= l_Player_0 and v7.Character and v7.Character.Parent and Functions.IsTeamMate(l_Player_0, v7) then
                table.insert(v5, v7.Character);
            end;
        end;
        return Functions.GetParts(v3, 250, v5);
    end;
    Hurt = function(v9, v10) --[[ Line: 52 ]] --[[ Name: Hurt ]]
        -- upvalues: l_Player_0 (copy)
        local l_Parent_0 = v9.Parent;
        local l_Players_PlayerFromCharacter_0 = Players:GetPlayerFromCharacter(l_Parent_0);
        if l_Players_PlayerFromCharacter_0 == l_Player_0 or Functions.IsTeamMate(l_Player_0, l_Players_PlayerFromCharacter_0) then
            return;
        else
            Functions.UntagHumanoid(v9);
            Functions.TagHumanoid(v9, l_Player_0);
            v9:TakeDamage(v10);
            return;
        end;
    end;
    local function v15(v13) --[[ Line: 63 ]] --[[ Name: Blast ]]
        -- upvalues: l_Character_0 (copy)
        if not v13.Parent or v13.Parent == l_Character_0 or v13.Parent.Parent == l_Character_0 or v13.Parent:IsA("Accoutrement") or v13.Parent:IsA("Tool") then
            return;
        elseif v13.Parent:FindFirstChild("Humanoid") or v13.Parent:FindFirstChild("LightningStruck") then
            return;
        elseif v13.Anchored or v13:GetMass() > 80 then
            return;
        else
            local _ = #v13:GetConnectedParts();
            if v13.Material == Enum.Material.Grass then
                v13.Material = Enum.Material.Plastic;
            elseif v13.Material ~= Enum.Material.Wood then
                if v13.Material == Enum.Material.Slate then
                    v13.Material = Enum.Material.Cobblestone;
                elseif v13.Material == Enum.Material.Metal or v13.Material == Enum.Material.DiamondPlate then
                    v13.Material = Enum.Material.CorrodedMetal;
                end;
            end;
            v13.BrickColor = BrickColor.new("Really black");
            v13:BreakJoints();
            return;
        end;
    end;
    local function v28(v16) --[[ Line: 86 ]] --[[ Name: Damage ]]
        -- upvalues: l_Player_0 (copy), v15 (copy)
        local l_Object_0 = v16.Object;
        local l_Spot_0 = v16.Spot;
        local l_Parent_1 = l_Object_0.Parent;
        if l_Parent_1 then
            local l_Players_PlayerFromCharacter_1 = Players:GetPlayerFromCharacter(l_Parent_1);
            if not l_Players_PlayerFromCharacter_1 or l_Players_PlayerFromCharacter_1 and l_Players_PlayerFromCharacter_1 ~= l_Player_0 and not Functions.IsTeamMate(l_Player_0, l_Players_PlayerFromCharacter_1) then
                local l_Humanoid_0 = l_Parent_1:FindFirstChild("Humanoid");
                local v22 = l_Parent_1:FindFirstChild("Torso") or l_Parent_1:FindFirstChild("UpperTorso");
                if l_Humanoid_0 and l_Humanoid_0.Health > 0 and v22 then
                    Hurt(l_Humanoid_0, 200);
                    if l_Humanoid_0.Health <= 0 then
                        Create("StringValue")({
                            Name = "LightningStruck", 
                            Parent = l_Parent_1
                        });
                        Ragdoll(l_Parent_1);
                    end;
                end;
            end;
        else
            v15(l_Object_0);
        end;
        local v23 = Create("Explosion")({
            Name = "Explosion", 
            BlastPressure = 0, 
            BlastRadius = 3, 
            ExplosionType = Enum.ExplosionType.NoCraters, 
            Position = l_Spot_0
        });
        v23.Hit:connect(function(v24) --[[ Line: 116 ]]
            -- upvalues: l_Player_0 (ref), v15 (ref)
            local l_Parent_2 = v24.Parent;
            if not l_Parent_2 then
                return;
            else
                local l_Humanoid_1 = l_Parent_2:FindFirstChild("Humanoid");
                local l_Players_PlayerFromCharacter_2 = Players:GetPlayerFromCharacter(l_Parent_2);
                if l_Players_PlayerFromCharacter_2 and (l_Players_PlayerFromCharacter_2 == l_Player_0 or Functions.IsTeamMate(l_Player_0, l_Players_PlayerFromCharacter_2)) then
                    return;
                elseif l_Humanoid_1 then
                    Create("StringValue")({
                        Name = "LightningStruck", 
                        Parent = l_Parent_2
                    });
                    Ragdoll(l_Parent_2);
                    return;
                else
                    if not l_Humanoid_1 then
                        v15(v24);
                    end;
                    return;
                end;
            end;
        end);
        v23.Parent = workspace["Gear Battle"].map.ignore;
    end;
    local function v56(v29, v30) --[[ Line: 139 ]] --[[ Name: ThrowBack ]]
        -- upvalues: l_Player_0 (copy), l_Character_0 (copy)
        local l_l_Player_0_0 = l_Player_0;
        local v32 = {
            l_Character_0
        };
        local v33 = {};
        local v34 = {};
        local v35 = {};
        local v36 = v29 - Vector3.new(v30, v30, v30);
        local v37 = v29 + Vector3.new(v30, v30, v30);
        for _, v39 in pairs(Players:GetChildren()) do
            if v39:IsA("Player") and v39 ~= l_l_Player_0_0 then
                local l_Character_1 = v39.Character;
                if l_Character_1 and l_Character_1.Parent then
                    table.insert(v32, v39);
                    if not Functions.IsTeamMate(v39, l_l_Player_0_0) then
                        local l_Humanoid_2 = l_Character_1:FindFirstChild("Humanoid");
                        local v42 = l_Character_1:FindFirstChild("Torso") or l_Character_1:FindFirstChild("UpperTorso");
                        if l_Humanoid_2 and l_Humanoid_2.Health > 0 and (v29 - v42.Position).Magnitude <= v30 then
                            table.insert(v34, l_Humanoid_2);
                        end;
                    end;
                end;
            end;
        end;
        local v43 = Functions.GetParts(Region3.new(v36, v37), 500, v32);
        for _, v45 in pairs(v43) do
            if v45 and v45.Parent and not Functions.CheckTableForInstance(v33, v45) then
                local l_Parent_3 = v45.Parent;
                if l_Parent_3:IsA("Accoutrement") or l_Parent_3:IsA("Tool") then
                    l_Parent_3 = l_Parent_3.Parent;
                end;
                local l_Humanoid_3 = l_Parent_3:FindFirstChild("Humanoid");
                local l_Players_PlayerFromCharacter_3 = Players:GetPlayerFromCharacter(l_Parent_3);
                if not Functions.CheckTableForInstance(v34, l_Humanoid_3) and not Functions.CheckTableForInstance(v35, l_Parent_3) then
                    if l_Humanoid_3 and l_Humanoid_3.Health > 0 and not Functions.CheckTableForInstance(v34, l_Humanoid_3) then
                        table.insert(v34, l_Humanoid_3);
                        if l_Players_PlayerFromCharacter_3 and not Functions.CheckTableForInstance(v35, l_Players_PlayerFromCharacter_3) then
                            table.insert(v35, l_Players_PlayerFromCharacter_3);
                        end;
                    elseif (v29 - v45.Position).Magnitude <= v30 then
                        table.insert(v33, v45);
                    end;
                end;
            end;
        end;
        for _, v50 in pairs(v34) do
            local l_Parent_4 = v50.Parent;
            local l_Players_PlayerFromCharacter_4 = Players:GetPlayerFromCharacter(l_Parent_4);
            if l_Players_PlayerFromCharacter_4 and l_Players_PlayerFromCharacter_4 ~= l_Player_0 then
                local l_PlayerGui_0 = l_Players_PlayerFromCharacter_4:FindFirstChild("PlayerGui");
                if l_PlayerGui_0 and not l_PlayerGui_0:FindFirstChild(CameraShake.Name) then
                    local v54 = CameraShake:Clone();
                    v54.Disabled = false;
                    Debris:AddItem(v54, 3);
                    v54.Parent = l_PlayerGui_0;
                end;
            end;
            local v55 = l_Parent_4:FindFirstChild("Torso") or l_Parent_4:FindFirstChild("UpperTorso");
            if v55 and (v29 - v55.Position).Magnitude <= 25 then
                v50.Sit = true;
                v55.Velocity = CFrame.new(v29, v55.Position).lookVector * 75;
                Hurt(v50, 20);
            end;
        end;
    end;
    return {
        Strike = function(v57) --[[ Line: 210 ]] --[[ Name: Strike ]]
            -- upvalues: v28 (copy), v56 (copy)
            if v57.Key and v57.Key == "LightningHorn" then
                v57 = {
                    StartUpDelay = 0, 
                    Origin = nil, 
                    Target = v57.Target, 
                    PerStrike = {
                        Min = 1, 
                        Max = 2
                    }, 
                    Count = math.random(2, 3), 
                    Delay = {
                        Min = 0.25, 
                        Max = 1.25
                    }
                };
            end;
            local l_Origin_0 = v57.Origin;
            local l_Target_0 = v57.Target;
            if not l_Origin_0 then
                l_Origin_0 = l_Target_0 + Vector3.new(0, 500, 0, 0);
            end;
            if v57.StartUpDelay then
                wait(v57.StartUpDelay);
            end;
            for _ = 1, v57.Count or 1 do
                local v61 = 1;
                local v62 = v57.PerStrike and math.random(v57.PerStrike.Min, v57.PerStrike.Max) or 1;
                for _ = v61, v62 do
                    local v64 = GenerateLightning({
                        Start = l_Origin_0, 
                        End = l_Target_0, 
                        BFactor = 0.5, 
                        Jaggedness = 0.4, 
                        Thickness = 1, 
                        Iterations = 5, 
                        Duration = 3, 
                        Ignore = {}
                    });
                    local v65 = Sounds.Cast:Clone();
                    v65.Parent = v64.Parts[math.ceil(#v64.Parts / 2)];
                    v65:Play();
                    local _ = {};
                    for _, v68 in pairs(v64.Hit) do
                        local l_Spot_1 = v68.Spot;
                        local v70 = BasePart:Clone();
                        v70.Name = "Effect";
                        v70.Transparency = 1;
                        v70.CanCollide = false;
                        local v71 = Sounds.Strike:Clone();
                        v71.Parent = v70;
                        Debris:AddItem(v70, 3);
                        v70.CFrame = CFrame.new(l_Spot_1);
                        v70.Parent = workspace["Gear Battle"].map.ignore;
                        v71:Play();
                        local l_Object_1 = v68.Object;
                        v28({
                            Object = l_Object_1, 
                            Spot = l_Spot_1
                        });
                        v56(l_Spot_1, 15);
                    end;
                end;
                if v57.Delay then
                    v62 = math.random(v57.Delay.Min * 1000, v57.Delay.Max * 1000) * 0.001;
                    wait(v62);
                end;
            end;
        end
    };
end;
return {
    GetData = function(v73) --[[ Line: 278 ]]
        local l_Player_1 = v73.Player;
        if not l_Player_1 then
            return;
        else
            local _ = l_Player_1.Character;
            return GraspLightning({
                Player = l_Player_1
            });
        end;
    end
};