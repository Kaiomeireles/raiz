#!/bin/bash
echo "=== TERMINANDO PROCESSOS ANTIGOS ==="
pkill -9 -f paper-1.8.8.jar
pkill -9 -f playit
sleep 1

echo "=== INICIANDO KITPVP RAIZ ==="

# Inicia o Playit em background e salva o log
if [ -f "./playit" ]; then
    chmod +x ./playit
    echo "Iniciando Playit (Aguarde o link abaixo)..."
    ./playit > playit_log.txt 2>&1 &
    PLAYIT_PID=$!
    echo "Playit iniciado (PID $PLAYIT_PID). Verifique playit_log.txt para o link."
else
    echo "Playit nao encontrado. O servidor rodará apenas localmente."
fi

echo "Iniciando Servidor Minecraft..."
# Java 21 flags + Paper 1.8.8
java -Xms2G -Xmx2G \
    --add-opens java.base/java.lang=ALL-UNNAMED \
    --add-opens java.base/java.util=ALL-UNNAMED \
    --add-opens java.base/java.lang.reflect=ALL-UNNAMED \
    --add-opens java.base/java.text=ALL-UNNAMED \
    --add-opens java.desktop/java.awt.font=ALL-UNNAMED \
    -Dcom.mojang.eula.agree=true \
    -jar paper-1.8.8.jar nogui

# Quando o servidor fechar, mata o playit
if [ -n "$PLAYIT_PID" ]; then
    kill $PLAYIT_PID
fi
