scoreboard players remove FightTimer vars_torneo 1
execute store result bossbar torneo:pelea value run scoreboard players get FightTimer vars_torneo

execute store result score #J1Vivo vars_torneo if entity @a[tag=jugador1,x=2159,y=125,z=-568,dx=90,dy=10,dz=10]
execute store result score #J2Vivo vars_torneo if entity @a[tag=jugador2,x=2159,y=125,z=-568,dx=90,dy=10,dz=10]

execute if score #J1Vivo vars_torneo matches 1 if score #J2Vivo vars_torneo matches 0 run function torneo:arena/fin_pelea
execute if score #J1Vivo vars_torneo matches 0 if score #J2Vivo vars_torneo matches 1 run function torneo:arena/fin_pelea
execute if score #J1Vivo vars_torneo matches 0 if score #J2Vivo vars_torneo matches 0 run function torneo:arena/fin_pelea_empate

execute if score FightTimer vars_torneo matches 0 run function torneo:arena/fin_pelea_tiempo

execute if score FightTimer vars_torneo matches 1.. run schedule function torneo:arena/fight_timer 1s