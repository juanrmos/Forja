# ============================================================
# ANTICAMP: castigar a quien vuelve a su vestidor
# ============================================================
execute in minecraft:the_nether run execute if block 2158 128 -566 minecraft:air as @a[tag=jugador1,x=2147,y=127,z=-567,dx=11,dy=4,dz=6] run scoreboard players add @s tiempo_cobarde 1
execute in minecraft:the_nether run execute if block 2158 128 -566 minecraft:air as @a[tag=jugador2,x=2251,y=127,z=-567,dx=10,dy=4,dz=6] run scoreboard players add @s tiempo_cobarde 1

# Perdon si volvio a la arena
execute in minecraft:the_nether run execute as @a[scores={tiempo_cobarde=1..},tag=jugador1] unless entity @s[x=2147,y=127,z=-567,dx=11,dy=4,dz=6] run scoreboard players set @s tiempo_cobarde 0
execute in minecraft:the_nether run execute as @a[scores={tiempo_cobarde=1..},tag=jugador2] unless entity @s[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] run scoreboard players set @s tiempo_cobarde 0

# Advertencia a los 3 segundos
execute as @a[scores={tiempo_cobarde=3}] run title @s title {"text":"Vuelve a la arena!","color":"dark_red","bold":true}
execute as @a[scores={tiempo_cobarde=3}] run playsound minecraft:entity.warden.heartbeat master @s

# Kill a los 5 segundos
execute as @a[scores={tiempo_cobarde=5}] run kill @s
execute as @a[scores={tiempo_cobarde=5..}] run scoreboard players set @s tiempo_cobarde 0

# ============================================================
# ANTI-TRAMPA: matar a cualquier no-combatiente en la arena
# AJUSTA estas coordenadas al area real de tu arena
# ============================================================
execute in minecraft:the_nether run execute as @a[gamemode=!spectator,x=2159,y=125,z=-568,dx=90,dy=10,dz=10] unless entity @s[tag=jugador1] unless entity @s[tag=jugador2] run kill @s

# Lava de vuelta en los pasillos de los vestidores
execute in minecraft:the_nether run fill 2148 127 -566 2157 127 -561 minecraft:lava replace minecraft:nether_brick_fence
execute in minecraft:the_nether run fill 2252 127 -566 2260 127 -561 minecraft:lava replace minecraft:nether_brick_fence

# Loop mientras la puerta siga abierta
execute in minecraft:the_nether run execute if block 2158 128 -566 minecraft:air run schedule function torneo:arena/bucle_pelea 1s
