math.randomseed(tick());
local l_UserInputService_0 = game:GetService("UserInputService");
local l_TextChatService_0 = game:GetService("TextChatService");
local l_Players_0 = game:GetService("Players");
local l_TweenService_0 = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local l_StarterGui_0 = game:GetService("StarterGui");
local l_GuiService_0 = game:GetService("GuiService");
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local _ = game:GetService("SocialService");
local l_Debris_0 = game:GetService("Debris");
local l_AdService_0 = game:GetService("AdService");
local l_VariousFunctions_0 = require(game.ReplicatedStorage:WaitForChild("VariousFunctions"));
local v12 = l_UserInputService_0.AccelerometerEnabled or l_UserInputService_0.GyroscopeEnabled or l_UserInputService_0.TouchEnabled and not l_UserInputService_0.KeyboardEnabled;
local v13 = l_GuiService_0:IsTenFootInterface();
local l_LocalPlayer_0 = game.Players.LocalPlayer;
l_TextChatService_0.OnIncomingMessage = function(v15) --[[ Line: 23 ]]
    -- upvalues: l_Players_0 (copy)
    local l_TextChatMessageProperties_0 = Instance.new("TextChatMessageProperties");
    if v15.TextSource then
        local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId(v15.TextSource.UserId);
        local v18 = "";
        for v19 = 1, string.len(v15.PrefixText) do
            local v20 = string.sub(v15.PrefixText, v19, v19);
            if v20 ~= "[" and v20 ~= "]" then
                v18 = v18 .. v20;
            end;
        end;
        if game.Players:FindFirstChild("TheSteelEagle") and l_l_Players_0_PlayerByUserId_0.userId ~= 2996287 and Random.new(v15.Timestamp.UnixTimestampMillis):NextInteger(1, 20) == 1 then
            l_TextChatMessageProperties_0.Text = "ALL HAIL KING STEEEEEEEEEEEEEEEEEEEEEEEEEEL";
        end;
        if l_l_Players_0_PlayerByUserId_0 and l_l_Players_0_PlayerByUserId_0:FindFirstChild("Misc") and (l_l_Players_0_PlayerByUserId_0.vip.Value or l_l_Players_0_PlayerByUserId_0.Misc.claimedvip.Value or l_l_Players_0_PlayerByUserId_0.Misc.tagtext.Value ~= "VIP") and l_l_Players_0_PlayerByUserId_0.Misc.tagtext.Value ~= "" then
            l_TextChatMessageProperties_0.PrefixText = "<font color='#" .. l_l_Players_0_PlayerByUserId_0.Misc.tagcolor.Value .. "'>[" .. l_l_Players_0_PlayerByUserId_0.Misc.tagtext.Value .. "]</font> " .. v18;
        end;
        local l_Text_0 = v15.Text;
        if l_l_Players_0_PlayerByUserId_0.userId == 2996287 then
            l_TextChatMessageProperties_0.Text = "<font color='#" .. Color3.new(0.4, 0.698039, 1):ToHex() .. "'>" .. l_Text_0 .. "</font>";
            return l_TextChatMessageProperties_0;
        elseif l_l_Players_0_PlayerByUserId_0.userId == 1077148206 then
            l_TextChatMessageProperties_0.Text = "<font color='#" .. Color3.new(1, 0.505882, 0.623529):ToHex() .. "'>" .. l_Text_0 .. "</font>";
        end;
    end;
    return l_TextChatMessageProperties_0;
end;
coroutine.wrap(function() --[[ Line: 136 ]]
    -- upvalues: l_MarketplaceService_0 (copy)
    wait();
    for _, v23 in pairs({
        "Christmas Chest", 
        "Premium Chest", 
        "Play Rewards Plus", 
        "Starter Pack", 
        "Private Server Powers", 
        "Illumina", 
        "x4 Controller Chance", 
        "VIP Pass", 
        "Second Pet", 
        "Second Effect", 
        "Double Coins", 
        "Party Premium", 
        "150 Coins", 
        "390 Coins", 
        "1,000 Coins", 
        "2,600 Coins", 
        "6,700 Coins", 
        "18,000 Coins", 
        "46,000 Coins", 
        "Robux logos"
    }) do
        local v24 = workspace.WorkspaceVals.catalog[v23];
        local l_status_0, _ = pcall(function() --[[ Line: 163 ]]
            -- upvalues: v24 (copy), l_MarketplaceService_0 (ref)
            if v24.cat.Value == "pass" then
                local l_PriceInRobux_0 = l_MarketplaceService_0:GetProductInfo(v24.pid.Value, Enum.InfoType.GamePass).PriceInRobux;
                if l_PriceInRobux_0 then
                    v24.price.Value = l_PriceInRobux_0;
                    return;
                end;
            elseif v24.cat.Value == "product" then
                local l_PriceInRobux_1 = l_MarketplaceService_0:GetProductInfo(v24.pid.Value, Enum.InfoType.Product).PriceInRobux;
                if l_PriceInRobux_1 then
                    v24.price.Value = l_PriceInRobux_1;
                end;
            end;
        end);
        if not l_status_0 then

        end;
    end;
end)();
script.Name = "IlllIli" .. math.random(1, 500) .. "iIIIIiiIi";
local l_CurrentCamera_0 = workspace.CurrentCamera;
if workspace:WaitForChild("WorkspaceVals").isparty.Value then
    invisinroundstuff = {
        workspace:WaitForChild("Local")
    };
else
    game.ReplicatedStorage:WaitForChild("localinvisinround"):WaitForChild("numthings");
    while #game.ReplicatedStorage.localinvisinround:GetDescendants() < game.ReplicatedStorage.localinvisinround.numthings.Value do
        wait(0.2);
    end;
    invisinroundstuff = {
        workspace:WaitForChild("Lobby"):WaitForChild("invisinround"), 
        game.ReplicatedStorage.localinvisinround:Clone()
    };
    invisinroundstuff[2].Parent = workspace.Lobby;
end;
game.ReplicatedStorage:WaitForChild("localother"):WaitForChild("numthings");
local v30 = nil;
local v31 = nil;
local v32 = nil;
local v33 = false;
if not workspace.WorkspaceVals.isparty.Value then
    coroutine.wrap(function() --[[ Line: 200 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v31 (ref), v32 (ref), v30 (ref), v33 (ref)
        while #game.ReplicatedStorage.localother:GetDescendants() < game.ReplicatedStorage.localother.numthings.Value do
            wait(0.2);
        end;
        local v34 = game.ReplicatedStorage.localother:Clone();
        v34.Parent = workspace:WaitForChild("Lobby");
        v34:WaitForChild("Waterfall"):WaitForChild("SoundPart"):WaitForChild("Sound"):Play();
        for _, v36 in pairs(v34:WaitForChild("WaterParts"):GetDescendants()) do
            if v36:IsA("Part") then
                v36.Transparency = 1;
                if v36.Shape == Enum.PartType.Block then
                    workspace.Terrain:FillBlock(v36.CFrame, v36.Size, Enum.Material.Water);
                elseif v36.Shape == Enum.PartType.Cylinder then
                    workspace.Terrain:FillCylinder(v36.CFrame * CFrame.Angles(0, 0, 1.5707963267948966), v36.Size.X, v36.Size.Y / 2, Enum.Material.Water);
                elseif v36.Shape == Enum.PartType.Ball then
                    workspace.Terrain:FillBall(v36.Position, v36.Size.X / 2, Enum.Material.Water);
                elseif v36.Shape == Enum.PartType.Wedge then
                    workspace.Terrain:FillWedge(v36.CFrame, v36.Size, Enum.Material.Water);
                end;
            end;
        end;
        for _, v38 in pairs(v34:WaitForChild("spleef"):GetChildren()) do
            v38.Touched:Connect(function(v39) --[[ Line: 222 ]]
                -- upvalues: l_LocalPlayer_0 (ref), v38 (copy), l_TweenService_0 (ref)
                local l_Humanoid_0 = v39.Parent:FindFirstChild("Humanoid");
                if l_Humanoid_0 and l_Humanoid_0.Parent.Name == l_LocalPlayer_0.Name and l_Humanoid_0.Health > 0 and v38.ready.Value then
                    v38.ready.Value = false;
                    workspace.Lobby.LobbyEvent:FireServer("spleef", v38.Name);
                    l_TweenService_0:Create(v38, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
                        Transparency = 1
                    }):Play();
                    wait(0.7);
                    v38.CanCollide = false;
                    wait(15);
                    v38.CanCollide = true;
                    v38.Transparency = 0;
                    v38.ready.Value = true;
                end;
            end);
        end;
        workspace.Lobby:WaitForChild("LobbyEvent").OnClientEvent:Connect(function(v41, v42) --[[ Line: 237 ]]
            -- upvalues: v34 (copy), l_TweenService_0 (ref)
            if v41 == "spleef" then
                local l_FirstChild_0 = v34.spleef:FindFirstChild(v42);
                if l_FirstChild_0 and l_FirstChild_0.ready.Value then
                    l_FirstChild_0.ready.Value = false;
                    l_TweenService_0:Create(l_FirstChild_0, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
                        Transparency = 1
                    }):Play();
                    wait(0.7);
                    l_FirstChild_0.CanCollide = false;
                    wait(15);
                    l_FirstChild_0.CanCollide = true;
                    l_FirstChild_0.Transparency = 0;
                    l_FirstChild_0.ready.Value = true;
                end;
            end;
        end);
        local l_hatch_0 = v34:WaitForChild("hatch");
        local l_hinge_0 = l_hatch_0:WaitForChild("hinge");
        local l_CFrame_0 = l_hinge_0.CFrame;
        local l_door_0 = l_hatch_0:WaitForChild("door");
        local v48 = l_hinge_0.CFrame:ToObjectSpace(l_door_0.CFrame);
        local l_NumberValue_0 = Instance.new("NumberValue");
        workspace.Lobby:WaitForChild("beachballspawner"):WaitForChild("open"):GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 258 ]]
            -- upvalues: l_TweenService_0 (ref), l_NumberValue_0 (copy), l_hinge_0 (copy), l_CFrame_0 (copy), l_door_0 (copy), v48 (copy)
            game:GetService("ContentProvider"):PreloadAsync({
                workspace.Lobby.beachballspawner.hatchsounds
            });
            local v50 = nil;
            if workspace.Lobby.beachballspawner.open.Value then
                v50 = "opening";
                local l_Sound_0 = Instance.new("Sound");
                l_Sound_0.SoundId = "rbxassetid://7091681359";
                l_Sound_0.Volume = 3;
                l_Sound_0.RollOffMaxDistance = 120;
                l_Sound_0.RollOffMode = Enum.RollOffMode.Linear;
                l_Sound_0.Parent = workspace.Lobby.beachballspawner.button;
                l_Sound_0:Play();
                local l_Sound_1 = Instance.new("Sound");
                l_Sound_1.SoundId = "rbxassetid://117514274287825";
                l_Sound_1.Volume = 2;
                l_Sound_1.RollOffMaxDistance = 120;
                l_Sound_1.RollOffMode = Enum.RollOffMode.Linear;
                l_Sound_1.Parent = workspace.Lobby.beachballspawner.door;
                l_Sound_1:Play();
                l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(0.7, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
                    Value = 1
                }):Play();
            else
                v50 = "closing";
                local l_Sound_2 = Instance.new("Sound");
                l_Sound_2.SoundId = "rbxassetid://81887912096429";
                l_Sound_2.Volume = 2;
                l_Sound_2.RollOffMaxDistance = 120;
                l_Sound_2.RollOffMode = Enum.RollOffMode.Linear;
                l_Sound_2.Parent = workspace.Lobby.beachballspawner.door;
                l_Sound_2:Play();
                l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Value = 0
                }):Play();
            end;
            local v54 = tick();
            while task.wait() and tick() - v54 <= 0.7 do
                l_hinge_0.CFrame = l_CFrame_0 * CFrame.Angles(math.rad(187 * l_NumberValue_0.Value), 0, 0);
                l_door_0.CFrame = l_hinge_0.CFrame * v48;
            end;
            l_hinge_0.CFrame = l_CFrame_0 * CFrame.Angles(math.rad(187 * l_NumberValue_0.Value), 0, 0);
            l_door_0.CFrame = l_hinge_0.CFrame * v48;
            if v50 == "closing" then
                local l_Sound_3 = Instance.new("Sound");
                l_Sound_3.SoundId = "rbxassetid://90217658294901";
                l_Sound_3.Volume = 1.2;
                l_Sound_3.RollOffMaxDistance = 120;
                l_Sound_3.RollOffMode = Enum.RollOffMode.Linear;
                l_Sound_3.Parent = workspace.Lobby.beachballspawner.door;
                l_Sound_3:Play();
            end;
        end);
        wait(1);
        v31 = Region3.new(Vector3.new(-815, 759, -1126, 0), (Vector3.new(659, 863, 320, 0)));
        v32 = Region3int16.new(Vector3int16.new(-203.75, 189.75, -281.5), Vector3int16.new(164.75, 215.75, 80));
        v30 = workspace.Terrain:CopyRegion(v32);
        v33 = true;
        v34:WaitForChild("Obstacles");
        wait();
        for _, v57 in pairs(v34.Obstacles:GetDescendants()) do
            if v57.Name == "trip" then
                v57.Touched:Connect(function(v58) --[[ Line: 315 ]]
                    -- upvalues: l_LocalPlayer_0 (ref)
                    local l_Humanoid_1 = v58.Parent:FindFirstChild("Humanoid");
                    if l_Humanoid_1 and l_Humanoid_1.Parent.Name == l_LocalPlayer_0.Name and l_Humanoid_1.Health > 0 and l_Humanoid_1.Sit == false and l_LocalPlayer_0.inround.Value == false and l_LocalPlayer_0.isslid.Value == false then
                        local v60 = l_Humanoid_1:GetPropertyChangedSignal("Jump"):Connect(function() --[[ Line: 318 ]]
                            -- upvalues: l_Humanoid_1 (copy)
                            l_Humanoid_1.Jump = false;
                        end);
                        l_LocalPlayer_0.isslid.Value = true;
                        l_Humanoid_1.Sit = true;
                        wait(0.1);
                        l_LocalPlayer_0.isslid.Value = false;
                        wait(1.2);
                        v60:Disconnect();
                        l_Humanoid_1.Sit = false;
                    end;
                end);
            end;
        end;
    end)();
end;
local l_inround_0 = l_LocalPlayer_0:WaitForChild("inround");
local l_viewinground_0 = l_LocalPlayer_0:WaitForChild("viewinground");
game.ReplicatedStorage:WaitForChild("SendLID"):FireServer();
local l_UIModule_0 = require(game.ReplicatedStorage:WaitForChild("UIModule"));
coroutine.wrap(function() --[[ Line: 352 ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    wait(0.2);
    local l_ExperienceNotificationService_0 = game:GetService("ExperienceNotificationService");
    if l_ExperienceNotificationService_0:CanPromptOptInAsync() and l_LocalPlayer_0:WaitForChild("Misc", 60):WaitForChild("clickednotif").Value == false then
        workspace:WaitForChild("Lobby"):WaitForChild("updateboard"):WaitForChild("Part"):WaitForChild("SurfaceGui"):WaitForChild("Frame"):WaitForChild("notifbutton").Visible = true;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame.notifbutton.MouseButton1Click:Connect(function() --[[ Line: 358 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_ExperienceNotificationService_0 (copy)
            if l_LocalPlayer_0.autospawn.Value then
                workspace.REs.extraStuff:FireServer("clickednotif");
                l_ExperienceNotificationService_0:PromptOptIn();
            end;
        end);
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame.notifbutton.MouseEnter:Connect(function() --[[ Line: 364 ]]
            -- upvalues: l_LocalPlayer_0 (ref)
            if l_LocalPlayer_0.autospawn.Value then
                workspace.Lobby.updateboard.Part.SurfaceGui.Frame.notifbutton.Image = "rbxassetid://17411859133";
            end;
        end);
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame.notifbutton.MouseLeave:Connect(function() --[[ Line: 369 ]]
            workspace.Lobby.updateboard.Part.SurfaceGui.Frame.notifbutton.Image = "rbxassetid://17411706840";
        end);
    end;
    l_ExperienceNotificationService_0.OptInPromptClosed:Connect(function() --[[ Line: 375 ]]
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame.notifbutton.Visible = false;
    end);
end)();
task.spawn(function() --[[ Line: 380 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_inround_0 (copy)
    for _, v66 in ipairs(script:WaitForChild("modules"):GetChildren()) do
        local v67 = require(v66);
        coroutine.wrap(v67)(l_LocalPlayer_0, l_inround_0);
    end;
end);
local l_TextLabel_0 = workspace:WaitForChild("Lobby"):WaitForChild("updateboard"):WaitForChild("Part"):WaitForChild("SurfaceGui"):WaitForChild("Frame"):WaitForChild("ScrollingFrame"):WaitForChild("TextLabel");
l_TextLabel_0.Text = "<font weight=\"SemiBold\"><u>12/12/2025</u></font>\nChristmas update:\n<font weight=\"Light\"><i>Yeti's quest added\nCollection Contention returns\nChristmas maps added\nChristmas items put on sale\nChristmas chest put on sale\nBauble leaderboard added</i></font>\n\nNew map added:\n<font weight=\"Light\"><i>Monster Melee - Frostenwarden</i></font>\n\n<font weight=\"SemiBold\"><u>22/11/2025</u></font>\n5 new maps added:\n<font weight=\"Light\"><i>Race to the Top - Cathedral</i></font>\n<font weight=\"Light\"><i>Survive the Spheres - Farm</i></font>\n<font weight=\"Light\"><i>Minefield March - Outpost</i></font>\n<font weight=\"Light\"><i>Laser Cutting - Basement</i></font>\n<font weight=\"Light\"><i>Cake Delivery - Courtyards</i></font>\n\n<font weight=\"SemiBold\"><u>23/10/2025</u></font>\nHalloween update (part 2):\n<font weight=\"Light\"><i>Steve's quest added\nCandy leaderboard added</i></font>\n\nNew minigame added:\n<font weight=\"Light\"><i>Monster Melee</i></font>\n\n<font weight=\"SemiBold\"><u>17/10/2025</u></font>\nHalloween update (part 1):\n<font weight=\"Light\"><i>Collection Contention returns\nHalloween maps added\nHalloween items put on sale\nHalloween chest put on sale\nTemple of Roll added to lobby</i></font>\n\n<font weight=\"SemiBold\"><u>12/09/2025</u></font>\n10 Year Anniversary update:\n<font weight=\"Light\"><i>Birthday party quest added\n12 old minigames/versions return\nOld-timer badge added\nBirthday chest put on sale\nParty-themed items put on sale</i></font>\n\n5 new minigames added:\n<font weight=\"Light\"><i>Deadly Dogfight\nSharkbait\nTank Attack\nTee Time\nTimestamp Trace</i></font>\n\nMiscellaneous:\n<font weight=\"Light\"><i>Lobby train returns\nGamepass gifting added\n7 new stand designs added\nParty rank leaderboard added\nNew lobby songs added\nLighting updated</i></font>\n\n<font weight=\"SemiBold\"><u>01/08/2025</u></font>\n4 new maps added:\n<font weight=\"Light\"><i>Crag Clamber - Tundra</i></font>\n<font weight=\"Light\"><i>Survive the Spheres - Lavascape</i></font>\n<font weight=\"Light\"><i>The Sweeper - Sacred Slade</i></font>\n<font weight=\"Light\"><i>Traffic Stop - Junkyard</i></font>\n\n<font weight=\"SemiBold\"><u>05/07/2025</u></font>\nNew minigame added:\n<font weight=\"Light\"><i>Colour Our World</i></font>\n\n<font weight=\"SemiBold\"><u>19/06/2025</u></font>\nSquid Game update:\n<font weight=\"Light\"><i>Golden piggybank quest added\nPink Guard pet put on sale</i></font>\n\nNew minigame added:\n<font weight=\"Light\"><i>Traffic Stop</i></font>\n\n<font weight=\"SemiBold\"><u>05/05/2025</u></font>\n5 new maps added:\n<font weight=\"Light\"><i>Bomb Ball - Roulette</i></font>\n<font weight=\"Light\"><i>Eagle Observation - Savannah</i></font>\n<font weight=\"Light\"><i>Lane Jumping - Canyons</i></font>\n<font weight=\"Light\"><i>Minefield March - Desert Ruins</i></font>\n<font weight=\"Light\"><i>Toxic Reactions - Gallery</i></font>\n\nMiscellaneous:\n<font weight=\"Light\"><i>Level up UI updated</i></font>\n<font weight=\"Light\"><i>Level up rewards scale</i></font>\n<font weight=\"Light\"><i>Stand designs added</i></font>\n\n<font weight=\"SemiBold\"><u>21/04/2025</u></font>\nPlaytime rewards extended to 1 hour\n\n<font weight=\"SemiBold\"><u>11/04/2025</u></font>\nEaster update:\n<font weight=\"Light\"><i>Easter Bunny's quest added\nCollection Contention returns\nEaster items put on sale\nEaster bundle put on sale\nOpal leaderboard added</i></font>\n\nNew map added:\n<font weight=\"Light\"><i>The Crusher - Easter Hills</i></font>\n\nMiscellaneous:\n<font weight=\"Light\"><i>Shop Stand gear added</i></font>\n\n<font weight=\"SemiBold\"><u>21/02/2025</u></font>\nBinoculars gear added to shop\nAbility to equip duplicate pets added\n\n<font weight=\"SemiBold\"><u>09/02/2025</u></font>\nValentine's update:\n<font weight=\"Light\"><i>Valentine's items put on sale</i></font>\n<font weight=\"Light\"><i>Valentine's bundle put on sale</i></font>";
local function v69() --[[ Line: 509 ]] --[[ Name: UpdateSocials ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    if l_LocalPlayer_0:WaitForChild("allowedx").Value and l_LocalPlayer_0:WaitForChild("allowedd").Value then
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("both").Visible = true;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("disc").Visible = false;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("x").Visible = false;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("line").Visible = true;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame.ScrollingFrame.Size = UDim2.new(1, 0, 0.86, 0);
        return;
    elseif l_LocalPlayer_0.allowedx.Value then
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("x").Visible = true;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("disc").Visible = false;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("both").Visible = false;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("line").Visible = true;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame.ScrollingFrame.Size = UDim2.new(1, 0, 0.86, 0);
        return;
    elseif l_LocalPlayer_0:WaitForChild("allowedd").Value then
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("disc").Visible = true;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("x").Visible = false;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("both").Visible = false;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("line").Visible = true;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame.ScrollingFrame.Size = UDim2.new(1, 0, 0.86, 0);
        return;
    else
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("line").Visible = false;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame.ScrollingFrame.Size = UDim2.new(1, 0, 1, 0);
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("disc").Visible = false;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("x").Visible = false;
        workspace.Lobby.updateboard.Part.SurfaceGui.Frame:WaitForChild("both").Visible = false;
        return;
    end;
end;
v69();
l_LocalPlayer_0.allowedx:GetPropertyChangedSignal("Value"):Connect(v69);
l_LocalPlayer_0.allowedd:GetPropertyChangedSignal("Value"):Connect(v69);
local function v70() --[[ Line: 587 ]] --[[ Name: UpdateSizes ]]
    -- upvalues: l_TextLabel_0 (copy)
    l_TextLabel_0.Size = UDim2.new(1, -24, 0, l_TextLabel_0.TextBounds.Y);
    l_TextLabel_0.Parent.CanvasSize = UDim2.new(0, 0, 0, l_TextLabel_0.TextBounds.Y);
end;
l_TextLabel_0.Size = UDim2.new(1, -24, 0, l_TextLabel_0.TextBounds.Y);
l_TextLabel_0.Parent.CanvasSize = UDim2.new(0, 0, 0, l_TextLabel_0.TextBounds.Y);
task.delay(5, v70);
task.spawn(function() --[[ Line: 595 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_inround_0 (copy), l_TweenService_0 (copy)
    local l_RenderStepped_0 = game:GetService("RunService").RenderStepped;
    local l_outSine_0 = require(game.ReplicatedStorage.Easing).outSine;
    tweenAnim = function(v73, v74, v75) --[[ Line: 598 ]] --[[ Name: tweenAnim ]]
        -- upvalues: l_outSine_0 (copy), l_RenderStepped_0 (copy)
        v75 = math.max(0.001, v75);
        local l_WeightCurrent_0 = v73.WeightCurrent;
        local v77 = v75 - l_WeightCurrent_0;
        local v78 = 0;
        local v79 = 0;
        while v79 < 1 do
            v79 = math.min(1, v79 + v78 / v74);
            v73:AdjustWeight(l_WeightCurrent_0 + v77 * l_outSine_0(v79, 0, 1, 1));
            v78 = l_RenderStepped_0:Wait();
        end;
    end;
    local l_ContentProvider_0 = game:GetService("ContentProvider");
    local l_new_0 = Vector3.new;
    local l_Angles_0 = CFrame.Angles;
    local l_min_0 = math.min;
    local l_max_0 = math.max;
    local l_random_0 = math.random;
    local function _() --[[ Line: 616 ]] --[[ Name: rand ]]
        -- upvalues: l_random_0 (copy)
        return l_random_0(-100, 100) / 100;
    end;
    local v87 = nil;
    local v88 = false;
    local v89 = 0;
    local function v96(v90) --[[ Line: 622 ]] --[[ Name: Shake ]]
        -- upvalues: v89 (ref), l_max_0 (copy), v88 (ref), l_LocalPlayer_0 (ref), v87 (ref), l_random_0 (copy), l_new_0 (copy), l_RenderStepped_0 (copy)
        v89 = l_max_0(v89, v90);
        if not v88 then
            v88 = true;
            local v91 = l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid");
            v87 = v87 or v91.CameraOffset;
            if v91 then
                local v92 = l_random_0(20, 30) / 3600;
                local _ = 0.016666666666666666;
                local v94 = 1;
                while v89 > 0 do
                    v89 = l_max_0(0, v89 - v92 * v94);
                    local v95 = l_new_0(l_random_0(-100, 100) / 100 * v89, l_random_0(-100, 100) / 100 * v89, l_random_0(-100, 100) / 100 * v89);
                    v91.CameraOffset = v87 + v95;
                    v94 = l_RenderStepped_0:Wait() / 0.016666666666666666;
                end;
            end;
            v88 = false;
        end;
    end;
    workspace.ChildAdded:Connect(function(v97) --[[ Line: 641 ]]
        -- upvalues: l_inround_0 (ref), l_TweenService_0 (ref), l_Angles_0 (copy), l_RenderStepped_0 (copy), v96 (copy), l_min_0 (copy), l_new_0 (copy), l_ContentProvider_0 (copy)
        if v97.Name == "drago" then
            if l_inround_0.Value then
                repeat
                    wait(0.1);
                until not l_inround_0.Value;
            end;
            wait(0.6);
            l_TweenService_0:Create(game.Lighting.regColorCorrection, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                Contrast = 0.75, 
                Saturation = -0.5
            }):Play();
            wait(0.6);
            local v98 = false;
            local l_Boom_0 = v97:WaitForChild("Boom");
            local l_Splode_0 = l_Boom_0:WaitForChild("Splode");
            local v101 = {
                v97:WaitForChild("PartA"), 
                v97:WaitForChild("PartB"), 
                v97:WaitForChild("PartC"), 
                v97:WaitForChild("PartD"), 
                v97:WaitForChild("PartE")
            };
            local v102 = {
                v101[1].Size, 
                v101[2].Size, 
                v101[3].Size, 
                v101[4].Size, 
                v101[5].Size
            };
            task.spawn(function() --[[ Line: 668 ]]
                -- upvalues: v97 (copy), v101 (copy), l_Angles_0 (ref), l_RenderStepped_0 (ref)
                local v103 = 0;
                while v97.Parent do
                    for v104, v105 in next, v101 do
                        v105.CFrame = v105.CFrame * l_Angles_0(0, v103 * (v104 % 2 * 2 - 1), 0);
                    end;
                    v103 = l_RenderStepped_0:Wait();
                end;
            end);
            l_Splode_0:Play();
            coroutine.wrap(v96)(2.5);
            do
                local l_v98_0 = v98;
                task.spawn(function() --[[ Line: 679 ]]
                    -- upvalues: l_min_0 (ref), v101 (copy), v102 (copy), l_Boom_0 (copy), l_new_0 (ref), l_RenderStepped_0 (ref), l_v98_0 (ref)
                    local v107 = 0;
                    local v108 = 0;
                    while v107 < 1 do
                        v107 = l_min_0(1, v107 + v108 / 1);
                        for v109, v110 in next, v101 do
                            v110.Size = v102[v109] * v107;
                            for _, v112 in next, v110.SurfaceGui:GetChildren() do
                                v112.ImageTransparency = 1 - v107;
                            end;
                        end;
                        l_Boom_0.Transparency = v107;
                        l_Boom_0.Size = l_new_0(v107 * 320, 40, v107 * 320);
                        v108 = l_RenderStepped_0:Wait();
                    end;
                    repeat
                        wait(0.2);
                    until l_v98_0;
                    wait(1.2);
                    local v113 = 0;
                    local v114 = 0;
                    while v113 < 1 do
                        v113 = l_min_0(1, v113 + v114 / 1);
                        for v115, v116 in next, v101 do
                            v116.Size = v102[v115] * (1 - v113);
                            for _, v118 in next, v116.SurfaceGui:GetChildren() do
                                v118.ImageTransparency = v113;
                            end;
                        end;
                        v114 = l_RenderStepped_0:Wait();
                    end;
                end);
                local l_drago_0 = v97:WaitForChild("drago");
                local l_Plane_0 = l_drago_0:WaitForChild("Plane");
                local l_Face1_0 = l_Plane_0:WaitForChild("CenterBone"):WaitForChild("Neck1"):WaitForChild("Neck2"):WaitForChild("Neck3"):WaitForChild("Face1");
                local l_AttachmentA_0 = l_Plane_0:WaitForChild("AttachmentA");
                local v123 = l_Face1_0.WorldCFrame:ToObjectSpace(l_AttachmentA_0.WorldCFrame);
                local l_AttachmentB_0 = l_Plane_0:WaitForChild("AttachmentB");
                local v125 = l_Face1_0.WorldCFrame:ToObjectSpace(l_AttachmentB_0.WorldCFrame);
                local l_BeamA_0 = l_Plane_0:WaitForChild("BeamA");
                local l_BeamB_0 = l_Plane_0:WaitForChild("BeamB");
                task.spawn(function() --[[ Line: 722 ]]
                    -- upvalues: v97 (copy), l_AttachmentA_0 (copy), l_Face1_0 (copy), v123 (copy), l_AttachmentB_0 (copy), v125 (copy), l_RenderStepped_0 (ref)
                    local v128 = 0;
                    while v97.Parent do
                        l_AttachmentA_0.WorldCFrame = l_Face1_0.TransformedWorldCFrame * v123;
                        l_AttachmentB_0.WorldCFrame = l_Face1_0.TransformedWorldCFrame * v125;
                        v128 = l_RenderStepped_0:Wait();
                    end;
                end);
                local l_Animator_0 = l_drago_0:WaitForChild("AnimationController"):WaitForChild("Animator");
                local l_idle_0 = l_Animator_0:WaitForChild("idle");
                local l_fidget_0 = l_Animator_0:WaitForChild("fidget");
                local l_emerge_0 = l_Animator_0:WaitForChild("emerge");
                local v133 = l_Animator_0:LoadAnimation(l_idle_0);
                local v134 = l_Animator_0:LoadAnimation(l_fidget_0);
                local v135 = l_Animator_0:LoadAnimation(l_emerge_0);
                local v136 = 0;
                v135.KeyframeReached:Connect(function(v137) --[[ Line: 739 ]]
                    -- upvalues: v136 (ref), l_Plane_0 (copy), l_BeamA_0 (copy), l_BeamB_0 (copy), v135 (copy)
                    if v137 == "trigger" and v136 <= 3 then
                        v136 = v136 + 1;
                        l_Plane_0.bigRoar.Pitch = 1 + (math.random() - 0.5) * 0.2;
                        l_Plane_0.bigRoar:Play();
                        l_BeamA_0.Enabled = true;
                        l_BeamB_0.Enabled = true;
                        wait(3.5);
                        l_BeamA_0.Enabled = false;
                        l_BeamB_0.Enabled = false;
                        coroutine.wrap(tweenAnim)(v135, 0.6, 0.001);
                    end;
                end);
                v133:Play(0, 0.001);
                v135:Play(0, 1, 0.001);
                local v138 = {};
                l_ContentProvider_0:PreloadAsync({
                    l_Animator_0, 
                    l_drago_0
                }, function(v139, _) --[[ Line: 756 ]]
                    -- upvalues: v138 (copy), l_Plane_0 (copy), v133 (copy), v135 (copy), v134 (copy), l_v98_0 (ref), l_TweenService_0 (ref), l_min_0 (ref), l_RenderStepped_0 (ref), v97 (copy)
                    v138[#v138 + 1] = v139;
                    if #v138 >= 14 then
                        l_Plane_0.loom:Play();
                        l_Plane_0.Transparency = 0;
                        v133:AdjustWeight(1);
                        v135:AdjustSpeed(1);
                        for _ = 1, 3 do
                            wait(18);
                            l_Plane_0.bigBellow.Pitch = 1 + (math.random() - 0.5) * 0.2;
                            l_Plane_0.bigBellow:Play();
                            v134:Play();
                            v134:AdjustWeight(0.001);
                            coroutine.wrap(tweenAnim)(v134, 0.6, 1);
                            wait(5);
                            coroutine.wrap(tweenAnim)(v134, 0.6, 0.001);
                            wait(12);
                            v135:Play(0, 0.001, 1);
                            v135.TimePosition = 1;
                            coroutine.wrap(tweenAnim)(v135, 0.6, 1);
                        end;
                        wait(6);
                        v135:Play(0, 0.001, -1);
                        v135.TimePosition = 2;
                        coroutine.wrap(tweenAnim)(v135, 0.6, 1);
                        l_v98_0 = true;
                        l_TweenService_0:Create(game.Lighting.regColorCorrection, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                            Contrast = 0.06, 
                            Saturation = 0.2
                        }):Play();
                        local v142 = 0;
                        local v143 = 0;
                        while v142 < 1 do
                            v142 = l_min_0(1, v142 + v143 / 2);
                            l_Plane_0.Transparency = v142;
                            v143 = l_RenderStepped_0:Wait();
                        end;
                        wait(2);
                        v97:Destroy();
                    end;
                end);
            end;
        end;
    end);
end);
task.spawn(function() --[[ Line: 1162 ]]
    -- upvalues: l_RunService_0 (copy)
    local l_RenderStepped_1 = l_RunService_0.RenderStepped;
    local v145 = CFrame.new(0, 6.1, 0);
    local v146 = workspace.Lobby.other:WaitForChild("penguin", 300);
    task.wait(5);
    local v147 = {};
    for _, v149 in next, v146:GetChildren() do
        if v149:IsA("Model") then
            local l_Penguin_0 = v149:WaitForChild("Penguin");
            local l_Weld_0 = l_Penguin_0:WaitForChild("Weld");
            local l_body_0 = l_Penguin_0:WaitForChild("root"):WaitForChild("body");
            v147[#v147 + 1] = {
                l_Penguin_0, 
                l_Weld_0, 
                l_body_0
            };
        end;
    end;
    while true do
        for _, v154 in next, v147 do
            v154[2].C0 = v154[1].CFrame:Inverse() * v154[3].TransformedWorldCFrame * v145;
        end;
        l_RenderStepped_1:Wait();
    end;
end);
coroutine.wrap(function() --[[ Line: 1184 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_UserInputService_0 (copy), v13 (copy)
    local l_hidebackpack_0 = l_LocalPlayer_0:WaitForChild("hidebackpack");
    l_hidebackpack_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1186 ]] --[[ Name: updatebackpack ]]
        -- upvalues: l_hidebackpack_0 (copy)
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, l_hidebackpack_0.Value == "0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0");
    end);
    game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, l_hidebackpack_0.Value == "0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0");
    local l_hidechat_0 = l_LocalPlayer_0:WaitForChild("hidechat");
    local l_hideleaderboard_0 = l_LocalPlayer_0:WaitForChild("hideleaderboard");
    local function v161() --[[ Line: 1217 ]] --[[ Name: updatechat ]]
        -- upvalues: l_hidechat_0 (copy), l_LocalPlayer_0 (ref)
        if game.PlaceId ~= workspace:WaitForChild("WorkspaceVals"):WaitForChild("placeparty").Value and not workspace.WorkspaceVals.isparty.Value then
            local l_StarterGui_1 = game.StarterGui;
            local l_Chat_0 = Enum.CoreGuiType.Chat;
            local v160 = false;
            if l_hidechat_0.Value == "0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0" then
                v160 = l_LocalPlayer_0:WaitForChild("PlayerGui"):FindFirstChild("mute") == nil;
            end;
            l_StarterGui_1:SetCoreGuiEnabled(l_Chat_0, v160);
        end;
    end;
    l_hidechat_0:GetPropertyChangedSignal("Value"):Connect(v161);
    v161();
    if l_UserInputService_0.AccelerometerEnabled or l_UserInputService_0.GyroscopeEnabled or l_UserInputService_0.TouchEnabled and not l_UserInputService_0.KeyboardEnabled then
        l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("MenuGui");
        for _ = 1, 500 do
            if l_LocalPlayer_0.PlayerGui.FrontGui.AbsoluteSize.Y / l_LocalPlayer_0.PlayerGui.FrontGui.AbsoluteSize.X >= 1 then
                wait();
            else
                break;
            end;
        end;
    end;
    local v163 = "pc";
    if l_UserInputService_0.AccelerometerEnabled or l_UserInputService_0.GyroscopeEnabled or l_UserInputService_0.TouchEnabled and not l_UserInputService_0.KeyboardEnabled then
        v163 = workspace.CurrentCamera.ViewportSize.Y / workspace.CurrentCamera.ViewportSize.X < 0.62 and "phone" or "tablet";
    elseif v13 then
        v163 = "console";
    end;
    local function v164() --[[ Line: 1246 ]] --[[ Name: updateleaderboard ]]
        -- upvalues: v163 (ref), l_hideleaderboard_0 (copy)
        if v163 ~= "phone" and game.PlaceId ~= workspace.WorkspaceVals.placeparty.Value then
            game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, l_hideleaderboard_0.Value == "0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0");
        end;
    end;
    l_hideleaderboard_0:GetPropertyChangedSignal("Value"):Connect(v164);
    if v163 ~= "phone" and game.PlaceId ~= workspace.WorkspaceVals.placeparty.Value then
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, l_hideleaderboard_0.Value == "0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0");
    end;
end)();
spawn(function() --[[ Line: 1255 ]]
    local v165 = {};
    game.ReplicatedStorage:WaitForChild("newitem").OnClientEvent:Connect(function(v166) --[[ Line: 1258 ]]
        -- upvalues: v165 (copy)
        v165[v166] = true;
    end);
    game.ReplicatedStorage:WaitForChild("wipenewitem").Event:Connect(function(v167) --[[ Line: 1262 ]]
        -- upvalues: v165 (copy)
        v165[v167] = nil;
    end);
    game.ReplicatedStorage:WaitForChild("getnewitem").OnInvoke = function(v168) --[[ Line: 1266 ]]
        -- upvalues: v165 (copy)
        return v165[v168];
    end;
end);
coroutine.wrap(function() --[[ Line: 1271 ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    local _ = l_LocalPlayer_0:WaitForChild("Backpack");
    local _ = l_LocalPlayer_0:WaitForChild("StarterGear");
    local l_EqualizerSoundEffect_0 = game:GetService("SoundService"):WaitForChild("Mute"):WaitForChild("EqualizerSoundEffect");
    local l_gearmute_0 = l_LocalPlayer_0:WaitForChild("Misc"):WaitForChild("gearmute");
    local function _() --[[ Line: 1278 ]] --[[ Name: updateAllMySounds ]]

    end;
    local _ = function(_) --[[ Line: 1297 ]] --[[ Name: updateGearSounds ]]

    end;
    l_gearmute_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1306 ]] --[[ Name: updateMute ]]
        -- upvalues: l_gearmute_0 (copy), l_EqualizerSoundEffect_0 (copy)
        if l_gearmute_0.Value then
            l_EqualizerSoundEffect_0.Enabled = true;
            return;
        else
            l_EqualizerSoundEffect_0.Enabled = false;
            return;
        end;
    end);
    if l_gearmute_0.Value then
        l_EqualizerSoundEffect_0.Enabled = true;
        return;
    else
        l_EqualizerSoundEffect_0.Enabled = false;
        return;
    end;
end)();
spawn(function() --[[ Line: 1326 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_TextChatService_0 (copy), l_StarterGui_0 (copy)
    l_LocalPlayer_0:WaitForChild("PM").OnClientEvent:Connect(function(v176, v177) --[[ Line: 1328 ]]
        -- upvalues: l_TextChatService_0 (ref), l_StarterGui_0 (ref)
        if v177 then
            l_TextChatService_0.TextChannels.RBXSystem:DisplaySystemMessage("<font color='#" .. Color3.new(0.666667, 0.333333, 1):ToHex() .. "'>[Broadcast]:</font> <font color='#" .. Color3.new(0.6, 1, 0.694118):ToHex() .. "'><i>" .. v176 .. "</i></font>", "SystemMessage");
        else
            l_TextChatService_0.TextChannels.RBXSystem:DisplaySystemMessage("<font color='#" .. Color3.new(1, 0.6, 0.3):ToHex() .. "'><i>" .. v176 .. "</i></font>", "SystemMessage");
        end;
        l_StarterGui_0:SetCore("ChatMakeSystemMessage", {
            Text = v176, 
            Color = Color3.new(1, 0.6, 0.3), 
            Font = Enum.Font.SourceSansSemibold, 
            TextStrokeTransparency = 0.75, 
            TextStrokeColor3 = Color3.new(0, 0, 0)
        });
    end);
    local v178 = nil;
    v178 = if workspace:WaitForChild("WorkspaceVals"):WaitForChild("is36").Value then l_LocalPlayer_0:WaitForChild("Misc"):WaitForChild("LstoredChoices2") else l_LocalPlayer_0:WaitForChild("Misc"):WaitForChild("storedChoices2");
    local l_SurfaceGui_0 = workspace.Lobby:WaitForChild("minigameboards"):WaitForChild("boarda"):WaitForChild("SurfaceGui");
    l_SurfaceGui_0:WaitForChild("tag"):WaitForChild("amt").Text = "x" .. v178.Value;
    if workspace.WorkspaceVals.is36.Value then
        l_SurfaceGui_0.tag.Image = "rbxassetid://92588665368655";
    end;
    l_SurfaceGui_0.tag.Visible = v178.Value ~= 0;
    v178:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1358 ]]
        -- upvalues: l_SurfaceGui_0 (copy), v178 (ref)
        l_SurfaceGui_0.tag.amt.Text = "x" .. v178.Value;
        l_SurfaceGui_0.tag.Visible = v178.Value ~= 0;
    end);
end);
coroutine.wrap(function() --[[ Line: 1369 ]]
    -- upvalues: l_TweenService_0 (copy), l_LocalPlayer_0 (copy)
    workspace.Lobby:WaitForChild("stuffs"):WaitForChild("cavedoor"):WaitForChild("open"):GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 1370 ]]
        -- upvalues: l_TweenService_0 (ref)
        coroutine.wrap(function() --[[ Line: 1371 ]]
            local l_Sound_4 = Instance.new("Sound");
            l_Sound_4.SoundId = "rbxassetid://7091681359";
            l_Sound_4.Volume = 1.5;
            l_Sound_4.Parent = workspace.Lobby.stuffs.cavedoor.button;
            l_Sound_4:Play();
            wait(5);
            l_Sound_4:Destroy();
        end)();
        wait(0.15);
        local l_Sound_5 = Instance.new("Sound");
        l_Sound_5.SoundId = "rbxassetid://7094487131";
        l_Sound_5.Volume = 0;
        l_Sound_5.RollOffMaxDistance = 50;
        l_Sound_5.RollOffMode = Enum.RollOffMode.Linear;
        l_Sound_5.Looped = true;
        l_Sound_5.Parent = workspace.Lobby.stuffs.cavedoor.door;
        l_Sound_5:Play();
        l_TweenService_0:Create(l_Sound_5, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.2
        }):Play();
        l_TweenService_0:Create(workspace.Lobby.stuffs.cavedoor.door, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
            CFrame = workspace.Lobby.stuffs.cavedoor.door.CFrame * CFrame.new(0, 0, 0.3)
        }):Play();
        wait(0.7);
        l_TweenService_0:Create(l_Sound_5, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        wait(1);
        l_TweenService_0:Create(l_Sound_5, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.3
        }):Play();
        l_TweenService_0:Create(workspace.Lobby.stuffs.cavedoor.door, TweenInfo.new(5, Enum.EasingStyle.Linear), {
            CFrame = workspace.Lobby.stuffs.cavedoor.door.CFrame * CFrame.new(7.2, 0, 0)
        }):Play();
        wait(5);
        l_TweenService_0:Create(l_Sound_5, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        wait(5);
        l_TweenService_0:Create(l_Sound_5, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.3
        }):Play();
        l_TweenService_0:Create(workspace.Lobby.stuffs.cavedoor.door, TweenInfo.new(5, Enum.EasingStyle.Linear), {
            CFrame = workspace.Lobby.stuffs.cavedoor.door.CFrame * CFrame.new(-7.2, 0, 0)
        }):Play();
        wait(5);
        l_TweenService_0:Create(l_Sound_5, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        wait(1);
        l_TweenService_0:Create(l_Sound_5, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0.2
        }):Play();
        l_TweenService_0:Create(workspace.Lobby.stuffs.cavedoor.door, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
            CFrame = workspace.Lobby.stuffs.cavedoor.door.CFrame * CFrame.new(0, 0, -0.3)
        }):Play();
        wait(0.7);
        l_TweenService_0:Create(l_Sound_5, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        wait(0.2);
        l_Sound_5:Stop();
        l_Sound_5:Destroy();
    end);
    l_LocalPlayer_0:WaitForChild("checkloaded");
    while l_LocalPlayer_0.checkloaded.Value == false do
        wait(0.2);
    end;
