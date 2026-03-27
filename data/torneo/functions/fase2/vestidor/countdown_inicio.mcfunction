# Inicializar countdown de preparacion
# Evento real: 30 segundos
scoreboard players set #Preparacion vars_torneo 30

bossbar add torneo:vestidor {"text":"Preparate para el combate!","color":"yellow","bold":true}
bossbar set torneo:vestidor max 30
bossbar set torneo:vestidor value 30
bossbar set torneo:vestidor color yellow
bossbar set torneo:vestidor style notched_10
bossbar set torneo:vestidor players @a

schedule function torneo:musica/fase2_apuestas 5t
schedule function torneo:fase2/vestidor/countdown 1s
function torneo:apuestas/iniciar_fase2