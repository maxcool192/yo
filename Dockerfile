FROM ubuntu:24.04
RUN apt-get update && apt-get install -y curl unzip ca-certificates libfontconfig1
RUN curl -fsSL -o /tmp/g.zip https://github.com/godotengine/godot/releases/download/4.4.1-stable/Godot_v4.4.1-stable_linux.x86_64.zip && unzip /tmp/g.zip -d /tmp && mv /tmp/Godot_v4.4.1-stable_linux.x86_64 /usr/local/bin/godot
COPY *.zip /tmp/game.zip
RUN unzip /tmp/game.zip -d /game
CMD ["godot", "--headless", "--xr-mode", "off", "--path", "/game", "--", "--server"]
