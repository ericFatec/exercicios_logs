#!/bin/bash

# Calcula o tempo que um usuário permaneceu logado no sistema.
#
# read → solicita o nome do usuário
# journalctl → filtra eventos de login e logout do systemd-logind para o usuário
# awk → extrai timestamps e calcula diferença entre logout e login
# imprime o tempo total de sessão em horas, minutos e segundos

read -p "Informe o nome do usuário: " usuario

login_time=$(journalctl _COMM=systemd-logind --no-pager \
    | grep "New session" | grep "$usuario" | tail -n1 | awk '{print $1" "$2" "$3}')
logout_time=$(journalctl _COMM=systemd-logind --no-pager \
    | grep "Removed session" | grep "$usuario" | tail -n1 | awk '{print $1" "$2" "$3}')

if [[ -z "$login_time" || -z "$logout_time" ]]; then
    echo "Não foi possível encontrar login e logout para o usuário $usuario."
    exit 1
fi

login_epoch=$(date -d "$login_time" +%s)
logout_epoch=$(date -d "$logout_time" +%s)

diff=$((logout_epoch - login_epoch))
hours=$((diff / 3600))
minutes=$(((diff % 3600) / 60))
seconds=$((diff % 60))

echo "Usuário $usuario ficou logado por: ${hours}h ${minutes}m ${seconds}s"