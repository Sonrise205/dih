Debris = game:GetService("Debris");
Gui = script.Parent;
Frame = Gui.Frame;
Input = Frame.TextBox;
Button = Frame.TextButton;
ServerConnection = Gui:WaitForChild("ServerConnection").Value;
Tool = Gui:WaitForChild("Tool").Value;
Disabled = false;
Button.MouseButton1Click:connect(function() --[[ Line: 16 ]]
    if Disabled then
        return;
    else
        Disabled = true;
        ServerConnection:InvokeServer("PlaySong", {
            Input = Input.Text
        });
        Gui:Destroy();
        return;
    end;
end);
Tool.Changed:connect(function(v0) --[[ Line: 25 ]]
    if v0 == "Parent" then
        Debris:AddItem(Gui, 0.5);
    end;
end);