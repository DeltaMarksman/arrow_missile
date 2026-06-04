# Find squares
scoreboard players operation @s distance_x_tmp = @s target_pos_x
scoreboard players operation @s distance_x_tmp -= @s missile_pos_x
scoreboard players operation @s distance_x_tmp /= constant thousand
scoreboard players operation @s distance_x_tmp *= @s distance_x_tmp

scoreboard players operation @s distance_y_tmp = @s target_pos_y
scoreboard players operation @s distance_y_tmp -= @s missile_pos_y
scoreboard players operation @s distance_y_tmp /= constant thousand
scoreboard players operation @s distance_y_tmp *= @s distance_y_tmp

scoreboard players operation @s distance_z_tmp = @s target_pos_z
scoreboard players operation @s distance_z_tmp -= @s missile_pos_z
scoreboard players operation @s distance_z_tmp /= constant thousand
scoreboard players operation @s distance_z_tmp *= @s distance_z_tmp

# Add squares
scoreboard players operation @s distance = @s distance_x_tmp
scoreboard players operation @s distance += @s distance_y_tmp
scoreboard players operation @s distance += @s distance_z_tmp

# Pass to square root function
scoreboard players operation @s nnmath_sqrt_in = @s distance
scoreboard players operation @s nnmath_sqrt_out = @s nnmath_sqrt_in
scoreboard players set @s nnmath_sqrt_tmp 1
execute if score @s nnmath_sqrt_out > @s nnmath_sqrt_tmp run function missile:calculation/sqrt_loop

# Store distance
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s distance = @s nnmath_sqrt_out
