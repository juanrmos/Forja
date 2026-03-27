execute if score @s puntos matches ..74 run tellraw @s {"text":"Necesitas 75 puntos para esta caja!","color":"red"}
execute if score @s puntos matches ..74 run return 0

scoreboard players remove @s puntos 75
loot give @s loot torneo:caja_artifacts
tellraw @s {"text":"Abriste una Caja Artifacts!","color":"gold","bold":true}
