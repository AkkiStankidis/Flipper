# 🚀 Snel Verbinden met Proxmox via Tailscale

## De Simpelste Manier

Open een terminal op je **lokale computer** en voer uit:

```bash
ssh root@proxmoxserver.tail0980fd.ts.net
```

✅ Dat is alles!

---

## Vereisten

1. ✅ Tailscale moet draaien op je computer
2. ✅ Je moet ingelogd zijn op Tailscale
3. ✅ Je Proxmox server moet online zijn

### Check Tailscale Status

```bash
tailscale status
```

Als je `proxmoxserver` in de lijst ziet, ben je klaar om te verbinden!

---

## Eerste Keer Verbinden

1. Voer het SSH commando uit:
   ```bash
   ssh root@proxmoxserver.tail0980fd.ts.net
   ```

2. Je ziet mogelijk een waarschuwing over de host key - typ `yes` en druk op Enter

3. Voer je Proxmox root wachtwoord in

4. Je bent nu verbonden! 🎉

---

## Zonder Wachtwoord Inloggen (Aanbevolen)

### Eenmalige Setup

```bash
# 1. Genereer SSH sleutel (als je die nog niet hebt)
ssh-keygen -t ed25519 -C "proxmox"

# 2. Kopieer de sleutel naar Proxmox
ssh-copy-id root@proxmoxserver.tail0980fd.ts.net

# 3. Test de verbinding (nu zonder wachtwoord!)
ssh root@proxmoxserver.tail0980fd.ts.net
```

---

## Nog Sneller: Gebruik een Alias

Voeg dit toe aan `~/.ssh/config`:

```
Host proxmox
    HostName proxmoxserver.tail0980fd.ts.net
    User root
```

Nu kun je verbinden met gewoon:
```bash
ssh proxmox
```

---

## ⚠️ Let Op

Deze Cloud Agent omgeving heeft **geen toegang** tot je Tailscale netwerk.  
Je moet het SSH commando uitvoeren op je **eigen computer** die wel verbonden is met Tailscale.

---

## 📖 Meer Info

Zie `TAILSCALE_PROXMOX_VERBINDING.md` voor uitgebreide instructies, troubleshooting en handige tips.

---

## 🆘 Hulp Nodig?

**Kan de server niet bereiken?**
```bash
ping proxmoxserver.tail0980fd.ts.net
tailscale status
```

**Tailscale draait niet?**
```bash
sudo tailscale up
```

**Wachtwoord vergeten?**  
Reset via de Proxmox console (fysieke toegang of via je hypervisor).
