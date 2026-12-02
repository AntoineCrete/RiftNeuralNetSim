#!/bin/sh
# One bot: open a public room on the table and play whoever joins it, game after game.
# If the process dies mid-game, Compose restarts it and /tmp/resume.json lets it pick it back up.
#
# Environment:
#   TABLE_URL    websocket address of the table   (default ws://table:8080/ws)
#   BOT_DECK     list the bot plays, legend or path   (default kaisa)
#   HUMAN_DECK   list the bot loads for you if you do not pick one   (default vex)
#   BOT_LEVEL    search width: 0 (network alone), 8 or 32   (default 8)
#   BOT_NAME     room name shown on the table   (default "Bot <legend>")
#   BOT_DELAY    pause before each table action, in seconds   (default 0.4)
#   PUBLIC_PORT  host port of the table, only to print its link   (default 8090)
#   BOT_SEED     deal seed; the same seed replays the same deal   (default: from the clock)
set -eu

find_deck() {
    case "$1" in
        /*|*/*|*.txt) echo "$1" ;;
        *) ls /app/decks/meta/postban/"$1"*.txt 2>/dev/null | head -1 ;;
    esac
}

DECK=$(find_deck "${BOT_DECK:-kaisa}")
HUMAN=$(find_deck "${HUMAN_DECK:-vex}")
for f in "$DECK" "$HUMAN"; do
    [ -n "$f" ] && [ -f "$f" ] && continue
    echo "no such list. Legends: $(ls /app/decks/meta/postban | sed 's/_.*//' | sort -u | tr '\n' ' ')" >&2
    exit 1
done

# Compose starts the table and the bots together, so wait for the table to answer.
python -c "
import os, socket, time, urllib.parse
u = urllib.parse.urlparse(os.environ.get('TABLE_URL', 'ws://table:8080/ws'))
for _ in range(60):
    try:
        socket.create_connection((u.hostname, u.port or 80), 2).close()
        break
    except OSError:
        time.sleep(1)
"

# The table answers: say where to play. PUBLIC_PORT is the port published on the host.
echo "Ready to play: open http://localhost:${PUBLIC_PORT:-8090} in your browser"

# Each bot needs its own deal, and several bots start in the same second.
SEED=${BOT_SEED:-$(( $(date +%s) + $(hostname | cksum | cut -d' ' -f1) % 100000 ))}

exec python /app/scripts/showdown_arbitre.pyc \
    --create --public \
    --url "${TABLE_URL:-ws://table:8080/ws}" \
    --net /app/model/policy.pt \
    --deck "$DECK" \
    --deck-humain "$HUMAN" \
    --mondes "${BOT_LEVEL:-8}" \
    --delay "${BOT_DELAY:-0.4}" \
    --seed "$SEED" \
    --name "${BOT_NAME:-Bot $(basename "$DECK" .txt | cut -d_ -f1)}" \
    --reprise /tmp/resume.json
