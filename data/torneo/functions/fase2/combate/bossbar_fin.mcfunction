bossbar remove torneo:combate
title @a title {"text":"Tiempo agotado!","color":"dark_red","bold":true}
playsound minecraft:entity.wither.death master @a

# Matar al jugador1 (detectar lo tomara como derrota)
kill @a[tag=jugador1]
