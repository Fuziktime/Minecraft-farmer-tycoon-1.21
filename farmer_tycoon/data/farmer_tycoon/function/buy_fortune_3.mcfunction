scoreboard players set @s ft_buy 0
execute if score @s ft_money matches 1024.. run scoreboard players set @s ft_buy 1

execute if score @s ft_buy matches 1 run scoreboard players remove @s ft_money 1024
execute if score @s ft_buy matches 1 run give @s minecraft:wooden_hoe[minecraft:custom_name='{"text":"Деревянная мотыга: Удача III","italic":false,"color":"gold"}',minecraft:enchantments={levels:{"minecraft:fortune":3}}] 1
execute if score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Куплено: деревянная мотыга с Удачей III.","color":"green"}]
execute unless score @s ft_buy matches 1 run tellraw @s [{"text":"[Инструменты] ","color":"gold"},{"text":"Недостаточно денег. Нужно $1024.","color":"red"}]
