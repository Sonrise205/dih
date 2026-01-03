local v0 = {};
local function _(v1, v2, v3, v4, v5, v6) --[[ Line: 3 ]] --[[ Name: ScopedConnect ]]
    local v7 = nil;
    local function v8() --[[ Line: 7 ]]
        -- upvalues: v1 (copy), v7 (ref), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy)
        if game:IsAncestorOf(v1) then
            if not v7 then
                v7 = v2[v3]:connect(v4);
                if v5 then
                    v5();
                    return;
                end;
            end;
        elseif v7 then
            v7:disconnect();
            if v6 then
                v6();
            end;
        end;
    end;
    local v9 = v1.AncestryChanged:connect(v8);
    v8();
    return v9;
end;
local function _(v11) --[[ Line: 32 ]] --[[ Name: getLayerCollectorAncestor ]]
    local l_v11_0 = v11;
    while l_v11_0 and not l_v11_0:IsA("LayerCollector") do
        l_v11_0 = l_v11_0.Parent;
    end;
    return l_v11_0;
end;
local function v26(v14, v15, v16, v17) --[[ Line: 40 ]] --[[ Name: CreateButtons ]]
    local v18 = 1;
    local v19 = {};
    for _, v21 in ipairs(v15) do
        local l_TextButton_0 = Instance.new("TextButton");
        l_TextButton_0.Name = "Button" .. v18;
        l_TextButton_0.Font = Enum.Font.Arial;
        l_TextButton_0.FontSize = Enum.FontSize.Size18;
        l_TextButton_0.AutoButtonColor = true;
        l_TextButton_0.Modal = true;
        if v21.Style then
            l_TextButton_0.Style = v21.Style;
        else
            l_TextButton_0.Style = Enum.ButtonStyle.RobloxButton;
        end;
        if v21.ZIndex then
            l_TextButton_0.ZIndex = v21.ZIndex;
        end;
        l_TextButton_0.Text = v21.Text;
        l_TextButton_0.TextColor3 = Color3.new(1, 1, 1);
        l_TextButton_0.MouseButton1Click:connect(v21.Function);
        l_TextButton_0.Parent = v14;
        v19[v18] = l_TextButton_0;
        v18 = v18 + 1;
    end;
    local v23 = v18 - 1;
    if v23 == 1 then
        v14.Button1.Position = UDim2.new(0.35, 0, v16.Scale, v16.Offset);
        v14.Button1.Size = UDim2.new(0.4, 0, v17.Scale, v17.Offset);
        return;
    elseif v23 == 2 then
        v14.Button1.Position = UDim2.new(0.1, 0, v16.Scale, v16.Offset);
        v14.Button1.Size = UDim2.new(0.26666666666666666, 0, v17.Scale, v17.Offset);
        v14.Button2.Position = UDim2.new(0.55, 0, v16.Scale, v16.Offset);
        v14.Button2.Size = UDim2.new(0.35, 0, v17.Scale, v17.Offset);
        return;
    else
        if v23 >= 3 then
            local v24 = 0.1 / v23;
            local v25 = 0.9 / v23;
            v18 = 1;
            while v18 <= v23 do
                v19[v18].Position = UDim2.new(v24 * v18 + (v18 - 1) * v25, 0, v16.Scale, v16.Offset);
                v19[v18].Size = UDim2.new(v25, 0, v17.Scale, v17.Offset);
                v18 = v18 + 1;
            end;
        end;
        return;
    end;
end;
local function v37(v27, v28, v29, v30, v31) --[[ Line: 90 ]] --[[ Name: setSliderPos ]]
    local v32 = v31 - 1;
    local v33, v34 = math.modf(math.min(1, (math.max(0, (v27 - v30.AbsolutePosition.X) / v30.AbsoluteSize.X))) * v32);
    if v34 > 0.5 then
        v33 = v33 + 1;
    end;
    local v35 = v33 / v32;
    local v36 = math.ceil(v35 * v32);
    if v29.Value ~= v36 + 1 then
        v29.Value = v36 + 1;
        v28.Position = UDim2.new(v35, -v28.AbsoluteSize.X / 2, v28.Position.Y.Scale, v28.Position.Y.Offset);
    end;
end;
local function _(v38) --[[ Line: 108 ]] --[[ Name: cancelSlide ]]
    v38.Visible = false;
end;
v0.CreateStyledMessageDialog = function(v40, v41, v42, v43) --[[ Line: 112 ]]
    -- upvalues: v0 (copy), v26 (copy)
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Size = UDim2.new(0.5, 0, 0, 165);
    l_Frame_0.Position = UDim2.new(0.25, 0, 0.5, -72.5);
    l_Frame_0.Name = "MessageDialog";
    l_Frame_0.Active = true;
    l_Frame_0.Style = Enum.FrameStyle.RobloxRound;
    local l_ImageLabel_0 = Instance.new("ImageLabel");
    l_ImageLabel_0.Name = "StyleImage";
    l_ImageLabel_0.BackgroundTransparency = 1;
    l_ImageLabel_0.Position = UDim2.new(0, 5, 0, 15);
    if v42 == "error" or v42 == "Error" then
        l_ImageLabel_0.Size = UDim2.new(0, 71, 0, 71);
        l_ImageLabel_0.Image = "https://www.roblox.com/asset/?id=42565285";
    elseif v42 == "notify" or v42 == "Notify" then
        l_ImageLabel_0.Size = UDim2.new(0, 71, 0, 71);
        l_ImageLabel_0.Image = "https://www.roblox.com/asset/?id=42604978";
    elseif v42 == "confirm" or v42 == "Confirm" then
        l_ImageLabel_0.Size = UDim2.new(0, 74, 0, 76);
        l_ImageLabel_0.Image = "https://www.roblox.com/asset/?id=42557901";
    else
        return v0.CreateMessageDialog(v40, v41, v43);
    end;
    l_ImageLabel_0.Parent = l_Frame_0;
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "Title";
    l_TextLabel_0.Text = v40;
    l_TextLabel_0.TextStrokeTransparency = 0;
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667);
    l_TextLabel_0.Position = UDim2.new(0, 80, 0, 0);
    l_TextLabel_0.Size = UDim2.new(1, -80, 0, 40);
    l_TextLabel_0.Font = Enum.Font.ArialBold;
    l_TextLabel_0.FontSize = Enum.FontSize.Size36;
    l_TextLabel_0.TextXAlignment = Enum.TextXAlignment.Center;
    l_TextLabel_0.TextYAlignment = Enum.TextYAlignment.Center;
    l_TextLabel_0.Parent = l_Frame_0;
    local l_TextLabel_1 = Instance.new("TextLabel");
    l_TextLabel_1.Name = "Message";
    l_TextLabel_1.Text = v41;
    l_TextLabel_1.TextStrokeTransparency = 0;
    l_TextLabel_1.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667);
    l_TextLabel_1.Position = UDim2.new(0.025, 80, 0, 45);
    l_TextLabel_1.Size = UDim2.new(0.95, -80, 0, 55);
    l_TextLabel_1.BackgroundTransparency = 1;
    l_TextLabel_1.Font = Enum.Font.Arial;
    l_TextLabel_1.FontSize = Enum.FontSize.Size18;
    l_TextLabel_1.TextWrap = true;
    l_TextLabel_1.TextXAlignment = Enum.TextXAlignment.Left;
    l_TextLabel_1.TextYAlignment = Enum.TextYAlignment.Top;
    l_TextLabel_1.Parent = l_Frame_0;
    v26(l_Frame_0, v43, UDim.new(0, 105), UDim.new(0, 40));
    return l_Frame_0;
end;
v0.CreateMessageDialog = function(v48, v49, v50) --[[ Line: 172 ]]
    -- upvalues: v26 (copy)
    local l_Frame_1 = Instance.new("Frame");
    l_Frame_1.Size = UDim2.new(0.5, 0, 0.5, 0);
    l_Frame_1.Position = UDim2.new(0.25, 0, 0.25, 0);
    l_Frame_1.Name = "MessageDialog";
    l_Frame_1.Active = true;
    l_Frame_1.Style = Enum.FrameStyle.RobloxRound;
    local l_TextLabel_2 = Instance.new("TextLabel");
    l_TextLabel_2.Name = "Title";
    l_TextLabel_2.Text = v48;
    l_TextLabel_2.BackgroundTransparency = 1;
    l_TextLabel_2.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667);
    l_TextLabel_2.Position = UDim2.new(0, 0, 0, 0);
    l_TextLabel_2.Size = UDim2.new(1, 0, 0.15, 0);
    l_TextLabel_2.Font = Enum.Font.ArialBold;
    l_TextLabel_2.FontSize = Enum.FontSize.Size36;
    l_TextLabel_2.TextXAlignment = Enum.TextXAlignment.Center;
    l_TextLabel_2.TextYAlignment = Enum.TextYAlignment.Center;
    l_TextLabel_2.Parent = l_Frame_1;
    local l_TextLabel_3 = Instance.new("TextLabel");
    l_TextLabel_3.Name = "Message";
    l_TextLabel_3.Text = v49;
    l_TextLabel_3.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667);
    l_TextLabel_3.Position = UDim2.new(0.025, 0, 0.175, 0);
    l_TextLabel_3.Size = UDim2.new(0.95, 0, 0.55, 0);
    l_TextLabel_3.BackgroundTransparency = 1;
    l_TextLabel_3.Font = Enum.Font.Arial;
    l_TextLabel_3.FontSize = Enum.FontSize.Size18;
    l_TextLabel_3.TextWrap = true;
    l_TextLabel_3.TextXAlignment = Enum.TextXAlignment.Left;
    l_TextLabel_3.TextYAlignment = Enum.TextYAlignment.Top;
    l_TextLabel_3.Parent = l_Frame_1;
    v26(l_Frame_1, v50, UDim.new(0.8, 0), UDim.new(0.15, 0));
    return l_Frame_1;
end;
v0.CreateScrollingDropDownMenu = function(v54, v55, v56, v57) --[[ Line: 214 ]]
    local v58 = 0;
    if type(v57) == "number" then
        v58 = v57;
    end;
    local v59 = {};
    local v60 = nil;
    local l_Frame_2 = Instance.new("Frame");
    l_Frame_2.Name = "DropDownMenuFrame";
    l_Frame_2.Size = v55;
    l_Frame_2.Position = v56;
    l_Frame_2.BackgroundTransparency = 1;
    v59.Frame = l_Frame_2;
    local l_TextButton_1 = Instance.new("TextButton");
    l_TextButton_1.Name = "CurrentSelectionName";
    l_TextButton_1.Size = UDim2.new(1, 0, 1, 0);
    l_TextButton_1.BackgroundTransparency = 1;
    l_TextButton_1.Font = Enum.Font.SourceSansBold;
    l_TextButton_1.FontSize = Enum.FontSize.Size18;
    l_TextButton_1.TextXAlignment = Enum.TextXAlignment.Left;
    l_TextButton_1.TextYAlignment = Enum.TextYAlignment.Center;
    l_TextButton_1.TextColor3 = Color3.new(0.5, 0.5, 0.5);
    l_TextButton_1.TextWrap = true;
    l_TextButton_1.ZIndex = v58;
    l_TextButton_1.Style = Enum.ButtonStyle.RobloxRoundDropdownButton;
    l_TextButton_1.Text = "Choose One";
    l_TextButton_1.Parent = l_Frame_2;
    v59.CurrentSelectionButton = l_TextButton_1;
    local l_ImageLabel_1 = Instance.new("ImageLabel");
    l_ImageLabel_1.Name = "DropDownIcon";
    l_ImageLabel_1.Size = UDim2.new(0, 16, 0, 12);
    l_ImageLabel_1.Position = UDim2.new(1, -17, 0.5, -6);
    l_ImageLabel_1.Image = "rbxasset://textures/ui/dropdown_arrow.png";
    l_ImageLabel_1.BackgroundTransparency = 1;
    l_ImageLabel_1.ZIndex = v58;
    l_ImageLabel_1.Parent = l_TextButton_1;
    local v64 = nil;
    local v65 = nil;
    local v66 = 0;
    local v67 = false;
    local function v68() --[[ Line: 262 ]] --[[ Name: onEntrySelected ]]
        -- upvalues: l_ImageLabel_1 (copy), v65 (ref), l_TextButton_1 (copy), v64 (ref), v67 (ref)
        l_ImageLabel_1.Rotation = 0;
        v65:TweenSize(UDim2.new(1, 0, 0, l_TextButton_1.AbsoluteSize.y), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 0.15, true);
        v64.ScrollBarThickness = 0;
        v64:TweenSize(UDim2.new(1, -16, 0, 24), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 0.15, true, function() --[[ Line: 267 ]]
            -- upvalues: v67 (ref), v64 (ref), v65 (ref)
            if not v67 then
                v64.Visible = false;
                v65.Visible = false;
            end;
        end);
        v67 = false;
    end;
    l_TextButton_1.MouseButton1Click:connect(function() --[[ Line: 276 ]]
        -- upvalues: l_TextButton_1 (copy), v60 (ref), v67 (ref), v68 (copy), l_ImageLabel_1 (copy), v64 (ref), v65 (ref), v66 (ref)
        if not l_TextButton_1.Active or #v60 == 0 then
            return;
        elseif v67 then
            v68();
            return;
        else
            v67 = true;
            l_ImageLabel_1.Rotation = 180;
            if v64 then
                v64.Visible = true;
            end;
            if v65 then
                v65.Visible = true;
            end;
            if v65 then
                v65:TweenSize(UDim2.new(1, 0, 0, v66 * 24 + 8), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 0.15, true);
            end;
            if v64 then
                v64:TweenSize(UDim2.new(1, -16, 0, v66 * 24), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 0.15, true, function() --[[ Line: 292 ]]
                    -- upvalues: v64 (ref)
                    v64.ScrollBarThickness = 6;
                end);
            end;
            return;
        end;
    end);
    v59.IsOpen = function() --[[ Line: 299 ]]
        -- upvalues: v67 (ref)
        return v67;
    end;
    v59.Close = function() --[[ Line: 303 ]]
        -- upvalues: v68 (copy)
        v68();
    end;
    v59.Reset = function() --[[ Line: 307 ]]
        -- upvalues: v67 (ref), l_ImageLabel_1 (copy), v64 (ref), v65 (ref)
        v67 = false;
        l_ImageLabel_1.Rotation = 0;
        v64.ScrollBarThickness = 0;
        v64.Size = UDim2.new(1, -16, 0, 24);
        v64.Visible = false;
        v65.Visible = false;
    end;
    v59.SetVisible = function(v69) --[[ Line: 316 ]]
        -- upvalues: l_Frame_2 (copy)
        if l_Frame_2 then
            l_Frame_2.Visible = v69;
        end;
    end;
    v59.UpdateZIndex = function(v70) --[[ Line: 322 ]]
        -- upvalues: l_TextButton_1 (copy), l_ImageLabel_1 (copy), v65 (ref), v64 (ref)
        l_TextButton_1.ZIndex = v70;
        l_ImageLabel_1.ZIndex = v70;
        if v65 then
            v65.ZIndex = v70 + 1;
        end;
        if v64 then
            v64.ZIndex = v70 + 2;
            for _, v72 in pairs(v64:GetChildren()) do
                v72.ZIndex = v70 + 4;
            end;
        end;
    end;
    v59.SetActive = function(v73) --[[ Line: 334 ]]
        -- upvalues: l_TextButton_1 (copy)
        l_TextButton_1.Active = v73;
    end;
    v59.SetSelectionText = function(v74) --[[ Line: 338 ]]
        -- upvalues: l_TextButton_1 (copy)
        l_TextButton_1.Text = v74;
    end;
    v59.CreateList = function(v75) --[[ Line: 342 ]]
        -- upvalues: l_TextButton_1 (copy), v64 (ref), v65 (ref), v60 (ref), v66 (ref), v58 (ref), l_Frame_2 (copy), v68 (copy), v54 (copy)
        l_TextButton_1.Text = "Choose One";
        if v64 then
            v64:Destroy();
        end;
        if v65 then
            v65:Destroy();
        end;
        v60 = v75;
        local v76 = #v75;
        v66 = math.min(6, v76);
        local _ = v66 * 24;
        v64 = Instance.new("ScrollingFrame");
        v64.Name = "ListMenu";
        v64.Size = UDim2.new(1, -16, 0, 24);
        v64.Position = UDim2.new(0, 12, 0, 32);
        v64.CanvasSize = UDim2.new(0, 0, 0, v76 * 24);
        v64.BackgroundTransparency = 1;
        v64.BorderSizePixel = 0;
        v64.ZIndex = v58 + 2;
        v64.Visible = false;
        v64.Active = true;
        v64.BottomImage = "rbxasset://textures/ui/scroll-bottom.png";
        v64.MidImage = "rbxasset://textures/ui/scroll-middle.png";
        v64.TopImage = "rbxasset://textures/ui/scroll-top.png";
        v64.ScrollBarThickness = 0;
        v64.Parent = l_Frame_2;
        v65 = Instance.new("TextButton");
        v65.Name = "ScrollingBackground";
        v65.Size = UDim2.new(1, 0, 0, l_TextButton_1.AbsoluteSize.y);
        v65.Position = UDim2.new(0, 0, 0, 28);
        v65.BackgroundColor3 = Color3.new(1, 1, 1);
        v65.Style = Enum.ButtonStyle.RobloxRoundDropdownButton;
        v65.ZIndex = v58 + 1;
        v65.Text = "";
        v65.Visible = false;
        v65.AutoButtonColor = false;
        v65.Parent = l_Frame_2;
        for v78 = 1, v76 do
            local v79 = v75[v78];
            local l_TextButton_2 = Instance.new("TextButton");
            l_TextButton_2.Name = v79;
            l_TextButton_2.Size = UDim2.new(1, 0, 0, 24);
            l_TextButton_2.Position = UDim2.new(0, 0, 0, (v78 - 1) * 24);
            l_TextButton_2.BackgroundTransparency = 0;
            l_TextButton_2.BackgroundColor3 = Color3.new(1, 1, 1);
            l_TextButton_2.BorderSizePixel = 0;
            l_TextButton_2.Font = Enum.Font.SourceSans;
            l_TextButton_2.FontSize = Enum.FontSize.Size18;
            l_TextButton_2.TextColor3 = Color3.new(0.5, 0.5, 0.5);
            l_TextButton_2.TextXAlignment = Enum.TextXAlignment.Left;
            l_TextButton_2.TextYAlignment = Enum.TextYAlignment.Center;
            l_TextButton_2.Text = v79;
            l_TextButton_2.ZIndex = v58 + 4;
            l_TextButton_2.AutoButtonColor = false;
            l_TextButton_2.Parent = v64;
            l_TextButton_2.MouseButton1Click:connect(function() --[[ Line: 399 ]]
                -- upvalues: l_TextButton_1 (ref), l_TextButton_2 (copy), v68 (ref), v54 (ref)
                l_TextButton_1.Text = l_TextButton_2.Text;
                v68();
                l_TextButton_2.Font = Enum.Font.SourceSans;
                l_TextButton_2.TextColor3 = Color3.new(0.5, 0.5, 0.5);
                l_TextButton_2.BackgroundColor3 = Color3.new(1, 1, 1);
                v54(l_TextButton_2.Text);
            end);
            l_TextButton_2.MouseEnter:connect(function() --[[ Line: 408 ]]
                -- upvalues: l_TextButton_2 (copy)
                l_TextButton_2.TextColor3 = Color3.new(1, 1, 1);
                l_TextButton_2.BackgroundColor3 = Color3.new(0.75, 0.75, 0.75);
            end);
            l_TextButton_2.MouseLeave:connect(function() --[[ Line: 412 ]]
                -- upvalues: l_TextButton_2 (copy)
                l_TextButton_2.TextColor3 = Color3.new(0.5, 0.5, 0.5);
                l_TextButton_2.BackgroundColor3 = Color3.new(1, 1, 1);
            end);
        end;
    end;
    return v59;
