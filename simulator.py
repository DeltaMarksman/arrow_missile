import numpy as np
import matplotlib.pyplot as plt
import math
from matplotlib.widgets import Slider
from matplotlib.widgets import Button

# --- Simulation Settings ---
dt = 1          # timestep
T = 50           # total time
steps = int(T / dt)

# --- Define point states ---
# Each point has: position (x,y), velocity (vx,vy), acceleration (ax,ay)

missile_pos = np.array([15000.0, 60000.0])
missile_vel = np.array([1000.0, 500.0])
missile_acc = np.array([0.0, 0.0])  

target_pos = np.array([0.0, 0.0])
target_vel = np.array([0, 500.0])
target_acc = np.array([0.00, 0.0])

# --- Storage for plotting ---
missile_traj = []
target_traj = []
goal_traj = []
missile_proj = []
steer_x_list = []
steer_y_list = []

distance_divisor = 2000

# Get distance
def get_distance(missile, target):
    return math.sqrt((missile[0] - target[0])**2 + (missile[1] - target[1])**2)

def clamp(n, min_val, max_val):
    return max(min_val, min(n, max_val))

def track():
    distance = get_distance(missile_pos, target_pos)

    # --- Missile components ---
    missile_x = missile_pos[0]
    missile_y = missile_pos[1]

    missile_vx = missile_vel[0]
    missile_vy = missile_vel[1]

    # --- Target components ---
    target_x = target_pos[0]
    target_y = target_pos[1]

    target_vx = target_vel[0]
    target_vy = target_vel[1]

    goal_x = target_x + target_vx * min(distance/distance_divisor, 50)
    goal_y = target_y + target_vy * min(distance/distance_divisor, 50)
    goal_traj.append(np.array([goal_x, goal_y]))

    missile_x_projected = missile_x + missile_vx * min(distance/distance_divisor, 50)
    missile_y_projected = missile_y + missile_vy * min(distance/distance_divisor, 50)
    missile_proj.append(np.array([missile_x_projected, missile_y_projected]))

    # --- Relative position (target relative to missile) ---
    rel_x = goal_x - missile_x_projected
    rel_y = goal_y - missile_y_projected

    steer_x = clamp(rel_x, -80, 80)
    steer_y = clamp(rel_y*20, -80, 80)


    return np.array([steer_x, steer_y]), steer_x, steer_y


# --- Simulation Loop ---
for step in range(steps):
    missile_acc, steer_x, steer_y = track()
    steer_x_list.append(steer_x)
    steer_y_list.append(steer_y)

    # Update velocities
    missile_vel += missile_acc * dt
    target_vel += target_acc * dt

    # Update positions
    missile_pos += missile_vel * dt
    target_pos += target_vel * dt

    # Store positions
    missile_traj.append(missile_pos.copy())
    target_traj.append(target_pos.copy())

    if get_distance(missile_pos, target_pos) < 1500:
        print("Impact!")
        break

    if step == 10:
        print("evading!")
        target_acc = np.array([-50.0, -50.0])

    if step == 15:
        print("evading!")
        target_acc = np.array([50.0, 50.0])

    if step == 26:
        print("evading!")
        target_acc = np.array([-50.0, 50.0])

    if step == 30:
        print("evading!")
        target_acc = np.array([-50.0, 50.0])

missile_traj = np.array(missile_traj)
target_traj = np.array(target_traj)
goal_traj = np.array(goal_traj)
missile_proj = np.array(missile_proj)
steer_x_list = np.array(steer_x_list)
steer_y_list = np.array(steer_y_list)

# --- Visualization with Slider ---
fig, ax = plt.subplots()
plt.subplots_adjust(bottom=0.25)

steer_text = ax.text(
    0.02, 0.95,
    "",
    transform=ax.transAxes,
    fontsize=10,
    color="black",
    verticalalignment="top"
)

# Initial points
missile_dot, = ax.plot(missile_traj[0,0], missile_traj[0,1], 'ro', label="Missile")
target_dot,  = ax.plot(target_traj[0,0],  target_traj[0,1],  'bo', label="Target")
goal_dot, = ax.plot(goal_traj[0,0], goal_traj[0,1], 'go', label="Goal")
missile_proj_dot, = ax.plot(missile_proj[0,0], missile_proj[0,1], 'go', label="Missile Projected")

# Full trajectories
ax.plot(missile_traj[:,0], missile_traj[:,1], color="red", alpha=0.4)
ax.plot(target_traj[:,0],  target_traj[:,1],  color="blue", alpha=0.4)

ax.set_title("Missile vs Target (Slider Time Control)")
ax.set_xlabel("X Position")
ax.set_ylabel("Y Position")
ax.grid(True)
ax.legend()
ax.axis("equal")

# --- Slider ---
slider_ax = plt.axes([0.15, 0.1, 0.7, 0.03])
time_slider = Slider(
    ax=slider_ax,
    label="Time Step",
    valmin=0,
    valmax=len(missile_traj) - 1,
    valinit=0,
    valstep=1
)

# --- Update function ---
def update(frame):
    frame = int(frame)

    missile_dot.set_data([missile_traj[frame,0]], [missile_traj[frame,1]])
    target_dot.set_data([target_traj[frame,0]],  [target_traj[frame,1]])
    goal_dot.set_data([goal_traj[frame,0]],      [goal_traj[frame,1]])
    missile_proj_dot.set_data([missile_proj[frame,0]],      [missile_proj[frame,1]])

    steer_text.set_text(
        f"steer_x = {steer_x_list[frame]:.2f}\n"
        f"steer_y = {steer_y_list[frame]:.2f}"
    )

    fig.canvas.draw_idle()


time_slider.on_changed(update)

# --- Play/Pause State ---
playing = False

# --- Timer for animation ---
def on_timer():
    global playing
    if not playing:
        return

    current = int(time_slider.val)
    next_frame = current + 1

    if next_frame >= len(missile_traj):
        next_frame = 0  # loop back to start

    time_slider.set_val(next_frame)

# Create timer (interval in milliseconds)
timer = fig.canvas.new_timer(interval=300)  # ~33 FPS
timer.add_callback(on_timer)
timer.start()

# --- Play/Pause Button ---
button_ax = plt.axes([0.91, 0.1, 0.08, 0.04])
play_button = Button(button_ax, "Play")

def toggle_play(event):
    global playing
    playing = not playing
    play_button.label.set_text("Pause" if playing else "Play")

play_button.on_clicked(toggle_play)

plt.show()