end)();
spawn(function() --[[ Line: 1418 ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    l_LocalPlayer_0:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function() --[[ Line: 1419 ]]
        -- upvalues: l_LocalPlayer_0 (ref)
        local l_Character_0 = l_LocalPlayer_0.Character;
        if l_Character_0 and l_Character_0.Parent then
            local l_Humanoid_2 = l_Character_0:FindFirstChild("Humanoid");
            if l_Humanoid_2 and l_Humanoid_2.Health > 0 then
                l_Humanoid_2:Move((Vector3.new()));
            end;
        end;
    end);
end);
local l_LocalPlayerTeleportData_0 = game:GetService("TeleportService"):GetLocalPlayerTeleportData();
if l_LocalPlayerTeleportData_0 then
    if workspace.PrivateServerStuff.isreservedserver.Value and workspace.PrivateServerStuff.owner.Value == 0 then
        workspace.REs.privateServer:FireServer("owner", nil, l_LocalPlayerTeleportData_0[2], l_LocalPlayerTeleportData_0[3]);
    elseif l_LocalPlayerTeleportData_0 == "escaped" then
        workspace.REs.foundSecret:FireServer("escaped");
    end;
end;
workspace.ChildAdded:Connect(function(v185) --[[ Line: 1439 ]]
    if game.Players:FindFirstChild(v185.Name) then
        local v186 = v185:WaitForChild("Humanoid", 30);
        if v185.Parent and v186 and v186.Health > 0 then
            coroutine.wrap(function() --[[ Line: 1444 ]]
                -- upvalues: v185 (copy), v186 (copy)
                local v187 = v185:WaitForChild("Head", 30);
                if v187 then
                    local v188 = v187:WaitForChild("Title", 30);
                    if v188 then
                        v188.ChildAdded:Connect(function(v189) --[[ Line: 1449 ]]
                            -- upvalues: v185 (ref), v186 (ref)
                            if v189:IsA("TextLabel") and v189.Name == "title" and v189:WaitForChild("ModuleScript", 5) then
                                require(v189.ModuleScript)(v185, v186);
                            end;
                        end);
                        task.spawn(function() --[[ Line: 1454 ]]
                            -- upvalues: v188 (copy), v185 (ref), v186 (ref)
                            local l_title_0 = v188:FindFirstChild("title");
                            if l_title_0 and l_title_0:IsA("TextLabel") and l_title_0:WaitForChild("ModuleScript", 5) then
                                require(l_title_0.ModuleScript)(v185, v186);
                            end;
                        end);
                    end;
                end;
            end)();
            local v191 = nil;
            v191 = if v186.RigType == Enum.HumanoidRigType.R15 then v185:WaitForChild("UpperTorso", 30) else v185:WaitForChild("Torso", 30);
            do
                local l_v191_0 = v191;
                if l_v191_0 then
                    l_v191_0.ChildAdded:Connect(function(v193) --[[ Line: 1470 ]]
                        -- upvalues: v185 (copy), v186 (copy)
                        if v193:IsA("Part") and v193:WaitForChild("ModuleScript", 5) then
                            require(v193.ModuleScript)(v185, v186);
                        end;
                    end);
                    task.spawn(function() --[[ Line: 1475 ]]
                        -- upvalues: l_v191_0 (ref), v185 (copy), v186 (copy)
                        local l_effect_0 = l_v191_0:FindFirstChild("effect");
                        if l_effect_0 and l_effect_0:IsA("Part") and l_effect_0:WaitForChild("ModuleScript", 5) then
                            require(l_effect_0.ModuleScript)(v185, v186);
                        end;
                    end);
                    local l_effect2_0 = l_v191_0:FindFirstChild("effect2");
                    if l_effect2_0 and l_effect2_0:IsA("Part") and l_effect2_0:WaitForChild("ModuleScript", 5) then
                        require(l_effect2_0.ModuleScript)(v185, v186);
                    end;
                end;
                local function _(v196) --[[ Line: 1486 ]] --[[ Name: checkPet ]]
                    -- upvalues: l_v191_0 (ref)
                    local v197 = v196:WaitForChild("event", 30);
                    if v197 then
                        v197.OnClientEvent:Connect(function(v198, v199, ...) --[[ Line: 1489 ]]
                            -- upvalues: l_v191_0 (ref)
                            if (v198.Position - l_v191_0.Position).Magnitude < 500 then
                                require(v199)(...);
                            end;
                        end);
                    end;
                end;
                v185.ChildAdded:Connect(function(v201) --[[ Line: 1496 ]]
                    -- upvalues: l_v191_0 (ref)
                    if v201:IsA("Model") and (v201.Name == "pet" or v201.Name == "pet2") then
                        local v202 = v201:WaitForChild("event", 30);
                        if v202 then
                            v202.OnClientEvent:Connect(function(v203, v204, ...) --[[ Line: 1489 ]]
                                -- upvalues: l_v191_0 (ref)
                                if (v203.Position - l_v191_0.Position).Magnitude < 500 then
                                    require(v204)(...);
                                end;
                            end);
                        end;
                    end;
                end);
                task.spawn(function() --[[ Line: 1501 ]]
                    -- upvalues: v185 (copy), l_v191_0 (ref)
                    local l_pet_0 = v185:FindFirstChild("pet");
                    if l_pet_0 then
                        local v206 = l_pet_0:WaitForChild("event", 30);
                        if v206 then
                            v206.OnClientEvent:Connect(function(v207, v208, ...) --[[ Line: 1489 ]]
                                -- upvalues: l_v191_0 (ref)
                                if (v207.Position - l_v191_0.Position).Magnitude < 500 then
                                    require(v208)(...);
                                end;
                            end);
                        end;
                    end;
                end);
                local l_pet2_0 = v185:FindFirstChild("pet2");
                if l_pet2_0 then
                    local v210 = l_pet2_0:WaitForChild("event", 30);
                    if v210 then
                        v210.OnClientEvent:Connect(function(v211, v212, ...) --[[ Line: 1489 ]]
                            -- upvalues: l_v191_0 (ref)
                            if (v211.Position - l_v191_0.Position).Magnitude < 500 then
                                require(v212)(...);
                            end;
                        end);
                    end;
                end;
            end;
        end;
    end;
end);
coroutine.wrap(function() --[[ Line: 1514 ]]
    wait();
    for _, v214 in next, workspace:GetChildren() do
        if game.Players:GetPlayerFromCharacter(v214) then
            local v215 = v214:WaitForChild("Humanoid", 30);
            if v214.Parent and v215 and v215.Health > 0 then
                coroutine.wrap(function() --[[ Line: 1520 ]]
                    -- upvalues: v214 (copy), v215 (copy)
                    local v216 = v214:WaitForChild("Head", 30);
                    if v216 then
                        local v217 = v216:WaitForChild("Title", 30);
                        if v217 then
                            v217.ChildAdded:Connect(function(v218) --[[ Line: 1525 ]]
                                -- upvalues: v214 (ref), v215 (ref)
                                if v218:IsA("TextLabel") and v218.Name == "title" and v218:WaitForChild("ModuleScript", 5) then
                                    require(v218.ModuleScript)(v214, v215);
                                end;
                            end);
                            task.spawn(function() --[[ Line: 1530 ]]
                                -- upvalues: v217 (copy), v214 (ref), v215 (ref)
                                local l_title_1 = v217:FindFirstChild("title");
                                if l_title_1 and l_title_1:IsA("TextLabel") and l_title_1:WaitForChild("ModuleScript", 5) then
                                    require(l_title_1.ModuleScript)(v214, v215);
                                end;
                            end);
                        end;
                    end;
                end)();
                local v220 = nil;
                v220 = if v215.RigType == Enum.HumanoidRigType.R15 then v214:WaitForChild("UpperTorso", 30) else v214:WaitForChild("Torso", 30);
                do
                    local l_v220_0 = v220;
                    if l_v220_0 then
                        l_v220_0.ChildAdded:Connect(function(v222) --[[ Line: 1546 ]]
                            -- upvalues: v214 (copy), v215 (copy)
                            if v222:IsA("Part") and v222:WaitForChild("ModuleScript", 5) then
                                require(v222.ModuleScript)(v214, v215);
                            end;
                        end);
                        task.spawn(function() --[[ Line: 1551 ]]
                            -- upvalues: l_v220_0 (ref), v214 (copy), v215 (copy)
                            local l_effect_1 = l_v220_0:FindFirstChild("effect");
                            if l_effect_1 and l_effect_1:IsA("Part") and l_effect_1:WaitForChild("ModuleScript", 5) then
                                require(l_effect_1.ModuleScript)(v214, v215);
                            end;
                        end);
                        local l_effect2_1 = l_v220_0:FindFirstChild("effect2");
                        if l_effect2_1 and l_effect2_1:IsA("Part") and l_effect2_1:WaitForChild("ModuleScript", 5) then
                            require(l_effect2_1.ModuleScript)(v214, v215);
                        end;
                    end;
                    local function _(v225) --[[ Line: 1562 ]] --[[ Name: checkPet ]]
                        -- upvalues: l_v220_0 (ref)
                        local v226 = v225:WaitForChild("event", 30);
                        if v226 then
                            v226.OnClientEvent:Connect(function(v227, v228, ...) --[[ Line: 1565 ]]
                                -- upvalues: l_v220_0 (ref)
                                if (v227.Position - l_v220_0.Position).Magnitude < 500 then
                                    require(v228)(...);
                                end;
                            end);
                        end;
                    end;
                    v214.ChildAdded:Connect(function(v230) --[[ Line: 1572 ]]
                        -- upvalues: l_v220_0 (ref)
                        if v230:IsA("Model") and (v230.Name == "pet" or v230.Name == "pet2") then
                            local v231 = v230:WaitForChild("event", 30);
                            if v231 then
                                v231.OnClientEvent:Connect(function(v232, v233, ...) --[[ Line: 1565 ]]
                                    -- upvalues: l_v220_0 (ref)
                                    if (v232.Position - l_v220_0.Position).Magnitude < 500 then
                                        require(v233)(...);
                                    end;
                                end);
                            end;
                        end;
                    end);
                    task.spawn(function() --[[ Line: 1577 ]]
                        -- upvalues: v214 (copy), l_v220_0 (ref)
                        local l_pet_1 = v214:FindFirstChild("pet");
                        if l_pet_1 then
                            local v235 = l_pet_1:WaitForChild("event", 30);
                            if v235 then
                                v235.OnClientEvent:Connect(function(v236, v237, ...) --[[ Line: 1565 ]]
                                    -- upvalues: l_v220_0 (ref)
                                    if (v236.Position - l_v220_0.Position).Magnitude < 500 then
                                        require(v237)(...);
                                    end;
                                end);
                            end;
                        end;
                    end);
                    local l_pet2_1 = v214:FindFirstChild("pet2");
                    if l_pet2_1 then
                        local v239 = l_pet2_1:WaitForChild("event", 30);
                        if v239 then
                            v239.OnClientEvent:Connect(function(v240, v241, ...) --[[ Line: 1565 ]]
                                -- upvalues: l_v220_0 (ref)
                                if (v240.Position - l_v220_0.Position).Magnitude < 500 then
                                    require(v241)(...);
                                end;
                            end);
                        end;
                    end;
                end;
            end;
        end;
    end;
end)();
eas = require(game.ReplicatedStorage.Easing);
hb = l_RunService_0.Heartbeat;
outSine = eas.outSine;
tweenAnim = function(v242, v243, v244) --[[ Line: 1596 ]] --[[ Name: tweenAnim ]]
    v244 = math.max(0.001, v244);
    local l_WeightCurrent_1 = v242.WeightCurrent;
    local v246 = v244 - l_WeightCurrent_1;
    local v247 = 0;
    local v248 = 0;
    while v248 < 1 do
        v248 = math.min(1, v248 + v247 / v243);
        v242:AdjustWeight(l_WeightCurrent_1 + v246 * outSine(v248, 0, 1, 1));
        v247 = hb:Wait();
    end;
end;
local l_CreateCharacter_0 = require(game.ReplicatedStorage:WaitForChild("CreateCharacter"));
local l_CreateStatueCharacter_0 = require(game.ReplicatedStorage:WaitForChild("CreateStatueCharacter"));
coroutine.wrap(function() --[[ Line: 1611 ]]
    -- upvalues: l_CreateStatueCharacter_0 (copy)
    wait();
    if workspace.WorkspaceVals.china.Value == false then
        for _, v252 in pairs(workspace.Lobby.statues:GetChildren()) do
            local v253 = l_CreateStatueCharacter_0((tonumber(v252.Name)));
            if v253 then
                local l_Humanoid_3 = v253:WaitForChild("Humanoid");
                local l_HumanoidRootPart_0 = v253:WaitForChild("HumanoidRootPart");
                l_HumanoidRootPart_0.Anchored = true;
                for _, v257 in pairs(v253:GetDescendants()) do
                    if v257:IsA("BasePart") then
                        v257.CollisionGroup = "p1";
                    end;
                end;
                v253.Parent = v252.Parent;
                if l_Humanoid_3.RigType == Enum.HumanoidRigType.R15 then
                    l_Humanoid_3:GetPropertyChangedSignal("HipHeight"):connect(function() --[[ Line: 1630 ]] --[[ Name: UpdatePosition ]]
                        -- upvalues: l_HumanoidRootPart_0 (copy), v252 (copy), l_Humanoid_3 (copy)
                        l_HumanoidRootPart_0.CFrame = v252.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_3.HipHeight), 0);
                    end);
                    l_HumanoidRootPart_0.CFrame = v252.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_3.HipHeight), 0);
                    local l_Animation_0 = Instance.new("Animation");
                    l_Animation_0.AnimationId = "rbxassetid://507766388";
                    l_Humanoid_3:LoadAnimation(l_Animation_0):Play();
                    local l_Animation_1 = Instance.new("Animation");
                    l_Animation_1.AnimationId = "rbxassetid://507766666";
                    l_Animation_1 = l_Humanoid_3:LoadAnimation(l_Animation_1);
                    l_Animation_1.Looped = false;
                    math.randomseed(tick());
                    do
                        local l_l_Animation_1_0 = l_Animation_1;
                        coroutine.wrap(function() --[[ Line: 1650 ]]
                            -- upvalues: l_l_Animation_1_0 (ref)
                            while wait(math.random(10, 20)) do
                                l_l_Animation_1_0:Play();
                            end;
                        end)();
                    end;
                else
                    l_HumanoidRootPart_0.CFrame = v252.CFrame + Vector3.new(0, 3.5, 0, 0);
                    local l_Animation_2 = Instance.new("Animation");
                    if v252.pose.Value == "Wave" then
                        l_Animation_2.AnimationId = "rbxassetid://3639488545";
                        local l_ClothPart_0 = v252.ClothPart;
                        l_ClothPart_0.Anchored = false;
                        local l_Joint_0 = l_ClothPart_0.Joint;
                        l_Joint_0.Parent = v253["Left Arm"];
                        l_Joint_0.Part0 = l_Joint_0.Parent;
                        l_ClothPart_0.Parent = v253;
                        l_Joint_0.Part1 = l_ClothPart_0;
                        local l_PetPart_0 = v252.PetPart;
                        l_PetPart_0.Anchored = false;
                        local l_Joint_1 = l_PetPart_0.Joint;
                        l_Joint_1.Parent = v253["Right Arm"];
                        l_Joint_1.Part0 = l_Joint_1.Parent;
                        l_PetPart_0.Parent = v253;
                        l_Joint_1.Part1 = l_PetPart_0;
                        local l_PetSnapA_0 = v252.PetSnapA;
                        l_PetSnapA_0.Parent = l_HumanoidRootPart_0;
                        local l_PetPartGhost_0 = v252.PetPartGhost;
                        l_PetPartGhost_0.Parent = v253;
                        l_PetPartGhost_0.CFrame = l_PetSnapA_0.WorldCFrame;
                        local v268 = l_Humanoid_3:LoadAnimation(l_Animation_2);
                        v268:Play();
                        local l_Animation_3 = Instance.new("Animation");
                        l_Animation_3.AnimationId = "rbxassetid://3657591236";
                        l_Animation_3 = l_Humanoid_3:LoadAnimation(l_Animation_3);
                        l_Animation_3.Looped = false;
                        local l_Animation_4 = Instance.new("Animation");
                        l_Animation_4.AnimationId = "rbxassetid://3657751891";
                        l_Animation_4 = l_Humanoid_3:LoadAnimation(l_Animation_4);
                        l_Animation_4.Looped = false;
                        math.randomseed(tick());
                        local v271 = 0;
                        l_Animation_3.KeyframeReached:Connect(function(v272) --[[ Line: 1691 ]]
                            -- upvalues: l_PetPartGhost_0 (copy), l_PetPart_0 (copy)
                            if v272 == "unsnap" then
                                l_PetPartGhost_0.Transparency = 0;
                                l_PetPart_0.Transparency = 1;
                                return;
                            else
                                if v272 == "snap" then
                                    l_PetPartGhost_0.Transparency = 1;
                                    l_PetPart_0.Transparency = 0;
                                end;
                                return;
                            end;
                        end);
                        local v273 = nil;
                        do
                            local l_l_Animation_3_0, l_l_Animation_4_0, l_v271_0, l_v273_0 = l_Animation_3, l_Animation_4, v271, v273;
                            v268.DidLoop:Connect(function() --[[ Line: 1701 ]]
                                -- upvalues: l_v271_0 (ref), l_v273_0 (ref), l_l_Animation_3_0 (ref), v268 (copy), l_l_Animation_4_0 (ref)
                                local v278 = tick();
                                if math.random(1, 4) == 1 and v278 - l_v271_0 > 10 then
                                    l_v271_0 = v278;
                                    if l_v273_0 then
                                        l_l_Animation_3_0:Play(0);
                                        v268:Stop(0.3);
                                        l_l_Animation_3_0.Stopped:Wait();
                                        v268:Play(0);
                                    else
                                        l_l_Animation_4_0:Play(0);
                                        v268:Stop(0.3);
                                        l_l_Animation_4_0.Stopped:Wait();
                                        v268:Play(0);
                                    end;
                                    l_v273_0 = not l_v273_0;
                                end;
                            end);
                        end;
                    elseif v252.pose.Value == "Cheer" then
                        l_Animation_2.AnimationId = "rbxassetid://3645969296";
                        local l_GearPart_0 = v252.GearPart;
                        l_GearPart_0.Anchored = false;
                        local l_Joint_2 = l_GearPart_0.Joint;
                        l_Joint_2.Parent = v253["Right Arm"];
                        l_Joint_2.Part0 = l_Joint_2.Parent;
                        l_GearPart_0.Parent = v253;
                        l_Joint_2.Part1 = l_GearPart_0;
                        local l_PEA_0 = v252.PEA;
                        l_PEA_0.Parent = l_HumanoidRootPart_0;
                        local l_PoofFX_0 = v252.PoofFX;
                        l_PoofFX_0.Parent = l_HumanoidRootPart_0;
                        local l_Animation_5 = Instance.new("Animation");
                        l_Animation_5.AnimationId = "rbxassetid://3652646999";
                        l_Animation_5 = l_Humanoid_3:LoadAnimation(l_Animation_5);
                        l_Animation_5.Looped = false;
                        local l_Animation_6 = Instance.new("Animation");
                        l_Animation_6.AnimationId = "rbxassetid://3664172568";
                        l_Animation_6 = l_Humanoid_3:LoadAnimation(l_Animation_6);
                        l_Animation_6.Looped = false;
                        local v285 = l_Humanoid_3:LoadAnimation(l_Animation_2);
                        v285:Play();
                        math.randomseed(tick());
                        local v286 = {};
                        local v287 = {};
                        local v288 = 0;
                        do
                            local l_l_Animation_5_0, l_l_Animation_6_0, l_v286_0, l_v287_0, l_v288_0 = l_Animation_5, l_Animation_6, v286, v287, v288;
                            l_l_Animation_6_0.KeyframeReached:Connect(function(v294) --[[ Line: 1746 ]]
                                -- upvalues: l_GearPart_0 (copy), l_PEA_0 (copy), l_PoofFX_0 (copy), v253 (copy), l_v286_0 (ref), l_v287_0 (ref)
                                if v294 == "freeze" then
                                    l_GearPart_0.Transparency = 1;
                                    l_PEA_0.pe.Enabled = true;
                                    l_PoofFX_0.Enabled = true;
                                    delay(0.03333333333333333, function() --[[ Line: 1751 ]]
                                        -- upvalues: l_PoofFX_0 (ref), l_PEA_0 (ref)
                                        l_PoofFX_0.Enabled = false;
                                        wait(0.03333333333333333);
                                        l_PEA_0.pe.Enabled = false;
                                    end);
                                    local v295 = {
                                        v253.Torso, 
                                        v253["Left Leg"], 
                                        v253["Right Leg"], 
                                        v253.Head
                                    };
                                    l_v286_0 = {};
                                    l_v287_0 = {};
                                    for v296 = 1, #v295 do
                                        local l_Part_0 = Instance.new("Part");
                                        l_Part_0.CanCollide = false;
                                        l_Part_0.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0.3, 0.5);
                                        local l_X_0 = v295[v296].Size.X;
                                        if l_X_0 < v295[v296].Size.Y then
                                            l_X_0 = v295[v296].Size.Y;
                                        end;
                                        if l_X_0 < v295[v296].Size.Z and v295[v296].Name ~= "Head" then
                                            l_X_0 = v295[v296].Size.Z;
                                        end;
                                        l_X_0 = l_X_0 * 1.4142135623730951;
                                        if v295[v296].Name == "Torso" then
                                            l_X_0 = l_X_0 * 1.4142135623730951;
                                        end;
                                        l_Part_0.Size = Vector3.new(l_X_0, l_X_0, l_X_0);
                                        l_Part_0.Shape = 0;
                                        l_Part_0.BrickColor = BrickColor.new("Institutional white");
                                        l_Part_0.Material = "Concrete";
                                        l_Part_0.TopSurface = "Smooth";
                                        l_Part_0.BottomSurface = "Smooth";
                                        local l_Weld_1 = Instance.new("Weld");
                                        l_Weld_1.Part0 = v295[v296];
                                        l_Weld_1.Part1 = l_Part_0;
                                        l_Weld_1.Parent = v253;
                                        l_Part_0.Parent = v253;
                                        table.insert(l_v286_0, l_Weld_1);
                                        table.insert(l_v287_0, l_Part_0);
                                    end;
                                    return;
                                elseif v294 == "unfreeze" then
                                    for v300 = 1, #l_v286_0 do
                                        l_v286_0[v300]:Destroy();
                                    end;
                                    for v301 = 1, #l_v287_0 do
                                        l_v287_0[v301]:Destroy();
                                    end;
                                    return;
                                else
                                    if v294 == "appear" then
                                        l_GearPart_0.Transparency = 0;
                                    end;
                                    return;
                                end;
                            end);
                            local v302 = nil;
                            v285.DidLoop:Connect(function() --[[ Line: 1801 ]]
                                -- upvalues: l_v288_0 (ref), v302 (ref), l_l_Animation_5_0 (ref), v285 (copy), l_l_Animation_6_0 (ref)
                                local v303 = tick();
                                if math.random(1, 4) == 1 and v303 - l_v288_0 > 10 then
                                    l_v288_0 = v303;
                                    if v302 then
                                        l_l_Animation_5_0:Play(0);
                                        v285:Stop(0.3);
                                        l_l_Animation_5_0.Stopped:Wait();
                                        v285:Play(0);
                                    else
                                        l_l_Animation_6_0:Play(0);
                                        v285:Stop(0.3);
                                        l_l_Animation_6_0.Stopped:Wait();
                                        v285:Play(0);
                                    end;
                                    v302 = not v302;
                                end;
                            end);
                        end;
                    elseif v252.pose.Value == "Point" then
                        local l_SignPart_0 = v252.SignPart;
                        local l_Frame_0 = l_SignPart_0.SurfaceGui.Frame;
                        local l_Label_0 = l_Frame_0.Label;
                        l_SignPart_0.Anchored = false;
                        local l_SignJoint_0 = l_SignPart_0.SignJoint;
                        l_SignJoint_0.Parent = l_HumanoidRootPart_0;
                        l_SignJoint_0.Part0 = l_SignJoint_0.Parent;
                        l_SignPart_0.Parent = v253;
                        l_SignJoint_0.Part1 = l_SignPart_0;
                        local l_FXA_0 = v252.FXA;
                        l_FXA_0.Parent = v253["Right Arm"];
                        l_Animation_2.AnimationId = "rbxassetid://3652440354";
                        local v309 = l_Humanoid_3:LoadAnimation(l_Animation_2);
                        v309:Play();
                        local l_Animation_7 = Instance.new("Animation");
                        l_Animation_7.AnimationId = "rbxassetid://3646386631";
                        l_Animation_7 = l_Humanoid_3:LoadAnimation(l_Animation_7);
                        l_Animation_7.Looped = false;
                        local l_Animation_8 = Instance.new("Animation");
                        l_Animation_8.AnimationId = "rbxassetid://3664476606";
                        l_Animation_8 = l_Humanoid_3:LoadAnimation(l_Animation_8);
                        l_Animation_8.Looped = false;
                        local l_TweenService_1 = game:GetService("TweenService");
                        local v313 = TweenInfo.new(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
                        local l_catalog_0 = workspace.WorkspaceVals.catalog;
                        local _ = nil;
                        local v316 = nil;
                        do
                            local l_l_Animation_7_0, l_l_Animation_8_0, l_v316_0 = l_Animation_7, l_Animation_8, v316;
                            l_l_Animation_8_0.KeyframeReached:Connect(function(v320) --[[ Line: 1846 ]]
                                -- upvalues: l_v316_0 (ref), l_FXA_0 (copy), v252 (copy), v309 (copy)
                                if v320 == "begin" then
                                    l_v316_0.Parent = l_FXA_0;
                                    l_v316_0.Enabled = true;
                                    return;
                                else
                                    if v320 == "end" then
                                        l_v316_0.Enabled = false;
                                        wait(3);
                                        l_v316_0:Destroy();
                                        v252.DestroyEffect:FireServer();
                                        coroutine.wrap(tweenAnim)(v309, 0.001, 1);
                                    end;
                                    return;
                                end;
                            end);
                            local v321 = nil;
                            l_l_Animation_7_0.KeyframeReached:Connect(function(v322) --[[ Line: 1859 ]]
                                -- upvalues: l_catalog_0 (copy), v321 (ref), l_Label_0 (copy), l_TweenService_1 (copy), l_Frame_0 (copy), v313 (copy), l_l_Animation_7_0 (ref), v309 (copy)
                                if v322 == "Open" then
                                    local v323 = {};
                                    for _, v325 in next, l_catalog_0:GetChildren() do
                                        if v325 ~= v321 and v325.cat.Value == "title" and v325.typ.Value == "points" and v325.onsale.Value and v325.pricehidden.Value == false then
                                            table.insert(v323, v325);
                                        end;
                                    end;
                                    v321 = v323[math.random(1, #v323)];
                                    l_Label_0.Text = v321.Name;
                                    l_Label_0.TextColor3 = v321.textc.Value;
                                    l_Label_0.TextStrokeColor3 = v321.textsc.Value;
                                    l_TweenService_1:Create(l_Frame_0, v313, {
                                        Size = UDim2.new(1, 0, 1, 0)
                                    }):Play();
                                    return;
                                elseif v322 == "Close" then
                                    l_TweenService_1:Create(l_Frame_0, v313, {
                                        Size = UDim2.new(0, 0, 1, 0)
                                    }):Play();
                                    return;
                                else
                                    if v322 == "End" then
                                        l_l_Animation_7_0:Stop(0.6);
                                        coroutine.wrap(tweenAnim)(v309, 0.4, 1);
                                    end;
                                    return;
                                end;
                            end);
                            math.randomseed(tick());
                            local v326 = nil;
                            coroutine.wrap(function() --[[ Line: 1881 ]]
                                -- upvalues: v326 (ref), l_l_Animation_7_0 (ref), v309 (copy), l_v316_0 (ref), v252 (copy), l_l_Animation_8_0 (ref)
                                while wait(math.random(12, 16)) do
                                    if v326 then
                                        l_l_Animation_7_0:Play(0.4);
                                        coroutine.wrap(tweenAnim)(v309, 1, 0.001);
                                    else
                                        l_v316_0 = v252.GetEffect:InvokeServer();
                                        l_l_Animation_8_0:Play();
                                        coroutine.wrap(tweenAnim)(v309, 1, 0.001);
                                    end;
                                    v326 = not v326;
                                end;
                            end)();
                        end;
                    end;
                end;
            end;
        end;
        return;
    else
        for _, v328 in pairs(workspace.Lobby.statues:GetChildren()) do
            local v329 = game.ReplicatedStorage[v328.username.Value .. "cn"]:clone();
            local l_Humanoid_4 = v329:WaitForChild("Humanoid");
            local l_HumanoidRootPart_1 = v329:WaitForChild("HumanoidRootPart");
            l_HumanoidRootPart_1.Anchored = true;
            for _, v333 in pairs(v329:GetDescendants()) do
                if v333:IsA("BasePart") then
                    v333.CollisionGroup = "p1";
                end;
            end;
            v329.Parent = v328.Parent;
            if l_Humanoid_4.RigType == Enum.HumanoidRigType.R15 then
                l_Humanoid_4:GetPropertyChangedSignal("HipHeight"):connect(function() --[[ Line: 1911 ]] --[[ Name: UpdatePosition ]]
                    -- upvalues: l_HumanoidRootPart_1 (copy), v328 (copy), l_Humanoid_4 (copy)
                    l_HumanoidRootPart_1.CFrame = v328.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_4.HipHeight), 0);
                end);
                l_HumanoidRootPart_1.CFrame = v328.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_4.HipHeight), 0);
                local l_Animation_9 = Instance.new("Animation");
                l_Animation_9.AnimationId = "rbxassetid://507766388";
                l_Humanoid_4:LoadAnimation(l_Animation_9):Play();
                local l_Animation_10 = Instance.new("Animation");
                l_Animation_10.AnimationId = "rbxassetid://507766666";
                l_Animation_10 = l_Humanoid_4:LoadAnimation(l_Animation_10);
                l_Animation_10.Looped = false;
                math.randomseed(tick());
                do
                    local l_l_Animation_10_0 = l_Animation_10;
                    coroutine.wrap(function() --[[ Line: 1931 ]]
                        -- upvalues: l_l_Animation_10_0 (ref)
                        while wait(math.random(10, 20)) do
                            l_l_Animation_10_0:Play();
                        end;
                    end)();
                end;
            else
                l_HumanoidRootPart_1.CFrame = v328.CFrame + Vector3.new(0, 3.5, 0, 0);
                local l_Animation_11 = Instance.new("Animation");
                if v328.pose.Value == "Wave" then
                    l_Animation_11.AnimationId = "rbxassetid://3639488545";
                    local l_ClothPart_1 = v328.ClothPart;
                    l_ClothPart_1.Anchored = false;
                    local l_Joint_3 = l_ClothPart_1.Joint;
                    l_Joint_3.Parent = v329["Left Arm"];
                    l_Joint_3.Part0 = l_Joint_3.Parent;
                    l_ClothPart_1.Parent = v329;
                    l_Joint_3.Part1 = l_ClothPart_1;
                    local l_PetPart_1 = v328.PetPart;
                    l_PetPart_1.Anchored = false;
                    local l_Joint_4 = l_PetPart_1.Joint;
                    l_Joint_4.Parent = v329["Right Arm"];
                    l_Joint_4.Part0 = l_Joint_4.Parent;
                    l_PetPart_1.Parent = v329;
                    l_Joint_4.Part1 = l_PetPart_1;
                    local l_PetSnapA_1 = v328.PetSnapA;
                    l_PetSnapA_1.Parent = l_HumanoidRootPart_1;
                    local l_PetPartGhost_1 = v328.PetPartGhost;
                    l_PetPartGhost_1.Parent = v329;
                    l_PetPartGhost_1.CFrame = l_PetSnapA_1.WorldCFrame;
                    local v344 = l_Humanoid_4:LoadAnimation(l_Animation_11);
                    v344:Play();
                    local l_Animation_12 = Instance.new("Animation");
                    l_Animation_12.AnimationId = "rbxassetid://3657591236";
                    l_Animation_12 = l_Humanoid_4:LoadAnimation(l_Animation_12);
                    l_Animation_12.Looped = false;
                    local l_Animation_13 = Instance.new("Animation");
                    l_Animation_13.AnimationId = "rbxassetid://3657751891";
                    l_Animation_13 = l_Humanoid_4:LoadAnimation(l_Animation_13);
                    l_Animation_13.Looped = false;
                    math.randomseed(tick());
                    local v347 = 0;
                    l_Animation_12.KeyframeReached:Connect(function(v348) --[[ Line: 1972 ]]
                        -- upvalues: l_PetPartGhost_1 (copy), l_PetPart_1 (copy)
                        if v348 == "unsnap" then
                            l_PetPartGhost_1.Transparency = 0;
                            l_PetPart_1.Transparency = 1;
                            return;
                        else
                            if v348 == "snap" then
                                l_PetPartGhost_1.Transparency = 1;
                                l_PetPart_1.Transparency = 0;
                            end;
                            return;
                        end;
                    end);
                    local v349 = nil;
                    do
                        local l_l_Animation_12_0, l_l_Animation_13_0, l_v347_0, l_v349_0 = l_Animation_12, l_Animation_13, v347, v349;
                        v344.DidLoop:Connect(function() --[[ Line: 1982 ]]
                            -- upvalues: l_v347_0 (ref), l_v349_0 (ref), l_l_Animation_12_0 (ref), v344 (copy), l_l_Animation_13_0 (ref)
                            local v354 = tick();
                            if math.random(1, 4) == 1 and v354 - l_v347_0 > 10 then
                                l_v347_0 = v354;
                                if l_v349_0 then
                                    l_l_Animation_12_0:Play(0);
                                    v344:Stop(0.3);
                                    l_l_Animation_12_0.Stopped:Wait();
                                    v344:Play(0);
                                else
                                    l_l_Animation_13_0:Play(0);
                                    v344:Stop(0.3);
                                    l_l_Animation_13_0.Stopped:Wait();
                                    v344:Play(0);
                                end;
                                l_v349_0 = not l_v349_0;
                            end;
                        end);
                    end;
                elseif v328.pose.Value == "Cheer" then
                    l_Animation_11.AnimationId = "rbxassetid://3645969296";
                    local l_GearPart_1 = v328.GearPart;
                    l_GearPart_1.Anchored = false;
                    local l_Joint_5 = l_GearPart_1.Joint;
                    l_Joint_5.Parent = v329["Right Arm"];
                    l_Joint_5.Part0 = l_Joint_5.Parent;
                    l_GearPart_1.Parent = v329;
                    l_Joint_5.Part1 = l_GearPart_1;
                    local l_PEA_1 = v328.PEA;
                    l_PEA_1.Parent = l_HumanoidRootPart_1;
                    local l_PoofFX_1 = v328.PoofFX;
                    l_PoofFX_1.Parent = l_HumanoidRootPart_1;
                    local l_Animation_14 = Instance.new("Animation");
                    l_Animation_14.AnimationId = "rbxassetid://3652646999";
                    l_Animation_14 = l_Humanoid_4:LoadAnimation(l_Animation_14);
                    l_Animation_14.Looped = false;
                    local l_Animation_15 = Instance.new("Animation");
                    l_Animation_15.AnimationId = "rbxassetid://3664172568";
                    l_Animation_15 = l_Humanoid_4:LoadAnimation(l_Animation_15);
                    l_Animation_15.Looped = false;
                    local v361 = l_Humanoid_4:LoadAnimation(l_Animation_11);
                    v361:Play();
                    math.randomseed(tick());
                    local v362 = {};
                    local v363 = {};
                    local v364 = 0;
                    do
                        local l_l_Animation_14_0, l_l_Animation_15_0, l_v362_0, l_v363_0, l_v364_0 = l_Animation_14, l_Animation_15, v362, v363, v364;
                        l_l_Animation_15_0.KeyframeReached:Connect(function(v370) --[[ Line: 2027 ]]
                            -- upvalues: l_GearPart_1 (copy), l_PEA_1 (copy), l_PoofFX_1 (copy), v329 (copy), l_v362_0 (ref), l_v363_0 (ref)
                            if v370 == "freeze" then
                                l_GearPart_1.Transparency = 1;
                                l_PEA_1.pe.Enabled = true;
                                l_PoofFX_1.Enabled = true;
                                delay(0.03333333333333333, function() --[[ Line: 2032 ]]
                                    -- upvalues: l_PoofFX_1 (ref), l_PEA_1 (ref)
                                    l_PoofFX_1.Enabled = false;
                                    wait(0.03333333333333333);
                                    l_PEA_1.pe.Enabled = false;
                                end);
                                local v371 = {
                                    v329.Torso, 
                                    v329["Left Leg"], 
                                    v329["Right Leg"], 
                                    v329.Head
                                };
                                l_v362_0 = {};
                                l_v363_0 = {};
                                for v372 = 1, #v371 do
                                    local l_Part_1 = Instance.new("Part");
                                    l_Part_1.CanCollide = false;
                                    l_Part_1.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0.3, 0.5);
                                    local l_X_1 = v371[v372].Size.X;
                                    if l_X_1 < v371[v372].Size.Y then
                                        l_X_1 = v371[v372].Size.Y;
                                    end;
                                    if l_X_1 < v371[v372].Size.Z and v371[v372].Name ~= "Head" then
                                        l_X_1 = v371[v372].Size.Z;
                                    end;
                                    l_X_1 = l_X_1 * 1.4142135623730951;
                                    if v371[v372].Name == "Torso" then
                                        l_X_1 = l_X_1 * 1.4142135623730951;
                                    end;
                                    l_Part_1.Size = Vector3.new(l_X_1, l_X_1, l_X_1);
                                    l_Part_1.Shape = 0;
                                    l_Part_1.BrickColor = BrickColor.new("Institutional white");
                                    l_Part_1.Material = "Concrete";
                                    l_Part_1.TopSurface = "Smooth";
                                    l_Part_1.BottomSurface = "Smooth";
                                    local l_Weld_2 = Instance.new("Weld");
                                    l_Weld_2.Part0 = v371[v372];
                                    l_Weld_2.Part1 = l_Part_1;
                                    l_Weld_2.Parent = v329;
                                    l_Part_1.Parent = v329;
                                    table.insert(l_v362_0, l_Weld_2);
                                    table.insert(l_v363_0, l_Part_1);
                                end;
                                return;
                            elseif v370 == "unfreeze" then
                                for v376 = 1, #l_v362_0 do
                                    l_v362_0[v376]:Destroy();
                                end;
                                for v377 = 1, #l_v363_0 do
                                    l_v363_0[v377]:Destroy();
                                end;
                                return;
                            else
                                if v370 == "appear" then
                                    l_GearPart_1.Transparency = 0;
                                end;
                                return;
                            end;
                        end);
                        local v378 = nil;
                        v361.DidLoop:Connect(function() --[[ Line: 2082 ]]
                            -- upvalues: l_v364_0 (ref), v378 (ref), l_l_Animation_14_0 (ref), v361 (copy), l_l_Animation_15_0 (ref)
                            local v379 = tick();
                            if math.random(1, 4) == 1 and v379 - l_v364_0 > 10 then
                                l_v364_0 = v379;
                                if v378 then
                                    l_l_Animation_14_0:Play(0);
                                    v361:Stop(0.3);
                                    l_l_Animation_14_0.Stopped:Wait();
                                    v361:Play(0);
                                else
                                    l_l_Animation_15_0:Play(0);
                                    v361:Stop(0.3);
                                    l_l_Animation_15_0.Stopped:Wait();
                                    v361:Play(0);
                                end;
                                v378 = not v378;
                            end;
                        end);
                    end;
                elseif v328.pose.Value == "Point" then
                    local l_SignPart_1 = v328.SignPart;
                    local l_Frame_1 = l_SignPart_1.SurfaceGui.Frame;
                    local l_Label_1 = l_Frame_1.Label;
                    l_SignPart_1.Anchored = false;
                    local l_SignJoint_1 = l_SignPart_1.SignJoint;
                    l_SignJoint_1.Parent = l_HumanoidRootPart_1;
                    l_SignJoint_1.Part0 = l_SignJoint_1.Parent;
                    l_SignPart_1.Parent = v329;
                    l_SignJoint_1.Part1 = l_SignPart_1;
                    local l_FXA_1 = v328.FXA;
                    l_FXA_1.Parent = v329["Right Arm"];
                    l_Animation_11.AnimationId = "rbxassetid://3652440354";
                    l_Humanoid_4:LoadAnimation(l_Animation_11):Play();
                    local l_Animation_16 = Instance.new("Animation");
                    l_Animation_16.AnimationId = "rbxassetid://3646386631";
                    l_Animation_16 = l_Humanoid_4:LoadAnimation(l_Animation_16);
                    l_Animation_16.Looped = false;
                    local l_Animation_17 = Instance.new("Animation");
                    l_Animation_17.AnimationId = "rbxassetid://3664476606";
                    l_Animation_17 = l_Humanoid_4:LoadAnimation(l_Animation_17);
                    l_Animation_17.Looped = false;
                    local l_TweenService_2 = game:GetService("TweenService");
                    local v388 = TweenInfo.new(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
                    local l_catalog_1 = workspace.WorkspaceVals.catalog;
                    local _ = nil;
                    local v391 = nil;
                    do
                        local l_l_Animation_16_0, l_l_Animation_17_0, l_v391_0 = l_Animation_16, l_Animation_17, v391;
                        l_l_Animation_17_0.KeyframeReached:Connect(function(v395) --[[ Line: 2126 ]]
                            -- upvalues: l_v391_0 (ref), l_FXA_1 (copy), v328 (copy)
                            if v395 == "begin" then
                                l_v391_0.Parent = l_FXA_1;
                                l_v391_0.Enabled = true;
                                return;
                            else
                                if v395 == "end" then
                                    l_v391_0.Enabled = false;
                                    wait(3);
                                    l_v391_0:Destroy();
                                    v328.DestroyEffect:FireServer();
                                end;
                                return;
                            end;
                        end);
                        local v396 = nil;
                        l_l_Animation_16_0.KeyframeReached:Connect(function(v397) --[[ Line: 2138 ]]
                            -- upvalues: l_catalog_1 (copy), v396 (ref), l_Label_1 (copy), l_TweenService_2 (copy), l_Frame_1 (copy), v388 (copy), l_l_Animation_16_0 (ref)
                            if v397 == "Open" then
                                local v398 = {};
                                for _, v400 in next, l_catalog_1:GetChildren() do
                                    if v400 ~= v396 and v400.cat.Value == "title" and v400.typ.Value == "points" and v400.onsale.Value and v400.pricehidden.Value == false then
                                        table.insert(v398, v400);
                                    end;
                                end;
                                v396 = v398[math.random(1, #v398)];
                                l_Label_1.Text = v396.Name;
                                l_Label_1.TextColor3 = v396.textc.Value;
                                l_Label_1.TextStrokeColor3 = v396.textsc.Value;
                                l_TweenService_2:Create(l_Frame_1, v388, {
                                    Size = UDim2.new(1, 0, 1, 0)
                                }):Play();
                                return;
                            elseif v397 == "Close" then
                                l_TweenService_2:Create(l_Frame_1, v388, {
                                    Size = UDim2.new(0, 0, 1, 0)
                                }):Play();
                                return;
                            else
                                if v397 == "End" then
                                    l_l_Animation_16_0:Stop(0.5);
                                end;
                                return;
                            end;
                        end);
                        math.randomseed(tick());
                        local v401 = nil;
                        coroutine.wrap(function() --[[ Line: 2159 ]]
                            -- upvalues: v401 (ref), l_l_Animation_16_0 (ref), l_v391_0 (ref), v328 (copy), l_l_Animation_17_0 (ref)
                            while wait(math.random(12, 16)) do
                                if v401 then
                                    l_l_Animation_16_0:Play(0.4);
                                else
                                    l_v391_0 = v328.GetEffect:InvokeServer();
                                    l_l_Animation_17_0:Play();
                                end;
                                v401 = not v401;
                            end;
                        end)();
                    end;
                end;
            end;
        end;
        return;
    end;
end)();
local l_songname_0 = workspace:WaitForChild("WorkspaceVals"):WaitForChild("songname");
local _ = l_songname_0:WaitForChild("songlocation");
local l_songvol_0 = l_songname_0:WaitForChild("songvol");
local l_cSong_0 = workspace:WaitForChild("cSong");
local l_introvol_0 = l_LocalPlayer_0:WaitForChild("introvol");
local l_isntpc_0 = l_LocalPlayer_0:WaitForChild("isntpc");
local l_isslid_0 = l_LocalPlayer_0:WaitForChild("isslid");
local v409 = 16;
local v410 = 50;
local l_nows_0 = l_LocalPlayer_0:WaitForChild("nows");
workspace:WaitForChild("REs"):WaitForChild("extraStuff").OnClientEvent:connect(function(v412, v413) --[[ Line: 2188 ]]
    -- upvalues: v410 (ref), l_LocalPlayer_0 (copy), v409 (ref), l_nows_0 (copy)
    if v413 then
        if v413 == "jp" then
            v410 = v412;
            if l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
                l_LocalPlayer_0.Character.Humanoid.JumpPower = v410;
                return;
            end;
        elseif v413 == "pspoff" then
            l_LocalPlayer_0.PlayerGui.FrontGui.psp.Visible = false;
            return;
        end;
    else
        v409 = v412;
        if l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
            l_LocalPlayer_0.Character.Humanoid.WalkSpeed = l_nows_0.Value == false and v409 or 0;
        end;
    end;
end);
coroutine.wrap(function() --[[ Line: 2206 ]]
    -- upvalues: l_inround_0 (copy), l_LocalPlayer_0 (copy), l_nows_0 (copy), v409 (ref), v410 (ref)
    while wait(0.5) do
        if (l_inround_0.Value == false or not workspace:FindFirstChild("Gear Battle") and not workspace:FindFirstChild("Spiral Ascent")) and l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
            l_LocalPlayer_0.Character.Humanoid.WalkSpeed = l_nows_0.Value == false and v409 or 0;
            l_LocalPlayer_0.Character.Humanoid.JumpPower = v410;
        end;
    end;
end)();
local l_isinvis_0 = l_LocalPlayer_0:WaitForChild("isinvis");
local l_iswoodland_0 = l_LocalPlayer_0:WaitForChild("iswoodland");
local function v417() --[[ Line: 2216 ]] --[[ Name: UpdateMeMarker ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_CurrentCamera_0 (copy), l_inround_0 (copy), l_isinvis_0 (copy), l_TweenService_0 (copy)
    wait();
    if l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") and l_LocalPlayer_0.Character:FindFirstChild("Head") then
        if not l_LocalPlayer_0.Character.Head:FindFirstChild("memarker") then
            game.ReplicatedStorage.memarker:clone().Parent = l_LocalPlayer_0.Character.Head;
        end;
        if l_CurrentCamera_0.CameraType == Enum.CameraType.Scriptable and l_inround_0.Value and (l_isinvis_0.Value or workspace.WorkspaceVals.mname.Value == "Bomberblox") and l_LocalPlayer_0.Character.Humanoid.Health > 0 then
            l_TweenService_0:Create(l_LocalPlayer_0.Character.Head.memarker.ImageLabel, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                ImageTransparency = 0
            }):Play();
            if not l_LocalPlayer_0.Character:FindFirstChild("Highlight") then
                game.ReplicatedStorage.Highlight:Clone().Parent = l_LocalPlayer_0.Character;
                return;
            end;
        else
            l_TweenService_0:Create(l_LocalPlayer_0.Character.Head.memarker.ImageLabel, TweenInfo.new(0, Enum.EasingStyle.Linear), {
                ImageTransparency = 1
            }):Play();
            local l_Highlight_0 = l_LocalPlayer_0.Character:FindFirstChild("Highlight");
            if l_Highlight_0 then
                l_Highlight_0:Destroy();
            end;
        end;
    end;
end;
l_CurrentCamera_0:GetPropertyChangedSignal("CameraType"):connect(v417);
if l_UserInputService_0.KeyboardEnabled == false or l_UserInputService_0.AccelerometerEnabled then
    l_isntpc_0.Value = true;
    if not v13 then

    end;
end;
workspace:GetPropertyChangedSignal("Gravity"):connect(function() --[[ Line: 2247 ]]
    if not workspace:FindFirstChild("Black Hole Scramble") then
        workspace.Gravity = 196.1;
    end;
end);
local v418 = false;
local v419 = {
    "Monster Melee", 
    "Eagle Observation", 
    "Gear Battle", 
    "High-Rolling", 
    "Romper Stomper", 
    "Crag Clamber", 
    "Collection Contention", 
    "Accurate Archery", 
    "Blast Mining", 
    "Drawing the Line", 
    "Fishing Frenzy", 
    "Mower Mania", 
    "Freeze Affray", 
    "Laser Tag", 
    "Pivot Paintings", 
    "Colour Run"
};
restoreJumpPower = function(v420) --[[ Line: 2272 ]] --[[ Name: restoreJumpPower ]]
    -- upvalues: l_inround_0 (copy), v410 (ref)
    local v421 = workspace:FindFirstChild("Orb Collection") or workspace:FindFirstChild("Bullet Bound") or workspace:FindFirstChild("Trampoline Acrobat");
    if v421 and l_inround_0.Value then
        local v422 = v421.Name == "Orb Collection" and 70 or v421.Name == "Bullet Bound" and 60 or v421.Name == "Trampoline Acrobat" and 180;
        v410 = v422;
        v420.JumpPower = v422;
        return;
    else
        v410 = 50;
        v420.JumpPower = 50;
        return;
    end;
end;
if l_LocalPlayer_0.Character then
    coroutine.wrap(function() --[[ Line: 2285 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_inround_0 (copy), v419 (copy), l_isslid_0 (copy), v410 (ref), v418 (ref), l_nows_0 (copy), v409 (ref)
        local l_Character_1 = l_LocalPlayer_0.Character;
        local function v429() --[[ Line: 2287 ]] --[[ Name: UpdateAnchors ]]
            -- upvalues: l_inround_0 (ref), v419 (ref), l_Character_1 (copy)
            local v424 = true;
            if l_inround_0.Value then
                for _, v426 in pairs(v419) do
                    if workspace:FindFirstChild(v426) then
                        v424 = false;
                        break;
                    end;
                end;
            end;
            if v424 then
                for _, v428 in pairs(l_Character_1:GetChildren()) do
                    if v428:IsA("BasePart") then
                        v428.Anchored = false;
                    end;
                end;
            end;
        end;
        local l_Humanoid_5 = l_Character_1:WaitForChild("Humanoid");
        local v431 = true;
        l_Humanoid_5.Seated:connect(function() --[[ Line: 2307 ]]
            -- upvalues: l_Humanoid_5 (copy), l_isslid_0 (ref), v431 (ref), v410 (ref)
            if l_Humanoid_5.Sit and l_isslid_0.Value == false and v431 then
                v431 = false;
                local v432 = game.ReplicatedStorage.lnojump:clone();
                v432.Parent = l_Humanoid_5.Parent;
                v410 = 0;
                l_Humanoid_5.JumpPower = 0;
                wait(2);
                restoreJumpPower(l_Humanoid_5);
                v432:Destroy();
                v431 = true;
            end;
        end);
        l_Humanoid_5.StateChanged:connect(function(v433, v434) --[[ Line: 2320 ]]
            -- upvalues: l_Humanoid_5 (copy), v418 (ref), l_inround_0 (ref), l_isslid_0 (ref), v431 (ref), v410 (ref)
            if v433 == Enum.HumanoidStateType.Freefall and v434 == Enum.HumanoidStateType.Jumping then
                l_Humanoid_5.Health = 0;
                return;
            elseif v434 == Enum.HumanoidStateType.StrafingNoPhysics or v434 == Enum.HumanoidStateType.Flying or v434 == Enum.HumanoidStateType.PlatformStanding and v418 == false and not workspace:FindFirstChild("Colour Run") or v434 == Enum.HumanoidStateType.Swimming and not workspace:FindFirstChild("Sharkbait") and not workspace:FindFirstChild("Rowing Rush") and l_inround_0.Value then
                l_Humanoid_5.Health = 0;
                return;
            else
                if v434 == Enum.HumanoidStateType.Seated and l_isslid_0.Value == false and v431 then
                    v431 = false;
                    local v435 = game.ReplicatedStorage.lnojump:clone();
                    v435.Parent = l_Humanoid_5.Parent;
                    v410 = 0;
                    l_Humanoid_5.JumpPower = 0;
                    wait(2);
                    restoreJumpPower(l_Humanoid_5);
                    v435:Destroy();
                    v431 = true;
                end;
                return;
            end;
        end);
        local v436 = false;
        l_Humanoid_5.Changed:connect(function(v437) --[[ Line: 2340 ]]
            -- upvalues: l_inround_0 (ref), l_Humanoid_5 (copy), v410 (ref), l_nows_0 (ref), v409 (ref), v436 (ref), l_LocalPlayer_0 (ref), v418 (ref)
            if v437 == "JumpPower" then
                if l_inround_0.Value == false or not workspace:FindFirstChild("Gear Battle") then
                    l_Humanoid_5.JumpPower = v410;
                    return;
                else
                    workspace.REs.extraStuff:FireServer("gb");
                    return;
                end;
            elseif v437 == "WalkSpeed" then
                if l_inround_0.Value == false or not workspace:FindFirstChild("Gear Battle") and not workspace:FindFirstChild("Spiral Ascent") then
                    l_Humanoid_5.WalkSpeed = l_nows_0.Value == false and v409 or 0;
                    return;
                else
                    workspace.REs.extraStuff:FireServer("gbsa");
                    return;
                end;
            else
                if v437 == "HipHeight" and v436 then
                    if workspace.PrivateServerStuff.owner.Value == 0 then
                        if l_Humanoid_5.RigType == Enum.HumanoidRigType.R15 then
                            if l_LocalPlayer_0.Character:FindFirstChild("ohh") then
                                l_Humanoid_5.HipHeight = l_LocalPlayer_0.Character.ohh.Value;
                                return;
                            end;
                        else
                            l_Humanoid_5.HipHeight = 0;
                            return;
                        end;
                    else
                        workspace.REs.extraStuff:FireServer("ispriv");
                        return;
                    end;
                elseif v437 == "PlatformStand" and v418 == false and not workspace:FindFirstChild("Colour Run") then
                    l_Humanoid_5.PlatformStand = false;
                end;
                return;
            end;
        end);
        local l_HumanoidRootPart_2 = l_Character_1:WaitForChild("HumanoidRootPart");
        l_HumanoidRootPart_2:GetPropertyChangedSignal("Velocity"):connect(function() --[[ Line: 2370 ]]
            -- upvalues: l_HumanoidRootPart_2 (copy), l_Humanoid_5 (copy)
            if l_HumanoidRootPart_2.Velocity == Vector3.new(0, 50, 0, 0) and l_Humanoid_5:GetState() == Enum.HumanoidStateType.Freefall then
                l_HumanoidRootPart_2.Velocity = Vector3.new(0, -50, 0, 0);
            end;
        end);
        wait(0.9);
        v436 = true;
        if l_Humanoid_5.Health > 0 and l_Humanoid_5.Parent and l_Humanoid_5.Parent.Parent then
            v429();
            for _, v440 in pairs(l_Character_1:GetChildren()) do
                if v440:IsA("BasePart") then
                    v440:GetPropertyChangedSignal("Anchored"):connect(v429);
                    for _, v442 in pairs(v440:GetChildren()) do
                        if (v442:IsA("BodyMover") or v442:IsA("AlignPosition") or v442:IsA("AlignOrientation")) and v442.Name ~= "power" then
                            if not l_LocalPlayer_0.inround.Value or not workspace:FindFirstChild("Gear Battle") then
                                v442:Destroy();
                            else
                                workspace.REs.extraStuff:FireServer("gb");
                            end;
                        end;
                    end;
                    v440.ChildAdded:connect(function(v443) --[[ Line: 2393 ]]
                        -- upvalues: l_LocalPlayer_0 (ref)
                        if v443.Name ~= "power" then
                            wait();
                            if v443:IsA("BodyMover") or v443:IsA("AlignPosition") or v443:IsA("AlignOrientation") then
                                if not l_LocalPlayer_0.inround.Value or not workspace:FindFirstChild("Gear Battle") then
                                    v443:Destroy();
                                    return;
                                else
                                    workspace.REs.extraStuff:FireServer("gb");
                                end;
                            end;
                        end;
                    end);
                end;
            end;
        end;
        local v444 = l_Character_1:FindFirstChild("Torso") or l_Character_1:FindFirstChild("UpperTorso");
        if v444 then
            v444:GetPropertyChangedSignal("CanCollide"):connect(function() --[[ Line: 2410 ]]
                -- upvalues: v444 (copy)
                v444.CanCollide = true;
            end);
            v444.CanCollide = true;
        end;
    end)();
end;
local v445 = require(l_LocalPlayer_0.PlayerScripts.PlayerModule.ControlModule);
local v446 = true;
local function v454(v447, v448) --[[ Line: 2421 ]] --[[ Name: SetEffectVisibility ]]
    if v447 then
        local v449 = v447:FindFirstChild("UpperTorso") or v447:FindFirstChild("Torso");
        if v449 then
            if v449:FindFirstChild("effect") and not v449.effect:FindFirstChild("DontEnable") then
                if v449.effect:IsA("ParticleEmitter") or v449.effect:IsA("Sparkles") or v449.effect:IsA("Fire") or v449.effect:IsA("Smoke") or v449.effect:IsA("Beam") then
                    v449.effect.Enabled = v448;
                    if v448 == false and v449.effect:IsA("ParticleEmitter") then
                        v449.effect:Clear();
                    end;
                end;
                for _, v451 in pairs(v449.effect:GetDescendants()) do
                    if v451:IsA("ParticleEmitter") or v451:IsA("Sparkles") or v451:IsA("Fire") or v451:IsA("Smoke") or v451:IsA("Beam") then
                        v451.Enabled = v448;
                        if v448 == false and v451:IsA("ParticleEmitter") then
                            v451:Clear();
                        end;
                    end;
                end;
            end;
            if v449:FindFirstChild("effect2") and not v449.effect2:FindFirstChild("DontEnable") then
                if v449.effect2:IsA("ParticleEmitter") or v449.effect2:IsA("Sparkles") or v449.effect2:IsA("Fire") or v449.effect2:IsA("Smoke") or v449.effect2:IsA("Beam") then
                    v449.effect2.Enabled = v448;
                    if v448 == false and v449.effect2:IsA("ParticleEmitter") then
                        v449.effect2:Clear();
                    end;
                end;
                for _, v453 in pairs(v449.effect2:GetDescendants()) do
                    if v453:IsA("ParticleEmitter") or v453:IsA("Sparkles") or v453:IsA("Fire") or v453:IsA("Smoke") or v453:IsA("Beam") then
                        v453.Enabled = v448;
                        if v448 == false and v453:IsA("ParticleEmitter") then
                            v453:Clear();
                        end;
                    end;
                end;
            end;
        end;
    end;
end;
l_LocalPlayer_0.CharacterAdded:connect(function(v455) --[[ Line: 2461 ]]
    -- upvalues: l_inround_0 (copy), v419 (copy), l_CurrentCamera_0 (copy), l_LocalPlayer_0 (copy), v445 (copy), l_isslid_0 (copy), v410 (ref), v418 (ref), l_nows_0 (copy), v409 (ref), v454 (copy), v446 (ref)
    pcall(function() --[[ Line: 2462 ]]
        workspace.Lobby.other.SecretBedroom.screen.SurfaceGui:ClearAllChildren();
        playingvid = false;
    end);
    local function v461() --[[ Line: 2466 ]] --[[ Name: UpdateAnchors ]]
        -- upvalues: l_inround_0 (ref), v419 (ref), v455 (copy)
        local v456 = true;
        if l_inround_0.Value then
            for _, v458 in pairs(v419) do
                if workspace:FindFirstChild(v458) then
                    v456 = false;
                    break;
                end;
            end;
        end;
        if v456 then
            for _, v460 in pairs(v455:GetChildren()) do
                if v460:IsA("BasePart") then
                    v460.Anchored = false;
                end;
            end;
        end;
    end;
    local l_Humanoid_6 = v455:WaitForChild("Humanoid");
    if not workspace.WorkspaceVals.isparty.Value then
        l_CurrentCamera_0.CameraSubject = l_Humanoid_6;
        l_CurrentCamera_0.CameraType = "Custom";
        l_CurrentCamera_0.FieldOfView = 70;
    end;
    l_LocalPlayer_0.CameraMaxZoomDistance = 38.5;
    if l_LocalPlayer_0.choosingm.Value then
        l_LocalPlayer_0.CameraMinZoomDistance = 0.5;
    else
        l_LocalPlayer_0.CameraMinZoomDistance = 0.5;
    end;
    v445:Enable();
    local v463 = true;
    l_Humanoid_6.Seated:connect(function() --[[ Line: 2498 ]]
        -- upvalues: l_Humanoid_6 (copy), l_isslid_0 (ref), v463 (ref), v455 (copy), v410 (ref)
        if l_Humanoid_6.Sit and l_isslid_0.Value == false and v463 then
            v463 = false;
            local v464 = game.ReplicatedStorage.lnojump:clone();
            v464.Parent = v455;
            v410 = 0;
            l_Humanoid_6.JumpPower = 0;
            wait(2);
            restoreJumpPower(l_Humanoid_6);
            v464:Destroy();
            v463 = true;
        end;
    end);
    l_Humanoid_6.StateChanged:connect(function(v465, v466) --[[ Line: 2511 ]]
        -- upvalues: l_Humanoid_6 (copy), v418 (ref), l_inround_0 (ref), l_isslid_0 (ref), v463 (ref), v455 (copy), v410 (ref)
        if v465 == Enum.HumanoidStateType.Freefall and v466 == Enum.HumanoidStateType.Jumping then
            l_Humanoid_6.Health = 0;
            return;
        elseif v466 == Enum.HumanoidStateType.StrafingNoPhysics or v466 == Enum.HumanoidStateType.Flying or v466 == Enum.HumanoidStateType.PlatformStanding and v418 == false and not workspace:FindFirstChild("Colour Run") or v466 == Enum.HumanoidStateType.Swimming and not workspace:FindFirstChild("Sharkbait") and not workspace:FindFirstChild("Rowing Rush") and l_inround_0.Value then
            l_Humanoid_6.Health = 0;
            return;
        else
            if v466 == Enum.HumanoidStateType.Seated and l_isslid_0.Value == false and v463 then
                v463 = false;
                local v467 = game.ReplicatedStorage.lnojump:clone();
                v467.Parent = v455;
                v410 = 0;
                l_Humanoid_6.JumpPower = 0;
                wait(2);
                restoreJumpPower(l_Humanoid_6);
                v467:Destroy();
                v463 = true;
            end;
            return;
        end;
    end);
    local v468 = false;
    l_Humanoid_6.Changed:connect(function(v469) --[[ Line: 2531 ]]
        -- upvalues: l_inround_0 (ref), l_Humanoid_6 (copy), v410 (ref), l_nows_0 (ref), v409 (ref), v468 (ref), v455 (copy), v418 (ref)
        if v469 == "JumpPower" then
            if l_inround_0.Value == false or not workspace:FindFirstChild("Gear Battle") then
                l_Humanoid_6.JumpPower = v410;
                return;
            else
                workspace.REs.extraStuff:FireServer("gb");
                return;
            end;
        elseif v469 == "WalkSpeed" then
            if l_inround_0.Value == false or not workspace:FindFirstChild("Gear Battle") and not workspace:FindFirstChild("Spiral Ascent") then
                l_Humanoid_6.WalkSpeed = l_nows_0.Value == false and v409 or 0;
                return;
            else
                workspace.REs.extraStuff:FireServer("gbsa");
                return;
            end;
        else
            if v469 == "HipHeight" and v468 then
                if workspace.PrivateServerStuff.owner.Value == 0 then
                    if l_Humanoid_6.RigType == Enum.HumanoidRigType.R15 then
                        if v455:FindFirstChild("ohh") then
                            l_Humanoid_6.HipHeight = v455.ohh.Value;
                            return;
                        end;
                    else
                        l_Humanoid_6.HipHeight = 0;
                        return;
                    end;
                else
                    workspace.REs.extraStuff:FireServer("ispriv");
                    return;
                end;
            elseif v469 == "PlatformStand" and v418 == false and not workspace:FindFirstChild("Colour Run") then
                l_Humanoid_6.PlatformStand = false;
            end;
            return;
        end;
    end);
    local v470 = v455:WaitForChild("HumanoidRootPart", 60);
    v470:GetPropertyChangedSignal("Velocity"):connect(function() --[[ Line: 2561 ]]
        -- upvalues: v470 (copy), l_Humanoid_6 (copy)
        if v470.Velocity == Vector3.new(0, 50, 0, 0) and l_Humanoid_6:GetState() == Enum.HumanoidStateType.Freefall then
            v470.Velocity = Vector3.new(0, -50, 0, 0);
        end;
    end);
    wait(0.9);
    v468 = true;
    if l_Humanoid_6.Health > 0 and l_Humanoid_6.Parent and l_Humanoid_6.Parent.Parent then
        v461();
        for _, v472 in pairs(v455:GetChildren()) do
            if v472:IsA("BasePart") then
                v472:GetPropertyChangedSignal("Anchored"):connect(v461);
                for _, v474 in pairs(v472:GetChildren()) do
                    if (v474:IsA("BodyMover") or v474:IsA("AlignPosition") or v474:IsA("AlignOrientation")) and v474.Name ~= "power" then
                        if not l_LocalPlayer_0.inround.Value or not workspace:FindFirstChild("Gear Battle") then
                            v474:Destroy();
                        else
                            workspace.REs.extraStuff:FireServer("gb");
                        end;
                    end;
                end;
                v472.ChildAdded:connect(function(v475) --[[ Line: 2584 ]]
                    -- upvalues: l_LocalPlayer_0 (ref)
                    if v475.Name ~= "power" then
                        wait();
                        if v475:IsA("BodyMover") or v475:IsA("AlignPosition") or v475:IsA("AlignOrientation") then
                            if not l_LocalPlayer_0.inround.Value or not workspace:FindFirstChild("Gear Battle") then
                                v475:Destroy();
                                return;
                            else
                                workspace.REs.extraStuff:FireServer("gb");
                            end;
                        end;
                    end;
                end);
            end;
        end;
    end;
    local v476 = v455:FindFirstChild("Torso") or v455:FindFirstChild("UpperTorso");
    if v476 then
        v476:GetPropertyChangedSignal("CanCollide"):connect(function() --[[ Line: 2601 ]]
            -- upvalues: v476 (copy)
            v476.CanCollide = true;
        end);
        v476.CanCollide = true;
        v476.ChildAdded:connect(function(v477) --[[ Line: 2605 ]]
            -- upvalues: v454 (ref), v455 (copy), v446 (ref)
            if v477.Name == "effect" or v477.Name == "effect2" then
                wait();
                v454(v455, v446);
            end;
        end);
    end;
end);
local v478 = 0;
coroutine.wrap(function() --[[ Line: 2614 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_UserInputService_0 (copy), l_CurrentCamera_0 (copy), v13 (copy), v478 (ref)
    l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("GameGui", 60);
    if l_UserInputService_0.AccelerometerEnabled or l_UserInputService_0.GyroscopeEnabled or l_UserInputService_0.TouchEnabled and not l_UserInputService_0.KeyboardEnabled then
        for _ = 1, 500 do
            if l_CurrentCamera_0.ViewportSize.Y / l_CurrentCamera_0.ViewportSize.X >= 1 then
                wait();
            else
                break;
            end;
        end;
    end;
    if v13 or (l_UserInputService_0.AccelerometerEnabled or l_UserInputService_0.GyroscopeEnabled or l_UserInputService_0.TouchEnabled and not l_UserInputService_0.KeyboardEnabled) and l_CurrentCamera_0.ViewportSize.Y / l_CurrentCamera_0.ViewportSize.X < 0.62 then
        v478 = 2;
        return;
    else
        v478 = 1;
        return;
    end;
end)();
l_LocalPlayer_0:WaitForChild("usernamesoff");
local _ = function(v480) --[[ Line: 2631 ]] --[[ Name: HandleOPlayer ]]
    -- upvalues: l_inround_0 (copy), l_LocalPlayer_0 (copy), v478 (ref)
    local function v489(v481) --[[ Line: 2632 ]] --[[ Name: HandleOChar ]]
        -- upvalues: l_inround_0 (ref), l_LocalPlayer_0 (ref), v480 (copy), v478 (ref)
        if workspace.WorkspaceVals.roundon.Value and l_inround_0.Value and workspace.WorkspaceVals.teamGame.Value and not workspace:FindFirstChild("Battleship Skirmish") and not workspace:FindFirstChild("Tank Attack") and not workspace:FindFirstChild("Deadly Dogfight") then
            for _, v483 in pairs(game.Players:GetPlayers()) do
                if v483 ~= l_LocalPlayer_0 and v483.Character and v483.inround.Value and v483.team.Value == l_LocalPlayer_0.team.Value and not v483.Character:FindFirstChild("greenlight") then
                    local v484 = game.ReplicatedStorage:WaitForChild("greenlight"):clone();
                    v484.Parent = v483.Character;
                    local v485 = nil;
                    do
                        local l_v485_0 = v485;
                        local function v487() --[[ Line: 2639 ]] --[[ Name: RemoveGreenlight ]]
                            -- upvalues: l_v485_0 (ref), v484 (copy)
                            l_v485_0:Disconnect();
                            v484:Destroy();
                        end;
                        l_v485_0 = v483.inround:GetPropertyChangedSignal("Value"):connect(v487);
                    end;
                end;
            end;
        end;
        if l_LocalPlayer_0.usernamesoff.Value then
            coroutine.wrap(function() --[[ Line: 2648 ]]
                -- upvalues: v481 (copy), v480 (ref)
                v481:WaitForChild("Humanoid").DisplayName = "Player" .. v480.joinnum.Value;
                wait();
                v481.Humanoid.DisplayName = "Player" .. v480.joinnum.Value;
            end)();
        end;
        while v478 == 0 do
            wait();
        end;
        if v478 == 2 and workspace.WorkspaceVals.isparty.Value == false then
            pcall(function() --[[ Line: 2658 ]]
                -- upvalues: v480 (ref), v481 (copy)
                local l_Value_0 = v480:WaitForChild("leaderstats", 10):WaitForChild("Level", 10).Value;
                v481:WaitForChild("Head", 10):WaitForChild("Title", 10):WaitForChild("level", 10).Text = "Lv. " .. l_Value_0;
                v481.Head.Title.level.Visible = true;
            end);
        end;
    end;
    v480.CharacterAdded:connect(v489);
    if v480.Character then
        v489(v480.Character);
    end;
end;
game.Players.PlayerAdded:connect(function(v491) --[[ Line: 2670 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_inround_0 (copy), v478 (ref)
    if v491 ~= l_LocalPlayer_0 then
        local function v500(v492) --[[ Line: 2632 ]] --[[ Name: HandleOChar ]]
            -- upvalues: l_inround_0 (ref), l_LocalPlayer_0 (ref), v491 (copy), v478 (ref)
            if workspace.WorkspaceVals.roundon.Value and l_inround_0.Value and workspace.WorkspaceVals.teamGame.Value and not workspace:FindFirstChild("Battleship Skirmish") and not workspace:FindFirstChild("Tank Attack") and not workspace:FindFirstChild("Deadly Dogfight") then
                for _, v494 in pairs(game.Players:GetPlayers()) do
                    if v494 ~= l_LocalPlayer_0 and v494.Character and v494.inround.Value and v494.team.Value == l_LocalPlayer_0.team.Value and not v494.Character:FindFirstChild("greenlight") then
                        local v495 = game.ReplicatedStorage:WaitForChild("greenlight"):clone();
                        v495.Parent = v494.Character;
                        local v496 = nil;
                        do
                            local l_v496_0 = v496;
                            local function v498() --[[ Line: 2639 ]] --[[ Name: RemoveGreenlight ]]
                                -- upvalues: l_v496_0 (ref), v495 (copy)
                                l_v496_0:Disconnect();
                                v495:Destroy();
                            end;
                            l_v496_0 = v494.inround:GetPropertyChangedSignal("Value"):connect(v498);
                        end;
                    end;
                end;
            end;
            if l_LocalPlayer_0.usernamesoff.Value then
                coroutine.wrap(function() --[[ Line: 2648 ]]
                    -- upvalues: v492 (copy), v491 (ref)
                    v492:WaitForChild("Humanoid").DisplayName = "Player" .. v491.joinnum.Value;
                    wait();
                    v492.Humanoid.DisplayName = "Player" .. v491.joinnum.Value;
                end)();
            end;
            while v478 == 0 do
                wait();
            end;
            if v478 == 2 and workspace.WorkspaceVals.isparty.Value == false then
                pcall(function() --[[ Line: 2658 ]]
                    -- upvalues: v491 (ref), v492 (copy)
                    local l_Value_1 = v491:WaitForChild("leaderstats", 10):WaitForChild("Level", 10).Value;
                    v492:WaitForChild("Head", 10):WaitForChild("Title", 10):WaitForChild("level", 10).Text = "Lv. " .. l_Value_1;
                    v492.Head.Title.level.Visible = true;
                end);
            end;
        end;
        v491.CharacterAdded:connect(v500);
        if v491.Character then
            v500(v491.Character);
        end;
    end;
end);
coroutine.wrap(function() --[[ Line: 2675 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_inround_0 (copy), v478 (ref)
    for _, v502 in pairs(game.Players:GetPlayers()) do
        if v502 ~= l_LocalPlayer_0 then
            local function v511(v503) --[[ Line: 2632 ]] --[[ Name: HandleOChar ]]
                -- upvalues: l_inround_0 (ref), l_LocalPlayer_0 (ref), v502 (copy), v478 (ref)
                if workspace.WorkspaceVals.roundon.Value and l_inround_0.Value and workspace.WorkspaceVals.teamGame.Value and not workspace:FindFirstChild("Battleship Skirmish") and not workspace:FindFirstChild("Tank Attack") and not workspace:FindFirstChild("Deadly Dogfight") then
                    for _, v505 in pairs(game.Players:GetPlayers()) do
                        if v505 ~= l_LocalPlayer_0 and v505.Character and v505.inround.Value and v505.team.Value == l_LocalPlayer_0.team.Value and not v505.Character:FindFirstChild("greenlight") then
                            local v506 = game.ReplicatedStorage:WaitForChild("greenlight"):clone();
                            v506.Parent = v505.Character;
                            local v507 = nil;
                            do
                                local l_v507_0 = v507;
                                local function v509() --[[ Line: 2639 ]] --[[ Name: RemoveGreenlight ]]
                                    -- upvalues: l_v507_0 (ref), v506 (copy)
                                    l_v507_0:Disconnect();
                                    v506:Destroy();
                                end;
                                l_v507_0 = v505.inround:GetPropertyChangedSignal("Value"):connect(v509);
                            end;
                        end;
                    end;
                end;
                if l_LocalPlayer_0.usernamesoff.Value then
                    coroutine.wrap(function() --[[ Line: 2648 ]]
                        -- upvalues: v503 (copy), v502 (ref)
                        v503:WaitForChild("Humanoid").DisplayName = "Player" .. v502.joinnum.Value;
                        wait();
                        v503.Humanoid.DisplayName = "Player" .. v502.joinnum.Value;
                    end)();
                end;
                while v478 == 0 do
                    wait();
                end;
                if v478 == 2 and workspace.WorkspaceVals.isparty.Value == false then
                    pcall(function() --[[ Line: 2658 ]]
                        -- upvalues: v502 (ref), v503 (copy)
                        local l_Value_2 = v502:WaitForChild("leaderstats", 10):WaitForChild("Level", 10).Value;
                        v503:WaitForChild("Head", 10):WaitForChild("Title", 10):WaitForChild("level", 10).Text = "Lv. " .. l_Value_2;
                        v503.Head.Title.level.Visible = true;
                    end);
                end;
            end;
            v502.CharacterAdded:connect(v511);
            if v502.Character then
                v511(v502.Character);
            end;
        end;
    end;
end)();
local function v518() --[[ Line: 2682 ]] --[[ Name: imvisi ]]
    -- upvalues: l_isinvis_0 (copy), l_iswoodland_0 (copy), l_LocalPlayer_0 (copy), v417 (copy)
    if l_isinvis_0.Value then
        if l_iswoodland_0.Value == false then
            for _, v513 in pairs(l_LocalPlayer_0.Character:GetChildren()) do
                if v513.Name ~= "HumanoidRootPart" and v513.Name ~= "CollisionPart" then
                    if v513:IsA("BasePart") then
                        v513.Transparency = 0;
                        if v513.Name == "Head" and v513:FindFirstChild("Title") then
                            v513.Title.Enabled = true;
                        end;
                    elseif v513.Name == "pet" or v513.Name == "pet2" then
                        v513.Part.Transparency = 0;
                        for _, v515 in pairs(v513.Part:GetChildren()) do
                            if v515:IsA("BasePart") then
                                v515.Transparency = 0;
                            end;
                        end;
                    elseif v513:IsA("Accoutrement") then
                        for _, v517 in pairs(v513:GetChildren()) do
                            if v517:IsA("BasePart") then
                                v517.Transparency = 0;
                            end;
                        end;
                    elseif v513.Name == "capem" then
                        v513.Cape.Transparency = 0;
                    end;
                end;
            end;
        elseif l_LocalPlayer_0.Character:FindFirstChild("Head") and l_LocalPlayer_0.Character.Head:FindFirstChild("Title") then
            l_LocalPlayer_0.Character.Head.Title.Enabled = true;
        end;
    end;
    v417();
end;
l_isinvis_0:GetPropertyChangedSignal("Value"):connect(v518);
l_iswoodland_0:GetPropertyChangedSignal("Value"):connect(v518);
workspace.WorkspaceVals:WaitForChild("controller"):GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 2720 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_StarterGui_0 (copy)
    if workspace.WorkspaceVals.controller.Value == l_LocalPlayer_0.Name then
        l_StarterGui_0:SetCore("ResetButtonCallback", false);
        return;
    else
        if workspace.WorkspaceVals.isparty.Value == false and l_LocalPlayer_0.inruins.Value == false then
            l_StarterGui_0:SetCore("ResetButtonCallback", true);
        end;
        return;
    end;
end);
l_LocalPlayer_0:WaitForChild("usernamesoff"):GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 2727 ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    if l_LocalPlayer_0.usernamesoff.Value then
        for _, v520 in pairs(game.Players:GetPlayers()) do
            if v520.Character and v520.Character:FindFirstChild("Humanoid") then
                v520.Character.Humanoid.DisplayName = "Player" .. v520.joinnum.Value;
            end;
        end;
        return;
    elseif workspace.WorkspaceVals.china.Value then
        for _, v522 in pairs(game.Players:GetPlayers()) do
            if v522.Character and v522.Character:FindFirstChild("Humanoid") then
                v522.Character.Humanoid.DisplayName = v522.DisplayName;
            end;
        end;
        return;
    else
        for _, v524 in pairs(game.Players:GetPlayers()) do
            if v524.Character and v524.Character:FindFirstChild("Humanoid") then
                v524.Character.Humanoid.DisplayName = v524.DisplayName;
            end;
        end;
        return;
    end;
end);
if l_LocalPlayer_0.usernamesoff.Value then
    for _, v526 in pairs(game.Players:GetPlayers()) do
        if v526.Character and v526.Character:FindFirstChild("Humanoid") then
            v526.Character.Humanoid.DisplayName = "Player" .. v526.joinnum.Value;
        end;
    end;
end;
local l_Level_0 = l_LocalPlayer_0:WaitForChild("leaderstats", 300):WaitForChild("Level");
local v528 = l_LocalPlayer_0:WaitForChild("Misc", 300);
local l_musicvol_0 = v528:WaitForChild("musicvol");
l_cSong_0.Volume = l_songvol_0.Value / 150 * (l_cSong_0.sv.Value / 50) * l_musicvol_0.Value ^ 3 * l_introvol_0.Value;
l_songvol_0:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 2761 ]]
    -- upvalues: l_cSong_0 (copy), l_songvol_0 (copy), l_musicvol_0 (copy), l_introvol_0 (copy)
    l_cSong_0.Volume = l_songvol_0.Value / 150 * (l_cSong_0.sv.Value / 50) * l_musicvol_0.Value ^ 3 * l_introvol_0.Value;
end);
l_introvol_0:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 2764 ]]
    -- upvalues: l_cSong_0 (copy), l_songvol_0 (copy), l_musicvol_0 (copy), l_introvol_0 (copy)
    l_cSong_0.Volume = l_songvol_0.Value / 150 * (l_cSong_0.sv.Value / 50) * l_musicvol_0.Value ^ 3 * l_introvol_0.Value;
end);
local l_proprompt_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("FrontGui", 300):WaitForChild("proprompt");
l_proprompt_0:WaitForChild("yes");
l_proprompt_0:WaitForChild("no");
l_proprompt_0.yes.MouseEnter:connect(function() --[[ Line: 2771 ]]
    -- upvalues: l_proprompt_0 (copy)
    l_proprompt_0.yes.Frame.BackgroundColor3 = Color3.fromRGB(170, 255, 187);
end);
l_proprompt_0.yes.MouseLeave:connect(function() --[[ Line: 2774 ]]
    -- upvalues: l_proprompt_0 (copy)
    l_proprompt_0.yes.Frame.BackgroundColor3 = Color3.fromRGB(85, 255, 119);
end);
l_proprompt_0.no.MouseEnter:connect(function() --[[ Line: 2777 ]]
    -- upvalues: l_proprompt_0 (copy)
    l_proprompt_0.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 146, 146);
end);
l_proprompt_0.no.MouseLeave:connect(function() --[[ Line: 2780 ]]
    -- upvalues: l_proprompt_0 (copy)
    l_proprompt_0.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
end);
l_proprompt_0.no.MouseButton1Click:connect(function() --[[ Line: 2783 ]]
    -- upvalues: l_proprompt_0 (copy), l_UserInputService_0 (copy), l_GuiService_0 (copy)
    l_proprompt_0.Visible = false;
    if l_UserInputService_0.GamepadEnabled then
        l_GuiService_0.SelectedObject = nil;
    end;
    l_proprompt_0.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
end);
l_proprompt_0.yes.MouseButton1Click:connect(function() --[[ Line: 2790 ]]
    -- upvalues: l_proprompt_0 (copy)
    l_proprompt_0.yes.Frame.TextLabel.Text = "...";
    if workspace.PrivateServerStuff.privatestarter.Value then
        workspace.REs.privateServer:FireServer(workspace.PrivateServerStuff.proserverid.Value, workspace.WorkspaceVals.bonusplace.Value);
        return;
    else
        game:GetService("TeleportService"):Teleport(workspace.WorkspaceVals.bonusplace.Value);
        return;
    end;
end);
l_UIModule_0.DesignGuiObject(l_proprompt_0.yes, l_proprompt_0.yes:WaitForChild("Frame"), nil, "lower", nil, nil, nil, "buttondown", "buttonup", nil);
l_UIModule_0.DesignGuiObject(l_proprompt_0.no, l_proprompt_0.no:WaitForChild("Frame"), nil, "lower", nil, nil, nil, "buttondown", "buttonup", nil);
local l_largeprompt_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("FrontGui"):WaitForChild("largeprompt");
l_largeprompt_0:WaitForChild("yes");
l_largeprompt_0:WaitForChild("no");
l_largeprompt_0.yes.MouseEnter:connect(function() --[[ Line: 2803 ]]
    -- upvalues: l_largeprompt_0 (copy)
    l_largeprompt_0.yes.Frame.BackgroundColor3 = Color3.fromRGB(170, 255, 187);
end);
l_largeprompt_0.yes.MouseLeave:connect(function() --[[ Line: 2806 ]]
    -- upvalues: l_largeprompt_0 (copy)
    l_largeprompt_0.yes.Frame.BackgroundColor3 = Color3.fromRGB(85, 255, 119);
end);
l_largeprompt_0.no.MouseEnter:connect(function() --[[ Line: 2809 ]]
    -- upvalues: l_largeprompt_0 (copy)
    l_largeprompt_0.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 146, 146);
end);
l_largeprompt_0.no.MouseLeave:connect(function() --[[ Line: 2812 ]]
    -- upvalues: l_largeprompt_0 (copy)
    l_largeprompt_0.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
end);
l_largeprompt_0.no.MouseButton1Click:connect(function() --[[ Line: 2815 ]]
    -- upvalues: l_largeprompt_0 (copy), l_UserInputService_0 (copy), l_GuiService_0 (copy)
    l_largeprompt_0.Visible = false;
    if l_UserInputService_0.GamepadEnabled then
        l_GuiService_0.SelectedObject = nil;
    end;
    l_largeprompt_0.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
end);
l_largeprompt_0.yes.MouseButton1Click:connect(function() --[[ Line: 2822 ]]
    -- upvalues: l_largeprompt_0 (copy)
    l_largeprompt_0.yes.Frame.TextLabel.Text = "...";
    if workspace.PrivateServerStuff.privatestarter.Value then
        workspace.REs.privateServer:FireServer(workspace.PrivateServerStuff.largeserverid.Value, workspace.WorkspaceVals.place36.Value);
        return;
    else
        game:GetService("TeleportService"):Teleport(workspace.WorkspaceVals.place36.Value);
        return;
    end;
end);
l_UIModule_0.DesignGuiObject(l_largeprompt_0.yes, l_largeprompt_0.yes:WaitForChild("Frame"), nil, "lower", nil, nil, nil, "buttondown", "buttonup", nil);
l_UIModule_0.DesignGuiObject(l_largeprompt_0.no, l_largeprompt_0.no:WaitForChild("Frame"), nil, "lower", nil, nil, nil, "buttondown", "buttonup", nil);
local l_normalprompt_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("FrontGui"):WaitForChild("normalprompt");
l_normalprompt_0:WaitForChild("yes");
l_normalprompt_0:WaitForChild("no");
l_normalprompt_0.yes.MouseEnter:connect(function() --[[ Line: 2835 ]]
    -- upvalues: l_normalprompt_0 (copy)
    l_normalprompt_0.yes.Frame.BackgroundColor3 = Color3.fromRGB(170, 255, 187);
end);
l_normalprompt_0.yes.MouseLeave:connect(function() --[[ Line: 2838 ]]
    -- upvalues: l_normalprompt_0 (copy)
    l_normalprompt_0.yes.Frame.BackgroundColor3 = Color3.fromRGB(85, 255, 119);
end);
l_normalprompt_0.no.MouseEnter:connect(function() --[[ Line: 2841 ]]
    -- upvalues: l_normalprompt_0 (copy)
    l_normalprompt_0.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 146, 146);
end);
l_normalprompt_0.no.MouseLeave:connect(function() --[[ Line: 2844 ]]
    -- upvalues: l_normalprompt_0 (copy)
    l_normalprompt_0.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
end);
l_normalprompt_0.no.MouseButton1Click:connect(function() --[[ Line: 2847 ]]
    -- upvalues: l_normalprompt_0 (copy), l_UserInputService_0 (copy), l_GuiService_0 (copy)
    l_normalprompt_0.Visible = false;
    if l_UserInputService_0.GamepadEnabled then
        l_GuiService_0.SelectedObject = nil;
    end;
    l_normalprompt_0.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
end);
l_normalprompt_0.yes.MouseButton1Click:connect(function() --[[ Line: 2854 ]]
    -- upvalues: l_normalprompt_0 (copy)
    l_normalprompt_0.yes.Frame.TextLabel.Text = "...";
    if workspace.PrivateServerStuff.privatestarter.Value then
        game:GetService("TeleportService"):Teleport(workspace.WorkspaceVals.mainplace.Value);
        return;
    else
        game:GetService("TeleportService"):Teleport(workspace.WorkspaceVals.mainplace.Value);
        return;
    end;
end);
l_UIModule_0.DesignGuiObject(l_normalprompt_0.yes, l_normalprompt_0.yes:WaitForChild("Frame"), nil, "lower", nil, nil, nil, "buttondown", "buttonup", nil);
l_UIModule_0.DesignGuiObject(l_normalprompt_0.no, l_normalprompt_0.no:WaitForChild("Frame"), nil, "lower", nil, nil, nil, "buttondown", "buttonup", nil);
local l_boughtpro_0 = v528:WaitForChild("boughtpro");
HandleBoard = function(v534, v535, v536) --[[ Line: 2865 ]] --[[ Name: HandleBoard ]]
    -- upvalues: l_LocalPlayer_0 (copy), v12 (copy), l_CurrentCamera_0 (copy), l_proprompt_0 (copy), v13 (copy), l_normalprompt_0 (copy), l_largeprompt_0 (copy), l_UserInputService_0 (copy), l_GuiService_0 (copy), l_TweenService_0 (copy)
    local v537 = v534:clone();
    v537.Parent = v535;
    local l_joinbutton_0 = v537:WaitForChild("joinbutton");
    local l_friendsbutton_0 = v537:FindFirstChild("friendsbutton");
    local l_serversbutton_0 = v537:FindFirstChild("serversbutton");
    local v541 = nil;
    if v537:FindFirstChild("friendsframe") then
        v541 = v537.friendsframe.Frame.closebutton;
    end;
    local l_BackgroundColor3_0 = l_joinbutton_0.BackgroundColor3;
    local v543 = nil;
    if l_friendsbutton_0 then
        v543 = l_friendsbutton_0.BackgroundColor3;
    elseif l_serversbutton_0 then
        v543 = l_serversbutton_0.BackgroundColor3;
    end;
    local v544 = nil;
    if v541 then
        v544 = v541.BackgroundColor3;
    end;
    local v545 = Color3.new(l_BackgroundColor3_0.r * 0.75, l_BackgroundColor3_0.g * 0.75, l_BackgroundColor3_0.b * 0.75);
    local v546 = Color3.new(v543.r * 0.75, v543.g * 0.75, v543.b * 0.75);
    local v547 = nil;
    if v544 then
        v547 = Color3.new(v544.r * 0.75, v544.g * 0.75, v544.b * 0.75);
    end;
    local v548 = nil;
    if l_friendsbutton_0 then
        v548 = v537.friendsframe.Frame.ScrollingFrame;
    end;
    local v549 = true;
    l_joinbutton_0.MouseButton1Click:connect(function() --[[ Line: 2897 ]]
        -- upvalues: l_LocalPlayer_0 (ref), v537 (copy), v12 (ref), v536 (copy), l_CurrentCamera_0 (ref), l_proprompt_0 (ref), v13 (ref), l_normalprompt_0 (ref), l_largeprompt_0 (ref), l_UserInputService_0 (ref), l_GuiService_0 (ref)
        if l_LocalPlayer_0.autospawn.Value and (v537:FindFirstChild("friendsframe") == nil or v537.friendsframe.Frame.Visible == false) then
            if not v12 then

            end;
            if v536 == workspace.WorkspaceVals.bonusplace.Value then
                if v12 then
                    if l_CurrentCamera_0.ViewportSize.Y / l_CurrentCamera_0.ViewportSize.X < 0.62 then
                        l_proprompt_0.Size = UDim2.new(1.08, 0, 0.432, 0);
                    end;
                    if l_CurrentCamera_0.ViewportSize.Y / l_CurrentCamera_0.ViewportSize.X < 0.62 then
                        l_proprompt_0.Position = UDim2.new(0.5, 0, 0.5, -18);
                    else
                        l_proprompt_0.Position = UDim2.new(0.5, 0, 0.5, -15);
                    end;
                elseif v13 then
                    l_proprompt_0.Size = UDim2.new(0, l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.AbsoluteSize.X, 0, l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.AbsoluteSize.Y);
                else
                    local v550 = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1163, 0.8, 1.2);
                    l_proprompt_0.Size = UDim2.new(0.6 / v550, 0, 0.24 / v550, 0);
                end;
                l_proprompt_0.Visible = true;
                l_normalprompt_0.Visible = false;
                l_largeprompt_0.Visible = false;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.Visible = false;
                l_LocalPlayer_0.PlayerGui.MenuGui.Enabled = false;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.party.Visible = true;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.play.Visible = true;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.friends.Visible = true;
                if l_UserInputService_0.GamepadEnabled then
                    l_GuiService_0.SelectedObject = nil;
                end;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
                return;
            elseif v536 == workspace.WorkspaceVals.place36.Value then
                if v12 then
                    if l_CurrentCamera_0.ViewportSize.Y / l_CurrentCamera_0.ViewportSize.X < 0.62 then
                        l_largeprompt_0.Size = UDim2.new(1.08, 0, 0.432, 0);
                    end;
                    if l_CurrentCamera_0.ViewportSize.Y / l_CurrentCamera_0.ViewportSize.X < 0.62 then
                        l_largeprompt_0.Position = UDim2.new(0.5, 0, 0.5, -18);
                    else
                        l_largeprompt_0.Position = UDim2.new(0.5, 0, 0.5, -15);
                    end;
                elseif v13 then
                    l_largeprompt_0.Size = UDim2.new(0, l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.AbsoluteSize.X, 0, l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.AbsoluteSize.Y);
                else
                    local v551 = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1163, 0.8, 1.2);
                    l_largeprompt_0.Size = UDim2.new(0.6 / v551, 0, 0.24 / v551, 0);
                end;
                l_largeprompt_0.Visible = true;
                l_normalprompt_0.Visible = false;
                l_proprompt_0.Visible = false;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.Visible = false;
                l_LocalPlayer_0.PlayerGui.MenuGui.Enabled = false;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.party.Visible = true;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.play.Visible = true;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.friends.Visible = true;
                if l_UserInputService_0.GamepadEnabled then
                    l_GuiService_0.SelectedObject = nil;
                end;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
                return;
            elseif v536 == workspace.WorkspaceVals.mainplace.Value then
                if v12 then
                    if l_CurrentCamera_0.ViewportSize.Y / l_CurrentCamera_0.ViewportSize.X < 0.62 then
                        l_normalprompt_0.Size = UDim2.new(1.08, 0, 0.432, 0);
                    end;
                    if l_CurrentCamera_0.ViewportSize.Y / l_CurrentCamera_0.ViewportSize.X < 0.62 then
                        l_normalprompt_0.Position = UDim2.new(0.5, 0, 0.5, -18);
                    else
                        l_normalprompt_0.Position = UDim2.new(0.5, 0, 0.5, -15);
                    end;
                elseif v13 then
                    l_normalprompt_0.Size = UDim2.new(0, l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.AbsoluteSize.X, 0, l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.AbsoluteSize.Y);
                else
                    local v552 = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1163, 0.8, 1.2);
                    l_normalprompt_0.Size = UDim2.new(0.6 / v552, 0, 0.24 / v552, 0);
                end;
                l_normalprompt_0.Visible = true;
                l_proprompt_0.Visible = false;
                l_largeprompt_0.Visible = false;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.Visible = false;
                l_LocalPlayer_0.PlayerGui.MenuGui.Enabled = false;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.party.Visible = true;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.play.Visible = true;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.friends.Visible = true;
                if l_UserInputService_0.GamepadEnabled then
                    l_GuiService_0.SelectedObject = nil;
                end;
                l_LocalPlayer_0.PlayerGui.MenuGui.menu.partyprompt.no.Frame.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
            end;
        end;
    end);
    if l_friendsbutton_0 then
        l_friendsbutton_0.MouseButton1Click:connect(function() --[[ Line: 3010 ]]
            -- upvalues: l_LocalPlayer_0 (ref), v549 (ref), l_friendsbutton_0 (copy), v548 (ref), v536 (copy), v537 (copy), l_TweenService_0 (ref), v545 (copy), l_BackgroundColor3_0 (copy)
            if l_LocalPlayer_0.autospawn.Value and v549 then
                v549 = false;
                l_friendsbutton_0.TextLabel.Text = "...";
                for _, v554 in pairs(v548:GetChildren()) do
                    v554:Destroy();
                end;
                local l_l_LocalPlayer_0_FriendsOnline_0 = l_LocalPlayer_0:GetFriendsOnline();
                local v556 = {};
                for _, v558 in pairs(l_l_LocalPlayer_0_FriendsOnline_0) do
                    if v558.IsOnline and v558.PlaceId == v536 and (v558.LocationType == 1 or v558.LocationType == 4) then
                        v556[#v556 + 1] = v558;
                    end;
                end;
                if #v556 > 0 then
                    v537.friendsframe.Frame.nofriends.Visible = false;
                    for v559, v560 in pairs(v556) do
                        local l_VisitorId_0 = v560.VisitorId;
                        local v562 = workspace.REs.getplayerplace:InvokeServer(l_VisitorId_0);
                        local v563 = game.ReplicatedStorage.afriend:clone();
                        v563:WaitForChild("friendname").Text = workspace.REs.getplayername:InvokeServer(l_VisitorId_0);
                        v563:WaitForChild("friendpic").Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. l_VisitorId_0 .. "&width=420&height=420&format=png";
                        if #v556 > 4 then
                            v563.Position = UDim2.new((v559 / 4 - math.floor(v559 / 4 - 0.1) - 0.25) * 0.98, 0, 0, math.floor(v559 / 4 - 0.1) * 149);
                        else
                            v563.Position = UDim2.new((v559 / 4 - math.floor(v559 / 4 - 0.1) - 0.25) * 1.013, 0, 0, math.floor(v559 / 4 - 0.1) * 149);
                        end;
                        v563.Parent = v548;
                        v563.joinfriend.InputEnded:connect(function(v564) --[[ Line: 3039 ]]
                            -- upvalues: v563 (copy), v536 (ref), v562 (copy)
                            if (v564.UserInputType == Enum.UserInputType.MouseButton1 or v564.UserInputType == Enum.UserInputType.Touch) and v564.UserInputState == Enum.UserInputState.End then
                                v563.joinfriend.TextLabel.Text = "...";
                                game:GetService("TeleportService"):TeleportToPlaceInstance(v536, v562);
                            end;
                        end);
                        v563.joinfriend.MouseEnter:connect(function() --[[ Line: 3045 ]]
                            -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), v563 (copy), v545 (ref)
                            if l_LocalPlayer_0.autospawn.Value then
                                l_TweenService_0:Create(v563.joinfriend.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = v545
                                }):Play();
                                l_TweenService_0:Create(v563.joinfriend.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = v545
                                }):Play();
                                l_TweenService_0:Create(v563.joinfriend.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = v545
                                }):Play();
                                l_TweenService_0:Create(v563.joinfriend.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = v545
                                }):Play();
                            end;
                        end);
                        v563.joinfriend.InputBegan:connect(function(v565) --[[ Line: 3053 ]]
                            -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), v563 (copy), v545 (ref)
                            if v565.UserInputType == Enum.UserInputType.Touch and v565.UserInputState == Enum.UserInputState.Begin and l_LocalPlayer_0.autospawn.Value then
                                l_TweenService_0:Create(v563.joinfriend.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = v545
                                }):Play();
                                l_TweenService_0:Create(v563.joinfriend.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = v545
                                }):Play();
                                l_TweenService_0:Create(v563.joinfriend.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = v545
                                }):Play();
                                l_TweenService_0:Create(v563.joinfriend.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = v545
                                }):Play();
                            end;
                        end);
                        v563.joinfriend.MouseLeave:connect(function() --[[ Line: 3063 ]]
                            -- upvalues: l_TweenService_0 (ref), v563 (copy), l_BackgroundColor3_0 (ref)
                            l_TweenService_0:Create(v563.joinfriend.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                ImageColor3 = l_BackgroundColor3_0
                            }):Play();
                            l_TweenService_0:Create(v563.joinfriend.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                BackgroundColor3 = l_BackgroundColor3_0
                            }):Play();
                            l_TweenService_0:Create(v563.joinfriend.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                ImageColor3 = l_BackgroundColor3_0
                            }):Play();
                            l_TweenService_0:Create(v563.joinfriend.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                BackgroundColor3 = l_BackgroundColor3_0
                            }):Play();
                        end);
                        v563.joinfriend.InputEnded:connect(function(v566) --[[ Line: 3069 ]]
                            -- upvalues: l_TweenService_0 (ref), v563 (copy), l_BackgroundColor3_0 (ref)
                            if (v566.UserInputType == Enum.UserInputType.MouseButton1 or v566.UserInputType == Enum.UserInputType.Touch) and v566.UserInputState == Enum.UserInputState.End then
                                l_TweenService_0:Create(v563.joinfriend.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = l_BackgroundColor3_0
                                }):Play();
                                l_TweenService_0:Create(v563.joinfriend.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = l_BackgroundColor3_0
                                }):Play();
                                l_TweenService_0:Create(v563.joinfriend.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    ImageColor3 = l_BackgroundColor3_0
                                }):Play();
                                l_TweenService_0:Create(v563.joinfriend.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    BackgroundColor3 = l_BackgroundColor3_0
                                }):Play();
                            end;
                        end);
                    end;
                else
                    v537.friendsframe.Frame.nofriends.Visible = true;
                end;
                v548.CanvasSize = UDim2.new(0, 0, 0, math.ceil(#v556 / 4 - 0.1) * 149);
                v537.friendsframe.Frame.Visible = true;
                v537.friendsframe.Frame:TweenPosition(UDim2.new(0, 0, 0, 0), "Out", "Quart", 0.7, true);
                wait(0.7);
                l_friendsbutton_0.TextLabel.Text = "Friends";
                v549 = true;
            end;
        end);
    end;
    if l_serversbutton_0 then
        l_serversbutton_0.MouseButton1Click:connect(function() --[[ Line: 3092 ]]
            -- upvalues: l_LocalPlayer_0 (ref), v536 (copy), v12 (ref), v13 (ref)
            if l_LocalPlayer_0.autospawn.Value then
                if v536 == workspace.WorkspaceVals.bonusplace.Value then
                    if l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.servertype.Value ~= "proservers" or l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.Visible == false then
                        l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.servertype.Value = "proservers";
                        l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.Visible = true;
                        if v12 or v13 then
                            local v567 = string.split(l_LocalPlayer_0.hidebackpack.Value, ",");
                            v567[14] = "1";
                            l_LocalPlayer_0.hidebackpack.Value = table.concat(v567, ",");
                        end;
                    else
                        l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.Visible = false;
                        local v568 = string.split(l_LocalPlayer_0.hidebackpack.Value, ",");
                        v568[14] = "0";
                        l_LocalPlayer_0.hidebackpack.Value = table.concat(v568, ",");
                    end;
                elseif v536 == workspace.WorkspaceVals.place36.Value then
                    if l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.servertype.Value ~= "largeservers" or l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.Visible == false then
                        l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.servertype.Value = "largeservers";
                        l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.Visible = true;
                        if v12 or v13 then
                            local v569 = string.split(l_LocalPlayer_0.hidebackpack.Value, ",");
                            v569[14] = "1";
                            l_LocalPlayer_0.hidebackpack.Value = table.concat(v569, ",");
                        end;
                    else
                        l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.Visible = false;
                        local v570 = string.split(l_LocalPlayer_0.hidebackpack.Value, ",");
                        v570[14] = "0";
                        l_LocalPlayer_0.hidebackpack.Value = table.concat(v570, ",");
                    end;
                end;
                l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.LocalScript.Enabled = true;
                l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.Back.LocalScript.Enabled = true;
                l_LocalPlayer_0.PlayerGui.FrontGui.ServerBrowser.Back.hovering.Enabled = true;
            end;
        end);
    end;
    if v541 then
        v541.MouseButton1Click:connect(function() --[[ Line: 3132 ]]
            -- upvalues: v537 (copy), v549 (ref)
            v537.friendsframe.Frame:TweenPosition(UDim2.new(0, 0, -1, 0), "Out", "Quart", 0.7, true);
            wait(0.7);
            if v549 then
                v537.friendsframe.Frame.Visible = false;
            end;
        end);
    end;
    l_joinbutton_0.MouseEnter:connect(function() --[[ Line: 3140 ]]
        -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), l_joinbutton_0 (copy), v545 (copy)
        if l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(l_joinbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v545
            }):Play();
            l_TweenService_0:Create(l_joinbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v545
            }):Play();
            l_TweenService_0:Create(l_joinbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v545
            }):Play();
            l_TweenService_0:Create(l_joinbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v545
            }):Play();
        end;
    end);
    l_joinbutton_0.InputBegan:connect(function(v571) --[[ Line: 3148 ]]
        -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), l_joinbutton_0 (copy), v545 (copy)
        if v571.UserInputType == Enum.UserInputType.Touch and v571.UserInputState == Enum.UserInputState.Begin and l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(l_joinbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v545
            }):Play();
            l_TweenService_0:Create(l_joinbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v545
            }):Play();
            l_TweenService_0:Create(l_joinbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v545
            }):Play();
            l_TweenService_0:Create(l_joinbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v545
            }):Play();
        end;
    end);
    l_joinbutton_0.MouseLeave:connect(function() --[[ Line: 3158 ]]
        -- upvalues: l_TweenService_0 (ref), l_joinbutton_0 (copy), l_BackgroundColor3_0 (copy)
        l_TweenService_0:Create(l_joinbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_0
        }):Play();
        l_TweenService_0:Create(l_joinbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
        l_TweenService_0:Create(l_joinbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_0
        }):Play();
        l_TweenService_0:Create(l_joinbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
    end);
    l_joinbutton_0.InputEnded:connect(function(v572) --[[ Line: 3164 ]]
        -- upvalues: l_TweenService_0 (ref), l_joinbutton_0 (copy), l_BackgroundColor3_0 (copy)
        if (v572.UserInputType == Enum.UserInputType.MouseButton1 or v572.UserInputType == Enum.UserInputType.Touch) and v572.UserInputState == Enum.UserInputState.End then
            l_TweenService_0:Create(l_joinbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = l_BackgroundColor3_0
            }):Play();
            l_TweenService_0:Create(l_joinbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = l_BackgroundColor3_0
            }):Play();
            l_TweenService_0:Create(l_joinbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = l_BackgroundColor3_0
            }):Play();
            l_TweenService_0:Create(l_joinbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = l_BackgroundColor3_0
            }):Play();
        end;
    end);
    if l_friendsbutton_0 then
        l_friendsbutton_0.MouseEnter:connect(function() --[[ Line: 3173 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), l_friendsbutton_0 (copy), v546 (copy)
            if l_LocalPlayer_0.autospawn.Value then
                l_TweenService_0:Create(l_friendsbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_friendsbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_friendsbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_friendsbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v546
                }):Play();
            end;
        end);
        l_friendsbutton_0.InputBegan:connect(function(v573) --[[ Line: 3181 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), l_friendsbutton_0 (copy), v546 (copy)
            if v573.UserInputType == Enum.UserInputType.Touch and v573.UserInputState == Enum.UserInputState.Begin and l_LocalPlayer_0.autospawn.Value then
                l_TweenService_0:Create(l_friendsbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_friendsbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_friendsbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_friendsbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v546
                }):Play();
            end;
        end);
        l_friendsbutton_0.MouseLeave:connect(function() --[[ Line: 3191 ]]
            -- upvalues: l_TweenService_0 (ref), l_friendsbutton_0 (copy), v543 (ref)
            l_TweenService_0:Create(l_friendsbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v543
            }):Play();
            l_TweenService_0:Create(l_friendsbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v543
            }):Play();
            l_TweenService_0:Create(l_friendsbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v543
            }):Play();
            l_TweenService_0:Create(l_friendsbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v543
            }):Play();
        end);
        l_friendsbutton_0.InputEnded:connect(function(v574) --[[ Line: 3197 ]]
            -- upvalues: l_TweenService_0 (ref), l_friendsbutton_0 (copy), v543 (ref)
            if (v574.UserInputType == Enum.UserInputType.MouseButton1 or v574.UserInputType == Enum.UserInputType.Touch) and v574.UserInputState == Enum.UserInputState.End then
                l_TweenService_0:Create(l_friendsbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v543
                }):Play();
                l_TweenService_0:Create(l_friendsbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v543
                }):Play();
                l_TweenService_0:Create(l_friendsbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v543
                }):Play();
                l_TweenService_0:Create(l_friendsbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v543
                }):Play();
            end;
        end);
    end;
    if l_serversbutton_0 then
        l_serversbutton_0.MouseEnter:connect(function() --[[ Line: 3207 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), l_serversbutton_0 (copy), v546 (copy)
            if l_LocalPlayer_0.autospawn.Value then
                l_TweenService_0:Create(l_serversbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_serversbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_serversbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_serversbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v546
                }):Play();
            end;
        end);
        l_serversbutton_0.InputBegan:connect(function(v575) --[[ Line: 3215 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), l_serversbutton_0 (copy), v546 (copy)
            if v575.UserInputType == Enum.UserInputType.Touch and v575.UserInputState == Enum.UserInputState.Begin and l_LocalPlayer_0.autospawn.Value then
                l_TweenService_0:Create(l_serversbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_serversbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_serversbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v546
                }):Play();
                l_TweenService_0:Create(l_serversbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v546
                }):Play();
            end;
        end);
        l_serversbutton_0.MouseLeave:connect(function() --[[ Line: 3225 ]]
            -- upvalues: l_TweenService_0 (ref), l_serversbutton_0 (copy), v543 (ref)
            l_TweenService_0:Create(l_serversbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v543
            }):Play();
            l_TweenService_0:Create(l_serversbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v543
            }):Play();
            l_TweenService_0:Create(l_serversbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v543
            }):Play();
            l_TweenService_0:Create(l_serversbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v543
            }):Play();
        end);
        l_serversbutton_0.InputEnded:connect(function(v576) --[[ Line: 3231 ]]
            -- upvalues: l_TweenService_0 (ref), l_serversbutton_0 (copy), v543 (ref)
            if (v576.UserInputType == Enum.UserInputType.MouseButton1 or v576.UserInputType == Enum.UserInputType.Touch) and v576.UserInputState == Enum.UserInputState.End then
                l_TweenService_0:Create(l_serversbutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v543
                }):Play();
                l_TweenService_0:Create(l_serversbutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v543
                }):Play();
                l_TweenService_0:Create(l_serversbutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v543
                }):Play();
                l_TweenService_0:Create(l_serversbutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v543
                }):Play();
            end;
        end);
    end;
    if v541 then
        v541.MouseEnter:connect(function() --[[ Line: 3241 ]]
            -- upvalues: l_TweenService_0 (ref), v541 (ref), v547 (ref)
            l_TweenService_0:Create(v541.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v547
            }):Play();
            l_TweenService_0:Create(v541.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v547
            }):Play();
            l_TweenService_0:Create(v541.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v547
            }):Play();
            l_TweenService_0:Create(v541.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v547
            }):Play();
        end);
        v541.InputBegan:connect(function(v577) --[[ Line: 3247 ]]
            -- upvalues: l_TweenService_0 (ref), v541 (ref), v547 (ref)
            if v577.UserInputType == Enum.UserInputType.Touch and v577.UserInputState == Enum.UserInputState.Begin then
                l_TweenService_0:Create(v541.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v547
                }):Play();
                l_TweenService_0:Create(v541.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v547
                }):Play();
                l_TweenService_0:Create(v541.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v547
                }):Play();
                l_TweenService_0:Create(v541.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v547
                }):Play();
            end;
        end);
        v541.MouseLeave:connect(function() --[[ Line: 3255 ]]
            -- upvalues: l_TweenService_0 (ref), v541 (ref), v544 (ref)
            l_TweenService_0:Create(v541.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v544
            }):Play();
            l_TweenService_0:Create(v541.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v544
            }):Play();
            l_TweenService_0:Create(v541.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v544
            }):Play();
            l_TweenService_0:Create(v541.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v544
            }):Play();
        end);
        v541.InputEnded:connect(function(v578) --[[ Line: 3261 ]]
            -- upvalues: l_TweenService_0 (ref), v541 (ref), v544 (ref)
            if (v578.UserInputType == Enum.UserInputType.MouseButton1 or v578.UserInputType == Enum.UserInputType.Touch) and v578.UserInputState == Enum.UserInputState.End then
                l_TweenService_0:Create(v541.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v544
                }):Play();
                l_TweenService_0:Create(v541.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v544
                }):Play();
                l_TweenService_0:Create(v541.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v544
                }):Play();
                l_TweenService_0:Create(v541.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v544
                }):Play();
            end;
        end);
    end;
