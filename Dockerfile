FROM ghcr.nju.edu.cn/aculix/bitplay:v1.0.0

COPY ./client /app/client

ENTRYPOINT ["/app/main"]

# docker build -t firfe/bitplay:1.0.0 .
