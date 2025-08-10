#! /bin/bash

set -e

print_help () {
    cat <<-EOF
Usage: $0 [OPTION[=VALUE]]...

Run a Denser Docker instance
OPTIONS:
<<<<<<< HEAD
  --image=IMAGE         Docker image to run (default: 'registry.gitlab.syncad.com/hive/denser:latest')
  --api-endpoint=URL    API endpoint to be used by the new instance (default: 'https://api.hive.blog')
  --images-endpoint=URL IMAGES endpoint to be used by the new instance (default: 'https://api.hive.blog')
  --port=PORT           Port to be exposed (default: 3000)
  --name=NAME           Container name to be used (default: denser)
  --detach              Run in detached mode 
  -?|--help             Display this help screen and exit
EOF
}

IMAGE=${IMAGE:-"registry.gitlab.syncad.com/hive/denser:latest"}
PORT=${PORT:-"3000"}
API_ENDPOINT=${API_ENDPOINT:-"https://api.hive.blog"}
IMAGES_ENDPOINT=${IMAGES_ENDPOINT:="https://images.hive.blog/"}
CONTAINER_NAME=${CONTAINER_NAME:-"denser"}
DETACH=${DETACH:-false}

=======
  --image=IMAGE                         Docker image to run (default: 'registry.gitlab.syncad.com/hive/denser:latest')
  --port=PORT                           Port to be exposed (default: 3000)
  --name=NAME                           Container name to be used (default: denser)
  --env-file=deployment.env             Obligatory path to a file containing environment variables to override i.e. deployment secrets
  --detach                              Run in detached mode 
  --help|-h|-?                          Display this help screen and exit
EOF
}

IMAGE_NAME=${IMAGE_NAME:-"registry.gitlab.syncad.com/hive/denser:latest"}
PORT=${PORT:-"3000"}
CONTAINER_NAME=${CONTAINER_NAME:-"denser"}
DETACH=${DETACH:-false}

CUSTOM_ENV_FILE=''

>>>>>>> c24b05d (Add my project files)
while [ $# -gt 0 ]; do
  case "$1" in
    --image=*)
        arg="${1#*=}"
<<<<<<< HEAD
        IMAGE="$arg"
        ;;
    --api-endpoint=*)
        arg="${1#*=}"
        API_ENDPOINT="$arg"
        ;;
    --images-endpoint=*)
        arg="${1#*=}"
        IMAGES_ENDPOINT="$arg"
=======
        IMAGE_NAME="$arg"
>>>>>>> c24b05d (Add my project files)
        ;;
    --port=*)
        arg="${1#*=}"
        PORT="$arg"
        ;;
    --name=*)
        arg="${1#*=}"
        CONTAINER_NAME="$arg"
        ;;
    --detach)
        DETACH=true
<<<<<<< HEAD
        ;;    
=======
        ;;
    --env-file=*)
        arg="${1#*=}"
        if [ -f "${arg}" ]; then
            CUSTOM_ENV_FILE="${arg}"
        else
            echo "ERROR: File '${arg}' not found"
            exit 2
        fi
        ;;
>>>>>>> c24b05d (Add my project files)
    --help|-?)
        print_help
        exit 0
        ;;
    *)
        echo "ERROR: '$1' is not a valid option/positional argument"
        echo
        print_help
        exit 2
        ;;
    esac
    shift
done

(docker ps -q --filter "name=$CONTAINER_NAME" | grep -q . && docker stop "$CONTAINER_NAME") || true

<<<<<<< HEAD
=======
docker container rm --force "$CONTAINER_NAME" || true

>>>>>>> c24b05d (Add my project files)
RUN_OPTIONS=(
    "--rm"
    "--publish" "$PORT:$PORT"
    "--env" "PORT=$PORT"
<<<<<<< HEAD
    "--env" "REACT_APP_API_ENDPOINT=$API_ENDPOINT"
    "--env" "REACT_APP_IMAGES_ENDPOINT=$IMAGES_ENDPOINT"
    "--name" "$CONTAINER_NAME"
)

=======
    "--name" "$CONTAINER_NAME"
)

if [ -n "${CUSTOM_ENV_FILE}" ]; then
    RUN_OPTIONS+=("-v" "${CUSTOM_ENV_FILE}:/app/apps/.env")
else
    echo "ERROR: Env file must be specified at command line using option: --env-file"
    exit 2
fi

>>>>>>> c24b05d (Add my project files)
if [[ "$DETACH" == "true" ]]; then
    RUN_OPTIONS+=("--detach")
fi

<<<<<<< HEAD
docker run "${RUN_OPTIONS[@]}" "$IMAGE"
# docker run --detach \
#   --rm \
#   --publish "$PORT:$PORT" \
#   --env PORT="$PORT" \
#   --env REACT_APP_API_ENDPOINT="$API_ENDPOINT" \
#   --name "$CONTAINER_NAME" \
#   "$IMAGE"
=======
docker run "${RUN_OPTIONS[@]}" "$IMAGE_NAME"
>>>>>>> c24b05d (Add my project files)
