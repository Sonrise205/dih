game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false);
script.Parent.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui");
game.Players.LocalPlayer.PlayerGui:SetTopbarTransparency(1);
local l_TextLabel_0 = script.Parent:WaitForChild("Frame"):WaitForChild("TextLabel");
while true do
    wait(0.6);
    l_TextLabel_0.Text = "\232\189\189\229\133\165\228\184\173.";
    wait(0.6);
    l_TextLabel_0.Text = "\232\189\189\229\133\165\228\184\173..";
    wait(0.6);
    l_TextLabel_0.Text = "\232\189\189\229\133\165\228\184\173...";
    wait(0.6);
    l_TextLabel_0.Text = "\232\189\189\229\133\165\228\184\173";
end;