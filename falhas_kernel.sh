#!/bin/bash

# No openSUSE Tumbleweed os logs do kernel ficam no systemd-journald, então utilizei
# journalctl para acessar os eventos do sistema.
#
# journalctl --no-pager → lê os logs do sistema sem paginação
# grep -Ei → filtra mensagens do kernel relacionadas a erros, falhas ou avisos (palavras como "error", "fail", "warn")
# awk → extrai a data/hora e a mensagem, formatando a saída para um relatório legível

journalctl --no-pager \
| grep -Ei "error|fail|warn" \
| awk '{print "Mensagem de erro/falha do kernel em: " $1 " " $2 " " $3 " → " substr($0, index($0,$4))}'