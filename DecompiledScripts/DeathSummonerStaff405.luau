Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
LabTableModel = InsertService:LoadAsset(402168290);
LabTable = LabTableModel:GetChildren()[1]:Clone();
Debris:AddItem(LabTableModel, 1);
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
NPCs = script:WaitForChild("NPCs");
BaseUrl = "http://www.roblox.com/asset/?id=";
Gravity = 196.1;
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
GetData = function(v0) --[[ Line: 33 ]] --[[ Name: GetData ]]
    local l_Player_0 = v0.Player;
    local l_Tool_0 = v0.Tool;
    if not l_Player_0 or not l_Tool_0 then
        return;
    elseif not l_Tool_0:FindFirstChild("Handle") then
        return;
    else
        return {
            SpawnNPCs = function() --[[ Line: 43 ]] --[[ Name: SpawnNPCs ]]
                -- upvalues: l_Player_0 (copy), l_Tool_0 (copy)
                local l_Character_0 = l_Player_0.Character;
                local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
                local l_HumanoidRootPart_0 = l_Character_0:FindFirstChild("HumanoidRootPart");
                if not l_Humanoid_0 or l_Humanoid_0.Health == 0 or not l_HumanoidRootPart_0 then
                    return;
                else
                    l_Tool_0.Enabled = false;
                    local l_NPCs_Children_0 = NPCs:GetChildren();
                    for v7 = 1, 4 do
                        local v8 = l_NPCs_Children_0[math.random(1, #l_NPCs_Children_0)]:Clone();
                        require(game.ReplicatedStorage.multiPurposeJune2025).GetTable({
                            Key = "MakeNPC", 
                            Player = l_Player_0
                        }).GetData({
                            Player = l_Player_0, 
                            Tool = l_Tool_0
                        }).MakeNPC({
                            NPC = v8, 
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
                                SelfSufficient = true
                            }
                        });
                        v8:FindFirstChild("Torso").CFrame = l_HumanoidRootPart_0.CFrame * CFrame.new(-5 + 2.5 * v7, 0, -6);
                        v8.Parent = workspace["Gear Battle"].map.ignore;
                    end;
                    wait(30);
                    l_Tool_0.Enabled = true;
                    return;
                end;
            end
        };
    end;
end;
return {
    GetData = GetData
};