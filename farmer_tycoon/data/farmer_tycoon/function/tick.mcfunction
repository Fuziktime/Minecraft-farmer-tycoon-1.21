# Registered plate markers handle field spawning.
execute at @e[type=minecraft:armor_stand,tag=ft_plate_marker] run function farmer_tycoon:plate_marker_tick

# Fallback for old plates without a marker.
execute as @a at @s if block ~ ~ ~ minecraft:oak_pressure_plate if block ~ ~-1 ~ minecraft:command_block unless score @s ft_plate matches 1 positioned ~ ~-1 ~ run function farmer_tycoon:spawn_field_for_player
execute as @a at @s if block ~ ~-1 ~ minecraft:oak_pressure_plate if block ~ ~-2 ~ minecraft:command_block unless score @s ft_plate matches 1 positioned ~ ~-2 ~ run function farmer_tycoon:spawn_field_for_player
execute as @a at @s if block ~ ~ ~ minecraft:oak_pressure_plate if block ~ ~-1 ~ minecraft:command_block run scoreboard players set @s ft_plate 1
execute as @a at @s if block ~ ~-1 ~ minecraft:oak_pressure_plate if block ~ ~-2 ~ minecraft:command_block run scoreboard players set @s ft_plate 1

execute as @a at @s unless entity @e[type=minecraft:armor_stand,tag=ft_plate_marker,distance=..2.5] unless block ~ ~ ~ minecraft:oak_pressure_plate unless block ~ ~-1 ~ minecraft:oak_pressure_plate run scoreboard players set @s ft_plate 0

# Only existing field markers run crop maintenance.
execute at @e[type=minecraft:armor_stand,tag=ft_field_center] unless block ~ ~-1 ~ minecraft:water run kill @e[type=minecraft:armor_stand,tag=ft_field_center,distance=..0.1,limit=1]
execute at @e[type=minecraft:armor_stand,tag=ft_field_center] if block ~ ~-1 ~ minecraft:water run function farmer_tycoon:field_check

# Grow replanted wheat from age 0 to age 7 in 5 seconds.
execute as @e[type=minecraft:armor_stand,tag=ft_seed] at @s run function farmer_tycoon:grow_seed

# Add Fortune bonuses when wheat is broken.
execute as @a[scores={ft_mined=1..}] run function farmer_tycoon:harvest_bonus

# Open shop menus when a player talks to shop villagers.
execute as @a[scores={ft_shop_click=1..}] at @s if entity @e[type=minecraft:villager,tag=ft_tool_shop,distance=..2.5] run function farmer_tycoon:shop_menu
execute as @a[scores={ft_shop_click=1..}] at @s if entity @e[type=minecraft:villager,tag=ft_land_shop,distance=..2.5] run function farmer_tycoon:land_shop_menu
execute as @a[scores={ft_shop_click=1..}] at @s if entity @e[type=minecraft:villager,tag=ft_catch_shop,distance=..2.5] run function farmer_tycoon:catch_shop_menu
scoreboard players set @a[scores={ft_shop_click=1..}] ft_shop_click 0

# Convert collected gold nuggets into money and show the balance.
execute as @a run function farmer_tycoon:collect_money
