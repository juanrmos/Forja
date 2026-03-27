# Verificar si jugador1 ya salio de ambos vestidores
execute as @a[tag=jugador1] at @s in minecraft:the_nether unless entity @s[x=2147,y=127,z=-567,dx=11,dy=4,dz=6] unless entity @s[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] run function torneo:fase2/anticamp/iniciar

# Si aun esta en cualquiera de los vestidores, seguir esperando
execute as @a[tag=jugador1] at @s in minecraft:the_nether if entity @s[x=2147,y=127,z=-567,dx=11,dy=4,dz=6] run schedule function torneo:fase2/anticamp/detectar_salida 1s
execute as @a[tag=jugador1] at @s in minecraft:the_nether if entity @s[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] run schedule function torneo:fase2/anticamp/detectar_salida 1s
