# ============================================================
# Abre el sistema de apuestas para la fase 2.
# Se llama desde: vestidor/countdown_inicio
# ============================================================

tag @a add apuestas_abiertas
scoreboard players set @a apuesta_j1 0
scoreboard players set @a apuesta_j2 0

# --- MANIQUI JUGADOR1 ---
execute in minecraft:the_nether run summon minecraft:armor_stand 2208 138 -630 {Tags:["maniqui_j1"],NoGravity:1b,Silent:1b,ShowArms:1b,Rotation:[180f,0f],ArmorItems:[{id:"advancednetherite:netherite_diamond_boots",Count:1b},{id:"advancednetherite:netherite_diamond_leggings",Count:1b},{id:"advancednetherite:netherite_diamond_chestplate",Count:1b},{id:"advancednetherite:netherite_diamond_helmet",Count:1b}]}

# --- MANIQUI JEFE ---
execute in minecraft:the_nether run summon minecraft:armor_stand 2200 138 -630 {Tags:["maniqui_jefe"],NoGravity:1b,Silent:1b,ShowArms:1b,Rotation:[180f,0f],ArmorItems:[{id:"cataclysm:ignitium_boots",Count:1b},{id:"cataclysm:ignitium_leggings",Count:1b},{id:"cataclysm:ignitium_chestplate",Count:1b},{id:"alexscaves:hood_of_darkness",Count:1b}]}
execute in minecraft:the_nether as @e[tag=maniqui_jefe] run data modify entity @s CustomName set value '{"text":"???","color":"dark_red","bold":true}'
execute in minecraft:the_nether as @e[tag=maniqui_jefe] run data modify entity @s CustomNameVisible set value 1b

# --- CARTELES JUGADOR1 ---
execute in minecraft:the_nether run setblock 2209 141 -632 minecraft:oak_wall_sign[facing=north]{front_text:{messages:['{"text":"[ 50 puntos ]","color":"gold","bold":true,"clickEvent":{"action":"run_command","value":"/function torneo:apuestas/apostar_50_j1"}}','{"text":"Apostar a","color":"white"}','{"text":"Jugador 1","color":"green","bold":true}','{"text":""}'],color:"black",has_glowing_text:0b}}
execute in minecraft:the_nether run setblock 2208 141 -632 minecraft:oak_wall_sign[facing=north]{front_text:{messages:['{"text":"[ 100 puntos ]","color":"gold","bold":true,"clickEvent":{"action":"run_command","value":"/function torneo:apuestas/apostar_100_j1"}}','{"text":"Apostar a","color":"white"}','{"text":"Jugador 1","color":"green","bold":true}','{"text":""}'],color:"black",has_glowing_text:0b}}
execute in minecraft:the_nether run setblock 2207 141 -632 minecraft:oak_wall_sign[facing=north]{front_text:{messages:['{"text":"[ ALL IN ]","color":"dark_red","bold":true,"clickEvent":{"action":"run_command","value":"/function torneo:apuestas/apostar_allin_j1"}}','{"text":"Apostar a","color":"white"}','{"text":"Jugador 1","color":"green","bold":true}','{"text":""}'],color:"black",has_glowing_text:0b}}

# --- LETRERO NOMBRE JUGADOR1 ---
execute in minecraft:the_nether run setblock 2206 139 -632 minecraft:oak_wall_sign[facing=north]{front_text:{messages:['{"selector":"@a[tag=jugador1]","color":"green","bold":true}','{"text":""}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}

# --- CARTELES JEFE ---
execute in minecraft:the_nether run setblock 2201 141 -632 minecraft:oak_wall_sign[facing=north]{front_text:{messages:['{"text":"[ 50 puntos ]","color":"gold","bold":true,"clickEvent":{"action":"run_command","value":"/function torneo:apuestas/apostar_50_j2"}}','{"text":"Apostar a","color":"white"}','{"text":"Jefe","color":"red","bold":true}','{"text":""}'],color:"black",has_glowing_text:0b}}
execute in minecraft:the_nether run setblock 2200 141 -632 minecraft:oak_wall_sign[facing=north]{front_text:{messages:['{"text":"[ 100 puntos ]","color":"gold","bold":true,"clickEvent":{"action":"run_command","value":"/function torneo:apuestas/apostar_100_j2"}}','{"text":"Apostar a","color":"white"}','{"text":"Jefe","color":"red","bold":true}','{"text":""}'],color:"black",has_glowing_text:0b}}
execute in minecraft:the_nether run setblock 2199 141 -632 minecraft:oak_wall_sign[facing=north]{front_text:{messages:['{"text":"[ ALL IN ]","color":"dark_red","bold":true,"clickEvent":{"action":"run_command","value":"/function torneo:apuestas/apostar_allin_j2"}}','{"text":"Apostar a","color":"white"}','{"text":"Jefe","color":"red","bold":true}','{"text":""}'],color:"black",has_glowing_text:0b}}

# --- LETRERO NOMBRE JEFE ---
execute in minecraft:the_nether run setblock 2202 139 -632 minecraft:oak_wall_sign[facing=north]{front_text:{messages:['{"text":"???","color":"dark_red","bold":true}','{"text":""}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
