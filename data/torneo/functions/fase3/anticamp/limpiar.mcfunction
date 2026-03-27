# Cancelar loop de anticamp
schedule clear torneo:fase3/anticamp/detectar_salida
schedule clear torneo:fase3/anticamp/detectar_j1
schedule clear torneo:fase3/anticamp/detectar_j2


# Limpiar telarana de ambos vestidores
execute in minecraft:the_nether run fill 2147 127 -567 2158 131 -561 minecraft:air replace minecraft:cobweb
execute in minecraft:the_nether run fill 2251 127 -567 2261 131 -561 minecraft:air replace minecraft:cobweb

# Resetear contador anticamp
scoreboard players set @e[tag=jugador1] anticamp 3
scoreboard players set @e[tag=jugador2] anticamp 3