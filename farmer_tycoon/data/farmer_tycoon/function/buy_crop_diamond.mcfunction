scoreboard players set @s ft_buy 0
execute if score @s ft_crop_level matches 2 if score @s ft_money matches 150000.. if score @s ft_coal matches 70.. if score @s ft_iron matches 50.. run scoreboard players set @s ft_buy 1
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_money 150000
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_coal 70
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_iron 50
execute if score @s ft_buy matches 1 run scoreboard players set @s ft_crop_level 3
execute if score @s ft_buy matches 1 run tellraw @s [{"text":"[Хороший улов] ","color":"aqua"},{"text":"Улучшение Diamond куплено.","color":"green"}]
execute unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Хороший улов] ","color":"aqua"},{"text":"Нужно $150000, 70 Coal, 50 Iron и уровень урожая 2.","color":"red"}]
