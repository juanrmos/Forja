execute if score @s puntos matches ..349 run tellraw @s {"text":"Necesitas 350 puntos!","color":"red"}
execute if score @s puntos matches ..349 run return 0
scoreboard players remove @s puntos 350
give @s advancednetherite:netherite_gold_chestplate 1
tellraw @s {"text":"Compraste el peto Netherite Gold!","color":"gold"}
