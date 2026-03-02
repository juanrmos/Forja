tag @p[distance=..3] add debil

give @p[distance=..3] minecraft:paper{display:{Name:"{\"text\":\"Lista 1\",\"color\":\"red\",\"italic\":false}",Lore:["{\"text\":\"Categoria debil\",\"color\":\"gray\",\"italic\":false}"]}} 1

tellraw @a [{"selector":"@p[distance=..3]","color":"red"},{"text":" agregado a Lista 1","color":"gray"}]

playsound minecraft:entity.experience_orb.pickup master @p[distance=..3]