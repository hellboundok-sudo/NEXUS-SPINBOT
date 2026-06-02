#!/usr/bin/env sh
##############################################################################
# Gradle start up script for UN*X
##############################################################################

set -e

DIRNAME="$(dirname "$0")"
LIBDIR="$DIRNAME/gradle/wrapper"

GRADLE_HOME=""
APP_NAME="Gradle"

usage() {
  echo "Usage: $0 [options] [--] [args...]"
  echo "  -h, --help    Print this help message"
  exit 0
}

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help)
      usage
      ;;
    --)
      shift
      break
      ;;
    *)
      break
      ;;
  esac
  shift
done

CLASSPATH="$LIBDIR/gradle-wrapper.jar"

if [ ! -f "$CLASSPATH" ]; then
  echo "ERROR: Could not find gradle wrapper jar at $CLASSPATH"
  exit 1
fi

JAVA_CMD="java"
exec "$JAVA_CMD" -classpath "$CLASSPATH" org.gradle.wrapper.GradleWrapperMain "$@"
