# ============================================================
# Cierra el sistema de apuestas.
# Se llama desde: vestidor/abrir_puerta
# ============================================================

tag @a remove apuestas_abiertas

# Eliminar maniquies
execute in minecraft:the_nether run kill @e[tag=maniqui_j1]
execute in minecraft:the_nether run kill @e[tag=maniqui_j2]
execute in minecraft:the_nether run kill @e[tag=maniqui_jefe]

# Eliminar carteles y letreros de nombre
execute in minecraft:the_nether run setblock 2209 141 -632 minecraft:air
execute in minecraft:the_nether run setblock 2208 141 -632 minecraft:air
execute in minecraft:the_nether run setblock 2207 141 -632 minecraft:air
execute in minecraft:the_nether run setblock 2206 139 -632 minecraft:air
execute in minecraft:the_nether run setblock 2201 141 -632 minecraft:air
execute in minecraft:the_nether run setblock 2200 141 -632 minecraft:air
execute in minecraft:the_nether run setblock 2199 141 -632 minecraft:air
execute in minecraft:the_nether run setblock 2202 139 -632 minecraft:air
