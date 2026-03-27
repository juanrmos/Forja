# Verificar si jugador1 volvio a su vestidor
execute as @e[tag=jugador1] at @s in minecraft:the_nether if entity @s[x=2147,y=127,z=-567,dx=11,dy=4,dz=6] run function torneo:fase3/anticamp/ejecutar_j1

# Loop mientras el combate siga activo
execute if entity @e[tag=combate_activo] run schedule function torneo:fase3/anticamp/detectar_j1 1s