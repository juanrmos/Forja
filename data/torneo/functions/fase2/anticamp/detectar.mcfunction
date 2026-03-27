# Verificar si jugador1 volvio a cualquier vestidor
execute as @a[tag=jugador1] at @s in minecraft:the_nether if entity @s[x=2147,y=127,z=-567,dx=11,dy=4,dz=6] run function torneo:fase2/anticamp/ejecutar_j1
execute as @a[tag=jugador1] at @s in minecraft:the_nether if entity @s[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] run function torneo:fase2/anticamp/ejecutar_j1

# Verificar si jugador2 volvio a cualquier vestidor (fase3)
execute as @a[tag=jugador2] at @s in minecraft:the_nether if entity @s[x=2147,y=127,z=-567,dx=11,dy=4,dz=6] run function torneo:fase2/anticamp/ejecutar_j2
execute as @a[tag=jugador2] at @s in minecraft:the_nether if entity @s[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] run function torneo:fase2/anticamp/ejecutar_j2

# Loop mientras el combate siga activo
execute if entity @a[tag=combate_activo] run schedule function torneo:fase2/anticamp/detectar 1s