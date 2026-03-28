# 🔒 Firewall Config - UFW

Script de configuração segura do firewall UFW para Linux.

## O que faz

- Bloqueia todo tráfego de entrada por padrão
- Libera HTTP (80) e HTTPS (443)
- SSH restrito à rede local (192.168.1.0/24)
- Bloqueia FTP (21)
- Bloqueia ping externo (ICMP)
- Aumenta nível de log para `medium`

## Como usar

```bash
sudo bash setup_firewall.sh
```

## Requisitos

- Linux com UFW instalado
- Acesso root/sudo
