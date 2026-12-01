#!/usr/bin/env bash
# =============================================================================
#  Technocrats Inc. CTF Lab - Build the intern's "lost drive" (Flag 1)
#  Creates intern_drive.zip: the file handed to players at the start.
#
#  !! SPOILER WARNING !! Contains Flag 1 and the intern's credentials.
#
#  Usage (on Kali or any Linux machine with zip installed):
#     bash build_drive.sh
#  Output: ../player/intern_drive.zip
# =============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${SCRIPT_DIR}/../player"
WORK="$(mktemp -d)"
DRIVE="${WORK}/intern_drive"

FLAG1='T3CHNO{y0u_f0und_th3_l0st_dr1v3}'

mkdir -p "${DRIVE}/Documents" "${DRIVE}/.backup"

cat > "${DRIVE}/README_FIRST.txt" <<'EOF'
If found, please return to:
Jordan Miller - IT Intern, Technocrats Inc.
EOF

cat > "${DRIVE}/Documents/todo.txt" <<'EOF'
TODO
- finish Q3 numbers for Dave
- ask Dave to take me off the management group when I'm done
- cat food for my girl!!
- back up my logins somewhere safe (did this, check the backup folder)
EOF

cat > "${DRIVE}/Documents/onboarding_checklist.txt" <<'EOF'
Technocrats Inc. - Intern Onboarding
[x] Laptop issued
[x] SSH access to the internal server (technocrats-inc)
[x] Username: jmiller
[ ] Complete security awareness training   <-- still need to do this
EOF

# The mistake: plaintext credentials in a hidden folder
cat > "${DRIVE}/.backup/my_logins.txt" <<EOF
work server (ssh)
  user: jmiller
  pass: Techno2026!

${FLAG1}
EOF

mkdir -p "${OUT_DIR}"
( cd "${WORK}" && zip -qr "${OUT_DIR}/intern_drive.zip" intern_drive )
rm -rf "${WORK}"
echo "[+] Created ${OUT_DIR}/intern_drive.zip"
