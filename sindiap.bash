#!/bin/bash

#coloração do relatório:
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m'

#verificação de permissões:
if [[$EUID -ne 0]]; then
    echo -e "${RED}ERRO: Esse script precisa ser executado como root para uma análise completa.${NC}"
    exit 1
fi

echo -e "${GREEN}Iniciando a análise de permissões de segurança...${NC}"
echo "----------------------------------------------"

#funções de verificação:
#1-arquivos com permissão de escrita:
check_world_writable_files() {
    echo -e "\n${YELLOW}[*] Verificando arquivos com permissão de escrita para todos...${NC}"
    find / -path /proc -prune -o -path /sys -prune -o -type f -perm -0002 -ls 2>/dev/null
}

#2-função para encontrar diretórios com permissão de escrita:
check_world_writable_dirs() {
    echo -e "\n${YELLOW}[*] Verificando diretórios com permissão de escrita para todos...${NC}"
    find / -path /proc -prune -o -path /sys -prune -o -type d -perm -0002 -ls 2>/dev/null
}

#função para encontrar arquivos SUID ou SGID:
check_suid_sgid_files() {
    echo -e "\n${RED}[*] Verificando arquivos com bit SUID ou SGID...${NC}"
    find / -path /proc -prune -o -path /sys -prune -o \( -nouser -o -nogroup \) -ls 2>/dev/null
}