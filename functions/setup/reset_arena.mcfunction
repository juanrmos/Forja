execute in minecraft:the_nether run fill 2158 128 -566 2158 130 -562 minecraft:nether_brick_fence
execute in minecraft:the_nether run fill 2250 128 -562 2250 130 -566 minecraft:nether_brick_fence
execute in minecraft:the_nether run kill @e[type=armor_stand,tag=maniqui_sala1]
execute in minecraft:the_nether run kill @e[type=armor_stand,tag=maniqui_sala2]
scoreboard players set Timer vars_torneo 30
scoreboard players set FightTimer vars_torneo 0
scoreboard players set @a tiempo_cobarde 0
scoreboard players set @a apuesta_value 0
tag @a remove jugador1
tag @a remove jugador2
tag @a remove candidato
tag @a remove apuesta_vestidor1
tag @a remove apuesta_vestidor2
bossbar remove torneo:pelea
tellraw @a {"text":"Arena reseteada. Lista para el siguiente round.","color":"green"}
