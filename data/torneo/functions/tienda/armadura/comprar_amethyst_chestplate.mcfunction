execute if score @s puntos matches ..99 run tellraw @s {"text":"Necesitas 100 puntos!","color":"red"}
execute if score @s puntos matches ..99 run return 0
scoreboard players remove @s puntos 100
give @s iceandfire:armor_amethyst_chestplate 1
tellraw @s {"text":"Compraste el peto de Amethyst Dragon!","color":"dark_purple"}
