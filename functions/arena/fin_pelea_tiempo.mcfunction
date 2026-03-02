schedule clear torneo:arena/fight_timer
schedule clear torneo:arena/bucle_pelea
title @a title {"text":"TIEMPO AGOTADO","color":"dark_red","bold":true}
title @a subtitle {"text":"Ambos pierden por cobardía","color":"red"}
kill @a[tag=jugador1]
kill @a[tag=jugador2]
playsound minecraft:entity.lightning_bolt.thunder master @a
bossbar remove torneo:pelea
function torneo:setup/reset_arena
