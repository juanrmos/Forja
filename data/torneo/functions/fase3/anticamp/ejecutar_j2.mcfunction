# @s = jugador2 dentro del vestidor (fase3)
scoreboard players remove @s anticamp 1

# Mostrar contador SOLO al jugador infractor
title @s title {"score":{"name":"@s","objective":"anticamp"},"color":"dark_red","bold":true}
title @s subtitle {"text":"Vuelve al combate!","color":"red"}

# Si llega a 0: kill directo
execute if score @s anticamp matches ..0 run kill @s
