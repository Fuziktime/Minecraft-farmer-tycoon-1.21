# Runs at the command block position, as the nearest player.
# Field center is at Z +8 so max radius 7 never overlaps the plate at Z 0.

execute unless score @s ft_field_level matches 0.. run scoreboard players set @s ft_field_level 0

execute positioned ~ ~1 ~8 run kill @e[type=minecraft:armor_stand,tag=ft_seed,distance=..9]

# Always build the base field first. Higher levels expand it afterward.
function farmer_tycoon:build_field_0
execute if score @s ft_field_level matches 1 run function farmer_tycoon:build_field_1
execute if score @s ft_field_level matches 2 run function farmer_tycoon:build_field_2
execute if score @s ft_field_level matches 3 run function farmer_tycoon:build_field_3
execute if score @s ft_field_level matches 4 run function farmer_tycoon:build_field_4
execute if score @s ft_field_level matches 5 run function farmer_tycoon:build_field_5
execute if score @s ft_field_level matches 6.. run function farmer_tycoon:build_field_6

# Keep one field marker per field center so tick work stays bounded.
execute positioned ~ ~1 ~8 unless entity @e[type=minecraft:armor_stand,tag=ft_field_center,distance=..0.5] run summon minecraft:armor_stand ~ ~ ~ {Tags:["ft_field_center"],Invisible:1b,Marker:1b,NoGravity:1b}

# Shop villagers beside the field.
execute positioned ~ ~1 ~8 run kill @e[type=minecraft:villager,tag=ft_tool_shop,distance=..16]
execute positioned ~ ~1 ~8 run kill @e[type=minecraft:villager,tag=ft_land_shop,distance=..16]
execute positioned ~ ~1 ~8 run kill @e[type=minecraft:villager,tag=ft_catch_shop,distance=..18]

setblock ~9 ~ ~8 minecraft:grass_block replace
execute positioned ~9 ~1 ~8 run summon minecraft:villager ~ ~ ~ {Tags:["ft_tool_shop"],CustomName:'{"text":"Инструменты","color":"gold","bold":true}',CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,VillagerData:{type:"minecraft:plains",profession:"minecraft:toolsmith",level:2}}

setblock ~12 ~ ~8 minecraft:grass_block replace
execute positioned ~12 ~1 ~8 run summon minecraft:villager ~ ~ ~ {Tags:["ft_land_shop"],CustomName:'{"text":"Улучшение территории","color":"green","bold":true}',CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,VillagerData:{type:"minecraft:plains",profession:"minecraft:mason",level:2}}

setblock ~15 ~ ~8 minecraft:grass_block replace
execute positioned ~15 ~1 ~8 run summon minecraft:villager ~ ~ ~ {Tags:["ft_catch_shop"],CustomName:'{"text":"Хороший улов","color":"aqua","bold":true}',CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,VillagerData:{type:"minecraft:plains",profession:"minecraft:fisherman",level:2}}

particle minecraft:happy_villager ~ ~2 ~8 1 1 1 0.1 30 force @s
tellraw @s [{"text":"[Farmer Tycoon] ","color":"gold"},{"text":"Поле создано в 8 блоках от плиты. Уровень поля: ","color":"green"},{"score":{"name":"@s","objective":"ft_field_level"},"color":"yellow"}]
