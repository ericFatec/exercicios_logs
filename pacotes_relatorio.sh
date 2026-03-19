#!/bin/bash

# Lista pacotes instalados na última semana no openSUSE Tumbleweed
#
# date --date="7 days ago" +%s → calcula timestamp de 7 dias atrás
# rpm -qa --qf '%{NAME}|%{INSTALLTIME}\n' → lista todos os pacotes com nome e timestamp de instalação
# while IFS="|" read → separa cada linha nos campos nome e timestamp
# if [[ $install_epoch -ge $start_ts ]] → filtra apenas pacotes instalados nos últimos 7 dias
# date -d "@$install_epoch" '+%Y-%m-%d %H:%M:%S' → converte timestamp Unix para data legível
# echo → imprime relatório com data e nome do pacote

start_ts=$(date --date="7 days ago" +%s)

rpm -qa --qf '%{NAME}|%{INSTALLTIME}\n' | while IFS="|" read -r name install_epoch; do
    if [[ $install_epoch -ge $start_ts ]]; then
        install_date=$(date -d "@$install_epoch" '+%Y-%m-%d %H:%M:%S')
        echo "Pacote instalado em: $install_date → $name"
    fi
done