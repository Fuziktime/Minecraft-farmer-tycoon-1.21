execute unless block ~ ~-1 ~ minecraft:farmland run kill @s
execute unless block ~ ~ ~ minecraft:wheat run kill @s

scoreboard players add @s ft_grow_timer 1

execute if score @s ft_grow_timer matches 1..25 run setblock ~ ~ ~ minecraft:wheat[age=1]
execute if score @s ft_grow_timer matches 26..50 run setblock ~ ~ ~ minecraft:wheat[age=3]
execute if score @s ft_grow_timer matches 51..75 run setblock ~ ~ ~ minecraft:wheat[age=5]
execute if score @s ft_grow_timer matches 76..99 run setblock ~ ~ ~ minecraft:wheat[age=6]
execute if score @s ft_grow_timer matches 100.. run setblock ~ ~ ~ minecraft:wheat[age=7]
execute if score @s ft_grow_timer matches 100.. run kill @s
