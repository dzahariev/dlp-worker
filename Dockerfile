FROM ubuntu:24.04
RUN apt-get update 
RUN apt install ffmpeg curl yq jq procps bc unzip ca-certificates -y

# Deno: JavaScript runtime required by yt-dlp for YouTube extraction (EJS)
RUN curl -fsSL https://github.com/denoland/deno/releases/latest/download/deno-$(uname -m)-unknown-linux-gnu.zip -o /tmp/deno.zip \
    && unzip /tmp/deno.zip -d /usr/local/bin \
    && chmod a+rx /usr/local/bin/deno \
    && rm /tmp/deno.zip

# Install latest yt-dlp release binary directly (apt/PPA versions lag behind upstream releases)
RUN curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp \
    && chmod a+rx /usr/local/bin/yt-dlp

VOLUME [ "/tasks", "/output"]
RUN mkdir app

COPY ./process.sh /app/process.sh
RUN chmod +x /app/process.sh

ENTRYPOINT [ "/app/process.sh" ]
