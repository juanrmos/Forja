# Contar si el jugador correcto esta en su sala correcta
# Solo el jugador con tag=jugador1 activa Sala1, y tag=jugador2 activa Sala2
execute in minecraft:the_nether run execute store result score #Sala1 vars_torneo if entity @a[tag=jugador1,x=2147,y=127,z=-567,dx=11,dy=4,dz=6]
execute in minecraft:the_nether run execute store result score #Sala2 vars_torneo if entity @a[tag=jugador2,x=2251,y=127,z=-567,dx=10,dy=4,dz=6]

title @a actionbar ""

# Si ambos jugadores estan en sus salas: bajar timer
execute if score #Sala1 vars_torneo matches 1 if score #Sala2 vars_torneo matches 1 run scoreboard players remove Timer vars_torneo 1
execute if score #Sala1 vars_torneo matches 1 if score #Sala2 vars_torneo matches 1 run title @a actionbar [{"text":"Listos! Puertas en: ","color":"yellow"},{"score":{"name":"Timer","objective":"vars_torneo"},"color":"red"},{"text":" segundos","color":"yellow"}]

# Si falta alguno: resetear timer y avisar
execute if score #Sala1 vars_torneo matches 0 run title @a actionbar {"text":"Jugador 1 no esta en su vestidor!","color":"dark_red"}
execute if score #Sala2 vars_torneo matches 0 run title @a actionbar {"text":"Jugador 2 no esta en su vestidor!","color":"dark_red"}
execute if score #Sala1 vars_torneo matches 0 run scoreboard players set Timer vars_torneo 30
execute if score #Sala2 vars_torneo matches 0 run scoreboard players set Timer vars_torneo 30

# Timer llego a 0: abrir puertas
execute if score Timer vars_torneo matches ..0 run function torneo:arena/abrir_puertas

# Loop
execute if score Timer vars_torneo matches 1.. run schedule function torneo:arena/esperar_jugadores 1s
