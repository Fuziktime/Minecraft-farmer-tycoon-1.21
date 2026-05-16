scoreboard players set @s ft_buy 0
execute if score @s ft_crop_level matches 1 if score @s ft_money matches 60000.. if score @s ft_coal matches 35.. run scoreboard players set @s ft_buy 1
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_money 60000
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_coal 35
execute if score @s ft_buy matches 1 run scoreboard players set @s ft_crop_level 2
execute if score @s ft_buy matches 1 run tellraw @s [{"text":"[Хороший улов] ","color":"aqua"},{"text":"Улучшение Iron куплено.","color":"green"}]
execute unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Хороший улов] ","color":"aqua"},{"text":"Нужно $60000, 35 Coal и уровень урожая 1.","color":"red"}]
