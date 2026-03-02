tag @s add jugador2
tag @s remove candidato

execute in minecraft:the_nether run tp @s 2256 128 -563

title @s title {"text":"JUGADOR 2","color":"blue","bold":true}
title @s subtitle {"text":"Ve a tu vestidor!","color":"yellow"}
playsound minecraft:entity.player.levelup master @s

function torneo:setup/crear_maniqui_sala2