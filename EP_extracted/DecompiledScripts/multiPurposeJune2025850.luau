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
        Key = "Bloxikins", 
        Value = Contents.Bloxikins
    }, 
    {
        Key = "Guitars", 
        Value = Contents.Guitars
    }; 
    Doge = {
        Key = "Doge", 
        Value = Contents.Doge
    }, 
    LOLcat = {
        Key = "LOLcat", 
        Value = Contents.LOLcat
    }, 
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
    ZombiePenguin = {
        Key = "ZombiePenguin", 
        Value = Contents.ZombiePenguin
    }, 
    ZombieHunterCrossbow = {
        Key = "ZombieHunterCrossbow", 
        Value = Contents.ZombieHunterCrossbow
    }, 
    Boombox = {
        Key = "Boombox", 
        Value = Contents.Boombox
    }, 
    DualBoombox = {
        Key = "DualBoombox", 
        Value = Contents.DualBoombox
    }, 
    LightningStrike = {
        Key = "LightningStrike", 
        Value = Contents.LightningStrike
    }, 
    RocketSleigh = {
        Key = "RocketSleigh", 
        Value = Contents.RocketSleigh
    }, 
    TelamonsterTheChaosEdge = {
        Key = "TelamonsterTheChaosEdge", 
        Value = Contents.TelamonsterTheChaosEdge
    }, 
    CrescendoTheSoulStealer = {
        Key = "CrescendoTheSoulStealer", 
        Value = Contents.CrescendoTheSoulStealer
    }, 
    SteampunkBird = {
        Key = "SteampunkBird", 
        Value = Contents.SteampunkBird
    }, 
    OverseerSpider = {
        Key = "OverseerSpider", 
        Value = Contents.OverseerSpider
    }, 
    RedcliffCharger = {
        Key = "RedcliffCharger", 
        Value = Contents.RedcliffCharger
    }, 
    FrozenCrossbow = {
        Key = "FrozenCrossbow", 
        Value = Contents.FrozenCrossbow
    }, 
    RobotSword = {
        Key = "RobotSword", 
        Value = Contents.RobotSword
    }, 
    RedcliffDog = {
        Key = "RedcliffDog", 
        Value = Contents.RedcliffDog
    }, 
    NonMagicCarpet = {
        Key = "NonMagicCarpet", 
        Value = Contents.NonMagicCarpet
    }, 
    WesternHorse = {
        Key = "WesternHorse", 
        Value = Contents.WesternHorse
    }, 
    Ocelot = {
        Key = "Ocelot", 
        Value = Contents.Ocelot
    }, 
    Raccoon = {
        Key = "Raccoon", 
        Value = Contents.Raccoon
    }, 
    DaVinciScrew = {
        Key = "DaVinciScrew", 
        Value = Contents.DaVinciScrew
    }, 
    RobotDog = {
        Key = "RobotDog", 
        Value = Contents.RobotDog
    }, 
    RoboCheetah = {
        Key = "RoboCheetah", 
        Value = Contents.RoboCheetah
    }, 
    AttackCrabs = {
        Key = "AttackCrabs", 
        Value = Contents.AttackCrabs
    }, 
    DeluxeExplodingLabTable = {
        Key = "DeluxeExplodingLabTable", 
        Value = Contents.DeluxeExplodingLabTable
    }, 
    DeathSummonerStaff = {
        Key = "DeathSummonerStaff", 
        Value = Contents.DeathSummonerStaff
    }, 
    ZombieBunny = {
        Key = "ZombieBunny", 
        Value = Contents.ZombieBunny
    }, 
    LoyalGhostKnight = {
        Key = "LoyalGhostKnight", 
        Value = Contents.LoyalGhostKnight
    }, 
    AttackParrot = {
        Key = "AttackParrot", 
        Value = Contents.AttackParrot
    }, 
    ["8BitDuck"] = {
        Key = "8BitDuck", 
        Value = Contents["8BitDuck"]
    }, 
    ["8BitFrog"] = {
        Key = "8BitFrog", 
        Value = Contents["8BitFrog"]
    }, 
    DisguiseWatch = {
        Key = "DisguiseWatch", 
        Value = Contents.DisguiseWatch
    }, 
    SecurityRobot = {
        Key = "SecurityRobot", 
        Value = Contents.SecurityRobot
    }, 
    IceNunchucks = {
        Key = "IceNunchucks", 
        Value = Contents.IceNunchucks
    }, 
    ["2017Fireworks"] = {
        Key = "2017Fireworks", 
        Value = Contents["2017Fireworks"]
    }, 
    LionMount = {
        Key = "LionMount", 
        Value = Contents.LionMount
    }, 
    PizzaKnife = {
        Key = "PizzaKnife", 
        Value = Contents.PizzaKnife
    }, 
    DragonPet = {
        Key = "DragonPet", 
        Value = Contents.DragonPet
    }, 
    DragonMount = {
        Key = "DragonMount", 
        Value = Contents.DragonMount
    }, 
    RobotSheep = {
        Key = "RobotSheep", 
        Value = Contents.RobotSheep
    }, 
    AlpacaMount = {
        Key = "AlpacaMount", 
        Value = Contents.AlpacaMount
    }, 
    BearMount = {
        Key = "BearMount", 
        Value = Contents.BearMount
    }, 
    ToucanSam = {
        Key = "ToucanSam", 
        Value = Contents.ToucanSam
    }, 
    OneManJazzBand = {
        Key = "OneManJazzBand", 
        Value = Contents.OneManJazzBand
    }, 
    BrainySmurf = {
        Key = "BrainySmurf", 
        Value = Contents.BrainySmurf
    }, 
    AttackSnakes = {
        Key = "AttackSnakes", 
        Value = Contents.AttackSnakes
    }, 
    BirthdayPinata = {
        Key = "BirthdayPinata", 
        Value = Contents.BirthdayPinata
    }, 
    BigBugNet = {
        Key = "BigBugNet", 
        Value = Contents.BigBugNet
    }, 
    AttackSabertooth = {
        Key = "AttackSabertooth", 
        Value = Contents.AttackSabertooth
    }, 
    AttackChirpHorde = {
        Key = "AttackChirpHorde", 
        Value = Contents.AttackChirpHorde
    }, 
    WolfMount = {
        Key = "WolfMount", 
        Value = Contents.WolfMount
    }, 
    AttackSloth = {
        Key = "AttackSloth", 
        Value = Contents.AttackSloth
    }, 
    AttackCooler = {
        Key = "AttackCooler", 
        Value = Contents.AttackCooler
    }, 
    Scrooge = {
        Key = "Scrooge", 
        Value = Contents.Scrooge
    }, 
    Sunchaser = {
        Key = "Sunchaser", 
        Value = Contents.Sunchaser
    }, 
    SpiderDrone = {
        Key = "SpiderDrone", 
        Value = Contents.SpiderDrone
    }, 
    SkeletonBatFriend = {
        Key = "SkeletonBatFriend", 
        Value = Contents.SkeletonBatFriend
    }, 
    AttackSpiders = {
        Key = "AttackSpiders", 
        Value = Contents.AttackSpiders
    }, 
    Dante = {
        Key = "Dante", 
        Value = Contents.Dante
    }, 
    AttackKoala = {
        Key = "AttackKoala", 
        Value = Contents.AttackKoala
    }, 
    GiantBird = {
        Key = "GiantBird", 
        Value = Contents.GiantBirdMount
    }, 
    GiantEagle = {
        Key = "GiantEagle", 
        Value = Contents.GiantEagleMount
    }, 
    GiantBat = {
        Key = "GiantBat", 
        Value = Contents.BatMount
    }
};
GetTable = function(v3) --[[ Line: 305 ]] --[[ Name: GetTable ]]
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