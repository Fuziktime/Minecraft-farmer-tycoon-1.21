# Если воздух над farmland — сажаем росток
execute if block ~-1 ~-1 ~-1 minecraft:farmland if block ~-1 ~ ~-1 minecraft:air run setblock ~-1 ~ ~-1 minecraft:wheat[age=0]
execute if block ~ ~-1 ~-1 minecraft:farmland if block ~ ~ ~-1 minecraft:air run setblock ~ ~ ~-1 minecraft:wheat[age=0]
execute if block ~1 ~-1 ~-1 minecraft:farmland if block ~1 ~ ~-1 minecraft:air run setblock ~1 ~ ~-1 minecraft:wheat[age=0]
execute if block ~-1 ~-1 ~ minecraft:farmland if block ~-1 ~ ~ minecraft:air run setblock ~-1 ~ ~ minecraft:wheat[age=0]
execute if block ~1 ~-1 ~ minecraft:farmland if block ~1 ~ ~ minecraft:air run setblock ~1 ~ ~ minecraft:wheat[age=0]
execute if block ~-1 ~-1 ~1 minecraft:farmland if block ~-1 ~ ~1 minecraft:air run setblock ~-1 ~ ~1 minecraft:wheat[age=0]
execute if block ~ ~-1 ~1 minecraft:farmland if block ~ ~ ~1 minecraft:air run setblock ~ ~ ~1 minecraft:wheat[age=0]
execute if block ~1 ~-1 ~1 minecraft:farmland if block ~1 ~ ~1 minecraft:air run setblock ~1 ~ ~1 minecraft:wheat[age=0]