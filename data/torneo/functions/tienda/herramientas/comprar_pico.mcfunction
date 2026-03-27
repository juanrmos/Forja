execute if score @s puntos matches ..299 run tellraw @s {"text":"Necesitas 300 puntos!","color":"red"}
execute if score @s puntos matches ..299 run return 0
scoreboard players remove @s puntos 300
give @s minecraft:netherite_pickaxe{Enchantments:[{id:"minecraft:unbreaking",lvl:3},{id:"minecraft:mending",lvl:1},{id:"minecraft:fortune",lvl:3}]} 1
tellraw @s {"text":"Compraste el pico de netherita!","color":"dark_purple"}
