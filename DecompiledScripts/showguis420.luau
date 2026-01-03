if workspace.WorkspaceVals.isstartplace.Value == false then
    game.Players.LocalPlayer.PlayerGui:WaitForChild("FrontGui", 1200).Enabled = true;
    game.Players.LocalPlayer.PlayerGui:WaitForChild("GameGui").Enabled = true;
    game.Players.LocalPlayer.PlayerGui:WaitForChild("SpectateGui").Enabled = true;
end;