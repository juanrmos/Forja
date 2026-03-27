# Verificar puntos suficientes
execute if score @s puntos matches ..74 run tellraw @s {"text":"Necesitas 75 puntos para esta caja!","color":"red"}
execute if score @s puntos matches ..74 run return 0

# Cobrar puntos y dar item
scoreboard players remove @s puntos 75
loot give @s loot torneo:caja_betterarcheology
tellraw @s {"text":"Abriste una Caja BetterArcheology!","color":"gold","bold":true}
