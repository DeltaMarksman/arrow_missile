scoreboard players operation @s nnmath_sqrt_out += @s nnmath_sqrt_tmp
scoreboard players operation @s nnmath_sqrt_out /= constant 2

scoreboard players operation @s nnmath_sqrt_tmp = @s nnmath_sqrt_in
scoreboard players operation @s nnmath_sqrt_tmp /= @s nnmath_sqrt_out

scoreboard players list @s
execute if score @s nnmath_sqrt_out > @s nnmath_sqrt_tmp run function missile:calculation/sqrt_loop