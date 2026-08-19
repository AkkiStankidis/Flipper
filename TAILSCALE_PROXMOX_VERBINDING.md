# Proxmox via Tailscale SSH Verbinding

Je Proxmox server is bereikbaar via Tailscale op: **proxmoxserver.tail0980fd.ts.net**

## 🚀 Snelste Manier om te Verbinden

Open een terminal op je **lokale computer** (niet in deze Cloud Agent) en voer uit:

```bash
ssh root@proxmoxserver.tail0980fd.ts.net
```

Dat is alles! Je wordt gevraagd om het wachtwoord in te voeren.

---

## ⚠️ Belangrijke Opmerking

Deze Cloud Agent omgeving heeft **geen toegang tot je Tailscale netwerk**. Je moet vanaf je eigen computer verbinden die wel verbonden is met Tailscale.

---

## 📋 Vereisten op Je Lokale Computer

### 1. Tailscale moet geïnstalleerd en actief zijn

Controleer de status:
```bash
tailscale status
```

Als Tailscale niet draait, start het dan:

**macOS/Linux:**
```bash
sudo tailscale up
```

**Windows:**
Start de Tailscale applicatie vanuit het Start menu.

### 2. Je moet ingelogd zijn op Tailscale

Als je niet ingelogd bent:
```bash
tailscale login
```

### 3. Controleer of je de Proxmox server kunt bereiken

```bash
ping proxmoxserver.tail0980fd.ts.net
```

Je zou een response moeten zien zoals:
```
PING proxmoxserver.tail0980fd.ts.net (100.x.x.x): 56 data bytes
64 bytes from 100.x.x.x: icmp_seq=0 ttl=64 time=5.123 ms
```

---

## 🔐 SSH Sleutel Authenticatie (Aanbevolen)

Voor veiligere toegang zonder telkens een wachtwoord in te typen:

### Stap 1: Genereer een SSH sleutel (als je die nog niet hebt)

```bash
ssh-keygen -t ed25519 -C "proxmox-tailscale"
```

Druk gewoon op Enter voor de standaard locatie en kies optioneel een wachtwoord.

### Stap 2: Kopieer de sleutel naar je Proxmox server

```bash
ssh-copy-id root@proxmoxserver.tail0980fd.ts.net
```

Je wordt gevraagd om je Proxmox wachtwoord in te voeren.

### Stap 3: Test de verbinding

```bash
ssh root@proxmoxserver.tail0980fd.ts.net
```

Je zou nu zonder wachtwoord moeten kunnen inloggen! 🎉

---

## 🛠️ Gebruik het Meegeleverde Script

Als je het interactieve script wilt gebruiken:

### Op je lokale computer:

1. Kopieer het script naar je computer:
   - Download `connect-proxmox.sh` uit deze repository

2. Maak het uitvoerbaar:
   ```bash
   chmod +x connect-proxmox.sh
   ```

3. Voer het uit:
   ```bash
   ./connect-proxmox.sh
   ```

---

## 📝 SSH Config voor Snelle Toegang

Maak verbinden nog makkelijker met een SSH config:

```bash
nano ~/.ssh/config
```

Voeg toe:

```
Host proxmox
    HostName proxmoxserver.tail0980fd.ts.net
    User root
    Port 22
    ServerAliveInterval 60
    ServerAliveCountMax 3
```

Bewaar het bestand (Ctrl+X, dan Y, dan Enter).

Nu kun je simpelweg verbinden met:
```bash
ssh proxmox
```

Super handig! 😎

---

## 🔍 Troubleshooting

### "Name or service not known"

**Probleem:** DNS kan de Tailscale hostname niet oplossen.

**Oplossing:**
1. Controleer of Tailscale draait: `tailscale status`
2. Herstart Tailscale: `sudo tailscale down && sudo tailscale up`
3. Controleer je Tailscale DNS instellingen

### "Connection refused"

**Probleem:** SSH service draait niet of is niet toegankelijk.

**Oplossing:**
1. Log in op de Proxmox web interface: `https://proxmoxserver.tail0980fd.ts.net:8006`
2. Open de console van de server
3. Controleer SSH status: `systemctl status ssh`
4. Als SSH niet draait: `systemctl start ssh && systemctl enable ssh`

### "Permission denied"

**Probleem:** Verkeerde gebruikersnaam of wachtwoord.

**Oplossing:**
1. Zorg dat je de juiste gebruikersnaam gebruikt (meestal `root`)
2. Reset het wachtwoord via de Proxmox console als nodig
3. Controleer of root SSH login is toegestaan in `/etc/ssh/sshd_config`

### "Connection timeout"

**Probleem:** Proxmox server is niet bereikbaar via Tailscale.

**Oplossing:**
1. Controleer of de Proxmox server online is
2. Controleer of Tailscale draait op de Proxmox server: log in via console
3. Op Proxmox: `tailscale status` - moet "online" tonen
4. Herstart Tailscale op Proxmox indien nodig

---

## 💡 Handige Tailscale Commando's

```bash
# Status bekijken
tailscale status

# Lijst van alle apparaten in je netwerk
tailscale status --json | jq -r '.Peer[] | "\(.HostName) - \(.TailscaleIPs[])"'

# IP-adres van je Proxmox server via Tailscale
tailscale status | grep proxmoxserver

# Ping testen
tailscale ping proxmoxserver.tail0980fd.ts.net

# Verbinding logs bekijken (Linux/macOS)
sudo journalctl -u tailscaled -f
```

---

## 🎯 Voordelen van Tailscale voor Proxmox

✅ **Veilige verbinding** - End-to-end encrypted  
✅ **Geen port forwarding nodig** - Werkt achter NAT  
✅ **Toegang vanaf overal** - Zolang beide apparaten online zijn  
✅ **Geen publiek IP nodig** - Werkt via Tailscale's netwerk  
✅ **Zero-trust netwerk** - Alleen geautoriseerde apparaten  

---

## 📚 Extra Resources

- [Tailscale Documentatie](https://tailscale.com/kb/)
- [Proxmox SSH Documentatie](https://pve.proxmox.com/wiki/SSH)
- [SSH Best Practices](https://www.ssh.com/academy/ssh/command)

---

## ⚡ Quick Reference

```bash
# Direct verbinden
ssh root@proxmoxserver.tail0980fd.ts.net

# Met SSH sleutel
ssh -i ~/.ssh/id_ed25519 root@proxmoxserver.tail0980fd.ts.net

# Bestand kopiëren NAAR Proxmox
scp bestand.txt root@proxmoxserver.tail0980fd.ts.net:/root/

# Bestand kopiëren VAN Proxmox
scp root@proxmoxserver.tail0980fd.ts.net:/root/bestand.txt ./

# Directory kopiëren (recursief)
scp -r mijnmap root@proxmoxserver.tail0980fd.ts.net:/root/

# SSH tunnel maken (bijvoorbeeld voor web interface)
ssh -L 8006:localhost:8006 root@proxmoxserver.tail0980fd.ts.net
# Nu bereikbaar op: https://localhost:8006
```

---

Succes met je Proxmox server! 🚀
