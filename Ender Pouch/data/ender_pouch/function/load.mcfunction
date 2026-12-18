scoreboard objectives add ender_pouch.var dummy
execute unless score #gamerule.max_capacity ender_pouch.var matches -2147483648.. run \
    scoreboard players set #gamerule.max_capacity ender_pouch.var 25
