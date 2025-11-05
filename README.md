# Entendendo o Desafio — Simulação Segura: Ransomware & Keylogger

**Aviso:** Todo o conteúdo aqui é simulação não-destrutiva, criada para fins educativos em ambiente isolado (VMs). Não contém código malicioso capaz de danificar dados fora do ambiente de teste.

## Conteúdo
- simulacao_ransom/ : script seguro que renomeia arquivos para .SIMULADO_LOCKED e gera nota de resgate.
- simulacao_keylogger/ : script seguro que grava texto digitado com consentimento.
- logs/ : strace, lsof, tcpdump e logs das simulações.
- images/ : screenshots (evidências).
- reports/relatorio.md : relatório com metodologia, evidências e recomendações.

## Como reproduzir (Kali Linux, host-only)
1. Restaurar snapshot da VM.
2. Criar pasta de teste: `~/test_ransom` (o script cria arquivos se não existirem).
3. Rodar simulação do ransomware: `~/entendendo-malware/simulacao_ransom/simular_ransom.sh`
4. Rodar simulação do keylogger (com consentimento): `~/entendendo-malware/simulacao_keylogger/simular_keylogger.sh`
5. Coletar logs e evidências em `~/entendendo-malware/evidence`.

# Desafio-Ransomware-Keylogger
