# P2.11 public-mirror preflight (no token, no BuildKit features, single-stage)
FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/*

# Install Telethon from public mirror at exact SHA. No credentials anywhere.
RUN pip install --no-cache-dir \
    "telethon @ git+https://github.com/Mixik7/Telethon-mirror.git@33991d51e2ddf26f0f78f2d9e85aa355d57a85e4"

# Smoke check: telethon importable, version captured
RUN python3 -c "import telethon; print('telethon=' + telethon.__version__)"

CMD ["python3", "-c", "import telethon; print('runtime: telethon=' + telethon.__version__)"]
