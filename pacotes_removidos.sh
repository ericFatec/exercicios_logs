#!/bin/bash

# Lista pacotes removidos registrados no openSUSE Tumbleweed
#
# grep "^20" /var/log/zypp/history → filtra apenas linhas que começam com data e hora
# grep "|remove|" → seleciona apenas eventos de remoção de pacotes
# awk -F"|" '{print $1 " " $2 " → " $3}' → formata saída com data/hora e nome do pacote
# sort -u → remove duplicatas caso o mesmo pacote tenha sido removido mais de uma vez

grep "^20" /var/log/zypp/history | grep "|remove|" | awk -F"|" '{print $1 " " $2 " → " $3}' | sort -u