# === Поле ===
fill ~-1 ~1 ~3 ~1 ~1 ~5 minecraft:air replace
fill ~-1 ~ ~3 ~1 ~ ~5 minecraft:farmland replace
setblock ~ ~ ~4 minecraft:water replace
fill ~-1 ~1 ~3 ~1 ~1 ~5 minecraft:wheat[age=7] replace
setblock ~ ~1 ~4 minecraft:air replace

# === Спавним armor stand-маркер в центре поля ===
summon minecraft:armor_stand ~ ~1 ~4 {Tags:["ft_field_center"],Invisible:1b,Marker:1b,NoGravity:1b}