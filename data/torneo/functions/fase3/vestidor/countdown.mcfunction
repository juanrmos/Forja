scoreboard players remove #Preparacion vars_torneo 1
execute store result bossbar torneo:vestidor value run scoreboard players get #Preparacion vars_torneo

# Sonido de tick en los ultimos 5 segundos
execute if score #Preparacion vars_torneo matches 1..5 run playsound minecraft:ui.button.click master @a

execute if score #Preparacion vars_torneo matches 1.. run schedule function torneo:fase3/vestidor/countdown 1s
execute if score #Preparacion vars_torneo matches ..0 run function torneo:fase3/vestidor/abrir_puerta
