execute in minecraft:the_nether run data modify storage torneo:apuestas bet1 set from block 2208 138 -633 Items
execute if data storage torneo:apuestas bet1[] run tag @a[tag=jugador1] add apuesta_vestidor1
execute if data storage torneo:apuestas bet1[] run give @a[tag=jugador1] minecraft:leather_helmet{display:{color:11546150},Unbreakable:1b,Enchantments:[{id:"minecraft:binding_curse",lvl:1s}]} 1
tellraw @a {"text":"Apuesta registrada en Vestidor 1","color":"red"}