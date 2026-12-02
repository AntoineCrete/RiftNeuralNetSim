# Rift Showdown, with a bot to play against

Play Riftbound in your browser against a trained bot that knows the rules. A fork of the
[Rift Showdown](https://github.com/joeyshi12/rift-showdown) card table.

## Setup

For a Windows or Linux PC (Intel or AMD processor).

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) and start it
   (on Linux, Docker Engine with the Compose plugin).
2. Get this repository: **Code > Download ZIP** on the GitHub page and unzip it, or
   `git clone https://github.com/AntoineCrete/RiftNeuralNetSim.git`.
3. Start it:
   - **Windows**: double-click `play.bat`.
   - **Linux**: in a terminal in that folder, `sh play.sh`.

The game opens in your browser. The first start takes a few minutes. To stop, press Enter in
the window that started it.

It uses port 8090, or the next free one if another program has it: the window shows the link.

## How to play

1. Type a name.
2. In the **Play vs bot** card, choose your deck and the bot's deck, then click **Play vs bot**.
3. Click **Ready**, pick a battlefield, then keep or mulligan your hand.
4. Play. The bot announces its moves in the chat and refuses illegal ones.
5. Click **Ready** again for the next game.

## Credits and licence

Open source under the MIT licence, except `bot/`, which has its own licence
([bot/LICENSE](bot/LICENSE)). Details in [NOTICE.md](NOTICE.md).

Unofficial fan project. Riot Games does not endorse or sponsor it. Card names and images belong
to Riot Games.
