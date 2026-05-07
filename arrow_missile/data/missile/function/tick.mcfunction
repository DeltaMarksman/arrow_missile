# TARGET

# Store Nearest Player Position
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s store result score @s tx run data get entity @n[limit=1,sort=nearest,type=player] Pos[0] 1000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s store result score @s ty run data get entity @n[limit=1,sort=nearest,type=player] Pos[1] 1000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s store result score @s tz run data get entity @n[limit=1,sort=nearest,type=player] Pos[2] 1000

# Store Nearest Player Motion
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s store result score @s tmx run data get entity @n[limit=1,sort=nearest,type=player] Motion[0] 10000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s store result score @s tmy run data get entity @n[limit=1,sort=nearest,type=player] Motion[1] 10000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s store result score @s tmz run data get entity @n[limit=1,sort=nearest,type=player] Motion[2] 10000

# Create get distance to target
# Get relative position
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s tdx = @s tx
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s tdx -= @s ax
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s tdy = @s ty
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s tdy -= @s ay
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s tdz = @s tz
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s tdz -= @s az

execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s distance_to_target = @s tdx
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s distance_to_target += @s tdy
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s distance_to_target += @s tdz

# scale projection
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s distance_to_target /= constants distance_divisor
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s distance_to_target matches ..0 run scoreboard players operation @s distance_to_target *= constants negate
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s tmx *= @s distance_to_target
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s tmy *= @s distance_to_target
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s tmz *= @s distance_to_target

# Get projected position (position + motion)
execute as @e[type=arrow,tag=missile] run scoreboard players operation @s tpx = @s tx
execute as @e[type=arrow,tag=missile] run scoreboard players operation @s tpx += @s tmx
execute as @e[type=arrow,tag=missile] run scoreboard players operation @s tpy = @s ty
execute as @e[type=arrow,tag=missile] run scoreboard players operation @s tpy += @s tmy
execute as @e[type=arrow,tag=missile] run scoreboard players operation @s tpz = @s tz
execute as @e[type=arrow,tag=missile] run scoreboard players operation @s tpz += @s tmz


# ARROW

# Store current position
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s store result score @s ax run data get entity @s Pos[0] 1000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s store result score @s ay run data get entity @s Pos[1] 1000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s store result score @s az run data get entity @s Pos[2] 1000

# Store Motion
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result score @s mx run data get entity @s Motion[0] 1000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result score @s my run data get entity @s Motion[1] 1000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result score @s mz run data get entity @s Motion[2] 1000

# Store Motion Copy
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result score @s mxs run data get entity @s Motion[0] 25000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result score @s mys run data get entity @s Motion[1] 25000
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result score @s mzs run data get entity @s Motion[2] 25000

# Get projected position (position + motion)
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s px = @s ax
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s px += @s mxs
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s py = @s ay
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s py += @s mys
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s pz = @s az
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s pz += @s mzs

# Get relative position
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rx = @s tpx
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rx -= @s px
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s ry = @s tpy
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s ry -= @s py
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rz = @s tpz
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s rz -= @s pz


# Calculate control
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rx matches ..-3 run scoreboard players set @s cx -80
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s ry matches ..-3 run scoreboard players set @s cy -80
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rz matches ..-3 run scoreboard players set @s cz -80

execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rx matches 3.. run scoreboard players set @s cx 80
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s ry matches 3.. run scoreboard players set @s cy 80
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s rz matches 3.. run scoreboard players set @s cz 80

# Add to motion
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s mx += @s cx
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s my += @s cy
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s mz += @s cz

# Get speed
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s speed = @s mx
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s speed += @s my
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run scoreboard players operation @s speed += @s mz


# Maintain minimum velocity
#execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s speed matches -1500..1500 run say speeding_up!
#execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] if score @s speed matches -1500..1500 run tag @s add too_slow
#execute as @e[type=arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s mx /= constants speed_up_denominator
#execute as @e[type=arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s mx *= constants speed_up_numerator
#execute as @e[type=arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s my /= constants speed_up_denominator
#execute as @e[type=arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s my *= constants speed_up_numerator
#execute as @e[type=arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s mz /= constants speed_up_denominator
#execute as @e[type=arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s mz *= constants speed_up_numerator
#execute as @e[type=arrow,tag=too_slow,nbt=!{inGround:1b}] run tag @s remove too_slow

