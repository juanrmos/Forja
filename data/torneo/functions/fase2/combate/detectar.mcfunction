

# Solo ejecutar si el combate sigue activo
execute if entity @a[tag=jugador1,tag=!combate_activo] run return 0

# Verificar si el jefe sigue vivo
execute store result score #JefeVivo vars_torneo if entity @e[tag=jefe]

# Detectar muerte del jugador comparando muertes actuales vs base
execute as @a[tag=jugador1] store result score #MuertesActuales vars_torneo run scoreboard players get @s muertes
execute as @a[tag=jugador1] store result score #MuertesBase vars_torneo run scoreboard players get @s muertes_base
scoreboard players operation #DiferenciaMuertes vars_torneo = #MuertesActuales vars_torneo
scoreboard players operation #DiferenciaMuertes vars_torneo -= #MuertesBase vars_torneo

# Jefe muerto y jugador vivo: victoria
execute if score #JefeVivo vars_torneo matches 0 if score #DiferenciaMuertes vars_torneo matches ..0 run function torneo:fase2/combate/jefe_derrotado

# Jugador murio: derrota
execute if score #DiferenciaMuertes vars_torneo matches 1.. run function torneo:fase2/combate/jugador_derrotado

# Loop mientras jefe vivo y jugador no haya muerto
execute if score #JefeVivo vars_torneo matches 1.. if score #DiferenciaMuertes vars_torneo matches ..0 run schedule function torneo:fase2/combate/detectar 1s
