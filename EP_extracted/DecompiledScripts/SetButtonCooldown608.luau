local v0 = {};
local l_RenderStepped_0 = game:GetService("RunService").RenderStepped;
local l_ContextActionService_0 = game:GetService("ContextActionService");
local function _(v3) --[[ Line: 8 ]] --[[ Name: remove ]]
    -- upvalues: v0 (copy)
    local v4 = v0[v3];
    if v4 then
        v4.ShaderFrame:Destroy();
        v4.ShadowImage:Destroy();
        v0[v3] = nil;
    end;
end;
if not game:FindService("NetworkServer") then
    l_RenderStepped_0:connect(function() --[[ Line: 18 ]]
        -- upvalues: v0 (copy)
        for v6, v7 in next, v0 do
            local v8 = math.min((tick() - v7.StartedAt) / v7.Length, 1);
            v7.ShaderFrame.Position = UDim2.new(0, 0, v8, 0);
            v7.ShaderFrame.Size = UDim2.new(1, 0, 1 - v8, 0);
            v7.ShadowImage.Position = UDim2.new(0, 0, 0, -v8 * v7.ShaderFrame.AbsoluteSize.x);
            if v8 == 1 then
                local v9 = v0[v6];
                if v9 then
                    v9.ShaderFrame:Destroy();
                    v9.ShadowImage:Destroy();
                    v0[v6] = nil;
                end;
            end;
        end;
    end);
end;
return function(v10, v11) --[[ Line: 31 ]]
    -- upvalues: v0 (copy), l_ContextActionService_0 (copy)
    local v12 = v0[v10];
    if v12 then
        v12.ShaderFrame:Destroy();
        v12.ShadowImage:Destroy();
        v0[v10] = nil;
    end;
    if v11 and v11 > 0 then
        v12 = require(script.Parent);
        local l_l_ContextActionService_0_Button_0 = l_ContextActionService_0:GetButton(v10);
        local v14 = {
            StartedAt = tick(), 
            Length = v11, 
            ShaderFrame = v12.Create("Frame")({
                Name = "Shader", 
                BackgroundTransparency = 1, 
                Parent = l_l_ContextActionService_0_Button_0, 
                Size = UDim2.new(1, 0, 1, 0), 
                ClipsDescendants = true
            }), 
            ShadowImage = v12.Create("ImageLabel")({
                Name = "Image", 
                BackgroundTransparency = 1, 
                Image = l_l_ContextActionService_0_Button_0.Image, 
                ImageRectSize = l_l_ContextActionService_0_Button_0.ImageRectSize, 
                ImageRectOffset = l_l_ContextActionService_0_Button_0.ImageRectOffset, 
                Size = l_l_ContextActionService_0_Button_0.Size, 
                ZIndex = l_l_ContextActionService_0_Button_0.ZIndex + 1
            }), 
            Button = l_l_ContextActionService_0_Button_0
        };
        v14.ShadowImage.ImageColor3 = Color3.new(0.5, 0.5, 0.5);
        v14.ShadowImage.Parent = v14.ShaderFrame;
        v0[v10] = v14;
    end;
end;