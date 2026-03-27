execute if score @s puntos matches ..99 run tellraw @s {"text":"Necesitas 100 puntos!","color":"red"}
execute if score @s puntos matches ..99 run return 0
scoreboard players remove @s puntos 100
give @s iceandfire:armor_black_leggings 1
tellraw @s {"text":"Compraste el pantalon de Black Dragon!","color":"dark_gray"}