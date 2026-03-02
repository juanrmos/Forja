# Marcar todos como candidatos
tag @a[gamemode=!spectator] add candidato

execute store result score #Candidatos vars_torneo if entity @a[tag=candidato]
execute if score #Candidatos vars_torneo matches ..1 run tellraw @a {"text":"Se necesitan al menos 2 jugadores para iniciar.","color":"red"}
execute if score #Candidatos vars_torneo matches ..1 run tag @a remove candidato

execute if score #Candidatos vars_torneo matches 2.. run title @a title {"text":"RULETA DE COMBATE","color":"dark_red","bold":true}
execute if score #Candidatos vars_torneo matches 2.. run title @a subtitle {"text":"Seleccionando combatientes...","color":"yellow"}
execute if score #Candidatos vars_torneo matches 2.. run playsound minecraft:ui.button.click master @a

execute if score #Candidatos vars_torneo matches 2.. as @a[tag=candidato,limit=1,sort=random] run function torneo:setup/asignar_sala1
execute if score #Candidatos vars_torneo matches 2.. as @a[tag=candidato,limit=1,sort=random] run function torneo:setup/asignar_sala2

tag @a remove candidato

execute if score #Candidatos vars_torneo matches 2.. run tellraw @a [{"text":"--- COMBATE ---","color":"dark_red","bold":true}]
execute if score #Candidatos vars_torneo matches 2.. as @a[tag=jugador1] run tellraw @a [{"selector":"@s","color":"red"},{"text":" VS ","color":"white"},{"selector":"@a[tag=jugador2]","color":"blue"}]
execute if score #Candidatos vars_torneo matches 2.. run tellraw @a [{"text":"Los combatientes seran teletransportados en 5 segundos!","color":"yellow"}]

execute if score #Candidatos vars_torneo matches 2.. run function torneo:setup/countdown_tp
