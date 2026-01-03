Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
Scripts = script:WaitForChild("Scripts");
Rate = 0.016666666666666666;
BasePart = Create("Part")({
    Shape = Enum.PartType.Block, 
    Material = Enum.Material.Plastic, 
    TopSurface = Enum.SurfaceType.Smooth, 
    BottomSurface = Enum.SurfaceType.Smooth, 
    FormFactor = Enum.FormFactor.Custom, 
    Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0), 
    CanCollide = true, 
    Locked = true, 
    Anchored = false
});
return {
    GetData = function(v0) --[[ Line: 27 ]]
        local v1 = {};
        local l_Character_0 = v0.Character;
        local l_HumanoidRootPart_0 = l_Character_0:FindFirstChild("HumanoidRootPart");
        local l_Tool_0 = v0.Tool;
        local l_Handle_0 = l_Tool_0:FindFirstChild("Handle");
        if not l_Character_0 or not l_HumanoidRootPart_0 or not l_Handle_0 then
            return;
        else
            local function v8() --[[ Line: 38 ]] --[[ Name: RemoveDeadBirds ]]
                -- upvalues: v1 (copy)
                for v6, v7 in pairs(v1) do
                    if not v7 or not v7.Parent then
                        table.remove(v1, v6);
                    end;
                end;
            end;
            local function v14() --[[ Line: 45 ]] --[[ Name: CreateBird ]]
                local v9 = InsertService:LoadAsset(541851962);
                local v10 = v9:GetChildren()[1]:Clone();
                Debris:AddItem(v9, 1);
                for _, v12 in pairs(Scripts:GetChildren()) do
                    local v13 = v12:Clone();
                    if v12:IsA("BaseScript") then
                        v13.Disabled = false;
                    end;
                    v13.Parent = v10;
                end;
                return v10;
            end;
            local function v18(v15) --[[ Line: 58 ]] --[[ Name: SpawnBird ]]
                -- upvalues: v14 (copy), l_Character_0 (copy), l_Tool_0 (copy), v1 (copy)
                local v16 = v14():Clone();
                v16:WaitForChild("OwnerRef").Value = l_Character_0;
                v16:WaitForChild("ToolRef").Value = l_Tool_0;
                table.insert(v1, v16);
                local v17 = 6.283185307179586 * #v1 / 2;
                v16:TranslateBy(v15 + 5 * Vector3.new(math.sin(v17), 1, (math.cos(v17))) - v16:GetModelCFrame().p);
                Debris:AddItem(v16, 60);
                v16.Parent = game:GetService("Workspace");
            end;
            return {
                CreateBird = v14, 
                SpawnBird = v18, 
                MoveBird = function(v19) --[[ Line: 71 ]] --[[ Name: MoveBird ]]
                    -- upvalues: l_Tool_0 (copy), v8 (copy), v1 (copy), v18 (copy), l_HumanoidRootPart_0 (copy), l_Handle_0 (copy)
                    l_Tool_0.Enabled = false;
                    v8();
                    local v20 = false;
                    while #v1 < 1 do
                        v18(l_HumanoidRootPart_0.Position);
                        wait(1);
                        v20 = true;
                    end;
                    if v20 then
                        l_Handle_0.Transparency = 1;
                        l_Tool_0.Enabled = true;
                    end;
                    wait(0.5);
                    for _, v22 in pairs(v1) do
                        local l_TargetPoint_0 = v22:FindFirstChild("TargetPoint");
                        if l_TargetPoint_0 then
                            l_TargetPoint_0.Value = v19;
                        end;
                    end;
                    wait(1.5);
                    l_Tool_0.Enabled = true;
                end
            };
        end;
    end
};