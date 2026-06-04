# MISSILE

# Store missile position
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run function missile:tracking/track


# Find projection multiplier
#https://github.com/DeltaMarksman/arrow_missile/blob/simulator/simulator.py
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s projection_coef = @s distance
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s projection_coef *= constant thousand
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s projection_coef /= constant distance_divisor
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s projection_coef matches 70.. run scoreboard players set @s projection_coef 20


# Calculate missile projection position
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_proj_x = @s projection_coef
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_proj_x *= @s missile_vel_x
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_proj_x += @s missile_pos_x
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_proj_y = @s projection_coef
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_proj_y *= @s missile_vel_y
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_proj_y += @s missile_pos_y
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_proj_z = @s projection_coef
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_proj_z *= @s missile_vel_z
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_proj_z += @s missile_pos_z

# Calculate target projection position
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s target_proj_x = @s projection_coef
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s target_proj_x *= @s target_vel_x
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s target_proj_x += @s target_pos_x
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s target_proj_y = @s projection_coef
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s target_proj_y *= @s target_vel_y
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s target_proj_y += @s target_pos_y
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s target_proj_z = @s projection_coef
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s target_proj_z *= @s target_vel_z
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s target_proj_z += @s target_pos_z


# Find relative position to get vector
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_x = @s target_proj_x
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_x -= @s missile_pos_x
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_y = @s target_proj_y
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_y -= @s missile_pos_y
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_z = @s target_proj_z
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_z -= @s missile_pos_z

execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_x /= constant ten
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_x /= constant ten
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_y /= constant ten
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_y /= constant ten
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_z /= constant ten
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rel_z /= constant ten


# Clamp vector
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rel_x matches 100.. run scoreboard players set @s rel_x 100
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rel_x matches ..-100 run scoreboard players set @s rel_x -100
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rel_y matches 100.. run scoreboard players set @s rel_y 100
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rel_y matches ..-100 run scoreboard players set @s rel_y -100
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rel_z matches 100.. run scoreboard players set @s rel_z 100
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rel_z matches ..-100 run scoreboard players set @s rel_z -100



# WRITING

# Add to motion
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_vel_x += @s rel_x
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_vel_y += @s rel_y
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s missile_vel_z += @s rel_z

# Write to arrow
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result entity @s Motion[0] double 0.001 run scoreboard players get @s missile_vel_x
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result entity @s Motion[1] double 0.001 run scoreboard players get @s missile_vel_y
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result entity @s Motion[2] double 0.001 run scoreboard players get @s missile_vel_z





# Proximity explosion
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s if entity @e[limit=1,sort=nearest,distance=..10,type=player] run tag @s add boom
execute as @e[type=arrow,tag=dead_missile,nbt=!{inGround:1b}] at @s if entity @e[limit=1,sort=nearest,distance=..10,type=player] run tag @s add boom
execute as @e[type=arrow,tag=missile,nbt={inGround:1b}] run tag @s add boom
execute as @e[type=arrow,tag=dead_missile,nbt={inGround:1b}] run tag @s add boom
execute at @e[tag=boom] run particle explosion ~ ~ ~ 2 2 2 0 15 force
execute at @e[tag=boom] run particle campfire_signal_smoke ~ ~ ~ 2 2 2 0 15 force
execute at @e[tag=boom] run summon tnt ~ ~ ~ {fuse:0,explosion_power:0}
execute as @e[tag=boom] run kill @s

# If arrow misses, dont allow turn around
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s speed matches ..1250 run tag @s add dead_missile
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s speed matches ..1250 run tag @s remove missile

# Time to live
execute as @e[type=arrow,tag=missile,tag=!fused] run scoreboard players set @s fuse 300
execute as @e[type=arrow,tag=missile,tag=!fused] run tag @s add fused
execute as @e[type=arrow,tag=missile,tag=fused] run scoreboard players operation @s fuse -= constants fuse_rate
execute as @e[type=arrow,tag=missile,tag=fused, scores={fuse=..0}] run tag @s add dead_missile
execute as @e[type=arrow,tag=missile,tag=fused, scores={fuse=..0}] run tag @s remove missile



# Particles
execute at @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run particle campfire_signal_smoke ~ ~ ~ 0.5 0.5 0.5 0 15 force
execute at @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run particle explosion ~ ~ ~ 0 0 0 0 15 force


execute at @e[type=arrow,tag=dead_missile,nbt=!{inGround:1b}] run particle campfire_signal_smoke ~ ~ ~ 0.5 0.5 0.5 0 15 force
execute at @e[type=arrow,tag=dead_missile,nbt=!{inGround:1b}] run particle explosion ~ ~ ~ 0.5 0.5 0.5 0 15 force
execute as @e[type=arrow,tag=dead_missile,nbt=!{inGround:1b}] run data merge entity @s {NoGravity:0b}