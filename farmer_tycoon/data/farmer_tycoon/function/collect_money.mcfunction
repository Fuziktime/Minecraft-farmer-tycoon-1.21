execute unless score @s ft_money matches 0.. run scoreboard players set @s ft_money 0
execute unless score @s ft_coal matches 0.. run scoreboard players set @s ft_coal 0
execute unless score @s ft_iron matches 0.. run scoreboard players set @s ft_iron 0
execute unless score @s ft_diamond matches 0.. run scoreboard players set @s ft_diamond 0

title @s actionbar [{"text":"Money: ","color":"gold"},{"text":"$","color":"yellow"},{"score":{"name":"@s","objective":"ft_money"},"color":"yellow"},{"text":"  Coal: ","color":"dark_gray"},{"score":{"name":"@s","objective":"ft_coal"},"color":"gray"},{"text":"  Iron: ","color":"white"},{"score":{"name":"@s","objective":"ft_iron"},"color":"white"},{"text":"  Diamond: ","color":"aqua"},{"score":{"name":"@s","objective":"ft_diamond"},"color":"aqua"}]
