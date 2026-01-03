inventory = require(game.ReplicatedStorage.Inventory);
Items = {
    {
        "Gingerbread Pal", 
        5
    }, 
    {
        "Sprinkling Snowflakes", 
        10
    }, 
    {
        "Snowman Title", 
        15
    }, 
    {
        "Santa's Sleigh", 
        18
    }, 
    {
        "Tinsel Ring", 
        20
    }, 
    {
        "Festive Cookie", 
        25
    }, 
    {
        "Frosted Santa", 
        30
    }, 
    {
        "Flurry Tree", 
        35
    }, 
    {
        "Festive Tree", 
        40
    }, 
    {
        "Merry Snowflake", 
        50
    }, 
    {
        "Global Snowglobe", 
        60
    }, 
    {
        "Suspicious Present", 
        75
    }, 
    {
        "North Star", 
        90
    }, 
    {
        "Polygonal Snowman", 
        120
    }, 
    {
        "Claus", 
        180
    }, 
    {
        "Snowman Gun", 
        240
    }, 
    {
        "Little Penguin", 
        360
    }, 
    {
        "Bauble Master", 
        500
    }, 
    {
        "Baubillionaire", 
        2500
    }
};
return {
    getNextItem = function(_, v1) --[[ Line: 26 ]] --[[ Name: getNextItem ]]
        return Items[v1 + 1];
    end
};