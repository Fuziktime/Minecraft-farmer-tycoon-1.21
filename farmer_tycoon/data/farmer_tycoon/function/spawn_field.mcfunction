# Runs from the command block under the pressure plate.
# Keep the command block position, but use the nearest player for upgrades.
execute as @p[distance=..4,limit=1,sort=nearest] run function farmer_tycoon:spawn_field_for_player
