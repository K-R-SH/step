#!/usr/bin/env bash
# Starts the current (Tomcat + Guice) Step server for the baseline, from the built WAR.
# Usage: server/start-baseline.sh <step-repo-root> <data-home> [java-home]
#   <data-home> must contain .sword/ (module bundle) and .jsword/ (JSword home), see README.
# The server runs in the foreground on port 8989. Stop it with Ctrl-C.
set -euo pipefail
repo=$(cd "$1" && pwd); home=$(cd "$2" && pwd)
[ -n "${3:-}" ] && export JAVA_HOME="$3" && export PATH="$JAVA_HOME/bin:$PATH"
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/war" "$work/tomcat" "$work/classes"
(cd "$work/war" && unzip -q "$repo/step-web/target/step-web.war")
(cd "$repo" && mvn -q -B -pl step-server dependency:build-classpath -Dmdep.outputFile="$work/cp.txt")
javac -d "$work/classes" -cp "$(cat "$work/cp.txt")" "$here/Launch.java"
opens=""
java -version 2>&1 | grep -q 'version "1\.8' || opens="--add-opens java.base/java.lang=ALL-UNNAMED"
# Step reads modules from ~/.sword and its data from ~/.jsword, so point user.home at the data folder
exec java $opens -Duser.home="$home" -Dfile.encoding=UTF-8 -cp "$work/classes:$(cat "$work/cp.txt")" Launch "$work/war" "$work/tomcat"
