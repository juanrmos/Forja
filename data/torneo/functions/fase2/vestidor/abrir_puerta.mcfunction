# Eliminar bossbar de preparacion
bossbar remove torneo:vestidor

# Abrir puerta vestidor 1
execute in minecraft:the_nether run fill 2158 128 -566 2158 130 -562 minecraft:air
# Abrir puerta vestidor 2
execute in minecraft:the_nether run fill 2250 128 -562 2250 130 -566 minecraft:air


title @a title {"text":"PELEA!","color":"dark_red","bold":true}

function torneo:apuestas/cerrar

function torneo:fase2/combate/iniciar