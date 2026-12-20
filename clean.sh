#!/bin/bash

set -e
set -o pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INIT_ENV_SCRIPT="${SCRIPT_DIR}/bitbake-builds/yocto-assignments-wrynose/build/init-build-env"

case "${SCRIPT_DIR}" in
    /mnt/yocto-storage/*)
        if ! mountpoint -q /mnt/yocto-storage &&
           ! mountpoint -q "${SCRIPT_DIR}"; then
            echo "ERROR: Yocto storage or workspace is not mounted."
            exit 1
        fi
        ;;
esac

if [ ! -f "${INIT_ENV_SCRIPT}" ]; then
    echo "No initialized Yocto build environment."
    exit 0
fi

source "${INIT_ENV_SCRIPT}"

bitbake -c clean core-image-aesd aesdchar aesd-assignments

echo "Clean completed. Shared caches preserved."
