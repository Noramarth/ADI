#!/usr/bin/env bash
set -euo pipefail
umask 077
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
cd "$ROOT"
if ! command -v codex >/dev/null 2>&1; then
  echo 'STOP: codex CLI nu este instalat sau nu este in PATH.' >&2; exit 2
fi
if ! codex exec --help 2>&1 | grep -q -- '--ignore-user-config'; then
  echo 'STOP: versiunea Codex nu suporta --ignore-user-config; verifica instalarea, nu eliminam mecanismele de protectie fara review.' >&2; exit 3
fi
python3 tools/validate_package.py
OUTPUT='reports/P0_ARCHITECTURE_FREEZE_AUDIT.md'
if [ -e "$OUTPUT" ]; then
  echo "STOP: raportul exista deja: $OUTPUT; nu-l suprascriu." >&2; exit 3
fi
printf '\nAVERTISMENT: aceasta comanda porneste un apel REAL Codex.\n'
printf 'Citeste in ChatGPT Settings > Usage cota si creditele.\n'
printf 'Daca ai sold de credite platite sau reincarcare automata si nu poti confirma blocarea consumului lor, OPRESTE AICI.\n'
printf 'Ruleaza doar sub supraveghere, fara API keys.\n\n'
read -r -p 'Confirma ca ai verificat si ca NU exista risc de consum platit (scrie VERIFICAT): ' RESPONSE
if [ "$RESPONSE" != 'VERIFICAT' ]; then echo 'STOP: confirmarea nu a fost oferita.' >&2; exit 3; fi
TMP="$(mktemp "$ROOT/reports/.P0_AUDIT.XXXXXX")"
trap 'rm -f -- "$TMP"' EXIT
# Do not pass API keys, provider overrides or user-configured MCP; prompt stays read-only.
if env -u OPENAI_API_KEY -u CODEX_API_KEY -u CODEX_ACCESS_TOKEN -u OPENAI_BASE_URL -u CODEX_BASE_URL -u CODEX_OVERRIDE_API_BASE_URL -u OPENAI_FEDERATION_RULE_ID -u OPENAI_IDENTITY_TOKEN_FILE -u OPENAI_WORKLOAD_IDENTITY_CONTEXT -u MODEL_PROVIDER \
     codex exec --ignore-user-config --sandbox read-only -c 'approval_policy="never"' - \
     < prompts/P0_ARCHITECTURE_FREEZE_AUDIT.md | tee "$TMP"; then
  if [ ! -s "$TMP" ]; then echo 'STOP: Codex nu a returnat un raport.' >&2; exit 4; fi
  mv -- "$TMP" "$OUTPUT"
  trap - EXIT
  printf '\nRaport salvat: %s/%s\n' "$ROOT" "$OUTPUT"
else
  echo 'Codex a esuat. Nu inregistrez raport gol ca succes.' >&2; exit 4
fi
