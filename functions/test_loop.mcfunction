tellraw @a {"text":"TEST LOOP CORRIENDO"}
execute store result score #Sala1 vars_torneo if entity @a[x=2147,y=127,z=-567,dx=11,dy=4,dz=6]
execute store result score #Sala2 vars_torneo if entity @a[x=2251,y=127,z=-567,dx=10,dy=4,dz=6]
tellraw @a [{"text":"Sala1: "},{"score":{"name":"#Sala1","objective":"vars_torneo"}},{"text":" | Sala2: "},{"score":{"name":"#Sala2","objective":"vars_torneo"}}]
schedule function torneo:test_loop 1s