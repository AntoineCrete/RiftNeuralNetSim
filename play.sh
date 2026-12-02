#!/bin/sh
# Start the table and the bots, open the page, and stop everything when you press Enter.
#   sh play.sh              on http://localhost:8090, or the next free port
#   PORT=9000 sh play.sh    start looking from another port
cd "$(dirname "$0")" || exit 1
PORT=${PORT:-8090}
export PORT

if ! docker info >/dev/null 2>&1; then
    echo "Docker is not running. Start Docker, wait until it is ready, then run this again."
    exit 1
fi
# Stop a copy that is already running (from this folder or another one), then start fresh.
docker compose down --remove-orphans >/dev/null 2>&1
if ! docker compose build; then
    echo "The build failed. Check your internet connection and run this again."
    exit 1
fi
# A port taken by another program: try the next ones.
tries=0
until docker compose up -d; do
    docker compose down --remove-orphans >/dev/null 2>&1
    tries=$((tries + 1))
    if [ "$tries" -ge 10 ]; then
        echo "It did not start: see the error above."
        exit 1
    fi
    PORT=$((PORT + 1))
    echo "Port $((PORT - 1)) is not free: trying $PORT..."
done
URL=http://localhost:$PORT
sleep 3

if command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$URL" >/dev/null 2>&1 &
elif command -v open >/dev/null 2>&1; then
    open "$URL"
elif command -v cmd.exe >/dev/null 2>&1; then
    cmd.exe //c start "" "$URL"
fi

echo
echo "Playing on $URL"
echo "Press Enter here to stop."
read _
docker compose down
