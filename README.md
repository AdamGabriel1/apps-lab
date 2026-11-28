# 🧪 apps-lab

Pequenos utilitários em Bash para experimentos no Linux.

## 📈 monitor_system.sh

Monitor de sistema que grava métricas em CSV a cada 30 segundos e gera um arquivo `.txt` com informações da máquina.

**Coleta:**

- CPU (modelo, núcleos, threads, frequência, cache) e uso
- RAM e swap
- Disco (uso de `/`)
- Temperatura e uso da GPU (NVIDIA, via `nvidia-smi`, quando disponível)
- Carga média (1, 5 e 15 minutos) e quantidade de processos
- Rede e ambiente de desktop

**Saída** (no diretório atual):

- `system_metrics_AAAAMMDD_HHMMSS.csv`: uma linha por coleta
- `system_info_AAAAMMDD_HHMMSS.txt`: snapshot das informações do sistema

## ▶️ Como usar

```bash
chmod +x monitor_system.sh
./monitor_system.sh        # Ctrl+C para parar
```

Dependências comuns: `free`, `ps`, `awk`, `sed` e `/proc`. `nvidia-smi` é opcional.
