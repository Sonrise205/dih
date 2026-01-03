Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
ZombiePenguinModel = InsertService:LoadAsset(304260700);
ZombiePenguin = ZombiePenguinModel:GetChildren()[1]:Clone();
Debris:AddItem(ZombiePenguinModel, 1);
RbxUtility = LoadLibrary("RbxUtility");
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
GetData = function(v3) --[[ Line: 42 ]] --[[ Name: GetData ]]
    local l_Player_0 = v3.Player;
    local l_Tool_0 = v3.Tool;
    return {
        MakeNPC = function(_) --[[ Line: 45 ]] --[[ Name: MakeNPC ]]
            -- upvalues: l_Player_0 (copy), l_Tool_0 (copy)
            local v7 = ZombiePenguin:Clone();
            for _, v9 in pairs(Contents) do
                local v10 = v9:Clone();
                if v10:IsA("BaseScript") then
                    v10.Disabled = false;
                end;
                v10.Parent = v7;
            end;
            local v11 = require(game.ReplicatedStorage.multiPurposeJune2025).GetTable({
                Key = "MakeNPC", 
                Player = l_Player_0
            });
            if not v11 then
                return;
            else
                v11.GetData({
                    Player = l_Player_0, 
                    Tool = l_Tool_0
                }).MakeNPC({
                    NPC = v7, 
                    AIControl = {
                        Creator = l_Player_0, 
                        Mode = "Wander", 
                        Wander = {
                            LockedToPoint = true, 
                            Range = Vector3.new(8, 0, 8, 0), 
                            Delay = 4
                        }, 
                        Chase = true, 
                        ChaseDistance = 35, 
                        AutoWander = true, 
                        MaxDistance = 1e999, 
                        Follow = nil, 
                        Offset = Vector3.new(0, 0, 0, 0), 
                        MoveOffset = Vector3.new(8, 0, 8, 0), 
                        Damage = {
                            Value = 3, 
                            Delay = 0.1
                        }, 
                        NormalSpeed = 14, 
                        ChaseSpeed = 14, 
                        SelfSufficient = false
                    }
                });
                return v7;
            end;
        end
    };
end;
return {
    GetData = GetData
};