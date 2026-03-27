execute if score @s puntos matches ..49 run tellraw @s {"text":"Necesitas 50 puntos!","color":"red"}
execute if score @s puntos matches ..49 run return 0
scoreboard players remove @s puntos 50
give @s minecraft:netherite_upgrade_smithing_template 1
tellraw @s {"text":"Compraste una placa de mejora!","color":"dark_gray"}
