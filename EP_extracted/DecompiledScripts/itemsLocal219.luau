player = game.Players.LocalPlayer;
localItems = game.ReplicatedStorage.LocalItems;
invist = 0.8;
NAME_COLORS = {
    Color3.new(0.9921568627450981, 0.1607843137254902, 0.2627450980392157), 
    Color3.new(0.00392156862745098, 0.6352941176470588, 1), 
    Color3.new(0.00784313725490196, 0.7215686274509804, 0.3411764705882353), 
    BrickColor.new("Bright violet").Color, 
    BrickColor.new("Bright orange").Color, 
    BrickColor.new("Bright yellow").Color, 
    BrickColor.new("Light reddish violet").Color, 
    BrickColor.new("Brick yellow").Color
};
GetNameValue = function(v0) --[[ Line: 17 ]] --[[ Name: GetNameValue ]]
    local v1 = 0;
    for v2 = 1, #v0 do
        local v3 = string.byte((string.sub(v0, v2, v2)));
        local v4 = #v0 - v2 + 1;
        if #v0 % 2 == 1 then
            v4 = v4 - 1;
        end;
        if v4 % 4 >= 2 then
            v3 = -v3;
        end;
        v1 = v1 + v3;
    end;
    return v1;
end;
color_offset = 0;
ComputeNameColor = function(v5) --[[ Line: 34 ]] --[[ Name: ComputeNameColor ]]
    return NAME_COLORS[(GetNameValue(v5) + color_offset) % #NAME_COLORS + 1];
end;
getShowName = function(v6, v7) --[[ Line: 38 ]] --[[ Name: getShowName ]]
    local v8 = v7 and v6.Name or v6.DisplayName;
    for v9 = 1, string.len(v8) do
        if not tonumber((string.sub(v8, v9, v9))) then
            v8 = string.sub(v8, 1, v9 - 1) .. string.upper((string.sub(v8, v9, v9))) .. string.sub(v8, v9 + 1);
            break;
        end;
    end;
    for v10 = 1, string.len(v8) do
        if string.sub(v8, v10, v10) == "_" and string.len((string.sub(v8, v10 + 1))) >= 2 then
            v8 = string.sub(v8, 1, v10 - 1) .. "_" .. string.upper((string.sub(v8, v10 + 1, v10 + 1))) .. string.sub(v8, v10 + 2);
        end;
    end;
    local l_v8_0 = v8;
    for v12 = 1, string.len(v8) do
        if not tonumber((string.sub(v8, v12, v12))) and string.lower((string.sub(v8, v12, v12))) ~= string.sub(v8, v12, v12) and v12 < string.len(v8) and not tonumber((string.sub(v8, v12 + 1, v12 + 1))) and string.lower((string.sub(v8, v12 + 1, v12 + 1))) == string.sub(v8, v12 + 1, v12 + 1) then
            l_v8_0 = string.sub(v8, v12, v12 + 1);
            if v12 + 1 < string.len(v8) then
                for v13 = 1, string.len(v8) - v12 - 1 do
                    if not tonumber((string.sub(v8, v12 + v13 + 1, v12 + v13 + 1))) and string.lower((string.sub(v8, v12 + v13 + 1, v12 + v13 + 1))) == string.sub(v8, v12 + v13 + 1, v12 + v13 + 1) then
                        l_v8_0 = l_v8_0 .. string.sub(v8, v12 + v13 + 1, v12 + v13 + 1);
                    else
                        break;
                    end;
                end;
            end;
        end;
    end;
    return l_v8_0, ComputeNameColor(v6.Name);
end;