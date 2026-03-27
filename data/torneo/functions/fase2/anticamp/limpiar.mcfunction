# Cancelar loop de anticamp
schedule clear torneo:fase2/anticamp/detectar
schedule clear torneo:fase2/anticamp/detectar_salida

# Limpiar telarana de ambos vestidores
execute in minecraft:the_nether run fill 2147 127 -567 2158 131 -561 minecraft:air replace minecraft:cobweb
execute in minecraft:the_nether run fill 2251 127 -567 2261 131 -561 minecraft:air replace minecraft:cobweb

# Resetear contador anticamp
scoreboard players set @a[tag=jugador1] anticamp 3
scoreboard players set @a[tag=jugador2] anticamp 3
