execute unless entity @s[tag=apuestas_abiertas] run return 0
execute if score @s puntos matches ..49 run tellraw @s {"text":"No tienes suficientes puntos!","color":"red"}
execute if score @s puntos matches ..49 run return 0
execute if score @s apuesta_j2 matches 1.. run tellraw @s {"text":"Ya apostaste a Jugador 2!","color":"red"}
execute if score @s apuesta_j2 matches 1.. run return 0
execute if score @s apuesta_j1 matches 1.. run tellraw @s {"text":"Ya apostaste a Jugador 1!","color":"red"}
execute if score @s apuesta_j1 matches 1.. run return 0
scoreboard players remove @s puntos 50
scoreboard players set @s apuesta_j2 50
tellraw @s {"text":"Apostaste 50 puntos a Jugador 2!","color":"green"}