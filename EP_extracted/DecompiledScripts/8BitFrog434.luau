local _ = game:GetService("Players");
local l_Debris_0 = game:GetService("Debris");
local l_Contents_0 = script:WaitForChild("Contents");
local l_Scripts_0 = l_Contents_0:WaitForChild("Scripts");
local l_8BitFrog_0 = l_Contents_0:WaitForChild("8BitFrog");
return {
    GetData = function(v5) --[[ Line: 11 ]]
        -- upvalues: l_8BitFrog_0 (copy), l_Scripts_0 (copy), l_Debris_0 (copy)
        local v6 = {};
        local l_Character_0 = v5.Character;
        if not l_Character_0 then
            return;
        else
            local l_HumanoidRootPart_0 = l_Character_0:FindFirstChild("HumanoidRootPart");
            local l_Tool_0 = v5.Tool;
            local l_Handle_0 = l_Tool_0:FindFirstChild("Handle");
            if not l_HumanoidRootPart_0 or not l_Handle_0 then
                return;
            else
                local function v13() --[[ Line: 22 ]] --[[ Name: RemoveDeadFrogs ]]
                    -- upvalues: v6 (copy)
                    for v11, v12 in pairs(v6) do
                        if not v12 or not v12.Parent then
                            table.remove(v6, v11);
                        end;
                    end;
                end;
                local function v18() --[[ Line: 30 ]] --[[ Name: CreateFrog ]]
                    -- upvalues: l_8BitFrog_0 (ref), l_Scripts_0 (ref)
                    local v14 = l_8BitFrog_0:Clone();
                    for _, v16 in ipairs(l_Scripts_0:GetChildren()) do
                        local v17 = v16:Clone();
                        if v16:IsA("BaseScript") then
                            v17.Disabled = false;
                        end;
                        v17.Parent = v14;
                    end;
                    return v14;
                end;
                local function v23(v19) --[[ Line: 43 ]] --[[ Name: SpawnFrog ]]
                    -- upvalues: v18 (copy), l_Character_0 (copy), l_Tool_0 (copy), v6 (copy), l_Debris_0 (ref)
                    local v20 = v18();
                    v20:WaitForChild("OwnerRef").Value = l_Character_0;
                    v20:WaitForChild("ToolRef").Value = l_Tool_0;
                    table.insert(v6, v20);
                    local v21 = 6.283185307179586 * #v6 / 2;
                    local v22 = v19 + 5 * Vector3.new(math.sin(v21), 1, (math.cos(v21)));
                    v20.CFrame = CFrame.new(v22);
                    l_Debris_0:AddItem(v20, 60);
                    v20.Parent = workspace;
                end;
                return {
                    CreateFrog = v18, 
                    SpawnFrog = v23, 
                    MoveFrog = function(v24) --[[ Line: 58 ]] --[[ Name: MoveFrog ]]
                        -- upvalues: l_Tool_0 (copy), v13 (copy), v6 (copy), v23 (copy), l_HumanoidRootPart_0 (copy), l_Handle_0 (copy)
                        l_Tool_0.Enabled = false;
                        v13();
                        local v25 = false;
                        while #v6 < 1 do
                            v23(l_HumanoidRootPart_0.Position);
                            wait(1);
                            v25 = true;
                        end;
                        if v25 then
                            l_Handle_0.Transparency = 1;
                            l_Tool_0.Enabled = true;
                        end;
                        wait(0.5);
                        for _, v27 in ipairs(v6) do
                            local l_TargetPoint_0 = v27:FindFirstChild("TargetPoint");
                            if l_TargetPoint_0 then
                                l_TargetPoint_0.Value = v24;
                            end;
                        end;
                        wait(1.5);
                        l_Tool_0.Enabled = true;
                    end
                };
            end;
        end;
    end
};