isClient = game.Players.LocalPlayer ~= nil;
if not isClient then
    error("ERROR: '" .. script:GetFullName() .. "' can only be used from a LocalScript.");
end;
ModuleAPI = {};
c = workspace.CurrentCamera;
player = game.Players.LocalPlayer;
rs = game:GetService("RunService");
checkArgs = function(...) --[[ Line: 180 ]] --[[ Name: checkArgs ]]
    local v0 = {
        ...
    };
    for v1 = 1, #v0, 2 do
        local v2 = "Argument " .. v1 / 2 + 0.5;
        local v3 = v0[v1];
        local v4 = v0[v1 + 1];
        if v3 == nil then
            return error(v2 .. " missing or nil");
        else
            local v5 = type(v3);
            if type(v4) == "function" then
                local v6, v7 = v4(v3);
                if not v6 then
                    return error(v2 .. " should be a(n) " .. v7 .. " (not a(n): " .. v5 .. ")");
                end;
            elseif v5 ~= v4 then
                return error(v2 .. " should be a(n) " .. v4 .. " (not a(n): " .. v5 .. ")");
            end;
        end;
    end;
end;
ModuleAPI.GetScreenResolution = function(_) --[[ Line: 201 ]] --[[ Name: GetScreenResolution ]]
    local l_player_Mouse_0 = player:GetMouse();
    if l_player_Mouse_0 and l_player_Mouse_0.ViewSizeX > 0 and l_player_Mouse_0.ViewSizeY > 0 then
        return Vector2.new(l_player_Mouse_0.ViewSizeX, l_player_Mouse_0.ViewSizeY);
    elseif player.PlayerGui then
        local v10 = nil;
        for _, v12 in pairs(player.PlayerGui:GetChildren()) do
            if v12:IsA("ScreenGui") then
                v10 = v12;
            end;
        end;
        if not v10 then
            v10 = Instance.new("ScreenGui", player.PlayerGui);
            wait(0.1);
        end;
        return v10.AbsoluteSize;
    else
        return error("ERROR: Can't get client resolution");
    end;
end;
ModuleAPI.PointToScreenSpace = function(_, v14) --[[ Line: 224 ]] --[[ Name: PointToScreenSpace ]]
    checkArgs(v14, function(v15) --[[ Line: 225 ]]
        return pcall(function() --[[ Line: 226 ]]
            -- upvalues: v15 (copy)
            return v15.X, v15.Y, v15.Z;
        end) or false, "Vector3";
    end);
    local l_ModuleAPI_ScreenResolution_0 = ModuleAPI:GetScreenResolution();
    local v17 = c.CoordinateFrame:pointToObjectSpace(v14);
    local v18 = l_ModuleAPI_ScreenResolution_0.X / l_ModuleAPI_ScreenResolution_0.Y;
    local v19 = math.tan(math.rad(c.FieldOfView) / 2);
    local v20 = v18 * v19;
    local v21 = v17.x / v17.z / -v20;
    local v22 = v17.y / v17.z / v19;
    return Vector2.new(l_ModuleAPI_ScreenResolution_0.X * (0.5 + 0.5 * v21), l_ModuleAPI_ScreenResolution_0.Y * (0.5 + 0.5 * v22));
end;
ModuleAPI.ScreenSpaceToWorld = function(_, v24, v25, v26) --[[ Line: 239 ]] --[[ Name: ScreenSpaceToWorld ]]
    checkArgs(v24, "number", v25, "number", v26, "number");
    local l_ModuleAPI_ScreenResolution_1 = ModuleAPI:GetScreenResolution();
    local v28 = l_ModuleAPI_ScreenResolution_1.X / l_ModuleAPI_ScreenResolution_1.Y;
    local v29 = math.tan(math.rad(c.FieldOfView) / 2);
    local v30 = v28 * v29;
    local v31 = v24 / l_ModuleAPI_ScreenResolution_1.X * 2 - 1;
    local v32 = v25 / l_ModuleAPI_ScreenResolution_1.Y * 2 - 1;
    return (Vector3.new(v31 * -v30 * v26, v32 * v29 * v26, v26));
