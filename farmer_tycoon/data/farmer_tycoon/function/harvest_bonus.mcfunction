scoreboard players set @s ft_fortune 0
scoreboard players set @s ft_area 0
execute store result score @s ft_fortune run data get entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:fortune"
execute store result score @s ft_area run data get entity @s SelectedItem.components."minecraft:custom_data".ft_area

function farmer_tycoon:harvest_reward
execute if score @s ft_area matches 1 run function farmer_tycoon:harvest_area_1
execute if score @s ft_area matches 2 run function farmer_tycoon:harvest_area_2
execute if score @s ft_area matches 3 run function farmer_tycoon:harvest_area_3
execute if score @s ft_area matches 4 run function farmer_tycoon:harvest_area_4
execute if score @s ft_area matches 5.. run function farmer_tycoon:harvest_area_5

scoreboard players set @s ft_mined 0
