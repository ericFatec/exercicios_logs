#!/bin/bash

# No openSUSE Tumbleweed os logs ficam no systemd-journald, então utilizei
# journalctl para acessá-los.
#
# journalctl --no-pager → lê os logs do sistema
# grep -Ei → filtra eventos de login rejeitado (ex: usuário inexistente ou não permitido)
# sed → extrai data/hora, usuário e mantém a linha completa do log
# awk → limpa a mensagem do log para obter motivo, identifica o método (serviço que gerou a falha) e formata o relatório

journalctl --no-pager \
| grep -Ei "invalid user|user unknown|not allowed|authentication failure" \
| sed -n 's/^\([A-Z][a-z]* [ 0-9][0-9]* [0-9:]*\).*user=\([^ ]*\).*/\1|\2|\0/p' \
| awk -F'|' '{ 
    reason=$3
    sub(/^.*pam_unix\([^)]*\): /,"",reason)
    sub(/;.*/,"",reason)

    method="desconhecido"
    if (match($3, /^([a-zA-Z0-9._-]+)\[[0-9]+\]:/, m)) {
        method=m[1]
    }

    print $2 ": login rejeitado em " $1 " → Método: " method " (motivo: " reason ")"
}'