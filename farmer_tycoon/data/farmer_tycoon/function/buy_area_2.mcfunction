scoreboard players set @s ft_buy 0
execute if score @s ft_money matches 262144.. if score @s ft_coal matches 60.. run scoreboard players set @s ft_buy 1
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_money 262144
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_coal 60
execute if score @s ft_buy matches 1 run give @s minecraft:stone_hoe[minecraft:custom_name='{"text":"Каменная мотыга II","italic":false,"color":"aqua"}',minecraft:enchantments={levels:{"minecraft:fortune":2}},minecraft:custom_data={ft_area:2}] 1
execute if score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Куплена каменная мотыга II.","color":"green"}]
execute unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Нужно $262144 и 60 Coal.","color":"red"}]
