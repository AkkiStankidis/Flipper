#!/bin/bash

# Proxmox SSH Verbinding Script
# Pas de onderstaande variabelen aan met jouw server gegevens

# ============================================
# CONFIGURATIE - PAS DIT AAN VOOR JOUW SERVER
# ============================================

PROXMOX_HOST="proxmoxserver.tail0980fd.ts.net"  # Tailscale hostname van je Proxmox server
PROXMOX_USER="root"                              # Gebruikersnaam (standaard is 'root' voor Proxmox)
PROXMOX_PORT="22"                                # SSH poort (standaard is 22)

# ============================================

# Kleuren voor output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Proxmox SSH Verbinding ===${NC}"
echo ""

# Check of Tailscale bereikbaar is
echo -e "${YELLOW}Controleren of Tailscale verbinding actief is...${NC}"
if ! ping -c 1 -W 2 "$PROXMOX_HOST" &> /dev/null; then
    echo -e "${RED}WAARSCHUWING: Kan $PROXMOX_HOST niet bereiken${NC}"
    echo ""
    echo "Controleer of:"
    echo "  1. Tailscale draait op je computer (tailscale status)"
    echo "  2. Je bent ingelogd op Tailscale"
    echo "  3. De Proxmox server online is en verbonden met Tailscale"
    echo ""
    echo "Druk op Enter om toch te proberen verbinding te maken, of Ctrl+C om te stoppen."
    read
fi

# Check of SSH directory bestaat
if [ ! -d "$HOME/.ssh" ]; then
    echo -e "${YELLOW}SSH directory bestaat niet. Aanmaken...${NC}"
    mkdir -p "$HOME/.ssh"
    chmod 700 "$HOME/.ssh"
fi

# Functie om SSH sleutel te genereren
generate_ssh_key() {
    if [ ! -f "$HOME/.ssh/id_rsa" ] && [ ! -f "$HOME/.ssh/id_ed25519" ]; then
        echo -e "${YELLOW}Geen SSH sleutel gevonden. Wil je er een genereren? (j/n)${NC}"
        read -r response
        if [[ "$response" =~ ^([jJ][aA]|[jJ])$ ]]; then
            echo "SSH sleutel genereren..."
            ssh-keygen -t ed25519 -C "proxmox-toegang-$(date +%Y%m%d)"
            echo -e "${GREEN}SSH sleutel gegenereerd!${NC}"
            echo ""
            echo -e "${YELLOW}BELANGRIJK: Kopieer je publieke sleutel naar Proxmox met:${NC}"
            echo "ssh-copy-id -p $PROXMOX_PORT $PROXMOX_USER@$PROXMOX_HOST"
            echo ""
        fi
    fi
}

# Vraag of gebruiker SSH sleutel wil gebruiken
echo -e "${YELLOW}Wil je proberen te verbinden met een SSH sleutel? (j/n)${NC}"
echo "(Anders wordt wachtwoord-authenticatie gebruikt)"
read -r use_key

if [[ "$use_key" =~ ^([jJ][aA]|[jJ])$ ]]; then
    generate_ssh_key
fi

# Verbinden
echo ""
echo -e "${GREEN}Verbinding maken met Proxmox server via Tailscale...${NC}"
echo "Server: $PROXMOX_USER@$PROXMOX_HOST:$PROXMOX_PORT"
echo ""

# SSH verbinding opzetten
ssh -p "$PROXMOX_PORT" "$PROXMOX_USER@$PROXMOX_HOST"

# Status controleren
if [ $? -eq 0 ]; then
    echo -e "${GREEN}Verbinding succesvol beëindigd.${NC}"
else
    echo -e "${RED}Verbinding mislukt of beëindigd met een fout.${NC}"
    echo ""
    echo "Mogelijke oplossingen:"
    echo "1. Controleer of Tailscale draait: tailscale status"
    echo "2. Controleer of de Proxmox server online is en verbonden met Tailscale"
    echo "3. Controleer of SSH toegang is ingeschakeld op de Proxmox server"
    echo "4. Probeer: ssh root@proxmoxserver.tail0980fd.ts.net"
fi
