# Find squares
scoreboard players operation @s speed_x_tmp = @s missile_vel_x
scoreboard players operation @s speed_x_tmp *= @s speed_x_tmp

scoreboard players operation @s speed_y_tmp = @s missile_vel_y
scoreboard players operation @s speed_y_tmp *= @s speed_y_tmp

scoreboard players operation @s speed_z_tmp = @s missile_vel_z
scoreboard players operation @s speed_z_tmp *= @s speed_z_tmp

# Add squares
scoreboard players operation @s speed = @s speed_x_tmp
scoreboard players operation @s speed += @s speed_y_tmp
scoreboard players operation @s speed += @s speed_z_tmp
# Pass to square root function
scoreboard players operation @s nnmath_sqrt_in = @s speed
scoreboard players operation @s nnmath_sqrt_out = @s nnmath_sqrt_in
scoreboard players set @s nnmath_sqrt_tmp 1
execute if score @s nnmath_sqrt_out > @s nnmath_sqrt_tmp run function missile:calculation/sqrt_loop

# Store distance
execute run scoreboard players operation @s speed = @s nnmath_sqrt_out
