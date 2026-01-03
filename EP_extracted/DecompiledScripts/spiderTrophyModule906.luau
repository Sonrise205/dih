replicatedStorage = game:GetService("ReplicatedStorage");
inventory = require(replicatedStorage:WaitForChild("Inventory"));
pedestal = workspace:WaitForChild("Lobby"):WaitForChild("other"):WaitForChild("spiderPillar");
trophy = pedestal:WaitForChild("V3");
pedestal2 = workspace:WaitForChild("Lobby"):WaitForChild("other"):WaitForChild("wardenPillar");
trophy2 = pedestal2:WaitForChild("Statue");
return function(v0) --[[ Line: 10 ]]
    task.wait();
    local l_inventory_0 = v0:WaitForChild("Misc"):WaitForChild("inventory");
    local function v10() --[[ Line: 14 ]] --[[ Name: Update ]]
        -- upvalues: v0 (copy)
        if inventory.getawarded(v0, "Lil Venny") then
            for _, v3 in ipairs(trophy:GetChildren()) do
                v3.Transparency = 0;
                v3.CanCollide = false;
            end;
        else
            for _, v5 in ipairs(trophy:GetChildren()) do
                v5.Transparency = 1;
                v5.CanCollide = true;
            end;
        end;
        if inventory.getawarded(v0, "Lil Warden") then
            for _, v7 in ipairs(trophy2:GetChildren()) do
                v7.Transparency = 0;
                v7.CanCollide = false;
            end;
            return;
        else
            for _, v9 in ipairs(trophy2:GetChildren()) do
                v9.Transparency = 1;
                v9.CanCollide = true;
            end;
            return;
        end;
    end;
    v10();
    l_inventory_0:GetPropertyChangedSignal("Value"):Connect(v10);
end;