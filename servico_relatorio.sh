#!/bin/bash

# Conta a quantidade de mensagens de log geradas por cada serviço do systemd.
# Usa journalctl em formato JSON e jq para extrair _SYSTEMD_UNIT.
# Ignora entradas sem unidade (null), ordena por frequência e mostra apenas os top 3 serviços.

journalctl -o json | jq -r '._SYSTEMD_UNIT // empty' | sort | uniq -c | sort -nr | head -n 3