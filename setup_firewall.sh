#!/bin/bash
# ============================================
# Script de Configuração de Firewall (UFW)
# Autor: Wesley
# ============================================

set -e

echo "🔒 Configurando Firewall UFW..."

# Habilitar UFW
ufw --force enable

# Políticas padrão
ufw default deny incoming
ufw default allow outgoing
ufw default deny routed

# Regras de acesso
ufw allow from 192.168.1.0/24 to any port 22 proto tcp  # SSH apenas rede local
ufw allow 80/tcp                                          # HTTP
ufw allow 443/tcp                                         # HTTPS
ufw deny 21/tcp                                           # Bloquear FTP

# Nível de log
ufw logging medium

# Bloquear ping externo
sed -i 's/-A ufw-before-input -p icmp --icmp-type echo-request -j ACCEPT/-A ufw-before-input -p icmp --icmp-type echo-request -j DROP/' /etc/ufw/before.rules

# Recarregar
ufw reload

echo "✅ Firewall configurado com sucesso!"
ufw status verbose
