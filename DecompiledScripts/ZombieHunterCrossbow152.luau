Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
ContentsFolder = script:WaitForChild("Contents");
Contents = {};
for _, v1 in pairs(ContentsFolder:GetChildren()) do
    local v2 = v1:Clone();
    if v1:IsA("ModuleScript") then
        Contents[v1.Name] = {
            Object = v1, 
            Module = require(v1)
        };
    else
        Contents[v1.Name] = v2;
    end;
end;
BaseUrl = "http://www.roblox.com/asset/?id=";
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
Outfits = {
    {
        Assets = {
            7074893, 
            37754511, 
            37754562, 
            37754607, 
            37754646, 
            37754710
        }, 
        BodyColors = {
            Head = BrickColor.new("Camo"), 
            Torso = BrickColor.new("Earth green"), 
            ["Left Arm"] = BrickColor.new("Earth green"), 
            ["Right Arm"] = BrickColor.new("Earth green"), 
            ["Left Leg"] = BrickColor.new("Earth green"), 
            ["Right Leg"] = BrickColor.new("Earth green")
        }
    }, 
    {
        Assets = {
            36466909, 
            7074893, 
            139381867, 
            139382188, 
            37754511, 
            37754562, 
            37754607, 
            37754646, 
            37754710
        }, 
        BodyColors = {
            Head = BrickColor.new("Camo"), 
            Torso = BrickColor.new("Earth green"), 
            ["Left Arm"] = BrickColor.new("Earth green"), 
            ["Right Arm"] = BrickColor.new("Earth green"), 
            ["Left Leg"] = BrickColor.new("Earth green"), 
            ["Right Leg"] = BrickColor.new("Earth green")
        }
    }
};
GetData = function(v3) --[[ Line: 63 ]] --[[ Name: GetData ]]
    local l_Player_0 = v3.Player;
    local _ = v3.Tool;
    return {
        ConfigureZombie = function(v6) --[[ Line: 66 ]] --[[ Name: ConfigureZombie ]]
            -- upvalues: l_Player_0 (copy)
            local l_Creator_0 = v6.Creator;
            local l_Enemy_0 = v6.Enemy;
            local _ = Players:GetPlayerFromCharacter(l_Enemy_0);
            if not l_Enemy_0 then
                return;
            elseif not l_Creator_0 or not l_Enemy_0 then
                return;
            else
                local v10 = require(game.ReplicatedStorage.multiPurposeJune2025);
                local v11 = v10.GetTable({
                    Key = "MakeNPC", 
                    Player = l_Creator_0
                });
                local v12 = v10.GetTable({
                    Key = "ZombieNPC", 
                    Player = l_Creator_0
                });
                if not v12 or string.find(string.lower(l_Enemy_0.Name), string.lower("Zombie")) then
                    return;
                else
                    local l_Creator_1 = l_Enemy_0:FindFirstChild("Creator");
                    if l_Creator_1 and l_Creator_1.Value == l_Player_0 then
                        return;
                    else
                        local v14 = v12.GetData({
                            Player = l_Creator_0
                        });
                        local v15 = v11.GetData({
                            Player = l_Creator_0
                        });
                        if not v14 or not v15 then
                            return;
                        else
                            local v16 = {
                                Creator = l_Player_0, 
                                Mode = "Wander", 
                                Wander = {
                                    Delay = 3
                                }, 
                                AutoWander = true, 
                                MaxDistance = 1e999, 
                                Chase = true, 
                                ChaseDistance = 35, 
                                Follow = nil, 
                                Offset = Vector3.new(0, 0, 0, 0), 
                                Damage = {
                                    Value = 10, 
                                    Delay = 0.5
                                }, 
                                NormalSpeed = 18, 
                                ChaseSpeed = 18, 
                                SelfSufficient = true
                            };
                            local v17 = v14.MakeNPC({
                                Enemy = l_Enemy_0, 
                                Random = true, 
                                Outfits = Outfits, 
                                AIConfiguration = v16
                            });
                            if not v17 or not l_Enemy_0.Parent then
                                return;
                            else
                                local v18 = l_Enemy_0:FindFirstChild("Torso") or l_Enemy_0:FindFirstChild("UpperTorso");
                                local l_CFrame_0 = v18.CFrame;
                                if not v18 then
                                    return;
                                else
                                    for _, v21 in pairs(l_Enemy_0:GetChildren()) do
                                        if v21:IsA("BasePart") or v21:IsA("Accoutrement") or v21:IsA("Tool") then
                                            v21:Destroy();
                                        end;
                                    end;
                                    local l_Torso_0 = v17:FindFirstChild("Torso");
                                    if not l_Torso_0 then
                                        return;
                                    else
                                        Debris:AddItem(v17, 20);
                                        v17.Parent = workspace["Gear Battle"].map.ignore;
                                        delay(0, function() --[[ Line: 133 ]]
                                            -- upvalues: l_Torso_0 (copy), l_CFrame_0 (copy)
                                            l_Torso_0.CFrame = l_CFrame_0;
                                        end);
                                        return v17;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end
    };
end;
return {
    GetData = GetData
};