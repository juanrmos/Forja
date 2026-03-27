scoreboard players remove #Countdown vars_torneo 1
execute store result bossbar torneo:fase1 value run scoreboard players get #Countdown vars_torneo

# Sonido de tick en los ultimos 5 segundos
execute if score #Countdown vars_torneo matches 1..5 run playsound minecraft:ui.button.click master @a

execute if score #Countdown vars_torneo matches 1.. run schedule function torneo:fase1/countdown 1s
execute if score #Countdown vars_torneo matches ..0 run function torneo:fase1/teletransporte
