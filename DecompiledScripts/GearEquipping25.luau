local _ = game.Players.LocalPlayer:WaitForChild("Backpack");
local l_Parent_0 = script.Parent;
local l_Humanoid_0 = l_Parent_0:WaitForChild("Humanoid");
local v3 = {};
l_Parent_0.ChildAdded:connect(function(v4) --[[ Line: 6 ]]
    -- upvalues: v3 (copy), l_Humanoid_0 (copy)
    if v4:IsA("Tool") then
        wait();
        local v5 = false;
        for v6, v7 in pairs(v3) do
            if v7[1] == v4 then
                v5 = true;
                if tick() - v7[2] <= 0.1 then
                    v7[2] = tick();
                    v7[3] = v7[3] + 1;
                    if v7[3] == 5 then
                        v7[1]:Destroy();
                        if workspace.WorkspaceVals.controller.Value ~= game.Players.LocalPlayer.Name then
                            l_Humanoid_0.Health = l_Humanoid_0.Health - 75;
                        end;
                        table.remove(v3, v6);
                        break;
                    else
                        break;
                    end;
                else
                    v7[2] = tick();
                    v7[3] = 1;
                    break;
                end;
            end;
        end;
        if not v5 then
            v3[#v3 + 1] = {
                v4, 
                tick(), 
                1
            };
        end;
    end;
end);