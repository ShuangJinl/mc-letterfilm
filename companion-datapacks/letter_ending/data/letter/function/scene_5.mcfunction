gamemode spectator @a
letterfilm @a true
tp @a[tag=letterfilm_viewer] 532.5489039 6.3403115 477.7722647 54.1994480 5.5113300
tellraw @a {"text": "你是如此的阳光、快乐，我相信无论在哪里，你都不会让我担心的，对嘛？", "color": "dark_purple", "bold": true}
tellraw @a {"text": "而我也没有离开你呀～", "color": "dark_purple", "bold": true}
execute as @a at @s run playsound letterfilm:letter_5 voice @s ~ ~ ~ 1000 1 1
