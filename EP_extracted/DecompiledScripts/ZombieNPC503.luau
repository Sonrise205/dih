Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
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
DefaultOutfits = {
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
    }
};
LoadAsset = function(v3) --[[ Line: 52 ]] --[[ Name: LoadAsset ]]
    local v4 = InsertService:LoadAsset(v3);
    local v5 = v4:GetChildren()[1]:Clone();
    Debris:AddItem(v4, 0);
    if v4 and v4.Parent then
        v4:Destroy();
    end;
    return v5;
end;
GetData = function(v6) --[[ Line: 62 ]] --[[ Name: GetData ]]
    local l_Player_0 = v6.Player;
    local l_Tool_0 = v6.Tool;
    return {
        MakeNPC = function(v9) --[[ Line: 82 ]] --[[ Name: MakeNPC ]]
            -- upvalues: l_Player_0 (copy), l_Tool_0 (copy)
            local v10 = nil;
            local v11 = require(game.ReplicatedStorage.multiPurposeJune2025).GetTable({
                Key = "MakeNPC", 
                Player = l_Player_0
            });
            if not v11 then
                return;
            else
                v10 = v11.GetData({
                    Player = l_Player_0, 
                    Tool = l_Tool_0
                }).MakeNPC({
                    NPC = v10, 
                    NameTagHidden = true, 
                    AIControl = v9.AIConfiguration
                });
                local v12 = nil;
                if not v9.Outfits and v9.Random then
                    v12 = DefaultOutfits[math.random(1, #DefaultOutfits)];
                elseif v9.Outfits then
                    v12 = v9.Outfits[math.random(1, #v9.Outfits)];
                end;
                for _, v14 in pairs(v12.Assets) do
                    local v15 = LoadAsset(v14);
                    if v15:IsA("Decal") then
                        if v15.Name == "face" then
                            local l_Head_0 = v10:FindFirstChild("Head");
                            if l_Head_0 then
                                for _, v18 in pairs(l_Head_0:GetChildren()) do
                                    if v18:IsA("Decal") and v18.Name == "face" then
                                        v18:Destroy();
                                    end;
                                end;
                                v15.Parent = l_Head_0;
                            end;
                        end;
                    else
                        v15.Parent = v10;
                    end;
                end;
                for v19, v20 in pairs(v12.BodyColors) do
                    for _, v22 in pairs(v10:GetChildren()) do
                        if v22:IsA("BasePart") and string.lower(v19) == string.lower(v22.Name) then
                            v22.BrickColor = v20;
                        end;
                    end;
                end;
                v10.Name = "Zombie";
                return v10;
            end;
        end, 
        LureZombies = function(v23) --[[ Line: 65 ]] --[[ Name: LureZombies ]]
            local l_Object_0 = v23.Object;
            local l_Radius_0 = v23.Radius;
            local v26 = {
                {
                    Name = "Radius", 
                    Class = "NumberValue", 
                    Value = l_Radius_0
                }
            };
            local v27 = Contents.LureScript:Clone();
            for _, v29 in pairs(v26) do
                local _ = Create(v29.Class)({
                    Name = v29.Name, 
                    Value = v29.Value, 
                    Parent = v27
                });
            end;
            v27.Disabled = false;
            v27.Parent = l_Object_0;
        end
    };
end;
return {
    GetData = GetData
};