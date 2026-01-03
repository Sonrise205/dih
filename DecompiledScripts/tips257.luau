tips = {
    "Items in the shop can help you on your journey to win the game.", 
    "Hey, sometimes the other players are just having a really lucky day.", 
    "The purple '?' spaces either help you or slows you down.", 
    "It's okay to lose once in a while, it's just a game after all.", 
    "Winning minigames in Epic Party counts as regular wins.", 
    "Epic Party took around 10 months to fully develop.", 
    "Epic Party is just Epic Minigames but instead of a lobby, you get to play on a board and compete for cool rewards!", 
    "Nintendo hasn't filed a lawsuit yet sooo... that's uh... pretty good.", 
    "Quick mode always requires 6 players in order for the game to be enjoyable with multiple people while being fast.", 
    "Lobbies made by players can support up to 12 players! But be aware that the game will take longer than usual.", 
    "Red spaces loses you coins while green ones gives you coins!", 
    "The items in the Epic Pass are limited and will never be sold in the regular shop.", 
    "'Victory at all costs, victory in spite of all terror, victory however long and hard the road may be; for without victory there is no survival.' ~Winston Churchill", 
    "Transportation devices, like the cannon, can help you traverse around the map faster.", 
    "Some NPCS at purple spaces may give you an item instead of coins.", 
    "The Millionaire title can be earned by reaching 1 million coins.", 
    "Epic Party was developed by TheSteelEagle and worthyshiningkazoo.", 
    "There is an item in the shop that allows your roll to be doubled.", 
    "Green = good, Red = Bad.", 
    "You know, seeing the sun once in a while is quite healthy!", 
    "You can hold multiple items at once during a match. However, you can only use 1 per round.", 
    "Using items greatly increases your points towards the Epic Pass.", 
    "Points are calculated by your performance per match.", 
    "In the end, everyone wins, you just get more points depending on how well you did."
};
while true do
    script.Parent.Text = tips[math.random(1, #tips)];
    wait(60);
end;