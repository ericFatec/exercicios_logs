#!/bin/bash

# who -b → mostra a data e hora do último boot do sistema
# awk → formata a saída para o relatório

who -b | awk '{print "Último boot do sistema: " $3 " " $4}'