end;
HandleLockedBoard = function(v579, v580, _, v582) --[[ Line: 3271 ]] --[[ Name: HandleLockedBoard ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_MarketplaceService_0 (copy), l_TweenService_0 (copy), l_Level_0 (copy), l_boughtpro_0 (copy)
    local v583 = v579:clone();
    v583.Parent = v580;
    if v582 then
        return;
    else
        local l_purchasebutton_0 = v583:WaitForChild("purchasebutton");
        local l_BackgroundColor3_1 = l_purchasebutton_0.BackgroundColor3;
        local v586 = Color3.new(l_BackgroundColor3_1.r * 0.75, l_BackgroundColor3_1.g * 0.75, l_BackgroundColor3_1.b * 0.75);
        l_purchasebutton_0.MouseButton1Click:connect(function() --[[ Line: 3278 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_MarketplaceService_0 (ref)
            if l_LocalPlayer_0.autospawn.Value then
                l_MarketplaceService_0:PromptProductPurchase(l_LocalPlayer_0, 98790817);
            end;
        end);
        l_purchasebutton_0.MouseEnter:connect(function() --[[ Line: 3283 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), l_purchasebutton_0 (copy), v586 (copy)
            if l_LocalPlayer_0.autospawn.Value then
                l_TweenService_0:Create(l_purchasebutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v586
                }):Play();
                l_TweenService_0:Create(l_purchasebutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v586
                }):Play();
                l_TweenService_0:Create(l_purchasebutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v586
                }):Play();
                l_TweenService_0:Create(l_purchasebutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v586
                }):Play();
            end;
        end);
        l_purchasebutton_0.InputBegan:connect(function(v587) --[[ Line: 3291 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_TweenService_0 (ref), l_purchasebutton_0 (copy), v586 (copy)
            if v587.UserInputType == Enum.UserInputType.Touch and v587.UserInputState == Enum.UserInputState.Begin and l_LocalPlayer_0.autospawn.Value then
                l_TweenService_0:Create(l_purchasebutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v586
                }):Play();
                l_TweenService_0:Create(l_purchasebutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v586
                }):Play();
                l_TweenService_0:Create(l_purchasebutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = v586
                }):Play();
                l_TweenService_0:Create(l_purchasebutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = v586
                }):Play();
            end;
        end);
        l_purchasebutton_0.MouseLeave:connect(function() --[[ Line: 3301 ]]
            -- upvalues: l_TweenService_0 (ref), l_purchasebutton_0 (copy), l_BackgroundColor3_1 (copy)
            l_TweenService_0:Create(l_purchasebutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = l_BackgroundColor3_1
            }):Play();
            l_TweenService_0:Create(l_purchasebutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = l_BackgroundColor3_1
            }):Play();
            l_TweenService_0:Create(l_purchasebutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = l_BackgroundColor3_1
            }):Play();
            l_TweenService_0:Create(l_purchasebutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = l_BackgroundColor3_1
            }):Play();
        end);
        l_purchasebutton_0.InputEnded:connect(function(v588) --[[ Line: 3307 ]]
            -- upvalues: l_TweenService_0 (ref), l_purchasebutton_0 (copy), l_BackgroundColor3_1 (copy)
            if (v588.UserInputType == Enum.UserInputType.MouseButton1 or v588.UserInputType == Enum.UserInputType.Touch) and v588.UserInputState == Enum.UserInputState.End then
                l_TweenService_0:Create(l_purchasebutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = l_BackgroundColor3_1
                }):Play();
                l_TweenService_0:Create(l_purchasebutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = l_BackgroundColor3_1
                }):Play();
                l_TweenService_0:Create(l_purchasebutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    ImageColor3 = l_BackgroundColor3_1
                }):Play();
                l_TweenService_0:Create(l_purchasebutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundColor3 = l_BackgroundColor3_1
                }):Play();
            end;
        end);
        local v589 = false;
        local function _() --[[ Line: 3316 ]] --[[ Name: replaceaspro ]]
            -- upvalues: v583 (copy)
            v583:Destroy();
            HandleBoard(game.ReplicatedStorage.proserversu, workspace.Lobby.billboardpro.board, workspace.WorkspaceVals.bonusplace.Value);
        end;
        l_Level_0:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 3320 ]]
            -- upvalues: l_Level_0 (ref), v589 (ref), v583 (copy)
            if l_Level_0.Value >= 24 and v589 == false then
                v589 = true;
                v583:Destroy();
                HandleBoard(game.ReplicatedStorage.proserversu, workspace.Lobby.billboardpro.board, workspace.WorkspaceVals.bonusplace.Value);
            end;
        end);
        l_boughtpro_0:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 3326 ]]
            -- upvalues: v589 (ref), v583 (copy)
            if v589 == false then
                v589 = true;
                v583:Destroy();
                HandleBoard(game.ReplicatedStorage.proserversu, workspace.Lobby.billboardpro.board, workspace.WorkspaceVals.bonusplace.Value);
            end;
        end);
        return;
    end;
