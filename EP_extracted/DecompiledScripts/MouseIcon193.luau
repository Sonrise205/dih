Mouse_Icon = "rbxasset://textures/GunCursor.png";
Reloading_Icon = "rbxasset://textures/GunWaitCursor.png";
Tool = script.Parent;
Mouse = nil;
UpdateIcon = function() --[[ Line: 10 ]] --[[ Name: UpdateIcon ]]
    if Mouse then
        Mouse.Icon = Tool.Enabled and Mouse_Icon or Reloading_Icon;
    end;
end;
OnEquipped = function(v0) --[[ Line: 16 ]] --[[ Name: OnEquipped ]]
    Mouse = v0;
    UpdateIcon();
end;
OnChanged = function(v1) --[[ Line: 21 ]] --[[ Name: OnChanged ]]
    if v1 == "Enabled" then
        UpdateIcon();
    end;
end;
Tool.Equipped:connect(OnEquipped);
Tool.Changed:connect(OnChanged);