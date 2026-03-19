#!/bin/bash

# No openSUSE Tumbleweed os logs de serviços ficam no systemd-journald, então utilizei
# journalctl para acessar os eventos do sistema.
#
# journalctl --no-pager → lê os logs do sistema sem paginação
# grep -Ei → filtra eventos relacionados a serviços sendo iniciados ou parados (palavras como "started", "stopped")
# awk → extrai a data/hora e o nome do serviço, formatando a saída para um relatório legível

journalctl --no-pager \
| grep -Ei "started|stopped" \
| awk '{print "Serviço alterado em: " $1 " " $2 " " $3 " → " substr($0, index($0,$5))}'