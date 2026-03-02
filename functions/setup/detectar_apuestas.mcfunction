execute in minecraft:the_nether run execute as @a[tag=jugador1] at @s if block 2208 138 -633 chest run function torneo:setup/procesar_apuesta1
execute in minecraft:the_nether run execute as @a[tag=jugador2] at @s if block 2200 138 -633 chest run function torneo:setup/procesar_apuesta2
execute if score #ApuestasActivas vars_torneo matches 1.. run schedule function torneo:setup/detectar_apuestas 1s