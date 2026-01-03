Players = game:GetService("Players");
Debris = game:GetService("Debris");
NoteLength = {
    Min = 2, 
    Max = 8
};
Rate = 0.016666666666666666;
ManageSpecial = function(v0) --[[ Line: 10 ]] --[[ Name: ManageSpecial ]]
    local l_Gui_0 = v0.Gui;
    if not l_Gui_0 then
        return;
    else
        v0.Speed = v0.SpecialEnabled and v0.SpecialEnabled.Speed or 1;
        local l_Frame_0 = l_Gui_0.Frame;
        local l_Templates_0 = l_Frame_0.Templates;
        local l_SpecialFrame_0 = l_Frame_0.SpecialFrame;
        local l_SpecialButtonTemplate_0 = l_Templates_0.SpecialButtonTemplate;
        local l_Marker_0 = l_SpecialFrame_0.Frame.Marker;
        local v7 = {};
        local v8 = {};
        local v9 = false;
        local v10 = nil;
        local v11 = nil;
        local function v15() --[[ Line: 31 ]] --[[ Name: MakeNote ]]
            -- upvalues: v7 (ref), l_SpecialButtonTemplate_0 (copy)
            local _ = {};
            local v13 = v7[math.random(#v7)];
            local v14 = l_SpecialButtonTemplate_0:Clone();
            v14.Text = string.upper(v13);
            v14.Visible = true;
            return {
                Frame = v14:Clone(), 
                Key = v13, 
                Hit = false, 
                Missed = false
            };
        end;
        local function v22() --[[ Line: 46 ]] --[[ Name: SetupNoteString ]]
            -- upvalues: v9 (ref), v8 (ref), v10 (ref), v11 (ref), l_SpecialFrame_0 (copy), v15 (copy), l_Marker_0 (copy)
            v9 = false;
            v8 = {};
            local v16 = math.random(NoteLength.Min, NoteLength.Max);
            v10 = nil;
            v11 = nil;
            for _, v18 in pairs(l_SpecialFrame_0.Frame:GetChildren()) do
                if v18:IsA("GuiButton") then
                    v18:Destroy();
                end;
            end;
            for _ = 1, v16 do
                local v20 = v15();
                local v21 = math.random(5, 30);
                v20.Frame.Position = UDim2.new(0, (v11 and v11.Frame.Position.X.Offset + v20.Frame.Size.X.Offset or l_Marker_0.Position.X.Offset + l_Marker_0.Size.X.Offset) + v21, 0, 0);
                v20.Frame.Visible = true;
                v20.Frame.Default.Visible = true;
                v10 = not v10 and v20 or v10;
                v11 = v20;
                v20.Frame.Parent = l_SpecialFrame_0.Frame;
                table.insert(v8, v20);
            end;
        end;
        local function v27(v23, v24) --[[ Line: 70 ]] --[[ Name: MarkFrame ]]
            -- upvalues: l_Gui_0 (copy), l_Marker_0 (copy)
            if not v23.Missed then
                local _ = l_Gui_0;
                local l_Frame_1 = v23.Frame;
                if l_Marker_0.Position.X.Offset + l_Marker_0.Size.X.Offset / 2 >= l_Frame_1.Position.X.Offset and l_Marker_0.Position.X.Offset + l_Marker_0.Size.X.Offset / 2 < l_Frame_1.Position.X.Offset + l_Frame_1.Size.X.Offset then
                    if v24 then
                        if v24 == v23.Key then
                            v23.Hit = true;
                        else
                            v23.Hit = false;
                            v23.Missed = true;
                        end;
                    end;
                elseif l_Marker_0.Position.X.Offset + l_Marker_0.Size.X.Offset / 2 >= l_Frame_1.Position.X.Offset and (v24 and v24 ~= v23.Key or l_Marker_0.Position.X.Offset > l_Frame_1.Position.X.Offset + l_Frame_1.Size.X.Offset) then
                    v23.Missed = true;
                end;
                if v23.Hit then
                    v23.Frame.Success.Visible = true;
                    return;
                elseif v23.Missed then
                    v23.Frame.Miss.Visible = true;
                end;
            end;
        end;
        local function v44(v28, _) --[[ Line: 95 ]] --[[ Name: ToggleEnabled ]]
            -- upvalues: v9 (ref), v10 (ref), v11 (ref), l_Gui_0 (copy), v8 (ref), v0 (copy), v27 (copy), v22 (copy), v7 (ref)
            if not v9 and v28 == "Start" then
                v9 = true;
                local _ = v10.Frame.Position.X.Offset + (v11.Frame.Position.X.Offset + v11.Frame.Size.X.Offset);
                while v9 and l_Gui_0 and l_Gui_0.Parent and v11.Frame.Position.X.Offset + v11.Frame.Size.X.Offset > 0 do
                    for _, v32 in pairs(v8) do
                        local l_Frame_2 = v32.Frame;
                        l_Frame_2.Position = l_Frame_2.Position - UDim2.new(0, 2 * v0.Speed, 0, 0);
                        v27(v32, nil);
                    end;
                    wait(Rate);
                end;
                local v34 = nil;
                if l_Gui_0 and l_Gui_0.Parent and v9 then
                    local v35 = {
                        Success = 0, 
                        Missed = 0
                    };
                    for _, v37 in pairs(v8) do
                        local v38 = v37.Hit and "Success" or "Missed";
                        v35[v38] = v35[v38] + 1;
                    end;
                    v34 = v35.Success / #v8;
                end;
                v22();
                v9 = false;
                return v34;
            else
                if v9 then
                    local v39 = false;
                    for _, v41 in pairs(v7) do
                        if string.lower(v41) == string.lower(v28) then
                            v39 = true;
                        end;
                    end;
                    if not v39 then
                        return;
                    else
                        for _, v43 in pairs(v8) do
                            v27(v43, v28);
                        end;
                    end;
                end;
                return;
            end;
        end;
        local function v45() --[[ Line: 140 ]] --[[ Name: EndRiff ]]
            -- upvalues: v9 (ref)
            v9 = false;
        end;
        local function v49(v46) --[[ Line: 144 ]] --[[ Name: SetData ]]
            -- upvalues: v7 (ref), v0 (copy)
            if v46.KeyData then
                v7 = {};
                for _, v48 in pairs(v46.KeyData.Chords) do
                    table.insert(v7, v48.Key);
                end;
            end;
            if v46.SpecialEnabled.Speed then
                v0.Speed = v46.SpecialEnabled.Speed;
            end;
        end;
        return {
            SetupNoteString = v22, 
            EndRiff = v45, 
            ToggleEnabled = v44, 
            SetData = v49
        };
    end;
end;
return ManageSpecial;