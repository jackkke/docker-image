#!/bin/sh
set -eu

if [ "$#" -eq 0 ]; then
    set -- war
fi

task=$1
shift

case "$task" in
  war) set -- :pangu:pangu-webres:war "$@" ;;
  oem) set -- assemblePainting "$@" ;;
  ddl) set -- :pangu:compileDDL "$@" ;;
  *) exec gradle "$task" "$@" ;;
esac

if [ "${CLEAN:-true}" = "true" ]; then
    set -- clean "$@"
fi

if [ "${GRADLE_STACKTRACE:-true}" = "true" ]; then
    set -- --stacktrace "$@"
fi

if [ "${GRADLE_INFO:-false}" = "true" ]; then
    set -- --info "$@"
fi

if [ -n "${ARTIFACTORY_HOST:-}" ]; then
    set -- "$@" "-Partifactory_host=${ARTIFACTORY_HOST}"
fi

exec gradle "$@"
