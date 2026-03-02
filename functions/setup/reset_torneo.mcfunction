schedule clear torneo:arena/esperar_jugadores
schedule clear torneo:arena/bucle_pelea
schedule clear torneo:arena/fight_timer
scoreboard objectives remove vars_torneo
scoreboard objectives remove tiempo_cobarde
scoreboard objectives remove FightTimer
scoreboard objectives add vars_torneo dummy
scoreboard objectives add tiempo_cobarde dummy
scoreboard objectives add FightTimer dummy
scoreboard players set Timer vars_torneo 30
scoreboard players set FightTimer vars_torneo 0
scoreboard players set #Sala1 vars_torneo 0
scoreboard players set #Sala2 vars_torneo 0
scoreboard players set @a tiempo_cobarde 0
tag @a remove jugador1
tag @a remove jugador2
tag @a remove candidato
bossbar remove torneo:pelea
bossbar remove torneo:contador
tellraw @a {"text":"TORNEO RESET COMPLETO","color":"green","bold":true}
