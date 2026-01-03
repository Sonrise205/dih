local l_Players_0 = game:GetService("Players");
return function(v1, v2, v3) --[[ Line: 3 ]]
    -- upvalues: l_Players_0 (copy)
    local l_Name_0 = v1.Name;
    local l_UserId_0 = v1.UserId;
    local l_FirstChild_0 = game.ReplicatedStorage.CharacterModels:FindFirstChild(l_Name_0);
    if l_FirstChild_0 then
        if v3 then
            local l_Head_0 = l_FirstChild_0.Head;
            local l_Humanoid_0 = l_FirstChild_0.Humanoid;
            local v9 = l_FirstChild_0.Humanoid.RigType == Enum.HumanoidRigType.R15;
            local v10 = script[v9 and "R15Sketelon" or "R6Sketelon"]:Clone();
            l_Head_0.Transparency = 1;
            if l_Head_0:FindFirstChild("face") then
                l_Head_0.face:Destroy();
            end;
            local v11 = v10.Head:Clone();
            local v12 = Instance.new("Weld", v11);
            v12.Part0 = l_Head_0;
            v12.Part1 = v11;
            v11.Parent = l_Head_0;
            for _, v14 in next, l_FirstChild_0:GetChildren() do
                if v14:IsA("CharacterMesh") then
                    v14:Destroy();
                end;
            end;
            for _, v16 in next, v10:GetChildren() do
                if v9 then
                    if v16:IsA("MeshPart") and v16.Name ~= "Head" then
                        l_Humanoid_0:ReplaceBodyPartR15(Enum.BodyPartR15[v16.Name], v16:Clone());
                    end;
                elseif v16:IsA("CharacterMesh") then
                    v16:Clone().Parent = l_FirstChild_0;
                end;
            end;
        end;
        return l_FirstChild_0;
    elseif l_UserId_0 > 0 then
        local l_Character_0 = v1.Character;
        if l_Character_0 and l_Character_0.Parent then
            local l_Humanoid_1 = l_Character_0:FindFirstChild("Humanoid");
            if l_Humanoid_1 then
                local v19 = l_Humanoid_1.RigType == Enum.HumanoidRigType.R15;
                local l_HumanoidDescription_0 = l_Humanoid_1:FindFirstChild("HumanoidDescription");
                if l_HumanoidDescription_0 then
                    local v21 = nil;
                    v21 = if v19 then l_Players_0:CreateHumanoidModelFromDescription(l_HumanoidDescription_0, Enum.HumanoidRigType.R15, Enum.AssetTypeVerification.ClientOnly) else l_Players_0:CreateHumanoidModelFromDescription(l_HumanoidDescription_0, Enum.HumanoidRigType.R6, Enum.AssetTypeVerification.ClientOnly);
                    v21.Name = l_Name_0;
                    v21.PrimaryPart = v21:FindFirstChild("HumanoidRootPart");
                    v21.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    v21.PrimaryPart.Anchored = true;
                    for _, v23 in next, v21:GetDescendants() do
                        if v23:IsA("BaseScript") then
                            v23:Destroy();
                        end;
                    end;
                    v21.Parent = v2;
                    return v21;
                end;
            end;
        end;
        local l_l_Players_0_CharacterAppearanceAsync_0 = l_Players_0:GetCharacterAppearanceAsync(l_UserId_0);
        local v25 = script[l_l_Players_0_CharacterAppearanceAsync_0.IsR15.Value and "R15" or "R6"]:Clone();
        local l_Head_1 = v25.Head;
        local l_Humanoid_2 = v25.Humanoid;
        local v28 = v25.Name == "R15";
        for _, v30 in next, l_l_Players_0_CharacterAppearanceAsync_0:GetChildren() do
            if v30:IsA("Accessory") then
                l_Humanoid_2:AddAccessory(v30);
            end;
        end;
        for _, v32 in next, l_l_Players_0_CharacterAppearanceAsync_0:GetChildren() do
            if v32:IsA("ValueBase") and v28 then
                v32.Parent = l_Humanoid_2;
            end;
        end;
        if v3 then
            local v33 = script[v28 and "R15Sketelon" or "R6Sketelon"]:Clone();
            l_Head_1.Mesh:Destroy();
            if l_Head_1:FindFirstChild("face") then
                l_Head_1.face:Destroy();
            end;
            v33.Head.Mesh:Clone().Parent = l_Head_1;
            for _, v35 in next, v25:GetChildren() do
                if v35:IsA("CharacterMesh") then
                    v35:Destroy();
                end;
            end;
            for _, v37 in next, v33:GetChildren() do
                if v28 then
                    if v37:IsA("MeshPart") and v37.Name ~= "Head" then
                        l_Humanoid_2:ReplaceBodyPartR15(Enum.BodyPartR15[v37.Name], v37:Clone());
                    end;
                elseif v37:IsA("CharacterMesh") then
                    v37:Clone().Parent = v25;
                end;
            end;
        else
            for _, v39 in next, l_l_Players_0_CharacterAppearanceAsync_0:GetChildren() do
                if v28 then
                    if v39.Name == "R15ArtistIntent" then
                        for _, v41 in next, v39:GetChildren() do
                            l_Humanoid_2:ReplaceBodyPartR15(Enum.BodyPartR15[v41.Name], v41);
                        end;
                    end;
                elseif v39.Name == "R6" and v39:GetChildren()[1] then
                    v39:GetChildren()[1].Parent = v25;
                end;
            end;
        end;
        local l_l_l_Players_0_CharacterAppearanceAsync_0_FirstChild_0 = l_l_Players_0_CharacterAppearanceAsync_0:FindFirstChild("Body Colors");
        if l_l_l_Players_0_CharacterAppearanceAsync_0_FirstChild_0 and not v3 then
            l_l_l_Players_0_CharacterAppearanceAsync_0_FirstChild_0.Parent = v25;
        end;
        local l_Shirt_0 = l_l_Players_0_CharacterAppearanceAsync_0:FindFirstChild("Shirt");
        if l_Shirt_0 and not v3 then
            l_Shirt_0.Parent = v25;
        end;
        local l_l_l_Players_0_CharacterAppearanceAsync_0_FirstChild_1 = l_l_Players_0_CharacterAppearanceAsync_0:FindFirstChild("Shirt Graphic");
        if l_l_l_Players_0_CharacterAppearanceAsync_0_FirstChild_1 and not v3 then
            l_l_l_Players_0_CharacterAppearanceAsync_0_FirstChild_1.Parent = v25;
        end;
        local l_Pants_0 = l_l_Players_0_CharacterAppearanceAsync_0:FindFirstChild("Pants");
        if l_Pants_0 and not v3 then
            l_Pants_0.Parent = v25;
        end;
        local l_Mesh_0 = l_l_Players_0_CharacterAppearanceAsync_0:FindFirstChild("Mesh");
        if l_Mesh_0 and not v3 then
            l_Head_1.Mesh:Destroy();
            l_Mesh_0.Parent = l_Head_1;
        end;
        local l_face_0 = l_l_Players_0_CharacterAppearanceAsync_0:FindFirstChild("face");
        if l_face_0 and not v3 then
            if l_Head_1:FindFirstChild("face") then
                l_Head_1.face:Destroy();
            end;
            l_face_0.Parent = l_Head_1;
        end;
        v25.Name = l_Name_0;
        v25.Parent = v2;
        l_l_Players_0_CharacterAppearanceAsync_0:Destroy();
        return v25;
    elseif v1.Character then
        local l_Character_1 = v1.Character;
        local l_Humanoid_3 = l_Character_1:FindFirstChild("Humanoid");
        if l_Humanoid_3 then
            local v50 = l_Humanoid_3.RigType == Enum.HumanoidRigType.R15;
            local l_HumanoidDescription_1 = l_Humanoid_3:FindFirstChild("HumanoidDescription");
            if l_HumanoidDescription_1 then
                local v52 = nil;
                v52 = if v50 then l_Players_0:CreateHumanoidModelFromDescription(l_HumanoidDescription_1, Enum.HumanoidRigType.R15, Enum.AssetTypeVerification.ClientOnly) else l_Players_0:CreateHumanoidModelFromDescription(l_HumanoidDescription_1, Enum.HumanoidRigType.R6, Enum.AssetTypeVerification.ClientOnly);
                v52.Name = l_Name_0;
                v52.PrimaryPart = v52:FindFirstChild("HumanoidRootPart");
                v52.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                v52.PrimaryPart.Anchored = true;
                for _, v54 in next, v52:GetDescendants() do
                    if v54:IsA("BaseScript") then
                        v54:Destroy();
                    end;
                end;
                v52.Parent = v2;
                return v52;
            end;
        end;
        local v55 = script[l_Humanoid_3.RigType == Enum.HumanoidRigType.R15 and "R15" or "R6"]:Clone();
        local l_Head_2 = v55.Head;
        local l_Humanoid_4 = v55.Humanoid;
        local v58 = v55.Name == "R15";
        for _, v60 in next, l_Character_1:GetChildren() do
            if v60:IsA("Accessory") then
                local v61 = v60:Clone();
                local l_Weld_0 = v61.Handle:FindFirstChildOfClass("Weld");
                if l_Weld_0 then
                    l_Weld_0:Destroy();
                end;
                l_Humanoid_4:AddAccessory(v61);
            end;
        end;
        for _, v64 in next, l_Humanoid_3:GetChildren() do
            if v64:IsA("ValueBase") and v58 then
                v64:Clone().Parent = l_Humanoid_4;
            end;
        end;
        if v3 then
            local v65 = script[l_Humanoid_3.RigType == Enum.HumanoidRigType.R15 and "R15Sketelon" or "R6Sketelon"]:Clone();
            l_Head_2.Mesh:Destroy();
            if l_Head_2:FindFirstChild("face") then
                l_Head_2.face:Destroy();
            end;
            v65.Head.Mesh:Clone().Parent = l_Head_2;
            for _, v67 in next, v55:GetChildren() do
                if v67:IsA("CharacterMesh") then
                    v67:Destroy();
                end;
            end;
            for _, v69 in next, v65:GetChildren() do
                if v58 then
                    if v69:IsA("MeshPart") and v69.Name ~= "Head" then
                        l_Humanoid_4:ReplaceBodyPartR15(Enum.BodyPartR15[v69.Name], v69:Clone());
                    end;
                elseif v69:IsA("CharacterMesh") then
                    v69:Clone().Parent = v55;
                end;
            end;
        else
            for _, v71 in next, l_Character_1:GetChildren() do
                if v58 then
                    if v71:IsA("MeshPart") and v71.Name ~= "Head" then
                        l_Humanoid_4:ReplaceBodyPartR15(Enum.BodyPartR15[v71.Name], v71:Clone());
                    end;
                elseif v71:IsA("CharacterMesh") then
                    v71:Clone().Parent = v55;
                end;
            end;
        end;
        local l_l_Character_1_FirstChild_0 = l_Character_1:FindFirstChild("Body Colors");
        if l_l_Character_1_FirstChild_0 and not v3 then
            l_l_Character_1_FirstChild_0:Clone().Parent = v55;
        end;
        local l_Shirt_1 = l_Character_1:FindFirstChild("Shirt");
        if l_Shirt_1 and not v3 then
            l_Shirt_1:Clone().Parent = v55;
        end;
        local l_l_Character_1_FirstChild_1 = l_Character_1:FindFirstChild("Shirt Graphic");
        if l_l_Character_1_FirstChild_1 and not v3 then
            l_l_Character_1_FirstChild_1:Clone().Parent = v55;
        end;
        local l_Pants_1 = l_Character_1:FindFirstChild("Pants");
        if l_Pants_1 and not v3 then
            l_Pants_1:Clone().Parent = v55;
        end;
        local l_Mesh_1 = l_Character_1.Head:FindFirstChild("Mesh");
        if l_Mesh_1 and not v3 then
            l_Head_2.Mesh:Destroy();
            l_Mesh_1:Clone().Parent = l_Head_2;
        end;
        local l_face_1 = l_Character_1.Head:FindFirstChild("face");
        if l_face_1 and not v3 then
            if l_Head_2:FindFirstChild("face") then
                l_Head_2.face:Destroy();
            end;
            l_face_1:Clone().Parent = l_Head_2;
        end;
        v55.Name = l_Name_0;
        v55.Parent = v2;
        return v55;
    else
        local v78 = v3 and script.R15Sketelon:Clone() or script.R15:Clone();
        local _ = v78.Head;
        local l_Humanoid_5 = v78.Humanoid;
        local v81 = v78.Name == "R15";
        for _, v83 in next, script.R15ValueBase:GetChildren() do
            if v83:IsA("ValueBase") and v81 then
                v83:Clone().Parent = l_Humanoid_5;
            end;
        end;
        v78.Name = l_Name_0;
        v78.Parent = v2;
        return v78;
    end;
end;