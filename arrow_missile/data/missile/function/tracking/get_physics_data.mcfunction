
# Store missile position
execute at @s store result score @s missile_pos_x run data get entity @s Pos[0] 1000
execute at @s store result score @s missile_pos_y run data get entity @s Pos[1] 1000
execute at @s store result score @s missile_pos_z run data get entity @s Pos[2] 1000

# Store missile velocity
execute store result score @s missile_vel_x run data get entity @s Motion[0] 1000
execute store result score @s missile_vel_y run data get entity @s Motion[1] 1000
execute store result score @s missile_vel_z run data get entity @s Motion[2] 1000

# Store target position
execute at @s store result score @s target_pos_x run data get entity @n[limit=1,sort=nearest,type=player] Pos[0] 1000
execute at @s store result score @s target_pos_y run data get entity @n[limit=1,sort=nearest,type=player] Pos[1] 1000
execute at @s store result score @s target_pos_z run data get entity @n[limit=1,sort=nearest,type=player] Pos[2] 1000

# Store target velocity
execute at @s store result score @s target_vel_x run data get entity @n[limit=1,sort=nearest,type=player] Motion[0] 1000
execute at @s store result score @s target_vel_y run data get entity @n[limit=1,sort=nearest,type=player] Motion[1] 1000
execute at @s store result score @s target_vel_z run data get entity @n[limit=1,sort=nearest,type=player] Motion[2] 1000