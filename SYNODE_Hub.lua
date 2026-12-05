if game.GameId == 73885730 then -- PrisonLife
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Zdscsf/Synode_Hub/refs/heads/main/Games/PrisonLife.txt"))()
    print("Prison")
elseif game.GameId == 504035427 then -- Zombie Attack
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Zdscsf/Synode_Hub/refs/heads/main/Games/Zombie%20Attack.lua"))()
else
    game.Players.LocalPlayer:kick("Game is not in SYNODE Hub! Join Discord.gg/XHtHQBuKmk for more informations")
end
