#!/bin/bash
set -e

if command -v uv >/dev/null 2>&1; then
  uv venv /tmp/venv
  uv pip install --python /tmp/venv/bin/python -r requirements.txt
else
  python3 -m venv /tmp/venv
  /tmp/venv/bin/pip install -r requirements.txt
fi

/tmp/venv/bin/python manage.py collectstatic --noinput --clear
