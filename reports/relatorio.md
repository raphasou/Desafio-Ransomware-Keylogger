# Relatório — Simulação Segura: Ransomware & Keylogger

## Objetivo
Demonstrar, de forma ética e controlada, o comportamento de dois malwares clássicos (ransomware e keylogger), e aplicar técnicas de monitoramento e mitigação.

## Ambiente
- Host: VirtualBox (host-only)
- VM alvo: Kali Linux (testes locais)
- Snapshot criado antes dos testes

## Metodologia
- Ransomware: simulação via renomeação para *.SIMULADO_LOCKED* com backups legíveis.
- Keylogger: simulação via prompt com consentimento e gravação em arquivo.

## Evidências coletadas
- logs/ransom_actions.log
- simulacao_keylogger/keystrokes_simulado.txt
- logs/strace_ransom.txt*
- logs/lsof_ransom.txt
- logs/netsim.pcap (se aplicável)
- images/* (screenshots)

## Análise e recomendações
- Backups offsite e versionados são essenciais.
- EDR/AV e políticas de detecção (Sysmon/strace) elevam a chance de identificação.
- Least privilege, segmentação de rede e conscientização do usuário são medidas críticas.
- Implementar logs centralizados e alertas por padrões de renomeação/IO anormal.

