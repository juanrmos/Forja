tag @a remove candidato
tag @a remove jugador1
tag @a remove jugador2

execute store result score #Debiles vars_torneo if entity @a[tag=debil,gamemode=!spectator]

execute if score #Debiles vars_torneo matches 2.. run function torneo:setup/ruleta_debil
execute if score #Debiles vars_torneo matches ..1 run function torneo:setup/ruleta_normal