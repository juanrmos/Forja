execute if score @s puntos matches ..29 run tellraw @s {"text":"Necesitas 30 puntos!","color":"red"}
execute if score @s puntos matches ..29 run return 0
scoreboard players remove @s puntos 30
give @s minecraft:emerald 32
tellraw @s {"text":"Compraste 32 esmeraldas!","color":"green"}
