# TF_VAR_role_id="$(pass vault/proxlab/role_id)" && \
# TF_VAR_secret_id="$(pass vault/proxlab/secret_id)" && \
# TF_VAR_vault_addr="$(pass vault/lab/VAULT_ADDR)"

# export TF_VAR_role_id
# export TF_VAR_secret_id
# export TF_VAR_vault_addr

# alias lload='while IFS=':' read -r e k v; do eval "export $e=\"\$(vault kv get -field=$k $v)\""; done < .env'

# EXAMPLE: vault kv put -mount=lab server/monv2/vars loki_host="loki"
# lload_template_vars() {
#   local envfile="$1"
#   local json="{"
#   local first=1
#   while IFS=':' read -r e k v; do
#     [ -z "$k" ] && continue
#     e="${e#TF_VAR_}"
#     val=$(vault kv get -field="$k" "$v")
#     val=${val//\\/\\\\}
#     val=${val//\"/\\\"}
#     if [ $first -eq 1 ]; then first=0; else json+=","; fi
#     json+="\"$e\":\"$val\""
#   done < "$envfile"
#   json+="}"
#   echo "$json"
#   export TF_VAR_template_env_vars="$json"
# }

# Ne pas mettre de `set -e` ici : en mode source, ça modifierait le shell de l'appelant.

# Affiche le JSON sur stdout
lload_template_vars() {
  local envfile="${1:?usage: lload_template_vars <envfile>}"
  local json="{}" e k v val

  while IFS=':' read -r e k v; do
    [ -z "$k" ] && continue
    e="${e#TF_VAR_}"
    val="$(vault kv get -field="$k" "$v")" || return 1
    json="$(jq -c --arg k "$e" --arg v "$val" '. + {($k): $v}' <<< "$json")" || return 1
  done < "$envfile"

  printf '%s\n' "$json"
}

# Exporte TF_VAR_template_env_vars dans le shell courant
lload_export_template_vars() {
  local out
  out="$(lload_template_vars "$@")" || return 1
  export TF_VAR_template_env_vars="$out"
}

# Exécuté directement (pas sourcé) : affiche le JSON
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  lload_template_vars "$@"
fi