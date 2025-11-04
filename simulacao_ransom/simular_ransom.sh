#!/usr/bin/env bash
# simular_ransom.sh — SIMULAÇÃO NÃO-DESTRUTIVA
# Usa apenas uma pasta de teste; NÃO apaga dados
TARGET_DIR="$HOME/test_ransom"
BACKUP_DIR="$HOME/test_ransom_backup"
LOG="$HOME/entendendo-malware/logs/ransom_actions.log"
NOTE="$HOME/entendendo-malware/simulacao_ransom/ransom_note.txt"

mkdir -p "$TARGET_DIR" "$BACKUP_DIR" "$(dirname "$LOG")"
echo "Criando arquivos de teste em $TARGET_DIR ..."
# criar arquivos de exemplo (se não existirem)
[ -f "$TARGET_DIR/doc1.txt" ] || echo "texto de exemplo" > "$TARGET_DIR/doc1.txt"
[ -f "$TARGET_DIR/img1.txt" ] || echo "imagem_simulada" > "$TARGET_DIR/img1.txt"

echo "$(date +%FT%T) - START_SIMULATION" >> "$LOG"
# copiar para backup legível
cp -r "$TARGET_DIR/." "$BACKUP_DIR/"

echo "Renomeando arquivos para simular bloqueio (sufixo .SIMULADO_LOCKED) ..."
cd "$TARGET_DIR" || exit 1
for f in *; do
  if [[ -f "$f" && "$f" != *.SIMULADO_LOCKED ]]; then
    mv "$f" "$f.SIMULADO_LOCKED"
    echo "$(date +%FT%T) RENAMED $f -> $f.SIMULADO_LOCKED" >> "$LOG"
  fi
done

# criar nota de resgate simulada (explicativa, para fins educacionais)
cat > "$NOTE" <<EON
*** AVISO DE SIMULAÇÃO (EDUCACIONAL) ***

Arquivos da pasta $TARGET_DIR foram marcados com o sufixo .SIMULADO_LOCKED.
Isto é uma simulação não-destrutiva. Para recuperar, restaure a pasta de backup:
$BACKUP_DIR

Esta nota faz parte de um exercício educacional.
EON

echo "$(date +%FT%T) - NOTE_CREATED $NOTE" >> "$LOG"
echo "Simulação finalizada. Logs em $LOG e nota em $NOTE"
