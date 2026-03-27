execute if score @s puntos matches ..399 run tellraw @s {"text":"Necesitas 400 puntos!","color":"red"}
execute if score @s puntos matches ..399 run return 0
scoreboard players remove @s puntos 400
give @s advancednetherite:netherite_diamond_chestplate 1
tellraw @s {"text":"Compraste el peto Netherite Diamond!","color":"blue"}
