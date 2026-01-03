step = game:GetService("RunService").RenderStepped;
ts = game:GetService("TweenService");
return function(v0, _) --[[ Line: 4 ]]
    local l_Parent_0 = script.Parent;
    local v3 = {
        l_Parent_0:WaitForChild("UIGradient"), 
        l_Parent_0:WaitForChild("UIStroke"):WaitForChild("UIGradient")
    };
    local v4 = {
        _start = {
            rgb = {
                r = 1, 
                g = 0, 
                b = 0
            }, 
            c = {
                "g", 
                1
            }
        }, 
        _end = {
            rgb = {
                r = 1, 
                g = 1, 
                b = 0
            }, 
            c = {
                "r", 
                -1
            }
        }
    };
    local v5 = 0.016666666666666666;
    local _ = 0.2;
    while v0 and v0.Parent do
        for v7, v8 in next, v3 do
            if v7 == 1 then
                v8.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)), 
                    ColorSequenceKeypoint.new(0.3333333333333333, Color3.new(0, 0, 0)), 
                    ColorSequenceKeypoint.new(1, Color3.new(v4._start.rgb.r, v4._start.rgb.g, v4._start.rgb.b))
                });
            else
                v8.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.new(v4._start.rgb.r, v4._start.rgb.g, v4._start.rgb.b)), 
                    ColorSequenceKeypoint.new(0.25, Color3.new(v4._start.rgb.r, v4._start.rgb.g, v4._start.rgb.b)), 
                    ColorSequenceKeypoint.new(1, Color3.new(v4._end.rgb.r, v4._end.rgb.g, v4._end.rgb.b))
                });
            end;
        end;
        v5 = task.wait(0.2);
        v4._start.rgb[v4._start.c[1]] = math.max(0, (math.min(1, v4._start.rgb[v4._start.c[1]] + v5 / 0.2 * 0.05 * v4._start.c[2])));
        if v4._start.rgb[v4._start.c[1]] == 1 or v4._start.rgb[v4._start.c[1]] == 0 then
            if v4._start.c[1] == "r" and v4._start.c[2] == 1 then
                v4._start.c = {
                    "b", 
                    -1
                };
            elseif v4._start.c[1] == "r" and v4._start.c[2] == -1 then
                v4._start.c = {
                    "b", 
                    1
                };
            elseif v4._start.c[1] == "g" and v4._start.c[2] == 1 then
                v4._start.c = {
                    "r", 
                    -1
                };
            elseif v4._start.c[1] == "g" and v4._start.c[2] == -1 then
                v4._start.c = {
                    "r", 
                    1
                };
            elseif v4._start.c[1] == "b" and v4._start.c[2] == 1 then
                v4._start.c = {
                    "g", 
                    -1
                };
            elseif v4._start.c[1] == "b" and v4._start.c[2] == -1 then
                v4._start.c = {
                    "g", 
                    1
                };
            end;
        end;
        v4._end.rgb[v4._end.c[1]] = math.max(0, (math.min(1, v4._end.rgb[v4._end.c[1]] + v5 / 0.2 * 0.05 * v4._end.c[2])));
        if v4._end.rgb[v4._end.c[1]] == 1 or v4._end.rgb[v4._end.c[1]] == 0 then
            if v4._end.c[1] == "r" and v4._end.c[2] == 1 then
                v4._end.c = {
                    "b", 
                    -1
                };
            elseif v4._end.c[1] == "r" and v4._end.c[2] == -1 then
                v4._end.c = {
                    "b", 
                    1
                };
            elseif v4._end.c[1] == "g" and v4._end.c[2] == 1 then
                v4._end.c = {
                    "r", 
                    -1
                };
            elseif v4._end.c[1] == "g" and v4._end.c[2] == -1 then
                v4._end.c = {
                    "r", 
                    1
                };
            elseif v4._end.c[1] == "b" and v4._end.c[2] == 1 then
                v4._end.c = {
                    "g", 
                    -1
                };
            elseif v4._end.c[1] == "b" and v4._end.c[2] == -1 then
                v4._end.c = {
                    "g", 
                    1
                };
            end;
        end;
    end;
end;