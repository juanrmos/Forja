tag @a remove combate_activo


# Cancelar loop de deteccion
schedule clear torneo:fase2/combate/detectar

# Sumar jefe derrotado
scoreboard players add @a[tag=jugador1] jefes_derrotados 1


# Dar logro segun el jefe derrotado
execute if score #JefeActual vars_torneo matches 0 as @a[tag=jugador1] run function torneo:achievement/dar_kobolediator
execute if score #JefeActual vars_torneo matches 1 as @a[tag=jugador1] run function torneo:achievement/dar_ender_golem
execute if score #JefeActual vars_torneo matches 2 as @a[tag=jugador1] run function torneo:achievement/dar_wadjet
execute if score #JefeActual vars_torneo matches 3 as @a[tag=jugador1] run function torneo:achievement/dar_aptrgangr
execute if score #JefeActual vars_torneo matches 4 as @a[tag=jugador1] run function torneo:achievement/dar_prowler_watcher

# Logro cazador de campeones - si tiene los 5 logros de jefes
execute as @a[tag=jugador1,advancements={torneo:jefe_aptrgangr=true,torneo:jefe_ender_golem=true,torneo:jefe_kobolediator=true,torneo:jefe_wadjet=true,torneo:jefe_prowler_and_watcher=true}] run function torneo:achievement/dar_cazador



# Delegar a funcion especifica segun cuantos jefes derroto
execute if entity @a[tag=jugador1,scores={jefes_derrotados=1..1}] run function torneo:fase2/combate/primer_jefe_derrotado
execute if entity @a[tag=jugador1,scores={jefes_derrotados=2}] run function torneo:fase2/combate/segundo_jefe_derrotado
