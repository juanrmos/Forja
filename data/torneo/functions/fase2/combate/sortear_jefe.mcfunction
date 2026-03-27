# Limpiar jefe anterior si existe
execute in minecraft:the_nether run kill @e[tag=jefe]

# Sorteo mejorado
execute store result score #SorteoJefe vars_torneo run time query gametime
scoreboard players operation #SorteoJefe vars_torneo *= #SorteoJefe vars_torneo
execute as @a[tag=jugador1] store result score #PosX vars_torneo run data get entity @s Pos[0] 100
scoreboard players operation #SorteoJefe vars_torneo += #PosX vars_torneo
scoreboard players set #Primo vars_torneo 7919
scoreboard players operation #SorteoJefe vars_torneo %= #Primo vars_torneo
scoreboard players operation #SorteoJefe vars_torneo %= #CincoJefes vars_torneo
scoreboard players operation #JefeActual vars_torneo = #SorteoJefe vars_torneo

execute if score #SorteoJefe vars_torneo matches 0 run function torneo:fase2/combate/jefes/invocar_kobolediator
execute if score #SorteoJefe vars_torneo matches 1 run function torneo:fase2/combate/jefes/invocar_ender_golem
execute if score #SorteoJefe vars_torneo matches 2 run function torneo:fase2/combate/jefes/invocar_wadjet
execute if score #SorteoJefe vars_torneo matches 3 run function torneo:fase2/combate/jefes/invocar_aptrgangr
execute if score #SorteoJefe vars_torneo matches 4 run function torneo:fase2/combate/jefes/invocar_prowler_and_watcher

