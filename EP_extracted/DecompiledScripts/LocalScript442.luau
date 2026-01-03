for _, v1 in pairs(game.ReplicatedStorage.localpetscripts:GetChildren()) do
    v1:clone().Parent = script.Parent;
end;