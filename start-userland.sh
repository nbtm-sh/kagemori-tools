#!/bin/bash

USERS=("z3374843" "z3535074" "z3538488" "z3545907" "z3546137" "z3548458" "z3550800" "z5025120" "z5378336" "z5628534" "z5633889")

#sudo -u z3545907 XDG_RUNTIME_DIR=/run/user/$(id -u z3545907) DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u z3545907)/bus systemctl --user status kagemori

# Enable login linger
for user in "${USERS[@]}"; do
	sudo loginctl enable-linger ${user}
done

# Start Kagemori
for user in "${USERS[@]}"; do
	sudo -u ${user} XDG_RUNTIME_DIR=/run/user/$(id -u ${user}) DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u ${user})/bus systemctl --user start kagemori
	sudo -u ${user} XDG_RUNTIME_DIR=/run/user/$(id -u ${user}) DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u ${user})/bus systemctl --user status kagemori
done
