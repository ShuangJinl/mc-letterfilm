gamemode spectator @a
letterfilm @a true
tp @a[tag=letterfilm_viewer] 14.4546077 -2.0000000 -37.4512118 3.7194214 -0.4517013
tellraw @a {"text": "你好，星星。", "color": "dark_purple", "bold": true}
execute as @a at @s run playsound letterfilm:letter_1 voice @s ~ ~ ~ 1000 1 1
