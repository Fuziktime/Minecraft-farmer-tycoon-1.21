# Places a command block under the player and a pressure plate on top.
scoreboard objectives add ft_grow_timer dummy
scoreboard objectives add ft_money dummy
scoreboard objectives add ft_nuggets dummy
scoreboard objectives add ft_mined minecraft.mined:minecraft.wheat
scoreboard objectives add ft_fortune dummy
scoreboard objectives add ft_shop_click minecraft.custom:minecraft.talked_to_villager
scoreboard objectives add ft_buy dummy
scoreboard objectives add ft_field_level dummy
scoreboard objectives add ft_plate dummy
scoreboard objectives add ft_coal dummy
scoreboard objectives add ft_iron dummy
scoreboard objectives add ft_diamond dummy
scoreboard objectives add ft_crop_level dummy
scoreboard objectives add ft_area dummy

execute at @s run setblock ~ ~-1 ~ minecraft:command_block{Command:"function farmer_tycoon:spawn_field",TrackOutput:0b,auto:0b} replace
execute at @s run setblock ~ ~ ~ minecraft:oak_pressure_plate[powered=false] replace
execute at @s positioned ~ ~-1 ~ run kill @e[type=minecraft:armor_stand,tag=ft_plate_marker,distance=..0.5]
execute at @s positioned ~ ~-1 ~ run summon minecraft:armor_stand ~ ~ ~ {Tags:["ft_plate_marker"],Invisible:1b,Marker:1b,NoGravity:1b}

tellraw @s [{"text":"[Farmer Tycoon] ","color":"gold"},{"text":"Plate placed. Stand on it to spawn the field.","color":"green"}]
