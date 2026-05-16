# Runs at an ft_plate_marker.
execute as @a[distance=..2.5] unless score @s ft_plate matches 1 run function farmer_tycoon:spawn_field_for_player
scoreboard players set @a[distance=..2.5] ft_plate 1