end;
coroutine.wrap(function() --[[ Line: 3333 ]]
    -- upvalues: l_Level_0 (copy), l_boughtpro_0 (copy)
    workspace.Lobby:WaitForChild("billboardpro");
    workspace.Lobby:WaitForChild("billboard36");
    if workspace.WorkspaceVals.china.Value == false and not workspace.WorkspaceVals.isparty.Value then
        if game.PlaceId == workspace.WorkspaceVals.bonusplace.Value then
            HandleBoard(game.ReplicatedStorage.normalservers, workspace.Lobby.billboardpro.board, workspace.WorkspaceVals.mainplace.Value);
            HandleBoard(game.ReplicatedStorage.largeservers, workspace.Lobby.billboard36.board, workspace.WorkspaceVals.place36.Value);
            return;
        elseif game.PlaceId == workspace.WorkspaceVals.place36.Value or game.PlaceId == workspace.WorkspaceVals.place72.Value then
            if l_Level_0.Value >= 24 or l_boughtpro_0.Value then
                HandleBoard(game.ReplicatedStorage.normalservers, workspace.Lobby.billboard36.board, workspace.WorkspaceVals.mainplace.Value);
                HandleBoard(game.ReplicatedStorage.proserversu, workspace.Lobby.billboardpro.board, workspace.WorkspaceVals.bonusplace.Value);
                return;
            else
                HandleBoard(game.ReplicatedStorage.normalservers, workspace.Lobby.billboard36.board, workspace.WorkspaceVals.mainplace.Value);
                HandleLockedBoard(game.ReplicatedStorage.proserversl, workspace.Lobby.billboardpro.board, workspace.WorkspaceVals.bonusplace.Value);
                return;
            end;
        elseif l_Level_0.Value >= 24 or l_boughtpro_0.Value then
            HandleBoard(game.ReplicatedStorage.largeservers, workspace.Lobby.billboard36.board, workspace.WorkspaceVals.place36.Value);
            HandleBoard(game.ReplicatedStorage.proserversu, workspace.Lobby.billboardpro.board, workspace.WorkspaceVals.bonusplace.Value);
            return;
        else
            HandleBoard(game.ReplicatedStorage.largeservers, workspace.Lobby.billboard36.board, workspace.WorkspaceVals.place36.Value);
            HandleLockedBoard(game.ReplicatedStorage.proserversl, workspace.Lobby.billboardpro.board, workspace.WorkspaceVals.bonusplace.Value);
        end;
    end;
end)();
local v591 = nil;
v591 = if workspace:WaitForChild("WorkspaceVals"):WaitForChild("is36").Value then v528:WaitForChild("LstoredChoices2") else v528:WaitForChild("storedChoices2");
local l_canpick_0 = l_LocalPlayer_0:WaitForChild("canpick");
local l_choosingm_0 = l_LocalPlayer_0:WaitForChild("choosingm");
local l_choosembutton_0 = workspace.Lobby.minigameboards.boarda.SurfaceGui.choosembutton;
local l_minigamequeue_0 = l_LocalPlayer_0.PlayerGui.FrontGui.minigamequeue;
local l_queuebutton_0 = workspace.Lobby.minigameboards.boarda.SurfaceGui.queuebutton;
local l_BackgroundColor3_2 = l_choosembutton_0.BackgroundColor3;
local v598 = Color3.new(l_BackgroundColor3_2.r * 0.75, l_BackgroundColor3_2.g * 0.75, l_BackgroundColor3_2.b * 0.75);
l_queuebutton_0.MouseButton1Click:Connect(function() --[[ Line: 3402 ]]
    -- upvalues: l_minigamequeue_0 (copy)
    if l_minigamequeue_0.Visible then
        l_minigamequeue_0.hidegui.Value = not l_minigamequeue_0.hidegui.Value;
    else
        l_minigamequeue_0.Visible = true;
    end;
    l_minigamequeue_0.LocalScript.Enabled = true;
end);
l_queuebutton_0.MouseEnter:Connect(function() --[[ Line: 3411 ]]
    -- upvalues: l_TweenService_0 (copy), l_queuebutton_0 (copy)
    l_TweenService_0:Create(l_queuebutton_0, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 0
    }):Play();
