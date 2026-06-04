# SQUARE ROOT
scoreboard objectives add nnmath_sqrt_in dummy
scoreboard objectives add nnmath_sqrt_out dummy
scoreboard objectives add nnmath_sqrt_tmp dummy



# Create missile position
scoreboard objectives add missile_pos_x dummy
scoreboard objectives add missile_pos_y dummy
scoreboard objectives add missile_pos_z dummy

# Create missile motion
scoreboard objectives add missile_vel_x dummy
scoreboard objectives add missile_vel_y dummy
scoreboard objectives add missile_vel_z dummy

# Create missile projection
scoreboard objectives add missile_proj_x dummy
scoreboard objectives add missile_proj_y dummy
scoreboard objectives add missile_proj_z dummy



# Create target position
scoreboard objectives add target_pos_x dummy
scoreboard objectives add target_pos_y dummy
scoreboard objectives add target_pos_z dummy

# Create target motion
scoreboard objectives add target_vel_x dummy
scoreboard objectives add target_vel_y dummy
scoreboard objectives add target_vel_z dummy

# Create target projection
scoreboard objectives add target_proj_x dummy
scoreboard objectives add target_proj_y dummy
scoreboard objectives add target_proj_z dummy


# Distance
scoreboard objectives add distance_x_tmp dummy
scoreboard objectives add distance_y_tmp dummy
scoreboard objectives add distance_z_tmp dummy
scoreboard objectives add distance dummy

# Speed
scoreboard objectives add speed_x_tmp dummy
scoreboard objectives add speed_y_tmp dummy
scoreboard objectives add speed_z_tmp dummy
scoreboard objectives add speed dummy

# Projection multipler
scoreboard objectives add projection_coef dummy


# Create Goal Relative Position
scoreboard objectives add rel_x dummy
scoreboard objectives add rel_y dummy
scoreboard objectives add rel_z dummy


# game
scoreboard objectives add fuse dummy


# Constants
scoreboard objectives add 2 dummy
scoreboard objectives add distance_divisor dummy
scoreboard objectives add max_accel_postive dummy
scoreboard objectives add max_accel_negative dummy
scoreboard objectives add negate dummy
scoreboard objectives add fuse_rate dummy
scoreboard objectives add thousand dummy
scoreboard objectives add ten dummy
scoreboard players set constant fuse_rate 1
scoreboard players set constant 2 2
scoreboard players set constant distance_divisor 2000
scoreboard players set constant max_accel_postive 80
scoreboard players set constant negate -1
scoreboard players set constant thousand 1000
scoreboard players set constant ten 10
scoreboard players operation constant max_accel_negative = constant max_accel_postive
scoreboard players operation constant max_accel_negative *= constant negate








