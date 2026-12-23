#!/bin/bash
pkill -f java 2>/dev/null
pkill -f cloudflared 2>/dev/null
pkill -f ngrok 2>/dev/null
screen -wipe 2>/dev/null
sleep 2

echo "=== 1. Paperサーバーを裏で起動中... ==="
cd ~/eagler-server/paper
screen -dmS paper java -Dpaper.playerconnection.keepalive=120 -Xms2G -Xmx4G -jar paper.jar nogui
sleep 15

echo "=== 2. Velocityプロキシを裏で起動中... ==="
cd ~/eagler-server/velocity
screen -dmS velocity java --enable-native-access=ALL-UNNAMED -Xms512M -Xmx1G -jar velocity.jar
sleep 5

echo "=== 3. ngrok（固定ドメイン）を裏で起動中... ==="
screen -dmS tunnel ngrok http --domain=grueling-annoying-idealist.ngrok-free.dev 25565
sleep 3

echo ""
echo "=========================================="
echo " 起動完了！アドレスは毎回固定です"
echo " 接続アドレス: wss://grueling-annoying-idealist.ngrok-free.dev"
echo "=========================================="
