schedule clear torneo:fase3/combate/bossbar_countdown
schedule clear torneo:fase3/combate/detectar
bossbar remove torneo:combate
title @a title {"text":"Tiempo agotado!","color":"dark_red","bold":true}
playsound minecraft:entity.wither.death master @a
execute in minecraft:the_nether run kill @e[tag=jugador1]
execute in minecraft:the_nether run kill @e[tag=jugador2]
function torneo:fase3/combate/empate