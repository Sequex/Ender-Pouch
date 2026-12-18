$data modify storage ender_pouch:data temp.str.capacity_old set value "$(capacity_old)"
$data modify storage ender_pouch:data temp.str.capacity set value "$(capacity)"

execute if score #old_capacity ender_pouch.var matches ..0 run \
    data modify storage ender_pouch:data temp.str.capacity_old set value "∞"
execute if score #gamerule.max_capacity ender_pouch.var matches ..0 run \
    data modify storage ender_pouch:data temp.str.capacity set value "∞"