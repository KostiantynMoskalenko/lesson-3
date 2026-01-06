#### Lesson 3 — TorchScript Inference in Docker

Description

The Project exports model MobileNetV2 to TorchScript ('model.pt') format. Than script 'inference.py' takes pictures and analyses its class.
Two Docker images contains necessary envs but have different size 'Fat' and 'Slim'

How to run (bash)

docker build -f Dockerfile.fat -t ml-fat .
docker build -f Dockerfile.slim -t ml-slim .



Checking sizes and layers (bash)

docker images | grep -E 'ml-(fat|slim)'
docker history ml-fat
docker history ml-slim