# Write to arrow
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result entity @s Motion[0] double 0.001 run scoreboard players get @s mx
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result entity @s Motion[1] double 0.001 run scoreboard players get @s my
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] store result entity @s Motion[2] double 0.001 run scoreboard players get @s mz







# Proximity explosion
execute as @e[type=arrow,tag=missile,nbt=!{inGround:1b}] at @s if entity @e[limit=1,sort=nearest,distance=..10,type=player] run tag @s add boom
execute as @e[type=arrow,tag=missile,nbt={inGround:1b}] run tag @s add boom
execute as @e[type=arrow,tag=dead_missile,nbt={inGround:1b}] run tag @s add boom
execute at @e[tag=boom] run particle explosion ~ ~ ~ 2 2 2 0 15 force
execute at @e[tag=boom] run particle campfire_signal_smoke ~ ~ ~ 2 2 2 0 15 force
execute at @e[tag=boom] run summon tnt ~ ~ ~ {fuse:0,explosion_power:10}
execute as @e[tag=boom] run kill @s

# Ground explostion

# Time to live
execute as @e[type=arrow,tag=missile,tag=!fused] run scoreboard players set @s fuse 300
execute as @e[type=arrow,tag=missile,tag=!fused] run tag @s add fused
execute as @e[type=arrow,tag=missile,tag=fused] run scoreboard players operation @s fuse -= constants fuse_rate
execute as @e[type=arrow,tag=missile,tag=fused, scores={fuse=..0}] run tag @s add dead_missile
execute as @e[type=arrow,tag=missile,tag=fused, scores={fuse=..0}] run tag @s remove missile



# Particles
execute at @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run particle campfire_signal_smoke ~ ~ ~ 0.5 0.5 0.5 0 15 force
execute at @e[type=arrow,tag=missile,nbt=!{inGround:1b}] run particle explosion ~ ~ ~ 0 0 0 0 15 force

execute at @e[type=arrow,tag=dead_missile,nbt=!{inGround:1b}] run particle explosion ~ ~ ~ 0.5 0.5 0.5 0 15 force
execute as @e[type=arrow,tag=dead_missile,nbt=!{inGround:1b}] run data merge entity @s {NoGravity:0b}






#SPECTRAL ARROW
# TARGET

# Store Nearest Player Position
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s store result score @s tx run data get entity @n[limit=1,sort=nearest,type=pig] Pos[0] 1000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s store result score @s ty run data get entity @n[limit=1,sort=nearest,type=pig] Pos[1] 1000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s store result score @s tz run data get entity @n[limit=1,sort=nearest,type=pig] Pos[2] 1000

# Store Nearest Player Motion
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s store result score @s tmx run data get entity @n[limit=1,sort=nearest,type=pig] Motion[0] 10000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s store result score @s tmy run data get entity @n[limit=1,sort=nearest,type=pig] Motion[1] 10000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s store result score @s tmz run data get entity @n[limit=1,sort=nearest,type=pig] Motion[2] 10000

# Create get distance to target
# Get relative position
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s tdx = @s tx
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s tdx -= @s ax
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s tdy = @s ty
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s tdy -= @s ay
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s tdz = @s tz
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s tdz -= @s az

execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s distance_to_target = @s tdx
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s distance_to_target += @s tdy
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s distance_to_target += @s tdz

# scale projection
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s distance_to_target /= constants distance_divisor
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] if score @s distance_to_target matches ..0 run scoreboard players operation @s distance_to_target *= constants negate
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s tmx *= @s distance_to_target
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s tmy *= @s distance_to_target
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s tmz *= @s distance_to_target

# Get projected position (position + motion)
execute as @e[type=spectral_arrow] run scoreboard players operation @s tpx = @s tx
execute as @e[type=spectral_arrow] run scoreboard players operation @s tpx += @s tmx
execute as @e[type=spectral_arrow] run scoreboard players operation @s tpy = @s ty
execute as @e[type=spectral_arrow] run scoreboard players operation @s tpy += @s tmy
execute as @e[type=spectral_arrow] run scoreboard players operation @s tpz = @s tz
execute as @e[type=spectral_arrow] run scoreboard players operation @s tpz += @s tmz


# spectral_arrow

# Store current position
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s store result score @s ax run data get entity @s Pos[0] 1000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s store result score @s ay run data get entity @s Pos[1] 1000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s store result score @s az run data get entity @s Pos[2] 1000

# Store Motion
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] store result score @s mx run data get entity @s Motion[0] 1000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] store result score @s my run data get entity @s Motion[1] 1000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] store result score @s mz run data get entity @s Motion[2] 1000

