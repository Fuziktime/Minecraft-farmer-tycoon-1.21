scoreboard players set @s ft_buy 0
execute if score @s ft_money matches 16777216.. if score @s ft_coal matches 3840.. run scoreboard players set @s ft_buy 1
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_money 16777216
execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_coal 3840
execute if score @s ft_buy matches 1 run give @s minecraft:stone_hoe[minecraft:custom_name='{"text":"Каменная мотыга V","italic":false,"color":"aqua"}',minecraft:enchantments={levels:{"minecraft:fortune":5}},minecraft:custom_data={ft_area:5}] 1
execute if score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Куплена каменная мотыга V.","color":"green"}]
execute unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Нужно $16777216 и 3840 Coal.","color":"red"}]
