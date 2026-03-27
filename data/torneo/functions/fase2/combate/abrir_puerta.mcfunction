# Eliminar bossbar de preparacion
bossbar remove torneo:vestidor

# Abrir puerta vestidor 1
execute in minecraft:the_nether run fill 2158 128 -566 2158 130 -562 minecraft:air
# Abrir puerta vestidor 2
execute in minecraft:the_nether run fill 2250 128 -562 2250 130 -566 minecraft:air

# Sonido
schedule function torneo:sonidos/vestidores_abrir 5t


title @a title {"text":"¡ANIQUILALOS!","color":"dark_red","bold":true}

# Iniciar combate
function torneo:fase2/combate/iniciar

# Iniciar deteccion de salida del vestidor para anticamp
execute in minecraft:the_nether run schedule function torneo:fase2/anticamp/detectar_salida 1s
