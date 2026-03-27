# ============================================================
# INICIO MANUAL: /function torneo:fase1/iniciar
# Este archivo arranca todo el evento de principio a fin.
# Ejecutar una sola vez cuando todos los jugadores esten conectados.
# ============================================================

# --- INICIALIZAR OBJETIVOS ---
function torneo:achievement/init_scoreboards
scoreboard objectives add vars_torneo dummy
scoreboard objectives add tiempo_cobarde dummy
scoreboard objectives add jefes_derrotados dummy
scoreboard objectives add anticamp dummy
scoreboard objectives add muertes_base dummy
scoreboard objectives add muertes minecraft.custom:minecraft.deaths
scoreboard objectives add puntos dummy
scoreboard objectives add apuesta_j1 dummy
scoreboard objectives add apuesta_j2 dummy
scoreboard players set @a puntos 200
scoreboard players set @a apuesta_j1 0
scoreboard players set @a apuesta_j2 0

# --- INICIALIZAR SCORES ---
scoreboard players set #Countdown vars_torneo 0
scoreboard players set #Intermision vars_torneo 0
scoreboard players set #Preparacion vars_torneo 0
scoreboard players set #FightTimer vars_torneo 0
scoreboard players set #Lista0 vars_torneo 0
scoreboard players set #Lista1 vars_torneo 0
scoreboard players set #Lista2 vars_torneo 0
scoreboard players set #CincoJefes vars_torneo 5
scoreboard players set @a tiempo_cobarde 0
scoreboard players set @a jefes_derrotados 0
scoreboard players set @a anticamp 3
scoreboard players set @a muertes_base 0

# --- INICIALIZAR TAGS ---
tag @a remove participante
tag @a remove jugador1
tag @a remove jugador2
tag @a remove lista0
tag @a remove lista1
tag @a remove lista2
tag @a remove fase1superado
tag @a remove descalificado
tag @a remove en_arena

# --- TAGEAR PARTICIPANTES ---
tag @a add participante

# --- INICIAR PLAYLIST ----
function torneo:musica/cargar_queue

# --- INICIAR COUNTDOWN ---
# MODIFICAR este valor para el evento real (ej: 6000 ticks = 5 minutos)
scoreboard players set #Countdown vars_torneo 180

bossbar add torneo:fase1 {"text":"La Forja se abre en...","color":"dark_red","bold":true}
# MODIFICAR el max para que coincida con el valor de arriba
bossbar set torneo:fase1 max 180
bossbar set torneo:fase1 value 180
bossbar set torneo:fase1 color red
bossbar set torneo:fase1 style notched_10
bossbar set torneo:fase1 players @a

title @a title {"text":"La Forja del Tartaro","color":"dark_red","bold":true}
title @a subtitle {"text":"Preparense, la muerte esta a punto de llegar...","color":"yellow"}

schedule function torneo:fase1/countdown 1s
schedule function torneo:musica/fase1_contador 5t

# Mostrar scoreboard de puntos en pantalla
scoreboard objectives setdisplay sidebar puntos
