# Командный блок под игроком (вызывает функцию поля)
execute at @s run setblock ~ ~-1 ~ minecraft:command_block{Command:"function farmer_tycoon:spawn_field",auto:0b} replace

# Деревянная нажимная плита сверху
execute at @s run setblock ~ ~ ~ minecraft:oak_pressure_plate replace