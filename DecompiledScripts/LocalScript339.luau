Gui = script.Parent;
MainFrame = Gui:WaitForChild("Frame");
UserInputService = game:GetService("UserInputService");
ServerControl = Gui:WaitForChild("ServerControl").Value;
ClientControl = Gui:WaitForChild("ClientControl").Value;
SpecialServerControl = Gui:FindFirstChild("SpecialServerControl");
SpecialClientControl = Gui:FindFirstChild("SpecialClientControl");
NoteFrame = MainFrame:WaitForChild("NoteFrame");
TabsFrame = NoteFrame:WaitForChild("Tabs");
Sharpen = TabsFrame:WaitForChild("Sharpen");
Help = TabsFrame:WaitForChild("Help");
ButtonsFrame = NoteFrame:WaitForChild("Buttons");
Buttons = {
    Chords = {
        Tab = TabsFrame:WaitForChild("Chords"), 
        Frame = ButtonsFrame:WaitForChild("Chords")
    }, 
    Pitch = {
        Tab = TabsFrame:WaitForChild("PitchControl"), 
        Frame = ButtonsFrame:WaitForChild("Pitches")
    }
};
ScrollerBackground = NoteFrame:WaitForChild("ScrollerBackground");
SpecialFrame = MainFrame:WaitForChild("SpecialFrame");
Buttons.Chords.Tab.Visible = #Buttons.Chords.Frame:GetChildren() > 0;
Buttons.Pitch.Tab.Visible = #Buttons.Pitch.Frame:GetChildren() > 0;
Buttons.Chords.Frame.Visible = Buttons.Chords.Tab.Visible;
Buttons.Pitch.Frame.Visible = Buttons.Pitch.Tab.Visible and not Buttons.Chords.Frame.Visible;
NoteFrame.Visible = UserInputService.TouchEnabled;
SetScrollerWidth = function() --[[ Line: 39 ]] --[[ Name: SetScrollerWidth ]]
    local function v5(v0) --[[ Line: 40 ]] --[[ Name: GetWidth ]]
        local v1 = 0;
        for _, v3 in pairs(v0:GetChildren()) do
            if v3:IsA("GuiObject") then
                local v4 = v3.Position.X.Offset + v3.Size.X.Offset;
                if v1 < v4 then
                    v1 = v4;
                end;
            end;
        end;
        return v1;
    end;
    for _, v7 in pairs(Buttons) do
        if v7.Frame.Visible then
            local v8 = {};
            for _, v10 in pairs(v7.Frame:GetChildren()) do
                if v10:IsA("GuiObject") then
                    table.insert(v8, v10);
                end;
            end;
            local v11 = 0;
            for _, v13 in pairs(v8) do
                v13.Position = UDim2.new(0, v11, 0, 0);
                v11 = v13.Position.X.Offset + v13.Size.X.Offset;
            end;
            local v14 = v5(v7.Frame);
            ButtonsFrame.CanvasSize = UDim2.new(0, v14, 0, 0);
            ScrollerBackground.Visible = SpecialFrame.Visible or ButtonsFrame.AbsoluteSize.X < v14;
            if v14 < ButtonsFrame.AbsoluteSize.X then
                local v15 = (ButtonsFrame.AbsoluteSize.X - v14) / 2;
                for _, v17 in pairs(v8) do
                    v17.Position = UDim2.new(0, v17.Position.X.Offset + v15, 0, 0);
                end;
            end;
        end;
    end;
end;
for _, v19 in pairs(Buttons) do
    v19.Tab.MouseButton1Down:connect(function() --[[ Line: 80 ]]
        -- upvalues: v19 (copy)
        for _, v21 in pairs(Buttons) do
            v21.Frame.Visible = v21 == v19;
            SetScrollerWidth();
        end;
    end);
    for _, v23 in pairs(v19.Frame:GetChildren()) do
        if v23:IsA("GuiButton") then
            v23.MouseButton1Click:connect(function() --[[ Line: 88 ]]
                -- upvalues: v23 (copy)
                ServerControl:InvokeServer("KeyPressed", {
                    Key = v23.Name, 
                    Down = true
                });
                if SpecialClientControl then
                    SpecialClientControl:Invoke("KeyPress", {
                        Key = v23.Name, 
                        Down = true
                    });
                end;
            end);
        end;
    end;
end;
Sharpen.Selected = false;
Sharpen.BackgroundTransparency = 0.5;
Sharpen.MouseButton1Down:connect(function() --[[ Line: 100 ]]
    Sharpen.Selected = not Sharpen.Selected;
    Sharpen.BackgroundTransparency = Sharpen.Selected and 0.25 or 0.5;
    ServerControl:InvokeServer("KeyPress", {
        Key = Enum.KeyCode.LeftShift.Name, 
        Down = Sharpen.Selected
    });
end);
SetScrollerWidth();