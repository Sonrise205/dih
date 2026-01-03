Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
BoomboxGui = script:WaitForChild("BoomboxGui");
PlaySoundScript = script:WaitForChild("PlaySound");
StopSoundScript = script:WaitForChild("StopSound");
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
BaseUrl = "http://www.roblox.com/asset/?id=";
return {
    GetData = function(v0) --[[ Line: 28 ]]
        local l_Player_0 = v0.Player;
        local l_Character_0 = l_Player_0.Character;
        local l_Tool_0 = v0.Tool;
        local l_Handle_0 = l_Tool_0:FindFirstChild("Handle");
        if not l_Player_0 or not l_Character_0 or not l_Tool_0 or not l_Handle_0 then
            return;
        else
            local function v10(_, v6) --[[ Line: 36 ]] --[[ Name: PlaySound ]]
                -- upvalues: l_Handle_0 (copy)
                local v7 = BasePart:Clone();
                v7.Name = "SoundPart";
                v7.Transparency = 1;
                v7.CanCollide = false;
                local _ = Create("Weld")({
                    Part0 = l_Handle_0, 
                    Part1 = v7, 
                    Parent = v7
                });
                local v9 = Create("Sound")({
                    Name = "Audio", 
                    SoundId = v6, 
                    Looped = true, 
                    PlayOnRemove = false, 
                    Volume = 1, 
                    Parent = v7
                });
                v7.Parent = l_Handle_0;
                v9:Play();
            end;
            local function v16(_) --[[ Line: 71 ]] --[[ Name: StopSound ]]
                -- upvalues: l_Handle_0 (copy)
                for _, v13 in pairs(l_Handle_0:GetChildren()) do
                    if v13:IsA("BasePart") and v13.Name == "SoundPart" then
                        for _, v15 in pairs(v13:GetChildren()) do
                            if v15:IsA("Sound") then
                                v15:Stop();
                            end;
                        end;
                        v13:Destroy();
                    end;
                end;
            end;
            return {
                SetUpBoombox = function(_) --[[ Line: 100 ]]
                    -- upvalues: l_Player_0 (copy), l_Handle_0 (copy), v16 (copy), v10 (copy), l_Tool_0 (copy), l_Character_0 (copy)
                    local l_PlayerGui_0 = l_Player_0:FindFirstChild("PlayerGui");
                    if not l_PlayerGui_0 then
                        return;
                    else
                        Gui = BoomboxGui:Clone();
                        ServerConnection = Create("RemoteFunction")({
                            Name = "Function", 
                            Parent = Gui
                        });
                        ServerConnection.OnServerInvoke = function(v19, v20, v21) --[[ Line: 110 ]]
                            -- upvalues: l_Player_0 (ref), l_Handle_0 (ref), v16 (ref), v10 (ref)
                            if v19 ~= l_Player_0 or not v20 or not v21 then
                                return;
                            else
                                if v20 == "PlaySong" and v21 then
                                    local v22 = tonumber(v21.Input) or "";
                                    local l_Audio_0 = l_Handle_0:FindFirstChild("Audio");
                                    if l_Audio_0 then
                                        if v22 == "" then
                                            v16(l_Audio_0);
                                            return;
                                        else
                                            v16(l_Audio_0);
                                            local v24 = BaseUrl .. v22;
                                            l_Audio_0.SoundId = v24;
                                            v10(l_Audio_0, v24);
                                        end;
                                    end;
                                end;
                                return;
                            end;
                        end;
                        local v25 = {
                            {
                                Name = "ServerConnection", 
                                Value = ServerConnection, 
                                Class = "ObjectValue"
                            }, 
                            {
                                Name = "Tool", 
                                Value = l_Tool_0, 
                                Class = "ObjectValue"
                            }
                        };
                        for _, v27 in pairs(v25) do
                            Create(v27.Class)({
                                Name = v27.Name, 
                                Value = v27.Value, 
                                Parent = Gui
                            });
                        end;
                        Gui.Parent = l_PlayerGui_0;
                        ToolChanged = l_Tool_0.Changed:connect(function(v28) --[[ Line: 150 ]]
                            -- upvalues: l_Tool_0 (ref), l_Character_0 (ref), l_Handle_0 (ref), v16 (ref)
                            if v28 == "Parent" and l_Tool_0.Parent ~= l_Character_0 then
                                if Gui and Gui.Parent then
                                    Gui:Destroy();
                                end;
                                local l_Audio_1 = l_Handle_0:FindFirstChild("Audio");
                                if l_Audio_1 then
                                    v16(l_Audio_1);
                                end;
                                if ToolChanged then
                                    ToolChanged:disconnect();
                                end;
                            end;
                        end);
                        return;
                    end;
                end
            };
        end;
    end
};