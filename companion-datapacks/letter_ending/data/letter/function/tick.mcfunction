execute if score #active letterfilm matches 1 run function letter:timeline
execute if score #active letterfilm matches 1 run scoreboard players add #time letterfilm 1
execute unless score #active letterfilm matches 1 as @a[tag=letterfilm_viewer] run letterfilm @s false
