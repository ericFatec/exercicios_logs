#!/bin/bash

# No openSUSE Tumbleweed os logs ficam no systemd-journald, então utilizei
# journalctl para acessá-los.
#
# journalctl --no-pager → lê os logs do sistema
# grep "sudo" → filtra eventos relacionados ao uso do sudo
# sed → extrai data/hora e o usuário que executou o sudo
# awk → formata a saída do relatório

journalctl --no-pager \
| grep "sudo" \
| sed -n 's/^\([A-Z][a-z]* [ 0-9][0-9]* [0-9:]*\).*sudo.*: \([^ ]*\) :.*/\1|\2/p' \
| awk -F'|' '{print $2 ": uso de sudo em " $1}'