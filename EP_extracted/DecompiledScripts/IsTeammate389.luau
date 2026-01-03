return function(v0, v1) --[[ Line: 8 ]]
    if not v0 or not v1 then
        return nil;
    else
        return v0 and v1 and v0:IsA("Player") and v1:IsA("Player") and v0.Neutral == false and v1.Neutral == false and v0.TeamColor == v1.TeamColor;
    end;
end;