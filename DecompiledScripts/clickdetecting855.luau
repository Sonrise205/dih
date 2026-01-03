wait();
math.randomseed(tick());
script.Name = "IlllIli" .. math.random(1, 500) .. "iIIIIiiIi";
local l_StarterGui_0 = game:GetService("StarterGui");
local l_LocalPlayer_0 = game.Players.LocalPlayer;
local l_Name_0 = l_LocalPlayer_0.Name;
local l_inround_0 = l_LocalPlayer_0:WaitForChild("inround");
local l_Music_0 = workspace:WaitForChild("Music");
local l_nextms_0 = workspace:WaitForChild("nextms");
local l_cammname_0 = workspace:WaitForChild("WorkspaceVals"):WaitForChild("cammname");
local l_isbonus_0 = workspace:WaitForChild("WorkspaceVals"):WaitForChild("isbonus");
local l_sendtows_0 = game.ReplicatedStorage:WaitForChild("sendtows");
local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local v11 = {
    BrickColor.new("Dirt brown"), 
    BrickColor.new("Pine cone"), 
    BrickColor.new("Reddish brown"), 
    BrickColor.new("Dark taupe"), 
    BrickColor.new("Burnt Sienna"), 
    BrickColor.new("Brown")
};
local v12 = {
    BrickColor.new("Flint"), 
    BrickColor.new("Smoky grey"), 
    BrickColor.new("Brown"), 
    BrickColor.new("Black metallic"), 
    BrickColor.new("Dark green"), 
    BrickColor.new("Lapis")
};
inventory = require(game.ReplicatedStorage.Inventory);
minigamecategories = require(game.ReplicatedStorage:WaitForChild("MinigameCategories"));
minigamelist = {};
for _, v14 in next, minigamecategories.MinigamesList do
    for _, v16 in next, v14 do
        minigamelist[#minigamelist + 1] = v16;
    end;
end;
local _ = function(v17) --[[ Line: 27 ]] --[[ Name: weld ]]
    local v18 = {};
    local v19 = nil;
    local function v20(v21) --[[ Line: 29 ]] --[[ Name: scan ]]
        -- upvalues: v19 (ref), v18 (copy), v20 (copy)
        for _, v23 in pairs(v21:GetChildren()) do
            if v23:IsA("BasePart") then
                if v19 then
                    local l_Weld_0 = Instance.new("Weld");
                    l_Weld_0.Name = ("%s_Weld"):format(v23.Name);
                    l_Weld_0.Part0 = v19;
                    l_Weld_0.Part1 = v23;
                    l_Weld_0.C0 = v19.CFrame:inverse();
                    l_Weld_0.C1 = v23.CFrame:inverse();
                    l_Weld_0.Parent = v19;
                end;
                v19 = v23;
                table.insert(v18, v23);
            end;
            v20(v23);
        end;
    end;
    v20(v17);
end;
local function _(v26, v27, v28) --[[ Line: 49 ]] --[[ Name: lerp ]]
    return v26 + (v27 - v26) * v28;
end;
l_sendtows_0.ChildAdded:connect(function(v30) --[[ Line: 53 ]]
    -- upvalues: l_cammname_0 (copy), l_LocalPlayer_0 (copy), v12 (copy), l_TweenService_0 (copy), v11 (copy), l_isbonus_0 (copy), l_Name_0 (copy)
    wait();
    if v30.Name == "lavarain" then
        v30.Parent = workspace[l_cammname_0.Value];
        local v31 = false;
        do
            local l_v31_0 = v31;
            v30.lava.Touched:connect(function(v33) --[[ Line: 58 ]]
                -- upvalues: l_LocalPlayer_0 (ref), l_v31_0 (ref)
                if v33.Parent then
                    local l_Humanoid_0 = v33.Parent:FindFirstChild("Humanoid");
                    if l_Humanoid_0 and l_Humanoid_0.Parent == l_LocalPlayer_0.Character and not l_Humanoid_0.Parent:FindFirstChild("ForceField") then
                        if workspace.WorkspaceVals.isbonus.Value then
                            l_Humanoid_0.Health = 0;
                            return;
                        elseif l_v31_0 == false then
                            l_v31_0 = true;
                            if workspace:FindFirstChild("Lava Forecast") then
                                if l_Humanoid_0.Health > 50 then
                                    workspace.REs.extraStuff:FireServer("takedamage50", true);
                                    return;
                                else
                                    l_Humanoid_0.Health = 0;
                                    return;
                                end;
                            elseif l_Humanoid_0.Health > 50 then
                                workspace.REs.extraStuff:FireServer("takedamage50");
                                return;
                            else
                                l_Humanoid_0.Health = 0;
                            end;
                        end;
                    end;
                end;
            end);
            wait(1.35);
            v30:Destroy();
        end;
    elseif v30.Name == "ccontainer" or v30.Name == "ccontainerB" then
        wait();
        if v30.Name == "ccontainer" then
            v30.middle.Color = Color3.new(math.random(1, 255) / 255, math.random(1, 255) / 255, math.random(1, 255) / 255);
        else
            v30.middle.BrickColor = v12[math.random(1, #v12)];
        end;
        local l_workspace_FirstChild_0 = workspace:FindFirstChild("Conveyor Conundrum");
        if not l_workspace_FirstChild_0 then
            return;
        else
            v30.Parent = l_workspace_FirstChild_0.obsts;
            local v36 = false;
            do
                local l_v36_0 = v36;
                spawn(function() --[[ Line: 96 ]]
                    -- upvalues: v30 (ref), l_workspace_FirstChild_0 (copy), l_v36_0 (ref), l_TweenService_0 (ref)
                    while v30.Parent and l_workspace_FirstChild_0.Parent and l_v36_0 == false do
                        for _, v39 in pairs(v30:GetChildren()) do
                            l_TweenService_0:Create(v39, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                                CFrame = v39.CFrame + Vector3.new(0.03333333333333333 * l_workspace_FirstChild_0.convel.Value * 60, 0, 0)
                            }):Play();
                        end;
                        wait(0.1);
                    end;
                end);
                while wait() and v30.Parent and l_workspace_FirstChild_0.Parent do
                    if v30.PrimaryPart.Position.X > 73.5 and l_v36_0 == false then
                        l_v36_0 = true;
                        for _, v41 in pairs(v30:GetChildren()) do
                            l_TweenService_0:Create(v41, TweenInfo.new(0, Enum.EasingStyle.Linear), {
                                CFrame = v41.CFrame
                            }):Play();
                        end;
                        local l_v30_0 = v30;
                        local v43 = {};
                        local v44 = nil;
                        do
                            local l_v44_0 = v44;
                            local function v46(v47) --[[ Line: 29 ]] --[[ Name: scan ]]
                                -- upvalues: l_v44_0 (ref), v43 (copy), v46 (copy)
                                for _, v49 in pairs(v47:GetChildren()) do
                                    if v49:IsA("BasePart") then
                                        if l_v44_0 then
                                            local l_Weld_1 = Instance.new("Weld");
                                            l_Weld_1.Name = ("%s_Weld"):format(v49.Name);
                                            l_Weld_1.Part0 = l_v44_0;
                                            l_Weld_1.Part1 = v49;
                                            l_Weld_1.C0 = l_v44_0.CFrame:inverse();
                                            l_Weld_1.C1 = v49.CFrame:inverse();
                                            l_Weld_1.Parent = l_v44_0;
                                        end;
                                        l_v44_0 = v49;
                                        table.insert(v43, v49);
                                    end;
                                    v46(v49);
                                end;
                            end;
                            v46(l_v30_0);
                        end;
                        for _, v52 in pairs(v30:GetChildren()) do
                            v52.Anchored = false;
                        end;
                    end;
                end;
            end;
        end;
    elseif v30.Name == "ccrate" or v30.Name == "ccrateB" then
        wait();
        if v30.Name == "ccrate" then
            v30.middle.BrickColor = v11[math.random(1, #v11)];
        else
            v30.middle.BrickColor = v12[math.random(1, #v12)];
        end;
        local l_workspace_FirstChild_1 = workspace:FindFirstChild("Conveyor Conundrum");
        if not l_workspace_FirstChild_1 then
            return;
        else
            v30.Parent = l_workspace_FirstChild_1.obsts;
            local v54 = false;
            do
                local l_v54_0 = v54;
                spawn(function() --[[ Line: 127 ]]
                    -- upvalues: v30 (ref), l_workspace_FirstChild_1 (copy), l_v54_0 (ref), l_TweenService_0 (ref)
                    while v30.Parent and l_workspace_FirstChild_1.Parent and l_v54_0 == false do
                        for _, v57 in pairs(v30:GetChildren()) do
                            l_TweenService_0:Create(v57, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                                CFrame = v57.CFrame + Vector3.new(0.03333333333333333 * l_workspace_FirstChild_1.convel.Value * 60, 0, 0)
                            }):Play();
                        end;
                        wait(0.1);
                    end;
                end);
                while wait() and v30.Parent and l_workspace_FirstChild_1.Parent do
                    if v30.PrimaryPart.Position.X > 73.5 and l_v54_0 == false then
                        l_v54_0 = true;
                        for _, v59 in pairs(v30:GetChildren()) do
                            l_TweenService_0:Create(v59, TweenInfo.new(0, Enum.EasingStyle.Linear), {
                                CFrame = v59.CFrame
                            }):Play();
                        end;
                        local l_v30_1 = v30;
                        local v61 = {};
                        local v62 = nil;
                        do
                            local l_v62_0 = v62;
                            local function v64(v65) --[[ Line: 29 ]] --[[ Name: scan ]]
                                -- upvalues: l_v62_0 (ref), v61 (copy), v64 (copy)
                                for _, v67 in pairs(v65:GetChildren()) do
                                    if v67:IsA("BasePart") then
                                        if l_v62_0 then
                                            local l_Weld_2 = Instance.new("Weld");
                                            l_Weld_2.Name = ("%s_Weld"):format(v67.Name);
                                            l_Weld_2.Part0 = l_v62_0;
                                            l_Weld_2.Part1 = v67;
                                            l_Weld_2.C0 = l_v62_0.CFrame:inverse();
                                            l_Weld_2.C1 = v67.CFrame:inverse();
                                            l_Weld_2.Parent = l_v62_0;
                                        end;
                                        l_v62_0 = v67;
                                        table.insert(v61, v67);
                                    end;
                                    v64(v67);
                                end;
                            end;
                            v64(l_v30_1);
                        end;
                        for _, v70 in pairs(v30:GetChildren()) do
                            v70.Anchored = false;
                        end;
                    end;
                end;
            end;
        end;
    elseif string.sub(v30.Name, 1, 6) == "laserb" and string.sub(v30.Name, 7) ~= l_LocalPlayer_0.Name then
        v30.Parent = workspace[l_cammname_0.Value];
        v30.Touched:connect(function(v71) --[[ Line: 149 ]]
            -- upvalues: v30 (ref)
            if v71 and v71.Parent and v71.Parent.Parent and not v71.Parent:IsA("Accoutrement") and not v71.Parent:IsA("Tool") and not v71:IsDescendantOf(workspace["Laser Tag"].starting) and v71.Parent.Name ~= "pet" and v71.Parent.Name ~= "pet2" and v71.Parent.Name ~= "capem" and v71.Parent.Name ~= string.sub(v30.Name, 7) and v71.Parent.Parent.Name ~= string.sub(v30.Name, 7) then
                v30:Destroy();
            end;
        end);
        wait(5);
        if v30 and v30.Parent then
            v30:Destroy();
        end;
    elseif v30.Name == "bbbullet" then
        v30 = v30:clone();
        v30.Parent = workspace["Bullet Bound"];
        l_TweenService_0:Create(v30, TweenInfo.new(10, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            CFrame = v30.CFrame * CFrame.new(0, -59.6, 0)
        }):Play();
        wait(10);
        local l_Explosion_0 = Instance.new("Explosion");
        l_Explosion_0.BlastPressure = 0;
        l_Explosion_0.BlastRadius = 0;
        l_Explosion_0.Position = v30.Position;
        l_Explosion_0.Parent = workspace;
        v30:Destroy();
    elseif v30.Name == "bullete" then
        if not v30.Value or not v30.Value.Parent then
            return;
        else
            l_TweenService_0:Create(v30.Value, TweenInfo.new(v30.bspeed1.Value, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                CFrame = v30.Value.CFrame * CFrame.new(0, -294, 0)
            }):Play();
            l_TweenService_0:Create(v30.Value, TweenInfo.new(v30.bspeed2.Value, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                Transparency = 0
            }):Play();
            wait(v30.bspeed1.Value - v30.bspeed2.Value);
            if not v30.Value or not v30.Value.Parent then
                return;
            else
                l_TweenService_0:Create(v30.Value, TweenInfo.new(v30.bspeed2.Value, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                wait(v30.bspeed2.Value);
                if not v30.Value or not v30.Value.Parent then
                    return;
                else
                    v30.Value:Destroy();
                end;
            end;
        end;
    elseif v30.Name == "ldoor" then
        if l_isbonus_0.Value then
            for _, v74 in pairs(v30.Value:GetChildren()) do
                if v74:IsA("BasePart") then
                    l_TweenService_0:Create(v74, TweenInfo.new(4.293, Enum.EasingStyle.Linear), {
                        CFrame = v74.CFrame * CFrame.new(80.5, 0, 0)
                    }):Play();
                end;
            end;
        else
            for _, v76 in pairs(v30.Value:GetChildren()) do
                if v76:IsA("BasePart") then
                    l_TweenService_0:Create(v76, TweenInfo.new(5.367, Enum.EasingStyle.Linear), {
                        CFrame = v76.CFrame * CFrame.new(80.5, 0, 0)
                    }):Play();
                end;
            end;
        end;
    elseif v30.Name == "ldoor2" then
        if l_isbonus_0.Value then
            for _, v78 in pairs(v30.Value:GetChildren()) do
                if v78:IsA("BasePart") then
                    l_TweenService_0:Create(v78, TweenInfo.new(4.96, Enum.EasingStyle.Linear), {
                        CFrame = v78.CFrame * CFrame.new(93, 0, 0)
                    }):Play();
                end;
            end;
        else
            for _, v80 in pairs(v30.Value:GetChildren()) do
                if v80:IsA("BasePart") then
                    l_TweenService_0:Create(v80, TweenInfo.new(6.2, Enum.EasingStyle.Linear), {
                        CFrame = v80.CFrame * CFrame.new(93, 0, 0)
                    }):Play();
                end;
            end;
        end;
    elseif v30.Name == "ldoor4" then
        if l_isbonus_0.Value then
            for _, v82 in pairs(v30.Value:GetChildren()) do
                if v82:IsA("BasePart") then
                    l_TweenService_0:Create(v82, TweenInfo.new(6.4, Enum.EasingStyle.Linear), {
                        CFrame = v82.CFrame * CFrame.new(120, 0, 0)
                    }):Play();
                end;
            end;
        else
            for _, v84 in pairs(v30.Value:GetChildren()) do
                if v84:IsA("BasePart") then
                    l_TweenService_0:Create(v84, TweenInfo.new(8, Enum.EasingStyle.Linear), {
                        CFrame = v84.CFrame * CFrame.new(120, 0, 0)
                    }):Play();
                end;
            end;
        end;
    elseif v30.Name == "ldoordron" then
        if l_isbonus_0.Value then
            for _, v86 in pairs(v30.Value:GetDescendants()) do
                if v86:IsA("BasePart") then
                    l_TweenService_0:Create(v86, TweenInfo.new(6.4, Enum.EasingStyle.Linear), {
                        CFrame = v86.CFrame + Vector3.new(120, 0, 0, 0)
                    }):Play();
                end;
            end;
        else
            for _, v88 in pairs(v30.Value:GetDescendants()) do
                if v88:IsA("BasePart") then
                    l_TweenService_0:Create(v88, TweenInfo.new(8, Enum.EasingStyle.Linear), {
                        CFrame = v88.CFrame + Vector3.new(120, 0, 0, 0)
                    }):Play();
                end;
            end;
        end;
    elseif v30.Name == "bcar" then
        pcall(function() --[[ Line: 236 ]]
            -- upvalues: l_isbonus_0 (ref), l_TweenService_0 (ref), v30 (ref)
            if l_isbonus_0.Value then
                l_TweenService_0:Create(v30.Value, TweenInfo.new(3.71136, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    CFrame = v30.Value.CFrame * CFrame.new(0, 0, -139.2)
                }):Play();
                return;
            else
                l_TweenService_0:Create(v30.Value, TweenInfo.new(4.6392, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    CFrame = v30.Value.CFrame * CFrame.new(0, 0, -139.2)
                }):Play();
                return;
            end;
        end);
    elseif v30.Name == "trainpost" then
        if l_isbonus_0.Value then
            for _, v90 in pairs(v30.Value:GetDescendants()) do
                if v90:IsA("BasePart") then
                    l_TweenService_0:Create(v90, TweenInfo.new(5.17, Enum.EasingStyle.Linear), {
                        CFrame = v90.CFrame + Vector3.new(-504, 0, 0, 0)
                    }):Play();
                end;
            end;
        else
            for _, v92 in pairs(v30.Value:GetDescendants()) do
                if v92:IsA("BasePart") then
                    l_TweenService_0:Create(v92, TweenInfo.new(5.6, Enum.EasingStyle.Linear), {
                        CFrame = v92.CFrame + Vector3.new(-504, 0, 0, 0)
                    }):Play();
                end;
            end;
        end;
    elseif v30.Name == "spikos" then
        v30 = v30:clone();
        wait();
        v30.Parent = workspace["Aztec Adventure"];
        local l_Children_0 = v30.spikes:GetChildren();
        wait(math.random(1, 50) / 10);
        local v94 = true;
        do
            local l_v94_0 = v94;
            for _, v97 in pairs(l_Children_0) do
                v97.Touched:connect(function(v98) --[[ Line: 265 ]]
                    -- upvalues: l_Name_0 (ref), l_v94_0 (ref)
                    local l_Humanoid_1 = v98.Parent:FindFirstChild("Humanoid");
                    if l_Humanoid_1 and l_Humanoid_1.Parent.Name == l_Name_0 and l_v94_0 then
                        l_Humanoid_1.Health = 0;
                    end;
                end);
            end;
            if l_isbonus_0.Value then
                while v30.Parent do
                    wait(1.2 + math.random(1, 10) / 15);
                    for _, v101 in pairs(l_Children_0) do
                        l_TweenService_0:Create(v101, TweenInfo.new(0.933, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = v101.CFrame + Vector3.new(0, -9.239999771118164, 0, 0)
                        }):Play();
                    end;
                    wait(0.8);
                    for _, _ in pairs(l_Children_0) do
                        l_v94_0 = false;
                    end;
                    wait(0.133);
                    wait(1.2 + math.random(1, 10) / 15);
                    for _, v105 in pairs(l_Children_0) do
                        l_TweenService_0:Create(v105, TweenInfo.new(0.467, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = v105.CFrame + Vector3.new(0, 9.239999771118164, 0, 0)
                        }):Play();
                    end;
                    wait(0.067);
                    l_v94_0 = true;
                    wait(0.4);
                end;
            else
                while v30.Parent do
                    wait(1.8 + math.random(1, 10) / 10);
                    for _, v107 in pairs(l_Children_0) do
                        l_TweenService_0:Create(v107, TweenInfo.new(0.933, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = v107.CFrame + Vector3.new(0, -9.239999771118164, 0, 0)
                        }):Play();
                    end;
                    wait(0.8);
                    for _, _ in pairs(l_Children_0) do
                        l_v94_0 = false;
                    end;
                    wait(0.133);
                    wait(1.8 + math.random(1, 10) / 10);
                    for _, v111 in pairs(l_Children_0) do
                        l_TweenService_0:Create(v111, TweenInfo.new(0.467, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = v111.CFrame + Vector3.new(0, 9.239999771118164, 0, 0)
                        }):Play();
                    end;
                    wait(0.067);
                    l_v94_0 = true;
                    wait(0.4);
                end;
            end;
        end;
    elseif v30.Name == "savspears" then
        v30 = v30:clone();
        wait();
        v30.Parent = workspace["Aztec Adventure"];
        local v112 = {};
        for _, v114 in pairs(v30:GetChildren()) do
            if v114:IsA("BasePart") then
                v112[#v112 + 1] = v114;
            end;
        end;
        wait(math.random(1, 50) / 10);
        local v115 = true;
        do
            local l_v115_0 = v115;
            for _, v118 in pairs(v112) do
                v118.Touched:connect(function(v119) --[[ Line: 324 ]]
                    -- upvalues: l_Name_0 (ref), l_v115_0 (ref)
                    local l_Humanoid_2 = v119.Parent:FindFirstChild("Humanoid");
                    if l_Humanoid_2 and l_Humanoid_2.Parent.Name == l_Name_0 and l_v115_0 then
                        l_Humanoid_2.Health = 0;
                    end;
                end);
            end;
            if l_isbonus_0.Value then
                while v30.Parent do
                    wait(1.2 + math.random(1, 10) / 15);
                    l_v115_0 = true;
                    for _, v122 in pairs(v112) do
                        l_TweenService_0:Create(v122, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = v122.CFrame + Vector3.new(0, -8, 0, 0)
                        }):Play();
                    end;
                    wait(0.6);
                    for _, v124 in pairs(v112) do
                        l_TweenService_0:Create(v124, TweenInfo.new(0.467, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = v124.CFrame + Vector3.new(0, -10, 0, 0)
                        }):Play();
                    end;
                    wait(0.467);
                    wait(1.2 + math.random(1, 10) / 15);
                    for _, v126 in pairs(v112) do
                        l_TweenService_0:Create(v126, TweenInfo.new(0.933, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = v126.CFrame + Vector3.new(0, 18, 0, 0)
                        }):Play();
                    end;
                    wait(0.1);
                    l_v115_0 = false;
                    wait(0.833);
                end;
            else
                while v30.Parent do
                    wait(1.8 + math.random(1, 10) / 10);
                    l_v115_0 = true;
                    for _, v128 in pairs(v112) do
                        l_TweenService_0:Create(v128, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = v128.CFrame + Vector3.new(0, -8, 0, 0)
                        }):Play();
                    end;
                    wait(1);
                    for _, v130 in pairs(v112) do
                        l_TweenService_0:Create(v130, TweenInfo.new(0.467, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = v130.CFrame + Vector3.new(0, -10, 0, 0)
                        }):Play();
                    end;
                    wait(0.467);
                    wait(1.8 + math.random(1, 10) / 10);
                    for _, v132 in pairs(v112) do
                        l_TweenService_0:Create(v132, TweenInfo.new(0.933, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = v132.CFrame + Vector3.new(0, 18, 0, 0)
                        }):Play();
                    end;
                    wait(0.1);
                    l_v115_0 = false;
                    wait(0.833);
                end;
            end;
        end;
    elseif v30.Name == "vblackhole" then
        v30 = v30:clone();
        wait();
        v30.Parent = workspace:FindFirstChild("Black Hole Scramble");
        while v30.Parent do
            l_TweenService_0:Create(v30, TweenInfo.new(5, Enum.EasingStyle.Linear), {
                CFrame = v30.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
            }):Play();
            wait(5);
        end;
    elseif v30.Name == "cloudobjval" then
        local l_Value_0 = v30.Value;
        l_TweenService_0:Create(l_Value_0, TweenInfo.new(1, Enum.EasingStyle.Linear), {
            Transparency = 0
        }):Play();
        while l_Value_0.Parent and l_Value_0.Position.X >= -36 and workspace:FindFirstChild("Cloud Control") do
            l_TweenService_0:Create(l_Value_0, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                CFrame = l_Value_0.CFrame + Vector3.new(-(workspace["Cloud Control"].gameSpeed.Value / 50 * 60), 0, 0)
            }):Play();
            wait(1);
        end;
        if l_Value_0.Parent then
            l_TweenService_0:Create(l_Value_0, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
                Transparency = 1
            }):Play();
        end;
    end;
end);
local l_MinigameClientScripts_0 = game.ReplicatedStorage.MinigameClientScripts;
local v135 = {};
for _, v137 in next, l_MinigameClientScripts_0:GetChildren() do
    if v137.Name ~= "_Template" then
        v135[v137.Name] = require(v137);
    end;
end;
l_MinigameClientScripts_0:Destroy();
local function v145(v138, v139) --[[ Line: 402 ]] --[[ Name: HandleMinigame ]]
    -- upvalues: l_nextms_0 (copy), l_Music_0 (copy), v135 (copy)
    wait();
    if v139 then
        wait(5);
    end;
    if v138:IsA("Model") then
        if v138.Name == "Expedition Sprint" then
            if v138:WaitForChild("mapn").Value == "High Peak" then
                l_nextms_0.SoundId = "rbxassetid://1015658485";
                wait();
                game:GetService("ContentProvider"):PreloadAsync({
                    l_nextms_0
                });
            elseif v138.mapn.Value == "Springtime Valley" then
                l_nextms_0.SoundId = "rbxassetid://6576467340";
                wait();
                game:GetService("ContentProvider"):PreloadAsync({
                    l_nextms_0
                });
            end;
        elseif v138.Name == "Trial Traversing" then
            if v138:WaitForChild("mapn").Value == "Lavascape" then
                l_nextms_0.SoundId = "rbxassetid://467920645";
                wait();
                game:GetService("ContentProvider"):PreloadAsync({
                    l_nextms_0
                });
            elseif v138.mapn.Value == "Extraction" then
                l_nextms_0.SoundId = "rbxassetid://1028110895";
                wait();
                game:GetService("ContentProvider"):PreloadAsync({
                    l_nextms_0
                });
            elseif v138.mapn.Value == "Simulation" then
                l_nextms_0.SoundId = "rbxassetid://1195002614";
                wait();
                game:GetService("ContentProvider"):PreloadAsync({
                    l_nextms_0
                });
            elseif v138.mapn.Value == "Electrodrome" then
                l_nextms_0.SoundId = "rbxassetid://1362954825";
                wait();
                game:GetService("ContentProvider"):PreloadAsync({
                    l_nextms_0
                });
            end;
        elseif v138.Name == "Flintlock Fight" then
            if v138:WaitForChild("mapn").Value == "Western" then
                l_nextms_0.SoundId = "rbxassetid://1272587009";
                wait();
                game:GetService("ContentProvider"):PreloadAsync({
                    l_nextms_0
                });
            end;
        else
            local l_l_Music_0_FirstChild_0 = l_Music_0:FindFirstChild(v138.Name);
            if l_l_Music_0_FirstChild_0 then
                for _, v142 in pairs(l_l_Music_0_FirstChild_0:GetChildren()) do
                    l_nextms_0.SoundId = "rbxassetid://" .. v142.Value;
                    wait();
                    game:GetService("ContentProvider"):PreloadAsync({
                        l_nextms_0
                    });
                end;
            end;
        end;
        if v138.Name == "The Crusher" then
            l_nextms_0.SoundId = "rbxassetid://467917071";
            wait();
            game:GetService("ContentProvider"):PreloadAsync({
                l_nextms_0
            });
            l_nextms_0.SoundId = "rbxassetid://467948263";
            wait();
            game:GetService("ContentProvider"):PreloadAsync({
                l_nextms_0
            });
            l_nextms_0.SoundId = "rbxassetid://8996463280";
            wait();
            game:GetService("ContentProvider"):PreloadAsync({
                l_nextms_0
            });
        end;
        if v138:FindFirstChild("maplighting") then
            for _, v144 in pairs(v138.maplighting:GetChildren()) do
                if v144:IsA("Sky") then
                    game:GetService("ContentProvider"):PreloadAsync({
                        v144
                    });
                end;
            end;
        end;
    end;
    if v135[v138.Name] then
        v135[v138.Name](v138);
        return;
    else
        if script:FindFirstChild(v138.Name) then
            v135[v138.Name] = require(script[v138.Name]);
            v135[v138.Name](v138);
        end;
        return;
    end;
end;
workspace.ChildAdded:connect(function(v146) --[[ Line: 479 ]]
    -- upvalues: v145 (copy)
    if v146:IsA("BasePart") then
        return;
    elseif v146:IsA("Folder") and v146.Name ~= "EpicPass" and v146.Name ~= "Stuff" and v146.Name ~= "Cache" and v146.Name ~= "Lobby" and v146.Name ~= "PartyMap" and v146.Name ~= "Local" and v146.Name ~= "drago" and v146.Name ~= "Ragdolls" then
        wait();
        v146:Destroy();
        return;
    else
        v145(v146, true);
        return;
    end;
end);
wait();
local v147 = {
    "Above Water", 
    "Accurate Archery", 
    "Aztec Adventure", 
    "Backforth Dash", 
    "Backstreet Brawl", 
    "Balcony Bolt", 
    "Bounce Out", 
    "Brickbattle", 
    "Bullet Bound", 
    "Cake Delivery", 
    "Cannon Cooldown", 
    "Clear Side", 
    "Cloud Control", 
    "Crystal Clear", 
    "Deforestation Dash", 
    "Destroy the Statue", 
    "Downhill Roll", 
    "Expedition Sprint", 
    "Flee the Facility", 
    "Haunted Hallways", 
    "Hedge Way Out", 
    "King of the Hill", 
    "Kooky Karts", 
    "Lane Jumping", 
    "Laser Tag", 
    "Manic Mining", 
    "Marble Madness", 
    "Minefield March", 
    "Mower Mania", 
    "Only One Path", 
    "Outbreak", 
    "Protect the Statue", 
    "Race to the Top", 
    "Rolling Race", 
    "Round Race", 
    "Teamwork Trial", 
    "Tile Takeover", 
    "Traffic Stop", 
    "Trampoline Acrobat", 
    "Trial Traversing", 
    "Turntable Scurry", 
    "Whack-a-Block"
};
pcall(function() --[[ Line: 539 ]]
    -- upvalues: l_inround_0 (copy), v147 (copy), v145 (copy)
    local v148 = nil;
    for _, v150 in pairs(workspace:GetChildren()) do
        if v150:IsA("Model") and table.find(minigamelist, v150.Name) then
            v148 = v150;
        end;
    end;
    if v148 and (workspace:WaitForChild("WorkspaceVals"):WaitForChild("roundon").Value == false or l_inround_0.Value or table.find(v147, v148.Name)) and workspace.WorkspaceVals.roundended.Value == false then
        v145(v148, false);
        coroutine.wrap(v145)(v148, false);
    end;
end);
l_inround_0:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 552 ]]
    -- upvalues: l_inround_0 (copy), l_LocalPlayer_0 (copy), l_Name_0 (copy)
    if l_inround_0.Value then
        local v151 = string.split(l_LocalPlayer_0.hidebackpack.Value, ",");
        v151[1] = "0";
        l_LocalPlayer_0.hidebackpack.Value = table.concat(v151, ",");
        if workspace:FindFirstChild("Aztec Adventure") then
            local l_junglesound_0 = workspace["Aztec Adventure"].junglesound;
            l_junglesound_0.Volume = 0.375;
            workspace["Aztec Adventure"].map.nojungle.Touched:connect(function(v153) --[[ Line: 561 ]]
                -- upvalues: l_LocalPlayer_0 (ref), l_junglesound_0 (copy)
                local l_Humanoid_3 = v153.Parent:FindFirstChild("Humanoid");
                if l_Humanoid_3 and l_Humanoid_3.Parent == l_LocalPlayer_0.Character then
                    for v155 = 1, 20 do
                        if l_junglesound_0.Parent then
                            l_junglesound_0.Volume = 0.375 * ((20 - v155) / 20);
                            wait();
                        else
                            break;
                        end;
                    end;
                end;
            end);
            return;
        elseif workspace:FindFirstChild("Black Hole Scramble") then
            if workspace.WorkspaceVals.isbonus.Value then
                workspace.Gravity = 185;
                return;
            else
                workspace.Gravity = 165;
                return;
            end;
        elseif workspace:FindFirstChild("Bombs Away") and workspace.WorkspaceVals.controller.Value == l_Name_0 then
            return;
        end;
    else
        if not workspace.WorkspaceVals.isparty.Value then
            local v156 = string.split(l_LocalPlayer_0.hidebackpack.Value, ",");
            v156[1] = "0";
            l_LocalPlayer_0.hidebackpack.Value = table.concat(v156, ",");
        else
            coroutine.wrap(function() --[[ Line: 592 ]]
                -- upvalues: l_LocalPlayer_0 (ref)
                for _ = 1, 120 do
                    local v158 = string.split(l_LocalPlayer_0.hidebackpack.Value, ",");
                    v158[1] = "1";
                    l_LocalPlayer_0.hidebackpack.Value = table.concat(v158, ",");
                    if l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
                        l_LocalPlayer_0.Character.Humanoid:UnequipTools();
                    end;
                    wait();
                end;
            end)();
        end;
        workspace.Gravity = 196.1;
        if l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") and l_LocalPlayer_0.Character.Humanoid.Health > 0 then
            l_LocalPlayer_0.Character.Humanoid.Health = l_LocalPlayer_0.Character.Humanoid.MaxHealth;
        end;
    end;
end);
if not workspace.WorkspaceVals.isparty.Value then
    local v159 = string.split(l_LocalPlayer_0.hidebackpack.Value, ",");
    v159[1] = "0";
    l_LocalPlayer_0.hidebackpack.Value = table.concat(v159, ",");
end;
l_LocalPlayer_0.CharacterAdded:connect(function(_) --[[ Line: 618 ]]
    if workspace:FindFirstChild("Aztec Adventure") then
        workspace["Aztec Adventure"].junglesound.Volume = 0;
    end;
end);
local v161 = false;
local function v200() --[[ Line: 626 ]] --[[ Name: OpenSecretRoom ]]
    -- upvalues: v161 (ref), l_LocalPlayer_0 (copy), l_TweenService_0 (copy), l_StarterGui_0 (copy)
    v161 = true;
    local v162 = nil;
    if l_LocalPlayer_0.badges["Secret Finder"].Value and (os.date("*t", os.time()).hour == 24 or os.date("*t", os.time()).hour <= 3) then
        v162 = game.ReplicatedStorage.ruinedlobby:clone();
        v162:WaitForChild("key"):WaitForChild("ClickDetector").MouseClick:connect(function() --[[ Line: 631 ]]
            -- upvalues: v162 (ref)
            v162.exitdoor.unlocked.Value = true;
            v162.key.Transparency = 1;
            v162.key.ClickDetector.MaxActivationDistance = 0;
            local l_Sound_0 = Instance.new("Sound");
            l_Sound_0.SoundId = "rbxassetid://7107394534";
            l_Sound_0.Volume = 8;
            l_Sound_0.Parent = v162.exitdoor.keyhole;
            l_Sound_0:Play();
        end);
        v162:WaitForChild("exitdoor"):WaitForChild("keyhole"):WaitForChild("ClickDetector").MouseClick:connect(function() --[[ Line: 641 ]]
            -- upvalues: v162 (ref), l_TweenService_0 (ref)
            if v162.exitdoor.unlocked.Value then
                v162.exitdoor.keyhole.ClickDetector.MaxActivationDistance = 0;
                v162.exitdoor.key.Transparency = 0;
                local l_Sound_1 = Instance.new("Sound");
                l_Sound_1.SoundId = "rbxassetid://6091973938";
                l_Sound_1.Volume = 1.2;
                l_Sound_1.Parent = v162.exitdoor.keyhole;
                l_Sound_1:Play();
                wait(0.3);
                local v165 = {};
                for _, v167 in pairs(v162.exitdoor:GetChildren()) do
                    if v167:IsA("BasePart") then
                        v165[#v165 + 1] = {
                            v167, 
                            v162.exitdoor.hinge.CFrame:ToObjectSpace(v167.CFrame)
                        };
                    end;
                end;
                local function v170() --[[ Line: 657 ]] --[[ Name: exitstep ]]
                    -- upvalues: v165 (copy), v162 (ref)
                    for _, v169 in pairs(v165) do
                        v169[1].CFrame = v162.exitdoor.hinge.CFrame * v169[2];
                    end;
                end;
                l_TweenService_0:Create(v162.exitdoor.hinge, TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    CFrame = v162.exitdoor.hinge.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                }):Play();
                game:GetService("RunService"):BindToRenderStep("exitdoorstep", Enum.RenderPriority.Camera.Value, v170);
                l_Sound_1 = Instance.new("Sound");
                l_Sound_1.SoundId = "rbxassetid://7107394283";
                l_Sound_1.Volume = 0.4;
                l_Sound_1.Parent = v162.exitdoor.door;
                l_Sound_1:Play();
                wait(1.8);
                game:GetService("RunService"):UnbindFromRenderStep("exitdoorstep");
                v170();
            end;
        end);
        v162:WaitForChild("entered").Touched:connect(function(v171) --[[ Line: 674 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_StarterGui_0 (ref), l_TweenService_0 (ref), v162 (ref)
            local l_Humanoid_4 = v171.Parent:FindFirstChild("Humanoid");
            if l_Humanoid_4 and l_Humanoid_4.Health > 0 and l_Humanoid_4.Parent.Name == l_LocalPlayer_0.Name and l_LocalPlayer_0.inruins.Value == false then
                l_LocalPlayer_0.inruins.Value = true;
                l_LocalPlayer_0.playing.Value = false;
                l_LocalPlayer_0.PlayerGui.GameGui.settingsbutton.settings.imafk.TextColor3 = Color3.new(1, 0, 0);
                pcall(function() --[[ Line: 680 ]]
                    -- upvalues: l_StarterGui_0 (ref)
                    l_StarterGui_0:SetCore("ResetButtonCallback", false);
                end);
                workspace.REs.foundSecret:FireServer("inruins");
                l_TweenService_0:Create(game.Lighting, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                    Ambient = Color3.fromRGB(40, 40, 40), 
                    OutdoorAmbient = Color3.fromRGB(40, 40, 40)
                }):Play();
                local v173 = {};
                for _, v175 in pairs(v162.cavedoor:GetChildren()) do
                    v173[#v173 + 1] = {
                        v175, 
                        v162.cavedoor.hinge.CFrame:ToObjectSpace(v175.CFrame)
                    };
                end;
                local function v178() --[[ Line: 689 ]] --[[ Name: cavestep ]]
                    -- upvalues: v173 (copy), v162 (ref)
                    for _, v177 in pairs(v173) do
                        v177[1].CFrame = v162.cavedoor.hinge.CFrame * v177[2];
                    end;
                end;
                l_TweenService_0:Create(v162.cavedoor.hinge, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    CFrame = v162.cavedoor.hinge.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                }):Play();
                game:GetService("RunService"):BindToRenderStep("cavedoorstep", Enum.RenderPriority.Camera.Value, v178);
                wait(0.3);
                game:GetService("RunService"):UnbindFromRenderStep("cavedoorstep");
                v178();
                local l_Sound_2 = Instance.new("Sound");
                l_Sound_2.Name = "doorslam";
                l_Sound_2.SoundId = "rbxassetid://7106981468";
                l_Sound_2.Volume = 1;
                l_Sound_2.Parent = v162.cavedoor.door;
                l_Sound_2:Play();
                l_TweenService_0:Create(l_LocalPlayer_0.introvol, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                    Value = 0
                }):Play();
                local l_Sound_3 = Instance.new("Sound");
                l_Sound_3.Name = "roomambient";
                l_Sound_3.SoundId = "rbxassetid://7107414409";
                l_Sound_3.Volume = 0.5;
                l_Sound_3.PlaybackSpeed = 1.111;
                l_Sound_3.Looped = true;
                l_Sound_3.Parent = workspace;
                l_Sound_3:Play();
            end;
        end);
        l_LocalPlayer_0:WaitForChild("inruins"):GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 716 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_StarterGui_0 (ref), l_TweenService_0 (ref), v162 (ref)
            if l_LocalPlayer_0.inruins.Value == false then
                l_LocalPlayer_0.playing.Value = true;
                l_LocalPlayer_0.PlayerGui.GameGui.settingsbutton.settings.imafk.TextColor3 = Color3.new(1, 1, 1);
                if workspace.WorkspaceVals.isparty.Value == false and workspace.WorkspaceVals.controller.Value ~= l_LocalPlayer_0.Name then
                    l_StarterGui_0:SetCore("ResetButtonCallback", true);
                end;
                local l_ColorCorrectionEffect_0 = Instance.new("ColorCorrectionEffect");
                l_ColorCorrectionEffect_0.Brightness = 1;
                l_ColorCorrectionEffect_0.Parent = game.Lighting;
                l_TweenService_0:Create(l_ColorCorrectionEffect_0, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                    Brightness = 0
                }):Play();
                local l_Sound_4 = Instance.new("Sound");
                l_Sound_4.SoundId = "rbxassetid://7116594619";
                l_Sound_4.Volume = 0.7;
                l_Sound_4.Parent = workspace;
                l_Sound_4:Play();
                game.Lighting.Ambient = Color3.fromRGB(153, 153, 153);
                game.Lighting.OutdoorAmbient = Color3.fromRGB(153, 153, 153);
                if workspace:FindFirstChild("roomambient") then
                    workspace.roomambient:Destroy();
                end;
                l_TweenService_0:Create(l_LocalPlayer_0.introvol, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                    Value = 1
                }):Play();
                v162.exitdoor.unlocked.Value = false;
                v162.key.Transparency = 0;
                v162.key.ClickDetector.MaxActivationDistance = 10;
                v162.exitdoor.keyhole.ClickDetector.MaxActivationDistance = 10;
                v162.exitdoor.key.Transparency = 1;
                local v183 = {};
                for _, v185 in pairs(v162.exitdoor:GetChildren()) do
                    if v185:IsA("BasePart") then
                        v183[#v183 + 1] = {
                            v185, 
                            v162.exitdoor.hinge.CFrame:ToObjectSpace(v185.CFrame)
                        };
                    end;
                end;
                v162.exitdoor.hinge.CFrame = v162.exitdoor.hinge.CFrame * CFrame.Angles(0, -1.5707963267948966, 0);
                for _, v187 in pairs(v183) do
                    v187[1].CFrame = v162.exitdoor.hinge.CFrame * v187[2];
                end;
                local v188 = {};
                for _, v190 in pairs(v162.cavedoor:GetChildren()) do
                    if v190:IsA("BasePart") then
                        v188[#v188 + 1] = {
                            v190, 
                            v162.cavedoor.hinge.CFrame:ToObjectSpace(v190.CFrame)
                        };
                    end;
                end;
                v162.cavedoor.hinge.CFrame = v162.cavedoor.hinge.CFrame * CFrame.Angles(0, 1.5707963267948966, 0);
                for _, v192 in pairs(v188) do
                    v192[1].CFrame = v162.cavedoor.hinge.CFrame * v192[2];
                end;
                wait(0.3);
                l_ColorCorrectionEffect_0:Destroy();
                wait(7);
                l_Sound_4:Destroy();
            end;
        end);
    else
        v162 = game.ReplicatedStorage.labroom:clone();
    end;
    v162.Parent = workspace;
    workspace.Lobby.secretroom.doorclosed:Destroy();
    workspace.REs.foundSecret:FireServer("secret");
    local v193 = nil;
    l_LocalPlayer_0.viewinground:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 776 ]]
        -- upvalues: l_LocalPlayer_0 (ref), v193 (ref), v162 (ref)
        if l_LocalPlayer_0.viewinground.Value then
            if not v193 then
                v193 = {};
                for _, v195 in pairs(v162:GetDescendants()) do
                    if v195:IsA("BasePart") then
                        v193[#v193 + 1] = {
                            v195, 
                            v195.Transparency
                        };
                    end;
                end;
            end;
            for _, v197 in pairs(v193) do
                v197[1].Transparency = 1;
            end;
            return;
        else
            if v193 then
                for _, v199 in pairs(v193) do
                    v199[1].Transparency = v199[2];
                end;
            end;
            return;
        end;
    end);
