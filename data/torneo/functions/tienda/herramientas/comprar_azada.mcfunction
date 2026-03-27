execute if score @s puntos matches ..99 run tellraw @s {"text":"Necesitas 100 puntos!","color":"red"}
execute if score @s puntos matches ..99 run return 0
scoreboard players remove @s puntos 100
give @s minecraft:netherite_hoe{Enchantments:[{id:"minecraft:unbreaking",lvl:3},{id:"minecraft:mending",lvl:1}]} 1
tellraw @s {"text":"Compraste la azada de netherita!","color":"dark_purple"}