end);
l_queuebutton_0.MouseLeave:Connect(function() --[[ Line: 3415 ]]
    -- upvalues: l_TweenService_0 (copy), l_queuebutton_0 (copy)
    l_TweenService_0:Create(l_queuebutton_0, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 0.5
    }):Play();
end);
if game.PlaceId == 4968555438 and workspace.PrivateServerStuff.owner.Value == 0 and l_LocalPlayer_0.userId ~= 7568292 then
    l_choosembutton_0.Visible = false;
    workspace.Lobby.minigameboards.boarda.SurfaceGui:WaitForChild("mqueue").Position = UDim2.new(0.275, 0, 0.79, 0);
    l_queuebutton_0.Position = UDim2.new(l_queuebutton_0.Position.X.Scale, l_queuebutton_0.Position.X.Offset, 0.805, 0);
    l_queuebutton_0:GetPropertyChangedSignal("Position"):Connect(function() --[[ Line: 3424 ]]
        -- upvalues: l_queuebutton_0 (copy)
        l_queuebutton_0.Position = UDim2.new(l_queuebutton_0.Position.X.Scale, l_queuebutton_0.Position.X.Offset, 0.805, 0);
    end);
end;
l_choosembutton_0.MouseButton1Click:connect(function() --[[ Line: 3429 ]]
    -- upvalues: l_choosingm_0 (copy), l_LocalPlayer_0 (copy), l_canpick_0 (copy), v591 (ref), l_MarketplaceService_0 (copy)
    if workspace.WorkspaceVals.minigamelist.Value and l_choosingm_0.Value == false then
        local v599 = false;
        for _, v601 in pairs(game.ReplicatedStorage.freechoices:GetChildren()) do
            if v601.Value == l_LocalPlayer_0.userId then
                v599 = true;
            end;
        end;
        if workspace.PrivateServerStuff.owner.Value == l_LocalPlayer_0.userId and l_LocalPlayer_0.psp.Value then
            v599 = true;
        end;
        if l_canpick_0.Value or v599 or v591.Value > 0 then
            l_choosingm_0.Value = true;
            return;
        elseif workspace.WorkspaceVals.is36.Value then
            l_MarketplaceService_0:PromptProductPurchase(l_LocalPlayer_0, 51433191);
            return;
        else
            l_MarketplaceService_0:PromptProductPurchase(l_LocalPlayer_0, 25531455);
        end;
    end;
end);
l_choosembutton_0.MouseEnter:connect(function() --[[ Line: 3458 ]]
    -- upvalues: l_TweenService_0 (copy), l_choosembutton_0 (copy), v598 (copy)
    l_TweenService_0:Create(l_choosembutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = v598
    }):Play();
    l_TweenService_0:Create(l_choosembutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v598
    }):Play();
    l_TweenService_0:Create(l_choosembutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = v598
    }):Play();
    l_TweenService_0:Create(l_choosembutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v598
    }):Play();
end);
l_choosembutton_0.InputBegan:connect(function(v602) --[[ Line: 3464 ]]
    -- upvalues: l_TweenService_0 (copy), l_choosembutton_0 (copy), v598 (copy)
    if v602.UserInputType == Enum.UserInputType.Touch and v602.UserInputState == Enum.UserInputState.Begin then
        l_TweenService_0:Create(l_choosembutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = v598
        }):Play();
        l_TweenService_0:Create(l_choosembutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v598
        }):Play();
        l_TweenService_0:Create(l_choosembutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = v598
        }):Play();
        l_TweenService_0:Create(l_choosembutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v598
        }):Play();
    end;
end);
l_choosembutton_0.MouseLeave:connect(function() --[[ Line: 3472 ]]
    -- upvalues: l_TweenService_0 (copy), l_choosembutton_0 (copy), l_BackgroundColor3_2 (copy)
    l_TweenService_0:Create(l_choosembutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = l_BackgroundColor3_2
    }):Play();
    l_TweenService_0:Create(l_choosembutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_2
    }):Play();
    l_TweenService_0:Create(l_choosembutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = l_BackgroundColor3_2
    }):Play();
    l_TweenService_0:Create(l_choosembutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_2
    }):Play();
end);
l_choosembutton_0.InputEnded:connect(function(v603) --[[ Line: 3478 ]]
    -- upvalues: l_TweenService_0 (copy), l_choosembutton_0 (copy), l_BackgroundColor3_2 (copy)
    if (v603.UserInputType == Enum.UserInputType.MouseButton1 or v603.UserInputType == Enum.UserInputType.Touch) and v603.UserInputState == Enum.UserInputState.End then
        l_TweenService_0:Create(l_choosembutton_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_2
        }):Play();
        l_TweenService_0:Create(l_choosembutton_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_2
        }):Play();
        l_TweenService_0:Create(l_choosembutton_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_2
        }):Play();
        l_TweenService_0:Create(l_choosembutton_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_2
        }):Play();
    end;
end);
local l_bulkbutton_0 = workspace.Lobby.minigameboards.boarda.SurfaceGui.bulkbutton;
local l_BackgroundColor3_3 = l_bulkbutton_0.BackgroundColor3;
local v606 = Color3.new(l_BackgroundColor3_3.r * 0.75, l_BackgroundColor3_3.g * 0.75, l_BackgroundColor3_3.b * 0.75);
if l_Level_0.Value >= 20 or v528:WaitForChild("totalchoicesbought").Value >= 10 then
    l_bulkbutton_0.Visible = true;
else
    l_bulkbutton_0.Visible = false;
end;
if game.PlaceId == 4968555438 and workspace.PrivateServerStuff.owner.Value == 0 and l_LocalPlayer_0.userId ~= 7568292 then
    l_bulkbutton_0.Visible = false;
end;
l_bulkbutton_0.MouseButton1Click:Connect(function() --[[ Line: 3533 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_isntpc_0 (copy)
    l_LocalPlayer_0.PlayerGui.FrontGui.bulkchoices.LocalScript.Enabled = true;
    l_LocalPlayer_0.PlayerGui.FrontGui.bulkchoices.Visible = not l_LocalPlayer_0.PlayerGui.FrontGui.bulkchoices.Visible;
    if l_LocalPlayer_0.PlayerGui.FrontGui.bulkchoices.Visible and l_isntpc_0.Value then
        local v607 = string.split(l_LocalPlayer_0:WaitForChild("hidebackpack").Value, ",");
        v607[23] = "1";
        l_LocalPlayer_0.hidebackpack.Value = table.concat(v607, ",");
        return;
    else
        local v608 = string.split(l_LocalPlayer_0:WaitForChild("hidebackpack").Value, ",");
        v608[23] = "0";
        l_LocalPlayer_0.hidebackpack.Value = table.concat(v608, ",");
        return;
    end;
end);
l_bulkbutton_0.MouseEnter:connect(function() --[[ Line: 3546 ]]
    -- upvalues: l_TweenService_0 (copy), l_bulkbutton_0 (copy), v606 (copy)
    l_TweenService_0:Create(l_bulkbutton_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v606
    }):Play();
end);
l_bulkbutton_0.InputBegan:connect(function(v609) --[[ Line: 3549 ]]
    -- upvalues: l_TweenService_0 (copy), l_bulkbutton_0 (copy), v606 (copy)
    if v609.UserInputType == Enum.UserInputType.Touch and v609.UserInputState == Enum.UserInputState.Begin then
        l_TweenService_0:Create(l_bulkbutton_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v606
        }):Play();
    end;
end);
l_bulkbutton_0.MouseLeave:connect(function() --[[ Line: 3554 ]]
    -- upvalues: l_TweenService_0 (copy), l_bulkbutton_0 (copy), l_BackgroundColor3_3 (copy)
    l_TweenService_0:Create(l_bulkbutton_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_3
    }):Play();
end);
l_bulkbutton_0.InputEnded:connect(function(_) --[[ Line: 3557 ]]
    -- upvalues: l_TweenService_0 (copy), l_bulkbutton_0 (copy), l_BackgroundColor3_3 (copy)
    l_TweenService_0:Create(l_bulkbutton_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_3
    }):Play();
end);
if workspace.WorkspaceVals.isparty.Value == false and v528:WaitForChild("onboardingprogress").Value ~= "finished" and (l_Level_0.Value < 3 or v528.onboardingprogress.Value ~= "notstarted" or l_LocalPlayer_0.UserId == 7568292 or l_LocalPlayer_0.UserId == 2996287) then
    game.ReplicatedStorage:WaitForChild("onboard"):WaitForChild("board"):WaitForChild("SurfaceGui"):WaitForChild("claim");
    game.ReplicatedStorage.onboard.board.SurfaceGui:WaitForChild("reward");
    game.ReplicatedStorage.onboard.board.SurfaceGui:WaitForChild("goal");
    local v611 = game.ReplicatedStorage.onboard:Clone();
    local l_board_0 = v611:WaitForChild("board");
    v611.Parent = workspace.Lobby;
    l_board_0.SurfaceGui.claim.MouseButton1Click:Connect(function() --[[ Line: 3569 ]]
        workspace.REs.extraStuff:FireServer("claimonboardprize");
    end);
    local l_l_board_0_0 = l_board_0 --[[ copy: 69 -> 110 ]];
    l_board_0.SurfaceGui.claim.MouseEnter:Connect(function() --[[ Line: 3572 ]]
        -- upvalues: l_TweenService_0 (copy), l_l_board_0_0 (copy)
        l_TweenService_0:Create(l_l_board_0_0.SurfaceGui.claim, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = hovercolorsub
        }):Play();
    end);
    l_board_0.SurfaceGui.claim.MouseLeave:Connect(function() --[[ Line: 3575 ]]
        -- upvalues: l_TweenService_0 (copy), l_l_board_0_0 (copy)
        l_TweenService_0:Create(l_l_board_0_0.SurfaceGui.claim, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = bgcolorsub
        }):Play();
    end);
    local function v630() --[[ Line: 3579 ]] --[[ Name: UpdateOnboard ]]
        -- upvalues: v528 (copy), l_l_board_0_0 (copy), l_VariousFunctions_0 (copy)
        local v614 = nil;
        local v615 = nil;
        if v528.onboardingprogress.Value == "notstarted" then
            v614 = 1;
            v615 = 0;
        elseif v528.onboardingprogress.Value == "finished" then
            v614 = 0;
            v615 = 0;
            l_l_board_0_0.SurfaceGui.claim.Visible = false;
            l_l_board_0_0.SurfaceGui.reward.Visible = false;
            l_l_board_0_0.SurfaceGui.goal.Text = "Complete daily missions for more rewards!";
            l_l_board_0_0.SurfaceGui.goal.Visible = true;
        else
            v614 = tonumber((string.sub(v528.onboardingprogress.Value, 1, 1)));
            v615 = tonumber((string.sub(v528.onboardingprogress.Value, 3)));
        end;
        if v614 == 1 then
            if v528.totalplaytime.Value >= 600 then
                l_l_board_0_0.SurfaceGui.goal.Visible = false;
                l_l_board_0_0.SurfaceGui.claim.Visible = true;
                l_l_board_0_0.SurfaceGui.reward.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog["Cactus Cat"].pic.Value;
                for _, v617 in pairs(l_l_board_0_0.SurfaceGui.reward:GetChildren()) do
                    v617.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog["Cactus Cat"].pic.Value;
                end;
                l_l_board_0_0.SurfaceGui.reward.Visible = true;
                return;
            else
                l_l_board_0_0.SurfaceGui.claim.Visible = false;
                l_l_board_0_0.SurfaceGui.reward.Visible = false;
                l_l_board_0_0.SurfaceGui.goal.Text = "Earn a FREE pet in " .. l_VariousFunctions_0.SecondsToMinutes(600 - v528.totalplaytime.Value, true);
                l_l_board_0_0.SurfaceGui.goal.Visible = true;
                return;
            end;
        elseif v614 == 2 then
            if v615 >= 5 then
                l_l_board_0_0.SurfaceGui.goal.Visible = false;
                l_l_board_0_0.SurfaceGui.claim.Visible = true;
                l_l_board_0_0.SurfaceGui.reward.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog.Boomerang.pic.Value;
                for _, v619 in pairs(l_l_board_0_0.SurfaceGui.reward:GetChildren()) do
                    v619.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog.Boomerang.pic.Value;
                end;
                l_l_board_0_0.SurfaceGui.reward.Visible = true;
                return;
            else
                l_l_board_0_0.SurfaceGui.claim.Visible = false;
                l_l_board_0_0.SurfaceGui.reward.Visible = false;
                if v615 == 4 then
                    l_l_board_0_0.SurfaceGui.goal.Text = "Win 1 more minigame for a FREE gear";
                else
                    l_l_board_0_0.SurfaceGui.goal.Text = "Win " .. 5 - v615 .. " more minigames for a FREE gear";
                end;
                l_l_board_0_0.SurfaceGui.goal.Visible = true;
                return;
            end;
        elseif v614 == 3 then
            l_l_board_0_0.SurfaceGui.claim.Visible = false;
            l_l_board_0_0.SurfaceGui.reward.Visible = false;
            l_l_board_0_0.SurfaceGui.goal.Text = "New rewards in " .. l_VariousFunctions_0.SecondsToHours(v615 - workspace.WorkspaceVals.currentsecond.Value);
            l_l_board_0_0.SurfaceGui.goal.Visible = true;
            return;
        elseif v614 == 4 then
            if v615 >= 10 then
                l_l_board_0_0.SurfaceGui.goal.Visible = false;
                l_l_board_0_0.SurfaceGui.claim.Visible = true;
                l_l_board_0_0.SurfaceGui.reward.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog["Cool Dogs"].pic.Value;
                for _, v621 in pairs(l_l_board_0_0.SurfaceGui.reward:GetChildren()) do
                    v621.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog["Cool Dogs"].pic.Value;
                end;
                l_l_board_0_0.SurfaceGui.reward.Visible = true;
                return;
            else
                l_l_board_0_0.SurfaceGui.claim.Visible = false;
                l_l_board_0_0.SurfaceGui.reward.Visible = false;
                if v615 == 9 then
                    l_l_board_0_0.SurfaceGui.goal.Text = "Play 1 more minigame for a FREE effect";
                else
                    l_l_board_0_0.SurfaceGui.goal.Text = "Play " .. 10 - v615 .. " more minigames for a FREE effect";
                end;
                l_l_board_0_0.SurfaceGui.goal.Visible = true;
                return;
            end;
        elseif v614 == 5 then
            if v615 >= 1 then
                l_l_board_0_0.SurfaceGui.goal.Visible = false;
                l_l_board_0_0.SurfaceGui.claim.Visible = true;
                l_l_board_0_0.SurfaceGui.reward.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog["Bad Bird"].pic.Value;
                for _, v623 in pairs(l_l_board_0_0.SurfaceGui.reward:GetChildren()) do
                    v623.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog["Bad Bird"].pic.Value;
                end;
                l_l_board_0_0.SurfaceGui.reward.Visible = true;
                return;
            else
                l_l_board_0_0.SurfaceGui.claim.Visible = false;
                l_l_board_0_0.SurfaceGui.reward.Visible = false;
                l_l_board_0_0.SurfaceGui.goal.Text = "Invite a friend for a FREE pet";
                l_l_board_0_0.SurfaceGui.goal.Visible = true;
                return;
            end;
        elseif v614 == 6 then
            if v615 >= 1 then
                l_l_board_0_0.SurfaceGui.goal.Visible = false;
                l_l_board_0_0.SurfaceGui.claim.Visible = true;
                l_l_board_0_0.SurfaceGui.reward.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog.Reliable.pic.Value;
                for _, v625 in pairs(l_l_board_0_0.SurfaceGui.reward:GetChildren()) do
                    v625.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog.Reliable.pic.Value;
                end;
                l_l_board_0_0.SurfaceGui.reward.Visible = true;
                return;
            else
                l_l_board_0_0.SurfaceGui.claim.Visible = false;
                l_l_board_0_0.SurfaceGui.reward.Visible = false;
                l_l_board_0_0.SurfaceGui.goal.Text = "Win 3 minigames in a row for a FREE title";
                l_l_board_0_0.SurfaceGui.goal.Visible = true;
                return;
            end;
        elseif v614 == 7 then
            l_l_board_0_0.SurfaceGui.claim.Visible = false;
            l_l_board_0_0.SurfaceGui.reward.Visible = false;
            l_l_board_0_0.SurfaceGui.goal.Text = "New rewards in " .. l_VariousFunctions_0.SecondsToHours(v615 - workspace.WorkspaceVals.currentsecond.Value);
            l_l_board_0_0.SurfaceGui.goal.Visible = true;
            return;
        elseif v614 == 8 then
            if v615 >= 10 then
                l_l_board_0_0.SurfaceGui.goal.Visible = false;
                l_l_board_0_0.SurfaceGui.claim.Visible = true;
                l_l_board_0_0.SurfaceGui.reward.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog["Roman Candle"].pic.Value;
                for _, v627 in pairs(l_l_board_0_0.SurfaceGui.reward:GetChildren()) do
                    v627.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog["Roman Candle"].pic.Value;
                end;
                l_l_board_0_0.SurfaceGui.reward.Visible = true;
                return;
            else
                l_l_board_0_0.SurfaceGui.claim.Visible = false;
                l_l_board_0_0.SurfaceGui.reward.Visible = false;
                if v615 == 9 then
                    l_l_board_0_0.SurfaceGui.goal.Text = "Win 1 more minigame for a FREE gear";
                else
                    l_l_board_0_0.SurfaceGui.goal.Text = "Win " .. 10 - v615 .. " more minigames for a FREE gear";
                end;
                l_l_board_0_0.SurfaceGui.goal.Visible = true;
                return;
            end;
        else
            if v614 == 9 then
                if v615 >= 2 then
                    l_l_board_0_0.SurfaceGui.goal.Visible = false;
                    l_l_board_0_0.SurfaceGui.claim.Visible = true;
                    l_l_board_0_0.SurfaceGui.reward.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog.Muffins.pic.Value;
                    for _, v629 in pairs(l_l_board_0_0.SurfaceGui.reward:GetChildren()) do
                        v629.Image = "rbxassetid://" .. workspace.WorkspaceVals.catalog.Muffins.pic.Value;
                    end;
                    l_l_board_0_0.SurfaceGui.reward.Visible = true;
                    return;
                else
                    l_l_board_0_0.SurfaceGui.claim.Visible = false;
                    l_l_board_0_0.SurfaceGui.reward.Visible = false;
                    if v615 == 1 then
                        l_l_board_0_0.SurfaceGui.goal.Text = "Level up one more time for a FREE effect";
                    else
                        l_l_board_0_0.SurfaceGui.goal.Text = "Level up two more times for a FREE effect";
                    end;
                    l_l_board_0_0.SurfaceGui.goal.Visible = true;
                end;
            end;
            return;
        end;
    end;
    v528.onboardingprogress:GetPropertyChangedSignal("Value"):Connect(v630);
    v528:WaitForChild("totalplaytime"):GetPropertyChangedSignal("Value"):Connect(v630);
    v630();
    workspace.REs.extraStuff:FireServer("underlevel3");
    local l_CFrame_1 = l_board_0.CFrame;
    local v632 = {};
    for _, v634 in pairs(v611:GetDescendants()) do
        if v634:IsA("BasePart") and v634 ~= l_board_0 then
            v632[#v632 + 1] = {
                v634, 
                l_CFrame_1:ToObjectSpace(v634.CFrame)
            };
        end;
    end;
    local l_CFrameValue_0 = Instance.new("CFrameValue");
    l_CFrameValue_0.Value = l_CFrame_1;
    local l_l_board_0_1 = l_board_0 --[[ copy: 69 -> 111 ]];
    local l_l_CFrameValue_0_0 = l_CFrameValue_0 --[[ copy: 73 -> 112 ]];
    local l_v632_0 = v632 --[[ copy: 72 -> 113 ]];
    local function v641() --[[ Line: 3748 ]] --[[ Name: PositionBoard ]]
        -- upvalues: l_viewinground_0 (copy), l_l_board_0_1 (copy), l_l_CFrameValue_0_0 (copy), l_v632_0 (copy)
        if l_viewinground_0.Value == false then
            l_l_board_0_1.CFrame = l_l_CFrameValue_0_0.Value;
            for _, v640 in pairs(l_v632_0) do
                v640[1].CFrame = l_l_board_0_1.CFrame * v640[2];
            end;
        end;
    end;
    local l_l_CFrame_1_0 = l_CFrame_1 --[[ copy: 71 -> 114 ]];
    coroutine.wrap(function() --[[ Line: 3757 ]]
        -- upvalues: l_TweenService_0 (copy), l_l_CFrameValue_0_0 (copy), l_l_CFrame_1_0 (copy)
        while true do
            l_TweenService_0:Create(l_l_CFrameValue_0_0, TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Value = l_l_CFrame_1_0 + Vector3.new(0, 1, 0, 0)
            }):Play();
            wait(2.5);
            l_TweenService_0:Create(l_l_CFrameValue_0_0, TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Value = l_l_CFrame_1_0
            }):Play();
            wait(2.5);
        end;
    end)();
    l_RunService_0:BindToRenderStep("onboardstep", Enum.RenderPriority.Camera.Value, v641);
