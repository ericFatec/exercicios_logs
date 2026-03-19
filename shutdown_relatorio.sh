#!/bin/bash

# No openSUSE Tumbleweed os logs ficam no systemd-journald, então utilizei
# journalctl para acessar eventos do sistema.
#
# journalctl --no-pager → lê os logs do sistema
# grep -Ei → filtra eventos relacionados a shutdown ou reboot
# awk → extrai a data/hora e formata a saída do relatório

journalctl --no-pager \
| grep -Ei "shutdown|reboot" \
| awk '{print "Evento de desligamento/reinicialização em: " $1 " " $2 " " $3}'