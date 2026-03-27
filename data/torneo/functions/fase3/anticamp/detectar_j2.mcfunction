# Verificar si jugador2 volvio a su vestidor
execute as @e[tag=jugador2] at @s in minecraft:the_nether if entity @s[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] run function torneo:fase3/anticamp/ejecutar_j2

# Loop mientras el combate siga activo
execute if entity @e[tag=combate_activo] run schedule function torneo:fase3/anticamp/detectar_j2 1s