end;
local l_vendorstand_0 = workspace.Lobby.vendorstand;
for _, v645 in pairs(l_vendorstand_0.gamepasses.SurfaceGui1:GetChildren()) do
    v645.MouseButton1Click:connect(function() --[[ Line: 3771 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_MarketplaceService_0 (copy), v645 (copy)
        if l_LocalPlayer_0.autospawn.Value then
            l_MarketplaceService_0:PromptGamePassPurchase(l_LocalPlayer_0, workspace.WorkspaceVals.catalog[v645.Name].pid.Value);
        end;
    end);
    v645.MouseEnter:connect(function() --[[ Line: 3776 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v645 (copy)
        if l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(v645, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(0.75, 0.75, 0.75)
            }):Play();
        end;
    end);
    v645.InputBegan:connect(function(v646) --[[ Line: 3781 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v645 (copy)
        if v646.UserInputType == Enum.UserInputType.Touch and v646.UserInputState == Enum.UserInputState.Begin and l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(v645, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(0.75, 0.75, 0.75)
            }):Play();
        end;
    end);
    v645.MouseLeave:connect(function() --[[ Line: 3788 ]]
        -- upvalues: l_TweenService_0 (copy), v645 (copy)
        l_TweenService_0:Create(v645, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = Color3.new(1, 1, 1)
        }):Play();
    end);
    v645.InputEnded:connect(function(v647) --[[ Line: 3791 ]]
        -- upvalues: l_TweenService_0 (copy), v645 (copy)
        if (v647.UserInputType == Enum.UserInputType.MouseButton1 or v647.UserInputType == Enum.UserInputType.Touch) and v647.UserInputState == Enum.UserInputState.End then
            l_TweenService_0:Create(v645, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(1, 1, 1)
            }):Play();
        end;
    end);
end;
for _, v649 in pairs(l_vendorstand_0.gamepasses.SurfaceGui2:GetChildren()) do
    v649.MouseButton1Click:connect(function() --[[ Line: 3798 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_MarketplaceService_0 (copy), v649 (copy)
        if l_LocalPlayer_0.autospawn.Value then
            l_MarketplaceService_0:PromptGamePassPurchase(l_LocalPlayer_0, workspace.WorkspaceVals.catalog[v649.Name].pid.Value);
        end;
    end);
    v649.MouseEnter:connect(function() --[[ Line: 3803 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v649 (copy)
        if l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(v649, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(0.75, 0.75, 0.75)
            }):Play();
        end;
    end);
    v649.InputBegan:connect(function(v650) --[[ Line: 3808 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v649 (copy)
        if v650.UserInputType == Enum.UserInputType.Touch and v650.UserInputState == Enum.UserInputState.Begin and l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(v649, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(0.75, 0.75, 0.75)
            }):Play();
        end;
    end);
    v649.MouseLeave:connect(function() --[[ Line: 3815 ]]
        -- upvalues: l_TweenService_0 (copy), v649 (copy)
        l_TweenService_0:Create(v649, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = Color3.new(1, 1, 1)
        }):Play();
    end);
    v649.InputEnded:connect(function(v651) --[[ Line: 3818 ]]
        -- upvalues: l_TweenService_0 (copy), v649 (copy)
        if (v651.UserInputType == Enum.UserInputType.MouseButton1 or v651.UserInputType == Enum.UserInputType.Touch) and v651.UserInputState == Enum.UserInputState.End then
            l_TweenService_0:Create(v649, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(1, 1, 1)
            }):Play();
        end;
    end);
end;
for _, v653 in pairs(l_vendorstand_0.products.SurfaceGui1:GetChildren()) do
    v653.MouseButton1Click:connect(function() --[[ Line: 3825 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_MarketplaceService_0 (copy), v653 (copy)
        if l_LocalPlayer_0.autospawn.Value then
            l_MarketplaceService_0:PromptProductPurchase(l_LocalPlayer_0, workspace.WorkspaceVals.catalog[v653.Name].pid.Value);
        end;
    end);
    v653.MouseEnter:connect(function() --[[ Line: 3830 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v653 (copy), v598 (copy)
        if l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(v653.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v598
            }):Play();
            l_TweenService_0:Create(v653.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v598
            }):Play();
            l_TweenService_0:Create(v653.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v598
            }):Play();
            l_TweenService_0:Create(v653.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v598
            }):Play();
        end;
    end);
    v653.InputBegan:connect(function(v654) --[[ Line: 3838 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v653 (copy), v598 (copy)
        if v654.UserInputType == Enum.UserInputType.Touch and v654.UserInputState == Enum.UserInputState.Begin and l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(v653.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v598
            }):Play();
            l_TweenService_0:Create(v653.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v598
            }):Play();
            l_TweenService_0:Create(v653.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v598
            }):Play();
            l_TweenService_0:Create(v653.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v598
            }):Play();
        end;
    end);
    v653.MouseLeave:connect(function() --[[ Line: 3848 ]]
        -- upvalues: l_TweenService_0 (copy), v653 (copy), l_BackgroundColor3_2 (copy)
        l_TweenService_0:Create(v653.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_2
        }):Play();
        l_TweenService_0:Create(v653.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_2
        }):Play();
        l_TweenService_0:Create(v653.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_2
        }):Play();
        l_TweenService_0:Create(v653.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_2
        }):Play();
    end);
    v653.InputEnded:connect(function(v655) --[[ Line: 3854 ]]
        -- upvalues: l_TweenService_0 (copy), v653 (copy), l_BackgroundColor3_2 (copy)
        if (v655.UserInputType == Enum.UserInputType.MouseButton1 or v655.UserInputType == Enum.UserInputType.Touch) and v655.UserInputState == Enum.UserInputState.End then
            l_TweenService_0:Create(v653.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = l_BackgroundColor3_2
            }):Play();
            l_TweenService_0:Create(v653.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = l_BackgroundColor3_2
            }):Play();
            l_TweenService_0:Create(v653.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = l_BackgroundColor3_2
            }):Play();
            l_TweenService_0:Create(v653.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = l_BackgroundColor3_2
            }):Play();
        end;
    end);
end;
for _, v657 in pairs(l_vendorstand_0.products.SurfaceGui2:GetChildren()) do
    v657.MouseButton1Click:connect(function() --[[ Line: 3864 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_MarketplaceService_0 (copy), v657 (copy)
        if l_LocalPlayer_0.autospawn.Value then
            l_MarketplaceService_0:PromptProductPurchase(l_LocalPlayer_0, workspace.WorkspaceVals.catalog[v657.Name].pid.Value);
        end;
    end);
    v657.MouseEnter:connect(function() --[[ Line: 3869 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v657 (copy), v598 (copy)
        if l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(v657.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v598
            }):Play();
            l_TweenService_0:Create(v657.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v598
            }):Play();
            l_TweenService_0:Create(v657.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v598
            }):Play();
            l_TweenService_0:Create(v657.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v598
            }):Play();
        end;
    end);
    v657.InputBegan:connect(function(v658) --[[ Line: 3877 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v657 (copy), v598 (copy)
        if v658.UserInputType == Enum.UserInputType.Touch and v658.UserInputState == Enum.UserInputState.Begin and l_LocalPlayer_0.autospawn.Value then
            l_TweenService_0:Create(v657.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v598
            }):Play();
            l_TweenService_0:Create(v657.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v598
            }):Play();
            l_TweenService_0:Create(v657.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = v598
            }):Play();
            l_TweenService_0:Create(v657.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v598
            }):Play();
        end;
    end);
    v657.MouseLeave:connect(function() --[[ Line: 3887 ]]
        -- upvalues: l_TweenService_0 (copy), v657 (copy), l_BackgroundColor3_2 (copy)
        l_TweenService_0:Create(v657.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_2
        }):Play();
        l_TweenService_0:Create(v657.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_2
        }):Play();
        l_TweenService_0:Create(v657.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_2
        }):Play();
        l_TweenService_0:Create(v657.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_2
        }):Play();
    end);
    v657.InputEnded:connect(function(v659) --[[ Line: 3893 ]]
        -- upvalues: l_TweenService_0 (copy), v657 (copy), l_BackgroundColor3_2 (copy)
        if (v659.UserInputType == Enum.UserInputType.MouseButton1 or v659.UserInputType == Enum.UserInputType.Touch) and v659.UserInputState == Enum.UserInputState.End then
            l_TweenService_0:Create(v657.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = l_BackgroundColor3_2
            }):Play();
            l_TweenService_0:Create(v657.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = l_BackgroundColor3_2
            }):Play();
            l_TweenService_0:Create(v657.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageColor3 = l_BackgroundColor3_2
            }):Play();
            l_TweenService_0:Create(v657.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = l_BackgroundColor3_2
            }):Play();
        end;
    end);
end;
local l_gumballmachine_0 = game.ReplicatedStorage:WaitForChild("gumballmachine");
local v661 = false;
local v662 = 0;
l_gumballmachine_0:WaitForChild("interact"):WaitForChild("ProximityPrompt").Triggered:Connect(function() --[[ Line: 3907 ]]
    workspace.REs.extraStuff:FireServer("watchad2");
end);
local function v669() --[[ Line: 3911 ]] --[[ Name: CheckForAds ]]
    -- upvalues: l_AdService_0 (copy)
    local v663 = false;
    local v664 = {
        Enum.AdAvailabilityResult.PlayerIneligible, 
        Enum.AdAvailabilityResult.DeviceIneligible, 
        Enum.AdAvailabilityResult.PublisherIneligible, 
        Enum.AdAvailabilityResult.ExperienceIneligible
    };
    local l_status_1, l_result_1 = pcall(function() --[[ Line: 3921 ]]
        -- upvalues: l_AdService_0 (ref)
        return l_AdService_0:GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo);
    end);
    if l_status_1 and l_result_1.AdAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable then
        v663 = true;
    end;
    for _, v668 in ipairs(v664) do
        if l_result_1.AdAvailabilityResult == v668 then
            v663 = false;
        end;
    end;
    return v663;
end;
local function v673() --[[ Line: 3938 ]] --[[ Name: AttemptToGumball ]]
    -- upvalues: l_gumballmachine_0 (copy), v661 (ref), v669 (copy), l_vendorstand_0 (copy), l_Debris_0 (copy)
    if l_gumballmachine_0.Parent ~= workspace.Lobby and v661 == false then
        v661 = true;
        if v669() then
            l_vendorstand_0.Parent = game.ReplicatedStorage;
            l_gumballmachine_0.Parent = workspace.Lobby;
            for _, v671 in pairs(game.ReplicatedStorage.minigamestuff.BiggerAppearParticles:GetChildren()) do
                local v672 = v671:clone();
                v672.Parent = l_gumballmachine_0.main;
                v672:Emit(v672.Rate);
                l_Debris_0:AddItem(v672, 5);
            end;
        end;
        v661 = false;
    end;
end;
game.ReplicatedStorage:WaitForChild("refreshads").OnClientEvent:Connect(function() --[[ Line: 3956 ]]
    -- upvalues: l_gumballmachine_0 (copy), l_vendorstand_0 (copy), l_Debris_0 (copy), v673 (copy)
    if l_gumballmachine_0.Parent == workspace.Lobby then
        l_gumballmachine_0.Parent = game.ReplicatedStorage;
        l_vendorstand_0.Parent = workspace.Lobby;
        for _, v675 in pairs(game.ReplicatedStorage.minigamestuff.BiggerAppearParticles:GetChildren()) do
            local v676 = v675:clone();
            v676.Parent = l_vendorstand_0.gamepasses;
            v676:Emit(v676.Rate);
            l_Debris_0:AddItem(v676, 5);
        end;
        v673();
    end;
end);
coroutine.wrap(function() --[[ Line: 3970 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v673 (copy), v662 (ref)
    wait(1);
    while true do
        if l_LocalPlayer_0:WaitForChild("autospawn").Value == false then
            wait(1);
        else
            while true do
                v673();
                if v662 < 5 then
                    v662 = v662 + 1;
                    wait(10);
                else
                    wait(60);
                end;
            end;
        end;
    end;
end)();
local function _(v677, v678, v679) --[[ Line: 4010 ]] --[[ Name: lerp ]]
    return v677 + (v678 - v677) * v679;
end;
local function _(v681, v682, v683, v684) --[[ Line: 4014 ]] --[[ Name: quadBezier ]]
    return (1 - v681) ^ 2 * v682 + 2 * (1 - v681) * v681 * v683 + v681 ^ 2 * v684;
end;
local v686 = true;
local v687 = nil;
local function _(v688) --[[ Line: 4019 ]] --[[ Name: HandleCannon ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_inround_0 (copy), v686 (ref), v687 (ref), v418 (ref), l_CurrentCamera_0 (copy), l_RunService_0 (copy), l_TweenService_0 (copy)
    v688.enter.Touched:connect(function(v689) --[[ Line: 4020 ]]
        -- upvalues: l_LocalPlayer_0 (ref), l_inround_0 (ref), v686 (ref), v687 (ref), v418 (ref), l_CurrentCamera_0 (ref), v688 (copy), l_RunService_0 (ref), l_TweenService_0 (ref)
        local l_Humanoid_7 = v689.Parent:FindFirstChild("Humanoid");
        if not l_Humanoid_7 then
            return;
        else
            local l_HumanoidRootPart_3 = l_Humanoid_7.Parent:FindFirstChild("HumanoidRootPart");
            if l_Humanoid_7 and l_HumanoidRootPart_3 and l_Humanoid_7.Health > 0 and l_Humanoid_7.Parent.Name == l_LocalPlayer_0.Name and l_inround_0.Value == false and v686 then
                v686 = false;
                local l_Animation_18 = Instance.new("Animation");
                if l_Humanoid_7.RigType == Enum.HumanoidRigType.R15 then
                    l_Animation_18.AnimationId = "rbxassetid://15305785261";
                else
                    l_Animation_18.AnimationId = "rbxassetid://15305787898";
                end;
                v687 = l_Humanoid_7:LoadAnimation(l_Animation_18);
                v418 = true;
                l_Humanoid_7.PlatformStand = true;
                l_CurrentCamera_0.CameraType = Enum.CameraType.Scriptable;
                l_HumanoidRootPart_3.CFrame = v688.barrel.CFrame;
                local l_NumberValue_1 = Instance.new("NumberValue");
                local v694 = {
                    {
                        nil, 
                        l_CurrentCamera_0.CFrame
                    }, 
                    {
                        nil, 
                        v688.barrel.CFrame * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.new(0, 0, 8)
                    }, 
                    {
                        nil, 
                        v688.barrel.CFrame * CFrame.Angles(0, 4.014257279586958, 0.08726646259971647) * CFrame.new(0, 0, 12)
                    }, 
                    {
                        l_HumanoidRootPart_3, 
                        CFrame.Angles(1.7453292519943295, 0.17453292519943295, 0.17453292519943295) * CFrame.new(0, 0, 15)
                    }, 
                    {
                        l_HumanoidRootPart_3, 
                        CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(0, 1, 10)
                    }
                };
                local v695 = {
                    Instance.new("NumberValue"), 
                    Instance.new("NumberValue"), 
                    Instance.new("NumberValue"), 
                    Instance.new("NumberValue"), 
                    Instance.new("NumberValue")
                };
                local function v706() --[[ Line: 4052 ]] --[[ Name: UpdateCharacterCF ]]
                    -- upvalues: l_inround_0 (ref), l_Humanoid_7 (copy), l_LocalPlayer_0 (ref), l_HumanoidRootPart_3 (copy), v688 (ref), l_NumberValue_1 (copy)
                    if l_inround_0.Value == false and l_Humanoid_7.Parent and l_Humanoid_7.Health > 0 and (l_LocalPlayer_0.playing.Value == false or workspace.WorkspaceVals.notification.Value ~= "Teleporting players in 1 second") and l_inround_0.Value == false then
                        local l_l_HumanoidRootPart_3_0 = l_HumanoidRootPart_3;
                        local v697 = v688.barrel.CFrame - v688.barrel.Position;
                        local l_Value_3 = l_NumberValue_1.Value;
                        local l_X_2 = v688.barrel.Position.X;
                        local l_X_3 = v688.mid.Position.X;
                        local l_X_4 = v688.target.Position.X;
                        local v702 = (1 - l_Value_3) ^ 2 * l_X_2 + 2 * (1 - l_Value_3) * l_Value_3 * l_X_3 + l_Value_3 ^ 2 * l_X_4;
                        l_X_2 = l_NumberValue_1.Value;
                        l_X_3 = v688.barrel.Position.Y;
                        l_X_4 = v688.mid.Position.Y;
                        local l_Y_0 = v688.target.Position.Y;
                        l_Value_3 = (1 - l_X_2) ^ 2 * l_X_3 + 2 * (1 - l_X_2) * l_X_2 * l_X_4 + l_X_2 ^ 2 * l_Y_0;
                        l_X_3 = l_NumberValue_1.Value;
                        l_X_4 = v688.barrel.Position.Z;
                        l_Y_0 = v688.mid.Position.Z;
                        local l_Z_0 = v688.target.Position.Z;
                        local v705 = v697 + Vector3.new(v702, l_Value_3, (1 - l_X_3) ^ 2 * l_X_4 + 2 * (1 - l_X_3) * l_X_3 * l_Y_0 + l_X_3 ^ 2 * l_Z_0);
                        v697 = CFrame.Angles;
                        l_Value_3 = -90;
                        l_X_3 = v688.target.Orientation.X - v688.mid.Orientation.X;
                        l_X_4 = l_NumberValue_1.Value;
                        l_l_HumanoidRootPart_3_0.CFrame = v705 * v697(math.rad(l_Value_3 + (0 + (l_X_3 - 0) * l_X_4)), 0, 0);
                        l_HumanoidRootPart_3.Velocity = Vector3.new(0, 0, 0, 0);
                        l_HumanoidRootPart_3.RotVelocity = Vector3.new(0, 0, 0, 0);
                    end;
                end;
                local function v710() --[[ Line: 4059 ]] --[[ Name: UpdateCameraCF ]]
                    -- upvalues: l_inround_0 (ref), l_Humanoid_7 (copy), l_LocalPlayer_0 (ref), v694 (copy), v695 (copy), l_CurrentCamera_0 (ref)
                    if l_inround_0.Value == false and l_Humanoid_7.Parent and l_Humanoid_7.Health > 0 and (l_LocalPlayer_0.playing.Value == false or workspace.WorkspaceVals.notification.Value ~= "Teleporting players in 1 second") and l_inround_0.Value == false then
                        local v707 = CFrame.new();
                        for v708, v709 in pairs(v694) do
                            if v709[1] then
                                v707 = v707:lerp(v709[1].CFrame * v709[2], v695[v708].Value);
                            else
                                v707 = v707:lerp(v709[2], v695[v708].Value);
                            end;
                        end;
                        l_CurrentCamera_0.CFrame = v707;
                    end;
                end;
                v695[1].Value = 1;
                l_RunService_0:BindToRenderStep("CannonArc", Enum.RenderPriority.Camera.Value, v706);
                l_RunService_0:BindToRenderStep("CameraMovement", Enum.RenderPriority.Camera.Value, v710);
                l_TweenService_0:Create(v695[2], TweenInfo.new(2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Value = 1
                }):Play();
                local v711 = v688.barrel.fuse:clone();
                v711.Name = "nsound";
                v711.Parent = v688.barrel;
                v711:Play();
                wait(2);
                l_TweenService_0:Create(v695[3], TweenInfo.new(2, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
                    Value = 1
                }):Play();
                wait(1);
                v711:Stop();
                if l_inround_0.Value == false and l_Humanoid_7.Parent and l_Humanoid_7.Health > 0 and (l_LocalPlayer_0.playing.Value == false or workspace.WorkspaceVals.notification.Value ~= "Teleporting players in 1 second") and l_inround_0.Value == false then
                    local v712 = v688.barrel.fire:clone();
                    v712.Name = "nsound";
                    v712.Parent = v688.barrel;
                    v712:Play();
                    local l_Explosion_0 = Instance.new("Explosion");
                    l_Explosion_0.BlastPressure = 0;
                    l_Explosion_0.BlastRadius = 0;
                    l_Explosion_0.Position = v688.barrel.Position;
                    l_Explosion_0.Parent = workspace;
                    local l_PointLight_0 = Instance.new("PointLight");
                    l_PointLight_0.Color = Color3.fromRGB(255, 216, 115);
                    l_PointLight_0.Brightness = 2;
                    l_PointLight_0.Range = 20;
                    l_PointLight_0.Parent = v688.barrel;
                    l_TweenService_0:Create(l_PointLight_0, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();
                    v687:Play();
                    l_TweenService_0:Create(v695[4], TweenInfo.new(1.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                        Value = 1
                    }):Play();
                    l_TweenService_0:Create(v695[5], TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Value = 1
                    }):Play();
                    l_TweenService_0:Create(l_NumberValue_1, TweenInfo.new(1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Value = 1
                    }):Play();
                    l_TweenService_0:Create(l_CurrentCamera_0, TweenInfo.new(0.03, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        FieldOfView = 90
                    }):Play();
                    if l_LocalPlayer_0.badges.Cannoneer.Value == false then
                        workspace.REs.foundSecret:FireServer("cannoneer");
                    end;
                    wait(0.03);
                    l_TweenService_0:Create(l_CurrentCamera_0, TweenInfo.new(1.47, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        FieldOfView = 70
                    }):Play();
                    wait(1.47);
                    l_PointLight_0:Destroy();
                    v712:Destroy();
                end;
                v711:Destroy();
                l_RunService_0:UnbindFromRenderStep("CannonArc");
                l_RunService_0:UnbindFromRenderStep("CameraMovement");
                v687:Stop();
                v687 = nil;
                if l_inround_0.Value == false and l_Humanoid_7.Parent and l_Humanoid_7.Health > 0 and (l_LocalPlayer_0.playing.Value == false or workspace.WorkspaceVals.notification.Value ~= "Teleporting players in 1 second") and l_inround_0.Value == false then
                    l_HumanoidRootPart_3.CFrame = CFrame.new(l_HumanoidRootPart_3.Position) * CFrame.Angles(0, math.rad(v688.barrel.Orientation.Y), 0);
                    l_CurrentCamera_0.CameraType = Enum.CameraType.Custom;
                end;
                l_HumanoidRootPart_3.Velocity = Vector3.new(0, 0, 0, 0);
                l_HumanoidRootPart_3.RotVelocity = Vector3.new(0, 0, 0, 0);
                l_Humanoid_7.PlatformStand = false;
                if l_inround_0.Value and workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value) and workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value).isccam.Value == false or l_inround_0.Value == false then
                    l_CurrentCamera_0.CameraType = Enum.CameraType.Custom;
                end;
                v418 = false;
                v686 = true;
            end;
            return;
        end;
    end);
end;
local l_cannon_0 = workspace.Lobby:WaitForChild("cannon");
local l_l_cannon_0_0 = l_cannon_0 --[[ copy: 79 -> 109 ]];
l_cannon_0.enter.Touched:connect(function(v718) --[[ Line: 4020 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_inround_0 (copy), v686 (ref), v687 (ref), v418 (ref), l_CurrentCamera_0 (copy), l_l_cannon_0_0 (copy), l_RunService_0 (copy), l_TweenService_0 (copy)
    local l_Humanoid_8 = v718.Parent:FindFirstChild("Humanoid");
    if not l_Humanoid_8 then
        return;
    else
        local l_HumanoidRootPart_4 = l_Humanoid_8.Parent:FindFirstChild("HumanoidRootPart");
        if l_Humanoid_8 and l_HumanoidRootPart_4 and l_Humanoid_8.Health > 0 and l_Humanoid_8.Parent.Name == l_LocalPlayer_0.Name and l_inround_0.Value == false and v686 then
            v686 = false;
            local l_Animation_19 = Instance.new("Animation");
            if l_Humanoid_8.RigType == Enum.HumanoidRigType.R15 then
                l_Animation_19.AnimationId = "rbxassetid://15305785261";
            else
                l_Animation_19.AnimationId = "rbxassetid://15305787898";
            end;
            v687 = l_Humanoid_8:LoadAnimation(l_Animation_19);
            v418 = true;
            l_Humanoid_8.PlatformStand = true;
            l_CurrentCamera_0.CameraType = Enum.CameraType.Scriptable;
            l_HumanoidRootPart_4.CFrame = l_l_cannon_0_0.barrel.CFrame;
            local l_NumberValue_2 = Instance.new("NumberValue");
            local v723 = {
                {
                    nil, 
                    l_CurrentCamera_0.CFrame
                }, 
                {
                    nil, 
                    l_l_cannon_0_0.barrel.CFrame * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.new(0, 0, 8)
                }, 
                {
                    nil, 
                    l_l_cannon_0_0.barrel.CFrame * CFrame.Angles(0, 4.014257279586958, 0.08726646259971647) * CFrame.new(0, 0, 12)
                }, 
                {
                    l_HumanoidRootPart_4, 
                    CFrame.Angles(1.7453292519943295, 0.17453292519943295, 0.17453292519943295) * CFrame.new(0, 0, 15)
                }, 
                {
                    l_HumanoidRootPart_4, 
                    CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(0, 1, 10)
                }
            };
            local v724 = {
                Instance.new("NumberValue"), 
                Instance.new("NumberValue"), 
                Instance.new("NumberValue"), 
                Instance.new("NumberValue"), 
                Instance.new("NumberValue")
            };
            local function v735() --[[ Line: 4052 ]] --[[ Name: UpdateCharacterCF ]]
                -- upvalues: l_inround_0 (ref), l_Humanoid_8 (copy), l_LocalPlayer_0 (ref), l_HumanoidRootPart_4 (copy), l_l_cannon_0_0 (ref), l_NumberValue_2 (copy)
                if l_inround_0.Value == false and l_Humanoid_8.Parent and l_Humanoid_8.Health > 0 and (l_LocalPlayer_0.playing.Value == false or workspace.WorkspaceVals.notification.Value ~= "Teleporting players in 1 second") and l_inround_0.Value == false then
                    local l_l_HumanoidRootPart_4_0 = l_HumanoidRootPart_4;
                    local v726 = l_l_cannon_0_0.barrel.CFrame - l_l_cannon_0_0.barrel.Position;
                    local l_Value_4 = l_NumberValue_2.Value;
                    local l_X_5 = l_l_cannon_0_0.barrel.Position.X;
                    local l_X_6 = l_l_cannon_0_0.mid.Position.X;
                    local l_X_7 = l_l_cannon_0_0.target.Position.X;
                    local v731 = (1 - l_Value_4) ^ 2 * l_X_5 + 2 * (1 - l_Value_4) * l_Value_4 * l_X_6 + l_Value_4 ^ 2 * l_X_7;
                    l_X_5 = l_NumberValue_2.Value;
                    l_X_6 = l_l_cannon_0_0.barrel.Position.Y;
                    l_X_7 = l_l_cannon_0_0.mid.Position.Y;
                    local l_Y_1 = l_l_cannon_0_0.target.Position.Y;
                    l_Value_4 = (1 - l_X_5) ^ 2 * l_X_6 + 2 * (1 - l_X_5) * l_X_5 * l_X_7 + l_X_5 ^ 2 * l_Y_1;
                    l_X_6 = l_NumberValue_2.Value;
                    l_X_7 = l_l_cannon_0_0.barrel.Position.Z;
                    l_Y_1 = l_l_cannon_0_0.mid.Position.Z;
                    local l_Z_1 = l_l_cannon_0_0.target.Position.Z;
                    local v734 = v726 + Vector3.new(v731, l_Value_4, (1 - l_X_6) ^ 2 * l_X_7 + 2 * (1 - l_X_6) * l_X_6 * l_Y_1 + l_X_6 ^ 2 * l_Z_1);
                    v726 = CFrame.Angles;
                    l_Value_4 = -90;
                    l_X_6 = l_l_cannon_0_0.target.Orientation.X - l_l_cannon_0_0.mid.Orientation.X;
                    l_X_7 = l_NumberValue_2.Value;
                    l_l_HumanoidRootPart_4_0.CFrame = v734 * v726(math.rad(l_Value_4 + (0 + (l_X_6 - 0) * l_X_7)), 0, 0);
                    l_HumanoidRootPart_4.Velocity = Vector3.new(0, 0, 0, 0);
                    l_HumanoidRootPart_4.RotVelocity = Vector3.new(0, 0, 0, 0);
                end;
            end;
            local function v739() --[[ Line: 4059 ]] --[[ Name: UpdateCameraCF ]]
                -- upvalues: l_inround_0 (ref), l_Humanoid_8 (copy), l_LocalPlayer_0 (ref), v723 (copy), v724 (copy), l_CurrentCamera_0 (ref)
                if l_inround_0.Value == false and l_Humanoid_8.Parent and l_Humanoid_8.Health > 0 and (l_LocalPlayer_0.playing.Value == false or workspace.WorkspaceVals.notification.Value ~= "Teleporting players in 1 second") and l_inround_0.Value == false then
                    local v736 = CFrame.new();
                    for v737, v738 in pairs(v723) do
                        if v738[1] then
                            v736 = v736:lerp(v738[1].CFrame * v738[2], v724[v737].Value);
                        else
                            v736 = v736:lerp(v738[2], v724[v737].Value);
                        end;
                    end;
                    l_CurrentCamera_0.CFrame = v736;
                end;
            end;
            v724[1].Value = 1;
            l_RunService_0:BindToRenderStep("CannonArc", Enum.RenderPriority.Camera.Value, v735);
            l_RunService_0:BindToRenderStep("CameraMovement", Enum.RenderPriority.Camera.Value, v739);
            l_TweenService_0:Create(v724[2], TweenInfo.new(2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Value = 1
            }):Play();
            local v740 = l_l_cannon_0_0.barrel.fuse:clone();
            v740.Name = "nsound";
            v740.Parent = l_l_cannon_0_0.barrel;
            v740:Play();
            wait(2);
            l_TweenService_0:Create(v724[3], TweenInfo.new(2, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
                Value = 1
            }):Play();
            wait(1);
            v740:Stop();
            if l_inround_0.Value == false and l_Humanoid_8.Parent and l_Humanoid_8.Health > 0 and (l_LocalPlayer_0.playing.Value == false or workspace.WorkspaceVals.notification.Value ~= "Teleporting players in 1 second") and l_inround_0.Value == false then
                local v741 = l_l_cannon_0_0.barrel.fire:clone();
                v741.Name = "nsound";
                v741.Parent = l_l_cannon_0_0.barrel;
                v741:Play();
                local l_Explosion_1 = Instance.new("Explosion");
                l_Explosion_1.BlastPressure = 0;
                l_Explosion_1.BlastRadius = 0;
                l_Explosion_1.Position = l_l_cannon_0_0.barrel.Position;
                l_Explosion_1.Parent = workspace;
                local l_PointLight_1 = Instance.new("PointLight");
                l_PointLight_1.Color = Color3.fromRGB(255, 216, 115);
                l_PointLight_1.Brightness = 2;
                l_PointLight_1.Range = 20;
                l_PointLight_1.Parent = l_l_cannon_0_0.barrel;
                l_TweenService_0:Create(l_PointLight_1, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Brightness = 0
                }):Play();
                v687:Play();
                l_TweenService_0:Create(v724[4], TweenInfo.new(1.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Value = 1
                }):Play();
                l_TweenService_0:Create(v724[5], TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Value = 1
                }):Play();
                l_TweenService_0:Create(l_NumberValue_2, TweenInfo.new(1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Value = 1
                }):Play();
                l_TweenService_0:Create(l_CurrentCamera_0, TweenInfo.new(0.03, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    FieldOfView = 90
                }):Play();
                if l_LocalPlayer_0.badges.Cannoneer.Value == false then
                    workspace.REs.foundSecret:FireServer("cannoneer");
                end;
                wait(0.03);
                l_TweenService_0:Create(l_CurrentCamera_0, TweenInfo.new(1.47, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    FieldOfView = 70
                }):Play();
                wait(1.47);
                l_PointLight_1:Destroy();
                v741:Destroy();
            end;
            v740:Destroy();
            l_RunService_0:UnbindFromRenderStep("CannonArc");
            l_RunService_0:UnbindFromRenderStep("CameraMovement");
            v687:Stop();
            v687 = nil;
            if l_inround_0.Value == false and l_Humanoid_8.Parent and l_Humanoid_8.Health > 0 and (l_LocalPlayer_0.playing.Value == false or workspace.WorkspaceVals.notification.Value ~= "Teleporting players in 1 second") and l_inround_0.Value == false then
                l_HumanoidRootPart_4.CFrame = CFrame.new(l_HumanoidRootPart_4.Position) * CFrame.Angles(0, math.rad(l_l_cannon_0_0.barrel.Orientation.Y), 0);
                l_CurrentCamera_0.CameraType = Enum.CameraType.Custom;
            end;
            l_HumanoidRootPart_4.Velocity = Vector3.new(0, 0, 0, 0);
            l_HumanoidRootPart_4.RotVelocity = Vector3.new(0, 0, 0, 0);
            l_Humanoid_8.PlatformStand = false;
            if l_inround_0.Value and workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value) and workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value).isccam.Value == false or l_inround_0.Value == false then
                l_CurrentCamera_0.CameraType = Enum.CameraType.Custom;
            end;
            v418 = false;
            v686 = true;
        end;
        return;
    end;
end);
l_cannon_0 = nil;
l_inround_0:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 4136 ]]
    -- upvalues: l_inround_0 (copy), v418 (ref), l_CurrentCamera_0 (copy), v687 (ref), l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v417 (copy)
    if l_inround_0.Value then
        if v418 then
            if workspace.WorkspaceVals.ccam.Value == false then
                l_CurrentCamera_0.CameraType = Enum.CameraType.Custom;
            end;
            if v687 then
                v687:Stop();
            end;
            l_LocalPlayer_0.Character.Humanoid.PlatformStand = false;
            l_TweenService_0:Create(l_CurrentCamera_0, TweenInfo.new(0), {
                FieldOfView = 70
            }):Play();
        end;
    elseif l_inround_0.Value == false then
        if l_LocalPlayer_0.PlayerGui:FindFirstChild("ShipGui") then
            l_LocalPlayer_0.PlayerGui.ShipGui.Enabled = false;
        end;
        if (workspace:FindFirstChild("Flee the Facility") or workspace:FindFirstChild("Backforth Dash")) and l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
            l_LocalPlayer_0.Character.Humanoid.Health = l_LocalPlayer_0.Character.Humanoid.MaxHealth;
        end;
    end;
    v417();
    wait();
    if workspace.WorkspaceVals.roundon.Value and l_inround_0.Value and workspace.WorkspaceVals.teamGame.Value and not workspace:FindFirstChild("Battleship Skirmish") and not workspace:FindFirstChild("Tank Attack") and not workspace:FindFirstChild("Deadly Dogfight") then
        for _, v745 in pairs(game.Players:GetPlayers()) do
            if v745 ~= l_LocalPlayer_0 and v745.Character and v745.inround.Value and v745.team.Value == l_LocalPlayer_0.team.Value and not v745.Character:FindFirstChild("greenlight") then
                local v746 = game.ReplicatedStorage:WaitForChild("greenlight"):clone();
                v746.Parent = v745.Character;
                local v747 = nil;
                do
                    local l_v747_0 = v747;
                    local function v749() --[[ Line: 4167 ]] --[[ Name: RemoveGreenlight ]]
                        -- upvalues: l_v747_0 (ref), v746 (copy)
                        l_v747_0:Disconnect();
                        v746:Destroy();
                    end;
                    l_v747_0 = v745.inround:GetPropertyChangedSignal("Value"):connect(v749);
                end;
            end;
        end;
    end;
