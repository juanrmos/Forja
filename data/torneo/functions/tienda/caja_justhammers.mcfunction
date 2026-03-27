execute if score @s puntos matches ..99 run tellraw @s {"text":"Necesitas 100 puntos para esta caja!","color":"red"}
execute if score @s puntos matches ..99 run return 0

scoreboard players remove @s puntos 100
loot give @s loot torneo:caja_justhammers
tellraw @s {"text":"Abriste una Caja JustHammers!","color":"gold","bold":true}
