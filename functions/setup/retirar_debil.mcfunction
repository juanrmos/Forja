tag @p[distance=..3] remove debil
give @p[distance=..3] minecraft:paper{display:{Name:"{\"text\":\"Lista 0\",\"color\":\"green\",\"italic\":false}",Lore:["{\"text\":\"Categoria normal\",\"color\":\"gray\",\"italic\":false}"]}} 1
tellraw @a [{"selector":"@p[distance=..3}","color":"green"},{"text":" retirado a Lista 0","color":"gray"}]
playsound minecraft:entity.experience_orb.pickup master @p[distance=..3]