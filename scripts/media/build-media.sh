#!/bin/bash
# Gera os vídeos otimizados do site a partir dos arquivos brutos desta pasta.
# Requer macOS (usa AVFoundation, sem ffmpeg). Uso: bash scripts/media/build-media.sh
set -e
cd "$(dirname "$0")/../.."
# Os vídeos brutos ficam na pasta acima do projeto (CLAUDE WEB SITE). Troque com RAW=/outro/caminho.
RAW="${RAW:-..}"
ENC=.media-cache/encode
mkdir -p .media-cache
[ -x $ENC ] || swiftc -O scripts/media/encode.swift -o $ENC
M=public/media

# Loop sem áudio:  loop SAÍDA LARGURA KBPS ARQUIVO INÍCIO DURAÇÃO
loop() { $ENC "$M/$1.mp4" --w $2 --kbps $3 --fps 25 --poster "$M/$1.jpg@0.4" --seg "$RAW/$4@$5@$6"; }
# Vídeo completo com áudio para o player:  full SAÍDA LARGURA ARQUIVO
full() { $ENC "$M/$1-full.mp4" --w $2 --kbps 2200 --fps 30 --audio --seg "$RAW/$3@0@0"; }

# HERO — reel horizontal
$ENC $M/hero/reel.mp4 --w 1600 --kbps 2400 --fps 25 --poster "$M/hero/reel.jpg@0.6" \
  --seg "$RAW/_gabriel.rec (1).mp4@65@5.25" \
  --seg "$RAW/CRISTIANE - ANI 50 ANOS - FINAL .mov@52@5.25" \
  --seg "$RAW/_gabriel.rec (1).mp4@71.8@5.25" \
  --seg "$RAW/VARGAS - VIDEO INSTITUCIONAL - LEGENDAS  - final - v2.mov@36@5.25" \
  --seg "$RAW/CRISTIANE - ANI 50 ANOS - FINAL .mov@95@5.25" \
  --seg "$RAW/V2 - FINAL - MOMENTO AGAPE - SETEMBRO (LEGENDAS)alt.mp4@17@5.25" \
  --seg "$RAW/V2 - FINAL - MOMENTO AGAPE - SETEMBRO (LEGENDAS)alt.mp4@100@5.25" \
  --seg "$RAW/MOMENTO AGAPE 5 EDIÇÃO - LEGENDAS .mov@19@5.25"

# MANIFESTO e PROCESSO — faixas horizontais
loop manifesto/aerial 1280 1600 "V2 - FINAL - MOMENTO AGAPE - SETEMBRO (LEGENDAS)alt.mp4" 68 8
loop process/room 1280 1400 "_gabriel.rec (1).mp4" 126.5 8

# PILARES — verticais
loop pillars/performance 540 1300 "academiabrumfit 2.mp4" 40 6
loop pillars/real-time 540 1300 "Evento - GIGANTES - ALLIS - 1 - V2.mov" 14 6
loop pillars/positioning 540 1300 "APARTAMENTO DE LUXO  - FINAL - V4.mov" 1.5 6

# NÚMEROS — verticais
loop stats/festival 540 1300 "marcusbatistacozivip.mp4" 2 6
loop stats/street 540 1300 "yellowlivemkt.mp4" 1 6

# TRABALHOS — prévia (loop) + versão completa
work() { loop works/$1 $2 1300 "$3" $4 6; full works/$1 $5 "$3"; }
work convencao 960 "V2 - FINAL - MOMENTO AGAPE - SETEMBRO (LEGENDAS)alt.mp4" 13 1280
work lancamento 960 "VARGAS - VIDEO INSTITUCIONAL - LEGENDAS  - final - v2.mov" 72 1280
work celebracao 960 "CRISTIANE - ANI 50 ANOS - FINAL .mov" 113 1280
work dia-dos-pais 960 "ÁGAPE - DIA DOS PAIS (leg).mp4" 44 1280
work clinica 540 "ALLIS - INSTITUCIONAL.mp4" 20 720
work mansao 540 "FINAL - MANSÃO - GUARAPARI - SHOPPING  DO IMOVEL .mov" 38 720
work coworking 540 "SPACE22 - SALA 1 - FINAL .mov" 25 720
work evento 540 "Evento - GIGANTES - ALLIS - 2 - v2.mov" 10 720
work consultorio 540 "DR IGOR - NOVO ENDEREÇO - FINAL.mov" 12 720
work bairro 540 "BRENDA - ARBORI.mp4" 14 720
work feira-inovacao 960 "NOPAPER-AFTERSP.mov" 3 1280
work casa-condominio 540 "SANDRO - MANSÃO(alt).MP4" 22 720
work imersao 960 "KICK COFFE - FINAL .mov" 37 1280
work orla 540 "manuhvitorio (1).mp4" 2 720
work antes-depois 540 "NPC - ANTES E DEPOIS.mp4" 14 720
work feira-bastidores 540 "NOPAPER - SP .mov" 33 720
work litoral 540 "manuhvitorio.mp4" 2 720
work intelliway 960 "Intelliway Institucional - FINALIZADO  - v3.mov" 6 1280
work agape-5-edicao 960 "MOMENTO AGAPE 5 EDIÇÃO - LEGENDAS .mov" 74 1280
