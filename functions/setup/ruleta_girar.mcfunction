# Anuncio de la ruleta
title @a title {"text":"RULETA DE COMBATE","color":"dark_red","bold":true}
title @a subtitle {"text":"Seleccionando combatientes...","color":"yellow"}
playsound minecraft:ui.button.click master @a

# Seleccionar Jugador 1 aleatoriamente entre los candidatos
execute as @a[tag=candidato,limit=1,sort=random] run function torneo:setup/asignar_sala1

# Seleccionar Jugador 2 aleatoriamente entre los candidatos restantes
execute as @a[tag=candidato,limit=1,sort=random] run function torneo:setup/asignar_sala2

# Limpiar tag temporal de los no seleccionados
tag @a remove candidato

# Anunciar combatientes al server
tellraw @a [{"text":"--- COMBATE ---","color":"dark_red","bold":true}]
execute as @a[tag=jugador1] run tellraw @a [{"selector":"@s","color":"red"},{"text":" VS ","color":"white"},{"selector":"@a[tag=jugador2]","color":"blue"}]
tellraw @a [{"text":"Combatientes, vayan a sus vestidores!","color":"yellow"}]

# Iniciar la espera
function torneo:setup/init
