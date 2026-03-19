#!/bin/bash

# Busca mensagens de erro ou aviso geradas por um serviço específico do systemd.
#
# read → permite ao usuário informar o nome do serviço (ex: sshd, cron)
# journalctl -u → filtra logs apenas daquele serviço
# --no-pager → exibe todo o log sem paginação
# grep -Ei "error|warning" → filtra mensagens contendo 'error' ou 'warning'

read -p "Informe o nome do serviço: " servico

journalctl -u "$servico" --no-pager | grep -Ei "error|warning"