# Se ejecuta 60 ticks despues del teletransporte,
# cuando el Nether ya cargo para todos los jugadores.
execute in minecraft:the_nether as @a at @s run playsound minecraft:entity.wither.spawn master @s
execute in minecraft:the_nether as @a at @s run playsound minecraft:music.nether.soul_sand_valley master @s

function torneo:intermision/inicio_fase2