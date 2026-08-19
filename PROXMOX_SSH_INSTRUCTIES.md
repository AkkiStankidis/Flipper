# Proxmox SSH Verbinding - Instructies

## Snelle Start

### Stap 1: Configureer het verbindingsscript

Bewerk het `connect-proxmox.sh` bestand:

```bash
nano connect-proxmox.sh
```

Pas de volgende variabelen aan:
- `PROXMOX_IP`: Het IP-adres van je Proxmox server (bijvoorbeeld: 192.168.1.100)
- `PROXMOX_USER`: De gebruikersnaam (meestal `root`)
- `PROXMOX_PORT`: De SSH poort (meestal `22`)

### Stap 2: Maak het script uitvoerbaar

```bash
chmod +x connect-proxmox.sh
```

### Stap 3: Voer het script uit

```bash
./connect-proxmox.sh
```

---

## Alternatieve Methode: Directe SSH Verbinding

Je kunt ook direct verbinden zonder het script:

```bash
ssh root@JE_PROXMOX_IP
```

Of met een specifieke poort:

```bash
ssh -p 22 root@JE_PROXMOX_IP
```

---

## SSH Sleutel Authenticatie (Aanbevolen)

Voor veiligere verbindingen zonder wachtwoord:

### 1. Genereer een SSH sleutel (als je die nog niet hebt)

```bash
ssh-keygen -t ed25519 -C "proxmox-toegang"
```

Druk op Enter om de standaard locatie te accepteren.

### 2. Kopieer de sleutel naar je Proxmox server

```bash
ssh-copy-id root@JE_PROXMOX_IP
```

Je wordt gevraagd om je wachtwoord in te voeren. Na het kopiëren kun je verbinden zonder wachtwoord.

### 3. Test de verbinding

```bash
ssh root@JE_PROXMOX_IP
```

---

## Proxmox Server Informatie Vinden

Als je niet zeker bent van het IP-adres van je Proxmox server:

### Op de Proxmox server zelf (console):

```bash
ip addr show
```

Of:

```bash
hostname -I
```

### Vanuit de Proxmox Web Interface:

De Proxmox web interface draait standaard op:
- `https://JE_SERVER_IP:8006`

---

## Veelvoorkomende Problemen

### "Connection refused"

- Controleer of SSH service draait op Proxmox:
  ```bash
  systemctl status ssh
  ```
- Controleer of de juiste poort wordt gebruikt

### "Permission denied"

- Controleer of de gebruikersnaam correct is
- Controleer of SSH toegang is toegestaan voor deze gebruiker
- Voor root login: controleer `/etc/ssh/sshd_config` op Proxmox:
  ```
  PermitRootLogin yes
  ```

### "Host key verification failed"

- Als je Proxmox opnieuw hebt geïnstalleerd:
  ```bash
  ssh-keygen -R JE_PROXMOX_IP
  ```

### Firewall blokkeert verbinding

Op je Proxmox server:
```bash
# Controleer firewall status
pve-firewall status

# Of met ufw:
ufw status

# Zorg ervoor dat poort 22 open is
ufw allow 22/tcp
```

---

## SSH Configuratie voor Gemakkelijke Toegang

Maak een SSH config bestand voor snelle toegang:

```bash
nano ~/.ssh/config
```

Voeg toe:

```
Host proxmox
    HostName JE_PROXMOX_IP
    User root
    Port 22
    IdentityFile ~/.ssh/id_ed25519
```

Nu kun je simpelweg verbinden met:

```bash
ssh proxmox
```

---

## Beveiliging Tips

1. **Gebruik SSH sleutels** in plaats van wachtwoorden
2. **Wijzig de standaard SSH poort** (poort 22) naar een andere poort
3. **Schakel root login uit** en gebruik een andere gebruiker met sudo rechten
4. **Installeer fail2ban** om brute-force aanvallen te voorkomen
5. **Gebruik een firewall** en sta alleen vertrouwde IP's toe

---

## Nuttige Proxmox SSH Commando's

Eenmaal verbonden met je Proxmox server:

```bash
# Toon alle VMs en containers
pvesh get /cluster/resources --type vm

# Toon Proxmox versie
pveversion

# Toon systeem status
pvesh get /nodes/$(hostname)/status

# Toon disk gebruik
df -h

# Toon geheugen gebruik
free -h

# Toon running VMs
qm list

# Toon running containers
pct list
```

---

## Extra Hulp Nodig?

Als je specifieke vragen hebt over je Proxmox configuratie, vertel me dan:
- Het IP-adres van je Proxmox server (of als je dit niet weet)
- Of je toegang hebt tot de fysieke server of console
- Welke foutmeldingen je ziet bij het verbinden
