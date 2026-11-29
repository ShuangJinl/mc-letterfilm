gamemode spectator @a
letterfilm @a true
tp @a[tag=letterfilm_viewer] 1546.7631822 -26.2789686 1423.4507806 -25.4355160 -15.8732770
tellraw @a {"text": "我会一直陪着你的，就像我们小时候那样，就像你一直陪着我一样～", "color": "dark_purple", "bold": true}
tellraw @a {"text": "我们始终相信，这个世界一定可以是灿烂而美好的。", "color": "dark_purple", "bold": true}
execute as @a at @s run playsound letterfilm:letter_7 voice @s ~ ~ ~ 1000 1 1
