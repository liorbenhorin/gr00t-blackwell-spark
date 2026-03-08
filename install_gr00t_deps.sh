#!/bin/bash
set -e

source /devel/.robotics/bin/activate

cd /devel
git clone https://github.com/NVIDIA/Isaac-GR00T.git
cd Isaac-GR00T

# Install without dependencies first to avoid overwriting torch/flash-attn
uv pip install -e . --no-deps

# Install triton from jetson-ai-lab.io (ARM-compatible)
uv pip install triton --index-url https://pypi.jetson-ai-lab.io/sbsa/cu130

# Install remaining dependencies, excluding torch, torchvision, triton, and flash-attn
# which were already installed with ARM/Blackwell-specific builds
uv pip install \
    albumentations==1.4.18 \
    av==16.1.0 \
    diffusers==0.35.1 \
    dm-tree==0.1.8 \
    lmdb==1.7.5 \
    msgpack==1.1.0 \
    msgpack-numpy==0.4.8 \
    pandas==2.2.3 \
    peft==0.17.1 \
    termcolor==3.2.0 \
    transformers==4.51.3 \
    tyro==0.9.17 \
    click==8.1.8 \
    datasets==3.6.0 \
    cryptography==44.0.0 \
    einops==0.8.1 \
    gitpython==3.1.46 \
    gymnasium==1.2.2 \
    matplotlib==3.10.1 \
    numpy==1.26.4 \
    omegaconf==2.3.0 \
    scipy==1.15.3 \
    wandb==0.23.0 \
    pyzmq==27.0.1

cd gr00t/eval/real_robot/SO100

# Install SO100 without dependencies to avoid lerobot pulling in torch
uv pip install -e . --no-deps

# Install SO100's other dependencies
uv pip install \
    draccus \
    matplotlib \
    ipython \
    msgpack \
    zmq

# Install lerobot without dependencies to avoid overwriting torch
uv pip install --no-deps git+https://github.com/huggingface/lerobot.git@c75455a6de5c818fa1bb69fb2d92423e86c70475 



