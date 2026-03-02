schedule clear torneo:arena/fight_timer
schedule clear torneo:arena/bucle_pelea
title @a title {"text":"EMPATE","color":"yellow","bold":true}
title @a subtitle {"text":"Ambos cayeron al mismo tiempo","color":"white"}
playsound minecraft:entity.lightning_bolt.thunder master @a
bossbar remove torneo:pelea
function torneo:setup/reset_arena
