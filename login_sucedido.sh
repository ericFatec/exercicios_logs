#!/bin/bash

# No openSUSE Tumbleweed os logs ficam no systemd-journald, então utilizei
# journalctl para acessá-los.
#
# journalctl --no-pager → lê os logs do sistema
# grep "session opened for user" → filtra logins bem-sucedidos registrados pelo PAM
# sed → extrai a data/hora e o nome do usuário
# awk → formata a saída do relatório

journalctl --no-pager \
| grep "session opened for user" \
| sed -n 's/^\([A-Z][a-z]* [ 0-9][0-9]* [0-9:]*\).*user \([^ ]*\).*/\1|\2/p' \
| awk -F'|' '{print $2 ": login em " $1}'