end;
v0.CreateDropDownMenu = function(v81, v82, v83, v84, v85) --[[ Line: 422 ]]
    local v86 = 0;
    if type(v85) == "number" then
        v86 = v85;
    end;
    local v87 = UDim.new(0, 100);
    local v88 = UDim.new(0, 32);
    local l_Frame_3 = Instance.new("Frame");
    local v90 = Color3.new(1, 1, 1);
    if v84 then
        v90 = Color3.new(0.5, 0.5, 0.5);
    end;
    l_Frame_3.Name = "DropDownMenu";
    l_Frame_3.BackgroundTransparency = 1;
    l_Frame_3.Size = UDim2.new(v87, v88);
    local l_TextButton_3 = Instance.new("TextButton");
    l_TextButton_3.Name = "DropDownMenuButton";
    l_TextButton_3.TextWrap = true;
    l_TextButton_3.TextColor3 = v90;
    l_TextButton_3.Text = "Choose One";
    l_TextButton_3.Font = Enum.Font.ArialBold;
    l_TextButton_3.FontSize = Enum.FontSize.Size18;
    l_TextButton_3.TextXAlignment = Enum.TextXAlignment.Left;
    l_TextButton_3.TextYAlignment = Enum.TextYAlignment.Center;
    l_TextButton_3.BackgroundTransparency = 1;
    l_TextButton_3.AutoButtonColor = true;
    if v84 then
        l_TextButton_3.Style = Enum.ButtonStyle.RobloxRoundDropdownButton;
    else
        l_TextButton_3.Style = Enum.ButtonStyle.RobloxButton;
    end;
    l_TextButton_3.Size = UDim2.new(1, 0, 1, 0);
    l_TextButton_3.Parent = l_Frame_3;
    l_TextButton_3.ZIndex = v86 + 2;
    local l_ImageLabel_2 = Instance.new("ImageLabel");
    l_ImageLabel_2.Name = "Icon";
    l_ImageLabel_2.Active = false;
    if v84 then
        l_ImageLabel_2.Image = "rbxasset://textures/ui/dropdown_arrow.png";
        l_ImageLabel_2.Size = UDim2.new(0, 16, 0, 12);
        l_ImageLabel_2.Position = UDim2.new(1, -17, 0.5, -6);
    else
        l_ImageLabel_2.Image = "https://www.roblox.com/asset/?id=45732894";
        l_ImageLabel_2.Size = UDim2.new(0, 11, 0, 6);
        l_ImageLabel_2.Position = UDim2.new(1, -11, 0.5, -2);
    end;
    l_ImageLabel_2.BackgroundTransparency = 1;
    l_ImageLabel_2.Parent = l_TextButton_3;
    l_ImageLabel_2.ZIndex = v86 + 2;
    local v93 = #v81;
    local v94 = #v81;
    local v95 = false;
    if v94 > 6 then
        v95 = true;
        v94 = 6;
    end;
    local l_TextButton_4 = Instance.new("TextButton");
    l_TextButton_4.Name = "List";
    l_TextButton_4.Text = "";
    l_TextButton_4.BackgroundTransparency = 1;
    if v84 then
        l_TextButton_4.Style = Enum.ButtonStyle.RobloxRoundDropdownButton;
    else
        l_TextButton_4.Style = Enum.ButtonStyle.RobloxButton;
    end;
    l_TextButton_4.Visible = false;
    l_TextButton_4.Active = true;
    l_TextButton_4.Position = UDim2.new(0, 0, 0, 0);
    l_TextButton_4.Size = UDim2.new(1, 0, (v94 + 1) * 0.8, 0);
    l_TextButton_4.Parent = l_Frame_3;
    l_TextButton_4.ZIndex = v86 + 2;
    local l_TextButton_5 = Instance.new("TextButton");
    l_TextButton_5.Name = "ChoiceButton";
    l_TextButton_5.BackgroundTransparency = 1;
    l_TextButton_5.BorderSizePixel = 0;
    l_TextButton_5.Text = "ReplaceMe";
    l_TextButton_5.TextColor3 = v90;
    l_TextButton_5.TextXAlignment = Enum.TextXAlignment.Left;
    l_TextButton_5.TextYAlignment = Enum.TextYAlignment.Center;
    l_TextButton_5.BackgroundColor3 = Color3.new(1, 1, 1);
    l_TextButton_5.Font = Enum.Font.Arial;
    l_TextButton_5.FontSize = Enum.FontSize.Size18;
    if v95 then
        l_TextButton_5.Size = UDim2.new(1, -13, 0.8 / ((v94 + 1) * 0.8), 0);
    else
        l_TextButton_5.Size = UDim2.new(1, 0, 0.8 / ((v94 + 1) * 0.8), 0);
    end;
    l_TextButton_5.TextWrap = true;
    l_TextButton_5.ZIndex = v86 + 2;
    local l_TextButton_6 = Instance.new("TextButton");
    l_TextButton_6.Name = "AreaSoak";
    l_TextButton_6.Text = "";
    l_TextButton_6.BackgroundTransparency = 1;
    l_TextButton_6.Active = true;
    l_TextButton_6.Size = UDim2.new(1, 0, 1, 0);
    l_TextButton_6.Visible = false;
    l_TextButton_6.ZIndex = v86 + 3;
    local v99 = false;
    local v100 = nil;
    local v101 = nil;
    local v102 = 0;
    local function v107(v103) --[[ Line: 535 ]]
        -- upvalues: l_TextButton_4 (copy), v100 (ref), v101 (ref)
        l_TextButton_4.ZIndex = v103 + 1;
        if v100 then
            v100.ZIndex = v103 + 3;
        end;
        if v101 then
            v101.ZIndex = v103 + 3;
        end;
        local l_l_TextButton_4_Children_0 = l_TextButton_4:GetChildren();
        if l_l_TextButton_4_Children_0 then
            for _, v106 in ipairs(l_l_TextButton_4_Children_0) do
                if v106.Name == "ChoiceButton" then
                    v106.ZIndex = v103 + 2;
                elseif v106.Name == "ClickCaptureButton" then
                    v106.ZIndex = v103;
                end;
            end;
        end;
    end;
    local v108 = 1;
    local function v113() --[[ Line: 557 ]]
        -- upvalues: v100 (ref), v108 (ref), v101 (ref), v94 (ref), v93 (copy), l_TextButton_4 (copy), v90 (ref)
        if v100 then
            v100.Active = v108 > 1;
        end;
        if v101 then
            v101.Active = v108 + v94 <= v93;
        end;
        local l_l_TextButton_4_Children_1 = l_TextButton_4:GetChildren();
        if not l_l_TextButton_4_Children_1 then
            return;
        else
            local v110 = 1;
            for _, v112 in ipairs(l_l_TextButton_4_Children_1) do
                if v112.Name == "ChoiceButton" then
                    if v110 < v108 or v108 + v94 <= v110 then
                        v112.Visible = false;
                    else
                        v112.Position = UDim2.new(0, 0, (v110 - v108 + 1) * 0.8 / ((v94 + 1) * 0.8), 0);
                        v112.Visible = true;
                    end;
                    v112.TextColor3 = v90;
                    v112.BackgroundTransparency = 1;
                    v110 = v110 + 1;
                end;
            end;
            return;
        end;
    end;
    local function v114() --[[ Line: 584 ]]
        -- upvalues: v99 (ref), l_TextButton_6 (copy), l_TextButton_3 (copy), l_TextButton_4 (copy), v107 (copy), v86 (ref), v95 (ref), v113 (copy)
        v99 = not v99;
        l_TextButton_6.Visible = not l_TextButton_6.Visible;
        l_TextButton_3.Visible = not v99;
        l_TextButton_4.Visible = v99;
        if v99 then
            v107(v86 + 4);
        else
            v107(v86 + 2);
        end;
        if v95 then
            v113();
        end;
    end;
    l_TextButton_4.MouseButton1Click:connect(v114);
    local function v121(v115) --[[ Line: 601 ]]
        -- upvalues: l_TextButton_4 (copy), v108 (ref), v84 (copy), v90 (ref), l_TextButton_3 (copy), v94 (ref), v93 (copy)
        local v116 = false;
        local l_l_TextButton_4_Children_2 = l_TextButton_4:GetChildren();
        local v118 = 1;
        if l_l_TextButton_4_Children_2 then
            for _, v120 in ipairs(l_l_TextButton_4_Children_2) do
                if v120.Name == "ChoiceButton" then
                    if v120.Text == v115 then
                        v120.Font = Enum.Font.ArialBold;
                        v116 = true;
                        v108 = v118;
                        if v84 then
                            v120.TextColor3 = Color3.new(0.35294117647058826, 0.5568627450980392, 0.9137254901960784);
                        end;
                    else
                        v120.Font = Enum.Font.Arial;
                        if v84 then
                            v120.TextColor3 = v90;
                        end;
                    end;
                    v118 = v118 + 1;
                end;
            end;
        end;
        if not v115 then
            l_TextButton_3.Text = "Choose One";
            v108 = 1;
            return;
        else
            if not v116 then
                error("Invalid Selection Update -- " .. v115);
            end;
            if v108 + v94 > v93 + 1 then
                v108 = v93 - v94 + 1;
            end;
            l_TextButton_3.Text = v115;
            return;
        end;
    end;
    local function _() --[[ Line: 641 ]] --[[ Name: scrollDown ]]
        -- upvalues: v108 (ref), v94 (ref), v93 (copy), v113 (copy)
        if v108 + v94 <= v93 then
            v108 = v108 + 1;
            v113();
            return true;
        else
            return false;
        end;
    end;
    local function _() --[[ Line: 649 ]] --[[ Name: scrollUp ]]
        -- upvalues: v108 (ref), v113 (copy)
        if v108 > 1 then
            v108 = v108 - 1;
            v113();
            return true;
        else
            return false;
        end;
    end;
    if v95 then
        v100 = Instance.new("ImageButton");
        v100.Name = "ScrollUpButton";
        v100.BackgroundTransparency = 1;
        v100.Image = "rbxasset://textures/ui/scrollbuttonUp.png";
        v100.Size = UDim2.new(0, 17, 0, 17);
        v100.Position = UDim2.new(1, -11, 0.8 / ((v94 + 1) * 0.8), 0);
        v100.MouseButton1Click:connect(function() --[[ Line: 667 ]]
            -- upvalues: v102 (ref)
            v102 = v102 + 1;
        end);
        v100.MouseLeave:connect(function() --[[ Line: 671 ]]
            -- upvalues: v102 (ref)
            v102 = v102 + 1;
        end);
        v100.MouseButton1Down:connect(function() --[[ Line: 675 ]]
            -- upvalues: v102 (ref), v108 (ref), v113 (copy)
            v102 = v102 + 1;
            if v108 > 1 then
                v108 = v108 - 1;
                v113();
            end;
            local l_v102_0 = v102;
            wait(0.5);
            while l_v102_0 == v102 do
                local v125;
                if v108 > 1 then
                    v108 = v108 - 1;
                    v113();
                    v125 = true;
                else
                    v125 = false;
                end;
                if v125 ~= false then
                    wait(0.1);
                else
                    break;
                end;
            end;
        end);
        v100.Parent = l_TextButton_4;
        v101 = Instance.new("ImageButton");
        v101.Name = "ScrollDownButton";
        v101.BackgroundTransparency = 1;
        v101.Image = "rbxasset://textures/ui/scrollbuttonDown.png";
        v101.Size = UDim2.new(0, 17, 0, 17);
        v101.Position = UDim2.new(1, -11, 1, -11);
        v101.Parent = l_TextButton_4;
        v101.MouseButton1Click:connect(function() --[[ Line: 699 ]]
            -- upvalues: v102 (ref)
            v102 = v102 + 1;
        end);
        v101.MouseLeave:connect(function() --[[ Line: 703 ]]
            -- upvalues: v102 (ref)
            v102 = v102 + 1;
        end);
        v101.MouseButton1Down:connect(function() --[[ Line: 707 ]]
            -- upvalues: v102 (ref), v108 (ref), v94 (ref), v93 (copy), v113 (copy)
            v102 = v102 + 1;
            if v108 + v94 <= v93 then
                v108 = v108 + 1;
                v113();
            end;
            local l_v102_1 = v102;
            wait(0.5);
            while l_v102_1 == v102 do
                local v127;
                if v108 + v94 <= v93 then
                    v108 = v108 + 1;
                    v113();
                    v127 = true;
                else
                    v127 = false;
                end;
                if v127 ~= false then
                    wait(0.1);
                else
                    break;
                end;
            end;
        end);
        local l_ImageLabel_3 = Instance.new("ImageLabel");
        l_ImageLabel_3.Name = "ScrollBar";
        l_ImageLabel_3.Image = "rbxasset://textures/ui/scrollbar.png";
        l_ImageLabel_3.BackgroundTransparency = 1;
        l_ImageLabel_3.Size = UDim2.new(0, 18, v94 * 0.8 / ((v94 + 1) * 0.8), -32);
        l_ImageLabel_3.Position = UDim2.new(1, -11, 0.8 / ((v94 + 1) * 0.8), 19);
        l_ImageLabel_3.Parent = l_TextButton_4;
    end;
    for _, v130 in ipairs(v81) do
        local v131 = l_TextButton_5:clone();
        if v83 then
            v131.RobloxLocked = true;
        end;
        v131.Text = v130;
        v131.Parent = l_TextButton_4;
        if v84 then
            v131.TextColor3 = v90;
        end;
        v131.MouseButton1Click:connect(function() --[[ Line: 742 ]]
            -- upvalues: v84 (copy), v131 (copy), v121 (copy), v130 (copy), v82 (copy), v99 (ref), l_TextButton_6 (copy), l_TextButton_3 (copy), l_TextButton_4 (copy), v107 (copy), v86 (ref), v95 (ref), v113 (copy)
            if not v84 then
                v131.TextColor3 = Color3.new(1, 1, 1);
            end;
            v131.BackgroundTransparency = 1;
            v121(v130);
            v82(v130);
            v99 = not v99;
            l_TextButton_6.Visible = not l_TextButton_6.Visible;
            l_TextButton_3.Visible = not v99;
            l_TextButton_4.Visible = v99;
            if v99 then
                v107(v86 + 4);
            else
                v107(v86 + 2);
            end;
            if v95 then
                v113();
            end;
        end);
        v131.MouseEnter:connect(function() --[[ Line: 754 ]]
            -- upvalues: v84 (copy), v131 (copy)
            if not v84 then
                v131.TextColor3 = Color3.new(0, 0, 0);
            end;
            v131.BackgroundTransparency = 0;
        end);
        v131.MouseLeave:connect(function() --[[ Line: 762 ]]
            -- upvalues: v84 (copy), v131 (copy)
            if not v84 then
                v131.TextColor3 = Color3.new(1, 1, 1);
            end;
            v131.BackgroundTransparency = 1;
        end);
    end;
    v113();
    l_Frame_3.AncestryChanged:connect(function(_, v133) --[[ Line: 774 ]]
        -- upvalues: l_TextButton_6 (copy), l_Frame_3 (copy)
        if v133 == nil then
            l_TextButton_6.Parent = nil;
            return;
        else
            local l_l_TextButton_6_0 = l_TextButton_6;
            local l_l_Frame_3_0 = l_Frame_3;
            while l_l_Frame_3_0 and not l_l_Frame_3_0:IsA("LayerCollector") do
                l_l_Frame_3_0 = l_l_Frame_3_0.Parent;
            end;
            l_l_TextButton_6_0.Parent = l_l_Frame_3_0;
            return;
        end;
    end);
    l_TextButton_3.MouseButton1Click:connect(v114);
    l_TextButton_6.MouseButton1Click:connect(v114);
    return l_Frame_3, v121;
end;
v0.CreatePropertyDropDownMenu = function(v136, v137, v138) --[[ Line: 787 ]]
    -- upvalues: v0 (copy)
    local l_v138_EnumItems_0 = v138:GetEnumItems();
    local v140 = {};
    local v141 = {};
    for v142, v143 in ipairs(l_v138_EnumItems_0) do
        v140[v142] = v143.Name;
        v141[v143.Name] = v143;
    end;
    local v144 = nil;
    local v145 = nil;
    local v147, v148 = v0.CreateDropDownMenu(v140, function(v146) --[[ Line: 799 ]]
        -- upvalues: v136 (copy), v137 (copy), v141 (copy)
        v136[v137] = v141[v146];
    end);
    v144 = v147;
    v145 = v148;
    v147 = v144;
    v148 = function(v149) --[[ Line: 802 ]]
        -- upvalues: v137 (copy), v145 (ref), v136 (copy)
        if v149 == v137 then
            v145(v136[v137].Name);
        end;
    end;
    local function v150() --[[ Line: 807 ]]
        -- upvalues: v145 (ref), v136 (copy), v137 (copy)
        v145(v136[v137].Name);
    end;
    local v151 = nil;
    local v152 = "Changed";
    local v153 = nil;
    local l_v152_0 = v152 --[[ copy: 13 -> 15 ]];
    do
        local l_v151_0 = v151;
        local function v156() --[[ Line: 7 ]]
            -- upvalues: v147 (copy), l_v151_0 (ref), v136 (copy), l_v152_0 (copy), v148 (copy), v150 (copy), v153 (copy)
            if game:IsAncestorOf(v147) then
                if not l_v151_0 then
                    l_v151_0 = v136[l_v152_0]:connect(v148);
                    if v150 then
                        v150();
                        return;
                    end;
                end;
            elseif l_v151_0 then
                l_v151_0:disconnect();
                if v153 then
                    v153();
                end;
            end;
        end;
        v152 = v147.AncestryChanged:connect(v156);
        v156();
    end;
    return v144;
end;
v0.GetFontHeight = function(v157, v158) --[[ Line: 814 ]]
    if v157 == nil or v158 == nil then
        error("Font and FontSize must be non-nil");
    end;
    local v159 = tonumber(v158.Name:match("%d+"));
    if v157 == Enum.Font.Legacy then
        return (math.ceil(v159 * 1.5));
    else
        return v159;
    end;
end;
local function v168(v160, v161, v162) --[[ Line: 828 ]] --[[ Name: layoutGuiObjectsHelper ]]
    local l_Y_0 = v160.AbsoluteSize.Y;
    local l_Y_1 = v160.AbsoluteSize.Y;
    for _, v166 in ipairs(v161) do
        if v166:IsA("TextLabel") or v166:IsA("TextButton") then
            local v167 = v166:IsA("TextLabel");
            l_Y_1 = if v167 then l_Y_1 - v162.TextLabelPositionPadY else l_Y_1 - v162.TextButtonPositionPadY;
            v166.Position = UDim2.new(v166.Position.X.Scale, v166.Position.X.Offset, 0, l_Y_0 - l_Y_1);
            v166.Size = UDim2.new(v166.Size.X.Scale, v166.Size.X.Offset, 0, l_Y_1);
            if v166.TextFits and v166.TextBounds.Y < l_Y_1 then
                v166.Visible = true;
                if v167 then
                    v166.Size = UDim2.new(v166.Size.X.Scale, v166.Size.X.Offset, 0, v166.TextBounds.Y + v162.TextLabelSizePadY);
                else
                    v166.Size = UDim2.new(v166.Size.X.Scale, v166.Size.X.Offset, 0, v166.TextBounds.Y + v162.TextButtonSizePadY);
                end;
                while not v166.TextFits do
                    v166.Size = UDim2.new(v166.Size.X.Scale, v166.Size.X.Offset, 0, v166.AbsoluteSize.Y + 1);
                end;
                l_Y_1 = l_Y_1 - v166.AbsoluteSize.Y;
                if v167 then
                    l_Y_1 = l_Y_1 - v162.TextLabelPositionPadY;
                else
                    l_Y_1 = l_Y_1 - v162.TextButtonPositionPadY;
                end;
            else
                v166.Visible = false;
                l_Y_1 = -1;
            end;
        else
            v166.Position = UDim2.new(v166.Position.X.Scale, v166.Position.X.Offset, 0, l_Y_0 - l_Y_1);
            l_Y_1 = l_Y_1 - v166.AbsoluteSize.Y;
            v166.Visible = l_Y_1 >= 0;
        end;
    end;
end;
v0.LayoutGuiObjects = function(v169, v170, v171) --[[ Line: 874 ]]
    -- upvalues: v168 (copy)
    if not v169:IsA("GuiObject") then
        error("Frame must be a GuiObject");
    end;
    for _, v173 in ipairs(v170) do
        if not v173:IsA("GuiObject") then
            error("All elements that are layed out must be of type GuiObject");
        end;
    end;
    if not v171 then
        v171 = {};
    end;
    if not v171.TextLabelSizePadY then
        v171.TextLabelSizePadY = 0;
    end;
    if not v171.TextLabelPositionPadY then
        v171.TextLabelPositionPadY = 0;
    end;
    if not v171.TextButtonSizePadY then
        v171.TextButtonSizePadY = 12;
    end;
    if not v171.TextButtonPositionPadY then
        v171.TextButtonPositionPadY = 2;
    end;
    local l_Frame_4 = Instance.new("Frame");
    l_Frame_4.Name = "WrapperFrame";
    l_Frame_4.BackgroundTransparency = 1;
    l_Frame_4.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_4.Parent = v169;
    for _, v176 in ipairs(v170) do
        v176.Parent = l_Frame_4;
    end;
    local function v177() --[[ Line: 912 ]]
        -- upvalues: v168 (ref), l_Frame_4 (copy), v170 (copy), v171 (ref)
        wait();
        v168(l_Frame_4, v170, v171);
    end;
    v169.Changed:connect(function(v178) --[[ Line: 918 ]]
        -- upvalues: v168 (ref), l_Frame_4 (copy), v170 (copy), v171 (ref)
        if v178 == "AbsoluteSize" then
            wait();
            v168(l_Frame_4, v170, v171);
        end;
    end);
    v169.AncestryChanged:connect(v177);
    v168(l_Frame_4, v170, v171);
end;
v0.CreateSlider = function(v179, v180, v181) --[[ Line: 930 ]]
    -- upvalues: v37 (copy)
    local l_Frame_5 = Instance.new("Frame");
    l_Frame_5.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_5.BackgroundTransparency = 1;
    l_Frame_5.Name = "SliderGui";
    local l_IntValue_0 = Instance.new("IntValue");
    l_IntValue_0.Name = "SliderSteps";
    l_IntValue_0.Value = v179;
    l_IntValue_0.Parent = l_Frame_5;
    local l_TextButton_7 = Instance.new("TextButton");
    l_TextButton_7.Name = "AreaSoak";
    l_TextButton_7.Text = "";
    l_TextButton_7.BackgroundTransparency = 1;
    l_TextButton_7.Active = false;
    l_TextButton_7.Size = UDim2.new(1, 0, 1, 0);
    l_TextButton_7.Visible = false;
    l_TextButton_7.ZIndex = 4;
    l_Frame_5.AncestryChanged:connect(function(_, v186) --[[ Line: 950 ]]
        -- upvalues: l_TextButton_7 (copy), l_Frame_5 (copy)
        if v186 == nil then
            l_TextButton_7.Parent = nil;
            return;
        else
            local l_l_TextButton_7_0 = l_TextButton_7;
            local l_l_Frame_5_0 = l_Frame_5;
            while l_l_Frame_5_0 and not l_l_Frame_5_0:IsA("LayerCollector") do
                l_l_Frame_5_0 = l_l_Frame_5_0.Parent;
            end;
            l_l_TextButton_7_0.Parent = l_l_Frame_5_0;
            return;
        end;
    end);
    local l_IntValue_1 = Instance.new("IntValue");
    l_IntValue_1.Name = "SliderPosition";
    l_IntValue_1.Value = 0;
    l_IntValue_1.Parent = l_Frame_5;
    local _ = math.random(1, 100);
    local l_TextButton_8 = Instance.new("TextButton");
    l_TextButton_8.Text = "";
    l_TextButton_8.AutoButtonColor = false;
    l_TextButton_8.Name = "Bar";
    l_TextButton_8.BackgroundColor3 = Color3.new(0, 0, 0);
    if type(v180) == "number" then
        l_TextButton_8.Size = UDim2.new(0, v180, 0, 5);
    else
        l_TextButton_8.Size = UDim2.new(0, 200, 0, 5);
    end;
    l_TextButton_8.BorderColor3 = Color3.new(0.37254901960784315, 0.37254901960784315, 0.37254901960784315);
    l_TextButton_8.ZIndex = 2;
    l_TextButton_8.Parent = l_Frame_5;
    if v181.X and v181.X.Scale and v181.X.Offset and v181.Y and v181.Y.Scale and v181.Y.Offset then
        l_TextButton_8.Position = v181;
    end;
    local l_ImageButton_0 = Instance.new("ImageButton");
    l_ImageButton_0.Name = "Slider";
    l_ImageButton_0.BackgroundTransparency = 1;
    l_ImageButton_0.Image = "rbxasset://textures/ui/Slider.png";
    l_ImageButton_0.Position = UDim2.new(0, 0, 0.5, -10);
    l_ImageButton_0.Size = UDim2.new(0, 20, 0, 20);
    l_ImageButton_0.ZIndex = 3;
    l_ImageButton_0.Parent = l_TextButton_8;
    local v193 = nil;
    l_TextButton_7.MouseLeave:connect(function() --[[ Line: 994 ]]
        -- upvalues: l_TextButton_7 (copy)
        if l_TextButton_7.Visible then
            l_TextButton_7.Visible = false;
        end;
    end);
    l_TextButton_7.MouseButton1Up:connect(function() --[[ Line: 999 ]]
        -- upvalues: l_TextButton_7 (copy)
        if l_TextButton_7.Visible then
            l_TextButton_7.Visible = false;
        end;
    end);
    l_ImageButton_0.MouseButton1Down:connect(function() --[[ Line: 1005 ]]
        -- upvalues: l_TextButton_7 (copy), v193 (ref), v37 (ref), l_ImageButton_0 (copy), l_IntValue_1 (copy), l_TextButton_8 (copy), v179 (copy)
        l_TextButton_7.Visible = true;
        if v193 then
            v193:disconnect();
        end;
        v193 = l_TextButton_7.MouseMoved:connect(function(v194, _) --[[ Line: 1008 ]]
            -- upvalues: v37 (ref), l_ImageButton_0 (ref), l_IntValue_1 (ref), l_TextButton_8 (ref), v179 (ref)
            v37(v194, l_ImageButton_0, l_IntValue_1, l_TextButton_8, v179);
        end);
    end);
    l_ImageButton_0.MouseButton1Up:connect(function() --[[ Line: 1013 ]]
        -- upvalues: l_TextButton_7 (copy)
        l_TextButton_7.Visible = false;
    end);
    l_IntValue_1.Changed:connect(function(_) --[[ Line: 1015 ]]
        -- upvalues: l_IntValue_1 (copy), v179 (copy), l_ImageButton_0 (copy)
        l_IntValue_1.Value = math.min(v179, (math.max(1, l_IntValue_1.Value)));
        local v197 = (l_IntValue_1.Value - 1) / (v179 - 1);
        l_ImageButton_0.Position = UDim2.new(v197, -l_ImageButton_0.AbsoluteSize.X / 2, l_ImageButton_0.Position.Y.Scale, l_ImageButton_0.Position.Y.Offset);
    end);
    l_TextButton_8.MouseButton1Down:connect(function(v198, _) --[[ Line: 1021 ]]
        -- upvalues: v37 (ref), l_ImageButton_0 (copy), l_IntValue_1 (copy), l_TextButton_8 (copy), v179 (copy)
        v37(v198, l_ImageButton_0, l_IntValue_1, l_TextButton_8, v179);
    end);
    return l_Frame_5, l_IntValue_1, l_IntValue_0;
