#apostar_100_j1
execute unless entity @s[tag=apuestas_abiertas] run return 0
execute if score @s puntos matches ..99 run tellraw @s {"text":"No tienes suficientes puntos!","color":"red"}
execute if score @s puntos matches ..99 run return 0
execute if score @s apuesta_j1 matches 1.. run tellraw @s {"text":"Ya apostaste a Jugador 1!","color":"red"}
execute if score @s apuesta_j1 matches 1.. run return 0
execute if score @s apuesta_j2 matches 1.. run tellraw @s {"text":"Ya apostaste al Jefe!","color":"red"}
execute if score @s apuesta_j2 matches 1.. run return 0

scoreboard players remove @s puntos 100
scoreboard players set @s apuesta_j1 100
tellraw @s {"text":"Apostaste 100 puntos a Jugador 1!","color":"green"}
