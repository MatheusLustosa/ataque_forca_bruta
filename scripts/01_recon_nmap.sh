#!/bin/bash
# Reconhecimento inicial do alvo (Metasploitable 2) com Nmap
# Uso: ./01_recon_nmap.sh <IP_DO_ALVO>

ALVO="${1:-192.168.100.10}"

echo "[*] Escaneando todas as portas TCP em $ALVO ..."
nmap -sV -p- "$ALVO" -oN "nmap_scan_$ALVO.txt"

echo "[*] Resultado salvo em nmap_scan_$ALVO.txt"