end;
v0.CreateSliderNew = function(v200, v201, v202) --[[ Line: 1031 ]]
    -- upvalues: v37 (copy)
    local l_Frame_6 = Instance.new("Frame");
    l_Frame_6.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_6.BackgroundTransparency = 1;
    l_Frame_6.Name = "SliderGui";
    local l_IntValue_2 = Instance.new("IntValue");
    l_IntValue_2.Name = "SliderSteps";
    l_IntValue_2.Value = v200;
    l_IntValue_2.Parent = l_Frame_6;
    local l_TextButton_9 = Instance.new("TextButton");
    l_TextButton_9.Name = "AreaSoak";
    l_TextButton_9.Text = "";
    l_TextButton_9.BackgroundTransparency = 1;
    l_TextButton_9.Active = false;
    l_TextButton_9.Size = UDim2.new(1, 0, 1, 0);
    l_TextButton_9.Visible = false;
    l_TextButton_9.ZIndex = 6;
    l_Frame_6.AncestryChanged:connect(function(_, v207) --[[ Line: 1051 ]]
        -- upvalues: l_TextButton_9 (copy), l_Frame_6 (copy)
        if v207 == nil then
            l_TextButton_9.Parent = nil;
            return;
        else
            local l_l_TextButton_9_0 = l_TextButton_9;
            local l_l_Frame_6_0 = l_Frame_6;
            while l_l_Frame_6_0 and not l_l_Frame_6_0:IsA("LayerCollector") do
                l_l_Frame_6_0 = l_l_Frame_6_0.Parent;
            end;
            l_l_TextButton_9_0.Parent = l_l_Frame_6_0;
            return;
        end;
    end);
    local l_IntValue_3 = Instance.new("IntValue");
    l_IntValue_3.Name = "SliderPosition";
    l_IntValue_3.Value = 0;
    l_IntValue_3.Parent = l_Frame_6;
    local _ = math.random(1, 100);
    local l_ImageButton_1 = Instance.new("ImageButton");
    l_ImageButton_1.BackgroundTransparency = 1;
    l_ImageButton_1.Image = "rbxasset://textures/ui/Slider-BKG-Center.png";
    l_ImageButton_1.Name = "Bar";
    local v213 = 200;
    if type(v201) == "number" then
        l_ImageButton_1.Size = UDim2.new(0, v201 - 8, 0, 7);
        v213 = v201 - 8;
    else
        l_ImageButton_1.Size = UDim2.new(0, 200, 0, 7);
    end;
    l_ImageButton_1.ZIndex = 3;
    l_ImageButton_1.Parent = l_Frame_6;
    if v202.X and v202.X.Scale and v202.X.Offset and v202.Y and v202.Y.Scale and v202.Y.Offset then
        l_ImageButton_1.Position = v202;
    end;
    local v214 = l_ImageButton_1:clone();
    v214.Name = "BarLeft";
    v214.Image = "rbxasset://textures/ui/Slider-BKG-Left-Cap.png";
    v214.Size = UDim2.new(0, 4, 0, 7);
    v214.Position = UDim2.new(v202.X.Scale, v202.X.Offset - 4, v202.Y.Scale, v202.Y.Offset);
    v214.Parent = l_Frame_6;
    v214.ZIndex = 3;
    local v215 = v214:clone();
    v215.Name = "BarRight";
    v215.Image = "rbxasset://textures/ui/Slider-BKG-Right-Cap.png";
    v215.Position = UDim2.new(v202.X.Scale, v202.X.Offset + v213, v202.Y.Scale, v202.Y.Offset);
    v215.Parent = l_Frame_6;
    local v216 = v214:clone();
    v216.Name = "FillLeft";
    v216.Image = "rbxasset://textures/ui/Slider-Fill-Left-Cap.png";
    v216.Parent = l_Frame_6;
    v216.ZIndex = 4;
    local v217 = v216:clone();
    v217.Name = "Fill";
    v217.Image = "rbxasset://textures/ui/Slider-Fill-Center.png";
    v217.Parent = l_ImageButton_1;
    v217.ZIndex = 4;
    v217.Position = UDim2.new(0, 0, 0, 0);
    v217.Size = UDim2.new(0.5, 0, 1, 0);
    local l_ImageButton_2 = Instance.new("ImageButton");
    l_ImageButton_2.Name = "Slider";
    l_ImageButton_2.BackgroundTransparency = 1;
    l_ImageButton_2.Image = "rbxasset://textures/ui/slider_new_tab.png";
    l_ImageButton_2.Position = UDim2.new(0, 0, 0.5, -14);
    l_ImageButton_2.Size = UDim2.new(0, 28, 0, 28);
    l_ImageButton_2.ZIndex = 5;
    l_ImageButton_2.Parent = l_ImageButton_1;
    local v219 = nil;
    l_TextButton_9.MouseLeave:connect(function() --[[ Line: 1128 ]]
        -- upvalues: l_TextButton_9 (copy)
        if l_TextButton_9.Visible then
            l_TextButton_9.Visible = false;
        end;
    end);
    l_TextButton_9.MouseButton1Up:connect(function() --[[ Line: 1133 ]]
        -- upvalues: l_TextButton_9 (copy)
        if l_TextButton_9.Visible then
            l_TextButton_9.Visible = false;
        end;
    end);
    l_ImageButton_2.MouseButton1Down:connect(function() --[[ Line: 1139 ]]
        -- upvalues: l_TextButton_9 (copy), v219 (ref), v37 (ref), l_ImageButton_2 (copy), l_IntValue_3 (copy), l_ImageButton_1 (copy), v200 (copy)
        l_TextButton_9.Visible = true;
        if v219 then
            v219:disconnect();
        end;
        v219 = l_TextButton_9.MouseMoved:connect(function(v220, _) --[[ Line: 1142 ]]
            -- upvalues: v37 (ref), l_ImageButton_2 (ref), l_IntValue_3 (ref), l_ImageButton_1 (ref), v200 (ref)
            v37(v220, l_ImageButton_2, l_IntValue_3, l_ImageButton_1, v200);
        end);
    end);
    l_ImageButton_2.MouseButton1Up:connect(function() --[[ Line: 1147 ]]
        -- upvalues: l_TextButton_9 (copy)
        l_TextButton_9.Visible = false;
    end);
    l_IntValue_3.Changed:connect(function(_) --[[ Line: 1149 ]]
        -- upvalues: l_IntValue_3 (copy), v200 (copy), l_ImageButton_2 (copy), v217 (copy)
        l_IntValue_3.Value = math.min(v200, (math.max(1, l_IntValue_3.Value)));
        local v223 = (l_IntValue_3.Value - 1) / (v200 - 1);
        l_ImageButton_2.Position = UDim2.new(v223, -l_ImageButton_2.AbsoluteSize.X / 2, l_ImageButton_2.Position.Y.Scale, l_ImageButton_2.Position.Y.Offset);
        v217.Size = UDim2.new(v223, 0, 1, 0);
    end);
    l_ImageButton_1.MouseButton1Down:connect(function(v224, _) --[[ Line: 1156 ]]
        -- upvalues: v37 (ref), l_ImageButton_2 (copy), l_IntValue_3 (copy), l_ImageButton_1 (copy), v200 (copy)
        v37(v224, l_ImageButton_2, l_IntValue_3, l_ImageButton_1, v200);
    end);
    v217.MouseButton1Down:connect(function(v226, _) --[[ Line: 1160 ]]
        -- upvalues: v37 (ref), l_ImageButton_2 (copy), l_IntValue_3 (copy), l_ImageButton_1 (copy), v200 (copy)
        v37(v226, l_ImageButton_2, l_IntValue_3, l_ImageButton_1, v200);
    end);
    v216.MouseButton1Down:connect(function(v228, _) --[[ Line: 1164 ]]
        -- upvalues: v37 (ref), l_ImageButton_2 (copy), l_IntValue_3 (copy), l_ImageButton_1 (copy), v200 (copy)
        v37(v228, l_ImageButton_2, l_IntValue_3, l_ImageButton_1, v200);
    end);
    return l_Frame_6, l_IntValue_3, l_IntValue_2;
end;
v0.CreateTrueScrollingFrame = function() --[[ Line: 1177 ]]
    local v230 = nil;
    local v231 = nil;
    local v232 = nil;
    local v233 = nil;
    local v234 = false;
    local v235 = {};
    local l_Frame_7 = Instance.new("Frame");
    l_Frame_7.Name = "ScrollingFrame";
    l_Frame_7.Active = true;
    l_Frame_7.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_7.ClipsDescendants = true;
    local l_Frame_8 = Instance.new("Frame");
    l_Frame_8.Name = "ControlFrame";
    l_Frame_8.BackgroundTransparency = 1;
    l_Frame_8.Size = UDim2.new(0, 18, 1, 0);
    l_Frame_8.Position = UDim2.new(1, -20, 0, 0);
    l_Frame_8.Parent = l_Frame_7;
    local l_BoolValue_0 = Instance.new("BoolValue");
    l_BoolValue_0.Value = false;
    l_BoolValue_0.Name = "ScrollBottom";
    l_BoolValue_0.Parent = l_Frame_8;
    local l_BoolValue_1 = Instance.new("BoolValue");
    l_BoolValue_1.Value = false;
    l_BoolValue_1.Name = "scrollUp";
    l_BoolValue_1.Parent = l_Frame_8;
    local l_TextButton_10 = Instance.new("TextButton");
    l_TextButton_10.Name = "ScrollUpButton";
    l_TextButton_10.Text = "";
    l_TextButton_10.AutoButtonColor = false;
    l_TextButton_10.BackgroundColor3 = Color3.new(0, 0, 0);
    l_TextButton_10.BorderColor3 = Color3.new(1, 1, 1);
    l_TextButton_10.BackgroundTransparency = 0.5;
    l_TextButton_10.Size = UDim2.new(0, 18, 0, 18);
    l_TextButton_10.ZIndex = 2;
    l_TextButton_10.Parent = l_Frame_8;
    for v241 = 1, 6 do
        local l_Frame_9 = Instance.new("Frame");
        l_Frame_9.BorderColor3 = Color3.new(1, 1, 1);
        l_Frame_9.Name = "tri" .. tostring(v241);
        l_Frame_9.ZIndex = 3;
        l_Frame_9.BackgroundTransparency = 0.5;
        l_Frame_9.Size = UDim2.new(0, 12 - (v241 - 1) * 2, 0, 0);
        l_Frame_9.Position = UDim2.new(0, 3 + (v241 - 1), 0.5, 2 - (v241 - 1));
        l_Frame_9.Parent = l_TextButton_10;
    end;
    l_TextButton_10.MouseEnter:connect(function() --[[ Line: 1231 ]]
        -- upvalues: l_TextButton_10 (copy)
        l_TextButton_10.BackgroundTransparency = 0.1;
        local l_l_TextButton_10_Children_0 = l_TextButton_10:GetChildren();
        for v244 = 1, #l_l_TextButton_10_Children_0 do
            l_l_TextButton_10_Children_0[v244].BackgroundTransparency = 0.1;
        end;
    end);
    l_TextButton_10.MouseLeave:connect(function() --[[ Line: 1238 ]]
        -- upvalues: l_TextButton_10 (copy)
        l_TextButton_10.BackgroundTransparency = 0.5;
        local l_l_TextButton_10_Children_1 = l_TextButton_10:GetChildren();
        for v246 = 1, #l_l_TextButton_10_Children_1 do
            l_l_TextButton_10_Children_1[v246].BackgroundTransparency = 0.5;
        end;
    end);
    local v247 = l_TextButton_10:clone();
    v247.Name = "ScrollDownButton";
    v247.Position = UDim2.new(0, 0, 1, -18);
    local l_v247_Children_0 = v247:GetChildren();
    for v249 = 1, #l_v247_Children_0 do
        l_v247_Children_0[v249].Position = UDim2.new(0, 3 + (v249 - 1), 0.5, -2 + (v249 - 1));
    end;
    v247.MouseEnter:connect(function() --[[ Line: 1253 ]]
        -- upvalues: v247 (copy)
        v247.BackgroundTransparency = 0.1;
        local l_v247_Children_1 = v247:GetChildren();
        for v251 = 1, #l_v247_Children_1 do
            l_v247_Children_1[v251].BackgroundTransparency = 0.1;
        end;
    end);
    v247.MouseLeave:connect(function() --[[ Line: 1260 ]]
        -- upvalues: v247 (copy)
        v247.BackgroundTransparency = 0.5;
        local l_v247_Children_2 = v247:GetChildren();
        for v253 = 1, #l_v247_Children_2 do
            l_v247_Children_2[v253].BackgroundTransparency = 0.5;
        end;
    end);
    v247.Parent = l_Frame_8;
    local l_Frame_10 = Instance.new("Frame");
    l_Frame_10.Name = "ScrollTrack";
    l_Frame_10.BackgroundTransparency = 1;
    l_Frame_10.Size = UDim2.new(0, 18, 1, -38);
    l_Frame_10.Position = UDim2.new(0, 0, 0, 19);
    l_Frame_10.Parent = l_Frame_8;
    local l_TextButton_11 = Instance.new("TextButton");
    l_TextButton_11.BackgroundColor3 = Color3.new(0, 0, 0);
    l_TextButton_11.BorderColor3 = Color3.new(1, 1, 1);
    l_TextButton_11.BackgroundTransparency = 0.5;
    l_TextButton_11.AutoButtonColor = false;
    l_TextButton_11.Text = "";
    l_TextButton_11.Active = true;
    l_TextButton_11.Name = "ScrollBar";
    l_TextButton_11.ZIndex = 2;
    l_TextButton_11.BackgroundTransparency = 0.5;
    l_TextButton_11.Size = UDim2.new(0, 18, 0.1, 0);
    l_TextButton_11.Position = UDim2.new(0, 0, 0, 0);
    l_TextButton_11.Parent = l_Frame_10;
    local l_Frame_11 = Instance.new("Frame");
    l_Frame_11.Name = "ScrollNub";
    l_Frame_11.BorderColor3 = Color3.new(1, 1, 1);
    l_Frame_11.Size = UDim2.new(0, 10, 0, 0);
    l_Frame_11.Position = UDim2.new(0.5, -5, 0.5, 0);
    l_Frame_11.ZIndex = 2;
    l_Frame_11.BackgroundTransparency = 0.5;
    l_Frame_11.Parent = l_TextButton_11;
    local v257 = l_Frame_11:clone();
    v257.Position = UDim2.new(0.5, -5, 0.5, -2);
    v257.Parent = l_TextButton_11;
    local v258 = l_Frame_11:clone();
    v258.Position = UDim2.new(0.5, -5, 0.5, 2);
    v258.Parent = l_TextButton_11;
    l_TextButton_11.MouseEnter:connect(function() --[[ Line: 1307 ]]
        -- upvalues: l_TextButton_11 (copy), l_Frame_11 (copy), v257 (copy), v258 (copy)
        l_TextButton_11.BackgroundTransparency = 0.1;
        l_Frame_11.BackgroundTransparency = 0.1;
        v257.BackgroundTransparency = 0.1;
        v258.BackgroundTransparency = 0.1;
    end);
    l_TextButton_11.MouseLeave:connect(function() --[[ Line: 1313 ]]
        -- upvalues: l_TextButton_11 (copy), l_Frame_11 (copy), v257 (copy), v258 (copy)
        l_TextButton_11.BackgroundTransparency = 0.5;
        l_Frame_11.BackgroundTransparency = 0.5;
        v257.BackgroundTransparency = 0.5;
        v258.BackgroundTransparency = 0.5;
    end);
    local l_ImageButton_3 = Instance.new("ImageButton");
    l_ImageButton_3.Active = false;
    l_ImageButton_3.Size = UDim2.new(1.5, 0, 1.5, 0);
    l_ImageButton_3.AutoButtonColor = false;
    l_ImageButton_3.BackgroundTransparency = 1;
    l_ImageButton_3.Name = "mouseDrag";
    l_ImageButton_3.Position = UDim2.new(-0.25, 0, -0.25, 0);
    l_ImageButton_3.ZIndex = 10;
    local function v266(_, v261, v262) --[[ Line: 1329 ]] --[[ Name: positionScrollBar ]]
        -- upvalues: l_TextButton_11 (copy), l_Frame_10 (copy), l_BoolValue_0 (copy), l_BoolValue_1 (copy)
        local l_Position_0 = l_TextButton_11.Position;
        if v261 < l_Frame_10.AbsolutePosition.y then
            l_TextButton_11.Position = UDim2.new(l_TextButton_11.Position.X.Scale, l_TextButton_11.Position.X.Offset, 0, 0);
            return l_Position_0 ~= l_TextButton_11.Position;
        else
            local v264 = l_TextButton_11.AbsoluteSize.Y / l_Frame_10.AbsoluteSize.Y;
            if l_Frame_10.AbsolutePosition.y + l_Frame_10.AbsoluteSize.y < v261 then
                l_TextButton_11.Position = UDim2.new(l_TextButton_11.Position.X.Scale, l_TextButton_11.Position.X.Offset, 1 - v264, 0);
                return l_Position_0 ~= l_TextButton_11.Position;
            else
                local v265 = (v261 - l_Frame_10.AbsolutePosition.y - v262) / l_Frame_10.AbsoluteSize.y;
                if v265 + v264 > 1 then
                    v265 = 1 - v264;
                    l_BoolValue_0.Value = true;
                    l_BoolValue_1.Value = false;
                elseif v265 <= 0 then
                    v265 = 0;
                    l_BoolValue_1.Value = true;
                    l_BoolValue_0.Value = false;
                else
                    l_BoolValue_1.Value = false;
                    l_BoolValue_0.Value = false;
                end;
                l_TextButton_11.Position = UDim2.new(l_TextButton_11.Position.X.Scale, l_TextButton_11.Position.X.Offset, v265, 0);
                return l_Position_0 ~= l_TextButton_11.Position;
            end;
        end;
    end;
    local function v267(v268) --[[ Line: 1361 ]] --[[ Name: drillDownSetHighLow ]]
        -- upvalues: l_Frame_8 (copy), v230 (ref), v231 (ref), v267 (copy)
        if not v268 or not v268:IsA("GuiObject") then
            return;
        elseif v268 == l_Frame_8 then
            return;
        elseif v268:IsDescendantOf(l_Frame_8) then
            return;
        elseif not v268.Visible then
            return;
        else
            if v230 and v230 > v268.AbsolutePosition.Y then
                v230 = v268.AbsolutePosition.Y;
            elseif not v230 then
                v230 = v268.AbsolutePosition.Y;
            end;
            if v231 and v231 < v268.AbsolutePosition.Y + v268.AbsoluteSize.Y then
                v231 = v268.AbsolutePosition.Y + v268.AbsoluteSize.Y;
            elseif not v231 then
                v231 = v268.AbsolutePosition.Y + v268.AbsoluteSize.Y;
            end;
            local l_v268_Children_0 = v268:GetChildren();
            for v270 = 1, #l_v268_Children_0 do
                v267(l_v268_Children_0[v270]);
            end;
            return;
        end;
    end;
    local function _() --[[ Line: 1383 ]] --[[ Name: resetHighLow ]]
        -- upvalues: l_Frame_7 (copy), v267 (copy)
        local l_l_Frame_7_Children_0 = l_Frame_7:GetChildren();
        for v272 = 1, #l_l_Frame_7_Children_0 do
            v267(l_l_Frame_7_Children_0[v272]);
        end;
    end;
    local function v280() --[[ Line: 1391 ]] --[[ Name: recalculate ]]
        -- upvalues: v234 (ref), l_TextButton_11 (copy), l_Frame_10 (copy), l_Frame_7 (copy), v231 (ref), v230 (ref), l_Frame_8 (copy), v267 (copy)
        v234 = true;
        local v274 = 0;
        if l_TextButton_11.Position.Y.Scale > 0 then
            v274 = if l_TextButton_11.Visible then l_TextButton_11.Position.Y.Scale / ((l_Frame_10.AbsoluteSize.Y - l_TextButton_11.AbsoluteSize.Y) / l_Frame_10.AbsoluteSize.Y) else 0;
        end;
        if v274 > 0.99 then
            v274 = 1;
        end;
        local v275 = (l_Frame_7.AbsoluteSize.Y - (v231 - v230)) * v274;
        local l_l_Frame_7_Children_1 = l_Frame_7:GetChildren();
        for v277 = 1, #l_l_Frame_7_Children_1 do
            if l_l_Frame_7_Children_1[v277] ~= l_Frame_8 then
                l_l_Frame_7_Children_1[v277].Position = UDim2.new(l_l_Frame_7_Children_1[v277].Position.X.Scale, l_l_Frame_7_Children_1[v277].Position.X.Offset, 0, math.ceil(l_l_Frame_7_Children_1[v277].AbsolutePosition.Y) - math.ceil(v230) + v275);
            end;
        end;
        v230 = nil;
        v231 = nil;
        local l_l_Frame_7_Children_2 = l_Frame_7:GetChildren();
        for v279 = 1, #l_l_Frame_7_Children_2 do
            v267(l_l_Frame_7_Children_2[v279]);
        end;
        v234 = false;
    end;
    local function v285() --[[ Line: 1420 ]] --[[ Name: setSliderSizeAndPosition ]]
        -- upvalues: v231 (ref), v230 (ref), l_TextButton_11 (copy), v247 (copy), l_TextButton_10 (copy), v232 (ref), v233 (ref), l_Frame_7 (copy), v280 (copy), l_Frame_10 (copy)
        if not v231 or not v230 then
            return;
        else
            local v281 = math.abs(v231 - v230);
            if v281 == 0 then
                l_TextButton_11.Visible = false;
                v247.Visible = false;
                l_TextButton_10.Visible = false;
                if v232 then
                    v232:disconnect();
                    v232 = nil;
                end;
                if v233 then
                    v233:disconnect();
                    v233 = nil;
                end;
                return;
            else
                local v282 = l_Frame_7.AbsoluteSize.Y / v281;
                if v282 >= 1 then
                    l_TextButton_11.Visible = false;
                    v247.Visible = false;
                    l_TextButton_10.Visible = false;
                    v280();
                else
                    l_TextButton_11.Visible = true;
                    v247.Visible = true;
                    l_TextButton_10.Visible = true;
                    l_TextButton_11.Size = UDim2.new(l_TextButton_11.Size.X.Scale, l_TextButton_11.Size.X.Offset, v282, 0);
                end;
                local v283 = (l_Frame_7.AbsolutePosition.Y - v230) / v281;
                l_TextButton_11.Position = UDim2.new(l_TextButton_11.Position.X.Scale, l_TextButton_11.Position.X.Offset, v283, -l_TextButton_11.AbsoluteSize.X / 2);
                if l_TextButton_11.AbsolutePosition.y < l_Frame_10.AbsolutePosition.y then
                    l_TextButton_11.Position = UDim2.new(l_TextButton_11.Position.X.Scale, l_TextButton_11.Position.X.Offset, 0, 0);
                end;
                if l_TextButton_11.AbsolutePosition.y + l_TextButton_11.AbsoluteSize.Y > l_Frame_10.AbsolutePosition.y + l_Frame_10.AbsoluteSize.y then
                    local v284 = l_TextButton_11.AbsoluteSize.Y / l_Frame_10.AbsoluteSize.Y;
                    l_TextButton_11.Position = UDim2.new(l_TextButton_11.Position.X.Scale, l_TextButton_11.Position.X.Offset, 1 - v284, 0);
                end;
                return;
            end;
        end;
    end;
    local v286 = false;
    local function _() --[[ Line: 1463 ]] --[[ Name: doScrollUp ]]
        -- upvalues: v286 (ref), v266 (copy), l_TextButton_11 (copy), v280 (copy)
        if v286 then
            return;
        else
            v286 = true;
            if v266(0, l_TextButton_11.AbsolutePosition.Y - 7, 0) then
                v280();
            end;
            v286 = false;
            return;
        end;
    end;
    local v288 = false;
    local function _() --[[ Line: 1474 ]] --[[ Name: doScrollDown ]]
        -- upvalues: v288 (ref), v266 (copy), l_TextButton_11 (copy), v280 (copy)
        if v288 then
            return;
        else
            v288 = true;
            if v266(0, l_TextButton_11.AbsolutePosition.Y + 7, 0) then
                v280();
            end;
            v288 = false;
            return;
        end;
    end;
    local function v297(v290) --[[ Line: 1484 ]] --[[ Name: scrollUp ]]
        -- upvalues: l_TextButton_10 (copy), l_ImageButton_3 (copy), l_TextButton_11 (copy), v286 (ref), v266 (copy), v280 (copy)
        if l_TextButton_10.Active then
            scrollStamp = tick();
            local l_scrollStamp_0 = scrollStamp;
            local v292 = nil;
            do
                local l_v292_0 = v292;
                l_v292_0 = l_ImageButton_3.MouseButton1Up:connect(function() --[[ Line: 1489 ]]
                    -- upvalues: l_ImageButton_3 (ref), l_v292_0 (ref)
                    scrollStamp = tick();
                    l_ImageButton_3.Parent = nil;
                    l_v292_0:disconnect();
                end);
                local l_l_ImageButton_3_0 = l_ImageButton_3;
                local l_l_TextButton_11_0 = l_TextButton_11;
                while l_l_TextButton_11_0 and not l_l_TextButton_11_0:IsA("LayerCollector") do
                    l_l_TextButton_11_0 = l_l_TextButton_11_0.Parent;
                end;
                l_l_ImageButton_3_0.Parent = l_l_TextButton_11_0;
                if not v286 then
                    v286 = true;
                    if v266(0, l_TextButton_11.AbsolutePosition.Y - 7, 0) then
                        v280();
                    end;
                    v286 = false;
                end;
                wait(0.2);
                l_l_ImageButton_3_0 = tick();
                local v296 = 0.1;
                while scrollStamp == l_scrollStamp_0 do
                    if not v286 then
                        v286 = true;
                        if v266(0, l_TextButton_11.AbsolutePosition.Y - 7, 0) then
                            v280();
                        end;
                        v286 = false;
                    end;
                    if (not v290 or l_TextButton_11.AbsolutePosition.y >= v290) and l_TextButton_10.Active then
                        if tick() - l_l_ImageButton_3_0 > 5 then
                            v296 = 0;
                        elseif tick() - l_l_ImageButton_3_0 > 2 then
                            v296 = 0.06;
                        end;
                        wait(v296);
                    else
                        break;
                    end;
                end;
            end;
        end;
    end;
    local function v305(v298) --[[ Line: 1515 ]] --[[ Name: scrollDown ]]
        -- upvalues: v247 (copy), l_ImageButton_3 (copy), l_TextButton_11 (copy), v288 (ref), v266 (copy), v280 (copy)
        if v247.Active then
            scrollStamp = tick();
            local l_scrollStamp_1 = scrollStamp;
            local v300 = nil;
            do
                local l_v300_0 = v300;
                l_v300_0 = l_ImageButton_3.MouseButton1Up:connect(function() --[[ Line: 1520 ]]
                    -- upvalues: l_ImageButton_3 (ref), l_v300_0 (ref)
                    scrollStamp = tick();
                    l_ImageButton_3.Parent = nil;
                    l_v300_0:disconnect();
                end);
                local l_l_ImageButton_3_1 = l_ImageButton_3;
                local l_l_TextButton_11_1 = l_TextButton_11;
                while l_l_TextButton_11_1 and not l_l_TextButton_11_1:IsA("LayerCollector") do
                    l_l_TextButton_11_1 = l_l_TextButton_11_1.Parent;
                end;
                l_l_ImageButton_3_1.Parent = l_l_TextButton_11_1;
                if not v288 then
                    v288 = true;
                    if v266(0, l_TextButton_11.AbsolutePosition.Y + 7, 0) then
                        v280();
                    end;
                    v288 = false;
                end;
                wait(0.2);
                l_l_ImageButton_3_1 = tick();
                local v304 = 0.1;
                while scrollStamp == l_scrollStamp_1 do
                    if not v288 then
                        v288 = true;
                        if v266(0, l_TextButton_11.AbsolutePosition.Y + 7, 0) then
                            v280();
                        end;
                        v288 = false;
                    end;
                    if (not v298 or v298 >= l_TextButton_11.AbsolutePosition.y + l_TextButton_11.AbsoluteSize.x) and v247.Active then
                        if tick() - l_l_ImageButton_3_1 > 5 then
                            v304 = 0;
                        elseif tick() - l_l_ImageButton_3_1 > 2 then
                            v304 = 0.06;
                        end;
                        wait(v304);
                    else
                        break;
                    end;
                end;
            end;
        end;
    end;
    l_TextButton_11.MouseButton1Down:connect(function(_, v307) --[[ Line: 1546 ]]
        -- upvalues: l_TextButton_11 (copy), v232 (ref), v233 (ref), l_ImageButton_3 (copy), v266 (copy), v280 (copy)
        if l_TextButton_11.Active then
            scrollStamp = tick();
            local v308 = v307 - l_TextButton_11.AbsolutePosition.y;
            if v232 then
                v232:disconnect();
                v232 = nil;
            end;
            if v233 then
                v233:disconnect();
                v233 = nil;
            end;
            local v309 = false;
            do
                local l_v309_0 = v309;
                v232 = l_ImageButton_3.MouseMoved:connect(function(v311, v312) --[[ Line: 1554 ]]
                    -- upvalues: l_v309_0 (ref), v266 (ref), v308 (copy), v280 (ref)
                    if l_v309_0 then
                        return;
                    else
                        l_v309_0 = true;
                        if v266(v311, v312, v308) then
                            v280();
                        end;
                        l_v309_0 = false;
                        return;
                    end;
                end);
                v233 = l_ImageButton_3.MouseButton1Up:connect(function() --[[ Line: 1564 ]]
                    -- upvalues: l_ImageButton_3 (ref), v232 (ref), v233 (ref)
                    scrollStamp = tick();
                    l_ImageButton_3.Parent = nil;
                    v232:disconnect();
                    v232 = nil;
                    v233:disconnect();
                    drag = nil;
                end);
                local l_l_ImageButton_3_2 = l_ImageButton_3;
                local l_l_TextButton_11_2 = l_TextButton_11;
                while l_l_TextButton_11_2 and not l_l_TextButton_11_2:IsA("LayerCollector") do
                    l_l_TextButton_11_2 = l_l_TextButton_11_2.Parent;
                end;
                l_l_ImageButton_3_2.Parent = l_l_TextButton_11_2;
            end;
        end;
    end);
    l_TextButton_10.MouseButton1Down:connect(function() --[[ Line: 1576 ]]
        -- upvalues: v297 (copy)
        v297();
    end);
    l_TextButton_10.MouseButton1Up:connect(function() --[[ Line: 1579 ]]
        scrollStamp = tick();
    end);
    v247.MouseButton1Up:connect(function() --[[ Line: 1583 ]]
        scrollStamp = tick();
    end);
    v247.MouseButton1Down:connect(function() --[[ Line: 1586 ]]
        -- upvalues: v305 (copy)
        v305();
    end);
    l_TextButton_11.MouseButton1Up:connect(function() --[[ Line: 1590 ]]
        scrollStamp = tick();
    end);
    local function _(v315) --[[ Line: 1594 ]] --[[ Name: heightCheck ]]
        -- upvalues: v231 (ref), v285 (copy)
        if v231 and v315.AbsolutePosition.Y + v315.AbsoluteSize.Y > v231 then
            v231 = v315.AbsolutePosition.Y + v315.AbsoluteSize.Y;
        elseif not v231 then
            v231 = v315.AbsolutePosition.Y + v315.AbsoluteSize.Y;
        end;
        v285();
    end;
    local function _() --[[ Line: 1603 ]] --[[ Name: highLowRecheck ]]
        -- upvalues: v230 (ref), v231 (ref), l_Frame_7 (copy), v267 (copy), v285 (copy)
        local l_v230_0 = v230;
        local l_v231_0 = v231;
        v230 = nil;
        v231 = nil;
        local l_l_Frame_7_Children_3 = l_Frame_7:GetChildren();
        for v320 = 1, #l_l_Frame_7_Children_3 do
            v267(l_l_Frame_7_Children_3[v320]);
        end;
        if v230 ~= l_v230_0 or v231 ~= l_v231_0 then
            v285();
        end;
    end;
    local function _(v322, v323) --[[ Line: 1615 ]] --[[ Name: descendantChanged ]]
        -- upvalues: v234 (ref), v230 (ref), v231 (ref), l_Frame_7 (copy), v267 (copy), v285 (copy)
        if v234 then
            return;
        elseif not v322.Visible then
            return;
        else
            if v323 == "Size" or v323 == "Position" then
                wait();
                local l_v230_1 = v230;
                local l_v231_1 = v231;
                v230 = nil;
                v231 = nil;
                local l_l_Frame_7_Children_4 = l_Frame_7:GetChildren();
                for v327 = 1, #l_l_Frame_7_Children_4 do
                    v267(l_l_Frame_7_Children_4[v327]);
                end;
                if v230 ~= l_v230_1 or v231 ~= l_v231_1 then
                    v285();
                end;
            end;
            return;
        end;
    end;
    l_Frame_7.DescendantAdded:connect(function(v329) --[[ Line: 1625 ]]
        -- upvalues: v230 (ref), v231 (ref), l_Frame_7 (copy), v267 (copy), v285 (copy), v235 (copy), v234 (ref)
        if not v329:IsA("GuiObject") then
            return;
        else
            if v329.Visible then
                wait();
                local l_v230_2 = v230;
                local l_v231_2 = v231;
                v230 = nil;
                v231 = nil;
                local l_l_Frame_7_Children_5 = l_Frame_7:GetChildren();
                for v333 = 1, #l_l_Frame_7_Children_5 do
                    v267(l_l_Frame_7_Children_5[v333]);
                end;
                if v230 ~= l_v230_2 or v231 ~= l_v231_2 then
                    v285();
                end;
            end;
            v235[v329] = v329.Changed:connect(function(v334) --[[ Line: 1633 ]]
                -- upvalues: v329 (copy), v234 (ref), v230 (ref), v231 (ref), l_Frame_7 (ref), v267 (ref), v285 (ref)
                local l_v329_0 = v329;
                if v234 then
                    return;
                elseif not l_v329_0.Visible then
                    return;
                else
                    if v334 == "Size" or v334 == "Position" then
                        wait();
                        local l_v230_3 = v230;
                        local l_v231_3 = v231;
                        v230 = nil;
                        v231 = nil;
                        local l_l_Frame_7_Children_6 = l_Frame_7:GetChildren();
                        for v339 = 1, #l_l_Frame_7_Children_6 do
                            v267(l_l_Frame_7_Children_6[v339]);
                        end;
                        if v230 ~= l_v230_3 or v231 ~= l_v231_3 then
                            v285();
                        end;
                    end;
                    return;
                end;
            end);
            return;
        end;
    end);
    l_Frame_7.DescendantRemoving:connect(function(v340) --[[ Line: 1636 ]]
        -- upvalues: v235 (copy), v230 (ref), v231 (ref), l_Frame_7 (copy), v267 (copy), v285 (copy)
        if not v340:IsA("GuiObject") then
            return;
        else
            if v235[v340] then
                v235[v340]:disconnect();
                v235[v340] = nil;
            end;
            wait();
            local l_v230_4 = v230;
            local l_v231_4 = v231;
            v230 = nil;
            v231 = nil;
            local l_l_Frame_7_Children_7 = l_Frame_7:GetChildren();
            for v344 = 1, #l_l_Frame_7_Children_7 do
                v267(l_l_Frame_7_Children_7[v344]);
            end;
            if v230 ~= l_v230_4 or v231 ~= l_v231_4 then
                v285();
            end;
            return;
        end;
    end);
    l_Frame_7.Changed:connect(function(v345) --[[ Line: 1646 ]]
        -- upvalues: v231 (ref), v230 (ref), l_Frame_7 (copy), v267 (copy), v285 (copy)
        if v345 == "AbsoluteSize" then
            if not v231 or not v230 then
                return;
            else
                local l_v230_5 = v230;
                local l_v231_5 = v231;
                v230 = nil;
                v231 = nil;
                local l_l_Frame_7_Children_8 = l_Frame_7:GetChildren();
                for v349 = 1, #l_l_Frame_7_Children_8 do
                    v267(l_l_Frame_7_Children_8[v349]);
                end;
                if v230 ~= l_v230_5 or v231 ~= l_v231_5 then
                    v285();
                end;
                v285();
            end;
        end;
    end);
    return l_Frame_7, l_Frame_8;
