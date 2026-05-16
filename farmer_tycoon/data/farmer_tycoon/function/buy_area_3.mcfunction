scoreboard players set @s ft_buy 0
execute if score @s ft_money matches 1048576.. if score @s ft_coal matches 240.. run scoreboard players set @s ft_buy 1
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_money 1048576
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_coal 240
execute if score @s ft_buy matches 1 run give @s minecraft:stone_hoe[minecraft:custom_name='{"text":"Каменная мотыга III","italic":false,"color":"aqua"}',minecraft:enchantments={levels:{"minecraft:fortune":3}},minecraft:custom_data={ft_area:3}] 1
execute if score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Куплена каменная мотыга III.","color":"green"}]
execute unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Нужно $1048576 и 240 Coal.","color":"red"}]
