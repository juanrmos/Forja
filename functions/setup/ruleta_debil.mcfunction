# Marcar solo debiles como candidatos
tag @a[tag=debil,gamemode=!spectator] add candidato

title @a title {"text":"RULETA - CATEGORIA DEBIL","color":"dark_purple","bold":true}
title @a subtitle {"text":"Seleccionando combatientes...","color":"yellow"}
playsound minecraft:ui.button.click master @a

execute as @a[tag=candidato,limit=1,sort=random] run function torneo:setup/asignar_sala1
execute as @a[tag=candidato,limit=1,sort=random] run function torneo:setup/asignar_sala2

tag @a remove candidato

tellraw @a [{"text":"--- COMBATE CATEGORIA DEBIL ---","color":"dark_purple","bold":true}]
execute as @a[tag=jugador1] run tellraw @a [{"selector":"@s","color":"red"},{"text":" VS ","color":"white"},{"selector":"@a[tag=jugador2]","color":"blue"}]
tellraw @a [{"text":"Los combatientes seran teletransportados en 5 segundos!","color":"yellow"}]

function torneo:setup/countdown_tp
