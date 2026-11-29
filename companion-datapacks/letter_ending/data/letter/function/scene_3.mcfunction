gamemode spectator @a
letterfilm @a true
tp @a[tag=letterfilm_viewer] 14.4274427 -2.0000000 -19.6991695 -1.2156677 3.0438707
tellraw @a {"text": "在那里，我有爱我的爸爸妈妈。虽然你不在我身边了，但我也不会再哭了。", "color": "dark_purple", "bold": true}
tellraw @a {"text": "请相信，我现在很幸福。", "color": "dark_purple", "bold": true}
execute as @a at @s run playsound letterfilm:letter_3 voice @s ~ ~ ~ 1000 1 1
