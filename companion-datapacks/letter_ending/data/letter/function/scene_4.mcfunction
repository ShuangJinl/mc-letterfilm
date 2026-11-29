gamemode spectator @a
letterfilm @a true
tp @a[tag=letterfilm_viewer] 14.4187078 -2.0000000 -10.4832557 0.0180969 7.7731733
tellraw @a {"text": "不要来找我，星星，你要过好真正属于你自己的人生。", "color": "dark_purple", "bold": true}
tellraw @a {"text": "远离这个地方，去一个陌生的城市，开启新的生活。", "color": "dark_purple", "bold": true}
execute as @a at @s run playsound letterfilm:letter_4 voice @s ~ ~ ~ 1000 1 1
