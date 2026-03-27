# Limpiar tag de ronda anterior
tag @a remove jugador1

# Sortear un jugador al azar con tag participante y sin fase1superado
execute as @a[tag=participante,tag=!fase2superado,limit=1,sort=random] run function torneo:fase2/sorteo/asignar
