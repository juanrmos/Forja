#Fase2
#apostar_allin_j1
execute unless entity @s[tag=apuestas_abiertas] run return 0
execute if score @s puntos matches ..0 run tellraw @s {"text":"No tienes puntos para apostar!","color":"red"}
execute if score @s puntos matches ..0 run return 0
execute if score @s apuesta_j1 matches 1.. run tellraw @s {"text":"Ya apostaste a Jugador 1!","color":"red"}
execute if score @s apuesta_j1 matches 1.. run return 0
execute if score @s apuesta_j2 matches 1.. run tellraw @s {"text":"Ya apostaste al Jefe!","color":"red"}
execute if score @s apuesta_j2 matches 1.. run return 0

execute store result score @s apuesta_j1 run scoreboard players get @s puntos
scoreboard players set @s puntos 0
tellraw @s {"text":"Apostaste todos tus puntos a Jugador 1!","color":"green"}
