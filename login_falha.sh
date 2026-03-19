#!/bin/bash

# No openSUSE Tumbleweed os logs de autenticação não ficam em arquivos como
# /var/log/auth.log ou /var/log/secure. O sistema usa o systemd-journald,
# então utilizei "journalctl" para acessar os logs.
#
# Explicação dos comandos:
# journalctl --no-pager → lê os logs do systemd sem abrir pager
# grep "authentication failure" → filtra tentativas de login falhas
# sed → extrai apenas o nome do usuário (user=...)
# sort → ordena os nomes para permitir contagem correta
# uniq -c → conta quantas vezes cada usuário aparece
# sort -nr → ordena pelo maior número de falhas

journalctl --no-pager \
| grep "authentication failure" \
| sed -n 's/.*user=\([^ ]*\).*/\1/p' \
| sort \
| uniq -c \
| sort -nr \
| awk '{print $2 ": " $1 " falhas de autenticação"}'