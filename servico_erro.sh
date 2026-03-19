#!/bin/bash

# Lista todos os eventos no journal relacionados a falhas graves de processos.
#
# journalctl --no-pager → lê todos os logs do systemd sem paginação
# grep -Ei "segfault|killed" → filtra mensagens indicando falha grave de processos
# imprime cada evento encontrado

journalctl --no-pager | grep -Ei "segfault|killed"