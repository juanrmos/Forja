# Le ponemos una etiqueta temporal al jugador que acaba de entrar
tag @s add esperando_anuncio

# Arrancamos el temporizador de 4 segundos (80 ticks)
schedule function torneo:lobby/entregar_logro 80t