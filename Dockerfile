FROM ubuntu:24.04

ENV PATH="/usr/games:${PATH}"

WORKDIR /app

RUN apt-get update && \
    apt-get install -y fortune-mod cowsay netcat-openbsd && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY wisecow.sh .

RUN chmod +x wisecow.sh

EXPOSE 4499


CMD ["./wisecow.sh"]
