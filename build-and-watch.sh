#!/bin/zsh
docker compose up -d --build
sleep 10
open http://localhost:4050
echo "Complete!"
