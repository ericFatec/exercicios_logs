#!/bin/bash

# Rastreia o uso do gerenciador de pacotes zypper no openSUSE Tumbleweed
#
# grep "^20" /var/log/zypp/history → filtra apenas linhas que começam com data/hora
# awk -F"|" → separa os campos pelo pipe
# $1 → data, $2 → ação, $3 → nome do pacote, $6 → quem solicitou a ação
# imprime relatório mostrando data/hora, usuário e ação realizada

grep "^20" /var/log/zypp/history | awk -F"|" '{print $1 " " $2 " → Usuário: " ($6=="" ? "desconhecido" : $6) " → Ação: " $2 " → Pacote: " $3}'