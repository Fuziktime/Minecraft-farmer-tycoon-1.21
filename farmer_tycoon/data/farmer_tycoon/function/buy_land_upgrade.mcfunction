execute unless score @s ft_field_level matches 0.. run scoreboard players set @s ft_field_level 0
scoreboard players set @s ft_buy 0

execute if score @s ft_field_level matches 0 if score @s ft_money matches 1000.. run scoreboard players set @s ft_buy 1
execute if score @s ft_field_level matches 1 if score @s ft_money matches 5000.. run scoreboard players set @s ft_buy 1
execute if score @s ft_field_level matches 2 if score @s ft_money matches 25000.. run scoreboard players set @s ft_buy 1
execute if score @s ft_field_level matches 3 if score @s ft_money matches 125000.. run scoreboard players set @s ft_buy 1
execute if score @s ft_field_level matches 4 if score @s ft_money matches 625000.. run scoreboard players set @s ft_buy 1
execute if score @s ft_field_level matches 5 if score @s ft_money matches 3125000.. run scoreboard players set @s ft_buy 1

execute if score @s ft_buy matches 1 if score @s ft_field_level matches 0 run scoreboard players remove @s ft_money 1000
execute if score @s ft_buy matches 1 if score @s ft_field_level matches 1 run scoreboard players remove @s ft_money 5000
execute if score @s ft_buy matches 1 if score @s ft_field_level matches 2 run scoreboard players remove @s ft_money 25000
execute if score @s ft_buy matches 1 if score @s ft_field_level matches 3 run scoreboard players remove @s ft_money 125000
execute if score @s ft_buy matches 1 if score @s ft_field_level matches 4 run scoreboard players remove @s ft_money 625000
execute if score @s ft_buy matches 1 if score @s ft_field_level matches 5 run scoreboard players remove @s ft_money 3125000

execute if score @s ft_buy matches 1 run scoreboard players add @s ft_field_level 1
execute if score @s ft_buy matches 1 run tellraw @s [{"text":"[Улучшение территории] ","color":"green"},{"text":"Улучшение куплено. Встань на плиту повторно, чтобы пересоздать поле.","color":"yellow"}]
execute if score @s ft_field_level matches 6.. unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Улучшение территории] ","color":"green"},{"text":"Максимальный уровень уже куплен.","color":"red"}]
execute unless score @s ft_field_level matches 6.. unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Улучшение территории] ","color":"green"},{"text":"Недостаточно денег для следующего улучшения.","color":"red"}]
