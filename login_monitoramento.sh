#!/bin/bash

# Monitora tentativas de login falhas em tempo real no systemd-journald.
#
# journalctl -f → segue o log em tempo real, mostrando novas linhas à medida que chegam
# grep -Ei → filtra apenas eventos de login rejeitado (invalid user, authentication failure, etc.)
# imprime cada linha imediatamente após o evento ocorrer

journalctl -f | grep -Ei "invalid user|user unknown|not allowed|authentication failure"