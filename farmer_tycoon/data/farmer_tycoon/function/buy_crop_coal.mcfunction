scoreboard players set @s ft_buy 0
execute if score @s ft_crop_level matches 0 if score @s ft_money matches 30000.. run scoreboard players set @s ft_buy 1
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_money 30000
execute if score @s ft_buy matches 1 run scoreboard players set @s ft_crop_level 1
execute if score @s ft_buy matches 1 run tellraw @s [{"text":"[Хороший улов] ","color":"aqua"},{"text":"Улучшение Coal куплено.","color":"green"}]
execute unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Хороший улов] ","color":"aqua"},{"text":"Нужно $30000 и уровень урожая 0.","color":"red"}]
