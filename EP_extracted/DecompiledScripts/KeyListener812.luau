Players = game:GetService("Players");
Debris = game:GetService("Debris");
Player = Players.LocalPlayer;
Mouse = Player:GetMouse();
Server = script:WaitForChild("Server").Value;
DestroyScript = function() --[[ Line: 11 ]] --[[ Name: DestroyScript ]]
    Debris:AddItem(script, 0.5);
end;
if not Server or not Server.Parent then
    DestroyScript();
    return;
else
    Seat = Server.Parent;
    Sled = Seat.Parent;
    if not Seat.Parent or not Sled.Parent then
        DestroyScript();
        return;
    else
        Sled.Changed:connect(function(_) --[[ Line: 28 ]]
            if not Sled or not Sled.Parent then
                DestroyScript();
            end;
        end);
        OnKey = function(v1, v2) --[[ Line: 34 ]] --[[ Name: OnKey ]]
            Server:InvokeServer("KeyPress", {
                Key = v1, 
                Down = v2
            });
        end;
        Mouse.KeyDown:connect(function(v3) --[[ Line: 38 ]]
            OnKey(v3, true);
        end);
        Mouse.KeyUp:connect(function(v4) --[[ Line: 41 ]]
            OnKey(v4, false);
        end);
        return;
    end;
end;