#!/bin/bash
for archivo in *.mp4; do
    # Nombre del archivo de salida con extension ogv
    salida="${archivo%.mp4}.ogv"
    
    # Comando ffmpeg para la conversion sin perdida de calidad
    ffmpeg -i "$archivo" -c:v libtheora -q:v 6 -an "$salida"
done