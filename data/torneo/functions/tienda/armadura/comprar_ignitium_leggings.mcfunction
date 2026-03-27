execute if score @s puntos matches ..999 run tellraw @s {"text":"Necesitas 1000 puntos!","color":"red"}
execute if score @s puntos matches ..999 run return 0
scoreboard players remove @s puntos 1000
give @s cataclysm:ignitium_leggings 1
tellraw @s {"text":"Compraste el pantalon Ignitium!","color":"dark_red"}
