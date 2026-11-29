gamemode spectator @a
letterfilm @a true
tp @a[tag=letterfilm_viewer] 14.4896221 -2.0000000 -28.7000000 2.8969116 0.4735969
tellraw @a {"text": "当你看到这封信的时候...你已经再也找不到我了。", "color": "dark_purple", "bold": true}
tellraw @a {"text": "放心吧，不要担心我呀，我已经去往了一个无比美好、幸福的世界。", "color": "dark_purple", "bold": true}
execute as @a at @s run playsound letterfilm:letter_2 voice @s ~ ~ ~ 1000 1 1
