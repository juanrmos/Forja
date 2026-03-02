tag @s add jugador1
tag @s remove candidato

execute in minecraft:the_nether run tp @s 2152 128 -563

title @s title {"text":"JUGADOR 1","color":"red","bold":true}
title @s subtitle {"text":"Ve a tu vestidor!","color":"yellow"}
playsound minecraft:entity.player.levelup master @s

function torneo:setup/crear_maniqui_sala1