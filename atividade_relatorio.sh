#!/bin/bash

# Filtra logs do systemd-journald para exibir apenas eventos entre 14h e 15h de um dia específico.
# journalctl --since/--until → define o intervalo de datas e horas
# -o short-iso → formata saída com data e hora legíveis
# awk → filtra linhas que realmente caem entre 14:00 e 14:59

read -p "Data (YYYY-MM-DD): " target_date

journalctl --since "$target_date 14:00:00" --until "$target_date 14:59:59" -o short-iso