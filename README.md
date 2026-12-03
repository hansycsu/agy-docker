# Prerequisites (Linux)

To run Docker commands without `sudo` on Linux, add your user to the `docker` group:

```
sudo usermod -aG docker $USER
```

After running this command, log out and log back in for the group changes to take effect. *(Note: WSL users with Docker Desktop integration do not need to perform this step.)*

# Build the Docker Image

```
./build-docker.sh
```

# Run agy

```
./agy-sandbox.sh
```

# Clipboard support (optional)

`agy-sandbox.sh` automatically configures X11 forwarding and runs `xhost +local:docker` when an X11 display is detected (works on both Ubuntu Desktop and WSL2 via WSLg).

Ensure that `xhost` is installed on your host machine:

```
sudo apt update && sudo apt install -y x11-xserver-utils
```

# Deployment (optional)

Copy the script to a directory in your `PATH`:
```
cp agy-sandbox.sh ~/bin/agy
```

Or create an alias:
```
alias agy='/path/to/agy-sandbox.sh'
```

Once set up, you can run it using `agy`