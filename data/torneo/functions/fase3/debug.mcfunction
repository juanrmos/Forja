# ============================================================
# DEBUG: Spawnear aldeanos de prueba para fase3
# Ejecutar desde el Nether: /function torneo:fase3/debug
# ============================================================

# Limpiar aldeanos de prueba anteriores
execute in minecraft:the_nether run kill @e[type=minecraft:villager,tag=participante]

# Lista 0
execute in minecraft:the_nether run summon minecraft:villager 2204 138 -638 {CustomName:'{"text":"Aldeano_A"}',CustomNameVisible:1b,Tags:["participante","lista0"]}
execute in minecraft:the_nether run summon minecraft:villager 2204 138 -638 {CustomName:'{"text":"Aldeano_B"}',CustomNameVisible:1b,Tags:["participante","lista0"]}

# Lista 1
execute in minecraft:the_nether run summon minecraft:villager 2204 138 -638 {CustomName:'{"text":"Aldeano_C"}',CustomNameVisible:1b,Tags:["participante","lista1"]}
execute in minecraft:the_nether run summon minecraft:villager 2204 138 -638 {CustomName:'{"text":"Aldeano_D"}',CustomNameVisible:1b,Tags:["participante","lista1"]}

# Lista 2
execute in minecraft:the_nether run summon minecraft:villager 2204 138 -638 {CustomName:'{"text":"Aldeano_E"}',CustomNameVisible:1b,Tags:["participante","lista2"]}
execute in minecraft:the_nether run summon minecraft:villager 2204 138 -638 {CustomName:'{"text":"Aldeano_F"}',CustomNameVisible:1b,Tags:["participante","lista2"]}