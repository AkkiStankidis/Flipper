# 📱 Snelstart: Proxmox SSH vanaf je Mobiel

## Server Details
- **Hostname**: `proxmoxserver.tail0980fd.ts.net`
- **Username**: `root`
- **Poort**: `22`

---

## 🤖 Android - Supersnel

### Optie 1: Termux (Beste)
1. Download Termux van [F-Droid](https://f-droid.org/packages/com.termux/)
2. Open Termux
3. Typ:
   ```bash
   pkg install openssh
   ssh root@proxmoxserver.tail0980fd.ts.net
   ```
4. Voer wachtwoord in
5. ✅ Klaar!

### Optie 2: ConnectBot (Makkelijkst)
1. Download [ConnectBot](https://play.google.com/store/apps/details?id=org.connectbot) uit Play Store
2. Typ onderaan: `root@proxmoxserver.tail0980fd.ts.net`
3. Druk Enter
4. Voer wachtwoord in
5. ✅ Klaar!

---

## 🍎 iOS/iPad - Supersnel

### Optie 1: Termius (Beste)
1. Download [Termius](https://apps.apple.com/app/termius-ssh-client/id549039908) uit App Store
2. Open app → "+" → "New Host"
3. Vul in:
   - Alias: **Proxmox**
   - Hostname: **proxmoxserver.tail0980fd.ts.net**
   - Username: **root**
   - Password: [je wachtwoord]
4. Save → Tap verbinding
5. ✅ Klaar!

### Optie 2: Prompt (Gratis)
1. Download [Prompt](https://apps.apple.com/app/prompt/id1594420480) uit App Store
2. "Add Host"
3. Vul in:
   - Title: **Proxmox**
   - Hostname: **proxmoxserver.tail0980fd.ts.net**
   - User: **root**
4. Save → Tap verbinding
5. ✅ Klaar!

---

## ⚠️ Checklist Voordat Je Begint

- [ ] Tailscale app draait en is "Connected"
- [ ] `proxmoxserver` is groen/actief in Tailscale lijst
- [ ] SSH app geïnstalleerd

**Tailscale niet connected?**
→ Open Tailscale app → Tap "Connect"

---

## 🔍 Werkt het Niet?

### Test in Browser
Open op je mobiel:
```
https://proxmoxserver.tail0980fd.ts.net:8006
```

Als dit werkt maar SSH niet:
→ Proxmox SSH service is mogelijk gestopt
→ Log in via web interface en herstart SSH

---

## 📖 Meer Info?

Zie `MOBIEL_SSH_VERBINDING.md` voor:
- Uitgebreide app reviews
- SSH sleutel setup
- Troubleshooting
- Handige commando's
- Pro tips

---

**Let op:** Deze scripts werken alleen op apparaten waar Tailscale actief is! 📱✅
