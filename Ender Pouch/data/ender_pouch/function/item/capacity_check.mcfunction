execute if score #gamerule.max_capacity ender_pouch.var matches ..0 run return fail
$execute store result score #count ender_pouch.var run \
    data get storage ender_pouch:data storage[{uuid:"$(UUID)"}].items

execute if score #count ender_pouch.var >= #gamerule.max_capacity ender_pouch.var run \
    return run function ender_pouch:item/capacity_fail
scoreboard players set #validate ender_pouch.var 1
