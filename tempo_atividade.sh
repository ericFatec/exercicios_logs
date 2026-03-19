#!/bin/bash

# Calcula o tempo de atividade do último boot baseado nos eventos de reboot e shutdown.
# Usa last -x para pegar boot e shutdown, converte para timestamp Unix, calcula diferença em segundos,
# e exibe em horas, minutos e segundos.

boot_line=$(last -x reboot | head -1)
boot_date=$(echo "$boot_line" | awk '{print $5" "$6" "$7" "$8}')
boot_ts=$(date -d "$boot_date" +%s 2>/dev/null)

shutdown_line=$(last -x shutdown | head -1)
shutdown_date=$(echo "$shutdown_line" | awk '{print $5" "$6" "$7" "$8}')
shutdown_ts=$(date -d "$shutdown_date" +%s 2>/dev/null)

uptime_sec=$((boot_ts - shutdown_ts))
uptime_h=$((uptime_sec/3600))
uptime_m=$(((uptime_sec%3600)/60))
uptime_s=$((uptime_sec%60))

echo "Tempo de atividade do último boot: ${uptime_h}h ${uptime_m}m ${uptime_s}s"