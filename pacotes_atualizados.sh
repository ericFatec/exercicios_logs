#!/bin/bash

# Lista todos os pacotes que foram atualizados no sistema.
#
# start_ts → timestamp inicial de referência (ex: 7 dias atrás)
# rpm -qa --qf '%{NAME}|%{INSTALLTIME}\n' → lista todos os pacotes com nome e data de instalação
# while IFS="|" read → separa cada linha em nome do pacote e timestamp
# if → filtra apenas pacotes com INSTALLTIME >= start_ts
# date -d "@$install_epoch" → converte timestamp Unix para data legível
# imprime relatório com data e nome do pacote

start_ts=$(date --date="7 days ago" +%s)

rpm -qa --qf '%{NAME}|%{INSTALLTIME}\n' | while IFS="|" read -r name install_epoch; do
    if [[ $install_epoch -ge $start_ts ]]; then
        install_date=$(date -d "@$install_epoch" '+%Y-%m-%d %H:%M:%S')
        echo "Pacote atualizado em: $install_date → $name"
    fi
done