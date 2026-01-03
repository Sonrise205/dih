return function(v0) --[[ Line: 12 ]]
    return (v0:sub(#v0 - ((v0:reverse():find("%u") or #v0 + 1) - 1)):gsub("%d+$", ""));
end;