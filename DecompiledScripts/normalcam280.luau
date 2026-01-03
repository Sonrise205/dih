if game.Players.LocalPlayer.inround.Value == false and game.Players.LocalPlayer.timesspawned.Value >= 2 and not workspace.WorkspaceVals.isparty.Value then
    workspace.CurrentCamera.CameraSubject = game.Players.LocalPlayer.Character.Humanoid;
    workspace.CurrentCamera.CameraType = "Custom";
    workspace.CurrentCamera.FieldOfView = 70;
end;
if workspace.WorkspaceVals.cammname.Value == "Deadly Dogfight" or workspace.WorkspaceVals.cammname.Value == "Tank Attack" then
    local l_UserInputService_0 = game:GetService("UserInputService");
    l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.Default;
    l_UserInputService_0.MouseIconEnabled = true;
    if workspace.WorkspaceVals.isparty.Value == false then
        game.Players.LocalPlayer.CameraMinZoomDistance = 12.5;
        game.Players.LocalPlayer.CameraMaxZoomDistance = 12.5;
        coroutine.wrap(function() --[[ Line: 14 ]]
            wait();
            game.Players.LocalPlayer.CameraMinZoomDistance = 0.5;
            game.Players.LocalPlayer.CameraMaxZoomDistance = 38.5;
        end)();
    end;
end;