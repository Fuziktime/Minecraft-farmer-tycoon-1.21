# Если над farmland воздух — ставим росток
execute as @a at @s positioned ~-1 ~1 ~3 if block ~ ~-1 ~ minecraft:farmland if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:wheat[age=0]
execute as @a at @s positioned ~ ~1 ~3 if block ~ ~-1 ~ minecraft:farmland if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:wheat[age=0]
execute as @a at @s positioned ~1 ~1 ~3 if block ~ ~-1 ~ minecraft:farmland if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:wheat[age=0]
execute as @a at @s positioned ~-1 ~1 ~4 if block ~ ~-1 ~ minecraft:farmland if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:wheat[age=0]
execute as @a at @s positioned ~1 ~1 ~4 if block ~ ~-1 ~ minecraft:farmland if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:wheat[age=0]
execute as @a at @s positioned ~-1 ~1 ~5 if block ~ ~-1 ~ minecraft:farmland if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:wheat[age=0]
execute as @a at @s positioned ~ ~1 ~5 if block ~ ~-1 ~ minecraft:farmland if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:wheat[age=0]
execute as @a at @s positioned ~1 ~1 ~5 if block ~ ~-1 ~ minecraft:farmland if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:wheat[age=0]
execute at @e[tag=ft_field_center] run function farmer_tycoon:field_check