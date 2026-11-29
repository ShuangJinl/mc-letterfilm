gamemode spectator @a
letterfilm @a true
tp @a[tag=letterfilm_viewer] 1019.7089044 37.8389416 1046.8374030 140.9714800 -1.0685599
tellraw @a {"text": "当你感到难过、感到伤心的时候，记得抬头看看天空。", "color": "dark_purple", "bold": true}
tellraw @a {"text": "你看到闪烁的星星，那就是我在向你眨眼睛呀～", "color": "dark_purple", "bold": true}
tellraw @a {"text": "小蝴蝶停在你的肩头，那就是我在拥抱你呀～", "color": "dark_purple", "bold": true}
execute as @a at @s run playsound letterfilm:letter_6 voice @s ~ ~ ~ 1000 1 1
