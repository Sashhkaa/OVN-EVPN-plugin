#!/bin/sh
set -e

if ! command -v libtoolize >/dev/null 2>&1 &&
   command -v glibtoolize >/dev/null 2>&1; then
    export LIBTOOLIZE=glibtoolize
fi
autoreconf --install --force
