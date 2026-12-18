summon item ~ ~ ~ {\
    Glowing:1b,Age:-32768,Health:1000,PickupDelay:2,\
    Tags:["ender_pouch.blocked_item","smithed.entity","smithed.strict"],\
    Item:{id:"barrier",count:1,components:{"!item_model":{}}}}
data modify entity @n[type=item,tag=ender_pouch.released_item] Owner set from entity @p UUID
execute as @n[type=item,tag=ender_pouch.blocked_item] at @s run function ender_pouch:item/reject_item

tellraw @s {translate:"ender_pouch.capacity_full",fallback:"Your Ender Pouch pocket dimension is full!",color:"red"}
scoreboard players set #validate ender_pouch.var 0
