#!/bin/bash
set -e

python manage.py migrate --noinput
python manage.py collectstatic --noinput
gunicorn telusko1.wsgi:application --bind 0.0.0.0:${PORT:-8000}
