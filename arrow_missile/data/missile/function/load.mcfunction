# Create arrow position
scoreboard objectives add ax dummy
scoreboard objectives add ay dummy
scoreboard objectives add az dummy

# Create target position
scoreboard objectives add tx dummy
scoreboard objectives add ty dummy
scoreboard objectives add tz dummy

# Create target motion
scoreboard objectives add tmx dummy
scoreboard objectives add tmy dummy
scoreboard objectives add tmz dummy

# Create target projected position
scoreboard objectives add tpx dummy
scoreboard objectives add tpy dummy
scoreboard objectives add tpz dummy

# Create target distance
scoreboard objectives add tdx dummy
scoreboard objectives add tdy dummy
scoreboard objectives add tdz dummy
scoreboard objectives add distance_to_target dummy

# Create relative position
scoreboard objectives add rx dummy
scoreboard objectives add ry dummy
scoreboard objectives add rz dummy

# Create current motion
scoreboard objectives add mx dummy
scoreboard objectives add my dummy
scoreboard objectives add mz dummy

# Create current motion copy
scoreboard objectives add mxs dummy
scoreboard objectives add mys dummy
scoreboard objectives add mzs dummy

# Create total speed
scoreboard objectives add speed dummy

# Create projected motion
scoreboard objectives add px dummy
scoreboard objectives add py dummy
scoreboard objectives add pz dummy

# Create control motion
scoreboard objectives add cx dummy
scoreboard objectives add cy dummy
scoreboard objectives add cz dummy

# Create fuse
scoreboard objectives add fuse dummy
scoreboard objectives add fuse_rate dummy
scoreboard objectives add speed_up_numerator dummy
scoreboard objectives add speed_up_denominator dummy
scoreboard objectives add distance_divisor dummy
scoreboard objectives add negate dummy
scoreboard players set constants fuse_rate 1
scoreboard players set constants speed_up_numerator 3
scoreboard players set constants speed_up_denominator 2
scoreboard players set constants distance_divisor 16000
scoreboard players set constants negate -1