end;
ModuleAPI.GetDepthForWidth = function(_, v34, v35) --[[ Line: 251 ]] --[[ Name: GetDepthForWidth ]]
    checkArgs(v34, "number", v35, "number");
    local l_ModuleAPI_ScreenResolution_2 = ModuleAPI:GetScreenResolution();
    local v37 = l_ModuleAPI_ScreenResolution_2.X / l_ModuleAPI_ScreenResolution_2.Y * math.tan(math.rad(c.FieldOfView) / 2);
    return -0.5 * l_ModuleAPI_ScreenResolution_2.X * v34 / (v35 * v37);
end;
ModuleAPI.Attach3D = function(_, v39, v40) --[[ Line: 260 ]] --[[ Name: Attach3D ]]
    checkArgs(v39, function(_) --[[ Line: 262 ]]
        -- upvalues: v39 (copy)
        return v39:IsA("GuiObject") or false, "GuiObject";
    end, v40, function(_) --[[ Line: 265 ]]
        -- upvalues: v40 (copy)
        return v40:IsA("Model") or v40:IsA("BasePart") or false, "Model or BasePart";
    end);
    local v43 = {};
    local l_Model_0 = Instance.new("Model");
    l_Model_0.Name = "Talker3D";
    l_Model_0.Parent = c;
    local v45 = v40:Clone();
    v45.Name = "Rig";
    v45.Parent = l_Model_0;
    local l_PrimaryPart_0 = v45.PrimaryPart;
    Active = false;
    DistOffset = 0;
    v43.SetActive = function(_, v48) --[[ Line: 279 ]] --[[ Name: SetActive ]]
        checkArgs(v48, "boolean");
        Active = v48;
    end;
    v43.SetCFrame = function(_, v50, v51) --[[ Line: 283 ]] --[[ Name: SetCFrame ]]
        checkArgs(v50, function() --[[ Line: 284 ]]
            -- upvalues: v50 (copy)
            return pcall(function() --[[ Line: 285 ]]
                -- upvalues: v50 (ref)
                return v50:components();
            end) or false, "CFrame";
        end);
        CF = v50;
        CFOffset = v51 or CFOffset;
    end;
    rs:BindToRenderStep("render", Enum.RenderPriority.Camera.Value, function() --[[ Line: 291 ]] --[[ Name: updateModel ]]
        -- upvalues: l_PrimaryPart_0 (copy), v39 (copy)
        if Active then
            local l_ModuleAPI_DepthForWidth_0 = ModuleAPI:GetDepthForWidth(l_PrimaryPart_0.Size.magnitude, v39.AbsoluteSize.Y);
            local l_X_0 = v39.AbsoluteSize.X;
            local l_Y_0 = v39.AbsoluteSize.Y;
            local v55 = v39.AbsolutePosition.X + l_X_0 / 2;
            local v56 = v39.AbsolutePosition.Y + l_Y_0 / 2;
            local v57 = ModuleAPI:ScreenSpaceToWorld(v55, v56, l_ModuleAPI_DepthForWidth_0);
            l_PrimaryPart_0.CFrame = c.CFrame * CFrame.new(v57.X, v57.Y, l_ModuleAPI_DepthForWidth_0) * CFOffset * CF;
            return;
        else
            l_PrimaryPart_0.CFrame = CFrame.new();
            return;
        end;
    end);
    v43.End = function(_) --[[ Line: 306 ]] --[[ Name: End ]]
        -- upvalues: l_Model_0 (copy)
        rs:UnbindFromRenderStep("render");
        pcall(function() --[[ Line: 308 ]]
            -- upvalues: l_Model_0 (ref)
            l_Model_0:Destroy();
        end);
    end;
    v43.Object3D = l_Model_0;
    return v43;
end;
return ModuleAPI;