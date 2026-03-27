execute if score @s puntos matches ..99 run tellraw @s {"text":"Necesitas 100 puntos!","color":"red"}
execute if score @s puntos matches ..99 run return 0
scoreboard players remove @s puntos 100
give @s advancednetherite:netherite_gold_ingot 1
tellraw @s {"text":"Compraste un lingote de Netherite Gold!","color":"gold"}
