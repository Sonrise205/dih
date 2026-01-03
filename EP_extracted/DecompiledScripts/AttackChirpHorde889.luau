Players = game:GetService("Players");
Debris = game:GetService("Debris");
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
RobotDog = script.Peep:Clone();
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
GetData = function(v3) --[[ Line: 39 ]] --[[ Name: GetData ]]
    local l_Player_0 = v3.Player;
    local l_Tool_0 = v3.Tool;
    return {
        MakeNPC = function(_) --[[ Line: 42 ]] --[[ Name: MakeNPC ]]
            -- upvalues: l_Player_0 (copy), l_Tool_0 (copy)
            local v7 = RobotDog:Clone();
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
                        Mode = "Follow", 
                        Wander = {
                            LockedToPoint = true, 
                            Range = Vector3.new(8, 0, 8, 0), 
                            Delay = 4
                        }, 
                        Chase = true, 
                        ChaseDistance = 50, 
                        AutoWander = true, 
                        MaxDistance = 150, 
                        Follow = l_Player_0.Character, 
                        Offset = Vector3.new(0, 0, 0, 0), 
                        MoveOffset = Vector3.new(8, 0, 8, 0), 
                        Damage = {
                            Value = 8, 
                            Delay = 0.1
                        }, 
                        NormalSpeed = 16, 
                        ChaseSpeed = 21, 
                        SelfSufficient = false
                    }
                });
                v7.Changed:connect(function(v12) --[[ Line: 80 ]]
                    -- upvalues: v7 (copy)
                    if v12 == "Parent" and v7.Parent then
                        for _, v14 in pairs(v7:GetChildren()) do
                            if v14:IsA("BasePart") then
                                v14.Velocity = Vector3.new(0, 0, 0, 0);
                                v14.RotVelocity = Vector3.new(0, 0, 0, 0);
                            end;
                        end;
                    end;
                end);
                return v7;
            end;
        end
    };
end;
return {
    GetData = GetData
};