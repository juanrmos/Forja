execute if score @s puntos matches ..249 run tellraw @s {"text":"Necesitas 250 puntos!","color":"red"}
execute if score @s puntos matches ..249 run return 0
scoreboard players remove @s puntos 250
give @s minecraft:netherite_sword{Enchantments:[{id:"minecraft:unbreaking",lvl:3},{id:"minecraft:mending",lvl:1}]} 1
tellraw @s {"text":"Compraste la espada de netherita!","color":"dark_purple"}
