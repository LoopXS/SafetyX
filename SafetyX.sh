#!/usr/bin/env bash
# Install SafetyX into the current Python environment.
set -euo pipefail

cd "$(dirname "$0")"

cat <<'BANNER'
   ______      __  __               _  __
  / ____/_  __/ /_/ /_  ____  ____ | |/ /
 / /   / / / / __/ __ \/ __ \/ __ \|   /
/ /___/ /_/ / /_/ / / / /_/ / / / /   |
\____/\__, /\__/_/ /_/\____/_/ /_/_/|_|
     /____/
        CythonX SafetyX Installation
BANNER

PYTHON="${PYTHON:-python3}"

"$PYTHON" -m pip install --upgrade pip
"$PYTHON" -m pip install --upgrade .

"$PYTHON" -W error::SyntaxWarning -c "import safety.tools; print('SafetyX installed successfully')"
