
clear @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6]

item replace entity @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] armor.head with iceandfire:armor_red_helmet 1
item replace entity @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] armor.chest with iceandfire:armor_red_chestplate 1
item replace entity @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] armor.legs with iceandfire:armor_red_leggings 1
item replace entity @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] armor.feet with iceandfire:armor_red_boots 1

give @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] iceandfire:dragonbone_sword_fire
give @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] iceandfire:dragonbone_bow 1
give @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] minecraft:spectral_arrow 6
give @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] minecraft:fishing_rod 1
give @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] minecraft:golden_apple 5
give @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] minecraft:ender_pearl 4
give @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] minecraft:water_bucket 1
give @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] minecraft:lava_bucket 1


playsound minecraft:entity.ender_dragon.growl master @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6]
title @p[x=2251,y=127,z=-567,dx=10,dy=4,dz=6] actionbar {"text":"Todo lo que toco se convierte en ceniza y memoria.","color":"red","bold":true}