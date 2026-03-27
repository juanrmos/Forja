execute if score @s puntos matches ..999 run tellraw @s {"text":"Necesitas 1000 puntos!","color":"red"}
execute if score @s puntos matches ..999 run return 0
scoreboard players remove @s puntos 1000
give @s cataclysm:ignitium_boots 1
tellraw @s {"text":"Compraste las botas Ignitium!","color":"dark_red"}
