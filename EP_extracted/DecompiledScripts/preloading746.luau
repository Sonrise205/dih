script.Name = "plrSetup";
local l_nextls_0 = workspace:WaitForChild("nextls");
local l_nextpic_0 = workspace:WaitForChild("WorkspaceVals"):WaitForChild("nextpic");
local l_chosenlist_0 = workspace:WaitForChild("WorkspaceVals"):WaitForChild("chosenlist");
local v3 = {
    "rbxassetid://131456802603187", 
    game.ReplicatedStorage:WaitForChild("CheerR15"), 
    game.ReplicatedStorage:WaitForChild("WaveR15"), 
    game.ReplicatedStorage:WaitForChild("PointR15"), 
    game.ReplicatedStorage:WaitForChild("CheerR6"), 
    game.ReplicatedStorage:WaitForChild("WaveR6"), 
    game.ReplicatedStorage:WaitForChild("PointR6"), 
    "rbxassetid://6800503365", 
    "rbxassetid://491151975", 
    "rbxassetid://86798136186881", 
    "rbxassetid://74732397412438", 
    "rbxassetid://94619138074013", 
    "rbxassetid://89647378732660", 
    "rbxassetid://1127302773", 
    "rbxassetid://278255632", 
    "rbxassetid://278255929", 
    "rbxassetid://1008368258", 
    "rbxassetid://16158479058", 
    "rbxassetid://84998945872343", 
    "rbxassetid://278255991", 
    l_nextpic_0.Value, 
    "rbxassetid://17411859133", 
    "rbxassetid://17411706840", 
    game.ReplicatedStorage:WaitForChild("preloadstuff"), 
    l_nextls_0
};
for _, v5 in pairs(l_chosenlist_0:GetChildren()) do
    v3[#v3 + 1] = v5.apic.Value;
end;
l_nextls_0:GetPropertyChangedSignal("SoundId"):connect(function() --[[ Line: 9 ]]
    -- upvalues: l_nextls_0 (copy)
    wait();
    game:GetService("ContentProvider"):PreloadAsync({
        l_nextls_0
    });
end);
l_nextpic_0:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 13 ]]
    -- upvalues: l_nextpic_0 (copy)
    wait();
    game:GetService("ContentProvider"):PreloadAsync({
        l_nextpic_0.Value
    });
end);
l_chosenlist_0.ChildAdded:connect(function(v6) --[[ Line: 17 ]]
    wait();
    if v6:WaitForChild("apic", 5) then
        game:GetService("ContentProvider"):PreloadAsync({
            v6.apic.Value
        });
    end;
end);
wait();
game:GetService("ContentProvider"):PreloadAsync(v3);