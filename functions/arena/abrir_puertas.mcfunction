schedule clear torneo:arena/esperar_jugadores
execute in minecraft:the_nether run fill 2158 128 -566 2158 130 -562 minecraft:air
execute in minecraft:the_nether run fill 2250 128 -562 2250 130 -566 minecraft:air
playsound minecraft:event.raid.horn master @a
title @a title {"text":"QUE COMIENCE LA MASACRE!","color":"dark_red","bold":true}
scoreboard players set FightTimer vars_torneo 300
bossbar add torneo:pelea {"text":"Tiempo de pelea","color":"red"}
bossbar set torneo:pelea max 300
bossbar set torneo:pelea value 300
bossbar set torneo:pelea color red
bossbar set torneo:pelea style notched_10
bossbar set torneo:pelea players @a
function torneo:arena/bucle_pelea
function torneo:arena/fight_timer