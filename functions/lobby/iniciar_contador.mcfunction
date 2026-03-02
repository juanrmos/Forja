scoreboard objectives add tiempo_evento dummy
scoreboard players set Global tiempo_evento 10
bossbar add torneo:contador {"text":"El Foso se abre en breve...","color":"dark_red","bold":true}
bossbar set torneo:contador max 300
bossbar set torneo:contador style notched_10
bossbar set torneo:contador color red
function torneo:lobby/reloj
