scoreboard players set @s ft_buy 0
execute if score @s ft_money matches 4194304.. if score @s ft_coal matches 960.. run scoreboard players set @s ft_buy 1
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_money 4194304
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_coal 960
execute if score @s ft_buy matches 1 run give @s minecraft:stone_hoe[minecraft:custom_name='{"text":"Каменная мотыга IV","italic":false,"color":"aqua"}',minecraft:enchantments={levels:{"minecraft:fortune":4}},minecraft:custom_data={ft_area:4}] 1
execute if score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Куплена каменная мотыга IV.","color":"green"}]
execute unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Нужно $4194304 и 960 Coal.","color":"red"}]
