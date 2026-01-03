InsertService = game:GetService("InsertService");
Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
ContentsFolder = script:WaitForChild("Contents");
Contents = {};
for _, v1 in pairs(ContentsFolder:GetChildren()) do
    local v2 = v1:Clone();
    if v1:IsA("ModuleScript") then
        Contents[v1.Name] = {
            Object = v1, 
            Module = require(v1)
        };
    else
        Contents[v1.Name] = v2;
    end;
end;
BaseUrl = "http://www.roblox.com/asset/?id=";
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
BaseNote = BasePart:Clone();
BaseNote.Name = "Note";
BaseNote.Size = Vector3.new(1, 1.2000000476837158, 1, 0);
BaseNote.CanCollide = false;
BaseNote.BrickColor = BrickColor.new("Really black");
NoteMesh = Create("SpecialMesh")({
    MeshType = Enum.MeshType.FileMesh, 
    MeshId = BaseUrl .. "1088207", 
    TextureId = "", 
    Scale = Vector3.new(0.10000000149011612, 0.10000000149011612, 0.10000000149011612, 0), 
    Parent = BaseNote
});
BaseDuration = 5;
return {
    GetData = function(v3) --[[ Line: 59 ]]
        local l_Tool_0 = v3.Tool;
        local l_Handle_0 = l_Tool_0:FindFirstChild("Handle");
        if not l_Tool_0 or not l_Handle_0 then
            return;
        else
            local v6 = {};
            local function v10(v7) --[[ Line: 68 ]] --[[ Name: MakeNote ]]
                local v8 = v7.Color or BaseNote.BrickColor.Name;
                local v9 = BaseNote:Clone();
                v9.BrickColor = BrickColor.new(v8);
                return v9;
            end;
            local function v21(v11) --[[ Line: 75 ]] --[[ Name: PlayNote ]]
                -- upvalues: l_Handle_0 (copy)
                local v12 = v11 or {};
                local l_Object_0 = v12.Object;
                if not l_Object_0 then
                    local v14 = v12.Color or BaseNote.BrickColor.Name;
                    local v15 = BaseNote:Clone();
                    v15.BrickColor = BrickColor.new(v14);
                    l_Object_0 = v15;
                end;
                local v16 = Duration or BaseDuration;
                local v17 = v12.SpawnPosition or l_Handle_0.Position;
                if not v17 then
                    return;
                else
                    local l_unit_0 = Vector3.new(math.random() - 0.5, 1, math.random() - 0.5).unit;
                    local _ = Create("BodyVelocity")({
                        velocity = l_unit_0 * 30, 
                        Parent = l_Object_0
                    });
                    Debris:AddItem(l_Object_0, v16);
                    l_Object_0.Parent = workspace:WaitForChild("Stuff");
                    local v20 = v17 + Vector3.new(0, 5, 0, 0);
                    l_Object_0.CFrame = CFrame.new(v20, v20 + l_unit_0);
                    return l_Object_0;
                end;
            end;
            local function v29(v22) --[[ Line: 95 ]] --[[ Name: DisplayTune ]]
                -- upvalues: v6 (ref)
                if not v22 then
                    return;
                else
                    local l_Player_0 = v6.Player;
                    if not l_Player_0 then
                        return;
                    else
                        local l_PlayerGui_0 = l_Player_0:FindFirstChild("PlayerGui");
                        if not l_PlayerGui_0 then
                            return;
                        else
                            local v25 = Contents.ChordDisplayGui:Clone();
                            for _, v27 in pairs(l_PlayerGui_0:GetChildren()) do
                                if v27.Name == v25.Name then
                                    v27:Destroy();
                                end;
                            end;
                            local l_Frame_0 = v25.Frame;
                            l_Frame_0.TextLabel.Text = v22;
                            l_Frame_0.Visible = true;
                            Debris:AddItem(v25, 2);
                            v25.Parent = l_PlayerGui_0;
                            return v25;
                        end;
                    end;
                end;
            end;
            local function v37(v30) --[[ Line: 121 ]] --[[ Name: PlaySound ]]
                if not v30 or not v30.Object or not v30.Sound then
                    return;
                else
                    local _ = v30.Object;
                    local l_Sound_0 = v30.Sound;
                    local l_SoundId_0 = l_Sound_0.SoundId;
                    local v34 = l_Sound_0.ShiftDown or false;
                    if not l_SoundId_0 then
                        return;
                    else
                        local l_Sound_1 = l_SoundId_0.Sound;
                        if not l_SoundId_0 then
                            return;
                        else
                            local v36 = l_Sound_1 and type(l_Sound_1) == "userdata" and l_Sound_1:IsA("Sound") and l_Sound_1:Clone() or Create("Sound")({
                                SoundId = BaseUrl .. (type(l_Sound_1) == "table" and (not v34 and l_Sound_1.Normal or l_Sound_1.Sharp or l_Sound_1.Normal) or l_Sound_1), 
                                SoundGroup = game.SoundService.Mute, 
                                Pitch = v30.Pitch or 1, 
                                Volume = v30.Volume or 0.5
                            });
                            Debris:AddItem(v36, 15);
                            v36.Parent = v30.Object;
                            v36:Play();
                            return v36;
                        end;
                    end;
                end;
            end;
            (function() --[[ Line: 148 ]] --[[ Name: SetUpGuitar ]]
                -- upvalues: v3 (copy), v6 (ref), l_Tool_0 (copy)
                if not v3.KeyData then
                    return;
                else
                    v6 = {
                        Equipped = false
                    };
                    local function _() --[[ Line: 155 ]] --[[ Name: CheckIfAlive ]]
                        -- upvalues: v6 (ref)
                        if v6.Character and v6.Character.Parent and v6.Humanoid and v6.Humanoid.Parent and v6.Humanoid.Health > 0 and v6.Torso and v6.Torso.Parent and v6.Player and v6.Player.Parent then
                            return true;
                        else
                            return false;
                        end;
                    end;
                    l_Tool_0.Equipped:connect(function() --[[ Line: 158 ]]
                        -- upvalues: v6 (ref), l_Tool_0 (ref), v3 (ref)
                        v6.Equipped = true;
                        v6.Character = l_Tool_0.Parent;
                        v6.Humanoid = v6.Character:FindFirstChild("Humanoid");
                        v6.Torso = v6.Character:FindFirstChild("Torso");
                        v6.Player = Players:GetPlayerFromCharacter(v6.Character);
                        if not if v6.Character and v6.Character.Parent and v6.Humanoid and v6.Humanoid.Parent then v6.Humanoid.Health > 0 and (v6.Torso and v6.Torso.Parent and v6.Player and v6.Player.Parent and true or false) else false then
                            return;
                        else
                            if v6.Gui then
                                v6.Gui:Destroy();
                            end;
                            local l_PlayerGui_1 = v6.Player:FindFirstChild("PlayerGui");
                            if l_PlayerGui_1 then
                                local v40 = Contents.DisplayGui:Clone();
                                v40.Frame.Visible = true;
                                local v41 = {
                                    {
                                        Name = "Tool", 
                                        Class = "ObjectValue", 
                                        Value = l_Tool_0
                                    }, 
                                    {
                                        Name = "ServerControl", 
                                        Class = "ObjectValue", 
                                        Value = v3.Communication.Server
                                    }, 
                                    {
                                        Name = "ClientControl", 
                                        Class = "ObjectValue", 
                                        Value = v3.Communication.Client
                                    }
                                };
                                for _, v43 in pairs(v41) do
                                    local _ = Create(v43.Class)({
                                        Name = v43.Name, 
                                        Value = v43.Value, 
                                        Parent = v40
                                    });
                                end;
                                local v45 = v40.Frame.Templates.ChordTemplate:Clone();
                                local l_Chords_0 = v40.Frame.NoteFrame.Buttons.Chords;
                                local l_Chords_1 = v3.KeyData.Chords;
                                if l_Chords_1 and #l_Chords_1 > 0 then
                                    l_Chords_0.Visible = true;
                                    for v48, v49 in pairs(l_Chords_1) do
                                        local v50 = v45:Clone();
                                        v50.Name = v49.Key;
                                        v50.Text = v49.Key;
                                        v50.Position = UDim2.new(0, (v48 - 1) * v50.Size.X.Offset, 0, 0);
                                        v50.Visible = true;
                                        v50.Parent = l_Chords_0;
                                    end;
                                end;
                                local _ = v40.Frame.Templates.PitchTemplate:Clone();
                                local l_Pitches_0 = v40.Frame.NoteFrame.Buttons.Pitches;
                                local l_Pitches_1 = v3.KeyData.Pitches;
                                if l_Pitches_1 and #l_Pitches_1 > 0 then
                                    l_Pitches_0.Visible = true;
                                    for v54, v55 in pairs(l_Pitches_1) do
                                        local v56 = v45:Clone();
                                        v56.Name = v55.Key;
                                        v56.Text = v55.Pitch;
                                        v56.Position = UDim2.new(0, (v54 - 1) * v56.Size.X.Offset, 0, 0);
                                        v56.Visible = true;
                                        v56.Parent = l_Pitches_0;
                                    end;
                                end;
                                local v57 = {};
                                for _, v59 in pairs(v3.KeyData.Chords) do
                                    if type(v59.Sound) == "table" and v59.Sound.Sharp then
                                        table.insert(v57, v59);
                                    end;
                                end;
                                v40.Frame.NoteFrame.Tabs.Sharpen.Visible = #v57 > 0;
                                local l_SpecialEnabled_0 = v3.SpecialEnabled;
                                if not l_SpecialEnabled_0 or not l_SpecialEnabled_0.Enabled then
                                    v40.Frame.SpecialFrame.Visible = false;
                                    local l_NoteFrame_0 = v40.Frame.NoteFrame;
                                    l_NoteFrame_0.Position = UDim2.new(l_NoteFrame_0.Position.X.Scale, l_NoteFrame_0.Position.X.Offset, 0.5, l_NoteFrame_0.Position.Y.Offset);
                                else
                                    local v62 = Contents.SpecialClientScript:Clone();
                                    Contents.Special.Object:Clone().Parent = v62;
                                    local v63 = Create("RemoteFunction")({
                                        Name = "SpecialServerControl", 
                                        Parent = v40
                                    });
                                    local _ = Create("BindableFunction")({
                                        Name = "SpecialClientControl", 
                                        Parent = v40
                                    });
                                    v63.OnServerInvoke = function(v65, v66, _) --[[ Line: 238 ]]
                                        -- upvalues: v6 (ref), v3 (ref)
                                        if v65 ~= v6.Player then
                                            return;
                                        elseif v66 == "GetData" then
                                            return v3;
                                        else
                                            return;
                                        end;
                                    end;
                                    v62.Disabled = false;
                                    v62.Parent = v40;
                                end;
                                v6.Gui = v40;
                                v40.Parent = l_PlayerGui_1;
                            end;
                            v6.Equipped = true;
                            return;
                        end;
                    end);
                    l_Tool_0.Unequipped:connect(function() --[[ Line: 254 ]]
                        -- upvalues: v6 (ref)
                        if v6.Gui then
                            v6.Gui:Destroy();
                        end;
                        v6.Equipped = false;
                    end);
                    local l_UnequippedDisplay_0 = v3.UnequippedDisplay;
                    if l_UnequippedDisplay_0 and l_UnequippedDisplay_0.Enabled then
                        local l_Grips_0 = l_UnequippedDisplay_0.Grips;
                        if l_Grips_0 and l_Grips_0.Unequipped then
                            l_Tool_0.Changed:connect(function(v70) --[[ Line: 264 ]]
                                -- upvalues: l_Tool_0 (ref), l_Grips_0 (copy), v6 (ref)
                                if v70 == "Parent" then
                                    if FakeGuitar and FakeGuitar.Parent then
                                        FakeGuitar:Destroy();
                                    end;
                                    if l_Tool_0.Grip == l_Grips_0.Play then
                                        if l_Tool_0.Parent and l_Tool_0.Parent:IsA("Backpack") then
                                            local l_Handle_1 = l_Tool_0:FindFirstChild("Handle");
                                            if not l_Handle_1 then
                                                return;
                                            else
                                                FakeGuitar = l_Handle_1:Clone();
                                                FakeGuitar.Name = "FakeGuitar";
                                                FakeGuitar.CanCollide = false;
                                                local _ = Create("Weld")({
                                                    Part0 = v6.Torso, 
                                                    Part1 = FakeGuitar, 
                                                    C0 = CFrame.new(0, -1, 0, 1, 0, -0, 0, 0, 1, 0, -1, -0), 
                                                    C1 = l_Grips_0.Unequipped, 
                                                    Parent = FakeGuitar
                                                });
                                                FakeGuitar.Parent = v6.Character;
                                                return;
                                            end;
                                        elseif FakeGuitar and FakeGuitar.Parent then
                                            FakeGuitar:Destroy();
                                        end;
                                    end;
                                end;
                            end);
                        end;
                    end;
                    return;
                end;
            end)();
            return {
                MakeNote = v10, 
                PlayNote = v21, 
                PlaySound = v37, 
                DisplayTune = v29
            };
        end;
    end
};