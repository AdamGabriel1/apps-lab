#!/usr/bin/env bash
# monitor.sh: mede o uso de recursos do sistema ao longo do tempo, em CSV.
# Feito para comparar sistemas operacionais com a mesma medição em todos.
#
#   scripts/monitor.sh [-d segundos] [-i intervalo] [-o pasta]
#   -d  duração total da medição (padrão 60)
#   -i  intervalo entre amostras (padrão 1)
#   -o  pasta de saída (padrão: resultados/<hostname>-<data>)
#
# Não precisa de root. Campos opcionais (temperatura, GPU) ficam vazios se indisponíveis.
set -u
set -o pipefail

duracao=60
intervalo=1
saida=""

while getopts "d:i:o:h" opt; do
  case $opt in
    d) duracao=$OPTARG ;;
    i) intervalo=$OPTARG ;;
    o) saida=$OPTARG ;;
    h) sed -n '2,10p' "$0"; exit 0 ;;
    *) exit 2 ;;
  esac
done

for n in "$duracao" "$intervalo"; do
  [[ $n =~ ^[0-9]+$ ]] && [ "$n" -ge 1 ] || { echo "monitor: valores devem ser inteiros >= 1" >&2; exit 2; }
done

pasta=${saida:-"$(dirname "$0")/../resultados/$(hostname)-$(date +%Y%m%d-%H%M%S)"}
mkdir -p "$pasta" || exit 1
csv="$pasta/metricas.csv"
info="$pasta/sistema.txt"

# CPU: diferença entre duas leituras de /proc/stat (ocioso vs total).
ler_cpu() { awk '/^cpu /{ocioso=$5+$6; total=0; for(i=2;i<=NF;i++) total+=$i; print total, ocioso}' /proc/stat; }

temperatura() {
  local zona
  for zona in /sys/class/thermal/thermal_zone*/temp; do
    [ -r "$zona" ] && { awk '{printf "%.1f", $1/1000}' "$zona"; return; }
  done
}

gpu() {
  command -v nvidia-smi >/dev/null 2>&1 || return
  nvidia-smi --query-gpu=utilization.gpu,temperature.gpu --format=csv,noheader,nounits 2>/dev/null | head -1 | tr -d ' '
}

# Informações estáticas, gravadas uma vez.
{
  echo "data: $(date -Is)"
  echo "host: $(hostname)"
  if [ -r /etc/os-release ]; then . /etc/os-release; echo "distribuicao: ${PRETTY_NAME:-desconhecida}"; fi
  echo "kernel: $(uname -r)"
  echo "arquitetura: $(uname -m)"
  echo "cpu: $(awk -F': ' '/model name/{print $2; exit}' /proc/cpuinfo)"
  echo "nucleos_logicos: $(nproc)"
  echo "memoria_total_mb: $(awk '/MemTotal/{print int($2/1024)}' /proc/meminfo)"
  if command -v systemctl >/dev/null 2>&1 && systemctl is-system-running >/dev/null 2>&1; then
    echo "init: systemd"
  fi
  if command -v systemd-analyze >/dev/null 2>&1; then
    echo "tempo_de_boot: $(systemd-analyze 2>/dev/null | head -1)"
  fi
} > "$info"

echo "timestamp,cpu_pct,ram_usada_mb,ram_total_mb,swap_usada_mb,carga_1min,processos,temp_c,gpu_util_pct,gpu_temp_c" > "$csv"

read -r t0 o0 < <(ler_cpu)
fim=$(( $(date +%s) + duracao ))
while [ "$(date +%s)" -lt "$fim" ]; do
  sleep "$intervalo"
  read -r t1 o1 < <(ler_cpu)
  dt=$(( t1 - t0 )); do_=$(( o1 - o0 ))
  cpu=$(awk -v t="$dt" -v o="$do_" 'BEGIN{ if (t>0) printf "%.1f", (1-o/t)*100; else print "" }')
  t0=$t1; o0=$o1

  read -r ram_total ram_disp swap_total swap_livre < <(awk '
    /MemTotal/{mt=$2} /MemAvailable/{ma=$2} /SwapTotal/{st=$2} /SwapFree/{sf=$2}
    END{print int(mt/1024), int((mt-ma)/1024), int(st/1024), int((st-sf)/1024)}' /proc/meminfo)
  carga=$(awk '{print $1}' /proc/loadavg)
  procs=$(ps -e --no-headers 2>/dev/null | wc -l)
  echo "$(date -Is),$cpu,$ram_disp,$ram_total,$swap_livre,$carga,$procs,$(temperatura),$(gpu | cut -d, -f1),$(gpu | cut -d, -f2)" >> "$csv"
done

echo "medição concluída: $csv ($(($(wc -l < "$csv") - 1)) amostras)"
