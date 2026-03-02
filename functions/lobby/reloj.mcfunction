bossbar set torneo:contador players @a
scoreboard players remove Global tiempo_evento 1
execute store result bossbar torneo:contador value run scoreboard players get Global tiempo_evento
execute if score Global tiempo_evento matches 1.. run schedule function torneo:lobby/reloj 1s
execute if score Global tiempo_evento matches 0 run playsound minecraft:entity.wither.spawn master @a
execute if score Global tiempo_evento matches 0 run function torneo:lobby/teletransporte
