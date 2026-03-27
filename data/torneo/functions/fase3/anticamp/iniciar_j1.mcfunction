# Coloca telarana solo en el vestidor de jugador1
execute in minecraft:the_nether run fill 2147 127 -567 2158 131 -561 minecraft:cobweb replace minecraft:air

# Inicializar contador anticamp si no esta inicializado
execute as @e[tag=jugador1] if score @s anticamp matches ..0 run scoreboard players set @s anticamp 3

# Iniciar loop de deteccion
schedule function torneo:fase3/anticamp/detectar_j1 5s