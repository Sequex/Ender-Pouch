scoreboard players operation #old_capacity ender_pouch.var = #gamerule.max_capacity ender_pouch.var
$scoreboard players set #gamerule.max_capacity ender_pouch.var $(amount)

execute store result storage ender_pouch:data temp.val.capacity_old int 1 run \
    scoreboard players get #old_capacity ender_pouch.var
execute store result storage ender_pouch:data temp.val.capacity int 1 run \
    scoreboard players get #gamerule.max_capacity ender_pouch.var
function ender_pouch:config/set_capacity_string with storage ender_pouch:data temp.val

tellraw @a \
    {translate:"ender_pouch.config.notif.set_capacity",fallback:"[Ender Pouch] Max Capacity set to %1$s! (Previously %2$s)",color:"green",with:[\
        {storage:"ender_pouch:data",nbt:"temp.str.capacity",interpret:1b},\
        {storage:"ender_pouch:data",nbt:"temp.str.capacity_old",interpret:1b}]}

data remove storage ender_pouch:data temp
