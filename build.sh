#!/usr/bin/env bash
# exit on error
set -o errexit

# Install PHP dependencies
composer install --no-dev --optimize-autoloader

# Install Node dependencies and build frontend
npm install
npm run build

# Run database migrations (optional: only if DB is ready)
# php artisan migrate --force
