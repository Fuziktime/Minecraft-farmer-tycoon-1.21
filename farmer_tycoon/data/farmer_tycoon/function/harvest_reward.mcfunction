scoreboard players add @s ft_money 1
execute if score @s ft_fortune matches 1 run scoreboard players add @s ft_money 1
execute if score @s ft_fortune matches 2 run scoreboard players add @s ft_money 2
execute if score @s ft_fortune matches 3 run scoreboard players add @s ft_money 3
execute if score @s ft_fortune matches 4 run scoreboard players add @s ft_money 4
execute if score @s ft_fortune matches 5.. run scoreboard players add @s ft_money 5

execute if score @s ft_crop_level matches 1.. if predicate farmer_tycoon:chance_crop_currency run scoreboard players add @s ft_coal 1
execute if score @s ft_crop_level matches 2.. if predicate farmer_tycoon:chance_crop_currency run scoreboard players add @s ft_iron 1
execute if score @s ft_crop_level matches 3.. if predicate farmer_tycoon:chance_crop_currency run scoreboard players add @s ft_diamond 1
