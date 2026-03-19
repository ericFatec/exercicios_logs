#!/bin/bash

# No openSUSE Tumbleweed os logs de hardware ficam no systemd-journald, então utilizei
# journalctl para acessar os eventos do sistema.
#
# journalctl --no-pager → lê os logs do sistema sem paginação
# grep -Ei → filtra mensagens relacionadas a problemas de dispositivos de hardware (palavras como "disk", "usb", "device", "fail", "error")
# awk → extrai a data/hora e a mensagem, formatando a saída para um relatório legível

journalctl --no-pager \
| grep -Ei "disk|usb|device|fail|error" \
| awk '{print "Problema de hardware detectado em: " $1 " " $2 " " $3 " → " substr($0, index($0,$4))}'