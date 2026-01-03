Players = game:GetService("Players");
Debris = game:GetService("Debris");
ContentsFolder = script:WaitForChild("Contents");
Contents = {};
for _, v1 in pairs(ContentsFolder:GetChildren()) do
    local v2 = v1:Clone();
    if v1:IsA("ModuleScript") then
        pcall(function() --[[ Line: 14 ]]
            -- upvalues: v1 (copy), v2 (copy)
            Contents[v1.Name] = require(v2);
        end);
    else
        Contents[v1.Name] = v2;
    end;
end;
Table = {
    {
        Key = "Guitars", 
        Value = Contents.Guitars
    }; 
    PurpleSword = {
        Key = "PurpleSword", 
        Value = Contents.PurpleSword
    }, 
    SpyEye = {
        Key = "SpyEye", 
        Value = Contents.SpyEye
    }, 
    MakeNPC = {
        Key = "MakeNPC", 
        Value = Contents.MakeNPC
    }, 
    TMMKnife = {
        Key = "TMMKnife", 
        Value = Contents.TMMKnife
    }, 
    Zombie = {
        Key = "ZombieNPC", 
        Value = Contents.ZombieNPC
    }, 
    ZombieHunterCrossbow = {
        Key = "ZombieHunterCrossbow", 
        Value = Contents.ZombieHunterCrossbow
    }, 
    LightningStrike = {
        Key = "LightningStrike", 
        Value = Contents.LightningStrike
    }, 
    TelamonsterTheChaosEdge = {
        Key = "TelamonsterTheChaosEdge", 
        Value = Contents.TelamonsterTheChaosEdge
    }, 
    CrescendoTheSoulStealer = {
        Key = "CrescendoTheSoulStealer", 
        Value = Contents.CrescendoTheSoulStealer
    }, 
    FrozenCrossbow = {
        Key = "FrozenCrossbow", 
        Value = Contents.FrozenCrossbow
    }, 
    RobotSword = {
        Key = "RobotSword", 
        Value = Contents.RobotSword
    }, 
    NonMagicCarpet = {
        Key = "NonMagicCarpet", 
        Value = Contents.NonMagicCarpet
    }, 
    DeluxeExplodingLabTable = {
        Key = "DeluxeExplodingLabTable", 
        Value = Contents.DeluxeExplodingLabTable
    }, 
    DeathSummonerStaff = {
        Key = "DeathSummonerStaff", 
        Value = Contents.DeathSummonerStaff
    }, 
    DisguiseWatch = {
        Key = "DisguiseWatch", 
        Value = Contents.DisguiseWatch
    }, 
    ["2017Fireworks"] = {
        Key = "2017Fireworks", 
        Value = Contents["2017Fireworks"]
    }, 
    PizzaKnife = {
        Key = "PizzaKnife", 
        Value = Contents.PizzaKnife
    }, 
    BigBugNet = {
        Key = "BigBugNet", 
        Value = Contents.BigBugNet
    }, 
    Sunchaser = {
        Key = "Sunchaser", 
        Value = Contents.Sunchaser
    }, 
    Dante = {
        Key = "Dante", 
        Value = Contents.Dante
    }, 
    AttackCrabs = {
        Key = "AttackCrabs", 
        Value = Contents.AttackCrabs
    }, 
    AttackChicks = {
        Key = "AttackChicks", 
        Value = Contents.AttackChicks
    }
};
GetTable = function(v3) --[[ Line: 117 ]] --[[ Name: GetTable ]]
    local l_Key_0 = v3.Key;
    local _ = v3.Player;
    if not l_Key_0 then
        return;
    else
        for _, v7 in pairs(Table) do
            if v7.Key == l_Key_0 then
                return v7.Value;
            end;
        end;
        return;
    end;
end;
return {
    GetTable = GetTable
};