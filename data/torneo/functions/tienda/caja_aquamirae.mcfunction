execute if score @s puntos matches ..49 run tellraw @s {"text":"Necesitas 50 puntos para esta caja!","color":"red"}
execute if score @s puntos matches ..49 run return 0

scoreboard players remove @s puntos 50
loot give @s loot torneo:caja_aquamirae
tellraw @s {"text":"Abriste una Caja Aquamirae!","color":"gold","bold":true}
