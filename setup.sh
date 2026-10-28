# Creates Python 3.11 virtualenv installs dependencies.
# Usage IN BASH: ./setup.sh   (then: source .venv/bin/activate)
# AI used to make script:
set -euo pipefail
cd "$(dirname "$0")"

PY=$(command -v python3.11 || true)
if [ -z "$PY" ]; then
  echo "python3.11 not found. Install it first (macOS: brew install python@3.11)." >&2
  exit 1
fi

if [ -d .venv ] && ! .venv/bin/python --version 2>&1 | grep -q "3\.11"; then
  echo "Existing .venv is not Python 3.11; recreating."
  rm -rf .venv
fi
[ -d .venv ] || "$PY" -m venv .venv

.venv/bin/python -m pip install --upgrade pip
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python -m ipykernel install --user --name sc4002 --display-name "Python 3.11 (sc4002)"
echo "Done. Activate with: source .venv/bin/activate, then pick the 'Python 3.11 (sc4002)' kernel."
