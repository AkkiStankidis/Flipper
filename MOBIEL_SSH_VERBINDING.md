# 📱 Proxmox SSH Verbinding vanaf Mobiel (Android/iOS)

Je Proxmox server: **proxmoxserver.tail0980fd.ts.net**

## Vereisten

✅ Tailscale app geïnstalleerd en actief op je mobiel  
✅ Ingelogd op Tailscale  
✅ SSH client app geïnstalleerd

---

## 🔵 Voor Android

### Aanbevolen SSH Apps

#### 1. **Termux** (Gratis, Krachtig, Volledige terminal)
**Beste keuze voor gevorderde gebruikers**

📥 Download: [F-Droid](https://f-droid.org/packages/com.termux/) of [GitHub](https://github.com/termux/termux-app/releases)  
⚠️ **Let op:** Gebruik NIET de Google Play versie (verouderd)

**Gebruik:**
```bash
# Eerste keer: installeer OpenSSH
pkg install openssh

# Verbinden
ssh root@proxmoxserver.tail0980fd.ts.net
```

**SSH sleutel genereren (optioneel):**
```bash
# Genereer sleutel
ssh-keygen -t ed25519

# Kopieer naar Proxmox
ssh-copy-id root@proxmoxserver.tail0980fd.ts.net

# Nu kun je zonder wachtwoord inloggen
ssh root@proxmoxserver.tail0980fd.ts.net
```

#### 2. **ConnectBot** (Gratis, Simpel)
**Beste keuze voor beginners**

📥 Download: [Google Play Store](https://play.google.com/store/apps/details?id=org.connectbot)

**Stappen:**
1. Open ConnectBot
2. Typ onderaan: `root@proxmoxserver.tail0980fd.ts.net`
3. Druk op Enter
4. Accepteer de host key (eerste keer)
5. Voer je wachtwoord in
6. ✅ Je bent verbonden!

**Tips:**
- Lange druk op een verbinding → Bewerken → Voeg nickname toe
- Volume toetsen gebruiken als Ctrl/Alt
- Swipe naar links/rechts voor meerdere sessies

#### 3. **JuiceSSH** (Freemium, Gebruiksvriendelijk)

📥 Download: [Google Play Store](https://play.google.com/store/apps/details?id=com.sonelli.juicessh)

**Stappen:**
1. Open JuiceSSH
2. Tik op "Connections" → "+" (nieuw)
3. Vul in:
   - **Nickname**: Proxmox
   - **Type**: SSH
   - **Address**: proxmoxserver.tail0980fd.ts.net
   - **Username**: root
   - **Port**: 22
4. Tik op het vinkje ✓ om op te slaan
5. Tik op de verbinding om te connecteren
6. Voer je wachtwoord in
7. ✅ Je bent verbonden!

**Pro features** (betaald):
- Port forwarding
- Snippets (kant-en-klare commando's)
- Automatische reconnect

---

## 🍎 Voor iOS/iPadOS

### Aanbevolen SSH Apps

#### 1. **Termius** (Freemium, Cross-platform)
**Beste overall SSH client voor iOS**

📥 Download: [App Store](https://apps.apple.com/app/termius-ssh-client/id549039908)

**Stappen:**
1. Open Termius
2. Tik op "+" → "New Host"
3. Vul in:
   - **Alias**: Proxmox
   - **Hostname**: proxmoxserver.tail0980fd.ts.net
   - **Username**: root
   - **Password**: [je wachtwoord]
   - **Port**: 22
4. Tik op "Save"
5. Tik op de verbinding
6. ✅ Je bent verbonden!

**Gratis features:**
- Onbeperkte verbindingen
- Multiple tabs
- Snippets (basis)

**Premium features** (betaald):
- SSH sleutel sync tussen apparaten
- Port forwarding
- SFTP

#### 2. **Prompt** (Gratis, Open Source)

📥 Download: [App Store](https://apps.apple.com/app/prompt/id1594420480)

**Stappen:**
1. Open Prompt
2. Tik op "Add Host"
3. Vul in:
   - **Title**: Proxmox
   - **Hostname**: proxmoxserver.tail0980fd.ts.net
   - **User**: root
   - **Authentication**: Password
4. Tik op "Save"
5. Tik op de verbinding
6. Voer je wachtwoord in
7. ✅ Je bent verbonden!

**Voordelen:**
- Volledig gratis
- Open source
- Geen account nodig
- SSH sleutel ondersteuning

#### 3. **Blink Shell** (Betaald, Voor Pro's)

📥 Download: [App Store](https://apps.apple.com/app/blink-shell-build-code/id1594898306)  
💰 Eenmalige aankoop (~€20) of abonnement

**Gebruik:**
```bash
# Direct verbinden (net als terminal)
ssh root@proxmoxserver.tail0980fd.ts.net
```

**Voor wie:**
- Developers die veel SSH gebruiken
- Wie een echte terminal ervaring wil
- Ondersteuning voor Mosh (mobiel-geoptimaliseerd SSH)

---

## 🔐 SSH Sleutel Authenticatie op Mobiel

### Android (Termux)

```bash
# Genereer sleutel
ssh-keygen -t ed25519 -C "android-proxmox"

# Bekijk publieke sleutel
cat ~/.ssh/id_ed25519.pub

# Kopieer naar Proxmox (makkelijkste manier)
ssh-copy-id root@proxmoxserver.tail0980fd.ts.net

# Of handmatig: kopieer output van cat commando
# en plak op Proxmox in: /root/.ssh/authorized_keys
```

### iOS (Termius / Prompt)

**In Termius:**
1. Ga naar Settings → Keychain
2. Tik op "+" → "Generate new key"
3. Selecteer type: Ed25519 (aanbevolen)
4. Geef een naam: "Proxmox Key"
5. Tik op "Save"
6. Tik op de sleutel → "Copy Public Key"
7. Verbind met Proxmox en plak in:
   ```bash
   nano /root/.ssh/authorized_keys
   # Plak de publieke sleutel
   # Ctrl+X, Y, Enter om op te slaan
   ```
8. Bij je host settings, selecteer deze key voor authenticatie

**In Prompt:**
1. Settings → SSH Keys → "+"
2. "Generate new key pair"
3. Type: Ed25519
4. Label: "Proxmox"
5. Tap "Generate"
6. Tap on key → Share/Copy Public Key
7. Plak op Proxmox zoals hierboven

---

## 🛠️ Tailscale Specifieke Tips voor Mobiel

### Controleer Tailscale Status

**Android:**
1. Open Tailscale app
2. Kijk of je apparaat "Connected" is
3. Zoek "proxmoxserver" in de lijst
4. Status moet groen zijn ✅

**iOS:**
1. Open Tailscale app
2. Tik op "Machines"
3. Zoek "proxmoxserver"
4. Moet "Active" zijn ✅

### Tailscale Draait Niet?

**Android & iOS:**
1. Open Tailscale app
2. Tik op "Connect" knop
3. Accepteer VPN permissies (eerste keer)
4. Wacht tot status "Connected" is

### Proxmox Niet Zichtbaar?

1. Controleer of Proxmox online is
2. Check via web interface: open browser op mobiel
   ```
   https://proxmoxserver.tail0980fd.ts.net:8006
   ```
3. Als web interface werkt maar SSH niet:
   - SSH service is mogelijk gestopt op Proxmox
   - Log in via console en herstart: `systemctl restart ssh`

---

## 📋 Handige Proxmox Commando's voor Mobiel

```bash
# VM's bekijken
qm list

# Container lijst
pct list

# Systeem status
pvesh get /nodes/$(hostname)/status

# Disk gebruik
df -h

# Geheugen status
free -h

# Uptime
uptime

# Logs bekijken (laatste 20 regels)
tail -20 /var/log/syslog

# Specieke VM starten
qm start 100

# VM stoppen
qm stop 100

# Container starten
pct start 100
```

---

## ⚙️ Tips voor Mobiel SSH Gebruik

### Toetsenbord Shortcuts

**Android (meeste apps):**
- Volume Up/Down = Page Up/Down
- Volume Up + Q/W/E = Tab/Ctrl/Esc
- Lange druk = Extra toetsen menu

**iOS:**
- Swipe omhoog vanaf onderkant toetsenbord = Extra toetsen
- Lange druk op bepaalde toetsen voor speciale karakters

### Screen Sessions (Handig voor Mobiel!)

Als je verbinding verliest, draai je commando's in een screen sessie:

```bash
# Start screen
screen

# Doe je werk...

# Detach met: Ctrl+A, dan D
# (je sessie blijft draaien)

# Later weer verbinden
screen -r

# Alle sessies bekijken
screen -ls
```

### Makkelijk Copy/Paste

**Android:**
- Lange druk in terminal → Selecteer → Copy
- Plakken: meestal volume toets menu

**iOS:**
- Tap & hold → Select → Copy
- Paste: tap & hold → Paste

---

## 🌐 Proxmox Web Interface vanaf Mobiel

Je kunt ook de Proxmox web interface gebruiken op je mobiel:

```
https://proxmoxserver.tail0980fd.ts.net:8006
```

**Tips:**
- Gebruik Chrome/Safari (Firefox kan traag zijn)
- Roteer naar landscape voor meer ruimte
- In-app console werkt ook (noVNC)
- Gebruik "Desktop site" mode voor betere weergave

---

## 🔒 Beveiligingstips voor Mobiel

1. **Gebruik SSH sleutels** - Veiliger dan wachtwoorden
2. **Screen lock** - Zet timeout op je telefoon
3. **Auto-lock SSH app** - Als beschikbaar, schakel in
4. **Geen root login** - Overweeg normale user + sudo
5. **Tailscale ACLs** - Beperk toegang via Tailscale dashboard
6. **Disconnect Tailscale** - Als je het niet gebruikt

---

## 🆘 Troubleshooting

### "Connection timeout"
- Controleer Tailscale app (moet connected zijn)
- Test met ping app of browser naar web interface
- Herstart Tailscale app

### "Connection refused"
- SSH service draait mogelijk niet
- Log in via web interface → Shell en check: `systemctl status ssh`

### "Host key verification failed"
- Proxmox is mogelijk herïnstalleerd
- Verwijder oude key in SSH app settings
- Of gebruik andere SSH app tijdelijk

### "Permission denied"
- Check username (moet `root` zijn)
- Check wachtwoord (hoofdlettergevoelig!)
- Als je SSH key gebruikt, check of die goed geïnstalleerd is

### Toetsenbord Problemen
- Gebruik externe Bluetooth toetsenbord
- Probeer andere SSH app (andere toetsenbord opties)
- Zoek in app settings naar "keyboard shortcuts"

---

## 🎯 Quick Setup Checklist

- [ ] Tailscale app geïnstalleerd en connected
- [ ] `proxmoxserver` zichtbaar in Tailscale lijst
- [ ] SSH client app geïnstalleerd (Termux/JuiceSSH/Termius/Prompt)
- [ ] Verbinding aangemaakt met hostname: `proxmoxserver.tail0980fd.ts.net`
- [ ] Username ingesteld op: `root`
- [ ] Wachtwoord of SSH key geconfigureerd
- [ ] Test verbinding
- [ ] (Optioneel) SSH sleutel opgezet voor wachtwoordloos inloggen

---

Succes met je mobiele Proxmox beheer! 🚀📱
