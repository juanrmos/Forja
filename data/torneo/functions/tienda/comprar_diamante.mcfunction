execute if score @s puntos matches ..49 run tellraw @s {"text":"Necesitas 50 puntos!","color":"red"}
execute if score @s puntos matches ..49 run return 0
scoreboard players remove @s puntos 50
give @s minecraft:diamond 8
tellraw @s {"text":"Compraste 8 diamantes!","color":"aqua"}
