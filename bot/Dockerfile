# The Rift Showdown bot: a trained policy network plus the rules engine it searches with.
# bot/ holds the bot ready to run (Python 3.12, Linux x86-64), so this image only installs
# the runtime and copies it in.
#
# Built from the repository root, because the bot reads the table's card list:
#   docker compose build bot

FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
# CPU-only PyTorch: the policy is a small MLP, and the CUDA build would add gigabytes.
# The C++ headers and the test binaries shipped in the wheel are not needed to run it.
RUN pip install --no-cache-dir --root-user-action=ignore \
        --index-url https://download.pytorch.org/whl/cpu torch==2.15.0 \
    && pip install --no-cache-dir --root-user-action=ignore numpy==2.5.5 websockets==17.4 \
    && cd /usr/local/lib/python3.12/site-packages \
    && rm -rf torch/test torch/include \
    && find torch/bin -type f ! -name torch_shm_manager -delete
WORKDIR /app
COPY bot/app/ /app/
COPY bot/model/ /app/model/
COPY bot/decks/ /app/decks/
COPY table/data/cards.json /app/table-data/cards.json
COPY bot/entrypoint.sh /app/entrypoint.sh
# An unprivileged numeric uid: no account to name, nothing to look up.
RUN mkdir -p /app/results/showdown \
    && chown 10000:10000 /app/results/showdown \
    && chmod 0755 /app/entrypoint.sh
ENV HOME=/tmp
USER 10000:10000
ENTRYPOINT ["/app/entrypoint.sh"]
