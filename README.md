# chiaki-docker

Run Chiaki (PS Remote Play Client) in a Docker container.

## Prerequisites

* Docker
* X11 Server (X.org or XWayland)
* User access to `/dev/snd` (audio) and `/dev/input` (controller).

## Build Image

```bash
docker build -t chiaki-app .
```

## Run Container

Your settings are saved to `$HOME/.config/Chiaki-Docker` on the host.

This command mounts your XAUTHORITY file.

```bash
docker run -it --rm \
-e DISPLAY=$DISPLAY \
-v /tmp/.X11-unix:/tmp/.X11-unix:ro \
-v "$XAUTHORITY":/home/appuser/.Xauthority:ro \
-e XAUTHORITY=/home/appuser/.Xauthority \
--device /dev/snd \
--device /dev/input \
-v "$HOME/.config/Chiaki-Docker:/home/appuser/.config/Chiaki" \
--group-add $(getent group audio | cut -d: -f3) \
--group-add $(getent group input | cut -d: -f3) \
-e PULSE_SERVER=unix:/run/user/1000/pulse/native \
-v /run/user/$(id -u)/pulse/native:/run/user/1000/pulse/native \
-v "$HOME/.config/Chiaki-Docker:/home/appuser/.config/Chiaki" \
chiaki-app
```


