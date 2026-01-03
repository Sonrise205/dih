Players = game:GetService("Players");
Debris = game:GetService("Debris");
BaseUrl = "http://www.roblox.com/asset/?id=";
BasePart = Instance.new("Part");
BasePart.Name = "Part";
BasePart.Material = Enum.Material.Plastic;
BasePart.Shape = Enum.PartType.Block;
BasePart.TopSurface = Enum.SurfaceType.Smooth;
BasePart.BottomSurface = Enum.SurfaceType.Smooth;
BasePart.FormFactor = Enum.FormFactor.Custom;
BasePart.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0);
BasePart.Locked = true;
BasePart.CanCollide = false;
GuitarModule = {
    BaseDuration = 5, 
    MakeNote = function(v0) --[[ Line: 21 ]]
        if not v0 then
            return;
        else
            local v1 = BasePart:Clone();
            v1.Name = "Note";
            v1.BrickColor = BrickColor.new(v0);
            v1.Size = Vector3.new(1, 1.2000000476837158, 1, 0);
            v1.CanCollide = false;
            local l_SpecialMesh_0 = Instance.new("SpecialMesh");
            l_SpecialMesh_0.MeshType = Enum.MeshType.FileMesh;
            l_SpecialMesh_0.MeshId = BaseUrl .. "1088207";
            l_SpecialMesh_0.TextureId = "";
            l_SpecialMesh_0.Scale = Vector3.new(0.10000000149011612, 0.10000000149011612, 0.10000000149011612, 0);
            l_SpecialMesh_0.Parent = v1;
            return v1;
        end;
    end, 
    PlayNote = function(v3, v4, v5) --[[ Line: 38 ]]
        if not v3 or not v4 then
            return;
        else
            v5 = v5 or GuitarModule.BaseDuration or v5;
            local l_unit_0 = Vector3.new(math.random() - 0.5, 1, math.random() - 0.5).unit;
            local l_BodyVelocity_0 = Instance.new("BodyVelocity");
            l_BodyVelocity_0.velocity = l_unit_0 * 30;
            l_BodyVelocity_0.Parent = v3;
            Debris:AddItem(v3, v5);
            v3.Parent = workspace:WaitForChild("Stuff");
            local v8 = v4 + Vector3.new(0, 5, 0, 0);
            v3.CFrame = CFrame.new(v8, v8 + l_unit_0);
            return;
        end;
    end, 
    PlaySound = function(v9, v10, v11, v12) --[[ Line: 52 ]]
        if not v9 or not v10 then
            return;
        else
            local v13 = type(v10);
            local v14 = nil;
            local v15 = nil;
            if v13 == "table" then
                local l_SoundId_0 = v10.SoundId;
                l_SoundId_0 = type(l_SoundId_0) == "number" and BaseUrl .. l_SoundId_0 or l_SoundId_0;
                v14 = v10.Sound;
                if v10.MakeNew then
                    v14 = v10.Sound:Clone();
                    v15 = v9;
                else
                    v15 = v14.Parent;
                end;
                v14.SoundId = l_SoundId_0;
            else
                v14 = v10:Clone();
                Debris:AddItem(v14, v12);
                v15 = v9;
            end;
            v12 = v12 or v10.Sound.TimeLength + 1 or v12;
            v14.Pitch = v11 and v11 or v14.Pitch;
            if v12 and v14.Looped then
                Delay(v12, function() --[[ Line: 79 ]]
                    -- upvalues: v14 (ref)
                    v14:Stop();
                end);
            end;
            if v15 then
                if not v14.Parent then
                    v14.Parent = v15;
                end;
                v14:Play();
            end;
            return;
        end;
    end, 
    DisplayTune = function(v17, v18) --[[ Line: 90 ]]
        if not v17 or not v18 then
            return;
        else
            local l_PlayerGui_0 = v17:FindFirstChild("PlayerGui");
            if not l_PlayerGui_0 then
                return;
            else
                for _, v21 in pairs(l_PlayerGui_0:GetChildren()) do
                    if v21.Name == "ChordDisplayGui" then
                        v21:Destroy();
                    end;
                end;
                local l_ScreenGui_0 = Instance.new("ScreenGui");
                l_ScreenGui_0.Name = "ChordDisplayGui";
                local l_Frame_0 = Instance.new("Frame");
                l_Frame_0.BackgroundColor3 = Color3.new(0, 0, 0);
                l_Frame_0.BackgroundTransparency = 0.5;
                l_Frame_0.BorderSizePixel = 0;
                l_Frame_0.Position = UDim2.new(0, 25, 0, 25);
                l_Frame_0.Size = UDim2.new(0, 200, 0, 150);
                l_Frame_0.ZIndex = 1;
                local l_TextLabel_0 = Instance.new("TextLabel");
                l_TextLabel_0.BackgroundTransparency = 1;
                l_TextLabel_0.FontSize = Enum.FontSize.Size24;
                l_TextLabel_0.TextColor3 = Color3.new(1, 1, 1);
                l_TextLabel_0.Position = UDim2.new(0, 0, 0, 0);
                l_TextLabel_0.Size = UDim2.new(1, 0, 1, 0);
                l_TextLabel_0.TextWrapped = true;
                l_TextLabel_0.Text = v18;
                l_TextLabel_0.Parent = l_Frame_0;
                l_Frame_0.Parent = l_ScreenGui_0;
                Debris:AddItem(l_ScreenGui_0, 2);
                l_ScreenGui_0.Parent = l_PlayerGui_0;
                return l_ScreenGui_0;
            end;
        end;
    end, 
    DisplayControls = function(v25, v26, v27, v28) --[[ Line: 126 ]]
        if not v25 or not v26 then
            return;
        else
            local l_PlayerGui_1 = v25:FindFirstChild("PlayerGui");
            if not l_PlayerGui_1 then
                return;
            else
                for _, v31 in pairs(l_PlayerGui_1:GetChildren()) do
                    if v31.Name == "ControlDisplayGui" then
                        v31:Destroy();
                    end;
                end;
                local l_ScreenGui_1 = Instance.new("ScreenGui");
                l_ScreenGui_1.Name = "ControlDisplayGui";
                local l_Frame_1 = Instance.new("Frame");
                l_Frame_1.BackgroundColor3 = Color3.new(0, 0, 0);
                l_Frame_1.BorderSizePixel = 0;
                l_Frame_1.Position = UDim2.new(0, 0, 1, -150);
                l_Frame_1.Size = UDim2.new(0, 260, 0, 55);
                l_Frame_1.ZIndex = 1;
                local l_TextLabel_1 = Instance.new("TextLabel");
                l_TextLabel_1.BackgroundTransparency = 1;
                l_TextLabel_1.Font = Enum.Font.ArialBold;
                l_TextLabel_1.FontSize = Enum.FontSize.Size18;
                l_TextLabel_1.TextColor3 = v27 and Color3.new(v27.r / 255, v27.g / 255, v27.b / 255) or Color3.new(0.7450980392156863, 0.00392156862745098, 0.01568627450980392);
                l_TextLabel_1.Position = UDim2.new(0, 5, 0, 0);
                l_TextLabel_1.Size = UDim2.new(1, -5, 1, 0);
                l_TextLabel_1.TextXAlignment = Enum.TextXAlignment.Left;
                l_TextLabel_1.TextYAlignment = Enum.TextYAlignment.Top;
                l_TextLabel_1.TextWrapped = true;
                l_TextLabel_1.Text = v26;
                l_TextLabel_1.Parent = l_Frame_1;
                pcall(function() --[[ Line: 159 ]]
                    -- upvalues: v28 (copy), l_TextLabel_1 (copy)
                    for v35, v36 in pairs(v28) do
                        l_TextLabel_1[v35] = v36;
                    end;
                end);
                l_Frame_1.Parent = l_ScreenGui_1;
                l_ScreenGui_1.Parent = l_PlayerGui_1;
                return l_ScreenGui_1;
            end;
        end;
    end
};
return GuitarModule;