# --- Fase1 ---

execute as @a[scores={ach_forja=1..}] run advancement grant @s only torneo:forja
execute as @a[scores={ach_forja=1..}] run scoreboard players set @s ach_forja 0

# --- Jefes ---
execute as @a[scores={ach_aptrgangr=1..}] run advancement grant @s only torneo:jefe_aptrgangr
execute as @a[scores={ach_ender_golem=1..}] run advancement grant @s only torneo:jefe_ender_golem
execute as @a[scores={ach_kobolediator=1..}] run advancement grant @s only torneo:jefe_kobolediator
execute as @a[scores={ach_wadjet=1..}] run advancement grant @s only torneo:jefe_wadjet
execute as @a[scores={ach_prowler_watcher=1..}] run advancement grant @s only torneo:jefe_prowler_and_watcher
execute as @a[scores={ach_cazador=1..}] run advancement grant @s only torneo:cazador_de_campeones

# --- Listas ---
execute as @a[scores={ach_lista0=1..}] run advancement grant @s only torneo:lista0
execute as @a[scores={ach_lista1=1..}] run advancement grant @s only torneo:lista1
execute as @a[scores={ach_lista2=1..}] run advancement grant @s only torneo:lista2
execute as @a[scores={ach_maestro=1..}] run advancement grant @s only torneo:maestro_fase2

# --- Fase 3 ---
execute as @a[scores={ach_campeon=1..}] run advancement grant @s only torneo:campeon

# --- Apuestas ---
execute as @a[scores={ach_buen_ojo=1..}] run advancement grant @s only torneo:buen_ojo
execute as @a[scores={ach_primero=1..}] run advancement grant @s only torneo:el_primero_de_muchos
execute as @a[scores={ach_en_cima=1..}] run advancement grant @s only torneo:en_la_cima
execute as @a[scores={ach_donante=1..}] run advancement grant @s only torneo:donante_creativo
execute as @a[scores={ach_forjado=1..}] run advancement grant @s only torneo:forjado

# --- Limpiar scores ---
execute as @a[scores={ach_aptrgangr=1..}] run scoreboard players set @s ach_aptrgangr 0
execute as @a[scores={ach_ender_golem=1..}] run scoreboard players set @s ach_ender_golem 0
execute as @a[scores={ach_kobolediator=1..}] run scoreboard players set @s ach_kobolediator 0
execute as @a[scores={ach_wadjet=1..}] run scoreboard players set @s ach_wadjet 0
execute as @a[scores={ach_prowler_watcher=1..}] run scoreboard players set @s ach_prowler_watcher 0
execute as @a[scores={ach_cazador=1..}] run scoreboard players set @s ach_cazador 0
execute as @a[scores={ach_lista0=1..}] run scoreboard players set @s ach_lista0 0
execute as @a[scores={ach_lista1=1..}] run scoreboard players set @s ach_lista1 0
execute as @a[scores={ach_lista2=1..}] run scoreboard players set @s ach_lista2 0
execute as @a[scores={ach_maestro=1..}] run scoreboard players set @s ach_maestro 0
execute as @a[scores={ach_campeon=1..}] run scoreboard players set @s ach_campeon 0
execute as @a[scores={ach_buen_ojo=1..}] run scoreboard players set @s ach_buen_ojo 0
execute as @a[scores={ach_primero=1..}] run scoreboard players set @s ach_primero 0
execute as @a[scores={ach_en_cima=1..}] run scoreboard players set @s ach_en_cima 0
execute as @a[scores={ach_donante=1..}] run scoreboard players set @s ach_donante 0
execute as @a[scores={ach_forjado=1..}] run scoreboard players set @s ach_forjado 0
