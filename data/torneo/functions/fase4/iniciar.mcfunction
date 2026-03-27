# ============================================================
# FASE 4: Tienda de premios
# Se llama desde: fase3/campeon
# ============================================================

title @a title {"text":"La tienda esta abierta!","color":"green","bold":true}
title @a subtitle {"text":"Canjea tus puntos por premios","color":"yellow"}

schedule function torneo:sonidos/tienda 10t

# Teletransportar a todos los jugadores a la tienda
execute in minecraft:the_nether run tp @a 2204 200 -564

# Colocar todos los carteles de la tienda
function torneo:tienda/carteles
function torneo:tienda/carteles_materiales
function torneo:tienda/carteles_armaduras
function torneo:tienda/herramientas/carteles