end;
workspace:WaitForChild("Lobby"):WaitForChild("secretroom"):WaitForChild("hat1").ClickDetector.MouseClick:connect(function() --[[ Line: 799 ]]
    -- upvalues: v161 (ref), v200 (copy)
    workspace.Lobby.secretroom.hat1.clicked.Value = true;
    if workspace.Lobby.secretroom.hat2.clicked.Value and workspace.Lobby.secretroom.hat3.clicked.Value and workspace.Lobby.secretroom.hat4.clicked.Value and workspace.Lobby.secretroom.hat5.clicked.Value and v161 == false then
        v200();
    end;
end);
workspace.Lobby.secretroom:WaitForChild("hat2").ClickDetector.MouseClick:connect(function() --[[ Line: 805 ]]
    -- upvalues: v161 (ref), v200 (copy)
    workspace.Lobby.secretroom.hat2.clicked.Value = true;
    if workspace.Lobby.secretroom.hat1.clicked.Value and workspace.Lobby.secretroom.hat3.clicked.Value and workspace.Lobby.secretroom.hat4.clicked.Value and workspace.Lobby.secretroom.hat5.clicked.Value and v161 == false then
        v200();
    end;
end);
workspace.Lobby.secretroom:WaitForChild("hat3").ClickDetector.MouseClick:connect(function() --[[ Line: 811 ]]
    -- upvalues: v161 (ref), v200 (copy)
    workspace.Lobby.secretroom.hat3.clicked.Value = true;
    if workspace.Lobby.secretroom.hat1.clicked.Value and workspace.Lobby.secretroom.hat2.clicked.Value and workspace.Lobby.secretroom.hat4.clicked.Value and workspace.Lobby.secretroom.hat5.clicked.Value and v161 == false then
        v200();
    end;
end);
workspace.Lobby.secretroom:WaitForChild("hat4").ClickDetector.MouseClick:connect(function() --[[ Line: 817 ]]
    -- upvalues: v161 (ref), v200 (copy)
    workspace.Lobby.secretroom.hat4.clicked.Value = true;
    if workspace.Lobby.secretroom.hat1.clicked.Value and workspace.Lobby.secretroom.hat2.clicked.Value and workspace.Lobby.secretroom.hat3.clicked.Value and workspace.Lobby.secretroom.hat5.clicked.Value and v161 == false then
        v200();
    end;
end);
workspace.Lobby.secretroom:WaitForChild("hat5").ClickDetector.MouseClick:connect(function() --[[ Line: 823 ]]
    -- upvalues: v161 (ref), v200 (copy)
    workspace.Lobby.secretroom.hat5.clicked.Value = true;
    if workspace.Lobby.secretroom.hat1.clicked.Value and workspace.Lobby.secretroom.hat2.clicked.Value and workspace.Lobby.secretroom.hat3.clicked.Value and workspace.Lobby.secretroom.hat4.clicked.Value and v161 == false then
        v200();
    end;
end);
task.spawn(function() --[[ Line: 830 ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    local v201 = l_LocalPlayer_0:WaitForChild("badges"):WaitForChild("Monster Slayer");
    local _ = game:GetService("TextChatService");
    local _ = game.ReplicatedStorage.questStuff.dialogue;
    local l_secretLair_0 = workspace.Lobby:WaitForChild("secretLair");
    local l_ach0_0 = l_secretLair_0:WaitForChild("ach0");
    local l_ImageLabel_0 = l_ach0_0:WaitForChild("canvas"):WaitForChild("SurfaceGui"):WaitForChild("ImageLabel");
    local l_ach1_0 = l_secretLair_0:WaitForChild("ach1");
    local l_ImageLabel_1 = l_ach1_0:WaitForChild("canvas"):WaitForChild("SurfaceGui"):WaitForChild("ImageLabel");
    local l_ach2_0 = l_secretLair_0:WaitForChild("ach2");
    local l_TextLabel_0 = l_ach2_0:WaitForChild("canvas"):WaitForChild("SurfaceGui"):WaitForChild("TextLabel");
    local l_ach3_0 = l_secretLair_0:WaitForChild("ach3");
    local l_ImageLabel_2 = l_ach3_0:WaitForChild("canvas"):WaitForChild("SurfaceGui"):WaitForChild("ImageLabel");
    local l_ach4_0 = l_secretLair_0:WaitForChild("ach4");
    local l_SurfaceGui_0 = l_ach4_0:WaitForChild("canvas"):WaitForChild("SurfaceGui");
    local l_ach5_0 = l_secretLair_0:WaitForChild("ach5");
    local l_SurfaceGui_1 = l_ach5_0:WaitForChild("canvas"):WaitForChild("SurfaceGui");
    local function v241() --[[ Line: 870 ]] --[[ Name: update ]]
        -- upvalues: v201 (copy), l_ImageLabel_0 (copy), l_ach0_0 (copy), l_LocalPlayer_0 (ref), l_ImageLabel_1 (copy), l_ach1_0 (copy), l_TextLabel_0 (copy), l_ach2_0 (copy), l_ImageLabel_2 (copy), l_ach3_0 (copy), l_SurfaceGui_0 (copy), l_ach4_0 (copy), l_SurfaceGui_1 (copy), l_ach5_0 (copy)
        if v201.Value then
            l_ImageLabel_0.ImageColor3 = Color3.new(1, 1, 1);
            for _, v218 in next, l_ach0_0:GetChildren() do
                if v218.Name == "gold" then
                    v218.BrickColor = BrickColor.new("Slime green");
                elseif v218.Name == "light" then
                    v218.BrickColor = BrickColor.new("Medium green");
                end;
            end;
        else
            l_ImageLabel_0.ImageColor3 = Color3.new(0, 0, 0);
            for _, v220 in next, l_ach0_0:GetChildren() do
                if v220.Name == "gold" or v220.Name == "light" then
                    v220.Color = Color3.fromRGB(40, 40, 40);
                end;
            end;
        end;
        if inventory.getawarded(l_LocalPlayer_0, "Overseer Eye") == true then
            l_ImageLabel_1.ImageColor3 = Color3.new(1, 1, 1);
            for _, v222 in next, l_ach1_0:GetChildren() do
                if v222.Name == "gold" then
                    v222.BrickColor = BrickColor.new("Slime green");
                elseif v222.Name == "light" then
                    v222.BrickColor = BrickColor.new("Medium green");
                end;
            end;
        else
            l_ImageLabel_1.ImageColor3 = Color3.new(0, 0, 0);
            for _, v224 in next, l_ach1_0:GetChildren() do
                if v224.Name == "gold" or v224.Name == "light" then
                    v224.Color = Color3.fromRGB(40, 40, 40);
                end;
            end;
        end;
        if inventory.getawarded(l_LocalPlayer_0, "Overseer") == true then
            l_TextLabel_0.TextColor3 = Color3.new(0, 0.6, 0);
            l_TextLabel_0.UIStroke.Color = Color3.fromRGB(0, 9, 0);
            for _, v226 in next, l_ach2_0:GetChildren() do
                if v226.Name == "gold" then
                    v226.BrickColor = BrickColor.new("Slime green");
                elseif v226.Name == "light" then
                    v226.BrickColor = BrickColor.new("Medium green");
                end;
            end;
        else
            l_TextLabel_0.TextColor3 = Color3.new(0, 0, 0);
            l_TextLabel_0.UIStroke.Color = Color3.new(0, 0, 0);
            for _, v228 in next, l_ach2_0:GetChildren() do
                if v228.Name == "gold" or v228.Name == "light" then
                    v228.Color = Color3.fromRGB(40, 40, 40);
                end;
            end;
        end;
        if inventory.getawarded(l_LocalPlayer_0, "Lil Obsy") == true then
            l_ImageLabel_2.ImageColor3 = Color3.new(1, 1, 1);
            for _, v230 in next, l_ach3_0:GetChildren() do
                if v230.Name == "gold" then
                    v230.BrickColor = BrickColor.new("Slime green");
                elseif v230.Name == "light" then
                    v230.BrickColor = BrickColor.new("Medium green");
                end;
            end;
        else
            l_ImageLabel_2.ImageColor3 = Color3.new(0, 0, 0);
            for _, v232 in next, l_ach3_0:GetChildren() do
                if v232.Name == "gold" or v232.Name == "light" then
                    v232.Color = Color3.fromRGB(40, 40, 40);
                end;
            end;
        end;
        if inventory.getawarded(l_LocalPlayer_0, "VANQUISHER") == true then
            l_SurfaceGui_0.title.Visible = false;
            l_SurfaceGui_0.glare.Visible = false;
            l_SurfaceGui_0.title2.Visible = true;
            for _, v234 in next, l_ach4_0:GetChildren() do
                if v234.Name == "gold" then
                    v234.BrickColor = BrickColor.new("Slime green");
                elseif v234.Name == "light" then
                    v234.BrickColor = BrickColor.new("Medium green");
                end;
            end;
        else
            l_SurfaceGui_0.title.Visible = true;
            l_SurfaceGui_0.glare.Visible = true;
            l_SurfaceGui_0.title2.Visible = false;
            for _, v236 in next, l_ach4_0:GetChildren() do
                if v236.Name == "gold" or v236.Name == "light" then
                    v236.Color = Color3.fromRGB(40, 40, 40);
                end;
            end;
        end;
        if inventory.getawarded(l_LocalPlayer_0, "Lil Monstrosity") == true then
            l_SurfaceGui_1.glare.Visible = false;
            l_SurfaceGui_1.ImageLabel.ImageColor3 = Color3.new(1, 1, 1);
            for _, v238 in next, l_ach5_0:GetChildren() do
                if v238.Name == "gold" then
                    v238.BrickColor = BrickColor.new("Slime green");
                elseif v238.Name == "light" then
                    v238.BrickColor = BrickColor.new("Medium green");
                end;
            end;
            return;
        else
            l_SurfaceGui_1.glare.Visible = true;
            l_SurfaceGui_1.ImageLabel.ImageColor3 = Color3.new(0, 0, 0);
            for _, v240 in next, l_ach5_0:GetChildren() do
                if v240.Name == "gold" or v240.Name == "light" then
                    v240.Color = Color3.fromRGB(40, 40, 40);
                end;
            end;
            return;
        end;
    end;
    v201:GetPropertyChangedSignal("Value"):Connect(v241);
    l_LocalPlayer_0:WaitForChild("Misc"):WaitForChild("inventory"):GetPropertyChangedSignal("Value"):Connect(v241);
    v241();
    local l_TextLabel_1 = l_secretLair_0:WaitForChild("kc"):WaitForChild("canvas"):WaitForChild("SurfaceGui"):WaitForChild("TextLabel");
    local l_secretbosskc_0 = l_LocalPlayer_0.Misc:WaitForChild("secretbosskc");
    l_secretbosskc_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 988 ]] --[[ Name: updateKC ]]
        -- upvalues: l_TextLabel_1 (copy), l_secretbosskc_0 (copy)
        l_TextLabel_1.Text = l_secretbosskc_0.Value;
    end);
    l_TextLabel_1.Text = l_secretbosskc_0.Value;
end);