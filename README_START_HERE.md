# START HERE — ADI P0 (Ubuntu 24.04 / XFCE)

**Scopul acestui pachet:** creează numai un repository ADI nou și execută (opțional, după verificarea creditelor) un audit Codex read-only. Nu instalează Gas City, nu clonează fork-ul și nu pornește cod agentic unattended.

## 1. Copiază pachetul

Descarcă `ADI_START_HERE_P0_v1.zip` și alege explicit ca destinație `~/Downloads`. Dacă directorul nu există, creează-l înainte cu `mkdir -p ~/Downloads`.

```bash
cd ~/Downloads
unzip -t ADI_START_HERE_P0_v1.zip
unzip -q ADI_START_HERE_P0_v1.zip
```

## 2. Pregătește repository-ul local

```bash
bash ~/Downloads/ADI_START_HERE_P0/bootstrap.sh
cd ~/projects/adi
git status -sb
python3 tools/validate_package.py
```

Scriptul nu suprascrie un director existent. Ținta trebuie să fie ext4/xfs/btrfs/zfs local, nu NTFS/FUSE/NAS. Dacă oprește la filesystem, află-l cu `findmnt -T ~/projects -no TARGET,SOURCE,FSTYPE,OPTIONS` și alege altă țintă prin `ADI_PROJECT_ROOT=/cale/pe/ext4 bash .../bootstrap.sh`. Nu șterge alte directoare pentru a face loc.

Dacă Git nu are identity configurat, setează `git config user.name` și `git config user.email` doar pentru acest repo, apoi creează commitul inițial.

## 3. Verifică Codex

```bash
command -v codex
codex --version
codex login status
```

Dacă nu este instalat, folosește instalatorul oficial OpenAI numai după verificarea sursei `https://chatgpt.com/codex/install.sh`; recomandările curente: https://learn.chatgpt.com/docs/cli. Nu înlocui loginul ChatGPT cu chei API.

**IMPORTANT — costuri:** în ChatGPT → Settings → Usage verifică dreptul inclus, soldul creditelor și reîncărcarea automată. O instrucțiune text „nu cheltui credite” NU poate bloca facturarea. Dacă există credite plătite utilizabile și nu ai un control efectiv care să prevină consumul lor, nu rula încă Codex. Scriptul te solicită să confirmi verificarea, dar această confirmare nu este mecanismul de protecție a furnizorului.

## 4. Execută un singur audit read-only

```bash
cd ~/projects/adi
./run_p0_audit.sh
```

Promptul exact transmis este în `prompts/P0_ARCHITECTURE_FREEZE_AUDIT.md`. Raportul este scris în `reports/P0_ARCHITECTURE_FREEZE_AUDIT.md` numai dacă execuția Codex s-a terminat cu succes.

## 5. Citește raportul înainte de P1

```bash
cd ~/projects/adi
less reports/P0_ARCHITECTURE_FREEZE_AUDIT.md
git diff --stat
git status -sb
```

Raportul conține problemele de documentație, statusurile normative, analiza W001–W005 și gate-ul exact pentru P1. Auditul nu îți permite să sari peste RoT, izolarea Linux, certificarea pilotului ori cost controls.

## Următorul pas

După examinarea raportului P0, se pregătește **P1 Controlled Fork**, apoi se construiesc harnessul independent, protecțiile și GUI mock. Nu rula `codex --yolo`, `--dangerously-bypass-approvals-and-sandbox`, `--sandbox danger-full-access` și nu iniția cod unattended asupra altor proiecte.

## Fișierele principale

- `docs/adi/`: documentația Markdown originală, DAG JSON, CSV și manifest.
- `AGENTS.md`: instrucțiuni locale minime pentru auditul P0.
- `prompts/P0_ARCHITECTURE_FREEZE_AUDIT.md`: promptul exact pentru Codex.
- `tools/validate_package.py`: verificator offline, determinist.
- `run_p0_audit.sh`: wrapperul pentru Codex read-only.

**Avertizare:** au fost observate urme de markup TeX în conversia Markdown. Sunt constatări de audit, nu justificări pentru modificări automate de contract.
