# Coloca telarana en ambos vestidores para ralentizar al jugador
# MODIFICAR coordenadas si los vestidores cambian
execute in minecraft:the_nether run fill 2147 127 -567 2158 131 -561 minecraft:cobweb replace minecraft:air
execute in minecraft:the_nether run fill 2251 127 -567 2261 131 -561 minecraft:cobweb replace minecraft:air

# Inicializar contador anticamp si no esta inicializado
execute as @a[tag=jugador1] if score @s anticamp matches ..0 run scoreboard players set @s anticamp 3
execute as @a[tag=jugador2] if score @s anticamp matches ..0 run scoreboard players set @s anticamp 3

# Iniciar loop de deteccion
schedule function torneo:fase2/anticamp/detectar 1s