end;
v0.CreateScrollingFrame = function(v350, v351) --[[ Line: 1658 ]]
    local l_Frame_12 = Instance.new("Frame");
    l_Frame_12.Name = "ScrollingFrame";
    l_Frame_12.BackgroundTransparency = 1;
    l_Frame_12.Size = UDim2.new(1, 0, 1, 0);
    local l_ImageButton_4 = Instance.new("ImageButton");
    l_ImageButton_4.Name = "ScrollUpButton";
    l_ImageButton_4.BackgroundTransparency = 1;
    l_ImageButton_4.Image = "rbxasset://textures/ui/scrollbuttonUp.png";
    l_ImageButton_4.Size = UDim2.new(0, 17, 0, 17);
    local l_ImageButton_5 = Instance.new("ImageButton");
    l_ImageButton_5.Name = "ScrollDownButton";
    l_ImageButton_5.BackgroundTransparency = 1;
    l_ImageButton_5.Image = "rbxasset://textures/ui/scrollbuttonDown.png";
    l_ImageButton_5.Size = UDim2.new(0, 17, 0, 17);
    local l_ImageButton_6 = Instance.new("ImageButton");
    l_ImageButton_6.Name = "ScrollBar";
    l_ImageButton_6.Image = "rbxasset://textures/ui/scrollbar.png";
    l_ImageButton_6.BackgroundTransparency = 1;
    l_ImageButton_6.Size = UDim2.new(0, 18, 0, 150);
    local v356 = 0;
    local l_ImageButton_7 = Instance.new("ImageButton");
    l_ImageButton_7.Image = "https://www.roblox.com/asset/?id=61367186";
    l_ImageButton_7.Size = UDim2.new(1, 0, 0, 16);
    l_ImageButton_7.BackgroundTransparency = 1;
    l_ImageButton_7.Name = "ScrollDrag";
    l_ImageButton_7.Active = true;
    l_ImageButton_7.Parent = l_ImageButton_6;
    local l_ImageButton_8 = Instance.new("ImageButton");
    l_ImageButton_8.Active = false;
    l_ImageButton_8.Size = UDim2.new(1.5, 0, 1.5, 0);
    l_ImageButton_8.AutoButtonColor = false;
    l_ImageButton_8.BackgroundTransparency = 1;
    l_ImageButton_8.Name = "mouseDrag";
    l_ImageButton_8.Position = UDim2.new(-0.25, 0, -0.25, 0);
    l_ImageButton_8.ZIndex = 10;
    local v359 = "simple";
    if v351 and tostring(v351) then
        v359 = v351;
    end;
    local v360 = 1;
    local v361 = 0;
    local v362 = 0;
    local function v383() --[[ Line: 1711 ]]
        -- upvalues: v362 (ref), v350 (copy), l_Frame_12 (copy), l_ImageButton_4 (copy), l_ImageButton_5 (copy), l_ImageButton_7 (copy), v360 (ref), v361 (ref)
        v362 = 0;
        local v363 = {};
        if v350 then
            for _, v365 in ipairs(v350) do
                if v365.Parent == l_Frame_12 then
                    table.insert(v363, v365);
                end;
            end;
        else
            local l_l_Frame_12_Children_0 = l_Frame_12:GetChildren();
            if l_l_Frame_12_Children_0 then
                for _, v368 in ipairs(l_l_Frame_12_Children_0) do
                    if v368:IsA("GuiObject") then
                        table.insert(v363, v368);
                    end;
                end;
            end;
        end;
        if #v363 == 0 then
            l_ImageButton_4.Active = false;
            l_ImageButton_5.Active = false;
            l_ImageButton_7.Active = false;
            v360 = 1;
            return;
        else
            if v360 > #v363 then
                v360 = #v363;
            end;
            if v360 < 1 then
                v360 = 1;
            end;
            local l_Y_2 = l_Frame_12.AbsoluteSize.Y;
            local l_Y_3 = l_Frame_12.AbsoluteSize.Y;
            local l_X_0 = l_Frame_12.AbsoluteSize.X;
            local v372 = 0;
            local v373 = 0;
            local v374 = true;
            local v375 = 0;
            local v376 = #v363;
            local v377 = 0;
            v376 = v360;
            while v376 <= #v363 and v375 < l_Y_2 do
                v372 = v372 + v363[v376].AbsoluteSize.X;
                if l_X_0 <= v372 then
                    v375 = v375 + v377;
                    v377 = 0;
                    v372 = v363[v376].AbsoluteSize.X;
                end;
                if v377 < v363[v376].AbsoluteSize.Y then
                    v377 = v363[v376].AbsoluteSize.Y;
                end;
                v376 = v376 + 1;
            end;
            v375 = v375 + v377;
            v377 = 0;
            v376 = v360 - 1;
            v372 = 0;
            while v375 + v377 < l_Y_2 and v376 >= 1 do
                v372 = v372 + v363[v376].AbsoluteSize.X;
                v373 = v373 + 1;
                if l_X_0 <= v372 then
                    v361 = v373 - 1;
                    v373 = 0;
                    v372 = v363[v376].AbsoluteSize.X;
                    if v375 + v377 <= l_Y_2 then
                        v375 = v375 + v377;
                        if v360 <= v361 then
                            v360 = 1;
                            break;
                        else
                            v360 = v360 - v361;
                            v377 = 0;
                        end;
                    else
                        break;
                    end;
                end;
                if v377 < v363[v376].AbsoluteSize.Y then
                    v377 = v363[v376].AbsoluteSize.Y;
                end;
                v376 = v376 - 1;
            end;
            if v376 == 0 and v375 + v377 <= l_Y_2 then
                v360 = 1;
            end;
            v372 = 0;
            v373 = 0;
            v374 = true;
            local v378 = 0;
            local v379 = 0;
            local v380 = nil;
            if v363[1] then
                v380 = math.ceil(math.floor((math.fmod(l_Y_2, v363[1].AbsoluteSize.X))) / 2);
                v379 = math.ceil(math.floor((math.fmod(l_X_0, v363[1].AbsoluteSize.Y))) / 2);
            end;
            for v381, v382 in ipairs(v363) do
                if v381 < v360 then
                    v382.Visible = false;
                elseif l_Y_3 < 0 then
                    v382.Visible = false;
                else
                    if v374 then
                        v373 = v373 + 1;
                    end;
                    if l_X_0 <= v372 + v382.AbsoluteSize.X then
                        if v374 then
                            v361 = v373 - 1;
                            v374 = false;
                        end;
                        v372 = 0;
                        l_Y_3 = l_Y_3 - v382.AbsoluteSize.Y;
                    end;
                    v382.Position = UDim2.new(v382.Position.X.Scale, v372 + v379, 0, l_Y_2 - l_Y_3 + v380);
                    v372 = v372 + v382.AbsoluteSize.X;
                    v382.Visible = l_Y_3 - v382.AbsoluteSize.Y >= 0;
                    if v382.Visible then
                        v362 = v362 + 1;
                    end;
                    v378 = v382.AbsoluteSize;
                end;
            end;
            l_ImageButton_4.Active = v360 > 1;
            if v378 == 0 then
                l_ImageButton_5.Active = false;
            else
                l_ImageButton_5.Active = l_Y_3 - v378.Y < 0;
            end;
            l_ImageButton_7.Active = #v363 > v362;
            l_ImageButton_7.Visible = l_ImageButton_7.Active;
            return;
        end;
    end;
    local function v396() --[[ Line: 1873 ]]
        -- upvalues: v362 (ref), v350 (copy), l_Frame_12 (copy), l_ImageButton_4 (copy), l_ImageButton_5 (copy), l_ImageButton_7 (copy), v360 (ref)
        local v384 = {};
        v362 = 0;
        if v350 then
            for _, v386 in ipairs(v350) do
                if v386.Parent == l_Frame_12 then
                    table.insert(v384, v386);
                end;
            end;
        else
            local l_l_Frame_12_Children_1 = l_Frame_12:GetChildren();
            if l_l_Frame_12_Children_1 then
                for _, v389 in ipairs(l_l_Frame_12_Children_1) do
                    if v389:IsA("GuiObject") then
                        table.insert(v384, v389);
                    end;
                end;
            end;
        end;
        if #v384 == 0 then
            l_ImageButton_4.Active = false;
            l_ImageButton_5.Active = false;
            l_ImageButton_7.Active = false;
            v360 = 1;
            return;
        else
            if v360 > #v384 then
                v360 = #v384;
            end;
            local l_Y_4 = l_Frame_12.AbsoluteSize.Y;
            local l_Y_5 = l_Frame_12.AbsoluteSize.Y;
            local v392 = 0;
            local v393 = #v384;
            while v392 < l_Y_4 and v393 >= 1 do
                if v360 <= v393 then
                    v392 = v392 + v384[v393].AbsoluteSize.Y;
                elseif v392 + v384[v393].AbsoluteSize.Y <= l_Y_4 then
                    v392 = v392 + v384[v393].AbsoluteSize.Y;
                    if v360 <= 1 then
                        v360 = 1;
                        break;
                    else
                        v360 = v360 - 1;
                    end;
                else
                    break;
                end;
                v393 = v393 - 1;
            end;
            v393 = v360;
            for v394, v395 in ipairs(v384) do
                if v394 < v360 then
                    v395.Visible = false;
                elseif l_Y_5 < 0 then
                    v395.Visible = false;
                else
                    v395.Position = UDim2.new(v395.Position.X.Scale, v395.Position.X.Offset, 0, l_Y_4 - l_Y_5);
                    l_Y_5 = l_Y_5 - v395.AbsoluteSize.Y;
                    if l_Y_5 >= 0 then
                        v395.Visible = true;
                        v362 = v362 + 1;
                    else
                        v395.Visible = false;
                    end;
                end;
            end;
            l_ImageButton_4.Active = v360 > 1;
            l_ImageButton_5.Active = l_Y_5 < 0;
            l_ImageButton_7.Active = #v384 > v362;
            l_ImageButton_7.Visible = l_ImageButton_7.Active;
            return;
        end;
    end;
    local function v404() --[[ Line: 1961 ]]
        -- upvalues: l_Frame_12 (copy), l_ImageButton_7 (copy), v362 (ref), v360 (ref), l_ImageButton_6 (copy)
        local v397 = 0;
        local l_l_Frame_12_Children_2 = l_Frame_12:GetChildren();
        if l_l_Frame_12_Children_2 then
            for _, v400 in ipairs(l_l_Frame_12_Children_2) do
                if v400:IsA("GuiObject") then
                    v397 = v397 + 1;
                end;
            end;
        end;
        if not l_ImageButton_7.Parent then
            return;
        else
            local v401 = l_ImageButton_7.Parent.AbsoluteSize.y * (1 / (v397 - v362 + 1));
            if v401 < 16 then
                v401 = 16;
            end;
            l_ImageButton_7.Size = UDim2.new(l_ImageButton_7.Size.X.Scale, l_ImageButton_7.Size.X.Offset, l_ImageButton_7.Size.Y.Scale, v401);
            local v402 = (v360 - 1) / (v397 - v362);
            if v402 > 1 then
                v402 = 1;
            elseif v402 < 0 then
                v402 = 0;
            end;
            local v403 = 0;
            if v402 ~= 0 then
                v403 = v402 * l_ImageButton_6.AbsoluteSize.y - v402 * l_ImageButton_7.AbsoluteSize.y;
            end;
            l_ImageButton_7.Position = UDim2.new(l_ImageButton_7.Position.X.Scale, l_ImageButton_7.Position.X.Offset, l_ImageButton_7.Position.Y.Scale, v403);
            return;
        end;
    end;
    local v405 = false;
    local function v412() --[[ Line: 1991 ]]
        -- upvalues: v405 (ref), v359 (ref), v383 (copy), v396 (copy), v404 (copy)
        if v405 then
            return;
        else
            v405 = true;
            wait();
            local v406 = nil;
            local v407 = nil;
            if v359 == "grid" then
                local l_status_0, l_result_0 = pcall(function() --[[ Line: 1999 ]]
                    -- upvalues: v383 (ref)
                    v383();
                end);
                v406 = l_status_0;
                v407 = l_result_0;
            elseif v359 == "simple" then
                local l_status_1, l_result_1 = pcall(function() --[[ Line: 2001 ]]
                    -- upvalues: v396 (ref)
                    v396();
                end);
                v406 = l_status_1;
                v407 = l_result_1;
            end;
            if not v406 then
                print(v407);
            end;
            v404();
            v405 = false;
            return;
        end;
    end;
    local function _() --[[ Line: 2008 ]]
        -- upvalues: v360 (ref), v361 (ref), v412 (copy)
        v360 = v360 - v361;
        if v360 < 1 then
            v360 = 1;
        end;
        v412(nil);
    end;
    local function _() --[[ Line: 2014 ]]
        -- upvalues: v360 (ref), v361 (ref), v412 (copy)
        v360 = v360 + v361;
        v412(nil);
    end;
    local function v422(v415) --[[ Line: 2019 ]]
        -- upvalues: l_ImageButton_4 (copy), v356 (ref), l_ImageButton_8 (copy), l_ImageButton_6 (copy), v360 (ref), v361 (ref), v412 (copy), l_ImageButton_7 (copy)
        if l_ImageButton_4.Active then
            v356 = tick();
            local l_v356_0 = v356;
            local v417 = nil;
            do
                local l_v417_0 = v417;
                l_v417_0 = l_ImageButton_8.MouseButton1Up:connect(function() --[[ Line: 2024 ]]
                    -- upvalues: v356 (ref), l_ImageButton_8 (ref), l_v417_0 (ref)
                    v356 = tick();
                    l_ImageButton_8.Parent = nil;
                    l_v417_0:disconnect();
                end);
                local l_l_ImageButton_8_0 = l_ImageButton_8;
                local l_l_ImageButton_6_0 = l_ImageButton_6;
                while l_l_ImageButton_6_0 and not l_l_ImageButton_6_0:IsA("LayerCollector") do
                    l_l_ImageButton_6_0 = l_l_ImageButton_6_0.Parent;
                end;
                l_l_ImageButton_8_0.Parent = l_l_ImageButton_6_0;
                v360 = v360 - v361;
                if v360 < 1 then
                    v360 = 1;
                end;
                v412(nil);
                wait(0.2);
                l_l_ImageButton_8_0 = tick();
                local v421 = 0.1;
                while v356 == l_v356_0 do
                    v360 = v360 - v361;
                    if v360 < 1 then
                        v360 = 1;
                    end;
                    v412(nil);
                    if (not v415 or l_ImageButton_7.AbsolutePosition.y >= v415) and l_ImageButton_4.Active then
                        if tick() - l_l_ImageButton_8_0 > 5 then
                            v421 = 0;
                        elseif tick() - l_l_ImageButton_8_0 > 2 then
                            v421 = 0.06;
                        end;
                        wait(v421);
                    else
                        break;
                    end;
                end;
            end;
        end;
    end;
    local function v430(v423) --[[ Line: 2050 ]]
        -- upvalues: l_ImageButton_5 (copy), v356 (ref), l_ImageButton_8 (copy), l_ImageButton_6 (copy), v360 (ref), v361 (ref), v412 (copy), l_ImageButton_7 (copy)
        if l_ImageButton_5.Active then
            v356 = tick();
            local l_v356_1 = v356;
            local v425 = nil;
            do
                local l_v425_0 = v425;
                l_v425_0 = l_ImageButton_8.MouseButton1Up:connect(function() --[[ Line: 2055 ]]
                    -- upvalues: v356 (ref), l_ImageButton_8 (ref), l_v425_0 (ref)
                    v356 = tick();
                    l_ImageButton_8.Parent = nil;
                    l_v425_0:disconnect();
                end);
                local l_l_ImageButton_8_1 = l_ImageButton_8;
                local l_l_ImageButton_6_1 = l_ImageButton_6;
                while l_l_ImageButton_6_1 and not l_l_ImageButton_6_1:IsA("LayerCollector") do
                    l_l_ImageButton_6_1 = l_l_ImageButton_6_1.Parent;
                end;
                l_l_ImageButton_8_1.Parent = l_l_ImageButton_6_1;
                v360 = v360 + v361;
                v412(nil);
                wait(0.2);
                l_l_ImageButton_8_1 = tick();
                local v429 = 0.1;
                while v356 == l_v356_1 do
                    v360 = v360 + v361;
                    v412(nil);
                    if (not v423 or v423 >= l_ImageButton_7.AbsolutePosition.y + l_ImageButton_7.AbsoluteSize.x) and l_ImageButton_5.Active then
                        if tick() - l_l_ImageButton_8_1 > 5 then
                            v429 = 0;
                        elseif tick() - l_l_ImageButton_8_1 > 2 then
                            v429 = 0.06;
                        end;
                        wait(v429);
                    else
                        break;
                    end;
                end;
            end;
        end;
    end;
    l_ImageButton_7.MouseButton1Down:connect(function(_, v432) --[[ Line: 2082 ]]
        -- upvalues: l_ImageButton_7 (copy), v356 (ref), l_ImageButton_8 (copy), l_ImageButton_6 (copy), l_Frame_12 (copy), v361 (ref), v362 (ref), v360 (ref), v412 (copy)
        if l_ImageButton_7.Active then
            v356 = tick();
            local v433 = v432 - l_ImageButton_7.AbsolutePosition.y;
            local v434 = nil;
            local v435 = nil;
            v434 = l_ImageButton_8.MouseMoved:connect(function(_, v437) --[[ Line: 2088 ]]
                -- upvalues: l_ImageButton_6 (ref), l_ImageButton_7 (ref), v433 (copy), l_Frame_12 (ref), v361 (ref), v362 (ref), v360 (ref), v412 (ref)
                local l_y_0 = l_ImageButton_6.AbsolutePosition.y;
                local l_y_1 = l_ImageButton_6.AbsoluteSize.y;
                local l_y_2 = l_ImageButton_7.AbsoluteSize.y;
                local v441 = l_y_0 + l_y_1 - l_y_2;
                v437 = v437 - v433;
                v437 = (v437 < l_y_0 and l_y_0 or v441 < v437 and v441 or v437) - l_y_0;
                local v442 = 0;
                local l_l_Frame_12_Children_3 = l_Frame_12:GetChildren();
                if l_l_Frame_12_Children_3 then
                    for _, v445 in ipairs(l_l_Frame_12_Children_3) do
                        if v445:IsA("GuiObject") then
                            v442 = v442 + 1;
                        end;
                    end;
                end;
                local v446 = v437 / (l_y_1 - l_y_2);
                local l_v361_0 = v361;
                local v448 = math.floor(v446 * (v442 - (v362 - 1)) + 0.5) + l_v361_0;
                if v448 < v360 then
                    l_v361_0 = -l_v361_0;
                end;
                if v448 < 1 then
                    v448 = 1;
                end;
                v360 = v448;
                v412(nil);
            end);
            do
                local l_v434_0, l_v435_0 = v434, v435;
                l_v435_0 = l_ImageButton_8.MouseButton1Up:connect(function() --[[ Line: 2123 ]]
                    -- upvalues: v356 (ref), l_ImageButton_8 (ref), l_v434_0 (ref), l_v435_0 (ref)
                    v356 = tick();
                    l_ImageButton_8.Parent = nil;
                    l_v434_0:disconnect();
                    l_v434_0 = nil;
                    l_v435_0:disconnect();
                    drag = nil;
                end);
                local l_l_ImageButton_8_2 = l_ImageButton_8;
                local l_l_ImageButton_6_2 = l_ImageButton_6;
                while l_l_ImageButton_6_2 and not l_l_ImageButton_6_2:IsA("LayerCollector") do
                    l_l_ImageButton_6_2 = l_l_ImageButton_6_2.Parent;
                end;
                l_l_ImageButton_8_2.Parent = l_l_ImageButton_6_2;
            end;
        end;
    end);
    l_ImageButton_4.MouseButton1Down:connect(function() --[[ Line: 2136 ]]
        -- upvalues: v422 (copy)
        v422();
    end);
    l_ImageButton_4.MouseButton1Up:connect(function() --[[ Line: 2139 ]]
        -- upvalues: v356 (ref)
        v356 = tick();
    end);
    l_ImageButton_5.MouseButton1Up:connect(function() --[[ Line: 2144 ]]
        -- upvalues: v356 (ref)
        v356 = tick();
    end);
    l_ImageButton_5.MouseButton1Down:connect(function() --[[ Line: 2148 ]]
        -- upvalues: v430 (copy)
        v430();
    end);
    l_ImageButton_6.MouseButton1Up:connect(function() --[[ Line: 2152 ]]
        -- upvalues: v356 (ref)
        v356 = tick();
    end);
    l_ImageButton_6.MouseButton1Down:connect(function(_, v454) --[[ Line: 2156 ]]
        -- upvalues: l_ImageButton_7 (copy), v430 (copy), v422 (copy)
        if l_ImageButton_7.AbsoluteSize.y + l_ImageButton_7.AbsolutePosition.y < v454 then
            v430(v454);
            return;
        else
            if v454 < l_ImageButton_7.AbsolutePosition.y then
                v422(v454);
            end;
            return;
        end;
    end);
    l_Frame_12.ChildAdded:connect(function() --[[ Line: 2165 ]]
        -- upvalues: v412 (copy)
        v412(nil);
    end);
    l_Frame_12.ChildRemoved:connect(function() --[[ Line: 2169 ]]
        -- upvalues: v412 (copy)
        v412(nil);
    end);
    l_Frame_12.Changed:connect(function(v455) --[[ Line: 2174 ]]
        -- upvalues: v412 (copy)
        if v455 == "AbsoluteSize" then
            v412(nil);
        end;
    end);
    l_Frame_12.AncestryChanged:connect(function() --[[ Line: 2180 ]]
        -- upvalues: v412 (copy)
        v412(nil);
    end);
    return l_Frame_12, l_ImageButton_4, l_ImageButton_5, v412, l_ImageButton_6;
