schedule clear torneo:arena/fight_timer
schedule clear torneo:arena/bucle_pelea

# Determinar quien gano
execute if score #J1Vivo vars_torneo matches 1 run title @a title {"text":"JUGADOR 1 GANA!","color":"red","bold":true}
execute if score #J1Vivo vars_torneo matches 1 run title @a subtitle {"text":"Victoria por eliminacion","color":"yellow"}
execute if score #J1Vivo vars_torneo matches 1 as @a[tag=jugador1] run title @s title {"text":"GANASTE!","color":"gold","bold":true}
execute if score #J1Vivo vars_torneo matches 1 as @a[tag=jugador1] run playsound minecraft:ui.toast.challenge_complete master @s

execute if score #J2Vivo vars_torneo matches 1 run title @a title {"text":"JUGADOR 2 GANA!","color":"blue","bold":true}
execute if score #J2Vivo vars_torneo matches 1 run title @a subtitle {"text":"Victoria por eliminacion","color":"yellow"}
execute if score #J2Vivo vars_torneo matches 1 as @a[tag=jugador2] run title @s title {"text":"GANASTE!","color":"gold","bold":true}
execute if score #J2Vivo vars_torneo matches 1 as @a[tag=jugador2] run playsound minecraft:ui.toast.challenge_complete master @s

playsound minecraft:entity.ender_dragon.death master @a
function torneo:setup/calcular_premios
bossbar remove torneo:pelea
function torneo:setup/reset_arena