end);
workspace:WaitForChild("WorkspaceVals"):WaitForChild("roundon"):GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 4177 ]]
    -- upvalues: l_inround_0 (copy), l_LocalPlayer_0 (copy)
    if workspace.WorkspaceVals.roundon.Value then
        wait();
        if l_inround_0.Value and workspace.WorkspaceVals.teamGame.Value and not workspace:FindFirstChild("Battleship Skirmish") and not workspace:FindFirstChild("Tank Attack") and not workspace:FindFirstChild("Deadly Dogfight") then
            for _, v751 in pairs(game.Players:GetPlayers()) do
                if v751 ~= l_LocalPlayer_0 and v751.Character and v751.inround.Value and v751.team.Value == l_LocalPlayer_0.team.Value and not v751.Character:FindFirstChild("greenlight") then
                    local v752 = game.ReplicatedStorage:WaitForChild("greenlight"):clone();
                    v752.Parent = v751.Character;
                    local v753 = nil;
                    do
                        local l_v753_0 = v753;
                        local function v755() --[[ Line: 4186 ]] --[[ Name: RemoveGreenlight ]]
                            -- upvalues: l_v753_0 (ref), v752 (copy)
                            l_v753_0:Disconnect();
                            v752:Destroy();
                        end;
                        l_v753_0 = v751.inround:GetPropertyChangedSignal("Value"):connect(v755);
                    end;
                end;
            end;
        end;
    end;
end);
game.ReplicatedStorage:WaitForChild("greenlightevent").OnClientEvent:Connect(function(v756) --[[ Line: 4196 ]]
    -- upvalues: l_inround_0 (copy), l_LocalPlayer_0 (copy)
    if l_inround_0.Value and workspace.WorkspaceVals.teamGame.Value and not workspace:FindFirstChild("Battleship Skirmish") and not workspace:FindFirstChild("Tank Attack") and not workspace:FindFirstChild("Deadly Dogfight") and v756 ~= l_LocalPlayer_0 and v756.Character and v756.inround.Value and v756.team.Value == l_LocalPlayer_0.team.Value and not v756.Character:FindFirstChild("greenlight") then
        local v757 = game.ReplicatedStorage:WaitForChild("greenlight"):clone();
        v757.Parent = v756.Character;
        local v758 = nil;
        do
            local l_v758_0 = v758;
            local function v760() --[[ Line: 4202 ]] --[[ Name: RemoveGreenlight ]]
                -- upvalues: l_v758_0 (ref), v757 (copy)
                l_v758_0:Disconnect();
                v757:Destroy();
            end;
            l_v758_0 = v756.inround:GetPropertyChangedSignal("Value"):connect(v760);
        end;
    end;
end);
local l_RenderStepped_2 = l_RunService_0.RenderStepped;
local v762 = game.ReplicatedStorage:WaitForChild("fogpart"):clone();
v762.Parent = workspace:WaitForChild("Stuff");
local v763 = false;
local l_raining_0 = workspace:WaitForChild("WorkspaceVals"):WaitForChild("raining");
local l_rainvol_0 = l_raining_0.rainvol;
local l_Sound_6 = l_rainvol_0.Sound;
local v767 = {};
local function v775() --[[ Line: 4218 ]] --[[ Name: UpdateShadows ]]
    -- upvalues: l_LocalPlayer_0 (copy), v767 (copy)
    local v768 = l_LocalPlayer_0.viewinground.Value == false;
    if v768 then
        for _, v770 in pairs(v767) do
            v770.CastShadow = true;
        end;
    else
        for _, v772 in pairs(v767) do
            v772.CastShadow = false;
        end;
    end;
    for _, v774 in pairs(workspace.Stuff.StandStuff.Stands:GetDescendants()) do
        if v774:IsA("BasePart") then
            if v774:GetAttribute("hasshadow") == nil then
                v774:SetAttribute("hasshadow", v774.CastShadow);
            end;
            if v768 then
                v774.CastShadow = v774:GetAttribute("hasshadow");
            else
                v774.CastShadow = false;
            end;
        end;
    end;
end;
l_viewinground_0:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 4242 ]]
    -- upvalues: l_viewinground_0 (copy), v763 (ref), v762 (copy), l_CurrentCamera_0 (copy), l_RenderStepped_2 (copy), l_LocalPlayer_0 (copy), l_cannon_0 (ref), v767 (copy), v33 (ref), v31 (ref), v30 (ref), v32 (ref), v775 (copy)
    if l_viewinground_0.Value then
        if workspace.WorkspaceVals.isparty.Value then
            game.Lighting.Ambient = Color3.fromRGB(153, 153, 153);
            game.Lighting.Brightness = 1.981;
            game.Lighting.ColorShift_Bottom = Color3.new(0, 0, 0);
            game.Lighting.ColorShift_Top = Color3.new(0, 0, 0);
            game.Lighting.GlobalShadows = true;
            game.Lighting.OutdoorAmbient = Color3.fromRGB(153, 153, 153);
            game.Lighting.GeographicLatitude = 0;
            game.Lighting.TimeOfDay = "14:00:00";
            game.Lighting.FogColor = Color3.fromRGB(191, 191, 191);
            game.lighting.FogEnd = 100000;
            game.Lighting.FogStart = 0;
            game.Lighting.EnvironmentDiffuseScale = 0;
            game.Lighting.EnvironmentSpecularScale = 0;
            for _, v777 in pairs(game.Lighting:GetChildren()) do
                if string.sub(v777.Name, 1, 3) ~= "reg" then
                    v777:Destroy();
                end;
            end;
            workspace.Terrain.WaterTransparency = 0.3;
        end;
        if workspace[workspace.WorkspaceVals.mname.Value]:FindFirstChild("maplighting") then
            for _, v779 in pairs(workspace[workspace.WorkspaceVals.mname.Value].maplighting:GetChildren()) do
                if v779.Name == "ambient" then
                    game.Lighting.Ambient = v779.Value;
                elseif v779.Name == "brightness" then
                    if v779.Value == 1.981 then
                        game.Lighting.Brightness = 1.981;
                    else
                        game.Lighting.Brightness = v779.Value * 1.981;
                    end;
                elseif v779.Name == "colorshift_bottom" then
                    game.Lighting.ColorShift_Bottom = v779.Value;
                elseif v779.Name == "colorshift_top" then
                    game.Lighting.ColorShift_Top = v779.Value;
                elseif v779.Name == "globalshadows" then
                    game.Lighting.GlobalShadows = v779.Value;
                elseif v779.Name == "outdoorambient" then
                    game.Lighting.OutdoorAmbient = v779.Value;
                elseif v779.Name == "geographiclatitude" then
                    game.Lighting.GeographicLatitude = v779.Value;
                elseif v779.Name == "timeofday" then
                    game.Lighting.TimeOfDay = v779.Value;
                elseif v779.Name == "clocktime" then
                    game.Lighting.ClockTime = v779.Value;
                elseif v779.Name == "fogcolor" then
                    game.Lighting.FogColor = v779.Value;
                elseif v779.Name == "fogend" then
                    game.Lighting.FogEnd = v779.Value;
                elseif v779.Name == "fogstart" then
                    game.Lighting.FogStart = v779.Value;
                elseif v779.Name == "environmentdiffusescale" then
                    game.Lighting.EnvironmentDiffuseScale = v779.Value;
                elseif v779.Name == "environmentspecularscale" then
                    game.Lighting.EnvironmentSpecularScale = v779.Value;
                elseif v779.Name == "watertransparency" then
                    workspace.Terrain.WaterTransparency = v779.Value;
                elseif v779.Name ~= "regColorCorrection" and v779.Name ~= "regColorGrading" then
                    local v780 = v779:clone();
                    if v780:IsA("BlurEffect") then
                        v780.Enabled = false;
                    end;
                    v780.Parent = game.Lighting;
                end;
            end;
        end;
        if game.Lighting.FogEnd < 1000 and game.Lighting.TimeOfDay ~= "21:00:00" and (workspace:FindFirstChild("Avalanche") or workspace:FindFirstChild("Outbreak")) then
            coroutine.wrap(function() --[[ Line: 4311 ]]
                -- upvalues: v763 (ref), v762 (ref), l_CurrentCamera_0 (ref), l_RenderStepped_2 (ref)
                v763 = true;
                v762.CFrame = CFrame.new(l_CurrentCamera_0.CFrame.p);
                v762.Color = game.Lighting.FogColor;
                v762.Mesh.Scale = Vector3.new(-game.Lighting.FogEnd, -game.Lighting.FogEnd, -game.Lighting.FogEnd);
                v762.Transparency = 0;
                while v763 do
                    v762.CFrame = CFrame.new(l_CurrentCamera_0.CFrame.p);
                    l_RenderStepped_2:Wait();
                end;
            end)();
        end;
    else
        if workspace.WorkspaceVals.isparty.Value then
            game.Lighting.Ambient = Color3.fromRGB(153, 153, 153);
            game.Lighting.Brightness = 1.981;
            game.Lighting.ColorShift_Bottom = Color3.new(0, 0, 0);
            game.Lighting.ColorShift_Top = Color3.new(0, 0, 0);
            game.Lighting.GlobalShadows = true;
            game.Lighting.OutdoorAmbient = Color3.fromRGB(153, 153, 153);
            game.Lighting.GeographicLatitude = 0;
            game.Lighting.TimeOfDay = "14:00:00";
            game.Lighting.FogColor = Color3.fromRGB(191, 191, 191);
            game.lighting.FogEnd = 100000;
            game.Lighting.FogStart = 0;
            game.Lighting.EnvironmentDiffuseScale = 0;
            game.Lighting.EnvironmentSpecularScale = 0;
            workspace.Terrain.WaterTransparency = 0.3;
        else
            game.Lighting.Ambient = Color3.fromRGB(153, 153, 153);
            game.Lighting.Brightness = 1.981;
            game.Lighting.ColorShift_Bottom = Color3.new(0, 0, 0);
            game.Lighting.ColorShift_Top = Color3.new(0, 0, 0);
            game.Lighting.GlobalShadows = true;
            game.Lighting.OutdoorAmbient = Color3.fromRGB(153, 153, 153);
            game.Lighting.GeographicLatitude = 0;
            game.Lighting.TimeOfDay = "14:00:00";
            game.Lighting.FogColor = Color3.fromRGB(191, 191, 191);
            game.lighting.FogEnd = 100000;
            game.Lighting.FogStart = 0;
            game.Lighting.EnvironmentDiffuseScale = 0;
            game.Lighting.EnvironmentSpecularScale = 0;
            workspace.Terrain.WaterTransparency = 0.3;
        end;
        for _, v782 in pairs(game.Lighting:GetChildren()) do
            if string.sub(v782.Name, 1, 3) ~= "reg" then
                v782:Destroy();
            end;
        end;
        if v763 then
            v763 = false;
            v762.Transparency = 1;
            v762.Mesh.Scale = Vector3.new(0, 0, 0, 0);
            v762.Color = game.Lighting.FogColor;
        end;
        if workspace.WorkspaceVals.isparty.Value and workspace:FindFirstChild("PartyMap") then
            for _, v784 in pairs(workspace.PartyMap.maplighting:GetChildren()) do
                if v784.Name == "ambient" then
                    game.Lighting.Ambient = v784.Value;
                elseif v784.Name == "brightness" then
                    game.Lighting.Brightness = math.clamp(v784.Value, 0, 1) * 1.981;
                elseif v784.Name == "colorshift_bottom" then
                    game.Lighting.ColorShift_Bottom = v784.Value;
                elseif v784.Name == "colorshift_top" then
                    game.Lighting.ColorShift_Top = v784.Value;
                elseif v784.Name == "globalshadows" then
                    game.Lighting.GlobalShadows = v784.Value;
                elseif v784.Name == "outdoorambient" then
                    game.Lighting.OutdoorAmbient = v784.Value;
                elseif v784.Name == "geographiclatitude" then
                    game.Lighting.GeographicLatitude = v784.Value;
                elseif v784.Name == "timeofday" then
                    game.Lighting.TimeOfDay = v784.Value;
                elseif v784.Name == "clocktime" then
                    game.Lighting.ClockTime = v784.Value;
                elseif v784.Name == "fogcolor" then
                    game.Lighting.FogColor = v784.Value;
                elseif v784.Name == "fogend" then
                    game.Lighting.FogEnd = v784.Value;
                elseif v784.Name == "fogstart" then
                    game.Lighting.FogStart = v784.Value;
                elseif v784.Name == "environmentdiffusescale" then
                    game.Lighting.EnvironmentDiffuseScale = v784.Value;
                elseif v784.Name == "environmentspecularscale" then
                    game.Lighting.EnvironmentSpecularScale = v784.Value;
                elseif v784.Name == "watertransparency" then
                    workspace.Terrain.WaterTransparency = v784.Value;
                elseif v784.Name ~= "regColorCorrection" and v784.Name ~= "regColorGrading" then
                    local v785 = v784:clone();
                    if v785:IsA("BlurEffect") then
                        v785.Enabled = false;
                    end;
                    v785.Parent = game.Lighting;
                end;
            end;
        end;
    end;
    if workspace.WorkspaceVals.isparty.Value then
        return;
    else
        if l_LocalPlayer_0.viewinground.Value then
            if not l_cannon_0 then
                l_cannon_0 = {};
                for _, v787 in pairs(invisinroundstuff) do
                    for _, v789 in pairs(v787:GetDescendants()) do
                        if v789:IsA("BasePart") then
                            l_cannon_0[#l_cannon_0 + 1] = {
                                v789, 
                                v789.Transparency
                            };
                        end;
                    end;
                end;
                local function _(v790) --[[ Line: 4420 ]] --[[ Name: SetShadow ]]
                    -- upvalues: v767 (ref)
                    if v790.CastShadow then
                        v767[#v767 + 1] = v790;
                    end;
                end;
                for _, v793 in pairs(workspace.Lobby:GetChildren()) do
                    if v793:IsA("BasePart") and v793.CastShadow then
                        v767[#v767 + 1] = v793;
                    end;
                    if v793.Name ~= "invisinround" and v793.Name ~= "localinvisinround" then
                        for _, v795 in pairs(v793:GetDescendants()) do
                            if v795:IsA("BasePart") and v795.CastShadow then
                                v767[#v767 + 1] = v795;
                            end;
                        end;
                    end;
                end;
            end;
            for _, v797 in pairs(l_cannon_0) do
                v797[1].Transparency = 1;
                local l_Sound_7 = v797[1]:FindFirstChildOfClass("Sound");
                if l_Sound_7 and l_Sound_7.IsPlaying then
                    v797[3] = v797[3] or l_Sound_7.Volume;
                    l_Sound_7.Volume = 0;
                end;
            end;
            if v33 then
                workspace.Terrain:FillRegion(v31, 4, Enum.Material.Air);
            end;
        else
            if l_cannon_0 then
                for _, v800 in pairs(l_cannon_0) do
                    v800[1].Transparency = v800[2];
                    local v801 = v800[3] and v800[1]:FindFirstChildOfClass("Sound");
                    if v801 then
                        v801.Volume = v800[3];
                    end;
                end;
            end;
            if v33 then
                workspace.Terrain:PasteRegion(v30, v32.Min, false);
            end;
        end;
        v775();
        return;
    end;
end);
local v802 = false;
workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton.MouseButton1Click:connect(function() --[[ Line: 4496 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v802 (ref)
    if l_LocalPlayer_0.autospawn.Value and v802 == false then
        v802 = true;
        if workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton.Text == "<" then
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.LastMonth.Visible = true;
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.ThisMonth:TweenPosition(UDim2.new(1, 0, 0, 0), "InOut", "Quart", 0.7, true);
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.LastMonth:TweenPosition(UDim2.new(0, 0, 0, 0), "InOut", "Quart", 0.7, true);
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton.Text = ">";
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton:TweenPosition(UDim2.new(1, -74, 0, 5), "InOut", "Quart", 0.7, true);
        else
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.ThisMonth:TweenPosition(UDim2.new(0, 0, 0, 0), "InOut", "Quart", 0.7, true);
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.LastMonth:TweenPosition(UDim2.new(-1, 0, 0, 0), "InOut", "Quart", 0.7, true);
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton.Text = "<";
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton:TweenPosition(UDim2.new(0, 5, 0, 5), "InOut", "Quart", 0.7, true);
        end;
        wait(0.7);
        v802 = false;
    end;
end);
workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton.MouseEnter:connect(function() --[[ Line: 4517 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v802 (ref), l_TweenService_0 (copy)
    if l_LocalPlayer_0.autospawn.Value and v802 == false then
        l_TweenService_0:Create(workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            TextColor3 = Color3.new(0.75, 0.75, 0.75)
        }):Play();
    end;
end);
workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton.InputBegan:connect(function(v803) --[[ Line: 4524 ]]
    -- upvalues: v802 (ref), l_TweenService_0 (copy)
    if v803.UserInputType == Enum.UserInputType.Touch and v803.UserInputState == Enum.UserInputState.Begin and v802 == false then
        l_TweenService_0:Create(workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            TextColor3 = Color3.new(0.75, 0.75, 0.75)
        }):Play();
    end;
end);
workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton.MouseLeave:connect(function() --[[ Line: 4531 ]]
    -- upvalues: l_TweenService_0 (copy)
    l_TweenService_0:Create(workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TextColor3 = Color3.new(1, 1, 1)
    }):Play();
end);
workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton.InputEnded:connect(function(v804) --[[ Line: 4534 ]]
    -- upvalues: l_TweenService_0 (copy)
    if (v804.UserInputType == Enum.UserInputType.MouseButton1 or v804.UserInputType == Enum.UserInputType.Touch) and v804.UserInputState == Enum.UserInputState.End then
        l_TweenService_0:Create(workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.TextButton, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            TextColor3 = Color3.new(1, 1, 1)
        }):Play();
    end;
end);
l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("FrontGui", 100):WaitForChild("shopbadges"):WaitForChild("badgesframe"):WaitForChild("badgetems"):WaitForChild("LocalScript"):WaitForChild("refreshbadges");
l_LocalPlayer_0.PlayerGui:WaitForChild("GameGui");
for _, v806 in pairs(l_LocalPlayer_0:WaitForChild("badges"):GetChildren()) do
    v806:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 4542 ]]
        -- upvalues: l_LocalPlayer_0 (copy)
        if l_LocalPlayer_0.PlayerGui.FrontGui.shopbadges.badgesframe.Visible then
            l_LocalPlayer_0.PlayerGui.FrontGui.shopbadges.badgesframe.badgetems.LocalScript.refreshbadges.Value = not l_LocalPlayer_0.PlayerGui.FrontGui.shopbadges.badgesframe.badgetems.LocalScript.refreshbadges.Value;
        end;
    end);
end;
coroutine.wrap(function() --[[ Line: 4549 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v528 (copy), l_UserInputService_0 (copy), v13 (copy), l_isntpc_0 (copy)
    repeat
        wait();
    until l_LocalPlayer_0.Character and l_LocalPlayer_0.PlayerGui.FrontGui.Enabled;
    if v528:WaitForChild("donotwelcome").Value == false then
        l_LocalPlayer_0.PlayerGui.FrontGui:WaitForChild("Welcome").Visible = true;
        local v807 = string.split(l_LocalPlayer_0:WaitForChild("hidechat").Value, ",");
        v807[16] = "1";
        l_LocalPlayer_0.hidechat.Value = table.concat(v807, ",");
        if l_UserInputService_0.AccelerometerEnabled or l_UserInputService_0.TouchEnabled and l_UserInputService_0.KeyboardEnabled == false then
            local v808 = string.split(l_LocalPlayer_0:WaitForChild("hideleaderboard").Value, ",");
            v808[16] = "1";
            l_LocalPlayer_0.hideleaderboard.Value = table.concat(v808, ",");
            local v809 = string.split(l_LocalPlayer_0:WaitForChild("hidebackpack").Value, ",");
            v809[16] = "1";
            l_LocalPlayer_0.hidebackpack.Value = table.concat(v809, ",");
        end;
    elseif workspace:WaitForChild("WorkspaceVals"):WaitForChild("isstartplace").Value then
        l_LocalPlayer_0.PlayerGui.FrontGui:WaitForChild("PlayRewards"):WaitForChild("LocalScript").Enabled = true;
        while l_LocalPlayer_0:WaitForChild("dayready").Value == false do
            wait();
        end;
        l_LocalPlayer_0.PlayerGui.FrontGui.PlayRewards.Visible = true;
        l_LocalPlayer_0.PlayerGui.FrontGui.PlayRewards:WaitForChild("open").Value = true;
        local v810 = string.split(l_LocalPlayer_0:WaitForChild("hidechat").Value, ",");
        v810[17] = "1";
        l_LocalPlayer_0.hidechat.Value = table.concat(v810, ",");
        if l_UserInputService_0.AccelerometerEnabled or l_UserInputService_0.TouchEnabled and l_UserInputService_0.KeyboardEnabled == false then
            local v811 = string.split(l_LocalPlayer_0:WaitForChild("hideleaderboard").Value, ",");
            v811[17] = "1";
            l_LocalPlayer_0.hideleaderboard.Value = table.concat(v811, ",");
            local v812 = string.split(l_LocalPlayer_0:WaitForChild("hidebackpack").Value, ",");
            v812[17] = "1";
            l_LocalPlayer_0.hidebackpack.Value = table.concat(v812, ",");
        elseif v13 then
            local v813 = string.split(l_LocalPlayer_0:WaitForChild("hidebackpack").Value, ",");
            v813[17] = "1";
            l_LocalPlayer_0.hidebackpack.Value = table.concat(v813, ",");
        end;
    end;
    if workspace.WorkspaceVals.isparty.Value == false and l_LocalPlayer_0.starterbundle.Value == false and v528:WaitForChild("claimedstarterbundle").Value == false and v528.startertimeleft.Value > 2 then
        l_LocalPlayer_0.PlayerGui:WaitForChild("GameGui"):WaitForChild("bundleButton"):WaitForChild("bundleButton"):WaitForChild("bundlegui").Value = "StarterBundle";
        l_LocalPlayer_0.PlayerGui.GameGui.bundleButton.bundleButton:WaitForChild("bundlename").Value = "Starter Pack";
        l_LocalPlayer_0.PlayerGui.GameGui.bundleButton.bundleButton:WaitForChild("bundleval").Value = "starterbundle";
        l_LocalPlayer_0.PlayerGui.GameGui.bundleButton.bundleButton:WaitForChild("bundlemiscval").Value = "claimedstarterbundle";
        l_LocalPlayer_0.PlayerGui.GameGui.bundleButton.bundleButton:WaitForChild("buttonimage").Image = "rbxassetid://16276631439";
        l_LocalPlayer_0.PlayerGui.GameGui.bundleButton.bundleButton:WaitForChild("LocalScript").Enabled = true;
        l_LocalPlayer_0.PlayerGui.GameGui.bundleButton.Visible = true;
    end;
    if workspace.PrivateServerStuff.privatestarter.Value or workspace.PrivateServerStuff.isreservedserver.Value then
        coroutine.wrap(function() --[[ Line: 4614 ]]
            -- upvalues: l_LocalPlayer_0 (ref), v528 (ref), l_isntpc_0 (ref)
            repeat
                wait();
            until workspace.PrivateServerStuff.owner.Value ~= 0;
            local v814 = false;
            if workspace.PrivateServerStuff.owner.Value == l_LocalPlayer_0.userId and v528:WaitForChild("seenpspprompt").Value == false and v528.donotwelcome.Value and l_LocalPlayer_0.psp.Value == false and workspace.WorkspaceVals.china.Value == false then
                v814 = true;
                local v815 = nil;
                do
                    local l_v815_0 = v815;
                    local function v817() --[[ Line: 4621 ]] --[[ Name: showpopup ]]
                        -- upvalues: l_LocalPlayer_0 (ref), l_v815_0 (ref), l_isntpc_0 (ref)
                        if l_LocalPlayer_0.PlayerGui.FrontGui.PlayRewards.Visible == false then
                            l_v815_0:Disconnect();
                            if l_isntpc_0.Value then
                                l_LocalPlayer_0.PlayerGui.FrontGui.PSPprompt.Size = UDim2.new(0.652, 0, 0.365, 0);
                            end;
                            l_LocalPlayer_0.PlayerGui.FrontGui.PSPprompt.Visible = true;
                            l_LocalPlayer_0.psp:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 4628 ]]
                                -- upvalues: l_LocalPlayer_0 (ref)
                                l_LocalPlayer_0.PlayerGui.FrontGui.PSPprompt.Visible = false;
                            end);
                        end;
                    end;
                    l_v815_0 = l_LocalPlayer_0.PlayerGui.FrontGui.PlayRewards:GetPropertyChangedSignal("Visible"):Connect(v817);
                end;
            end;
        end)();
        return;
    else
        if workspace.WorkspaceVals.isstartplace.Value then

        end;
        return;
    end;
end)();
local l_lastmonthlywins_0 = v528:WaitForChild("lastmonthlywins");
local l_monthlywins_0 = v528:WaitForChild("monthlywins");
local function v823(v820) --[[ Line: 4672 ]] --[[ Name: Seperate ]]
    local v821 = tostring(v820);
    local _ = "";
    if string.len(v821) == 4 then
        return (string.sub(v821, 1, 1) .. ",") .. "" .. string.sub(v821, 2);
    elseif string.len(v821) == 5 then
        return (string.sub(v821, 1, 2) .. ",") .. "" .. string.sub(v821, 3);
    elseif string.len(v821) == 6 then
        return (string.sub(v821, 1, 3) .. ",") .. "" .. string.sub(v821, 4);
    elseif string.len(v821) == 7 then
        return ((string.sub(v821, 1, 1) .. ",") .. "" .. string.sub(v821, 2, 4) .. ",") .. "" .. string.sub(v821, 5, 7);
    elseif string.len(v821) == 8 then
        return ((string.sub(v821, 1, 2) .. ",") .. "" .. string.sub(v821, 3, 5) .. ",") .. "" .. string.sub(v821, 6, 8);
    elseif string.len(v821) == 9 then
        return ((string.sub(v821, 1, 3) .. ",") .. "" .. string.sub(v821, 4, 6) .. ",") .. "" .. string.sub(v821, 7, 9);
    elseif string.len(v821) == 10 then
        return (((string.sub(v821, 1, 1) .. ",") .. "" .. string.sub(v821, 2, 4) .. ",") .. "" .. string.sub(v821, 5, 7) .. ",") .. "" .. string.sub(v821, 8, 10);
    elseif string.len(v821) == 11 then
        return (((string.sub(v821, 1, 2) .. ",") .. "" .. string.sub(v821, 3, 5) .. ",") .. "" .. string.sub(v821, 6, 8) .. ",") .. "" .. string.sub(v821, 9, 11);
    elseif string.len(v821) == 12 then
        return (((string.sub(v821, 1, 3) .. ",") .. "" .. string.sub(v821, 4, 6) .. ",") .. "" .. string.sub(v821, 7, 9) .. ",") .. "" .. string.sub(v821, 10, 12);
    elseif string.len(v821) == 13 then
        return ((((string.sub(v821, 1, 1) .. ",") .. "" .. string.sub(v821, 2, 4) .. ",") .. "" .. string.sub(v821, 5, 7) .. ",") .. "" .. string.sub(v821, 8, 10) .. ",") .. "" .. string.sub(v821, 11, 13);
    elseif string.len(v821) == 14 then
        return ((((string.sub(v821, 1, 2) .. ",") .. "" .. string.sub(v821, 3, 5) .. ",") .. "" .. string.sub(v821, 6, 8) .. ",") .. "" .. string.sub(v821, 9, 11) .. ",") .. "" .. string.sub(v821, 12, 14);
    elseif string.len(v821) == 15 then
        return ((((string.sub(v821, 1, 3) .. ",") .. "" .. string.sub(v821, 4, 6) .. ",") .. "" .. string.sub(v821, 7, 9) .. ",") .. "" .. string.sub(v821, 10, 12) .. ",") .. "" .. string.sub(v821, 13, 15);
    else
        return v820;
    end;
end;
local function v830() --[[ Line: 4734 ]] --[[ Name: updatemonthlyboard ]]
    -- upvalues: l_monthlywins_0 (copy), v823 (copy)
    local v824 = os.date("!*t", os.time());
    local v825 = v824.month .. v824.year;
    local v826 = nil;
    v826 = if v824.month == 1 then "12" .. v824.year - 1 else v824.month - 1 .. v824.year;
    local v827 = nil;
    local v828 = nil;
    for v829 = 1, string.len(l_monthlywins_0.Value) do
        if string.sub(l_monthlywins_0.Value, v829, v829) == "," then
            v827 = string.sub(l_monthlywins_0.Value, 1, v829 - 1);
            v828 = tonumber((string.sub(l_monthlywins_0.Value, v829 + 1)));
        end;
    end;
    if v827 and v827 == v825 and v828 then
        if v828 == 1 then
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.ThisMonth.PlaceYou.PlayerXp.Text = "1 win";
            return;
        else
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.ThisMonth.PlaceYou.PlayerXp.Text = v823(v828) .. " wins";
            return;
        end;
    elseif v827 and v827 == v826 and v828 then
        if v828 == 1 then
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.LastMonth.PlaceYou.PlayerXp.Text = "1 win";
        else
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.LastMonth.PlaceYou.PlayerXp.Text = v823(v828) .. " wins";
        end;
        workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.ThisMonth.PlaceYou.PlayerXp.Text = "0 wins";
        return;
    else
        workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.ThisMonth.PlaceYou.PlayerXp.Text = "0 wins";
        return;
    end;
end;
local l_partyRank_0 = v528:WaitForChild("partyRank");
local function v833() --[[ Line: 4769 ]] --[[ Name: updaterankleaderboard ]]
    -- upvalues: l_partyRank_0 (copy), v823 (copy)
    local l_Value_5 = l_partyRank_0.Value;
    if l_Value_5 == 1 then
        workspace.Lobby.partyleaderboard.board.SurfaceGui.PlaceYou.PlayerXp.Text = "Rank 1";
        return;
    else
        workspace.Lobby.partyleaderboard.board.SurfaceGui.PlaceYou.PlayerXp.Text = "Rank " .. v823(l_Value_5);
        return;
    end;
end;
local l_xmas2025BaublesTemp_0 = v528:WaitForChild("xmas2025BaublesTemp");
local function v836() --[[ Line: 4778 ]] --[[ Name: updatexmasleaderboard ]]
    -- upvalues: l_xmas2025BaublesTemp_0 (copy), v823 (copy)
    local l_Value_6 = l_xmas2025BaublesTemp_0.Value;
    if l_Value_6 == 1 then
        workspace.Lobby.billboardxmas.board.SurfaceGui.Frames.PlaceYou.PlayerXp.Text = "1 bauble";
        return;
    else
        workspace.Lobby.billboardxmas.board.SurfaceGui.Frames.PlaceYou.PlayerXp.Text = v823(l_Value_6) .. " baubles";
        return;
    end;
end;
local function v843() --[[ Line: 4787 ]] --[[ Name: updatelastmonthlyboard ]]
    -- upvalues: l_lastmonthlywins_0 (copy), v823 (copy)
    local v837 = os.date("!*t", os.time());
    local _ = v837.month .. v837.year;
    local v839 = nil;
    v839 = if v837.month == 1 then "12" .. v837.year - 1 else v837.month - 1 .. v837.year;
    local v840 = nil;
    local v841 = nil;
    for v842 = 1, string.len(l_lastmonthlywins_0.Value) do
        if string.sub(l_lastmonthlywins_0.Value, v842, v842) == "," then
            v840 = string.sub(l_lastmonthlywins_0.Value, 1, v842 - 1);
            v841 = tonumber((string.sub(l_lastmonthlywins_0.Value, v842 + 1)));
        end;
    end;
    if v840 and v840 == v839 and v841 then
        if v841 == 1 then
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.LastMonth.PlaceYou.PlayerXp.Text = "1 win";
            return;
        else
            workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.LastMonth.PlaceYou.PlayerXp.Text = v823(v841) .. " wins";
            return;
        end;
    else
        workspace.Lobby["Leaderboard - Wins"].Canvas.SurfaceGui.Frames.LastMonth.PlaceYou.PlayerXp.Text = "0 wins";
        return;
    end;
