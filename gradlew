#!/usr/bin/env sh
#
# Copyright © 2015-2021 the original authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# The Groovy way the gradlew script looks like this, but for simplicity, let's use a simple approach:

# Check if Java is installed
if ! command -v java >/dev/null 2>&1; then
  echo "ERROR: Java is not installed or not in PATH"
  echo "Please install Java JDK 17+ from: https://adoptium.net/"
  exit 1
fi

# Check Java version
JAVA_VERSION=$(java -version 2>&1 | head -1 | cut -d'"' -f2 | sed '/^1\./s///' | cut -d'.' -f1)
if [ "$JAVA_VERSION" -lt 17 ]; then
  echo "WARNING: Java version $JAVA_VERSION detected. Gradle 8.x recommends Java 17+"
fi

# Set project directory
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Find gradle wrapper
if [ -f "$PROJECT_DIR/gradlew.bat" ]; then
  echo "Building using Windows gradlew..."
  cd "$PROJECT_DIR"
  "$PROJECT_DIR/gradlew.bat" "$@"
  exit $?
elif [ -f "$PROJECT_DIR/gradlew" ]; then
  echo "Building using Unix gradlew..."
  cd "$PROJECT_DIR"
  exec "$PROJECT_DIR/gradlew" "$@"
else
  echo "ERROR: gradlew not found!"
  exit 1
fi

exit 0