end;
local function v461(v456, v457, v458) --[[ Line: 2184 ]] --[[ Name: binaryGrow ]]
    if v457 < v456 then
        return v456;
    else
        local l_v456_0 = v456;
        while v456 <= v457 do
            local v460 = v456 + math.floor((v457 - v456) / 2);
            if v458(v460) and (l_v456_0 == nil or l_v456_0 < v460) then
                l_v456_0 = v460;
                v456 = v460 + 1;
            else
                v457 = v460 - 1;
            end;
        end;
        return l_v456_0;
    end;
end;
local function v467(v462, v463, v464) --[[ Line: 2206 ]] --[[ Name: binaryShrink ]]
    if v463 < v462 then
        return v462;
    else
        local l_v463_0 = v463;
        while v462 <= v463 do
            local v466 = v462 + math.floor((v463 - v462) / 2);
            if v464(v466) and (l_v463_0 == nil or v466 < l_v463_0) then
                l_v463_0 = v466;
                v463 = v466 - 1;
            else
                v462 = v466 + 1;
            end;
        end;
        return l_v463_0;
    end;
end;
local function v469(v468) --[[ Line: 2228 ]] --[[ Name: getGuiOwner ]]
    while true do
        if v468 ~= nil then
            if v468:IsA("ScreenGui") or v468:IsA("BillboardGui") then
                return v468;
            else
                v468 = v468.Parent;
            end;
        else
            return nil;
        end;
    end;
end;
v0.AutoTruncateTextObject = function(v470) --[[ Line: 2238 ]]
    -- upvalues: v469 (copy), v461 (copy), v467 (copy)
    local l_Text_0 = v470.Text;
    local v472 = v470:Clone();
    v472.Name = "Full" .. v470.Name;
    v472.BorderSizePixel = 0;
    v472.BackgroundTransparency = 0;
    v472.Text = l_Text_0;
    v472.TextXAlignment = Enum.TextXAlignment.Center;
    v472.Position = UDim2.new(0, -3, 0, 0);
    v472.Size = UDim2.new(0, 100, 1, 0);
    v472.Visible = false;
    v472.Parent = v470;
    local v473 = nil;
    local v474 = nil;
    local v475 = nil;
    local function v481() --[[ Line: 2256 ]]
        -- upvalues: v469 (ref), v470 (copy), l_Text_0 (ref), v474 (ref), v475 (ref), v461 (ref), v473 (ref), v472 (copy), v467 (ref)
        if v469(v470) == nil then
            return;
        else
            v470.Text = l_Text_0;
            if v470.TextFits then
                if v474 then
                    v474:disconnect();
                    v474 = nil;
                end;
                if v475 then
                    v475:disconnect();
                    v475 = nil;
                    return;
                end;
            else
                local v476 = string.len(l_Text_0);
                v470.Text = l_Text_0 .. "~";
                local v478 = v461(0, v476, function(v477) --[[ Line: 2277 ]]
                    -- upvalues: v470 (ref), l_Text_0 (ref)
                    if v477 == 0 then
                        v470.Text = "~";
                    else
                        v470.Text = string.sub(l_Text_0, 1, v477) .. "~";
                    end;
                    return v470.TextFits;
                end);
                v473 = string.sub(l_Text_0, 1, v478) .. "~";
                v470.Text = v473;
                if not v472.TextFits then
                    v472.Size = UDim2.new(0, 10000, 1, 0);
                end;
                local v480 = v467(v470.AbsoluteSize.X, v472.AbsoluteSize.X, function(v479) --[[ Line: 2296 ]]
                    -- upvalues: v472 (ref)
                    v472.Size = UDim2.new(0, v479, 1, 0);
                    return v472.TextFits;
                end);
                v472.Size = UDim2.new(0, v480 + 6, 1, 0);
                if v474 == nil then
                    v474 = v470.MouseEnter:connect(function() --[[ Line: 2305 ]]
                        -- upvalues: v472 (ref), v470 (ref)
                        v472.ZIndex = v470.ZIndex + 1;
                        v472.Visible = true;
                    end);
                end;
                if v475 == nil then
                    v475 = v470.MouseLeave:connect(function() --[[ Line: 2313 ]]
                        -- upvalues: v472 (ref)
                        v472.Visible = false;
                    end);
                end;
            end;
            return;
        end;
    end;
    v470.AncestryChanged:connect(v481);
    v470.Changed:connect(function(v482) --[[ Line: 2322 ]]
        -- upvalues: v481 (copy)
        if v482 == "AbsoluteSize" then
            v481();
        end;
    end);
    v481();
    return v470, function(v483) --[[ Line: 2330 ]] --[[ Name: changeText ]]
        -- upvalues: l_Text_0 (ref), v472 (copy), v481 (copy)
        l_Text_0 = v483;
        v472.Text = l_Text_0;
        v481();
    end;
end;
local function v491(v484, v485, v486, v487) --[[ Line: 2339 ]] --[[ Name: TransitionTutorialPages ]]
    if v484 then
        v484.Visible = false;
        if v486.Visible == false then
            v486.Size = v484.Size;
            v486.Position = v484.Position;
        end;
    elseif v486.Visible == false then
        v486.Size = UDim2.new(0, 50, 0, 50);
        v486.Position = UDim2.new(0.5, -25, 0.5, -25);
    end;
    v486.Visible = true;
    v487.Value = nil;
    local v488 = nil;
    local v489 = nil;
    if v485 then
        v485.Visible = true;
        v488 = v485.Size;
        v489 = v485.Position;
        v485.Visible = false;
    else
        v488 = UDim2.new(0, 50, 0, 50);
        v489 = UDim2.new(0.5, -25, 0.5, -25);
    end;
    v486:TweenSizeAndPosition(v488, v489, Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3, true, function(v490) --[[ Line: 2369 ]]
        -- upvalues: v486 (copy), v485 (copy), v487 (copy)
        if v490 == Enum.TweenStatus.Completed then
            v486.Visible = false;
            if v485 then
                v485.Visible = true;
                v487.Value = v485;
            end;
        end;
    end);
end;
v0.CreateTutorial = function(v492, v493, v494) --[[ Line: 2380 ]]
    -- upvalues: v491 (copy)
    local l_Frame_13 = Instance.new("Frame");
    l_Frame_13.Name = "Tutorial-" .. v492;
    l_Frame_13.BackgroundTransparency = 1;
    l_Frame_13.Size = UDim2.new(0.6, 0, 0.6, 0);
    l_Frame_13.Position = UDim2.new(0.2, 0, 0.2, 0);
    local l_Frame_14 = Instance.new("Frame");
    l_Frame_14.Name = "TransitionFrame";
    l_Frame_14.Style = Enum.FrameStyle.RobloxRound;
    l_Frame_14.Size = UDim2.new(0.6, 0, 0.6, 0);
    l_Frame_14.Position = UDim2.new(0.2, 0, 0.2, 0);
    l_Frame_14.Visible = false;
    l_Frame_14.Parent = l_Frame_13;
    local l_ObjectValue_0 = Instance.new("ObjectValue");
    l_ObjectValue_0.Name = "CurrentTutorialPage";
    l_ObjectValue_0.Value = nil;
    l_ObjectValue_0.Parent = l_Frame_13;
    local l_BoolValue_2 = Instance.new("BoolValue");
    l_BoolValue_2.Name = "Buttons";
    l_BoolValue_2.Value = v494;
    l_BoolValue_2.Parent = l_Frame_13;
    local l_Frame_15 = Instance.new("Frame");
    l_Frame_15.Name = "Pages";
    l_Frame_15.BackgroundTransparency = 1;
    l_Frame_15.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_15.Parent = l_Frame_13;
    local function v504() --[[ Line: 2411 ]] --[[ Name: getVisiblePageAndHideOthers ]]
        -- upvalues: l_Frame_15 (copy)
        local v500 = nil;
        local l_l_Frame_15_Children_0 = l_Frame_15:GetChildren();
        if l_l_Frame_15_Children_0 then
            for _, v503 in ipairs(l_l_Frame_15_Children_0) do
                if v503.Visible then
                    if v500 then
                        v503.Visible = false;
                    else
                        v500 = v503;
                    end;
                end;
            end;
        end;
        return v500;
    end;
    return l_Frame_13, function(v505) --[[ Line: 2428 ]]
        -- upvalues: v493 (copy), v504 (copy), l_Frame_15 (copy), v491 (ref), l_Frame_14 (copy), l_ObjectValue_0 (copy)
        if v505 or UserSettings().GameSettings:GetTutorialState(v493) == false then
            print("Showing tutorial-", v493);
            local v506 = v504();
            local l_TutorialPage1_0 = l_Frame_15:FindFirstChild("TutorialPage1");
            if l_TutorialPage1_0 then
                v491(v506, l_TutorialPage1_0, l_Frame_14, l_ObjectValue_0);
                return;
            else
                error("Could not find TutorialPage1");
            end;
        end;
    end, function() --[[ Line: 2442 ]]
        -- upvalues: v504 (copy), v491 (ref), l_Frame_14 (copy), l_ObjectValue_0 (copy), v493 (copy)
        local v508 = v504();
        if v508 then
            v491(v508, nil, l_Frame_14, l_ObjectValue_0);
        end;
        UserSettings().GameSettings:SetTutorialState(v493, true);
    end, function(v509) --[[ Line: 2452 ]]
        -- upvalues: l_Frame_15 (copy), v504 (copy), v491 (ref), l_Frame_14 (copy), l_ObjectValue_0 (copy)
        local l_l_Frame_15_FirstChild_0 = l_Frame_15:FindFirstChild("TutorialPage" .. v509);
        local v511 = v504();
        v491(v511, l_l_Frame_15_FirstChild_0, l_Frame_14, l_ObjectValue_0);
    end;
end;
local function v531(v512, v513, v514, v515) --[[ Line: 2461 ]] --[[ Name: CreateBasicTutorialPage ]]
    local l_Frame_16 = Instance.new("Frame");
    l_Frame_16.Name = "TutorialPage";
    l_Frame_16.Style = Enum.FrameStyle.RobloxRound;
    l_Frame_16.Size = UDim2.new(0.6, 0, 0.6, 0);
    l_Frame_16.Position = UDim2.new(0.2, 0, 0.2, 0);
    l_Frame_16.Visible = false;
    local l_TextLabel_4 = Instance.new("TextLabel");
    l_TextLabel_4.Name = "Header";
    l_TextLabel_4.Text = v512;
    l_TextLabel_4.BackgroundTransparency = 1;
    l_TextLabel_4.FontSize = Enum.FontSize.Size24;
    l_TextLabel_4.Font = Enum.Font.ArialBold;
    l_TextLabel_4.TextColor3 = Color3.new(1, 1, 1);
    l_TextLabel_4.TextXAlignment = Enum.TextXAlignment.Center;
    l_TextLabel_4.TextWrap = true;
    l_TextLabel_4.Size = UDim2.new(1, -55, 0, 22);
    l_TextLabel_4.Position = UDim2.new(0, 0, 0, 0);
    l_TextLabel_4.Parent = l_Frame_16;
    local l_ImageButton_9 = Instance.new("ImageButton");
    l_ImageButton_9.Name = "SkipButton";
    l_ImageButton_9.AutoButtonColor = false;
    l_ImageButton_9.BackgroundTransparency = 1;
    l_ImageButton_9.Image = "rbxasset://textures/ui/closeButton.png";
    l_ImageButton_9.MouseButton1Click:connect(function() --[[ Line: 2487 ]]
        -- upvalues: v514 (copy)
        v514();
    end);
    l_ImageButton_9.MouseEnter:connect(function() --[[ Line: 2490 ]]
        -- upvalues: l_ImageButton_9 (copy)
        l_ImageButton_9.Image = "rbxasset://textures/ui/closeButton_dn.png";
    end);
    l_ImageButton_9.MouseLeave:connect(function() --[[ Line: 2493 ]]
        -- upvalues: l_ImageButton_9 (copy)
        l_ImageButton_9.Image = "rbxasset://textures/ui/closeButton.png";
    end);
    l_ImageButton_9.Size = UDim2.new(0, 25, 0, 25);
    l_ImageButton_9.Position = UDim2.new(1, -25, 0, 0);
    l_ImageButton_9.Parent = l_Frame_16;
    if v515 then
        local l_TextButton_12 = Instance.new("TextButton");
        l_TextButton_12.Name = "DoneButton";
        l_TextButton_12.Style = Enum.ButtonStyle.RobloxButtonDefault;
        l_TextButton_12.Text = "Done";
        l_TextButton_12.TextColor3 = Color3.new(1, 1, 1);
        l_TextButton_12.Font = Enum.Font.ArialBold;
        l_TextButton_12.FontSize = Enum.FontSize.Size18;
        l_TextButton_12.Size = UDim2.new(0, 100, 0, 50);
        l_TextButton_12.Position = UDim2.new(0.5, -50, 1, -50);
        if v514 then
            l_TextButton_12.MouseButton1Click:connect(function() --[[ Line: 2513 ]]
                -- upvalues: v514 (copy)
                v514();
            end);
        end;
        l_TextButton_12.Parent = l_Frame_16;
    end;
    local l_Frame_17 = Instance.new("Frame");
    l_Frame_17.Name = "ContentFrame";
    l_Frame_17.BackgroundTransparency = 1;
    l_Frame_17.Position = UDim2.new(0, 0, 0, 25);
    l_Frame_17.Parent = l_Frame_16;
    local l_TextButton_13 = Instance.new("TextButton");
    l_TextButton_13.Name = "NextButton";
    l_TextButton_13.Text = "Next";
    l_TextButton_13.TextColor3 = Color3.new(1, 1, 1);
    l_TextButton_13.Font = Enum.Font.Arial;
    l_TextButton_13.FontSize = Enum.FontSize.Size18;
    l_TextButton_13.Style = Enum.ButtonStyle.RobloxButtonDefault;
    l_TextButton_13.Size = UDim2.new(0, 80, 0, 32);
    l_TextButton_13.Position = UDim2.new(0.5, 5, 1, -32);
    l_TextButton_13.Active = false;
    l_TextButton_13.Visible = false;
    l_TextButton_13.Parent = l_Frame_16;
    local l_TextButton_14 = Instance.new("TextButton");
    l_TextButton_14.Name = "PrevButton";
    l_TextButton_14.Text = "Previous";
    l_TextButton_14.TextColor3 = Color3.new(1, 1, 1);
    l_TextButton_14.Font = Enum.Font.Arial;
    l_TextButton_14.FontSize = Enum.FontSize.Size18;
    l_TextButton_14.Style = Enum.ButtonStyle.RobloxButton;
    l_TextButton_14.Size = UDim2.new(0, 80, 0, 32);
    l_TextButton_14.Position = UDim2.new(0.5, -85, 1, -32);
    l_TextButton_14.Active = false;
    l_TextButton_14.Visible = false;
    l_TextButton_14.Parent = l_Frame_16;
    if v515 then
        l_Frame_17.Size = UDim2.new(1, 0, 1, -75);
    else
        l_Frame_17.Size = UDim2.new(1, 0, 1, -22);
    end;
    local v523 = nil;
    local function _() --[[ Line: 2559 ]] --[[ Name: basicHandleResize ]]
        -- upvalues: l_Frame_16 (copy), v513 (copy)
        if l_Frame_16.Visible and l_Frame_16.Parent then
            local v524 = math.min(l_Frame_16.Parent.AbsoluteSize.X, l_Frame_16.Parent.AbsoluteSize.Y);
            v513(200, v524);
        end;
    end;
    l_Frame_16.Changed:connect(function(v526) --[[ Line: 2567 ]]
        -- upvalues: v523 (ref), l_Frame_16 (copy), v513 (copy)
        if v526 == "Parent" then
            if v523 ~= nil then
                v523:disconnect();
                v523 = nil;
            end;
            if l_Frame_16.Parent and l_Frame_16.Parent:IsA("GuiObject") then
                v523 = l_Frame_16.Parent.Changed:connect(function(v527) --[[ Line: 2575 ]]
                    -- upvalues: l_Frame_16 (ref), v513 (ref)
                    if v527 == "AbsoluteSize" then
                        wait();
                        if l_Frame_16.Visible and l_Frame_16.Parent then
                            local v528 = math.min(l_Frame_16.Parent.AbsoluteSize.X, l_Frame_16.Parent.AbsoluteSize.Y);
                            v513(200, v528);
                        end;
                    end;
                end);
                if l_Frame_16.Visible and l_Frame_16.Parent then
                    local v529 = math.min(l_Frame_16.Parent.AbsoluteSize.X, l_Frame_16.Parent.AbsoluteSize.Y);
                    v513(200, v529);
                end;
            end;
        end;
        if v526 == "Visible" and l_Frame_16.Visible and l_Frame_16.Parent then
            local v530 = math.min(l_Frame_16.Parent.AbsoluteSize.X, l_Frame_16.Parent.AbsoluteSize.Y);
            v513(200, v530);
        end;
    end);
    return l_Frame_16, l_Frame_17;
end;
v0.CreateTextTutorialPage = function(v532, v533, v534) --[[ Line: 2593 ]]
    -- upvalues: v467 (copy), v531 (copy)
    local v535 = nil;
    local _ = nil;
    local l_TextLabel_5 = Instance.new("TextLabel");
    l_TextLabel_5.BackgroundTransparency = 1;
    l_TextLabel_5.TextColor3 = Color3.new(1, 1, 1);
    l_TextLabel_5.Text = v533;
    l_TextLabel_5.TextWrap = true;
    l_TextLabel_5.TextXAlignment = Enum.TextXAlignment.Left;
    l_TextLabel_5.TextYAlignment = Enum.TextYAlignment.Center;
    l_TextLabel_5.Font = Enum.Font.Arial;
    l_TextLabel_5.FontSize = Enum.FontSize.Size14;
    l_TextLabel_5.Size = UDim2.new(1, 0, 1, 0);
    local v541, v542 = v531(v532, function(v538, v539) --[[ Line: 2608 ]] --[[ Name: handleResize ]]
        -- upvalues: v467 (ref), v535 (ref), l_TextLabel_5 (copy)
        size = v467(v538, v539, function(v540) --[[ Line: 2610 ]]
            -- upvalues: v535 (ref), l_TextLabel_5 (ref)
            v535.Size = UDim2.new(0, v540, 0, v540);
            return l_TextLabel_5.TextFits;
        end);
        v535.Size = UDim2.new(0, size, 0, size);
        v535.Position = UDim2.new(0.5, -size / 2, 0.5, -size / 2);
    end, v534);
    v535 = v541;
    l_TextLabel_5.Parent = v542;
    return v535;
end;
v0.CreateImageTutorialPage = function(v543, v544, v545, v546, v547, v548) --[[ Line: 2624 ]]
    -- upvalues: v467 (copy), v531 (copy)
    local v549 = nil;
    local _ = nil;
    local l_ImageLabel_4 = Instance.new("ImageLabel");
    l_ImageLabel_4.BackgroundTransparency = 1;
    l_ImageLabel_4.Image = v544;
    l_ImageLabel_4.Size = UDim2.new(0, v545, 0, v546);
    l_ImageLabel_4.Position = UDim2.new(0.5, -v545 / 2, 0.5, -v546 / 2);
    local v556, v557 = v531(v543, function(v552, v553) --[[ Line: 2634 ]] --[[ Name: handleResize ]]
        -- upvalues: v467 (ref), v545 (copy), v546 (copy), l_ImageLabel_4 (copy), v549 (ref)
        size = v467(v552, v553, function(v554) --[[ Line: 2636 ]]
            -- upvalues: v545 (ref), v546 (ref)
            local v555 = false;
            if v545 <= v554 then
                v555 = v546 <= v554;
            end;
            return v555;
        end);
        if v545 <= size and v546 <= size then
            l_ImageLabel_4.Size = UDim2.new(0, v545, 0, v546);
            l_ImageLabel_4.Position = UDim2.new(0.5, -v545 / 2, 0.5, -v546 / 2);
        elseif v546 < v545 then
            l_ImageLabel_4.Size = UDim2.new(1, 0, v546 / v545, 0);
            l_ImageLabel_4.Position = UDim2.new(0, 0, 0.5 - v546 / v545 / 2, 0);
        else
            l_ImageLabel_4.Size = UDim2.new(v545 / v546, 0, 1, 0);
            l_ImageLabel_4.Position = UDim2.new(0.5 - v545 / v546 / 2, 0, 0, 0);
        end;
        size = size + 50;
        v549.Size = UDim2.new(0, size, 0, size);
        v549.Position = UDim2.new(0.5, -size / 2, 0.5, -size / 2);
    end, v547, v548);
    v549 = v556;
    l_ImageLabel_4.Parent = v557;
    return v549;