# Store Motion Copy
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] store result score @s mxs run data get entity @s Motion[0] 25000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] store result score @s mys run data get entity @s Motion[1] 25000
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] store result score @s mzs run data get entity @s Motion[2] 25000

# Get projected position (position + motion)
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s px = @s ax
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s px += @s mxs
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s py = @s ay
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s py += @s mys
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s pz = @s az
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s pz += @s mzs

# Get relative position
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s rx = @s tpx
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s rx -= @s px
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s ry = @s tpy
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s ry -= @s py
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s rz = @s tpz
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s rz -= @s pz


# Calculate control
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] if score @s rx matches ..-3 run scoreboard players set @s cx -80
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] if score @s ry matches ..-3 run scoreboard players set @s cy -80
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] if score @s rz matches ..-3 run scoreboard players set @s cz -80

execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] if score @s rx matches 3.. run scoreboard players set @s cx 80
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] if score @s ry matches 3.. run scoreboard players set @s cy 80
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] if score @s rz matches 3.. run scoreboard players set @s cz 80

# Add to motion
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s mx += @s cx
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s my += @s cy
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s mz += @s cz

# Get speed
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s speed = @s mx
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s speed += @s my
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] run scoreboard players operation @s speed += @s mz


# Maintain minimum velocity
#execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] if score @s speed matches -1500..1500 run say speeding_up!
#execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] if score @s speed matches -1500..1500 run tag @s add too_slow
#execute as @e[type=spectral_arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s mx /= constants speed_up_denominator
#execute as @e[type=spectral_arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s mx *= constants speed_up_numerator
#execute as @e[type=spectral_arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s my /= constants speed_up_denominator
#execute as @e[type=spectral_arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s my *= constants speed_up_numerator
#execute as @e[type=spectral_arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s mz /= constants speed_up_denominator
#execute as @e[type=spectral_arrow,tag=too_slow,nbt=!{inGround:1b}] run scoreboard players operation @s mz *= constants speed_up_numerator
#execute as @e[type=spectral_arrow,tag=too_slow,nbt=!{inGround:1b}] run tag @s remove too_slow

# Write to spectral_arrow
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] store result entity @s Motion[0] double 0.001 run scoreboard players get @s mx
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] store result entity @s Motion[1] double 0.001 run scoreboard players get @s my
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] store result entity @s Motion[2] double 0.001 run scoreboard players get @s mz







# Proximity explosion
execute as @e[type=spectral_arrow,nbt=!{inGround:1b}] at @s if entity @e[limit=1,sort=nearest,distance=..10,type=pig] run tag @s add boom
execute as @e[type=spectral_arrow,nbt={inGround:1b}] run tag @s add boom
execute as @e[type=spectral_arrow,tag=dead_missile,nbt={inGround:1b}] run tag @s add boom
execute at @e[tag=boom] run particle explosion ~ ~ ~ 2 2 2 0 15 force
execute at @e[tag=boom] run particle campfire_signal_smoke ~ ~ ~ 2 2 2 0 15 force
execute at @e[tag=boom] run summon tnt ~ ~ ~ {fuse:0,explosion_power:10}
execute as @e[tag=boom] run kill @s

# Ground explostion

# Time to live
execute as @e[type=spectral_arrow,tag=!fused] run scoreboard players set @s fuse 300
execute as @e[type=spectral_arrow,tag=!fused] run tag @s add fused
execute as @e[type=spectral_arrow,tag=fused] run scoreboard players operation @s fuse -= constants fuse_rate
execute as @e[type=spectral_arrow,tag=fused, scores={fuse=..0}] run tag @s add dead_missile
execute as @e[type=spectral_arrow,tag=fused, scores={fuse=..0}] run tag @s remove missile



# Particles
execute at @e[type=spectral_arrow,nbt=!{inGround:1b}] run particle campfire_signal_smoke ~ ~ ~ 0.5 0.5 0.5 0 15 force
execute at @e[type=spectral_arrow,nbt=!{inGround:1b}] run particle explosion ~ ~ ~ 0 0 0 0 15 force

execute at @e[type=spectral_arrow,tag=dead_missile,nbt=!{inGround:1b}] run particle explosion ~ ~ ~ 0.5 0.5 0.5 0 15 force
execute as @e[type=spectral_arrow,tag=dead_missile,nbt=!{inGround:1b}] run data merge entity @s {NoGravity:0b}