end;
v528.lastmonthlywins:GetPropertyChangedSignal("Value"):connect(v843);
v528.monthlywins:GetPropertyChangedSignal("Value"):connect(v830);
l_partyRank_0:GetPropertyChangedSignal("Value"):connect(v833);
l_xmas2025BaublesTemp_0:GetPropertyChangedSignal("Value"):connect(v836);
wait(0.1);
v843();
wait(0.1);
v830();
wait(0.1);
local l_Value_7 = l_partyRank_0.Value;
if l_Value_7 == 1 then
    workspace.Lobby.partyleaderboard.board.SurfaceGui.PlaceYou.PlayerXp.Text = "Rank 1";
else
    workspace.Lobby.partyleaderboard.board.SurfaceGui.PlaceYou.PlayerXp.Text = "Rank " .. v823(l_Value_7);
end;
wait(0.1);
l_Value_7 = l_xmas2025BaublesTemp_0.Value;
if l_Value_7 == 1 then
    workspace.Lobby.billboardxmas.board.SurfaceGui.Frames.PlaceYou.PlayerXp.Text = "1 bauble";
else
    workspace.Lobby.billboardxmas.board.SurfaceGui.Frames.PlaceYou.PlayerXp.Text = v823(l_Value_7) .. " baubles";
end;
task.spawn(function() --[[ Line: 4829 ]]
    local l_floor_0 = math.floor;
    local _ = string.sub;
    local function _(v847) --[[ Line: 4834 ]] --[[ Name: getNumberString ]]
        return string.sub("00", #tostring(v847) + 1) .. v847;
    end;
    local function v857(v849, v850) --[[ Line: 4838 ]] --[[ Name: GetTime ]]
        -- upvalues: l_floor_0 (copy)
        local _ = l_floor_0(v849);
        local v852 = l_floor_0(v849 / 60 / 60 / 24);
        local v853 = string.sub("00", #tostring(v852) + 1) .. v852;
        local v854 = l_floor_0(v849 / 60 / 60 % 24);
        v852 = string.sub("00", #tostring(v854) + 1) .. v854;
        local v855 = l_floor_0(v849 / 60 % 60);
        v854 = string.sub("00", #tostring(v855) + 1) .. v855;
        local v856 = l_floor_0(v849 % 60);
        v855 = string.sub("00", #tostring(v856) + 1) .. v856;
        if v850 then
            return v853 .. ":" .. v852 .. ":" .. v854 .. ":" .. v855;
        else
            return v852 .. ":" .. v854 .. ":" .. v855;
        end;
    end;
    while true do
        wait(1);
        local v858 = os.time() - 1765497600;
        local _ = math.floor(v858 / 86400 / 7);
        local v860 = math.ceil((1814400 - v858) / 86400);
        if v858 <= 1814400 then
            workspace.Lobby.billboardinfo.board.SurfaceGui.time.Text = "Prize awarded in: " .. (v860 == 1 and v857(1814400 - v858) or v860 .. " days");
        else
            break;
        end;
    end;
    workspace.Lobby.billboardinfo.board.SurfaceGui.time.Text = "Prize has been awarded!";
end);
workspace.Lobby:WaitForChild("Leaderboard - Level"):WaitForChild("screen"):WaitForChild("SurfaceGui"):WaitForChild("worldwide").MouseButton1Click:Connect(function() --[[ Line: 4867 ]]
    -- upvalues: l_TweenService_0 (copy)
    workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.country.UIStroke.Enabled = false;
    workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.worldwide.UIStroke.Enabled = true;
    l_TweenService_0:Create(workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.worldwide, TweenInfo.new(0, Enum.EasingStyle.Linear), {
        BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    }):Play();
    workspace.Lobby["Leaderboard - Level"].Canvas.SurfaceGui.Label.Text = "Highest level players";
    workspace.Lobby["Leaderboard - Level"].Canvas.SurfaceGui.CountryFrame.Visible = false;
    workspace.Lobby["Leaderboard - Level"].Canvas.SurfaceGui.Frame.Visible = true;
end);
workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.worldwide.MouseEnter:Connect(function() --[[ Line: 4876 ]]
    -- upvalues: l_TweenService_0 (copy)
    if workspace.Lobby["Leaderboard - Level"].Canvas.SurfaceGui.Frame.Visible == false then
        l_TweenService_0:Create(workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.worldwide, TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = Color3.fromRGB(0, 144.5, 216.75)
        }):Play();
    end;
end);
workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.worldwide.MouseLeave:Connect(function() --[[ Line: 4882 ]]
    -- upvalues: l_TweenService_0 (copy)
    l_TweenService_0:Create(workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.worldwide, TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    }):Play();
end);
l_Value_7 = 0;
workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui:WaitForChild("country").MouseButton1Click:Connect(function() --[[ Line: 4888 ]]
    -- upvalues: l_TweenService_0 (copy), l_Value_7 (ref), v528 (copy)
    workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.worldwide.UIStroke.Enabled = false;
    workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.country.UIStroke.Enabled = true;
    l_TweenService_0:Create(workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.country, TweenInfo.new(0, Enum.EasingStyle.Linear), {
        BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    }):Play();
    if tick() - l_Value_7 > 300 then
        l_Value_7 = tick();
        for _, v862 in pairs(workspace.Lobby["Leaderboard - Level"].countries:GetChildren()) do
            if v862.Name == v528.dayloc.Value then
                for v863 = 1, 100 do
                    local v864 = workspace.Lobby["Leaderboard - Level"].Canvas.SurfaceGui.CountryFrame["Place" .. v863];
                    local l_FirstChild_1 = v862.players:FindFirstChild(v864.Name);
                    if l_FirstChild_1 and l_FirstChild_1.level.Value > 0 then
                        if l_FirstChild_1.playername.Value ~= "Player" then
                            v864.PlayerName.Text = v863 .. ". " .. l_FirstChild_1.playername.Value;
                            v864.PlayerXp.Text = "Level " .. l_FirstChild_1.level.Value;
                        else
                            v864.PlayerName.Text = v863 .. ". ??????????";
                            v864.PlayerXp.Text = "Error loading Level";
                        end;
                    else
                        v864.PlayerName.Text = v863 .. ". ----------";
                        v864.PlayerXp.Text = "----------";
                    end;
                end;
            end;
        end;
    end;
    local v866 = require(game.ReplicatedStorage.FlagModule);
    workspace.Lobby["Leaderboard - Level"].Canvas.SurfaceGui.Label.Text = "Highest level players in " .. v866.GetFlag(v528.dayloc.Value);
    workspace.Lobby["Leaderboard - Level"].Canvas.SurfaceGui.Frame.Visible = false;
    workspace.Lobby["Leaderboard - Level"].Canvas.SurfaceGui.CountryFrame.Visible = true;
end);
workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.country.MouseEnter:Connect(function() --[[ Line: 4921 ]]
    -- upvalues: l_TweenService_0 (copy)
    if workspace.Lobby["Leaderboard - Level"].Canvas.SurfaceGui.CountryFrame.Visible == false then
        l_TweenService_0:Create(workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.country, TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = Color3.fromRGB(0, 144.5, 216.75)
        }):Play();
    end;
end);
workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.country.MouseLeave:Connect(function() --[[ Line: 4927 ]]
    -- upvalues: l_TweenService_0 (copy)
    l_TweenService_0:Create(workspace.Lobby["Leaderboard - Level"].screen.SurfaceGui.country, TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    }):Play();
end);
local _ = function(v867, v868, v869) --[[ Line: 4931 ]] --[[ Name: CreateBannerChar ]]
    -- upvalues: l_CreateCharacter_0 (copy)
    coroutine.wrap(function() --[[ Line: 4932 ]]
        -- upvalues: v867 (copy), l_CreateCharacter_0 (ref), v868 (copy), v869 (copy)
        if v867:FindFirstChild("leader") then
            v867.leader:Destroy();
        end;
        local v870 = l_CreateCharacter_0(v868);
        if not v870 then
            return;
        else
            v870.Name = "leader";
            local l_Humanoid_9 = v870:WaitForChild("Humanoid");
            l_Humanoid_9.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            l_Humanoid_9.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
            l_Humanoid_9.MaxHealth = 0;
            l_Humanoid_9.Health = 0;
            local l_HumanoidRootPart_5 = v870:WaitForChild("HumanoidRootPart");
            l_HumanoidRootPart_5.Anchored = true;
            for _, v874 in pairs(v870:GetDescendants()) do
                if v874:IsA("BasePart") then
                    v874.CollisionGroup = "p1";
                end;
            end;
            v870.Parent = v867;
            if l_Humanoid_9.RigType == Enum.HumanoidRigType.R15 then
                local function v875() --[[ Line: 4955 ]] --[[ Name: UpdatePosition ]]
                    -- upvalues: l_HumanoidRootPart_5 (copy), v867 (ref), l_Humanoid_9 (copy)
                    l_HumanoidRootPart_5.CFrame = v867.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_9.HipHeight), 0);
                end;
                l_Humanoid_9:GetPropertyChangedSignal("HipHeight"):connect(v875);
                l_HumanoidRootPart_5.CFrame = v867.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_9.HipHeight), 0);
                local l_Animation_20 = Instance.new("Animation");
                if v869 == 1 then
                    l_Animation_20.AnimationId = "rbxassetid://3624361294";
                elseif v869 == 2 then
                    l_Animation_20.AnimationId = "rbxassetid://3624381873";
                elseif v869 == 3 then
                    l_Animation_20.AnimationId = "rbxassetid://3233974585";
                end;
                l_Humanoid_9:LoadAnimation(l_Animation_20):Play();
                return;
            else
                l_HumanoidRootPart_5.CFrame = v867.CFrame + Vector3.new(0, 3.5, 0, 0);
                local l_Animation_21 = Instance.new("Animation");
                if v869 == 1 then
                    l_Animation_21.AnimationId = "rbxassetid://3623665361";
                elseif v869 == 2 then
                    l_Animation_21.AnimationId = "rbxassetid://3233988685";
                elseif v869 == 3 then
                    l_Animation_21.AnimationId = "rbxassetid://3233995695";
                end;
                l_Humanoid_9:LoadAnimation(l_Animation_21):Play();
                return;
            end;
        end;
    end)();
end;
for v879 = 1, 3 do
    local v880 = workspace.Lobby:WaitForChild("leaderstatues"):WaitForChild("pos" .. v879);
    if v880.playerid.Value > 1 then
        local l_Value_8 = v880.playerid.Value;
        coroutine.wrap(function() --[[ Line: 4932 ]]
            -- upvalues: v880 (copy), l_CreateCharacter_0 (copy), l_Value_8 (copy), v879 (copy)
            if v880:FindFirstChild("leader") then
                v880.leader:Destroy();
            end;
            local v882 = l_CreateCharacter_0(l_Value_8);
            if not v882 then
                return;
            else
                v882.Name = "leader";
                local l_Humanoid_10 = v882:WaitForChild("Humanoid");
                l_Humanoid_10.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                l_Humanoid_10.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
                l_Humanoid_10.MaxHealth = 0;
                l_Humanoid_10.Health = 0;
                local l_HumanoidRootPart_6 = v882:WaitForChild("HumanoidRootPart");
                l_HumanoidRootPart_6.Anchored = true;
                for _, v886 in pairs(v882:GetDescendants()) do
                    if v886:IsA("BasePart") then
                        v886.CollisionGroup = "p1";
                    end;
                end;
                v882.Parent = v880;
                if l_Humanoid_10.RigType == Enum.HumanoidRigType.R15 then
                    local function v887() --[[ Line: 4955 ]] --[[ Name: UpdatePosition ]]
                        -- upvalues: l_HumanoidRootPart_6 (copy), v880 (ref), l_Humanoid_10 (copy)
                        l_HumanoidRootPart_6.CFrame = v880.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_10.HipHeight), 0);
                    end;
                    l_Humanoid_10:GetPropertyChangedSignal("HipHeight"):connect(v887);
                    l_HumanoidRootPart_6.CFrame = v880.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_10.HipHeight), 0);
                    local l_Animation_22 = Instance.new("Animation");
                    if v879 == 1 then
                        l_Animation_22.AnimationId = "rbxassetid://3624361294";
                    elseif v879 == 2 then
                        l_Animation_22.AnimationId = "rbxassetid://3624381873";
                    elseif v879 == 3 then
                        l_Animation_22.AnimationId = "rbxassetid://3233974585";
                    end;
                    l_Humanoid_10:LoadAnimation(l_Animation_22):Play();
                    return;
                else
                    l_HumanoidRootPart_6.CFrame = v880.CFrame + Vector3.new(0, 3.5, 0, 0);
                    local l_Animation_23 = Instance.new("Animation");
                    if v879 == 1 then
                        l_Animation_23.AnimationId = "rbxassetid://3623665361";
                    elseif v879 == 2 then
                        l_Animation_23.AnimationId = "rbxassetid://3233988685";
                    elseif v879 == 3 then
                        l_Animation_23.AnimationId = "rbxassetid://3233995695";
                    end;
                    l_Humanoid_10:LoadAnimation(l_Animation_23):Play();
                    return;
                end;
            end;
        end)();
    end;
    v880.playerid:GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 4992 ]]
        -- upvalues: v880 (copy), v879 (copy), l_CreateCharacter_0 (copy)
        local l_v880_0 = v880;
        local l_Value_9 = v880.playerid.Value;
        local l_v879_0 = v879;
        coroutine.wrap(function() --[[ Line: 4932 ]]
            -- upvalues: l_v880_0 (copy), l_CreateCharacter_0 (ref), l_Value_9 (copy), l_v879_0 (copy)
            if l_v880_0:FindFirstChild("leader") then
                l_v880_0.leader:Destroy();
            end;
            local v893 = l_CreateCharacter_0(l_Value_9);
            if not v893 then
                return;
            else
                v893.Name = "leader";
                local l_Humanoid_11 = v893:WaitForChild("Humanoid");
                l_Humanoid_11.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                l_Humanoid_11.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
                l_Humanoid_11.MaxHealth = 0;
                l_Humanoid_11.Health = 0;
                local l_HumanoidRootPart_7 = v893:WaitForChild("HumanoidRootPart");
                l_HumanoidRootPart_7.Anchored = true;
                for _, v897 in pairs(v893:GetDescendants()) do
                    if v897:IsA("BasePart") then
                        v897.CollisionGroup = "p1";
                    end;
                end;
                v893.Parent = l_v880_0;
                if l_Humanoid_11.RigType == Enum.HumanoidRigType.R15 then
                    local function v898() --[[ Line: 4955 ]] --[[ Name: UpdatePosition ]]
                        -- upvalues: l_HumanoidRootPart_7 (copy), l_v880_0 (ref), l_Humanoid_11 (copy)
                        l_HumanoidRootPart_7.CFrame = l_v880_0.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_11.HipHeight), 0);
                    end;
                    l_Humanoid_11:GetPropertyChangedSignal("HipHeight"):connect(v898);
                    l_HumanoidRootPart_7.CFrame = l_v880_0.CFrame + Vector3.new(0, 3.5 - (2 - l_Humanoid_11.HipHeight), 0);
                    local l_Animation_24 = Instance.new("Animation");
                    if l_v879_0 == 1 then
                        l_Animation_24.AnimationId = "rbxassetid://3624361294";
                    elseif l_v879_0 == 2 then
                        l_Animation_24.AnimationId = "rbxassetid://3624381873";
                    elseif l_v879_0 == 3 then
                        l_Animation_24.AnimationId = "rbxassetid://3233974585";
                    end;
                    l_Humanoid_11:LoadAnimation(l_Animation_24):Play();
                    return;
                else
                    l_HumanoidRootPart_7.CFrame = l_v880_0.CFrame + Vector3.new(0, 3.5, 0, 0);
                    local l_Animation_25 = Instance.new("Animation");
                    if l_v879_0 == 1 then
                        l_Animation_25.AnimationId = "rbxassetid://3623665361";
                    elseif l_v879_0 == 2 then
                        l_Animation_25.AnimationId = "rbxassetid://3233988685";
                    elseif l_v879_0 == 3 then
                        l_Animation_25.AnimationId = "rbxassetid://3233995695";
                    end;
                    l_Humanoid_11:LoadAnimation(l_Animation_25):Play();
                    return;
                end;
            end;
        end)();
    end);
end;
darktriggered = false;
workspace.Lobby:WaitForChild("darktrigger").Touched:connect(function(v901) --[[ Line: 4998 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_inround_0 (copy), l_TweenService_0 (copy)
    if v901.Parent:FindFirstChild("Humanoid") and v901.Parent.Name == l_LocalPlayer_0.Name and l_inround_0.Value == false and (v901.Position - workspace.Lobby.darktrigger.Position).magnitude < 50 and l_LocalPlayer_0.indark.Value == false then
        l_LocalPlayer_0.indark.Value = true;
        workspace.REs.foundSecret:FireServer("indark");
        local l_portal_0 = workspace.Lobby:WaitForChild("portal");
        if darktriggered == false then
            darktriggered = true;
            local v903 = false;
            do
                local l_v903_0 = v903;
                l_portal_0.Touched:connect(function(v905) --[[ Line: 5006 ]]
                    -- upvalues: l_LocalPlayer_0 (ref), l_v903_0 (ref), l_TweenService_0 (ref)
                    if v905.Parent:FindFirstChild("Humanoid") and v905.Parent.Name == l_LocalPlayer_0.Name and l_LocalPlayer_0.indark.Value and l_v903_0 == false then
                        l_v903_0 = true;
                        l_TweenService_0:Create(game.Lighting.regColorCorrection, TweenInfo.new(3, Enum.EasingStyle.Linear), {
                            TintColor = Color3.new(0, 0, 0)
                        }):Play();
                        coroutine.wrap(function() --[[ Line: 5010 ]]
                            wait(10);
                            game.Lighting.regColorCorrection.TintColor = Color3.new(1, 1, 1);
                        end)();
                        game:GetService("TeleportService"):Teleport(12946369250);
                    end;
                end);
                local l_Sound_8 = Instance.new("Sound");
                l_Sound_8.Name = "ambient";
                l_Sound_8.SoundId = "rbxassetid://106155289186494";
                l_Sound_8.Volume = 10;
                l_Sound_8.Looped = true;
                l_Sound_8.Parent = l_portal_0;
                coroutine.wrap(function() --[[ Line: 5023 ]]
                    -- upvalues: l_portal_0 (copy)
                    while wait() do
                        l_portal_0.CFrame = l_portal_0.CFrame * CFrame.Angles(0, 0, -0.05235987755982989);
                    end;
                end)();
            end;
        end;
        l_portal_0.ambient:Play();
    end;
end);
l_LocalPlayer_0:WaitForChild("indark"):GetPropertyChangedSignal("Value"):connect(function() --[[ Line: 5033 ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    if l_LocalPlayer_0.indark.Value == false then
        workspace.Lobby.portal.ambient:Stop();
    end;
end);
playingvid = false;
workspace.Lobby:WaitForChild("other"):WaitForChild("SecretBedroom"):WaitForChild("vidplay").Touched:Connect(function(v907) --[[ Line: 5041 ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    if v907 and v907.Parent and v907.Parent.Name == l_LocalPlayer_0.Name and v907.Parent.Humanoid.Health > 0 and playingvid == false then
        playingvid = true;
        local l_VideoFrame_0 = Instance.new("VideoFrame");
        l_VideoFrame_0.Size = UDim2.new(1, 0, 1, 0);
        l_VideoFrame_0.BackgroundTransparency = 1;
        l_VideoFrame_0.Looped = true;
        l_VideoFrame_0.Volume = 0.75;
        l_VideoFrame_0.Video = "rbxassetid://113662293836348";
        l_VideoFrame_0:Play();
        l_VideoFrame_0.Parent = workspace.Lobby.other.SecretBedroom.screen.SurfaceGui;
    end;
end);
workspace.Lobby:WaitForChild("other"):WaitForChild("SecretBedroom"):WaitForChild("vidstop").Touched:Connect(function(v909) --[[ Line: 5055 ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_TweenService_0 (copy)
    if v909 and v909.Parent and v909.Parent.Name == l_LocalPlayer_0.Name and v909.Parent.Humanoid.Health > 0 and playingvid then
        l_TweenService_0:Create(workspace.Lobby.other.SecretBedroom.screen.SurfaceGui.VideoFrame, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play();
        wait(0.2);
        workspace.Lobby.other.SecretBedroom.screen.SurfaceGui:ClearAllChildren();
        playingvid = false;
    end;
end);
workspace.Stuff.ChildAdded:connect(function(v910) --[[ Line: 5064 ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    if v910.Name == "Spray" then
        local v911 = false;
        for _, v913 in pairs(game.Players:GetPlayers()) do
            if v913.Name ~= l_LocalPlayer_0.Name and v910:FindFirstChild(v913.Name) and v913.spraybanned.Value then
                v911 = true;
                v910[v913.Name]:WaitForChild("ImageLabel").Image = "rbxassetid://" .. v910:WaitForChild("defaultimg").Value;
            end;
        end;
        if v910:FindFirstChild(l_LocalPlayer_0.Name) then
            v910[l_LocalPlayer_0.Name]:WaitForChild("TextLabel"):Destroy();
        else
            coroutine.wrap(function() --[[ Line: 5078 ]]
                -- upvalues: v910 (copy), l_LocalPlayer_0 (ref)
                if v910:WaitForChild(l_LocalPlayer_0.Name, 2) then
                    v910[l_LocalPlayer_0.Name]:WaitForChild("TextLabel"):Destroy();
                end;
            end)();
        end;
        wait();
        if v911 == false then
            for _, v915 in pairs(game.Players:GetPlayers()) do
                if v915.Name ~= l_LocalPlayer_0.Name and v910:FindFirstChild(v915.Name) and v915.spraybanned.Value then
                    v911 = true;
                    v910[v915.Name]:WaitForChild("ImageLabel").Image = "rbxassetid://" .. v910:WaitForChild("defaultimg").Value;
                end;
            end;
            return;
        end;
    elseif v910.Name == "Bee" then
        v910.CanCollide = false;
        v910.CollisionGroup = "p1";
    end;
end);
local function v938() --[[ Line: 5101 ]] --[[ Name: rain ]]
    -- upvalues: l_raining_0 (copy), l_CurrentCamera_0 (copy), l_TweenService_0 (copy), l_Sound_6 (copy), l_rainvol_0 (copy)
    if l_raining_0.Value and workspace:WaitForChild("Undead Aboard", 10) and workspace["Undead Aboard"]:WaitForChild("invisiwalls", 10) then
        local l_invisiwalls_0 = workspace["Undead Aboard"].invisiwalls;
        local l_rainp_0 = game.ReplicatedStorage.rainp;
        local l_splish_0 = game.ReplicatedStorage.splish;
        local v919 = false;
        local l_Value_10 = l_raining_0.rainangle.Value;
        local v921 = {};
        local v922 = {};
        local v923 = {};
        local v924 = {};
        local function v937() --[[ Line: 5116 ]] --[[ Name: raindrop ]]
            -- upvalues: v922 (copy), v921 (copy), l_rainp_0 (copy), l_invisiwalls_0 (copy), l_CurrentCamera_0 (ref), l_Value_10 (copy), l_TweenService_0 (ref), v924 (copy), v923 (copy), l_splish_0 (copy)
            local v925 = nil;
            if #v922 > 0 then
                v925 = v922[1];
                table.remove(v922, 1);
            elseif #v921 < 192 then
                local v926 = l_rainp_0:clone();
                v921[#v921 + 1] = v926;
                v926.Parent = l_invisiwalls_0;
                v925 = v926;
            end;
            if v925 then
                local v927 = CFrame.new((l_CurrentCamera_0.CFrame * CFrame.new(0, 0, -15)).p) * l_Value_10 * CFrame.new(math.random(-25, 25), math.random(50, 75), math.random(-25, 25));
                v925.CFrame = v927;
                local v928 = {
                    l_invisiwalls_0
                };
                for _, v930 in pairs(game.Players:GetPlayers()) do
                    if v930.Character then
                        v928[#v928 + 1] = v930.Character;
                    end;
                end;
                local l_workspace_PartOnRayWithIgnoreList_0, v932, v933 = workspace:FindPartOnRayWithIgnoreList(Ray.new(v927.p, -v927.upVector * 80), v928, false, true);
                if l_workspace_PartOnRayWithIgnoreList_0 and l_workspace_PartOnRayWithIgnoreList_0.Anchored then
                    local v934 = (v925.CFrame.p - v932).magnitude / 75 * 0.4;
                    if v934 < 0.4 then
                        v925.Transparency = 0;
                        l_TweenService_0:Create(v925, TweenInfo.new(v934, Enum.EasingStyle.Linear), {
                            CFrame = v927 * CFrame.new(0, -75 * (v934 / 0.4), 0)
                        }):Play();
                        wait(v934);
                        v925.Transparency = 1;
                        v925.CFrame = CFrame.new(0, 1000, 0);
                        v922[#v922 + 1] = v925;
                        local v935 = nil;
                        if #v924 > 0 then
                            v935 = v924[1];
                            table.remove(v924, 1);
                        elseif #v923 < 77 then
                            local v936 = l_splish_0:clone();
                            v923[#v923 + 1] = v936;
                            v936.Parent = l_invisiwalls_0;
                            if math.random(1, 2) == 1 then
                                v936.splash.Texture = "rbxassetid://940280118";
                            end;
                            v935 = v936;
                        end;
                        if v935 then
                            v935.CFrame = CFrame.new(v932, v932 + v933);
                            v935.splash:Emit(1);
                            wait(0.16);
                            v935.CFrame = CFrame.new(0, 1000, 0);
                            v924[#v924 + 1] = v935;
                            return;
                        end;
                    else
                        l_TweenService_0:Create(v925, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                            CFrame = v927 * CFrame.new(0, -75, 0)
                        }):Play();
                        wait(0.4);
                        v922[#v922 + 1] = v925;
                        return;
                    end;
                else
                    wait(0.4);
                    v925.Transparency = 1;
                    v922[#v922 + 1] = v925;
                end;
            end;
        end;
        while l_raining_0.Value do
            if l_CurrentCamera_0.CFrame.y < 500 then
                if v919 == false then
                    v919 = true;
                end;
                l_Sound_6.Volume = l_rainvol_0.Value / 60;
                spawn(v937);
                spawn(v937);
                spawn(v937);
                spawn(v937);
                spawn(v937);
                spawn(v937);
            elseif v919 then
                v919 = false;
                l_Sound_6.Volume = 0;
            end;
            wait();
        end;
        l_Sound_6.Volume = 0;
    end;
end;
coroutine.wrap(v938)();
l_raining_0:GetPropertyChangedSignal("Value"):connect(v938);
local l_PremiumCase_0 = workspace.Lobby:WaitForChild("PremiumCase");
coroutine.wrap(function() --[[ Line: 5205 ]]
    -- upvalues: l_PremiumCase_0 (copy), l_TweenService_0 (copy)
    l_PremiumCase_0:WaitForChild("colorparts");
    while true do
        if l_PremiumCase_0.Parent.Name == "Lobby" then
            for _, v941 in pairs(l_PremiumCase_0.colorparts:GetChildren()) do
                l_TweenService_0:Create(v941, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                    Color = Color3.fromRGB(76, 172, 49)
                }):Play();
            end;
            wait(2);
            for _, v943 in pairs(l_PremiumCase_0.colorparts:GetChildren()) do
                l_TweenService_0:Create(v943, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                    Color = Color3.fromRGB(172, 172, 13)
                }):Play();
            end;
            wait(2);
            for _, v945 in pairs(l_PremiumCase_0.colorparts:GetChildren()) do
                l_TweenService_0:Create(v945, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                    Color = Color3.fromRGB(123, 24, 172)
                }):Play();
            end;
            wait(2);
            for _, v947 in pairs(l_PremiumCase_0.colorparts:GetChildren()) do
                l_TweenService_0:Create(v947, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                    Color = Color3.fromRGB(0, 100, 172)
                }):Play();
            end;
            wait(2);
            for _, v949 in pairs(l_PremiumCase_0.colorparts:GetChildren()) do
                l_TweenService_0:Create(v949, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                    Color = Color3.fromRGB(172, 115, 0)
                }):Play();
            end;
            wait(2);
            for _, v951 in pairs(l_PremiumCase_0.colorparts:GetChildren()) do
                l_TweenService_0:Create(v951, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                    Color = Color3.fromRGB(172, 0, 0)
                }):Play();
            end;
        end;
        wait(2);
    end;
end)();
if l_LocalPlayer_0:WaitForChild("casesallowed").Value == false then
    workspace.Lobby:WaitForChild("caseprompts"):WaitForChild("chance"):WaitForChild("SurfaceGui"):WaitForChild("TextLabel").Text = "Items are chosen by you";
    l_LocalPlayer_0.casesallowed:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 5312 ]]
        -- upvalues: l_LocalPlayer_0 (copy)
        if l_LocalPlayer_0.casesallowed.Value then
            workspace.Lobby.caseprompts.chance.SurfaceGui.TextLabel.Text = "All items have equal chance";
        end;
    end);
else
    l_LocalPlayer_0.casesallowed:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 5318 ]]
        -- upvalues: l_LocalPlayer_0 (copy)
        if l_LocalPlayer_0.casesallowed.Value == false then
            workspace.Lobby.caseprompts:WaitForChild("chance"):WaitForChild("SurfaceGui"):WaitForChild("TextLabel").Text = "Items are chosen by you";
        end;
    end);
end;
workspace.Lobby:WaitForChild("caseprompts"):WaitForChild("premium"):WaitForChild("ProximityPrompt").ActionText = "Purchase - \238\128\130" .. workspace:WaitForChild("WorkspaceVals"):WaitForChild("catalog"):WaitForChild("Premium Chest"):WaitForChild("price").Value;
workspace.WorkspaceVals.catalog["Premium Chest"].price:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 5326 ]]
    workspace.Lobby.caseprompts.premium.ProximityPrompt.ActionText = "Purchase - \238\128\130" .. workspace.WorkspaceVals.catalog["Premium Chest"].price.Value;
end);
workspace.Lobby:WaitForChild("caseprompts"):WaitForChild("christmas"):WaitForChild("ProximityPrompt").ActionText = "Purchase - \238\128\130" .. workspace:WaitForChild("WorkspaceVals"):WaitForChild("catalog"):WaitForChild("Christmas Chest"):WaitForChild("price").Value;
workspace.WorkspaceVals.catalog["Christmas Chest"].price:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 5331 ]]
    workspace.Lobby.caseprompts.christmas.ProximityPrompt.ActionText = "Purchase - \238\128\130" .. workspace.WorkspaceVals.catalog["Christmas Chest"].price.Value;
end);
if game.PlaceId == workspace.WorkspaceVals:WaitForChild("placebanland").Value then
    workspace.Lobby:WaitForChild("billboard36"):Destroy();
    workspace.Lobby:WaitForChild("billboardpro"):Destroy();
    workspace.Lobby:WaitForChild("partyboard"):Destroy();
end;
local function v952() --[[ Line: 5369 ]] --[[ Name: CheckFirstPerson ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_UserInputService_0 (copy), l_CurrentCamera_0 (copy), v446 (ref), v454 (copy)
    if l_LocalPlayer_0.Character then
        if l_UserInputService_0.MouseBehavior == Enum.MouseBehavior.LockCenter and (l_CurrentCamera_0.CFrame.p - l_CurrentCamera_0.Focus.p).magnitude <= 0.7 then
            if v446 then
                v446 = false;
                v454(l_LocalPlayer_0.Character, false);
                return;
            end;
        elseif v446 == false then
            v446 = true;
            v454(l_LocalPlayer_0.Character, true);
        end;
    end;
end;
if workspace.WorkspaceVals:WaitForChild("mname").Value ~= "" then
    local l_workspace_FirstChild_0 = workspace:FindFirstChild(workspace.WorkspaceVals.mname.Value);
    if l_workspace_FirstChild_0 and l_workspace_FirstChild_0:FindFirstChild("spider") then
        for _, v955 in pairs(l_workspace_FirstChild_0.spider:GetDescendants()) do
            if v955:IsA("BasePart") then
                v955.Transparency = 1;
            end;
        end;
    end;
end;
coroutine.wrap(function() --[[ Line: 5396 ]]
    -- upvalues: v952 (copy)
    while wait(0.3) do
        v952();
    end;
end)();
l_LocalPlayer_0.Idled:Connect(function(v956) --[[ Line: 5418 ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    if v956 >= 60 and l_LocalPlayer_0.autospawn.Value and l_LocalPlayer_0.playing.Value and not workspace.WorkspaceVals.isparty.Value then
        l_LocalPlayer_0.playing.Value = false;
        l_LocalPlayer_0.aafk.Value = not l_LocalPlayer_0.aafk.Value;
        workspace.REs.otherOption:FireServer("playing", false);
    end;
    if v956 >= 1130 and game.PlaceId == 277751860 and workspace.PrivateServerStuff.privatestarter.Value == false and #game.Players:GetPlayers() > 1 then
        game:GetService("TeleportService"):Teleport(game.PlaceId, l_LocalPlayer_0);
    end;
end);
repeat
    wait(0.5);
until l_LocalPlayer_0:WaitForChild("autospawn").Value;
local l_nofloat_0 = workspace:WaitForChild("WorkspaceVals"):WaitForChild("nofloat");
local l_extrar_0 = workspace:WaitForChild("REs"):WaitForChild("extrar");
local v959 = false;
local v960 = {};
l_UserInputService_0.InputBegan:connect(function(v961) --[[ Line: 5434 ]]
    -- upvalues: v959 (ref), v960 (copy), l_LocalPlayer_0 (copy)
    if v961.KeyCode == Enum.KeyCode.W or v961.KeyCode == Enum.KeyCode.Space or v961.KeyCode == Enum.KeyCode.Up or v961.KeyCode == Enum.KeyCode.ButtonA or v961.KeyCode == Enum.KeyCode.ButtonR2 then
        v959 = true;
    end;
    local v962 = false;
    for _, v964 in pairs(v960) do
        if v964[1] == v961 then
            local v965 = tick();
            local v966 = v965 - v964[2];
            local v967 = false;
            for _, v969 in pairs(v964[3]) do
                if math.abs(v966 - v969) < 0.1 then
                    v967 = true;
                end;
            end;
            if v967 then
                if v964[5] == 0 then
                    v964[6] = v965;
                end;
                v964[5] = v964[5] + 1;
            else
                v964[5] = 0;
            end;
            v964[2] = v965;
            v964[3][v964[4]] = v966;
            if v964[4] == 1 then
                v964[4] = 2;
            else
                v964[4] = 1;
            end;
            if v964[5] >= 1 and v965 - v964[6] > 120 and l_LocalPlayer_0.playing.Value and not workspace.WorkspaceVals.isparty.Value then
                v964[6] = v965;
                l_LocalPlayer_0.playing.Value = false;
                l_LocalPlayer_0.aafk.Value = not l_LocalPlayer_0.aafk.Value;
                workspace.REs.otherOption:FireServer("playing", false);
            end;
            v962 = true;
        end;
    end;
    if v962 == false then
        v960[#v960 + 1] = {
            v961, 
            tick(), 
            {
                0, 
                0
            }, 
            1, 
            0, 
            tick()
        };
    end;
end);
if l_UserInputService_0.AccelerometerEnabled or l_UserInputService_0.TouchEnabled and l_UserInputService_0.KeyboardEnabled == false then
    workspace.REs.myDevice:FireServer("mobile");
elseif v13 then
    workspace.REs.myDevice:FireServer("console");
elseif l_UserInputService_0.KeyboardEnabled then
    workspace.REs.myDevice:FireServer("pc");
end;
if l_UserInputService_0.KeyboardEnabled and l_UserInputService_0.AccelerometerEnabled == false and l_UserInputService_0.GyroscopeEnabled == false and not v13 then
    spawn(function() --[[ Line: 5487 ]] --[[ Name: checkmoved ]]
        -- upvalues: v959 (ref), l_LocalPlayer_0 (copy)
        while wait(600) do
            if v959 == false then
                if l_LocalPlayer_0.playing.Value and not workspace.WorkspaceVals.isparty.Value then
                    l_LocalPlayer_0.playing.Value = false;
                    l_LocalPlayer_0.aafk.Value = not l_LocalPlayer_0.aafk.Value;
                    workspace.REs.otherOption:FireServer("playing", false);
                end;
            else
                v959 = false;
            end;
        end;
    end);
    while wait(0.5) do
        if l_nofloat_0.Value then
            l_extrar_0:FireServer();
        end;
    end;
end;