execute if score @s puntos matches ..99 run tellraw @s {"text":"Necesitas 100 puntos!","color":"red"}
execute if score @s puntos matches ..99 run return 0
scoreboard players remove @s puntos 100
give @s minecraft:netherite_ingot 2
tellraw @s {"text":"Compraste 2 lingotes de netherita!","color":"dark_purple"}
