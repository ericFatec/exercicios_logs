#!/bin/bash

# Lista todas as mensagens de log do sistema que contenham palavras críticas.
#
# journalctl --no-pager → lê todos os logs do systemd sem paginação
# grep -Ei → filtra palavras ignorando maiúsculas/minúsculas
# critical|fatal|segfault → palavras-chave a serem buscadas
# imprime todas as linhas que correspondem aos termos

journalctl --no-pager | grep -Ei "critical|fatal|segfault"