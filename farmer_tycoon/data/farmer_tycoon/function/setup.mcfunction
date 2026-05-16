scoreboard objectives add ft_grow_timer dummy
scoreboard objectives add ft_money dummy
scoreboard objectives add ft_nuggets dummy
scoreboard objectives add ft_mined minecraft.mined:minecraft.wheat
scoreboard objectives add ft_fortune dummy
scoreboard objectives add ft_shop_click minecraft.custom:minecraft.talked_to_villager
scoreboard objectives add ft_buy dummy
scoreboard objectives add ft_field_level dummy
scoreboard objectives add ft_plate dummy
scoreboard objectives add ft_coal dummy
scoreboard objectives add ft_iron dummy
scoreboard objectives add ft_diamond dummy
scoreboard objectives add ft_crop_level dummy
scoreboard objectives add ft_area dummy

tellraw @a [{"text":"[Farmer Tycoon] ","color":"gold"},{"text":"Datapack loaded. Use ","color":"green"},{"text":"/function farmer_tycoon:place_plate","color":"yellow"},{"text":" to place the pressure plate.","color":"green"}]
