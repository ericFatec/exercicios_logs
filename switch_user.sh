#!/bin/bash

# No openSUSE Tumbleweed os logs ficam no systemd-journald, então utilizei
# journalctl para acessá-los.
#
# journalctl --no-pager → lê os logs do sistema
# grep "su:" → filtra eventos do comando su
# sed → extrai o usuário que executou o su e o usuário de destino
# awk → formata a saída do relatório

journalctl --no-pager \
| grep "su:" \
| sed -n 's/.*su: .*session opened for user \([^ ]*\) by \([^ ]*\).*/\2|\1/p' \
| awk -F'|' '{print $1 " tentou mudar para " $2}'