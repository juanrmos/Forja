#apostar_50_j1
# Verificar que las apuestas esten abiertas
execute unless entity @s[tag=apuestas_abiertas] run return 0

# Verificar que tenga suficientes puntos
execute if score @s puntos matches ..49 run tellraw @s {"text":"No tienes suficientes puntos!","color":"red"}
execute if score @s puntos matches ..49 run return 0

# Verificar que no haya apostado ya
execute if score @s apuesta_j1 matches 1.. run tellraw @s {"text":"Ya apostaste a Jugador 1!","color":"red"}
execute if score @s apuesta_j1 matches 1.. run return 0
execute if score @s apuesta_j2 matches 1.. run tellraw @s {"text":"Ya apostaste al Jefe!","color":"red"}
execute if score @s apuesta_j2 matches 1.. run return 0

scoreboard players remove @s puntos 50
scoreboard players set @s apuesta_j1 50
tellraw @s {"text":"Apostaste 50 puntos a Jugador 1!","color":"green"}
