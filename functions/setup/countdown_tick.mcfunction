scoreboard players remove #CuentaTP vars_torneo 1

title @a actionbar [{"text":"Combatientes al foso en: ","color":"yellow"},{"score":{"name":"#CuentaTP","objective":"vars_torneo"},"color":"red"},{"text":" segundos","color":"yellow"}]
playsound minecraft:ui.button.click master @a

execute as @a[tag=jugador1] run title @s subtitle [{"text":"Eres el ","color":"gray"},{"text":"JUGADOR 1","color":"red","bold":true}]
execute as @a[tag=jugador2] run title @s subtitle [{"text":"Eres el ","color":"gray"},{"text":"JUGADOR 2","color":"blue","bold":true}]

execute if score #CuentaTP vars_torneo matches 1.. run schedule function torneo:setup/countdown_tick 1s
execute if score #CuentaTP vars_torneo matches 0 run function torneo:setup/ejecutar_tp
