execute if score @s puntos matches ..149 run tellraw @s {"text":"Necesitas 150 puntos!","color":"red"}
execute if score @s puntos matches ..149 run return 0
scoreboard players remove @s puntos 150
give @s aquaculture:neptunium_leggings 1
tellraw @s {"text":"Compraste el pantalon Neptunium!","color":"aqua"}