end;
v0.AddTutorialPage = function(v558, v559) --[[ Line: 2664 ]]
    -- upvalues: v491 (copy)
    local l_TransitionFrame_0 = v558.TransitionFrame;
    local l_CurrentTutorialPage_0 = v558.CurrentTutorialPage;
    if not v558.Buttons.Value then
        v559.NextButton.Parent = nil;
        v559.PrevButton.Parent = nil;
    end;
    local l_Children_0 = v558.Pages:GetChildren();
    if l_Children_0 and #l_Children_0 > 0 then
        v559.Name = "TutorialPage" .. #l_Children_0 + 1;
        local v563 = l_Children_0[#l_Children_0];
        if not v563:IsA("GuiObject") then
            error("All elements under Pages must be GuiObjects");
        end;
        if v558.Buttons.Value then
            if v563.NextButton.Active then
                error("NextButton already Active on previousPage, please only add pages with RbxGui.AddTutorialPage function");
            end;
            v563.NextButton.MouseButton1Click:connect(function() --[[ Line: 2686 ]]
                -- upvalues: v491 (ref), v563 (copy), v559 (copy), l_TransitionFrame_0 (copy), l_CurrentTutorialPage_0 (copy)
                v491(v563, v559, l_TransitionFrame_0, l_CurrentTutorialPage_0);
            end);
            v563.NextButton.Active = true;
            v563.NextButton.Visible = true;
            if v559.PrevButton.Active then
                error("PrevButton already Active on tutorialPage, please only add pages with RbxGui.AddTutorialPage function");
            end;
            v559.PrevButton.MouseButton1Click:connect(function() --[[ Line: 2696 ]]
                -- upvalues: v491 (ref), v559 (copy), v563 (copy), l_TransitionFrame_0 (copy), l_CurrentTutorialPage_0 (copy)
                v491(v559, v563, l_TransitionFrame_0, l_CurrentTutorialPage_0);
            end);
            v559.PrevButton.Active = true;
            v559.PrevButton.Visible = true;
        end;
        v559.Parent = v558.Pages;
        return;
    else
        v559.Name = "TutorialPage1";
        v559.Parent = v558.Pages;
        return;
    end;
end;
v0.CreateSetPanel = function(v564, v565, v566, v567, v568, v569, v570) --[[ Line: 2711 ]]
    -- upvalues: v0 (copy)
    if not v564 then
        error("CreateSetPanel: userIdsForSets (first arg) is nil, should be a table of number ids");
    end;
    if type(v564) ~= "table" and type(v564) ~= "userdata" then
        error("CreateSetPanel: userIdsForSets (first arg) is of type " .. type(v564) .. ", should be of type table or userdata");
    end;
    if not v565 then
        error("CreateSetPanel: objectSelected (second arg) is nil, should be a callback function!");
    end;
    if type(v565) ~= "function" then
        error("CreateSetPanel: objectSelected (second arg) is of type " .. type(v565) .. ", should be of type function!");
    end;
    if v566 and type(v566) ~= "function" then
        error("CreateSetPanel: dialogClosed (third arg) is of type " .. type(v566) .. ", should be of type function!");
    end;
    if v569 == nil then
        v569 = false;
    end;
    local v571 = 1;
    local v572 = {};
    local v573 = {};
    local v574 = nil;
    local v575 = nil;
    local v576 = "NegX";
    local v577 = "None";
    local v578 = nil;
    local v579 = nil;
    local v580 = {
        CurrentCategory = nil, 
        Category = {}
    };
    local v581 = {};
    local v582 = nil;
    local v583 = nil;
    local v584 = nil;
    local v585 = game:GetService("ContentProvider").BaseUrl:lower();
    local v586 = string.gsub(v585, "www", "assetgame");
    if v570 then
        v584 = v586 .. "Game/Tools/ThumbnailAsset.ashx?fmt=png&wd=420&ht=420&assetversionid=";
        v583 = v586 .. "Game/Tools/ThumbnailAsset.ashx?fmt=png&wd=75&ht=75&assetversionid=";
    else
        v584 = v586 .. "Game/Tools/ThumbnailAsset.ashx?fmt=png&wd=420&ht=420&aid=";
        v583 = v586 .. "Game/Tools/ThumbnailAsset.ashx?fmt=png&wd=75&ht=75&aid=";
    end;
    local function v587(v588, v589) --[[ Line: 2767 ]] --[[ Name: drillDownSetZIndex ]]
        -- upvalues: v587 (copy)
        local l_v588_Children_0 = v588:GetChildren();
        for v591 = 1, #l_v588_Children_0 do
            if l_v588_Children_0[v591]:IsA("GuiObject") then
                l_v588_Children_0[v591].ZIndex = v589;
            end;
            v587(l_v588_Children_0[v591], v589);
        end;
    end;
    local v592 = nil;
    local v593 = {
        "Block", 
        "Vertical Ramp", 
        "Corner Wedge", 
        "Inverse Corner Wedge", 
        "Horizontal Ramp", 
        "Auto-Wedge"
    };
    local v594 = {};
    for v595 = 1, #v593 do
        v594[v593[v595]] = v595 - 1;
    end;
    v594[v593[#v593]] = 6;
    local function v610() --[[ Line: 2786 ]] --[[ Name: createWaterGui ]]
        -- upvalues: v576 (ref), v577 (ref), v0 (ref)
        local v596 = {
            "NegX", 
            "X", 
            "NegY", 
            "Y", 
            "NegZ", 
            "Z"
        };
        local v597 = {
            "None", 
            "Small", 
            "Medium", 
            "Strong", 
            "Max"
        };
        local l_Frame_18 = Instance.new("Frame");
        l_Frame_18.Name = "WaterFrame";
        l_Frame_18.Style = Enum.FrameStyle.RobloxSquare;
        l_Frame_18.Size = UDim2.new(0, 150, 0, 110);
        l_Frame_18.Visible = false;
        local l_TextLabel_6 = Instance.new("TextLabel");
        l_TextLabel_6.Name = "WaterForceLabel";
        l_TextLabel_6.BackgroundTransparency = 1;
        l_TextLabel_6.Size = UDim2.new(1, 0, 0, 12);
        l_TextLabel_6.Font = Enum.Font.ArialBold;
        l_TextLabel_6.FontSize = Enum.FontSize.Size12;
        l_TextLabel_6.TextColor3 = Color3.new(1, 1, 1);
        l_TextLabel_6.TextXAlignment = Enum.TextXAlignment.Left;
        l_TextLabel_6.Text = "Water Force";
        l_TextLabel_6.Parent = l_Frame_18;
        local v600 = l_TextLabel_6:Clone();
        v600.Name = "WaterForceDirectionLabel";
        v600.Text = "Water Force Direction";
        v600.Position = UDim2.new(0, 0, 0, 50);
        v600.Parent = l_Frame_18;
        local v601 = Instance.new("BindableEvent", l_Frame_18);
        v601.Name = "WaterTypeChangedEvent";
        local function v603(v602) --[[ Line: 2816 ]]
            -- upvalues: v576 (ref), v601 (copy), v577 (ref)
            v576 = v602;
            v601:Fire({
                v577, 
                v576
            });
        end;
        local function v605(v604) --[[ Line: 2820 ]]
            -- upvalues: v577 (ref), v601 (copy), v576 (ref)
            v577 = v604;
            v601:Fire({
                v577, 
                v576
            });
        end;
        local v606, v607 = v0.CreateDropDownMenu(v596, v603);
        v606.Size = UDim2.new(1, 0, 0, 25);
        v606.Position = UDim2.new(0, 0, 1, 3);
        v607("NegX");
        v606.Parent = v600;
        local v608, v609 = v0.CreateDropDownMenu(v597, v605);
        v609("None");
        v608.Size = UDim2.new(1, 0, 0, 25);
        v608.Position = UDim2.new(0, 0, 1, 3);
        v608.Parent = l_TextLabel_6;
        return l_Frame_18, v601;
    end;
    local function v624() --[[ Line: 2841 ]] --[[ Name: createSetGui ]]
        -- upvalues: v568 (copy), v567 (copy), v0 (ref), v587 (copy)
        local l_ScreenGui_0 = Instance.new("ScreenGui");
        l_ScreenGui_0.Name = "SetGui";
        local l_Frame_19 = Instance.new("Frame");
        l_Frame_19.Name = "SetPanel";
        l_Frame_19.Active = true;
        l_Frame_19.BackgroundTransparency = 1;
        if v568 then
            l_Frame_19.Position = v568;
        else
            l_Frame_19.Position = UDim2.new(0.2, 29, 0.1, 24);
        end;
        if v567 then
            l_Frame_19.Size = v567;
        else
            l_Frame_19.Size = UDim2.new(0.6, -58, 0.64, 0);
        end;
        l_Frame_19.Style = Enum.FrameStyle.RobloxRound;
        l_Frame_19.ZIndex = 6;
        l_Frame_19.Parent = l_ScreenGui_0;
        local l_Frame_20 = Instance.new("Frame");
        l_Frame_20.Name = "ItemPreview";
        l_Frame_20.BackgroundTransparency = 1;
        l_Frame_20.Position = UDim2.new(0.8, 5, 0.085, 0);
        l_Frame_20.Size = UDim2.new(0.21, 0, 0.9, 0);
        l_Frame_20.ZIndex = 6;
        l_Frame_20.Parent = l_Frame_19;
        local l_Frame_21 = Instance.new("Frame");
        l_Frame_21.Name = "TextPanel";
        l_Frame_21.BackgroundTransparency = 1;
        l_Frame_21.Position = UDim2.new(0, 0, 0.45, 0);
        l_Frame_21.Size = UDim2.new(1, 0, 0.55, 0);
        l_Frame_21.ZIndex = 6;
        l_Frame_21.Parent = l_Frame_20;
        local l_TextLabel_7 = Instance.new("TextLabel");
        l_TextLabel_7.Name = "RolloverText";
        l_TextLabel_7.BackgroundTransparency = 1;
        l_TextLabel_7.Size = UDim2.new(1, 0, 0, 48);
        l_TextLabel_7.ZIndex = 6;
        l_TextLabel_7.Font = Enum.Font.ArialBold;
        l_TextLabel_7.FontSize = Enum.FontSize.Size24;
        l_TextLabel_7.Text = "";
        l_TextLabel_7.TextColor3 = Color3.new(1, 1, 1);
        l_TextLabel_7.TextWrap = true;
        l_TextLabel_7.TextXAlignment = Enum.TextXAlignment.Left;
        l_TextLabel_7.TextYAlignment = Enum.TextYAlignment.Top;
        l_TextLabel_7.Parent = l_Frame_21;
        local l_ImageLabel_5 = Instance.new("ImageLabel");
        l_ImageLabel_5.Name = "LargePreview";
        l_ImageLabel_5.BackgroundTransparency = 1;
        l_ImageLabel_5.Image = "";
        l_ImageLabel_5.Size = UDim2.new(1, 0, 0, 170);
        l_ImageLabel_5.ZIndex = 6;
        l_ImageLabel_5.Parent = l_Frame_20;
        local l_Frame_22 = Instance.new("Frame");
        l_Frame_22.Name = "Sets";
        l_Frame_22.BackgroundTransparency = 1;
        l_Frame_22.Position = UDim2.new(0, 0, 0, 5);
        l_Frame_22.Size = UDim2.new(0.23, 0, 1, -5);
        l_Frame_22.ZIndex = 6;
        l_Frame_22.Parent = l_Frame_19;
        local l_Frame_23 = Instance.new("Frame");
        l_Frame_23.Name = "Line";
        l_Frame_23.BackgroundColor3 = Color3.new(1, 1, 1);
        l_Frame_23.BackgroundTransparency = 0.7;
        l_Frame_23.BorderSizePixel = 0;
        l_Frame_23.Position = UDim2.new(1, -3, 0.06, 0);
        l_Frame_23.Size = UDim2.new(0, 3, 0.9, 0);
        l_Frame_23.ZIndex = 6;
        l_Frame_23.Parent = l_Frame_22;
        local v619, v620 = v0.CreateTrueScrollingFrame();
        v619.Size = UDim2.new(1, -6, 0.94, 0);
        v619.Position = UDim2.new(0, 0, 0.06, 0);
        v619.BackgroundTransparency = 1;
        v619.Name = "SetsLists";
        v619.ZIndex = 6;
        v619.Parent = l_Frame_22;
        v587(v620, 7);
        local l_TextLabel_8 = Instance.new("TextLabel");
        l_TextLabel_8.Name = "SetsHeader";
        l_TextLabel_8.BackgroundTransparency = 1;
        l_TextLabel_8.Size = UDim2.new(0, 47, 0, 24);
        l_TextLabel_8.ZIndex = 6;
        l_TextLabel_8.Font = Enum.Font.ArialBold;
        l_TextLabel_8.FontSize = Enum.FontSize.Size24;
        l_TextLabel_8.Text = "Sets";
        l_TextLabel_8.TextColor3 = Color3.new(1, 1, 1);
        l_TextLabel_8.TextXAlignment = Enum.TextXAlignment.Left;
        l_TextLabel_8.TextYAlignment = Enum.TextYAlignment.Top;
        l_TextLabel_8.Parent = l_Frame_22;
        local l_TextButton_15 = Instance.new("TextButton");
        l_TextButton_15.Name = "CancelButton";
        l_TextButton_15.Position = UDim2.new(1, -32, 0, -2);
        l_TextButton_15.Size = UDim2.new(0, 34, 0, 34);
        l_TextButton_15.Style = Enum.ButtonStyle.RobloxButtonDefault;
        l_TextButton_15.ZIndex = 6;
        l_TextButton_15.Text = "";
        l_TextButton_15.Modal = true;
        l_TextButton_15.Parent = l_Frame_19;
        local l_ImageLabel_6 = Instance.new("ImageLabel");
        l_ImageLabel_6.Name = "CancelImage";
        l_ImageLabel_6.BackgroundTransparency = 1;
        l_ImageLabel_6.Image = "https://www.roblox.com/asset/?id=54135717";
        l_ImageLabel_6.Position = UDim2.new(0, -2, 0, -2);
        l_ImageLabel_6.Size = UDim2.new(0, 16, 0, 16);
        l_ImageLabel_6.ZIndex = 6;
        l_ImageLabel_6.Parent = l_TextButton_15;
        return l_ScreenGui_0;
    end;
    local function v627(v625) --[[ Line: 2969 ]] --[[ Name: createSetButton ]]
        local l_TextButton_16 = Instance.new("TextButton");
        if v625 then
            l_TextButton_16.Text = v625;
        else
            l_TextButton_16.Text = "";
        end;
        l_TextButton_16.AutoButtonColor = false;
        l_TextButton_16.BackgroundTransparency = 1;
        l_TextButton_16.BackgroundColor3 = Color3.new(1, 1, 1);
        l_TextButton_16.BorderSizePixel = 0;
        l_TextButton_16.Size = UDim2.new(1, -5, 0, 18);
        l_TextButton_16.ZIndex = 6;
        l_TextButton_16.Visible = false;
        l_TextButton_16.Font = Enum.Font.Arial;
        l_TextButton_16.FontSize = Enum.FontSize.Size18;
        l_TextButton_16.TextColor3 = Color3.new(1, 1, 1);
        l_TextButton_16.TextXAlignment = Enum.TextXAlignment.Left;
        return l_TextButton_16;
    end;
    local _ = function(v628, v629, _, _, _) --[[ Line: 2990 ]] --[[ Name: buildSetButton ]]
        -- upvalues: v627 (copy)
        local v633 = v627(v628);
        v633.Text = v628;
        v633.Name = "SetButton";
        v633.Visible = true;
        local l_IntValue_4 = Instance.new("IntValue");
        l_IntValue_4.Name = "SetId";
        l_IntValue_4.Value = v629;
        l_IntValue_4.Parent = v633;
        local l_StringValue_0 = Instance.new("StringValue");
        l_StringValue_0.Name = "SetName";
        l_StringValue_0.Value = v628;
        l_StringValue_0.Parent = v633;
        return v633;
    end;
    local function v650(v637) --[[ Line: 3009 ]] --[[ Name: processCategory ]]
        -- upvalues: v569 (ref), v627 (copy)
        local v638 = {};
        local v639 = 0;
        for v640 = 1, #v637 do
            if not v569 and v637[v640].Name == "Beta" then
                v639 = v639 + 1;
            else
                local v641 = v640 - v639;
                local l_Name_0 = v637[v640].Name;
                local l_CategoryId_0 = v637[v640].CategoryId;
                local _ = v637[v640].ImageAssetId;
                local _ = v640 - v639;
                local _ = #v637;
                local v647 = v627(l_Name_0);
                v647.Text = l_Name_0;
                v647.Name = "SetButton";
                v647.Visible = true;
                local l_IntValue_5 = Instance.new("IntValue");
                l_IntValue_5.Name = "SetId";
                l_IntValue_5.Value = l_CategoryId_0;
                l_IntValue_5.Parent = v647;
                local l_StringValue_1 = Instance.new("StringValue");
                l_StringValue_1.Name = "SetName";
                l_StringValue_1.Value = l_Name_0;
                l_StringValue_1.Parent = v647;
                v638[v641] = v647;
            end;
        end;
        return v638;
    end;
    local function v652() --[[ Line: 3022 ]] --[[ Name: handleResize ]]
        -- upvalues: v575 (ref)
        wait();
        local l_ItemPreview_0 = v575.SetPanel.ItemPreview;
        l_ItemPreview_0.LargePreview.Size = UDim2.new(1, 0, 0, l_ItemPreview_0.AbsoluteSize.X);
        l_ItemPreview_0.LargePreview.Position = UDim2.new(0.5, -l_ItemPreview_0.LargePreview.AbsoluteSize.X / 2, 0, 0);
        l_ItemPreview_0.TextPanel.Position = UDim2.new(0, 0, 0, l_ItemPreview_0.LargePreview.AbsoluteSize.Y);
        l_ItemPreview_0.TextPanel.Size = UDim2.new(1, 0, 0, l_ItemPreview_0.AbsoluteSize.Y - l_ItemPreview_0.LargePreview.AbsoluteSize.Y);
    end;
    local function v659() --[[ Line: 3033 ]] --[[ Name: makeInsertAssetButton ]]
        local l_Frame_24 = Instance.new("Frame");
        l_Frame_24.Name = "InsertAssetButtonExample";
        l_Frame_24.Position = UDim2.new(0, 128, 0, 64);
        l_Frame_24.Size = UDim2.new(0, 64, 0, 64);
        l_Frame_24.BackgroundTransparency = 1;
        l_Frame_24.ZIndex = 6;
        l_Frame_24.Visible = false;
        local l_IntValue_6 = Instance.new("IntValue");
        l_IntValue_6.Name = "AssetId";
        l_IntValue_6.Value = 0;
        l_IntValue_6.Parent = l_Frame_24;
        local l_StringValue_2 = Instance.new("StringValue");
        l_StringValue_2.Name = "AssetName";
        l_StringValue_2.Value = "";
        l_StringValue_2.Parent = l_Frame_24;
        local l_TextButton_17 = Instance.new("TextButton");
        l_TextButton_17.Name = "Button";
        l_TextButton_17.Text = "";
        l_TextButton_17.Style = Enum.ButtonStyle.RobloxButton;
        l_TextButton_17.Position = UDim2.new(0.025, 0, 0.025, 0);
        l_TextButton_17.Size = UDim2.new(0.95, 0, 0.95, 0);
        l_TextButton_17.ZIndex = 6;
        l_TextButton_17.Parent = l_Frame_24;
        local l_ImageLabel_7 = Instance.new("ImageLabel");
        l_ImageLabel_7.Name = "ButtonImage";
        l_ImageLabel_7.Image = "";
        l_ImageLabel_7.Position = UDim2.new(0, -7, 0, -7);
        l_ImageLabel_7.Size = UDim2.new(1, 14, 1, 14);
        l_ImageLabel_7.BackgroundTransparency = 1;
        l_ImageLabel_7.ZIndex = 7;
        l_ImageLabel_7.Parent = l_TextButton_17;
        local v658 = l_ImageLabel_7:clone();
        v658.Name = "ConfigIcon";
        v658.Visible = false;
        v658.Position = UDim2.new(1, -23, 1, -24);
        v658.Size = UDim2.new(0, 16, 0, 16);
        v658.Image = "";
        v658.ZIndex = 6;
        v658.Parent = l_Frame_24;
        return l_Frame_24;
    end;
    local function v661(v660) --[[ Line: 3082 ]] --[[ Name: showLargePreview ]]
        -- upvalues: v584 (ref), v575 (ref)
        if v660:FindFirstChild("AssetId") then
            delay(0, function() --[[ Line: 3084 ]]
                -- upvalues: v584 (ref), v660 (copy), v575 (ref)
                game:GetService("ContentProvider"):Preload(v584 .. tostring(v660.AssetId.Value));
                v575.SetPanel.ItemPreview.LargePreview.Image = v584 .. tostring(v660.AssetId.Value);
            end);
        end;
        if v660:FindFirstChild("AssetName") then
            v575.SetPanel.ItemPreview.TextPanel.RolloverText.Text = v660.AssetName.Value;
        end;
    end;
    local function _(v662) --[[ Line: 3094 ]] --[[ Name: selectTerrainShape ]]
        -- upvalues: v592 (ref), v565 (copy)
        if v592 then
            v565(tostring(v592.AssetName.Value), tonumber(v592.AssetId.Value), v662);
        end;
    end;
    local function v668(v664, v665) --[[ Line: 3100 ]] --[[ Name: createTerrainTypeButton ]]
        -- upvalues: v594 (copy), v592 (ref), v565 (copy)
        local l_TextButton_18 = Instance.new("TextButton");
        l_TextButton_18.Name = v664 .. "Button";
        l_TextButton_18.Font = Enum.Font.ArialBold;
        l_TextButton_18.FontSize = Enum.FontSize.Size14;
        l_TextButton_18.BorderSizePixel = 0;
        l_TextButton_18.TextColor3 = Color3.new(1, 1, 1);
        l_TextButton_18.Text = v664;
        l_TextButton_18.TextXAlignment = Enum.TextXAlignment.Left;
        l_TextButton_18.BackgroundTransparency = 1;
        l_TextButton_18.ZIndex = v665.ZIndex + 1;
        l_TextButton_18.Size = UDim2.new(0, v665.Size.X.Offset - 2, 0, 16);
        l_TextButton_18.Position = UDim2.new(0, 1, 0, 0);
        l_TextButton_18.MouseEnter:connect(function() --[[ Line: 3114 ]]
            -- upvalues: l_TextButton_18 (copy)
            l_TextButton_18.BackgroundTransparency = 0;
            l_TextButton_18.TextColor3 = Color3.new(0, 0, 0);
        end);
        l_TextButton_18.MouseLeave:connect(function() --[[ Line: 3119 ]]
            -- upvalues: l_TextButton_18 (copy)
            l_TextButton_18.BackgroundTransparency = 1;
            l_TextButton_18.TextColor3 = Color3.new(1, 1, 1);
        end);
        l_TextButton_18.MouseButton1Click:connect(function() --[[ Line: 3124 ]]
            -- upvalues: l_TextButton_18 (copy), v594 (ref), v592 (ref), v565 (ref)
            l_TextButton_18.BackgroundTransparency = 1;
            l_TextButton_18.TextColor3 = Color3.new(1, 1, 1);
            if l_TextButton_18.Parent and l_TextButton_18.Parent:IsA("GuiObject") then
                l_TextButton_18.Parent.Visible = false;
            end;
            local v667 = v594[l_TextButton_18.Text];
            if v592 then
                v565(tostring(v592.AssetName.Value), tonumber(v592.AssetId.Value), v667);
            end;
        end);
        return l_TextButton_18;
    end;
    local function v673(v669) --[[ Line: 3136 ]] --[[ Name: createTerrainDropDownMenu ]]
        -- upvalues: v575 (ref), v593 (copy), v668 (copy)
        local l_Frame_25 = Instance.new("Frame");
        l_Frame_25.Name = "TerrainDropDown";
        l_Frame_25.BackgroundColor3 = Color3.new(0, 0, 0);
        l_Frame_25.BorderColor3 = Color3.new(1, 0, 0);
        l_Frame_25.Size = UDim2.new(0, 200, 0, 0);
        l_Frame_25.Visible = false;
        l_Frame_25.ZIndex = v669;
        l_Frame_25.Parent = v575;
        for v671 = 1, #v593 do
            local v672 = v668(v593[v671], l_Frame_25);
            v672.Position = UDim2.new(0, 1, 0, (v671 - 1) * v672.Size.Y.Offset);
            v672.Parent = l_Frame_25;
            l_Frame_25.Size = UDim2.new(0, 200, 0, l_Frame_25.Size.Y.Offset + v672.Size.Y.Offset);
        end;
        l_Frame_25.MouseLeave:connect(function() --[[ Line: 3153 ]]
            -- upvalues: l_Frame_25 (copy)
            l_Frame_25.Visible = false;
        end);
    end;
    local function v676(v674) --[[ Line: 3159 ]] --[[ Name: createDropDownMenuButton ]]
        -- upvalues: v575 (ref), v673 (copy), v592 (ref)
        local l_ImageButton_10 = Instance.new("ImageButton");
        l_ImageButton_10.Name = "DropDownButton";
        l_ImageButton_10.Image = "https://www.roblox.com/asset/?id=67581509";
        l_ImageButton_10.BackgroundTransparency = 1;
        l_ImageButton_10.Size = UDim2.new(0, 16, 0, 16);
        l_ImageButton_10.Position = UDim2.new(1, -24, 0, 6);
        l_ImageButton_10.ZIndex = v674.ZIndex + 2;
        l_ImageButton_10.Parent = v674;
        if not v575:FindFirstChild("TerrainDropDown") then
            v673(8);
        end;
        l_ImageButton_10.MouseButton1Click:connect(function() --[[ Line: 3173 ]]
            -- upvalues: v575 (ref), v674 (copy), v592 (ref)
            v575.TerrainDropDown.Visible = true;
            v575.TerrainDropDown.Position = UDim2.new(0, v674.AbsolutePosition.X, 0, v674.AbsolutePosition.Y);
            v592 = v674;
        end);
    end;
    local function v679() --[[ Line: 3180 ]] --[[ Name: buildInsertButton ]]
        -- upvalues: v659 (copy), v580 (copy), v676 (copy), v661 (copy)
        local v677 = v659();
        v677.Name = "InsertAssetButton";
        v677.Visible = true;
        if v580.Category[v580.CurrentCategory].SetName == "High Scalability" then
            v676(v677);
        end;
        local v678 = nil;
        return v677, (v677.MouseEnter:connect(function() --[[ Line: 3190 ]]
            -- upvalues: v678 (ref), v677 (copy), v661 (ref)
            v678 = v677;
            delay(0.1, function() --[[ Line: 3192 ]]
                -- upvalues: v678 (ref), v677 (ref), v661 (ref)
                if v678 == v677 then
                    v661(v677);
                end;
            end);
        end));
    end;
    local function v684(v680) --[[ Line: 3201 ]] --[[ Name: realignButtonGrid ]]
        -- upvalues: v572 (ref)
        local v681 = 0;
        local v682 = 0;
        for v683 = 1, #v572 do
            v572[v683].Position = UDim2.new(0, v681 * 64, 0, v682 * 64);
            v681 = v681 + 1;
            if v680 <= v681 then
                v681 = 0;
                v682 = v682 + 1;
            end;
        end;
    end;
    local function v690(v685, v686, v687, v688) --[[ Line: 3214 ]] --[[ Name: setInsertButtonImageBehavior ]]
        -- upvalues: v583 (ref), v573 (ref), v580 (copy), v578 (ref), v565 (copy)
        if v686 then
            v685.AssetName.Value = v687;
            v685.AssetId.Value = v688;
            if v583 .. v688 ~= v685.Button.ButtonImage.Image then
                delay(0, function() --[[ Line: 3220 ]]
                    -- upvalues: v583 (ref), v688 (copy), v685 (copy)
                    game:GetService("ContentProvider"):Preload(v583 .. v688);
                    if v685:findFirstChild("Button") then
                        v685.Button.ButtonImage.Image = v583 .. v688;
                    end;
                end);
            end;
            table.insert(v573, v685.Button.MouseButton1Click:connect(function() --[[ Line: 3228 ]]
                -- upvalues: v687 (copy), v580 (ref), v578 (ref), v565 (ref), v688 (copy)
                local v689 = false;
                if v687 == "Water" then
                    v689 = v580.Category[v580.CurrentCategory].SetName == "High Scalability";
                end;
                v578.Visible = v689;
                if v689 then
                    v565(v687, tonumber(v688), nil);
                    return;
                else
                    v565(v687, (tonumber(v688)));
                    return;
                end;
            end));
            v685.Visible = true;
            return;
        else
            v685.Visible = false;
            return;
        end;
    end;
    local function v705(v691, v692, v693) --[[ Line: 3245 ]] --[[ Name: loadSectionOfItems ]]
        -- upvalues: v571 (ref), v574 (ref), v572 (ref), v679 (copy), v573 (ref), v684 (copy), v580 (copy), v570 (copy), v690 (copy)
        local v694 = v692 * v693;
        if v571 > #v574 then
            return;
        else
            local l_v571_0 = v571;
            for _ = 1, v694 + 1 do
                if v571 < #v574 + 1 then
                    local _ = nil;
                    local l_v572_0 = v572;
                    local l_v571_1 = v571;
                    local v700, v701 = v679();
                    l_v572_0[l_v571_1] = v700;
                    table.insert(v573, v701);
                    v572[v571].Parent = v691.SetPanel.ItemsFrame;
                    v571 = v571 + 1;
                else
                    break;
                end;
            end;
            v684(v693);
            local l_l_v571_0_0 = l_v571_0;
            for v703 = l_v571_0, v571 do
                if v572[v703] and v574[v703] then
                    if v574[v703].Name == "Water" and v580.Category[v580.CurrentCategory].SetName == "High Scalability" then
                        v572[v703]:FindFirstChild("DropDownButton", true):Destroy();
                    end;
                    local v704 = nil;
                    v704 = if v570 then v574[v703].AssetVersionId else v574[v703].AssetId;
                    v690(v572[v703], true, v574[v703].Name, v704);
                    l_l_v571_0_0 = v703;
                else
                    break;
                end;
            end;
            return;
        end;
    end;
    local function v708() --[[ Line: 3295 ]] --[[ Name: setSetIndex ]]
        -- upvalues: v580 (copy), v575 (ref), v574 (ref), v572 (ref), v573 (ref), v571 (ref), v705 (copy)
        v580.Category[v580.CurrentCategory].Index = 0;
        rows = 7;
        columns = math.floor(v575.SetPanel.ItemsFrame.AbsoluteSize.X / 64);
        v574 = v580.Category[v580.CurrentCategory].Contents;
        if v574 then
            for v706 = 1, #v572 do
                v572[v706]:remove();
            end;
            for v707 = 1, #v573 do
                if v573[v707] then
                    v573[v707]:disconnect();
                end;
            end;
            v573 = {};
            v572 = {};
            v571 = 1;
            v705(v575, rows, columns);
        end;
    end;
    local function v713(v709, v710, v711, _) --[[ Line: 3318 ]] --[[ Name: selectSet ]]
        -- upvalues: v580 (copy), v581 (copy), v708 (copy)
        if v709 and v580.Category[v580.CurrentCategory] ~= nil then
            if v709 ~= v580.Category[v580.CurrentCategory].Button then
                v580.Category[v580.CurrentCategory].Button = v709;
                if v581[v711] == nil then
                    v581[v711] = game:GetService("InsertService"):GetCollection(v711);
                end;
                v580.Category[v580.CurrentCategory].Contents = v581[v711];
                v580.Category[v580.CurrentCategory].SetName = v710;
                v580.Category[v580.CurrentCategory].SetId = v711;
            end;
            v708();
        end;
    end;
    local function v718(v714, _) --[[ Line: 3335 ]] --[[ Name: selectCategoryPage ]]
        -- upvalues: v580 (copy), v713 (copy)
        if v714 ~= v580.CurrentCategory then
            if v580.CurrentCategory then
                for _, v717 in pairs(v580.CurrentCategory) do
                    v717.Visible = false;
                end;
            end;
            v580.CurrentCategory = v714;
            if v580.Category[v580.CurrentCategory] == nil then
                v580.Category[v580.CurrentCategory] = {};
                if #v714 > 0 then
                    v713(v714[1], v714[1].SetName.Value, v714[1].SetId.Value, 0);
                    return;
                end;
            else
                v580.Category[v580.CurrentCategory].Button = nil;
                v713(v580.Category[v580.CurrentCategory].ButtonFrame, v580.Category[v580.CurrentCategory].SetName, v580.Category[v580.CurrentCategory].SetId, v580.Category[v580.CurrentCategory].Index);
            end;
        end;
    end;
    local function _(v719) --[[ Line: 3356 ]] --[[ Name: selectCategory ]]
        -- upvalues: v718 (copy)
        v718(v719, 0);
    end;
    local function v723() --[[ Line: 3360 ]] --[[ Name: resetAllSetButtonSelection ]]
        -- upvalues: v575 (ref)
        local l_Children_1 = v575.SetPanel.Sets.SetsLists:GetChildren();
        for v722 = 1, #l_Children_1 do
            if l_Children_1[v722]:IsA("TextButton") then
                l_Children_1[v722].Selected = false;
                l_Children_1[v722].BackgroundTransparency = 1;
                l_Children_1[v722].TextColor3 = Color3.new(1, 1, 1);
                l_Children_1[v722].BackgroundColor3 = Color3.new(1, 1, 1);
            end;
        end;
    end;
    local function v729() --[[ Line: 3372 ]] --[[ Name: populateSetsFrame ]]
        -- upvalues: v582 (ref), v575 (ref), v723 (copy), v713 (copy), v718 (copy)
        local v724 = 0;
        for v725 = 1, #v582 do
            local v726 = v582[v725];
            v726.Visible = true;
            v726.Position = UDim2.new(0, 5, 0, v724 * v726.Size.Y.Offset);
            v726.Parent = v575.SetPanel.Sets.SetsLists;
            if v725 == 1 then
                v726.Selected = true;
                v726.BackgroundColor3 = Color3.new(0, 0.8, 0);
                v726.TextColor3 = Color3.new(0, 0, 0);
                v726.BackgroundTransparency = 0;
            end;
            v726.MouseEnter:connect(function() --[[ Line: 3387 ]]
                -- upvalues: v726 (copy)
                if not v726.Selected then
                    v726.BackgroundTransparency = 0;
                    v726.TextColor3 = Color3.new(0, 0, 0);
                end;
            end);
            v726.MouseLeave:connect(function() --[[ Line: 3393 ]]
                -- upvalues: v726 (copy)
                if not v726.Selected then
                    v726.BackgroundTransparency = 1;
                    v726.TextColor3 = Color3.new(1, 1, 1);
                end;
            end);
            v726.MouseButton1Click:connect(function() --[[ Line: 3399 ]]
                -- upvalues: v723 (ref), v726 (copy), v713 (ref), v582 (ref), v725 (copy)
                v723();
                v726.Selected = not v726.Selected;
                v726.BackgroundColor3 = Color3.new(0, 0.8, 0);
                v726.TextColor3 = Color3.new(0, 0, 0);
                v726.BackgroundTransparency = 0;
                v713(v726, v726.Text, v582[v725].SetId.Value, 0);
            end);
            v724 = v724 + 1;
        end;
        local l_Children_2 = v575.SetPanel.Sets.SetsLists:GetChildren();
        if l_Children_2 then
            for v728 = 1, #l_Children_2 do
                if l_Children_2[v728]:IsA("TextButton") then
                    v713(l_Children_2[v728], l_Children_2[v728].Text, v582[v728].SetId.Value, 0);
                    v718(v582, 0);
                    return;
                end;
            end;
        end;
    end;
    v575 = v624();
    local v730, v731 = v610();
    v578 = v730;
    v579 = v731;
    v578.Position = UDim2.new(0, 55, 0, 0);
    v578.Parent = v575;
    v575.Changed:connect(function(v732) --[[ Line: 3429 ]]
        -- upvalues: v652 (copy), v708 (copy)
        if v732 == "AbsoluteSize" then
            v652();
            v708();
        end;
    end);
    v730, v731 = v0.CreateTrueScrollingFrame();
    v730.Size = UDim2.new(0.54, 0, 0.85, 0);
    v730.Position = UDim2.new(0.24, 0, 0.085, 0);
    v730.Name = "ItemsFrame";
    v730.ZIndex = 6;
    v730.Parent = v575.SetPanel;
    v730.BackgroundTransparency = 1;
    v587(v731, 7);
    v731.Parent = v575.SetPanel;
    v731.Position = UDim2.new(0.76, 5, 0, 0);
    local v733 = false;
    v731.ScrollBottom.Changed:connect(function(_) --[[ Line: 3450 ]]
        -- upvalues: v731 (copy), v733 (ref), v705 (copy), v575 (ref)
        if v731.ScrollBottom.Value == true then
            if v733 then
                return;
            else
                v733 = true;
                v705(v575, rows, columns);
                v733 = false;
            end;
        end;
    end);
    local v735 = {};
    for v736 = 1, #v564 do
        local l_UserSets_0 = game:GetService("InsertService"):GetUserSets(v564[v736]);
        if l_UserSets_0 and #l_UserSets_0 > 2 then
            for v738 = 3, #l_UserSets_0 do
                if l_UserSets_0[v738].Name == "High Scalability" then
                    table.insert(v735, 1, l_UserSets_0[v738]);
                else
                    table.insert(v735, l_UserSets_0[v738]);
                end;
            end;
        end;
    end;
    if v735 then
        v582 = v650(v735);
    end;
    rows = math.floor(v575.SetPanel.ItemsFrame.AbsoluteSize.Y / 64);
    columns = math.floor(v575.SetPanel.ItemsFrame.AbsoluteSize.X / 64);
    v729();
    v575.SetPanel.CancelButton.MouseButton1Click:connect(function() --[[ Line: 3483 ]]
        -- upvalues: v575 (ref), v566 (copy)
        v575.SetPanel.Visible = false;
        if v566 then
            v566();
        end;
    end);
    return v575, function(v739) --[[ Line: 3488 ]]
        -- upvalues: v575 (ref)
        if v739 then
            v575.SetPanel.Visible = true;
            return;
        else
            v575.SetPanel.Visible = false;
            return;
        end;
    end, function() --[[ Line: 3496 ]]
        -- upvalues: v575 (ref)
        if v575 and v575:FindFirstChild("SetPanel") then
            return v575.SetPanel.Visible;
        else
            return false;
        end;
    end, v579;
end;
v0.CreateTerrainMaterialSelector = function(v740, v741) --[[ Line: 3509 ]]
    -- upvalues: v0 (copy)
    local l_BindableEvent_0 = Instance.new("BindableEvent");
    l_BindableEvent_0.Name = "TerrainMaterialSelectionChanged";
    local v743 = nil;
    local l_Frame_26 = Instance.new("Frame");
    l_Frame_26.Name = "TerrainMaterialSelector";
    if v740 then
        l_Frame_26.Size = v740;
    else
        l_Frame_26.Size = UDim2.new(0, 245, 0, 230);
    end;
    if v741 then
        l_Frame_26.Position = v741;
    end;
    l_Frame_26.BorderSizePixel = 0;
    l_Frame_26.BackgroundColor3 = Color3.new(0, 0, 0);
    l_Frame_26.Active = true;
    l_BindableEvent_0.Parent = l_Frame_26;
    local v745 = {};
    local v746 = {
        "Grass", 
        "Sand", 
        "Brick", 
        "Granite", 
        "Asphalt", 
        "Iron", 
        "Aluminum", 
        "Gold", 
        "Plank", 
        "Log", 
        "Gravel", 
        "Cinder Block", 
        "Stone Wall", 
        "Concrete", 
        "Plastic (red)", 
        "Plastic (blue)"
    };
    table.insert(v746, "Water");
    local v747 = 1;
    getEnumFromName = function(v748) --[[ Line: 3540 ]] --[[ Name: getEnumFromName ]]
        if v748 == "Grass" then
            return 1;
        elseif v748 == "Sand" then
            return 2;
        elseif v748 == "Erase" then
            return 0;
        elseif v748 == "Brick" then
            return 3;
        elseif v748 == "Granite" then
            return 4;
        elseif v748 == "Asphalt" then
            return 5;
        elseif v748 == "Iron" then
            return 6;
        elseif v748 == "Aluminum" then
            return 7;
        elseif v748 == "Gold" then
            return 8;
        elseif v748 == "Plank" then
            return 9;
        elseif v748 == "Log" then
            return 10;
        elseif v748 == "Gravel" then
            return 11;
        elseif v748 == "Cinder Block" then
            return 12;
        elseif v748 == "Stone Wall" then
            return 13;
        elseif v748 == "Concrete" then
            return 14;
        elseif v748 == "Plastic (red)" then
            return 15;
        elseif v748 == "Plastic (blue)" then
            return 16;
        elseif v748 == "Water" then
            return 17;
        else
            return;
        end;
    end;
    getNameFromEnum = function(v749) --[[ Line: 3561 ]] --[[ Name: getNameFromEnum ]]
        if v749 == Enum.CellMaterial.Grass or v749 == 1 then
            return "Grass";
        elseif v749 == Enum.CellMaterial.Sand or v749 == 2 then
            return "Sand";
        elseif v749 == Enum.CellMaterial.Empty or v749 == 0 then
            return "Erase";
        elseif v749 == Enum.CellMaterial.Brick or v749 == 3 then
            return "Brick";
        elseif v749 == Enum.CellMaterial.Granite or v749 == 4 then
            return "Granite";
        elseif v749 == Enum.CellMaterial.Asphalt or v749 == 5 then
            return "Asphalt";
        elseif v749 == Enum.CellMaterial.Iron or v749 == 6 then
            return "Iron";
        elseif v749 == Enum.CellMaterial.Aluminum or v749 == 7 then
            return "Aluminum";
        elseif v749 == Enum.CellMaterial.Gold or v749 == 8 then
            return "Gold";
        elseif v749 == Enum.CellMaterial.WoodPlank or v749 == 9 then
            return "Plank";
        elseif v749 == Enum.CellMaterial.WoodLog or v749 == 10 then
            return "Log";
        elseif v749 == Enum.CellMaterial.Gravel or v749 == 11 then
            return "Gravel";
        elseif v749 == Enum.CellMaterial.CinderBlock or v749 == 12 then
            return "Cinder Block";
        elseif v749 == Enum.CellMaterial.MossyStone or v749 == 13 then
            return "Stone Wall";
        elseif v749 == Enum.CellMaterial.Cement or v749 == 14 then
            return "Concrete";
        elseif v749 == Enum.CellMaterial.RedPlastic or v749 == 15 then
            return "Plastic (red)";
        elseif v749 == Enum.CellMaterial.BluePlastic or v749 == 16 then
            return "Plastic (blue)";
        elseif v749 == Enum.CellMaterial.Water or v749 == 17 then
            return "Water";
        else
            return;
        end;
    end;
    local function _(v750) --[[ Line: 3586 ]] --[[ Name: updateMaterialChoice ]]
        -- upvalues: v747 (ref), l_BindableEvent_0 (copy)
        v747 = getEnumFromName(v750);
        l_BindableEvent_0:Fire(v747);
    end;
    for _, v753 in pairs(v746) do
        v745[v753] = {};
        if v753 == "Grass" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=56563112";
        elseif v753 == "Sand" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=62356652";
        elseif v753 == "Brick" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=65961537";
        elseif v753 == "Granite" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67532153";
        elseif v753 == "Asphalt" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67532038";
        elseif v753 == "Iron" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67532093";
        elseif v753 == "Aluminum" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67531995";
        elseif v753 == "Gold" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67532118";
        elseif v753 == "Plastic (red)" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67531848";
        elseif v753 == "Plastic (blue)" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67531924";
        elseif v753 == "Plank" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67532015";
        elseif v753 == "Log" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67532051";
        elseif v753 == "Gravel" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67532206";
        elseif v753 == "Cinder Block" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67532103";
        elseif v753 == "Stone Wall" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67531804";
        elseif v753 == "Concrete" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=67532059";
        elseif v753 == "Water" then
            v745[v753].Regular = "https://www.roblox.com/asset/?id=81407474";
        else
            v745[v753].Regular = "https://www.roblox.com/asset/?id=66887593";
        end;
    end;
    local v754, v755, v756, v757 = v0.CreateScrollingFrame(nil, "grid");
    v754.Size = UDim2.new(0.85, 0, 1, 0);
    v754.Position = UDim2.new(0, 0, 0, 0);
    v754.Parent = l_Frame_26;
    v755.Parent = l_Frame_26;
    v755.Visible = true;
    v755.Position = UDim2.new(1, -19, 0, 0);
    v756.Parent = l_Frame_26;
    v756.Visible = true;
    v756.Position = UDim2.new(1, -19, 1, -17);
    local function _(v758, v759) --[[ Line: 3628 ]] --[[ Name: goToNewMaterial ]]
        -- upvalues: v747 (ref), l_BindableEvent_0 (copy), v743 (ref)
        v747 = getEnumFromName(v759);
        l_BindableEvent_0:Fire(v747);
        v758.BackgroundTransparency = 0;
        v743.BackgroundTransparency = 1;
        v743 = v758;
    end;
    local function v767(v761) --[[ Line: 3635 ]] --[[ Name: createMaterialButton ]]
        -- upvalues: v745 (copy), v743 (ref), v747 (ref), l_BindableEvent_0 (copy)
        local l_TextButton_19 = Instance.new("TextButton");
        l_TextButton_19.Text = "";
        l_TextButton_19.Size = UDim2.new(0, 32, 0, 32);
        l_TextButton_19.BackgroundColor3 = Color3.new(1, 1, 1);
        l_TextButton_19.BorderSizePixel = 0;
        l_TextButton_19.BackgroundTransparency = 1;
        l_TextButton_19.AutoButtonColor = false;
        l_TextButton_19.Name = tostring(v761);
        local l_ImageButton_11 = Instance.new("ImageButton");
        l_ImageButton_11.AutoButtonColor = false;
        l_ImageButton_11.BackgroundTransparency = 1;
        l_ImageButton_11.Size = UDim2.new(0, 30, 0, 30);
        l_ImageButton_11.Position = UDim2.new(0, 1, 0, 1);
        l_ImageButton_11.Name = tostring(v761);
        l_ImageButton_11.Parent = l_TextButton_19;
        l_ImageButton_11.Image = v745[v761].Regular;
        local l_NumberValue_0 = Instance.new("NumberValue");
        l_NumberValue_0.Name = "EnumType";
        l_NumberValue_0.Parent = l_TextButton_19;
        l_NumberValue_0.Value = 0;
        l_ImageButton_11.MouseEnter:connect(function() --[[ Line: 3659 ]]
            -- upvalues: l_TextButton_19 (copy)
            l_TextButton_19.BackgroundTransparency = 0;
        end);
        l_ImageButton_11.MouseLeave:connect(function() --[[ Line: 3662 ]]
            -- upvalues: v743 (ref), l_TextButton_19 (copy)
            if v743 ~= l_TextButton_19 then
                l_TextButton_19.BackgroundTransparency = 1;
            end;
        end);
        l_ImageButton_11.MouseButton1Click:connect(function() --[[ Line: 3667 ]]
            -- upvalues: v743 (ref), l_TextButton_19 (copy), v761 (copy), v747 (ref), l_BindableEvent_0 (ref)
            if v743 ~= l_TextButton_19 then
                local l_l_TextButton_19_0 = l_TextButton_19;
                local v766 = tostring(v761);
                v747 = getEnumFromName(v766);
                l_BindableEvent_0:Fire(v747);
                l_l_TextButton_19_0.BackgroundTransparency = 0;
                v743.BackgroundTransparency = 1;
                v743 = l_l_TextButton_19_0;
            end;
        end);
        return l_TextButton_19;
    end;
    for v768 = 1, #v746 do
        local v769 = v767(v746[v768]);
        if v746[v768] == "Grass" then
            v743 = v769;
            v769.BackgroundTransparency = 0;
        end;
        v769.Parent = v754;
    end;
    local function v777(v770) --[[ Line: 3687 ]]
        -- upvalues: v747 (ref), v754 (copy), l_BindableEvent_0 (copy), v743 (ref)
        if not v770 then
            return;
        elseif v747 == v770 then
            return;
        else
            local v771 = getNameFromEnum(v770);
            local l_v754_Children_0 = v754:GetChildren();
            for v773 = 1, #l_v754_Children_0 do
                if l_v754_Children_0[v773].Name == "Plastic (blue)" and v771 == "Plastic (blue)" then
                    local v774 = l_v754_Children_0[v773];
                    v747 = getEnumFromName(v771);
                    l_BindableEvent_0:Fire(v747);
                    v774.BackgroundTransparency = 0;
                    v743.BackgroundTransparency = 1;
                    v743 = v774;
                    return;
                elseif l_v754_Children_0[v773].Name == "Plastic (red)" and v771 == "Plastic (red)" then
                    local v775 = l_v754_Children_0[v773];
                    v747 = getEnumFromName(v771);
                    l_BindableEvent_0:Fire(v747);
                    v775.BackgroundTransparency = 0;
                    v743.BackgroundTransparency = 1;
                    v743 = v775;
                    return;
                elseif string.find(l_v754_Children_0[v773].Name, v771) then
                    local v776 = l_v754_Children_0[v773];
                    v747 = getEnumFromName(v771);
                    l_BindableEvent_0:Fire(v747);
                    v776.BackgroundTransparency = 0;
                    v743.BackgroundTransparency = 1;
                    v743 = v776;
                    return;
                end;
            end;
            return;
        end;
    end;
    l_Frame_26.Changed:connect(function(v778) --[[ Line: 3703 ]]
        -- upvalues: v757 (copy)
        if v778 == "AbsoluteSize" then
            v757();
        end;
    end);
    v757();
    return l_Frame_26, l_BindableEvent_0, v777;
end;
v0.CreateLoadingFrame = function(v779, v780, v781) --[[ Line: 3713 ]]
    game:GetService("ContentProvider"):Preload("https://www.roblox.com/asset/?id=35238053");
    local l_Frame_27 = Instance.new("Frame");
    l_Frame_27.Name = "LoadingFrame";
    l_Frame_27.Style = Enum.FrameStyle.RobloxRound;
    if v780 then
        l_Frame_27.Size = v780;
    else
        l_Frame_27.Size = UDim2.new(0, 300, 0, 160);
    end;
    if v781 then
        l_Frame_27.Position = v781;
    else
        l_Frame_27.Position = UDim2.new(0.5, -150, 0.5, -80);
    end;
    local l_Frame_28 = Instance.new("Frame");
    l_Frame_28.Name = "LoadingBar";
    l_Frame_28.BackgroundColor3 = Color3.new(0, 0, 0);
    l_Frame_28.BorderColor3 = Color3.new(0.30980392156862746, 0.30980392156862746, 0.30980392156862746);
    l_Frame_28.Position = UDim2.new(0, 0, 0, 41);
    l_Frame_28.Size = UDim2.new(1, 0, 0, 30);
    l_Frame_28.Parent = l_Frame_27;
    local l_ImageLabel_8 = Instance.new("ImageLabel");
    l_ImageLabel_8.Name = "LoadingGreenBar";
    l_ImageLabel_8.Image = "https://www.roblox.com/asset/?id=35238053";
    l_ImageLabel_8.Position = UDim2.new(0, 0, 0, 0);
    l_ImageLabel_8.Size = UDim2.new(0, 0, 1, 0);
    l_ImageLabel_8.Visible = false;
    l_ImageLabel_8.Parent = l_Frame_28;
    local l_TextLabel_9 = Instance.new("TextLabel");
    l_TextLabel_9.Name = "LoadingPercent";
    l_TextLabel_9.BackgroundTransparency = 1;
    l_TextLabel_9.Position = UDim2.new(0, 0, 1, 0);
    l_TextLabel_9.Size = UDim2.new(1, 0, 0, 14);
    l_TextLabel_9.Font = Enum.Font.Arial;
    l_TextLabel_9.Text = "0%";
    l_TextLabel_9.FontSize = Enum.FontSize.Size14;
    l_TextLabel_9.TextColor3 = Color3.new(1, 1, 1);
    l_TextLabel_9.Parent = l_Frame_28;
    local l_TextButton_20 = Instance.new("TextButton");
    l_TextButton_20.Name = "CancelButton";
    l_TextButton_20.Position = UDim2.new(0.5, -60, 1, -40);
    l_TextButton_20.Size = UDim2.new(0, 120, 0, 40);
    l_TextButton_20.Font = Enum.Font.Arial;
    l_TextButton_20.FontSize = Enum.FontSize.Size18;
    l_TextButton_20.TextColor3 = Color3.new(1, 1, 1);
    l_TextButton_20.Text = "Cancel";
    l_TextButton_20.Style = Enum.ButtonStyle.RobloxButton;
    l_TextButton_20.Parent = l_Frame_27;
    local l_TextLabel_10 = Instance.new("TextLabel");
    l_TextLabel_10.Name = "loadingName";
    l_TextLabel_10.BackgroundTransparency = 1;
    l_TextLabel_10.Size = UDim2.new(1, 0, 0, 18);
    l_TextLabel_10.Position = UDim2.new(0, 0, 0, 2);
    l_TextLabel_10.Font = Enum.Font.Arial;
    l_TextLabel_10.Text = v779;
    l_TextLabel_10.TextColor3 = Color3.new(1, 1, 1);
    l_TextLabel_10.TextStrokeTransparency = 1;
    l_TextLabel_10.FontSize = Enum.FontSize.Size18;
    l_TextLabel_10.Parent = l_Frame_27;
    local l_BindableEvent_1 = Instance.new("BindableEvent");
    l_BindableEvent_1.Name = "CancelButtonClicked";
    l_BindableEvent_1.Parent = l_TextButton_20;
    l_TextButton_20.MouseButton1Click:connect(function() --[[ Line: 3778 ]]
        -- upvalues: l_BindableEvent_1 (copy)
        l_BindableEvent_1:Fire();
    end);
    local function v793(v789, v790, v791) --[[ Line: 3782 ]]
        -- upvalues: l_ImageLabel_8 (copy)
        if v789 and type(v789) ~= "number" then
            error("updateLoadingGuiPercent expects number as argument, got", type(v789), "instead");
        end;
        local v792 = nil;
        v792 = if v789 < 0 then UDim2.new(0, 0, 1, 0) else if v789 > 1 then UDim2.new(1, 0, 1, 0) else UDim2.new(v789, 0, 1, 0);
        if v790 then
            if not v791 then
                error("updateLoadingGuiPercent is set to tween new percentage, but got no tween time length! Please pass this in as third argument");
            end;
            if v792.X.Scale > 0 then
                l_ImageLabel_8.Visible = true;
                l_ImageLabel_8:TweenSize(v792, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, v791, true);
            else
                l_ImageLabel_8:TweenSize(v792, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, v791, true, function() --[[ Line: 3814 ]]
                    -- upvalues: v792 (ref), l_ImageLabel_8 (ref)
                    if v792.X.Scale < 0 then
                        l_ImageLabel_8.Visible = false;
                    end;
                end);
            end;
        else
            l_ImageLabel_8.Size = v792;
            l_ImageLabel_8.Visible = v792.X.Scale > 0;
        end;
    end;
    l_ImageLabel_8.Changed:connect(function(v794) --[[ Line: 3827 ]]
        -- upvalues: l_TextLabel_9 (copy), l_ImageLabel_8 (copy)
        if v794 == "Size" then
            l_TextLabel_9.Text = tostring((math.ceil(l_ImageLabel_8.Size.X.Scale * 100))) .. "%";
        end;
    end);
    return l_Frame_27, v793, l_BindableEvent_1;
end;
v0.CreatePluginFrame = function(v795, v796, v797, v798, v799) --[[ Line: 3836 ]]
    -- upvalues: v0 (copy)
    local function v807(v800, v801, v802, v803, v804, v805) --[[ Line: 3837 ]] --[[ Name: createMenuButton ]]
        local v806 = Instance.new("TextButton", v805);
        v806.AutoButtonColor = false;
        v806.Name = v804;
        v806.BackgroundTransparency = 1;
        v806.Position = v801;
        v806.Size = v800;
        v806.Font = Enum.Font.ArialBold;
        v806.FontSize = v803;
        v806.Text = v802;
        v806.TextColor3 = Color3.new(1, 1, 1);
        v806.BorderSizePixel = 0;
        v806.BackgroundColor3 = Color3.new(0.0784313725490196, 0.0784313725490196, 0.0784313725490196);
        v806.MouseEnter:connect(function() --[[ Line: 3851 ]]
            -- upvalues: v806 (copy)
            if v806.Selected then
                return;
            else
                v806.BackgroundTransparency = 0;
                return;
            end;
        end);
        v806.MouseLeave:connect(function() --[[ Line: 3855 ]]
            -- upvalues: v806 (copy)
            if v806.Selected then
                return;
            else
                v806.BackgroundTransparency = 1;
                return;
            end;
        end);
        return v806;
    end;
    local v808 = Instance.new("Frame", v799);
    v808.Name = tostring(v795) .. "DragBar";
    v808.BackgroundColor3 = Color3.new(0.15294117647058825, 0.15294117647058825, 0.15294117647058825);
    v808.BorderColor3 = Color3.new(0, 0, 0);
    if v796 then
        v808.Size = UDim2.new(v796.X.Scale, v796.X.Offset, 0, 20) + UDim2.new(0, 20, 0, 0);
    else
        v808.Size = UDim2.new(0, 183, 0, 20);
    end;
    if v797 then
        v808.Position = v797;
    end;
    v808.Active = true;
    v808.Draggable = true;
    v808.MouseEnter:connect(function() --[[ Line: 3879 ]]
        -- upvalues: v808 (copy)
        v808.BackgroundColor3 = Color3.new(0.19215686274509805, 0.19215686274509805, 0.19215686274509805);
    end);
    v808.MouseLeave:connect(function() --[[ Line: 3882 ]]
        -- upvalues: v808 (copy)
        v808.BackgroundColor3 = Color3.new(0.15294117647058825, 0.15294117647058825, 0.15294117647058825);
    end);
    local v809 = Instance.new("TextLabel", v808);
    v809.Name = "BarNameLabel";
    v809.Text = " " .. tostring(v795);
    v809.TextColor3 = Color3.new(1, 1, 1);
    v809.TextStrokeTransparency = 0;
    v809.Size = UDim2.new(1, 0, 1, 0);
    v809.Font = Enum.Font.ArialBold;
    v809.FontSize = Enum.FontSize.Size18;
    v809.TextXAlignment = Enum.TextXAlignment.Left;
    v809.BackgroundTransparency = 1;
    local v810 = v807(UDim2.new(0, 15, 0, 17), UDim2.new(1, -16, 0.5, -8), "X", Enum.FontSize.Size14, "CloseButton", v808);
    local l_BindableEvent_2 = Instance.new("BindableEvent");
    l_BindableEvent_2.Name = "CloseEvent";
    l_BindableEvent_2.Parent = v810;
    v810.MouseButton1Click:connect(function() --[[ Line: 3903 ]]
        -- upvalues: l_BindableEvent_2 (copy), v810 (copy)
        l_BindableEvent_2:Fire();
        v810.BackgroundTransparency = 1;
    end);
    local v812 = v807(UDim2.new(0, 15, 0, 17), UDim2.new(1, -51, 0.5, -8), "?", Enum.FontSize.Size14, "HelpButton", v808);
    local v813 = Instance.new("Frame", v808);
    v813.Name = "HelpFrame";
    v813.BackgroundColor3 = Color3.new(0, 0, 0);
    v813.Size = UDim2.new(0, 300, 0, 552);
    v813.Position = UDim2.new(1, 5, 0, 0);
    v813.Active = true;
    v813.BorderSizePixel = 0;
    v813.Visible = false;
    v812.MouseButton1Click:connect(function() --[[ Line: 3919 ]]
        -- upvalues: v813 (copy), v812 (copy)
        v813.Visible = not v813.Visible;
        if v813.Visible then
            v812.Selected = true;
            v812.BackgroundTransparency = 0;
            local l_v813_0 = v813;
            while l_v813_0 and not l_v813_0:IsA("LayerCollector") do
                l_v813_0 = l_v813_0.Parent;
            end;
            local l_l_v813_0_0 = l_v813_0;
            if l_l_v813_0_0 then
                if v813.AbsolutePosition.X + v813.AbsoluteSize.X > l_l_v813_0_0.AbsoluteSize.X then
                    v813.Position = UDim2.new(0, -5 - v813.AbsoluteSize.X, 0, 0);
                    return;
                else
                    v813.Position = UDim2.new(1, 5, 0, 0);
                    return;
                end;
            else
                v813.Position = UDim2.new(1, 5, 0, 0);
                return;
            end;
        else
            v812.Selected = false;
            v812.BackgroundTransparency = 1;
            return;
        end;
    end);
    local v816 = v807(UDim2.new(0, 16, 0, 17), UDim2.new(1, -34, 0.5, -8), "-", Enum.FontSize.Size14, "MinimizeButton", v808);
    v816.TextYAlignment = Enum.TextYAlignment.Top;
    local v817 = Instance.new("Frame", v808);
    v817.Name = "MinimizeFrame";
    v817.BackgroundColor3 = Color3.new(0.28627450980392155, 0.28627450980392155, 0.28627450980392155);
    v817.BorderColor3 = Color3.new(0, 0, 0);
    v817.Position = UDim2.new(0, 0, 1, 0);
    if v796 then
        v817.Size = UDim2.new(v796.X.Scale, v796.X.Offset, 0, 50) + UDim2.new(0, 20, 0, 0);
    else
        v817.Size = UDim2.new(0, 183, 0, 50);
    end;
    v817.Visible = false;
    local v818 = Instance.new("TextButton", v817);
    v818.Position = UDim2.new(0.5, -50, 0.5, -20);
    v818.Name = "MinimizeButton";
    v818.Size = UDim2.new(0, 100, 0, 40);
    v818.Style = Enum.ButtonStyle.RobloxButton;
    v818.Font = Enum.Font.ArialBold;
    v818.FontSize = Enum.FontSize.Size18;
    v818.TextColor3 = Color3.new(1, 1, 1);
    v818.Text = "Show";
    local v819 = Instance.new("Frame", v808);
    v819.Name = "SeparatingLine";
    v819.BackgroundColor3 = Color3.new(0.45098039215686275, 0.45098039215686275, 0.45098039215686275);
    v819.BorderSizePixel = 0;
    v819.Position = UDim2.new(1, -18, 0.5, -7);
    v819.Size = UDim2.new(0, 1, 0, 14);
    local v820 = v819:clone();
    v820.Position = UDim2.new(1, -35, 0.5, -7);
    v820.Parent = v808;
    local v821 = Instance.new("Frame", v808);
    v821.Name = "WidgetContainer";
    v821.BackgroundTransparency = 1;
    v821.Position = UDim2.new(0, 0, 1, 0);
    v821.BorderColor3 = Color3.new(0, 0, 0);
    if not v798 then
        v821.BackgroundTransparency = 0;
        v821.BackgroundColor3 = Color3.new(0.2823529411764706, 0.2823529411764706, 0.2823529411764706);
    end;
    if v796 then
        if v798 then
            v821.Size = v796;
        else
            v821.Size = UDim2.new(0, v808.AbsoluteSize.X, v796.Y.Scale, v796.Y.Offset);
        end;
    elseif v798 then
        v821.Size = UDim2.new(0, 163, 0, 400);
    else
        v821.Size = UDim2.new(0, v808.AbsoluteSize.X, 0, 400);
    end;
    if v797 then
        v821.Position = v797 + UDim2.new(0, 0, 0, 20);
    end;
    local v822 = nil;
    local v823 = nil;
    local v824 = nil;
    if v798 then
        local v825, v826 = v0.CreateTrueScrollingFrame();
        v822 = v825;
        v823 = v826;
        v822.Size = UDim2.new(1, 0, 1, 0);
        v822.BackgroundColor3 = Color3.new(0.2823529411764706, 0.2823529411764706, 0.2823529411764706);
        v822.BorderColor3 = Color3.new(0, 0, 0);
        v822.Active = true;
        v822.Parent = v821;
        v823.Parent = v808;
        v823.BackgroundColor3 = Color3.new(0.2823529411764706, 0.2823529411764706, 0.2823529411764706);
        v823.BorderSizePixel = 0;
        v823.BackgroundTransparency = 0;
        v823.Position = UDim2.new(1, -21, 1, 1);
        if v796 then
            v823.Size = UDim2.new(0, 21, v796.Y.Scale, v796.Y.Offset);
        else
            v823.Size = UDim2.new(0, 21, 0, 400);
        end;
        v823:FindFirstChild("ScrollDownButton").Position = UDim2.new(0, 0, 1, -20);
        v825 = Instance.new("Frame", v823);
        v825.Name = "FakeLine";
        v825.BorderSizePixel = 0;
        v825.BackgroundColor3 = Color3.new(0, 0, 0);
        v825.Size = UDim2.new(0, 1, 1, 1);
        v825.Position = UDim2.new(1, 0, 0, 0);
        v824 = Instance.new("TextButton", v821);
        v824.ZIndex = 2;
        v824.AutoButtonColor = false;
        v824.Name = "VerticalDragger";
        v824.BackgroundColor3 = Color3.new(0.19607843137254902, 0.19607843137254902, 0.19607843137254902);
        v824.BorderColor3 = Color3.new(0, 0, 0);
        v824.Size = UDim2.new(1, 20, 0, 20);
        v824.Position = UDim2.new(0, 0, 1, 0);
        v824.Active = true;
        v824.Text = "";
        v826 = Instance.new("Frame", v824);
        v826.Name = "ScrubFrame";
        v826.BackgroundColor3 = Color3.new(1, 1, 1);
        v826.BorderSizePixel = 0;
        v826.Position = UDim2.new(0.5, -5, 0.5, 0);
        v826.Size = UDim2.new(0, 10, 0, 1);
        v826.ZIndex = 5;
        local v827 = v826:clone();
        v827.Position = UDim2.new(0.5, -5, 0.5, -2);
        v827.Parent = v824;
        local v828 = v826:clone();
        v828.Position = UDim2.new(0.5, -5, 0.5, 2);
        v828.Parent = v824;
        local l_new_0 = Instance.new;
        local v830 = "TextButton";
        local l_v799_0 = v799;
        while l_v799_0 and not l_v799_0:IsA("LayerCollector") do
            l_v799_0 = l_v799_0.Parent;
        end;
        l_new_0 = l_new_0(v830, l_v799_0);
        l_new_0.Name = "AreaSoak";
        l_new_0.Size = UDim2.new(1, 0, 1, 0);
        l_new_0.BackgroundTransparency = 1;
        l_new_0.BorderSizePixel = 0;
        l_new_0.Text = "";
        l_new_0.ZIndex = 10;
        l_new_0.Visible = false;
        l_new_0.Active = true;
        v830 = false;
        local v832 = nil;
        v824.MouseEnter:connect(function() --[[ Line: 4068 ]]
            -- upvalues: v824 (ref)
            v824.BackgroundColor3 = Color3.new(0.23529411764705882, 0.23529411764705882, 0.23529411764705882);
        end);
        v824.MouseLeave:connect(function() --[[ Line: 4071 ]]
            -- upvalues: v824 (ref)
            v824.BackgroundColor3 = Color3.new(0.19607843137254902, 0.19607843137254902, 0.19607843137254902);
        end);
        do
            local l_v830_0, l_v832_0 = v830, v832;
            v824.MouseButton1Down:connect(function(_, v836) --[[ Line: 4074 ]]
                -- upvalues: l_v830_0 (ref), l_new_0 (copy), l_v832_0 (ref)
                l_v830_0 = true;
                l_new_0.Visible = true;
                l_v832_0 = v836;
            end);
            l_new_0.MouseButton1Up:connect(function() --[[ Line: 4079 ]]
                -- upvalues: l_v830_0 (ref), l_new_0 (copy)
                l_v830_0 = false;
                l_new_0.Visible = false;
            end);
            l_new_0.MouseMoved:connect(function(_, v838) --[[ Line: 4083 ]]
                -- upvalues: l_v830_0 (ref), l_v832_0 (ref), v823 (ref), v821 (copy)
                if not l_v830_0 then
                    return;
                else
                    local v839 = v838 - l_v832_0;
                    if not v823.ScrollDownButton.Visible and v839 > 0 then
                        return;
                    elseif v821.Size.Y.Offset + v839 < 150 then
                        v821.Size = UDim2.new(v821.Size.X.Scale, v821.Size.X.Offset, v821.Size.Y.Scale, 150);
                        v823.Size = UDim2.new(0, 21, 0, 150);
                        return;
                    else
                        l_v832_0 = v838;
                        if v821.Size.Y.Offset + v839 >= 0 then
                            v821.Size = UDim2.new(v821.Size.X.Scale, v821.Size.X.Offset, v821.Size.Y.Scale, v821.Size.Y.Offset + v839);
                            v823.Size = UDim2.new(0, 21, 0, v823.Size.Y.Offset + v839);
                        end;
                        return;
                    end;
                end;
            end);
        end;
    end;
    local function _() --[[ Line: 4106 ]] --[[ Name: switchMinimize ]]
        -- upvalues: v817 (copy), v798 (copy), v822 (ref), v824 (ref), v823 (ref), v821 (copy), v816 (copy)
        v817.Visible = not v817.Visible;
        if v798 then
            v822.Visible = not v822.Visible;
            v824.Visible = not v824.Visible;
            v823.Visible = not v823.Visible;
        else
            v821.Visible = not v821.Visible;
        end;
        if v817.Visible then
            v816.Text = "+";
            return;
        else
            v816.Text = "-";
            return;
        end;
    end;
    v818.MouseButton1Click:connect(function() --[[ Line: 4123 ]]
        -- upvalues: v817 (copy), v798 (copy), v822 (ref), v824 (ref), v823 (ref), v821 (copy), v816 (copy)
        v817.Visible = not v817.Visible;
        if v798 then
            v822.Visible = not v822.Visible;
            v824.Visible = not v824.Visible;
            v823.Visible = not v823.Visible;
        else
            v821.Visible = not v821.Visible;
        end;
        if v817.Visible then
            v816.Text = "+";
            return;
        else
            v816.Text = "-";
            return;
        end;
    end);
    v816.MouseButton1Click:connect(function() --[[ Line: 4127 ]]
        -- upvalues: v817 (copy), v798 (copy), v822 (ref), v824 (ref), v823 (ref), v821 (copy), v816 (copy)
        v817.Visible = not v817.Visible;
        if v798 then
            v822.Visible = not v822.Visible;
            v824.Visible = not v824.Visible;
            v823.Visible = not v823.Visible;
        else
            v821.Visible = not v821.Visible;
        end;
        if v817.Visible then
            v816.Text = "+";
            return;
        else
            v816.Text = "-";
            return;
        end;
    end);
    if v798 then
        return v808, v822, v813, l_BindableEvent_2;
    else
        return v808, v821, v813, l_BindableEvent_2;
    end;
end;
v0.Help = function(v841) --[[ Line: 4139 ]]
    -- upvalues: v0 (copy)
    if v841 == "CreatePropertyDropDownMenu" or v841 == v0.CreatePropertyDropDownMenu then
        return "Function CreatePropertyDropDownMenu.  Arguments: (instance, propertyName, enumType).  Side effect: returns a container with a drop-down-box that is linked to the 'property' field of 'instance' which is of type 'enumType'";
    elseif v841 == "CreateDropDownMenu" or v841 == v0.CreateDropDownMenu then
        return "Function CreateDropDownMenu.  Arguments: (items, onItemSelected).  Side effect: Returns 2 results, a container to the gui object and a 'updateSelection' function for external updating.  The container is a drop-down-box created around a list of items";
    elseif v841 == "CreateMessageDialog" or v841 == v0.CreateMessageDialog then
        return "Function CreateMessageDialog.  Arguments: (title, message, buttons). Side effect: Returns a gui object of a message box with 'title' and 'message' as passed in.  'buttons' input is an array of Tables contains a 'Text' and 'Function' field for the text/callback of each button";
    elseif v841 == "CreateStyledMessageDialog" or v841 == v0.CreateStyledMessageDialog then
        return "Function CreateStyledMessageDialog.  Arguments: (title, message, style, buttons). Side effect: Returns a gui object of a message box with 'title' and 'message' as passed in.  'buttons' input is an array of Tables contains a 'Text' and 'Function' field for the text/callback of each button, 'style' is a string, either Error, Notify or Confirm";
    elseif v841 == "GetFontHeight" or v841 == v0.GetFontHeight then
        return "Function GetFontHeight.  Arguments: (font, fontSize). Side effect: returns the size in pixels of the given font + fontSize";
    else
        if v841 == "LayoutGuiObjects" or v841 == v0.LayoutGuiObjects then

        end;
        if v841 == "CreateScrollingFrame" or v841 == v0.CreateScrollingFrame then
            return "Function CreateScrollingFrame.  Arguments: (orderList, style) Side effect: returns 4 objects, (scrollFrame, scrollUpButton, scrollDownButton, recalculateFunction).  'scrollFrame' can be filled with GuiObjects.  It will lay them out and allow scrollUpButton/scrollDownButton to interact with them.  Orderlist is optional (and specifies the order to layout the children.  Without orderlist, it uses the children order. style is also optional, and allows for a 'grid' styling if style is passed 'grid' as a string.  recalculateFunction can be called when a relayout is needed (when orderList changes)";
        elseif v841 == "CreateTrueScrollingFrame" or v841 == v0.CreateTrueScrollingFrame then
            return "Function CreateTrueScrollingFrame.  Arguments: (nil) Side effect: returns 2 objects, (scrollFrame, controlFrame).  'scrollFrame' can be filled with GuiObjects, and they will be clipped if not inside the frame's bounds. controlFrame has children scrollup and scrolldown, as well as a slider.  controlFrame can be parented to any guiobject and it will readjust itself to fit.";
        elseif v841 == "AutoTruncateTextObject" or v841 == v0.AutoTruncateTextObject then
            return "Function AutoTruncateTextObject.  Arguments: (textLabel) Side effect: returns 2 objects, (textLabel, changeText).  The 'textLabel' input is modified to automatically truncate text (with ellipsis), if it gets too small to fit.  'changeText' is a function that can be used to change the text, it takes 1 string as an argument";
        elseif v841 == "CreateSlider" or v841 == v0.CreateSlider then
            return "Function CreateSlider.  Arguments: (steps, width, position) Side effect: returns 2 objects, (sliderGui, sliderPosition).  The 'steps' argument specifies how many different positions the slider can hold along the bar.  'width' specifies in pixels how wide the bar should be (modifiable afterwards if desired). 'position' argument should be a UDim2 for slider positioning. 'sliderPosition' is an IntValue whose current .Value specifies the specific step the slider is currently on.";
        elseif v841 == "CreateSliderNew" or v841 == v0.CreateSliderNew then
            return "Function CreateSliderNew.  Arguments: (steps, width, position) Side effect: returns 2 objects, (sliderGui, sliderPosition).  The 'steps' argument specifies how many different positions the slider can hold along the bar.  'width' specifies in pixels how wide the bar should be (modifiable afterwards if desired). 'position' argument should be a UDim2 for slider positioning. 'sliderPosition' is an IntValue whose current .Value specifies the specific step the slider is currently on.";
        elseif v841 == "CreateLoadingFrame" or v841 == v0.CreateLoadingFrame then
            return "Function CreateLoadingFrame.  Arguments: (name, size, position) Side effect: Creates a gui that can be manipulated to show progress for a particular action.  Name appears above the loading bar, and size and position are udim2 values (both size and position are optional arguments).  Returns 3 arguments, the first being the gui created. The second being updateLoadingGuiPercent, which is a bindable function.  This function takes one argument (two optionally), which should be a number between 0 and 1, representing the percentage the loading gui should be at.  The second argument to this function is a boolean value that if set to true will tween the current percentage value to the new percentage value, therefore our third argument is how long this tween should take. Our third returned argument is a BindableEvent, that when fired means that someone clicked the cancel button on the dialog.";
        elseif v841 == "CreateTerrainMaterialSelector" or v841 == v0.CreateTerrainMaterialSelector then
            return "Function CreateTerrainMaterialSelector.  Arguments: (size, position) Side effect: Size and position are UDim2 values that specifies the selector's size and position.  Both size and position are optional arguments. This method returns 3 objects (terrainSelectorGui, terrainSelected, forceTerrainSelection).  terrainSelectorGui is just the gui object that we generate with this function, parent it as you like. TerrainSelected is a BindableEvent that is fired whenever a new terrain type is selected in the gui.  ForceTerrainSelection is a function that takes an argument of Enum.CellMaterial and will force the gui to show that material as currently selected.";
        else
            return;
        end;
    end;
end;
return v0;