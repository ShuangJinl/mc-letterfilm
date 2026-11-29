gamemode spectator @a
letterfilm @a true
tp @a[tag=letterfilm_viewer] 2014.8065018 0.1192380 1823.6757355 12.2967220 0.2680423
tellraw @a {"text": "那就请你带着我的那一份，永远幸福的生活下去吧～", "color": "dark_purple", "bold": true}
tellraw @a {"text": "再见，星星。", "color": "dark_purple", "bold": true}
execute as @a at @s run playsound letterfilm:letter_8 voice @s ~ ~ ~ 1000 1 1
