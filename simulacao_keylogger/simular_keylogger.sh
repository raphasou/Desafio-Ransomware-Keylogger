#!/usr/bin/env bash
# simular_keylogger.sh — SIMULAÇÃO NÃO-DESTRUTIVA (com consentimento)
OUT="$HOME/entendendo-malware/simulacao_keylogger/keystrokes_simulado.txt"
mkdir -p "$(dirname "$OUT")"
echo "=== SIMULAÇÃO KEYLOGGER (EDUCACIONAL) ===" | tee -a "$OUT"
echo "Por favor, DIGITE voluntariamente uma frase para teste (pressione Enter quando terminar):"
read -r user_input
echo "$(date +%FT%T) USER_INPUT: $user_input" >> "$OUT"
echo "Entrada gravada em $OUT"
