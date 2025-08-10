#!/bin/sh

set -e

<<<<<<< HEAD
react-env
=======
# point default .env file
ln -sf "${APP_ENV_FILE_PATH:-"/app/apps/.env"}" /app${TURBO_APP_PATH}/.env

echo "Setting environment..."
DIR=$(pwd)
cd ".${TURBO_APP_PATH}"
react-env
cd "$DIR"
>>>>>>> c24b05d (Add my project files)

echo "Running app..."
exec "$@"
