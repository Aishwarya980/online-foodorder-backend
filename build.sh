#!/usr/bin/env bash
# Exit on error
set -o errexit

# Install dependencies
pip install -r requirements.txt

python manage.py migrate
python manage.py init_admin
# Collect static files
python manage.py collectstatic --noinput
