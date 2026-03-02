tellraw @a {"text":"=== DEBUG POSICIONES SALAS ===","color":"gold","bold":true}

# Muestra posición EXACTA de TODOS los jugadores
execute as @a run tellraw @a [{"text":"? Jugador: ","color":"white"},{"selector":"@s"},{"text":" | Pos: X=","color":"yellow"},{"nbt":"Pos[0]","entity":"@s"},{"text":" Y=","color":"yellow"},{"nbt":"Pos[1]","entity":"@s"},{"text":" Z=","color":"yellow"},{"nbt":"Pos[2]","entity":"@s"}]

# Prueba con tus cajas actuales
execute if entity @a[x=2147,y=127,z=-567,dx=11,dy=4,dz=6] run tellraw @a {"text":"? Sala1 DETECTADA con caja actual","color":"green"}
execute if entity @a[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] run tellraw @a {"text":"? Sala2 DETECTADA con caja actual","color":"green"}

tellraw @a {"text":"(Párate en el CENTRO de Sala1 y corre /function torneo:test_debug, luego en Sala2)","color":"red"}