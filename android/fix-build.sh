#!/bin/bash

# Stop any running Gradle daemons
./gradlew --stop

# Update the gradle.properties file
cat > gradle.properties << EOL
org.gradle.jvmargs=-Xmx6g -XX:+HeapDumpOnOutOfMemoryError -Dfile.encoding=UTF-8
org.gradle.parallel=true
org.gradle.daemon=true
org.gradle.caching=true
org.gradle.configureondemand=true
android.useAndroidX=true
android.enableJetifier=true
EOL

# Find and replace SDK version 35 with 34 in build.gradle
sed -i '' 's/compileSdkVersion 35/compileSdkVersion 34/g' app/build.gradle
sed -i '' 's/targetSdkVersion 35/targetSdkVersion 34/g' app/build.gradle

# Run the clean build with optimizations
./gradlew clean
./gradlew assembleDebug --daemon --parallel --offline -x lint -x test

echo "Build completed!"
