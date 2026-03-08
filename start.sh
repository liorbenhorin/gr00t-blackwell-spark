docker build -t bw-arm-gr00t-docker .
docker run --name gr00t-oss-server --rm -it --gpus all --network host --shm-size=96g \
    -v .:/workspace:ro \
    bw-arm-gr00t-docker