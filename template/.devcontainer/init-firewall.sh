#!/usr/bin/env bash
# Bloqueia todo o tráfego de saída exceto HTTPS para os domínios abaixo.
# Fica em /usr/local/bin (root) para o agente não o poder alterar.
set -euo pipefail

ALLOWED="repo.maven.apache.org api.anthropic.com marketplace.visualstudio.com"

# Fecha primeiro: se algo falhar a seguir, a rede fica bloqueada.
iptables -P OUTPUT DROP
ip6tables -P OUTPUT DROP
iptables -F OUTPUT
ip6tables -F OUTPUT
iptables -A OUTPUT -o lo -j ACCEPT
ip6tables -A OUTPUT -o lo -j ACCEPT
iptables -A OUTPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

for dns in $(awk '/^nameserver [0-9.]+$/ {print $2}' /etc/resolv.conf); do
  iptables -A OUTPUT -p udp -d "$dns" --dport 53 -j ACCEPT
  iptables -A OUTPUT -p tcp -d "$dns" --dport 53 -j ACCEPT
done

# shortcut: os IPs são resolvidos só no arranque; se mudarem, correr o script outra vez
# ou passar a um proxy que filtre por domínio.
for domain in $ALLOWED; do
  ips=$(getent ahostsv4 "$domain" | awk '{print $1}' | sort -u)
  [ -n "$ips" ] || { echo "Falha a resolver $domain" >&2; exit 1; }
  for ip in $ips; do
    iptables -A OUTPUT -p tcp -d "$ip" --dport 443 -j ACCEPT
  done
done

# Para o resto falhar logo em vez de ficar à espera.
iptables -A OUTPUT -j REJECT
echo "Firewall ativa: só HTTPS para $ALLOWED"
