Gui = script.Parent;
MainFrame = Gui:WaitForChild("Frame");
SpecialFrame = MainFrame:WaitForChild("SpecialFrame");
Play = SpecialFrame:WaitForChild("Play");
UserInputService = game:GetService("UserInputService");
SpecialModule = require(script:WaitForChild("Special"));
Tool = Gui:WaitForChild("Tool").Value;
ServerControl = Gui:WaitForChild("ServerControl").Value;
ClientControl = Gui:WaitForChild("ClientControl").Value;
SpecialServerControl = Gui:WaitForChild("SpecialServerControl");
SpecialClientControl = Gui:WaitForChild("SpecialClientControl");
InvokeServer = function(v0, v1, v2) --[[ Line: 18 ]] --[[ Name: InvokeServer ]]
    local v3 = nil;
    pcall(function() --[[ Line: 20 ]]
        -- upvalues: v3 (ref), v0 (copy), v1 (copy), v2 (copy)
        v3 = v0:InvokeServer(v1, v2);
    end);
    return v3;
end;
PlaySpecial = function() --[[ Line: 26 ]] --[[ Name: PlaySpecial ]]
    if InvokeServer(ServerControl, "IsPlaying") then
        local v4 = SpecialModule.ToggleEnabled("Start");
        if v4 then
            InvokeServer(ServerControl, "SpecialCompleted", {
                Success = Data.SpecialEnabled.AcceptedRatio <= v4, 
                SuccessRatio = v4
            });
        end;
    end;
end;
KeyPressed = function(v5, v6) --[[ Line: 36 ]] --[[ Name: KeyPressed ]]
    InvokeServer(ServerControl, "KeyPressed", {
        Key = v5, 
        Down = v6
    });
    if v6 then
        SpecialModule.ToggleEnabled(v5);
        if v5 == "LeftControl" or v5 == "RightControl" then
            PlaySpecial();
        end;
    end;
end;
Equipped = function(_) --[[ Line: 46 ]] --[[ Name: Equipped ]]
    for _, v9 in pairs({
        KeyDown, 
        KeyUp
    }) do
        if v9 then
            v9:disconnect();
        end;
    end;
    KeyDown = UserInputService.InputBegan:connect(function(v10) --[[ Line: 52 ]]
        local l_UserInputType_0 = v10.UserInputType;
        local l_KeyCode_0 = v10.KeyCode;
        if l_UserInputType_0 == Enum.UserInputType.Keyboard then
            KeyPressed(l_KeyCode_0.Name, true);
        end;
    end);
    KeyUp = UserInputService.InputEnded:connect(function(v13) --[[ Line: 59 ]]
        local l_UserInputType_1 = v13.UserInputType;
        local l_KeyCode_1 = v13.KeyCode;
        if l_UserInputType_1 == Enum.UserInputType.Keyboard then
            KeyPressed(l_KeyCode_1.Name, false);
        end;
    end);
end;
SpecialModule = SpecialModule({
    Gui = Gui
});
Data = InvokeServer(SpecialServerControl, "GetData");
SpecialModule.SetData(Data);
SpecialModule.SetupNoteString();
OnClientInvoke = function(v16, v17) --[[ Line: 75 ]] --[[ Name: OnClientInvoke ]]
    if v16 == "ResetNoteGui" then
        SpecialModule.EndRiff();
        return;
    else
        if v16 == "KeyPress" and v17 then
            local l_Key_0 = v17.Key;
            local l_Down_0 = v17.Down;
            KeyPressed(l_Key_0, l_Down_0);
        end;
        return;
    end;
end;
SpecialClientControl.OnInvoke = OnClientInvoke;
Tool.Equipped:connect(Equipped);
Play.MouseButton1Click:connect(function() --[[ Line: 89 ]]
    PlaySpecial();
end);