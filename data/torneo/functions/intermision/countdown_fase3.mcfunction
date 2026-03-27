scoreboard players remove #Intermision vars_torneo 1
execute store result bossbar torneo:intermision value run scoreboard players get #Intermision vars_torneo

execute if score #Intermision vars_torneo matches 1.. run schedule function torneo:intermision/countdown_fase3 1s
execute if score #Intermision vars_torneo matches ..0 run function torneo:intermision/fin_fase3
